"""Caracterizacion de operadores TFLite INT8 (sin XNNPACK DELEGATE) y ley de Amdahl en XLR8ML."""
from __future__ import annotations

import csv
import time
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np
import tensorflow as tf

HERE = Path(__file__).resolve().parent
ART_DIR = HERE.parent / "afib_training" / "artifacts"
OUT_DIR = HERE / "results"
OUT_DIR.mkdir(parents=True, exist_ok=True)

ARITH_OPS = {
    "CONV_2D",
    "ADD",
    "MAX_POOL_2D",
    "AVERAGE_POOL_2D",
    "MUL",
    "FULLY_CONNECTED",
    "SOFTMAX",
    "PAD",
}


def family_of(op_name: str) -> str:
    if op_name == "CONV_2D":
        return "Conv1D (CONV_2D)"
    if op_name in {"ADD", "MAX_POOL_2D", "AVERAGE_POOL_2D", "MUL"}:
        return "+Vec (ADD/POOL/MUL)"
    if op_name in {"FULLY_CONNECTED", "SOFTMAX"}:
        return "Dense + Softmax"
    if op_name == "PAD":
        return "PAD"
    return "Shape views (0 MAC)"


def analyze_model(tflite_path: Path, tag: str, n_runs: int = 50):
    interp = tf.lite.Interpreter(
        model_path=str(tflite_path),
        experimental_op_resolver_type=tf.lite.experimental.OpResolverType.BUILTIN_WITHOUT_DEFAULT_DELEGATES,
    )
    interp.allocate_tensors()
    tensors = {t["index"]: t for t in interp.get_tensor_details()}
    in_det = interp.get_input_details()[0]

    # Latencia host TFLite (referencia CPU x86 sin XNNPACK)
    dummy = np.zeros(in_det["shape"], dtype=in_det["dtype"])
    for _ in range(5):
        interp.set_tensor(in_det["index"], dummy)
        interp.invoke()
    t0 = time.perf_counter()
    for _ in range(n_runs):
        interp.set_tensor(in_det["index"], dummy)
        interp.invoke()
    host_ms = 1000.0 * (time.perf_counter() - t0) / n_runs

    agg: dict[str, dict[str, int]] = {}
    for op in interp._get_ops_details():
        name = op["op_name"]
        ins = [tensors[i] for i in op["inputs"] if i >= 0]
        outs = [tensors[i] for i in op["outputs"] if i >= 0]
        in_b = sum(int(np.prod(t["shape"])) * np.dtype(t["dtype"]).itemsize for t in ins)
        out_b = sum(int(np.prod(t["shape"])) * np.dtype(t["dtype"]).itemsize for t in outs)
        macs = 0
        if name == "CONV_2D" and len(ins) >= 2 and len(outs) >= 1:
            oh, ow, oc = outs[0]["shape"][1], outs[0]["shape"][2], outs[0]["shape"][3]
            kh, kw, ic = ins[1]["shape"][1], ins[1]["shape"][2], ins[1]["shape"][3]
            macs = int(oh * ow * oc * kh * kw * ic)
        elif name == "FULLY_CONNECTED" and len(ins) >= 2 and len(outs) >= 1:
            oc, ic = ins[1]["shape"][0], ins[1]["shape"][1]
            macs = int(oc * ic)
        d = agg.setdefault(name, {"nodes": 0, "macs": 0, "in_bytes": 0, "out_bytes": 0})
        d["nodes"] += 1
        d["macs"] += macs
        d["in_bytes"] += in_b
        d["out_bytes"] += out_b

    tot_mac = max(sum(v["macs"] for v in agg.values()), 1)
    tot_all_b = max(sum(v["in_bytes"] + v["out_bytes"] for v in agg.values()), 1)
    tot_arith_b = max(
        sum(v["in_bytes"] + v["out_bytes"] for k, v in agg.items() if k in ARITH_OPS),
        1,
    )

    rows = []
    for name, d in sorted(
        agg.items(),
        key=lambda kv: (0 if kv[0] in ARITH_OPS else 1, -kv[1]["macs"], -(kv[1]["in_bytes"] + kv[1]["out_bytes"])),
    ):
        tb = d["in_bytes"] + d["out_bytes"]
        is_arith = name in ARITH_OPS
        rows.append({
            "model": tag,
            "size_kb": round(tflite_path.stat().st_size / 1024.0, 2),
            "host_ms_per_inf": round(host_ms, 3),
            "op_name": name,
            "category": "arithmetic" if is_arith else "shape_view",
            "family": family_of(name),
            "nodes": d["nodes"],
            "macs": d["macs"],
            "mac_pct": round(100.0 * d["macs"] / tot_mac, 2),
            "total_bytes": tb,
            "total_byte_pct": round(100.0 * tb / tot_all_b, 2),
            "arith_byte_pct": round(100.0 * tb / tot_arith_b, 2) if is_arith else 0.0,
            "oi_op_per_byte": round(2.0 * d["macs"] / tb, 3) if tb > 0 else 0.0,
        })
    return rows


def summarize_families(rows: list[dict]) -> dict[str, dict[str, float]]:
    fam: dict[str, dict[str, float]] = {}
    for r in rows:
        d = fam.setdefault(r["family"], {"nodes": 0, "macs": 0, "bytes": 0, "mac_pct": 0.0, "arith_byte_pct": 0.0})
        d["nodes"] += r["nodes"]
        d["macs"] += r["macs"]
        d["bytes"] += r["total_bytes"]
        d["mac_pct"] += r["mac_pct"]
        d["arith_byte_pct"] += r["arith_byte_pct"]
    return fam


def main():
    c1_path = ART_DIR / "cnn1_cal_int8.tflite"
    if not c1_path.exists():
        c1_path = ART_DIR / "cnn1_int8.tflite"
    c4_path = ART_DIR / "cnn4_int8.tflite"

    c1_rows = analyze_model(c1_path, "CNN1")
    c4_rows = analyze_model(c4_path, "CNN4")
    all_rows = c1_rows + c4_rows

    csv_path = OUT_DIR / "ops_characterization.csv"
    with csv_path.open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(all_rows[0].keys()))
        w.writeheader()
        w.writerows(all_rows)

    for tag, p, rows in [("CNN1", c1_path, c1_rows), ("CNN4", c4_path, c4_rows)]:
        print(f"\n=== {tag} INT8 [{p.name}] ({rows[0]['size_kb']} KB, {rows[0]['host_ms_per_inf']} ms/inf host sin XNNPACK) ===")
        for r in rows:
            ab_str = f"{r['arith_byte_pct']:5.1f}%" if r["category"] == "arithmetic" else "   -- "
            print(f"  [{r['category'][:5]:5s}] {r['op_name']:16s} | n={r['nodes']:2d} | MAC={r['macs']:9,d} ({r['mac_pct']:5.1f}%) "
                  f"| Bytes={r['total_bytes']:7,d} (arith={ab_str}, all={r['total_byte_pct']:5.1f}%) | OI={r['oi_op_per_byte']:6.2f} OP/B")
        fam = summarize_families(rows)
        print("  --- Resumen por familia ---")
        for fn, fd in fam.items():
            print(f"    {fn:22s} | n={int(fd['nodes']):2d} | MAC={fd['mac_pct']:5.1f}% | Bytes_arith={fd['arith_byte_pct']:5.1f}% | {int(fd['bytes']):7,d} B")

    # Grafica 2 paneles: (1) %MAC vs %Bytes aritmeticos por familia (2) Ley de Amdahl en XLR8ML
    fig, axes = plt.subplots(1, 2, figsize=(13.5, 4.9))

    fam_order = ["Conv1D (CONV_2D)", "+Vec (ADD/POOL/MUL)", "Dense + Softmax"]
    fam_labels = ["Conv1D\n(CONV_2D)", "+Vec\n(ADD/POOL/MUL)", "Dense +\nSoftmax"]
    c1_fam = summarize_families(c1_rows)
    c4_fam = summarize_families(c4_rows)

    x = np.arange(len(fam_order))
    w = 0.2
    axes[0].bar(x - 1.5 * w, [c1_fam.get(k, {}).get("mac_pct", 0.0) for k in fam_order], w, label="CNN1 %MACs", color="#1f77b4")
    axes[0].bar(x - 0.5 * w, [c1_fam.get(k, {}).get("arith_byte_pct", 0.0) for k in fam_order], w, label="CNN1 %Bytes aritm.", color="#7fb3d5")
    axes[0].bar(x + 0.5 * w, [c4_fam.get(k, {}).get("mac_pct", 0.0) for k in fam_order], w, label="CNN4 %MACs", color="#d62728")
    axes[0].bar(x + 1.5 * w, [c4_fam.get(k, {}).get("arith_byte_pct", 0.0) for k in fam_order], w, label="CNN4 %Bytes aritm.", color="#f1948a")
    for idx_k, k in enumerate(fam_order):
        v1 = c1_fam.get(k, {}).get("arith_byte_pct", 0.0)
        v4 = c4_fam.get(k, {}).get("arith_byte_pct", 0.0)
        if v1 > 1:
            axes[0].text(idx_k - 0.5 * w, v1 + 1.2, f"{v1:.0f}%", ha="center", va="bottom", fontsize=7.5)
        if v4 > 1:
            axes[0].text(idx_k + 1.5 * w, v4 + 1.2, f"{v4:.0f}%", ha="center", va="bottom", fontsize=7.5)
    axes[0].set_xticks(x)
    axes[0].set_xticklabels(fam_labels, fontsize=9)
    axes[0].set_ylim(0, 112)
    axes[0].set_ylabel("Participación (%)")
    axes[0].set_title("TFLite INT8 sin XNNPACK: %MACs vs %Bytes aritméticos\n(excluye shape views de 0 costo y nodos DELEGATE)")
    axes[0].grid(axis="y", alpha=0.3)
    axes[0].legend(fontsize=8)

    # Panel 2: Descomposicion por Amdahl en XLR8ML (ciclos CNN1 @ 100 MHz, escala log)
    stages = ["C puro\n(SW)", "Var A\n(+Vec CPU)", "Var B\n(+Vec MMIO)", "Var C\n(+Vec DMEM)", "AutoTile\n+ Xcfu", "Nivel A\nTimed"]
    cycles = [20792081, 2736133, 726437, 290621, 184802, 103732]
    colors = ["#7f7f7f", "#ff7f0e", "#bcbd22", "#1f77b4", "#17becf", "#2ca02c"]
    bars = axes[1].bar(stages, cycles, color=colors)
    axes[1].set_yscale("log")
    axes[1].set_ylabel("Ciclos E2E CNN1 @ 100 MHz (log)")
    axes[1].set_title("Ley de Amdahl en XLR8ML (NEORV32 XSim)\n+Vec pasa de 11.9% (C puro) → 84.2% (Var A) → 17% (Var C)")
    axes[1].grid(axis="y", alpha=0.3, which="both")
    for b, cyc in zip(bars, cycles):
        sp = cycles[0] / cyc
        axes[1].text(
            b.get_x() + b.get_width() / 2,
            cyc * 1.18,
            f"{cyc/1e6:.2f}M\n({sp:.1f}×)" if cyc >= 1e6 else f"{cyc/1e3:.0f}k\n({sp:.1f}×)",
            ha="center",
            va="bottom",
            fontsize=7.5,
        )
    axes[1].set_ylim(4e4, 8e7)

    fig.tight_layout()
    fig.savefig(OUT_DIR / "ops_characterization.png", dpi=140)
    print(f"\nGuardado {csv_path} y {OUT_DIR / 'ops_characterization.png'}")


if __name__ == "__main__":
    main()
