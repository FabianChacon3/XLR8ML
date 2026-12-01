#!/usr/bin/env python3
"""Connect the pinned NEORV32 testbench to the AXI GEMM peripheral."""

from pathlib import Path
import re
import sys


top = Path(sys.argv[1])
source = top.read_text(encoding="utf-8")
options = sys.argv[2:]
dma = options[-1:] == ["dma"]
if dma:
    options = options[:-1]
cfu = options[-1:] == ["cfu"]
if cfu:
    options = options[:-1]
packed_int8 = options[-1:] == ["packed-int8"]
if packed_int8:
    options = options[:-1]
if options not in ([], ["vww"], ["vww", "resident-b"]) or ((cfu or packed_int8 or dma) and not options):
    raise SystemExit("Expected optional target 'vww [resident-b] [packed-int8] [cfu] [dma]'.")
vww = bool(options)
resident_b = options == ["vww", "resident-b"]
timing_signals = (
    "gemm_tiles", "gemm_compute", "gemm_write_service", "gemm_read_service"
)
timing_ports = (
    "tile_count_o", "compute_cycles_o", "write_service_cycles_o", "read_service_cycles_o"
)

defaults = {
    "JTAG_TESTS_EN": "false",
    "TRACE_SIMLOG_EN": "false",
    "DUAL_CORE_EN": "false",
    "RISCV_ISA_C": "false",
    "RISCV_ISA_Xcfu": "true" if cfu else "false",
    "RISCV_ISA_Zihpm": "false",
    "RISCV_ISA_Zcb": "false",
    "RISCV_ISA_Zcmop": "false",
    "ICACHE_EN": "false",
    "DCACHE_EN": "false",
    "CPU_RF_ARCH_SEL": "1",
    "IMEM_SIZE": "16384",
    "DMEM_SIZE": "8192",
}
for generic, value in defaults.items():
    pattern = rf"(^\s*{generic}\s*:\s*[^\n]+?\s*:=\s*)[^;]+;"
    source, count = re.subn(pattern, lambda match: match[1] + value + ";", source, flags=re.M)
    if count != 1:
        raise SystemExit(f"Expected one generic {generic}, found {count}")

mappings = {
    "    OCD_EN              => true,": "    OCD_EN              => false,",
    "    DMEM_OUTREG_EN      => true,": "    DMEM_OUTREG_EN      => false,",
    "    IO_UART0_RX_FIFO    => 16,": "    IO_UART0_RX_FIFO    => 4,",
    "    IO_UART0_TX_FIFO    => 16,": "    IO_UART0_TX_FIFO    => 4,",
    "  signal gpio_dir, gpio_out, gpio_in :": (
        "  signal gemm_writes, gemm_reads : natural;\n"
        + (f"  signal {', '.join(timing_signals)} : natural;\n" if vww else "")
        + ("  signal gemm_requant : natural;\n" if packed_int8 else "")
        + "  signal gpio_dir, gpio_out, gpio_in :"
    ),
}
if vww:
    # The operator uses GPIO, UART0 and XBUS. Drop inactive peripherals that
    # otherwise add clocked logic to long behavioral simulations.
    for name in ("UART1", "SPI", "SDI", "TWI", "TWD", "WDT", "TRNG",
                 "CFS", "NEOLED", "ONEWIRE", "SLINK", "TRACEBUF"):
        key = f"IO_{name}_EN"
        mappings[f"    {key:<20}=> true,"] = f"    {key:<20}=> false,"
    if not dma:
        mappings["    IO_DMA_EN           => true,"] = "    IO_DMA_EN           => false,"
    for name, count in (("PWM", 8), ("GPTMR", 4)):
        key = f"IO_{name}_NUM"
        mappings[f"    {key:<20}=> {count},"] = f"    {key:<20}=> 0,"
for old, new in mappings.items():
    if source.count(old) != 1:
        raise SystemExit(f"Expected one testbench anchor: {old!r}")
    source = source.replace(old, new)

anchor = "  -- XBUS / Wishbone Interconnect "
if source.count(anchor) != 1:
    raise SystemExit("The XBUS interconnect anchor is absent from the pinned revision.")

generic_map = ""
if resident_b:
    generic_map = "  generic map (K_DEPTH => 8, RESIDENT_B => true)\n"
elif vww:
    generic_map = "  generic map (K_DEPTH => 8)\n"
if packed_int8:
    generic_map = generic_map.removesuffix(")\n") + ", PACKED_INT8 => true)\n"
port_map = ""
timing_report = ""
progress = ""
if vww:
    progress = '''
  vww_progress: process
  begin
    wait for 20 ms;
    report "VWW_SIM_TIME," & time'image(now) severity note;
  end process;
'''
    port_map = "".join(f",\n    {port} => {signal}" for port, signal
                       in zip(timing_ports, timing_signals))
    timing_report = '    report "AXI_VWW_TIMING," & ' + ' & "," & '.join(
        f"natural'image({signal})" for signal in timing_signals
    ) + ";\n"
    if packed_int8:
        port_map += ",\n    requant_cycles_o => gemm_requant"
        timing_report += '    report "AXI_VWW_REQUANT," & natural\'image(gemm_requant);\n'

connection = f"""
  msi <= '0';
  mti <= '0';
  mei <= '0';

  gemm_link: entity work.xlr8ml_axi_gemm
{generic_map}  port map (
    clk           => clk_gen,
    resetn        => rst_gen,
    xbus_req_i    => xbus_core_req,
    xbus_rsp_o    => xbus_core_rsp,
    write_count_o => gemm_writes,
    read_count_o  => gemm_reads{port_map}
  );

{progress}
  finish_gemm: process
  begin
    wait until gpio_out(31) = '1';
    wait for 1 us;
    report "AXI_GEMM_COUNTS," & natural'image(gemm_writes) & "," & natural'image(gemm_reads);
{timing_report}    std.env.finish;
  end process;

end architecture;
"""
top.write_text(source.split(anchor, 1)[0] + connection, encoding="utf-8", newline="\n")
