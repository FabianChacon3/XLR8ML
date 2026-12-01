"""Check every output of VWW operator 0 and assemble the phased cycle comparison."""

import argparse
import hashlib
import json
from pathlib import Path
import re

from summarize import read_record, write_csv
from summarize_transport import records


SIDE = 48
PIXELS = 8
CHANNELS = 8
GROUP_CHANNELS = 4
TILES = SIDE * (SIDE // PIXELS)
OUTPUTS = PIXELS * GROUP_CHANNELS
WEIGHT_BYTES = 108
CORE_CYCLES = 28
ROUTES = ("direct_c", "compact_strip", "expanded_windows")
HERE = Path(__file__).resolve().parent


def check_outputs(log, group, golden):
    output_records = re.findall(r"^DF_FULL_OUT,(\d+),([0-9a-f]{64})$", log, re.M)
    if len(output_records) != TILES:
        raise ValueError(f"Group {group} has {len(output_records)} output tiles, expected {TILES}.")
    for expected_tile, (tile, encoded) in enumerate(output_records):
        if int(tile) != expected_tile:
            raise ValueError(f"Missing or out-of-order tile {expected_tile} for group {group}.")
        offset = expected_tile * PIXELS * CHANNELS + group * GROUP_CHANNELS
        expected = b"".join(golden[offset + pixel * CHANNELS:offset + pixel * CHANNELS + GROUP_CHANNELS]
                            for pixel in range(PIXELS))
        actual = bytes.fromhex(encoded)
        if actual != expected:
            value = next(i for i, (a, b) in enumerate(zip(actual, expected)) if a != b)
            raise ValueError(f"LiteRT mismatch in group {group}, tile {tile}, output {value}.")


def row(route, group, source, weights, prep, load, wait, read, c, core, requant, activation, polls):
    operator = weights + prep + load + wait + read + c + requant
    accelerated = route != "direct_c"
    return {
        "route": route, "group": group, "tiles": TILES, "exact_outputs": TILES * OUTPUTS,
        "shared_input_cycles": source, "weight_load_cycles": weights, "window_prepare_cycles": prep,
        "activation_load_cycles": load, "start_wait_cycles": wait, "result_read_cycles": read,
        "c_compute_cycles": c, "hardware_cycles_within_wait": core, "cpu_requant_cycles": requant,
        "cycles_with_input_ready": operator, "cycles_with_input_generation": operator + source,
        "activation_axi_bytes": activation, "weight_axi_bytes": WEIGHT_BYTES if accelerated else 0,
        "start_axi_bytes": TILES * 4 if accelerated else 0,
        "result_axi_bytes": TILES * OUTPUTS * 4 if accelerated else 0, "poll_axi_bytes": 4 * polls,
    }


def read_group(directory, golden):
    log = (directory / "os/simulation.log").read_text(encoding="utf-8", errors="replace")
    if re.search(r"DF_FULL_ERROR|NEORV32-RTE-PANIC|^Fatal:", log, re.M):
        raise ValueError(f"SoC error in {directory}.")
    if len(re.findall(r"^DF_FULL_DONE[ \t]*$", log, re.M)) != 1:
        raise ValueError(f"Missing completion in {directory}.")
    group, tiles, source, weights, c, c_requant = read_record(log, "DF_FULL_SW", 6)
    if group not in (0, 1) or tiles != TILES or min(source, weights, c, c_requant) <= 0:
        raise ValueError("Unexpected software measurement.")
    check_outputs(log, group, golden)
    measurements = sorted(records(log, "DF_FULL_AXI", 9))
    if [m[0] for m in measurements] != [0, 1]:
        raise ValueError("Expected both activation formats.")
    rows = [row("direct_c", group, source, 0, 0, 0, 0, 0, c, 0, c_requant, 0, 0)]
    for layout, prep, load, wait, read, requant, polls, raw_errors, output_errors in measurements:
        core = TILES * CORE_CYCLES
        activation = TILES * (216 if layout else 156)
        if raw_errors or output_errors or min(prep, load, read, requant) == 0 or wait < core or polls < TILES:
            raise ValueError(f"Bad output or firmware measurement in group {group}, format {layout}.")
        rows.append(row(ROUTES[layout + 1], group, source, weights, prep, load, wait, read, 0,
                        core, requant, activation, polls))

    writes, reads = read_record(log, "AXI_GEMM_COUNTS", 2)
    hw_tiles, hw_cycles, write_service, read_service = read_record(log, "AXI_VWW_TIMING", 4)
    # One physical weight write serves both AXI routes within a group.
    if (4 * writes != WEIGHT_BYTES + sum(r["activation_axi_bytes"] + r["start_axi_bytes"] for r in rows)
            or 4 * reads != sum(r["result_axi_bytes"] + r["poll_axi_bytes"] for r in rows)
            or hw_tiles != TILES * 2 or hw_cycles != TILES * 2 * CORE_CYCLES
            or min(write_service, read_service) == 0):
        raise ValueError(f"AXI monitor counters disagree for group {group}.")
    print(f"Group {group}: {TILES * OUTPUTS} outputs per route, exact against LiteRT.")
    return rows


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("directory", type=Path, nargs="+")
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    if len(args.directory) not in (1, 2) or (len(args.directory) == 2 and args.output is None):
        parser.error("Pass one group directory, or both group directories with --output.")
    manifest = json.loads((HERE / "vww-conv3x3-reference.json").read_text(encoding="utf-8"))
    golden = (HERE / "vww-conv3x3-litert.bin").read_bytes()
    digest = hashlib.sha256(golden).hexdigest()
    if len(golden) != SIDE * SIDE * CHANNELS or digest != manifest["litert_output_sha256"]:
        raise ValueError("Golden output differs from the LiteRT manifest.")
    rows = [r for directory in args.directory for r in read_group(directory, golden)]
    groups = sorted(r["group"] for r in rows if r["route"] == "direct_c")
    if len(args.directory) == 2 and groups != [0, 1]:
        raise ValueError("Expected both channel groups.")
    out = args.output or args.directory[0]
    out.mkdir(parents=True, exist_ok=True)
    write_csv(out / "vww-full-groups.csv", rows)
    if groups == [0, 1]:
        totals = [{"route": route, **{key: sum(r[key] for r in rows if r["route"] == route)
                                    for key in rows[0] if key not in ("route", "group")}} for route in ROUTES]
        write_csv(out / "vww-full-summary.csv", totals)
        (out / "vww-full-validation.json").write_text(json.dumps({
            "groups": groups, "outputs_per_route": len(golden), "mismatches_per_route": 0,
            "litert_output_sha256": digest,
        }, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
