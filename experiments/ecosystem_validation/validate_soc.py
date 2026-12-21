"""External host validator for the 10-test ISA/CPU/SoC ecosystem validation log."""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

REQUIRED = [
    "TEST_ISA_CSR",
    "TEST_RV32I_ALU_MEM",
    "TEST_RV32M_MULDIV",
    "TEST_TRAPS_CPU",
    "TEST_FENCE_ORDERING",
    "TEST_CFU_DOT4",
    "TEST_AXI_SLVERR_TRAP",
    "TEST_SHARED_DMEM_GUARD",
    "TEST_VEC_ADD_CFG",
    "TEST_BUS_DETERMINISM",
]


def check_field(line: str, key: str, expected: str, errors: list[str], label: str) -> None:
    m = re.search(rf"(?:^|,){re.escape(key)}=([^,\s]+)", line)
    if not m:
        errors.append(f"{label}: missing field {key}")
    elif m.group(1).lower() != str(expected).lower():
        errors.append(f"{label}: {key}={m.group(1)} != expected {expected}")


def main() -> int:
    log_path = Path(sys.argv[1])
    oracle_path = Path(sys.argv[2]) if len(sys.argv) > 2 else (
        Path(__file__).resolve().parent / "results" / "soc-validation" / "oracle_expected.json"
    )
    oracle = json.loads(oracle_path.read_text(encoding="utf-8"))
    text = log_path.read_text(encoding="utf-8", errors="replace")

    if "END_ECOSYSTEM_VAL" not in text:
        print("FAIL: simulation log missing END_ECOSYSTEM_VAL marker")
        return 1
    if "NEORV32-RTE-PANIC" in text:
        print("FAIL: unexpected NEORV32-RTE-PANIC in log")
        return 1

    failed: list[str] = []
    lines: dict[str, str] = {}
    for name in REQUIRED:
        m = re.search(rf"^({name},(\w+)(,.*)?)$", text, re.M)
        if not m:
            print(f"MISSING: {name}")
            failed.append(name)
        else:
            full, status = m.group(1), m.group(2)
            lines[name] = full
            print(full)
            if status != "PASS":
                failed.append(name)

    oracle_errors: list[str] = []
    if "TEST_ISA_CSR" in lines:
        for k in ("misa", "mxisa", "marchid", "mimpid"):
            check_field(lines["TEST_ISA_CSR"], k, oracle[k], oracle_errors, "TEST_ISA_CSR")
    if "TEST_RV32M_MULDIV" in lines:
        check_field(lines["TEST_RV32M_MULDIV"], "vecs", oracle["rv32m_vecs"], oracle_errors, "TEST_RV32M_MULDIV")
        check_field(lines["TEST_RV32M_MULDIV"], "hash", oracle["rv32m_hash"], oracle_errors, "TEST_RV32M_MULDIV")
    if "TEST_CFU_DOT4" in lines:
        check_field(lines["TEST_CFU_DOT4"], "vectors", oracle["cfu_vectors"], oracle_errors, "TEST_CFU_DOT4")
        check_field(lines["TEST_CFU_DOT4"], "hash", oracle["cfu_hash"], oracle_errors, "TEST_CFU_DOT4")
    if "TEST_SHARED_DMEM_GUARD" in lines:
        check_field(lines["TEST_SHARED_DMEM_GUARD"], "hash", oracle["guard_hash"], oracle_errors, "TEST_SHARED_DMEM_GUARD")
    if "TEST_VEC_ADD_CFG" in lines:
        check_field(lines["TEST_VEC_ADD_CFG"], "cases", oracle["vec_add_cfg_cases"], oracle_errors, "TEST_VEC_ADD_CFG")
        check_field(lines["TEST_VEC_ADD_CFG"], "hash", oracle["vec_add_cfg_hash"], oracle_errors, "TEST_VEC_ADD_CFG")
    if "TEST_BUS_DETERMINISM" in lines:
        check_field(lines["TEST_BUS_DETERMINISM"], "vec_hash", oracle["det_vec_hash"], oracle_errors, "TEST_BUS_DETERMINISM")
        check_field(lines["TEST_BUS_DETERMINISM"], "conv_hash", oracle["det_conv_hash"], oracle_errors, "TEST_BUS_DETERMINISM")

    m_end = re.search(r"^END_ECOSYSTEM_VAL,fails=(\d+)\s*$", text, re.M)
    fails = int(m_end.group(1)) if m_end else -1
    if failed or oracle_errors or fails != 0:
        print(f"ECOSYSTEM_VALIDATION FAIL (failed={failed}, oracle_errors={oracle_errors}, reported_fails={fails})")
        return 1
    print(f"ECOSYSTEM_VALIDATION PASS ({len(REQUIRED)}/{len(REQUIRED)} tests + external oracle hashes verified)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
