#!/usr/bin/env python3
"""Build the VWW reuse sweep table and cycle/intensity figure from XSim summaries."""

import argparse
import csv
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.ticker import FuncFormatter, ScalarFormatter


FIELDS = (
    "blocks", "active_pixels_per_block", "positions", "weight_reuse_blocks", "weight_refills",
    "outputs_checked", "mismatches", "fnv1a32", "sw_cycles", "axi_total_cycles",
    "refill_block_cycles", "reused_block_cycles", "weight_payload_bytes",
    "activation_payload_bytes", "activation_active_bytes", "output_payload_bytes",
    "bytes_with_control", "useful_macs", "array_macs", "array_cycles", "axi_writes",
    "axi_reads", "status_polls", "axi_write_service_cycles", "axi_read_service_cycles",
)
COLORS = ("#164e63", "#007c70", "#906014", "#8742a1", "#9f4040", "#356793")


def load_runs(inputs):
    runs = {}
    for directory in inputs:
        with (directory / "summary.csv").open(newline="", encoding="utf-8") as stream:
            row = next(csv.DictReader(stream))
        data = {field: row[field] if field == "fnv1a32" else int(row[field]) for field in FIELDS}
        key = (data["blocks"], data["active_pixels_per_block"], data["weight_reuse_blocks"])
        if key in runs or data["mismatches"]:
            raise SystemExit(f"Configuración duplicada o corrida con errores: {directory}")
        data["speedup_sw_over_axi"] = data["sw_cycles"] / data["axi_total_cycles"]
        data["macs_per_axi_byte"] = data["useful_macs"] / data["bytes_with_control"]
        data["faster_path"] = "AXI" if data["axi_total_cycles"] < data["sw_cycles"] else (
            "C" if data["sw_cycles"] < data["axi_total_cycles"] else "empate"
        )
        data["run_id"] = directory.name
        runs[key] = data
    return [runs[key] for key in sorted(runs)]


def write_csv(runs, output):
    with output.open("w", newline="", encoding="utf-8") as stream:
        writer = csv.DictWriter(stream, fieldnames=runs[0].keys())
        writer.writeheader()
        for run in runs:
            writer.writerow({
                **run,
                "speedup_sw_over_axi": f"{run['speedup_sw_over_axi']:.6f}",
                "macs_per_axi_byte": f"{run['macs_per_axi_byte']:.6f}",
            })


def draw(runs, output):
    fig, (cycles, intensity) = plt.subplots(1, 2, figsize=(11.8, 4.8), layout="constrained")
    fig.suptitle("Visual Wake Words 1×1 · Reutilización de pesos", x=0.04, ha="left",
                 fontsize=15, fontweight="bold")
    modes = sorted({run["weight_reuse_blocks"] for run in runs})
    base = sorted({(run["positions"], run["sw_cycles"]) for run in runs})
    software = cycles.scatter([n for n, _ in base], [v for _, v in base],
                              marker="x", s=46, linewidths=1.7, color="#172232", label="C", zorder=3)
    markers = [software]
    for i, mode in enumerate(modes):
        group = [run for run in runs if run["weight_reuse_blocks"] == mode]
        color = COLORS[i % len(COLORS)]
        markers.append(cycles.scatter(
            [run["positions"] for run in group], [run["axi_total_cycles"] for run in group],
            s=38, color=color, edgecolor="white", linewidth=0.45, label=f"AXI · R={mode}", zorder=4,
        ))
        intensity.scatter([run["macs_per_axi_byte"] for run in group],
                          [run["speedup_sw_over_axi"] for run in group],
                          s=40, color=color, edgecolor="white", linewidth=0.45, zorder=4)
    cycles.set_xscale("log", base=2)
    cycles.set_yscale("log")
    cycles.set_xticks([n for n in (1, 2, 4, 8, 16, 32, 64, 128)
                       if min(run["positions"] for run in runs) <= n <= max(run["positions"] for run in runs)])
    cycles.xaxis.set_major_formatter(ScalarFormatter())
    cycles.yaxis.set_major_formatter(FuncFormatter(lambda value, _: f"{value / 1000:g}"))
    cycles.set(xlabel="Píxeles activos totales", ylabel="Miles de ciclos de CPU", title="Tiempo total")
    cycles.legend(handles=markers, loc="upper left", frameon=False, fontsize=9)
    intensity.axhline(1, linewidth=1, color="#546170", linestyle="--")
    intensity.set(xlabel="MAC útiles por byte AXI transferido",
                  ylabel="Ciclos C / ciclos AXI", title="Punto de cruce")
    intensity.xaxis.set_major_formatter(FuncFormatter(lambda value, _: f"{value:g}".replace(".", ",")))
    intensity.yaxis.set_major_formatter(FuncFormatter(lambda value, _: f"{value:g}".replace(".", ",")))
    for ax in (cycles, intensity):
        ax.spines[["top", "right"]].set_visible(False)
        ax.grid(axis="y", color="#dbe1e7", linewidth=0.7)
        ax.set_axisbelow(True)
    fig.savefig(output, dpi=175, facecolor="white")
    plt.close(fig)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    parser.add_argument("runs", type=Path, nargs="+")
    args = parser.parse_args()
    runs = load_runs(args.runs)
    args.output.mkdir(parents=True, exist_ok=True)
    write_csv(runs, args.output / "sweep.csv")
    draw(runs, args.output / "cycles-and-intensity.png")


if __name__ == "__main__":
    main()
