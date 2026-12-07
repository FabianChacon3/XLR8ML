"""Generate cycles-vs-size crossover plot for residual_add and preact_relu."""
import argparse
import csv
from pathlib import Path
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt


def load_rows(csv_path: Path):
    with csv_path.open(encoding="utf-8") as fh:
        rows = list(csv.DictReader(fh))
    for r in rows:
        for k in ("length", "channels", "bytes", "cpu_cycles", "mmio_cycles",
                  "dmem_cycles", "dmem_core_cycles", "mmio_reads", "mmio_writes",
                  "dmem_reads", "dmem_writes"):
            r[k] = int(r[k])
    return rows


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("sweep_csv", type=Path)
    parser.add_argument("output_png", type=Path)
    args = parser.parse_args()

    rows = load_rows(args.sweep_csv)
    res_ch12 = sorted([r for r in rows if r["operation"] == "residual_add" and r["channels"] in (1, 2)],
                      key=lambda r: (r["bytes"], r["channels"]))
    # Deduplicate same byte size (2 B and 4 B have both ch=1 and ch=2 with identical cycles)
    res_main = []
    seen = set()
    for r in res_ch12:
        if r["bytes"] not in seen:
            res_main.append(r)
            seen.add(r["bytes"])
    res_ch16 = sorted([r for r in rows if r["operation"] == "residual_add" and r["channels"] == 16],
                      key=lambda r: r["bytes"])
    pa_ch2 = sorted([r for r in rows if r["operation"] == "preact_relu" and r["channels"] == 2],
                    key=lambda r: r["bytes"])
    pa_ch1 = sorted([r for r in rows if r["operation"] == "preact_relu" and r["channels"] == 1],
                    key=lambda r: r["bytes"])

    fig, axes = plt.subplots(1, 2, figsize=(12.2, 5.0), sharey=True)

    # Panel 1: residual_add
    ax = axes[0]
    xb = [r["bytes"] for r in res_main]
    ax.plot(xb, [r["cpu_cycles"] for r in res_main], "o-", color="#d62728", lw=2.0, ms=4.5, label="CPU (NEORV32 C)")
    ax.plot(xb, [r["mmio_cycles"] for r in res_main], "s-", color="#ff7f0e", lw=2.0, ms=4.5, label="+Vec MMIO (bus)")
    ax.plot(xb, [r["dmem_cycles"] for r in res_main], "^-", color="#1f77b4", lw=2.2, ms=5.0, label="+Vec DMEM (puerto compartido)")
    ax.scatter([r["bytes"] for r in res_ch16], [r["dmem_cycles"] for r in res_ch16],
               marker="D", s=45, facecolors="none", edgecolors="#0b3d91", lw=1.4, zorder=5,
               label="CNN4 ch=16 (+Vec DMEM)")
    ax.axvline(6, color="#1f77b4", ls="--", lw=1.1, alpha=0.8)
    ax.text(6.8, 52, "DMEM gana desde 6 B\n(y en cola de 3 B)", fontsize=8.3, color="#1f77b4",
            va="bottom", bbox=dict(boxstyle="round,pad=0.2", fc="white", ec="none", alpha=0.85))
    ax.axvline(1040, color="#555555", ls=":", lw=1.0, alpha=0.7)
    ax.text(970, 2.3e5, "CNN4\n(65x16)", fontsize=8, color="#444444", ha="right", va="top")
    ax.axvline(2050, color="#222222", ls=":", lw=1.0, alpha=0.7)
    ax.text(1850, 7.2e3, "CNN1\n(1025x2)", fontsize=8, color="#222222", ha="right", va="top")
    ax.set_xscale("log")
    ax.set_yscale("log")
    ax.set_ylim(45, 3.8e5)
    ax.set_title("Suma residual (residual_add)")
    ax.set_xlabel("Tamaño del tensor (bytes)")
    ax.set_ylabel("Ciclos totales (incluye arranque y espera, @ 100 MHz)")
    ax.grid(True, which="both", ls=":", alpha=0.4)
    ax.legend(loc="upper left", fontsize=8.2, frameon=True)

    # Panel 2: preact_relu
    ax = axes[1]
    x2 = [r["bytes"] for r in pa_ch2]
    x1 = [r["bytes"] for r in pa_ch1]
    ax.plot(x2, [r["cpu_cycles"] for r in pa_ch2], "o-", color="#d62728", lw=2.0, ms=4.5, label="CPU ch=2 (CNN1)")
    ax.plot(x2, [r["mmio_cycles"] for r in pa_ch2], "s-", color="#ff7f0e", lw=2.0, ms=4.5, label="+Vec MMIO ch=2")
    ax.plot(x2, [r["dmem_cycles"] for r in pa_ch2], "^-", color="#1f77b4", lw=2.2, ms=5.0, label="+Vec DMEM ch=2")
    ax.plot(x1, [r["dmem_cycles"] for r in pa_ch1], "^--", color="#2ca02c", lw=1.6, ms=4.5, label="+Vec DMEM ch=1 (gana desde 1 B)")
    ax.axvline(6, color="#1f77b4", ls="--", lw=1.1, alpha=0.8)
    ax.text(6.8, 52, "ch=2: MMIO en 2–4 B;\nDMEM desde 6 B", fontsize=8.3, color="#1f77b4",
            va="bottom", bbox=dict(boxstyle="round,pad=0.2", fc="white", ec="none", alpha=0.85))
    ax.axvline(1026, color="#555555", ls=":", lw=1.0, alpha=0.7)
    ax.text(960, 2.3e5, "CNN1 Blue\n(513x2)", fontsize=8, color="#444444", ha="right", va="top")
    ax.axvline(2050, color="#222222", ls=":", lw=1.0, alpha=0.7)
    ax.text(1850, 7.2e3, "CNN1 Blue0\n(1025x2)", fontsize=8, color="#222222", ha="right", va="top")
    ax.set_xscale("log")
    ax.set_yscale("log")
    ax.set_title("Preactivación + ReLU (preact_relu)")
    ax.set_xlabel("Tamaño del tensor (bytes)")
    ax.grid(True, which="both", ls=":", alpha=0.4)
    ax.legend(loc="upper left", fontsize=8.2, frameon=True)

    fig.suptitle("Punto de cruce en XSim 2024.2 @ 100 MHz: CPU vs +Vec MMIO vs +Vec DMEM (paridad = 0)", fontsize=11.5)
    fig.tight_layout()
    args.output_png.parent.mkdir(parents=True, exist_ok=True)
    fig.savefig(args.output_png, dpi=180)
    print(f"Saved {args.output_png}")


if __name__ == "__main__":
    main()
