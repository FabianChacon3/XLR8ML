"""Validate the matching AXI echo runs and summarize CPU invocation costs."""
import argparse
import csv
from pathlib import Path
import re
from statistics import median


SIZES = (4, 32, 64, 256, 1024)
REPETITIONS = 3
PERIOD_NS = {"neorv32": 10, "pulpissimo": 100}


def copy_instructions(path):
    text = path.read_text(encoding="utf-8")
    body = re.search(r"^[0-9a-f]+ <copy_words>:\n((?:[^\n]+\n)+)", text, re.M)
    if body is None:
        raise ValueError(f"Missing copy_words in {path}")
    return re.findall(r"^\s*[0-9a-f]+:\s+([0-9a-f]{8})\s", body[1], re.M)


def validate(path, platform):
    log = path.read_text(encoding="utf-8-sig", errors="replace")
    if re.search(r"^(?:ERROR:|Failure:|Fatal:)", log, re.M):
        raise ValueError(f"The simulator reported a failure in {path}")
    counts = re.findall(r"^Note:\s*COMMON_COUNT,\s*(\d+),\s*(\d+)\s*$", log, re.M)
    expected = sum(SIZES) // 4 * REPETITIONS
    if counts != [(str(expected), str(expected))]:
        raise ValueError(f"Unexpected AXI traffic in {path}: {counts}")
    fields = [int(value, 16) for value in
              re.findall(r"^Note:\s*COMMON_WORD,([0-9a-fA-F]{8})\s*$", log, re.M)]
    keys = [(size, rep) for size in SIZES for rep in range(REPETITIONS)]
    if len(fields) != 6 * len(keys):
        raise ValueError(f"Expected {len(keys)} complete records, got {len(fields)} words in {path}")
    rows = []
    for index, (size, rep) in enumerate(keys):
        values = fields[6 * index:6 * (index + 1)]
        byte_count, repetition, empty, write, read, mismatches = values
        if (byte_count, repetition) != (size, rep) or mismatches or not 0 < empty < min(write, read):
            raise ValueError(f"Invalid result in {path}: {values}")
        rows.append({
            "platform": platform, "bytes_per_direction": size, "repetition": rep,
            "empty_cycles": empty, "write_cycles": write, "read_cycles": read,
            "roundtrip_cycles": write + read, "cpu_period_ns": PERIOD_NS[platform],
            "roundtrip_ns": (write + read) * PERIOD_NS[platform], "mismatches": mismatches,
        })
    return rows


def write_csv(path, rows):
    with path.open("w", encoding="utf-8", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=rows[0].keys())
        writer.writeheader()
        writer.writerows(rows)


def main(stage, include_pulp):
    firmware = stage / "firmware_out"
    neo = copy_instructions(firmware / "neorv32.asm")
    pulp = copy_instructions(firmware / "pulpissimo.asm")
    if not neo or neo != pulp:
        raise ValueError("copy_words machine instructions differ between the two builds.")
    logs = {"neorv32": stage / "neorv_run/simulation.log"}
    if include_pulp:
        logs["pulpissimo"] = stage / "project/pulp_common.sim/sim_1/behav/xsim/simulate.log"
    rows = [row for platform, path in logs.items() for row in validate(path, platform)]
    summary = []
    for platform in logs:
        for size in SIZES:
            group = [row for row in rows if row["platform"] == platform and row["bytes_per_direction"] == size]
            summary.append({
                "platform": platform,
                "bytes_per_direction": size,
                "runs": len(group),
                "empty_cycles_median": median(row["empty_cycles"] for row in group),
                "write_cycles_median": median(row["write_cycles"] for row in group),
                "read_cycles_median": median(row["read_cycles"] for row in group),
                "roundtrip_cycles_median": median(row["roundtrip_cycles"] for row in group),
                "roundtrip_ns_median": median(row["roundtrip_ns"] for row in group),
            })
    write_csv(stage / "raw.csv", rows)
    write_csv(stage / "summary.csv", summary)
    print(f"{len(rows)} exact round trips, with {len(neo)} identical instructions in copy_words.")
    for row in summary:
        print(f"{row['platform']} {row['bytes_per_direction']} B: {row['roundtrip_cycles_median']} cycles")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("stage", type=Path)
    parser.add_argument("--include-pulp", action="store_true")
    args = parser.parse_args()
    main(args.stage, args.include_pulp)
