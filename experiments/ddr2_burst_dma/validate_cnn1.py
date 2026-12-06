"""Validate a CNN1 DDR2 bench log against the existing AFib software oracle."""
import argparse
from pathlib import Path
import re
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "afib_1d"))
from validate_e2e import run_oracle

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("log", type=Path)
args = parser.parse_args()
log = args.log.read_text(encoding="utf-8", errors="replace")
if "END_AFIB_E2E" not in log or any(
    marker in log for marker in ("AFIB_E2E_ERROR", "NEORV32-RTE-PANIC", "Fatal:")
):
    raise SystemExit("CNN1 log incomplete or errored.")
red1 = re.findall(r"^CNN1_DDR_RED1,\d+,(\d+)\s*$", log, re.M)
result = re.findall(
    r"^AFIB_E2E_RESULT,(\d+),(\d+),(\d+),(-?\d+),(-?\d+),(-?\d+),(\d+),(\d+)\s*$", log, re.M
)
if len(red1) != 1 or len(result) != 1:
    raise SystemExit("Missing CNN1 summary lines.")
total, conv, other, l0, l1, l2, final, stages = map(int, result[0])
expected = run_oracle()
if (int(red1[0]), [l0, l1, l2], final, stages) != expected or total != conv + other:
    raise SystemExit("CNN1 mismatch against the AFib oracle.")
print(f"CNN1 matched the oracle: logits={[l0, l1, l2]}, stage_xor={stages:08x}, "
      f"total={total} cycles ({total * 12307 / 1e9:.3f} ms).")
