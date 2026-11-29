#!/usr/bin/env bash
set -euo pipefail

prefix=riscv64-unknown-elf-
cd /work/firmware

build() {
  local platform="$1" code="$2" data="$3" stack="$4" echo_base="$5"
  "${prefix}gcc" -march=rv32i_zicsr -mabi=ilp32 -O3 -ffreestanding -fno-builtin \
    -fno-pic -fno-pie -msmall-data-limit=0 -nostdlib -nostartfiles -Wall -Wextra -Werror \
    -DECHO_BASE="$echo_base" -T link.ld \
    -Wl,--build-id=none,--defsym,__text_base="$code",--defsym,__data_base="$data",--defsym,__stack_top="$stack" \
    start.S echo.c -o "/out/$platform.elf"
  "${prefix}objcopy" -O binary -j .text "/out/$platform.elf" "/out/$platform.bin"
  "${prefix}objdump" -d "/out/$platform.elf" > "/out/$platform.asm"
}
build neorv32 0x00000000 0x80000000 0x80002000 0xf0001000u
build pulpissimo 0x1a000080 0x1c000000 0x1c009000 0x10000000u
"${prefix}gcc" --version > /out/compiler.txt
"${prefix}size" /out/neorv32.elf /out/pulpissimo.elf >> /out/compiler.txt

