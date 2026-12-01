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


def prepare(project, work, neo, flow, transport=False, window_feeder=False, vww=False):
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
    source = update(source,
        "    if address(31 downto 8) /= base_addr_c(31 downto 8)\n"
        "       or (K_DEPTH = 4 and address(7) = '1') then",
        "    if address(31 downto 10) /= base_addr_c(31 downto 10) then")
    source = update(source, "unsigned(address(7 downto 0))", "unsigned(address(9 downto 0))")
    source = update(source, "variable offset : natural range 0 to 255;", "variable offset : natural range 0 to 1023;")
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
    (neo / "sim/xlr8ml_axi_gemm.vhd").write_text(source, encoding="utf-8", newline="\n")
    copy2(runner / "xlr8ml_vww_requant.vhd", neo / "sim")
    bench = neo / "sim/neorv32_tb.vhd"
    subprocess.run([sys.executable, str(runner / "prepare_testbench.py"), str(bench), "vww"], check=True)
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
    args = parser.parse_args()
    if args.window_feeder and (args.flow != 0 or args.transport):
        parser.error("--window-feeder requires standalone OS comparison without DMA")
    if args.vww and not args.window_feeder:
        parser.error("--vww requires --window-feeder")
    prepare(args.project, args.work, args.neo, args.flow, args.transport, args.window_feeder, args.vww)
