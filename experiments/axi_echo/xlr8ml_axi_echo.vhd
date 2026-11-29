library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library neorv32;
use neorv32.neorv32_package.all;

-- Simulation target for uncached 32-bit transfers over the packaged IP's bridge.
entity xlr8ml_axi_echo is
  port (
    clk        : in  std_ulogic;
    resetn     : in  std_ulogic;
    xbus_req_i : in  xbus_req_t;
    xbus_rsp_o : out xbus_rsp_t;
    write_count_o, read_count_o : out natural
  );
end entity;

architecture model of xlr8ml_axi_echo is
  constant base_addr_c : std_logic_vector(31 downto 0) := x"F0000000";
  constant okay_c   : std_logic_vector(1 downto 0) := "00";
  constant slverr_c : std_logic_vector(1 downto 0) := "10";
  constant decerr_c : std_logic_vector(1 downto 0) := "11";

  type memory_t is array (0 to 255) of std_logic_vector(31 downto 0);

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
    if address(31 downto 10) /= base_addr_c(31 downto 10) then
      return decerr_c;
    elsif address(1 downto 0) /= "00" or length /= x"00" or size /= "010" then
      return slverr_c;
    end if;
    return okay_c;
  end function;

  function word_index(address : std_logic_vector(31 downto 0)) return natural is
  begin
    return to_integer(unsigned(address(9 downto 2)));
  end function;
begin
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

  awready <= resetn and not address_pending and not bvalid;
  wready  <= resetn and not data_pending and not bvalid;
  arready <= resetn and not rvalid;

  target : process(clk, resetn)
    variable memory : memory_t := (others => (others => '0'));
    variable read_response : std_logic_vector(1 downto 0);
    variable index : natural range 0 to 255;
  begin
    if resetn = '0' then
      address_pending <= '0';
      data_pending    <= '0';
      bvalid          <= '0';
      rvalid          <= '0';
      bresp           <= okay_c;
      rresp           <= okay_c;
      rdata           <= (others => '0');
      write_count_o   <= 0;
      read_count_o    <= 0;
    elsif rising_edge(clk) then
      -- One read response stays valid until the bridge accepts it.
      if rvalid = '1' and rready = '1' then
        rvalid <= '0';
      end if;
      if arvalid = '1' and arready = '1' then
        read_response := response(araddr, arlen, arsize);
        rresp <= read_response;
        rdata <= (others => '0');
        if read_response = okay_c then
          rdata <= memory(word_index(araddr));
          read_count_o <= read_count_o + 1;
        end if;
        rvalid <= '1';
      end if;

      -- AW and W can arrive in either order.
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
        bresp <= stored_awresp;
        if stored_awresp = okay_c then
          if stored_wlast = '1' then
            index := word_index(stored_addr);
            write_count_o <= write_count_o + 1;
            for lane in 0 to 3 loop
              if stored_strobe(lane) = '1' then
                memory(index)(8 * lane + 7 downto 8 * lane) :=
                  stored_data(8 * lane + 7 downto 8 * lane);
              end if;
            end loop;
          else
            bresp <= slverr_c;
          end if;
        end if;
        bvalid <= '1';
        address_pending <= '0';
        data_pending <= '0';
      end if;
    end if;
  end process;
end architecture;
