"""Empirical Roofline & full causal ablation analysis for afib_high_util (Level A)."""
import csv
from pathlib import Path
import re
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.lines import Line2D

HERE = Path(__file__).resolve().parent
REPO = HERE.parent.parent
OUT = HERE / "results"
CLK_HZ = 100_000_000.0
DDR_CLK_HZ = 1e12 / 12307.0


def read_single_csv(path):
    with path.open(encoding="utf-8") as fh:
        return next(csv.DictReader(fh))


def read_csv_rows(path):
    with path.open(encoding="utf-8") as fh:
        return list(csv.DictReader(fh))


def parse_impl(impl_dir):
    util_p = impl_dir / "utilization-routed.rpt"
    tim_p = impl_dir / "timing-routed.rpt"
    if not util_p.exists() or not tim_p.exists():
        return {"lut": "", "ff": "", "bram": "", "dsp": "", "wns": "", "whs": ""}
    util = util_p.read_text(encoding="utf-8", errors="replace")
    tim = tim_p.read_text(encoding="utf-8", errors="replace")
    m_lut = re.search(r"\|\s*Slice LUTs\s*\|\s*(\d+)", util)
    m_ff = re.search(r"\|\s*Slice Registers\s*\|\s*(\d+)", util)
    m_bram = re.search(r"\|\s*Block RAM Tile\s*\|\s*([\d.]+)", util)
    m_dsp = re.search(r"\|\s*DSPs\s*\|\s*(\d+)", util)
    m_tim = re.search(r"^\s*([-+]?\d+\.\d+)\s+[-+]?\d+\.\d+\s+\d+\s+\d+\s+([-+]?\d+\.\d+)", tim, re.M)
    return {
        "lut": m_lut.group(1) if m_lut else "",
        "ff": m_ff.group(1) if m_ff else "",
        "bram": m_bram.group(1) if m_bram else "",
        "dsp": m_dsp.group(1) if m_dsp else "",
        "wns": m_tim.group(1) if m_tim else "",
        "whs": m_tim.group(2) if m_tim else "",
    }


def main():
    OUT.mkdir(parents=True, exist_ok=True)

    min_c_pure = read_single_csv(REPO / "experiments/afib_vec_transport/results/minimal-c-pure-clean/minimal.csv")
    min_cpu = read_single_csv(REPO / "experiments/afib_vec_transport/results/minimal-cpu-clean/minimal.csv")
    min_mmio = read_single_csv(REPO / "experiments/afib_vec_transport/results/minimal-mmio-clean/minimal.csv")
    min_dmem = read_single_csv(REPO / "experiments/afib_vec_transport/results/minimal-dmem-clean/minimal.csv")
    rf_base = read_single_csv(REPO / "experiments/afib_roofline_cfu/results/sim-dmem-baseline/summary.csv")
    rf_cfu = read_single_csv(REPO / "experiments/afib_roofline_cfu/results/sim-dmem-cfu/summary.csv")
    at_only = read_single_csv(REPO / "experiments/afib_autotile_cfu/results/sim-autotile/summary.csv")
    at_cfu = read_single_csv(REPO / "experiments/afib_autotile_cfu/results/sim-autotile-cfu/summary.csv")
    hu_only = read_single_csv(OUT / "sim-high-util/summary.csv")
    hu_cfu = read_single_csv(OUT / "sim-high-util-cfu/summary.csv")

    vec_sum = {r["variant"]: r for r in read_csv_rows(REPO / "experiments/afib_vec_transport/results/summary.csv") if r["workload"] == "CNN1"}
    dmem_ops = read_csv_rows(REPO / "experiments/afib_vec_transport/results/dmem-final/cycles.csv")
    vww_int32 = read_single_csv(REPO / "experiments/vww_axi/results/vww-k8-b576-O3-fa429a94a0/summary.csv")
    vww_int8 = read_single_csv(REPO / "experiments/vww_axi/results/vww-k8-b576-O3-packed-int8-pipelined-6dccefca2e/summary.csv")
    vww_cfu16 = read_single_csv(REPO / "experiments/vww_axi/results/vww-k8-b16-O3-cfu-ab604b060e/summary.csv")
    ddr_rows = read_csv_rows(REPO / "experiments/ddr2_burst_dma/results/sim-5c69987934/transfers.csv")
    ddr_rd_1k = next(r for r in ddr_rows if r["single_beat"] == "0" and r["to_ddr"] == "0" and int(r["bytes"]) == 1024)
    echo_candidates = list((REPO / "experiments/axi_echo/results").rglob("summary.csv"))
    echo_rows = {int(r["bytes_per_direction"]): r for r in read_csv_rows(echo_candidates[0])} if echo_candidates else {}

    impl_c = parse_impl(REPO / "experiments/afib_vec_transport/results/dmem-impl")
    impl_cfu = parse_impl(REPO / "experiments/afib_roofline_cfu/results/impl-dmem-cfu")
    impl_at = parse_impl(REPO / "experiments/afib_autotile_cfu/results/impl-autotile-cfu")
    impl_hu = parse_impl(OUT / "impl-high-util-cfu")

    c_pure_cyc = int(min_c_pure["total_cycles"])
    c_dmem_cyc = int(min_dmem["total_cycles"])

    # ---- 1. Causal Ablation Summary CSV ----
    ablation = [
        ("C puro (NEORV32 -O3)", c_pure_cyc, 0, 0, {}, "minimal-c-pure-clean"),
        ("A: Conv1D SPAD + Vec CPU", int(min_cpu["total_cycles"]), int(min_cpu["rtl_mmio_reads"]), int(min_cpu["rtl_mmio_writes"]), {}, "minimal-cpu-clean"),
        ("B: Conv1D SPAD + Vec MMIO", int(min_mmio["total_cycles"]), int(min_mmio["rtl_mmio_reads"]), int(min_mmio["rtl_mmio_writes"]), {}, "minimal-mmio-clean"),
        ("C: Conv1D SPAD + Vec DMEM", c_dmem_cyc, int(min_dmem["rtl_mmio_reads"]), int(min_dmem["rtl_mmio_writes"]), impl_c, "minimal-dmem-clean / dmem-impl"),
        ("C + diag (baseline jal)", int(rf_base["total_cycles"]), int(rf_base["rtl_mmio_reads"]), int(rf_base["rtl_mmio_writes"]), impl_c, "sim-dmem-baseline"),
        ("C + Xcfu dot4 (c/ divu*)", int(rf_cfu["total_cycles"]), int(rf_cfu["rtl_mmio_reads"]), int(rf_cfu["rtl_mmio_writes"]), impl_cfu, "sim-dmem-cfu / impl-dmem-cfu"),
        ("C + AutoTile (sin CFU)", int(at_only["total_cycles"]), int(at_only["rtl_mmio_reads"]), int(at_only["rtl_mmio_writes"]), {}, "sim-autotile"),
        ("C + AutoTile + Xcfu dot4", int(at_cfu["total_cycles"]), int(at_cfu["rtl_mmio_reads"]), int(at_cfu["rtl_mmio_writes"]), impl_at, "sim-autotile-cfu / impl-autotile-cfu"),
        ("C + HighUtil (sin CFU)", int(hu_only["total_cycles"]), int(hu_only["rtl_mmio_reads"]), int(hu_only["rtl_mmio_writes"]), {}, "sim-high-util"),
        ("C + HighUtil + Xcfu dot4", int(hu_cfu["total_cycles"]), int(hu_cfu["rtl_mmio_reads"]), int(hu_cfu["rtl_mmio_writes"]), impl_hu, "sim-high-util-cfu / impl-high-util-cfu"),
    ]
    with (OUT / "ablation_summary.csv").open("w", newline="", encoding="utf-8") as fh:
        w = csv.writer(fh)
        w.writerow(["variant", "total_cycles", "latency_ms_100mhz", "speedup_vs_c_pure", "speedup_vs_var_c",
                    "rtl_mmio_reads", "rtl_mmio_writes", "lut", "ff", "bram", "dsp", "wns_ns", "whs_ns", "evidence"])
        for name, cyc, rr, rw, imp, ev in ablation:
            w.writerow([
                name, cyc, f"{cyc / 100_000:.3f}", f"{c_pure_cyc / cyc:.2f}", f"{c_dmem_cyc / cyc:.3f}",
                rr, rw, imp.get("lut", ""), imp.get("ff", ""), imp.get("bram", ""), imp.get("dsp", ""),
                imp.get("wns", ""), imp.get("whs", ""), ev,
            ])

    # ---- 2. Compute exact Roofline ceilings & points ----
    bw_dmem_gbs = (4.0 * CLK_HZ) / 1e9
    bw_ddr_gbs = (float(ddr_rd_1k["bytes"]) / float(ddr_rd_1k["ui_cycles"]) * DDR_CLK_HZ) / 1e9
    bw_mmio_gbs = (1024.0 / float(echo_rows.get(1024, {}).get("median_write_cycles", 6430.0)) * CLK_HZ) / 1e9
    peak_afib32 = 12.8
    peak_vww4x4 = 3.2
    peak_xcfu = 0.4

    conv_ops = [r for r in dmem_ops if r["operation"] == "conv1d"]
    vec_ops = [r for r in dmem_ops if r["operation"] in ("maxpool", "avgpool", "preact_relu", "residual_add")]
    conv_macs = sum(((int(r["length"]) + int(r["stride"]) - 1) // int(r["stride"])) * int(r["channels"]) * 2 * 16 for r in conv_ops)
    conv_bytes = sum(int(r["length"]) * int(r["channels"]) + 16 * int(r["channels"]) * 2 + ((int(r["length"]) + int(r["stride"]) - 1) // int(r["stride"])) * 2 for r in conv_ops)
    conv_gops_total = 2.0 * conv_macs

    vec_op_count, vec_bytes = 0, 0
    for r in vec_ops:
        op, ln, ch, st = r["operation"], int(r["length"]), int(r["channels"]), int(r["stride"])
        lo = (ln + st - 1) // st
        if op in ("maxpool", "avgpool"):
            vec_op_count += lo * ch
            vec_bytes += ln * ch + lo * ch
        elif op == "preact_relu":
            vec_op_count += 2 * ln * ch
            vec_bytes += 2 * ln * ch
        else:
            vec_op_count += 3 * ln * ch
            vec_bytes += 3 * ln * ch

    dense_ops, dense_bytes = 6156.0, 4107.0
    vww_ops_full, vww_bytes_i32 = 589824.0, float(vww_int32["input_payload_bytes"]) + float(vww_int32["output_payload_bytes"])
    vww_bytes_i8 = float(vww_int8["axi_total_write_bytes_with_config_and_start"]) + float(vww_int8["axi_total_read_bytes_with_status"])

    # Conv1D stage-by-stage cycles
    conv_per_tile_total = 181245.0
    conv_at_saved = float(rf_base["total_cycles"]) - float(at_only["total_cycles"])
    conv_at_total = conv_per_tile_total - conv_at_saved
    conv_hu_total = float(hu_cfu["total_cycles"]) - float(hu_cfu["rtl_vd_total_cycles"]) - float(hu_cfu["dense_cfu_cycles"])
    conv_hu_rtl = float(hu_cfu["rtl_autotile_cycles"])
    conv_hu_mac = float(hu_cfu["rtl_compute_cycles"])

    conv_at_mac = float(at_cfu["rtl_compute_cycles"])
    conv_at_req = float(at_cfu["rtl_requant_cycles"])
    conv_at_io = float(at_cfu["rtl_spad_in_cycles"]) + float(at_cfu["rtl_spad_out_cycles"])
    conv_at_ctrl = conv_at_total - (conv_at_mac + conv_at_req + conv_at_io)
    conv_per_tile_ctrl = conv_per_tile_total - (conv_at_mac + conv_at_req + conv_at_io)

    conv_hu_req = float(hu_cfu["rtl_requant_cycles"])
    conv_hu_io = float(hu_cfu["rtl_spad_in_cycles"]) + float(hu_cfu["rtl_spad_out_cycles"]) + float(hu_cfu["rtl_weight_dma_cycles"])
    conv_hu_overlap = (conv_hu_mac + conv_hu_req + conv_hu_io) - conv_hu_rtl

    def gops(ops, cyc):
        return (ops / cyc) * (CLK_HZ / 1e9)

    conv_oi = conv_gops_total / conv_bytes
    dmem_roof_at_conv = bw_dmem_gbs * conv_oi

    # ---- Figure 1: Empirical Roofline (Level A High-Util) ----
    fig, ax = plt.subplots(figsize=(11.0, 6.6), dpi=180)
    oi_x = np.logspace(-1, 3.0, 500)
    ax.plot(oi_x, np.minimum(bw_dmem_gbs * oi_x, peak_afib32), color="#1f77b4", lw=2.2,
            label=f"DMEM Port B ({bw_dmem_gbs*1000:.0f} MB/s) → AFib-MaxEff32 ({peak_afib32:.1f} GOP/s)")
    ax.plot(oi_x, np.minimum(bw_ddr_gbs * oi_x, peak_afib32), color="#ff7f0e", lw=1.8, ls="--",
            label=f"DDR2 Burst DMA ({bw_ddr_gbs*1000:.1f} MB/s @ 81.3 MHz)")
    ax.plot(oi_x, np.minimum(bw_mmio_gbs * oi_x, peak_afib32), color="#d62728", lw=1.8, ls=":",
            label=f"AXI4 MMIO CPU ({bw_mmio_gbs*1000:.1f} MB/s, AXI-Echo 1 KiB)")
    ax.axhline(peak_vww4x4, color="#9467bd", lw=1.1, ls="-.", alpha=0.65)
    ax.text(0.115, peak_vww4x4 * 1.12, f"VWW 4×4 peak ({peak_vww4x4:.1f} GOP/s)", fontsize=7.8, color="#6a3d9a")
    ax.axhline(peak_xcfu, color="#2ca02c", lw=1.1, ls="-.", alpha=0.65)
    ax.text(0.115, peak_xcfu * 1.12, f"NEORV32 + Xcfu dot4 peak ({peak_xcfu:.2f} GOP/s)", fontsize=7.8, color="#1b7a1b")

    ridge = peak_afib32 / bw_dmem_gbs
    ax.scatter([ridge], [peak_afib32], s=70, marker="D", color="#1f77b4", zorder=6)
    ax.annotate(f"Ridge DMEM/AFib32\n{ridge:.0f} OP/B", xy=(ridge, peak_afib32),
                xytext=(ridge * 0.28, peak_afib32 * 0.80), fontsize=7.6, color="#1f77b4", fontweight="bold",
                arrowprops=dict(arrowstyle="->", color="#1f77b4", lw=0.9))

    pts = [
        ("Conv1D per-tile (1,01 GOP/s)", "Conv1D", conv_oi, gops(conv_gops_total, conv_per_tile_total), (0.86, 0.86, "right")),
        ("Conv1D Auto-Tile (1,28 GOP/s)", "Conv1D", conv_oi, gops(conv_gops_total, conv_at_total), (1.16, 0.94, "left")),
        ("Conv1D Nivel A E2E (3,62 GOP/s)", "Conv1D", conv_oi, gops(conv_gops_total, conv_hu_total), (0.86, 0.94, "right")),
        ("Conv1D Nivel A RTL (4,70 GOP/s)", "Conv1D", conv_oi, gops(conv_gops_total, conv_hu_rtl), (1.16, 0.98, "left")),
        ("Conv1D Nivel A MAC (6,76 GOP/s)", "Conv1D", conv_oi, gops(conv_gops_total, conv_hu_mac), (1.16, 1.05, "left")),
        ("+Vec CPU (Var A)", "+Vec", vec_op_count / vec_bytes, gops(vec_op_count, float(vec_sum["cpu"]["vec_total_cycles"])), (1.16, 0.90, "left")),
        ("+Vec MMIO (Var B)", "+Vec", vec_op_count / vec_bytes, gops(vec_op_count, float(vec_sum["mmio"]["vec_total_cycles"])), (1.16, 0.92, "left")),
        ("+Vec DMEM (Var C, E2E)", "+Vec", vec_op_count / vec_bytes, gops(vec_op_count, float(vec_sum["dmem"]["vec_total_cycles"])), (1.16, 0.84, "left")),
        ("+Vec DMEM (Var C, RTL)", "+Vec", vec_op_count / vec_bytes, gops(vec_op_count, float(vec_sum["dmem"]["vec_core_cycles"])), (1.16, 1.16, "left")),
        ("Dense(1026→3) C escalar", "Dense", dense_ops / dense_bytes, gops(dense_ops, float(hu_cfu["dense_sw_cycles"])), (1.00, 0.56, "center")),
        ("Dense(1026→3) Xcfu dot4", "Dense", dense_ops / dense_bytes, gops(dense_ops, float(hu_cfu["dense_cfu_cycles"])), (1.00, 1.52, "center")),
        ("VWW 1×1 AXI INT32", "VWW", vww_ops_full / vww_bytes_i32, gops(vww_ops_full, float(vww_int32["axi_total_cycles"])), (1.06, 0.65, "left")),
        ("VWW 1×1 AXI INT8 pipe", "VWW", vww_ops_full / vww_bytes_i8, gops(vww_ops_full, float(vww_int8["axi_layer_cycles_with_config"])), (1.16, 1.05, "left")),
        ("VWW 1×1 CFU dot4 16b", "VWW", 16384.0 / 1664.0, gops(16384.0, float(vww_cfu16["cfu_total_cycles"])), (1.16, 1.10, "left")),
    ]
    # Replace hardcoded GOP/s labels dynamically with exact computed values
    pts[0] = (f"Conv1D per-tile ({gops(conv_gops_total, conv_per_tile_total):.2f} GOP/s)".replace(".", ","), "Conv1D", conv_oi, gops(conv_gops_total, conv_per_tile_total), (0.86, 0.86, "right"))
    pts[1] = (f"Conv1D Auto-Tile ({gops(conv_gops_total, conv_at_total):.2f} GOP/s)".replace(".", ","), "Conv1D", conv_oi, gops(conv_gops_total, conv_at_total), (1.16, 0.94, "left"))
    pts[2] = (f"Conv1D Nivel A E2E* ({gops(conv_gops_total, conv_hu_total):.2f} GOP/s)".replace(".", ","), "Conv1D", conv_oi, gops(conv_gops_total, conv_hu_total), (1.16, 0.92, "left"))
    pts[3] = (f"Conv1D Nivel A RTL ({gops(conv_gops_total, conv_hu_rtl):.2f} GOP/s)".replace(".", ","), "Conv1D", conv_oi, gops(conv_gops_total, conv_hu_rtl), (1.16, 0.98, "left"))
    pts[4] = (f"Conv1D Nivel A MAC ({gops(conv_gops_total, conv_hu_mac):.2f} GOP/s)".replace(".", ","), "Conv1D", conv_oi, gops(conv_gops_total, conv_hu_mac), (1.16, 1.05, "left"))

    fam_style = {"Conv1D": ("o", "#0b5394"), "+Vec": ("s", "#2ca02c"), "Dense": ("^", "#d95f02"), "VWW": ("P", "#7b3294")}
    pmap = {}
    for name, fam, x, y, (fx, fy, ha) in pts:
        pmap[fam + ":" + name.split(" (")[0]] = (x, y)
        mk, col = fam_style[fam]
        ax.scatter([x], [y], s=70, marker=mk, color=col, edgecolor="white", linewidth=0.6, zorder=7)
        ax.text(x * fx, y * fy, name, fontsize=6.9, color="#1a1a1a", va="center", ha=ha)

    arrows = [
        ("Conv1D:Conv1D per-tile", "Conv1D:Conv1D Auto-Tile", "#0b5394"),
        ("Conv1D:Conv1D Auto-Tile", "Conv1D:Conv1D Nivel A E2E*", "#0b5394"),
        ("Conv1D:Conv1D Nivel A E2E*", "Conv1D:Conv1D Nivel A RTL", "#0b5394"),
        ("Conv1D:Conv1D Nivel A RTL", "Conv1D:Conv1D Nivel A MAC", "#0b5394"),
        ("Dense:Dense(1026→3) C escalar", "Dense:Dense(1026→3) Xcfu dot4", "#d95f02"),
        ("+Vec:+Vec MMIO", "+Vec:+Vec DMEM", "#2ca02c"),
        ("VWW:VWW 1×1 AXI INT32", "VWW:VWW 1×1 AXI INT8 pipe", "#7b3294"),
    ]
    for s, d, c in arrows:
        if s in pmap and d in pmap:
            ax.annotate("", xy=pmap[d], xytext=pmap[s],
                        arrowprops=dict(arrowstyle="-|>", color=c, lw=1.2, alpha=0.65, shrinkA=6, shrinkB=6))

    ax.set_xscale("log")
    ax.set_yscale("log")
    ax.set_xlim(0.1, 200.0)
    ax.set_ylim(0.0005, 28.0)
    ax.grid(True, which="both", linestyle=":", linewidth=0.5, alpha=0.5)
    ax.set_xlabel("Intensidad operacional (OP / Byte; 1 MAC = 2 OP)", fontsize=10.5)
    ax.set_ylabel("Rendimiento efectivo (GOP/s @ 100 MHz)", fontsize=10.5)
    ax.set_title("Roofline empírico — Nivel A High-Util (PRELOAD ancho + Requant 4× + Ping-Pong + DMA pesos)",
                 fontsize=11.0, fontweight="bold")
    handles, _ = ax.get_legend_handles_labels()
    for fam, (mk, col) in fam_style.items():
        handles.append(Line2D([0], [0], marker=mk, color="w", label=f"Carga: {fam}", markerfacecolor=col, markersize=8))
    ax.legend(handles=handles, loc="lower right", fontsize=7.5, framealpha=0.92, ncol=2)
    fig.tight_layout()
    fig.savefig(OUT / "roofline_high_util.png", dpi=180)
    plt.close(fig)

    # ---- Figure 2: Causal E2E Ladder + Conv1D Breakdown ----
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(13.2, 5.4), dpi=180, gridspec_kw={"width_ratios": [1.32, 1.0]})

    e2e_labels = ["B: +Vec\nMMIO", "C: +Vec\nDMEM", "C +\nAutoTile", "C + AutoTile\n+ Xcfu", "C +\nNivel A", "C + Nivel A\n+ Xcfu"]
    e2e_vals = [
        int(min_mmio["total_cycles"]) / 1000.0,
        c_dmem_cyc / 1000.0,
        int(at_only["total_cycles"]) / 1000.0,
        int(at_cfu["total_cycles"]) / 1000.0,
        int(hu_only["total_cycles"]) / 1000.0,
        int(hu_cfu["total_cycles"]) / 1000.0,
    ]
    e2e_cols = ["#d62728", "#1f77b4", "#17becf", "#2ca02c", "#9467bd", "#1b7a1b"]
    bars = ax1.bar(e2e_labels, e2e_vals, color=e2e_cols, width=0.58, edgecolor="#222222", linewidth=0.5)
    ax1.set_ylabel("Ciclos E2E de CNN1 (miles @ 100 MHz)", fontsize=9.8)
    ax1.set_title("Escalera de ablación E2E limpia de CNN1\n(C puro = 20.792k; Var A = 2.736k)", fontsize=10.5, fontweight="bold")
    ax1.grid(axis="y", linestyle=":", alpha=0.55)
    ax1.set_ylim(0, max(e2e_vals) * 1.24)
    for b, v in zip(bars, e2e_vals):
        sp = (c_pure_cyc / 1000.0) / v
        ax1.text(b.get_x() + b.get_width() / 2.0, v + 14, f"{v:,.1f}k\n({v/100:.2f} ms)\n{sp:.0f}×",
                 ha="center", va="bottom", fontsize=7.0, fontweight="bold")

    # Panel B: Conv1D stage comparison (Per-tile -> Auto-Tile -> Nivel A RTL)
    cats = ["Per-tile\n(467 desp.)", "Auto-Tile\n(19 desp.)", "Nivel A RTL\n(ping-pong)"]
    x = np.arange(len(cats))
    mac_k = [conv_at_mac / 1000.0, conv_at_mac / 1000.0, conv_hu_mac / 1000.0]
    req_k = [conv_at_req / 1000.0, conv_at_req / 1000.0, conv_hu_req / 1000.0]
    io_k  = [conv_at_io / 1000.0, conv_at_io / 1000.0, conv_hu_io / 1000.0]
    ctrl_k = [conv_per_tile_ctrl / 1000.0, conv_at_ctrl / 1000.0, 0.0]
    bottom = np.zeros(len(cats))
    for lbl, vals, col in [
        ("Cómputo MAC (PRELOAD + RUN)", mac_k, "#0b5394"),
        ("Requant (1× → 4×)", req_k, "#e69f00"),
        ("DMEM I/O (in + out + DMA pesos)", io_k, "#17becf"),
        ("Control CPU + setup + polling", ctrl_k, "#d62728"),
    ]:
        ax2.bar(x, vals, bottom=bottom, width=0.52, color=col, edgecolor="#222222", linewidth=0.5, label=lbl)
        for i, v in enumerate(vals):
            if v > 11.5:
                ax2.text(i, bottom[i] + v / 2.0, f"{v:.1f}k", ha="center", va="center", color="white", fontsize=7.7, fontweight="bold")
        bottom += np.array(vals)

    # Mark actual overlapped RTL wall-clock line on bar 2
    ax2.hlines(conv_hu_rtl / 1000.0, 2 - 0.30, 2 + 0.30, colors="#1b7a1b", lw=2.4, ls="--",
               label=f"Wall-clock real ping-pong ({conv_hu_rtl/1000:.1f}k)")
    for i, tot in enumerate([conv_per_tile_total / 1000.0, conv_at_total / 1000.0, conv_hu_rtl / 1000.0]):
        y_pos = bottom[i] + 5 if i < 2 else bottom[i] + 5
        txt = f"{tot:.1f}k cyc" if i < 2 else f"Suma: {bottom[i]:.1f}k\nReal: {tot:.1f}k\n(−{conv_hu_overlap/1000:.1f}k ocultos)"
        ax2.text(i, y_pos, txt, ha="center", va="bottom", fontsize=7.4, fontweight="bold",
                 color="#1b7a1b" if i == 2 else "#1a1a1a")

    ax2.set_xticks(x)
    ax2.set_xticklabels(cats, fontsize=8.4)
    ax2.set_ylabel("Ciclos en 19 capas Conv1D (miles)", fontsize=9.8)
    ax2.set_title("Desglose de Conv1D: efecto de Nivel A\n(2,85× vs Auto-Tile RTL; 4,64× vs per-tile)", fontsize=10.5, fontweight="bold")
    ax2.set_ylim(0, max(bottom) * 1.25)
    ax2.grid(axis="y", linestyle=":", alpha=0.55)
    ax2.legend(loc="upper right", fontsize=6.9, framealpha=0.92)

    fig.tight_layout()
    fig.savefig(OUT / "ablation_e2e_and_conv1d.png", dpi=180)
    plt.close(fig)

    print("HIGH_UTIL_ROOFLINE_ANALYSIS DONE")
    print(f"  DMEM Roofline ceiling at OI={conv_oi:.2f} OP/B: {dmem_roof_at_conv:.2f} GOP/s")
    print(f"  Conv1D per-tile: {conv_per_tile_total:.0f} cyc -> {gops(conv_gops_total, conv_per_tile_total):.2f} GOP/s ({100*gops(conv_gops_total, conv_per_tile_total)/dmem_roof_at_conv:.1f}%)")
    print(f"  Conv1D Auto-Tile: {conv_at_total:.0f} cyc -> {gops(conv_gops_total, conv_at_total):.2f} GOP/s ({100*gops(conv_gops_total, conv_at_total)/dmem_roof_at_conv:.1f}%)")
    print(f"  Conv1D Nivel A E2E residual*: {conv_hu_total:.0f} cyc -> {gops(conv_gops_total, conv_hu_total):.2f} GOP/s ({100*gops(conv_gops_total, conv_hu_total)/dmem_roof_at_conv:.1f}%)")
    print(f"  Conv1D Nivel A RTL (autotile): {conv_hu_rtl:.0f} cyc -> {gops(conv_gops_total, conv_hu_rtl):.2f} GOP/s ({100*gops(conv_gops_total, conv_hu_rtl)/dmem_roof_at_conv:.1f}%)")
    print(f"  Conv1D Nivel A MAC core: {conv_hu_mac:.0f} cyc -> {gops(conv_gops_total, conv_hu_mac):.2f} GOP/s ({100*gops(conv_gops_total, conv_hu_mac)/dmem_roof_at_conv:.1f}%)")
    print(f"  Ping-pong hidden cycles: {conv_hu_overlap:.0f} cyc (sum={conv_hu_mac+conv_hu_req+conv_hu_io:.0f} vs wall={conv_hu_rtl:.0f})")


if __name__ == "__main__":
    main()
