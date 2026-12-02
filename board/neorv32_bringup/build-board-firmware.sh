#!/usr/bin/env bash
set -euo pipefail

mode=$1
optimization=$2
blocks=$3
image=$4
sim_uart=$5
packed_int8=${6:-0}
stage=$(mktemp -d)
archive=/project/vendor/neorv32-6232d44c.tar.gz
trap 'rm -rf -- "$stage"' EXIT
tar -xzf "$archive" -C "$stage"

make_args=()
case "$mode" in
    vww)
        source=/project/experiments/vww_axi/firmware
        make_args+=("VWW_BLOCKS=$blocks")
        if [[ $packed_int8 == 1 ]]; then
            make_args+=("VWW_PACKED_INT8=1")
        fi
        ;;
    echo) source=/project/experiments/axi_echo/firmware ;;
    gemm) source=/project/experiments/axi_gemm/firmware ;;
    conv)
        source=/project/experiments/conv_dataflows/firmware
        make_args+=("DF_WINDOWS=1" "DF_VWW_WINDOWS=1" "DF_VWW_FULL_GROUP=0" "DF_PACKED_INT8=1")
        ;;
    afib)
        source=/project/experiments/afib_1d/firmware_e2e
        make_args+=("ROM_KIB=64" "RAM_KIB=64")
        ;;
    *) printf 'Firmware desconocido: %s\n' "$mode" >&2; exit 2 ;;
esac
cp -r "$source" "$stage/firmware"
cp /project/experiments/axi_gemm/firmware/Makefile "$stage/firmware/Makefile"

if [[ $mode == echo ]]; then
    # The integrated memory and GEMM register windows must be distinct.
    old='#define AXI_ECHO_BASE UINT32_C(0xf0000000)'
    grep -Fxq "$old" "$stage/firmware/main.c"
    sed -i "s/$old/#define AXI_ECHO_BASE UINT32_C(0xf0001000)/" "$stage/firmware/main.c"
fi

if [[ $sim_uart == 1 ]]; then
    # The board top has no GPIO finish pin; UART still reports completion.
    sed -i '/neorv32_gpio_port_set(UINT32_C(0x80000000));/d' "$stage/firmware/main.c"
fi
make -C "$stage/firmware" NEORV32_HOME="$stage/neorv32" SIM_UART="$sim_uart" \
    EFFORT="-$optimization" "${make_args[@]}" install asm
cp "$stage/firmware/main.elf" "$stage/firmware/main.asm" \
   "$stage/neorv32/rtl/core/neorv32_imem_image.vhd" /out/
{
    printf 'docker_image=%s\nfirmware=%s\ngcc_effort=-%s\nsim_uart=%s\n' "$image" "$mode" "$optimization" "$sim_uart"
    printf 'packed_int8=%s\n' "$packed_int8"
    sha256sum "$archive" "$stage/firmware/main.c" "$stage/firmware/Makefile"
    if [[ $mode == vww ]]; then
        printf 'vww_blocks=%s\n' "$blocks"
        sha256sum "$stage/firmware/vww_layer.h" /project/experiments/vww_axi/reference.json
    fi
    if [[ $mode == conv ]]; then
        printf 'df_packed_int8=1\ndf_vww_full_group=0\n'
        sha256sum "$stage/firmware/vww_conv3x3_quant.h"
    fi
    if [[ $mode == afib ]]; then
        printf 'rom_kib=64\nram_kib=64\n'
    fi
    riscv64-unknown-elf-gcc --version
    riscv64-unknown-elf-size /out/main.elf
} > /out/compiler.txt

