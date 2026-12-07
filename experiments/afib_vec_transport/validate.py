"""Validate one AFib Vec-transport XSim log and emit its cycle/transaction CSV."""
import argparse
import csv
from collections import Counter
from pathlib import Path
import re
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "afib_1d"))
import validate_e2e  # noqa: E402

KIND = {
    0: "conv1d",
    1: "maxpool",
    2: "avgpool",
    3: "preact_relu",
    4: "residual_add",
    5: "dense",
}
EXPECTED_COUNTS = {0: 19, 1: 9, 2: 8, 3: 9, 4: 9, 5: 1}
OP_RE = re.compile(r"^AFIB_OP,((?:\d+,){15}\d+)\s*$", re.M)
CSV_FIELDS = [
    "workload", "scope", "variant", "operation", "index", "length", "channels", "stride",
    "total_cycles", "setup_cycles", "move_in_cycles", "move_out_wait_compute_cycles",
    "core_cycles", "other_cycles", "mmio_reads", "mmio_writes", "polls", "hash", "parity_errors",
]


def validate_cnn4(args, text):
    rows = re.findall(r"^AFIB_CNN4_ADD4,((?:\d+,){9}\d+)\s*$", text, re.M)
    if len(rows) != 1 or "END_AFIB_CNN4" not in text:
        raise SystemExit("Missing CNN4 operator result")
    total, setup, move_in, move_out, other, reads, writes, hash_value, errors, _ = map(int, rows[0].split(","))
    if errors != 0 or hash_value != 0x0AF3B3CD:
        raise SystemExit(f"CNN4 parity mismatch: errors={errors}, hash={hash_value:08x}")
    sw_mmio = re.findall(r"^AFIB_MMIO_SW,(\d+),(\d+),(\d+),(\d+)\s*$", text, re.M)
    rtl_mmio = re.findall(r"^(?:Note:\s*)?AFIB_RTL_COUNTS,\s*(\d+),\s*(\d+)\s*$", text, re.M)
    if len(sw_mmio) != 1 or not rtl_mmio:
        raise SystemExit("Missing CNN4 MMIO counters")
    sw_r, sw_w, verify_r, verify_w = map(int, sw_mmio[0])
    rtl_w, rtl_r = map(int, rtl_mmio[0])
    if (sw_r, sw_w) != (rtl_r, rtl_w):
        raise SystemExit(f"CNN4 MMIO mismatch: SW R/W={sw_r}/{sw_w}, RTL R/W={rtl_r}/{rtl_w}")
    if (reads + verify_r != sw_r) or (writes + verify_w != sw_w):
        raise SystemExit("CNN4 chosen/verification MMIO split does not reconcile")
    extra = re.findall(r"^AFIB_CNN4_EXTRA,(\d+),(\d+)\s*$", text, re.M)
    core_c, polls_c = map(int, extra[0]) if extra else (0, 0)
    csv_path = args.csv or args.log.parent / "cycles.csv"
    with csv_path.open("w", newline="", encoding="utf-8") as fh:
        writer = csv.DictWriter(fh, fieldnames=CSV_FIELDS)
        writer.writeheader()
        writer.writerow({
            "workload": "CNN4", "scope": "operator", "variant": args.variant,
            "operation": "residual_add", "index": 4, "length": 65, "channels": 16, "stride": 1,
            "total_cycles": total, "setup_cycles": setup, "move_in_cycles": move_in,
            "move_out_wait_compute_cycles": move_out, "core_cycles": core_c, "other_cycles": other,
            "mmio_reads": reads, "mmio_writes": writes, "polls": polls_c,
            "hash": f"{hash_value:08x}", "parity_errors": errors,
        })
    print(f"AFIB_VEC_VALIDATION PASS CNN4 operator=residual_add[65,16] parity=0 hash={hash_value:08x}")


def validate_minimal(args, text):
    if "AFIB_MIN_ERROR" in text or "NEORV32-RTE-PANIC" in text or "END_AFIB_MIN" not in text:
        raise SystemExit("Minimal CNN1 log incomplete or errored")
    rows = re.findall(r"^AFIB_MIN_RESULT,(\d+),(-?\d+),(-?\d+),(-?\d+),(\d+)\s*$", text, re.M)
    rtl_mmio = re.findall(r"^(?:Note:\s*)?AFIB_RTL_COUNTS,\s*(\d+),\s*(\d+)\s*$", text, re.M)
    if len(rows) != 1 or not rtl_mmio:
        raise SystemExit("Missing minimal CNN1 result or RTL MMIO counts")
    total, l0, l1, l2, h_final = map(int, rows[0])
    rtl_w, rtl_r = map(int, rtl_mmio[-1])
    _, exp_logits, exp_hfinal, _ = validate_e2e.run_oracle()
    if ([l0, l1, l2], h_final) != (exp_logits, exp_hfinal):
        raise SystemExit(
            f"Minimal CNN1 oracle mismatch: got logits={[l0,l1,l2]} h={h_final}, "
            f"expected logits={exp_logits} h={exp_hfinal}"
        )
    exp_writes = {"c_pure": 0, "cpu": 953, "mmio": 14386, "dmem": 1130}[args.variant]
    if rtl_w != exp_writes:
        raise SystemExit(f"Minimal CNN1 RTL write mismatch for {args.variant}: got {rtl_w}, expected {exp_writes}")
    if args.variant == "c_pure" and rtl_r != 0:
        raise SystemExit(f"Expected 0 RTL reads for c_pure, got {rtl_r}")
    csv_path = args.csv or args.log.parent / "minimal.csv"
    with csv_path.open("w", newline="", encoding="utf-8") as fh:
        fields = ["workload", "mode", "variant", "total_cycles", "latency_ms_100mhz",
                  "rtl_mmio_reads", "rtl_mmio_writes", "logits", "hash_final"]
        writer = csv.DictWriter(fh, fieldnames=fields)
        writer.writeheader()
        writer.writerow({
            "workload": "CNN1", "mode": "minimal", "variant": args.variant,
            "total_cycles": total, "latency_ms_100mhz": f"{total / 100_000:.3f}",
            "rtl_mmio_reads": rtl_r, "rtl_mmio_writes": rtl_w,
            "logits": f"[{l0},{l1},{l2}]", "hash_final": f"{h_final:08x}",
        })
    print(
        f"AFIB_MIN_VALIDATION PASS variant={args.variant} cycles={total} "
        f"({total/100_000:.2f} ms @ 100MHz) logits={[l0,l1,l2]} h={h_final:08x} "
        f"RTL_R/W={rtl_r}/{rtl_w} csv={csv_path}"
    )


def validate_sweep(args, text):
    if "NEORV32-RTE-PANIC" in text or "END_AFIB_SWEEP" not in text:
        raise SystemExit("Sweep log incomplete or errored")
    rows = re.findall(
        r"^AFIB_SWEEP,(residual_add|preact_relu),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+)\s*$",
        text, re.M,
    )
    totals = re.findall(r"^AFIB_SWEEP_TOTAL,(\d+),(\d+),(\d+)\s*$", text, re.M)
    rtl_mmio = re.findall(r"^(?:Note:\s*)?AFIB_RTL_COUNTS,\s*(\d+),\s*(\d+)\s*$", text, re.M)
    if len(rows) != 46 or len(totals) != 1 or not rtl_mmio:
        raise SystemExit(f"Incomplete sweep: rows={len(rows)}, totals={len(totals)}, rtl={len(rtl_mmio)}")
    exp_r, exp_w, total_err = map(int, totals[0])
    rtl_w, rtl_r = map(int, rtl_mmio[-1])
    if total_err != 0:
        raise SystemExit(f"Sweep parity errors: {total_err}")
    if (exp_r, exp_w) != (rtl_r, rtl_w):
        raise SystemExit(f"Sweep MMIO mismatch: expected R/W={exp_r}/{exp_w}, RTL R/W={rtl_r}/{rtl_w}")
    csv_path = args.csv or args.log.parent / "sweep.csv"
    fields = [
        "operation", "length", "channels", "bytes",
        "cpu_cycles", "mmio_cycles", "dmem_cycles", "dmem_core_cycles",
        "mmio_reads", "mmio_writes", "dmem_reads", "dmem_writes",
        "mmio_parity_errors", "dmem_parity_errors", "hash", "winner",
    ]
    with csv_path.open("w", newline="", encoding="utf-8") as fh:
        writer = csv.DictWriter(fh, fieldnames=fields)
        writer.writeheader()
        for r in rows:
            op = r[0]
            length, ch, nbytes, c_cpu, c_mmio, c_dmem, c_core, mr, mw, dr, dw, em, ed, h = map(int, r[1:])
            if em != 0 or ed != 0:
                raise SystemExit(f"Parity error on {op}({length},{ch}): mmio={em} dmem={ed}")
            if op == "residual_add" and length == 65 and ch == 16 and h != 0x0AF3B3CD:
                raise SystemExit(f"CNN4 residual_add hash mismatch in sweep: {h:08x}")
            best = min((c_cpu, "cpu"), (c_mmio, "mmio"), (c_dmem, "dmem"))[1]
            writer.writerow({
                "operation": op, "length": length, "channels": ch, "bytes": nbytes,
                "cpu_cycles": c_cpu, "mmio_cycles": c_mmio, "dmem_cycles": c_dmem,
                "dmem_core_cycles": c_core, "mmio_reads": mr, "mmio_writes": mw,
                "dmem_reads": dr, "dmem_writes": dw,
                "mmio_parity_errors": em, "dmem_parity_errors": ed,
                "hash": f"{h:08x}", "winner": best,
            })
    print(f"AFIB_SWEEP_VALIDATION PASS points={len(rows)} parity=0 RTL_R/W={rtl_r}/{rtl_w} csv={csv_path}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("log", type=Path)
    parser.add_argument("--variant", required=True, choices=("c_pure", "cpu", "mmio", "dmem"))
    parser.add_argument("--workload", default="CNN1", choices=("CNN1", "CNN4", "SWEEP"))
    parser.add_argument("--minimal", action="store_true")
    parser.add_argument("--csv", type=Path)
    args = parser.parse_args()
    text = args.log.read_text(encoding="utf-8", errors="replace")
    if args.workload == "SWEEP":
        validate_sweep(args, text)
        return
    if args.workload == "CNN4":
        validate_cnn4(args, text)
        return
    if args.minimal:
        validate_minimal(args, text)
        return
    validate_e2e.validate_log(args.log)

    raw_ops = OP_RE.findall(text)
    if len(raw_ops) != 55:
        raise SystemExit(f"Expected 55 operation records, found {len(raw_ops)}")
    ops = [list(map(int, row.split(","))) for row in raw_ops]
    counts = Counter(row[0] for row in ops)
    if counts != Counter(EXPECTED_COUNTS):
        raise SystemExit(f"Unexpected operation inventory: {dict(counts)}")

    parity = re.findall(r"^AFIB_PARITY,(\d+)\s*$", text, re.M)
    if parity != ["0"]:
        raise SystemExit(f"Vector byte-parity failed: {parity}")
    sw_mmio = re.findall(r"^AFIB_MMIO_SW,(\d+),(\d+),(\d+),(\d+)\s*$", text, re.M)
    rtl_mmio = re.findall(r"^(?:Note:\s*)?AFIB_RTL_COUNTS,\s*(\d+),\s*(\d+)\s*$", text, re.M)
    if len(sw_mmio) != 1 or not rtl_mmio:
        raise SystemExit("Missing software or RTL MMIO counters")
    sw_r, sw_w, verify_r, verify_w = map(int, sw_mmio[0])
    rtl_w, rtl_r = map(int, rtl_mmio[-1])
    if (sw_r, sw_w) != (rtl_r, rtl_w):
        raise SystemExit(f"MMIO mismatch: SW R/W={sw_r}/{sw_w}, RTL R/W={rtl_r}/{rtl_w}")

    result = re.findall(
        r"^AFIB_E2E_RESULT,(\d+),(\d+),(\d+),(-?\d+),(-?\d+),(-?\d+),(\d+),(\d+)\s*$",
        text,
        re.M,
    )
    if len(result) != 1:
        raise SystemExit("Missing E2E result")
    total, conv, non_conv, *_ = map(int, result[0])
    csv_path = args.csv or args.log.parent / "cycles.csv"
    with csv_path.open("w", newline="", encoding="utf-8") as fh:
        writer = csv.DictWriter(fh, fieldnames=CSV_FIELDS)
        writer.writeheader()
        for row in ops:
            kind, index, length, channels, stride, cycles, setup, move_in, move_out, core, other, reads, writes, polls, hash_value, errors = row
            writer.writerow({
                "workload": "CNN1", "scope": "operator", "variant": args.variant,
                "operation": KIND[kind], "index": index, "length": length, "channels": channels,
                "stride": stride, "total_cycles": cycles, "setup_cycles": setup,
                "move_in_cycles": move_in, "move_out_wait_compute_cycles": move_out,
                "core_cycles": core, "other_cycles": other, "mmio_reads": reads,
                "mmio_writes": writes, "polls": polls, "hash": f"{hash_value:08x}",
                "parity_errors": errors,
            })
        writer.writerow({
            "workload": "CNN1", "scope": "inference", "variant": args.variant,
            "operation": "e2e", "index": "", "length": "", "channels": "", "stride": "",
            "total_cycles": total, "setup_cycles": conv, "move_in_cycles": "",
            "move_out_wait_compute_cycles": "", "core_cycles": "", "other_cycles": non_conv,
            "mmio_reads": sum(row[11] for row in ops),
            "mmio_writes": sum(row[12] for row in ops),
            "polls": sum(row[13] for row in ops), "hash": "", "parity_errors": 0,
        })
    chosen_r = sum(row[11] for row in ops)
    chosen_w = sum(row[12] for row in ops)
    if (chosen_r + verify_r != sw_r) or (chosen_w + verify_w != sw_w):
        raise SystemExit("Chosen/verification MMIO split does not reconcile")
    print(
        f"AFIB_VEC_VALIDATION PASS operations={len(ops)} parity=0 "
        f"MMIO_R/W={sw_r}/{sw_w} chosen_R/W={chosen_r}/{chosen_w} csv={csv_path}"
    )


if __name__ == "__main__":
    main()
