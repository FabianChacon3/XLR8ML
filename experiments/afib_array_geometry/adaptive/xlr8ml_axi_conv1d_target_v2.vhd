library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- AXI4 target for the 1D sliding-window Conv1D engine (parameterized LANES x OUT_CH) + optional SIMD Vec/Pool engine.
entity xlr8ml_axi_conv1d_target is
  generic (
    AFIB_LANES    : positive := 32;
    GROUP_WRITES : boolean := false;
    AFIB_OUT_CH   : positive := 2;
    AFIB_PIPE_DSP : natural  := 0;
    AFIB_VEC_EN   : boolean  := false;
    AFIB_SCRATCHPAD : boolean := false
  );
  port (
    spad_en_o    : out std_logic := '0';
    spad_addr_o  : out std_logic_vector(13 downto 0) := (others => '0');
    spad_wstrb_o : out std_logic_vector(3 downto 0) := (others => '0');
    spad_wdata_o : out std_logic_vector(31 downto 0) := (others => '0');
    spad_rdata_i : in  std_logic_vector(31 downto 0) := (others => '0');
    clk        : in  std_ulogic;
    resetn     : in  std_ulogic;
    awaddr     : in  std_logic_vector(31 downto 0);
    awlen      : in  std_logic_vector(7 downto 0);
    awsize     : in  std_logic_vector(2 downto 0);
    awvalid    : in  std_logic;
    awready    : out std_logic;
    wdata      : in  std_logic_vector(31 downto 0);
    wstrb      : in  std_logic_vector(3 downto 0);
    wlast      : in  std_logic;
    wvalid     : in  std_logic;
    wready     : out std_logic;
    araddr     : in  std_logic_vector(31 downto 0);
    arlen      : in  std_logic_vector(7 downto 0);
    arsize     : in  std_logic_vector(2 downto 0);
    arvalid    : in  std_logic;
    arready    : out std_logic;
    rdata      : out std_logic_vector(31 downto 0);
    rresp      : out std_logic_vector(1 downto 0);
    rvalid     : out std_logic;
    rready     : in  std_logic;
    bresp      : out std_logic_vector(1 downto 0);
    bvalid     : out std_logic;
    bready     : in  std_logic;
    write_count_o, read_count_o : out natural;
    tile_count_o, compute_cycles_o : out natural := 0;
    write_service_cycles_o, read_service_cycles_o : out natural := 0;
    requant_cycles_o : out natural := 0;
    spad_in_cycles_o : out natural := 0;
    spad_out_cycles_o : out natural := 0;
    layer_count_o    : out natural := 0;
    autotile_cycles_o : out natural := 0;
    weight_dma_cycles_o : out natural := 0;
    vd_total_cycles_o   : out natural := 0
  );
end entity;

architecture model of xlr8ml_axi_conv1d_target is
  constant base_addr_c : std_logic_vector(31 downto 0) := x"F0000000";
  constant okay_c   : std_logic_vector(1 downto 0) := "00";
  constant slverr_c : std_logic_vector(1 downto 0) := "10";
  constant decerr_c : std_logic_vector(1 downto 0) := "11";

  constant channel_count_c : natural := 16;
  constant result_count_c  : natural := AFIB_LANES * AFIB_OUT_CH;

  function log2_ceil(n : positive) return positive is
    variable v : natural := 1;
    variable p : positive := 1;
  begin
    while (2**v) < n loop
      v := v + 1;
    end loop;
    p := v;
    return p;
  end function;

  function select_ring_words(lanes : positive) return positive is
  begin
    if lanes > 0 then
      return 512;
    end if;
    return 256;
  end function;

  type vec_prod_t is array (0 to 3) of signed(17 downto 0);

  function vec_resadd_stage1(
    a_word, b_word : std_logic_vector(31 downto 0);
    w_a, w_b       : unsigned(7 downto 0)
  ) return vec_prod_t is
    variable p : vec_prod_t;
    variable a_i, b_i : signed(8 downto 0);
    variable wa_s, wb_s : signed(8 downto 0);
  begin
    wa_s := signed('0' & w_a);
    wb_s := signed('0' & w_b);
    for k in 0 to 3 loop
      a_i  := resize(signed(a_word(8*k+7 downto 8*k)), 9);
      b_i  := resize(signed(b_word(8*k+7 downto 8*k)), 9);
      p(k) := (wa_s * a_i) + (wb_s * b_i); -- (w_a*a + w_b*b) / 128, 0 DSPs (LUT mul)
    end loop;
    return p;
  end function;

  function vec_resadd_stage2(p : vec_prod_t) return std_logic_vector is
    variable res : std_logic_vector(31 downto 0);
    variable prod : signed(17 downto 0);
    variable q : signed(11 downto 0);
    variable inc : std_logic;
  begin
    for k in 0 to 3 loop
      prod := p(k);
      if prod(17) = '1' then
        if prod(6) = '1' and prod(5 downto 0) /= "000000" then
          inc := '1';
        else
          inc := '0';
        end if;
      else
        inc := prod(6);
      end if;
      q := resize(shift_right(prod, 7), 12);
      if inc = '1' then
        q := q + 1;
      end if;
      if q < -128 then
        res(8*k+7 downto 8*k) := x"80";
      elsif q > 127 then
        res(8*k+7 downto 8*k) := x"7f";
      else
        res(8*k+7 downto 8*k) := std_logic_vector(resize(q, 8));
      end if;
    end loop;
    return res;
  end function;

  function max2_hw(h0, h1 : std_logic_vector(15 downto 0)) return std_logic_vector is
    variable res : std_logic_vector(15 downto 0);
    variable a0, a1 : signed(7 downto 0);
  begin
    for c in 0 to 1 loop
      a0 := signed(h0(8*c+7 downto 8*c));
      a1 := signed(h1(8*c+7 downto 8*c));
      if a1 > a0 then
        res(8*c+7 downto 8*c) := std_logic_vector(a1);
      else
        res(8*c+7 downto 8*c) := std_logic_vector(a0);
      end if;
    end loop;
    return res;
  end function;

  function avg2_hw(h0, h1 : std_logic_vector(15 downto 0)) return std_logic_vector is
    variable res : std_logic_vector(15 downto 0);
    variable s : signed(8 downto 0);
  begin
    for c in 0 to 1 loop
      s := resize(signed(h0(8*c+7 downto 8*c)), 9) + resize(signed(h1(8*c+7 downto 8*c)), 9);
      if s(8) = '1' and s(0) = '1' then
        s := s + 1;
      end if;
      res(8*c+7 downto 8*c) := std_logic_vector(resize(shift_right(s, 1), 8));
    end loop;
    return res;
  end function;

  function pool2_hw(is_avg : std_logic; h0, h1 : std_logic_vector(15 downto 0)) return std_logic_vector is
  begin
    if is_avg = '1' then
      return avg2_hw(h0, h1);
    end if;
    return max2_hw(h0, h1);
  end function;

  function pool4_hw(is_avg : std_logic; w0, w1 : std_logic_vector(31 downto 0)) return std_logic_vector is
  begin
    return pool2_hw(is_avg, w0(31 downto 16), w1(31 downto 16)) &
           pool2_hw(is_avg, w0(15 downto 0), w1(15 downto 0));
  end function;

  function tail_wstrb(rem_bytes : natural) return std_logic_vector is
  begin
    if rem_bytes >= 4 then
      return "1111";
    elsif rem_bytes = 3 then
      return "0111";
    elsif rem_bytes = 2 then
      return "0011";
    elsif rem_bytes = 1 then
      return "0001";
    end if;
    return "0000";
  end function;

  constant index_width_c : positive := log2_ceil(result_count_c);
  constant req_words_c   : positive := result_count_c / 4;
  constant req_word_w_c  : positive := log2_ceil(req_words_c);
  constant ring_words_c  : positive := select_ring_words(AFIB_LANES);

  component conv1d_sliding_tile is
    generic (
      LANES        : integer := 16;
      OUT_CH       : integer := 2;
      RING_WORDS   : integer := 256;
      WEIGHT_WORDS : integer := 1024;
      PIPE_DSP     : integer := 0
    );
    port (
      clk, reset     : in  std_logic;
      cfg_write      : in  std_logic;
      cfg_cin_log2   : in  std_logic_vector(2 downto 0);
      cfg_cout_log2  : in  std_logic_vector(2 downto 0);
      cfg_stride2    : in  std_logic;
      cfg_kernel_m1  : in  std_logic_vector(3 downto 0);
      cfg_len_in     : in  std_logic_vector(11 downto 0);
      act_push       : in  std_logic;
      act_wdata      : in  std_logic_vector(31 downto 0);
      w_we           : in  std_logic;
      w_waddr        : in  std_logic_vector(9 downto 0);
      w_wdata        : in  std_logic_vector(31 downto 0);
      start          : in  std_logic;
      acc_clear      : in  std_logic;
      out_group      : in  std_logic_vector(2 downto 0);
      out_pos        : in  std_logic_vector(11 downto 0);
      busy, done     : out std_logic;
      results        : out std_logic_vector(32*result_count_c - 1 downto 0)
    );
  end component;

  signal active_lanes : positive range 16 to 32;
  signal active_out_ch : positive range 2 to 4;
  signal core_reset, core_start, core_acc_clear, core_busy, core_done : std_logic;
  signal cfg_write, act_push, w_we, w_we_mux : std_logic;
  signal cfg_cin_log2, cfg_cout_log2, core_out_group : std_logic_vector(2 downto 0);
  signal cfg_stride2 : std_logic;
  signal cfg_kernel_m1 : std_logic_vector(3 downto 0);
  signal cfg_len_in, core_out_pos : std_logic_vector(11 downto 0);
  signal w_waddr, w_waddr_mux : std_logic_vector(9 downto 0);
  signal core_wdata, w_wdata_mux : std_logic_vector(31 downto 0);
  signal tile_c : std_logic_vector(32*result_count_c - 1 downto 0);

  subtype int32_t is signed(31 downto 0);
  subtype int8_t  is signed(7 downto 0);
  type result_words_t is array (0 to result_count_c - 1) of int32_t;
  type int32_channels_t is array (0 to channel_count_c - 1) of int32_t;
  type shift_channels_t is array (0 to channel_count_c - 1) of integer range -31 to 30;
  signal result_words : result_words_t;
  signal quant_bias, quant_multiplier : int32_channels_t;
  signal quant_shift : shift_channels_t;
  signal quant_zero, quant_min, quant_max : int8_t;
  signal requant_en_r, requant_active, packing : std_logic;
  signal packed_index, requant_index : unsigned(index_width_c - 1 downto 0);
  signal packed_word_idx : unsigned(req_word_w_c - 1 downto 0);
  signal channel : natural range 0 to channel_count_c - 1;
  signal requant_valid : std_logic;
  signal requant_value, requant_value1, requant_value2, requant_value3 : int8_t;
  signal requant_valid1, requant_valid2, requant_valid3 : std_logic;
  signal requant_index1, requant_index2, requant_index3 : unsigned(req_word_w_c - 1 downto 0);
  signal requant_valid_i : std_logic;
  signal requant_index_i : unsigned(index_width_c - 1 downto 0);
  signal requant_raw_i   : signed(31 downto 0);
  signal pair_buffer : std_logic_vector(8*result_count_c - 1 downto 0);
  signal req_ch_two, req_ch_three : natural range 0 to channel_count_c - 1;
  signal packed_c : std_logic_vector(8*result_count_c - 1 downto 0);

  -- Optional streaming SIMD Vector & Pool accelerator registers (active only when AFIB_VEC_EN=true)
  signal vec_a_r, vec_b_r, vec_resadd_r : std_logic_vector(31 downto 0);
  signal vec_prod_r : vec_prod_t;
  attribute use_dsp : string;
  attribute use_dsp of vec_prod_r : signal is "no";
  signal vec_add_wa_r, vec_add_wb_r : unsigned(7 downto 0);
  signal vec_resadd_pipe : std_logic;
  signal pool_stride2_r, pool_phase_r : std_logic;
  signal pool_prev_r, pool_max_word, pool_avg_word : std_logic_vector(31 downto 0);
  signal pool_max_lo, pool_avg_lo : std_logic_vector(15 downto 0);
  signal vec_preact_in_r, vec_preact_out_r : std_logic_vector(31 downto 0);
  signal vec_preact_active, vec_preact_push, vec_preact_read_pending : std_logic;
  signal vec_preact_idx  : unsigned(1 downto 0);
  signal vec_preact_byte : signed(7 downto 0);
  signal vec_preact_raw  : signed(31 downto 0);

  -- Optional DMEM-backed +Vec engine (active when AFIB_VEC_EN=true and AFIB_SCRATCHPAD=true)
  type vd_state_t is (
    VD_IDLE,
    VD_RES_RD_A, VD_RES_RD_B, VD_RES_S1, VD_RES_MUL, VD_RES_S2, VD_RES_WR,
    VD_PA_PRIME, VD_PA_PRIME2, VD_PA_RUN,
    VD_P2_RD0, VD_P2_CAP0, VD_P2_CAP1, VD_P2_WR,
    VD_P1_PRIME, VD_P1_PRIME2, VD_P1_STEP, VD_P1_CAP, VD_P1_WR,
    VD_PM_RD0, VD_PM_CAP0, VD_PM_CAP1, VD_PM_WR, VD_PM_ZWR
  );
  signal vd_state : vd_state_t;
  signal vd_busy, vd_done, vd_flag, vd_zpad2x : std_logic;
  signal vd_op : std_logic_vector(1 downto 0);
  signal vd_pa_ch, vd_pa_ch_mask : unsigned(3 downto 0);
  signal vd_wps : unsigned(2 downto 0);
  signal vd_widx : unsigned(1 downto 0);
  signal vd_src_a_base, vd_src_b_base, vd_dst_base : unsigned(13 downto 0);
  signal vd_src_a, vd_src_b, vd_dst : unsigned(13 downto 0);
  signal vd_rem : natural range 0 to 65535;
  signal vd_wdata_r : std_logic_vector(31 downto 0);
  signal vd_wstrb_r : std_logic_vector(3 downto 0);
  signal vd_pa_active, vd_pa_push, vd_pa_rd_pending, vd_pa_wr_pending, vd_pa_last_wr : std_logic;
  signal vd_pa_in_rem, vd_pa_out_rem : natural range 0 to 65535;
  signal vd_pa_words_to_read : natural range 0 to 16384;
  signal vd_pa_next_word, vd_pa_out_buf : std_logic_vector(31 downto 0);
  signal vd_running_cycles, vd_cycles : unsigned(31 downto 0);
  signal vd_spad_en : std_logic;
  signal vd_spad_addr : std_logic_vector(13 downto 0);
  signal vd_spad_wstrb : std_logic_vector(3 downto 0);
  signal vd_pa_do_read : std_logic;

  signal operation_active, done_sticky, counting : std_logic;
  signal ring_push : std_logic;
  signal act_data : std_logic_vector(31 downto 0);
  signal req_ch_even, req_ch_odd : natural range 0 to channel_count_c - 1;
  signal drain_use_og : std_logic;
  signal spad_input_next, spad_output_next : unsigned(14 downto 0);
  signal spad_weight_base, at_w_addr, at_out_base : unsigned(13 downto 0);
  signal cfg_len_out_r : unsigned(12 downto 0);
  signal cfg_total_out_words_r, cfg_total_in_words_r : unsigned(14 downto 0);
  signal cfg_w_words_r : unsigned(11 downto 0);
  signal spad_inputs : natural range 0 to 127;
  signal spad_outputs, tile_out_steps, drain_out_steps, spad_out_step : natural range 0 to AFIB_LANES;
  signal spad_output_word : natural range 0 to (result_count_c - 1) / 4;
  signal spad_read_pending, spad_writing, spad_out_pending : std_logic;
  signal core_start_pending, core_done_pending : std_logic;
  type at_state_t is (AT_IDLE, AT_LOAD_W, AT_CALC, AT_LAUNCH, AT_WAIT_TILE);
  signal at_state : at_state_t;
  signal at_active, at_wall_active : std_logic;
  signal at_w_active, at_w_read_pending : std_logic;
  signal at_w_rem : natural range 0 to 1024;
  signal at_w_wr_idx : unsigned(9 downto 0);
  signal at_out_pos, at_len_out, at_need_end_r, drain_out_pos : unsigned(11 downto 0);
  signal at_pushed_words : unsigned(14 downto 0);
  signal at_og, drain_og : unsigned(2 downto 0);
  signal at_end_offset_r : unsigned(13 downto 0);
  signal at_valid_r : natural range 0 to AFIB_LANES;
  signal running_cycles, core_cycles : unsigned(31 downto 0);
  signal cycle_index, write_address_cycle, read_address_cycle : natural;

  signal address_pending, data_pending : std_logic;
  signal stored_addr, stored_data : std_logic_vector(31 downto 0);
  signal stored_strobe : std_logic_vector(3 downto 0);
  signal stored_awresp : std_logic_vector(1 downto 0);
  signal stored_wlast : std_logic;

  function response(
    address : std_logic_vector(31 downto 0);
    length  : std_logic_vector(7 downto 0);
    size    : std_logic_vector(2 downto 0)
  ) return std_logic_vector is
  begin
    if address(31 downto 13) /= base_addr_c(31 downto 13) then
      return decerr_c;
    elsif address(1 downto 0) /= "00" or length /= x"00" or size /= "010" then
      return slverr_c;
    end if;
    return okay_c;
  end function;

begin
  active_lanes <= 16 when unsigned(cfg_cout_log2)>=2 else AFIB_LANES;
  active_out_ch <= 4 when unsigned(cfg_cout_log2)>=2 else AFIB_OUT_CH;
  assert AFIB_LANES=32 and AFIB_OUT_CH=2
    report "Adaptive layout requires 64 physical MACs arranged as 32x2" severity failure;
  assert not AFIB_SCRATCHPAD or ((AFIB_OUT_CH = 2 or AFIB_OUT_CH = 4) and AFIB_LANES <= 32)
    report "Scratchpad requires two or four output channels and at most 32 lanes" severity failure;

  act_data <= spad_rdata_i when AFIB_SCRATCHPAD else core_wdata;
  ring_push <= spad_read_pending when AFIB_SCRATCHPAD else act_push;

  vd_pa_do_read <= '1' when (AFIB_VEC_EN and AFIB_SCRATCHPAD and vd_state = VD_PA_RUN and
                             vd_pa_push = '1' and vec_preact_idx = "00" and vd_pa_words_to_read > 0) else '0';

  vd_spad_mux : process(vd_state, vd_src_a, vd_src_b, vd_dst, vd_wstrb_r, vd_rem, vd_pa_do_read, vd_pa_wr_pending, vd_zpad2x, vd_wps, vd_widx)
  begin
    vd_spad_en    <= '0';
    vd_spad_addr  <= std_logic_vector(vd_src_a);
    vd_spad_wstrb <= "0000";
    case vd_state is
      when VD_RES_RD_A | VD_PA_PRIME | VD_P2_RD0 | VD_P1_PRIME =>
        vd_spad_en   <= '1';
        vd_spad_addr <= std_logic_vector(vd_src_a);
      when VD_RES_RD_B =>
        vd_spad_en   <= '1';
        vd_spad_addr <= std_logic_vector(vd_src_b);
      when VD_RES_WR | VD_P2_WR | VD_P1_WR | VD_PM_WR | VD_PM_ZWR =>
        vd_spad_en    <= '1';
        vd_spad_addr  <= std_logic_vector(vd_dst);
        vd_spad_wstrb <= vd_wstrb_r;
      when VD_P2_CAP0 =>
        if vd_rem >= 3 and vd_zpad2x = '0' then
          vd_spad_en   <= '1';
          vd_spad_addr <= std_logic_vector(vd_src_a);
        end if;
      when VD_P1_STEP =>
        if vd_rem >= 3 then
          vd_spad_en   <= '1';
          vd_spad_addr <= std_logic_vector(vd_src_a);
        end if;
      when VD_PM_RD0 =>
        vd_spad_en   <= '1';
        vd_spad_addr <= std_logic_vector(vd_src_a + resize(vd_widx, 14));
      when VD_PM_CAP0 =>
        if vd_rem >= 2 then
          vd_spad_en   <= '1';
          vd_spad_addr <= std_logic_vector(vd_src_a + resize(vd_wps, 14) + resize(vd_widx, 14));
        end if;
      when VD_PA_RUN =>
        if vd_pa_do_read = '1' then
          vd_spad_en   <= '1';
          vd_spad_addr <= std_logic_vector(vd_src_a);
        elsif vd_pa_wr_pending = '1' then
          vd_spad_en    <= '1';
          vd_spad_addr  <= std_logic_vector(vd_dst);
          vd_spad_wstrb <= vd_wstrb_r;
        end if;
      when others =>
        null;
    end case;
  end process;

  scratchpad_port : if AFIB_SCRATCHPAD generate
    spad_en_o    <= '0' when resetn = '0' else
                    vd_spad_en when (AFIB_VEC_EN and vd_busy = '1') else
                    '1' when (at_w_active = '1' and at_w_rem /= 0) else
                    '1' when spad_writing = '1' else
                    '1' when spad_inputs /= 0 else '0';
    spad_addr_o  <= vd_spad_addr when (AFIB_VEC_EN and vd_busy = '1') else
                    std_logic_vector(at_w_addr) when at_w_active = '1' else
                    std_logic_vector(spad_output_next(13 downto 0)) when spad_writing = '1' else
                    std_logic_vector(spad_input_next(13 downto 0));
    spad_wstrb_o <= vd_spad_wstrb when (AFIB_VEC_EN and vd_busy = '1') else
                    "0000" when at_w_active = '1' else
                    "0000" when spad_writing = '0' else
                    "1111" when (cfg_cout_log2 /= "001" and
                                  (active_out_ch = 4 or (GROUP_WRITES and drain_use_og = '1'))) else
                    "0011" when (cfg_cout_log2 /= "001" and drain_og(0) = '0') else
                    "1100" when (cfg_cout_log2 /= "001" and drain_og(0) = '1') else
                    "0011" when spad_outputs = 1 else "1111";
    spad_wdata_o <= vd_wdata_r when (AFIB_VEC_EN and vd_busy = '1') else
                    packed_c(16 * spad_out_step + 15 downto 16 * spad_out_step) &
                    pair_buffer(16 * spad_out_step + 15 downto 16 * spad_out_step)
                      when (cfg_cout_log2 /= "001" and active_out_ch = 2 and GROUP_WRITES and drain_use_og = '1') else
                    packed_c(32 * spad_out_step + 31 downto 32 * spad_out_step)
                      when (cfg_cout_log2 /= "001" and active_out_ch = 4) else
                    packed_c(64 * spad_output_word + 47 downto 64 * spad_output_word + 32) &
                    packed_c(64 * spad_output_word + 15 downto 64 * spad_output_word)
                      when (cfg_cout_log2 = "001" and active_out_ch = 4 and spad_outputs > 1) else
                    x"0000" & packed_c(64 * spad_output_word + 15 downto 64 * spad_output_word)
                      when (cfg_cout_log2 = "001" and active_out_ch = 4) else
                    packed_c(16 * spad_out_step + 15 downto 16 * spad_out_step) &
                    packed_c(16 * spad_out_step + 15 downto 16 * spad_out_step) when cfg_cout_log2 /= "001" else
                    packed_c(32 * spad_output_word + 31 downto 32 * spad_output_word);
  end generate;

  w_we_mux    <= at_w_read_pending when (AFIB_SCRATCHPAD and at_w_active = '1') else w_we;
  w_waddr_mux <= std_logic_vector(at_w_wr_idx) when (AFIB_SCRATCHPAD and at_w_active = '1') else w_waddr;
  w_wdata_mux <= spad_rdata_i when (AFIB_SCRATCHPAD and at_w_active = '1') else core_wdata;

  array_inst : conv1d_sliding_tile
    generic map (
      LANES => AFIB_LANES,
      OUT_CH => AFIB_OUT_CH,
      RING_WORDS => ring_words_c,
      WEIGHT_WORDS => 1024,
      PIPE_DSP => AFIB_PIPE_DSP
    )
    port map (
      clk => clk, reset => core_reset,
      cfg_write => cfg_write, cfg_cin_log2 => cfg_cin_log2, cfg_cout_log2 => cfg_cout_log2,
      cfg_stride2 => cfg_stride2, cfg_kernel_m1 => cfg_kernel_m1, cfg_len_in => cfg_len_in,
      act_push => ring_push, act_wdata => act_data,
      w_we => w_we_mux, w_waddr => w_waddr_mux, w_wdata => w_wdata_mux,
      start => core_start, acc_clear => core_acc_clear,
      out_group => core_out_group, out_pos => core_out_pos,
      busy => core_busy, done => core_done, results => tile_c
    );

  unpack_accumulators : for i in result_words'range generate
    result_words(i) <= signed(tile_c(32*i + 31 downto 32*i));
  end generate;

  vec_preact_byte <= signed(vec_preact_in_r(7 downto 0))   when vec_preact_idx = "00" else
                     signed(vec_preact_in_r(15 downto 8))  when vec_preact_idx = "01" else
                     signed(vec_preact_in_r(23 downto 16)) when vec_preact_idx = "10" else
                     signed(vec_preact_in_r(31 downto 24));
  vec_preact_raw  <= shift_left(resize(vec_preact_byte, 32), 4);

  req_ch_even <= to_integer(shift_left(resize(drain_og,5),2)) when (AFIB_SCRATCHPAD and drain_use_og = '1') else 0;
  req_ch_odd  <= to_integer(shift_left(resize(drain_og,5),2)) + 1 when (AFIB_SCRATCHPAD and drain_use_og = '1') else 1;

  req_ch_two <= req_ch_even + 2 when (active_out_ch = 4 and cfg_cout_log2 /= "001") else req_ch_even;
  req_ch_three <= req_ch_odd + 2 when (active_out_ch = 4 and cfg_cout_log2 /= "001") else req_ch_odd;

  channel <= to_integer(vd_pa_ch) when (AFIB_VEC_EN and AFIB_SCRATCHPAD and vd_pa_active = '1') else
             to_integer(vec_preact_idx(0 downto 0)) when (AFIB_VEC_EN and vec_preact_active = '1') else
             req_ch_even;
  requant_valid_i <= vd_pa_push when (AFIB_VEC_EN and AFIB_SCRATCHPAD and vd_pa_active = '1') else
                     vec_preact_push when (AFIB_VEC_EN and vec_preact_active = '1') else packing;
  requant_index_i <= resize(vec_preact_idx, index_width_c) when (AFIB_VEC_EN and (vec_preact_active = '1' or (AFIB_SCRATCHPAD and vd_pa_active = '1'))) else
                     resize(packed_word_idx, index_width_c);
  requant_raw_i   <= vec_preact_raw when (AFIB_VEC_EN and (vec_preact_active = '1' or (AFIB_SCRATCHPAD and vd_pa_active = '1'))) else
                     result_words(to_integer(packed_word_idx) * 4);

  requantizer : entity work.xlr8ml_vww_requant
    generic map (INDEX_WIDTH => index_width_c)
    port map (
      clk => clk, resetn => resetn, valid_i => requant_valid_i, index_i => requant_index_i,
      raw_i => requant_raw_i, bias_i => quant_bias(channel),
      multiplier_i => quant_multiplier(channel), exponent_i => to_signed(quant_shift(channel), 6),
      zero_i => quant_zero, min_i => quant_min, max_i => quant_max,
      valid_o => requant_valid, index_o => requant_index, value_o => requant_value
    );

  requantizer_1 : entity work.xlr8ml_vww_requant
    generic map (INDEX_WIDTH => req_word_w_c)
    port map (
      clk => clk, resetn => resetn, valid_i => packing, index_i => packed_word_idx,
      raw_i => result_words(to_integer(packed_word_idx) * 4 + 1), bias_i => quant_bias(req_ch_odd),
      multiplier_i => quant_multiplier(req_ch_odd), exponent_i => to_signed(quant_shift(req_ch_odd), 6),
      zero_i => quant_zero, min_i => quant_min, max_i => quant_max,
      valid_o => requant_valid1, index_o => requant_index1, value_o => requant_value1
    );

  requantizer_2 : entity work.xlr8ml_vww_requant
    generic map (INDEX_WIDTH => req_word_w_c)
    port map (
      clk => clk, resetn => resetn, valid_i => packing, index_i => packed_word_idx,
      raw_i => result_words(to_integer(packed_word_idx) * 4 + 2), bias_i => quant_bias(req_ch_two),
      multiplier_i => quant_multiplier(req_ch_two), exponent_i => to_signed(quant_shift(req_ch_two), 6),
      zero_i => quant_zero, min_i => quant_min, max_i => quant_max,
      valid_o => requant_valid2, index_o => requant_index2, value_o => requant_value2
    );

  requantizer_3 : entity work.xlr8ml_vww_requant
    generic map (INDEX_WIDTH => req_word_w_c)
    port map (
      clk => clk, resetn => resetn, valid_i => packing, index_i => packed_word_idx,
      raw_i => result_words(to_integer(packed_word_idx) * 4 + 3), bias_i => quant_bias(req_ch_three),
      multiplier_i => quant_multiplier(req_ch_three), exponent_i => to_signed(quant_shift(req_ch_three), 6),
      zero_i => quant_zero, min_i => quant_min, max_i => quant_max,
      valid_o => requant_valid3, index_o => requant_index3, value_o => requant_value3
    );

  awready <= resetn and not address_pending and not bvalid;
  wready  <= resetn and not data_pending and not bvalid;
  arready <= resetn and not rvalid and not vec_preact_read_pending;

  target : process(clk)
    variable access_response : std_logic_vector(1 downto 0);
    variable offset : natural range 0 to 8191;
    variable word_lsb, byte_lsb : natural;
    variable vec_out_next : std_logic_vector(31 downto 0);
    variable preact_done_now : boolean;
    variable input_words, output_steps, manual_end_word : natural;
    variable vd_op_v, vd_ch_l2_v, eff_ch_l2_v, out_ch_l2_v : natural range 0 to 7;
    variable vd_cnt_v : natural;
    variable vd_cnt_u : unsigned(15 downto 0);
    variable vd_q2_u, vd_q4_u : unsigned(16 downto 0);
    variable vd_in_bytes_u, vd_out_len_u, vd_out_bytes_u : unsigned(17 downto 0);
    variable vd_in_words_u, vd_out_words_u : unsigned(15 downto 0);
    variable vd_zpad_v : std_logic;
    variable pa_out_v : std_logic_vector(31 downto 0);
    variable len_out_v : unsigned(12 downto 0);
    variable total_in_bytes_v, need_bytes_v, total_out_bytes_v : unsigned(16 downto 0);
    variable total_in_words_v, need_words_v, total_out_words_v : unsigned(14 downto 0);
    variable end_pos_s_v, k_minus_pad_v, need_end_raw_v : unsigned(13 downto 0);
    variable w_bytes_v : unsigned(13 downto 0);
    variable w_words_v : unsigned(11 downto 0);
    variable n_og_v : unsigned(3 downto 0);
    variable in_words_v, rem_out_v : natural;
  begin
    if rising_edge(clk) then
      if resetn = '0' then
        address_pending         <= '0';
        data_pending            <= '0';
        stored_addr             <= (others => '0');
        stored_data             <= (others => '0');
        stored_strobe           <= (others => '0');
        stored_awresp           <= okay_c;
        stored_wlast            <= '0';
        bvalid                  <= '0';
        rvalid                  <= '0';
        bresp                   <= okay_c;
        rresp                   <= okay_c;
        rdata                   <= (others => '0');
        write_count_o           <= 0;
        read_count_o            <= 0;
        tile_count_o            <= 0;
        compute_cycles_o        <= 0;
        requant_cycles_o        <= 0;
        spad_in_cycles_o        <= 0;
        spad_out_cycles_o       <= 0;
        layer_count_o           <= 0;
        autotile_cycles_o       <= 0;
        weight_dma_cycles_o     <= 0;
        vd_total_cycles_o       <= 0;
        core_reset              <= '1';
        pair_buffer <= (others => '0');
        core_start              <= '0';
        core_acc_clear          <= '1';
        cfg_write               <= '0';
        act_push                <= '0';
        w_we                    <= '0';
        cfg_cin_log2            <= (others => '0');
        cfg_cout_log2           <= "001";
        cfg_stride2             <= '0';
        cfg_kernel_m1           <= (others => '1');
        cfg_len_in              <= (others => '0');
        cfg_len_out_r           <= (others => '0');
        cfg_total_out_words_r   <= (others => '0');
        cfg_total_in_words_r    <= (others => '0');
        cfg_w_words_r           <= (others => '0');
        core_out_group          <= (others => '0');
        core_out_pos            <= (others => '0');
        w_waddr                 <= (others => '0');
        core_wdata              <= (others => '0');
        quant_bias              <= (others => (others => '0'));
        quant_multiplier        <= (others => (others => '0'));
        quant_shift             <= (others => 0);
        quant_zero              <= (others => '0');
        quant_min               <= (others => '0');
        quant_max               <= (others => '0');
        requant_en_r            <= '1';
        requant_active          <= '0';
        packing                 <= '0';
        packed_index            <= (others => '0');
        packed_word_idx         <= (others => '0');
        packed_c                <= (others => '0');
        operation_active        <= '0';
        spad_input_next         <= (others => '0');
        spad_output_next        <= (others => '0');
        spad_weight_base        <= (others => '0');
        at_out_base             <= (others => '0');
        at_w_addr               <= (others => '0');
        spad_inputs             <= 0;
        spad_outputs            <= 0;
        tile_out_steps          <= 0;
        drain_out_steps         <= 0;
        spad_out_step           <= 0;
        spad_output_word        <= 0;
        spad_read_pending       <= '0';
        spad_writing            <= '0';
        spad_out_pending        <= '0';
        core_start_pending      <= '0';
        core_done_pending       <= '0';
        at_state                <= AT_IDLE;
        at_active               <= '0';
        at_wall_active          <= '0';
        at_w_active             <= '0';
        at_w_read_pending       <= '0';
        at_w_rem                <= 0;
        at_w_wr_idx             <= (others => '0');
        at_out_pos              <= (others => '0');
        at_len_out              <= (others => '0');
        at_pushed_words         <= (others => '0');
        at_end_offset_r         <= (others => '0');
        at_need_end_r           <= (others => '0');
        at_og                   <= (others => '0');
        drain_og                <= (others => '0');
        drain_out_pos           <= (others => '0');
        drain_use_og            <= '0';
        at_valid_r              <= 0;
        done_sticky             <= '0';
        counting                <= '0';
        running_cycles          <= (others => '0');
        core_cycles             <= (others => '0');
        vec_a_r                 <= (others => '0');
        vec_b_r                 <= (others => '0');
        vec_resadd_r            <= (others => '0');
        vec_prod_r              <= (others => (others => '0'));
        vec_add_wa_r            <= to_unsigned(69, 8);
        vec_add_wb_r            <= to_unsigned(59, 8);
        vec_resadd_pipe         <= '0';
        pool_stride2_r          <= '0';
        pool_phase_r            <= '0';
        pool_prev_r             <= (others => '0');
        pool_max_word           <= (others => '0');
        pool_avg_word           <= (others => '0');
        pool_max_lo             <= (others => '0');
        pool_avg_lo             <= (others => '0');
        vec_preact_in_r         <= (others => '0');
        vec_preact_out_r        <= (others => '0');
        vec_preact_active       <= '0';
        vec_preact_push         <= '0';
        vec_preact_read_pending <= '0';
        vec_preact_idx          <= (others => '0');
        vd_state                <= VD_IDLE;
        vd_busy                 <= '0';
        vd_done                 <= '0';
        vd_flag                 <= '0';
        vd_zpad2x               <= '0';
        vd_op                   <= (others => '0');
        vd_pa_ch                <= (others => '0');
        vd_pa_ch_mask           <= (others => '0');
        vd_wps                  <= "001";
        vd_widx                 <= "00";
        vd_src_a_base           <= (others => '0');
        vd_src_b_base           <= (others => '0');
        vd_dst_base             <= (others => '0');
        vd_src_a                <= (others => '0');
        vd_src_b                <= (others => '0');
        vd_dst                  <= (others => '0');
        vd_rem                  <= 0;
        vd_wdata_r              <= (others => '0');
        vd_wstrb_r              <= (others => '0');
        vd_pa_active            <= '0';
        vd_pa_push              <= '0';
        vd_pa_rd_pending        <= '0';
        vd_pa_wr_pending        <= '0';
        vd_pa_last_wr           <= '0';
        vd_pa_in_rem            <= 0;
        vd_pa_out_rem           <= 0;
        vd_pa_words_to_read     <= 0;
        vd_pa_next_word         <= (others => '0');
        vd_pa_out_buf           <= (others => '0');
        vd_running_cycles       <= (others => '0');
        vd_cycles               <= (others => '0');
      else
        core_reset <= '0';
        core_start <= '0';
        cfg_write  <= '0';
        act_push   <= '0';
        w_we       <= '0';
        preact_done_now := false;
        vec_out_next := vec_preact_out_r;

        if AFIB_SCRATCHPAD then
          if at_wall_active = '1' then
            autotile_cycles_o <= autotile_cycles_o + 1;
          end if;

          if at_state = AT_LOAD_W and at_w_active = '1' then
            weight_dma_cycles_o <= weight_dma_cycles_o + 1;
            if at_w_read_pending = '1' then
              at_w_wr_idx <= at_w_wr_idx + 1;
            end if;
            if at_w_rem /= 0 then
              at_w_addr         <= at_w_addr + 1;
              at_w_rem          <= at_w_rem - 1;
              at_w_read_pending <= '1';
            else
              at_w_read_pending <= '0';
              if at_w_read_pending = '1' then
                at_w_active <= '0';
                at_state    <= AT_CALC;
              end if;
            end if;
          elsif at_state = AT_CALC then
            if cfg_stride2 = '1' then
              end_pos_s_v := shift_left(resize(at_out_pos, 14), 1);
            else
              end_pos_s_v := resize(at_out_pos, 14);
            end if;
            need_end_raw_v := end_pos_s_v + at_end_offset_r;
            if need_end_raw_v > resize(unsigned(cfg_len_in), 14) then
              at_need_end_r <= unsigned(cfg_len_in);
            else
              at_need_end_r <= need_end_raw_v(11 downto 0);
            end if;
            rem_out_v := to_integer(at_len_out - at_out_pos);
            if rem_out_v >= active_lanes then
              at_valid_r <= active_lanes;
            else
              at_valid_r <= rem_out_v;
            end if;
            at_state <= AT_LAUNCH;
          elsif at_state = AT_LAUNCH then
            if at_og = "000" then
              need_bytes_v := shift_left(resize(at_need_end_r, 17), to_integer(unsigned(cfg_cin_log2)));
              need_words_v := resize(shift_right(need_bytes_v + 3, 2), 15);
              if need_words_v > at_pushed_words then
                in_words_v := to_integer(need_words_v - at_pushed_words);
                at_pushed_words <= need_words_v;
              else
                in_words_v := 0;
              end if;
            else
              in_words_v := 0;
            end if;
            core_out_pos   <= std_logic_vector(at_out_pos);
            core_out_group <= std_logic_vector(at_og);
            spad_inputs    <= in_words_v;
            tile_out_steps <= at_valid_r;
            if in_words_v = 0 then
              core_start_pending <= '1';
            end if;
            at_state <= AT_WAIT_TILE;
          end if;

          if at_w_active = '0' and spad_writing = '0' and (spad_inputs /= 0 or spad_read_pending = '1') then
            spad_in_cycles_o <= spad_in_cycles_o + 1;
          end if;
          if at_w_active = '0' and spad_writing = '0' then
            if spad_inputs /= 0 then
              spad_input_next <= spad_input_next + 1;
              spad_inputs <= spad_inputs - 1;
              spad_read_pending <= '1';
            elsif spad_read_pending = '1' then
              spad_read_pending <= '0';
              core_start_pending <= '1';
            end if;
          end if;

          if spad_out_pending = '1' and spad_inputs = 0 and spad_read_pending = '0' and spad_writing = '0' and at_w_active = '0' then
            spad_out_pending <= '0';
            spad_writing     <= '1';
            if GROUP_WRITES and drain_use_og = '1' and active_out_ch = 2 and cfg_cout_log2 /= "001" and drain_og(0) = '0' then
              pair_buffer <= packed_c;
              spad_writing <= '0';
            end if;
            spad_output_word <= 0;
            spad_out_step    <= 0;
            spad_outputs     <= drain_out_steps;
            if cfg_cout_log2 /= "001" then
              spad_output_next <= resize(at_out_base, 15) +
                                  shift_left(resize(drain_out_pos, 15), to_integer(unsigned(cfg_cout_log2)) - 2) +
                                  resize(drain_og, 15);
            end if;
          end if;

          if spad_writing = '1' then
            spad_out_cycles_o <= spad_out_cycles_o + 1;
            if cfg_cout_log2 /= "001" then
              spad_output_next <= spad_output_next + shift_left(to_unsigned(1, 15), to_integer(unsigned(cfg_cout_log2)) - 2);
              if spad_outputs <= 1 then
                spad_outputs <= 0;
                spad_writing <= '0';
                if at_active = '0' and core_done_pending = '0' and requant_active = '0' and
                   spad_out_pending = '0' and counting = '0' and core_start_pending = '0' and
                   core_start = '0' and spad_inputs = 0 and spad_read_pending = '0' then
                  operation_active <= '0';
                  at_wall_active   <= '0';
                  done_sticky      <= '1';
                end if;
              else
                spad_outputs  <= spad_outputs - 1;
                spad_out_step <= spad_out_step + 1;
              end if;
            else
              spad_output_next <= spad_output_next + 1;
              if spad_outputs <= 2 then
                spad_outputs <= 0;
                spad_writing <= '0';
                if at_active = '0' and core_done_pending = '0' and requant_active = '0' and
                   spad_out_pending = '0' and counting = '0' and core_start_pending = '0' and
                   core_start = '0' and spad_inputs = 0 and spad_read_pending = '0' then
                  operation_active <= '0';
                  at_wall_active   <= '0';
                  done_sticky      <= '1';
                end if;
              else
                spad_outputs <= spad_outputs - 2;
                spad_output_word <= spad_output_word + 1;
              end if;
            end if;
          end if;
        end if;

        -- Unified MMIO + scratchpad core launch
        if core_start_pending = '1' and core_busy = '0' and packing = '0' and core_start = '0' and counting = '0' then
          core_start <= '1';
          core_start_pending <= '0';
        end if;

        if AFIB_VEC_EN and vec_resadd_pipe = '1' then
          vec_resadd_r <= vec_resadd_stage2(vec_prod_r);
          vec_resadd_pipe <= '0';
        end if;

        if AFIB_VEC_EN and AFIB_SCRATCHPAD and vd_busy = '1' then
          vd_running_cycles <= vd_running_cycles + 1;
          vd_total_cycles_o <= vd_total_cycles_o + 1;
          case vd_state is
            when VD_RES_RD_A =>
              vd_src_a <= vd_src_a + 1;
              vd_state <= VD_RES_RD_B;
            when VD_RES_RD_B =>
              vec_a_r  <= spad_rdata_i;
              vd_src_b <= vd_src_b + 1;
              vd_state <= VD_RES_S1;
            when VD_RES_S1 =>
              vec_b_r  <= spad_rdata_i;
              vd_state <= VD_RES_MUL;
            when VD_RES_MUL =>
              vec_prod_r <= vec_resadd_stage1(vec_a_r, vec_b_r, vec_add_wa_r, vec_add_wb_r);
              vd_state   <= VD_RES_S2;
            when VD_RES_S2 =>
              vd_wdata_r <= vec_resadd_stage2(vec_prod_r);
              vd_wstrb_r <= tail_wstrb(vd_rem);
              vd_state   <= VD_RES_WR;
            when VD_RES_WR =>
              vd_dst <= vd_dst + 1;
              if vd_rem <= 4 then
                vd_rem    <= 0;
                vd_busy   <= '0';
                vd_done   <= '1';
                vd_cycles <= vd_running_cycles + 1;
                vd_state  <= VD_IDLE;
              else
                vd_rem   <= vd_rem - 4;
                vd_state <= VD_RES_RD_A;
              end if;

            when VD_PA_PRIME =>
              vd_src_a <= vd_src_a + 1;
              vd_pa_words_to_read <= vd_pa_words_to_read - 1;
              vd_state <= VD_PA_PRIME2;
            when VD_PA_PRIME2 =>
              vec_preact_in_r  <= spad_rdata_i;
              vec_preact_idx   <= "00";
              vd_pa_push       <= '1';
              vd_pa_rd_pending <= '0';
              vd_state         <= VD_PA_RUN;
            when VD_PA_RUN =>
              if vd_pa_rd_pending = '1' then
                vd_pa_next_word  <= spad_rdata_i;
                vd_pa_rd_pending <= '0';
              end if;
              if vd_pa_do_read = '1' then
                vd_src_a <= vd_src_a + 1;
                vd_pa_words_to_read <= vd_pa_words_to_read - 1;
                vd_pa_rd_pending <= '1';
              elsif vd_pa_wr_pending = '1' then
                vd_dst <= vd_dst + 1;
                vd_pa_wr_pending <= '0';
                if vd_pa_last_wr = '1' then
                  vd_pa_last_wr <= '0';
                  vd_pa_active  <= '0';
                  vd_busy       <= '0';
                  vd_done       <= '1';
                  vd_cycles     <= vd_running_cycles + 1;
                  vd_state      <= VD_IDLE;
                end if;
              end if;
              if vd_pa_push = '1' then
                vd_pa_ch <= (vd_pa_ch + 1) and vd_pa_ch_mask;
                if vd_pa_in_rem = 1 then
                  vd_pa_in_rem <= 0;
                  vd_pa_push   <= '0';
                else
                  vd_pa_in_rem <= vd_pa_in_rem - 1;
                  if vec_preact_idx = "11" then
                    vec_preact_idx  <= "00";
                    vec_preact_in_r <= vd_pa_next_word;
                  else
                    vec_preact_idx <= vec_preact_idx + 1;
                  end if;
                end if;
              end if;
              if requant_valid = '1' then
                pa_out_v := vd_pa_out_buf;
                byte_lsb := to_integer(requant_index(1 downto 0)) * 8;
                pa_out_v(byte_lsb + 7 downto byte_lsb) := std_logic_vector(requant_value);
                vd_pa_out_buf <= pa_out_v;
                vd_pa_out_rem <= vd_pa_out_rem - 1;
                if requant_index(1 downto 0) = "11" or vd_pa_out_rem = 1 then
                  vd_wdata_r <= pa_out_v;
                  case requant_index(1 downto 0) is
                    when "00"   => vd_wstrb_r <= "0001";
                    when "01"   => vd_wstrb_r <= "0011";
                    when "10"   => vd_wstrb_r <= "0111";
                    when others => vd_wstrb_r <= "1111";
                  end case;
                  vd_pa_wr_pending <= '1';
                  if vd_pa_out_rem = 1 then
                    vd_pa_last_wr <= '1';
                  end if;
                end if;
              end if;

            when VD_P2_RD0 =>
              vd_src_a <= vd_src_a + 1;
              vd_state <= VD_P2_CAP0;
            when VD_P2_CAP0 =>
              if vd_zpad2x = '1' then
                if vd_rem = 1 then
                  vd_wdata_r <= x"0000" & spad_rdata_i(15 downto 0);
                else
                  vd_wdata_r <= x"0000" & pool2_hw(vd_op(0), spad_rdata_i(15 downto 0), spad_rdata_i(31 downto 16));
                end if;
                vd_wstrb_r <= "1111";
                vd_state   <= VD_P2_WR;
              elsif vd_rem >= 3 then
                vd_src_a <= vd_src_a + 1;
                vd_wdata_r(15 downto 0) <= pool2_hw(vd_op(0), spad_rdata_i(15 downto 0), spad_rdata_i(31 downto 16));
                vd_state <= VD_P2_CAP1;
              else
                if vd_rem = 1 then
                  vd_wdata_r(15 downto 0) <= spad_rdata_i(15 downto 0);
                else
                  vd_wdata_r(15 downto 0) <= pool2_hw(vd_op(0), spad_rdata_i(15 downto 0), spad_rdata_i(31 downto 16));
                end if;
                vd_wdata_r(31 downto 16) <= (others => '0');
                vd_wstrb_r <= "0011";
                vd_state   <= VD_P2_WR;
              end if;
            when VD_P2_CAP1 =>
              if vd_rem = 3 then
                vd_wdata_r(31 downto 16) <= spad_rdata_i(15 downto 0);
              else
                vd_wdata_r(31 downto 16) <= pool2_hw(vd_op(0), spad_rdata_i(15 downto 0), spad_rdata_i(31 downto 16));
              end if;
              vd_wstrb_r <= "1111";
              vd_state   <= VD_P2_WR;
            when VD_P2_WR =>
              vd_dst <= vd_dst + 1;
              if vd_zpad2x = '1' then
                if vd_rem <= 2 then
                  vd_rem    <= 0;
                  vd_busy   <= '0';
                  vd_done   <= '1';
                  vd_cycles <= vd_running_cycles + 1;
                  vd_state  <= VD_IDLE;
                else
                  vd_rem   <= vd_rem - 2;
                  vd_state <= VD_P2_RD0;
                end if;
              elsif vd_rem <= 4 then
                vd_rem    <= 0;
                vd_busy   <= '0';
                vd_done   <= '1';
                vd_cycles <= vd_running_cycles + 1;
                vd_state  <= VD_IDLE;
              else
                vd_rem   <= vd_rem - 4;
                vd_state <= VD_P2_RD0;
              end if;

            when VD_P1_PRIME =>
              vd_src_a <= vd_src_a + 1;
              vd_state <= VD_P1_PRIME2;
            when VD_P1_PRIME2 =>
              pool_prev_r <= spad_rdata_i;
              vd_state    <= VD_P1_STEP;
            when VD_P1_STEP =>
              if vd_rem >= 3 then
                vd_src_a <= vd_src_a + 1;
                vd_wdata_r(15 downto 0) <= pool2_hw(vd_op(0), pool_prev_r(15 downto 0), pool_prev_r(31 downto 16));
                vd_state <= VD_P1_CAP;
              else
                if vd_rem = 1 then
                  vd_wdata_r(15 downto 0)  <= pool_prev_r(15 downto 0);
                  vd_wdata_r(31 downto 16) <= (others => '0');
                  vd_wstrb_r <= "0011";
                else
                  vd_wdata_r(15 downto 0)  <= pool2_hw(vd_op(0), pool_prev_r(15 downto 0), pool_prev_r(31 downto 16));
                  vd_wdata_r(31 downto 16) <= pool_prev_r(31 downto 16);
                  vd_wstrb_r <= "1111";
                end if;
                vd_state <= VD_P1_WR;
              end if;
            when VD_P1_CAP =>
              vd_wdata_r(31 downto 16) <= pool2_hw(vd_op(0), pool_prev_r(31 downto 16), spad_rdata_i(15 downto 0));
              pool_prev_r <= spad_rdata_i;
              vd_wstrb_r  <= "1111";
              vd_state    <= VD_P1_WR;
            when VD_P1_WR =>
              vd_dst <= vd_dst + 1;
              if vd_rem <= 2 then
                vd_rem    <= 0;
                vd_busy   <= '0';
                vd_done   <= '1';
                vd_cycles <= vd_running_cycles + 1;
                vd_state  <= VD_IDLE;
              else
                vd_rem   <= vd_rem - 2;
                vd_state <= VD_P1_STEP;
              end if;

            when VD_PM_RD0 =>
              vd_state <= VD_PM_CAP0;
            when VD_PM_CAP0 =>
              if vd_rem = 1 then
                vd_wdata_r <= spad_rdata_i;
                vd_wstrb_r <= "1111";
                vd_state   <= VD_PM_WR;
              else
                pool_prev_r <= spad_rdata_i;
                vd_state    <= VD_PM_CAP1;
              end if;
            when VD_PM_CAP1 =>
              vd_wdata_r <= pool4_hw(vd_op(0), pool_prev_r, spad_rdata_i);
              vd_wstrb_r <= "1111";
              vd_state   <= VD_PM_WR;
            when VD_PM_WR =>
              vd_dst <= vd_dst + 1;
              if resize(vd_widx, 3) + 1 < vd_wps then
                vd_widx  <= vd_widx + 1;
                vd_state <= VD_PM_RD0;
              elsif vd_zpad2x = '1' then
                vd_wdata_r <= (others => '0');
                vd_wstrb_r <= "1111";
                vd_widx    <= "00";
                vd_state   <= VD_PM_ZWR;
              else
                vd_widx <= "00";
                if (vd_flag = '1' and vd_rem <= 2) or (vd_flag = '0' and vd_rem <= 1) then
                  vd_rem    <= 0;
                  vd_busy   <= '0';
                  vd_done   <= '1';
                  vd_cycles <= vd_running_cycles + 1;
                  vd_state  <= VD_IDLE;
                elsif vd_flag = '1' then
                  vd_rem   <= vd_rem - 2;
                  vd_src_a <= vd_src_a + shift_left(resize(vd_wps, 14), 1);
                  vd_state <= VD_PM_RD0;
                else
                  vd_rem   <= vd_rem - 1;
                  vd_src_a <= vd_src_a + resize(vd_wps, 14);
                  vd_state <= VD_PM_RD0;
                end if;
              end if;
            when VD_PM_ZWR =>
              vd_dst <= vd_dst + 1;
              if resize(vd_widx, 3) + 1 < vd_wps then
                vd_widx <= vd_widx + 1;
              else
                vd_widx <= "00";
                if (vd_flag = '1' and vd_rem <= 2) or (vd_flag = '0' and vd_rem <= 1) then
                  vd_rem    <= 0;
                  vd_busy   <= '0';
                  vd_done   <= '1';
                  vd_cycles <= vd_running_cycles + 1;
                  vd_state  <= VD_IDLE;
                elsif vd_flag = '1' then
                  vd_rem   <= vd_rem - 2;
                  vd_src_a <= vd_src_a + shift_left(resize(vd_wps, 14), 1);
                  vd_state <= VD_PM_RD0;
                else
                  vd_rem   <= vd_rem - 1;
                  vd_src_a <= vd_src_a + resize(vd_wps, 14);
                  vd_state <= VD_PM_RD0;
                end if;
              end if;

            when others =>
              vd_busy  <= '0';
              vd_state <= VD_IDLE;
          end case;
        elsif AFIB_VEC_EN and AFIB_SCRATCHPAD then
          vd_running_cycles <= (others => '0');
        end if;

        if core_start = '1' and core_busy = '0' then
          counting <= '1';
          running_cycles <= (others => '0');
        elsif counting = '1' then
          if core_done = '1' then
            core_cycles <= running_cycles;
            tile_count_o <= tile_count_o + 1;
            compute_cycles_o <= compute_cycles_o + to_integer(running_cycles);
            counting <= '0';
            if requant_en_r = '1' then
              core_done_pending <= '1';
            else
              operation_active <= '0';
              at_wall_active   <= '0';
              done_sticky      <= '1';
            end if;
          else
            running_cycles <= running_cycles + 1;
          end if;
        end if;

        if core_done_pending = '1' and requant_active = '0' and spad_out_pending = '0' and spad_writing = '0' then
          core_done_pending <= '0';
          drain_out_steps   <= tile_out_steps;
          drain_og          <= unsigned(core_out_group);
          drain_out_pos     <= unsigned(core_out_pos);
          drain_use_og      <= at_active;
          requant_active    <= '1';
          packing           <= '1';
          packed_word_idx   <= (others => '0');
          if AFIB_SCRATCHPAD and at_active = '1' then
            n_og_v := to_unsigned(1,4);
            if unsigned(cfg_cout_log2)>=2 then
              n_og_v := shift_left(to_unsigned(1,4),to_integer(unsigned(cfg_cout_log2))-2);
            end if;
            if resize(at_og, 4) + 1 < n_og_v then
              at_og    <= at_og + 1;
              at_state <= AT_LAUNCH;
            else
              at_og <= (others => '0');
              if resize(at_out_pos, 13) + active_lanes < resize(at_len_out, 13) then
                at_out_pos <= at_out_pos + active_lanes;
                at_state   <= AT_CALC;
              else
                at_active <= '0';
                at_state  <= AT_IDLE;
              end if;
            end if;
          end if;
        end if;

        if requant_active = '1' then
          requant_cycles_o <= requant_cycles_o + 1;
          if packing = '1' then
            if packed_word_idx = req_words_c - 1 then
              packing <= '0';
            else
              packed_word_idx <= packed_word_idx + 1;
            end if;
          end if;
          if requant_valid = '1' then
            word_lsb := to_integer(requant_index(req_word_w_c - 1 downto 0)) * 32;
            packed_c(word_lsb + 31 downto word_lsb) <=
              std_logic_vector(requant_value3) & std_logic_vector(requant_value2) &
              std_logic_vector(requant_value1) & std_logic_vector(requant_value);
            if requant_index(req_word_w_c - 1 downto 0) = req_words_c - 1 then
              requant_active <= '0';
              if AFIB_SCRATCHPAD then
                spad_out_pending <= '1';
              else
                operation_active <= '0';
                done_sticky <= '1';
              end if;
            end if;
          end if;
        elsif AFIB_VEC_EN and vec_preact_active = '1' then
          if vec_preact_push = '1' then
            if vec_preact_idx = "11" then
              vec_preact_push <= '0';
            else
              vec_preact_idx <= vec_preact_idx + 1;
            end if;
          end if;
          if requant_valid = '1' then
            byte_lsb := to_integer(requant_index(1 downto 0)) * 8;
            vec_out_next(byte_lsb + 7 downto byte_lsb) := std_logic_vector(requant_value);
            vec_preact_out_r <= vec_out_next;
            if requant_index(1 downto 0) = "11" then
              vec_preact_active <= '0';
              preact_done_now := true;
              if vec_preact_read_pending = '1' then
                rdata <= vec_out_next;
                rresp <= okay_c;
                rvalid <= '1';
                read_count_o <= read_count_o + 1;
                vec_preact_read_pending <= '0';
              end if;
            end if;
          end if;
        end if;

        if rvalid = '1' and rready = '1' then
          rvalid <= '0';
        end if;
        if arvalid = '1' and arready = '1' then
          access_response := response(araddr, arlen, arsize);
          rdata <= (others => '0');
          if access_response = okay_c then
            offset := to_integer(unsigned(araddr(12 downto 0)));
            if offset = 16#004# then
              rdata(0) <= done_sticky;
              rdata(1) <= operation_active;
            elsif offset = 16#008# and done_sticky = '1' then
              rdata <= std_logic_vector(core_cycles);
            elsif AFIB_VEC_EN and offset = 16#104# then
              rdata <= vec_resadd_r;
            elsif AFIB_VEC_EN and offset = 16#10c# then
              rdata <= pool_max_word;
            elsif AFIB_VEC_EN and offset = 16#110# then
              rdata <= pool_avg_word;
            elsif AFIB_VEC_EN and offset = 16#114# then
              if vec_preact_active = '1' and not preact_done_now then
                vec_preact_read_pending <= '1';
              else
                rdata <= vec_out_next;
                rresp <= okay_c;
                rvalid <= '1';
                read_count_o <= read_count_o + 1;
              end if;
            elsif AFIB_VEC_EN and offset = 16#118# then
              rdata <= x"0000" & std_logic_vector(vec_add_wb_r) & std_logic_vector(vec_add_wa_r);
            elsif AFIB_VEC_EN and AFIB_SCRATCHPAD and offset = 16#12c# then
              rdata(0) <= vd_done;
              rdata(1) <= vd_busy;
            elsif AFIB_VEC_EN and AFIB_SCRATCHPAD and offset = 16#130# and vd_done = '1' then
              rdata <= std_logic_vector(vd_cycles);
            elsif offset >= 16#300# and offset < 16#300# + 4 * result_count_c and done_sticky = '1' then
              if requant_en_r = '1' then
                if offset < 16#300# + result_count_c then
                  word_lsb := (offset - 16#300#) * 8;
                  rdata <= packed_c(word_lsb + 31 downto word_lsb);
                else
                  access_response := slverr_c;
                end if;
              else
                word_lsb := (offset - 16#300#) * 8;
                rdata <= tile_c(word_lsb + 31 downto word_lsb);
              end if;
            else
              access_response := slverr_c;
            end if;
          end if;
          if not (AFIB_VEC_EN and access_response = okay_c and offset = 16#114#) then
            if access_response = okay_c then
              read_count_o <= read_count_o + 1;
            end if;
            rresp <= access_response;
            rvalid <= '1';
          end if;
        end if;

        if awvalid = '1' and awready = '1' then
          stored_addr     <= awaddr;
          stored_awresp   <= response(awaddr, awlen, awsize);
          address_pending <= '1';
        end if;
        if wvalid = '1' and wready = '1' then
          stored_data   <= wdata;
          stored_strobe <= wstrb;
          stored_wlast  <= wlast;
          data_pending  <= '1';
        end if;

        if bvalid = '1' and bready = '1' then
          bvalid <= '0';
        end if;
        if address_pending = '1' and data_pending = '1' then
          access_response := stored_awresp;
          if access_response = okay_c then
            offset := to_integer(unsigned(stored_addr(12 downto 0)));
            if stored_wlast /= '1' or operation_active = '1' or vec_preact_active = '1' or vd_busy = '1' or core_reset = '1' then
              access_response := slverr_c;
            elsif stored_strobe /= "1111" and offset /= 16#000# then
              access_response := slverr_c;
            elsif offset = 16#000# then
              input_words := to_integer(unsigned(stored_data(25 downto 20)));
              output_steps := to_integer(unsigned(stored_data(31 downto 26)));
              -- Exclusive end address, calculated before truncating the DMEM address.
              -- Manual dispatch supports output group zero. Multichannel writes
              -- use the same position stride as the output address generator.
              manual_end_word := to_integer(spad_output_next) + (output_steps + 1) / 2;
              if unsigned(cfg_cout_log2) >= 2 and output_steps > 0 then
                manual_end_word := to_integer(at_out_base) +
                  to_integer(shift_left(to_unsigned(
                    to_integer(unsigned(stored_data(19 downto 8))) + output_steps - 1, 20),
                    to_integer(unsigned(cfg_cout_log2)) - 2)) + 1;
              end if;
              if AFIB_SCRATCHPAD and
                 (stored_strobe /= "1111" or stored_data(2 downto 0) /= "111" or
                  stored_data(6 downto 4) /= "000" or output_steps = 0 or output_steps > active_lanes or
                  to_integer(spad_input_next) + input_words > 16384 or
                  unsigned(cfg_cout_log2) < 1 or unsigned(cfg_cout_log2) > 4 or
                  unsigned(cfg_cin_log2) > 4 or
                  manual_end_word > 16384) then
                access_response := slverr_c;
              elsif stored_strobe(0) = '1' and stored_data(0) = '1' then
                core_acc_clear <= stored_data(1);
                requant_en_r   <= stored_data(2);
                core_out_group <= stored_data(6 downto 4);
                core_out_pos   <= stored_data(19 downto 8);
                if AFIB_SCRATCHPAD then
                  spad_inputs <= input_words;
                  tile_out_steps <= output_steps;
                end if;
                if not AFIB_SCRATCHPAD or input_words = 0 then
                  core_start_pending <= '1';
                end if;
                operation_active <= '1';
                done_sticky    <= '0';
              else
                access_response := slverr_c;
              end if;
            elsif offset = 16#00c# then
              cfg_cin_log2  <= stored_data(2 downto 0);
              cfg_cout_log2 <= stored_data(5 downto 3);
              cfg_stride2   <= stored_data(6);
              cfg_kernel_m1 <= stored_data(11 downto 8);
              cfg_len_in    <= stored_data(23 downto 12);
              if stored_data(6) = '1' then
                len_out_v := shift_right(resize(unsigned(stored_data(23 downto 12)), 13) + 1, 1);
              else
                len_out_v := resize(unsigned(stored_data(23 downto 12)), 13);
              end if;
              total_out_bytes_v := shift_left(resize(len_out_v, 17), to_integer(unsigned(stored_data(5 downto 3))));
              total_out_words_v := resize(shift_right(total_out_bytes_v + 3, 2), 15);
              total_in_bytes_v  := shift_left(resize(unsigned(stored_data(23 downto 12)), 17), to_integer(unsigned(stored_data(2 downto 0))));
              total_in_words_v  := resize(shift_right(total_in_bytes_v + 3, 2), 15);
              w_bytes_v         := shift_left(resize(unsigned(stored_data(11 downto 8)), 14) + 1,
                                              to_integer(unsigned(stored_data(2 downto 0))) + to_integer(unsigned(stored_data(5 downto 3))));
              w_words_v         := resize(shift_right(w_bytes_v + 3, 2), 12);
              cfg_len_out_r         <= len_out_v;
              cfg_total_out_words_r <= total_out_words_v;
              cfg_total_in_words_r  <= total_in_words_v;
              cfg_w_words_r         <= w_words_v;
              cfg_write     <= '1';
            elsif AFIB_SCRATCHPAD and (offset = 16#010# or offset = 16#014# or offset = 16#01c#) then
              if stored_data(31 downto 16) /= x"8000" or stored_data(1 downto 0) /= "00" then
                access_response := slverr_c;
              elsif offset = 16#010# then
                spad_input_next <= resize(unsigned(stored_data(15 downto 2)), 15);
              elsif offset = 16#014# then
                spad_output_next <= resize(unsigned(stored_data(15 downto 2)), 15);
                at_out_base      <= unsigned(stored_data(15 downto 2));
              else
                spad_weight_base <= unsigned(stored_data(15 downto 2));
              end if;
            elsif AFIB_SCRATCHPAD and offset = 16#018# then
              if stored_strobe /= "1111" or stored_data(2 downto 0) /= "111" or
                 unsigned(cfg_len_in) = 0 or
                 unsigned(cfg_cout_log2) < 1 or unsigned(cfg_cout_log2) > 4 or
                 unsigned(cfg_cin_log2) > 4 or
                 (resize(spad_input_next, 16) + resize(cfg_total_in_words_r, 16)) > to_unsigned(16384, 16) or
                 (resize(spad_output_next, 16) + resize(cfg_total_out_words_r, 16)) > to_unsigned(16384, 16) or
                 (stored_data(3) = '1' and (resize(spad_weight_base, 16) + resize(cfg_w_words_r, 16)) > to_unsigned(16384, 16)) then
                access_response := slverr_c;
              else
                k_minus_pad_v := to_unsigned(1, 14) + shift_right(resize(unsigned(cfg_kernel_m1), 14) + 1, 1);
                if cfg_stride2 = '1' then
                  at_end_offset_r <= to_unsigned(2 * (active_lanes - 1), 14) + k_minus_pad_v;
                else
                  at_end_offset_r <= to_unsigned(active_lanes - 1, 14) + k_minus_pad_v;
                end if;
                at_active        <= '1';
                at_wall_active   <= '1';
                at_og            <= (others => '0');
                if stored_data(3) = '1' then
                  at_w_active       <= '1';
                  at_w_addr         <= spad_weight_base;
                  at_w_rem          <= to_integer(cfg_w_words_r);
                  at_w_wr_idx       <= (others => '0');
                  at_w_read_pending <= '0';
                  at_state          <= AT_LOAD_W;
                else
                  at_w_active <= '0';
                  at_state    <= AT_CALC;
                end if;
                at_out_pos       <= (others => '0');
                at_pushed_words  <= (others => '0');
                at_len_out       <= cfg_len_out_r(11 downto 0);
                core_acc_clear   <= '1';
                requant_en_r     <= '1';
                core_out_group   <= "000";
                operation_active <= '1';
                done_sticky      <= '0';
                layer_count_o    <= layer_count_o + 1;
              end if;
            elsif AFIB_VEC_EN and offset = 16#100# then
              vec_a_r <= stored_data;
            elsif AFIB_VEC_EN and offset = 16#104# then
              vec_prod_r      <= vec_resadd_stage1(vec_a_r, stored_data, vec_add_wa_r, vec_add_wb_r);
              vec_resadd_pipe <= '1';
            elsif AFIB_VEC_EN and offset = 16#108# then
              pool_stride2_r <= stored_data(0);
              pool_phase_r   <= '0';
            elsif AFIB_VEC_EN and offset = 16#10c# then
              if pool_stride2_r = '1' then
                if pool_phase_r = '0' then
                  pool_max_lo <= max2_hw(stored_data(15 downto 0), stored_data(31 downto 16));
                  pool_avg_lo <= avg2_hw(stored_data(15 downto 0), stored_data(31 downto 16));
                  pool_phase_r <= '1';
                else
                  pool_max_word <= max2_hw(stored_data(15 downto 0), stored_data(31 downto 16)) & pool_max_lo;
                  pool_avg_word <= avg2_hw(stored_data(15 downto 0), stored_data(31 downto 16)) & pool_avg_lo;
                  pool_phase_r <= '0';
                end if;
              else
                pool_prev_r <= stored_data;
                if pool_phase_r = '0' then
                  pool_phase_r <= '1';
                else
                  pool_max_word <= max2_hw(pool_prev_r(31 downto 16), stored_data(15 downto 0)) &
                                   max2_hw(pool_prev_r(15 downto 0), pool_prev_r(31 downto 16));
                  pool_avg_word <= avg2_hw(pool_prev_r(31 downto 16), stored_data(15 downto 0)) &
                                   avg2_hw(pool_prev_r(15 downto 0), pool_prev_r(31 downto 16));
                end if;
              end if;
            elsif AFIB_VEC_EN and offset = 16#114# then
              vec_preact_in_r   <= stored_data;
              vec_preact_active <= '1';
              vec_preact_push   <= '1';
              vec_preact_idx    <= "00";
            elsif AFIB_VEC_EN and offset = 16#118# then
              vec_add_wa_r <= unsigned(stored_data(7 downto 0));
              vec_add_wb_r <= unsigned(stored_data(15 downto 8));
            elsif AFIB_VEC_EN and AFIB_SCRATCHPAD and (offset = 16#120# or offset = 16#124# or offset = 16#128#) then
              if stored_data(31 downto 16) /= x"8000" or stored_data(1 downto 0) /= "00" then
                access_response := slverr_c;
              elsif offset = 16#120# then
                vd_src_a_base <= unsigned(stored_data(15 downto 2));
              elsif offset = 16#124# then
                vd_src_b_base <= unsigned(stored_data(15 downto 2));
              else
                vd_dst_base <= unsigned(stored_data(15 downto 2));
              end if;
            elsif AFIB_VEC_EN and offset = 16#118# then
              rdata <= x"0000" & std_logic_vector(vec_add_wb_r) & std_logic_vector(vec_add_wa_r);
            elsif AFIB_VEC_EN and AFIB_SCRATCHPAD and offset = 16#12c# then
              vd_op_v    := to_integer(unsigned(stored_data(2 downto 0)));
              vd_ch_l2_v := to_integer(unsigned(stored_data(6 downto 4)));
              vd_zpad_v  := stored_data(7);
              vd_cnt_u   := unsigned(stored_data(23 downto 8));
              vd_cnt_v   := to_integer(vd_cnt_u);
              if vd_ch_l2_v = 0 then
                if vd_op_v = 0 and stored_data(3) = '1' then
                  eff_ch_l2_v := 0; -- legacy C=1 PreAct
                else
                  eff_ch_l2_v := 1; -- legacy C=2
                end if;
              else
                eff_ch_l2_v := vd_ch_l2_v;
              end if;
              -- Compute q2 = ceil(cnt/2) and q4 = ceil(cnt/4) in parallel (single adder level, no chaining)
              vd_q2_u := shift_right(resize(vd_cnt_u, 17) + 1, 1);
              vd_q4_u := shift_right(resize(vd_cnt_u, 17) + 3, 2);
              -- Unconditionally preload data/counter setup regs (safe: vd_busy='0' guaranteed above)
              vd_src_a            <= vd_src_a_base;
              vd_src_b            <= vd_src_b_base;
              vd_dst              <= vd_dst_base;
              vd_op               <= stored_data(1 downto 0);
              vd_flag             <= stored_data(3);
              vd_zpad2x           <= vd_zpad_v;
              vd_widx             <= "00";
              vd_rem              <= vd_cnt_v;
              vd_pa_in_rem        <= vd_cnt_v;
              vd_pa_out_rem       <= vd_cnt_v;
              vd_pa_words_to_read <= to_integer(vd_q4_u(14 downto 0));
              vd_pa_out_buf       <= (others => '0');
              vd_pa_ch            <= (others => '0');
              case eff_ch_l2_v is
                when 0      => vd_pa_ch_mask <= "0000";
                when 1      => vd_pa_ch_mask <= "0001";
                when 2      => vd_pa_ch_mask <= "0011";
                when 3      => vd_pa_ch_mask <= "0111";
                when others => vd_pa_ch_mask <= "1111";
              end case;
              case eff_ch_l2_v is
                when 2      => vd_wps <= "001";
                when 3      => vd_wps <= "010";
                when others => vd_wps <= "100";
              end case;
              if vd_op_v > 3 or vd_cnt_u = 0 or vd_ch_l2_v > 4 or
                 (vd_zpad_v = '1' and (vd_op_v /= 2 or eff_ch_l2_v < 1 or eff_ch_l2_v > 3 or (eff_ch_l2_v = 1 and stored_data(3) = '0'))) then
                access_response := slverr_c;
              else
                if vd_op_v <= 1 then
                  vd_in_words_u  := vd_q4_u(15 downto 0);
                  vd_out_words_u := vd_q4_u(15 downto 0);
                else
                  if vd_zpad_v = '1' then
                    out_ch_l2_v := eff_ch_l2_v + 1;
                  else
                    out_ch_l2_v := eff_ch_l2_v;
                  end if;
                  case eff_ch_l2_v is
                    when 1      => vd_in_words_u := vd_q2_u(15 downto 0);
                    when 2      => vd_in_words_u := vd_cnt_u;
                    when 3      =>
                      if vd_cnt_u(15) = '1' then vd_in_words_u := to_unsigned(16385, 16);
                      else vd_in_words_u := vd_cnt_u(14 downto 0) & '0'; end if;
                    when others =>
                      if vd_cnt_u(15 downto 14) /= "00" then vd_in_words_u := to_unsigned(16385, 16);
                      else vd_in_words_u := vd_cnt_u(13 downto 0) & "00"; end if;
                  end case;
                  case out_ch_l2_v is
                    when 1 =>
                      if stored_data(3) = '1' then vd_out_words_u := vd_q4_u(15 downto 0);
                      else vd_out_words_u := vd_q2_u(15 downto 0); end if;
                    when 2 =>
                      if stored_data(3) = '1' then vd_out_words_u := vd_q2_u(15 downto 0);
                      else vd_out_words_u := vd_cnt_u; end if;
                    when 3 =>
                      if stored_data(3) = '1' then
                        if vd_q2_u(15) = '1' then vd_out_words_u := to_unsigned(16385, 16);
                        else vd_out_words_u := vd_q2_u(14 downto 0) & '0'; end if;
                      else
                        if vd_cnt_u(15) = '1' then vd_out_words_u := to_unsigned(16385, 16);
                        else vd_out_words_u := vd_cnt_u(14 downto 0) & '0'; end if;
                      end if;
                    when others =>
                      if stored_data(3) = '1' then
                        if vd_q2_u(15 downto 14) /= "00" then vd_out_words_u := to_unsigned(16385, 16);
                        else vd_out_words_u := vd_q2_u(13 downto 0) & "00"; end if;
                      else
                        if vd_cnt_u(15 downto 14) /= "00" then vd_out_words_u := to_unsigned(16385, 16);
                        else vd_out_words_u := vd_cnt_u(13 downto 0) & "00"; end if;
                      end if;
                  end case;
                end if;
                if (resize(vd_src_a_base, 17) + resize(vd_in_words_u, 17)) > to_unsigned(16384, 17) or
                   (resize(vd_dst_base, 17) + resize(vd_out_words_u, 17)) > to_unsigned(16384, 17) or
                   (vd_op_v = 1 and (resize(vd_src_b_base, 17) + resize(vd_in_words_u, 17)) > to_unsigned(16384, 17)) then
                  access_response := slverr_c;
                else
                  vd_busy <= '1';
                  vd_done <= '0';
                  if vd_op_v = 0 then
                    vd_pa_active     <= '1';
                    vd_pa_push       <= '0';
                    vd_pa_rd_pending <= '0';
                    vd_pa_wr_pending <= '0';
                    vd_pa_last_wr    <= '0';
                    vd_state         <= VD_PA_PRIME;
                  elsif vd_op_v = 1 then
                    vd_state <= VD_RES_RD_A;
                  elsif eff_ch_l2_v >= 2 then
                    vd_state <= VD_PM_RD0;
                  elsif stored_data(3) = '1' then
                    vd_state <= VD_P2_RD0;
                  else
                    vd_state <= VD_P1_PRIME;
                  end if;
                end if;
              end if;
            elsif offset >= 16#400# and offset < 16#440# then
              quant_bias((offset - 16#400#) / 4) <= signed(stored_data);
            elsif offset >= 16#440# and offset < 16#480# then
              quant_multiplier((offset - 16#440#) / 4) <= signed(stored_data);
            elsif offset >= 16#480# and offset < 16#4c0# then
              if signed(stored_data) >= -31 and signed(stored_data) <= 30 then
                quant_shift((offset - 16#480#) / 4) <= to_integer(signed(stored_data(5 downto 0)));
              else
                access_response := slverr_c;
              end if;
            elsif offset = 16#4c0# and signed(stored_data(15 downto 8)) <= signed(stored_data(23 downto 16)) then
              quant_zero <= signed(stored_data(7 downto 0));
              quant_min  <= signed(stored_data(15 downto 8));
              quant_max  <= signed(stored_data(23 downto 16));
            elsif not AFIB_SCRATCHPAD and offset >= 16#800# and offset < 16#c00# then
              act_push   <= '1';
              core_wdata <= stored_data;
            elsif offset >= 16#1000# then
              w_we       <= '1';
              w_waddr    <= stored_addr(11 downto 2);
              core_wdata <= stored_data;
            else
              access_response := slverr_c;
            end if;
          end if;
          if access_response = okay_c then
            write_count_o <= write_count_o + 1;
          end if;
          bresp <= access_response;
          bvalid <= '1';
          address_pending <= '0';
          data_pending <= '0';
        end if;
      end if;
    end if;
  end process;

  monitor : process(clk)
  begin
    if rising_edge(clk) then
      if resetn = '0' then
        cycle_index            <= 0;
        write_address_cycle    <= 0;
        read_address_cycle     <= 0;
        write_service_cycles_o <= 0;
        read_service_cycles_o  <= 0;
      else
        cycle_index <= cycle_index + 1;
        if awvalid = '1' and awready = '1' then
          write_address_cycle <= cycle_index;
        end if;
        if bvalid = '1' and bready = '1' and bresp = okay_c then
          write_service_cycles_o <= write_service_cycles_o + (cycle_index - write_address_cycle);
        end if;
        if arvalid = '1' and arready = '1' then
          read_address_cycle <= cycle_index;
        end if;
        if rvalid = '1' and rready = '1' and rresp = okay_c then
          read_service_cycles_o <= read_service_cycles_o + (cycle_index - read_address_cycle);
        end if;
      end if;
    end if;
  end process;
end architecture;
