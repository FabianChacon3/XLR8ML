"""Check the XSim/NEORV32 transport results and export measurements."""

import argparse
import csv
from pathlib import Path
import re
from statistics import median


REPEATS = 2
FIELDS = ("bytes", "repeat", "ddr2", "dma", "write_cycles", "read_cycles",
          "empty_cycles", "write_polls", "read_polls", "write_wait", "read_wait", "mismatches")


def measure(directory, full_sweep):
    sizes = (4, 64, 256, 1024, 4096, 8192) if full_sweep else (4, 64, 256)
    log = (directory / "simulation.log").read_text(encoding="utf-8-sig", errors="replace")
    if (log.count("DDR2_TRANSPORT_PASS") != 1 or log.count("END_DDR2_TRANSPORT") != 1
            or re.search(r"DDR2_ERROR|NEORV32-RTE|PANIC|\b(?:Error|ERROR|Fatal|FATAL):", log)):
        raise SystemExit("Incomplete or failed DDR2 simulation. See simulation.log.")

    clocks = re.findall(r"^DDR2_UI_PERIOD_PS,(\d+)\s*$", log, re.M)
    calibrations = re.findall(r"^DDR2_MIG_CALIBRATED,(\d+)\s*$", log, re.M)
    if len(calibrations) != 1 or int(calibrations[0]) == 0 or len(clocks) != 1:
        raise SystemExit("Expected one MIG calibration and UI clock measurement.")
    period_ps = int(clocks[0])
    if not 12_200 <= period_ps <= 12_400:
        raise SystemExit(f"Unexpected UI clock: {period_ps} ps, expected about 12308 ps.")

    records = [tuple(map(int, match.split(","))) for match in
               re.findall(r"^DDR2_RESULT,([0-9,]+)\s*$", log, re.M)]
    expected = [(size, repeat, memory, dma)
                for repeat in range(REPEATS) for size in sizes for memory in (0, 1)
                for dma in (repeat, 1 - repeat)]
    if any(len(row) != len(FIELDS) for row in records) or [r[:4] for r in records] != expected:
        raise SystemExit("Unexpected set or order of DDR2 transport cases.")

    counts = re.findall(r"^DDR2_AXI_COUNTS,([0-9,]+)\s*$", log, re.M)
    words = 2 * REPEATS * sum(sizes) // 4
    if counts != [",".join([str(words)] * 5)]:
        raise SystemExit(f"Wrong DDR2 AXI counts {counts}. Expected {words} on each channel.")

    cases = {}
    with (directory / "raw.csv").open("w", encoding="utf-8", newline="") as stream:
        writer = csv.writer(stream)
        writer.writerow(("bytes_per_direction", "repeat", "memory", "method", *FIELDS[4:]))
        for size, repeat, ddr2, dma, write, read, empty, wp, rp, ww, rw, errors in records:
            valid_wait = (0 < ww <= write and 0 < rw <= read and min(wp, rp) > 0
                          if dma else wp == rp == ww == rw == 0)
            if errors or not valid_wait or not 0 < empty < min(write, read):
                raise SystemExit(f"Invalid cycles or parity: {size=} {repeat=} {ddr2=} {dma=}")
            memory = "ddr2" if ddr2 else "bram"
            method = "dma" if dma else "cpu"
            writer.writerow((size, repeat, memory, method, write, read, empty, wp, rp, ww, rw, errors))
            cases.setdefault((size, memory, method), []).append((write, read, write + read, ww, rw))

    with (directory / "summary.csv").open("w", encoding="utf-8", newline="") as stream:
        writer = csv.writer(stream)
        writer.writerow(("bytes_per_direction", "memory", "method", "repeats", "ui_period_ps",
                         "write_cycles_median", "read_cycles_median", "roundtrip_cycles_median",
                         "write_wait_cycles_median", "read_wait_cycles_median", "write_MBps", "read_MBps"))
        for (size, memory, method), runs in cases.items():
            write, read, total, write_wait, read_wait = map(median, zip(*runs))
            writer.writerow((size, memory, method, len(runs), period_ps, write, read, total,
                             write_wait, read_wait, round(size * 1e6 / (write * period_ps), 3),
                             round(size * 1e6 / (read * period_ps), 3)))
    print(f"{len(records)} exact round trips, {words} DDR2 words per direction, ui_clk {period_ps} ps.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("directory", type=Path)
    parser.add_argument("--full-sweep", action="store_true")
    args = parser.parse_args()
    measure(args.directory, args.full_sweep)
