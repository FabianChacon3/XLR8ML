"""Stage the same word echo target on the two simulated interconnects."""
import argparse
from pathlib import Path
import re
import struct
import subprocess
import sys


def replace(text, old, new):
    if text.count(old) != 1:
        raise ValueError(f"Expected one anchor: {old}")
    return text.replace(old, new)


def words(path):
    binary = path.read_bytes()
    return [f"{value:08x}" for (value,) in struct.iter_unpack("<I", binary + bytes(-len(binary) % 4))]


def shared_target(project, stage):
    target = (project / "board/neorv32_bringup/xlr8ml_axi_echo_target.vhd").read_text(encoding="utf-8")
    target = replace(target, '  constant base_addr_c : std_logic_vector(31 downto 0) := x"F0001000";\n', "")
    target = replace(target, "address(31 downto 10) /= base_addr_c(31 downto 10)",
                     'address(31 downto 11) /= "111100000000000000010" and\n       address(31 downto 11) /= "000100000000000000000"')
    target = replace(target, "if read_response = okay_c then",
                     "if read_response = okay_c and araddr(10) = '0' then")
    target = replace(target, "if stored_wlast = '1' then",
                     """if stored_wlast = '1' and stored_addr(10) = '1' then
            if stored_addr(9 downto 0) = "0000000000" and stored_strobe = "1111" then
              if stored_data = x"EC40D00E" then
                report "COMMON_COUNT," & natural'image(write_count_o) & "," & natural'image(read_count_o);
                std.env.finish;
              else
                report "COMMON_WORD," & to_hstring(stored_data);
              end if;
            else
              bresp <= slverr_c;
            end if;
          elsif stored_wlast = '1' then""")
    path = stage / "xlr8ml_axi_echo_target.vhd"
    path.write_text(target, encoding="utf-8", newline="\n")


def xsim_sources(stage, base):
    original = base / "fpga/pulpissimo/tcl/generated/compile.tcl"
    content = original.read_text(encoding="utf-8")
    root_match = re.search(r"^set ROOT \{([^}]+)\}$", content, re.M)
    if root_match is None:
        raise ValueError("Expected a variant produced by prepare_l2_24k.py.")
    root = Path(root_match[1])
    soc_sources = set()
    for token in set(re.findall(r"\$ROOT/[^ \n]+\.sv", content)):
        source = root / token.removeprefix("$ROOT/")
        if source.name == "soc_clk_rst_gen.sv":
            soc_sources.add(source.parent.parent)
        original_sv = source.read_text(encoding="utf-8")
        fixed, _ = re.subn(r"(?m)^([ \t]*)default disable iff\b[^\n;]*;[ \t]*$",
                           r"\1// XSim runs with concurrent assertions disabled.", original_sv)
        if source.name == "hwpe_ctrl_interfaces.sv":
            fixed = replace(fixed, "timeunit 1ps;\ntimeprecision 1ps;", "\x60timescale 1ps/1ps")
        if fixed != original_sv:
            copy = stage / ("xsim_" + source.name)
            if copy.exists():
                raise ValueError(f"Duplicate simulator source basename: {copy.name}")
            copy.write_text(fixed, encoding="utf-8", newline="\n")
            content = replace(content, token, "{" + copy.as_posix() + "}")
    soc_rtl, = soc_sources
    freq_meter = soc_rtl / "components/freq_meter.sv"
    if not freq_meter.is_file():
        raise FileNotFoundError(freq_meter)
    content += "\nadd_files -norecurse {" + freq_meter.as_posix() + "}\n"
    (stage / "pulp_compile.tcl").write_text(content, encoding="utf-8", newline="\n")

    wrapper = (base / "fpga/pulpissimo-nexys/rtl/xilinx_pulpissimo.v").read_text(encoding="utf-8")
    wrapper = replace(wrapper, "  localparam CORE_TYPE", "  wire trst_inactive = 1'b1;\n  localparam CORE_TYPE")
    wrapper = replace(wrapper, ".pad_jtag_trst(1'b1)", ".pad_jtag_trst(trst_inactive)")
    (stage / "xilinx_pulpissimo_xsim.v").write_text(wrapper, encoding="utf-8", newline="\n")


def pulp(stage, base, firmware):
    xsim_sources(stage, base)
    source = (base / "overlay/pulp_soc.sv").read_text(encoding="utf-8")
    begin = source.index("  \x60AXI_ASSIGN_TO_REQ(src_req,s_data_out_bus)")
    end = source.index("    //********************* SOC L2 RAM", begin)
    source = source[:begin] + """
    pulp_echo_link echo (.clk(s_soc_clk), .resetn(s_rstn_cluster_sync_soc), .bus(s_data_out_bus));

    // The standalone simulation terminates the outgoing AXI plug before the cluster CDC.
    assign async_data_master_aw_wptr_o = '0;
    assign async_data_master_aw_data_o = '0;
    assign async_data_master_w_wptr_o = '0;
    assign async_data_master_w_data_o = '0;
    assign async_data_master_ar_wptr_o = '0;
    assign async_data_master_ar_data_o = '0;
    assign async_data_master_b_rptr_o = '0;
    assign async_data_master_r_rptr_o = '0;

""" + source[end:]
    (stage / "pulp_soc_echo.sv").write_text(source, encoding="utf-8", newline="\n")
    (stage / "pulpissimo.hex").write_text("@00000020\n" + "\n".join(words(firmware)) + "\n", encoding="ascii")


def neorv(project, stage, core, firmware):
    bench = core / "sim/neorv32_tb.vhd"
    for experiment in ("axi_echo", "axi_dma_probe"):
        subprocess.run([sys.executable, str(project / "experiments" / experiment / "prepare_testbench.py"),
                        str(bench)], check=True)
    bench.write_text(replace(bench.read_text(encoding="utf-8"), "    IO_DMA_EN           => true,",
                             "    IO_DMA_EN           => false,"), encoding="utf-8", newline="\n")
    bridge = (project / "experiments/axi_echo/xlr8ml_axi_echo.vhd").read_text(encoding="utf-8")
    bridge = bridge[:bridge.index("  awready <=")] + """
  target_inst : entity work.xlr8ml_axi_echo_target
    port map (
      clk => clk, resetn => resetn,
      awaddr => awaddr, awlen => awlen, awsize => awsize, awvalid => awvalid, awready => awready,
      wdata => wdata, wstrb => wstrb, wlast => wlast, wvalid => wvalid, wready => wready,
      araddr => araddr, arlen => arlen, arsize => arsize, arvalid => arvalid, arready => arready,
      rdata => rdata, rresp => rresp, rvalid => rvalid, rready => rready,
      bresp => bresp, bvalid => bvalid, bready => bready,
      write_count_o => write_count_o, read_count_o => read_count_o
    );
end architecture;
"""
    (core / "sim/xlr8ml_axi_echo.vhd").write_text(bridge, encoding="utf-8", newline="\n")
    (core / "sim/xlr8ml_axi_echo_target.vhd").write_bytes((stage / "xlr8ml_axi_echo_target.vhd").read_bytes())
    image = words(firmware)
    data = ',\n'.join(f'    x"{word}"' for word in image)
    (core / "rtl/core/neorv32_imem_image.vhd").write_text(f"""library ieee;
use ieee.std_logic_1164.all;

package neorv32_imem_image is
  type rom_t is array (0 to {len(image) - 1}) of std_ulogic_vector(31 downto 0);
  constant image_size_c : natural := {firmware.stat().st_size};
  constant image_data_c : rom_t := (
{data}
  );
end package;
""", encoding="ascii", newline="\n")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("project", type=Path)
    parser.add_argument("stage", type=Path)
    parser.add_argument("neorv", type=Path)
    parser.add_argument("--pulp-variant", type=Path)
    args = parser.parse_args()
    shared_target(args.project, args.stage)
    if args.pulp_variant:
        pulp(args.stage, args.pulp_variant, args.stage / "firmware_out/pulpissimo.bin")
    neorv(args.project, args.stage, args.neorv, args.stage / "firmware_out/neorv32.bin")

