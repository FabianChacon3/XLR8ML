"""Validate the XSim cases and report the storage and traffic models for the strip."""
import argparse
from collections import defaultdict
import csv
from pathlib import Path
import re


FLOWS = {"os": 0, "ws": 1, "rs": 2}


def write_csv(path, rows):
    with path.open("w", encoding="utf-8", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=rows[0].keys())
        writer.writeheader()
        writer.writerows(rows)


def schedules(flow, lanes, outputs, channels, filter_width):
    width = lanes + filter_width - 1
    groups = (channels + lanes - 1) // lanes
    taps = channels * filter_width**2
    source_activations = filter_width * width * channels
    psums = 0 if flow == 0 else groups * filter_width**2 * lanes * outputs * 8
    if flow == 0:
        cycles, preload_cycles, mac_cycles = taps + 1, 0, taps
        activation_reads = lanes * taps
        held_weights = held_row = 0
    elif flow == 1:
        preload_cycles = groups * filter_width**2
        mac_cycles = preload_cycles * lanes
        cycles = preload_cycles + mac_cycles + 1
        activation_reads = lanes * taps
        held_weights, held_row = lanes * outputs, 0
    else:
        preload_cycles = groups * filter_width * width
        mac_cycles = groups * filter_width**2 * lanes
        cycles = preload_cycles + mac_cycles + 1
        activation_reads = source_activations
        held_weights, held_row = lanes * outputs * filter_width, lanes * width
    return {
        "expected_cycles": cycles,
        "preload_cycles": preload_cycles,
        "mac_issue_cycles": mac_cycles,
        "activation_reads_from_tile_bytes": activation_reads,
        "weight_reads_from_tile_bytes": outputs * taps,
        "shared_partial_sum_rw_bytes": psums,
        "held_activation_bytes": held_row,
        "held_weight_bytes": held_weights,
        "partial_sum_storage_bytes": 4 * lanes * outputs,
        "input_payload_bytes": source_activations + outputs * taps,
        "output_payload_bytes": 4 * lanes * outputs,
    }


def read_utilization(path):
    text = path.read_text(encoding="utf-8")
    if "xc7a100tcsg324-1" not in text:
        raise ValueError(f"Unexpected synthesis device: {path}")
    values = {}
    for field, label in (("lut", "Slice LUTs"), ("ff", "Slice Registers"),
                         ("dsp", "DSPs"), ("bram36", "Block RAM Tile")):
        match = re.search(rf"^\|\s*{label}\*?\s*\|\s*(\d+(?:\.\d+)?)", text, re.M)
        if not match:
            raise ValueError(f"Missing synthesis field {label} in {path}")
        values[field] = match[1]
    return values


def isolated(directory):
    log_path = directory / "xsim.log"
    log = log_path.read_text(encoding="utf-8", errors="replace")
    if not re.search(r"^FLOW_SWEEP_PASS\s*$", log, re.M):
        raise ValueError(f"Missing simulation completion marker: {log_path}")
    results = defaultdict(dict)
    for line in re.findall(r"^FLOW_CASE,([^\r\n]+)", log, re.M):
        flow, lanes, outputs, inputs, kernel, pattern, cycles, count = map(int, line.split(","))
        key = (flow, lanes, outputs, inputs, kernel)
        if pattern in results[key] or count != lanes * outputs:
            raise ValueError(f"Wrong case or output count in {line}")
        results[key][pattern] = cycles

    expected_shapes = {(flow, lanes, 4, 8, kernel)
                       for flow in FLOWS.values() for lanes in (4, 8) for kernel in (1, 3)}
    expected_shapes.update((flow, 4, 3, 5, 3) for flow in FLOWS.values())
    if results.keys() != expected_shapes:
        raise ValueError("Missing configurations.")
    rows = []
    for mode, flow in FLOWS.items():
        for key in sorted(key for key in results if key[0] == flow):
            _, lanes, outputs, inputs, kernel = key
            cases = results[key]
            schedule = schedules(*key)
            if cases.keys() != set(range(6)) or set(cases.values()) != {schedule["expected_cycles"]}:
                raise ValueError(f"Inconsistent cycle counts: {key} => {cases}")
            useful_macs = lanes * outputs * inputs * kernel**2
            bytes_from_tile = (schedule["activation_reads_from_tile_bytes"] +
                               schedule["weight_reads_from_tile_bytes"])
            rows.append({
                "flow": mode, "lanes": lanes, "output_channels": outputs,
                "input_channels": inputs, "filter": kernel, "cases": len(cases),
                "verified_outputs": len(cases) * lanes * outputs,
                "measured_cycles": cases[0], "useful_macs": useful_macs,
                "gops_at_100mhz": f"{2 * useful_macs / (10 * cases[0]):.6f}",
                "macs_per_input_tile_byte": f"{useful_macs / bytes_from_tile:.6f}",
                **schedule,
            })
    write_csv(directory / "isolated.csv", rows)
    area = [{"flow": mode, "lanes": 8, "output_channels": 4, "input_channels": 8, "filter": 3,
             **read_utilization(directory / f"utilization-{mode}.rpt")} for mode in FLOWS]
    write_csv(directory / "synthesis.csv", area)
    print(f"{len(rows)} configurations and {sum(row['verified_outputs'] for row in rows)} exact accumulators in XSim.")


def read_record(log, tag, length):
    records = re.findall(rf"\b{tag},\s*([\d, ]+)\s*$", log, re.M)
    if len(records) != 1:
        raise ValueError(f"Expected one XSim record {tag}: {records}")
    record = tuple(map(int, records[0].split(",")))
    if len(record) != length:
        raise ValueError(f"Unexpected number of fields for {tag}")
    return record


def axi(directory):
    rows = []
    for mode, flow in FLOWS.items():
        log = (directory / mode / "simulation.log").read_text(encoding="utf-8", errors="replace")
        if re.search(r"DF_ERROR|NEORV32-RTE-PANIC|^Fatal:", log, re.M):
            raise ValueError(f"Failed AXI firmware: {mode}")
        cases, outputs, errors, sw, total, load, wait, read, polls, checksum = read_record(log, "DF_RESULT", 10)
        writes, reads = read_record(log, "AXI_GEMM_COUNTS", 2)
        tiles, core, write_service, read_service = read_record(log, "AXI_VWW_TIMING", 4)
        expected_compute = schedules(flow, 8, 4, 8, 3)["expected_cycles"]
        if (cases != 4 or outputs != 128 or errors or tiles != cases
                or core != cases * expected_compute or total != load + wait + read
                or writes != cases * 133 or reads != outputs + polls or polls < cases
                or not (0 < write_service < load and 0 < read_service < wait + read)):
            raise ValueError(f"Invalid AXI cycle/count record: {mode}")
        rows.append({
            "flow": mode, "cases": cases, "verified_outputs": outputs, "c_cycles": sw,
            "axi_total_cycles": total, "load_cycles": load, "start_wait_cycles": wait,
            "read_output_cycles": read, "accelerator_cycles": core, "status_reads": polls,
            "axi_writes": writes, "axi_reads": reads, "axi_total_bytes": 4 * (writes + reads),
            "c_over_axi": f"{sw / total:.6f}", "output_hash": f"{checksum:08x}",
        })
    if len({row["output_hash"] for row in rows}) != 1:
        raise ValueError("The flows produced different results.")
    write_csv(directory / "axi.csv", rows)
    for row in rows:
        print(f"{row['flow']}: {row['verified_outputs']} verified outputs, "
              f"{row['axi_total_cycles']} cycles by AXI, {row['accelerator_cycles']} in the datapath.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("directory", type=Path)
    parser.add_argument("--axi", action="store_true")
    args = parser.parse_args()
    (axi if args.axi else isolated)(args.directory)
