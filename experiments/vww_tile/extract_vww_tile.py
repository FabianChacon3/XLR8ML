import argparse
import hashlib
import json
from pathlib import Path
import struct

MODEL_BLOB = "f3bd64d8328992e4da5c698dd59fdb64e3f1eb0c"
ACTIVATIONS = [
    [-128] * 8,
    [-128, -127, -64, -1, 0, 1, 64, 127],
    [127, 64, 1, 0, -1, -64, -127, -128],
    [0, -128, 127, 42, -17, 105, -88, 3],
]


def extract_layer(path, operator_index=2):
    layer_shapes = {
        0: ([1, 96, 96, 3], [8, 3, 3, 3], [8], [1, 48, 48, 8]),
        2: ([1, 48, 48, 8], [16, 1, 1, 8], [16], [1, 48, 48, 16]),
    }
    expected_shapes = layer_shapes[operator_index]
    filters, rows, cols, channels = expected_shapes[1]
    filter_size = rows * cols * channels
    model = path.read_bytes()
    blob_id = hashlib.sha1(f"blob {len(model)}\0".encode() + model).hexdigest()
    if blob_id != MODEL_BLOB or model[4:8] != b"TFL3":
        raise ValueError(f"Se esperaba el modelo INT8 de MLCommons, blob {MODEL_BLOB}.")

    def read(fmt, p):
        return struct.unpack_from("<" + fmt, model, p)[0]

    def field(table, index):
        vtable = table - read("i", table)
        slot = 4 + 2 * index
        offset = read("H", vtable + slot) if slot < read("H", vtable) else 0
        return table + offset if offset else None

    def dereference(p):
        return p + read("I", p)

    def scalar(table, index, fmt, default=0):
        p = field(table, index)
        return read(fmt, p) if p is not None else default

    def vector(table, index, fmt, *, tables=False):
        p = field(table, index)
        if p is None:
            return []
        p = dereference(p)
        fmt = "<" + str(read("I", p)) + fmt
        values = struct.unpack_from(fmt, model, p + 4)
        if tables:
            return [p + 4 + 4 * i + value for i, value in enumerate(values)]
        return list(values)

    # TFLite schema Model/SubGraph/Operator/Tensor/QuantizationParameters/Buffer.
    root = read("I", 0)
    graph = vector(root, 2, "I", tables=True)[0]
    tensors = vector(graph, 0, "I", tables=True)
    operation = vector(graph, 3, "I", tables=True)[operator_index]
    op_types = vector(root, 1, "I", tables=True)
    opcode = op_types[scalar(operation, 0, "I")]
    if scalar(opcode, 3, "i", scalar(opcode, 0, "b")) != 3:
        raise ValueError(f"El operador {operator_index} debe ser CONV_2D.")
    input_ids = vector(operation, 1, "i")
    output_id = vector(operation, 2, "i")[0]
    inp, weights, bias, out = (tensors[i] for i in [*input_ids, output_id])
    if (tuple(vector(t, 0, "i") for t in (inp, weights, bias, out)) != expected_shapes
            or [scalar(t, 1, "b") for t in (inp, weights, bias, out)] != [9, 9, 2, 9]):
        raise ValueError("El operador no coincide con las formas o tipos esperados.")

    def quantization(t):
        p = dereference(field(t, 4))
        return {"scale": vector(p, 2, "f"), "zero_point": vector(p, 3, "q"),
                "dimension": scalar(p, 6, "i")}

    quant = {key: quantization(t) for key, t in
             zip(("activation", "weights", "bias", "output"), (inp, weights, bias, out))}
    z = quant["activation"]["zero_point"]
    if (len(z) != 1 or not -128 <= z[0] <= 127 or (operator_index == 2 and z != [-128])
            or quant["weights"]["zero_point"] != [0] * filters):
        raise ValueError("Puntos cero inesperados.")
    buffers = vector(root, 4, "I", tables=True)
    weight_values = vector(buffers[scalar(weights, 2, "I")], 0, "b")
    bias_bytes = bytes(vector(buffers[scalar(bias, 2, "I")], 0, "B"))
    real_bias = list(struct.unpack(f"<{filters}i", bias_bytes))
    if len(weight_values) != filters * filter_size:
        raise ValueError("Número de pesos inesperado.")
    if scalar(operation, 3, "B") != 1:
        raise ValueError("Se esperaban las opciones Conv2D del operador.")
    options = dereference(field(operation, 4))
    padding = scalar(options, 0, "b")
    stride = [scalar(options, i, "i") for i in (1, 2)]
    dilation = [scalar(options, i, "i", 1) for i in (4, 5)]
    if padding not in (0, 1) or stride != ([2, 2] if operator_index == 0 else [1, 1]) or dilation != [1, 1]:
        raise ValueError("Geometría inesperada para la convolución.")
    return {
        "model_git_blob": blob_id,
        "model_sha256": hashlib.sha256(model).hexdigest(),
        "operator_index": operator_index,
        "input_tensor_ids": input_ids,
        "output_tensor_id": output_id,
        "input_shape": vector(inp, 0, "i"),
        "weight_shape": vector(weights, 0, "i"),
        "output_shape": vector(out, 0, "i"),
        "quantization": quant,
        "options": {
            "padding": ("SAME", "VALID")[padding],
            "stride_wh": stride,
            "dilation_wh": dilation,
            "fused_activation": scalar(options, 3, "b"),
        },
        "weights": [weight_values[c * filter_size:(c + 1) * filter_size] for c in range(filters)],
        "bias": real_bias,
    }


def extract_tile(path):
    layer = extract_layer(path)
    quant = layer["quantization"]
    z = quant["activation"]["zero_point"]
    real_bias = layer["bias"][:4]
    kernel = [[layer["weights"][c][k] for c in range(4)] for k in range(8)]
    corrections = [real_bias[c] - z[0] * sum(kernel[k][c] for k in range(8))
                   for c in range(4)]
    raw = [[sum(a[k] * kernel[k][c] for k in range(8)) for c in range(4)]
           for a in ACTIVATIONS]
    corrected = [[real_bias[c] + sum((a[k] - z[0]) * kernel[k][c] for k in range(8))
                  for c in range(4)] for a in ACTIVATIONS]
    if corrected != [[value + corrections[c] for c, value in enumerate(row)] for row in raw]:
        raise ValueError("La compensación no coincide con el producto centrado.")
    return {
        "model_git_blob": layer["model_git_blob"], "model_sha256": layer["model_sha256"],
        "operator_index": layer["operator_index"], "input_tensor_ids": layer["input_tensor_ids"],
        "output_tensor_id": layer["output_tensor_id"],
        "quantization": quant, "activation_is_synthetic": True,
        "activation": ACTIVATIONS, "weights": kernel, "bias": real_bias,
        "correction": corrections, "raw_dot": raw, "dot_with_zero_point_and_bias": corrected,
    }


def write_vectors(tile, out):
    def pack(matrix, width):
        values = [v for row in matrix for v in row]
        return "".join(f"{v & ((1 << width) - 1):0{width // 4}x}" for v in reversed(values))

    vectors = [
        ("TEST_A", tile["activation"], 8),
        ("TEST_B", tile["weights"], 8),
        ("TEST_RAW", tile["raw_dot"], 32),
        ("TEST_CORRECTION", [tile["correction"]], 32),
        ("TEST_CORRECTED", tile["dot_with_zero_point_and_bias"], 32),
    ]
    lines = []
    for name, values, width in vectors:
        bits = sum(len(row) for row in values) * width
        lines.append(f"localparam [{bits - 1}:0] {name} = {bits}'h{pack(values, width)};")
    (out / "vectors.svh").write_text("\n".join(lines) + "\n", encoding="utf-8")
    (out / "tile.json").write_text(json.dumps(tile, indent=2) + "\n", encoding="utf-8")


def main():
    parser = argparse.ArgumentParser(description="Extraer una tesela de VWW INT8, sin TensorFlow.")
    parser.add_argument("model", type=Path)
    parser.add_argument("output_dir", type=Path)
    args = parser.parse_args()
    tile = extract_tile(args.model)
    args.output_dir.mkdir(parents=True, exist_ok=True)
    write_vectors(tile, args.output_dir)
    print(f"Blob {tile['model_git_blob']} · SHA-256 {tile['model_sha256']}")


if __name__ == "__main__":
    main()
