#!/usr/bin/env python3
"""Check the integrated RTL results and summarize the software/AXI comparison."""

import csv
from pathlib import Path
import re
from statistics import median
import sys


def write_csv(path: Path, names: tuple[str, ...], rows: list[tuple]) -> None:
    with path.open("w", encoding="utf-8", newline="") as stream:
        writer = csv.writer(stream)
        writer.writerow(names)
        writer.writerows(rows)


def main(directory: Path, case_count: int) -> None:
    log = (directory / "simulation.log").read_text(encoding="utf-8-sig", errors="replace")
    # The report from the VHDL harness is independent of the firmware UART.
    counts = re.findall(r"AXI_GEMM_COUNTS,\s*(\d+),\s*(\d+)", log)
    rows = [
        tuple(map(int, match.groups()))
        for match in re.finditer(
            r"^\s*RESULT,\s*(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+)\s*$",
            log,
            re.M,
        )
    ]
    if ("END_AXI_GEMM" not in log or "NEORV32-RTE-PANIC" in log or "ERROR," in log
            or [row[0] for row in rows] != list(range(case_count))):
        raise SystemExit(f"El firmware no completó los {case_count} casos válidos; revise simulation.log.")
    if any(mismatches or not (0 < empty < min(sw, hw)) or core != 11 or polls == 0
           for _, sw, hw, core, empty, polls, mismatches in rows):
        raise SystemExit("Falló la validación de salidas o ciclos; revise simulation.log.")

    writes = 9 * case_count
    reads = sum(17 + row[5] for row in rows)
    if counts != [(str(writes), str(reads))]:
        raise SystemExit(f"Conteo AXI incorrecto: {counts}, se esperaba {(writes, reads)}.")

    write_csv(
        directory / "raw.csv",
        ("case", "sw_cycles", "axi_total_cycles", "core_cycles", "empty_cycles",
         "status_polls", "mismatches"),
        rows,
    )
    software = [row[1] for row in rows]
    hardware = [row[2] for row in rows]
    sw = median(software)
    axi = median(hardware)
    summary = (
        case_count, 16 * case_count, 0, sw, min(software), max(software),
        axi, min(hardware), max(hardware), median(row[3] for row in rows),
        median(row[4] for row in rows), writes, reads, f"{sw/axi:.6f}",
    )
    write_csv(
        directory / "summary.csv",
        ("cases", "outputs_checked", "mismatches", "median_sw_cycles", "min_sw_cycles",
         "max_sw_cycles", "median_axi_total_cycles", "min_axi_total_cycles",
         "max_axi_total_cycles", "median_core_cycles", "median_empty_cycles",
         "axi_writes", "axi_reads", "speedup_sw_over_axi"),
        [summary],
    )
    print(f"{case_count} casos, {16 * case_count} salidas exactas, AXI {writes} escrituras y {reads} lecturas.")
    print(f"Medianas brutas: C {sw} ciclos, AXI {axi}, arreglo {summary[9]}, speedup {sw / axi:.3f}.")


if __name__ == "__main__":
    main(Path(sys.argv[1]), int(sys.argv[2]))
