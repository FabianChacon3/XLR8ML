"""Validate Bloque C 1D sliding-window XSim log against Bloque B oracle and summarize crossover."""

import argparse
import csv
from pathlib import Path
import re
import sys

HERE = Path(__file__).resolve().parent
PROFILE_DIR = HERE.parent / "afib_profile"
sys.path.insert(0, str(PROFILE_DIR))
import reference as prof  # noqa: E402


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("log", type=Path)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()

    text = args.log.read_text(encoding="utf-8", errors="replace")
    if "AFIB1D_ERROR" in text or "NEORV32-RTE-PANIC" in text or "AFIB1D_DONE" not in text:
        raise SystemExit("Simulation log reported error or incomplete run.")

    oracle = prof.expected_hashes()
    sweeps = []
    for m in re.findall(
        r"^SWEEP_1D,(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+)\s*$",
        text, re.M,
    ):
        L, c_cyc, ns_cyc, sl_cyc, sc, pc, wc, rc, aw, ww, ns_words, err, h = map(int, m)
        if err != 0:
            raise SystemExit(f"Sweep parity error at L={L}")
        sweeps.append({
            "len_in": L, "c_cycles": c_cyc, "axi_noslide_cycles": ns_cyc,
            "axi_sliding_cycles": sl_cyc, "setup_cycles": sc, "push_cycles": pc,
            "wait_cycles": wc, "read_cycles": rc, "sliding_words_in": aw + ww,
            "noslide_words_in": ns_words,
            "speedup_sliding_vs_c": round(c_cyc / sl_cyc, 2),
            "speedup_sliding_vs_noslide": round(ns_cyc / sl_cyc, 2),
            "hash": f"{h:08x}",
        })
    if len(sweeps) != 10:
        raise SystemExit(f"Expected 10 sweep points, got {len(sweeps)}")

    layers = {}
    for m in re.findall(
        r"^LAYER_1D,(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+)\s*$",
        text, re.M,
    ):
        cid, li, lo, ci, co, st, tot, sc, pc, wc, rc, hc, words_in, h = map(int, m)
        if oracle[("conv", cid)] != h:
            raise SystemExit(f"Layer C{cid} hash mismatch: got {h:08x}, expected {oracle[('conv', cid)]:08x}")
        layers[cid] = {
            "id": cid, "len_in": li, "len_out": lo, "c_in": ci, "c_out": co, "stride": st,
            "hw_total_cycles": tot, "setup_cycles": sc, "push_cycles": pc,
            "wait_cycles": wc, "read_cycles": rc, "core_cycles": hc,
            "words_written": words_in, "hash": f"{h:08x}",
        }
    if len(layers) != 13:
        raise SystemExit(f"Expected 13 AFib Conv1D layers, got {len(layers)}")

    # Compare against Bloque B NEORV32 CPU operators.csv & models_summary.csv
    sw_ops = {int(r["id"]): r for r in csv.DictReader(
        (PROFILE_DIR / "results/xsim-O3/operators.csv").open()) if r["kind"] == "conv1d"}
    sw_models = {r["model"]: r for r in csv.DictReader(
        (PROFILE_DIR / "results/xsim-O3/models_summary.csv").open())}

    for cid, row in layers.items():
        sw_tot = int(sw_ops[cid]["total_cycles"])
        row["sw_total_cycles"] = sw_tot
        row["speedup_vs_sw"] = round(sw_tot / row["hw_total_cycles"], 2)

    specs = {
        "CNN1": [(0, 1), (1, 1), (2, 1), (3, 2), (4, 14)],
        "CNN4": [(0, 1), (1, 1), (2, 1), (3, 2), (4, 6), (5, 1), (6, 1),
                 (7, 6), (8, 1), (9, 1), (10, 6), (11, 1), (12, 1)],
    }
    models_out = []
    for name, spec in specs.items():
        sw_conv = sum(int(sw_ops[i]["total_cycles"]) * n for i, n in spec)
        hw_conv = sum(layers[i]["hw_total_cycles"] * n for i, n in spec)
        sw_all = int(sw_models[name]["total_cycles"])
        non_conv = sw_all - sw_conv
        hw_all = hw_conv + non_conv
        models_out.append({
            "model": name,
            "sw_conv1d_cycles": sw_conv,
            "hw_conv1d_cycles": hw_conv,
            "conv1d_speedup": round(sw_conv / hw_conv, 2),
            "non_conv1d_sw_cycles": non_conv,
            "sw_model_cycles": sw_all,
            "hw_model_cycles": hw_all,
            "e2e_speedup": round(sw_all / hw_all, 2),
            "sw_latency_100mhz_ms": round(sw_all / 100_000.0, 3),
            "hw_latency_100mhz_ms": round(hw_all / 100_000.0, 3),
        })

    if args.output:
        args.output.mkdir(parents=True, exist_ok=True)
        for fname, rows in (
            ("crossover_1d.csv", sweeps),
            ("afib_conv1d_layers.csv", [layers[i] for i in range(13)]),
            ("afib_models_accelerated.csv", models_out),
        ):
            with (args.output / fname).open("w", encoding="utf-8", newline="") as f:
                w = csv.DictWriter(f, fieldnames=list(rows[0].keys()), lineterminator="\n")
                w.writeheader()
                w.writerows(rows)

    print("1D Crossover Sweep:")
    for r in sweeps:
        print(r)
    print("AFib Models Accelerated:")
    for r in models_out:
        print(r)


if __name__ == "__main__":
    main()
