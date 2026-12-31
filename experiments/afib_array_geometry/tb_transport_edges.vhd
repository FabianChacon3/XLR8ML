library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.env.all;

library neorv32;

entity tb_vec_dmem_edges is
  generic (LANES : positive := 32; CHANNELS : positive := 2);
end entity;

architecture sim of tb_vec_dmem_edges is
  constant clk_period_c : time := 10 ns;
  constant base_c       : unsigned(31 downto 0) := x"F0000000";
  constant reg_vec_a_c      : unsigned(31 downto 0) := x"F0000100";
  constant reg_vec_b_c      : unsigned(31 downto 0) := x"F0000104";
  constant reg_vec_preact_c : unsigned(31 downto 0) := x"F0000114";
  constant reg_vd_src_a_c   : unsigned(31 downto 0) := x"F0000120";
  constant reg_vd_src_b_c   : unsigned(31 downto 0) := x"F0000124";
  constant reg_vd_dst_c     : unsigned(31 downto 0) := x"F0000128";
  constant reg_vd_ctrl_c    : unsigned(31 downto 0) := x"F000012C";
  constant reg_vd_cyc_c     : unsigned(31 downto 0) := x"F0000130";
  constant reg_qbias_c      : unsigned(31 downto 0) := x"F0000400";
  constant reg_qmult_c      : unsigned(31 downto 0) := x"F0000440";
  constant reg_qshift_c     : unsigned(31 downto 0) := x"F0000480";
  constant reg_qglob_c      : unsigned(31 downto 0) := x"F00004C0";

  signal clk    : std_logic := '0';
  signal resetn : std_logic := '0';

  signal req_addr  : std_logic_vector(31 downto 0) := (others => '0');
  signal req_data  : std_logic_vector(31 downto 0) := (others => '0');
  signal req_ben   : std_logic_vector(3 downto 0) := (others => '0');
  signal req_stb   : std_logic := '0';
  signal req_rw    : std_logic := '0';
  signal rsp_data  : std_logic_vector(31 downto 0);
  signal rsp_ack   : std_logic;

  signal spad_en    : std_logic;
  signal spad_addr  : std_logic_vector(13 downto 0);
  signal spad_wstrb : std_logic_vector(3 downto 0);
  signal spad_wdata : std_logic_vector(31 downto 0);
  signal spad_rdata : std_logic_vector(31 downto 0);

  signal awaddr  : std_logic_vector(31 downto 0) := (others => '0');
  signal awlen   : std_logic_vector(7 downto 0) := (others => '0');
  signal awsize  : std_logic_vector(2 downto 0) := "010";
  signal awvalid : std_logic := '0';
  signal awready : std_logic;
  signal wdata   : std_logic_vector(31 downto 0) := (others => '0');
  signal wstrb   : std_logic_vector(3 downto 0) := "1111";
  signal wlast   : std_logic := '1';
  signal wvalid  : std_logic := '0';
  signal wready  : std_logic;
  signal araddr  : std_logic_vector(31 downto 0) := (others => '0');
  signal arlen   : std_logic_vector(7 downto 0) := (others => '0');
  signal arsize  : std_logic_vector(2 downto 0) := "010";
  signal arvalid : std_logic := '0';
  signal arready : std_logic;
  signal rdata   : std_logic_vector(31 downto 0);
  signal rresp   : std_logic_vector(1 downto 0);
  signal rvalid  : std_logic;
  signal rready  : std_logic := '0';
  signal bresp   : std_logic_vector(1 downto 0);
  signal bvalid  : std_logic;
  signal bready  : std_logic := '0';

  signal wr_cnt, rd_cnt : natural;

  type byte_arr_t is array (0 to 127) of std_logic_vector(7 downto 0);
  type int_arr_t is array (natural range <>) of natural;
  constant test_lens_c : int_arr_t := (1, 2, 3, 4, 5, 6, 7, 8, 9, 15, 16, 17, 33);

  function ref_resadd_byte(a_b, b_b : std_logic_vector(7 downto 0)) return std_logic_vector is
    variable a_i, b_i, prod : signed(15 downto 0);
    variable q : signed(9 downto 0);
    variable inc : std_logic;
  begin
    a_i  := resize(signed(a_b), 16);
    b_i  := resize(signed(b_b), 16);
    prod := shift_left(a_i + b_i, 6) + shift_left(a_i - b_i, 2) + (a_i - b_i);
    if prod(15) = '1' then
      if prod(6) = '1' and prod(5 downto 0) /= "000000" then
        inc := '1';
      else
        inc := '0';
      end if;
    else
      inc := prod(6);
    end if;
    q := resize(shift_right(prod, 7), 10);
    if inc = '1' then
      q := q + 1;
    end if;
    if q < -128 then
      return x"80";
    elsif q > 127 then
      return x"7f";
    else
      return std_logic_vector(resize(q, 8));
    end if;
  end function;

  function ref_max_byte(a_b, b_b : std_logic_vector(7 downto 0)) return std_logic_vector is
  begin
    if signed(b_b) > signed(a_b) then
      return b_b;
    end if;
    return a_b;
  end function;

  function ref_avg_byte(a_b, b_b : std_logic_vector(7 downto 0)) return std_logic_vector is
    variable s : integer;
  begin
    s := to_integer(signed(a_b)) + to_integer(signed(b_b));
    return std_logic_vector(to_signed(s / 2, 8));
  end function;

  function gen_test_byte(idx : natural; seed : natural) return std_logic_vector is
    variable special : integer;
  begin
    case (idx + seed) mod 11 is
      when 0 => special := -128;
      when 1 => special := -127;
      when 2 => special := -1;
      when 3 => special := 0;
      when 4 => special := 1;
      when 5 => special := 126;
      when 6 => special := 127;
      when 7 => special := -65;
      when 8 => special := 63;
      when 9 => special := -3;
      when others => special := ((idx * 37 + seed * 19) mod 255) - 128;
    end case;
    return std_logic_vector(to_signed(special, 8));
  end function;
begin
  clk <= not clk after clk_period_c / 2;

  dmem_inst : entity neorv32.xlr8ml_shared_dmem
    generic map (AWIDTH => 16, OUTREG => false)
    port map (
      clk_i        => clk,
      req_addr_i   => req_addr,
      req_data_i   => req_data,
      req_ben_i    => req_ben,
      req_stb_i    => req_stb,
      req_rw_i     => req_rw,
      rsp_data_o   => rsp_data,
      rsp_ack_o    => rsp_ack,
      spad_en_i    => spad_en,
      spad_addr_i  => spad_addr,
      spad_wstrb_i => spad_wstrb,
      spad_wdata_i => spad_wdata,
      spad_rdata_o => spad_rdata
    );

  dut : entity work.xlr8ml_axi_conv1d_target
    generic map (
      AFIB_LANES      => LANES,
      AFIB_OUT_CH     => CHANNELS,
      AFIB_PIPE_DSP   => 1,
      AFIB_VEC_EN     => true,
      AFIB_SCRATCHPAD => true
    )
    port map (
      spad_en_o     => spad_en,
      spad_addr_o   => spad_addr,
      spad_wstrb_o  => spad_wstrb,
      spad_wdata_o  => spad_wdata,
      spad_rdata_i  => spad_rdata,
      clk           => clk,
      resetn        => resetn,
      awaddr        => awaddr,
      awlen         => awlen,
      awsize        => awsize,
      awvalid       => awvalid,
      awready       => awready,
      wdata         => wdata,
      wstrb         => wstrb,
      wlast         => wlast,
      wvalid        => wvalid,
      wready        => wready,
      araddr        => araddr,
      arlen         => arlen,
      arsize        => arsize,
      arvalid       => arvalid,
      arready       => arready,
      rdata         => rdata,
      rresp         => rresp,
      rvalid        => rvalid,
      rready        => rready,
      bresp         => bresp,
      bvalid        => bvalid,
      bready        => bready,
      write_count_o => wr_cnt,
      read_count_o  => rd_cnt
    );

  stim : process
    procedure dmem_write_word(byte_addr : natural; val : std_logic_vector(31 downto 0)) is
    begin
      req_addr <= std_logic_vector(to_unsigned(byte_addr, 32));
      req_data <= val;
      req_ben  <= "1111";
      req_rw   <= '1';
      req_stb  <= '1';
      wait until rising_edge(clk);
      req_stb <= '0';
      req_rw  <= '0';
      wait until rising_edge(clk);
    end procedure;

    procedure dmem_read_word(byte_addr : natural; val : out std_logic_vector(31 downto 0)) is
    begin
      req_addr <= std_logic_vector(to_unsigned(byte_addr, 32));
      req_ben  <= "0000";
      req_rw   <= '0';
      req_stb  <= '1';
      wait until rising_edge(clk);
      req_stb <= '0';
      wait until rising_edge(clk);
      val := rsp_data;
    end procedure;

    procedure dmem_write_bytes(base_off : natural; data : byte_arr_t; nbytes : natural) is
      variable w : std_logic_vector(31 downto 0);
      variable nwords : natural := (nbytes + 3) / 4;
    begin
      for wi in 0 to nwords - 1 loop
        w := (others => '0');
        for bi in 0 to 3 loop
          if wi * 4 + bi < nbytes then
            w(8*bi + 7 downto 8*bi) := data(wi * 4 + bi);
          else
            w(8*bi + 7 downto 8*bi) := x"5A";
          end if;
        end loop;
        dmem_write_word(base_off + wi * 4, w);
      end loop;
    end procedure;

    procedure axi_write_expect(addr : unsigned(31 downto 0); val : std_logic_vector(31 downto 0); exp_resp : std_logic_vector(1 downto 0)) is
    begin
      awaddr  <= std_logic_vector(addr);
      awvalid <= '1';
      wdata   <= val;
      wstrb   <= "1111";
      wlast   <= '1';
      wvalid  <= '1';
      bready  <= '1';
      loop
        wait until rising_edge(clk);
        if awready = '1' then awvalid <= '0'; end if;
        if wready  = '1' then wvalid  <= '0'; end if;
        exit when awvalid = '0' and wvalid = '0';
      end loop;
      while bvalid = '0' loop
        wait until rising_edge(clk);
      end loop;
      assert bresp = exp_resp
        report "AXI write resp mismatch at 0x" & to_hstring(addr) &
               " got=" & to_string(bresp) & " exp=" & to_string(exp_resp)
        severity failure;
      bready <= '0';
      wait until rising_edge(clk);
    end procedure;

    procedure axi_read_expect(addr : unsigned(31 downto 0); val : out std_logic_vector(31 downto 0); exp_resp : std_logic_vector(1 downto 0)) is
    begin
      araddr  <= std_logic_vector(addr);
      arvalid <= '1';
      rready  <= '1';
      loop
        wait until rising_edge(clk);
        exit when arready = '1';
      end loop;
      arvalid <= '0';
      while rvalid = '0' loop
        wait until rising_edge(clk);
      end loop;
      assert rresp = exp_resp
        report "AXI read resp mismatch at 0x" & to_hstring(addr)
        severity failure;
      val := rdata;
      rready <= '0';
      wait until rising_edge(clk);
    end procedure;

    procedure wait_vdmem_done(cyc_out : out natural) is
      variable st, cyc : std_logic_vector(31 downto 0);
      variable polls : natural := 0;
    begin
      loop
        axi_read_expect(reg_vd_ctrl_c, st, "00");
        exit when st(0) = '1';
        polls := polls + 1;
        assert polls < 2000 report "VDMEM poll timeout" severity failure;
      end loop;
      axi_read_expect(reg_vd_cyc_c, cyc, "00");
      cyc_out := to_integer(unsigned(cyc));
    end procedure;

    variable a_buf, b_buf, exp_buf : byte_arr_t;
    variable word_v, mmio_v : std_logic_vector(31 downto 0);
    variable cyc_v : natural;
    variable total_cases : natural := 0;
    variable total_bytes : natural := 0;
    variable len_in, len_out, out_bytes, check_words : natural;
    variable b_got, b_exp : std_logic_vector(7 downto 0);
    variable ctrl_v : unsigned(31 downto 0);
  begin
    resetn <= '0';
    for i in 0 to 4 loop
      wait until rising_edge(clk);
    end loop;
    resetn <= '1';
    for i in 0 to 2 loop
      wait until rising_edge(clk);
    end loop;

    -- Configure requant parameters for PreAct ReLU tests (2 channels)
    axi_write_expect(reg_qbias_c,      std_logic_vector(to_signed(317, 32)), "00");
    axi_write_expect(reg_qbias_c + 4,  std_logic_vector(to_signed(-512, 32)), "00");
    axi_write_expect(reg_qmult_c,      x"5A3C1234", "00");
    axi_write_expect(reg_qmult_c + 4,  x"4789ABCD", "00");
    axi_write_expect(reg_qshift_c,     std_logic_vector(to_signed(-6, 32)), "00");
    axi_write_expect(reg_qshift_c + 4, std_logic_vector(to_signed(-8, 32)), "00");
    axi_write_expect(reg_qglob_c,      x"007F0000", "00"); -- min=0, max=127, zero=0

    -- 1. RESIDUAL_ADD across all edge lengths (tails 1..3, odd/even, extreme values)
    for ti in test_lens_c'range loop
      len_in := test_lens_c(ti);
      for i in 0 to len_in - 1 loop
        a_buf(i) := gen_test_byte(i, 1 + ti);
        b_buf(i) := gen_test_byte(i, 7 + ti);
        exp_buf(i) := ref_resadd_byte(a_buf(i), b_buf(i));
      end loop;
      dmem_write_bytes(16#0100#, a_buf, len_in);
      dmem_write_bytes(16#0200#, b_buf, len_in);
      check_words := (len_in + 3) / 4 + 2;
      for wi in 0 to check_words - 1 loop
        dmem_write_word(16#0300# + wi * 4, x"A5A5A5A5");
      end loop;

      axi_write_expect(reg_vd_src_a_c, x"80000100", "00");
      axi_write_expect(reg_vd_src_b_c, x"80000200", "00");
      axi_write_expect(reg_vd_dst_c,   x"80000300", "00");
      ctrl_v := to_unsigned(1, 32) or shift_left(to_unsigned(len_in, 32), 8);
      axi_write_expect(reg_vd_ctrl_c, std_logic_vector(ctrl_v), "00");
      wait_vdmem_done(cyc_v);
      assert cyc_v > 0 report "RESIDUAL_ADD cycles=0" severity failure;

      for wi in 0 to check_words - 1 loop
        dmem_read_word(16#0300# + wi * 4, word_v);
        for bi in 0 to 3 loop
          b_got := word_v(8*bi + 7 downto 8*bi);
          if wi * 4 + bi < len_in then
            b_exp := exp_buf(wi * 4 + bi);
            assert b_got = b_exp
              report "RESIDUAL_ADD mismatch len=" & natural'image(len_in) &
                     " byte=" & natural'image(wi*4+bi) &
                     " got=" & to_hstring(b_got) & " exp=" & to_hstring(b_exp)
              severity failure;
            total_bytes := total_bytes + 1;
          else
            assert b_got = x"A5"
              report "RESIDUAL_ADD canary clobbered len=" & natural'image(len_in) &
                     " byte=" & natural'image(wi*4+bi) & " got=" & to_hstring(b_got)
              severity failure;
          end if;
        end loop;
      end loop;
      total_cases := total_cases + 1;
    end loop;

    -- 2. PREACT_RELU (2-ch) across all edge lengths (tails 1..3, odd/even), cross-checked against MMIO REG_VEC_PREACT
    for ti in test_lens_c'range loop
      len_in := test_lens_c(ti);
      for i in 0 to len_in - 1 loop
        a_buf(i) := gen_test_byte(i, 3 + ti);
      end loop;
      dmem_write_bytes(16#0100#, a_buf, len_in);
      -- Compute reference using MMIO REG_VEC_PREACT word by word
      for wi in 0 to (len_in + 3) / 4 - 1 loop
        dmem_read_word(16#0100# + wi * 4, word_v);
        axi_write_expect(reg_vec_preact_c, word_v, "00");
        axi_read_expect(reg_vec_preact_c, mmio_v, "00");
        for bi in 0 to 3 loop
          if wi * 4 + bi < len_in then
            exp_buf(wi * 4 + bi) := mmio_v(8*bi + 7 downto 8*bi);
          end if;
        end loop;
      end loop;

      check_words := (len_in + 3) / 4 + 2;
      for wi in 0 to check_words - 1 loop
        dmem_write_word(16#0400# + wi * 4, x"A5A5A5A5");
      end loop;

      axi_write_expect(reg_vd_src_a_c, x"80000100", "00");
      axi_write_expect(reg_vd_dst_c,   x"80000400", "00");
      ctrl_v := to_unsigned(0, 32) or shift_left(to_unsigned(len_in, 32), 8);
      axi_write_expect(reg_vd_ctrl_c, std_logic_vector(ctrl_v), "00");
      wait_vdmem_done(cyc_v);
      assert cyc_v > 0 report "PREACT_RELU cycles=0" severity failure;

      for wi in 0 to check_words - 1 loop
        dmem_read_word(16#0400# + wi * 4, word_v);
        for bi in 0 to 3 loop
          b_got := word_v(8*bi + 7 downto 8*bi);
          if wi * 4 + bi < len_in then
            b_exp := exp_buf(wi * 4 + bi);
            assert b_got = b_exp
              report "PREACT_RELU mismatch len=" & natural'image(len_in) &
                     " byte=" & natural'image(wi*4+bi) &
                     " got=" & to_hstring(b_got) & " exp=" & to_hstring(b_exp)
              severity failure;
            total_bytes := total_bytes + 1;
          else
            assert b_got = x"A5"
              report "PREACT_RELU canary clobbered len=" & natural'image(len_in) &
                     " byte=" & natural'image(wi*4+bi) & " got=" & to_hstring(b_got)
              severity failure;
          end if;
        end loop;
      end loop;
      total_cases := total_cases + 1;
    end loop;

    -- 3 & 4. MAXPOOL_2CH and AVGPOOL_2CH for stride=1 and stride=2 across all odd/even lengths
    for op_i in 2 to 3 loop
      for stride_i in 1 to 2 loop
        for ti in test_lens_c'range loop
          len_in := test_lens_c(ti);
          for i in 0 to 2 * len_in - 1 loop
            a_buf(i) := gen_test_byte(i, op_i * 5 + stride_i * 3 + ti);
          end loop;
          len_out := (len_in + stride_i - 1) / stride_i;
          out_bytes := 2 * len_out;
          for pos in 0 to len_out - 1 loop
            if pos * stride_i + 1 < len_in then
              for c in 0 to 1 loop
                if op_i = 2 then
                  exp_buf(pos * 2 + c) := ref_max_byte(a_buf((pos * stride_i) * 2 + c), a_buf((pos * stride_i + 1) * 2 + c));
                else
                  exp_buf(pos * 2 + c) := ref_avg_byte(a_buf((pos * stride_i) * 2 + c), a_buf((pos * stride_i + 1) * 2 + c));
                end if;
              end loop;
            else
              exp_buf(pos * 2)     := a_buf((pos * stride_i) * 2);
              exp_buf(pos * 2 + 1) := a_buf((pos * stride_i) * 2 + 1);
            end if;
          end loop;

          dmem_write_bytes(16#0100#, a_buf, 2 * len_in);
          check_words := (out_bytes + 3) / 4 + 2;
          for wi in 0 to check_words - 1 loop
            dmem_write_word(16#0500# + wi * 4, x"A5A5A5A5");
          end loop;

          axi_write_expect(reg_vd_src_a_c, x"80000100", "00");
          axi_write_expect(reg_vd_dst_c,   x"80000500", "00");
          ctrl_v := to_unsigned(op_i, 32) or shift_left(to_unsigned(len_in, 32), 8);
          if stride_i = 2 then
            ctrl_v := ctrl_v or to_unsigned(8, 32);
          end if;
          axi_write_expect(reg_vd_ctrl_c, std_logic_vector(ctrl_v), "00");
          wait_vdmem_done(cyc_v);
          assert cyc_v > 0 report "POOL cycles=0" severity failure;

          for wi in 0 to check_words - 1 loop
            dmem_read_word(16#0500# + wi * 4, word_v);
            for bi in 0 to 3 loop
              b_got := word_v(8*bi + 7 downto 8*bi);
              if wi * 4 + bi < out_bytes then
                b_exp := exp_buf(wi * 4 + bi);
                assert b_got = b_exp
                  report "POOL mismatch op=" & natural'image(op_i) & " stride=" & natural'image(stride_i) &
                         " len=" & natural'image(len_in) & " byte=" & natural'image(wi*4+bi) &
                         " got=" & to_hstring(b_got) & " exp=" & to_hstring(b_exp)
                  severity failure;
                total_bytes := total_bytes + 1;
              else
                assert b_got = x"A5"
                  report "POOL canary clobbered op=" & natural'image(op_i) & " stride=" & natural'image(stride_i) &
                         " len=" & natural'image(len_in) & " byte=" & natural'image(wi*4+bi) &
                         " got=" & to_hstring(b_got)
                  severity failure;
              end if;
            end loop;
          end loop;
          total_cases := total_cases + 1;
        end loop;
      end loop;
    end loop;

    -- 5. Boundary / invalid parameter SLVERR checks
    axi_write_expect(reg_vd_src_a_c, x"80000101", "10"); -- unaligned
    axi_write_expect(reg_vd_dst_c,   x"90000100", "10"); -- outside DMEM
    axi_write_expect(reg_vd_src_a_c, x"80000100", "00");
    axi_write_expect(reg_vd_dst_c,   x"80000500", "00");
    axi_write_expect(reg_vd_ctrl_c,  x"00000001", "10"); -- count=0
    axi_write_expect(reg_vd_ctrl_c,  x"00000404", "10"); -- invalid op=4
    axi_write_expect(reg_vd_dst_c,   x"8000FFFC", "00");
    axi_write_expect(reg_vd_ctrl_c,  x"00000801", "10"); -- out of DMEM upper bound
    total_cases := total_cases + 5;


    -- Complete Auto-Tile layers with canaries, channel-dependent weights and biases.
    for length_i in 0 to 6 loop
      case length_i is
        when 0 => len_in := 1;
        when 1 => len_in := 15;
        when 2 => len_in := 16;
        when 3 => len_in := 17;
        when 4 => len_in := 31;
        when 5 => len_in := 32;
        when others => len_in := 33;
      end case;
      for cout_log in 1 to 4 loop
        for stride_i in 1 to 2 loop
          len_out := (len_in + stride_i - 1) / stride_i;
          for i in 0 to len_in - 1 loop
            a_buf(i) := std_logic_vector(to_signed((i mod 5)-2, 8));
          end loop;
          dmem_write_bytes(16#1000#, a_buf, len_in);
          for oc in 0 to 2**cout_log - 1 loop
            b_buf(oc) := std_logic_vector(to_signed(oc + 1, 8));
            axi_write_expect(reg_qbias_c + oc*4, std_logic_vector(to_signed(oc-7,32)), "00");
            axi_write_expect(reg_qmult_c + oc*4, x"40000000", "00");
            axi_write_expect(reg_qshift_c + oc*4, x"00000001", "00");
          end loop;
          dmem_write_bytes(16#2000#, b_buf, 2**cout_log);
          out_bytes := len_out * 2**cout_log;
          for wi in 0 to (out_bytes+3)/4 loop
            dmem_write_word(16#3000# + wi*4, x"A5A5A5A5");
          end loop;
          axi_write_expect(reg_qglob_c, x"007F8000", "00");
          ctrl_v := shift_left(to_unsigned(len_in,32),12) or to_unsigned(cout_log*8,32);
          if stride_i = 2 then ctrl_v := ctrl_v or to_unsigned(64,32); end if;
          axi_write_expect(base_c+12, std_logic_vector(ctrl_v), "00");
          axi_write_expect(base_c+16, x"80001000", "00");
          axi_write_expect(base_c+20, x"80003000", "00");
          axi_write_expect(base_c+28, x"80002000", "00");
          axi_write_expect(base_c+24, x"0000000F", "00");
          for poll in 0 to 10000 loop
            axi_read_expect(base_c+4, mmio_v, "00");
            exit when mmio_v(0)='1';
            assert poll<10000 report "Conv timeout" severity failure;
          end loop;
          for wi in 0 to (out_bytes+3)/4 loop
            dmem_read_word(16#3000# + wi*4, word_v);
            for bi in 0 to 3 loop
              b_got := word_v(bi*8+7 downto bi*8);
              if wi*4+bi < out_bytes then
                b_exp := std_logic_vector(to_signed(
                  ((((wi*4+bi)/(2**cout_log))*stride_i) mod 5 - 2) *
                  ((wi*4+bi) mod (2**cout_log)+1) + (wi*4+bi) mod (2**cout_log) - 7, 8));
              else b_exp := x"A5";
              end if;
              assert b_got=b_exp report "Conv output/canary mismatch length=" & natural'image(len_in) &
                " cout_log=" & natural'image(cout_log) & " offset=" & natural'image(wi*4+bi)
                severity failure;
            end loop;
          end loop;
        end loop;
      end loop;
    end loop;
    report "CONV_DMEM_EDGES_PASS,56";
    report "VEC_DMEM_EDGES_PASS," & natural'image(total_cases) & "," & natural'image(total_bytes);
    stop;
  end process;
end architecture;
