#!/usr/bin/env python3
"""Compare end-to-end latencies in the released Sabatini et al. timing grid."""

import argparse
import csv
from collections import defaultdict
from pathlib import Path
from statistics import median


def analyze(source: Path) -> list[dict[str, int | float]]:
    samples = defaultdict(list)
    with source.open(encoding="utf-8", newline="") as stream:
        for row in csv.DictReader(stream):
            target = row["tag"]
            if target not in ("CPU1", "CPU4b", "P1", "P4"):
                continue
            if int(row["mismatches"]) != 0:
                raise ValueError(f"Salida incorrecta en una corrida de {target}")
            key = int(row["n"]), int(row["k"]), target, int(row["campaign"])
            samples[key].append(int(row["t_e2e_ns"]))

    medians = defaultdict(dict)
    for (n, k, target, campaign), repetitions in samples.items():
        medians[n, k].setdefault(target, {})[campaign] = median(repetitions)

    comparisons = []
    for (n, k), timing in sorted(medians.items()):
        cpu1 = min(timing["CPU1"].values())
        cpu4 = min(timing["CPU4b"].values())
        p1 = min(timing["P1"].values())
        p4 = min(timing["P4"].values())
        comparisons.append(
            {
                "n": n,
                "k": k,
                "cpu1_ns": cpu1,
                "cpu4_best_bound_ns": cpu4,
                "p1_ns": p1,
                "p4_ns": p4,
                "p1_over_cpu1": p1 / cpu1,
                "p4_over_cpu1": p4 / cpu1,
                "p1_over_cpu4_best_bound": p1 / cpu4,
                "p4_over_cpu4_best_bound": p4 / cpu4,
            }
        )
    return comparisons


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("grid", type=Path)
    parser.add_argument("output", type=Path)
    options = parser.parse_args()
    comparisons = analyze(options.grid)
    if not comparisons:
        raise SystemExit("La malla no tiene tiempos de las cuatro variantes.")

    with options.output.open("w", encoding="utf-8", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=comparisons[0])
        writer.writeheader()
        writer.writerows(comparisons)

    for ratio in (
        "p1_over_cpu1",
        "p4_over_cpu1",
        "p1_over_cpu4_best_bound",
        "p4_over_cpu4_best_bound",
    ):
        values = [row[ratio] for row in comparisons]
        wins = sum(value < 1 for value in values)
        print(f"{ratio},{wins},{len(values)},{min(values):.6f},{max(values):.6f}")


if __name__ == "__main__":
    main()
