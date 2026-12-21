"""Host-side external oracle for experiments/neorv32_isa_explore.

Reads real ECG sample AFib_pac457 and real CNN1_cal weights from
experiments/afib_real_e2e/firmware/cnn1_real_model.h (read-only),
computes exact integer reference outputs and FNV-1a signatures in Python,
and writes:
  - experiments/neorv32_isa_explore/firmware/explore_vectors.h
  - experiments/neorv32_isa_explore/results/oracle_expected.json
"""
from __future__ import annotations

import json
import re
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
MODEL_H = REPO / "experiments" / "afib_real_e2e" / "firmware" / "cnn1_real_model.h"
VEC_H = HERE / "firmware" / "explore_vectors.h"
ORACLE_JSON = HERE / "results" / "oracle_expected.json"

FNV_OFFSET = 2166136261
FNV_PRIME = 16777619


def u32(x: int) -> int:
    return x & 0xFFFFFFFF


def i32(x: int) -> int:
    x &= 0xFFFFFFFF
    return x - 0x100000000 if x & 0x80000000 else x


def i8(x: int) -> int:
    x &= 0xFF
    return x - 0x100 if x & 0x80 else x


def u8(x: int) -> int:
    return x & 0xFF


def fnv1a_bytes(data: list[int]) -> int:
    h = FNV_OFFSET
    for b in data:
        h = u32((h ^ u8(b)) * FNV_PRIME)
    return h


def isqrt_u64(n: int) -> int:
    if n == 0:
        return 0
    x = n
    y = (x + 1) >> 1
    while y < x:
        x = y
        y = (x + n // x) >> 1
    return x


def c_div_trunc(a: int, b: int) -> int:
    q = abs(a) // abs(b)
    return -q if (a < 0) ^ (b < 0) else q


def zscore_q12_to_int8(samples: list[int]) -> list[int]:
    n = len(samples)
    mean = c_div_trunc(sum(samples), n)
    var_sum = sum((x - mean) * (x - mean) for x in samples)
    var = var_sum // n
    sd = max(1, isqrt_u64(var))
    denom = 6 * sd
    inv_q20 = ((127 << 20) + (denom >> 1)) // denom
    out = []
    for x in samples:
        d = x - mean
        prod = d * inv_q20
        if prod >= 0:
            q = (prod + (1 << 19)) >> 20
        else:
            q = -(((-prod) + (1 << 19)) >> 20)
        q = max(-127, min(127, q))
        out.append(q)
    return out


def requant_sample(raw: int, bias: int, mult: int, exp: int, clamp_min: int, clamp_max: int) -> int:
    corrected = i32(raw + bias)
    rshift = 0
    if exp > 0:
        corrected = i32(corrected << exp)
    else:
        rshift = -exp
    product = corrected * i32(mult)
    high = i32((product + (1 << 30)) >> 31)
    if rshift > 0:
        mask = (1 << rshift) - 1
        threshold = (mask >> 1) + (1 if high < 0 else 0)
        q = (high >> rshift) + (1 if (high & mask) > threshold else 0)
    else:
        q = high
    return max(clamp_min, min(clamp_max, q))


def resadd_byte(av: int, bv: int, wa: int = 69, wb: int = 59) -> int:
    prod = i8(av) * u8(wa) + i8(bv) * u8(wb)
    if prod < 0:
        inc = 1 if ((prod & 0x40) != 0 and (prod & 0x3F) != 0) else 0
    else:
        inc = 1 if (prod & 0x40) != 0 else 0
    q = (prod >> 7) + inc
    return max(-128, min(127, q))


def extract_model_data(text: str):
    # Extract kRealSampleRawQ12[1] (AFib_pac457)
    m_raw = re.search(
        r"kRealSampleRawQ12\[NUM_REAL_SAMPLES\]\[REAL_ECG_LEN\]\s*=\s*\{(.*?)\n\};",
        text, re.S,
    )
    assert m_raw, "Could not find kRealSampleRawQ12"
    blocks = re.findall(r"\{([^{}]+)\}", m_raw.group(1))
    assert len(blocks) == 3, f"Expected 3 sample blocks, got {len(blocks)}"
    pac457 = [int(x) for x in re.findall(r"-?\d+", re.sub(r"//.*", "", blocks[1]))]
    assert len(pac457) == 2049, f"Expected 2049 samples, got {len(pac457)}"

    # Extract kRealConvW[1] (red2_conv1: 16 uint32 words = 64 bytes)
    m_cw = re.search(r"kRealConvW\[19\]\[16\]\s*=\s*\{(.*?)\n\};", text, re.S)
    assert m_cw, "Could not find kRealConvW"
    cw_blocks = re.findall(r"\{([^{}]+)\}", m_cw.group(1))
    conv_w_words = [int(x, 16) for x in re.findall(r"0x[0-9a-fA-F]+", cw_blocks[1])]
    assert len(conv_w_words) == 16

    # Extract kRealQParams[1] and kRealQParams[28] (dense)
    m_qp = re.search(r"kRealQParams\[29\]\s*=\s*\{(.*?)\n\};", text, re.S)
    assert m_qp, "Could not find kRealQParams"
    qp_lines = [ln for ln in m_qp.group(1).splitlines() if "{" in ln]
    assert len(qp_lines) == 29

    def parse_qp(line: str):
        clean = re.sub(r"//.*", "", line)
        braces = re.findall(r"\{([^{}]+)\}", clean)
        bias = [int(x) for x in re.findall(r"-?\d+", braces[0])]
        mult = [int(x) for x in re.findall(r"-?\d+", braces[1])]
        exp = [int(x) for x in re.findall(r"-?\d+", braces[2])]
        return bias, mult, exp

    qp_conv = parse_qp(qp_lines[1])
    qp_dense = parse_qp(qp_lines[28])
    qp_preact = parse_qp(qp_lines[3])  # blue0_bn1

    # Extract kRealDenseWPacked[3][257]
    m_dw = re.search(r"kRealDenseWPacked\[3\]\[257\]\s*=\s*\{(.*?)\n\};", text, re.S)
    assert m_dw, "Could not find kRealDenseWPacked"
    dw_blocks = re.findall(r"\{([^{}]+)\}", m_dw.group(1))
    assert len(dw_blocks) == 3
    dense_w = [[int(x, 16) for x in re.findall(r"0x[0-9a-fA-F]+", b)] for b in dw_blocks]
    assert all(len(r) == 257 for r in dense_w)

    return pac457, conv_w_words, qp_conv, qp_preact, qp_dense, dense_w


def main() -> int:
    text = MODEL_H.read_text(encoding="utf-8")
    pac457, conv_w_words, qp_conv, qp_preact, qp_dense, dense_w = extract_model_data(text)

    # K1: z-score on real AFib_pac457
    z_out = zscore_q12_to_int8(pac457)
    k1_hash = fnv1a_bytes(z_out)

    # K2: Dense(1026 -> 3) on z_out[0..1025]
    dense_in = z_out[:1026]
    dense_out = []
    for c in range(3):
        acc = 0
        for wi in range(257):
            w_word = dense_w[c][wi]
            for k in range(4):
                idx = wi * 4 + k
                if idx < 1026:
                    acc += dense_in[idx] * i8((w_word >> (8 * k)) & 0xFF)
        dense_out.append(requant_sample(acc, qp_dense[0][c], qp_dense[1][c], qp_dense[2][c], -128, 127))
    k2_hash = fnv1a_bytes(dense_out)

    # K3: Conv1D(len=256, Cin=2, Cout=2, K=16, pad_left=7, clamp_min=0) on z_out[0..511]
    conv_len = 256
    conv_in = z_out[: conv_len * 2]
    conv_w_bytes = []
    for w in conv_w_words:
        for k in range(4):
            conv_w_bytes.append(i8((w >> (8 * k)) & 0xFF))
    conv_out = []
    for pos in range(conv_len):
        for oc in range(2):
            acc = 0
            for tap in range(16):
                t = pos - 7 + tap
                if 0 <= t < conv_len:
                    for ic in range(2):
                        acc += conv_in[t * 2 + ic] * conv_w_bytes[(tap * 2 + ic) * 2 + oc]
            conv_out.append(requant_sample(acc, qp_conv[0][oc], qp_conv[1][oc], qp_conv[2][oc], 0, 127))
    k3_hash = fnv1a_bytes(conv_out)

    # K4: Vec SW (Residual Add (69,59) + PreAct ReLU + MaxPool2 s=2) on 512x2 = 1024 B
    vec_len = 512
    vec_a = z_out[: vec_len * 2]
    vec_b = z_out[512 : 512 + vec_len * 2]
    vec_res = [resadd_byte(vec_a[i], vec_b[i], 69, 59) for i in range(vec_len * 2)]
    vec_pa = [
        requant_sample(vec_res[pos * 2 + c], qp_preact[0][c], qp_preact[1][c], qp_preact[2][c], 0, 127)
        for pos in range(vec_len) for c in range(2)
    ]
    vec_out = []
    for p in range(vec_len // 2):
        for c in range(2):
            v0 = vec_pa[(2 * p) * 2 + c]
            v1 = vec_pa[(2 * p + 1) * 2 + c]
            vec_out.append(v0 if v0 >= v1 else v1)
    k4_hash = fnv1a_bytes(vec_out)

    # Emit C header
    def fmt_arr(vals, per_line=16, fmt=str):
        rows = []
        for i in range(0, len(vals), per_line):
            rows.append("  " + ", ".join(fmt(v) for v in vals[i : i + per_line]) + ",")
        return "\n".join(rows)

    lines = [
        "/* Auto-generated by oracle.py from afib_real_e2e/firmware/cnn1_real_model.h (read-only). */",
        "#ifndef XLR8ML_EXPLORE_VECTORS_H_",
        "#define XLR8ML_EXPLORE_VECTORS_H_",
        "#include <stdint.h>",
        "",
        "#define EXP_ECG_LEN   2049U",
        "#define EXP_DENSE_LEN 1026U",
        "#define EXP_CONV_LEN  256U",
        "#define EXP_VEC_LEN   512U",
        "",
        f"#define EXP_K1_HASH   UINT32_C(0x{k1_hash:08x})",
        f"#define EXP_K2_HASH   UINT32_C(0x{k2_hash:08x})",
        f"#define EXP_K3_HASH   UINT32_C(0x{k3_hash:08x})",
        f"#define EXP_K4_HASH   UINT32_C(0x{k4_hash:08x})",
        "",
        "static const int16_t kExpEcgRaw[EXP_ECG_LEN] = {",
        fmt_arr(pac457, 16, str),
        "};",
        "",
        "static const uint32_t kExpConvW[16] = {",
        fmt_arr(conv_w_words, 8, lambda x: f"UINT32_C(0x{x:08x})"),
        "};",
        "",
        f"static const int32_t kExpConvBias[2] = {{ {qp_conv[0][0]}, {qp_conv[0][1]} }};",
        f"static const int32_t kExpConvMult[2] = {{ INT32_C({qp_conv[1][0]}), INT32_C({qp_conv[1][1]}) }};",
        f"static const int32_t kExpConvExp[2]  = {{ {qp_conv[2][0]}, {qp_conv[2][1]} }};",
        "",
        f"static const int32_t kExpPaBias[2]   = {{ {qp_preact[0][0]}, {qp_preact[0][1]} }};",
        f"static const int32_t kExpPaMult[2]   = {{ INT32_C({qp_preact[1][0]}), INT32_C({qp_preact[1][1]}) }};",
        f"static const int32_t kExpPaExp[2]    = {{ {qp_preact[2][0]}, {qp_preact[2][1]} }};",
        "",
        f"static const int32_t kExpDenseBias[3] = {{ {qp_dense[0][0]}, {qp_dense[0][1]}, {qp_dense[0][2]} }};",
        f"static const int32_t kExpDenseMult[3] = {{ INT32_C({qp_dense[1][0]}), INT32_C({qp_dense[1][1]}), INT32_C({qp_dense[1][2]}) }};",
        f"static const int32_t kExpDenseExp[3]  = {{ {qp_dense[2][0]}, {qp_dense[2][1]}, {qp_dense[2][2]} }};",
        "",
        "static const uint32_t kExpDenseWPacked[3][257] = {",
    ]
    for c in range(3):
        lines.append("  {")
        lines.append(fmt_arr(dense_w[c], 8, lambda x: f"UINT32_C(0x{x:08x})"))
        lines.append("  },")
    lines.extend(["};", "", "#endif", ""])

    VEC_H.parent.mkdir(parents=True, exist_ok=True)
    VEC_H.write_text("\n".join(lines), encoding="utf-8")

    expected = {
        "k1_zscore_hash": f"0x{k1_hash:08x}",
        "k2_dense_hash": f"0x{k2_hash:08x}",
        "k2_dense_logits": dense_out,
        "k3_conv1d_hash": f"0x{k3_hash:08x}",
        "k4_vec_hash": f"0x{k4_hash:08x}",
    }
    ORACLE_JSON.parent.mkdir(parents=True, exist_ok=True)
    ORACLE_JSON.write_text(json.dumps(expected, indent=2) + "\n", encoding="utf-8")
    print(f"Wrote {VEC_H} and {ORACLE_JSON}")
    print(json.dumps(expected, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
