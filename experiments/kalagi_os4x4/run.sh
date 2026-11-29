#!/usr/bin/env bash
set -euo pipefail

base_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
result_dir="$base_dir/results"
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
mkdir -p "$result_dir"

{
    iverilog -V 2>/dev/null | sed -n '1p'
    printf 'docker_image=%s\n' "${XLR8ML_DOCKER_IMAGE:-unspecified}"
    for depth in 4 8; do
        iverilog -g2012 -s tb_systolic -Ptb_systolic.K="$depth" \
            -o "$work/tb.vvp" "$base_dir/systolic4x4_os.sv" "$base_dir/tb_systolic.sv"
        vvp "$work/tb.vvp"
    done
} | tee "$result_dir/simulation.log"

{
    printf 'K,case,cycles,macs,checked,mismatches\n'
    sed -n 's/^RESULT,//p' "$result_dir/simulation.log"
} > "$result_dir/metrics.csv"
test "$(wc -l < "$result_dir/metrics.csv")" -eq 25
