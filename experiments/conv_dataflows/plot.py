"""Plot isolated cycles, local traffic estimates, and the measured AXI phases."""
import argparse
import csv
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt


def read_rows(path):
    with path.open(encoding="utf-8", newline="") as stream:
        return list(csv.DictReader(stream))


def main(isolated, axi, destination):
    modes = ["os", "ws", "rs"]
    rows = {r["flow"]: r for r in read_rows(isolated)
            if (r["lanes"], r["output_channels"], r["input_channels"], r["filter"]) == ("8", "4", "8", "3")}
    bus = {r["flow"]: r for r in read_rows(axi)}
    labels = [mode.upper() for mode in modes]
    colors = ["#246978", "#bd7145", "#7964b5"]
    fig, axes = plt.subplots(1, 3, figsize=(12, 3.5), layout="constrained")

    for axis, key, title, ylabel in (
        (axes[0], "measured_cycles", "Datapath", "Ciclos por franja"),
        (axes[1], "activation_reads_from_tile_bytes", "Lecturas de activación (modelo)", "Bytes por franja"),
    ):
        values = [int(rows[mode][key]) for mode in modes]
        bars = axis.bar(labels, values, color=colors, width=0.6)
        axis.bar_label(bars, padding=3, fontsize=9)
        axis.set_ylim(0, 1.18 * max(values))
        axis.set(title=title, ylabel=ylabel)

    bottom = [0.0] * len(modes)
    for key, label, color in (
        ("load_cycles", "Empaquetar y cargar", "#246978"),
        ("start_wait_cycles", "Arranque y sondeo", "#bd7145"),
        ("read_output_cycles", "Leer y guardar", "#7964b5"),
    ):
        values = [int(bus[mode][key]) / int(bus[mode]["cases"]) for mode in modes]
        axes[2].bar(labels, values, bottom=bottom, color=color, label=label, width=0.6)
        bottom = [lower + value for lower, value in zip(bottom, values)]
    axes[2].set(title="NEORV32 por AXI", ylabel="Ciclos medios por franja", ylim=(0, max(bottom)*1.15))
    axes[2].legend(loc="upper center", bbox_to_anchor=(0.5, -0.12), ncols=1, frameon=False, fontsize=8)
    for axis in axes:
        axis.spines[["top", "right"]].set_visible(False)
        axis.spines[["left", "bottom"]].set_color("#a8adb8")
        axis.grid(axis="y", color="#e7eaf1", linewidth=0.6)
        axis.set_axisbelow(True)
    fig.suptitle("Convolución 3×3 en franja 8×4 · NEORV32 a 100 MHz simulados")
    fig.savefig(destination, dpi=180)
    plt.close(fig)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("isolated", type=Path)
    parser.add_argument("axi", type=Path)
    parser.add_argument("destination", type=Path)
    args = parser.parse_args()
    main(args.isolated, args.axi, args.destination)
