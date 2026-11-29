-- Target protocol derived from experiments/axi_echo/xlr8ml_axi_echo.vhd.
-- SHA-256 of original RTL: 866bc22871aa6de323169a7f8ea8fd13295c19670684abdf4e94528234be8e45.
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity xlr8ml_axi_echo_target is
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
    write_count_o, read_count_o : out natural
  );
end entity;

architecture rtl of xlr8ml_axi_echo_target is
  constant okay_c   : std_logic_vector(1 downto 0) := "00";
  constant slverr_c : std_logic_vector(1 downto 0) := "10";
  constant decerr_c : std_logic_vector(1 downto 0) := "11";

  type memory_t is array (0 to 255) of std_logic_vector(31 downto 0);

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
    if address(31 downto 11) /= "111100000000000000010" and
       address(31 downto 11) /= "000100000000000000000" then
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
        if read_response = okay_c and araddr(10) = '0' then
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
          if stored_wlast = '1' and stored_addr(10) = '1' then
            if stored_addr(9 downto 0) = "0000000000" and stored_strobe = "1111" then
              if stored_data = x"EC40D00E" then
                report "COMMON_COUNT," & natural'image(write_count_o) & "," & natural'image(read_count_o);
                std.env.finish;
              else
                report "COMMON_WORD," & to_hstring(stored_data);
              end if;
            else
              bresp <= slverr_c;
            end if;
          elsif stored_wlast = '1' then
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
