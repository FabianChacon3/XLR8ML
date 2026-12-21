"""Genera afib_sample_inputs.h desde artifacts/afib_cnn1_test_vectors.npz."""
from __future__ import annotations

import sys
from pathlib import Path

import numpy as np


def generate(npz_path: Path, out_header: Path):
    d = np.load(npz_path)
    x_int8 = d["x_int8"]       # (N, 2049, 1)
    out_int8 = d["out_int8"]   # (N, 3)
    y_true = d["y_true"]       # (N,)
    pids = d["patient_id"]     # (N,)
    n_samples = int(x_int8.shape[0])
    flat_len = int(np.prod(x_int8.shape[1:]))
    names = ["Normal", "AFib", "Ruido"]

    lines = [
        "#ifndef XLR8ML_AFIB_SAMPLE_INPUTS_H_",
        "#define XLR8ML_AFIB_SAMPLE_INPUTS_H_",
        "",
        "#include <stdint.h>",
        "",
        f"static const int kNumAfibSamples = {n_samples};",
        f"static const int kAfibInputLen = {flat_len};",
        "static const char* kAfibSampleNames[kNumAfibSamples] = {",
    ]
    for i in range(n_samples):
        lbl = names[int(y_true[i])]
        lines.append(f'  "{lbl}_pac{int(pids[i])}",')
    lines.append("};")
    lines.append("")
    lines.append("static const int8_t kAfibSampleRefOut[kNumAfibSamples][3] = {")
    for i in range(n_samples):
        o = out_int8[i]
        lines.append(f"  {{{int(o[0])}, {int(o[1])}, {int(o[2])}}},")
    lines.append("};")
    lines.append("")
    lines.append(f"static const int8_t kAfibSampleInputs[kNumAfibSamples][{flat_len}] = {{")
    for i in range(n_samples):
        vals = x_int8[i].reshape(-1).astype(np.int8)
        lines.append(f"  {{ // Muestra {i}: {names[int(y_true[i])]} (pac. {int(pids[i])})")
        for j in range(0, len(vals), 16):
            chunk = ", ".join(str(int(v)) for v in vals[j : j + 16])
            lines.append(f"    {chunk},")
        lines.append("  },")
    lines.append("};")
    lines.append("")
    lines.append("#endif  // XLR8ML_AFIB_SAMPLE_INPUTS_H_")
    out_header.parent.mkdir(parents=True, exist_ok=True)
    out_header.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"Generado {out_header} ({n_samples} muestras x {flat_len} INT8)")


if __name__ == "__main__":
    generate(Path(sys.argv[1]), Path(sys.argv[2]))
