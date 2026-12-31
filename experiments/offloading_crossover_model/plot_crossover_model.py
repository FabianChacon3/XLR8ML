"""Generate 3 publication-grade figures for Hito 1 v2 (White-Box Physical NNLS, Zero-Leakage)."""
import csv
import json
from pathlib import Path
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np

HERE = Path(__file__).resolve().parent
REPO = HERE.parent.parent
RES = HERE / "results"
PHASE_CMP_CSV = REPO / "experiments/afib_array_geometry/results/campaigns/f680af4a/phase_comparison.csv"
PHASE_SUM_CSV = REPO / "experiments/afib_array_geometry/results/campaigns/f680af4a/summary.csv"

COLORS = {
    "A": "#4b6274",
    "C": "#1f7a7c",
    "D": "#cf6236",
    "shared": "#9aa6b2",
    "cpu": "#8c3b3b",
    "mmio": "#cf9033",
    "dmem": "#1f7a7c",
    "w1": "#5b89a6",
    "w2": "#7b9e6b",
    "w4": "#c95f32",
}


def style(ax):
    ax.spines[["top", "right"]].set_visible(False)
    ax.grid(alpha=0.18, which="major")
    ax.set_axisbelow(True)


def read_csv(path: Path):
    with path.open(encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f))


def plot_fig1(conv_rows, metrics):
    """01_out_of_sample_validation_v2.png: Zero-leakage L01-L11 vs L12-L29 parity + C/A geometry."""
    fig, axes = plt.subplots(1, 2, figsize=(13.8, 5.2), layout="constrained")
    ax0, ax1 = axes

    m1 = metrics["module_1_conv1d_e2e"]

    sh_a = [r for r in conv_rows if r["split"] == "cnn4_shared_shape" and r["variant"] == "A"]
    sh_c = [r for r in conv_rows if r["split"] == "cnn4_shared_shape" and r["variant"] == "C"]
    oos_a = [r for r in conv_rows if r["split"] == "cnn4_true_oos" and r["variant"] == "A"]
    oos_c = [r for r in conv_rows if r["split"] == "cnn4_true_oos" and r["variant"] == "C"]

    # Log-log parity plot so 1.5k..35k spans cleanly with zero crowding
    xs_line = np.array([1.2, 42.0])
    ax0.fill_between(xs_line, xs_line * 0.95, xs_line * 1.05, color="#888888", alpha=0.10, label="Banda ±5 %")
    ax0.plot(xs_line, xs_line, "--", color="#444444", lw=1.0, label="Identidad (y = x)")

    # Shared-shape layers (L01-L11) shown as subtle hollow gray markers (excluded from strict OOS)
    sh_meas = np.array([float(r["meas_ctrl_cycles"]) for r in sh_a + sh_c]) / 1000.0
    sh_pred = np.array([float(r["pred_ctrl_cycles"]) for r in sh_a + sh_c]) / 1000.0
    ax0.scatter(sh_meas, sh_pred, s=42, facecolors="none", edgecolors="#7d8790", lw=1.1, marker="o",
                label="L01–L11 formas compartidas (11×A/C)", zorder=2)

    # True-OOS controller (L12-L29)
    ax0.scatter(
        [float(r["meas_ctrl_cycles"]) / 1000.0 for r in oos_a],
        [float(r["pred_ctrl_cycles"]) / 1000.0 for r in oos_a],
        s=52, color=COLORS["A"], marker="o", alpha=0.90, zorder=4,
        label=f"L12–L29 OOS Ctrl A · 32×2 (MAPE {m1['ctrl_cnn4_true_oos_A']['mape_pct']:.2f} %)",
    )
    ax0.scatter(
        [float(r["meas_ctrl_cycles"]) / 1000.0 for r in oos_c],
        [float(r["pred_ctrl_cycles"]) / 1000.0 for r in oos_c],
        s=56, color=COLORS["C"], marker="^", alpha=0.90, zorder=4,
        label=f"L12–L29 OOS Ctrl C · 16×4 (MAPE {m1['ctrl_cnn4_true_oos_C']['mape_pct']:.2f} %)",
    )
    # True-OOS full E2E per layer (incl. CPU IMEM copy + MMIO setup + launch + poll)
    ax0.scatter(
        [float(r["meas_e2e_layer_cycles"]) / 1000.0 for r in oos_a],
        [float(r["pred_e2e_layer_cycles"]) / 1000.0 for r in oos_a],
        s=48, color=COLORS["D"], marker="s", alpha=0.82, zorder=3,
        label=f"L12–L29 OOS E2E A c/copia (MAPE {m1['e2e_cnn4_true_oos_A']['mape_pct']:.2f} %)",
    )
    ax0.scatter(
        [float(r["meas_e2e_layer_cycles"]) / 1000.0 for r in oos_c],
        [float(r["pred_e2e_layer_cycles"]) / 1000.0 for r in oos_c],
        s=48, color="#8f3f5f", marker="D", alpha=0.82, zorder=3,
        label=f"L12–L29 OOS E2E C c/copia (MAPE {m1['e2e_cnn4_true_oos_C']['mape_pct']:.2f} %)",
    )

    ax0.set_xscale("log")
    ax0.set_yscale("log")
    ax0.set_xlim(1.25, 42.0)
    ax0.set_ylim(1.25, 42.0)
    ax0.set_xticks([2, 4, 8, 16, 32], ["2k", "4k", "8k", "16k", "32k"])
    ax0.set_yticks([2, 4, 8, 16, 32], ["2k", "4k", "8k", "16k", "32k"])
    ax0.set_xlabel("Ciclos medidos por capa (escala log)")
    ax0.set_ylabel("Ciclos predichos por modelo físico NNLS (escala log)")
    ax0.set_title("Paridad cero-fugas en CNN4 (Controlador y E2E)")
    ax0.legend(loc="upper left", fontsize=7.6, framealpha=0.92)
    style(ax0)

    # Panel 2: Per-layer ratio C/A highlighting L01-L11 shared vs L12-L29 true OOS
    all_a = [r for r in conv_rows if r["network"] == "cnn4_at" and r["variant"] == "A"]
    all_c = [r for r in conv_rows if r["network"] == "cnn4_at" and r["variant"] == "C"]
    layers = np.array([int(r["layer"]) for r in all_a])
    ratio_meas = np.array([float(rc["meas_ctrl_cycles"]) / float(ra["meas_ctrl_cycles"]) for ra, rc in zip(all_a, all_c)])
    ratio_pred = np.array([float(rc["pred_ctrl_cycles"]) / float(ra["pred_ctrl_cycles"]) for ra, rc in zip(all_a, all_c)])

    ax1.axvspan(0.5, 11.5, color=COLORS["shared"], alpha=0.14)
    ax1.axvspan(11.5, 29.5, color=COLORS["C"], alpha=0.09)
    ax1.axhline(1.0, color="#444444", ls="--", lw=0.95)
    ax1.axvline(11.5, color="#b04a2b", ls=":", lw=1.3, label="Frontera C_out: 2 → ≥4 (capa 12)")
    ax1.plot(layers, ratio_meas, "o-", color=COLORS["A"], lw=1.6, ms=4.8, label="Razón C/A medida (XSim)")
    ax1.plot(layers, ratio_pred, "x--", color=COLORS["D"], lw=1.3, ms=5.5, label="Razón C/A predicha (NNLS ≥ 0)")

    ax1.text(6.0, 1.94, "L01–L11 (formas de CNN1)\nGana 32×2 (C_out = 2)",
             fontsize=8.0, ha="center", va="top", color=COLORS["A"], weight="bold")
    ax1.text(20.5, 1.33, "L12–L29 · OOS estricto (18 capas inéditas)\nGana 16×4 (C_out ≥ 4) · 18/18 (100 %)",
             fontsize=8.0, ha="center", va="center", color=COLORS["C"], weight="bold",
             bbox=dict(boxstyle="round,pad=0.35", facecolor="white", edgecolor=COLORS["C"], alpha=0.92))

    ax1.set_xticks(range(1, 30, 2))
    ax1.set_xlim(0.5, 29.5)
    ax1.set_ylim(0.66, 2.02)
    ax1.set_xlabel("Índice de capa Conv1D en CNN4")
    ax1.set_ylabel("Ciclos controlador C (16×4) / A (32×2)")
    ax1.set_title("Clasificación de geometría óptima (51/51 global)")
    ax1.legend(loc="lower left", fontsize=8.0, framealpha=0.94)
    style(ax1)

    fig.suptitle("Hito 1 v2 · Validación física cero-fugas (entrenado solo en CNN1 + HAR, 0 coeficientes negativos)", fontsize=11.2)
    fig.savefig(RES / "01_out_of_sample_validation_v2.png", dpi=200)
    plt.close(fig)


def plot_fig2(conv_rows, vec_rows, metrics):
    """02_offloading_regime_map.png: Conv1D (L_out, C_out) map + physical +Vec NNLS curves."""
    fig, axes = plt.subplots(1, 2, figsize=(13.8, 5.1), layout="constrained")
    ax0, ax1 = axes

    # Panel 1: Conv1D regime map separating CNN1, CNN4 shared, CNN4 true-OOS, HAR
    ax0.axhspan(0.65, 1.5, color=COLORS["A"], alpha=0.12, label="Región óptima 32×2 (C_out = 2)")
    ax0.axhspan(1.5, 5.10, color=COLORS["C"], alpha=0.10, label="Región óptima 16×4 (C_out ≥ 4)")
    ax0.axhline(1.5, color="#333333", ls="--", lw=1.0)

    cat_style = {
        "cnn1":        ("o", COLORS["A"],      "CNN1 train (19 capas)"),
        "cnn4_shared": ("s", COLORS["shared"], "CNN4 L01–L11 compartidas (11)"),
        "cnn4_oos":    ("D", COLORS["D"],      "CNN4 L12–L29 OOS inéditas (18)"),
        "har":         ("^", COLORS["C"],      "HAR train (3 capas)"),
    }
    seen = set()
    rng = np.random.default_rng(7)
    a_rows = [r for r in conv_rows if r["variant"] == "A"]
    for r in a_rows:
        if r["network"] == "cnn1_reg":
            cat = "cnn1"
        elif r["network"] == "har_at":
            cat = "har"
        elif r["split"] == "cnn4_shared_shape":
            cat = "cnn4_shared"
        else:
            cat = "cnn4_oos"
        mk, col, lbl = cat_style[cat]
        x = np.log2(float(r["len_out"])) + rng.uniform(-0.07, 0.07)
        y = np.log2(float(r["cout"])) + rng.uniform(-0.08, 0.08)
        ax0.scatter(x, y, s=52, marker=mk, color=col, alpha=0.86, edgecolors="white", linewidths=0.5,
                    label=lbl if cat not in seen else None, zorder=3)
        seen.add(cat)

    ax0.text(
        8.6, 3.05,
        "Frontera R5 (DDR2 DMA):\nsi pesos + activaciones > 64 KiB DMEM\n→ ráfagas AXI4 INCR (15,5–16,0×)",
        fontsize=7.8, ha="center", va="center", color="#2d3b45",
        bbox=dict(boxstyle="round,pad=0.35", facecolor="white", edgecolor="#9aa6b2", alpha=0.92),
    )

    ax0.set_yticks([1, 2, 3, 4], ["2", "4", "8", "16"])
    ax0.set_xticks([5, 6, 7, 8, 9, 10, 11], ["32", "64", "128", "256", "512", "1024", "2048"])
    ax0.set_xlim(4.6, 11.4)
    ax0.set_ylim(0.65, 5.10)
    ax0.set_xlabel("Longitud de salida L_out (escala log2)")
    ax0.set_ylabel("Canales de salida C_out (escala log2)")
    ax0.set_title("Mapa de regímenes Conv1D (51/51 capas clasificadas)")
    ax0.legend(loc="upper right", fontsize=7.5, ncol=2, framealpha=0.94)
    style(ax0)

    # Panel 2: +Vec residual_add measured points + NNLS predicted lines (1–64 B)
    ra = sorted([r for r in vec_rows if r["operation"] == "residual_add"], key=lambda x: int(x["bytes"]))
    seen_b = {}
    for r in ra:
        b = int(r["bytes"])
        if b <= 64 and b not in seen_b:
            seen_b[b] = r
    bs = np.array(sorted(seen_b.keys()))
    m2s = metrics["module_2_vec_and_dense"]["oos_route_stats"]

    # Plot predicted curves + measured markers
    ax1.plot(bs, [float(seen_b[b]["cpu_pred"]) for b in bs], "-", color=COLORS["cpu"], lw=1.4, alpha=0.75)
    ax1.scatter(bs, [int(seen_b[b]["cpu_meas"]) for b in bs], s=36, color=COLORS["cpu"], marker="o", zorder=4,
                label=f"CPU medido/NNLS (OOS MAPE {m2s['residual_add_cpu']['mape_pct']:.2f} %)")

    ax1.plot(bs, [float(seen_b[b]["mmio_pred"]) for b in bs], "-", color=COLORS["mmio"], lw=1.4, alpha=0.75)
    ax1.scatter(bs, [int(seen_b[b]["mmio_meas"]) for b in bs], s=36, color=COLORS["mmio"], marker="s", zorder=4,
                label=f"MMIO medido/NNLS (OOS MAPE {m2s['residual_add_mmio']['mape_pct']:.2f} %)")

    ax1.plot(bs, [float(seen_b[b]["dmem_pred"]) for b in bs], "-", color=COLORS["dmem"], lw=1.4, alpha=0.75)
    ax1.scatter(bs, [int(seen_b[b]["dmem_meas"]) for b in bs], s=40, color=COLORS["dmem"], marker="^", zorder=4,
                label=f"DMEM +Vec medido/NNLS (OOS MAPE {m2s['residual_add_dmem']['mape_pct']:.2f} %)")

    ax1.axvline(6.0, color="#333333", ls=":", lw=1.15, label="Cruce permanente MMIO→DMEM (≥ 6 B)")
    ax1.set_yscale("log")
    ax1.set_xlim(0, 67)
    ax1.set_ylim(42, 14000)
    ax1.set_xlabel("Tamaño del tensor (bytes, ventana 1–64 B)")
    ax1.set_ylabel("Ciclos por operador (escala log)")
    ax1.set_title("+Vec residual_add: ajuste físico NNLS y cruce de rutas")
    ax1.annotate(
        "1, 2, 4 B: gana MMIO\n3 B (cola): gana DMEM\n≥ 6 B: DMEM permanente",
        xy=(4.0, 77), xytext=(22.0, 52),
        arrowprops=dict(arrowstyle="->", color="#444444", lw=0.85),
        fontsize=7.8, color="#222222",
        bbox=dict(boxstyle="round,pad=0.3", facecolor="white", edgecolor="#cccccc", alpha=0.92),
    )
    ax1.legend(loc="upper left", fontsize=7.6, framealpha=0.94)
    style(ax1)

    fig.suptitle("Hito 1 v2 · Fronteras de operación y cruces físicos en NEORV32-SoC (100 MHz, Artix-7)", fontsize=11.2)
    fig.savefig(RES / "02_offloading_regime_map.png", dpi=200)
    plt.close(fig)


def plot_fig3(whatif_rows):
    """03_whatif_bottleneck_and_hito2.png: Measured E2E bottleneck breakdown + Hito 2 What-If projections."""
    fig, axes = plt.subplots(1, 2, figsize=(14.0, 5.2), layout="constrained")
    ax0, ax1 = axes

    # Panel 1: Exact measured E2E cycle breakdown in canonical A (from campaign f680af4a CSVs)
    ph = {(r["variant"], r["target"]): r for r in read_csv(PHASE_CMP_CSV)}
    sm = {(r["variant"], r["target"]): r for r in read_csv(PHASE_SUM_CSV) if r["profile"] == "True"}

    nets = [("cnn1_reg", "CNN1\n(103,7k cyc)"), ("cnn4_at", "CNN4\n(292,5k cyc)"), ("har_at", "HAR\n(72,2k cyc)")]
    parts = {
        "Motor MAC (preload+run+other)": [],
        "Overhead Auto-Tile (ctrl−motor)": [],
        "Copia CPU IMEM→DMEM (pesos)": [],
        "Setup + Launch + Poll": [],
        "Vector VDMEM (ReLU/Pool/ResAdd)": [],
        "Dense (Xcfu) + control/resto": [],
    }
    part_colors = ["#2f5d7c", "#749eb8", "#c95f32", "#e0a24b", "#247c80", "#9aa3ab"]

    for net, _ in nets:
        tot = float(sm[("A", net)]["cycles"])
        motor = float(sm[("A", net)]["motor"])
        autotile_oh = float(sm[("A", net)]["autotile"]) - motor
        fw_copy = 0.0 if net == "cnn1_reg" else float(ph[("A", net)]["firmware_copy"])
        poll_tail = max(0.0, float(ph[("A", net)]["firmware_wait"]) - float(sm[("A", net)]["autotile"]))
        setup_all = float(ph[("A", net)]["firmware_setup"]) + float(ph[("A", net)]["firmware_launch"]) + poll_tail
        vdmem = float(sm[("A", net)]["vector"])
        rem = max(0.0, tot - (motor + autotile_oh + fw_copy + setup_all + vdmem))
        vals = [motor, autotile_oh, fw_copy, setup_all, vdmem, rem]
        for k, v in zip(parts.keys(), vals):
            parts[k].append(100.0 * v / tot)

    x = np.arange(len(nets))
    bottom = np.zeros(len(nets))
    for (label, pcts), col in zip(parts.items(), part_colors):
        arr = np.array(pcts)
        ax0.bar(x, arr, bottom=bottom, width=0.54, color=col, edgecolor="white", linewidth=0.6, label=label)
        for xi, (b, h) in enumerate(zip(bottom, arr)):
            if h >= 7.5:
                ax0.text(xi, b + h / 2.0, f"{h:.1f} %", ha="center", va="center",
                         fontsize=8.0, color="white", weight="bold")
        bottom += arr

    ax0.set_xticks(x, [lbl for _, lbl in nets])
    ax0.set_ylim(0, 128)
    ax0.set_yticks([0, 20, 40, 60, 80, 100])
    ax0.set_ylabel("Fracción del tiempo total E2E medido (%)")
    ax0.set_title("Cuello de botella medido en A canónica (por qué Hito 2)")
    ax0.legend(loc="upper center", ncol=2, fontsize=7.4, framealpha=0.94)
    style(ax0)

    # Panel 2: Measured A & D vs Analytical What-If projections (W1, W2, W4 Conservative + Optimistic marker)
    wf = {(r["network"], r["scenario_id"]): r for r in whatif_rows}
    net_names = ["CNN1", "CNN4", "HAR"]
    x2 = np.arange(len(net_names))
    w = 0.165

    sc_defs = [
        ("M0_Measured_A",         "Medido A (32×2)",                COLORS["A"],  None),
        ("M1_Measured_D",         "Medido D (adaptativa)",          COLORS["C"],  None),
        ("W1_No_IMEM_Copy",       "What-If W1: sin copia IMEM",     COLORS["w1"], "//"),
        ("W2_Layer_Fusion_65pct", "What-If W2: fusión 65 % VDMEM",  COLORS["w2"], ".."),
        ("W4_Hito2_Conservative", "What-If W4: Hito 2 conservador", COLORS["w4"], "xx"),
    ]
    offsets = np.linspace(-2 * w, 2 * w, len(sc_defs))

    handles = []
    labels = []
    for off, (sc_id, lbl, col, hatch) in zip(offsets, sc_defs):
        vals = [float(wf[(n, sc_id)]["cycles"]) / 1000.0 for n in net_names]
        bars = ax1.bar(x2 + off, vals, width=w * 0.86, color=col, hatch=hatch,
                       edgecolor="#2b2b2b" if hatch else "white", linewidth=0.6, label=lbl, zorder=3)
        handles.append(bars)
        labels.append(lbl)
        if sc_id == "W4_Hito2_Conservative":
            for xi, (bar, n) in enumerate(zip(bars, net_names)):
                sp_c = float(wf[(n, sc_id)]["speedup_vs_A"])
                opt_k = float(wf[(n, "W4_Hito2_Optimistic")]["cycles"]) / 1000.0
                sp_o = float(wf[(n, "W4_Hito2_Optimistic")]["speedup_vs_A"])
                # Mark optimistic lower-cycle bound with a crisp horizontal tick
                ax1.plot([xi + off - w * 0.38, xi + off + w * 0.38], [opt_k, opt_k],
                         color="#111111", lw=1.8, zorder=5)
                x_txt = xi + off + (0.045 if n == "CNN4" else 0.0)
                ax1.text(
                    x_txt, bar.get_height() + 7.5,
                    f"{sp_c:.2f}×\n({sp_o:.2f}×)",
                    ha="center", va="bottom", fontsize=7.3, weight="bold", color="#8c3214",
                )

    # Put optimistic bound marker LAST in legend so measured -> What-If order is preserved
    opt_line, = ax1.plot([], [], color="#111111", lw=1.8)
    handles.append(opt_line)
    labels.append("Cota optimista W4 (85 % fusión / 90 % cola)")

    ax1.set_xticks(x2, net_names)
    ax1.set_ylim(0, 355)
    ax1.set_ylabel("Ciclos E2E por inferencia (miles)")
    ax1.set_title("Medido (sólido) vs. proyección analítica What-If Hito 2 (rayado)")
    ax1.legend(handles, labels, loc="upper right", fontsize=7.4, framealpha=0.95)
    style(ax1)

    fig.suptitle("Hito 1 v2 · Diagnóstico E2E medido y proyección analítica What-If para Hito 2 (100 MHz)", fontsize=11.2)
    fig.savefig(RES / "03_whatif_bottleneck_and_hito2.png", dpi=200)
    plt.close(fig)


def plot_fig4(proto_rows, conv_rows, whatif_rows, metrics):
    """04_protocol_roofline_and_bus_walls.png: Effective protocol bandwidth + 100 MHz Roofline."""
    fig, axes = plt.subplots(1, 2, figsize=(14.4, 5.4), layout="constrained")
    ax0, ax1 = axes

    # Panel 1: Horizontal bar chart of the 8 core/bus/protocol effective bandwidths (log scale)
    bar_ids = [
        ("R1_CPU_Vec",               "CPU escalar RV32IM (+Vec)", "#8c3b3b"),
        ("R3_AXI4Lite_ResAdd",       "AXI4-Lite MMIO (resadd)",   "#c8872a"),
        ("R3_AXI4Lite_Preact",       "AXI4-Lite MMIO (preact)",   "#e0a94c"),
        ("R5_DDR2_SingleBeat_1KiB",  "DDR2 single-beat (1 KiB)",  "#9c5c4a"),
        ("R4_CPU_Copy_IMEM_to_DMEM", "Copia CPU IMEM→DMEM",       "#cf6236"),
        ("R4_DMEM_PortB_Vec_ResAdd", "DMEM Port B (+Vec resadd)", "#4a8e8f"),
        ("R5_DDR2_AXI4_Burst_Asymp", "DDR2 AXI4 Burst (asint.)",  "#355c7d"),
        ("R4_DMEM_PortB_AutoTile",   "DMEM Port B (Auto-Tile)",   "#1f7a7c"),
    ]
    pmap = {r["protocol_id"]: r for r in proto_rows}
    labels = [lbl for _, lbl, _ in bar_ids]
    bws = [float(pmap[pid]["bw_mb_s_at_100mhz"]) for pid, _, _ in bar_ids]
    cols = [col for _, _, col in bar_ids]
    y = np.arange(len(bar_ids))

    bars = ax0.barh(y, bws, height=0.62, color=cols, edgecolor="white", linewidth=0.6, zorder=3)
    ax0.set_xscale("log")
    ax0.set_xlim(0.5, 1800)
    ax0.set_yticks(y, labels, fontsize=8.4)
    for bar, bw in zip(bars, bws):
        fmt = f"{bw:.2f} MB/s" if bw < 10 else f"{bw:.1f} MB/s"
        ax0.text(bw * 1.13, bar.get_y() + bar.get_height() / 2.0, fmt,
                 va="center", ha="left", fontsize=8.0, color="#222222", weight="bold")

    m5 = metrics["module_5_protocol_roofline"]
    ax0.text(
        0.97, 0.14,
        f"AXI4-Lite → DMEM Port B: {m5['dmem_autotile_vs_axi4lite_resadd_bw_ratio']:.0f}× BW\n"
        f"DDR2 single-beat → Burst: {m5['ddr2_burst_speedup_1kib_vs_single_beat']:.1f}× (1 KiB)",
        transform=ax0.transAxes, ha="right", va="bottom", fontsize=7.8, color="#1f323d",
        bbox=dict(boxstyle="round,pad=0.38", facecolor="#f4f8fa", edgecolor="#7f9aa8", alpha=0.95),
    )
    ax0.set_xlabel("Ancho de banda efectivo a 100 MHz (MB/s, escala log)")
    ax0.set_title("Barreras de bus y protocolo medidas (MB/s efectivos)")
    style(ax0)

    # Panel 2: Log-log Protocol Roofline (GOP/s vs Arithmetic Intensity OP/B) at 100 MHz
    p_peak = m5["peak_gops_at_100mhz"]  # 12.80 GOP/s
    x_grid = np.logspace(np.log10(0.8), np.log10(2500), 400)

    # Recompute exact knee OP/B labels straight from proto_rows
    roof_defs = [
        ("R3_AXI4Lite_Preact",       "AXI4-Lite",   "#c8872a", ":"),
        ("R4_CPU_Copy_IMEM_to_DMEM", "IMEM→DMEM",   "#cf6236", "-."),
        ("R5_DDR2_AXI4_Burst_Asymp", "DDR2 Burst",  "#355c7d", "--"),
        ("R4_DMEM_PortB_AutoTile",   "DMEM Port B", "#1f7a7c", "-"),
    ]
    for pid, short_lbl, col, ls in roof_defs:
        bw_mbs = float(pmap[pid]["bw_mb_s_at_100mhz"])
        bw_gbs = bw_mbs / 1000.0
        i_op = float(pmap[pid]["knee_i_star_op_per_b"])
        y_roof = np.minimum(p_peak, bw_gbs * x_grid)
        ax1.plot(x_grid, y_roof, color=col, ls=ls, lw=1.7,
                 label=f"{short_lbl} ({bw_mbs:.1f} MB/s · I*={i_op:.0f} OP/B)", zorder=2)
        ax1.scatter([i_op], [p_peak], s=28, color=col, zorder=5, edgecolors="white", linewidths=0.5)

    ax1.axhline(p_peak, color="#222222", lw=1.1, ls="-", alpha=0.55, zorder=1)
    ax1.text(1.05, p_peak * 1.14, "Techo de cómputo: 12,80 GOP/s (64 MAC @ 100 MHz)",
             fontsize=7.8, color="#222222", weight="bold", ha="left", va="bottom")

    # Scatter measured Dense(1040->3) CPU vs Xcfu dot4
    dense_op_b = m5["dense_1040x3_op_per_b"]
    dense_cpu_gops = 2.0 * (1040 * 3) * 0.1 / 84661.0
    dense_cfu_gops = 2.0 * (1040 * 3) * 0.1 / 21542.0
    ax1.scatter([dense_op_b], [dense_cpu_gops], s=58, marker="v", color=COLORS["cpu"], zorder=6,
                edgecolors="white", linewidths=0.5, label="Dense(1040→3) CPU / Xcfu dot4")
    ax1.scatter([dense_op_b], [dense_cfu_gops], s=58, marker="^", color="#6c4b7e", zorder=6,
                edgecolors="white", linewidths=0.5)
    ax1.annotate("", xy=(dense_op_b, dense_cfu_gops), xytext=(dense_op_b, dense_cpu_gops),
                 arrowprops=dict(arrowstyle="->", color="#6c4b7e", lw=1.0, ls=":"))
    ax1.text(dense_op_b * 1.18, dense_cfu_gops * 1.02, "Xcfu 3,93×\n(0 bus)", fontsize=6.9, color="#4e355c", va="center",
             bbox=dict(boxstyle="round,pad=0.16", facecolor="white", edgecolor="none", alpha=0.88))

    # Scatter measured Conv1D layers (variant D controller GOP/s vs layer OP/B)
    for net, mk, col, lbl in [
        ("cnn1_reg", "o", COLORS["A"], "Capas CNN1 (D ctrl)"),
        ("cnn4_at",  "s", COLORS["D"], "Capas CNN4 (D ctrl)"),
        ("har_at",   "D", COLORS["C"], "Capas HAR (D ctrl)"),
    ]:
        sub = [r for r in conv_rows if r["network"] == net and r["variant"] == "D"]
        xs = []
        ys = []
        for r in sub:
            in_b = int(r["len_in"]) * int(r["cin"])
            w_b = int(r["kernel"]) * int(r["cin"]) * int(r["cout"])
            out_b = int(r["len_out"]) * int(r["cout"])
            mac = int(r["mac_useful"])
            xs.append(2.0 * mac / (in_b + w_b + out_b))
            ys.append(2.0 * mac * 0.1 / float(r["meas_ctrl_cycles"]))
        ax1.scatter(xs, ys, s=34, marker=mk, color=col, alpha=0.80, edgecolors="white",
                    linewidths=0.4, label=lbl, zorder=4)

    # CNN4 E2E measured A vs Hito 2 What-If W4 (Conservative -> Optimistic)
    cnn4_ai = m5["network_arithmetic_intensity"]["cnn4_at"]["network_total_op_per_b"]
    wf_map = {(r["network"], r["scenario_id"]): r for r in whatif_rows}
    g_a = float(wf_map[("CNN4", "M0_Measured_A")]["conv1d_gops"])
    g_wc = float(wf_map[("CNN4", "W4_Hito2_Conservative")]["conv1d_gops"])
    g_wo = float(wf_map[("CNN4", "W4_Hito2_Optimistic")]["conv1d_gops"])
    ax1.scatter([cnn4_ai], [g_a], s=76, marker="*", color="#111111", zorder=7, label="CNN4 E2E A medido")
    ax1.scatter([cnn4_ai], [g_wc], s=76, marker="*", facecolors="none", edgecolors="#c95f32",
                linewidths=1.4, zorder=7, label="CNN4 W4 What-If (Hito 2)")
    ax1.annotate("", xy=(cnn4_ai, g_wc * 0.96), xytext=(cnn4_ai, g_a * 1.07),
                 arrowprops=dict(arrowstyle="->", color="#c95f32", lw=1.2, ls="--"))
    ax1.text(cnn4_ai * 1.18, (g_wc + g_wo) / 2.0,
             f"What-If W4\n{g_wc:.2f}–{g_wo:.2f} GOP/s",
             fontsize=6.9, color="#8c3214", va="center", ha="left", weight="bold",
             bbox=dict(boxstyle="round,pad=0.18", facecolor="white", edgecolor="none", alpha=0.90))
    ax1.text(cnn4_ai * 1.18, g_a * 0.88, f"A E2E\n{g_a:.2f} GOP/s",
             fontsize=6.9, color="#222222", va="top", ha="left",
             bbox=dict(boxstyle="round,pad=0.16", facecolor="white", edgecolor="none", alpha=0.90))

    ax1.set_xscale("log")
    ax1.set_yscale("log")
    ax1.set_xlim(0.8, 2500)
    ax1.set_ylim(0.005, 24.0)
    ax1.set_xticks([1, 2, 5, 10, 20, 50, 100, 200, 500, 1000, 2000],
                   ["1", "2", "5", "10", "20", "50", "100", "200", "500", "1k", "2k"])
    ax1.set_yticks([0.01, 0.1, 1, 10], ["0,01", "0,1", "1", "10"])
    ax1.set_xlabel("Intensidad aritmética I = 2·MAC / Bytes externos (OP/B, escala log)")
    ax1.set_ylabel("Rendimiento efectivo (GOP/s, escala log)")
    ax1.set_title("Roofline extendido por protocolo (NEORV32-SoC @ 100 MHz)")
    ax1.legend(loc="lower right", fontsize=6.8, framealpha=0.95, ncol=1)
    style(ax1)

    fig.suptitle("Hito 1 v2 · Ley de Buses y Protocolos: por qué el cuello está en el transporte y no en los DSPs", fontsize=11.2)
    fig.savefig(RES / "04_protocol_roofline_and_bus_walls.png", dpi=200)
    plt.close(fig)


def main():
    conv_rows = read_csv(RES / "conv1d_v2_oos_validation.csv")
    vec_rows = read_csv(RES / "vec_crossover_validation.csv")
    whatif_rows = read_csv(RES / "whatif_hito2_projections.csv")
    proto_rows = read_csv(RES / "protocol_bandwidth_roofline.csv")
    metrics = json.loads((RES / "model_metrics.json").read_text(encoding="utf-8"))
    plot_fig1(conv_rows, metrics)
    plot_fig2(conv_rows, vec_rows, metrics)
    plot_fig3(whatif_rows)
    plot_fig4(proto_rows, conv_rows, whatif_rows, metrics)
    print("GENERATED 4 HITO-1 v2 PNG")


if __name__ == "__main__":
    main()
