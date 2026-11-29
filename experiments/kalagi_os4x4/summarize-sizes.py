#!/usr/bin/env python3
"""Validate the RTL size sweep and model VWW traffic at the CPU-to-AXI boundary."""

import argparse
from collections import defaultdict
import csv
from pathlib import Path
import re


PART = "xc7a100tcsg324-1"
SHAPES = ((4, 4), (4, 8), (8, 4), (8, 8))
# GEMM dimensions of the extracted pointwise VWW layer.
PIXELS, CHANNELS, K = 48 * 48, 16, 8
CLOCK_MHZ = 100
CASES = {
    "identity_signed", "all_minus128", "mixed_extremes", "zero_after_nonzero",
    *(f"pseudorandom_{index}" for index in range(1, 9)),
}
DEFAULT_ECHO = Path(__file__).resolve().parents[1] / (
    "soc_echo_common/results/neorv32-cpu-xsim/summary.csv"
)


def read_measurements(log):
    text = log.read_text(encoding="utf-8-sig", errors="replace")
    if not re.search(r"^TILE_SWEEP_PASS\s*$", text, re.M):
        raise ValueError(f"Missing XSim completion marker: {log}")
    records = defaultdict(dict)
    for line in re.findall(r"^TILE_SIZE,([^\r\n]+)", text, re.M):
        m, n, k, name, cycles, macs, outputs, mismatches = line.split(",")
        m, n, k = int(m), int(n), int(k)
        key = (m, n, k)
        if (name in records[key] or int(cycles) != k + m + n - 1 or int(macs) != m * n * k
                or int(outputs) != m * n or int(mismatches) != 0):
            raise ValueError(f"Invalid testbench record: {line}")
        records[key][name] = int(cycles)
    expected = {(4, 4, 4), *((m, n, K) for m, n in SHAPES)}
    if records.keys() != expected or any(results.keys() != CASES for results in records.values()):
        raise ValueError(f"Unexpected parameter sweep results: {log}")
    return records


def utilization(path):
    report = path.read_text(encoding="utf-8-sig")
    if PART.split("-")[0] not in report:
        raise ValueError(f"Unexpected synthesis target: {path}")
    values = {}
    for column, label in (("lut", "Slice LUTs"), ("ff", "Slice Registers"),
                          ("dsp", "DSPs"), ("bram36", "Block RAM Tile")):
        match = re.search(rf"^\|\s*{label}\*?\s*\|\s*(\d+(?:\.\d+)?)", report, re.M)
        if not match:
            raise ValueError(f"Missing utilization field {label}: {path}")
        values[column] = match[1]
    return values


def echo_cycles_per_byte(path):
    with path.open(encoding="utf-8", newline="") as stream:
        row, = [record for record in csv.DictReader(stream)
                if record["platform"] == "neorv32" and record["bytes_per_direction"] == "1024"]
    if int(row["roundtrip_ns_median"]) != int(row["roundtrip_cycles_median"]) * 10:
        raise ValueError("The echo reference must use a 100 MHz CPU.")
    return (int(row["write_cycles_median"]) / 1024, int(row["read_cycles_median"]) / 1024)


def model(m, n, cycles, write_cpb, read_cpb):
    # For this layer all four shapes exactly divide the spatial and channel dimensions.
    if PIXELS % m or CHANNELS % n:
        raise ValueError("The VWW traffic model assumes full tiles.")
    spatial_groups = PIXELS // m
    tiles = spatial_groups * (CHANNELS // n)
    activation_bytes = PIXELS * K           # Load A once per spatial group, as in VWW.
    weight_bytes = spatial_groups * CHANNELS * K  # Reload B for each spatial group.
    result_bytes = PIXELS * CHANNELS * 4   # Read back the raw signed INT32 accumulators.
    write_bytes = activation_bytes + weight_bytes + 4 * tiles
    read_bytes = result_bytes + 4 * tiles  # One poll per tile is an explicit model assumption.
    total_bytes = write_bytes + read_bytes
    macs = PIXELS * CHANNELS * K
    compute_cycles = tiles * cycles
    transport_proxy = write_bytes * write_cpb + read_bytes * read_cpb
    return {
        "vww_tiles": tiles, "vww_compute_cycles": compute_cycles, "vww_macs": macs,
        "one_pixel_compute_cycles": (CHANNELS // n) * cycles,
        "vww_activation_bytes": activation_bytes, "vww_weight_bytes": weight_bytes,
        "vww_accumulator_bytes": result_bytes, "vww_control_bytes": 8 * tiles,
        "vww_total_axi_bytes": total_bytes, "vww_macs_per_axi_byte": f"{macs / total_bytes:.6f}",
        "vww_io_scenario_gops": f"{2 * macs * CLOCK_MHZ / (1000 * transport_proxy):.6f}",
    }


def main(directory, echo):
    records = read_measurements(directory / "xsim.log")
    write_cpb, read_cpb = echo_cycles_per_byte(echo)
    rows = []
    for m, n in SHAPES:
        results = records[m, n, K]
        cycles = results["identity_signed"]
        rows.append({
            "rows": m, "columns": n, "k": K, "tested_tiles": len(results),
            "checked_outputs": len(results) * m * n, "cycles_per_tile": cycles,
            "compute_gops_at_100mhz": f"{2 * m * n * K * CLOCK_MHZ / (1000 * cycles):.6f}",
            **utilization(directory / f"utilization-{m}x{n}.rpt"),
            **model(m, n, cycles, write_cpb, read_cpb),
        })

    with (directory / "summary.csv").open("w", encoding="utf-8", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=rows[0].keys())
        writer.writeheader()
        writer.writerows(rows)

    count = sum(len(cases) * m * n for (m, n, _), cases in records.items())
    print(f"{count} exact INT32 results across {sum(map(len, records.values()))} XSim cases.")
    for row in rows:
        print(f"{row['rows']}x{row['columns']} K={K}: {row['cycles_per_tile']} cycles, "
              f"{row['dsp']} DSPs, {row['compute_gops_at_100mhz']} GOPS at 100 MHz.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("directory", type=Path)
    parser.add_argument("--echo", type=Path, default=DEFAULT_ECHO)
    args = parser.parse_args()
    main(args.directory, args.echo)
