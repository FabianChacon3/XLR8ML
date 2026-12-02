library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library neorv32;
use neorv32.neorv32_package.all;

-- AXI4-Lite register target for the 1D sliding-window Conv1D engine (16x2 MACs) with packed INT8 output.
entity xlr8ml_axi_conv1d is
  port (
    clk        : in  std_ulogic;
    resetn     : in  std_ulogic;
    xbus_req_i : in  xbus_req_t;
    xbus_rsp_o : out xbus_rsp_t;
    write_count_o, read_count_o : out natural;
    tile_count_o, compute_cycles_o : out natural := 0;
    write_service_cycles_o, read_service_cycles_o : out natural := 0;
    requant_cycles_o : out natural := 0
  );
end entity;

architecture model of xlr8ml_axi_conv1d is
  constant base_addr_c : std_logic_vector(31 downto 0) := x"F0000000";
  constant okay_c   : std_logic_vector(1 downto 0) := "00";
  constant slverr_c : std_logic_vector(1 downto 0) := "10";
  constant decerr_c : std_logic_vector(1 downto 0) := "11";

  constant channel_count_c : natural := 16;
  constant result_count_c  : natural := 32;

  component conv1d_sliding_tile is
    generic (
      LANES        : integer := 16;
      OUT_CH       : integer := 2;
      RING_WORDS   : integer := 256;
      WEIGHT_WORDS : integer := 1024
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
      results        : out std_logic_vector(1023 downto 0)
    );
  end component;

  signal core_reset, core_start, core_acc_clear, core_busy, core_done : std_logic;
  signal cfg_write, act_push, w_we : std_logic;
  signal cfg_cin_log2, cfg_cout_log2, core_out_group : std_logic_vector(2 downto 0);
  signal cfg_stride2 : std_logic;
  signal cfg_kernel_m1 : std_logic_vector(3 downto 0);
  signal cfg_len_in, core_out_pos : std_logic_vector(11 downto 0);
  signal w_waddr : std_logic_vector(9 downto 0);
  signal core_wdata : std_logic_vector(31 downto 0);
  signal tile_c : std_logic_vector(1023 downto 0);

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
  signal packed_index, requant_index : unsigned(4 downto 0);
  signal channel : natural range 0 to channel_count_c - 1;
  signal requant_valid : std_logic;
  signal requant_value : int8_t;
  signal packed_c : std_logic_vector(8*result_count_c - 1 downto 0);

  signal operation_active, done_sticky, counting : std_logic;
  signal running_cycles, core_cycles : unsigned(31 downto 0);
  signal cycle_index, write_address_cycle, read_address_cycle : natural;

  signal awaddr, wdata, araddr, rdata : std_logic_vector(31 downto 0);
  signal awlen, arlen : std_logic_vector(7 downto 0);
  signal awsize, arsize : std_logic_vector(2 downto 0);
  signal wstrb : std_logic_vector(3 downto 0);
  signal bresp, rresp : std_logic_vector(1 downto 0);
  signal awvalid, awready, wvalid, wready, wlast : std_logic;
  signal bvalid, bready, arvalid, arready, rvalid, rready : std_logic;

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
  bridge_inst : entity neorv32.xbus2axi4_bridge
    generic map (BURST_EN => false, BURST_LEN => 4)
    port map (
      clk => clk, resetn => resetn,
      xbus_req_i => xbus_req_i, xbus_rsp_o => xbus_rsp_o,
      m_axi_awaddr => awaddr, m_axi_awlen => awlen, m_axi_awsize => awsize,
      m_axi_awburst => open, m_axi_awcache => open, m_axi_awprot => open,
      m_axi_awvalid => awvalid, m_axi_awready => awready,
      m_axi_wdata => wdata, m_axi_wstrb => wstrb, m_axi_wlast => wlast,
      m_axi_wvalid => wvalid, m_axi_wready => wready,
      m_axi_araddr => araddr, m_axi_arlen => arlen, m_axi_arsize => arsize,
      m_axi_arburst => open, m_axi_arcache => open, m_axi_arprot => open,
      m_axi_arvalid => arvalid, m_axi_arready => arready,
      m_axi_rdata => rdata, m_axi_rresp => rresp, m_axi_rlast => rvalid,
      m_axi_rvalid => rvalid, m_axi_rready => rready,
      m_axi_bresp => bresp, m_axi_bvalid => bvalid, m_axi_bready => bready
    );

  array_inst : conv1d_sliding_tile
    port map (
      clk => clk, reset => core_reset,
      cfg_write => cfg_write, cfg_cin_log2 => cfg_cin_log2, cfg_cout_log2 => cfg_cout_log2,
      cfg_stride2 => cfg_stride2, cfg_kernel_m1 => cfg_kernel_m1, cfg_len_in => cfg_len_in,
      act_push => act_push, act_wdata => core_wdata,
      w_we => w_we, w_waddr => w_waddr, w_wdata => core_wdata,
      start => core_start, acc_clear => core_acc_clear,
      out_group => core_out_group, out_pos => core_out_pos,
      busy => core_busy, done => core_done, results => tile_c
    );

  unpack_accumulators : for i in result_words'range generate
    result_words(i) <= signed(tile_c(32*i + 31 downto 32*i));
  end generate;
  channel <= to_integer(unsigned(core_out_group)) * 2 + to_integer(packed_index(0 downto 0));
  requantizer : entity work.xlr8ml_vww_requant
    generic map (INDEX_WIDTH => 5)
    port map (
      clk => clk, resetn => resetn, valid_i => packing, index_i => packed_index,
      raw_i => result_words(to_integer(packed_index)), bias_i => quant_bias(channel),
      multiplier_i => quant_multiplier(channel), exponent_i => to_signed(quant_shift(channel), 6),
      zero_i => quant_zero, min_i => quant_min, max_i => quant_max,
      valid_o => requant_valid, index_o => requant_index, value_o => requant_value
    );

  awready <= resetn and not address_pending and not bvalid;
  wready  <= resetn and not data_pending and not bvalid;
  arready <= resetn and not rvalid;

  target : process(clk, resetn)
    variable access_response : std_logic_vector(1 downto 0);
    variable offset : natural range 0 to 8191;
    variable word_lsb, byte_lsb : natural;
  begin
    if resetn = '0' then
      address_pending  <= '0';
      data_pending     <= '0';
      bvalid           <= '0';
      rvalid           <= '0';
      bresp            <= okay_c;
      rresp            <= okay_c;
      rdata            <= (others => '0');
      write_count_o    <= 0;
      read_count_o     <= 0;
      tile_count_o     <= 0;
      compute_cycles_o <= 0;
      requant_cycles_o <= 0;
      core_reset       <= '1';
      core_start       <= '0';
      core_acc_clear   <= '1';
      cfg_write        <= '0';
      act_push         <= '0';
      w_we             <= '0';
      cfg_cin_log2     <= (others => '0');
      cfg_cout_log2    <= "001";
      cfg_stride2      <= '0';
      cfg_kernel_m1    <= (others => '1');
      cfg_len_in       <= (others => '0');
      core_out_group   <= (others => '0');
      core_out_pos     <= (others => '0');
      w_waddr          <= (others => '0');
      core_wdata       <= (others => '0');
      quant_bias       <= (others => (others => '0'));
      quant_multiplier <= (others => (others => '0'));
      quant_shift      <= (others => 0);
      quant_zero       <= (others => '0');
      quant_min        <= (others => '0');
      quant_max        <= (others => '0');
      requant_en_r     <= '1';
      requant_active   <= '0';
      packing          <= '0';
      packed_index     <= (others => '0');
      packed_c         <= (others => '0');
      operation_active <= '0';
      done_sticky      <= '0';
      counting         <= '0';
      running_cycles   <= (others => '0');
      core_cycles      <= (others => '0');
    elsif rising_edge(clk) then
      core_reset <= '0';
      core_start <= '0';
      cfg_write  <= '0';
      act_push   <= '0';
      w_we       <= '0';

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
            requant_active <= '1';
            packing <= '1';
            packed_index <= (others => '0');
          else
            operation_active <= '0';
            done_sticky <= '1';
          end if;
        else
          running_cycles <= running_cycles + 1;
        end if;
      end if;

      if requant_active = '1' then
        requant_cycles_o <= requant_cycles_o + 1;
        if packing = '1' then
          if packed_index = 31 then
            packing <= '0';
          else
            packed_index <= packed_index + 1;
          end if;
        end if;
        if requant_valid = '1' then
          byte_lsb := to_integer(requant_index) * 8;
          packed_c(byte_lsb + 7 downto byte_lsb) <= std_logic_vector(requant_value);
          if requant_index = 31 then
            requant_active <= '0';
            operation_active <= '0';
            done_sticky <= '1';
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
          elsif offset >= 16#300# and offset < 16#380# and done_sticky = '1' then
            if requant_en_r = '1' then
              if offset < 16#320# then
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
        if access_response = okay_c then
          read_count_o <= read_count_o + 1;
        end if;
        rresp <= access_response;
        rvalid <= '1';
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
          if stored_wlast /= '1' or operation_active = '1' or core_reset = '1' then
            access_response := slverr_c;
          elsif stored_strobe /= "1111" and offset /= 16#000# then
            access_response := slverr_c;
          elsif offset = 16#000# then
            if stored_strobe(0) = '1' and stored_data(0) = '1' then
              core_acc_clear <= stored_data(1);
              requant_en_r   <= stored_data(2);
              core_out_group <= stored_data(6 downto 4);
              core_out_pos   <= stored_data(19 downto 8);
              core_start     <= '1';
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
            cfg_write     <= '1';
          elsif offset >= 16#400# and offset < 16#440# then
            quant_bias((offset - 16#400#) / 4) <= signed(stored_data);
          elsif offset >= 16#440# and offset < 16#480# then
            quant_multiplier((offset - 16#440#) / 4) <= signed(stored_data);
          elsif offset >= 16#480# and offset < 16#4c0# then
            if signed(stored_data) >= -31 and signed(stored_data) <= 30 then
              quant_shift((offset - 16#480#) / 4) <= to_integer(signed(stored_data));
            else
              access_response := slverr_c;
            end if;
          elsif offset = 16#4c0# and signed(stored_data(15 downto 8)) <= signed(stored_data(23 downto 16)) then
            quant_zero <= signed(stored_data(7 downto 0));
            quant_min  <= signed(stored_data(15 downto 8));
            quant_max  <= signed(stored_data(23 downto 16));
          elsif offset >= 16#800# and offset < 16#c00# then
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
  end process;

  monitor : process(clk, resetn)
  begin
    if resetn = '0' then
      cycle_index            <= 0;
      write_address_cycle    <= 0;
      read_address_cycle     <= 0;
      write_service_cycles_o <= 0;
      read_service_cycles_o  <= 0;
    elsif rising_edge(clk) then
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
  end process;
end architecture;
