"""Constrain the echo testbench to one uncached CPU with its built-in DMA enabled."""

from pathlib import Path
import re
import sys


path = Path(sys.argv[1])
source = path.read_text(encoding="utf-8")
for name, value in {
    "JTAG_TESTS_EN": "false",
    "TRACE_SIMLOG_EN": "false",
    "DUAL_CORE_EN": "false",
    "SMC_PSRAM_EN": "false",
    "RISCV_ISA_C": "false",
    "RISCV_ISA_Zcb": "false",
    "RISCV_ISA_Zcmop": "false",
    "RISCV_ISA_Zihpm": "false",
    "CPU_RF_ARCH_SEL": "1",
    "RISCV_ISA_Xcfu": "false",
    "ICACHE_EN": "false",
    "DCACHE_EN": "false",
    "IMEM_SIZE": "16384",
    "DMEM_SIZE": "8192",
}.items():
    pattern = rf"(^[ \t]*{name}\s*:\s*[^\n]+?\s*:=\s*)[^;]+;"
    source, count = re.subn(pattern, lambda match: match[1] + value + ";", source, flags=re.M)
    if count != 1:
        raise SystemExit(f"Expected one testbench generic {name}, found {count}")

for name in ("UART1", "SPI", "SDI", "TWI", "TWD", "WDT", "TRNG",
             "CFS", "NEOLED", "ONEWIRE", "SLINK", "TRACEBUF"):
    key = f"IO_{name}_EN"
    pattern = rf"(^[ \t]*{key}[ \t]*=>[ \t]*)true,"
    source, count = re.subn(pattern, r"\g<1>false,", source, flags=re.M)
    if count != 1:
        raise SystemExit(f"Expected one enabled peripheral {key}, found {count}")

if not re.search(r"^\s*IO_DMA_EN\s*=>\s*true,", source, flags=re.M):
    raise SystemExit("The pinned testbench must enable the NEORV32 DMA.")
path.write_text(source, encoding="utf-8", newline="\n")
