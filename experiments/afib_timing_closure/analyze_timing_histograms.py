"""Quantitative Setup & Hold Slack Histogram analysis: impl-before vs. impl-after."""
import csv
from pathlib import Path
import re
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

HERE = Path(__file__).resolve().parent
OUT = HERE / "results"
CLK_PERIOD_NS = 10.0


def load_slacks(csv_path, group="sys_clk_pin"):
    slacks, levels, delays, skews = [], [], [], []
    with csv_path.open(encoding="utf-8") as fh:
        for r in csv.DictReader(fh):
            if r["group"] != group:
                continue
            slacks.append(float(r["slack_ns"]))
            levels.append(int(r["logic_levels"]))
            delays.append(float(r["datapath_delay_ns"]))
            skews.append(float(r["clock_skew_ns"]))
    return (
        np.array(slacks, dtype=float),
        np.array(levels, dtype=int),
        np.array(delays, dtype=float),
        np.array(skews, dtype=float),
    )


def parse_util_and_meth(impl_dir):
    util = (impl_dir / "utilization-routed.rpt").read_text(encoding="utf-8", errors="replace")
    meth = (impl_dir / "methodology-routed.rpt").read_text(encoding="utf-8", errors="replace")
    def grab(pat):
        m = re.search(pat, util)
        return m.group(1) if m else ""
    t18 = len(re.findall(r"^TIMING-18#\d+", meth, re.M))
    return {
        "lut": grab(r"\|\s*Slice LUTs\s*\|\s*(\d+)"),
        "ff": grab(r"\|\s*Slice Registers\s*\|\s*(\d+)"),
        "bram": grab(r"\|\s*Block RAM Tile\s*\|\s*([\d.]+)"),
        "dsp": grab(r"\|\s*DSPs\s*\|\s*(\d+)"),
        "timing_18": t18,
    }


def summarize(label, impl_dir):
    s_slk, s_lvl, s_dly, s_skw = load_slacks(impl_dir / "setup_slacks.csv")
    h_slk, _, _, h_skw = load_slacks(impl_dir / "hold_slacks.csv")
    info = parse_util_and_meth(impl_dir)
    wns = float(s_slk.min())
    whs = float(h_slk.min())
    fmax_est = 1000.0 / (CLK_PERIOD_NS - wns)
    rec = {
        "stage": label,
        "n_endpoints": len(s_slk),
        "wns_ns": f"{wns:.3f}",
        "fmax_est_mhz": f"{fmax_est:.2f}",
        "setup_p0_1": f"{np.percentile(s_slk, 0.1):.3f}",
        "setup_p1": f"{np.percentile(s_slk, 1.0):.3f}",
        "setup_p5": f"{np.percentile(s_slk, 5.0):.3f}",
        "setup_p50": f"{np.percentile(s_slk, 50.0):.3f}",
        "setup_mean": f"{s_slk.mean():.3f}",
        "setup_std": f"{s_slk.std():.3f}",
        "setup_lt_0_5": int((s_slk < 0.5).sum()),
        "setup_lt_1_0": int((s_slk < 1.0).sum()),
        "setup_max_lvl": int(s_lvl.max()),
        "whs_ns": f"{whs:.3f}",
        "hold_p0_1": f"{np.percentile(h_slk, 0.1):.3f}",
        "hold_p1": f"{np.percentile(h_slk, 1.0):.3f}",
        "hold_p5": f"{np.percentile(h_slk, 5.0):.3f}",
        "hold_p50": f"{np.percentile(h_slk, 50.0):.3f}",
        "hold_mean": f"{h_slk.mean():.3f}",
        "hold_lt_0_05": int((h_slk < 0.05).sum()),
        "hold_lt_0_10": int((h_slk < 0.10).sum()),
        "hold_max_skew": f"{h_skw.max():.3f}",
        "lut": info["lut"],
        "ff": info["ff"],
        "bram": info["bram"],
        "dsp": info["dsp"],
        "timing_18": info["timing_18"],
    }
    return rec, (s_slk, s_lvl, s_dly, s_skw), (h_slk, h_skw)


def main():
    before_dir = OUT / "impl-before"
    after_dir = OUT / "impl-after"
    rec_b, (sb, lb, _, _), (hb, hskwb) = summarize("impl-before", before_dir)
    rec_a, (sa, la, _, _), (ha, hskwa) = summarize("impl-after", after_dir)

    csv_out = OUT / "timing_summary_comparison.csv"
    with csv_out.open("w", newline="", encoding="utf-8") as fh:
        w = csv.DictWriter(fh, fieldnames=list(rec_b.keys()))
        w.writeheader()
        w.writerow(rec_b)
        w.writerow(rec_a)

    fig, axes = plt.subplots(2, 2, figsize=(13.0, 9.2), dpi=180)
    col_b, col_a = "#d62728", "#1f77b4"

    # Panel 1: Full Setup Slack Histogram
    ax = axes[0, 0]
    bins_full = np.linspace(0.0, 10.0, 51)
    ax.hist(sb, bins=bins_full, color=col_b, alpha=0.45, edgecolor="#8b0000", linewidth=0.35,
            label=f"Antes (WNS = +{rec_b['wns_ns']} ns, Fmax ≈ {rec_b['fmax_est_mhz']} MHz)")
    ax.hist(sa, bins=bins_full, color=col_a, alpha=0.50, edgecolor="#0b3d91", linewidth=0.35,
            label=f"Después (WNS = +{rec_a['wns_ns']} ns, Fmax ≈ {rec_a['fmax_est_mhz']} MHz)")
    ax.axvline(float(rec_b["wns_ns"]), color=col_b, ls="--", lw=1.4)
    ax.axvline(float(rec_a["wns_ns"]), color=col_a, ls="-", lw=1.4)
    ax.set_xlabel("Setup Slack (ns) — @ 100 MHz (periodo 10,0 ns)", fontsize=9.5)
    ax.set_ylabel("Cantidad de endpoints", fontsize=9.5)
    ax.set_title(f"1. Distribución completa de Setup Slack\n(N = {len(sb):,} endpoints síncronos sys_clk_pin)", fontsize=10.5, fontweight="bold")
    ax.grid(axis="y", linestyle=":", alpha=0.55)
    ax.legend(loc="upper left", fontsize=7.6, framealpha=0.92)

    # Panel 2: Zoom Critical Setup Tail (0.0 - 2.5 ns)
    ax = axes[0, 1]
    bins_tail = np.linspace(0.0, 2.5, 51)
    ax.hist(sb[sb <= 2.5], bins=bins_tail, color=col_b, alpha=0.50, edgecolor="#8b0000", linewidth=0.4,
            label=f"Antes (<0,5 ns: {rec_b['setup_lt_0_5']} | <1,0 ns: {rec_b['setup_lt_1_0']})")
    ax.hist(sa[sa <= 2.5], bins=bins_tail, color=col_a, alpha=0.55, edgecolor="#0b3d91", linewidth=0.4,
            label=f"Después (<0,5 ns: {rec_a['setup_lt_0_5']} | <1,0 ns: {rec_a['setup_lt_1_0']})")
    ax.axvline(float(rec_b["wns_ns"]), color=col_b, ls="--", lw=1.6, label=f"WNS Antes (+{rec_b['wns_ns']} ns)")
    ax.axvline(float(rec_a["wns_ns"]), color=col_a, ls="-", lw=1.6, label=f"WNS Después (+{rec_a['wns_ns']} ns)")
    ax.axvline(0.5, color="#555555", ls=":", lw=1.1)
    ax.set_xlim(0.0, 2.5)
    ax.set_xlabel("Setup Slack (ns) — Zoom cola crítica [0,0 ; 2,5 ns]", fontsize=9.5)
    ax.set_ylabel("Cantidad de endpoints", fontsize=9.5)
    ax.set_title("2. Zoom de la cola crítica de Setup\n(corrimiento del margen tras romper ruta de 14–17 niveles)", fontsize=10.5, fontweight="bold")
    ax.grid(axis="y", linestyle=":", alpha=0.55)
    ax.legend(loc="upper left", fontsize=7.4, framealpha=0.92)

    # Panel 3: Hold Slack Histogram (0.0 - 0.6 ns)
    ax = axes[1, 0]
    bins_h = np.linspace(0.0, 0.6, 61)
    ax.hist(hb[hb <= 0.6], bins=bins_h, color=col_b, alpha=0.50, edgecolor="#8b0000", linewidth=0.35,
            label=f"Antes (WHS = +{rec_b['whs_ns']} ns | <0,05 ns: {rec_b['hold_lt_0_05']})")
    ax.hist(ha[ha <= 0.6], bins=bins_h, color=col_a, alpha=0.55, edgecolor="#0b3d91", linewidth=0.35,
            label=f"Después (WHS = +{rec_a['whs_ns']} ns | <0,05 ns: {rec_a['hold_lt_0_05']})")
    ax.axvline(0.050, color="#2ca02c", ls=":", lw=1.5, label="Referencia robustez (+0,050 ns)")
    ax.axvline(float(rec_b["whs_ns"]), color=col_b, ls="--", lw=1.5)
    ax.axvline(float(rec_a["whs_ns"]), color=col_a, ls="-", lw=1.5)
    ax.set_xlim(0.0, 0.6)
    ax.set_xlabel("Hold Slack (ns) — Robustez ante desfase de datos/reloj", fontsize=9.5)
    ax.set_ylabel("Cantidad de endpoints", fontsize=9.5)
    ax.set_title("3. Histograma de Hold Slack (0,0 – 0,6 ns)\n(guardband de +60 ps aplicado durante route_design)", fontsize=10.5, fontweight="bold")
    ax.grid(axis="y", linestyle=":", alpha=0.55)
    ax.legend(loc="upper right", fontsize=7.4, framealpha=0.92)

    # Panel 4: Logic Levels vs. Setup Slack scatter
    ax = axes[1, 1]
    rng = np.random.default_rng(42)
    jb = rng.uniform(-0.18, 0.18, size=len(lb))
    ja = rng.uniform(-0.18, 0.18, size=len(la))
    ax.scatter(lb + jb, sb, s=7, alpha=0.22, color=col_b, rasterized=True,
               label=f"Antes (máx. {rec_b['setup_max_lvl']} niveles)")
    ax.scatter(la + ja, sa, s=7, alpha=0.22, color=col_a, rasterized=True,
               label=f"Después (máx. {rec_a['setup_max_lvl']} niveles)")
    ax.axhline(0.0, color="#222222", ls="-", lw=0.9)
    ax.axhline(0.5, color="#555555", ls=":", lw=1.0)
    ax.set_xlabel("Niveles lógicos combinacionales", fontsize=9.5)
    ax.set_ylabel("Setup Slack (ns)", fontsize=9.5)
    ax.set_title("4. Profundidad lógica vs. Setup Slack\n(eliminación de rutas críticas de decodificación AXI)", fontsize=10.5, fontweight="bold")
    ax.grid(True, linestyle=":", alpha=0.5)
    ax.set_ylim(-0.3, 10.0)
    lg = ax.legend(loc="upper right", fontsize=7.8, framealpha=0.92, markerscale=2.5)
    for lh in lg.legend_handles:
        lh.set_alpha(0.9)

    fig.suptitle("Cierre de timing y robustez de Hold — XLR8ML Nivel A (Nexys A7-100T @ 100 MHz)",
                 fontsize=12.8, fontweight="bold", y=0.99)
    fig.tight_layout(rect=[0, 0, 1, 0.965])
    fig.savefig(OUT / "slack_histograms_before_after.png", dpi=180)
    plt.close(fig)

    print("TIMING_HISTOGRAM_ANALYSIS DONE")
    for rec in (rec_b, rec_a):
        print(f"  {rec['stage']}: WNS=+{rec['wns_ns']} ns (Fmax~{rec['fmax_est_mhz']} MHz) "
              f"WHS=+{rec['whs_ns']} ns max_lvl={rec['setup_max_lvl']} "
              f"S<0.5={rec['setup_lt_0_5']} H<0.05={rec['hold_lt_0_05']} "
              f"TIMING-18={rec['timing_18']} LUT={rec['lut']} FF={rec['ff']}")


if __name__ == "__main__":
    main()
