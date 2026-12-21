// Integrated Dual-Clock Top: NEORV32 + AFib (100 MHz) <-> XPM CDC <-> DDR2 MIG + Burst DMA (81.25 MHz)
module xlr8ml_ddr2_soc_top (
    input  wire        sys_clk_100,
    input  wire        sys_resetn,
    input  wire        uart0_rxd_i,
    output wire        uart0_txd_o,
    input  wire [1:0]  mode_i,
    output wire [31:0] gpio_o,
    output wire        mig_calibrated_o,

    // Nexys A7-100T DDR2 interface
    output wire [12:0] ddr_addr,
    output wire [2:0]  ddr_ba,
    output wire        ddr_ras_n, ddr_cas_n, ddr_we_n, ddr_ck_p, ddr_ck_n, ddr_cke, ddr_cs_n, ddr_odt,
    output wire [1:0]  ddr_dm,
    inout  wire [1:0]  ddr_dqs_p, ddr_dqs_n,
    inout  wire [15:0] ddr_dq
);
    // Clock generation from single 100 MHz oscillator (E3) -> clk_100 (CPU/AFib) + clk_200 (MIG ref)
    wire sys_clk_ibuf, mmcm_fb, mmcm_fb_buf, clk_100_raw, clk_200_raw, clk_100, clk_200, mmcm_locked;

    IBUF u_clk_ibuf (.I(sys_clk_100), .O(sys_clk_ibuf));

    MMCME2_BASE #(
        .CLKIN1_PERIOD(10.0),
        .CLKFBOUT_MULT_F(10.0),   // VCO = 1000 MHz
        .CLKOUT0_DIVIDE_F(10.0),  // 100 MHz (CPU/AFib + MIG sys_clk_i)
        .CLKOUT1_DIVIDE(5),       // 200 MHz (MIG clk_ref_i)
        .STARTUP_WAIT("FALSE")
    ) u_mmcm (
        .CLKIN1(sys_clk_ibuf),
        .CLKFBIN(mmcm_fb_buf),
        .CLKFBOUT(mmcm_fb),
        .CLKOUT0(clk_100_raw),
        .CLKOUT1(clk_200_raw),
        .LOCKED(mmcm_locked),
        .PWRDWN(1'b0),
        .RST(!sys_resetn)
    );

    BUFG u_fb_buf  (.I(mmcm_fb),     .O(mmcm_fb_buf));
    BUFG u_100_buf (.I(clk_100_raw), .O(clk_100));
    BUFG u_200_buf (.I(clk_200_raw), .O(clk_200));

    wire sys_rstn_raw = sys_resetn & mmcm_locked;
    wire cpu_resetn;
    xpm_cdc_async_rst #(
        .DEST_SYNC_FF(2),
        .INIT_SYNC_FF(0),
        .RST_ACTIVE_HIGH(0)
    ) u_cpu_rst_sync (
        .src_arst(sys_rstn_raw),
        .dest_clk(clk_100),
        .dest_arst(cpu_resetn)
    );
    wire ui_clk, ui_reset, calibrated;
    wire ui_resetn = !ui_reset;
    assign mig_calibrated_o = calibrated;

    // CPU-side AXI wires (0xE000xxxx DMA slot)
    wire [31:0] cpu_awaddr, cpu_araddr, cpu_wdata, cpu_rdata;
    wire [7:0]  cpu_awlen, cpu_arlen;
    wire [2:0]  cpu_awsize, cpu_arsize;
    wire [3:0]  cpu_wstrb;
    wire [1:0]  cpu_bresp, cpu_rresp;
    wire        cpu_awvalid, cpu_awready, cpu_wvalid, cpu_wready, cpu_wlast;
    wire        cpu_bvalid, cpu_bready, cpu_arvalid, cpu_arready, cpu_rvalid, cpu_rready, cpu_rlast;

    // MIG-side AXI wires (ui_clk)
    wire [31:0] ui_awaddr, ui_araddr, ui_wdata, ui_rdata;
    wire [7:0]  ui_awlen, ui_arlen;
    wire [2:0]  ui_awsize, ui_arsize;
    wire [3:0]  ui_wstrb;
    wire [1:0]  ui_bresp, ui_rresp;
    wire        ui_awvalid, ui_awready, ui_wvalid, ui_wready, ui_wlast;
    wire        ui_bvalid, ui_bready, ui_arvalid, ui_arready, ui_rvalid, ui_rready, ui_rlast;

    // Direct-to-DMEM stream across CDC
    wire        ui_dmem_ready, ui_dmem_we;
    wire [13:0] ui_dmem_addr;
    wire [31:0] ui_dmem_wdata;
    wire        cpu_spad_busy, cpu_dmem_we;
    wire [13:0] cpu_dmem_addr;
    wire [31:0] cpu_dmem_wdata;
    wire        mig_calib_cpu;

    ddr2_axi_cdc_bridge u_cdc (
        .cpu_clk(clk_100), .cpu_resetn(cpu_resetn),
        .s_awaddr(cpu_awaddr), .s_awlen(cpu_awlen), .s_awsize(cpu_awsize),
        .s_awvalid(cpu_awvalid), .s_awready(cpu_awready),
        .s_wdata(cpu_wdata), .s_wstrb(cpu_wstrb), .s_wlast(cpu_wlast),
        .s_wvalid(cpu_wvalid), .s_wready(cpu_wready),
        .s_bresp(cpu_bresp), .s_bvalid(cpu_bvalid), .s_bready(cpu_bready),
        .s_araddr(cpu_araddr), .s_arlen(cpu_arlen), .s_arsize(cpu_arsize),
        .s_arvalid(cpu_arvalid), .s_arready(cpu_arready),
        .s_rdata(cpu_rdata), .s_rresp(cpu_rresp), .s_rvalid(cpu_rvalid),
        .s_rready(cpu_rready), .s_rlast(cpu_rlast),
        .cpu_spad_busy(cpu_spad_busy), .cpu_dmem_we(cpu_dmem_we),
        .cpu_dmem_addr(cpu_dmem_addr), .cpu_dmem_wdata(cpu_dmem_wdata),
        .mig_calib_cpu(mig_calib_cpu),
        .ui_clk(ui_clk), .ui_resetn(ui_resetn), .mig_calib_ui(calibrated),
        .m_awaddr(ui_awaddr), .m_awlen(ui_awlen), .m_awsize(ui_awsize),
        .m_awvalid(ui_awvalid), .m_awready(ui_awready),
        .m_wdata(ui_wdata), .m_wstrb(ui_wstrb), .m_wlast(ui_wlast),
        .m_wvalid(ui_wvalid), .m_wready(ui_wready),
        .m_bresp(ui_bresp), .m_bvalid(ui_bvalid), .m_bready(ui_bready),
        .m_araddr(ui_araddr), .m_arlen(ui_arlen), .m_arsize(ui_arsize),
        .m_arvalid(ui_arvalid), .m_arready(ui_arready),
        .m_rdata(ui_rdata), .m_rresp(ui_rresp), .m_rvalid(ui_rvalid), .m_rready(ui_rready),
        .ui_dmem_ready(ui_dmem_ready), .ui_dmem_we(ui_dmem_we),
        .ui_dmem_addr(ui_dmem_addr), .ui_dmem_wdata(ui_dmem_wdata)
    );

    wire [1:0] gpio_in_eff = {mode_i[1], mig_calib_cpu};

    xlr8ml_nexys_top u_soc (
        .clk_0(clk_100), .resetn_0(cpu_resetn),
        .uart0_rxd_i_0(uart0_rxd_i), .uart0_txd_o_0(uart0_txd_o),
        .mode_i(gpio_in_eff), .gpio_o(gpio_o),
        .dmem_ready_o(),
        .spad_busy_o(cpu_spad_busy),
        .dmem_we_i(cpu_dmem_we), .dmem_addr_i(cpu_dmem_addr), .dmem_wdata_i(cpu_dmem_wdata),
        .ddr_awaddr(cpu_awaddr), .ddr_araddr(cpu_araddr),
        .ddr_wdata(cpu_wdata), .ddr_wstrb(cpu_wstrb),
        .ddr_awlen(cpu_awlen), .ddr_arlen(cpu_arlen),
        .ddr_awsize(cpu_awsize), .ddr_arsize(cpu_arsize),
        .ddr_wlast(cpu_wlast),
        .ddr_rdata(cpu_rdata), .ddr_rresp(cpu_rresp), .ddr_bresp(cpu_bresp),
        .ddr_awvalid(cpu_awvalid), .ddr_awready(cpu_awready),
        .ddr_wvalid(cpu_wvalid), .ddr_wready(cpu_wready),
        .ddr_bvalid(cpu_bvalid), .ddr_bready(cpu_bready),
        .ddr_arvalid(cpu_arvalid), .ddr_arready(cpu_arready),
        .ddr_rvalid(cpu_rvalid), .ddr_rready(cpu_rready)
    );

    ddr2_burst_top #(.ENABLE_DMEM_WRITE(1)) u_ddr2 (
        .sys_clk(clk_100), .ref_clk(clk_200), .sys_resetn(sys_rstn_raw),
        .ui_clk(ui_clk), .ui_reset(ui_reset), .calibrated(calibrated),
        .ddr_addr(ddr_addr), .ddr_ba(ddr_ba),
        .ddr_ras_n(ddr_ras_n), .ddr_cas_n(ddr_cas_n), .ddr_we_n(ddr_we_n),
        .ddr_ck_p(ddr_ck_p), .ddr_ck_n(ddr_ck_n), .ddr_cke(ddr_cke),
        .ddr_cs_n(ddr_cs_n), .ddr_odt(ddr_odt),
        .ddr_dm(ddr_dm), .ddr_dqs_p(ddr_dqs_p), .ddr_dqs_n(ddr_dqs_n), .ddr_dq(ddr_dq),
        .s_awaddr(ui_awaddr), .s_araddr(ui_araddr), .s_wdata(ui_wdata),
        .s_awlen(ui_awlen), .s_arlen(ui_arlen),
        .s_awsize(ui_awsize), .s_arsize(ui_arsize), .s_wstrb(ui_wstrb),
        .s_awvalid(ui_awvalid), .s_arvalid(ui_arvalid),
        .s_wvalid(ui_wvalid), .s_wlast(ui_wlast),
        .s_bready(ui_bready), .s_rready(ui_rready),
        .s_awready(ui_awready), .s_arready(ui_arready),
        .s_wready(ui_wready), .s_bvalid(ui_bvalid),
        .s_rvalid(ui_rvalid), .s_rlast(ui_rlast),
        .s_bresp(ui_bresp), .s_rresp(ui_rresp), .s_rdata(ui_rdata),
        .dmem_ready(ui_dmem_ready), .dmem_we(ui_dmem_we),
        .dmem_addr(ui_dmem_addr), .dmem_wdata(ui_dmem_wdata)
    );
endmodule
