"""Plot measured latency and Conv1D output writes from validated runs."""
import csv
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np

HERE = Path(__file__).resolve().parent
with (HERE / "results/consolidated/comparison.csv").open(encoding="utf-8") as stream:
    rows = list(csv.DictReader(stream))

targets = ["cnn1_reg", "cnn4_at", "har_at"]
names = ["CNN1", "CNN4", "HAR"]
variants = ["A", "B", "C", "D"]
labels = ["A · 32×2", "B · 32×2 agrupado", "C · 16×4", "D · adaptativo"]
colors = ["#536878", "#ce943c", "#287c80", "#d1683c"]
data = {(row["variant"], row["network"]): row for row in rows}
fig, axes = plt.subplots(1, 2, figsize=(12.2, 4.5), layout="constrained")
positions = np.arange(len(targets))
for index, (variant, label, color) in enumerate(zip(variants, labels, colors)):
    cycles = [float(data[variant, target]["cycles"]) for target in targets]
    baseline = [float(data["A", target]["cycles"]) for target in targets]
    ratio = np.array(cycles) / baseline
    writes = [float(data[variant, target]["conv_output_writes"]) for target in targets]
    offset = positions + (index - 1.5) * 0.205
    bars = axes[0].bar(offset, ratio, 0.185, label=label, color=color)
    axes[0].bar_label(bars, labels=[f"{value:.3f}" for value in ratio], fontsize=7, padding=2)
    axes[1].bar(offset, writes, 0.185, label=label, color=color)

axes[0].set_ylabel("Inference cycles / baseline cycles")
axes[0].set_ylim(0, 1.42)
axes[0].axhline(1, color="#666666", linewidth=0.7, linestyle="--")
axes[1].set_ylabel("Conv1D output writes / inference")
for axis in axes:
    axis.set_xticks(positions, names)
    axis.grid(axis="y", alpha=0.15)
    axis.set_axisbelow(True)
axes[0].legend(fontsize=8, loc="lower left")
fig.suptitle("XLR8ML · measured RTL simulation at 100 MHz")
fig.savefig(HERE / "results/comparison.png", dpi=180)
plt.close(fig)
