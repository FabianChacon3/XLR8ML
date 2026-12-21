"""Consolidate simulation, code size, P&R, timing, and DRC metrics from neorv32_isa_explore."""
from __future__ import annotations

import csv
import json
import re
from pathlib import Path

HERE = Path(__file__).resolve().parent
RESULTS = HERE / "results"
ORDER = [
    "N0_rv32i",
    "N1_rv32im_slow",
    "N2_rv32im_fast1",
    "N3_rv32im_fast2",
    "N4_rv32imc",
    "N5_bitmanip",
    "N6_prod_xcfu",
    "N7_zfinx",
]


def parse_util(path: Path) -> dict[str, str]:
    txt = path.read_text(encoding="utf-8", errors="replace")
    out = {"lut": "", "ff": "", "bram": "", "dsp": ""}
    m = re.search(r"\|\s*Slice LUTs\s*\|\s*(\d+)\s*\|", txt)
    if m:
        out["lut"] = m.group(1)
    m = re.search(r"\|\s*Slice Registers\s*\|\s*(\d+)\s*\|", txt)
    if m:
        out["ff"] = m.group(1)
    m = re.search(r"\|\s*Block RAM Tile\s*\|\s*([0-9.]+)\s*\|", txt)
    if m:
        out["bram"] = m.group(1)
    m = re.search(r"\|\s*DSPs\s*\|\s*(\d+)\s*\|", txt)
    if m:
        out["dsp"] = m.group(1)
    return out


def parse_timing(path: Path) -> dict[str, float | None]:
    txt = path.read_text(encoding="utf-8", errors="replace")
    m = re.search(
        r"Design Timing Summary.*?WNS\(ns\).*?\n\s*-+\s+-+.*?\n\s*([+-]?[0-9.]+)\s+[+-]?[0-9.]+\s+\d+\s+\d+\s+([+-]?[0-9.]+)",
        txt,
        re.S,
    )
    if not m:
        return {"wns": None, "whs": None, "fmax": None}
    wns = float(m.group(1))
    whs = float(m.group(2))
    period = 10.0 - wns
    fmax = 1000.0 / period if period > 0 else None
    return {"wns": wns, "whs": whs, "fmax": round(fmax, 2) if fmax else None}


def parse_drc_dpop(path: Path) -> tuple[int, int]:
    if not path.exists():
        return (0, 0)
    txt = path.read_text(encoding="utf-8", errors="replace")
    dpop1 = len(re.findall(r"DPOP-1#", txt))
    dpop2 = len(re.findall(r"DPOP-2#", txt))
    return (dpop1, dpop2)


def main() -> int:
    rows = []
    for cfg in ORDER:
        d = RESULTS / cfg
        if not d.exists():
            continue
        row: dict[str, object] = {"config": cfg}

        # firmware size
        sz = d / "firmware-size.txt"
        if sz.exists():
            m = re.search(r"^\s*(\d+)\s+(\d+)\s+(\d+)\s+(\d+)", sz.read_text(), re.M)
            if m:
                row["text_B"] = int(m.group(1))
                row["data_B"] = int(m.group(2))
                row["bss_B"] = int(m.group(3))

        # isa counts
        ic = d / "isa_counts.txt"
        if ic.exists():
            for ln in ic.read_text().splitlines():
                if "=" in ln:
                    k, v = ln.split("=", 1)
                    row[k] = v

        # simulation log
        sl = d / "simulation.log"
        if sl.exists():
            st = sl.read_text(encoding="utf-8", errors="replace")
            row["sim_done"] = 1 if "EXPLORE_END" in st else 0
            m_isa = re.search(r"EXPLORE_ISA,misa=(0x[0-9a-f]+),mxisa=(0x[0-9a-f]+)", st)
            if m_isa:
                row["misa"] = m_isa.group(1)
                row["mxisa"] = m_isa.group(2)
            total_cyc = 0
            all_ok = 1
            for kname in ("K1_zscore", "K2_dense", "K3_conv1d_sw", "K4_vec_sw"):
                mk = re.search(rf"EXPLORE_K,{kname},cycles=(\d+),instret=(\d+),hash=(0x[0-9a-f]+),ok=(\d+)", st)
                if mk:
                    cyc = int(mk.group(1))
                    ins = int(mk.group(2))
                    ok = int(mk.group(4))
                    row[f"{kname}_cyc"] = cyc
                    row[f"{kname}_ins"] = ins
                    row[f"{kname}_ok"] = ok
                    total_cyc += cyc
                    all_ok &= ok
                else:
                    all_ok = 0
            row["total_k1_k4_cyc"] = total_cyc if row.get("sim_done") == 1 else ""
            row["all_ok"] = all_ok
            row["note"] = "ok" if (row.get("sim_done") == 1 and all_ok == 1) else (
                "K1_only_90ms_cap" if row.get("K1_zscore_ok") == 1 else "incomplete"
            )
            mf = re.search(r"EXPLORE_FP32,cycles=(\d+),instret=(\d+),var_int=(\d+)", st)
            if mf:
                row["K5_fp32_cyc"] = int(mf.group(1))
                row["K5_fp32_ins"] = int(mf.group(2))
                row["K5_fp32_var"] = int(mf.group(3))

        # utilization & timing
        ur = d / "utilization-routed.rpt"
        if ur.exists():
            row.update(parse_util(ur))
        tr = d / "timing-routed.rpt"
        if tr.exists():
            row.update(parse_timing(tr))
        dpop1, dpop2 = parse_drc_dpop(d / "drc-routed.rpt")
        row["drc_dpop1"] = dpop1
        row["drc_dpop2"] = dpop2

        rows.append(row)

    fieldnames = [
        "config", "march", "lib", "misa", "mxisa",
        "text_B", "data_B", "bss_B",
        "ext_c_16bit", "ext_zba", "ext_zbb", "ext_zicond", "ext_xcfu", "ext_zfinx",
        "sim_done", "all_ok", "note",
        "K1_zscore_cyc", "K1_zscore_ins", "K1_zscore_ok",
        "K2_dense_cyc", "K2_dense_ins", "K2_dense_ok",
        "K3_conv1d_sw_cyc", "K3_conv1d_sw_ins", "K3_conv1d_sw_ok",
        "K4_vec_sw_cyc", "K4_vec_sw_ins", "K4_vec_sw_ok",
        "total_k1_k4_cyc",
        "K5_fp32_cyc", "K5_fp32_ins", "K5_fp32_var",
        "lut", "ff", "bram", "dsp",
        "wns", "whs", "fmax", "drc_dpop1", "drc_dpop2",
    ]
    csv_path = RESULTS / "summary.csv"
    with csv_path.open("w", newline="", encoding="utf-8") as fh:
        w = csv.DictWriter(fh, fieldnames=fieldnames)
        w.writeheader()
        for r in rows:
            w.writerow(r)
    print(f"Wrote {csv_path} ({len(rows)} configs)")

    # Generate 2x2 comparison figure if matplotlib is available
    try:
        import matplotlib
        matplotlib.use("Agg")
        import matplotlib.pyplot as plt
        import numpy as np

        labels = [
            "N0\n(solo K1*)" if r["config"] == "N0_rv32i" else r["config"].replace("_", "\n")
            for r in rows
        ]
        x = np.arange(len(rows))

        fig, axes = plt.subplots(2, 2, figsize=(13.5, 9.2))
        fig.suptitle("Exploración ISA y Microarquitectura de NEORV32 (6232d44c) en Nexys A7-100T @ 100 MHz",
                     fontsize=13, fontweight="bold")

        # (1) Stacked cycles K1..K4 (cap y-axis cleanly or show full with annotation)
        ax = axes[0, 0]
        k1 = np.array([int(r.get("K1_zscore_cyc", 0) or 0) for r in rows]) / 1e3
        k2 = np.array([int(r.get("K2_dense_cyc", 0) or 0) for r in rows]) / 1e3
        k3 = np.array([int(r.get("K3_conv1d_sw_cyc", 0) or 0) for r in rows]) / 1e3
        k4 = np.array([int(r.get("K4_vec_sw_cyc", 0) or 0) for r in rows]) / 1e3
        ax.bar(x, k1, label="K1 z-score", color="#2b6cb0")
        ax.bar(x, k2, bottom=k1, label="K2 Dense(1026→3)", color="#ed8936")
        ax.bar(x, k3, bottom=k1 + k2, label="K3 Conv1D SW", color="#38a169")
        ax.bar(x, k4, bottom=k1 + k2 + k3, label="K4 Vec SW", color="#805ad5")
        ax.set_xticks(x)
        ax.set_xticklabels(labels, fontsize=7.5)
        ax.set_ylabel("Ciclos (miles)")
        ax.set_title("A. Ciclos por carga real (K1–K4, -O3)")
        ax.set_ylim(0, 3000)
        if k1[0] > 3000:
            ax.annotate(f"N0 solo K1*\n{k1[0]/1e3:.2f} M cic\n(24,1× N2)",
                        xy=(0, 2950), xytext=(0.45, 2250),
                        fontsize=7.5, fontweight="bold", color="#c53030",
                        bbox=dict(boxstyle="round,pad=0.25", fc="#fff5f5", ec="#c53030", lw=0.8),
                        arrowprops=dict(arrowstyle="->", color="#c53030", lw=1.0))
        ax.grid(axis="y", alpha=0.3)
        ax.legend(fontsize=8, loc="upper right")

        # (2) LUT vs Total cycles (Pareto for N1..N7; annotate N0 explicitly)
        ax = axes[0, 1]
        colors = ["#718096", "#a0aec0", "#2b6cb0", "#3182ce", "#38a169", "#dd6b20", "#c53030", "#805ad5"]
        for i, r in enumerate(rows):
            lut_v = int(r.get("lut", 0) or 0)
            tot_s = r.get("total_k1_k4_cyc", "")
            if lut_v > 0 and tot_s != "":
                tot_k = int(tot_s) / 1e3
                ax.scatter(lut_v, tot_k, s=110, color=colors[i % len(colors)], edgecolor="black", zorder=3)
                dx, dy = (6, 4)
                if r["config"] == "N3_rv32im_fast2":
                    dx, dy = (6, 8)
                elif r["config"] == "N2_rv32im_fast1":
                    dx, dy = (-24, -14)
                elif r["config"] == "N7_zfinx":
                    dx, dy = (-18, 8)
                ax.annotate(r["config"].split("_")[0], (lut_v, tot_k), textcoords="offset points",
                            xytext=(dx, dy), fontsize=8.5, fontweight="bold")
        ax.text(0.98, 0.95, "*N0 (RV32I): 1.286 LUT, 0 DSP\nsolo K1 = 7,38 M cic (24,1× N2)\nfuera de escala K1–K4",
                transform=ax.transAxes, ha="right", va="top", fontsize=7.5, color="#c53030",
                bbox=dict(boxstyle="round,pad=0.3", fc="#fff5f5", ec="#c53030", lw=0.8))
        ax.set_xlabel("Slice LUTs (SoC NEORV32 64K/64K)")
        ax.set_ylabel("Total K1–K4 (kciclos)")
        ax.set_title("B. Compromiso Área (LUT) vs. Latencia SW (N1–N7)")
        ax.grid(True, alpha=0.3)

        # (3) .text code size (IMEM) vs LUT
        ax = axes[1, 0]
        texts = [int(r.get("text_B", 0) or 0) / 1024.0 for r in rows]
        bars = ax.bar(x, texts, color="#4a5568")
        for i, b in enumerate(bars):
            ax.text(b.get_x() + b.get_width() / 2, b.get_height() + 0.3, f"{texts[i]:.1f}K",
                    ha="center", va="bottom", fontsize=7.5)
        ax.set_xticks(x)
        ax.set_xticklabels(labels, fontsize=7.5)
        ax.set_ylabel("Sección .text (KiB)")
        ax.set_title("C. Tamaño de código en IMEM (64 KiB disp.)")
        ax.grid(axis="y", alpha=0.3)

        # (4) f_max and DRC DPOP
        ax = axes[1, 1]
        fmaxs = [float(r.get("fmax") or 0.0) for r in rows]
        dpops = [int(r.get("drc_dpop1", 0)) + int(r.get("drc_dpop2", 0)) for r in rows]
        b1 = ax.bar(x - 0.18, fmaxs, width=0.36, color="#2f855a", label="f_max (MHz)")
        ax.axhline(100.0, color="#c53030", linestyle="--", linewidth=1, label="100 MHz obj.")
        ax.set_xticks(x)
        ax.set_xticklabels(labels, fontsize=7.5)
        ax.set_ylabel("f_max estimada (MHz)")
        ax.set_ylim(0, max(135, max(fmaxs, default=120) * 1.15))
        ax.set_title("D. Frecuencia máxima posruteo y avisos DRC DPOP-1/2")
        ax.grid(axis="y", alpha=0.3)
        ax2 = ax.twinx()
        ax2.plot(x + 0.18, dpops, "o-", color="#dd6b20", linewidth=1.6, label="DRC DPOP-1/2")
        ax2.set_ylabel("Avisos DPOP-1/2", color="#dd6b20")
        ax2.tick_params(axis="y", labelcolor="#dd6b20")
        ax2.set_ylim(-0.5, max(6, max(dpops, default=4) + 2))
        h1, l1 = ax.get_legend_handles_labels()
        h2, l2 = ax2.get_legend_handles_labels()
        ax.legend(h1 + h2, l1 + l2, fontsize=8, loc="upper left")

        plt.tight_layout(rect=[0, 0, 1, 0.95])
        fig_path = RESULTS / "neorv32_isa_tradeoff.png"
        fig.savefig(fig_path, dpi=150)
        plt.close(fig)
        print(f"Wrote {fig_path}")
    except Exception as exc:
        print(f"Plot skipped: {exc}")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
