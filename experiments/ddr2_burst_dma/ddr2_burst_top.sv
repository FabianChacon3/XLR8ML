// Dedicated DMA path to the Nexys A7 DDR2 pins. The host AXI port runs on ui_clk.
module ddr2_burst_top #(
    parameter bit ENABLE_DMEM_WRITE = 0
) (
    input  wire sys_clk, ref_clk, sys_resetn,
    output wire ui_clk, ui_reset, calibrated,
    output wire [12:0] ddr_addr,
    output wire [2:0] ddr_ba,
    output wire ddr_ras_n, ddr_cas_n, ddr_we_n, ddr_ck_p, ddr_ck_n, ddr_cke, ddr_cs_n, ddr_odt,
    output wire [1:0] ddr_dm,
    inout  wire [1:0] ddr_dqs_p, ddr_dqs_n,
    inout  wire [15:0] ddr_dq,

    input  logic [31:0] s_awaddr, s_araddr, s_wdata,
    input  logic [7:0] s_awlen, s_arlen,
    input  logic [2:0] s_awsize, s_arsize,
    input  logic [3:0] s_wstrb,
    input  logic s_awvalid, s_arvalid, s_wvalid, s_wlast, s_bready, s_rready,
    output logic s_awready, s_arready, s_wready, s_bvalid, s_rvalid, s_rlast,
    output logic [1:0] s_bresp, s_rresp,
    output logic [31:0] s_rdata,

    input  wire dmem_ready,
    output wire dmem_we,
    output wire [13:0] dmem_addr,
    output wire [31:0] dmem_wdata
);
    wire axi_resetn = !ui_reset;
    wire [26:0] awaddr, araddr;
    wire [7:0] awlen, arlen;
    wire [31:0] wdata, rdata;
    wire [1:0] bresp, rresp;
    wire awvalid, awready, arvalid, arready, wvalid, wready, wlast;
    wire bvalid, bready, rvalid, rready, rlast;

    ddr2_burst_mmio #(.ENABLE_DMEM_WRITE(ENABLE_DMEM_WRITE)) dma (
        .clk(ui_clk), .resetn(axi_resetn && calibrated),
        .s_awaddr, .s_araddr, .s_wdata, .s_awlen, .s_arlen,
        .s_awsize, .s_arsize, .s_wstrb, .s_awvalid, .s_arvalid,
        .s_wvalid, .s_wlast, .s_bready, .s_rready, .s_awready,
        .s_arready, .s_wready, .s_bvalid, .s_rvalid, .s_rlast,
        .s_bresp, .s_rresp, .s_rdata,
        .dmem_ready, .dmem_we, .dmem_addr, .dmem_wdata,
        .awaddr, .araddr, .awlen, .arlen, .awvalid, .arvalid, .awready, .arready,
        .wdata, .wvalid, .wlast, .wready, .bresp, .rresp, .bvalid, .rvalid, .rlast,
        .bready, .rready, .rdata
    );

    ddr2_mig mig (
        .sys_clk_i(sys_clk), .clk_ref_i(ref_clk), .sys_rst(sys_resetn),
        .ui_clk(ui_clk), .ui_clk_sync_rst(ui_reset), .init_calib_complete(calibrated),
        .aresetn(axi_resetn), .app_sr_req(1'b0), .app_ref_req(1'b0), .app_zq_req(1'b0),
        .ddr2_addr(ddr_addr), .ddr2_ba(ddr_ba), .ddr2_ras_n(ddr_ras_n),
        .ddr2_cas_n(ddr_cas_n), .ddr2_we_n(ddr_we_n), .ddr2_ck_p(ddr_ck_p),
        .ddr2_ck_n(ddr_ck_n), .ddr2_cke(ddr_cke), .ddr2_cs_n(ddr_cs_n),
        .ddr2_odt(ddr_odt), .ddr2_dm(ddr_dm), .ddr2_dq(ddr_dq),
        .ddr2_dqs_p(ddr_dqs_p), .ddr2_dqs_n(ddr_dqs_n),
        .s_axi_awaddr(awaddr), .s_axi_awlen(awlen), .s_axi_awsize(3'd2),
        .s_axi_awburst(2'b01), .s_axi_awcache(4'b0011), .s_axi_awprot(3'd0),
        .s_axi_awid(4'd0), .s_axi_awlock(1'b0), .s_axi_awqos(4'd0),
        .s_axi_awvalid(awvalid), .s_axi_awready(awready),
        .s_axi_wdata(wdata), .s_axi_wstrb(4'hf), .s_axi_wlast(wlast),
        .s_axi_wvalid(wvalid), .s_axi_wready(wready),
        .s_axi_bresp(bresp), .s_axi_bvalid(bvalid), .s_axi_bready(bready),
        .s_axi_araddr(araddr), .s_axi_arlen(arlen), .s_axi_arsize(3'd2),
        .s_axi_arburst(2'b01), .s_axi_arcache(4'b0011), .s_axi_arprot(3'd0),
        .s_axi_arid(4'd0), .s_axi_arlock(1'b0), .s_axi_arqos(4'd0),
        .s_axi_arvalid(arvalid), .s_axi_arready(arready),
        .s_axi_rdata(rdata), .s_axi_rresp(rresp), .s_axi_rlast(rlast),
        .s_axi_rvalid(rvalid), .s_axi_rready(rready)
    );
endmodule
