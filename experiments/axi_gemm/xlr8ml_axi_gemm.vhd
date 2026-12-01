library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library neorv32;
use neorv32.neorv32_package.all;

-- AXI register target for the 4x4 GEMM tile at reduction depths 4 and 8.
entity xlr8ml_axi_gemm is
  generic (
    K_DEPTH    : positive := 4;
    RESIDENT_B : boolean  := false;
    PACKED_INT8 : boolean := false
  );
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

architecture model of xlr8ml_axi_gemm is
  constant base_addr_c : std_logic_vector(31 downto 0) := x"F0000000";
  constant okay_c   : std_logic_vector(1 downto 0) := "00";
  constant slverr_c : std_logic_vector(1 downto 0) := "10";
  constant decerr_c : std_logic_vector(1 downto 0) := "11";

  constant start_offset_c : natural := 16#00#;
  constant status_offset_c : natural := 16#04#;
  constant cycles_offset_c : natural := 16#08#;
  constant a_offset_c : natural := 16#10#;
  constant b_offset_c : natural := 8 * K_DEPTH;
  constant c_offset_c : natural := 16 * K_DEPTH;
  constant operand_bytes_c : natural := 4 * K_DEPTH;
  constant result_bytes_c : natural := 64;
  constant packed_result_bytes_c : natural := 16;
  constant channel_count_c : natural := 16;
  constant quant_global_offset_c : natural := 16#c0#;

  component systolic4x4_os is
    generic (K : integer := 4);
    port (
      clk, reset, start : in std_logic;
      matrix_a, matrix_b : in std_logic_vector(32*K-1 downto 0);
      busy, done : out std_logic;
      matrix_c : out std_logic_vector(511 downto 0)
    );
  end component;

  signal core_reset, core_start, core_busy, core_done : std_logic;
  signal tile_a, tile_b : std_logic_vector(8*operand_bytes_c-1 downto 0);
  type weight_banks_t is array (0 to 3) of std_logic_vector(8*operand_bytes_c-1 downto 0);
  signal weight_banks : weight_banks_t;
  signal selected_b : natural range 0 to 3;
  signal tile_c : std_logic_vector(511 downto 0);
  subtype int32_t is signed(31 downto 0);
  subtype int8_t is signed(7 downto 0);
  type int32_channels_t is array (0 to channel_count_c - 1) of int32_t;
  type shift_channels_t is array (0 to channel_count_c - 1) of integer range -31 to 30;
  signal quant_bias, quant_multiplier : int32_channels_t;
  signal quant_shift : shift_channels_t;
  signal quant_zero, quant_min, quant_max : int8_t;
  signal quant_group : natural range 0 to 3;
  signal requant_active, packing : std_logic;
  signal packed_index, requant_index : unsigned(3 downto 0);
  signal requant_valid : std_logic;
  signal requant_value : int8_t;
  signal packed_c : std_logic_vector(8*packed_result_bytes_c-1 downto 0);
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
    if PACKED_INT8 and address(31 downto 9) = base_addr_c(31 downto 9) and address(8) = '1' then
      if address(1 downto 0) /= "00" or length /= x"00" or size /= "010" then
        return slverr_c;
      end if;
      return okay_c;
    end if;
    if address(31 downto 8) /= base_addr_c(31 downto 8)
       or (K_DEPTH = 4 and address(7) = '1') then
      return decerr_c;
    elsif address(1 downto 0) /= "00" or length /= x"00" or size /= "010" then
      return slverr_c;
    end if;
    return okay_c;
  end function;

  function byte_offset(address : std_logic_vector(31 downto 0)) return natural is
  begin
    return to_integer(unsigned(address(7 downto 0)));
  end function;
  function decode_weight_bank(offset : natural) return integer is
  begin
    if offset >= b_offset_c and offset < b_offset_c + operand_bytes_c then
      return 0;
    end if;
    if RESIDENT_B then
      case offset is
        when 16#60# to 16#7f# => return 1;
        when 16#c0# to 16#df# => return 2;
        when 16#e0# to 16#ff# => return 3;
        when others => null;
      end case;
    end if;
    return -1;
  end function;

begin
  assert K_DEPTH = 4 or K_DEPTH = 8
    report "The AXI register map supports K_DEPTH=4 or K_DEPTH=8."
    severity failure;
  assert not RESIDENT_B or K_DEPTH = 8
    report "Resident weights require the K_DEPTH=8 register map."
    severity failure;

  tile_b <= weight_banks(selected_b);

  assert not PACKED_INT8 or K_DEPTH = 8
    report "Packed INT8 results require the K_DEPTH=8 register map."
    severity failure;

  bridge_inst : entity neorv32.xbus2axi4_bridge
    generic map (
      BURST_EN  => false,
      BURST_LEN => 4
    )
    port map (
      clk           => clk,
      resetn        => resetn,
      xbus_req_i    => xbus_req_i,
      xbus_rsp_o    => xbus_rsp_o,
      m_axi_awaddr  => awaddr,
      m_axi_awlen   => awlen,
      m_axi_awsize  => awsize,
      m_axi_awburst => open,
      m_axi_awcache => open,
      m_axi_awprot  => open,
      m_axi_awvalid => awvalid,
      m_axi_awready => awready,
      m_axi_wdata   => wdata,
      m_axi_wstrb   => wstrb,
      m_axi_wlast   => wlast,
      m_axi_wvalid  => wvalid,
      m_axi_wready  => wready,
      m_axi_araddr  => araddr,
      m_axi_arlen   => arlen,
      m_axi_arsize  => arsize,
      m_axi_arburst => open,
      m_axi_arcache => open,
      m_axi_arprot  => open,
      m_axi_arvalid => arvalid,
      m_axi_arready => arready,
      m_axi_rdata   => rdata,
      m_axi_rresp   => rresp,
      m_axi_rlast   => rvalid,
      m_axi_rvalid  => rvalid,
      m_axi_rready  => rready,
      m_axi_bresp   => bresp,
      m_axi_bvalid  => bvalid,
      m_axi_bready  => bready
    );

  array_inst : systolic4x4_os
    generic map (K => K_DEPTH)
    port map (
      clk => clk,
      reset => core_reset,
      start => core_start,
      matrix_a => tile_a,
      matrix_b => tile_b,
      busy => core_busy,
      done => core_done,
      matrix_c => tile_c
    );

  packed_output : if PACKED_INT8 generate
    type result_words_t is array (0 to 15) of int32_t;
    signal result_words : result_words_t;
    signal channel : natural range 0 to channel_count_c - 1;
  begin
    unpack_accumulators : for i in result_words'range generate
      result_words(i) <= signed(tile_c(32*i + 31 downto 32*i));
    end generate;
    channel <= quant_group * 4 + to_integer(packed_index(1 downto 0));
    requantizer : entity work.xlr8ml_vww_requant
      port map (
        clk => clk, resetn => resetn, valid_i => packing, index_i => packed_index,
        raw_i => result_words(to_integer(packed_index)), bias_i => quant_bias(channel),
        multiplier_i => quant_multiplier(channel), exponent_i => to_signed(quant_shift(channel), 6),
        zero_i => quant_zero, min_i => quant_min, max_i => quant_max,
        valid_o => requant_valid, index_o => requant_index, value_o => requant_value
      );
  end generate;

  awready <= resetn and not address_pending and not bvalid;
  wready  <= resetn and not data_pending and not bvalid;
  arready <= resetn and not rvalid;

  target : process(clk, resetn)
    variable access_response : std_logic_vector(1 downto 0);
    variable offset : natural range 0 to 255;
    variable word_lsb, byte_lsb : natural;
    variable weight_bank : integer range -1 to 3;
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
      core_reset       <= '1';
      core_start       <= '0';
      operation_active <= '0';
      done_sticky      <= '0';
      counting         <= '0';
      running_cycles   <= (others => '0');
      core_cycles      <= (others => '0');
      tile_a           <= (others => '0');
      weight_banks     <= (others => (others => '0'));
      selected_b       <= 0;
      quant_bias       <= (others => (others => '0'));
      quant_multiplier <= (others => (others => '0'));
      quant_shift      <= (others => 0);
      quant_zero       <= (others => '0');
      quant_min        <= (others => '0');
      quant_max        <= (others => '0');
      quant_group      <= 0;
      requant_active   <= '0';
      packing          <= '0';
      packed_index     <= (others => '0');
      packed_c         <= (others => '0');
      requant_cycles_o <= 0;
    elsif rising_edge(clk) then
      -- The array samples its synchronous reset on the first clock edge.
      core_reset <= '0';
      core_start <= '0';

      if core_start = '1' and core_busy = '0' then
        counting <= '1';
        running_cycles <= (others => '0');
      elsif counting = '1' then
        if core_done = '1' then
          -- The array published this pulse and C at the previous edge.
          -- Do not charge the extra edge needed to observe the pulse here.
          core_cycles <= running_cycles;
          tile_count_o <= tile_count_o + 1;
          compute_cycles_o <= compute_cycles_o + to_integer(running_cycles);
          counting <= '0';
          if PACKED_INT8 then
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

      if PACKED_INT8 and requant_active = '1' then
        requant_cycles_o <= requant_cycles_o + 1;
        if packing = '1' then
          if packed_index = 15 then
            packing <= '0';
          else
            packed_index <= packed_index + 1;
          end if;
        end if;
        if requant_valid = '1' then
          byte_lsb := to_integer(requant_index) * 8;
          packed_c(byte_lsb + 7 downto byte_lsb) <= std_logic_vector(requant_value);
          if requant_index = 15 then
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
          offset := byte_offset(araddr);
          if PACKED_INT8 and araddr(8) = '1' then
            access_response := slverr_c;
          elsif offset = status_offset_c then
            rdata(0) <= done_sticky;
            rdata(1) <= operation_active;
          elsif offset = cycles_offset_c and done_sticky = '1' then
            rdata <= std_logic_vector(core_cycles);
          elsif offset >= c_offset_c and offset < c_offset_c + result_bytes_c and done_sticky = '1' then
            word_lsb := (offset - c_offset_c) * 8;
            if not PACKED_INT8 then
              rdata <= tile_c(word_lsb + 31 downto word_lsb);
            elsif offset < c_offset_c + packed_result_bytes_c then
              rdata <= packed_c(word_lsb + 31 downto word_lsb);
            else
              access_response := slverr_c;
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

      -- The AXI address and data channels can complete in either order.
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
          offset := byte_offset(stored_addr);
          weight_bank := decode_weight_bank(offset);
          if stored_wlast /= '1' or operation_active = '1' or core_reset = '1' then
            access_response := slverr_c;
          elsif PACKED_INT8 and stored_addr(8) = '1' then
            if stored_strobe /= "1111" then
              access_response := slverr_c;
            elsif offset < 16#40# then
              quant_bias(offset / 4) <= signed(stored_data);
            elsif offset < 16#80# then
              quant_multiplier((offset - 16#40#) / 4) <= signed(stored_data);
            elsif offset < quant_global_offset_c then
              if signed(stored_data) >= -31 and signed(stored_data) <= 30 then
                quant_shift((offset - 16#80#) / 4) <= to_integer(signed(stored_data));
              else
                access_response := slverr_c;
              end if;
            elsif offset = quant_global_offset_c and signed(stored_data(15 downto 8)) <=
                                                      signed(stored_data(23 downto 16)) then
              quant_zero <= signed(stored_data(7 downto 0));
              quant_min <= signed(stored_data(15 downto 8));
              quant_max <= signed(stored_data(23 downto 16));
            else
              access_response := slverr_c;
            end if;
          elsif offset = start_offset_c then
            if stored_strobe(0) = '1' and stored_data(0) = '1' then
              if RESIDENT_B then
                -- The array samples the selected bank with core_start on the next edge.
                selected_b <= to_integer(unsigned(stored_data(2 downto 1)));
              end if;
              if PACKED_INT8 then
                quant_group <= to_integer(unsigned(stored_data(2 downto 1)));
              end if;
              core_start <= '1';
              operation_active <= '1';
              done_sticky <= '0';
            else
              access_response := slverr_c;
            end if;
          elsif offset >= a_offset_c and offset < a_offset_c + operand_bytes_c then
            word_lsb := (offset - a_offset_c) * 8;
            for lane in 0 to 3 loop
              if stored_strobe(lane) = '1' then
                byte_lsb := word_lsb + 8 * lane;
                tile_a(byte_lsb + 7 downto byte_lsb) <= stored_data(lane * 8 + 7 downto lane * 8);
              end if;
            end loop;
          elsif weight_bank >= 0 then
            -- All B banks are aligned to the operand size in bytes.
            word_lsb := (offset mod operand_bytes_c) * 8;
            for lane in 0 to 3 loop
              if stored_strobe(lane) = '1' then
                byte_lsb := word_lsb + 8 * lane;
                weight_banks(weight_bank)(byte_lsb + 7 downto byte_lsb) <=
                  stored_data(lane * 8 + 7 downto lane * 8);
              end if;
            end loop;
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
  -- Observe only successful AXI transactions. Each channel has at most one
  -- outstanding response. The write interval includes any wait for W after AW.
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
