"""Consolida resultados de afib_zscore_opt (Z0 vs Z1_sw_opt vs Z2_xcfu) y genera CSV + grafica."""
from __future__ import annotations
import csv
from pathlib import Path
import matplotlib.pyplot as plt
import numpy as np

HERE = Path(__file__).resolve().parent
RES = HERE / "results"
RES.mkdir(parents=True, exist_ok=True)

# Datos medidos en XSim @ 100 MHz y P&R xc7a100tcsg324-1 (Vivado 2024.2)
ROWS = [
    {"variant": "Z0_baseline", "sample": "Normal_pac217", "aligned": 1, "z_cyc": 312553, "inf_cyc": 103688, "tot_cyc": 416241, "z_err": 0, "l_err": 0, "lut": 11478, "ff": 8988, "dsp": 84, "bram": 26.5, "wns_ns": 0.109, "whs_ns": 0.088},
    {"variant": "Z0_baseline", "sample": "AFib_pac457",   "aligned": 0, "z_cyc": 305554, "inf_cyc": 103688, "tot_cyc": 409242, "z_err": 0, "l_err": 0, "lut": 11478, "ff": 8988, "dsp": 84, "bram": 26.5, "wns_ns": 0.109, "whs_ns": 0.088},
    {"variant": "Z0_baseline", "sample": "Ruido_pac204",  "aligned": 1, "z_cyc": 305118, "inf_cyc": 103682, "tot_cyc": 408800, "z_err": 0, "l_err": 0, "lut": 11478, "ff": 8988, "dsp": 84, "bram": 26.5, "wns_ns": 0.109, "whs_ns": 0.088},
    {"variant": "Z1_sw_opt",   "sample": "Normal_pac217", "aligned": 1, "z_cyc": 236169, "inf_cyc": 103688, "tot_cyc": 339857, "z_err": 0, "l_err": 0, "lut": 11478, "ff": 8988, "dsp": 84, "bram": 26.5, "wns_ns": 0.109, "whs_ns": 0.088},
    {"variant": "Z1_sw_opt",   "sample": "AFib_pac457",   "aligned": 0, "z_cyc": 227477, "inf_cyc": 103688, "tot_cyc": 331165, "z_err": 0, "l_err": 0, "lut": 11478, "ff": 8988, "dsp": 84, "bram": 26.5, "wns_ns": 0.109, "whs_ns": 0.088},
    {"variant": "Z1_sw_opt",   "sample": "Ruido_pac204",  "aligned": 1, "z_cyc": 226935, "inf_cyc": 103682, "tot_cyc": 330617, "z_err": 0, "l_err": 0, "lut": 11478, "ff": 8988, "dsp": 84, "bram": 26.5, "wns_ns": 0.109, "whs_ns": 0.088},
    {"variant": "Z2_xcfu",     "sample": "Normal_pac217", "aligned": 1, "z_cyc": 68458,  "inf_cyc": 103688, "tot_cyc": 172146, "z_err": 0, "l_err": 0, "lut": 11781, "ff": 9199, "dsp": 88, "bram": 26.5, "wns_ns": 0.052, "whs_ns": 0.068},
    {"variant": "Z2_xcfu",     "sample": "AFib_pac457",   "aligned": 0, "z_cyc": 100995, "inf_cyc": 103688, "tot_cyc": 204683, "z_err": 0, "l_err": 0, "lut": 11781, "ff": 9199, "dsp": 88, "bram": 26.5, "wns_ns": 0.052, "whs_ns": 0.068},
    {"variant": "Z2_xcfu",     "sample": "Ruido_pac204",  "aligned": 1, "z_cyc": 68439,  "inf_cyc": 103682, "tot_cyc": 172121, "z_err": 0, "l_err": 0, "lut": 11781, "ff": 9199, "dsp": 88, "bram": 26.5, "wns_ns": 0.052, "whs_ns": 0.068},
]

csv_path = RES / "summary.csv"
with csv_path.open("w", newline="", encoding="utf-8") as f:
    w = csv.DictWriter(f, fieldnames=list(ROWS[0].keys()))
    w.writeheader()
    w.writerows(ROWS)

labels = ["Z0 baseline\n(int64 SW)", "Z1 sw_opt\n(int32 SW, +0 LUT)", "Z2 Xcfu\n(alineado, +303 LUT)", "Z2 Xcfu\n(no alineado*)"]
z_ms   = [307.742/100, 230.194/100, 68.449/100, 100.995/100]
inf_ms = [103.686/100, 103.686/100, 103.685/100, 103.688/100]

fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(11.2, 4.4), gridspec_kw={"width_ratios": [1.45, 1.0]})
x = np.arange(len(labels))
b1 = ax1.bar(x, z_ms, width=0.58, color="#d95f02", label="z-score Q12->INT8")
b2 = ax1.bar(x, inf_ms, width=0.58, bottom=z_ms, color="#2b6cb0", label="Inferencia CNN1 HW")
for i in range(len(labels)):
    tot = z_ms[i] + inf_ms[i]
    pct_z = 100.0 * z_ms[i] / tot
    ax1.text(x[i], tot + 0.08, f"{tot:.2f} ms\n(z={pct_z:.0f}%)", ha="center", va="bottom", fontsize=8.5, fontweight="bold")
ax1.set_xticks(x)
ax1.set_xticklabels(labels, fontsize=8.5)
ax1.set_ylabel("Latencia E2E por trama ECG (ms @ 100 MHz)")
ax1.set_title("A. Desglose E2E: z-score vs. inferencia HW")
ax1.set_ylim(0, 4.95)
ax1.grid(axis="y", linestyle="--", alpha=0.35)
ax1.legend(loc="upper right", fontsize=8.5)

# Panel B: Speedup vs Extra LUT
sp_z = [1.0, 307.742/230.194, 308.836/68.449, 305.554/100.995]
sp_e2e = [1.0, 411.428/333.880, 412.521/172.134, 409.242/204.683]
w = 0.34
ax2.bar(x - w/2, sp_z, width=w, color="#d95f02", label="Aceleración z-score")
ax2.bar(x + w/2, sp_e2e, width=w, color="#2f855a", label="Aceleración E2E total")
for i in range(len(labels)):
    ax2.text(x[i]-w/2, sp_z[i]+0.08, f"{sp_z[i]:.2f}×", ha="center", fontsize=8)
    ax2.text(x[i]+w/2, sp_e2e[i]+0.08, f"{sp_e2e[i]:.2f}×", ha="center", fontsize=8)
ax2.set_xticks(x)
ax2.set_xticklabels(["Z0", "Z1\n(+0 LUT)", "Z2 al.\n(+303 LUT)", "Z2 no-al.*\n(+303 LUT)"], fontsize=8.5)
ax2.set_ylabel("Aceleración respecto a Z0 baseline")
ax2.set_title("B. Ganancia real vs. Z0 (+4 DSP en Z2)")
ax2.set_ylim(0, 5.25)
ax2.grid(axis="y", linestyle="--", alpha=0.35)
ax2.legend(loc="upper left", fontsize=8.5)

fig.suptitle("Co-diseño del preprocesamiento z-score Q12->INT8 (NEORV32-SoC, xc7a100t @ 100 MHz)", fontsize=11.5, fontweight="bold")
plt.tight_layout()
out_png = RES / "zscore_codesign.png"
fig.savefig(out_png, dpi=180)
print("Saved", csv_path, "and", out_png)
