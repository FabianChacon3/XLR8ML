"""Comparacion transversal de las 3 redes 1D (CNN1 vs CNN4 vs HAR-1D-CNN) y validacion fuera de dominio."""
from __future__ import annotations

import csv
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np

HERE = Path(__file__).resolve().parent
REPO = HERE.parent.parent
RES = HERE / "results"
RES.mkdir(parents=True, exist_ok=True)
SIM_LOG = RES / "sim" / "simulation.log"


def rtl_core_cycles(len_in: int, c_in: int, c_out: int, stride: int, kernel: int, lanes: int = 32) -> int:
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


def fit_paso2_physical_model():
    """Ajusta el modelo fisico 2-regimenes SOLO con CNN1 + formas pequenas C_in <= 2 (Paso 2)."""
    path = REPO / "experiments" / "afib_cnn4_crossover" / "results" / "cnn4_conv_measured.csv"
    rows = list(csv.DictReader(path.open(encoding="utf-8")))
    for r in rows:
        for k in ["len_in", "c_in", "c_out", "stride", "len_out", "w_bytes", "in_bytes", "out_bytes",
                  "hw_mmio_cycles", "cfg_cyc", "push_cyc", "run_cyc", "core_cyc", "read_cyc"]:
            r[k] = int(r[k])
    train = [r for r in rows if r["group"] in ("cnn1", "small") and r["c_in"] <= 2]

    def w_words(r): return (r["w_bytes"] + 3) // 4
    def in_words(r): return (r["in_bytes"] + 3) // 4
    def out_words(r): return (r["out_bytes"] + 3) // 4
    def t_tiles(r): return (r["len_out"] + 31) // 32
    def n_tiles(r): return t_tiles(r) * (r["c_out"] // 2)

    c_cfg = np.linalg.lstsq(np.array([[w_words(r), 1.0] for r in train]), np.array([r["cfg_cyc"] for r in train]), rcond=None)[0]
    c_push = np.linalg.lstsq(np.array([[in_words(r), t_tiles(r)] for r in train]), np.array([r["push_cyc"] for r in train]), rcond=None)[0]
    c_run_oh = float(np.mean([(r["run_cyc"] - r["core_cyc"]) / n_tiles(r) for r in train]))
    c_read = np.linalg.lstsq(np.array([[out_words(r), n_tiles(r)] for r in train]), np.array([r["read_cyc"] for r in train]), rcond=None)[0]
    c_loop = np.linalg.lstsq(
        np.array([[n_tiles(r), 1.0] for r in train]),
        np.array([r["hw_mmio_cycles"] - (r["cfg_cyc"] + r["push_cyc"] + r["run_cyc"] + r["read_cyc"]) for r in train]),
        rcond=None,
    )[0]

    def predict(li, ci, co, st, kernel):
        lo = (li + st - 1) // st
        ww = (kernel * ci * co + 3) // 4
        iw = (li * ci + 3) // 4
        ow = (lo * co + 3) // 4
        tt = (lo + 31) // 32
        nt = tt * (co // 2)
        core = rtl_core_cycles(li, ci, co, st, kernel)
        tot = (
            float(c_cfg[0] * ww + c_cfg[1])
            + float(c_push[0] * iw + c_push[1] * tt)
            + float(c_run_oh * nt + core)
            + float(c_read[0] * ow + c_read[1] * nt)
            + float(c_loop[0] * nt + c_loop[1])
        )
        return tot, core

    return predict


def parse_har_sim():
    text = SIM_LOG.read_text(encoding="utf-8", errors="replace").replace("\r", "")
    convs, samples = [], []
    summary = ""
    for line in text.splitlines():
        s = line.strip()
        if s.startswith("HAR_CONV_MEAS,"):
            _, name, li, k, ci, co, sw_steps, sw_cyc, hw_cyc, core_cyc, errs = s.split(",")
            li, k, ci, co = int(li), int(k), int(ci), int(co)
            sw_steps, sw_cyc, hw_cyc, core_cyc, errs = int(sw_steps), int(sw_cyc), int(hw_cyc), int(core_cyc), int(errs)
            sw_full = int(round(sw_cyc * (li / max(sw_steps, 1))))
            convs.append({
                "layer": name, "len_in": li, "kernel": k, "c_in": ci, "c_out": co,
                "macs": li * k * ci * co, "sw_steps": sw_steps, "sw_slice_cyc": sw_cyc,
                "sw_full_cyc": sw_full, "hw_mmio_cyc": hw_cyc, "core_cyc": core_cyc, "errs": errs,
            })
        elif s.startswith("HAR_SAMPLE,"):
            parts = s.split(",")
            samples.append({
                "idx": int(parts[1]), "label_name": parts[2],
                "conv_hw_cyc": int(parts[3]), "core_tot_cyc": int(parts[4]),
                "pool_sw_cyc": int(parts[5]), "dense_sw_cyc": int(parts[6]),
                "dense_cfu_cyc": int(parts[7]), "e2e_dsw_cyc": int(parts[8]),
                "e2e_dcfu_cyc": int(parts[9]), "pred": int(parts[10]),
                "label": int(parts[11]), "errs": int(parts[12]),
            })
        elif s.startswith("HAR_SUMMARY,"):
            summary = s
    return convs, samples, summary


def load_vex_breakdown(csv_path: Path) -> dict[str, float]:
    rows = list(csv.DictReader(csv_path.open(encoding="utf-8")))
    fam: dict[str, float] = {}
    for r in rows:
        fam[r["family"]] = fam.get(r["family"], 0.0) + float(r["pct_of_profiled"])
    return fam


def main():
    convs, samples, summary = parse_har_sim()
    if not convs or not samples:
        raise RuntimeError(f"Datos incompletos en {SIM_LOG}")

    predict_2reg = fit_paso2_physical_model()
    print("=== Validacion fuera de dominio (Modelo Paso 2 CNN1 -> HAR-1D-CNN K=7/5) ===")
    ood_rows = []
    for c in convs:
        pred_hw, fsm_core = predict_2reg(c["len_in"], c["c_in"], c["c_out"], 1, c["kernel"])
        ape = 100.0 * abs(pred_hw - c["hw_mmio_cyc"]) / c["hw_mmio_cyc"]
        cdiff = c["core_cyc"] - fsm_core
        ood_rows.append({**c, "pred_hw_2reg": int(round(pred_hw)), "ape_pct": round(ape, 2), "fsm_core": fsm_core, "core_diff": cdiff})
        print(f"  {c['layer']:5s} ({c['len_in']:3d}, K={c['kernel']}, {c['c_in']:2d}->{c['c_out']:2d}) "
              f"| SW={c['sw_full_cyc']:9,d} | HW={c['hw_mmio_cyc']:6,d} ({c['sw_full_cyc']/c['hw_mmio_cyc']:5.1f}x) "
              f"| pred_2reg={pred_hw:7,.0f} (err={ape:4.1f}%) | core={c['core_cyc']:5,d} (fsm={fsm_core:5,d}, diff={cdiff:+d}) | errs={c['errs']}")
    har_mape = float(np.mean([r["ape_pct"] for r in ood_rows]))
    print(f"  --> MAPE fuera de dominio en HAR-1D-CNN (K=7/5, no vistas) = {har_mape:.2f}%")
    print(f"  Resumen XSim HAR: {summary}")

    # Promedio sobre las 6 muestras reales
    har_conv_hw = float(np.mean([s["conv_hw_cyc"] for s in samples]))
    har_core_tot = float(np.mean([s["core_tot_cyc"] for s in samples]))
    har_pool_sw = float(np.mean([s["pool_sw_cyc"] for s in samples]))
    har_dense_sw = float(np.mean([s["dense_sw_cyc"] for s in samples]))
    har_dense_cfu = float(np.mean([s["dense_cfu_cyc"] for s in samples]))
    har_e2e_dsw = float(np.mean([s["e2e_dsw_cyc"] for s in samples]))
    har_e2e_dcfu = float(np.mean([s["e2e_dcfu_cyc"] for s in samples]))
    har_sw_conv_tot = sum(c["sw_full_cyc"] for c in convs)
    har_sw_e2e_est = har_sw_conv_tot + har_pool_sw + har_dense_sw
    har_dmem_proj = har_core_tot * 1.65 + har_pool_sw + har_dense_cfu
    dense_speedup = har_dense_sw / har_dense_cfu
    e2e_dense_gain = 100.0 * (har_e2e_dsw - har_e2e_dcfu) / har_e2e_dsw
    print(f"\n=== Promedio HAR-1D-CNN ({len(samples)} muestras reales en XSim @ 100 MHz) ===")
    print(f"  Conv HW MMIO : {har_conv_hw:,.0f} cyc (core={har_core_tot:,.0f} cyc)")
    print(f"  MaxPool SW   : {har_pool_sw:,.0f} cyc")
    print(f"  Dense SW     : {har_dense_sw:,.0f} cyc -> Xcfu dot4: {har_dense_cfu:,.0f} cyc ({dense_speedup:.2f}x)")
    print(f"  E2E (Dense SW): {har_e2e_dsw:,.0f} cyc | E2E (Dense Xcfu): {har_e2e_dcfu:,.0f} cyc (ahorro E2E: {e2e_dense_gain:.1f}%)")
    print(f"  SW C puro est.: {har_sw_e2e_est/1e6:.2f}M cyc | Speedup HW MMIO vs C: {har_sw_e2e_est/har_e2e_dcfu:.1f}x")
    print(f"  Proyeccion DMEM AutoTile + Xcfu: {har_dmem_proj/1e3:.0f}k cyc ({har_dmem_proj/1e5:.2f} ms)")

    # Cargar desgloses VexRiscv TFLM C++ de las 3 redes
    vex_dir = REPO / "experiments" / "afib_cfu_profile" / "results" / "vexrisc-tflm"
    v_c1 = load_vex_breakdown(vex_dir / "vexrisc_op_breakdown.csv")
    v_c4 = load_vex_breakdown(vex_dir / "vexrisc_cnn4_op_breakdown.csv")
    v_h = load_vex_breakdown(vex_dir / "vexrisc_har_1d_op_breakdown.csv")

    # Tabla comparativa transversal de las 3 redes
    comp_rows = [
        {
            "network": "CNN1 (AFib ECG)",
            "dataset": "ECG 500 Hz (3c)",
            "input_shape": "2049 x 1",
            "kernels": "K=16",
            "channels": "1..2",
            "has_residual_add": "Si (9)",
            "params": 4455,
            "tflite_kib": 52.98,
            "dmem_peak_kib": 13.5,
            "fits_64k_dmem": "Si",
            "total_macs": 853000,
            "dense_mac_pct": 0.4,
            "fp32_metric": "Acc=0.860 / F1_AF=0.704",
            "hw_int8_metric": "Acc=0.862 / F1_AF=0.718",
            "vex_cycles_m": 27.68,
            "vex_conv_pct": round(v_c1.get("Conv1D (CONV_2D)", 0.0), 2),
            "vex_vec_pct": round(v_c1.get("+Vec (ADD/POOL/MUL)", 0.0), 2),
            "vex_dense_pct": round(v_c1.get("Dense + Softmax", 0.0), 2),
            "neorv32_sw_m": 20.79,
            "xlr8ml_mmio_cyc": 922000,
            "xlr8ml_dmem_cyc": 103688,
            "dmem_origin": "Medido XSim (real)",
            "dense_xcfu_speedup": 3.14,
            "speedup_dmem_vs_sw": round(20.79e6 / 103688, 1),
        },
        {
            "network": "CNN4 (AFib ECG)",
            "dataset": "ECG 500 Hz (3c)",
            "input_shape": "2049 x 1",
            "kernels": "K=16",
            "channels": "2..16",
            "has_residual_add": "Si (13)",
            "params": 20289,
            "tflite_kib": 101.22,
            "dmem_peak_kib": 32.1,
            "fits_64k_dmem": "Si",
            "total_macs": 3160000,
            "dense_mac_pct": 0.1,
            "fp32_metric": "Acc=0.891 / F1_AF=0.578",
            "hw_int8_metric": "Acc=0.893 / F1_AF=0.591 (TFL)",
            "vex_cycles_m": 64.33,
            "vex_conv_pct": round(v_c4.get("Conv1D (CONV_2D)", 0.0), 2),
            "vex_vec_pct": round(v_c4.get("+Vec (ADD/POOL/MUL)", 0.0), 2),
            "vex_dense_pct": round(v_c4.get("Dense + Softmax", 0.0), 2),
            "neorv32_sw_m": 195.44,
            "xlr8ml_mmio_cyc": 1650000,
            "xlr8ml_dmem_cyc": 443000,
            "dmem_origin": "Proyeccion (core FSM)",
            "dense_xcfu_speedup": 3.93,
            "speedup_dmem_vs_sw": round(195.44e6 / 443000, 1),
        },
        {
            "network": "HAR-1D-CNN (IMU)",
            "dataset": "UCI-HAR 6 ejes (6c)",
            "input_shape": "128 x 8",
            "kernels": "K=7, 5",
            "channels": "8..16",
            "has_residual_add": "No (solo MaxPool)",
            "params": 12070,
            "tflite_kib": 22.85,
            "dmem_peak_kib": 16.0,
            "fits_64k_dmem": "Si",
            "total_macs": 245952,
            "dense_mac_pct": 3.41,
            "fp32_metric": "Acc=0.917 / F1=0.918",
            "hw_int8_metric": "Acc=0.917 / F1=0.917",
            "vex_cycles_m": 3.92,
            "vex_conv_pct": round(v_h.get("Conv1D (CONV_2D)", 0.0), 2),
            "vex_vec_pct": round(v_h.get("+Vec (ADD/POOL/MUL)", 0.0), 2),
            "vex_dense_pct": round(v_h.get("Dense + Softmax", 0.0), 2),
            "neorv32_sw_m": round(har_sw_e2e_est / 1e6, 2),
            "xlr8ml_mmio_cyc": int(round(har_e2e_dcfu)),
            "xlr8ml_dmem_cyc": int(round(har_dmem_proj)),
            "dmem_origin": "Proyeccion (core FSM)",
            "dense_xcfu_speedup": round(dense_speedup, 2),
            "speedup_dmem_vs_sw": round(har_sw_e2e_est / har_dmem_proj, 1),
        },
    ]

    out_csv = RES / "three_networks_comparison.csv"
    with out_csv.open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(comp_rows[0].keys()))
        w.writeheader()
        w.writerows(comp_rows)

    # === FIGURA 1: Perfil de operadores VexRiscv + Comparacion de ciclos E2E (3 redes) ===
    fig, axes = plt.subplots(1, 3, figsize=(15.8, 4.9))
    nets = ["CNN1\n(ECG, K=16)", "CNN4\n(ECG, K=16)", "HAR-1D-CNN\n(IMU, K=7/5)"]
    conv_p = [r["vex_conv_pct"] for r in comp_rows]
    vec_p = [r["vex_vec_pct"] for r in comp_rows]
    den_p = [r["vex_dense_pct"] for r in comp_rows]
    oth_p = [max(0.0, 100.0 - (c + v + d)) for c, v, d in zip(conv_p, vec_p, den_p)]
    x = np.arange(3)
    axes[0].bar(x, conv_p, 0.56, label="Conv1D", color="#1f77b4")
    axes[0].bar(x, vec_p, 0.56, bottom=conv_p, label="+Vec (Add/Pool/Mul)", color="#2ca02c")
    axes[0].bar(x, den_p, 0.56, bottom=np.array(conv_p) + np.array(vec_p), label="Dense / Softmax", color="#d62728")
    axes[0].bar(x, oth_p, 0.56, bottom=np.array(conv_p) + np.array(vec_p) + np.array(den_p), label="Shape / PAD", color="#b0b0b0")
    for i in range(3):
        axes[0].text(i, conv_p[i] / 2, f"{conv_p[i]:.1f}%", ha="center", va="center", color="white", fontsize=8.5, fontweight="bold")
        if den_p[i] >= 1.5:
            axes[0].text(i, 101.8, f"Dense={den_p[i]:.1f}%", ha="center", va="bottom", color="#b31b1b", fontsize=7.5)
    axes[0].set_xticks(x); axes[0].set_xticklabels(nets, fontsize=8.8)
    axes[0].set_ylim(0, 112)
    axes[0].set_ylabel("% del tiempo en VexRiscv TFLM C++")
    axes[0].set_title("Distribución de operadores (Renode)\nHAR sube Dense 17×–44× frente a ECG")
    axes[0].legend(fontsize=7.4, loc="lower left")
    axes[0].grid(axis="y", alpha=0.3)

    # Panel 2: Ciclos E2E (escala log)
    w = 0.20
    vals_vex = [r["vex_cycles_m"] * 1e6 for r in comp_rows]
    vals_sw = [r["neorv32_sw_m"] * 1e6 for r in comp_rows]
    vals_mmio = [r["xlr8ml_mmio_cyc"] for r in comp_rows]
    vals_dmem = [r["xlr8ml_dmem_cyc"] for r in comp_rows]
    for off, vals, col, lbl in [
        (-1.5 * w, vals_vex, "#9467bd", "VexRiscv TFLM C++"),
        (-0.5 * w, vals_sw, "#7f7f7f", "NEORV32 C puro"),
        (0.5 * w, vals_mmio, "#ff7f0e", "XLR8ML MMIO + Xcfu"),
        (1.5 * w, vals_dmem, "#2ca02c", "XLR8ML DMEM (proy. C4/HAR)"),
    ]:
        bars = axes[1].bar(x + off, vals, w, color=col, label=lbl)
        for b in bars:
            v = b.get_height()
            txt = f"{v/1e6:.1f}M" if v >= 1e6 else f"{v/1e3:.0f}k"
            axes[1].text(b.get_x() + b.get_width() / 2, v * 1.18, txt, ha="center", va="bottom", fontsize=6.4, rotation=0)
    axes[1].set_yscale("log")
    axes[1].set_ylim(3e4, 7e8)
    axes[1].set_xticks(x); axes[1].set_xticklabels(nets, fontsize=8.8)
    axes[1].set_ylabel("Ciclos E2E @ 100 MHz (log)")
    axes[1].set_title("Comparación E2E entre las 3 redes 1D")
    axes[1].legend(fontsize=7.2, loc="upper right")
    axes[1].grid(axis="y", which="both", alpha=0.3)

    # Panel 3: Impacto real de Xcfu dot4 en la capa Dense + E2E de HAR
    labels_d = ["Conv1D\n(MMIO)", "MaxPool\n(SW)", "Dense\n(C escalar)", "Dense\n(Xcfu dot4)", "E2E HAR\n(Dense SW)", "E2E HAR\n(Dense Xcfu)"]
    vals_d = [har_conv_hw / 1e3, har_pool_sw / 1e3, har_dense_sw / 1e3, har_dense_cfu / 1e3, har_e2e_dsw / 1e3, har_e2e_dcfu / 1e3]
    cols_d = ["#1f77b4", "#2ca02c", "#d62728", "#ff7f0e", "#7f7f7f", "#9467bd"]
    xd = np.arange(len(labels_d))
    bars_d = axes[2].bar(xd, vals_d, 0.58, color=cols_d)
    for b in bars_d:
        v = b.get_height()
        axes[2].text(b.get_x() + b.get_width() / 2, v + max(vals_d) * 0.02, f"{v:.0f}k", ha="center", va="bottom", fontsize=7.6)
    axes[2].set_xticks(xd); axes[2].set_xticklabels(labels_d, fontsize=7.2)
    axes[2].set_ylim(0, max(vals_d) * 1.18)
    axes[2].set_ylabel("Ciclos @ 100 MHz (miles)")
    axes[2].set_title(f"HAR-1D-CNN en XSim: impacto de Xcfu dot4\n(Dense {dense_speedup:.2f}× | Ahorro E2E {e2e_dense_gain:.1f}%)")
    axes[2].grid(axis="y", alpha=0.3)

    fig.tight_layout()
    fig.savefig(RES / "three_networks_profile_and_speedup.png", dpi=140)

    # === FIGURA 2: Validacion fuera de dominio del modelo Paso 2 en HAR-1D-CNN (K=7, 5) ===
    fig, axes = plt.subplots(1, 2, figsize=(11.8, 4.4))
    lx = np.arange(len(ood_rows))
    l_lbls = [f"{r['layer']}\n({r['len_in']}, K={r['kernel']}, {r['c_in']}→{r['c_out']})" for r in ood_rows]
    axes[0].bar(lx - 0.18, [r["hw_mmio_cyc"] / 1e3 for r in ood_rows], 0.34, label="Medido XSim", color="#1f77b4")
    axes[0].bar(lx + 0.18, [r["pred_hw_2reg"] / 1e3 for r in ood_rows], 0.34, label=f"Modelo Paso 2 (MAPE={har_mape:.1f}%)", color="#2ca02c")
    for i, r in enumerate(ood_rows):
        yt = max(r["hw_mmio_cyc"], r["pred_hw_2reg"]) / 1e3
        axes[0].text(i, yt * 1.03, f"{r['ape_pct']:.1f}%", ha="center", va="bottom", fontsize=8, color="#1a6e1a")
    axes[0].set_xticks(lx); axes[0].set_xticklabels(l_lbls, fontsize=8.5)
    axes[0].set_ylim(0, max(max(r["hw_mmio_cyc"], r["pred_hw_2reg"]) for r in ood_rows) / 1e3 * 1.18)
    axes[0].set_ylabel("Ciclos HW MMIO (miles)")
    axes[0].set_title("Predicción fuera de dominio (CNN1 → HAR K=7,5)\nSin reentrenar el modelo")
    axes[0].legend(fontsize=8.2)
    axes[0].grid(axis="y", alpha=0.3)

    axes[1].bar(lx - 0.18, [r["core_cyc"] / 1e3 for r in ood_rows], 0.34, label="core_cyc medido XSim", color="#1f77b4")
    axes[1].bar(lx + 0.18, [r["fsm_core"] / 1e3 for r in ood_rows], 0.34, label="FSM exacta (diff = 0 cyc)", color="#ff7f0e")
    for i, r in enumerate(ood_rows):
        yt = max(r["core_cyc"], r["fsm_core"]) / 1e3
        axes[1].text(i, yt * 1.03, f"diff={r['core_diff']:+d}", ha="center", va="bottom", fontsize=8)
    axes[1].set_xticks(lx); axes[1].set_xticklabels(l_lbls, fontsize=8.5)
    axes[1].set_ylim(0, max(r["core_cyc"] for r in ood_rows) / 1e3 * 1.18)
    axes[1].set_ylabel("Ciclos de núcleo Conv1D (miles)")
    axes[1].set_title("Validación exacta de la FSM en K=7 y K=5\n(precarga byte a byte C_in ≥ 4)")
    axes[1].legend(fontsize=8.2)
    axes[1].grid(axis="y", alpha=0.3)

    fig.tight_layout()
    fig.savefig(RES / "har_out_of_domain_model_check.png", dpi=140)
    print(f"\nGuardados {out_csv} y 2 figuras en {RES}")


if __name__ == "__main__":
    main()
