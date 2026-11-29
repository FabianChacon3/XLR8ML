#!/usr/bin/env bash
set -euo pipefail
base=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
model="${1:?Usage: bash run.sh /path/to/vww_96_int8.tflite [/path/to/systolic4x4_os.sv]}"
rtl="${2:-$base/../kalagi_os4x4/systolic4x4_os.sv}"
output="$base/results"
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
mkdir -p "$output"
python3 "$base/extract_vww_tile.py" "$model" "$work"
cp "$work/tile.json" "$output/tile.json"
iverilog -g2012 -I "$work" -s tb_vww_tile -o "$work/tb.vvp" "$rtl" "$base/tb_vww_tile.sv"
vvp "$work/tb.vvp" | tee "$output/simulation.log"
{
    printf 'pixel,channel,rtl_raw,reference_raw,host_correction,testbench_corrected,reference_corrected\n'
    sed -n 's/^RESULT,//p' "$output/simulation.log"
} > "$output/metrics.csv"
test "$(wc -l < "$output/metrics.csv")" -eq 17
