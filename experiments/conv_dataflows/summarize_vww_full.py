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
REQUANT_CYCLES = 44
QUANT_CONFIG_BYTES = 13 * 4
ROUTES = ("direct_c", "compact_strip", "expanded_windows")
HERE = Path(__file__).resolve().parent


def check_outputs(log, group, golden, packed):
    if packed:
        output_records = re.findall(r"^DF_FULL_OUT_PACKED,([01]),(\d+),([0-9a-f]{64})$", log, re.M)
        by_layout = {layout: [(tile, encoded) for record_layout, tile, encoded in output_records
                              if int(record_layout) == layout] for layout in (0, 1)}
        if len(output_records) != 2 * TILES or any(len(records) != TILES for records in by_layout.values()):
            raise ValueError(f"Group {group} must have {TILES} packed output tiles per layout.")
        sequences = ((layout, records) for layout, records in by_layout.items())
    else:
        output_records = re.findall(r"^DF_FULL_OUT,(\d+),([0-9a-f]{64})$", log, re.M)
        if len(output_records) != TILES:
            raise ValueError(f"Group {group} has {len(output_records)} output tiles, expected {TILES}.")
        sequences = ((None, output_records),)
    for layout, output_records in sequences:
        for expected_tile, (tile, encoded) in enumerate(output_records):
            if int(tile) != expected_tile:
                raise ValueError(f"Missing or out-of-order tile {expected_tile} for group {group}.")
            offset = expected_tile * PIXELS * CHANNELS + group * GROUP_CHANNELS
            expected = b"".join(golden[offset + pixel * CHANNELS:offset + pixel * CHANNELS + GROUP_CHANNELS]
                                for pixel in range(PIXELS))
            actual = bytes.fromhex(encoded)
            if actual != expected:
                value = next(i for i, (a, b) in enumerate(zip(actual, expected)) if a != b)
                raise ValueError(f"LiteRT mismatch in group {group}, layout {layout}, "
                                 f"tile {tile}, output {value}.")


def row(route, group, source, weights, prep, load, wait, read, c, core, requant, activation, polls,
        packed=False, profile=(0, 0, 0)):
    operator = weights + prep + load + wait + read + c + requant
    accelerated = route != "direct_c"
    hardware_requant = TILES * REQUANT_CYCLES if packed and accelerated else 0
    pack, address_loop, handshake = profile if packed and accelerated else (0, 0, 0)
    return {
        "route": route, "group": group, "tiles": TILES, "exact_outputs": TILES * OUTPUTS,
        "shared_input_cycles": source, "weight_load_cycles": weights, "window_prepare_cycles": prep,
        "activation_load_cycles": load, "pack_cpu_cycles": pack,
        "address_loop_calibration_cycles": address_loop, "axi_handshake_residual_cycles": handshake,
        "start_wait_cycles": wait, "result_read_cycles": read,
        "c_compute_cycles": c, "hardware_cycles_within_wait": core + hardware_requant,
        "hardware_requant_cycles": hardware_requant, "cpu_requant_cycles": requant,
        "cycles_with_input_ready": operator, "cycles_with_input_generation": operator + source,
        "activation_axi_bytes": activation, "weight_axi_bytes": WEIGHT_BYTES if accelerated else 0,
        "start_axi_bytes": TILES * 4 if accelerated else 0,
        "result_axi_bytes": TILES * OUTPUTS * (1 if packed else 4) if accelerated else 0,
        "poll_axi_bytes": 4 * polls,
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
    packed = bool(re.search(r"^DF_FULL_PACKED,", log, re.M))
    config_bytes = 0
    if packed:
        packed_group, config_cycles, config_bytes = read_record(log, "DF_FULL_PACKED", 3)
        if packed_group != group or config_cycles == 0 or config_bytes != QUANT_CONFIG_BYTES:
            raise ValueError("Unexpected packed requantizer configuration.")
    check_outputs(log, group, golden, packed)
    measurements = sorted(records(log, "DF_FULL_AXI", 9))
    if [m[0] for m in measurements] != [0, 1]:
        raise ValueError("Expected both activation formats.")
    profiles = {m[0]: m[1:] for m in records(log, "DF_FULL_LOAD", 4)} if packed else {}
    if packed and sorted(profiles) != [0, 1]:
        raise ValueError("Expected packed load profiles for both activation formats.")
    rows = [row("direct_c", group, source, 0, 0, 0, 0, 0, c, 0, c_requant, 0, 0, packed)]
    for layout, prep, load, wait, read, requant, polls, raw_errors, output_errors in measurements:
        core = TILES * CORE_CYCLES
        hardware_requant = TILES * REQUANT_CYCLES if packed else 0
        activation = TILES * (216 if layout else 156)
        profile = profiles.get(layout, (0, 0, 0))
        if (raw_errors or output_errors or min(prep, load, read) == 0
                or (not packed and requant == 0) or (packed and requant != 0)
                or wait < core + hardware_requant or polls < TILES):
            raise ValueError(f"Bad output or firmware measurement in group {group}, format {layout}.")
        if packed:
            pack, address_loop, handshake = profile
            if min(pack, address_loop) == 0 or load != pack + address_loop + handshake:
                raise ValueError(f"Inconsistent packed load profile in group {group}, format {layout}.")
        rows.append(row(ROUTES[layout + 1], group, source, weights, prep, load, wait, read, 0,
                        core, requant, activation, polls, packed, profile))

    writes, reads = read_record(log, "AXI_GEMM_COUNTS", 2)
    hw_tiles, hw_cycles, write_service, read_service = read_record(log, "AXI_VWW_TIMING", 4)
    # One physical weight write and packed configuration serve both AXI routes within a group.
    if (4 * writes != WEIGHT_BYTES + config_bytes
            + sum(r["activation_axi_bytes"] + r["start_axi_bytes"] for r in rows)
            or 4 * reads != sum(r["result_axi_bytes"] + r["poll_axi_bytes"] for r in rows)
            or hw_tiles != TILES * 2 or hw_cycles != TILES * 2 * CORE_CYCLES
            or min(write_service, read_service) == 0):
        raise ValueError(f"AXI monitor counters disagree for group {group}.")
    if packed and read_record(log, "AXI_VWW_REQUANT", 1)[0] != TILES * 2 * REQUANT_CYCLES:
        raise ValueError(f"Hardware requantizer cycle count disagrees for group {group}.")
    print(f"Group {group}: {TILES * OUTPUTS} outputs per route, exact against LiteRT"
          f"{' in both layouts' if packed else ''}.")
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
    packed_groups = {group: any(r["hardware_requant_cycles"] for r in rows if r["group"] == group)
                     for group in groups}
    if len(set(packed_groups.values())) > 1:
        raise ValueError("Cannot combine packed and INT32 group runs.")
    packed = any(packed_groups.values())
    out = args.output or args.directory[0]
    out.mkdir(parents=True, exist_ok=True)
    write_csv(out / "vww-full-groups.csv", rows)
    if groups == [0, 1]:
        totals = [{"route": route, **{key: sum(r[key] for r in rows if r["route"] == route)
                                    for key in rows[0] if key not in ("route", "group")}} for route in ROUTES]
        write_csv(out / "vww-full-summary.csv", totals)
        (out / "vww-full-validation.json").write_text(json.dumps({
            "groups": groups, "packed_int8": packed, "outputs_per_route": len(golden),
            "mismatches_per_route": 0, "litert_output_sha256": digest,
        }, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
