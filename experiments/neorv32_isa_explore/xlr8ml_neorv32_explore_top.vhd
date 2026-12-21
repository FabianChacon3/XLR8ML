library ieee;
use ieee.std_logic_1164.all;

library neorv32;

entity xlr8ml_neorv32_explore_top is
  generic (
    ISA_C         : boolean              := false;
    ISA_M         : boolean              := false;
    ISA_Zba       : boolean              := false;
    ISA_Zbb       : boolean              := false;
    ISA_Zicond    : boolean              := false;
    ISA_Zfinx     : boolean              := false;
    ISA_Xcfu      : boolean              := false;
    FAST_MUL      : boolean              := false;
    FAST_MUL_REGS : natural range 1 to 3 := 1;
    FAST_SHIFT    : boolean              := false
  );
  port (
    clk_0         : in  std_logic;
    resetn_0      : in  std_logic;
    uart0_rxd_i_0 : in  std_logic;
    uart0_txd_o_0 : out std_logic
  );
end entity;

architecture rtl of xlr8ml_neorv32_explore_top is
  signal reset_sync : std_logic_vector(1 downto 0) := (others => '0');
  attribute ASYNC_REG : string;
  attribute ASYNC_REG of reset_sync : signal is "TRUE";
  signal resetn : std_logic;
begin
  synchronize_reset : process(clk_0, resetn_0)
  begin
    if resetn_0 = '0' then
      reset_sync <= (others => '0');
    elsif rising_edge(clk_0) then
      reset_sync <= reset_sync(0) & '1';
    end if;
  end process;
  resetn <= reset_sync(1);

  soc : entity neorv32.neorv32_vivado_ip
    generic map (
      CLOCK_FREQUENCY   => 100_000_000,
      BOOT_MODE_SELECT  => 2,
      IMEM_EN           => true,
      IMEM_SIZE         => 65536,
      DMEM_EN           => true,
      DMEM_SIZE         => 65536,
      RISCV_ISA_C       => ISA_C,
      RISCV_ISA_M       => ISA_M,
      RISCV_ISA_Zba     => ISA_Zba,
      RISCV_ISA_Zbb     => ISA_Zbb,
      RISCV_ISA_Zicond  => ISA_Zicond,
      RISCV_ISA_Zfinx   => ISA_Zfinx,
      RISCV_ISA_Zicntr  => true,
      RISCV_ISA_Xcfu    => ISA_Xcfu,
      CPU_FAST_MUL_EN   => FAST_MUL,
      CPU_FAST_MUL_REGS => FAST_MUL_REGS,
      CPU_FAST_SHIFT_EN => FAST_SHIFT,
      ICACHE_EN         => false,
      DCACHE_EN         => false,
      XBUS_EN           => false,
      IO_CFS_EN         => false,
      IO_UART0_EN       => true
    )
    port map (
      clk            => clk_0,
      resetn         => resetn,
      dmi_req_op_i   => (others => '0'),
      dmi_req_addr_i => (others => '0'),
      uart0_rxd_i    => uart0_rxd_i_0,
      uart0_ctsn_i   => '0',
      uart0_txd_o    => uart0_txd_o_0,
      m_axi_rresp    => (others => '0'),
      m_axi_rlast    => '0',
      m_axi_bresp    => (others => '0')
    );
end architecture;
