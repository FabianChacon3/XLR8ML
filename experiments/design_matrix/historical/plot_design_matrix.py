"""Generate methodology audit diagram and verified Nexys A7-100T design comparison plots."""
import csv
import re
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Patch
import numpy as np


ROOT = Path(__file__).resolve().parents[2]
OUT_DIR = Path(__file__).resolve().parent

C_TEAL = "#246978"
C_RUST = "#bd7145"
C_PURPLE = "#7964b5"
C_RED = "#c0392b"
C_GREEN = "#2e7d5b"
C_GRAY = "#7a828e"
C_LIGHT = "#d9dfe8"


def read_csv(path: Path) -> list[dict[str, str]]:
    with path.open(encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f))


def style_axes(ax, grid_axis="y"):
    ax.spines[["top", "right"]].set_visible(False)
    ax.spines[["left", "bottom"]].set_color("#9aa3b2")
    if grid_axis:
        ax.grid(axis=grid_axis, color="#e6eaf0", linewidth=0.7)
        ax.set_axisbelow(True)


def plot_methodology(rows_by_id: dict[str, dict[str, str]]) -> None:
    fig, (ax_a, ax_b) = plt.subplots(1, 2, figsize=(13.4, 5.8), layout="constrained")

    # Panel A: Audited & corrected Pareto / Verifiability / Power / FPGA methodology
    tau = np.linspace(0.24, 1.45, 300)
    a_pareto = 0.22 / (tau - 0.08) + 0.08
    a_verif = a_pareto + 0.16  # Bit-exact verification / telemetry overhead
    tau_c = 0.86
    a_c = 1.06

    mask = (tau <= tau_c) & (a_verif <= a_c)
    ax_a.fill_between(
        tau[mask], a_verif[mask], a_c,
        color="#d7ece2", alpha=0.85,
        label="Realizable y verificable 100 % (R ≤ R_c, τ ≤ τ_c)"
    )
    ax_a.plot(tau, a_pareto, color="#1a4e8a", linewidth=2.2, label="Frontera óptima de Pareto (HW)")
    ax_a.plot(tau, a_verif, color=C_RED, linestyle="--", linewidth=2.0,
              label="Piso verificable 100 % (paridad bit a bit + ΔR_verif)")

    ax_a.axvline(tau_c, color="#222222", linewidth=1.5)
    ax_a.axhline(a_c, color="#222222", linewidth=1.5)
    ax_a.text(tau_c + 0.025, 0.72, r"$\tau = \tau_c$" + "\n" + r"($WNS \geq 0$)", fontsize=8.8, ha="left")
    ax_a.text(1.45, a_c - 0.06, r"$R = R_c$ (LUT, FF, BRAM, DSP)", fontsize=9.0, ha="right")

    d2_y = float(np.interp(0.56, tau, a_verif))
    d3_y = float(np.interp(0.75, tau, a_verif))
    pts = {
        "D0": (0.72, 1.32, "D", C_RED),
        "D1": (0.56, 0.86, "s", C_RUST),
        "D2": (0.56, d2_y, "o", C_GREEN),
        "D3": (0.75, d3_y, "o", C_TEAL),
    }
    offsets = {"D0": (-0.09, 0.01), "D1": (-0.09, -0.02), "D2": (-0.09, -0.05), "D3": (0.03, 0.03)}
    for name, (x, y, marker, col) in pts.items():
        ax_a.scatter([x], [y], marker=marker, s=95, facecolor="white", edgecolor=col,
                     linewidth=2.2, zorder=6)
        dx, dy = offsets[name]
        ax_a.text(x + dx, y + dy, f"${name[0]}_{name[1]}$", fontsize=10.5, fontweight="bold", color=col)

    ax_a.annotate("", xy=(0.565, 0.89), xytext=(0.71, 1.29),
                  arrowprops=dict(arrowstyle="-|>", color="#222222", lw=1.4))
    ax_a.annotate("", xy=(0.56, d2_y + 0.025), xytext=(0.56, 0.835),
                  arrowprops=dict(arrowstyle="-|>", color="#222222", lw=1.4))
    ax_a.annotate("", xy=(0.73, d3_y + 0.015), xytext=(0.58, d2_y - 0.01),
                  arrowprops=dict(arrowstyle="-|>", color="#222222", lw=1.4))

    ax_a.text(0.67, 1.15, "Refinamiento\nmicroarquitectónico", fontsize=8.0, color="#333333")
    ax_a.annotate("", xy=(0.31, 0.44), xytext=(0.50, 0.21),
                  arrowprops=dict(arrowstyle="<->", color="#333333", lw=1.2))
    ax_a.text(0.24, 0.47, "+P_din (f, paralelismo)", fontsize=8.3)
    ax_a.text(0.49, 0.15, "-P_din  (E = P · T_E2E)", fontsize=8.3)

    ax_a.scatter([], [], marker="D", s=65, facecolor="white", edgecolor=C_RED, lw=2, label="D0: Inviable")
    ax_a.scatter([], [], marker="s", s=65, facecolor="white", edgecolor=C_RUST, lw=2, label="D1: Subóptimo")
    ax_a.scatter([], [], marker="o", s=65, facecolor="white", edgecolor=C_GREEN, lw=2, label="D2/D3: Óptimos verificables")
    ax_a.set_xlim(0.18, 1.48)
    ax_a.set_ylim(0.08, 1.72)
    ax_a.set_xticks([])
    ax_a.set_yticks([])
    ax_a.set_xlabel(r"Retardo de camino crítico $\tau$ / Latencia de ejecución", fontsize=10.5)
    ax_a.set_ylabel("Vector de recursos FPGA  $R = (LUT, FF, BRAM, DSP)$", fontsize=10.5)
    ax_a.set_title("A. Metodología auditada (corrige área escalar y región verificable)", fontsize=11, fontweight="bold")
    ax_a.legend(loc="upper right", frameon=True, facecolor="white", edgecolor="#cfd6e0", fontsize=7.6)
    style_axes(ax_a, grid_axis="both")

    # Panel B: Real XLR8ML points projected onto (T_crit = 10 - WNS, Total LUTs) at 100 MHz
    ax_b.axvspan(10.0, 13.4, color="#f9e2e0", alpha=0.65, label="Zona inviable (WNS < 0 @ 100 MHz)")
    ax_b.axvspan(8.35, 10.0, color="#e6f2ec", alpha=0.55, label="Zona realizable y bit-exacta (WNS ≥ 0)")
    ax_b.axvline(10.0, color=C_RED, linewidth=1.8, linestyle="-")
    ax_b.text(10.08, 26100, "T_clk = 10,00 ns\n(WNS = 0)", fontsize=8.4, color=C_RED, fontweight="bold")

    # Clean non-overlapping absolute xytext positions for annotated FPGA points
    plot_specs = [
        ("vww16_auto", "D", C_RED, "VWW16 Auto\n(0 DSP, WNS −0,450 ns)", (10.55, 12400)),
        ("vww16_dsp", "s", C_RUST, "VWW16 DSP\n(4.199 LUT, 105 mW)", (8.42, 7400)),
        ("vww16_res_b", "s", C_RUST, "VWW16 4-Bank (8.312 LUT)", (8.42, 10800)),
        ("vww576_packed", "o", C_TEAL, "VWW576 INT8\n(4.954 LUT, WNS +0,848)", (8.42, 13600)),
        ("conv3x3_packed", "s", C_PURPLE, "Conv 3×3 8×4 2D\n(24.713 LUT, WNS +0,096)", (8.46, 22400)),
        ("afib_minarea_8x1", "o", C_GREEN, "AFib-MinArea (3.291 LUT, 16 DSP, WNS +0,911)", (10.72, 1850)),
        ("afib_conv1d", "o", C_GREEN, "AFib-Bal (4.400 LUT, 36,75 ms, 125 mW)", (10.72, 4150)),
        ("afib_maxeff16_vec", "o", C_TEAL, "AFib-MaxEff16 (5.031 LUT, 16,48 ms, 2,11 mJ)", (10.72, 7550)),
        ("afib_maxeff32_vec", "o", C_TEAL, "AFib-MaxEff32 (6.350 LUT, 72 DSP, 15,59 ms)", (10.72, 9950)),
        ("gemm_k4_dsp", "o", C_GRAY, "GEMM K=4 (2.768 LUT, WNS +1,156)", (8.42, 650)),
    ]
    for did, marker, col, text, xy_text in plot_specs:
        r = rows_by_id[did]
        t_crit = 10.0 - float(r["wns_ns"])
        luts = int(r["total_lut"])
        ax_b.scatter([t_crit], [luts], marker=marker, s=105, facecolor="white", edgecolor=col, lw=2.2, zorder=6)
        ax_b.annotate(
            text, xy=(t_crit, luts), xytext=xy_text, fontsize=7.9, color=col, fontweight="bold",
            arrowprops=dict(arrowstyle="-", color=col, lw=0.9, alpha=0.75),
            zorder=7,
        )

    # Initial Conv 3x3 infeasible marker (WNS = -2.836 ns -> T_crit = 12.836 ns)
    t_init = 10.0 - float(rows_by_id["conv3x3_init"]["wns_ns"])
    ax_b.axvline(t_init, color=C_RED, linestyle=":", linewidth=1.6)
    ax_b.scatter([t_init], [24713], marker="D", s=95, facecolor="white", edgecolor=C_RED, lw=2.1, zorder=6)
    ax_b.text(t_init - 0.14, 25500, "Conv 3×3 inicial\n(WNS −2,836 ns; sin LUT archiv.)",
              fontsize=7.8, color=C_RED, ha="right", fontweight="bold")

    # Key architectural trajectory arrows
    ax_b.annotate("", xy=(10.0 - 0.909, 4199), xytext=(10.0 + 0.450, 5767),
                  arrowprops=dict(arrowstyle="-|>", color=C_RUST, lw=1.3, ls="--"))
    ax_b.annotate("", xy=(10.0 - 0.096, 24713), xytext=(t_init, 24713),
                  arrowprops=dict(arrowstyle="-|>", color=C_PURPLE, lw=1.4, ls="--"))
    ax_b.annotate("", xy=(10.0 - 0.580, 4400), xytext=(10.0 - 0.096, 24713),
                  arrowprops=dict(arrowstyle="-|>", color=C_GREEN, lw=2.1, connectionstyle="arc3,rad=-0.16"))
    ax_b.text(10.08, 16200, "Flujo 1D + BRAM:\n−82,2 % LUT\n(24.713 → 4.400)", fontsize=8.3,
              color=C_GREEN, fontweight="bold", bbox=dict(boxstyle="round,pad=0.28", fc="white", ec=C_GREEN, alpha=0.95))

    ax_b.text(13.38, -1050, "Ref. fuera de escala: PULPissimo 24 KiB = 53.748 LUT (WHS −0,276 ns, inviable)",
              fontsize=7.5, color=C_GRAY, ha="right")

    ax_b.set_xlim(8.35, 13.45)
    ax_b.set_ylim(-1650, 28500)
    ax_b.set_xlabel(r"Retardo efectivo del reloj $T_{\mathrm{crit}} = 10,00 - WNS$ (ns)  @ 100 MHz", fontsize=10.5)
    ax_b.set_ylabel("Ocupación total del SoC (Slice LUTs)", fontsize=10.5)
    ax_b.set_title("B. Proyección real de XLR8ML sobre Nexys A7-100T", fontsize=11, fontweight="bold")
    ax_b.legend(loc="center right", bbox_to_anchor=(0.99, 0.72), frameon=True, facecolor="white", edgecolor="#cfd6e0", fontsize=7.9)
    style_axes(ax_b, grid_axis="both")

    fig.suptitle("De la metodología clásica Área–Retardo a la exploración real en FPGA (XLR8ML)",
                 fontsize=12.5, fontweight="bold")
    fig.savefig(OUT_DIR / "01_metodologia_pareto_xlr8ml.png", dpi=220)
    plt.close(fig)


def plot_resources_and_timing(rows: list[dict[str, str]]) -> None:
    selected = [r for r in rows if r["total_lut"] != "NA"]
    # Reverse so top item is NEORV32 base and bottom is AFib / PULPissimo
    selected = selected[::-1]
    labels = [r["label"] for r in selected]
    y = np.arange(len(selected))

    soc_lut = np.array([int(r["soc_lut"]) for r in selected])
    echo_lut = np.array([int(r["echo_lut"]) for r in selected])
    accel_lut = np.array([int(r["accel_lut"]) for r in selected])
    total_lut = np.array([int(r["total_lut"]) for r in selected])
    bram = np.array([float(r["bram_tiles"]) for r in selected])
    dsp = np.array([int(r["dsp"]) for r in selected])
    wns = np.array([np.nan if r["wns_ns"] == "NA" else float(r["wns_ns"]) for r in selected])
    whs = np.array([float(r["whs_ns"]) for r in selected])

    fig, (ax1, ax2, ax3) = plt.subplots(1, 3, figsize=(14.4, 7.3), sharey=True, layout="constrained",
                                        gridspec_kw={"width_ratios": [1.35, 1.05, 1.05]})

    # 1. Stacked LUTs
    ax1.barh(y, soc_lut, color=C_TEAL, height=0.62, label="SoC NEORV32 / Base")
    ax1.barh(y, echo_lut, left=soc_lut, color=C_GRAY, height=0.62, label="Eco AXI")
    ax1.barh(y, accel_lut, left=soc_lut + echo_lut, color=C_RUST, height=0.62, label="Acelerador / Target AXI")
    for yi, tot, r in zip(y, total_lut, selected):
        col = C_RED if r["timing_met"] == "No" else "#1f2933"
        tag = f" {tot:,}".replace(",", ".")
        ax1.text(tot + 600, yi, tag, va="center", fontsize=8.4, fontweight="bold", color=col)
    ax1.set_yticks(y)
    ax1.set_yticklabels(labels, fontsize=9)
    ax1.set_xlim(0, 64500)
    ax1.set_xlabel("Slice LUTs (de 63.400 disp.)", fontsize=10)
    ax1.set_title("Área lógica (desglose por jerarquía)", fontsize=10.5, fontweight="bold")
    ax1.legend(loc="upper right", frameon=True, facecolor="white", edgecolor="#d5dce4", fontsize=8)
    style_axes(ax1, grid_axis="x")

    # 2. BRAM & DSP
    h = 0.32
    ax2.barh(y + h / 2, dsp, color=C_PURPLE, height=h, label="DSP48E1 (de 240)")
    ax2.barh(y - h / 2, bram, color=C_GREEN, height=h, label="Tiles BRAM 36K (de 135)")
    for yi, d, b in zip(y, dsp, bram):
        ax2.text(d + 0.6, yi + h / 2, f"{d}", va="center", fontsize=7.8, color=C_PURPLE)
        ax2.text(b + 0.6, yi - h / 2, f"{b:g}", va="center", fontsize=7.8, color=C_GREEN)
    ax2.set_xlim(0, 84)
    ax2.set_xlabel("Bloques duros dedicados (conteo)", fontsize=10)
    ax2.set_title("Memoria BRAM y DSPs", fontsize=10.5, fontweight="bold")
    ax2.legend(loc="lower right", frameon=True, facecolor="white", edgecolor="#d5dce4", fontsize=8)
    style_axes(ax2, grid_axis="x")

    # 3. WNS / WHS
    ax3.axvline(0.0, color="#111111", linewidth=1.2)
    ax3.axvspan(-0.65, 0.0, color="#fbe4e2", alpha=0.6)
    for yi, w_s, w_h in zip(y, wns, whs):
        if not np.isnan(w_s):
            col_s = C_RED if w_s < 0 else C_TEAL
            ax3.barh(yi + h / 2, w_s, color=col_s, height=h)
            offset = -0.02 if w_s < 0 else 0.02
            ha = "right" if w_s < 0 else "left"
            ax3.text(w_s + offset, yi + h / 2, f"{w_s:+.3f}", va="center", ha=ha, fontsize=7.8, color=col_s)
        else:
            ax3.text(0.04, yi + h / 2, "WNS N/A", va="center", fontsize=7.6, color=C_GRAY)
        col_h = C_RED if w_h < 0 else C_RUST
        ax3.barh(yi - h / 2, w_h, color=col_h, height=h)
        offset_h = -0.02 if w_h < 0 else 0.02
        ha_h = "right" if w_h < 0 else "left"
        ax3.text(w_h + offset_h, yi - h / 2, f"{w_h:+.3f}", va="center", ha=ha_h, fontsize=7.8, color=col_h)

    ax3.set_xlim(-0.78, 1.48)
    ax3.set_xlabel("Slack a 100 MHz (ns) — rojo = falla", fontsize=10)
    ax3.set_title("Cierre temporal (WNS setup / WHS hold)", fontsize=10.5, fontweight="bold")
    ax3.legend(handles=[
        Patch(facecolor=C_TEAL, label="WNS setup ≥ 0"),
        Patch(facecolor=C_RUST, label="WHS hold ≥ 0"),
        Patch(facecolor=C_RED, label="Violación (< 0 ns)"),
    ], loc="lower right", frameon=True, facecolor="white", edgecolor="#d5dce4", fontsize=8)
    style_axes(ax3, grid_axis="x")

    fig.suptitle("Matriz comparativa de implementaciones en Nexys A7-100T (xc7a100tcsg324-1 · Vivado 2024.2 @ 100 MHz)",
                 fontsize=12.5, fontweight="bold")
    fig.savefig(OUT_DIR / "02_matriz_recursos_y_timing_nexys.png", dpi=220)
    plt.close(fig)


def _read_e2e_cycles(log_rel: str) -> tuple[int, int, int]:
    sim_log = (ROOT / log_rel).read_text(encoding="utf-8")
    m = re.search(r"AFIB_E2E_RESULT,(\d+),(\d+),(\d+),", sim_log)
    if not m:
        raise ValueError(f"Missing AFIB_E2E_RESULT in {log_rel}")
    tot, conv, nc = map(int, m.groups())
    return tot, conv, nc


def plot_latency_and_power(rows_by_id: dict[str, dict[str, str]]) -> None:
    vww_csv = read_csv(ROOT / "experiments/conv_dataflows/results/vww-conv3x3-full-packed-int8-xsim/vww-full-summary.csv")
    vww_map = {r["route"]: r for r in vww_csv}
    afib_models = read_csv(ROOT / "experiments/afib_1d/results/xsim-O3/afib_models_accelerated.csv")
    afib_map = {r["model"]: r for r in afib_models}

    min_tot, min_conv, min_nc = _read_e2e_cycles("board/neorv32_bringup/results/xsim-afib-minarea-8x1/simulation.log")
    bal_tot, bal_conv, bal_nc = _read_e2e_cycles("board/neorv32_bringup/results/xsim-afib-cnn1-e2e-56a219dd99/simulation.log")
    m16_tot, m16_conv, m16_nc = _read_e2e_cycles("board/neorv32_bringup/results/xsim-afib-maxeff16-vec/simulation.log")
    m32_tot, m32_conv, m32_nc = _read_e2e_cycles("board/neorv32_bringup/results/xsim-afib-maxeff32-vec/simulation.log")

    fig, (ax1, ax2, ax3) = plt.subplots(1, 3, figsize=(15.4, 5.1), layout="constrained",
                                        gridspec_kw={"width_ratios": [0.92, 1.25, 1.28]})

    # 1. VWW 3x3 8x4 full layer (input ready)
    routes = ["direct_c", "expanded_windows", "compact_strip"]
    r_labels = ["C directo", "AXI ventanas\nexpandidas", "AXI franja\ncompacta (Bloque A)"]
    vals_m = [int(vww_map[k]["cycles_with_input_ready"]) / 1e6 for k in routes]
    colors = [C_GRAY, C_RUST, C_TEAL]
    bars = ax1.bar(r_labels, vals_m, color=colors, width=0.55)
    for b, raw in zip(bars, [int(vww_map[k]["cycles_with_input_ready"]) for k in routes]):
        ax1.text(b.get_x() + b.get_width() / 2, b.get_height() + 0.18,
                 f"{raw/1e6:.2f} M", ha="center", va="bottom", fontsize=8.6, fontweight="bold")
    ax1.annotate("11,82× vs C\n(pack CPU = 0)", xy=(2, vals_m[2]), xytext=(1.35, 3.8),
                 ha="center", fontsize=8.3, fontweight="bold", color=C_TEAL,
                 arrowprops=dict(arrowstyle="->", color=C_TEAL, lw=1.4))
    ax1.set_ylim(0, 9.9)
    ax1.set_ylabel("Millones de ciclos @ 100 MHz", fontsize=9.8)
    ax1.set_title("2D VWW 3×3 completa (18.432 sal.)", fontsize=10.5, fontweight="bold")
    style_axes(ax1, "y")

    # 2. AFib CNN1 E2E latency across versions (SW -> MinArea -> Bal -> MaxEff16 -> MaxEff32)
    cats = ["CNN1 SW\n(NEORV32)", "AFib-MinArea\n(8×1)", "AFib-Bal\n(16×2)", "AFib-MaxEff16\n(16×2+Vec)", "AFib-MaxEff32\n(32×2+Vec)"]
    conv_m = np.array([int(afib_map["CNN1"]["sw_conv1d_cycles"]), min_conv, bal_conv, m16_conv, m32_conv]) / 1e6
    other_m = np.array([int(afib_map["CNN1"]["non_conv1d_sw_cycles"]), min_nc, bal_nc, m16_nc, m32_nc]) / 1e6
    ax2.bar(cats, conv_m, color=C_RUST, width=0.56, label="Conv1D (K=16)")
    ax2.bar(cats, other_m, bottom=conv_m, color=C_TEAL, width=0.56, label="Resto (Pool/ReLU/Add/Dense)")
    sw_cyc = int(afib_map["CNN1"]["sw_model_cycles"])
    totals = conv_m + other_m
    speed_notes = [
        "20,64 M",
        f"4,43 M\n({sw_cyc/min_tot:.2f}×)",
        f"3,67 M\n({sw_cyc/bal_tot:.2f}×)",
        f"1,65 M\n({sw_cyc/m16_tot:.2f}×)",
        f"1,56 M\n({sw_cyc/m32_tot:.2f}×)",
    ]
    for i, (tot, note) in enumerate(zip(totals, speed_notes)):
        ax2.text(i, tot + 0.45, note, ha="center", va="bottom", fontsize=8.1, fontweight="bold",
                 color=C_GREEN if "×" in note else "#222222")
    ax2.annotate("−65,6 % CPU no-Conv\ncon Vector/Pool HW", xy=(3, 3.65), xytext=(2.75, 10.5),
                 ha="center", fontsize=8.1, fontweight="bold", color=C_TEAL,
                 arrowprops=dict(arrowstyle="->", color=C_TEAL, lw=1.3),
                 bbox=dict(boxstyle="round,pad=0.25", fc="white", ec=C_TEAL))
    ax2.text(0.98, 0.72, "Ref. CNN4: 51,27 M SW\n→ 5,29 M* HW (9,70×)", transform=ax2.transAxes,
             ha="right", fontsize=7.6, color=C_GRAY)
    ax2.set_ylim(0, 24.5)
    ax2.set_ylabel("Millones de ciclos @ 100 MHz", fontsize=9.8)
    ax2.set_title("1D AFib CNN1 E2E: ataque al cuello de Amdahl", fontsize=10.5, fontweight="bold")
    ax2.legend(loc="upper right", frameon=True, facecolor="white", edgecolor="#d5dce4", fontsize=7.8)
    style_axes(ax2, "y")

    # 3. SAIF Post-route Power + Energy per inference (E = P_total * T_E2E) from verified matrix
    pwr_specs = [
        ("vww16_dsp", "VWW16\n(16 DSP)", None),
        ("afib_minarea_8x1", "MinArea\n(16 DSP)", min_tot / 1e5),
        ("afib_conv1d", "AFib-Bal\n(40 DSP)", bal_tot / 1e5),
        ("afib_maxeff16_vec", "MaxEff16\n(40 DSP)", m16_tot / 1e5),
        ("afib_maxeff32_vec", "MaxEff32\n(72 DSP)", m32_tot / 1e5),
    ]
    pwr_labels = [f"{lbl}\n{rows_by_id[k]['saif_cov_pct']} % SAIF" for k, lbl, _ in pwr_specs]
    stat = np.array([int(rows_by_id[k]["power_static_mw"]) for k, _, _ in pwr_specs])
    dyn = np.array([int(rows_by_id[k]["power_dyn_mw"]) for k, _, _ in pwr_specs])
    ax3.bar(pwr_labels, stat, color="#b8c2d1", width=0.52, label="Estática FPGA (mW)")
    ax3.bar(pwr_labels, dyn, bottom=stat, color=C_PURPLE, width=0.52, label="Dinámica SAIF (mW)")
    for i, ((_, _, t_ms), s, d) in enumerate(zip(pwr_specs, stat, dyn)):
        ax3.text(i, s / 2, f"{s}", ha="center", va="center", fontsize=8.2, color="#222222")
        ax3.text(i, s + d / 2, f"{d}", ha="center", va="center", fontsize=8.2, color="white", fontweight="bold")
        top_txt = f"{s + d} mW"
        if t_ms is not None:
            e_mj = (s + d) * t_ms / 1000.0
            top_txt += f"\n({e_mj:.2f} mJ)"
        ax3.text(i, s + d + 2.5, top_txt, ha="center", va="bottom", fontsize=8.1, fontweight="bold",
                 color=C_GREEN if (t_ms is not None and (s + d) * t_ms / 1000.0 < 2.5) else "#1f2933")
    ax3.set_ylim(0, 170)
    ax3.set_ylabel("Potencia @ 25 °C (mW) y Energía/inf", fontsize=9.8)
    ax3.set_title("Potencia SAIF y energía E2E (mJ/inf)", fontsize=10.5, fontweight="bold")
    ax3.legend(loc="upper left", frameon=True, facecolor="white", edgecolor="#d5dce4", fontsize=7.8)
    style_axes(ax3, "y")

    fig.suptitle("Evolución medida de latencia E2E, cuello de botella (Amdahl), potencia SAIF y energía en XLR8ML",
                 fontsize=12.0, fontweight="bold")
    fig.savefig(OUT_DIR / "03_evolucion_latencia_y_potencia.png", dpi=220)
    plt.close(fig)


def plot_versioned_tradeoff(rows_by_id: dict[str, dict[str, str]]) -> None:
    """Visualize Resource-Time-Efficiency tradeoffs across versions of the same design families."""
    fig, (ax_vww, ax_conv, ax_afib) = plt.subplots(1, 3, figsize=(16.2, 5.3), layout="constrained",
                                                  gridspec_kw={"width_ratios": [1.05, 1.0, 1.05]})

    # Panel A: VWW 1x1 architectural versions V1 (INT32 SW requant) -> V2 (4-bank LUT) -> V3 (Packed INT8 HW)
    vww_specs = [
        ("vww16_dsp", "V1: DSP + INT32 CPU\n(376k cic · 105 mW)", 376015 / 1000.0, 2.72 / 4.199, C_RUST, "s", (-10, 38)),
        ("vww576_packed", "V3: DSP + Requant INT8 HW\n(82k cic · −78,2 % lat.)", 82097 / 1000.0, 12.47 / 4.954, C_GREEN, "o", (18, 4)),
    ]
    for did, lbl, kcyc, eff, col, marker, off in vww_specs:
        r = rows_by_id[did]
        lut = int(r["total_lut"])
        sz = lut / 16.0
        ax_vww.scatter([kcyc], [eff], s=sz, color=col, alpha=0.82, edgecolors="#1f2933", linewidth=1.6, zorder=5)
        ax_vww.annotate(
            f"{lbl}\n[{lut:,} LUT ({float(r['lut_pct']):.1f}%) · {r['dsp']} DSP · WNS {float(r['wns_ns']):+.3f}]".replace(",", "."),
            xy=(kcyc, eff), xytext=off, textcoords="offset points",
            ha="right" if did == "vww16_dsp" else "left",
            fontsize=7.6, fontweight="bold", color=col,
            arrowprops=dict(arrowstyle="-", color=col, lw=1.0),
        )
    ax_vww.scatter([323.7], [1024 / 323.7 / 8.312], s=8312 / 16.0, color=C_GRAY, alpha=0.65,
                   edgecolors=C_RED, linewidth=1.6, linestyle="--", zorder=4)
    ax_vww.annotate(
        "V2: 4 bancos LUT (8.312 LUT [+98 %])\nsolo −13,9 % lat. op* → baja ef./LUT",
        xy=(323.7, 1024 / 323.7 / 8.312), xytext=(-140, 42), textcoords="offset points",
        fontsize=7.5, color="#333333",
        arrowprops=dict(arrowstyle="-", color=C_GRAY, lw=1.0),
        bbox=dict(boxstyle="round,pad=0.25", fc="#f7f9fc", ec=C_GRAY),
    )
    ax_vww.annotate("", xy=(82.1, 12.47 / 4.954), xytext=(376.0, 2.72 / 4.199),
                    arrowprops=dict(arrowstyle="-|>", color=C_GREEN, lw=2.0, connectionstyle="arc3,rad=0.22"))
    ax_vww.text(280, 1.98, "Salto Pareto V1 → V3:\n+18 % LUT, ×3,88 ef./kLUT",
                fontsize=7.9, color=C_GREEN, fontweight="bold", ha="center")
    ax_vww.text(0.02, 0.90, "V0 (sin DSP): 5.767 LUT pero WNS −0,450 ns (Inviable)\n*V2: tiempo estimado (−13,9 % del banco op. sobre V1)",
                transform=ax_vww.transAxes, fontsize=7.2, color=C_RED)
    ax_vww.set_xlim(35, 555)
    ax_vww.set_ylim(0, 3.15)
    ax_vww.set_xlabel("Tiempo por 16 bloques (kciclos @ 100 MHz) ← mejor", fontsize=9.2)
    ax_vww.set_ylabel("Eficiencia (salidas / kciclo / kLUT) ↑ mejor", fontsize=9.2)
    ax_vww.set_title("A. Familia VWW 1×1 (burbuja = LUTs)", fontsize=10.2, fontweight="bold")
    style_axes(ax_vww, "both")

    # Panel B: Conv 2D -> 1D architectural jump (LUT % vs BRAM %)
    r_c1 = rows_by_id["conv3x3_packed"]
    r_min = rows_by_id["afib_minarea_8x1"]
    r_bal = rows_by_id["afib_conv1d"]
    r_m16 = rows_by_id["afib_maxeff16_vec"]
    r_m32 = rows_by_id["afib_maxeff32_vec"]

    ax_conv.scatter([float(r_c1["lut_pct"])], [float(r_c1["bram_pct"])], s=320, color=C_PURPLE, alpha=0.85,
                    edgecolors="#1f2933", lw=1.6, zorder=5)
    ax_conv.annotate(
        "C1: Conv 2D 3×3 8×4 (Regs LUT)\n39,0 % LUT (24.713) · 5,2 % BRAM · 36 DSP\nWNS +0,096 ns · 50 % ocioso si C_out=2",
        xy=(float(r_c1["lut_pct"]), float(r_c1["bram_pct"])), xytext=(-195, 22), textcoords="offset points",
        fontsize=7.6, fontweight="bold", color=C_PURPLE,
        arrowprops=dict(arrowstyle="-", color=C_PURPLE, lw=1.0),
    )

    afib_pts = [
        (r_min, "MinArea (5,2 % LUT, 16 DSP)", C_GRAY, (18, -36)),
        (r_bal, "AFib-Bal (6,9 % LUT, 40 DSP)", C_GREEN, (20, 18)),
        (r_m16, "MaxEff16 (7,9 % LUT, 40 DSP)", C_TEAL, (20, 42)),
        (r_m32, "MaxEff32 (10,0 % LUT, 72 DSP)", C_RUST, (18, 66)),
    ]
    for row, lbl, col, off in afib_pts:
        ax_conv.scatter([float(row["lut_pct"])], [float(row["bram_pct"])], s=135, color=col, alpha=0.92,
                        edgecolors="#1f2933", lw=1.4, zorder=6)
        ax_conv.annotate(lbl, xy=(float(row["lut_pct"]), float(row["bram_pct"])),
                         xytext=off, textcoords="offset points", fontsize=7.6, fontweight="bold", color=col,
                         arrowprops=dict(arrowstyle="-", color=col, lw=0.9))

    ax_conv.annotate("", xy=(float(r_bal["lut_pct"]) + 0.9, float(r_bal["bram_pct"]) - 0.6),
                     xytext=(float(r_c1["lut_pct"]) - 1.0, float(r_c1["bram_pct"]) + 0.3),
                     arrowprops=dict(arrowstyle="-|>", color=C_GREEN, lw=2.0, connectionstyle="arc3,rad=0.18"))
    ax_conv.text(24.5, 12.2, "−82,2 % LUT\npor +15,5 BRAM\n(dejan 112,5 libres)",
                 fontsize=7.7, color=C_GREEN, fontweight="bold", ha="center",
                 bbox=dict(boxstyle="round,pad=0.25", fc="white", ec=C_GREEN))

    ax_conv.text(0.02, 0.04, "C0 (Conv 2D inicial sin pipeline): WNS −2,836 ns (Inviable @ 100 MHz)",
                 transform=ax_conv.transAxes, fontsize=7.5, color=C_RED, fontweight="bold")
    ax_conv.set_xlim(2, 46.5)
    ax_conv.set_ylim(0, 30)
    ax_conv.set_xlabel("Uso de Slice LUTs (% de 63.400) ← menos área", fontsize=9.2)
    ax_conv.set_ylabel("Uso de Block RAM (% de 135 tiles)", fontsize=9.2)
    ax_conv.set_title("B. Salto Conv 2D → 1D (Área lógica vs. BRAM)", fontsize=10.2, fontweight="bold")
    style_axes(ax_conv, "both")

    # Panel C: AFib sister versions Resource <-> Throughput <-> Energy tradeoff
    afib_versions = [
        (r_min, "AFib-MinArea (8×1)\n16 DSP | 5,36 mJ/inf\n6,86 inf/s/kLUT | WNS +0,911", C_GRAY, (-12, 34), "left"),
        (r_bal, "AFib-Bal (16×2)\n40 DSP | 4,59 mJ/inf\n6,18 inf/s/kLUT | WNS +0,580", C_GREEN, (18, -14), "left"),
        (r_m16, "AFib-MaxEff16 (+Vec · Pareto)\n40 DSP | 2,11 mJ/inf (−54 %)\n12,06 inf/s/kLUT (1,95×) | WNS +0,549", C_TEAL, (-18, -10), "right"),
        (r_m32, "AFib-MaxEff32 (+Vec)\n72 DSP | 2,07 mJ/inf\n10,10 inf/s/kLUT | WNS +0,719", C_RUST, (0, -48), "right"),
    ]
    xs_a, ys_a = [], []
    for row, lbl, col, off, ha in afib_versions:
        luts = int(row["total_lut"])
        cyc = int(row["cycles_or_time"].split()[0])
        thr = 1e8 / cyc
        dsp = int(row["dsp"])
        xs_a.append(luts)
        ys_a.append(thr)
        ax_afib.scatter([luts], [thr], s=dsp * 5.2, color=col, alpha=0.88, edgecolors="#1f2933", lw=1.6, zorder=5)
        ax_afib.annotate(lbl, xy=(luts, thr), xytext=off, textcoords="offset points", ha=ha,
                         fontsize=7.5, fontweight="bold", color=col,
                         arrowprops=dict(arrowstyle="-", color=col, lw=1.0))

    ax_afib.plot(xs_a, ys_a, color="#9aa3b2", lw=1.5, ls="--", zorder=2)
    ax_afib.annotate("Retorno decreciente:\n+80 % DSP (40→72)\nsolo +5,7 % inf/s",
                     xy=(5690, 62.4), xytext=(5100, 68.5), ha="center",
                     fontsize=7.4, color=C_RUST, fontweight="bold",
                     arrowprops=dict(arrowstyle="->", color=C_RUST, lw=1.1),
                     bbox=dict(boxstyle="round,pad=0.22", fc="#fdf6f2", ec=C_RUST))
    ax_afib.set_xlim(2850, 6850)
    ax_afib.set_ylim(14, 77)
    ax_afib.set_xlabel("LUTs totales del SoC (burbuja = nº DSP) ← menos área", fontsize=9.2)
    ax_afib.set_ylabel("Throughput CNN1 E2E (inf/s @ 100 MHz) ↑ mejor", fontsize=9.2)
    ax_afib.set_title("C. Versiones hermanas de AFib (Pareto E2E)", fontsize=10.2, fontweight="bold")
    style_axes(ax_afib, "both")

    fig.suptitle("Metodología de versiones por familia: tradeoff Recursos ↔ Tiempo ↔ Eficiencia ↔ Energía",
                 fontsize=12.2, fontweight="bold")
    fig.savefig(OUT_DIR / "04_tradeoff_familia_versiones.png", dpi=220)
    plt.close(fig)


def main() -> None:
    rows = read_csv(OUT_DIR / "design_matrix.csv")
    rows_by_id = {r["design_id"]: r for r in rows}
    plot_methodology(rows_by_id)
    plot_resources_and_timing(rows)
    plot_latency_and_power(rows_by_id)
    plot_versioned_tradeoff(rows_by_id)
    print("Generated 4 comparison figures in", OUT_DIR)


if __name__ == "__main__":
    main()
