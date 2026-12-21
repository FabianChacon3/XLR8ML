"""Stage xlr8ml_nexys_top.vhd for the integrated dual-clock DDR2 MIG + CDC SoC."""
import sys
from pathlib import Path
from importlib import import_module

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "afib_vec_transport"))
replace_once = import_module("prepare-scratchpad").replace_once

src = Path(sys.argv[1])
top = src.read_text(encoding="utf-8")

# Reuse prepare_cnn1.py ports, and add spad_busy_o for safe CDC drain arbitration.
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "ddr2_burst_dma"))
# Apply identical transformations directly so we control spad_busy_o and keep 100 MHz clock!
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
    spad_busy_o : out std_logic;
    dmem_we_i : in std_logic;
    dmem_addr_i : in std_logic_vector(13 downto 0);
    dmem_wdata_i : in std_logic_vector(31 downto 0);
"""
wiring = """  -- Conv1D/VDMEM has priority on Port B; CDC drain waits when spad_en='1'.
  spad_busy_o <= spad_en;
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
    ("CFU_EN        : boolean  := false", "CFU_EN        : boolean  := true"),
]:
    top = replace_once(top, before, after)
for channel in ("aw", "ar"):
    top = replace_once(
        top, f"{channel}_echo <= '0' when AFIB_1D else echo_selected(m_{channel}addr);",
        f'{channel}_echo <= \'1\' when m_{channel}addr(31 downto 16) = x"E000" else \'0\';',
    )
top = replace_once(top, "IO_CFS_EN => false, IO_UART0_EN => true",
                   "IO_CFS_EN => false, IO_UART0_EN => true,\n"
                   "      IO_GPIO_EN => true, IO_GPIO_IN_NUM => 2, IO_GPIO_OUT_NUM => 32")
top = replace_once(top, "uart0_txd_o => uart0_txd_o_0",
                   "uart0_txd_o => uart0_txd_o_0, gpio_i => mode_i, gpio_o => gpio_o")

start = top.index("  echo_ram : entity work.xlr8ml_axi_echo_target")
end = top.index("    );", start) + len("    );")
src.write_text(top[:start] + wiring + top[end:], encoding="utf-8")
