"""Connect the second DMEM port in the extracted NEORV32 6232d44c sources."""

import argparse
from pathlib import Path


def replace_once(source, anchor, replacement):
    if source.count(anchor) != 1:
        raise ValueError(f"Expected a single occurrence of {anchor!r}")
    return source.replace(anchor, replacement)


PORTS = """    spad_en_i    : in  std_logic;
    spad_addr_i  : in  std_logic_vector(13 downto 0);
    spad_wstrb_i : in  std_logic_vector(3 downto 0);
    spad_wdata_i : in  std_logic_vector(31 downto 0);
    spad_rdata_o : out std_logic_vector(31 downto 0);
"""

LINK = """      spad_en_i    => spad_en_i,
      spad_addr_i  => spad_addr_i,
      spad_wstrb_i => spad_wstrb_i,
      spad_wdata_i => spad_wdata_i,
      spad_rdata_o => spad_rdata_o,
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("vendor_rtl", type=Path)
    parser.add_argument("board_top", type=Path)
    parser.add_argument("output_top", type=Path)
    args = parser.parse_args()

    core_top = args.vendor_rtl / "core/neorv32_top.vhd"
    wrapper = args.vendor_rtl / "system_integration/neorv32_vivado_ip.vhd"
    core = replace_once(core_top.read_text(encoding="utf-8"), "\n  port (\n", "\n  port (\n" + PORTS)
    core = replace_once(core, "dmem_inst: neorv32_dmem -- component declaration in package file",
                        "dmem_inst: entity neorv32.xlr8ml_shared_dmem")
    dmem_request = "        req_addr_i => dmem_req.addr,\n"
    dmem_link = "".join("  " + line for line in LINK.splitlines(keepends=True))
    core = replace_once(core, dmem_request, dmem_link + dmem_request)

    ip = replace_once(wrapper.read_text(encoding="utf-8"), "\n  port (\n", "\n  port (\n" + PORTS)
    reset = "    rstn_i         => std_ulogic(resetn),\n"
    ip_link = "".join(line[2:] for line in LINK.splitlines(keepends=True))
    ip = replace_once(ip, reset, reset + ip_link)

    board = args.board_top.read_text(encoding="utf-8")
    board_link = LINK.replace("=> spad_en_i", "=> spad_en")
    for signal in ("addr", "wstrb", "wdata", "rdata"):
        suffix = "o" if signal == "rdata" else "i"
        board_link = board_link.replace(f"=> spad_{signal}_{suffix}", f"=> spad_{signal}")
    clock = "      clk => clk_0, resetn => resetn,\n      dmi_req_op_i"
    board = replace_once(board, clock, board_link + clock)

    core_top.write_text(core, encoding="utf-8")
    wrapper.write_text(ip, encoding="utf-8")
    args.output_top.write_text(board, encoding="utf-8")


if __name__ == "__main__":
    main()
