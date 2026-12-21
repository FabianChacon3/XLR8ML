library ieee;
use ieee.std_logic_1164.all;

library neorv32;

entity xlr8ml_nexys_top is
  generic (
    K_DEPTH       : positive := 8;
    PACKED_INT8   : boolean  := false;
    CONV_PACKED   : boolean  := false;
    AFIB_1D       : boolean  := false;
    AFIB_LANES    : positive := 16;
    AFIB_OUT_CH   : positive := 2;
    AFIB_PIPE_DSP : natural  := 0;
    AFIB_VEC_EN   : boolean  := false;
    AFIB_SCRATCHPAD : boolean := false;
    CFU_EN        : boolean  := false
  );
  port (
    clk_0         : in  std_logic;
    resetn_0      : in  std_logic;
    uart0_rxd_i_0 : in  std_logic;
    uart0_txd_o_0 : out std_logic
  );
end entity;

architecture rtl of xlr8ml_nexys_top is
  signal m_awaddr : std_logic_vector(31 downto 0);
  signal m_awlen : std_logic_vector(7 downto 0);
  signal m_awsize : std_logic_vector(2 downto 0);
  signal m_awvalid : std_logic;
  signal m_awready : std_logic;
  signal m_wdata : std_logic_vector(31 downto 0);
  signal m_wstrb : std_logic_vector(3 downto 0);
  signal m_wlast : std_logic;
  signal m_wvalid : std_logic;
  signal m_wready : std_logic;
  signal m_araddr : std_logic_vector(31 downto 0);
  signal m_arlen : std_logic_vector(7 downto 0);
  signal m_arsize : std_logic_vector(2 downto 0);
  signal m_arvalid : std_logic;
  signal m_arready : std_logic;
  signal m_rdata : std_logic_vector(31 downto 0);
  signal m_rresp : std_logic_vector(1 downto 0);
  signal m_rvalid : std_logic;
  signal m_rready : std_logic;
  signal m_rlast : std_logic;
  signal m_bresp : std_logic_vector(1 downto 0);
  signal m_bvalid : std_logic;
  signal m_bready : std_logic;
  signal echo_awvalid, gemm_awvalid : std_logic;
  signal echo_awready, gemm_awready : std_logic;
  signal echo_wvalid, gemm_wvalid : std_logic;
  signal echo_wready, gemm_wready : std_logic;
  signal echo_arvalid, gemm_arvalid : std_logic;
  signal echo_arready, gemm_arready : std_logic;
  signal echo_rdata, gemm_rdata : std_logic_vector(31 downto 0);
  signal echo_rresp, gemm_rresp : std_logic_vector(1 downto 0);
  signal echo_rvalid, gemm_rvalid : std_logic;
  signal echo_rready, gemm_rready : std_logic;
  signal echo_bresp, gemm_bresp : std_logic_vector(1 downto 0);
  signal echo_bvalid, gemm_bvalid : std_logic;
  signal echo_bready, gemm_bready : std_logic;

  signal reset_sync : std_logic_vector(1 downto 0) := (others => '0');
  attribute ASYNC_REG : string;
  attribute ASYNC_REG of reset_sync : signal is "TRUE";
  signal resetn : std_logic;
  signal aw_echo, ar_echo : std_logic;
  signal write_echo, read_echo : std_logic;
  signal write_pending, read_pending : std_logic;
  signal spad_en : std_logic;
  signal spad_addr : std_logic_vector(13 downto 0);
  signal spad_wstrb : std_logic_vector(3 downto 0);
  signal spad_wdata : std_logic_vector(31 downto 0);
  signal spad_rdata : std_logic_vector(31 downto 0) := (others => '0');
  signal c1d_writes, c1d_reads : natural;
  signal c1d_tiles, c1d_compute_cycles, c1d_requant_cycles : natural;
  signal c1d_spad_in_cycles, c1d_spad_out_cycles : natural;
  signal c1d_layers, c1d_autotile_cycles : natural;
  signal c1d_weight_dma_cycles, c1d_vd_total_cycles : natural;
  signal c1d_w_srv_cycles, c1d_r_srv_cycles : natural;

  function echo_selected(address : std_logic_vector(31 downto 0)) return std_logic is
  begin
    if address(31 downto 10) = "1111000000000000000100" then
      return '1';
    end if;
    return '0';
  end function;

  function select_natural(cond : boolean; true_val, false_val : natural) return natural is
  begin
    if cond then
      return true_val;
    end if;
    return false_val;
  end function;
begin
  synchronize_reset : process(clk_0, resetn_0)
  begin
    if resetn_0 = '0' then
      reset_sync <= (others => '0');
    elsif rising_edge(clk_0) then
      reset_sync <= reset_sync(0) & '1';
    end if;
  end process;
  resetn <= reset_sync(1);

  soc : entity neorv32.neorv32_vivado_ip
    generic map (
      CLOCK_FREQUENCY => 100_000_000,
      BOOT_MODE_SELECT => 2,
      IMEM_EN => true, IMEM_SIZE => select_natural(AFIB_1D, 65536, 16384),
      DMEM_EN => true, DMEM_SIZE => select_natural(AFIB_1D, 65536, 8192),
      RISCV_ISA_M => true, RISCV_ISA_Zicntr => true, RISCV_ISA_Xcfu => CFU_EN,
      CPU_FAST_MUL_EN => AFIB_1D, CPU_FAST_SHIFT_EN => AFIB_1D,
      ICACHE_EN => false, DCACHE_EN => false,
      XBUS_EN => true, XBUS_TIMEOUT => 2048, CACHE_BURSTS_EN => false,
      IO_CFS_EN => false, IO_UART0_EN => true
    )
    port map (
      clk => clk_0, resetn => resetn,
      dmi_req_op_i => (others => '0'), dmi_req_addr_i => (others => '0'),
      uart0_rxd_i => uart0_rxd_i_0, uart0_ctsn_i => '0',
      m_axi_awaddr  => m_awaddr,
      m_axi_awlen   => m_awlen,
      m_axi_awsize  => m_awsize,
      m_axi_awvalid => m_awvalid,
      m_axi_awready => m_awready,
      m_axi_awburst => open,
      m_axi_awcache => open,
      m_axi_awprot  => open,
      m_axi_wdata   => m_wdata,
      m_axi_wstrb   => m_wstrb,
      m_axi_wlast   => m_wlast,
      m_axi_wvalid  => m_wvalid,
      m_axi_wready  => m_wready,
      m_axi_araddr  => m_araddr,
      m_axi_arlen   => m_arlen,
      m_axi_arsize  => m_arsize,
      m_axi_arvalid => m_arvalid,
      m_axi_arready => m_arready,
      m_axi_arburst => open,
      m_axi_arcache => open,
      m_axi_arprot  => open,
      m_axi_rdata   => m_rdata,
      m_axi_rresp   => m_rresp,
      m_axi_rvalid  => m_rvalid,
      m_axi_rready  => m_rready,
      m_axi_rlast   => m_rlast,
      m_axi_bresp   => m_bresp,
      m_axi_bvalid  => m_bvalid,
      m_axi_bready  => m_bready,
      uart0_txd_o => uart0_txd_o_0
    );

  -- Buffer the destination on each address handshake. W can precede AW in
  -- AXI, so hold WREADY low until its matching address identifies the target.
  -- This link carries only single-beat uncached words and allows one outstanding
  -- transfer per direction. The GEMM target decodes its packed parameter page
  -- at 0xF0000100; the convolution target uses 0xF0000400. Invalid addresses
  -- are rejected by the targets.
  aw_echo <= '0' when AFIB_1D else echo_selected(m_awaddr);
  ar_echo <= '0' when AFIB_1D else echo_selected(m_araddr);
  echo_awvalid <= m_awvalid and aw_echo and not write_pending;
  gemm_awvalid <= m_awvalid and not aw_echo and not write_pending;
  m_awready <= '0' when write_pending = '1' else
               echo_awready when aw_echo = '1' else gemm_awready;

  echo_wvalid <= m_wvalid and write_echo and write_pending;
  gemm_wvalid <= m_wvalid and not write_echo and write_pending;
  m_wready <= '0' when write_pending = '0' else
              echo_wready when write_echo = '1' else gemm_wready;
  m_bresp  <= echo_bresp when write_echo = '1' else gemm_bresp;
  m_bvalid <= echo_bvalid and write_pending when write_echo = '1' else gemm_bvalid and write_pending;
  echo_bready <= m_bready and write_echo and write_pending;
  gemm_bready <= m_bready and not write_echo and write_pending;

  echo_arvalid <= m_arvalid and ar_echo and not read_pending;
  gemm_arvalid <= m_arvalid and not ar_echo and not read_pending;
  m_arready <= '0' when read_pending = '1' else
               echo_arready when ar_echo = '1' else gemm_arready;
  m_rresp  <= echo_rresp when read_echo = '1' else gemm_rresp;
  m_rdata  <= echo_rdata when read_echo = '1' else gemm_rdata;
  m_rvalid <= echo_rvalid and read_pending when read_echo = '1' else gemm_rvalid and read_pending;
  m_rlast  <= m_rvalid;
  echo_rready <= m_rready and read_echo and read_pending;
  gemm_rready <= m_rready and not read_echo and read_pending;

  select_destination : process(clk_0, resetn)
  begin
    if resetn = '0' then
      write_pending <= '0';
      read_pending <= '0';
      write_echo <= '0';
      read_echo <= '0';
    elsif rising_edge(clk_0) then
      if m_awvalid = '1' and m_awready = '1' then
        write_echo <= aw_echo;
        write_pending <= '1';
      elsif m_bvalid = '1' and m_bready = '1' then
        write_pending <= '0';
      end if;
      if m_arvalid = '1' and m_arready = '1' then
        read_echo <= ar_echo;
        read_pending <= '1';
      elsif m_rvalid = '1' and m_rready = '1' then
        read_pending <= '0';
      end if;
    end if;
  end process;

  echo_ram : entity work.xlr8ml_axi_echo_target
    port map (
      clk => clk_0, resetn => resetn,
      awaddr   => m_awaddr,
      awlen    => m_awlen,
      awsize   => m_awsize,
      awvalid  => echo_awvalid,
      awready  => echo_awready,
      wdata    => m_wdata,
      wstrb    => m_wstrb,
      wlast    => m_wlast,
      wvalid   => echo_wvalid,
      wready   => echo_wready,
      araddr   => m_araddr,
      arlen    => m_arlen,
      arsize   => m_arsize,
      arvalid  => echo_arvalid,
      arready  => echo_arready,
      rdata    => echo_rdata,
      rresp    => echo_rresp,
      rvalid   => echo_rvalid,
      rready   => echo_rready,
      bresp    => echo_bresp,
      bvalid   => echo_bvalid,
      bready   => echo_bready,
      write_count_o => open, read_count_o => open
    );

  gemm_target : if not CONV_PACKED and not AFIB_1D generate
  begin
    gemm : entity work.xlr8ml_axi_gemm_target
      generic map (K_DEPTH => K_DEPTH, PACKED_INT8 => PACKED_INT8)
      port map (
      clk => clk_0, resetn => resetn,
      awaddr   => m_awaddr,
      awlen    => m_awlen,
      awsize   => m_awsize,
      awvalid  => gemm_awvalid,
      awready  => gemm_awready,
      wdata    => m_wdata,
      wstrb    => m_wstrb,
      wlast    => m_wlast,
      wvalid   => gemm_wvalid,
      wready   => gemm_wready,
      araddr   => m_araddr,
      arlen    => m_arlen,
      arsize   => m_arsize,
      arvalid  => gemm_arvalid,
      arready  => gemm_arready,
      rdata    => gemm_rdata,
      rresp    => gemm_rresp,
      rvalid   => gemm_rvalid,
      rready   => gemm_rready,
        bresp    => gemm_bresp,
        bvalid   => gemm_bvalid,
        bready   => gemm_bready,
        write_count_o => open, read_count_o => open,
        tile_count_o => open, compute_cycles_o => open,
      write_service_cycles_o => open, read_service_cycles_o => open,
      requant_cycles_o => open
    );
  end generate;

  conv_target : if CONV_PACKED and not AFIB_1D generate
  begin
    conv : entity work.xlr8ml_axi_conv_target
      generic map (K_DEPTH => 8, PACKED_INT8 => true)
      port map (
        clk => clk_0, resetn => resetn,
        awaddr   => m_awaddr,
        awlen    => m_awlen,
        awsize   => m_awsize,
        awvalid  => gemm_awvalid,
        awready  => gemm_awready,
        wdata    => m_wdata,
        wstrb    => m_wstrb,
        wlast    => m_wlast,
        wvalid   => gemm_wvalid,
        wready   => gemm_wready,
        araddr   => m_araddr,
        arlen    => m_arlen,
        arsize   => m_arsize,
        arvalid  => gemm_arvalid,
        arready  => gemm_arready,
        rdata    => gemm_rdata,
        rresp    => gemm_rresp,
        rvalid   => gemm_rvalid,
        rready   => gemm_rready,
        bresp    => gemm_bresp,
        bvalid   => gemm_bvalid,
        bready   => gemm_bready,
        write_count_o => open, read_count_o => open,
        tile_count_o => open, compute_cycles_o => open,
        write_service_cycles_o => open, read_service_cycles_o => open,
        requant_cycles_o => open
      );
  end generate;

  afib_target : if AFIB_1D generate
  begin
    conv1d : entity work.xlr8ml_axi_conv1d_target
      generic map (
        AFIB_LANES    => AFIB_LANES,
        AFIB_OUT_CH   => AFIB_OUT_CH,
        AFIB_PIPE_DSP => AFIB_PIPE_DSP,
        AFIB_VEC_EN   => AFIB_VEC_EN,
        AFIB_SCRATCHPAD => AFIB_SCRATCHPAD
      )
      port map (
        clk => clk_0, resetn => resetn,
        spad_en_o => spad_en, spad_addr_o => spad_addr,
        spad_wstrb_o => spad_wstrb, spad_wdata_o => spad_wdata, spad_rdata_i => spad_rdata,
        awaddr   => m_awaddr,
        awlen    => m_awlen,
        awsize   => m_awsize,
        awvalid  => gemm_awvalid,
        awready  => gemm_awready,
        wdata    => m_wdata,
        wstrb    => m_wstrb,
        wlast    => m_wlast,
        wvalid   => gemm_wvalid,
        wready   => gemm_wready,
        araddr   => m_araddr,
        arlen    => m_arlen,
        arsize   => m_arsize,
        arvalid  => gemm_arvalid,
        arready  => gemm_arready,
        rdata    => gemm_rdata,
        rresp    => gemm_rresp,
        rvalid   => gemm_rvalid,
        rready   => gemm_rready,
        bresp    => gemm_bresp,
        bvalid   => gemm_bvalid,
        bready   => gemm_bready,
        write_count_o => c1d_writes, read_count_o => c1d_reads,
        tile_count_o => c1d_tiles, compute_cycles_o => c1d_compute_cycles,
        write_service_cycles_o => c1d_w_srv_cycles, read_service_cycles_o => c1d_r_srv_cycles,
        requant_cycles_o => c1d_requant_cycles,
        spad_in_cycles_o => c1d_spad_in_cycles,
        spad_out_cycles_o => c1d_spad_out_cycles,
        layer_count_o => c1d_layers,
        autotile_cycles_o => c1d_autotile_cycles,
        weight_dma_cycles_o => c1d_weight_dma_cycles,
        vd_total_cycles_o => c1d_vd_total_cycles
      );
  end generate;
end architecture;

