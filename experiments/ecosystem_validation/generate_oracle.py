"""External host-side golden oracle generator for experiments/ecosystem_validation.

Computes exact integer reference values in Python (completely independent of NEORV32)
and emits:
  - experiments/ecosystem_validation/firmware/val_oracle.h
  - experiments/ecosystem_validation/results/soc-validation/oracle_expected.json
"""
from __future__ import annotations

import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
HEADER_OUT = HERE / "firmware" / "val_oracle.h"
JSON_OUT = HERE / "results" / "soc-validation" / "oracle_expected.json"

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


def fnv1a_u32(words: list[int]) -> int:
    h = FNV_OFFSET
    for w in words:
        w &= 0xFFFFFFFF
        for s in (0, 8, 16, 24):
            h = u32((h ^ ((w >> s) & 0xFF)) * FNV_PRIME)
    return h


def rv32_div_trunc(a: int, b: int) -> int:
    """RISC-V signed division truncating toward zero, matching RV32M spec."""
    a, b = i32(a), i32(b)
    if b == 0:
        return -1
    if a == -0x80000000 and b == -1:
        return -0x80000000
    q = abs(a) // abs(b)
    return -q if (a < 0) ^ (b < 0) else q


def rv32_rem_trunc(a: int, b: int) -> int:
    a, b = i32(a), i32(b)
    if b == 0:
        return a
    if a == -0x80000000 and b == -1:
        return 0
    return a - rv32_div_trunc(a, b) * b


def rv32_divu(a: int, b: int) -> int:
    a, b = u32(a), u32(b)
    return 0xFFFFFFFF if b == 0 else a // b


def rv32_remu(a: int, b: int) -> int:
    a, b = u32(a), u32(b)
    return a if b == 0 else a % b


def hw_resadd_byte(av: int, bv: int, wa: int, wb: int) -> int:
    """Bit-exact model of vec_resadd_stage1 + vec_resadd_stage2 in xlr8ml_axi_conv1d_target.vhd."""
    prod = i8(av) * u8(wa) + i8(bv) * u8(wb)
    if prod < 0:
        inc = 1 if ((prod & 0x40) != 0 and (prod & 0x3F) != 0) else 0
    else:
        inc = 1 if (prod & 0x40) != 0 else 0
    q = (prod >> 7) + inc
    if q < -128:
        return -128
    if q > 127:
        return 127
    return q


def hw_requant_sample(raw: int, bias: int = 0, mult: int = 0x40000000, exp: int = 0,
                      clamp_min: int = -128, clamp_max: int = 127) -> int:
    """Bit-exact model of xlr8ml_vww_requant.vhd / afib_real_e2e requant_sample()."""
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


def hw_dot4(a_word: int, b_word: int) -> int:
    acc = 0
    for k in range(4):
        acc += i8((a_word >> (8 * k)) & 0xFF) * i8((b_word >> (8 * k)) & 0xFF)
    return i32(acc)


def main() -> int:
    # 1. RV32M golden vectors (4 non-trivial signed/unsigned pairs)
    rv32m_pairs = [
        (-123456, 789, 0xF0000001, 0x00000013),
        (0x7FFFFFFF, -3, 0x80000001, 0x00000101),
        (-0x12345679, -997, 0xDEADBEEF, 0x00010003),
        (0x0F1E2D3C, 0x00001234, 0xFFFFFFFF, 0x0000FFFF),
    ]
    rv32m_rows = []
    rv32m_hash_words = []
    for sa, sb, ua, ub in rv32m_pairs:
        sa_i, sb_i = i32(sa), i32(sb)
        ua_u, ub_u = u32(ua), u32(ub)
        ss = sa_i * sb_i
        su = sa_i * ua_u
        uu = ua_u * ub_u
        row = {
            "sa": u32(sa_i),
            "sb": u32(sb_i),
            "ua": ua_u,
            "ub": ub_u,
            "mul": u32(ss),
            "mulh": u32(ss >> 32),
            "mulhsu": u32(su >> 32),
            "mulhu": u32(uu >> 32),
            "div": u32(rv32_div_trunc(sa_i, sb_i)),
            "rem": u32(rv32_rem_trunc(sa_i, sb_i)),
            "divu": rv32_divu(ua_u, ub_u),
            "remu": rv32_remu(ua_u, ub_u),
        }
        rv32m_rows.append(row)
        rv32m_hash_words.extend([
            row["mul"], row["mulh"], row["mulhsu"], row["mulhu"],
            row["div"], row["rem"], row["divu"], row["remu"],
        ])
    rv32m_edge_words = [
        u32(rv32_div_trunc(-0x80000000, -1)),
        u32(rv32_rem_trunc(-0x80000000, -1)),
        u32(rv32_div_trunc(-123456, 0)),
        u32(rv32_rem_trunc(-123456, 0)),
        rv32_divu(0xF0000001, 0),
        rv32_remu(0xF0000001, 0),
    ]
    rv32m_hash = fnv1a_u32(rv32m_hash_words + rv32m_edge_words)

    # 2. CFU dot4 golden vectors (same 8 extreme INT8 vectors)
    cfu_pairs = [
        (0x00000000, 0x00000000),
        (0x7F7F7F7F, 0x7F7F7F7F),
        (0x80808080, 0x80808080),
        (0x80808080, 0x7F7F7F7F),
        (0x01FF7F80, 0xFF01807F),
        (0x12345678, 0x9ABCDEF0),
        (0x0001FE03, 0x04FD02FF),
        (0x807F817E, 0x7E817F80),
    ]
    cfu_exp = [hw_dot4(a, b) for a, b in cfu_pairs]
    cfu_hash = fnv1a_u32([u32(v) for v in cfu_exp])

    # 3. SHARED_DMEM_GUARD (7-byte tail + 57 0xA5 canaries, default wa=69, wb=59)
    guard_a = [i8((i * 17 - 60) & 0xFF) for i in range(64)]
    guard_b = [i8((i * 29 - 95) & 0xFF) for i in range(64)]
    guard_a[0], guard_b[0] = -128, -128
    guard_a[1], guard_b[1] = 127, 127
    guard_a[6], guard_b[6] = -100, 110
    guard_exp_64 = [hw_resadd_byte(guard_a[i], guard_b[i], 69, 59) for i in range(7)] + [i8(0xA5)] * 57
    guard_hash = fnv1a_bytes(guard_exp_64)

    # 4. TEST_VEC_ADD_CFG (#10): 2 real weight pairs from afib_real_e2e kRealAddCfg
    add_cfg_cases = [
        {"name": "red2_add", "wa": 66, "wb": 103},   # 0x6742
        {"name": "blue0_add", "wa": 72, "wb": 132},  # 0x8448
    ]
    cfg_a = [-128, 127, -100, 100, -64, 63, -1, 0, 1, 15, -33, 55, -127, 126, -7, 42]
    cfg_b = [-128, -128, 127, 127, 64, -64, 1, 0, -1, -20, 45, -70, 120, -110, 9, -88]
    cfg_outputs = []
    cfg_all_bytes = []
    for case in add_cfg_cases:
        out_c = [hw_resadd_byte(cfg_a[i], cfg_b[i], case["wa"], case["wb"]) for i in range(16)]
        cfg_outputs.append(out_c)
        cfg_all_bytes.extend(out_c)
    vec_add_cfg_hash = fnv1a_bytes(cfg_all_bytes)

    # 5. TEST_BUS_DETERMINISM golden hashes for run_vec_once(64) and run_conv_once()
    det_a = [i8(i - 32) for i in range(64)]
    det_b = [i8(31 - i) for i in range(64)]
    det_w = [i8((i % 7) - 3) for i in range(64)]
    det_vec_out = [hw_resadd_byte(det_a[i], det_b[i], 69, 59) for i in range(64)]
    det_vec_hash = fnv1a_bytes(det_vec_out)

    # Conv1D: len_in=32, c_in=1, c_out=2, stride=1, K=16, pad_left=7, q_bias=0, q_mult=0x40000000, q_exp=0, clamp=[-128,127]
    det_conv_out = []
    for pos in range(32):
        for oc in range(2):
            acc = 0
            for tap in range(16):
                t = pos - 7 + tap
                a_val = det_a[t] if 0 <= t < 32 else 0
                w_val = det_w[tap * 2 + oc]
                acc += a_val * w_val
            det_conv_out.append(hw_requant_sample(acc, bias=0, mult=0x40000000, exp=0, clamp_min=-128, clamp_max=127))
    det_conv_hash = fnv1a_bytes(det_conv_out)

    # Emit C header
    lines = [
        "/* Auto-generated by generate_oracle.py (host Python exact integer math). Do not edit. */",
        "#ifndef XLR8ML_VAL_ORACLE_H_",
        "#define XLR8ML_VAL_ORACLE_H_",
        "#include <stdint.h>",
        "",
        "typedef struct {",
        "  uint32_t sa, sb, ua, ub;",
        "  uint32_t mul, mulh, mulhsu, mulhu, div, rem, divu, remu;",
        "} oracle_rv32m_vec_t;",
        "",
        f"#define ORACLE_RV32M_COUNT {len(rv32m_rows)}U",
        f"#define ORACLE_RV32M_HASH  UINT32_C(0x{rv32m_hash:08x})",
        "static const oracle_rv32m_vec_t kOracleRv32m[ORACLE_RV32M_COUNT] = {",
    ]
    for r in rv32m_rows:
        lines.append(
            f"  {{ 0x{r['sa']:08x}U, 0x{r['sb']:08x}U, 0x{r['ua']:08x}U, 0x{r['ub']:08x}U, "
            f"0x{r['mul']:08x}U, 0x{r['mulh']:08x}U, 0x{r['mulhsu']:08x}U, 0x{r['mulhu']:08x}U, "
            f"0x{r['div']:08x}U, 0x{r['rem']:08x}U, 0x{r['divu']:08x}U, 0x{r['remu']:08x}U }},"
        )
    lines.extend([
        "};",
        "",
        f"#define ORACLE_RV32M_EDGE_DIV_OVF  UINT32_C(0x{rv32m_edge_words[0]:08x})",
        f"#define ORACLE_RV32M_EDGE_REM_OVF  UINT32_C(0x{rv32m_edge_words[1]:08x})",
        f"#define ORACLE_RV32M_EDGE_DIV_Z    UINT32_C(0x{rv32m_edge_words[2]:08x})",
        f"#define ORACLE_RV32M_EDGE_REM_Z    UINT32_C(0x{rv32m_edge_words[3]:08x})",
        f"#define ORACLE_RV32M_EDGE_DIVU_Z   UINT32_C(0x{rv32m_edge_words[4]:08x})",
        f"#define ORACLE_RV32M_EDGE_REMU_Z   UINT32_C(0x{rv32m_edge_words[5]:08x})",
        "",
        f"#define ORACLE_CFU_COUNT {len(cfu_pairs)}U",
        f"#define ORACLE_CFU_HASH  UINT32_C(0x{cfu_hash:08x})",
        "static const struct { uint32_t a, b; int32_t expected; } kOracleCfu[ORACLE_CFU_COUNT] = {",
    ])
    for (a, b), exp in zip(cfu_pairs, cfu_exp):
        lines.append(f"  {{ 0x{a:08x}U, 0x{b:08x}U, {exp} }},")
    lines.extend([
        "};",
        "",
        f"#define ORACLE_GUARD_HASH UINT32_C(0x{guard_hash:08x})",
        "static const int8_t kOracleGuardTail[7] = { "
        + ", ".join(str(x) for x in guard_exp_64[:7]) + " };",
        "",
        f"#define ORACLE_VEC_ADD_CFG_CASES {len(add_cfg_cases)}U",
        f"#define ORACLE_VEC_ADD_CFG_LEN   16U",
        f"#define ORACLE_VEC_ADD_CFG_HASH  UINT32_C(0x{vec_add_cfg_hash:08x})",
        "static const uint8_t kOracleAddCfgWa[ORACLE_VEC_ADD_CFG_CASES] = { "
        + ", ".join(str(c["wa"]) for c in add_cfg_cases) + " };",
        "static const uint8_t kOracleAddCfgWb[ORACLE_VEC_ADD_CFG_CASES] = { "
        + ", ".join(str(c["wb"]) for c in add_cfg_cases) + " };",
        "static const int8_t kOracleAddCfgInA[ORACLE_VEC_ADD_CFG_LEN] = { "
        + ", ".join(str(x) for x in cfg_a) + " };",
        "static const int8_t kOracleAddCfgInB[ORACLE_VEC_ADD_CFG_LEN] = { "
        + ", ".join(str(x) for x in cfg_b) + " };",
        "static const int8_t kOracleAddCfgOut[ORACLE_VEC_ADD_CFG_CASES][ORACLE_VEC_ADD_CFG_LEN] = {",
    ])
    for out_c in cfg_outputs:
        lines.append("  { " + ", ".join(str(x) for x in out_c) + " },")
    lines.extend([
        "};",
        "",
        f"#define ORACLE_DET_VEC_HASH  UINT32_C(0x{det_vec_hash:08x})",
        f"#define ORACLE_DET_CONV_HASH UINT32_C(0x{det_conv_hash:08x})",
        "",
        "#endif",
        "",
    ])
    HEADER_OUT.parent.mkdir(parents=True, exist_ok=True)
    HEADER_OUT.write_text("\n".join(lines), encoding="utf-8")

    expected = {
        "misa": "0x40801100",
        "mxisa": "0x0000009b",
        "marchid": "0x00000013",
        "mimpid": "0x01130703",
        "rv32m_vecs": len(rv32m_rows),
        "rv32m_hash": f"0x{rv32m_hash:08x}",
        "cfu_vectors": len(cfu_pairs),
        "cfu_hash": f"0x{cfu_hash:08x}",
        "guard_hash": f"0x{guard_hash:08x}",
        "vec_add_cfg_cases": len(add_cfg_cases),
        "vec_add_cfg_hash": f"0x{vec_add_cfg_hash:08x}",
        "det_vec_hash": f"0x{det_vec_hash:08x}",
        "det_conv_hash": f"0x{det_conv_hash:08x}",
    }
    JSON_OUT.parent.mkdir(parents=True, exist_ok=True)
    JSON_OUT.write_text(json.dumps(expected, indent=2) + "\n", encoding="utf-8")
    print(f"Wrote {HEADER_OUT} and {JSON_OUT}")
    print(json.dumps(expected, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
