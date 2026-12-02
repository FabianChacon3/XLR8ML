library ieee;
use ieee.std_logic_1164.all;

entity xlr8ml_board_tb is
  generic (
    K_DEPTH : positive := 8;
    PACKED_INT8 : boolean := false;
    CONV_PACKED : boolean := false;
    AFIB_1D : boolean := false
  );
end entity;

architecture sim of xlr8ml_board_tb is
  signal clk : std_logic := '0';
  signal resetn : std_logic := '0';
begin
  clk <= not clk after 5 ns;
  resetn <= '1' after 200 ns;
  dut : entity work.xlr8ml_nexys_top
    generic map (K_DEPTH => K_DEPTH, PACKED_INT8 => PACKED_INT8, CONV_PACKED => CONV_PACKED, AFIB_1D => AFIB_1D)
    port map (clk_0 => clk, resetn_0 => resetn, uart0_rxd_i_0 => '1', uart0_txd_o_0 => open);
end architecture;

