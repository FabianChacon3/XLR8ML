library ieee;
use ieee.std_logic_1164.all;

library neorv32;

entity ddr2_probe_soc is
  port (
    clk, resetn, ddr_ready : in std_logic;
    report_gpio : out std_logic_vector(31 downto 0);
    awaddr, araddr : out std_logic_vector(31 downto 0);
    awlen, arlen : out std_logic_vector(7 downto 0);
    awsize, arsize : out std_logic_vector(2 downto 0);
    awburst, arburst : out std_logic_vector(1 downto 0);
    awcache, arcache : out std_logic_vector(3 downto 0);
    awprot, arprot : out std_logic_vector(2 downto 0);
    awvalid, arvalid, wvalid, wlast, bready, rready : out std_logic;
    awready, arready, wready, bvalid, rvalid, rlast : in std_logic;
    wstrb : out std_logic_vector(3 downto 0);
    wdata : out std_logic_vector(31 downto 0);
    rdata : in std_logic_vector(31 downto 0);
    bresp, rresp : in std_logic_vector(1 downto 0)
  );
end entity;

architecture rtl of ddr2_probe_soc is
begin
  cpu : entity neorv32.neorv32_vivado_ip
    generic map (
      CLOCK_FREQUENCY => 81_250_000,
      BOOT_MODE_SELECT => 2,
      IMEM_EN => true, IMEM_SIZE => 16384,
      DMEM_EN => true, DMEM_SIZE => 65536,
      RISCV_ISA_M => true, RISCV_ISA_Zicntr => true,
      ICACHE_EN => false, DCACHE_EN => false,
      XBUS_EN => true, CACHE_BURSTS_EN => false, XBUS_TIMEOUT => 2048,
      IO_UART0_EN => true, IO_DMA_EN => true, IO_GPIO_EN => true, IO_GPIO_OUT_NUM => 32
    )
    port map (
      clk => clk, resetn => resetn, gpio_i(0) => ddr_ready, gpio_o => report_gpio,
      dmi_req_op_i => (others => '0'), dmi_req_addr_i => (others => '0'),
      uart0_rxd_i => '1', uart0_ctsn_i => '0',
      m_axi_awaddr => awaddr, m_axi_awlen => awlen, m_axi_awsize => awsize,
      m_axi_awburst => awburst, m_axi_awcache => awcache, m_axi_awprot => awprot,
      m_axi_awvalid => awvalid, m_axi_awready => awready,
      m_axi_wdata => wdata, m_axi_wstrb => wstrb, m_axi_wlast => wlast,
      m_axi_wvalid => wvalid, m_axi_wready => wready,
      m_axi_bresp => bresp, m_axi_bvalid => bvalid, m_axi_bready => bready,
      m_axi_araddr => araddr, m_axi_arlen => arlen, m_axi_arsize => arsize,
      m_axi_arburst => arburst, m_axi_arcache => arcache, m_axi_arprot => arprot,
      m_axi_arvalid => arvalid, m_axi_arready => arready,
      m_axi_rdata => rdata, m_axi_rresp => rresp, m_axi_rlast => rlast,
      m_axi_rvalid => rvalid, m_axi_rready => rready
    );
end architecture;
