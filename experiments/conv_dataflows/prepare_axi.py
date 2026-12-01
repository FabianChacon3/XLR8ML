"""Stage the 8x4 convolution strip behind the tested NEORV32 XBUS–AXI target."""
import argparse
from pathlib import Path
from shutil import copy2
import subprocess
import sys


def update(source, old, new):
    if source.count(old) != 1:
        raise ValueError(f"Expected one RTL anchor: {old}")
    return source.replace(old, new)


def prepare_packed_conv(source):
    """Adapt the GEMM packed-output pipeline to 32 strip results and four channels."""
    replacements = (
        ("  constant packed_result_bytes_c : natural := 16;",
         "  constant packed_result_bytes_c : natural := 32;"),
        ("  constant channel_count_c : natural := 16;",
         "  constant channel_count_c : natural := 4;"),
        ("  signal quant_group : natural range 0 to 3;\n", ""),
        ("  signal packed_index, requant_index : unsigned(3 downto 0);",
         "  signal packed_index, requant_index : unsigned(4 downto 0);"),
        ("    if PACKED_INT8 and address(31 downto 9) = base_addr_c(31 downto 9) and address(8) = '1' then",
         "    if PACKED_INT8 and address(31 downto 11) = base_addr_c(31 downto 11) and address(10) = '1' then"),
        ("    type result_words_t is array (0 to 15) of int32_t;",
         "    type result_words_t is array (0 to 31) of int32_t;"),
        ("    channel <= quant_group * 4 + to_integer(packed_index(1 downto 0));",
         "    channel <= to_integer(packed_index(1 downto 0));"),
        ("    requantizer : entity work.xlr8ml_vww_requant\n      port map (",
         "    requantizer : entity work.xlr8ml_vww_requant\n"
         "      generic map (INDEX_WIDTH => 5)\n      port map ("),
        ("      quant_group      <= 0;\n", ""),
        ("          if packed_index = 15 then", "          if packed_index = 31 then"),
        ("          if requant_index = 15 then", "          if requant_index = 31 then"),
        ("          if PACKED_INT8 and araddr(8) = '1' then",
         "          if PACKED_INT8 and araddr(10) = '1' then"),
        ("          elsif PACKED_INT8 and stored_addr(8) = '1' then",
         "          elsif PACKED_INT8 and stored_addr(10) = '1' then"),
        ("            elsif offset < 16#40# then\n              quant_bias(offset / 4) <= signed(stored_data);",
         "            elsif offset >= 16#400# and offset < 16#440# then\n"
         "              quant_bias((offset - 16#400#) / 4) <= signed(stored_data);"),
        ("            elsif offset < 16#80# then\n"
         "              quant_multiplier((offset - 16#40#) / 4) <= signed(stored_data);",
         "            elsif offset < 16#480# then\n"
         "              quant_multiplier((offset - 16#440#) / 4) <= signed(stored_data);"),
        ("            elsif offset < quant_global_offset_c then\n"
         "              if signed(stored_data) >= -31 and signed(stored_data) <= 30 then\n"
         "                quant_shift((offset - 16#80#) / 4) <= to_integer(signed(stored_data));",
         "            elsif offset < 16#4c0# then\n"
         "              if signed(stored_data) >= -31 and signed(stored_data) <= 30 then\n"
         "                quant_shift((offset - 16#480#) / 4) <= to_integer(signed(stored_data));"),
        ("            elsif offset = quant_global_offset_c and signed(stored_data(15 downto 8)) <=",
         "            elsif offset = 16#4c0# and signed(stored_data(15 downto 8)) <="),
        ("              if PACKED_INT8 then\n"
         "                quant_group <= to_integer(unsigned(stored_data(2 downto 1)));\n"
         "              end if;\n", ""),
    )
    for old, new in replacements:
        source = update(source, old, new)
    return source


def prepare_conv_target(source):
    """Expose the validated packed strip as an AXI target for the integrated SoC."""
    source = update(source, "library neorv32;\nuse neorv32.neorv32_package.all;\n\n", "")
    source = update(source, "-- AXI register target for the 4x4 GEMM tile at reduction depths 4 and 8.",
                    "-- AXI target for the 8x4 VWW 3x3 strip with packed INT8 output.")
    source = update(source, "entity xlr8ml_axi_gemm is", "entity xlr8ml_axi_conv_target is")
    source = update(source, "architecture model of xlr8ml_axi_gemm is",
                    "architecture model of xlr8ml_axi_conv_target is")
    source = update(source,
        "    xbus_req_i : in  xbus_req_t;\n"
        "    xbus_rsp_o : out xbus_rsp_t;",
        "    awaddr   : in  std_logic_vector(31 downto 0);\n"
        "    awlen    : in  std_logic_vector(7 downto 0);\n"
        "    awsize   : in  std_logic_vector(2 downto 0);\n"
        "    awvalid  : in  std_logic;\n"
        "    awready  : out std_logic;\n"
        "    wdata    : in  std_logic_vector(31 downto 0);\n"
        "    wstrb    : in  std_logic_vector(3 downto 0);\n"
        "    wlast    : in  std_logic;\n"
        "    wvalid   : in  std_logic;\n"
        "    wready   : out std_logic;\n"
        "    araddr   : in  std_logic_vector(31 downto 0);\n"
        "    arlen    : in  std_logic_vector(7 downto 0);\n"
        "    arsize   : in  std_logic_vector(2 downto 0);\n"
        "    arvalid  : in  std_logic;\n"
        "    arready  : out std_logic;\n"
        "    rdata    : out std_logic_vector(31 downto 0);\n"
        "    rresp    : out std_logic_vector(1 downto 0);\n"
        "    rvalid   : out std_logic;\n"
        "    rready   : in  std_logic;\n"
        "    bresp    : out std_logic_vector(1 downto 0);\n"
        "    bvalid   : out std_logic;\n"
        "    bready   : in  std_logic;")
    source = update(source,
        "  signal awaddr, wdata, araddr, rdata : std_logic_vector(31 downto 0);\n"
        "  signal awlen, arlen : std_logic_vector(7 downto 0);\n"
        "  signal awsize, arsize : std_logic_vector(2 downto 0);\n"
        "  signal wstrb : std_logic_vector(3 downto 0);\n"
        "  signal bresp, rresp : std_logic_vector(1 downto 0);\n"
        "  signal awvalid, awready, wvalid, wready, wlast : std_logic;\n"
        "  signal bvalid, bready, arvalid, arready, rvalid, rready : std_logic;\n\n", "")
    bridge = source.index("  bridge_inst : entity neorv32.xbus2axi4_bridge")
    array = source.index("  array_inst : conv_dataflow_tile", bridge)
    return source[:bridge] + source[array:]


def prepare(project, work, neo, flow, transport=False, window_feeder=False, vww=False,
            packed_int8=False):
    experiment = Path(__file__).resolve().parent
    runner = project / "experiments/axi_gemm"
    core = neo / "rtl/core"
    copy2(work / "firmware/neorv32_imem_image.vhd", core)
    original = (runner / "xlr8ml_axi_gemm.vhd").read_text(encoding="utf-8")
    b_offset, c_offset, activation_bytes = (0x250, 0x370, 576) if window_feeder else (0x100, 0x300, 240)
    if vww:
        b_offset, c_offset, activation_bytes = 0x100, 0x300, 216
    channels, stride = (3, 2) if vww else (8, 1)
    weight_bytes = 3 * 3 * channels * 4
    source = update(original,
        "  constant b_offset_c : natural := 8 * K_DEPTH;\n"
        "  constant c_offset_c : natural := 16 * K_DEPTH;\n"
        "  constant operand_bytes_c : natural := 4 * K_DEPTH;\n"
        "  constant result_bytes_c : natural := 64;",
        f"  constant b_offset_c : natural := 16#{b_offset:x}#;\n"
        f"  constant c_offset_c : natural := 16#{c_offset:x}#;\n"
        f"  constant activation_bytes_c : natural := {activation_bytes};\n"
        f"  constant operand_bytes_c : natural := {weight_bytes};\n"
        "  constant result_bytes_c : natural := 128;")
    anchor = source.index("  component systolic4x4_os is")
    end = source.index("  signal core_reset", anchor)
    source = source[:anchor] + f"""  component conv_dataflow_tile is
    generic (FLOW : integer := 0; LANES : integer := 8;
             OUTPUT_CHANNELS : integer := 4; INPUT_CHANNELS : integer := 8;
             FILTER : integer := 3; WINDOW_FEEDER : integer := 0; STRIDE : integer := 1);
    port (
      clk, reset, start : in std_logic;
      activations : in std_logic_vector({8 * activation_bytes - 1} downto 0);
      expanded_windows : in std_logic;
      weights : in std_logic_vector({8 * weight_bytes - 1} downto 0);
      busy, done : out std_logic;
      results : out std_logic_vector(1023 downto 0)
    );
  end component;

""" + source[end:]
    source = update(source, "  signal tile_a, tile_b : std_logic_vector(8*operand_bytes_c-1 downto 0);",
                    "  signal tile_a : std_logic_vector(8*activation_bytes_c-1 downto 0);\n"
                    "  signal tile_b : std_logic_vector(8*operand_bytes_c-1 downto 0);")
    source = update(source, "signal tile_c : std_logic_vector(511 downto 0);",
                    "signal tile_c : std_logic_vector(8*result_bytes_c-1 downto 0);")
    address_bits = 11 if packed_int8 else 10
    source = update(source,
        "    if address(31 downto 8) /= base_addr_c(31 downto 8)\n"
        "       or (K_DEPTH = 4 and address(7) = '1') then",
        f"    if address(31 downto {address_bits}) /= base_addr_c(31 downto {address_bits}) then")
    source = update(source, "unsigned(address(7 downto 0))",
                    f"unsigned(address({address_bits - 1} downto 0))")
    source = update(source, "variable offset : natural range 0 to 255;",
                    f"variable offset : natural range 0 to {2 ** address_bits - 1};")
    source = update(source, "  array_inst : systolic4x4_os\n    generic map (K => K_DEPTH)",
                    f"  array_inst : conv_dataflow_tile\n"
                    f"    generic map (FLOW => {flow}, LANES => 8, OUTPUT_CHANNELS => 4,\n"
                    f"                 INPUT_CHANNELS => {channels}, FILTER => 3,\n"
                    f"                 WINDOW_FEEDER => {int(window_feeder)}, STRIDE => {stride})")
    for old, new in (("matrix_a =>", "activations =>"), ("matrix_b =>", "weights =>"), ("matrix_c =>", "results =>")):
        source = update(source, old, new)
    expanded = "expanded_windows" if window_feeder else "'0'"
    source = update(source, "      activations => tile_a,",
                    f"      activations => tile_a,\n      expanded_windows => {expanded},")
    if window_feeder:
        source = update(source, "  signal core_reset", "  signal expanded_windows : std_logic;\n  signal core_reset")
        source = update(source, "      tile_a           <=", "      expanded_windows <= '0';\n      tile_a           <=")
        source = update(source, "              core_start <= '1';",
                        "              expanded_windows <= stored_data(1);\n              core_start <= '1';")
    source = update(source, "offset < a_offset_c + operand_bytes_c", "offset < a_offset_c + activation_bytes_c")
    source = update(source, "            -- All B banks are aligned to the operand size in bytes.\n"
                            "            word_lsb := (offset mod operand_bytes_c) * 8;",
                    "            word_lsb := (offset - b_offset_c) * 8;")
    # This derivative has a single B buffer. Keep the existing VWW bench generic binding.
    source = update(source, "  type weight_banks_t is array (0 to 3) of std_logic_vector(8*operand_bytes_c-1 downto 0);\n"
                            "  signal weight_banks : weight_banks_t;\n"
                            "  signal selected_b : natural range 0 to 3;\n", "")
    source = update(source, "    if RESIDENT_B then\n      case offset is\n"
                            "        when 16#60# to 16#7f# => return 1;\n"
                            "        when 16#c0# to 16#df# => return 2;\n"
                            "        when 16#e0# to 16#ff# => return 3;\n"
                            "        when others => null;\n      end case;\n    end if;\n", "")
    source = update(source, "  assert not RESIDENT_B or K_DEPTH = 8\n"
                            '    report "Resident weights require the K_DEPTH=8 register map."\n'
                            "    severity failure;\n\n  tile_b <= weight_banks(selected_b);",
                    '  assert not RESIDENT_B report "The strip uses one weight buffer." severity failure;')
    source = update(source, "      weight_banks     <= (others => (others => '0'));\n"
                            "      selected_b       <= 0;", "      tile_b           <= (others => '0');")
    source = update(source, "              if RESIDENT_B then\n"
                            "                -- The array samples the selected bank with core_start on the next edge.\n"
                            "                selected_b <= to_integer(unsigned(stored_data(2 downto 1)));\n"
                            "              end if;\n", "")
    source = update(source, "weight_banks(weight_bank)(byte_lsb + 7 downto byte_lsb)",
                    "tile_b(byte_lsb + 7 downto byte_lsb)")
    if packed_int8:
        source = prepare_packed_conv(source)
        (neo / "sim/xlr8ml_axi_conv_target.vhd").write_text(
            prepare_conv_target(source), encoding="utf-8", newline="\n")
    (neo / "sim/xlr8ml_axi_gemm.vhd").write_text(source, encoding="utf-8", newline="\n")
    copy2(runner / "xlr8ml_vww_requant.vhd", neo / "sim")
    bench = neo / "sim/neorv32_tb.vhd"
    bench_args = [sys.executable, str(runner / "prepare_testbench.py"), str(bench), "vww"]
    if packed_int8:
        bench_args.append("packed-int8")
    subprocess.run(bench_args, check=True)
    if transport:
        # Keep every other SoC setting identical to the original 3x3 benchmark.
        dma_enable = f"    {'IO_DMA_EN':<20}=> "
        source = update(bench.read_text(encoding="utf-8"), dma_enable + "false,", dma_enable + "true,")
        bench.write_text(source, encoding="utf-8", newline="\n")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("project", type=Path)
    parser.add_argument("work", type=Path)
    parser.add_argument("neo", type=Path)
    parser.add_argument("flow", type=int, choices=(0, 1, 2))
    parser.add_argument("--transport", action="store_true")
    parser.add_argument("--window-feeder", action="store_true")
    parser.add_argument("--vww", action="store_true")
    parser.add_argument("--packed-int8", action="store_true")
    args = parser.parse_args()
    if args.window_feeder and (args.flow != 0 or args.transport):
        parser.error("--window-feeder requires standalone OS comparison without DMA")
    if args.vww and not args.window_feeder:
        parser.error("--vww requires --window-feeder")
    if args.packed_int8 and not args.vww:
        parser.error("--packed-int8 requires --vww and --window-feeder on OS")
    prepare(args.project, args.work, args.neo, args.flow, args.transport, args.window_feeder, args.vww,
            args.packed_int8)
