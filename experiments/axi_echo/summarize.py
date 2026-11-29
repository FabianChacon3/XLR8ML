#!/usr/bin/env python3
"""Validate the AXI echo experiment and write its per-run and summary CSVs."""

import csv
from pathlib import Path
import re
from statistics import median
import sys


SIZES = (4, 16, 32, 64, 256, 1024)
REPETITIONS = 7
CLOCK_HZ = 100_000_000


def write_csv(path: Path, header: tuple[str, ...], rows: list[tuple]) -> None:
    with path.open("w", encoding="utf-8", newline="") as stream:
        writer = csv.writer(stream)
        writer.writerow(header)
        writer.writerows(rows)


def main(result: Path) -> None:
    log = (result / "ghdl.log").read_text(encoding="utf-8", errors="replace")
    if len(re.findall(r"^END_AXI_ECHO\s*$", log, re.M)) != 1 or "ERROR," in log or "NEORV32-RTE-PANIC" in log:
        raise SystemExit("El firmware no completó el ensayo de eco.")
    data = [
        tuple(map(int, line.split(",")[1:]))
        for line in log.splitlines()
        if line.startswith("RESULT,")
    ]
    expected = [(size, rep) for size in SIZES for rep in range(REPETITIONS)]
    if [row[:2] for row in data] != expected:
        raise SystemExit("Faltan filas o hay tamaños o repeticiones duplicados.")
    if any(mismatches or min(write, read) <= empty or empty == 0
           for _, _, write, read, empty, mismatches in data):
        raise SystemExit("La validación de datos o ciclos falló. Revisar ghdl.log.")

    counts = re.findall(r"AXI_COUNTS,\s*(\d+),\s*(\d+)", log)
    expected_words = sum(SIZES) // 4 * REPETITIONS
    if counts != [(str(expected_words), str(expected_words))]:
        raise SystemExit(f"Conteo AXI inesperado: {counts}; se requerían {expected_words} por sentido.")

    write_csv(
        result / "raw.csv",
        ("bytes_per_direction", "repeat", "write_cycles", "read_cycles", "empty_cycles", "mismatches"),
        data,
    )
    summary = []
    for size in SIZES:
        _, _, writes, reads, empty, _ = zip(*(row for row in data if row[0] == size))
        median_write = median(writes)
        median_read = median(reads)
        summary.append(
            (size, REPETITIONS, CLOCK_HZ, median_write, min(writes), max(writes),
             median_read, min(reads), max(reads), median(empty),
             f"{median_write / (size // 4):.3f}", f"{median_read / (size // 4):.3f}")
        )
    write_csv(
        result / "summary.csv",
        ("bytes_per_direction", "repetitions", "clock_hz", "median_write_cycles", "min_write_cycles",
         "max_write_cycles", "median_read_cycles", "min_read_cycles", "max_read_cycles",
         "median_empty_cycles", "write_cycles_per_word", "read_cycles_per_word"),
        summary,
    )
    print(f"Verificadas {len(data)} corridas y {expected_words} transferencias AXI por sentido.")
    print((result / "summary.csv").read_text(encoding="utf-8"), end="")


if __name__ == "__main__":
    main(Path(sys.argv[1]))
