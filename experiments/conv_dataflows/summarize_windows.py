"""Verify the paired 3x3 window-feeder experiment against C and the AXI monitor."""

import argparse
import json
from pathlib import Path
import re

from summarize import read_record, schedules, write_csv
from summarize_transport import records


FORMATS = ("compact_strip", "expanded_windows")
ACTIVATION_BYTES = (240, 576)
WEIGHT_BYTES = 288
OUTPUTS = 32
CASE_HASHES = (4090590789, 187360325, 686662402, 1236762911)


def summarize(directory, vww_reference=None):
    case_hashes = CASE_HASHES
    activation_bytes = ACTIVATION_BYTES
    weight_load_starts = [0, 2]
    weight_bytes_per_group = WEIGHT_BYTES
    channels = 8
    if vww_reference is not None:
        reference = json.loads(vww_reference.read_text(encoding="utf-8"))
        if (reference["operator_index"], reference["stride"], reference["litert_mismatches"]) != (0, 2, 0):
            raise ValueError("Expected the LiteRT-validated VWW stride-2 reference.")
        case_hashes = reference["case_hashes"]
        positions = len(reference["positions_yx"])
        if not positions or len(case_hashes) != positions * 2:
            raise ValueError("Expected two filter groups for all VWW strips.")
        activation_bytes = (156, 216)
        weight_load_starts = [0, positions]
        weight_bytes_per_group = 108
        channels = 3
    log = (directory / "os/simulation.log").read_text(encoding="utf-8", errors="replace")
    if re.search(r"DF_WINDOW_ERROR|NEORV32-RTE-PANIC|^Fatal:", log, re.M):
        raise ValueError("XSim reported a benchmark or SoC error.")
    if len(re.findall(r"^DF_WINDOW_DONE[ \t]*$", log, re.M)) != 1:
        raise ValueError("Expected one benchmark completion marker.")
    weight_loads = list(records(log, "DF_WINDOW_WEIGHTS", 3))
    if (sorted(first for first, _, _ in weight_loads) != weight_load_starts
            or any(size != weight_bytes_per_group or cycles == 0 for _, size, cycles in weight_loads)):
        raise ValueError("Expected one load of resident weights per filter group.")

    compute_cycles = schedules(0, 8, 4, channels, 3)["expected_cycles"]
    measurements = list(records(log, "DF_WINDOW_CASE", 12))
    expected = {(layout, test) for layout in range(len(FORMATS)) for test in range(len(case_hashes))}
    if len(measurements) != len(expected) or {row[:2] for row in measurements} != expected:
        raise ValueError("Missing or repeated window-format cases.")

    rows = []
    for record in sorted(measurements):
        layout, test, size, prep, load, wait, read, total, polls, compute, errors, checksum = record
        if (size != activation_bytes[layout] or total != prep + load + wait + read
                or min(prep, load, read, polls) == 0 or wait < compute or compute != compute_cycles
                or errors or checksum != case_hashes[test]):
            raise ValueError(f"Unexpected measurement for {FORMATS[layout]}, case {test}: {record}")
        rows.append({
            "layout": FORMATS[layout], "case": test, "checked_outputs": OUTPUTS,
            "prepare_cycles": prep, "load_activation_cycles": load, "start_wait_cycles": wait,
            "compute_cycles": compute, "read_cycles": read, "total_cycles": total,
            "activation_bytes": size, "result_bytes": OUTPUTS * 4,
            "axi_write_bytes": size + 4,
            "axi_read_bytes": (OUTPUTS + polls) * 4,
            "status_polls": polls, "mismatches": errors, "output_hash": f"{checksum:08x}",
        })

    writes, reads = read_record(log, "AXI_GEMM_COUNTS", 2)
    tiles, compute, write_service, read_service = read_record(log, "AXI_VWW_TIMING", 4)
    weight_bytes = sum(size for _, size, _ in weight_loads)
    if (tiles != len(rows) or compute != len(rows) * compute_cycles
            or writes * 4 != weight_bytes + sum(row["axi_write_bytes"] for row in rows)
            or reads * 4 != sum(row["axi_read_bytes"] + 4 for row in rows)
            or min(write_service, read_service) == 0):
        raise ValueError("AXI monitor disagrees with firmware counts including diagnostic reads.")

    totals = []
    for layout in FORMATS:
        cases = [row for row in rows if row["layout"] == layout]
        totals.append({"layout": layout, "cases": len(cases), **{
            key: sum(case[key] for case in cases)
            for key in rows[0] if key not in ("layout", "case", "output_hash")
        }})
    write_csv(directory / "window-cases.csv", rows)
    write_csv(directory / "window-summary.csv", totals)
    write_csv(directory / "window-weights.csv", [
        {"first_case": first, "weight_bytes": size, "load_cycles": cycles}
        for first, size, cycles in weight_loads
    ])
    print(f"Validated {writes} AXI writes, {reads} AXI reads and {compute} compute cycles in XSim.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("directory", type=Path)
    parser.add_argument("--vww-reference", type=Path)
    args = parser.parse_args()
    summarize(args.directory, args.vww_reference)
