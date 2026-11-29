#!/usr/bin/env bash
set -euo pipefail

base=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
archive="$base/../../vendor/neorv32-6232d44c.tar.gz"
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
mkdir -p "$base/results"
result=$(mktemp -d "$base/results/axi-echo-XXXXXX")

tar -xzf "$archive" -C "$work"
cp -R "$base/firmware" "$work/firmware"
cp "$base/xlr8ml_axi_echo.vhd" "$work/neorv32/sim/"
python3 "$base/prepare_testbench.py" "$work/neorv32/sim/neorv32_tb.vhd"

flags=(
    -gJTAG_TESTS_EN=false -gTRACE_SIMLOG_EN=false -gDUAL_CORE_EN=false
    -gRISCV_ISA_C=false -gRISCV_ISA_Zcb=false -gRISCV_ISA_Zcmop=false
    -gICACHE_EN=false -gDCACHE_EN=false -gCPU_RF_ARCH_SEL=1
    -gCLOCK_FREQUENCY=100000000 -gIMEM_SIZE=16384 -gDMEM_SIZE=8192
    --stop-time=20ms
)
{
    printf 'docker_image=%s\n' "${XLR8ML_DOCKER_IMAGE:-unspecified}"
    printf 'clock_hz=100000000\n'
    printf 'ghdl_flags=%s\n' "${flags[*]}"
    sha256sum "$archive" "$base/xlr8ml_axi_echo.vhd" "$base/firmware/main.c"
    riscv64-unknown-elf-gcc --version
    ghdl --version
    cat "$base/firmware/Makefile"
} > "$result/environment.txt"

printf 'Resultados: %s\n' "$result"
make -C "$work/firmware" NEORV32_HOME="$work/neorv32" SIM_UART=1 \
    GHDL_RUN_FLAGS="${flags[*]}" install sim 2>&1 | tee "$result/ghdl.log"
python3 "$base/summarize.py" "$result"
