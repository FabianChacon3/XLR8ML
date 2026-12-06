"""Wire the unused AFib echo slot to the DDR2 DMA in a simulation-only top."""
import sys
from pathlib import Path
from importlib import import_module

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "afib_scratchpad"))
replace_once = import_module("prepare-scratchpad").replace_once

source = Path(sys.argv[1])
top = source.read_text(encoding="utf-8")

# (Host AXI signal, direction at the SoC boundary, width, internal signal.)
ports = [
    ("awaddr", "out", 32, "m_awaddr"), ("araddr", "out", 32, "m_araddr"),
    ("wdata", "out", 32, "m_wdata"), ("wstrb", "out", 4, "m_wstrb"),
    ("awlen", "out", 8, "m_awlen"), ("arlen", "out", 8, "m_arlen"),
    ("awsize", "out", 3, "m_awsize"), ("arsize", "out", 3, "m_arsize"),
    ("wlast", "out", 1, "m_wlast"),
    ("rdata", "in", 32, "echo_rdata"),
    ("rresp", "in", 2, "echo_rresp"), ("bresp", "in", 2, "echo_bresp"),
]
for channel in ("aw", "ar", "w", "r", "b"):
    for handshake in ("valid", "ready"):
        signal = channel + handshake
        output = (channel in ("aw", "ar", "w")) == (handshake == "valid")
        ports.append((signal, "out" if output else "in", 1, f"echo_{signal}"))

outer = """    mode_i : in std_logic_vector(1 downto 0);
    gpio_o : out std_logic_vector(31 downto 0);
    dmem_ready_o : out std_logic;
    dmem_we_i : in std_logic;
    dmem_addr_i : in std_logic_vector(13 downto 0);
    dmem_wdata_i : in std_logic_vector(31 downto 0);
"""
wiring = """  -- Conv1D has priority. The DMA holds its beat while port B is in use.
  dmem_ready_o <= not spad_en;
  shared_spad_en <= spad_en or dmem_we_i;
  shared_spad_addr <= dmem_addr_i when dmem_we_i = '1' else spad_addr;
  shared_spad_wstrb <= "1111" when dmem_we_i = '1' else spad_wstrb;
  shared_spad_wdata <= dmem_wdata_i when dmem_we_i = '1' else spad_wdata;
"""
for name, direction, width, inner in ports:
    signal_type = "std_logic" if width == 1 else f"std_logic_vector({width - 1} downto 0)"
    outer += f"    ddr_{name} : {direction} {signal_type};\n"
    left, right = (f"ddr_{name}", inner) if direction == "out" else (inner, f"ddr_{name}")
    wiring += f"  {left} <= {right};\n"

top = replace_once(top, "  port (\n", "  port (\n" + outer)
top = replace_once(top, "  signal spad_en : std_logic;", """  signal spad_en, shared_spad_en : std_logic;
  signal shared_spad_addr : std_logic_vector(13 downto 0);
  signal shared_spad_wstrb : std_logic_vector(3 downto 0);
  signal shared_spad_wdata : std_logic_vector(31 downto 0);""")
for port in ("en", "addr", "wstrb", "wdata"):
    pin = f"spad_{port}_i"
    top = replace_once(top, f"{pin:<13}=> spad_{port},", f"{pin:<13}=> shared_spad_{port},")
for before, after in [
    ("AFIB_1D       : boolean  := false", "AFIB_1D       : boolean  := true"),
    ("AFIB_LANES    : positive := 16", "AFIB_LANES    : positive := 32"),
    ("AFIB_PIPE_DSP : natural  := 0", "AFIB_PIPE_DSP : natural  := 1"),
    ("AFIB_VEC_EN   : boolean  := false", "AFIB_VEC_EN   : boolean  := true"),
    ("AFIB_SCRATCHPAD : boolean := false", "AFIB_SCRATCHPAD : boolean := true"),
]:
    top = replace_once(top, before, after)
for channel in ("aw", "ar"):
    top = replace_once(
        top, f"{channel}_echo <= '0' when AFIB_1D else echo_selected(m_{channel}addr);",
        f'{channel}_echo <= \'1\' when m_{channel}addr(31 downto 16) = x"E000" else \'0\';',
    )
top = replace_once(top, "CLOCK_FREQUENCY => 100_000_000,", "CLOCK_FREQUENCY => 81_250_000,")
top = replace_once(top, "IO_CFS_EN => false, IO_UART0_EN => true",
                   "IO_CFS_EN => false, IO_UART0_EN => true,\n"
                   "      IO_GPIO_EN => true, IO_GPIO_IN_NUM => 2, IO_GPIO_OUT_NUM => 32")
top = replace_once(top, "uart0_txd_o => uart0_txd_o_0",
                   "uart0_txd_o => uart0_txd_o_0, gpio_i => mode_i, gpio_o => gpio_o")

start = top.index("  echo_ram : entity work.xlr8ml_axi_echo_target")
end = top.index("    );", start) + len("    );")
source.write_text(top[:start] + wiring + top[end:], encoding="utf-8")
