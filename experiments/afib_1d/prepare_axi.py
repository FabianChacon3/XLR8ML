"""Wire xlr8ml_axi_conv1d into the pinned NEORV32 XSim testbench."""
from pathlib import Path
import re
from shutil import copy2
import sys

project = Path(sys.argv[1])
neo = Path(sys.argv[2])
here = Path(__file__).resolve().parent
runner = project / "experiments/axi_gemm"

copy2(here / "xlr8ml_axi_conv1d.vhd", neo / "sim")
copy2(runner / "xlr8ml_vww_requant.vhd", neo / "sim")

tb = neo / "sim/neorv32_tb.vhd"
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
    "DMEM_SIZE": "32768",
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

mappings = {
    "    OCD_EN              => true,": "    OCD_EN              => false,",
    "    DMEM_OUTREG_EN      => true,": "    DMEM_OUTREG_EN      => false,",
    "    IO_UART0_RX_FIFO    => 16,": "    IO_UART0_RX_FIFO    => 4,",
    "    IO_UART0_TX_FIFO    => 16,": "    IO_UART0_TX_FIFO    => 4,",
    "    IO_DMA_EN           => true,": "    IO_DMA_EN           => false,",
    "  signal gpio_dir, gpio_out, gpio_in :": (
        "  signal c1d_writes, c1d_reads, c1d_tiles, c1d_compute, c1d_wsvc, c1d_rsvc, c1d_req : natural;\n"
        "  signal gpio_dir, gpio_out, gpio_in :"
    ),
}
for name in ("UART1", "SPI", "SDI", "TWI", "TWD", "WDT", "TRNG",
             "CFS", "NEOLED", "ONEWIRE", "SLINK", "TRACEBUF"):
    key = f"IO_{name}_EN"
    mappings[f"    {key:<20}=> true,"] = f"    {key:<20}=> false,"
for name, count in (("PWM", 8), ("GPTMR", 4)):
    key = f"IO_{name}_NUM"
    mappings[f"    {key:<20}=> {count},"] = f"    {key:<20}=> 0,"
for old, new in mappings.items():
    if source.count(old) != 1:
        raise SystemExit(f"Expected one anchor: {old!r}")
    source = source.replace(old, new)

anchor = "  -- XBUS / Wishbone Interconnect "
if source.count(anchor) != 1:
    raise SystemExit("Missing XBUS anchor")

connection = """
  msi <= '0';
  mti <= '0';
  mei <= '0';

  conv1d_link: entity work.xlr8ml_axi_conv1d
  port map (
    clk => clk_gen,
    resetn => rst_gen,
    xbus_req_i => xbus_core_req,
    xbus_rsp_o => xbus_core_rsp,
    write_count_o => c1d_writes,
    read_count_o => c1d_reads,
    tile_count_o => c1d_tiles,
    compute_cycles_o => c1d_compute,
    write_service_cycles_o => c1d_wsvc,
    read_service_cycles_o => c1d_rsvc,
    requant_cycles_o => c1d_req
  );

  finish_conv1d: process
  begin
    wait until gpio_out(31) = '1';
    wait for 1 us;
    report "AXI_CONV1D_COUNTS," & natural'image(c1d_writes) & "," & natural'image(c1d_reads) & ","
         & natural'image(c1d_tiles) & "," & natural'image(c1d_compute) & ","
         & natural'image(c1d_wsvc) & "," & natural'image(c1d_rsvc) & "," & natural'image(c1d_req);
    std.env.finish;
  end process;

end architecture;
"""
tb.write_text(source.split(anchor, 1)[0] + connection, encoding="utf-8", newline="\n")
