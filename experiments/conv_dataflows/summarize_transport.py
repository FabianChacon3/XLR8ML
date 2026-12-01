"""Validate serial CPU/DMA convolution measurements and emit per-case and total cycles."""

import argparse
from pathlib import Path
import re

from summarize import read_record, schedules, write_csv


CASES = 4
OUTPUTS = 32
REFERENCE_HASH = 0x4A4B89DD
CASE_HASHES = (3658605637, 187360325, 1452578267, 1236762911)
ACTIVATION_BYTES = 240
WEIGHT_BYTES = 288
RESULT_BYTES = OUTPUTS * 4
METHODS = ("cpu_inline", "cpu_split", "dma_split", "cpu_grouped", "dma_grouped", "dma_load_cpu_read")
SWEEP_BYTES = (288, 384, 448, 480, 504, 512, 520, 528)
MEASUREMENTS = (
    "load_a_cycles", "load_b_cycles", "load_group_cycles", "start_wait_cycles",
    "read_cycles", "total_cycles", "status_polls", "dma_a_polls", "dma_b_polls",
    "dma_group_polls", "dma_read_polls", "mismatches", "output_hash",
)


def records(log, tag, fields):
    for line in re.findall(rf"^{tag},([^\r\n]+)", log, re.M):
        record = tuple(map(int, line.split(",")))
        if len(record) != fields or min(record) < 0:
            raise ValueError(f"Malformed {tag}: {line}")
        yield record


def validate_activity(log, rows):
    writes, reads = read_record(log, "AXI_GEMM_COUNTS", 2)
    tiles, compute, write_service, read_service = read_record(log, "AXI_VWW_TIMING", 4)
    if (tiles != len(rows) or compute != sum(row["compute_cycles"] for row in rows)
            or 4 * writes != sum(row["axi_write_bytes"] for row in rows)
            or 4 * reads != sum(row["axi_read_bytes"] for row in rows)
            or min(write_service, read_service) == 0):
        raise ValueError("RTL counters disagree with the firmware's compute or byte counts.")
    print(f"Validated {writes} writes, {reads} reads and {compute} compute cycles in XSim.")


def tile_metrics(compute_cycles, status_polls):
    return {
        "compute_cycles": compute_cycles,
        "input_payload_bytes": ACTIVATION_BYTES + WEIGHT_BYTES,
        "output_payload_bytes": RESULT_BYTES,
        "axi_write_bytes": ACTIVATION_BYTES + WEIGHT_BYTES + 4,
        "axi_read_bytes": RESULT_BYTES + 4 * status_polls,
    }


def write_sweep(directory, log, compute_cycles):
    expected = {(size, method, case) for size in SWEEP_BYTES for method in (0, 1) for case in (2, 3)}
    measurements = list(records(log, "DF_SWEEP_CASE", 12))
    if len(measurements) != len(expected) or {row[:3] for row in measurements} != expected:
        raise ValueError("Missing or repeated write sweep measurements.")

    rows = []
    for values in sorted(measurements):
        size, method, case, prefix, suffix, wait, read, total, polls, dma_polls, errors, checksum = values
        if (min(prefix, suffix, read, polls) == 0 or wait < compute_cycles or bool(dma_polls) != bool(method)
                or total != prefix + suffix + wait + read or errors or checksum != CASE_HASHES[case]):
            raise ValueError(f"Inconsistent prefix measurement for {size} bytes, method {method}, case {case}.")
        rows.append({
            "prefix_bytes": size, "method": ("cpu", "dma")[method], "case": case, "checked_outputs": OUTPUTS,
            "prefix_cycles": prefix, "suffix_cycles": suffix, "start_wait_cycles": wait,
            "read_cycles": read, "total_cycles": total, "status_polls": polls,
            "dma_prefix_polls": dma_polls, "mismatches": errors, "output_hash": f"{checksum:08x}",
            **tile_metrics(compute_cycles, polls),
        })

    validate_activity(log, rows)
    totals = []
    for size in SWEEP_BYTES:
        cases = [row for row in rows if row["prefix_bytes"] == size]
        cpu, dma = (sum(row["prefix_cycles"] for row in cases if row["method"] == method)
                    for method in ("cpu", "dma"))
        totals.append({"prefix_bytes": size, "cases_per_method": 2, "cpu_prefix_cycles": cpu,
                       "dma_prefix_cycles": dma, "dma_minus_cpu_cycles": dma - cpu})
    write_csv(directory / "write-sweep-cases.csv", rows)
    write_csv(directory / "write-sweep.csv", totals)


def summarize(directory, grouped, sweep, hybrid=False):
    log = (directory / "os/simulation.log").read_text(encoding="utf-8", errors="replace")
    if re.search(r"DF_(?:DMA_)?ERROR|NEORV32-RTE-PANIC|^Fatal:", log, re.M):
        raise ValueError("XSim reported a benchmark or SoC error.")
    if len(re.findall(r"^DF_DMA_DONE[ \t]*$", log, re.M)) != 1:
        raise ValueError("Expected one DMA benchmark completion marker.")
    if read_record(log, "DF_DMA_REFERENCE", 3) != (CASES, CASES * OUTPUTS, REFERENCE_HASH):
        raise ValueError("The scalar reference differs from the legacy 3x3 convolution.")

    prep_records = list(records(log, "DF_DMA_PREP", 3))
    preparation = {test: (pack, sw) for test, pack, sw in prep_records}
    if (len(prep_records) != CASES or preparation.keys() != set(range(CASES))
            or any(min(times) == 0 for times in preparation.values())):
        raise ValueError("Missing or invalid preparation data.")

    compute_cycles = schedules(0, 8, 4, 8, 3)["expected_cycles"]
    if sweep:
        write_sweep(directory, log, compute_cycles)
        return

    method_count = len(METHODS) if hybrid else 5 if grouped else 3
    expected_cases = {(method, test) for method in range(method_count) for test in range(CASES)}
    measurements = list(records(log, "DF_DMA_CASE", 2 + len(MEASUREMENTS)))
    if len(measurements) != len(expected_cases) or {row[:2] for row in measurements} != expected_cases:
        raise ValueError("Missing or repeated method/case measurements.")

    wait_records = list(records(log, "DF_WAIT", 5))
    waits = {record[:2]: record[2:] for record in wait_records}
    if hybrid and (len(wait_records) != len(expected_cases) or waits.keys() != expected_cases):
        raise ValueError("Missing or repeated CPU polling windows.")
    if not hybrid and wait_records:
        raise ValueError("Unexpected hybrid polling windows.")

    rows = []
    for method, test, *values in sorted(measurements):
        row = dict(zip(MEASUREMENTS, values))
        load_a, load_b, load_group = values[:3]
        load = load_a + load_b + load_group
        split = method < 3
        observed_jobs = tuple(bool(row[f"dma_{phase}_polls"]) for phase in ("a", "b", "group", "read"))
        expected_jobs = (method == 2, method == 2, method in (4, 5), method in (2, 4))
        if (row["mismatches"] or row["status_polls"] == 0 or row["read_cycles"] == 0
                or row["start_wait_cycles"] < compute_cycles or observed_jobs != expected_jobs
                or (bool(load_a), bool(load_b), bool(load_group)) != (split, split, not split)
                or row["total_cycles"] != load + row["start_wait_cycles"] + row["read_cycles"]):
            raise ValueError(f"Inconsistent measurement for {METHODS[method]} case {test}: {row}")
        if row["output_hash"] != CASE_HASHES[test]:
            raise ValueError(f"Unexpected output hash for {METHODS[method]} case {test}.")
        if hybrid:
            dma_load, dma_read, accelerator = waits[method, test]
            if (bool(dma_load) != any(expected_jobs[:3]) or bool(dma_read) != expected_jobs[3]
                    or dma_load > load or dma_read > row["read_cycles"]
                    or not 0 < accelerator < row["start_wait_cycles"]):
                raise ValueError(f"Invalid CPU polling windows for {METHODS[method]} case {test}.")
            row.update(dma_load_poll_cycles=dma_load, dma_read_poll_cycles=dma_read,
                       accelerator_poll_cycles=accelerator,
                       cpu_poll_cycles=dma_load + dma_read + accelerator)
        pack, sw = preparation[test]
        rows.append({
            "method": METHODS[method], "case": test, "checked_outputs": OUTPUTS,
            "pack_to_dmem_cycles": pack if method else 0, "c_cycles": sw,
            "load_cycles": load, **tile_metrics(compute_cycles, row["status_polls"]),
            **row, "output_hash": f"{row['output_hash']:08x}",
        })

    validate_activity(log, rows)

    totals = []
    for method in METHODS[:method_count]:
        cases = [row for row in rows if row["method"] == method]
        total = {field: sum(row[field] for row in cases)
                 for field in cases[0] if field not in ("method", "case", "output_hash")}
        totals.append({"method": method, "cases": len(cases), **total,
                       "cycles_with_packing": total["total_cycles"] + total["pack_to_dmem_cycles"]})
        print(f"{method}: {total['total_cycles']} operator cycles, "
              f"{total['checked_outputs']} exact INT32 outputs.")

    write_csv(directory / "transport-cases.csv", rows)
    write_csv(directory / "transport.csv", totals)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("directory", type=Path)
    variant = parser.add_mutually_exclusive_group()
    variant.add_argument("--grouped", action="store_true")
    variant.add_argument("--sweep", action="store_true")
    parser.add_argument("--hybrid", action="store_true")
    args = parser.parse_args()
    if args.hybrid and not args.grouped:
        parser.error("--hybrid requires --grouped.")
    summarize(args.directory, args.grouped, args.sweep, args.hybrid)
