"""Validate an afib_high_util XSim log and emit summary.csv."""
import argparse
import csv
from pathlib import Path
import re
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "afib_1d"))
import validate_e2e  # noqa: E402

FIELDS = [
    "workload", "mode", "variant", "autotile", "high_util", "cfu_en",
    "total_cycles", "latency_ms_100mhz",
    "dense_sw_cycles", "dense_cfu_cycles", "dense_parity_errors", "cfu_vectors",
    "rtl_mmio_reads", "rtl_mmio_writes",
    "rtl_layers", "rtl_tiles", "rtl_autotile_cycles", "rtl_compute_cycles",
    "rtl_requant_cycles", "rtl_spad_in_cycles", "rtl_spad_out_cycles",
    "rtl_weight_dma_cycles", "rtl_vd_total_cycles",
    "rtl_w_srv_cycles", "rtl_r_srv_cycles",
    "logits", "hash_final",
]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("log", type=Path)
    parser.add_argument("--variant", required=True, choices=("high_util", "high_util_cfu"))
    parser.add_argument("--csv", type=Path)
    args = parser.parse_args()

    text = args.log.read_text(encoding="utf-8", errors="replace")
    if "AFIB_MIN_ERROR" in text or "NEORV32-RTE-PANIC" in text or "END_AFIB_MIN" not in text:
        raise SystemExit("Minimal CNN1 log incomplete or errored")

    min_rows = re.findall(r"^AFIB_MIN_RESULT,(\d+),(-?\d+),(-?\d+),(-?\d+),(\d+)\s*$", text, re.M)
    dense_rows = re.findall(r"^AFIB_DENSE_COMPARE,(\d+),(\d+),(\d+),(\d+)\s*$", text, re.M)
    rtl_counts = re.findall(r"^(?:Note:\s*)?AFIB_RTL_COUNTS,\s*(\d+),\s*(\d+)\s*$", text, re.M)
    rtl_diag = re.findall(
        r"^(?:Note:\s*)?AFIB_RTL_DIAG,\s*(\d+),\s*(\d+),\s*(\d+),\s*(\d+),\s*(\d+),\s*(\d+),\s*(\d+),\s*(\d+),\s*(\d+),\s*(\d+),\s*(\d+)\s*$",
        text, re.M,
    )
    if len(min_rows) != 1 or len(dense_rows) != 1 or not rtl_counts or not rtl_diag:
        raise SystemExit(
            f"Missing markers: min={len(min_rows)} dense={len(dense_rows)} "
            f"counts={len(rtl_counts)} diag={len(rtl_diag)}"
        )

    total, l0, l1, l2, h_final = map(int, min_rows[0])
    dense_sw, dense_cfu, dense_err, cfu_vecs = map(int, dense_rows[0])
    rtl_w, rtl_r = map(int, rtl_counts[-1])
    (
        layers, tiles, at_c, comp_c, req_c,
        spad_in_c, spad_out_c, w_dma_c, vd_tot_c,
        w_srv_c, r_srv_c,
    ) = map(int, rtl_diag[-1])

    _, exp_logits, exp_hfinal, _ = validate_e2e.run_oracle()
    if ([l0, l1, l2], h_final) != (exp_logits, exp_hfinal):
        raise SystemExit(
            f"Oracle mismatch: got logits={[l0, l1, l2]} h={h_final:08x}, "
            f"expected logits={exp_logits} h={exp_hfinal:08x}"
        )
    if dense_err != 0:
        raise SystemExit(f"Dense parity errors: {dense_err}")
    if rtl_w != 405:
        raise SystemExit(f"Expected 405 RTL MMIO writes (682 - 296 weight words + 19 REG_SPAD_W), got {rtl_w}")
    if args.variant == "high_util_cfu" and cfu_vecs != 8:
        raise SystemExit(f"Expected 8 CFU self-test vectors, got {cfu_vecs}")
    if layers != 19 or tiles != 467:
        raise SystemExit(f"Expected 19 layers / 467 tiles, got {layers}/{tiles}")

    csv_path = args.csv or args.log.parent / "summary.csv"
    with csv_path.open("w", newline="", encoding="utf-8") as fh:
        writer = csv.DictWriter(fh, fieldnames=FIELDS)
        writer.writeheader()
        writer.writerow({
            "workload": "CNN1",
            "mode": "minimal",
            "variant": args.variant,
            "autotile": 1,
            "high_util": 1,
            "cfu_en": int(args.variant == "high_util_cfu"),
            "total_cycles": total,
            "latency_ms_100mhz": f"{total / 100_000:.3f}",
            "dense_sw_cycles": dense_sw,
            "dense_cfu_cycles": dense_cfu,
            "dense_parity_errors": dense_err,
            "cfu_vectors": cfu_vecs,
            "rtl_mmio_reads": rtl_r,
            "rtl_mmio_writes": rtl_w,
            "rtl_layers": layers,
            "rtl_tiles": tiles,
            "rtl_autotile_cycles": at_c,
            "rtl_compute_cycles": comp_c,
            "rtl_requant_cycles": req_c,
            "rtl_spad_in_cycles": spad_in_c,
            "rtl_spad_out_cycles": spad_out_c,
            "rtl_weight_dma_cycles": w_dma_c,
            "rtl_vd_total_cycles": vd_tot_c,
            "rtl_w_srv_cycles": w_srv_c,
            "rtl_r_srv_cycles": r_srv_c,
            "logits": f"[{l0},{l1},{l2}]",
            "hash_final": f"{h_final:08x}",
        })

    print(
        f"AFIB_HIGH_UTIL PASS variant={args.variant} total={total} "
        f"dense_sw={dense_sw} dense_cfu={dense_cfu} err={dense_err} "
        f"layers={layers} tiles={tiles} autotile_cyc={at_c} "
        f"comp={comp_c} requant={req_c} spad_in={spad_in_c} spad_out={spad_out_c} "
        f"w_dma={w_dma_c} vd_tot={vd_tot_c} "
        f"RTL_R/W={rtl_r}/{rtl_w} logits={[l0, l1, l2]} h={h_final:08x}"
    )


if __name__ == "__main__":
    main()
