"""Validate the simulated AXI echo round trips and record raw mcycle totals."""

import csv
from pathlib import Path
import re
import sys


directory = Path(sys.argv[1])
log = (directory / "simulation.log").read_text(encoding="utf-8-sig", errors="replace")
if ("END_AXI_DMA_PROBE" not in log or "DMA_PROBE_ERROR" in log
        or "NEORV32-RTE" in log or "PANIC" in log
        or re.search(r"^\s*Error: \[NEORV32\]", log, re.M)):
    raise SystemExit("Incomplete or failed run. Check simulation.log.")

sizes = (4, 32, 64, 256, 1024)
expected = [(size, mode) for size in sizes for mode in (0, 1)]
matches = re.findall(r"\bDMA_PROBE_RESULT,([0-9,]+)\s*$", log, re.M)
records = [tuple(map(int, match.split(","))) for match in matches]
if any(len(row) != 8 for row in records) or [row[:2] for row in records] != expected:
    raise SystemExit("Unexpected set of echo cases.")

counts = re.findall(r"\bAXI_COUNTS,\s*(\d+)\s*,\s*(\d+)\s*$", log, re.M)
per_direction = 2 * sum(sizes) // 4
if counts != [(str(per_direction), str(per_direction))]:
    raise SystemExit(f"Wrong AXI transaction counts: {counts}; expected {per_direction} per direction.")

rows = []
for size, mode, write, read, empty, write_polls, read_polls, errors in records:
    valid_polls = min(write_polls, read_polls) >= 1 if mode else write_polls == read_polls == 0
    if errors or not 0 < empty < min(write, read) or not valid_polls:
        raise SystemExit(f"Invalid result: {(size, mode, write, read, empty, write_polls, read_polls, errors)}")
    rows.append((size, "dma" if mode else "cpu", write, read, write + read,
                 empty, write_polls, read_polls, errors))

with (directory / "summary.csv").open("w", encoding="utf-8", newline="") as stream:
    writer = csv.writer(stream)
    writer.writerow(("bytes_per_direction", "method", "write_cycles", "read_cycles", "total_cycles",
                     "empty_cycles", "write_status_polls", "read_status_polls", "mismatches"))
    writer.writerows(rows)
print(f"{len(rows)} exact round trips; {per_direction} AXI writes and reads.")
