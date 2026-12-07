library ieee;
use ieee.std_logic_1164.all;

library xpm;
use xpm.vcomponents.all;

entity xlr8ml_shared_dmem is
  generic (
    AWIDTH : natural;
    OUTREG : boolean
  );
  port (
    clk_i        : in  std_logic;
    req_addr_i   : in  std_logic_vector(31 downto 0);
    req_data_i   : in  std_logic_vector(31 downto 0);
    req_ben_i    : in  std_logic_vector(3 downto 0);
    req_stb_i    : in  std_logic;
    req_rw_i     : in  std_logic;
    rsp_data_o   : out std_logic_vector(31 downto 0);
    rsp_ack_o    : out std_logic;
    spad_en_i    : in  std_logic;
    spad_addr_i  : in  std_logic_vector(13 downto 0);
    spad_wstrb_i : in  std_logic_vector(3 downto 0);
    spad_wdata_i : in  std_logic_vector(31 downto 0);
    spad_rdata_o : out std_logic_vector(31 downto 0)
  );
end entity;

architecture rtl of xlr8ml_shared_dmem is
  signal cpu_addr : std_logic_vector(13 downto 0);
  signal cpu_rdata : std_logic_vector(31 downto 0);
  signal cpu_wstrb : std_logic_vector(3 downto 0);
  signal cpu_ack, cpu_read : std_logic;

begin
  assert AWIDTH = 16 and not OUTREG report "Shared DMEM requires 64 KiB and one-cycle reads" severity failure;
  cpu_addr <= req_addr_i(15 downto 2);
  cpu_wstrb <= req_ben_i when req_rw_i = '1' else "0000";

  ram : xpm_memory_tdpram
    generic map (
      ADDR_WIDTH_A => 14, ADDR_WIDTH_B => 14,
      BYTE_WRITE_WIDTH_A => 8, BYTE_WRITE_WIDTH_B => 8,
      MEMORY_SIZE => 64 * 1024 * 8,
      READ_DATA_WIDTH_A => 32, READ_DATA_WIDTH_B => 32,
      WRITE_DATA_WIDTH_A => 32, WRITE_DATA_WIDTH_B => 32,
      READ_LATENCY_A => 1, READ_LATENCY_B => 1,
      CLOCKING_MODE => "common_clock", MEMORY_PRIMITIVE => "block",
      WRITE_MODE_A => "no_change", WRITE_MODE_B => "no_change",
      USE_MEM_INIT => 0, MESSAGE_CONTROL => 0
    )
    port map (
      clka => clk_i, clkb => clk_i, ena => req_stb_i, enb => spad_en_i,
      addra => cpu_addr, addrb => spad_addr_i, wea => cpu_wstrb, web => spad_wstrb_i,
      dina => req_data_i, dinb => spad_wdata_i, douta => cpu_rdata, doutb => spad_rdata_o,
      rsta => '0', rstb => '0', regcea => '1', regceb => '1', sleep => '0',
      injectsbiterra => '0', injectsbiterrb => '0', injectdbiterra => '0', injectdbiterrb => '0',
      sbiterra => open, sbiterrb => open, dbiterra => open, dbiterrb => open
    );

  process(clk_i)
  begin
    if rising_edge(clk_i) then
      cpu_ack <= req_stb_i;
      cpu_read <= req_stb_i and not req_rw_i;
      -- synthesis translate_off
      assert not (req_stb_i = '1' and spad_en_i = '1' and cpu_addr = spad_addr_i and
                  (cpu_wstrb /= "0000" or spad_wstrb_i /= "0000"))
        report "CPU and accelerator accessed the same scratchpad word during a write" severity failure;
      -- synthesis translate_on
    end if;
  end process;
  rsp_ack_o <= cpu_ack;
  rsp_data_o <= cpu_rdata when cpu_read = '1' else (others => '0');
end architecture;
