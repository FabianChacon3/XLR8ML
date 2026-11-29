import hashlib
from importlib.metadata import version
import json
from pathlib import Path
import struct
import sys

import numpy as np
from ai_edge_litert.interpreter import Interpreter, OpResolverType

from extract_vww_layer import layer_reference, output_quantization
from extract_vww_tile import extract_layer


def isolated_model(model, layer):
    """Keep the original model's tensors, weights and options and run only operator 2."""
    model = bytearray(model)

    def read(fmt, offset):
        return struct.unpack_from("<" + fmt, model, offset)[0]

    def field_location(table, field):
        vtable = table - read("i", table)
        return table + read("H", vtable + 4 + field * 2)

    def dereference(offset):
        return offset + read("I", offset)

    root = read("I", 0)
    graphs = dereference(field_location(root, 2))
    assert read("I", graphs) == 1
    graph = dereference(graphs + 4)

    for field, tensor in [(1, layer["input_tensor_ids"][0]), (2, layer["output_tensor_id"])]:
        vector = dereference(field_location(graph, field))
        assert read("I", vector) >= 1
        struct.pack_into("<Ii", model, vector, 1, tensor)

    operations = dereference(field_location(graph, 3))
    assert read("I", operations) > layer["operator_index"]
    op = dereference(operations + 4 + layer["operator_index"] * 4)
    struct.pack_into("<II", model, operations, 1, op - operations - 4)
    return bytes(model)


def main():
    path = Path(sys.argv[1])
    layer = extract_layer(path)
    params = output_quantization(layer)
    inputs, reference, hashes, _, _ = layer_reference(layer, params)
    interpreter = Interpreter(
        model_content=isolated_model(path.read_bytes(), layer),
        experimental_op_resolver_type=OpResolverType.BUILTIN_REF,
        num_threads=1,
    )
    interpreter.allocate_tensors()
    input_detail, = interpreter.get_input_details()
    output_detail, = interpreter.get_output_details()
    assert input_detail["index"] == layer["input_tensor_ids"][0]
    assert output_detail["index"] == layer["output_tensor_id"]
    input_tensor = np.frombuffer(inputs, dtype=np.int8).reshape(layer["input_shape"])
    interpreter.set_tensor(input_detail["index"], input_tensor)
    interpreter.invoke()
    output_tensor = interpreter.get_tensor(output_detail["index"]).flatten()
    expected = np.frombuffer(reference, dtype=np.int8)
    mismatches = np.argwhere(expected != output_tensor).flatten()
    result = {
        "model_sha256": layer["model_sha256"],
        "operator_index": layer["operator_index"],
        "litert_version": version("ai-edge-litert"),
        "resolver": "BUILTIN_REF",
        "outputs_checked": len(expected),
        "mismatches": len(mismatches),
        "official_output_sha256": hashlib.sha256(output_tensor.tobytes()).hexdigest(),
        "python_output_sha256": hashlib.sha256(reference).hexdigest(),
        "python_fnv1a32_final": hashes[-1],
    }
    if len(mismatches):
        result["examples"] = [
            [int(i), int(expected[i]), int(output_tensor[i])]
            for i in mismatches[:16]
        ]
    print(json.dumps(result, indent=2))
    if mismatches.size:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
