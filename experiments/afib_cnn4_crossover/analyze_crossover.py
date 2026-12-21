"""Analiza afib_cnn4_crossover XSim + datos reales previos y valida modelo predictivo CNN1 -> CNN4."""
from __future__ import annotations

import csv
import re
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np

HERE = Path(__file__).resolve().parent
REPO = HERE.parent.parent
RES = HERE / "results"
RES.mkdir(parents=True, exist_ok=True)
SIM_LOG = RES / "sim" / "simulation.log"
SIM_TAIL_LOG = RES / "sim_tail" / "simulation.log"


def rtl_core_cycles(len_in: int, c_in: int, c_out: int, stride: int, kernel: int = 16, lanes: int = 32) -> int:
    """Exact cycle count of conv1d_sliding_tile_fast.sv FSM (zero free parameters)."""
    len_out = (len_in + stride - 1) // stride
    pad_l = (kernel - 1) // 2
    preload_len = (2 * (lanes - 1) if stride == 2 else (lanes - 1)) + (kernel - 1) + 1
    tot = 0
    for out_pos in range(0, len_out, lanes):
        base_in = (out_pos * 2 if stride == 2 else out_pos) - pad_l
        if c_in == 1:
            align = base_in & 3
            fast_w = (preload_len + align + 3) >> 2
            per_tile = (fast_w + 1) + align + kernel + 2 + 1
        elif c_in == 2 and kernel > 1:
            align = base_in & 1
            fast_w = (preload_len + align + 1) >> 1
            per_tile = (fast_w + 1) + align + 2 * kernel + 2 + 1
        else:
            per_tile = c_in * ((preload_len + 1) + kernel) + 2 + 1
        tot += per_tile * (c_out // 2)
    return tot


def parse_sim_log():
    logs = [SIM_LOG]
    if SIM_TAIL_LOG.exists():
        logs.append(SIM_TAIL_LOG)
    seen_conv, seen_dense = set(), set()
    conv_rows, dense_rows = [], []
    for log_path in logs:
        text = log_path.read_text(encoding="utf-8", errors="replace").replace("\r", "")
        for line in text.splitlines():
            s = line.strip()
            if s.startswith("CONV_MEAS,"):
                parts = s.split(",")
                grp, len_in, cin, cout, stride, len_out, sw_cnt, sw_cyc, hw_tot, cfg_c, push_c, run_c, core_c, read_c, errs = parts[1:]
                len_in, cin, cout, stride, len_out = int(len_in), int(cin), int(cout), int(stride), int(len_out)
                key = (grp, len_in, cin, cout, stride)
                if key in seen_conv:
                    continue
                seen_conv.add(key)
                sw_cnt, sw_cyc, hw_tot = int(sw_cnt), int(sw_cyc), int(hw_tot)
                cfg_c, push_c, run_c, core_c, read_c, errs = int(cfg_c), int(push_c), int(run_c), int(core_c), int(read_c), int(errs)
                macs = len_out * 16 * cin * cout
                in_b = len_in * cin
                out_b = len_out * cout
                w_b = 16 * cin * cout
                tot_b = in_b + out_b + w_b
                sw_full = int(round(sw_cyc * (len_out / max(sw_cnt, 1))))
                rtl_c = rtl_core_cycles(len_in, cin, cout, stride)
                conv_rows.append({
                    "group": grp, "len_in": len_in, "c_in": cin, "c_out": cout, "stride": stride, "len_out": len_out,
                    "macs": macs, "in_bytes": in_b, "out_bytes": out_b, "w_bytes": w_b, "total_bytes": tot_b,
                    "oi_op_per_byte": round(2.0 * macs / tot_b, 2),
                    "sw_steps": sw_cnt, "sw_slice_cycles": sw_cyc, "sw_full_cycles": sw_full,
                    "hw_mmio_cycles": hw_tot, "cfg_cyc": cfg_c, "push_cyc": push_c,
                    "run_cyc": run_c, "core_cyc": core_c, "rtl_core_exact": rtl_c, "read_cyc": read_c,
                    "speedup_mmio": round(sw_full / max(hw_tot, 1), 2),
                    "errors": errs,
                })
            elif s.startswith("DENSE_MEAS,"):
                _, n, sw_c, cfu_c, errs = s.split(",")
                n = int(n)
                if n in seen_dense:
                    continue
                seen_dense.add(n)
                dense_rows.append({
                    "len": n, "sw_cycles": int(sw_c), "cfu_cycles": int(cfu_c),
                    "speedup": round(int(sw_c) / max(int(cfu_c), 1), 2), "errors": int(errs),
                })
    return conv_rows, dense_rows


def fit_and_predict_conv(conv_rows: list[dict]):
    # Ajustar modelos fisicos SOLO con CNN1 + formas pequenas C_in <= 2:
    #   (A) Modelo lineal ingenuo 1-regimen (MAC/64, ignora PRELOAD byte a byte)
    #   (B) Modelo fisico 2-regimenes: transporte MMIO ajustado en CNN1 + rtl_core_cycles() exacto de la FSM
    train = [r for r in conv_rows if r["group"] in ("cnn1", "small") and r["c_in"] <= 2]

    # SW model
    X_sw = np.array([[r["len_out"], r["macs"]] for r in train], dtype=np.float64)
    y_sw = np.array([r["sw_full_cycles"] for r in train], dtype=np.float64)
    coef_sw, *_ = np.linalg.lstsq(X_sw, y_sw, rcond=None)

    def w_words(r): return (r["w_bytes"] + 3) // 4
    def in_words(r): return (r["in_bytes"] + 3) // 4
    def out_words(r): return (r["out_bytes"] + 3) // 4
    def n_tiles(r): return ((r["len_out"] + 31) // 32) * (r["c_out"] // 2)

    # (A) Modelo lineal ingenuo 1-regimen (calibrado solo en CNN1 + pequenas C_in <= 2)
    X_hw = np.array([
        [w_words(r), in_words(r), n_tiles(r), out_words(r), r["macs"] / 64.0]
        for r in train
    ], dtype=np.float64)
    y_hw = np.array([r["hw_mmio_cycles"] for r in train], dtype=np.float64)
    coef_hw, *_ = np.linalg.lstsq(X_hw, y_hw, rcond=None)

    # (B) Modelo fisico 2-regimenes por sub-bloques (calibrado SOLO en CNN1 + pequenas C_in <= 2, sin colinealidad)
    #     Separa los 5 tiempos medibles de la interfaz MMIO + rtl_core_cycles() exacto de la FSM.
    def t_tiles(r): return (r["len_out"] + 31) // 32
    c_cfg = np.linalg.lstsq(
        np.array([[w_words(r), 1.0] for r in train], dtype=np.float64),
        np.array([r["cfg_cyc"] for r in train], dtype=np.float64), rcond=None)[0]
    c_push = np.linalg.lstsq(
        np.array([[in_words(r), t_tiles(r)] for r in train], dtype=np.float64),
        np.array([r["push_cyc"] for r in train], dtype=np.float64), rcond=None)[0]
    c_run_oh = float(np.mean([(r["run_cyc"] - r["core_cyc"]) / n_tiles(r) for r in train]))
    c_read = np.linalg.lstsq(
        np.array([[out_words(r), n_tiles(r)] for r in train], dtype=np.float64),
        np.array([r["read_cyc"] for r in train], dtype=np.float64), rcond=None)[0]
    c_loop = np.linalg.lstsq(
        np.array([[n_tiles(r), 1.0] for r in train], dtype=np.float64),
        np.array([r["hw_mmio_cycles"] - (r["cfg_cyc"] + r["push_cyc"] + r["run_cyc"] + r["read_cyc"]) for r in train], dtype=np.float64),
        rcond=None)[0]

    coef_tr = {
        "cfg": c_cfg, "push": c_push, "run_oh_tile": c_run_oh, "read": c_read, "loop": c_loop
    }

    def predict_2reg(li, ci, co, st):
        lo = (li + st - 1) // st
        ww = (16 * ci * co + 3) // 4
        iw = (li * ci + 3) // 4
        ow = (lo * co + 3) // 4
        tt = (lo + 31) // 32
        nt = tt * (co // 2)
        core = rtl_core_cycles(li, ci, co, st)
        return (
            float(c_cfg[0] * ww + c_cfg[1])
            + float(c_push[0] * iw + c_push[1] * tt)
            + float(c_run_oh * nt + core)
            + float(c_read[0] * ow + c_read[1] * nt)
            + float(c_loop[0] * nt + c_loop[1])
        )

    # Predecir en todas las capas
    preds = []
    for r in conv_rows:
        xsw = np.array([r["len_out"], r["macs"]], dtype=np.float64)
        xhw = np.array([w_words(r), in_words(r), n_tiles(r), out_words(r), r["macs"] / 64.0], dtype=np.float64)
        sw_p = float(xsw @ coef_sw)
        hw_p = float(xhw @ coef_hw)
        hw_2reg_p = predict_2reg(r["len_in"], r["c_in"], r["c_out"], r["stride"])
        ape_sw = 100.0 * abs(sw_p - r["sw_full_cycles"]) / r["sw_full_cycles"]
        ape_hw = 100.0 * abs(hw_p - r["hw_mmio_cycles"]) / r["hw_mmio_cycles"]
        ape_2reg = 100.0 * abs(hw_2reg_p - r["hw_mmio_cycles"]) / r["hw_mmio_cycles"]
        preds.append({
            **r,
            "pred_sw_cycles": int(round(sw_p)),
            "pred_hw_cycles": int(round(hw_p)),
            "ape_sw_pct": round(ape_sw, 2),
            "ape_hw_pct": round(ape_hw, 2),
            "pred_hw_2reg_cycles": int(round(hw_2reg_p)),
            "ape_hw_2reg_pct": round(ape_2reg, 2),
        })
    return preds, coef_sw, coef_hw, coef_tr, predict_2reg


def load_vec_sweep():
    path = REPO / "experiments" / "afib_vec_transport" / "results" / "sweep-crossover" / "sweep.csv"
    with path.open(encoding="utf-8") as f:
        return list(csv.DictReader(f))


def load_dma_transfers():
    path = REPO / "experiments" / "ddr2_burst_dma" / "results" / "sim-5c69987934" / "transfers.csv"
    with path.open(encoding="utf-8") as f:
        return list(csv.DictReader(f))


def main():
    conv_rows, dense_rows = parse_sim_log()
    if not conv_rows:
        raise RuntimeError(f"Sin datos CONV_MEAS en {SIM_LOG}")

    preds, coef_sw, coef_hw, coef_tr, predict_2reg = fit_and_predict_conv(conv_rows)
    out_csv = RES / "cnn4_conv_measured.csv"
    with out_csv.open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(preds[0].keys()))
        w.writeheader()
        w.writerows(preds)

    print("=== Mediciones XSim Conv1D (SW vs HW MMIO) + Validacion Predictiva CNN1 -> CNN4 ===")
    for r in preds:
        print(f"  [{r['group']:5s}] ({r['len_in']:4d}, {r['c_in']:2d}->{r['c_out']:2d}, s={r['stride']}) "
              f"| SW={r['sw_full_cycles']:10,d} | HW={r['hw_mmio_cycles']:7,d} ({r['speedup_mmio']:5.1f}x) "
              f"| 1reg={r['pred_hw_cycles']:7,d} ({r['ape_hw_pct']:4.1f}%) "
              f"| 2reg={r['pred_hw_2reg_cycles']:7,d} ({r['ape_hw_2reg_pct']:4.1f}%) "
              f"| core={r['core_cyc']:5,d} (fsm={r['rtl_core_exact']:5,d}) | errs={r['errors']}")

    c4_mape_hw = float(np.mean([r["ape_hw_pct"] for r in preds if r["group"] == "cnn4"]))
    c4_mape_2reg = float(np.mean([r["ape_hw_2reg_pct"] for r in preds if r["group"] == "cnn4"]))
    sm_c4_mape_hw = float(np.mean([r["ape_hw_pct"] for r in preds if r["group"] == "small" and r["c_in"] >= 4]))
    sm_c4_mape_2reg = float(np.mean([r["ape_hw_2reg_pct"] for r in preds if r["group"] == "small" and r["c_in"] >= 4]))
    c4_mape_sw = float(np.mean([r["ape_sw_pct"] for r in preds if r["group"] == "cnn4"]))
    print(f"\nMAPE CNN4 fuera de muestra      : SW = {c4_mape_sw:.2f}% | HW 1-reg (MAC/64) = {c4_mape_hw:.2f}% | HW 2-reg (FSM exacta) = {c4_mape_2reg:.2f}%")
    print(f"MAPE pequenas C>=4 no vistas    : HW 1-reg (MAC/64) = {sm_c4_mape_hw:.2f}% | HW 2-reg (FSM exacta) = {sm_c4_mape_2reg:.2f}%")
    print(f"Coeficientes HW 1-reg  [w_word, in_word, tile, out_word, MAC/64] = {np.round(coef_hw, 2).tolist()}")
    print(f"Coeficientes 2-reg fisicos:")
    print(f"  cfg  [w_word, const]  = {np.round(coef_tr['cfg'], 2).tolist()}")
    print(f"  push [in_word, ttile] = {np.round(coef_tr['push'], 2).tolist()}")
    print(f"  run_oh/tile           = {coef_tr['run_oh_tile']:.2f}")
    print(f"  read [out_word, tile] = {np.round(coef_tr['read'], 2).tolist()}")
    print(f"  loop [tile, const]    = {np.round(coef_tr['loop'], 2).tolist()}")
    print(f"Coeficientes SW [len_out, MAC] = {np.round(coef_sw, 2).tolist()}")

    print("\n=== Mediciones XSim Dense (C escalar vs Xcfu dot4) ===")
    for d in dense_rows:
        print(f"  Dense({d['len']:4d}->3) | SW={d['sw_cycles']:6,d} | Xcfu={d['cfu_cycles']:5,d} ({d['speedup']:.2f}x) | errs={d['errors']}")

    # === Proyeccion E2E CNN4 (exacta sobre sus 29 capas Conv1D + 14 bloques + Dense(1040->3)) ===
    # Construir diccionario rapido desde medidas XSim
    meas_map = {(r["len_in"], r["c_in"], r["c_out"], r["stride"]): r for r in preds}
    cnn4_convs = [
        (2049, 1, 2, 1), (2049, 2, 2, 1), (2049, 2, 2, 2),
        # blue0..3
        (1025, 2, 2, 1), (1025, 2, 2, 1),
        (513, 2, 2, 1), (513, 2, 2, 1),
        (513, 2, 2, 1), (513, 2, 2, 1),
        (513, 2, 2, 1), (513, 2, 2, 1),
        # blue4..7
        (513, 2, 4, 1), (513, 4, 4, 1),
        (257, 4, 4, 1), (257, 4, 4, 1),
        (257, 4, 4, 1), (257, 4, 4, 1),
        (257, 4, 4, 1), (257, 4, 4, 1),
        # blue8..11
        (257, 4, 8, 1), (257, 8, 8, 1),
        (129, 8, 8, 1), (129, 8, 8, 1),
        (129, 8, 8, 1), (129, 8, 8, 1),
        (129, 8, 8, 1), (129, 8, 8, 1),
        # blue12
        (129, 8, 16, 1), (129, 16, 16, 1),
    ]
    def est_layer(li, ci, co, st):
        if (li, ci, co, st) in meas_map:
            r = meas_map[(li, ci, co, st)]
            return r["sw_full_cycles"], r["hw_mmio_cycles"], r["core_cyc"]
        lo = (li + st - 1) // st
        macs = lo * 16 * ci * co
        ww = (16 * ci * co + 3) // 4
        iw = (li * ci + 3) // 4
        ow = (lo * co + 3) // 4
        nt = ((lo + 31) // 32) * (co // 2)
        core = rtl_core_cycles(li, ci, co, st)
        sw = float(np.array([lo, macs]) @ coef_sw)
        hw = predict_2reg(li, ci, co, st)
        return sw, hw, float(core)

    # Suma autoconsistente de CNN1 (19 capas Conv1D) desde meas_map +Vec DMEM + Dense(64->3)
    cnn1_convs = [
        (2049, 1, 2, 1), (2049, 2, 2, 1), (2049, 2, 2, 2),
        (1025, 2, 2, 1), (1025, 2, 2, 1),
    ] + [(513, 2, 2, 1)] * 14
    d_64 = next((d for d in dense_rows if d["len"] == 64), {"sw_cycles": 0, "cfu_cycles": 0})
    d_head = next((d for d in dense_rows if d["len"] == 1040), {"sw_cycles": 0, "cfu_cycles": 0})
    c1_hw_mmio_conv = sum(est_layer(*sh)[1] for sh in cnn1_convs)
    c1_sw_conv = sum(est_layer(*sh)[0] for sh in cnn1_convs)
    c1_core_conv = sum(est_layer(*sh)[2] for sh in cnn1_convs)
    c1_vec_dmem = 50182.0
    c1_hw_mmio_e2e = c1_hw_mmio_conv + c1_vec_dmem + d_64["cfu_cycles"]

    c4_sw_conv, c4_hw_mmio_conv, c4_core_conv = 0.0, 0.0, 0.0
    for sh in cnn4_convs:
        sw, hw, core = est_layer(*sh)
        c4_sw_conv += sw
        c4_hw_mmio_conv += hw
        c4_core_conv += core

    # Agregar +Vec DMEM y Dense(1040->3) para CNN4
    # CNN4 total non-conv arithmetic bytes = 171,426 B vs CNN1 112,870 B (1.52x)
    c4_vec_dmem = c1_vec_dmem * (171426.0 / 112870.0)
    c4_vec_sw   = 2465133 * (171426.0 / 112870.0)
    c4_sw_e2e   = c4_sw_conv + c4_vec_sw + d_head["sw_cycles"]
    c4_hw_mmio_e2e = c4_hw_mmio_conv + c4_vec_dmem + d_head["cfu_cycles"]
    # Proyeccion DMEM AutoTile multicanal (core exacto FSM + overhead proporcional ~1.65x como en CNN1)
    c4_hw_dmem_proj = c4_core_conv * 1.65 + c4_vec_dmem + d_head["cfu_cycles"]

    print("\n=== Presupuesto memoria y proyeccion E2E CNN1 vs CNN4 (NEORV32 @ 100 MHz) ===")
    print(f"  CNN1 Conv1D (19 capas) -> core={c1_core_conv:,.0f} | HW MMIO={c1_hw_mmio_conv:,.0f} | E2E MMIO+Vec+Xcfu={c1_hw_mmio_e2e/1e6:.2f}M cyc ({c1_hw_mmio_e2e/1e5:.2f} ms)")
    print(f"  CNN4 Conv1D (29 capas) -> core={c4_core_conv:,.0f} | HW MMIO={c4_hw_mmio_conv:,.0f}")
    print(f"  Pesos CNN4 INT8: 20,289 B (19.8 KiB) | Activaciones pico (buf0+buf1+skip): 3 x 4,100 = 12,300 B (12.0 KiB)")
    print(f"  Total en 64 KiB DMEM: ~32.1 KiB (50.2% de 64 KiB — CABE sin DDR2!)")
    print(f"  CNN4 NEORV32 SW C puro (est.)       : {c4_sw_e2e/1e6:6.2f}M ciclos ({c4_sw_e2e/1e5:6.1f} ms)")
    print(f"  CNN4 VexRiscv TFLM C++ (Renode real):  64.33M ciclos ( 643.3 ms)")
    print(f"  CNN4 XLR8ML HW MMIO + VecDMEM + Xcfu: {c4_hw_mmio_e2e/1e6:6.2f}M ciclos ({c4_hw_mmio_e2e/1e5:6.2f} ms, {c4_sw_e2e/c4_hw_mmio_e2e:.1f}x vs C)")
    print(f"  CNN4 XLR8ML HW DMEM AutoTile (proy.): {c4_hw_dmem_proj/1e3:6.0f}k ciclos ({c4_hw_dmem_proj/1e5:6.2f} ms, {c4_sw_e2e/c4_hw_dmem_proj:.1f}x vs C)")

    # === FIGURA 1: Curvas de punto de cruce (Conv1D + Residual Add + DDR2 DMA) ===
    vec_rows = load_vec_sweep()
    res_add = [r for r in vec_rows if r["operation"] == "residual_add" and int(r["channels"]) <= 2]
    res_add.sort(key=lambda r: int(r["bytes"]))
    dma_rows = load_dma_transfers()

    fig, axes = plt.subplots(1, 3, figsize=(15.5, 4.6))
    # Panel 1: Conv1D pequenas y medianas (SW vs HW MMIO)
    cv_s = sorted([r for r in preds if r["group"] in ("small", "cnn1")], key=lambda r: r["macs"])
    macs_x = [r["macs"] for r in cv_s]
    axes[0].loglog(macs_x, [r["sw_full_cycles"] for r in cv_s], "o-", color="#7f7f7f", label="NEORV32 C puro (-O3)")
    axes[0].loglog(macs_x, [r["hw_mmio_cycles"] for r in cv_s], "s-", color="#1f77b4", label="XLR8ML Conv1D (MMIO)")
    axes[0].set_xlabel("MACs totales de la capa (log)")
    axes[0].set_ylabel("Ciclos @ 100 MHz (log)")
    axes[0].set_title("Punto de cruce Conv1D (SW vs HW MMIO)\n(incluye formas pequeñas C=2..8)")
    axes[0].grid(True, which="both", alpha=0.3)
    axes[0].legend(fontsize=8)

    # Panel 2: Residual Add (46 formas reales sweep.csv)
    bx = [int(r["bytes"]) for r in res_add]
    axes[1].loglog(bx, [int(r["cpu_cycles"]) for r in res_add], "o-", color="#7f7f7f", label="CPU (C puro)")
    axes[1].loglog(bx, [int(r["mmio_cycles"]) for r in res_add], "^--", color="#ff7f0e", label="+Vec MMIO")
    axes[1].loglog(bx, [int(r["dmem_cycles"]) for r in res_add], "s-", color="#2ca02c", label="+Vec DMEM")
    axes[1].axvline(6, color="#2ca02c", ls=":", alpha=0.7)
    axes[1].text(6.8, 350, "DMEM gana\ndesde ~6 B", fontsize=7.5, color="#2ca02c",
                 bbox=dict(boxstyle="round,pad=0.2", fc="white", ec="none", alpha=0.85))
    axes[1].set_xlabel("Tamaño del tensor (Bytes, log)")
    axes[1].set_ylabel("Ciclos @ 100 MHz (log)")
    axes[1].set_title("Punto de cruce Residual Add (sweep real)\n(≤4 B gana MMIO; ≥6 B gana DMEM)")
    axes[1].grid(True, which="both", alpha=0.3)
    axes[1].legend(fontsize=8)

    # Panel 3: DDR2 single-beat vs DMA burst
    d_rd_s = sorted([r for r in dma_rows if r["to_ddr"] == "0" and r["single_beat"] == "1"], key=lambda r: int(r["bytes"]))
    d_rd_b = sorted([r for r in dma_rows if r["to_ddr"] == "0" and r["single_beat"] == "0"], key=lambda r: int(r["bytes"]))
    d_wr_s = sorted([r for r in dma_rows if r["to_ddr"] == "1" and r["single_beat"] == "1"], key=lambda r: int(r["bytes"]))
    d_wr_b = sorted([r for r in dma_rows if r["to_ddr"] == "1" and r["single_beat"] == "0"], key=lambda r: int(r["bytes"]))
    axes[2].plot([int(r["bytes"]) for r in d_rd_s], [int(r["ui_cycles"]) for r in d_rd_s], "o--", color="#d62728", label="DDR2 Lectura single-beat")
    axes[2].plot([int(r["bytes"]) for r in d_rd_b], [int(r["ui_cycles"]) for r in d_rd_b], "s-", color="#2ca02c", label="DDR2 Lectura DMA burst")
    axes[2].plot([int(r["bytes"]) for r in d_wr_s], [int(r["ui_cycles"]) for r in d_wr_s], "^--", color="#ff7f0e", label="DDR2 Escritura single-beat")
    axes[2].plot([int(r["bytes"]) for r in d_wr_b], [int(r["ui_cycles"]) for r in d_wr_b], "d-", color="#1f77b4", label="DDR2 Escritura DMA burst")
    axes[2].set_xlabel("Tamaño de transferencia (Bytes)")
    axes[2].set_ylabel("Ciclos UI DDR2")
    axes[2].set_title("Transferencia DDR2: single-beat vs DMA burst\n(ráfaga INCR reduce lectura hasta 15.5×)")
    axes[2].grid(alpha=0.3)
    axes[2].legend(fontsize=7.5)

    fig.tight_layout()
    fig.savefig(RES / "crossover_conv1d_and_vec.png", dpi=140)

    # === FIGURA 2: Validacion predictiva del modelo CNN1 -> CNN4 (1-reg vs 2-reg fisico) ===
    fig, axes = plt.subplots(1, 2, figsize=(13.4, 4.9))
    for grp, col, mk, ykey, lbl in [
        ("cnn1", "#1f77b4", "o", "pred_hw_2reg_cycles", "CNN1 (calibración)"),
        ("small", "#2ca02c", "^", "pred_hw_2reg_cycles", "Pequeñas (2-reg, C≥4 no vistas)"),
        ("cnn4", "#ff7f0e", "x", "pred_hw_cycles", f"CNN4 1-reg MAC/64 (MAPE={c4_mape_hw:.1f}%)"),
        ("cnn4", "#d62728", "s", "pred_hw_2reg_cycles", f"CNN4 2-reg FSM exacta (MAPE={c4_mape_2reg:.1f}%)"),
    ]:
        sub = [r for r in preds if r["group"] == grp]
        axes[0].scatter([r["hw_mmio_cycles"] for r in sub], [r[ykey] for r in sub],
                        color=col, marker=mk, s=55, label=lbl, zorder=3)
    lim_lo = min(r["hw_mmio_cycles"] for r in preds) * 0.7
    lim_hi = max(r["hw_mmio_cycles"] for r in preds) * 1.4
    axes[0].plot([lim_lo, lim_hi], [lim_lo, lim_hi], "k--", lw=1, alpha=0.6, label="Ideal (y = x)")
    axes[0].set_xscale("log"); axes[0].set_yscale("log")
    axes[0].set_xlim(lim_lo, lim_hi); axes[0].set_ylim(lim_lo, lim_hi)
    axes[0].set_xlabel("Ciclos HW MMIO medidos en XSim")
    axes[0].set_ylabel("Ciclos HW MMIO predichos")
    axes[0].set_title("Validación fuera de muestra (CNN1 → CNN4 + pequeñas)")
    axes[0].grid(True, which="both", alpha=0.3)
    axes[0].legend(fontsize=7.6)

    val_sub = [r for r in preds if r["group"] == "cnn4" or (r["group"] == "small" and r["c_in"] >= 4)]
    lbls_v = [f"{'sm ' if r['group']=='small' else ''}({r['len_in']},{r['c_in']}→{r['c_out']})" for r in val_sub]
    xc = np.arange(len(val_sub))
    axes[1].bar(xc - 0.26, [r["hw_mmio_cycles"] / 1e3 for r in val_sub], 0.25, label="Medido XSim", color="#1f77b4")
    axes[1].bar(xc + 0.00, [r["pred_hw_cycles"] / 1e3 for r in val_sub], 0.25, label=f"1-reg (sm={sm_c4_mape_hw:.1f}%, c4={c4_mape_hw:.1f}%)", color="#ff7f0e")
    axes[1].bar(xc + 0.26, [r["pred_hw_2reg_cycles"] / 1e3 for r in val_sub], 0.25, label=f"2-reg FSM (sm={sm_c4_mape_2reg:.1f}%, c4={c4_mape_2reg:.1f}%)", color="#2ca02c")
    for idx_i, r in enumerate(val_sub):
        y_top = max(r["hw_mmio_cycles"], r["pred_hw_cycles"], r["pred_hw_2reg_cycles"]) / 1e3
        axes[1].text(idx_i, y_top * 1.03, f"{r['ape_hw_2reg_pct']:.1f}%", ha="center", va="bottom", fontsize=7.0, color="#1a6e1a")
    axes[1].set_xticks(xc)
    axes[1].set_xticklabels(lbls_v, rotation=24, fontsize=7.6)
    axes[1].set_ylim(0, max(max(r["hw_mmio_cycles"], r["pred_hw_cycles"], r["pred_hw_2reg_cycles"]) for r in val_sub) / 1e3 * 1.15)
    axes[1].set_ylabel("Ciclos HW MMIO (miles)")
    axes[1].set_title("Capas no vistas (C_in ≥ 4): medido vs predicho\n(etiqueta verde = error 2-reg FSM exacta)")
    axes[1].grid(axis="y", alpha=0.3)
    axes[1].legend(fontsize=7.6)

    fig.tight_layout()
    fig.savefig(RES / "model_validation_cnn1_to_cnn4.png", dpi=140)

    # === FIGURA 3: Resumen E2E CNN1 vs CNN4 (VexRiscv TFLM vs NEORV32 C vs XLR8ML HW) ===
    fig, ax = plt.subplots(figsize=(9.4, 4.6))
    cats = ["VexRiscv\nTFLM C++\n(Renode)", "NEORV32\nC puro\n(SW)", "XLR8ML HW\nMMIO\n(+VecDMEM)", "XLR8ML HW\nDMEM AutoTile\n(+Xcfu)"]
    c1_vals = [27.68e6, 20.79e6, c1_hw_mmio_e2e, 103.69e3]
    c4_vals = [64.33e6, c4_sw_e2e, c4_hw_mmio_e2e, c4_hw_dmem_proj]
    xk = np.arange(len(cats))
    w = 0.34
    b1 = ax.bar(xk - w / 2, c1_vals, w, label="CNN1 (4.455 params, OI=29 OP/B)", color="#1f77b4")
    b4 = ax.bar(xk + w / 2, c4_vals, w, label="CNN4 (20.289 params, OI=61 OP/B)", color="#d62728")
    ax.set_yscale("log")
    ax.set_xticks(xk); ax.set_xticklabels(cats, fontsize=9)
    ax.set_ylabel("Ciclos E2E @ 100 MHz (escala log)")
    ax.set_title("Escalado CNN1 → CNN4: dos referencias RISC-V vs XLR8ML HW\n(CNN4 DMEM AutoTile es proyección analítica desde core medido)")
    ax.grid(axis="y", which="both", alpha=0.3)
    for bars in (b1, b4):
        for bar in bars:
            v = bar.get_height()
            txt = f"{v/1e6:.2f}M" if v >= 1e6 else f"{v/1e3:.0f}k"
            ax.text(bar.get_x() + bar.get_width() / 2, v * 1.18, txt, ha="center", va="bottom", fontsize=7.8)
    ax.set_ylim(4e4, 5.5e8)
    ax.legend(fontsize=8.5)
    fig.tight_layout()
    fig.savefig(RES / "cnn1_vs_cnn4_e2e_summary.png", dpi=140)
    print(f"\nGuardados {out_csv} y 3 figuras en {RES}")


if __name__ == "__main__":
    main()
