library ieee;
use ieee.std_logic_1164.all;

entity xlr8ml_board_tb is
  generic (
    K_DEPTH         : positive := 8;
    PACKED_INT8     : boolean  := false;
    CONV_PACKED     : boolean  := false;
    AFIB_1D         : boolean  := false;
    AFIB_LANES      : positive := 16;
    AFIB_OUT_CH     : positive := 2;
    AFIB_PIPE_DSP   : natural  := 0;
    AFIB_VEC_EN     : boolean  := false;
    AFIB_SCRATCHPAD : boolean  := false;
    CFU_EN          : boolean  := false;
    REPORT_MS       : positive := 7
  );
end entity;

architecture sim of xlr8ml_board_tb is
  signal clk : std_logic := '0';
  signal resetn : std_logic := '0';
begin
  clk <= not clk after 5 ns;
  resetn <= '1' after 200 ns;
  dut : entity work.xlr8ml_nexys_top
    generic map (
      K_DEPTH         => K_DEPTH,
      PACKED_INT8     => PACKED_INT8,
      CONV_PACKED     => CONV_PACKED,
      AFIB_1D         => AFIB_1D,
      AFIB_LANES      => AFIB_LANES,
      AFIB_OUT_CH     => AFIB_OUT_CH,
      AFIB_PIPE_DSP   => AFIB_PIPE_DSP,
      AFIB_VEC_EN     => AFIB_VEC_EN,
      AFIB_SCRATCHPAD => AFIB_SCRATCHPAD,
      CFU_EN          => CFU_EN
    )
    port map (clk_0 => clk, resetn_0 => resetn, uart0_rxd_i_0 => '1', uart0_txd_o_0 => open);

  report_counters : process
  begin
    wait for REPORT_MS * 1 ms;
    report "AFIB_RTL_COUNTS," &
      natural'image(<<signal dut.c1d_writes : natural>>) & "," &
      natural'image(<<signal dut.c1d_reads : natural>>);
    report "AFIB_RTL_DIAG," &
      natural'image(<<signal dut.c1d_layers : natural>>) & "," &
      natural'image(<<signal dut.c1d_tiles : natural>>) & "," &
      natural'image(<<signal dut.c1d_autotile_cycles : natural>>) & "," &
      natural'image(<<signal dut.c1d_compute_cycles : natural>>) & "," &
      natural'image(<<signal dut.c1d_requant_cycles : natural>>) & "," &
      natural'image(<<signal dut.c1d_spad_in_cycles : natural>>) & "," &
      natural'image(<<signal dut.c1d_spad_out_cycles : natural>>) & "," &
      natural'image(<<signal dut.c1d_weight_dma_cycles : natural>>) & "," &
      natural'image(<<signal dut.c1d_vd_total_cycles : natural>>) & "," &
      natural'image(<<signal dut.c1d_w_srv_cycles : natural>>) & "," &
      natural'image(<<signal dut.c1d_r_srv_cycles : natural>>);
    wait;
  end process;
end architecture;
