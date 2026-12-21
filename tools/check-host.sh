#!/usr/bin/env bash
set -euo pipefail

project=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
seed=${1:-20261127}
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
python3 "$project/tools/generate_vectors.py" --seed "$seed" --length 2048 --output-dir "$work"

# Compile the actual Conv1D without the NEORV32 UART and counter drivers.
{
    printf '#include <stdint.h>\n#include <stdio.h>\n#include "vectors.h"\n'
    sed -n '/^static int32_t output/,/^static inline uint64_t read_cycle_counter/{ /^static inline uint64_t read_cycle_counter/d; p; }' "$project/experiments/baseline_replicas/firmware/main.c"
    cat <<'C'
int main(void) {
    unsigned mismatches = 0;
    conv1d();
    for (int position = 0; position < ECG_LENGTH; ++position) {
        for (int channel = 0; channel < ECG_FILTERS; ++channel) {
            mismatches += output[position][channel] != ecg_expected[position][channel];
        }
    }
    printf("CHECKED,%u\nMISMATCHES,%u\n", (unsigned)(ECG_LENGTH * ECG_FILTERS), mismatches);
    return mismatches != 0;
}
C
} > "$work/check.c"

printf 'seed=%s\nlength=2048\n' "$seed"
gcc --version | sed -n '1p'
gcc -O2 -Wall -Wextra -Werror "$work/check.c" -o "$work/check"
"$work/check"
