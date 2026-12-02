#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
tar -xzf /vendor/neorv32-6232d44c.tar.gz -C "$work"
cp -R /experiment/firmware "$work/firmware"
cp /runner/firmware/Makefile "$work/firmware/Makefile"
make -C "$work/firmware" NEORV32_HOME="$work/neorv32" SIM_UART=1 EFFORT=-O3 ROM_KIB=32 RAM_KIB=64 CFLAGS="-DAFIB_GROUP=$AFIB_GROUP" install asm
cp "$work/firmware/main.elf" "$work/firmware/main.asm" "$work/neorv32/rtl/core/neorv32_imem_image.vhd" /out/
