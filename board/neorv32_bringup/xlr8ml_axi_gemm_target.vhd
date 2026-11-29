-- Target protocol derived from experiments/axi_gemm/xlr8ml_axi_gemm.vhd.
-- SHA-256 of original RTL: e09aa9a9560eb595eab5cab17303a66e792ca49894fe584f2c62bbc04cca2b29.
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity xlr8ml_axi_gemm_target is
  generic (K_DEPTH : positive := 4);
  port (
    clk        : in  std_ulogic;
    resetn     : in  std_ulogic;
    awaddr   : in  std_logic_vector(31 downto 0);
    awlen    : in  std_logic_vector(7 downto 0);
    awsize   : in  std_logic_vector(2 downto 0);
    awvalid  : in  std_logic;
    awready  : out std_logic;
    wdata    : in  std_logic_vector(31 downto 0);
    wstrb    : in  std_logic_vector(3 downto 0);
    wlast    : in  std_logic;
    wvalid   : in  std_logic;
    wready   : out std_logic;
    araddr   : in  std_logic_vector(31 downto 0);
    arlen    : in  std_logic_vector(7 downto 0);
    arsize   : in  std_logic_vector(2 downto 0);
    arvalid  : in  std_logic;
    arready  : out std_logic;
    rdata    : out std_logic_vector(31 downto 0);
    rresp    : out std_logic_vector(1 downto 0);
    rvalid   : out std_logic;
    rready   : in  std_logic;
    bresp    : out std_logic_vector(1 downto 0);
    bvalid   : out std_logic;
    bready   : in  std_logic;
    write_count_o, read_count_o : out natural;
    tile_count_o, compute_cycles_o : out natural := 0;
    write_service_cycles_o, read_service_cycles_o : out natural := 0
  );
end entity;

architecture rtl of xlr8ml_axi_gemm_target is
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
  signal tile_c : std_logic_vector(511 downto 0);
  signal operation_active, done_sticky, counting : std_logic;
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
begin
  assert K_DEPTH = 4 or K_DEPTH = 8
    report "The AXI register map supports K_DEPTH=4 or K_DEPTH=8."
    severity failure;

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

  awready <= resetn and not address_pending and not bvalid;
  wready  <= resetn and not data_pending and not bvalid;
  arready <= resetn and not rvalid;

  target : process(clk, resetn)
    variable access_response : std_logic_vector(1 downto 0);
    variable offset : natural range 0 to 255;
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
      core_reset       <= '1';
      core_start       <= '0';
      operation_active <= '0';
      done_sticky      <= '0';
      counting         <= '0';
      running_cycles   <= (others => '0');
      core_cycles      <= (others => '0');
      tile_a           <= (others => '0');
      tile_b           <= (others => '0');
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
          operation_active <= '0';
          done_sticky <= '1';
        else
          running_cycles <= running_cycles + 1;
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
          if offset = status_offset_c then
            rdata(0) <= done_sticky;
            rdata(1) <= operation_active;
          elsif offset = cycles_offset_c and done_sticky = '1' then
            rdata <= std_logic_vector(core_cycles);
          elsif offset >= c_offset_c and offset < c_offset_c + result_bytes_c and done_sticky = '1' then
            word_lsb := (offset - c_offset_c) * 8;
            rdata <= tile_c(word_lsb + 31 downto word_lsb);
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
          if stored_wlast /= '1' or operation_active = '1' or core_reset = '1' then
            access_response := slverr_c;
          elsif offset = start_offset_c then
            if stored_strobe(0) = '1' and stored_data(0) = '1' then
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
          elsif offset >= b_offset_c and offset < b_offset_c + operand_bytes_c then
            word_lsb := (offset - b_offset_c) * 8;
            for lane in 0 to 3 loop
              if stored_strobe(lane) = '1' then
                byte_lsb := word_lsb + 8 * lane;
                tile_b(byte_lsb + 7 downto byte_lsb) <= stored_data(lane * 8 + 7 downto lane * 8);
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
