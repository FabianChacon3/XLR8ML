#!/usr/bin/env bash
set -euo pipefail

work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
archive=/vendor/neorv32-6232d44c.tar.gz
tar -xzf "$archive" -C "$work"
cp -R /experiment/firmware "$work/firmware"
cp /runner/firmware/Makefile "$work/firmware/Makefile"
cp /runner/firmware/dma_poll.h "$work/firmware/dma_poll.h"
make_args=()
if [[ ${XLR8ML_VWW_BLOCKS:-0} != 0 ]]; then
    make_args+=("VWW_BLOCKS=$XLR8ML_VWW_BLOCKS"
                "VWW_PHASE_MODE=${XLR8ML_VWW_PHASE_MODE:-none}")
    if [[ ${XLR8ML_VWW_CFU:-0} == 1 ]]; then
        make_args+=("VWW_CFU=1")
    fi
    if [[ ${XLR8ML_VWW_PACKED_INT8:-0} == 1 ]]; then
        make_args+=("VWW_PACKED_INT8=1")
    fi
    if [[ ${XLR8ML_VWW_HYBRID:-0} == 1 ]]; then
        make_args+=("VWW_HYBRID=1")
    fi
    if [[ ${XLR8ML_VWW_WEIGHT_REUSE:-0} != 0 ]]; then
        make_args+=("VWW_WEIGHT_REUSE=$XLR8ML_VWW_WEIGHT_REUSE"
                    "VWW_ACTIVE_PIXELS=${XLR8ML_VWW_ACTIVE_PIXELS:-4}")
    fi
fi
if [[ ${DF_PACKED_INT8:-0} == 1 ]]; then
    make_args+=("DF_PACKED_INT8=1")
fi
if [[ ${XLR8ML_DF_TRANSPORT:-0} == 1 ]]; then
    make_args+=("DF_DMA=1")
    if [[ ${XLR8ML_DF_GROUPED:-0} == 1 ]]; then
        make_args+=("DF_GROUPED=1")
    fi
    if [[ ${XLR8ML_DF_SWEEP:-0} == 1 ]]; then
        make_args+=("DF_SWEEP=1")
    fi
    if [[ ${XLR8ML_DF_HYBRID:-0} == 1 ]]; then
        make_args+=("DF_HYBRID=1")
    fi
fi
make -C "$work/firmware" NEORV32_HOME="$work/neorv32" SIM_UART=1 \
    EFFORT="${XLR8ML_GCC_EFFORT:--O2}" "${make_args[@]}" install asm
cp "$work/firmware/main.elf" "$work/firmware/main.asm" \
    "$work/neorv32/rtl/core/neorv32_imem_image.vhd" /out/
{
    printf 'docker_image=%s\n' "${XLR8ML_DOCKER_IMAGE:-unspecified}"
    printf 'gcc_effort=%s\n' "${XLR8ML_GCC_EFFORT:--O2}"
    sha256sum "$archive" /experiment/firmware/main.c
    riscv64-unknown-elf-gcc --version
    riscv64-unknown-elf-size /out/main.elf
    if [[ ${XLR8ML_VWW_BLOCKS:-0} != 0 ]]; then
        printf 'vww_blocks=%s\n' "$XLR8ML_VWW_BLOCKS"
        printf 'vww_phase_mode=%s\n' "${XLR8ML_VWW_PHASE_MODE:-none}"
        if [[ ${XLR8ML_VWW_WEIGHT_REUSE:-0} != 0 ]]; then
            printf 'vww_weight_reuse=%s\nvww_active_pixels=%s\n' \
                "$XLR8ML_VWW_WEIGHT_REUSE" "${XLR8ML_VWW_ACTIVE_PIXELS:-4}"
        fi
        printf 'vww_cfu=%s\n' "${XLR8ML_VWW_CFU:-0}"
        if [[ ${XLR8ML_VWW_PACKED_INT8:-0} == 1 ]]; then
            printf 'vww_packed_int8=1\n'
        fi
        sha256sum /experiment/firmware/vww_layer.h /experiment/reference.json
    fi
    if [[ ${DF_PACKED_INT8:-0} == 1 ]]; then
        printf 'df_packed_int8=1\n'
        sha256sum /experiment/firmware/vww_conv3x3_quant.h
    fi
    if [[ ${XLR8ML_DF_TRANSPORT:-0} == 1 ]]; then
        printf 'df_dma=1\ndf_grouped=%s\ndf_sweep=%s\n' "${XLR8ML_DF_GROUPED:-0}" "${XLR8ML_DF_SWEEP:-0}"
    fi
    if [[ ${XLR8ML_DF_HYBRID:-0} == 1 || ${XLR8ML_VWW_HYBRID:-0} == 1 ]]; then
        printf 'df_hybrid=%s\nvww_hybrid=%s\n' "${XLR8ML_DF_HYBRID:-0}" "${XLR8ML_VWW_HYBRID:-0}"
        sha256sum /runner/firmware/dma_poll.h
    fi
    cat /runner/firmware/Makefile
} > /out/compiler.txt
