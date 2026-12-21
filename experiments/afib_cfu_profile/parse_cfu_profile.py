"""Parsea salida MicroProfiler de CFU Playground (VexRiscv TFLM C++) y compara con NEORV32/XLR8ML."""
from __future__ import annotations

import csv
import re
import sys
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np

HERE = Path(__file__).resolve().parent
RES_DIR = HERE / "results"
VEX_DIR = RES_DIR / "vexrisc-tflm"


def family_of(tag: str) -> str:
    t = tag.upper()
    if "CONV_2D" in t:
        return "Conv1D (CONV_2D)"
    if any(k in t for k in ("ADD", "MAX_POOL_2D", "AVERAGE_POOL_2D", "MUL")):
        return "+Vec (ADD/POOL/MUL)"
    if "FULLY_CONNECTED" in t or "SOFTMAX" in t:
        return "Dense + Softmax"
    return "Shape views / otros"


def parse_log(log_path: Path):
    text = log_path.read_text(encoding="utf-8", errors="replace").replace("\r", "")
    # Extraer el primer bloque CSV de MicroProfiler ("Event,Tag,Ticks")
    lines = text.splitlines()
    events = []
    in_csv = False
    for line in lines:
        s = line.strip()
        if not s:
            continue
        if not in_csv:
            if s.startswith("Event,Tag,Ticks") or re.match(r'^"?Event"?,\s*"?Tag"?,\s*"?Ticks"?', s):
                in_csv = True
            continue
        m = re.match(r"^(\d+)\s*,\s*([^,]+)\s*,\s*(\d+)\s*$", s)
        if not m:
            if events:
                break
            continue
        events.append((int(m.group(1)), m.group(2).strip(), int(m.group(3))))

    # Extraer total de ciclos reportado por tflite_classify: "28M (     27675990 )  cycles total"
    m_tot = re.search(r"\(\s*(\d+)\s*\)\s+cycles total", text)
    if not m_tot:
        m_tot = re.search(r"([\d,]+)\s+cycles total", text)
    total_cycles = int(m_tot.group(1).replace(",", "")) if m_tot else sum(t for _, _, t in events)

    # Extraer verificaciones VERIFY_SAMPLE
    verifies = []
    for line in lines:
        if line.strip().startswith("VERIFY_SAMPLE,"):
            verifies.append(line.strip())

    # Extraer arena / input info
    done_line = ""
    for line in lines:
        if line.strip().startswith(("AFIB_CNN1_DONE", "AFIB_CNN4_DONE", "HAR_1D_DONE")):
            done_line = line.strip()

    return events, total_cycles, verifies, done_line


def main():
    args = sys.argv[1:]
    model_tag = "CNN1"
    if "--model" in args:
        mi = args.index("--model")
        model_tag = args[mi + 1].upper()
        args = args[:mi] + args[mi + 2 :]
    default_log = f"renode_afib_{model_tag.lower()}.log"
    log_path = Path(args[0]) if args else (VEX_DIR / default_log)
    if not log_path.exists():
        raise FileNotFoundError(f"No existe el log: {log_path}")

    events, total_cycles, verifies, done_line = parse_log(log_path)
    if not events:
        raise RuntimeError(f"No se encontraron filas MicroProfiler (Event,Tag,Ticks) en {log_path}")

    agg: dict[str, dict[str, int]] = {}
    for _, tag, ticks in events:
        d = agg.setdefault(tag, {"calls": 0, "ticks": 0})
        d["calls"] += 1
        d["ticks"] += ticks

    sum_ticks = max(sum(v["ticks"] for v in agg.values()), 1)
    cycles_per_tick = float(total_cycles) / float(sum_ticks)
    rows = []
    for tag, d in sorted(agg.items(), key=lambda kv: -kv[1]["ticks"]):
        rows.append({
            "op_tag": tag,
            "family": family_of(tag),
            "calls": d["calls"],
            "ticks": d["ticks"],
            "est_cycles": int(round(d["ticks"] * cycles_per_tick)),
            "pct_of_profiled": round(100.0 * d["ticks"] / sum_ticks, 2),
            "avg_ticks_per_call": round(d["ticks"] / max(d["calls"], 1), 1),
        })

    out_csv_name = "vexrisc_op_breakdown.csv" if model_tag == "CNN1" else f"vexrisc_{model_tag.lower()}_op_breakdown.csv"
    out_csv = VEX_DIR / out_csv_name
    VEX_DIR.mkdir(parents=True, exist_ok=True)
    with out_csv.open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        w.writeheader()
        w.writerows(rows)

    print(f"=== Desglose VexRiscv TFLM C++ [{model_tag}] ({log_path.name}) ===")
    print(f"  Eventos perfilados: {len(events)} | Suma ticks: {sum_ticks:,} | Total ciclos reportados: {total_cycles:,}")
    if done_line:
        print(f"  Resumen verificacion: {done_line}")
    for r in rows:
        print(f"  {r['op_tag']:18s} | n={r['calls']:2d} | {r['ticks']:10,d} ticks ({r['pct_of_profiled']:5.2f}%) | prom={r['avg_ticks_per_call']:9.1f}")

    # Resumen por familia
    fam: dict[str, int] = {}
    for r in rows:
        fam[r["family"]] = fam.get(r["family"], 0) + r["ticks"]
    print(f"\n--- Por familia (VexRiscv TFLM C++ [{model_tag}]) ---")
    for fn, tk in sorted(fam.items(), key=lambda kv: -kv[1]):
        print(f"  {fn:22s}: {tk:10,d} ticks ({100.0*tk/sum_ticks:5.2f}%)")

    if model_tag != "CNN1":
        if verifies:
            print("\n=== Verificacion de muestras reales en VexRiscv ===")
            for v in verifies:
                print(" ", v)
        print(f"\nGuardado {out_csv}")
        return

    # Comparativa visual: VexRiscv (TFLM C++) vs NEORV32 (C puro) vs XLR8ML Var A / Var C / Timed
    fig, axes = plt.subplots(1, 2, figsize=(13.8, 5.0))

    # Panel 1: Desglose % por familia en VexRiscv TFLM C++ vs NEORV32 C puro vs XLR8ML Var A
    fams = ["Conv1D (CONV_2D)", "+Vec (ADD/POOL/MUL)", "Dense + Softmax", "Shape views / otros"]
    short_f = ["Conv1D", "+Vec\n(ADD/POOL/MUL)", "Dense +\nSoftmax", "Shape views\n/ otros"]
    vex_pct = [100.0 * fam.get(k, 0) / sum_ticks for k in fams]
    # Datos medidos en XLR8ML NEORV32 XSim (docs/Publicacion_XLR8ML_2027.md / design_matrix)
    # C puro: total 20,792,081 | Conv 17,952,320 (86.34%) | +Vec 2,473,290 (11.90%) | Dense 83,460 (0.40%) | otros 1.36%
    neo_sw_pct = [86.34, 11.90, 0.40, 1.36]
    # Var A (+Vec CPU): total 2,736,133 | Conv accel ~232k (8.5%) | +Vec CPU ~2.30M (84.2%) | resto ~7.3%
    neo_va_pct = [8.5, 84.2, 3.0, 4.3]

    x = np.arange(len(fams))
    w = 0.26
    axes[0].bar(x - w, vex_pct, w, label="VexRiscv\n(TFLM C++)", color="#9467bd")
    axes[0].bar(x, neo_sw_pct, w, label="NEORV32\n(C puro)", color="#7f7f7f")
    axes[0].bar(x + w, neo_va_pct, w, label="XLR8ML Var A\n(Conv HW + Vec CPU)", color="#ff7f0e")
    for idx_k in range(len(fams)):
        if vex_pct[idx_k] >= 2.0:
            axes[0].text(idx_k - w, vex_pct[idx_k] + 1.0, f"{vex_pct[idx_k]:.1f}%", ha="center", va="bottom", fontsize=7.2)
        if neo_sw_pct[idx_k] >= 2.0:
            axes[0].text(idx_k, neo_sw_pct[idx_k] + 1.0, f"{neo_sw_pct[idx_k]:.1f}%", ha="center", va="bottom", fontsize=7.2)
        if neo_va_pct[idx_k] >= 2.0:
            axes[0].text(idx_k + w, neo_va_pct[idx_k] + 1.0, f"{neo_va_pct[idx_k]:.1f}%", ha="center", va="bottom", fontsize=7.2)
    axes[0].set_xticks(x)
    axes[0].set_xticklabels(short_f, fontsize=8.5)
    axes[0].set_ylim(0, 105)
    axes[0].set_ylabel("Fracción del tiempo E2E (%)")
    axes[0].set_title("Perfil por familia de operador\n(VexRiscv TFLM vs NEORV32 vs Amdahl Var A)")
    axes[0].grid(axis="y", alpha=0.3)
    axes[0].legend(fontsize=7.8)

    # Panel 2: Latencia absoluta E2E (escala log) comparando ambos nucleos RISC-V + escalera XLR8ML
    lbls = [
        "VexRiscv\nTFLM C++\n(Renode)",
        "NEORV32\nC puro\n(XSim)",
        "XLR8ML\nVar A\n(+Vec CPU)",
        "XLR8ML\nVar C\n(+Vec DMEM)",
        "XLR8ML\nNivel A\n(Timed)",
    ]
    vals = [total_cycles, 20792081, 2736133, 290621, 103732]
    cols = ["#9467bd", "#7f7f7f", "#ff7f0e", "#1f77b4", "#2ca02c"]
    bars = axes[1].bar(lbls, vals, color=cols)
    axes[1].set_yscale("log")
    axes[1].set_ylabel("Ciclos E2E (escala log)")
    axes[1].set_title("AFib CNN1 INT8: dos referencias RISC-V vs XLR8ML HW")
    axes[1].grid(axis="y", alpha=0.3, which="both")
    for b, v in zip(bars, vals):
        s_txt = f"{v/1e6:.2f}M" if v >= 1e6 else f"{v/1e3:.0f}k"
        axes[1].text(b.get_x() + b.get_width() / 2, v * 1.22, s_txt, ha="center", va="bottom", fontsize=8)
    axes[1].set_ylim(4e4, max(vals) * 3.8)

    fig.subplots_adjust(left=0.07, right=0.98, top=0.88, bottom=0.18, wspace=0.26)
    out_png = RES_DIR / "vexrisc_vs_neorv32_comparison.png"
    fig.savefig(out_png, dpi=140)
    print(f"\nGuardados {out_csv} y {out_png}")

    if verifies:
        print("\n=== Verificacion de muestras reales en VexRiscv ===")
        for v in verifies:
            print(" ", v)


if __name__ == "__main__":
    main()
