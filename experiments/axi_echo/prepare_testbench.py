#!/usr/bin/env python3
"""Connect the existing NEORV32 simulation harness to the AXI echo model."""

from pathlib import Path
import sys


path = Path(sys.argv[1])
source = path.read_text(encoding="utf-8")
edits = {
    "    OCD_EN              => true,": "    OCD_EN              => false,",
    "    DMEM_OUTREG_EN      => true,": "    DMEM_OUTREG_EN      => false,",
    "    IO_UART0_RX_FIFO    => 16,": "    IO_UART0_RX_FIFO    => 4,",
    "    IO_UART0_TX_FIFO    => 16,": "    IO_UART0_TX_FIFO    => 4,",
    "  signal gpio_dir, gpio_out, gpio_in :": (
        "  signal echo_writes, echo_reads : natural;\n"
        "  signal gpio_dir, gpio_out, gpio_in :"
    ),
}
for old, new in edits.items():
    if source.count(old) != 1:
        raise SystemExit(f"Expected one testbench anchor: {old!r}")
    source = source.replace(old, new)

anchor = "  -- XBUS / Wishbone Interconnect "
if source.count(anchor) != 1:
    raise SystemExit("XBUS interconnect anchor not found in the NEORV32 revision.")

connection = """
  msi <= '0';
  mti <= '0';
  mei <= '0';

  echo_link: entity work.xlr8ml_axi_echo
  port map (
    clk           => clk_gen,
    resetn        => rst_gen,
    xbus_req_i    => xbus_core_req,
    xbus_rsp_o    => xbus_core_rsp,
    write_count_o => echo_writes,
    read_count_o  => echo_reads
  );

  finish_echo: process
  begin
    wait until gpio_out(31) = '1';
    wait for 1 us;
    report "AXI_COUNTS," & natural'image(echo_writes) & "," & natural'image(echo_reads);
    std.env.finish;
  end process;

end architecture;
"""
path.write_text(source.split(anchor, 1)[0] + connection, encoding="utf-8")
