"""Genera summary.csv y figura comparativa para afib_multichannel_autotile (CNN1, HAR-1D-CNN, CNN4)."""
from __future__ import annotations
import csv
from pathlib import Path
import matplotlib.pyplot as plt
import numpy as np

HERE = Path(__file__).resolve().parent
RES = HERE / "results"
RES.mkdir(parents=True, exist_ok=True)

ROWS = [
    {"model": "CNN1_ECG",   "mode": "SW_NEORV32_C",           "conv_cyc": None,   "vec_or_pool_cyc": None,    "dense_cyc": None,   "total_cyc": 20790000, "origin": "medido_previo",  "errors": 0},
    {"model": "CNN1_ECG",   "mode": "HW_MMIO_prev",           "conv_cyc": None,   "vec_or_pool_cyc": None,    "dense_cyc": None,   "total_cyc": 922000,   "origin": "medido_previo",  "errors": 0},
    {"model": "CNN1_ECG",   "mode": "HW_AutoTile_v2",         "conv_cyc": None,   "vec_or_pool_cyc": None,    "dense_cyc": None,   "total_cyc": 103686,   "origin": "medido_XSim_3d3","errors": 0},
    {"model": "HAR_1D_IMU", "mode": "SW_NEORV32_C",           "conv_cyc": None,   "vec_or_pool_cyc": None,    "dense_cyc": None,   "total_cyc": 5030000,  "origin": "estimado",       "errors": 0},
    {"model": "HAR_1D_IMU", "mode": "HW_MMIO_prev",           "conv_cyc": 133584, "vec_or_pool_cyc": 65898,   "dense_cyc": 60704,  "total_cyc": 260186,   "origin": "medido_4de6",    "errors": 0},
    {"model": "HAR_1D_IMU", "mode": "HW_AutoTile_proj",       "conv_cyc": None,   "vec_or_pool_cyc": None,    "dense_cyc": None,   "total_cyc": 173000,   "origin": "proy_analitica", "errors": 0},
    {"model": "HAR_1D_IMU", "mode": "HW_AutoTile_v2_SWpool",  "conv_cyc": 26364,  "vec_or_pool_cyc": 57356,   "dense_cyc": 43833,  "total_cyc": 127553,   "origin": "medido_6de6",    "errors": 0},
    {"model": "HAR_1D_IMU", "mode": "HW_AutoTile_v2_VDMEM",   "conv_cyc": 26349,  "vec_or_pool_cyc": 1986,    "dense_cyc": 43833,  "total_cyc": 72168,    "origin": "medido_6de6",    "errors": 0},
    {"model": "CNN4_ECG",   "mode": "SW_NEORV32_C",           "conv_cyc": None,   "vec_or_pool_cyc": None,    "dense_cyc": None,   "total_cyc": 195440000,"origin": "estimado",       "errors": 0},
    {"model": "CNN4_ECG",   "mode": "HW_MMIO_prev",           "conv_cyc": None,   "vec_or_pool_cyc": None,    "dense_cyc": None,   "total_cyc": 1651000,  "origin": "suma_capas",     "errors": 0},
    {"model": "CNN4_ECG",   "mode": "HW_AutoTile_proj",       "conv_cyc": None,   "vec_or_pool_cyc": None,    "dense_cyc": None,   "total_cyc": 443000,   "origin": "proy_analitica", "errors": 0},
    {"model": "CNN4_ECG",   "mode": "HW_AutoTile_v2_SWvec",   "conv_cyc": 199697, "vec_or_pool_cyc": 2050130, "dense_cyc": 15063,  "total_cyc": 2266379,  "origin": "medido_XSim_s0", "errors": 0},
    {"model": "CNN4_ECG",   "mode": "HW_AutoTile_v2_VDMEM",   "conv_cyc": 199764, "vec_or_pool_cyc": 76607,   "dense_cyc": 15063,  "total_cyc": 292458,   "origin": "medido_XSim_3d3","errors": 0},
]

csv_path = RES / "summary.csv"
with csv_path.open("w", newline="", encoding="utf-8") as f:
    w = csv.DictWriter(f, fieldnames=list(ROWS[0].keys()))
    w.writeheader()
    w.writerows(ROWS)

fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(12.2, 4.7))

# Panel A: HAR-1D-CNN breakdown (MMIO -> AutoTile v2 SW pool -> AutoTile v2 + VDMEM C>=4)
cats_a = ["MMIO previo\n(4/6)", "AutoTile v2\n(MaxPool SW)\n(6/6)", "AutoTile v2\n+ VDMEM C≥4\n(6/6 XSim)"]
xa = np.arange(3)
ax1.bar(xa[0], 133.584, width=0.52, color="#2b6cb0", label="Conv1D HW")
ax1.bar(xa[0], 65.898,  width=0.52, bottom=133.584, color="#d69e2e", label="MaxPool / PreAct / Add")
ax1.bar(xa[0], 60.704,  width=0.52, bottom=133.584+65.898, color="#2f855a", label="Dense (Xcfu dot4)")
ax1.bar(xa[1], 26.364,  width=0.52, color="#2b6cb0")
ax1.bar(xa[1], 57.356,  width=0.52, bottom=26.364, color="#d69e2e")
ax1.bar(xa[1], 43.833,  width=0.52, bottom=26.364+57.356, color="#2f855a")
ax1.bar(xa[2], 26.349,  width=0.52, color="#2b6cb0")
ax1.bar(xa[2], 1.986,   width=0.52, bottom=26.349, color="#d69e2e")
ax1.bar(xa[2], 43.833,  width=0.52, bottom=26.349+1.986, color="#2f855a")
ax1.text(0, 265, "260,2k cyc\n(2,60 ms)", ha="center", va="bottom", fontsize=8.5, fontweight="bold")
ax1.text(1, 132, "127,6k cyc\n(1,28 ms)", ha="center", va="bottom", fontsize=8.5, fontweight="bold")
ax1.text(2, 77,  "72,2k cyc\n(0,72 ms)\n3,61× vs MMIO", ha="center", va="bottom", fontsize=8.5, fontweight="bold", color="#1a365d")
ax1.axhline(173.0, color="#718096", linestyle="--", linewidth=1.0, label="Proy. antigua (~173k)")
ax1.set_xticks(xa)
ax1.set_xticklabels(cats_a, fontsize=8.5)
ax1.set_ylabel("Ciclos (×10³ @ 100 MHz)")
ax1.set_title("A. HAR-1D-CNN: 6/6 muestras bit-exactas")
ax1.set_ylim(0, 325)
ax1.grid(axis="y", linestyle="--", alpha=0.35)
ax1.legend(loc="upper right", fontsize=7.6)

# Panel B: CNN4 E2E breakdown (SW fallback vs Full HW VDMEM C>=4)
cats_b = ["AutoTile v2\n(SW fallback C≥4)\n(muestra 0)", "Proyección\nantigua", "AutoTile v2\n+ VDMEM C≥4\n(3/3 XSim)"]
xb = np.arange(3)
ax2.bar(xb[0], 199.697,  width=0.52, color="#2b6cb0")
ax2.bar(xb[0], 2050.130, width=0.52, bottom=199.697, color="#c53030", label="PreAct/Pool SW fallback")
ax2.bar(xb[0], 15.063,   width=0.52, bottom=199.697+2050.130, color="#2f855a")
ax2.bar(xb[1], 443.0,    width=0.52, color="#a0aec0", hatch="//", edgecolor="#4a5568", label="Proy. analítica previa")
ax2.bar(xb[2], 199.764,  width=0.52, color="#2b6cb0")
ax2.bar(xb[2], 76.607,   width=0.52, bottom=199.764, color="#d69e2e")
ax2.bar(xb[2], 15.063,   width=0.52, bottom=199.764+76.607, color="#2f855a")
ax2.text(0, 2320, "2.266,4k cyc\n(22,66 ms)", ha="center", va="bottom", fontsize=8.5, fontweight="bold", color="#9b2c2c")
ax2.text(1, 490,  "~443k cyc\n(4,43 ms)", ha="center", va="bottom", fontsize=8.5, color="#4a5568")
ax2.text(2, 340,  "292,5k cyc\n(2,92 ms)\n7,75× vs fallback", ha="center", va="bottom", fontsize=8.5, fontweight="bold", color="#1a365d")
ax2.set_xticks(xb)
ax2.set_xticklabels(cats_b, fontsize=8.5)
ax2.set_ylabel("Ciclos (×10³ @ 100 MHz)")
ax2.set_title("B. CNN4 ECG real: 3/3 muestras bit-exactas")
ax2.set_ylim(0, 2750)
ax2.grid(axis="y", linestyle="--", alpha=0.35)
ax2.legend(loc="upper right", fontsize=7.6)

fig.suptitle("AutoTile Multicanal + PRELOAD_FAST v2 + VDMEM C=1..16 — Resultados XSim @ 100 MHz", fontsize=11.5, fontweight="bold")
plt.tight_layout()
out_png = RES / "multichannel_autotile_speedup.png"
fig.savefig(out_png, dpi=180)
print("Saved", csv_path, "and", out_png)
