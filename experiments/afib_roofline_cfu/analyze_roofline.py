"""Empirical multi-roof Roofline & Conv1D diagnostic breakdown for XLR8ML (Nexys A7-100T)."""
import csv
from pathlib import Path
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.lines import Line2D

HERE = Path(__file__).resolve().parent
REPO = HERE.parent.parent
OUT = HERE / "results"
CLK_HZ = 100_000_000.0
DDR_CLK_HZ = 1e12 / 12307.0  # ~81.255 MHz from MIG ui_clk in XSim (12307 ps/cycle)


def read_single_csv(path):
    with path.open(encoding="utf-8") as fh:
        return next(csv.DictReader(fh))


def read_csv_rows(path):
    with path.open(encoding="utf-8") as fh:
        return list(csv.DictReader(fh))


def main():
    OUT.mkdir(parents=True, exist_ok=True)

    # Load verified measurements from this experiment and prior archived runs.
    base = read_single_csv(OUT / "sim-dmem-baseline" / "summary.csv")
    cfu = read_single_csv(OUT / "sim-dmem-cfu" / "summary.csv")

    min_c_pure = int(read_single_csv(REPO / "experiments/afib_vec_transport/results/minimal-c-pure-clean/minimal.csv")["total_cycles"])
    min_cpu = int(read_single_csv(REPO / "experiments/afib_vec_transport/results/minimal-cpu-clean/minimal.csv")["total_cycles"])
    min_mmio = int(read_single_csv(REPO / "experiments/afib_vec_transport/results/minimal-mmio-clean/minimal.csv")["total_cycles"])
    min_dmem = int(read_single_csv(REPO / "experiments/afib_vec_transport/results/minimal-dmem-clean/minimal.csv")["total_cycles"])

    vec_sum = {r["variant"]: r for r in read_csv_rows(REPO / "experiments/afib_vec_transport/results/summary.csv") if r["workload"] == "CNN1"}
    dmem_ops = read_csv_rows(REPO / "experiments/afib_vec_transport/results/dmem-final/cycles.csv")

    vww_int32 = read_single_csv(REPO / "experiments/vww_axi/results/vww-k8-b576-O3-fa429a94a0/summary.csv")
    vww_int8 = read_single_csv(REPO / "experiments/vww_axi/results/vww-k8-b576-O3-packed-int8-pipelined-6dccefca2e/summary.csv")
    vww_cfu16 = read_single_csv(REPO / "experiments/vww_axi/results/vww-k8-b16-O3-cfu-ab604b060e/summary.csv")

    echo_rows = {int(r["bytes_per_direction"]): r for r in read_csv_rows(REPO / "experiments/axi_echo/results/axi-echo-CQSCLq/summary.csv")} \
        if (REPO / "experiments/axi_echo/results/axi-echo-CQSCLq/summary.csv").exists() else {}
    # Fallback search for axi_echo summary
    if not echo_rows:
        candidates = list((REPO / "experiments/axi_echo/results").rglob("summary.csv"))
        if candidates:
            echo_rows = {int(r["bytes_per_direction"]): r for r in read_csv_rows(candidates[0])}

    ddr_rows = read_csv_rows(REPO / "experiments/ddr2_burst_dma/results/sim-5c69987934/transfers.csv")
    ddr_rd_1k = next(r for r in ddr_rows if r["single_beat"] == "0" and r["to_ddr"] == "0" and int(r["bytes"]) == 1024)

    # Measured empirical bandwidth ceilings (Bytes/s -> GB/s = B/ns, we use MB/s and GOP/s so OI is OP/Byte).
    # Note: GOP/s = (MB/s / 1000) * (OP/Byte)  ==>  with BW in GB/s, Roof(OI) = BW_GBs * OI [GOP/s].
    bw_dmem_gbs = (4.0 * CLK_HZ) / 1e9  # 4 B/cyc @ 100 MHz = 0.400 GB/s (400 MB/s)
    bw_ddr_gbs = (float(ddr_rd_1k["bytes"]) / float(ddr_rd_1k["ui_cycles"]) * DDR_CLK_HZ) / 1e9  # ~0.173 GB/s
    echo_1k_w_cyc = float(echo_rows[1024]["median_write_cycles"]) if 1024 in echo_rows else 6430.0
    bw_mmio_gbs = (1024.0 / echo_1k_w_cyc * CLK_HZ) / 1e9  # ~0.0159 GB/s (15.9 MB/s)

    # Measured / architectural compute ceilings (1 MAC = 2 OP) @ 100 MHz:
    # AFib-MaxEff32 (32x2 = 64 MAC/cyc = 128 OP/cyc = 12.8 GOP/s)
    # AFib-MaxEff16 (16x2 = 32 MAC/cyc = 64 OP/cyc = 6.4 GOP/s)
    # VWW 4x4 (16 MAC/cyc = 32 OP/cyc = 3.2 GOP/s)
    # NEORV32 + Xcfu dot4 (peak 4 MAC / 2 cyc = 4 OP/cyc = 0.400 GOP/s; practical with lw loop ~20 cyc/4MAC)
    peak_afib32 = 128.0 * CLK_HZ / 1e9   # 12.800 GOP/s
    peak_afib16 = 64.0 * CLK_HZ / 1e9    # 6.400 GOP/s
    peak_vww4x4 = 32.0 * CLK_HZ / 1e9    # 3.200 GOP/s
    peak_xcfu = 4.0 * CLK_HZ / 1e9       # 0.400 GOP/s (4 MAC / 2 cycles issue+valid)

    # --- Compute exact workload OPs and ideal algorithmic bytes ---
    conv_ops = [r for r in dmem_ops if r["operation"] == "conv1d"]
    vec_ops = [r for r in dmem_ops if r["operation"] in ("maxpool", "avgpool", "preact_relu", "residual_add")]

    conv_macs = 0
    conv_bytes_ideal = 0
    for r in conv_ops:
        len_in = int(r["length"])
        stride = int(r["stride"])
        len_out = (len_in + stride - 1) // stride
        c_in = int(r["channels"])
        c_out = 2
        k = 16
        conv_macs += len_out * c_in * c_out * k
        conv_bytes_ideal += len_in * c_in + k * c_in * c_out + len_out * c_out
    conv_gops_total = 2.0 * conv_macs

    # +Vec nominal OPs & tensor bytes across the 35 CNN1 operators:
    vec_op_count = 0
    vec_bytes_ideal = 0
    for r in vec_ops:
        op = r["operation"]
        length = int(r["length"])
        ch = int(r["channels"])
        stride = int(r["stride"])
        len_out = (length + stride - 1) // stride
        if op in ("maxpool", "avgpool"):
            # 1 compare/avg per output element (2 inputs -> 1 output)
            vec_op_count += len_out * ch
            vec_bytes_ideal += length * ch + len_out * ch
        elif op == "preact_relu":
            # 1 scale/shift + 1 clamp per element
            vec_op_count += 2 * length * ch
            vec_bytes_ideal += 2 * length * ch
        elif op == "residual_add":
            # 2 mul + 1 add per element (a*69 + b*59 >> 7)
            vec_op_count += 3 * length * ch
            vec_bytes_ideal += 3 * length * ch

    # Dense(1026 -> 3)
    dense_macs = 1026 * 3
    dense_ops = 2.0 * dense_macs  # 6156 OP
    dense_bytes = 1026 + 1026 * 3 + 3  # 4107 B -> OI = 1.499 OP/B

    # VWW 1x1 (576 blocks = 2304 px, K=8, Cout=16)
    vww_macs_full = 2304 * 8 * 16
    vww_ops_full = 2.0 * vww_macs_full
    vww_bytes_ideal_full = 2304 * 8 + 8 * 16 + 2304 * 16  # 55,424 B
    vww_bytes_axi_int32 = float(vww_int32["input_payload_bytes"]) + float(vww_int32["output_payload_bytes"])
    vww_bytes_axi_int8 = float(vww_int8["axi_total_write_bytes_with_config_and_start"]) + float(vww_int8["axi_total_read_bytes_with_status"])

    # VWW 1x1 (16 blocks = 64 px) CFU dot4 vs C vs AXI
    vww_macs_16 = 64 * 8 * 16
    vww_ops_16 = 2.0 * vww_macs_16
    vww_bytes_ideal_16 = 64 * 8 + 8 * 16 + 64 * 16  # 1,664 B

    # Conv1D cycles from verified runs:
    conv_mac_cycles = float(base["rtl_compute_cycles"])  # 59,063
    conv_req_cycles = float(base["rtl_requant_cycles"])  # 35,492
    conv_spad_in = float(base["rtl_spad_in_cycles"])     # 7,635
    conv_spad_out = float(base["rtl_spad_out_cycles"])   # 7,187
    conv_spad_e2e_hist = 181245.0                        # uninstrumented Conv1D (mmio-historical)
    conv_spad_instr = float(vec_sum["dmem"]["conv1d_cycles"])  # 232,275

    # Derived diagnostic split of uninstrumented Conv1D (181,245 cycles):
    conv_rtl_measured = conv_mac_cycles + conv_req_cycles + conv_spad_in + conv_spad_out
    conv_cpu_ctrl_est = conv_spad_e2e_hist - conv_rtl_measured  # setup + window calc + REG_START + polling/AXI

    # Measured Dense cycles:
    dense_sw_cyc = float(base["dense_sw_cycles"])  # 83,511
    dense_cfu_cyc = float(cfu["dense_cfu_cycles"])  # 14,869

    # +Vec cycles (instrumented A/B/C and RTL pure core of C):
    vec_a_cyc = float(vec_sum["cpu"]["vec_total_cycles"])
    vec_b_cyc = float(vec_sum["mmio"]["vec_total_cycles"])
    vec_c_cyc = float(vec_sum["dmem"]["vec_total_cycles"])
    vec_c_rtl_cyc = float(vec_sum["dmem"]["vec_core_cycles"])

    # Helper to compute Roofline record
    def point(name, family, ops, bytes_, cycles, roof_name, roof_ceiling_gops, note):
        oi = ops / bytes_
        gops = (ops / cycles) * (CLK_HZ / 1e9)
        mac_per_cyc = (ops / 2.0) / cycles
        pct = (gops / roof_ceiling_gops) * 100.0 if roof_ceiling_gops > 0 else 0.0
        return {
            "point": name,
            "family": family,
            "ops": int(ops),
            "bytes": int(bytes_),
            "oi_op_per_byte": f"{oi:.4f}",
            "oi_mac_per_byte": f"{oi/2.0:.4f}",
            "cycles_100mhz": int(cycles),
            "mac_per_cycle": f"{mac_per_cyc:.4f}",
            "achieved_gops": f"{gops:.4f}",
            "active_roof": roof_name,
            "roof_ceiling_gops": f"{roof_ceiling_gops:.4f}",
            "pct_of_active_roof": f"{pct:.2f}",
            "notes": note,
        }

    def eff_roof(oi, bw_gbs, peak_gops):
        return min(bw_gbs * oi, peak_gops)

    points = [
        point(
            "Conv1D MAC core (32x2)", "Conv1D",
            conv_gops_total, conv_bytes_ideal, conv_mac_cycles,
            "DMEM+AFib32", eff_roof(conv_gops_total / conv_bytes_ideal, bw_dmem_gbs, peak_afib32),
            "Pure systolic compute (AFIB_RTL_DIAG compute_cycles=59063)",
        ),
        point(
            "Conv1D Scratchpad (uninstr.)", "Conv1D",
            conv_gops_total, conv_bytes_ideal, conv_spad_e2e_hist,
            "DMEM+AFib32", eff_roof(conv_gops_total / conv_bytes_ideal, bw_dmem_gbs, peak_afib32),
            "19 layers E2E incl. setup/window/requant/spad/polling (181245 cyc)",
        ),
        point(
            "Conv1D Scratchpad (instr.)", "Conv1D",
            conv_gops_total, conv_bytes_ideal, conv_spad_instr,
            "DMEM+AFib32", eff_roof(conv_gops_total / conv_bytes_ideal, bw_dmem_gbs, peak_afib32),
            "Instrumented window (dmem-final/cycles.csv=232275 cyc)",
        ),
        point(
            "+Vec CPU (Var A)", "+Vec",
            vec_op_count, vec_bytes_ideal, vec_a_cyc,
            "DMEM", bw_dmem_gbs * (vec_op_count / vec_bytes_ideal),
            "35 non-conv ops on NEORV32 C (dmem-final/cpu)",
        ),
        point(
            "+Vec MMIO (Var B)", "+Vec",
            vec_op_count, vec_bytes_ideal, vec_b_cyc,
            "MMIO", bw_mmio_gbs * (vec_op_count / vec_bytes_ideal),
            "35 non-conv ops via AXI4 MMIO (instr., mmio-final)",
        ),
        point(
            "+Vec DMEM (Var C, E2E)", "+Vec",
            vec_op_count, vec_bytes_ideal, vec_c_cyc,
            "DMEM", bw_dmem_gbs * (vec_op_count / vec_bytes_ideal),
            "35 non-conv ops via DMEM Port B (instr., dmem-final)",
        ),
        point(
            "+Vec DMEM (Var C, RTL)", "+Vec",
            vec_op_count, vec_bytes_ideal, vec_c_rtl_cyc,
            "DMEM", bw_dmem_gbs * (vec_op_count / vec_bytes_ideal),
            "Pure RTL core cycles across 35 ops (38151 cyc)",
        ),
        point(
            "Dense(1026->3) C scalar", "Dense",
            dense_ops, dense_bytes, dense_sw_cyc,
            "DMEM+Xcfu", eff_roof(dense_ops / dense_bytes, bw_dmem_gbs, peak_xcfu),
            "Baseline NEORV32 scalar C (dmem_baseline=83511 cyc)",
        ),
        point(
            "Dense(1026->3) Xcfu dot4", "Dense",
            dense_ops, dense_bytes, dense_cfu_cyc,
            "DMEM+Xcfu", eff_roof(dense_ops / dense_bytes, bw_dmem_gbs, peak_xcfu),
            "NEORV32 Xcfu dot4 w/ prepacked aligned weights (14869 cyc)",
        ),
        point(
            "VWW 1x1 C scalar (576 blk)", "VWW",
            vww_ops_full, vww_bytes_ideal_full, float(vww_int32["sw_cycles"]),
            "DMEM+VWW4x4", eff_roof(vww_ops_full / vww_bytes_ideal_full, bw_dmem_gbs, peak_vww4x4),
            "Full layer SW reference GCC -O3 (8,850,511 cyc)",
        ),
        point(
            "VWW 1x1 AXI INT32 (576 blk)", "VWW",
            vww_ops_full, vww_bytes_axi_int32, float(vww_int32["axi_total_cycles"]),
            "MMIO+VWW4x4", eff_roof(vww_ops_full / vww_bytes_axi_int32, bw_mmio_gbs, peak_vww4x4),
            "Full layer AXI INT32 return w/ actual AXI bytes",
        ),
        point(
            "VWW 1x1 AXI INT8 pipe (576 blk)", "VWW",
            vww_ops_full, vww_bytes_axi_int8, float(vww_int8["axi_layer_cycles_with_config"]),
            "MMIO+VWW4x4", eff_roof(vww_ops_full / vww_bytes_axi_int8, bw_mmio_gbs, peak_vww4x4),
            "Full layer pipelined INT8 requant w/ actual AXI bytes",
        ),
        point(
            "VWW 1x1 CFU dot4 (16 blk)", "VWW",
            vww_ops_16, vww_bytes_ideal_16, float(vww_cfu16["cfu_total_cycles"]),
            "DMEM+Xcfu", eff_roof(vww_ops_16 / vww_bytes_ideal_16, bw_dmem_gbs, peak_xcfu),
            "16 blocks NEORV32 Xcfu dot4 (174,408 cyc, CPU requant)",
        ),
    ]

    csv_path = OUT / "roofline_metrics.csv"
    with csv_path.open("w", newline="", encoding="utf-8") as fh:
        writer = csv.DictWriter(fh, fieldnames=list(points[0].keys()))
        writer.writeheader()
        writer.writerows(points)

    # Also emit ridge points & Conv1D breakdown summary CSV
    ridge_path = OUT / "roofline_ceilings.csv"
    ceilings = [
        ("AFib-MaxEff32 (32x2)", peak_afib32, "DMEM Port B", bw_dmem_gbs),
        ("AFib-MaxEff32 (32x2)", peak_afib32, "DDR2 Burst DMA (81.25 MHz)", bw_ddr_gbs),
        ("AFib-MaxEff32 (32x2)", peak_afib32, "AXI4 MMIO CPU", bw_mmio_gbs),
        ("AFib-MaxEff16 (16x2)", peak_afib16, "DMEM Port B", bw_dmem_gbs),
        ("VWW 4x4", peak_vww4x4, "DMEM Port B", bw_dmem_gbs),
        ("VWW 4x4", peak_vww4x4, "AXI4 MMIO CPU", bw_mmio_gbs),
        ("NEORV32 + Xcfu dot4", peak_xcfu, "DMEM Port A (CPU)", bw_dmem_gbs),
    ]
    with ridge_path.open("w", newline="", encoding="utf-8") as fh:
        w = csv.writer(fh)
        w.writerow(["compute_unit", "peak_gops", "link", "bw_gbs", "ridge_op_per_byte", "ridge_mac_per_byte"])
        for cu, pk, lnk, bw in ceilings:
            ridge = pk / bw
            w.writerow([cu, f"{pk:.4f}", lnk, f"{bw:.4f}", f"{ridge:.2f}", f"{ridge/2.0:.2f}"])

    # ================= Figure 1: Empirical Multi-Roof Roofline =================
    fig, ax = plt.subplots(figsize=(10.5, 6.4), dpi=180)
    oi_x = np.logspace(-1, 3.0, 500)

    # Bandwidth slopes
    ax.plot(oi_x, np.minimum(bw_dmem_gbs * oi_x, peak_afib32), color="#1f77b4", lw=2.2,
            label=f"DMEM Port B ({bw_dmem_gbs*1000:.0f} MB/s) → AFib-MaxEff32 ({peak_afib32:.1f} GOP/s)")
    ax.plot(oi_x, np.minimum(bw_ddr_gbs * oi_x, peak_afib32), color="#ff7f0e", lw=1.8, ls="--",
            label=f"DDR2 Burst DMA ({bw_ddr_gbs*1000:.1f} MB/s @ 81.3 MHz)")
    ax.plot(oi_x, np.minimum(bw_mmio_gbs * oi_x, peak_afib32), color="#d62728", lw=1.8, ls=":",
            label=f"AXI4 MMIO CPU ({bw_mmio_gbs*1000:.1f} MB/s, measured AXI-Echo 1 KiB)")

    # Lower compute ceilings (horizontal dashed segments)
    ax.axhline(peak_vww4x4, xmin=0.0, xmax=1.0, color="#9467bd", lw=1.1, ls="-.", alpha=0.65)
    ax.text(0.115, peak_vww4x4 * 1.10, f"VWW 4×4 peak ({peak_vww4x4:.1f} GOP/s)", fontsize=7.8, color="#6a3d9a")
    ax.axhline(peak_xcfu, xmin=0.0, xmax=1.0, color="#2ca02c", lw=1.1, ls="-.", alpha=0.65)
    ax.text(0.115, peak_xcfu * 1.10, f"NEORV32 + Xcfu dot4 peak ({peak_xcfu:.2f} GOP/s)", fontsize=7.8, color="#1b7a1b")

    # Ridge points highlight for DMEM+AFib32
    ridge_dmem_afib = peak_afib32 / bw_dmem_gbs
    ax.scatter([ridge_dmem_afib], [peak_afib32], s=70, marker="D", color="#1f77b4", zorder=6)
    ax.annotate(f"Ridge DMEM/AFib32\n{ridge_dmem_afib:.0f} OP/B",
                xy=(ridge_dmem_afib, peak_afib32), xytext=(ridge_dmem_afib * 0.30, peak_afib32 * 0.80),
                fontsize=7.6, color="#1f77b4", fontweight="bold",
                arrowprops=dict(arrowstyle="->", color="#1f77b4", lw=0.9))

    fam_style = {
        "Conv1D": ("o", "#0b5394"),
        "+Vec": ("s", "#2ca02c"),
        "Dense": ("^", "#d95f02"),
        "VWW": ("P", "#7b3294"),
    }

    # Manual label offsets (dx_factor, dy_factor, ha) to prevent overlaps
    offsets = {
        "Conv1D MAC core (32x2)": (1.16, 0.96, "left"),
        "Conv1D Scratchpad (uninstr.)": (1.16, 1.04, "left"),
        "Conv1D Scratchpad (instr.)": (0.86, 0.80, "right"),
        "+Vec CPU (Var A)": (1.16, 0.92, "left"),
        "+Vec MMIO (Var B)": (1.16, 0.92, "left"),
        "+Vec DMEM (Var C, E2E)": (1.16, 0.85, "left"),
        "+Vec DMEM (Var C, RTL)": (1.16, 1.16, "left"),
        "Dense(1026->3) C scalar": (1.00, 0.56, "center"),
        "Dense(1026->3) Xcfu dot4": (1.00, 1.50, "center"),
        "VWW 1x1 C scalar (576 blk)": (1.16, 0.82, "left"),
        "VWW 1x1 AXI INT32 (576 blk)": (1.08, 0.66, "left"),
        "VWW 1x1 AXI INT8 pipe (576 blk)": (1.18, 1.05, "left"),
        "VWW 1x1 CFU dot4 (16 blk)": (1.16, 1.16, "left"),
    }

    pt_map = {}
    for p in points:
        x = float(p["oi_op_per_byte"])
        y = float(p["achieved_gops"])
        pt_map[p["point"]] = (x, y)
        mk, col = fam_style[p["family"]]
        ax.scatter([x], [y], s=68, marker=mk, color=col, edgecolor="white", linewidth=0.6, zorder=7)
        fx, fy, ha = offsets.get(p["point"], (1.15, 1.0, "left"))
        short = p["point"].replace(" (576 blk)", "").replace(" (16 blk)", " 16b")
        ax.text(x * fx, y * fy, short, fontsize=7.0, color="#1a1a1a", va="center", ha=ha)

    # Evolution arrows
    arrows = [
        ("Dense(1026->3) C scalar", "Dense(1026->3) Xcfu dot4", "#d95f02"),
        ("+Vec MMIO (Var B)", "+Vec DMEM (Var C, E2E)", "#2ca02c"),
        ("Conv1D Scratchpad (uninstr.)", "Conv1D MAC core (32x2)", "#0b5394"),
        ("VWW 1x1 AXI INT32 (576 blk)", "VWW 1x1 AXI INT8 pipe (576 blk)", "#7b3294"),
    ]
    for src, dst, col in arrows:
        x0, y0 = pt_map[src]
        x1, y1 = pt_map[dst]
        ax.annotate("", xy=(x1, y1), xytext=(x0, y0),
                    arrowprops=dict(arrowstyle="-|>", color=col, lw=1.2, alpha=0.65, shrinkA=6, shrinkB=6))

    ax.set_xscale("log")
    ax.set_yscale("log")
    ax.set_xlim(0.1, 200.0)
    ax.set_ylim(0.0005, 28.0)
    ax.grid(True, which="both", linestyle=":", linewidth=0.5, alpha=0.5)
    ax.set_xlabel("Intensidad operacional (OP / Byte; 1 MAC = 2 OP)", fontsize=10.5)
    ax.set_ylabel("Rendimiento efectivo (GOP/s @ 100 MHz)", fontsize=10.5)
    ax.set_title("Roofline empírico de XLR8ML en Nexys A7-100T (techos medidos y puntos verificados en XSim)",
                 fontsize=11.5, fontweight="bold")

    handles, labels = ax.get_legend_handles_labels()
    for fam, (mk, col) in fam_style.items():
        handles.append(Line2D([0], [0], marker=mk, color="w", label=f"Carga: {fam}",
                              markerfacecolor=col, markersize=8))
    ax.legend(handles=handles, loc="lower right", fontsize=7.6, framealpha=0.92, ncol=2)

    fig.tight_layout()
    fig.savefig(OUT / "roofline_nexys.png", dpi=180)
    plt.close(fig)

    # ================= Figure 2: E2E Progression + Conv1D RTL Diagnostic Breakdown =================
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(12.2, 5.2), dpi=180, gridspec_kw={"width_ratios": [1.15, 1.0]})

    # Panel A: Clean minimal E2E progression (excluding c_pure or using log scale)
    e2e_labels = ["A: CPU\n(Conv1D SPAD)", "B: +Vec\nMMIO", "C: +Vec\nDMEM", "C + Xcfu\n(medido*)", "C + Xcfu\n(sin divu**)"]
    e2e_vals = [
        min_cpu / 1000.0,
        min_mmio / 1000.0,
        min_dmem / 1000.0,
        int(cfu["total_cycles"]) / 1000.0,
        (int(base["total_cycles"]) - (int(cfu["dense_sw_cycles"]) - int(cfu["dense_cfu_cycles"]))) / 1000.0,
    ]
    e2e_cols = ["#7f7f7f", "#d62728", "#1f77b4", "#ff7f0e", "#2ca02c"]
    bars = ax1.bar(e2e_labels, e2e_vals, color=e2e_cols, width=0.58, edgecolor="#222222", linewidth=0.5)
    ax1.set_ylabel("Ciclos E2E de CNN1 (miles @ 100 MHz)", fontsize=9.8)
    ax1.set_title("Progresión E2E limpia de CNN1\n(sin RNG sintético; C puro = 20.792k ciclos)", fontsize=10.5, fontweight="bold")
    ax1.grid(axis="y", linestyle=":", alpha=0.55)
    ax1.set_ylim(0, max(e2e_vals) * 1.24)
    for b, v in zip(bars, e2e_vals):
        ax1.text(b.get_x() + b.get_width() / 2.0, v + 55, f"{v:,.1f}k\n({v/100:.2f} ms)",
                 ha="center", va="bottom", fontsize=7.6, fontweight="bold")
    ax1.text(0.98, 0.93,
             "*Incluye +21k cyc por divu en Conv1D\n (IPA-CP GCC en dmem_cfu).\n**Proyección: baseline Conv1D +\n ahorro Dense Xcfu (−68,6k cyc).",
             transform=ax1.transAxes, fontsize=7.1, color="#333333", va="top", ha="right",
             bbox=dict(boxstyle="round,pad=0.35", facecolor="#f7f7f7", edgecolor="#bbbbbb"))

    # Panel B: Exact RTL diagnostic split inside uninstrumented Conv1D (181,245 cycles)
    bd_labels = [
        "MAC puro\n(compute_cycles)",
        "Requant serial\n(1 B/cyc + pipe)",
        "spad_in\n(DMEM→ring)",
        "spad_out\n(pack→DMEM)",
        "Control CPU +\nsetup + polling*",
    ]
    bd_vals = [conv_mac_cycles, conv_req_cycles, conv_spad_in, conv_spad_out, conv_cpu_ctrl_est]
    bd_pcts = [100.0 * v / conv_spad_e2e_hist for v in bd_vals]
    bd_cols = ["#0b5394", "#e69f00", "#17becf", "#9467bd", "#d62728"]
    y_pos = np.arange(len(bd_labels))
    hbars = ax2.barh(y_pos, [v / 1000.0 for v in bd_vals], color=bd_cols, height=0.58, edgecolor="#222222", linewidth=0.5)
    ax2.set_yticks(y_pos)
    ax2.set_yticklabels(bd_labels, fontsize=8.4)
    ax2.invert_yaxis()
    ax2.set_xlabel("Ciclos en 19 capas / 467 teselas (miles)", fontsize=9.8)
    ax2.set_title("Desglose exacto de Conv1D (181.245 ciclos)\nabierto por AFIB_RTL_DIAG", fontsize=10.5, fontweight="bold")
    ax2.grid(axis="x", linestyle=":", alpha=0.55)
    ax2.set_xlim(0, max(bd_vals) / 1000.0 * 1.38)
    for b, v, pct in zip(hbars, bd_vals, bd_pcts):
        ax2.text(v / 1000.0 + 1.4, b.get_y() + b.get_height() / 2.0,
                 f"{v:,.0f} ({pct:.1f}%)", va="center", ha="left", fontsize=7.8, fontweight="bold")
    ax2.set_ylim(len(bd_labels) - 0.1, -0.6)
    ax2.text(0.5, -0.17, "*Residual = 181.245 − (MAC + Requant + spad_in + spad_out); incluye setup, cálculo de ventana y polling.",
             transform=ax2.transAxes, fontsize=6.8, color="#444444", ha="center", va="top")

    fig.tight_layout()
    fig.subplots_adjust(bottom=0.17)
    fig.savefig(OUT / "e2e_and_conv1d_breakdown.png", dpi=180)
    plt.close(fig)

    print("ROOFLINE_ANALYSIS DONE")
    print(f"  Ceilings: DMEM={bw_dmem_gbs*1000:.1f} MB/s, DDR2={bw_ddr_gbs*1000:.1f} MB/s, MMIO={bw_mmio_gbs*1000:.1f} MB/s")
    print(f"  Conv1D diag (181245 cyc): MAC={conv_mac_cycles:.0f} req={conv_req_cycles:.0f} spad_in={conv_spad_in:.0f} spad_out={conv_spad_out:.0f} cpu_ctrl_est={conv_cpu_ctrl_est:.0f}")
    print(f"  Saved: {csv_path}, {ridge_path}, {OUT / 'roofline_nexys.png'}, {OUT / 'e2e_and_conv1d_breakdown.png'}")


if __name__ == "__main__":
    main()
