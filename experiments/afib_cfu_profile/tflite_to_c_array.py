"""Convierte un modelo .tflite a arreglo C (header + source) para CFU Playground / TFLM."""
from __future__ import annotations

import sys
from pathlib import Path


def convert(tflite_path: Path, out_dir: Path, symbol: str = "g_afib_cnn1_model_data"):
    data = tflite_path.read_bytes()
    out_dir.mkdir(parents=True, exist_ok=True)
    h_path = out_dir / f"{symbol}.h"
    cc_path = out_dir / f"{symbol}.cc"

    h_text = (
        "#ifndef XLR8ML_AFIB_CNN1_MODEL_DATA_H_\n"
        "#define XLR8ML_AFIB_CNN1_MODEL_DATA_H_\n\n"
        "#include <stdint.h>\n\n"
        f"extern const unsigned int {symbol}_len;\n"
        f"extern const unsigned char {symbol}[];\n\n"
        "#endif  // XLR8ML_AFIB_CNN1_MODEL_DATA_H_\n"
    )
    lines = []
    for i in range(0, len(data), 12):
        chunk = ", ".join(f"0x{b:02x}" for b in data[i : i + 12])
        lines.append(f"  {chunk},")
    cc_text = (
        f'#include "{symbol}.h"\n\n'
        f"const unsigned int {symbol}_len = {len(data)};\n"
        f'alignas(16) const unsigned char {symbol}[] = {{\n'
        + "\n".join(lines)
        + "\n};\n"
    )
    h_path.write_text(h_text, encoding="utf-8")
    cc_path.write_text(cc_text, encoding="utf-8")
    print(f"Generado {cc_path} y {h_path} ({len(data)} bytes)")


if __name__ == "__main__":
    src = Path(sys.argv[1])
    dst = Path(sys.argv[2])
    sym = sys.argv[3] if len(sys.argv) > 3 else "g_afib_cnn1_model_data"
    convert(src, dst, sym)
