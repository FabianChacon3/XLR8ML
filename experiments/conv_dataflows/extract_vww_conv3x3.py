"""Build stride-2 fixtures from MLCommons VWW operator 0 and check them with LiteRT."""

import argparse
import hashlib
from importlib.metadata import version
import json
from pathlib import Path
import sys

import numpy as np
from ai_edge_litert.interpreter import Interpreter, OpResolverType

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "vww_axi"))
from extract_vww_layer import quantize_multiplier, requantize
from extract_vww_tile import extract_layer
from validate_litert import isolated_model


POSITIONS = ((0, 0), (11, 16), (31, 32), (47, 40))
LANES = 8
OUTPUTS = 4


def fnv32(values):
    state = 2166136261
    for value in values:
        state = ((state ^ int(value)) * 16777619) & 0xFFFFFFFF
    return state


def c_array(name, values, int_type):
    rows = ",\n".join("    {" + ", ".join(map(str, row)) + "}" for row in values)
    return f"static const {int_type} {name}[{len(values)}][{len(values[0])}] = {{\n{rows}\n}};\n"


def generate(model, header, manifest, full_output=None):
    layer = extract_layer(model, operator_index=0)
    quant = layer["quantization"]
    input_zero, = quant["activation"]["zero_point"]
    output_zero, = quant["output"]["zero_point"]
    input_scale, = quant["activation"]["scale"]
    output_scale, = quant["output"]["scale"]
    scales = quant["weights"]["scale"]
    if (layer["options"]["padding"] != "SAME" or layer["options"]["fused_activation"] != 1
            or quant["weights"]["dimension"] != 0 or len(scales) != 8):
        raise ValueError("Unexpected VWW operator 0 options.")
    # SAME with 96 input positions, stride 2 and a 3-wide filter pads one trailing position.
    index = np.arange(96 * 96 * 3, dtype=np.uint32)
    state = index * np.uint32(1664525) + np.uint32(1013904223)
    state ^= state >> 16
    state *= np.uint32(0x7FEB352D)
    state ^= state >> 15
    image = ((state >> 24).astype(np.int32) - 128).astype(np.int8).reshape(96, 96, 3)
    padded = np.pad(image, ((0, 1), (0, 1), (0, 0)), constant_values=input_zero)
    filters = np.asarray(layer["weights"], dtype=np.int32)
    windows = np.lib.stride_tricks.sliding_window_view(padded, (3, 3), axis=(0, 1))
    windows = windows[::2, ::2].transpose(0, 1, 3, 4, 2).reshape(48, 48, 27).astype(np.int32)
    raw = windows @ filters.T
    corrected_bias = np.asarray(layer["bias"], dtype=np.int32) - input_zero * filters.sum(axis=1)
    centered = raw + corrected_bias
    quantizers = [quantize_multiplier(input_scale * scale / output_scale) for scale in scales]
    predicted = np.empty(raw.shape, dtype=np.int8)
    for channel, (multiplier, shift) in enumerate(quantizers):
        scaled = (requantize(int(x), multiplier, shift) + output_zero for x in centered[:, :, channel].flat)
        predicted[:, :, channel] = np.fromiter(scaled, dtype=np.int32).clip(output_zero, 127).reshape(48, 48)

    interpreter = Interpreter(
        model_content=isolated_model(model.read_bytes(), layer),
        experimental_op_resolver_type=OpResolverType.BUILTIN_REF,
        num_threads=1,
    )
    interpreter.allocate_tensors()
    input_detail, = interpreter.get_input_details()
    output_detail, = interpreter.get_output_details()
    interpreter.set_tensor(input_detail["index"], image[None])
    interpreter.invoke()
    official = interpreter.get_tensor(output_detail["index"])[0]
    mismatches = int(np.count_nonzero(official != predicted))
    if mismatches:
        raise ValueError(f"LiteRT disagrees at {mismatches} outputs.")

    strips = [padded[2*y:2*y+3, 2*x:2*x+17].ravel().tolist() for y, x in POSITIONS]
    packed_filters = [filters[c:c+OUTPUTS].T.ravel().tolist() for c in (0, OUTPUTS)]
    accumulators = [raw[y, x:x+LANES, c:c+OUTPUTS].ravel().tolist()
                    for c in (0, OUTPUTS) for y, x in POSITIONS]
    header.write_text(
        "/* Generated from MLCommons VWW operator 0. */\n"
        f"#define VWW_STRIPS {len(strips)}\n"
        + c_array("vww_strips", strips, "int8_t")
        + c_array("vww_filters", packed_filters, "int8_t")
        + c_array("vww_accumulators", accumulators, "int32_t"),
        encoding="ascii",
    )
    manifest.write_text(json.dumps({
        "model_sha256": layer["model_sha256"], "operator_index": 0,
        "input_shape": layer["input_shape"], "output_shape": layer["output_shape"],
        "stride": 2, "input_zero_point": input_zero, "input": "deterministic synthetic INT8",
        "input_sha256": hashlib.sha256(image.tobytes()).hexdigest(),
        "positions_yx": POSITIONS, "output_channel_groups": [[0, 3], [4, 7]],
        "case_hashes": [fnv32(row) for row in accumulators],
        "litert_version": version("ai-edge-litert"), "resolver": "BUILTIN_REF",
        "litert_outputs_checked": int(official.size), "litert_mismatches": mismatches,
        "litert_output_sha256": hashlib.sha256(official.tobytes()).hexdigest(),
    }, indent=2) + "\n", encoding="ascii")
    if full_output is not None:
        (full_output / "vww-conv3x3-litert.bin").write_bytes(official.tobytes())
        (full_output / "firmware/vww_conv3x3_quant.h").write_text(
            "/* Generated from the first convolution of MLCommons VWW. */\n"
            f"#define VWW_CONV3X3_INPUT_ZERO ({input_zero})\n"
            f"#define VWW_CONV3X3_OUTPUT_ZERO ({output_zero})\n"
            + c_array("vww_conv3x3_bias", corrected_bias.reshape(2, OUTPUTS).tolist(), "int32_t")
            + c_array("vww_conv3x3_multipliers",
                      [[m for m, _ in quantizers[i:i+OUTPUTS]] for i in (0, OUTPUTS)], "int32_t")
            + c_array("vww_conv3x3_shifts",
                      [[-s for _, s in quantizers[i:i+OUTPUTS]] for i in (0, OUTPUTS)], "uint8_t"),
            encoding="ascii",
        )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("model", "header", "manifest"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--full-output", type=Path)
    args = parser.parse_args()
    generate(args.model, args.header, args.manifest, args.full_output)
