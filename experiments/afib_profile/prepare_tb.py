"""Configure the pinned NEORV32 testbench for pure CPU AFib profiling."""
from pathlib import Path
import re
import sys

tb = Path(sys.argv[1])
source = tb.read_text(encoding="utf-8")
defaults = {
    "JTAG_TESTS_EN": "false",
    "TRACE_SIMLOG_EN": "false",
    "DUAL_CORE_EN": "false",
    "RISCV_ISA_C": "false",
    "RISCV_ISA_Xcfu": "false",
    "RISCV_ISA_Zihpm": "false",
    "RISCV_ISA_Zcb": "false",
    "RISCV_ISA_Zcmop": "false",
    "ICACHE_EN": "false",
    "DCACHE_EN": "false",
    "CPU_RF_ARCH_SEL": "1",
    "IMEM_SIZE": "32768",
    "DMEM_SIZE": "65536",
}
for generic, value in defaults.items():
    source, count = re.subn(
        rf"(^\s*{generic}\s*:\s*[^\n]+?\s*:=\s*)[^;]+;",
        lambda m: m[1] + value + ";",
        source,
        flags=re.M,
    )
    if count != 1:
        raise SystemExit(f"Expected one generic {generic}, found {count}")

replacements = {
    "    OCD_EN              => true,": "    OCD_EN              => false,",
    "    DMEM_OUTREG_EN      => true,": "    DMEM_OUTREG_EN      => false,",
    "    IO_UART0_RX_FIFO    => 16,": "    IO_UART0_RX_FIFO    => 4,",
    "    IO_UART0_TX_FIFO    => 16,": "    IO_UART0_TX_FIFO    => 4,",
    "    IO_DMA_EN           => true,": "    IO_DMA_EN           => false,",
}
for name in ("UART1", "SPI", "SDI", "TWI", "TWD", "WDT", "TRNG",
             "CFS", "NEOLED", "ONEWIRE", "SLINK", "TRACEBUF"):
    key = f"IO_{name}_EN"
    replacements[f"    {key:<20}=> true,"] = f"    {key:<20}=> false,"
for name, count in (("PWM", 8), ("GPTMR", 4)):
    key = f"IO_{name}_NUM"
    replacements[f"    {key:<20}=> {count},"] = f"    {key:<20}=> 0,"
for old, new in replacements.items():
    if source.count(old) != 1:
        raise SystemExit(f"Expected one testbench anchor: {old!r}")
    source = source.replace(old, new)

marker = "  gpio_in <= std_ulogic_vector(gpio); -- sense"
if source.count(marker) != 1:
    raise SystemExit("Missing gpio sense marker")
stop = """
  stop_afib: process
  begin
    wait until gpio_out(31) = '1';
    wait for 1 us;
    std.env.finish;
  end process;
"""
tb.write_text(source.replace(marker, marker + "\n" + stop), encoding="utf-8", newline="\n")
