library ieee;
use ieee.std_logic_1164.all;

entity tb_neorv32_explore is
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
end entity;

architecture sim of tb_neorv32_explore is
  signal clk    : std_logic := '0';
  signal resetn : std_logic := '0';
begin
  clk <= not clk after 5 ns; -- 100 MHz
  resetn <= '1' after 200 ns;

  dut : entity work.xlr8ml_neorv32_explore_top
    generic map (
      ISA_C         => ISA_C,
      ISA_M         => ISA_M,
      ISA_Zba       => ISA_Zba,
      ISA_Zbb       => ISA_Zbb,
      ISA_Zicond    => ISA_Zicond,
      ISA_Zfinx     => ISA_Zfinx,
      ISA_Xcfu      => ISA_Xcfu,
      FAST_MUL      => FAST_MUL,
      FAST_MUL_REGS => FAST_MUL_REGS,
      FAST_SHIFT    => FAST_SHIFT
    )
    port map (
      clk_0         => clk,
      resetn_0      => resetn,
      uart0_rxd_i_0 => '1',
      uart0_txd_o_0 => open
    );
end architecture;
