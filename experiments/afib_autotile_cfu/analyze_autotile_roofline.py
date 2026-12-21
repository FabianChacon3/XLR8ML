"""Empirical Roofline & full causal ablation analysis for afib_autotile_cfu."""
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
    at_only = read_single_csv(OUT / "sim-autotile/summary.csv")
    at_cfu = read_single_csv(OUT / "sim-autotile-cfu/summary.csv")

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
    impl_at = parse_impl(OUT / "impl-autotile-cfu")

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

    # Conv1D exact breakdown: baseline (per-tile) vs Auto-Tile
    conv_per_tile_total = 181245.0
    conv_mac = float(at_cfu["rtl_compute_cycles"])
    conv_req = float(at_cfu["rtl_requant_cycles"])
    conv_spad_in = float(at_cfu["rtl_spad_in_cycles"])
    conv_spad_out = float(at_cfu["rtl_spad_out_cycles"])
    conv_at_rtl = float(at_cfu["rtl_autotile_cycles"])
    conv_saved = float(rf_base["total_cycles"]) - float(at_only["total_cycles"])
    conv_at_total = conv_per_tile_total - conv_saved
    conv_ctrl_before = conv_per_tile_total - (conv_mac + conv_req + conv_spad_in + conv_spad_out)
    conv_ctrl_after = conv_at_total - (conv_mac + conv_req + conv_spad_in + conv_spad_out)

    # ---- Figure 1: Updated Empirical Roofline ----
    fig, ax = plt.subplots(figsize=(10.6, 6.4), dpi=180)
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

    def gops(ops, cyc):
        return (ops / cyc) * (CLK_HZ / 1e9)

    pts = [
        ("Conv1D MAC core (32×2)", "Conv1D", conv_gops_total / conv_bytes, gops(conv_gops_total, conv_mac), (1.16, 1.00, "left")),
        ("Conv1D Auto-Tile (19 disp.)", "Conv1D", conv_gops_total / conv_bytes, gops(conv_gops_total, conv_at_total), (1.16, 1.00, "left")),
        ("Conv1D per-tile (467 disp.)", "Conv1D", conv_gops_total / conv_bytes, gops(conv_gops_total, conv_per_tile_total), (0.86, 0.85, "right")),
        ("+Vec CPU (Var A)", "+Vec", vec_op_count / vec_bytes, gops(vec_op_count, float(vec_sum["cpu"]["vec_total_cycles"])), (1.16, 0.90, "left")),
        ("+Vec MMIO (Var B)", "+Vec", vec_op_count / vec_bytes, gops(vec_op_count, float(vec_sum["mmio"]["vec_total_cycles"])), (1.16, 0.92, "left")),
        ("+Vec DMEM (Var C, E2E)", "+Vec", vec_op_count / vec_bytes, gops(vec_op_count, float(vec_sum["dmem"]["vec_total_cycles"])), (1.16, 0.84, "left")),
        ("+Vec DMEM (Var C, RTL)", "+Vec", vec_op_count / vec_bytes, gops(vec_op_count, float(vec_sum["dmem"]["vec_core_cycles"])), (1.16, 1.16, "left")),
        ("Dense(1026→3) C escalar", "Dense", dense_ops / dense_bytes, gops(dense_ops, float(at_cfu["dense_sw_cycles"])), (1.00, 0.56, "center")),
        ("Dense(1026→3) Xcfu dot4", "Dense", dense_ops / dense_bytes, gops(dense_ops, float(at_cfu["dense_cfu_cycles"])), (1.00, 1.52, "center")),
        ("VWW 1×1 AXI INT32", "VWW", vww_ops_full / vww_bytes_i32, gops(vww_ops_full, float(vww_int32["axi_total_cycles"])), (1.06, 0.65, "left")),
        ("VWW 1×1 AXI INT8 pipe", "VWW", vww_ops_full / vww_bytes_i8, gops(vww_ops_full, float(vww_int8["axi_layer_cycles_with_config"])), (1.16, 1.05, "left")),
        ("VWW 1×1 CFU dot4 16b", "VWW", 16384.0 / 1664.0, gops(16384.0, float(vww_cfu16["cfu_total_cycles"])), (1.16, 1.10, "left")),
    ]
    fam_style = {"Conv1D": ("o", "#0b5394"), "+Vec": ("s", "#2ca02c"), "Dense": ("^", "#d95f02"), "VWW": ("P", "#7b3294")}
    pmap = {}
    for name, fam, x, y, (fx, fy, ha) in pts:
        pmap[name] = (x, y)
        mk, col = fam_style[fam]
        ax.scatter([x], [y], s=68, marker=mk, color=col, edgecolor="white", linewidth=0.6, zorder=7)
        ax.text(x * fx, y * fy, name, fontsize=7.0, color="#1a1a1a", va="center", ha=ha)

    for s, d, c in [
        ("Conv1D per-tile (467 disp.)", "Conv1D Auto-Tile (19 disp.)", "#0b5394"),
        ("Conv1D Auto-Tile (19 disp.)", "Conv1D MAC core (32×2)", "#0b5394"),
        ("Dense(1026→3) C escalar", "Dense(1026→3) Xcfu dot4", "#d95f02"),
        ("+Vec MMIO (Var B)", "+Vec DMEM (Var C, E2E)", "#2ca02c"),
        ("VWW 1×1 AXI INT32", "VWW 1×1 AXI INT8 pipe", "#7b3294"),
    ]:
        ax.annotate("", xy=pmap[d], xytext=pmap[s], arrowprops=dict(arrowstyle="-|>", color=c, lw=1.2, alpha=0.65, shrinkA=6, shrinkB=6))

    ax.set_xscale("log")
    ax.set_yscale("log")
    ax.set_xlim(0.1, 200.0)
    ax.set_ylim(0.0005, 28.0)
    ax.grid(True, which="both", linestyle=":", linewidth=0.5, alpha=0.5)
    ax.set_xlabel("Intensidad operacional (OP / Byte; 1 MAC = 2 OP)", fontsize=10.5)
    ax.set_ylabel("Rendimiento efectivo (GOP/s @ 100 MHz)", fontsize=10.5)
    ax.set_title("Roofline empírico actualizado con Auto-Tile por capa + Xcfu dot4 (Nexys A7-100T)",
                 fontsize=11.5, fontweight="bold")
    handles, _ = ax.get_legend_handles_labels()
    for fam, (mk, col) in fam_style.items():
        handles.append(Line2D([0], [0], marker=mk, color="w", label=f"Carga: {fam}", markerfacecolor=col, markersize=8))
    ax.legend(handles=handles, loc="lower right", fontsize=7.6, framealpha=0.92, ncol=2)
    fig.tight_layout()
    fig.savefig(OUT / "roofline_autotile.png", dpi=180)
    plt.close(fig)

    # ---- Figure 2: Causal E2E Ladder + Conv1D Before vs After Auto-Tile ----
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(12.6, 5.2), dpi=180, gridspec_kw={"width_ratios": [1.22, 1.0]})

    e2e_labels = ["B: +Vec\nMMIO", "C: +Vec\nDMEM", "C + Xcfu\n(divu*)", "C +\nAutoTile", "C + AutoTile\n+ Xcfu"]
    e2e_vals = [
        int(min_mmio["total_cycles"]) / 1000.0,
        c_dmem_cyc / 1000.0,
        int(rf_cfu["total_cycles"]) / 1000.0,
        int(at_only["total_cycles"]) / 1000.0,
        int(at_cfu["total_cycles"]) / 1000.0,
    ]
    e2e_cols = ["#d62728", "#1f77b4", "#ff7f0e", "#17becf", "#2ca02c"]
    bars = ax1.bar(e2e_labels, e2e_vals, color=e2e_cols, width=0.58, edgecolor="#222222", linewidth=0.5)
    ax1.set_ylabel("Ciclos E2E de CNN1 (miles @ 100 MHz)", fontsize=9.8)
    ax1.set_title("Escalera de ablación E2E limpia de CNN1\n(C puro = 20.792k; Var A = 2.736k)", fontsize=10.5, fontweight="bold")
    ax1.grid(axis="y", linestyle=":", alpha=0.55)
    ax1.set_ylim(0, max(e2e_vals) * 1.24)
    for b, v in zip(bars, e2e_vals):
        sp = (c_pure_cyc / 1000.0) / v
        ax1.text(b.get_x() + b.get_width() / 2.0, v + 14, f"{v:,.1f}k\n({v/100:.2f} ms)\n{sp:.0f}×",
                 ha="center", va="bottom", fontsize=7.3, fontweight="bold")
    ax1.text(0.98, 0.94, "*Incluye +21k por divu en\n conv1d_hw_min (eliminado\n al usar Auto-Tile RTL).",
             transform=ax1.transAxes, fontsize=7.0, color="#333333", va="top", ha="right",
             bbox=dict(boxstyle="round,pad=0.32", facecolor="#f7f7f7", edgecolor="#bbbbbb"))

    # Panel B: Stacked Conv1D before vs after Auto-Tile
    cats = ["Conv1D per-tile\n(467 despachos CPU)", "Conv1D Auto-Tile\n(19 despachos RTL)"]
    x = np.arange(len(cats))
    seg_data = [
        ("MAC puro (59,1k)", [conv_mac / 1000.0, conv_mac / 1000.0], "#0b5394"),
        ("Requant serial (35,5k)", [conv_req / 1000.0, conv_req / 1000.0], "#e69f00"),
        ("spad_in + spad_out (14,8k)", [(conv_spad_in + conv_spad_out) / 1000.0, (conv_spad_in + conv_spad_out) / 1000.0], "#17becf"),
        ("Control CPU + setup + polling", [conv_ctrl_before / 1000.0, conv_ctrl_after / 1000.0], "#d62728"),
    ]
    bottom = np.zeros(len(cats))
    for lbl, vals, col in seg_data:
        ax2.bar(x, vals, bottom=bottom, width=0.52, color=col, edgecolor="#222222", linewidth=0.5, label=lbl)
        for i, v in enumerate(vals):
            if v > 12:
                ax2.text(i, bottom[i] + v / 2.0, f"{v:.1f}k", ha="center", va="center", color="white", fontsize=8.0, fontweight="bold")
        bottom += np.array(vals)
    for i, tot in enumerate(bottom):
        ax2.text(i, tot + 4, f"{tot:.1f}k cyc", ha="center", va="bottom", fontsize=8.3, fontweight="bold")
    ax2.set_xticks(x)
    ax2.set_xticklabels(cats, fontsize=8.6)
    ax2.set_ylabel("Ciclos en 19 capas Conv1D (miles)", fontsize=9.8)
    ctrl_drop_pct = 100.0 * (conv_ctrl_before - conv_ctrl_after) / conv_ctrl_before
    ax2.set_title(f"Impacto del Auto-Tile dentro de Conv1D\n(control CPU + setup + polling: −{ctrl_drop_pct:.1f} %)", fontsize=10.5, fontweight="bold")
    ax2.set_ylim(0, max(bottom) * 1.25)
    ax2.grid(axis="y", linestyle=":", alpha=0.55)
    ax2.legend(loc="upper right", fontsize=7.3, framealpha=0.92)

    fig.tight_layout()
    fig.savefig(OUT / "ablation_e2e_and_conv1d.png", dpi=180)
    plt.close(fig)

    print("AUTOTILE_ROOFLINE_ANALYSIS DONE")
    print(f"  Conv1D: per-tile={conv_per_tile_total:.0f} -> autotile={conv_at_total:.0f} (-{conv_saved:.0f} cyc, -{100*conv_saved/conv_per_tile_total:.1f}%)")
    print(f"  Conv1D control residual: {conv_ctrl_before:.0f} -> {conv_ctrl_after:.0f} (of which RTL autotile overhead = {conv_at_rtl - (conv_mac+conv_req+conv_spad_in+conv_spad_out):.0f} cyc)")
    print(f"  Conv1D GOP/s: {gops(conv_gops_total, conv_per_tile_total):.4f} -> {gops(conv_gops_total, conv_at_total):.4f} (MAC core = {gops(conv_gops_total, conv_mac):.4f})")


if __name__ == "__main__":
    main()
