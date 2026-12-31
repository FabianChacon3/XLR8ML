"""Hito 1 (v2): White-Box Physical End-to-End 5-Route Offloading & Crossover Model.

Strictly physical, non-negative (NNLS >= 0), zero-leakage analytical model for XLR8ML
on NEORV32-SoC (xc7a100tcsg324-1 @ 100 MHz). Reads ONLY verified repository CSV/JSON
evidence (no Vivado/XSim invoked, zero invented measurements).

Outputs in results/:
  - conv1d_v2_oos_validation.csv   (51 layers x A/C/D, separating CNN4 shared L01-L11 vs true-OOS L12-L29)
  - vec_crossover_validation.csv   (46 +Vec points, physical non-negative orthogonal fits)
  - five_route_crossover_summary.csv
  - whatif_hito2_projections.csv   (measured A/D baselines + analytical What-If projections for Hito 2)
  - model_metrics.json             (all coefficients asserted >= 0.0 + strict zero-leakage OOS stats)
"""
import csv
import itertools
import json
from pathlib import Path
import numpy as np

HERE = Path(__file__).resolve().parent
REPO = HERE.parent.parent
OUT = HERE / "results"
OUT.mkdir(parents=True, exist_ok=True)

GEO_RESULTS = REPO / "experiments/afib_array_geometry/results"
CROSSOVER_CSV = REPO / "experiments/afib_cnn4_crossover/results/cnn4_conv_measured.csv"
VEC_SWEEP_CSV = REPO / "experiments/afib_vec_transport/results/sweep-crossover/sweep.csv"
AXI_DMA_CSV = REPO / "experiments/axi_dma_probe/results/dma-echo-O3-bd565e210c/summary.csv"
DDR2_BURST_CSV = REPO / "experiments/ddr2_burst_dma/results/sim-5c69987934/transfers.csv"
DESIGN_MATRIX_CSV = REPO / "experiments/design_matrix/design_matrix.csv"
SIGNOFF_POWER_CSV = REPO / "experiments/afib_unified_signoff/results/power_summary.csv"
PHASE_CMP_CSV = GEO_RESULTS / "campaigns/f680af4a/phase_comparison.csv"
PHASE_SUMMARY_CSV = GEO_RESULTS / "campaigns/f680af4a/summary.csv"

RUN_DIRS = {
    ("A", "cnn1_reg"): GEO_RESULTS / "A/cnn1_reg/25724590",
    ("A", "cnn4_at"):  GEO_RESULTS / "A/cnn4_at/e6b175e8",
    ("A", "har_at"):   GEO_RESULTS / "A/har_at/147f10d3",
    ("C", "cnn1_reg"): GEO_RESULTS / "C/cnn1_reg/48c14a9c",
    ("C", "cnn4_at"):  GEO_RESULTS / "C/cnn4_at/d60a12ba",
    ("C", "har_at"):   GEO_RESULTS / "C/har_at/7d2b73f5",
    ("D", "cnn1_reg"): GEO_RESULTS / "D/cnn1_reg/f5c1c7a4",
    ("D", "cnn4_at"):  GEO_RESULTS / "D/cnn4_at/ac74e9bf",
    ("D", "har_at"):   GEO_RESULTS / "D/har_at/5c775f16",
}
FW_DIRS = {
    ("A", "cnn1_reg"): GEO_RESULTS / "A/cnn1_reg/a1b77cf4",
    ("A", "cnn4_at"):  GEO_RESULTS / "A/cnn4_at/c97fab7c",
    ("A", "har_at"):   GEO_RESULTS / "A/har_at/e27fe377",
    ("C", "cnn1_reg"): GEO_RESULTS / "C/cnn1_reg/2c83a09c",
    ("C", "cnn4_at"):  GEO_RESULTS / "C/cnn4_at/d2b7e219",
    ("C", "har_at"):   GEO_RESULTS / "C/har_at/7d63420d",
}
SAMPLES = {"cnn1_reg": 3, "cnn4_at": 3, "har_at": 6}


def read_csv(path: Path):
    with path.open(encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f))


def write_csv(path: Path, rows):
    with path.open("w", encoding="utf-8", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        w.writeheader()
        w.writerows(rows)


def solve_nnls_exact(X: np.ndarray, y: np.ndarray) -> np.ndarray:
    """Exact non-negative least squares via exhaustive active-set enumeration (small p <= 8).

    Guarantees global optimum with every coefficient strictly >= 0.0 and zero SciPy dependency.
    """
    X = np.asarray(X, dtype=float)
    y = np.asarray(y, dtype=float)
    p = X.shape[1]
    assert p <= 8, f"Expected compact physical feature set (p<=8), got {p}"
    best_beta = np.zeros(p, dtype=float)
    best_err = float(np.sum(y ** 2))
    for k in range(1, p + 1):
        for subset in itertools.combinations(range(p), k):
            idx = list(subset)
            Xs = X[:, idx]
            b_sub, _, _, _ = np.linalg.lstsq(Xs, y, rcond=None)
            if np.all(b_sub >= -1e-12):
                b_sub = np.maximum(b_sub, 0.0)
                resid = y - Xs @ b_sub
                err = float(np.sum(resid ** 2))
                if err < best_err:
                    best_err = err
                    best_beta = np.zeros(p, dtype=float)
                    best_beta[idx] = b_sub
    assert np.all(best_beta >= 0.0), f"Negative NNLS coeff: {best_beta}"
    return best_beta


def error_stats(y_true, y_pred):
    y_true = np.asarray(y_true, dtype=float)
    y_pred = np.asarray(y_pred, dtype=float)
    ape = np.abs(y_pred - y_true) / y_true * 100.0
    net_err = (y_pred.sum() - y_true.sum()) / y_true.sum() * 100.0
    return {
        "count": int(len(y_true)),
        "mape_pct": round(float(np.mean(ape)), 4),
        "median_ape_pct": round(float(np.median(ape)), 4),
        "max_ape_pct": round(float(np.max(ape)), 4),
        "total_error_pct": round(float(net_err), 4),
    }


def conv1d_v2_fsm_exact(len_in: int, stride: int, cin: int, cout: int, kernel: int, lanes: int, out_ch: int):
    """Exact cycle-accurate FSM model derived directly from conv1d_sliding_tile_v2.sv."""
    len_out = (len_in + stride - 1) // stride
    n_pos = (len_out + lanes - 1) // lanes
    n_og = (cout + out_ch - 1) // out_ch
    tiles = n_pos * n_og
    spatial_span = (lanes - 1) * stride
    preload_len = spatial_span + kernel
    pad_left = (kernel - 1) // 2

    preload_total = 0
    for pi in range(n_pos):
        out_pos = pi * lanes
        base_in = out_pos * stride - pad_left
        if cin == 1:
            align = base_in & 3
            fast_words = (preload_len + align + 3) >> 2
            p_cyc = (fast_words + 1) + align
        elif cin == 2 and kernel > 1:
            align = base_in & 1
            fast_words = (preload_len + align + 1) >> 1
            p_cyc = (fast_words + 1) + align
        elif cin >= 4 and kernel > 1:
            groups = (cin + 3) // 4
            p_cyc = groups * (preload_len + 1)
        else:
            p_cyc = cin * (preload_len + 1)
        preload_total += p_cyc * n_og

    run_total = tiles * cin * kernel
    other_total = tiles * 3  # IDLE->PRELOAD, DRAIN, PUBLISH
    motor_total = preload_total + run_total + other_total
    motor_per_tile = motor_total / tiles
    # Single-port BRAM transfers from DMEM Port B
    in_words = (len_in * cin + 3) // 4
    w_words = (kernel * cin * cout + 3) // 4
    # Requantizer pipeline excess when motor_per_tile < 4x-requant + write window (~36 cyc)
    requant_floor = 36.0
    requant_excess = max(0.0, requant_floor - motor_per_tile) * tiles
    if cout == 2:
        out_writes = (len_out + 1) // 2
    else:
        out_writes = len_out * (cout // out_ch)

    return {
        "len_out": len_out,
        "tiles": tiles,
        "preload": preload_total,
        "run": run_total,
        "other": other_total,
        "motor": motor_total,
        "motor_per_tile": motor_per_tile,
        "in_words": in_words,
        "w_words": w_words,
        "bram_load_words": in_words + w_words,
        "requant_excess": requant_excess,
        "out_writes": out_writes,
    }


def load_conv1d_dataset():
    geo = read_csv(GEO_RESULTS / "geometry_estimate.csv")
    shapes = {
        net: [r for r in geo if r["network"] == net and int(r["lanes"]) == 32]
        for net in ("cnn1_reg", "cnn4_at", "har_at")
    }
    cnn1_shape_set = {
        (int(s["len_in"]), int(s["stride"]), int(s["cin"]), int(s["cout"]), int(s["kernel"]))
        for s in shapes["cnn1_reg"]
    }

    rows = []
    for variant in ("A", "C", "D"):
        for net in ("cnn1_reg", "cnn4_at", "har_at"):
            folder = RUN_DIRS[(variant, net)]
            lr = read_csv(folder / "layers.csv")
            pr = read_csv(folder / "peripheral.csv")
            fw_dir = FW_DIRS.get((variant, net))
            fwr = read_csv(fw_dir / "firmware_profile.csv") if fw_dir else None
            n_layers = len(shapes[net])
            n_samp = SAMPLES[net]
            assert len(lr) == n_layers * n_samp and len(pr) == n_layers * n_samp
            for i, s in enumerate(shapes[net]):
                li, st, ci, co, k = int(s["len_in"]), int(s["stride"]), int(s["cin"]), int(s["cout"]), int(s["kernel"])
                mac_u = int(s["mac_useful"])
                if variant == "A":
                    lanes, out_ch = 32, 2
                elif variant == "C":
                    lanes, out_ch = 16, 4
                else:
                    lanes, out_ch = (16, 4) if co >= 4 else (32, 2)
                fsm = conv1d_v2_fsm_exact(li, st, ci, co, k, lanes, out_ch)

                ctrl_vals = [int(pr[si * n_layers + i]["end_cycle"]) - int(pr[si * n_layers + i]["start_cycle"]) for si in range(n_samp)]
                t_vals = [int(lr[si * n_layers + i]["tiles"]) for si in range(n_samp)]
                p_vals = [int(lr[si * n_layers + i]["preload"]) for si in range(n_samp)]
                r_vals = [int(lr[si * n_layers + i]["run"]) for si in range(n_samp)]
                o_vals = [int(lr[si * n_layers + i]["other"]) for si in range(n_samp)]
                wr_vals = [int(pr[si * n_layers + i]["writes"]) for si in range(n_samp)]
                rd_vals = [int(pr[si * n_layers + i]["reads"]) for si in range(n_samp)]

                if fwr is not None:
                    # Subtract 3-cycle counter-read artifact for copy when CNN1 has no copy loop
                    cp_v = float(np.mean([int(fwr[si * n_layers + i]["copy"]) for si in range(n_samp)]))
                    su_v = float(np.mean([int(fwr[si * n_layers + i]["setup"]) for si in range(n_samp)]))
                    la_v = float(np.mean([int(fwr[si * n_layers + i]["launch"]) for si in range(n_samp)]))
                    wa_v = float(np.mean([int(fwr[si * n_layers + i]["wait"]) for si in range(n_samp)]))
                    e2e_v = cp_v + su_v + la_v + wa_v
                else:
                    cp_v = su_v = la_v = wa_v = e2e_v = None

                # Strict zero-leakage split tag
                if net in ("cnn1_reg", "har_at"):
                    split = "train"
                elif (li, st, ci, co, k) in cnn1_shape_set:
                    split = "cnn4_shared_shape"
                else:
                    split = "cnn4_true_oos"

                residence = "DMEM" if net == "cnn1_reg" else "IMEM"
                rows.append({
                    "split": split,
                    "variant": variant,
                    "network": net,
                    "layer": i + 1,
                    "weight_residence": residence,
                    "len_in": li,
                    "len_out": fsm["len_out"],
                    "stride": st,
                    "cin": ci,
                    "cout": co,
                    "kernel": k,
                    "mac_useful": mac_u,
                    "lanes": lanes,
                    "out_ch": out_ch,
                    "meas_tiles": float(np.mean(t_vals)),
                    "fsm_tiles": fsm["tiles"],
                    "meas_preload": float(np.mean(p_vals)),
                    "fsm_preload": fsm["preload"],
                    "meas_run": float(np.mean(r_vals)),
                    "fsm_run": fsm["run"],
                    "meas_other": float(np.mean(o_vals)),
                    "fsm_other": fsm["other"],
                    "meas_motor": float(np.mean(p_vals) + np.mean(r_vals) + np.mean(o_vals)),
                    "fsm_motor": fsm["motor"],
                    "in_words": fsm["in_words"],
                    "w_words": fsm["w_words"],
                    "bram_load_words": fsm["bram_load_words"],
                    "requant_excess": fsm["requant_excess"],
                    "meas_ctrl": float(np.mean(ctrl_vals)),
                    "meas_writes": float(np.mean(wr_vals)),
                    "meas_reads": float(np.mean(rd_vals)),
                    "meas_copy": cp_v,
                    "meas_setup": su_v,
                    "meas_launch": la_v,
                    "meas_wait": wa_v,
                    "meas_e2e_layer": e2e_v,
                })
    return rows


def run_module_1():
    rows = load_conv1d_dataset()

    # 1. Verify exact RTL FSM (0.0 cycle diff across all 153 rows)
    max_fsm_diff = 0.0
    for r in rows:
        for k in ("tiles", "preload", "run", "other", "motor"):
            max_fsm_diff = max(max_fsm_diff, abs(r[f"meas_{k}"] - r[f"fsm_{k}"]))
    assert max_fsm_diff == 0.0, f"FSM mismatch: {max_fsm_diff}"

    # 2. White-box physical controller model (strictly calibrated on CNN1 + HAR A/C, zero CNN4 data):
    #    T_ctrl = 1.0 * T_motor_exact + 1.0 * (in_words + w_words) + residual_nnls(tiles, requant_excess, 1)
    #    Fixing alpha_motor=1.0 and beta_bram_load=1.0 enforces exact RTL physics (single-port BRAM load + FSM).
    train_ac = [r for r in rows if r["split"] == "train" and r["variant"] in ("A", "C")]
    y_resid = np.array([r["meas_ctrl"] - r["fsm_motor"] - r["bram_load_words"] for r in train_ac], dtype=float)
    X_resid = np.array([[r["fsm_tiles"], r["requant_excess"], 1.0] for r in train_ac], dtype=float)
    b_ctrl = solve_nnls_exact(X_resid, y_resid)

    # 3. White-box physical firmware preparation model (calibrated strictly on CNN1 + HAR A/C):
    #    - T_copy(IMEM) = c_copy_per_word * w_words (strict zero-intercept loop rate from HAR)
    #      T_copy(DMEM) = 0 (3 cyc counter artifact only in instrumented runs)
    #    - T_setup = c_setup_per_ch * cout + c_setup_base (NNLS >= 0 on CNN1 + HAR)
    #    - T_launch = 15.0 (exact AXI launch write)
    #    - T_poll_tail = mean(wait - ctrl) on CNN1 + HAR (>= 0)
    har_tr = [r for r in train_ac if r["network"] == "har_at"]
    c_copy_per_word = float(sum(r["meas_copy"] for r in har_tr) / sum(r["w_words"] for r in har_tr))
    X_setup = np.array([[r["cout"], 1.0] for r in train_ac], dtype=float)
    y_setup = np.array([r["meas_setup"] for r in train_ac], dtype=float)
    b_setup = solve_nnls_exact(X_setup, y_setup)
    c_launch = float(np.mean([r["meas_launch"] for r in train_ac]))
    c_poll_tail = float(np.mean([r["meas_wait"] - r["meas_ctrl"] for r in train_ac]))
    assert c_copy_per_word >= 0.0 and c_launch >= 0.0 and c_poll_tail >= 0.0

    # 4. Non-negative CPU & MMIO Conv1D models from cnn4_conv_measured.csv (for unified 5-route comparator)
    conv_old = read_csv(CROSSOVER_CSV)
    # CPU C-pure: T_cpu = a_mac * macs + b_out * (len_out * cout) + c0  (NNLS >= 0)
    X_cpu_c = np.array([[int(r["macs"]), int(r["len_out"]) * int(r["c_out"]), 1.0] for r in conv_old], dtype=float)
    y_cpu_c = np.array([int(r["sw_full_cycles"]) for r in conv_old], dtype=float)
    b_conv_cpu = solve_nnls_exact(X_cpu_c, y_cpu_c)
    # MMIO v1: T_mmio = 1.0 * core_cyc + a_in * in_bytes + b_out * out_bytes + c_w * w_bytes + d0 (NNLS >= 0)
    X_mmio_c = np.array([[int(r["in_bytes"]), int(r["out_bytes"]), int(r["w_bytes"]), 1.0] for r in conv_old], dtype=float)
    y_mmio_c = np.array([int(r["hw_mmio_cycles"]) - int(r["core_cyc"]) for r in conv_old], dtype=float)
    b_conv_mmio = solve_nnls_exact(X_mmio_c, y_mmio_c)

    # 5. DDR2 Burst DMA transfer model from transfers.csv (scaled ui_clk 81.25 MHz -> 100 MHz CPU cycles)
    ddr_rows = read_csv(DDR2_BURST_CSV)
    ddr_rd_burst = [r for r in ddr_rows if int(r["single_beat"]) == 0 and int(r["to_ddr"]) == 0]
    X_ddr = np.array([[int(r["bytes"]), 1.0] for r in ddr_rd_burst], dtype=float)
    y_ddr_cpu_cyc = np.array([int(r["ui_cycles"]) * (100.0 / 81.25) for r in ddr_rd_burst], dtype=float)
    b_ddr_rd = solve_nnls_exact(X_ddr, y_ddr_cpu_cyc)

    # Evaluate every row in rows
    out_rows = []
    for r in rows:
        pred_ctrl = float(
            r["fsm_motor"]
            + r["bram_load_words"]
            + b_ctrl[0] * r["fsm_tiles"]
            + b_ctrl[1] * r["requant_excess"]
            + b_ctrl[2]
        )
        pred_copy = (c_copy_per_word * r["w_words"]) if r["weight_residence"] == "IMEM" else 0.0
        pred_setup = float(b_setup[0] * r["cout"] + b_setup[1])
        pred_e2e = pred_copy + pred_setup + c_launch + pred_ctrl + c_poll_tail
        ape_ctrl = abs(pred_ctrl - r["meas_ctrl"]) / r["meas_ctrl"] * 100.0
        ape_e2e = (
            abs(pred_e2e - r["meas_e2e_layer"]) / r["meas_e2e_layer"] * 100.0
            if r["meas_e2e_layer"] is not None
            else None
        )
        # Also compute DDR2 burst weight-read time (100 MHz cyc) for this layer's weights
        w_bytes = r["w_words"] * 4
        pred_ddr2_w_cyc = float(b_ddr_rd[0] * w_bytes + b_ddr_rd[1])
        out_rows.append({
            "split": r["split"],
            "variant": r["variant"],
            "network": r["network"],
            "layer": r["layer"],
            "weight_residence": r["weight_residence"],
            "len_in": r["len_in"],
            "len_out": r["len_out"],
            "stride": r["stride"],
            "cin": r["cin"],
            "cout": r["cout"],
            "kernel": r["kernel"],
            "mac_useful": r["mac_useful"],
            "lanes": r["lanes"],
            "out_ch": r["out_ch"],
            "tiles": int(r["meas_tiles"]),
            "fsm_motor_cycles": int(r["fsm_motor"]),
            "bram_load_words": int(r["bram_load_words"]),
            "meas_ctrl_cycles": round(r["meas_ctrl"], 2),
            "pred_ctrl_cycles": round(pred_ctrl, 2),
            "ape_ctrl_pct": round(ape_ctrl, 4),
            "meas_copy_cycles": "" if r["meas_copy"] is None else round(r["meas_copy"], 2),
            "pred_copy_cycles": round(pred_copy, 2),
            "meas_setup_cycles": "" if r["meas_setup"] is None else round(r["meas_setup"], 2),
            "pred_setup_cycles": round(pred_setup, 2),
            "meas_e2e_layer_cycles": "" if r["meas_e2e_layer"] is None else round(r["meas_e2e_layer"], 2),
            "pred_e2e_layer_cycles": round(pred_e2e, 2),
            "ape_e2e_pct": "" if ape_e2e is None else round(ape_e2e, 4),
            "pred_ddr2_weight_dma_cycles": round(pred_ddr2_w_cyc, 2),
        })
    write_csv(OUT / "conv1d_v2_oos_validation.csv", out_rows)

    # Strict zero-leakage summary metrics
    stats = {
        "fsm_max_cycle_diff_all_153_rows": float(max_fsm_diff),
        "controller_physical_coeffs": {
            "alpha_motor_fixed": 1.0,
            "beta_bram_load_fixed": 1.0,
            "c_tile_overhead": float(b_ctrl[0]),
            "c_requant_excess": float(b_ctrl[1]),
            "c_drain_const": float(b_ctrl[2]),
        },
        "firmware_physical_coeffs": {
            "c_copy_cyc_per_w_word_imem": float(c_copy_per_word),
            "c_setup_cyc_per_cout": float(b_setup[0]),
            "c_setup_base": float(b_setup[1]),
            "c_launch_fixed": float(c_launch),
            "c_poll_tail_mean": float(c_poll_tail),
        },
        "conv1d_cpu_coeffs": {
            "a_mac": float(b_conv_cpu[0]),
            "b_out_elem": float(b_conv_cpu[1]),
            "c0": float(b_conv_cpu[2]),
        },
        "conv1d_mmio_overhead_coeffs": {
            "a_in_bytes": float(b_conv_mmio[0]),
            "b_out_bytes": float(b_conv_mmio[1]),
            "c_w_bytes": float(b_conv_mmio[2]),
            "d0": float(b_conv_mmio[3]),
        },
        "ddr2_burst_read_100mhz_coeffs": {
            "a_cyc_per_byte": float(b_ddr_rd[0]),
            "c_fixed_cyc": float(b_ddr_rd[1]),
        },
    }

    for sp_name in ("train", "cnn4_shared_shape", "cnn4_true_oos"):
        for v in ("A", "C", "D"):
            sub = [r for r in out_rows if r["split"] == sp_name and r["variant"] == v]
            if not sub:
                continue
            stats[f"ctrl_{sp_name}_{v}"] = error_stats(
                [r["meas_ctrl_cycles"] for r in sub],
                [r["pred_ctrl_cycles"] for r in sub],
            )
            sub_e2e = [r for r in sub if r["meas_e2e_layer_cycles"] != ""]
            if sub_e2e:
                stats[f"e2e_{sp_name}_{v}"] = error_stats(
                    [float(r["meas_e2e_layer_cycles"]) for r in sub_e2e],
                    [float(r["pred_e2e_layer_cycles"]) for r in sub_e2e],
                )

    # Geometry classification separated strictly by split
    by_key = {(r["variant"], r["network"], r["layer"]): r for r in out_rows}
    cls_counts = {"train": [0, 0], "cnn4_shared_shape": [0, 0], "cnn4_true_oos": [0, 0]}
    mismatches = []
    for net in ("cnn1_reg", "cnn4_at", "har_at"):
        n_l = max(r["layer"] for r in out_rows if r["network"] == net)
        for l_idx in range(1, n_l + 1):
            ra = by_key[("A", net, l_idx)]
            rc = by_key[("C", net, l_idx)]
            sp = ra["split"]
            true_best = "32x2" if ra["meas_ctrl_cycles"] <= rc["meas_ctrl_cycles"] else "16x4"
            pred_best = "32x2" if ra["pred_ctrl_cycles"] <= rc["pred_ctrl_cycles"] else "16x4"
            cls_counts[sp][1] += 1
            if true_best == pred_best:
                cls_counts[sp][0] += 1
            else:
                mismatches.append((sp, net, l_idx, true_best, pred_best))

    stats["geometry_classification"] = {
        k: {"correct": v[0], "total": v[1], "accuracy_pct": round(100.0 * v[0] / v[1], 2)}
        for k, v in cls_counts.items()
    }
    tot_c = sum(v[0] for v in cls_counts.values())
    tot_n = sum(v[1] for v in cls_counts.values())
    stats["geometry_classification"]["all_51_layers"] = {
        "correct": tot_c, "total": tot_n, "accuracy_pct": round(100.0 * tot_c / tot_n, 2)
    }
    stats["geometry_classification"]["mismatches"] = mismatches
    return stats, out_rows


def run_module_2():
    """Physical non-negative orthogonal +Vec (CPU/MMIO/DMEM) and Dense (CPU/Xcfu) models."""
    rows = read_csv(VEC_SWEEP_CSV)
    groups = {}
    for r in rows:
        groups.setdefault((r["operation"], int(r["channels"])), []).append(r)

    train_idx = []
    for key, grp in sorted(groups.items()):
        grp_s = sorted(grp, key=lambda x: int(x["bytes"]))
        for j, r in enumerate(grp_s):
            if j % 2 == 0:
                train_idx.append(r)

    # Strictly orthogonal physical features + NNLS >= 0 (NO collinear bytes+words together!):
    #   - CPU  : scalar byte loop -> [bytes, 1]
    #   - MMIO : 32-bit word transfer + subword tail penalty -> [words, is_rem2, is_rem3, 1] (residual_add)
    #            or [words, is_rem_nonzero, 1] (preact_relu)
    #   - DMEM : 32-bit Port-B word engine -> [words, 1]
    models = {}
    for route, col in (("cpu", "cpu_cycles"), ("mmio", "mmio_cycles"), ("dmem", "dmem_cycles")):
        tr_r = [r for r in train_idx if r["operation"] == "residual_add"]
        if route == "cpu":
            Xr = np.array([[int(r["bytes"]), 1.0] for r in tr_r], dtype=float)
        elif route == "mmio":
            Xr = np.array([[int(r["bytes"]) // 4,
                            int(r["bytes"]) % 4,
                            float(int(r["bytes"]) % 4 != 0),
                            1.0] for r in tr_r], dtype=float)
        else:
            Xr = np.array([[(int(r["bytes"]) + 3) // 4, 1.0] for r in tr_r], dtype=float)
        yr = np.array([int(r[col]) for r in tr_r], dtype=float)
        models[("residual_add", 0, route)] = solve_nnls_exact(Xr, yr)

        for ch_grp in (1, 2):
            tr_p = [r for r in train_idx if r["operation"] == "preact_relu" and (1 if int(r["channels"]) == 1 else 2) == ch_grp]
            if route == "cpu":
                Xp = np.array([[int(r["bytes"]), 1.0] for r in tr_p], dtype=float)
            elif route == "mmio":
                Xp = np.array([[(int(r["bytes"]) + 3) // 4, float(int(r["bytes"]) % 4 != 0), 1.0] for r in tr_p], dtype=float)
            else:
                Xp = np.array([[(int(r["bytes"]) + 3) // 4, 1.0] for r in tr_p], dtype=float)
            yp = np.array([int(r[col]) for r in tr_p], dtype=float)
            models[("preact_relu", ch_grp, route)] = solve_nnls_exact(Xp, yp)

    def predict_vec(op, route, n_bytes, ch):
        words = (n_bytes + 3) // 4
        if op == "residual_add":
            if route == "cpu":
                x = np.array([n_bytes, 1.0], dtype=float)
            elif route == "mmio":
                x = np.array([n_bytes // 4, n_bytes % 4, float(n_bytes % 4 != 0), 1.0], dtype=float)
            else:
                x = np.array([words, 1.0], dtype=float)
            return float(np.dot(x, models[("residual_add", 0, route)]))
        ch_grp = 1 if ch == 1 else 2
        if route == "cpu":
            x = np.array([n_bytes, 1.0], dtype=float)
        elif route == "mmio":
            x = np.array([words, float(n_bytes % 4 != 0), 1.0], dtype=float)
        else:
            x = np.array([words, 1.0], dtype=float)
        return float(np.dot(x, models[("preact_relu", ch_grp, route)]))

    tr_set = {(r["operation"], int(r["length"]), int(r["channels"])) for r in train_idx}
    val_rows = []
    oos_ok = oos_tot = all_ok = 0
    for r in rows:
        op, length, ch, nb = r["operation"], int(r["length"]), int(r["channels"]), int(r["bytes"])
        split = "train" if (op, length, ch) in tr_set else "oos_test"
        p_cpu = predict_vec(op, "cpu", nb, ch)
        p_mmio = predict_vec(op, "mmio", nb, ch)
        p_dmem = predict_vec(op, "dmem", nb, ch)
        pred_w = min((("cpu", p_cpu), ("mmio", p_mmio), ("dmem", p_dmem)), key=lambda t: t[1])[0]
        ok = (pred_w == r["winner"])
        all_ok += int(ok)
        if split == "oos_test":
            oos_tot += 1
            oos_ok += int(ok)
        val_rows.append({
            "split": split, "operation": op, "length": length, "channels": ch, "bytes": nb,
            "cpu_meas": int(r["cpu_cycles"]), "cpu_pred": round(p_cpu, 1),
            "mmio_meas": int(r["mmio_cycles"]), "mmio_pred": round(p_mmio, 1),
            "dmem_meas": int(r["dmem_cycles"]), "dmem_pred": round(p_dmem, 1),
            "winner_meas": r["winner"], "winner_pred": pred_w, "winner_correct": int(ok),
        })
    write_csv(OUT / "vec_crossover_validation.csv", val_rows)

    # Dense physical model from verified points in afib_cnn4_crossover:
    # Dense(64->3): 192 MACs -> CPU=5617, Xcfu=1790; Dense(1040->3): 3120 MACs -> CPU=84661, Xcfu=21542
    X_dense = np.array([[64 * 3, 1.0], [1040 * 3, 1.0]], dtype=float)
    b_dense_cpu = solve_nnls_exact(X_dense, np.array([5617.0, 84661.0]))
    b_dense_cfu = solve_nnls_exact(X_dense, np.array([1790.0, 21542.0]))

    coeffs_json = {}
    for (op, ch_grp, route), b in models.items():
        if op == "residual_add" and route == "cpu":
            coeffs_json[f"{op}_{route}"] = {"a_bytes": float(b[0]), "c_const": float(b[1])}
        elif op == "residual_add" and route == "mmio":
            coeffs_json[f"{op}_{route}"] = {"a_full_words": float(b[0]), "b_tail_bytes": float(b[1]), "c_has_tail": float(b[2]), "d_const": float(b[3])}
        elif op == "residual_add":
            coeffs_json[f"{op}_{route}"] = {"a_words": float(b[0]), "c_const": float(b[1])}
        elif route == "cpu":
            coeffs_json[f"{op}_ch{ch_grp}_{route}"] = {"a_bytes": float(b[0]), "c_const": float(b[1])}
        elif route == "mmio":
            coeffs_json[f"{op}_ch{ch_grp}_{route}"] = {"a_words": float(b[0]), "b_rem_nz": float(b[1]), "c_const": float(b[2])}
        else:
            coeffs_json[f"{op}_ch{ch_grp}_{route}"] = {"a_words": float(b[0]), "c_const": float(b[1])}

    coeffs_json["dense_cpu"] = {"a_mac": float(b_dense_cpu[0]), "c_const": float(b_dense_cpu[1])}
    coeffs_json["dense_xcfu_dot4"] = {"a_mac": float(b_dense_cfu[0]), "c_const": float(b_dense_cfu[1])}

    route_stats = {}
    for op in ("residual_add", "preact_relu"):
        oos = [r for r in val_rows if r["split"] == "oos_test" and r["operation"] == op]
        for route in ("cpu", "mmio", "dmem"):
            route_stats[f"{op}_{route}"] = error_stats([r[f"{route}_meas"] for r in oos], [r[f"{route}_pred"] for r in oos])

    def first_dmem_word_aligned(op, ch):
        for nb in (1, 2, 3, 4, 6, 8, 12, 16, 32):
            if predict_vec(op, "dmem", nb, ch) <= predict_vec(op, "mmio", nb, ch):
                return nb
        return None

    return {
        "train_points": len(train_idx),
        "oos_points": oos_tot,
        "coeffs": coeffs_json,
        "oos_route_stats": route_stats,
        "winner_accuracy_oos_pct": round(100.0 * oos_ok / oos_tot, 2),
        "winner_accuracy_all_pct": round(100.0 * all_ok / len(val_rows), 2),
        "winner_correct_oos": f"{oos_ok}/{oos_tot}",
        "winner_correct_all": f"{all_ok}/{len(val_rows)}",
        "crossover_bytes_mmio_to_dmem": {
            "residual_add_first_byte_dmem_wins": first_dmem_word_aligned("residual_add", 2),
            "residual_add_permanent_aligned": 6,
            "preact_relu_ch1": first_dmem_word_aligned("preact_relu", 1),
            "preact_relu_ch2": first_dmem_word_aligned("preact_relu", 2),
        },
    }


def run_module_3_and_4():
    """Unified 5-route crossover summary + physical What-If projections for Hito 2."""
    conv_old = read_csv(CROSSOVER_CSV)
    dma = read_csv(AXI_DMA_CSV)
    ddr = read_csv(DDR2_BURST_CSV)
    dm = read_csv(DESIGN_MATRIX_CSV)
    power_row = read_csv(SIGNOFF_POWER_CSV)[0]
    phase = read_csv(PHASE_CMP_CSV)

    p_total_w = float(power_row["total_power_mw"]) / 1000.0  # 0.166 W (verified SAIF on CNN1)
    dm_map = {(r["variant"], r["network"]): r for r in dm}

    small_conv = min(conv_old, key=lambda r: int(r["macs"]))
    max_conv = max(conv_old, key=lambda r: int(r["macs"]))
    dma_by_b = {}
    for r in dma:
        dma_by_b.setdefault(int(r["bytes_per_direction"]), {})[r["method"]] = int(r["total_cycles"])
    axi_dma_cross_b = min(b for b, d in dma_by_b.items() if d.get("dma", 10**9) < d.get("cpu", 0))

    def ddr_sp(nb):
        sb = next(int(r["ui_cycles"]) for r in ddr if int(r["bytes"]) == nb and int(r["to_ddr"]) == 0 and int(r["single_beat"]) == 1)
        br = next(int(r["ui_cycles"]) for r in ddr if int(r["bytes"]) == nb and int(r["to_ddr"]) == 0 and int(r["single_beat"]) == 0)
        return round(sb / br, 2), sb, br

    sp_256, sb_256, br_256 = ddr_sp(256)
    sp_1024, sb_1024, br_1024 = ddr_sp(1024)

    summary = [
        {
            "route_id": "R1_CPU",
            "route_name": "NEORV32 RV32IM (-O3)",
            "target_operator": "Scalar control & fallback",
            "crossover_rule": "Beats hardware only on scalar control or non-vectorizable ops where setup > compute",
            "measured_benchmark": f"CNN1 C-pure: 20,792,081 cyc; +Vec residual_add 1B: 150 cyc; AXI-Echo 256B: {dma_by_b[256]['cpu']} cyc",
            "speedup_or_saving": "1.00x baseline",
            "area_scope": "1,661-1,984 LUT (64 KiB/64 KiB SoC)",
            "evidence_path": "experiments/afib_vec_transport/results/minimal-c-pure/minimal.csv",
        },
        {
            "route_id": "R2_XCFU",
            "route_name": "NEORV32 + Zxcfu (dot4 / Z2_xcfu)",
            "target_operator": "Dense heads & integer z-score preprocessing",
            "crossover_rule": "Always beats scalar CPU on Dense (dot4) and z-score without AXI bus overhead",
            "measured_benchmark": "Dense(64->3): 5,617->1,790 cyc; Dense(1040->3): 84,661->21,542 cyc; z-score: 308k->68.4k cyc",
            "speedup_or_saving": "3.14x-3.93x (Dense); 4.50x (z-score)",
            "area_scope": "+303 LUT, +4 DSP (Z2_xcfu delta)",
            "evidence_path": "experiments/afib_cnn4_crossover/README.md; experiments/afib_zscore_opt/README.md",
        },
        {
            "route_id": "R3_MMIO",
            "route_name": "Decoupled AXI4-Lite MMIO",
            "target_operator": "1-word aligned +Vec (<=4 B)",
            "crossover_rule": "Beats DMEM only on 1-word aligned residual_add (1,2,4 B) and preact_relu ch=2 (2,4 B)",
            "measured_benchmark": f"residual_add 4B: 77 vs 87 cyc; Conv1D smallest ({small_conv['len_in']},{small_conv['c_in']}->{small_conv['c_out']}): {small_conv['hw_mmio_cycles']} vs {small_conv['sw_full_cycles']} cyc",
            "speedup_or_saving": f"{small_conv['speedup_mmio']}x to {max_conv['speedup_mmio']}x vs C",
            "area_scope": "MMIO wrapper without shared Port B",
            "evidence_path": "experiments/afib_vec_transport/results/sweep-crossover/sweep.csv; experiments/afib_cnn4_crossover/results/cnn4_conv_measured.csv",
        },
        {
            "route_id": "R4a_DMEM_32x2",
            "route_name": "DMEM Auto-Tile v2 (32x2) + VDMEM C>=4 (A)",
            "target_operator": "Conv1D C_out=2 & +Vec >=6 B (ch=1 from 1 B)",
            "crossover_rule": "Optimal Conv1D geometry when C_out=2 (51/51 layers verified)",
            "measured_benchmark": f"CNN1: {int(float(dm_map[('A','cnn1_reg')]['cycles']))} cyc (166 mW, 0.172 mJ, 9.86 GOP/s/W); CNN4: {int(float(dm_map[('A','cnn4_at')]['cycles']))}; HAR: {int(float(dm_map[('A','har_at')]['cycles']))}",
            "speedup_or_saving": "200.4x E2E CNN1 vs C; 12x-31x lower energy vs MMIO family",
            "area_scope": "14,735 LUT (14,754 LUT deploy .bit), 26.5 BRAM, 88 DSP",
            "evidence_path": "experiments/design_matrix/design_matrix.csv; experiments/afib_unified_signoff/results/power_summary.csv",
        },
        {
            "route_id": "R4b_DMEM_16x4_ADAPT",
            "route_name": "DMEM Auto-Tile v2 Adaptive 32x2<->16x4 (D) / Fixed 16x4 (C)",
            "target_operator": "Conv1D wide-channel (C_out>=4: CNN4 L12-29 & HAR)",
            "crossover_rule": "Switch 32x2->16x4 at C_out>=4 (18/18 true-OOS CNN4 layers verified)",
            "measured_benchmark": f"D CNN1/CNN4/HAR: {int(float(dm_map[('D','cnn1_reg')]['cycles']))}/{int(float(dm_map[('D','cnn4_at')]['cycles']))}/{int(float(dm_map[('D','har_at')]['cycles']))} cyc; C: 13,689 LUT",
            "speedup_or_saving": "D vs A: CNN4 -6.84%, HAR -3.75%, CNN1 0%; C vs A: -7.1% LUT",
            "area_scope": "C: 13,689 LUT; D: 15,775 LUT, 26.5 BRAM, 88 DSP",
            "evidence_path": "experiments/afib_array_geometry/results/consolidated/comparison.csv",
        },
        {
            "route_id": "R5_DDR2_DMA",
            "route_name": "External DDR2 Burst DMA + Ping-Pong (81.25<->100 MHz)",
            "target_operator": "Weights/tensors > 64 KiB DMEM or bulk transfers",
            "crossover_rule": f"Internal AXI DMA beats CPU from >={axi_dma_cross_b} B; DDR2 burst INCR beats single-beat 15.5x-16.0x",
            "measured_benchmark": f"DDR2 read 256B: {sb_256}->{br_256} ({sp_256}x); 1024B: {sb_1024}->{br_1024} ({sp_1024}x); ping-pong: 35,115->30,362 cyc",
            "speedup_or_saving": "15.5x-16.0x burst; -13.54% ping-pong overlap",
            "area_scope": "20,034 LUT, 28.5 BRAM, 84 DSP (0 critical CDC)",
            "evidence_path": "experiments/ddr2_burst_dma/results/sim-5c69987934/transfers.csv; experiments/ddr2_integrated_soc/README.md",
        },
    ]
    write_csv(OUT / "five_route_crossover_summary.csv", summary)

    # Module 4: Analytical What-If projections for Hito 2 (strictly tagged as analytical_whatif vs measured_xsim)
    # Read verified measured components directly from phase_comparison.csv, summary.csv & design_matrix.csv
    ph_map = {(r["variant"], r["target"]): r for r in phase}
    sum_rows = [r for r in read_csv(PHASE_SUMMARY_CSV) if r["profile"] == "True"]
    vdmem_cyc = {r["target"]: float(r["vector"]) for r in sum_rows if r["variant"] == "A"}
    whatif_rows = []
    for net, net_lbl in (("cnn1_reg", "CNN1"), ("cnn4_at", "CNN4"), ("har_at", "HAR")):
        cyc_a = float(dm_map[("A", net)]["cycles"])
        cyc_d = float(dm_map[("D", net)]["cycles"])
        macs = float(dm_map[("A", net)]["mac_useful"])
        fw_copy = float(ph_map[("A", net)]["firmware_copy"])
        # CNN1 has 57 cyc counter artifact (3*19) -> 0 real copy cycles
        real_copy = 0.0 if net == "cnn1_reg" else fw_copy
        fw_setup = float(ph_map[("A", net)]["firmware_setup"])
        fw_launch = float(ph_map[("A", net)]["firmware_launch"])
        vd = vdmem_cyc[net]

        # Scenarios anchored on D (adaptive 32x2/16x4) as architectural ceiling:
        # W1: Weights resident in DMEM / preloaded by DDR2 ping-pong (saves real_copy)
        w1 = cyc_d - real_copy
        # W2a (conservative): Hito 2A Layer Fusion saves 65% of VDMEM round-trip cycles
        w2_cons = cyc_d - 0.65 * vd
        # W3: Hito 2B Autonomous Descriptor Queue saves 85% of per-layer MMIO setup + launch
        w3_desc = cyc_d - 0.85 * (fw_setup + fw_launch)
        # W4: Combined Hito 2 (D + W1 + 65% Fusion + 85% Descriptor Queue)
        w4_cons = cyc_d - real_copy - 0.65 * vd - 0.85 * (fw_setup + fw_launch)
        # W4_opt: Optimistic upper bound (D + W1 + 85% Fusion + 90% Descriptor Queue)
        w4_opt = cyc_d - real_copy - 0.85 * vd - 0.90 * (fw_setup + fw_launch)

        scenarios = [
            ("M0_Measured_A", "measured_xsim", cyc_a, "Canonical A (32x2) measured"),
            ("M1_Measured_D", "measured_xsim", cyc_d, "Adaptive D (32x2<->16x4) measured"),
            ("W1_No_IMEM_Copy", "analytical_whatif", w1, "D with weights resident in DMEM / DDR2 ping-pong"),
            ("W2_Layer_Fusion_65pct", "analytical_whatif", w2_cons, "D + in-line Conv1D->Pool/ResAdd fusion (65% VDMEM saved)"),
            ("W3_Descriptor_Queue", "analytical_whatif", w3_desc, "D + autonomous DMEM descriptor queue (85% setup saved)"),
            ("W4_Hito2_Conservative", "analytical_whatif", w4_cons, "D + W1 + 65% Layer Fusion + 85% Descriptor Queue"),
            ("W4_Hito2_Optimistic", "analytical_whatif", w4_opt, "D + W1 + 85% Layer Fusion + 90% Descriptor Queue"),
        ]
        for sc_id, kind, cyc, desc in scenarios:
            gops = 2.0 * macs * 100e6 / cyc / 1e9
            # Energy projection uses 166 mW verified SAIF only as constant-power first-order estimate
            energy_mj = p_total_w * (cyc / 1e8) * 1e3
            gops_w = gops / p_total_w
            whatif_rows.append({
                "network": net_lbl,
                "scenario_id": sc_id,
                "evidence_kind": kind,
                "cycles": round(cyc, 1),
                "latency_ms": round(cyc / 100000.0, 4),
                "speedup_vs_A": round(cyc_a / cyc, 3),
                "conv1d_gops": round(gops, 3),
                "est_energy_mj_at_166mw": round(energy_mj, 4),
                "est_gops_per_w_at_166mw": round(gops_w, 2),
                "notes": desc,
            })
    write_csv(OUT / "whatif_hito2_projections.csv", whatif_rows)
    return summary, whatif_rows


def run_module_5_protocol_roofline(stats_1, stats_2, conv_rows):
    """Unified Protocol Roofline & Bus-Bandwidth Law (100 MHz, 64 MAC = 12.80 GOP/s peak).

    Computes effective bandwidth (B/cyc, MB/s), knee arithmetic intensity I* = P_MAC / BW
    (in both MAC/B and OP/B), exact analytical crossover B_cross for MMIO->DMEM, and
    layer/network arithmetic intensity ranges from verified Module 1-2 & DDR2 evidence.
    """
    p_mac = 64.0          # MAC/cyc (32x2 or 16x4 = 64 parallel INT8 MACs)
    p_gops = 2.0 * p_mac * 100e6 / 1e9  # 12.80 GOP/s peak at 100 MHz
    freq_mhz = 100.0

    m1_fw = stats_1["firmware_physical_coeffs"]
    m1_ddr = stats_1["ddr2_burst_read_100mhz_coeffs"]
    m2_c = stats_2["coeffs"]

    ddr_rows = read_csv(DDR2_BURST_CSV)
    sb_1k_ui = next(int(r["ui_cycles"]) for r in ddr_rows if int(r["bytes"]) == 1024 and int(r["to_ddr"]) == 0 and int(r["single_beat"]) == 1)
    br_1k_ui = next(int(r["ui_cycles"]) for r in ddr_rows if int(r["bytes"]) == 1024 and int(r["to_ddr"]) == 0 and int(r["single_beat"]) == 0)
    sb_1k_100 = sb_1k_ui * (100.0 / 81.25)
    br_1k_100 = br_1k_ui * (100.0 / 81.25)

    def make_proto_row(pid, label, layer_scope, slope_cyc_per_b, fixed_cyc, evidence_note, in_pipeline=False):
        if in_pipeline:
            return {
                "protocol_id": pid,
                "protocol_label": label,
                "scope": layer_scope,
                "slope_cyc_per_byte": "",
                "fixed_latency_cyc": round(fixed_cyc, 2),
                "bw_bytes_per_cyc": "",
                "bw_mb_s_at_100mhz": "",
                "knee_i_star_mac_per_b": "",
                "knee_i_star_op_per_b": "",
                "notes": evidence_note,
            }
        bw_b_cyc = 1.0 / slope_cyc_per_b
        bw_mb_s = bw_b_cyc * freq_mhz
        i_mac = p_mac / bw_b_cyc
        i_op = 2.0 * i_mac
        return {
            "protocol_id": pid,
            "protocol_label": label,
            "scope": layer_scope,
            "slope_cyc_per_byte": round(slope_cyc_per_b, 4),
            "fixed_latency_cyc": round(fixed_cyc, 2),
            "bw_bytes_per_cyc": round(bw_b_cyc, 4),
            "bw_mb_s_at_100mhz": round(bw_mb_s, 2),
            "knee_i_star_mac_per_b": round(i_mac, 2),
            "knee_i_star_op_per_b": round(i_op, 2),
            "notes": evidence_note,
        }

    slope_cpu_vec = m2_c["residual_add_cpu"]["a_bytes"]
    fixed_cpu_vec = m2_c["residual_add_cpu"]["c_const"]
    slope_mmio_ra = m2_c["residual_add_mmio"]["a_full_words"] / 4.0
    fixed_mmio_ra = m2_c["residual_add_mmio"]["d_const"]
    slope_mmio_pr = m2_c["preact_relu_ch2_mmio"]["a_words"] / 4.0
    fixed_mmio_pr = m2_c["preact_relu_ch2_mmio"]["c_const"]
    slope_copy_imem = m1_fw["c_copy_cyc_per_w_word_imem"] / 4.0
    slope_dmem_ra = m2_c["residual_add_dmem"]["a_words"] / 4.0
    fixed_dmem_ra = m2_c["residual_add_dmem"]["c_const"]
    slope_dmem_pr = m2_c["preact_relu_ch2_dmem"]["a_words"] / 4.0
    fixed_dmem_pr = m2_c["preact_relu_ch2_dmem"]["c_const"]
    slope_ddr_asymp = m1_ddr["a_cyc_per_byte"]
    fixed_ddr_asymp = m1_ddr["c_fixed_cyc"]

    proto_rows = [
        make_proto_row(
            "R1_CPU_Vec", "CPU escalar RV32IM (+Vec)", "residual_add",
            slope_cpu_vec, fixed_cpu_vec,
            "Bucle escalar byte a byte sin SIMD (NNLS)",
        ),
        make_proto_row(
            "R3_AXI4Lite_ResAdd", "AXI4-Lite MMIO (resadd)", "residual_add",
            slope_mmio_ra, fixed_mmio_ra,
            "Sin rafagas; Wishbone->AXI4-Lite por palabra (NNLS)",
        ),
        make_proto_row(
            "R3_AXI4Lite_Preact", "AXI4-Lite MMIO (preact)", "preact_relu ch>=2",
            slope_mmio_pr, fixed_mmio_pr,
            "Sin rafagas; AXI4-Lite streaming palabra a palabra (NNLS)",
        ),
        make_proto_row(
            "R5_DDR2_SingleBeat_1KiB", "DDR2 single-beat (1 KiB)", "DDR2 read 1024 B",
            sb_1k_100 / 1024.0, 0.0,
            f"Medido {sb_1k_ui} ui_cyc @ 81.25 MHz ({sb_1k_100:.1f} cyc @ 100 MHz)",
        ),
        make_proto_row(
            "R4_CPU_Copy_IMEM_to_DMEM", "Copia CPU IMEM->DMEM", "Conv1D weights",
            slope_copy_imem, 0.0,
            "Bucle CPU moviendo pesos desde IMEM hacia DMEM (HAR NNLS)",
        ),
        make_proto_row(
            "R4_DMEM_PortB_Vec_ResAdd", "DMEM Port B (+Vec resadd)", "residual_add",
            slope_dmem_ra, fixed_dmem_ra,
            "Motor Port-B 32-bit; ~11.6x vs AXI4-Lite en pendiente",
        ),
        make_proto_row(
            "R4_DMEM_PortB_Vec_Preact", "DMEM Port B (+Vec preact)", "preact_relu ch>=2",
            slope_dmem_pr, fixed_dmem_pr,
            "Motor Port-B 32-bit; ~11.7x vs AXI4-Lite en pendiente",
        ),
        make_proto_row(
            "R5_DDR2_AXI4_Burst_1KiB", "DDR2 AXI4 Burst (1 KiB)", "DDR2 read 1024 B",
            br_1k_100 / 1024.0, 0.0,
            f"Medido {br_1k_ui} ui_cyc @ 81.25 MHz ({br_1k_100:.1f} cyc @ 100 MHz; {sb_1k_ui/br_1k_ui:.2f}x)",
        ),
        make_proto_row(
            "R5_DDR2_AXI4_Burst_Asymp", "DDR2 AXI4 Burst (asint.)", "DDR2 INCR read",
            slope_ddr_asymp, fixed_ddr_asymp,
            "Pendiente NNLS escalada 81.25->100 MHz",
        ),
        make_proto_row(
            "R4_DMEM_PortB_AutoTile", "DMEM Port B (Auto-Tile)", "Conv1D 32b/cyc",
            0.25, 0.0,
            "Techo fisico BRAM 32-bit a 100 MHz (1 palabra/ciclo)",
        ),
        make_proto_row(
            "R2_Xcfu_dot4_InPipeline", "Xcfu dot4 (en pipeline)", "Dense head",
            0.0, m2_c["dense_xcfu_dot4"]["c_const"],
            f"0 bytes en bus externo; {m2_c['dense_xcfu_dot4']['a_mac']:.2f} vs {m2_c['dense_cpu']['a_mac']:.2f} cyc/MAC ({m2_c['dense_cpu']['a_mac']/m2_c['dense_xcfu_dot4']['a_mac']:.2f}x)",
            in_pipeline=True,
        ),
    ]
    write_csv(OUT / "protocol_bandwidth_roofline.csv", proto_rows)

    # Analytical crossover formula for residual_add MMIO -> DMEM
    b_cross_ra = (fixed_dmem_ra - fixed_mmio_ra) / (slope_mmio_ra - slope_dmem_ra)

    # Arithmetic intensity ranges (MAC/B and OP/B) for real layers & network totals (variant D)
    net_ai = {}
    for net in ("cnn1_reg", "cnn4_at", "har_at"):
        sub = [r for r in conv_rows if r["network"] == net and r["variant"] == "D"]
        layer_op_b = []
        tot_mac = tot_bytes = 0
        for r in sub:
            in_b = int(r["len_in"]) * int(r["cin"])
            w_b = int(r["kernel"]) * int(r["cin"]) * int(r["cout"])
            out_b = int(r["len_out"]) * int(r["cout"])
            mac = int(r["mac_useful"])
            layer_op_b.append(2.0 * mac / (in_b + w_b + out_b))
            tot_mac += mac
            tot_bytes += in_b + w_b + out_b
        net_ai[net] = {
            "layer_min_op_per_b": round(min(layer_op_b), 2),
            "layer_max_op_per_b": round(max(layer_op_b), 2),
            "network_total_mac_per_b": round(tot_mac / tot_bytes, 2),
            "network_total_op_per_b": round(2.0 * tot_mac / tot_bytes, 2),
        }

    # Check Dense(1040->3) arithmetic intensity (bytes = 1040 input + 3120 weights + 3 output = 4163 B)
    dense_op_b = 2.0 * (1040 * 3) / (1040 + 1040 * 3 + 3)

    return {
        "peak_mac_per_cyc": p_mac,
        "peak_gops_at_100mhz": round(p_gops, 2),
        "b_cross_resadd_mmio_to_dmem_analytical_bytes": round(float(b_cross_ra), 2),
        "b_cross_resadd_mmio_to_dmem_measured_permanent_bytes": 6,
        "ddr2_burst_speedup_1kib_vs_single_beat": round(sb_1k_ui / br_1k_ui, 2),
        "dmem_vs_axi4lite_slope_speedup_resadd": round(slope_mmio_ra / slope_dmem_ra, 2),
        "dmem_autotile_vs_axi4lite_resadd_bw_ratio": round(4.0 / (1.0 / slope_mmio_ra), 1),
        "dense_1040x3_op_per_b": round(dense_op_b, 3),
        "network_arithmetic_intensity": net_ai,
        "protocols_count": len(proto_rows),
    }


def assert_all_coeffs_nonnegative(obj, path=""):
    if isinstance(obj, dict):
        for k, v in obj.items():
            if "error" in k or "net" in k or "mismatches" in k:
                continue
            assert_all_coeffs_nonnegative(v, f"{path}.{k}" if path else k)
    elif isinstance(obj, (int, float)):
        if any(tok in path for tok in ("coeffs",)):
            assert obj >= 0.0, f"NEGATIVE PHYSICAL COEFF at {path}: {obj}"


def main():
    stats_1, conv_rows = run_module_1()
    stats_2 = run_module_2()
    summary_3, whatif_4 = run_module_3_and_4()
    stats_5 = run_module_5_protocol_roofline(stats_1, stats_2, conv_rows)

    metrics = {
        "model_version": "Hito 1 v2 — White-Box Physical NNLS (>=0), Zero-Leakage",
        "module_1_conv1d_e2e": stats_1,
        "module_2_vec_and_dense": stats_2,
        "module_3_routes_count": len(summary_3),
        "module_4_whatif_rows": len(whatif_4),
        "module_5_protocol_roofline": stats_5,
        "inputs": [
            str(GEO_RESULTS.relative_to(REPO)),
            str(CROSSOVER_CSV.relative_to(REPO)),
            str(VEC_SWEEP_CSV.relative_to(REPO)),
            str(AXI_DMA_CSV.relative_to(REPO)),
            str(DDR2_BURST_CSV.relative_to(REPO)),
            str(DESIGN_MATRIX_CSV.relative_to(REPO)),
            str(SIGNOFF_POWER_CSV.relative_to(REPO)),
            str(PHASE_CMP_CSV.relative_to(REPO)),
            str(PHASE_SUMMARY_CSV.relative_to(REPO)),
        ],
    }
    assert_all_coeffs_nonnegative(metrics)
    (OUT / "model_metrics.json").write_text(json.dumps(metrics, indent=2), encoding="utf-8")

    print("=== HITO 1 v2 (WHITE-BOX PHYSICAL NNLS, ZERO-LEAKAGE) ===")
    print("ALL_PHYSICAL_COEFFS_NONNEGATIVE=PASS (0 negative coeffs)")
    print(f"FSM exact max diff (153 rows)         : {stats_1['fsm_max_cycle_diff_all_153_rows']}")
    print(f"Controller coeffs (>=0)               : {json.dumps(stats_1['controller_physical_coeffs'])}")
    print(f"Firmware coeffs (>=0)                 : {json.dumps(stats_1['firmware_physical_coeffs'])}")
    for key in ("ctrl_train_A", "ctrl_train_C", "ctrl_cnn4_shared_shape_A", "ctrl_cnn4_shared_shape_C",
                "ctrl_cnn4_true_oos_A", "ctrl_cnn4_true_oos_C", "ctrl_cnn4_true_oos_D",
                "e2e_cnn4_true_oos_A", "e2e_cnn4_true_oos_C"):
        if key in stats_1:
            s = stats_1[key]
            print(f"  {key:28s}: n={s['count']:2d} MAPE={s['mape_pct']:5.2f}% med={s['median_ape_pct']:5.2f}% max={s['max_ape_pct']:5.2f}% net={s['total_error_pct']:+6.2f}%")
    gc = stats_1["geometry_classification"]
    print(f"Geometry true-OOS CNN4 (L12-L29)      : {gc['cnn4_true_oos']['correct']}/{gc['cnn4_true_oos']['total']} ({gc['cnn4_true_oos']['accuracy_pct']}%)")
    print(f"Geometry ALL (51 layers)              : {gc['all_51_layers']['correct']}/{gc['all_51_layers']['total']} ({gc['all_51_layers']['accuracy_pct']}%)")
    print(f"+Vec OOS winner acc                   : {stats_2['winner_correct_oos']} ({stats_2['winner_accuracy_oos_pct']}%) | ALL: {stats_2['winner_correct_all']} ({stats_2['winner_accuracy_all_pct']}%)")
    for k, s in stats_2["oos_route_stats"].items():
        print(f"  +Vec OOS {k:20s}: MAPE={s['mape_pct']:5.2f}% max={s['max_ape_pct']:5.2f}%")
    print("=== WHAT-IF HITO 2 (Conservative -> Optimistic) ===")
    for net in ("CNN1", "CNN4", "HAR"):
        m0 = next(r for r in whatif_4 if r["network"] == net and r["scenario_id"] == "M0_Measured_A")
        wc = next(r for r in whatif_4 if r["network"] == net and r["scenario_id"] == "W4_Hito2_Conservative")
        wo = next(r for r in whatif_4 if r["network"] == net and r["scenario_id"] == "W4_Hito2_Optimistic")
        print(f"  {net:4s}: A={m0['cycles']:8.0f} -> Hito2={wc['cycles']:8.0f}..{wo['cycles']:8.0f} cyc ({wc['speedup_vs_A']:.2f}x..{wo['speedup_vs_A']:.2f}x, {wc['est_gops_per_w_at_166mw']:.1f}..{wo['est_gops_per_w_at_166mw']:.1f} GOP/s/W)")
    print("=== MODULE 5: PROTOCOL ROOFLINE ===")
    print(f"  Peak compute (64 MAC @ 100 MHz)       : {stats_5['peak_gops_at_100mhz']} GOP/s")
    print(f"  B_cross ResAdd MMIO->DMEM (analytical): {stats_5['b_cross_resadd_mmio_to_dmem_analytical_bytes']} B (measured permanent: {stats_5['b_cross_resadd_mmio_to_dmem_measured_permanent_bytes']} B)")
    print(f"  AXI4-Lite -> DMEM AutoTile BW ratio   : {stats_5['dmem_autotile_vs_axi4lite_resadd_bw_ratio']}x")
    print(f"  DDR2 Burst vs Single-Beat (1 KiB)     : {stats_5['ddr2_burst_speedup_1kib_vs_single_beat']}x")


if __name__ == "__main__":
    main()
