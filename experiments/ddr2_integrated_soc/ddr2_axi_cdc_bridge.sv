// Dual-clock CDC bridge for NEORV32 (100 MHz) <-> DDR2 MIG + Burst DMA (ui_clk = 81.25 MHz).
// Uses Xilinx XPM async FIFOs and CDC synchronizers for safe, auto-constrained crossings.
module ddr2_axi_cdc_bridge (
    // CPU / AFib clock domain (100 MHz)
    input  logic        cpu_clk,
    input  logic        cpu_resetn,
    // Single-beat AXI4-Lite slave from NEORV32 (0xE000xxxx slot)
    input  logic [31:0] s_awaddr,
    input  logic [7:0]  s_awlen,
    input  logic [2:0]  s_awsize,
    input  logic        s_awvalid,
    output logic        s_awready,
    input  logic [31:0] s_wdata,
    input  logic [3:0]  s_wstrb,
    input  logic        s_wlast,
    input  logic        s_wvalid,
    output logic        s_wready,
    output logic [1:0]  s_bresp,
    output logic        s_bvalid,
    input  logic        s_bready,
    input  logic [31:0] s_araddr,
    input  logic [7:0]  s_arlen,
    input  logic [2:0]  s_arsize,
    input  logic        s_arvalid,
    output logic        s_arready,
    output logic [31:0] s_rdata,
    output logic [1:0]  s_rresp,
    output logic        s_rvalid,
    input  logic        s_rready,
    output logic        s_rlast,

    // Shared DMEM Port B write drain (cpu_clk domain)
    input  logic        cpu_spad_busy,
    output logic        cpu_dmem_we,
    output logic [13:0] cpu_dmem_addr,
    output logic [31:0] cpu_dmem_wdata,
    output logic        mig_calib_cpu,

    // MIG / DMA clock domain (ui_clk = 81.25 MHz)
    input  logic        ui_clk,
    input  logic        ui_resetn,
    input  logic        mig_calib_ui,
    // Single-beat AXI4-Lite master to ddr2_burst_mmio
    output logic [31:0] m_awaddr,
    output logic [7:0]  m_awlen,
    output logic [2:0]  m_awsize,
    output logic        m_awvalid,
    input  logic        m_awready,
    output logic [31:0] m_wdata,
    output logic [3:0]  m_wstrb,
    output logic        m_wlast,
    output logic        m_wvalid,
    input  logic        m_wready,
    input  logic [1:0]  m_bresp,
    input  logic        m_bvalid,
    output logic        m_bready,
    output logic [31:0] m_araddr,
    output logic [7:0]  m_arlen,
    output logic [2:0]  m_arsize,
    output logic        m_arvalid,
    input  logic        m_arready,
    input  logic [31:0] m_rdata,
    input  logic [1:0]  m_rresp,
    input  logic        m_rvalid,
    output logic        m_rready,

    // Direct-to-DMEM stream from ddr2_burst_mmio (ui_clk domain)
    output logic        ui_dmem_ready,
    input  logic        ui_dmem_we,
    input  logic [13:0] ui_dmem_addr,
    input  logic [31:0] ui_dmem_wdata
);
    // Synchronize MIG init_calib_complete from ui_clk -> cpu_clk
    xpm_cdc_single #(
        .DEST_SYNC_FF(2),
        .INIT_SYNC_FF(0),
        .SIM_ASSERT_CHK(0),
        .SRC_INPUT_REG(1)
    ) u_calib_sync (
        .src_clk(ui_clk),
        .src_in(mig_calib_ui),
        .dest_clk(cpu_clk),
        .dest_out(mig_calib_cpu)
    );

    // -------------------------------------------------------------------------
    // Request FIFO: cpu_clk -> ui_clk
    // Payload: {is_write(1), len(8), size(3), addr(32), wstrb(4), wdata(32)} = 80 bits
    // -------------------------------------------------------------------------
    logic        req_wr_en, req_full, req_rd_en, req_empty;
    logic [79:0] req_din, req_dout;

    xpm_fifo_async #(
        .CDC_SYNC_STAGES(2),
        .DOUT_RESET_VALUE("0"),
        .FIFO_MEMORY_TYPE("distributed"),
        .FIFO_READ_LATENCY(0),
        .FIFO_WRITE_DEPTH(16),
        .READ_DATA_WIDTH(80),
        .READ_MODE("fwft"),
        .WRITE_DATA_WIDTH(80)
    ) u_req_fifo (
        .rst(!cpu_resetn),
        .wr_clk(cpu_clk),
        .wr_en(req_wr_en),
        .din(req_din),
        .full(req_full),
        .rd_clk(ui_clk),
        .rd_en(req_rd_en),
        .dout(req_dout),
        .empty(req_empty),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .sleep(1'b0)
    );

    // Response FIFO: ui_clk -> cpu_clk
    // Payload: {is_write(1), resp(2), rdata(32)} = 35 bits
    logic        rsp_wr_en, rsp_full, rsp_rd_en, rsp_empty;
    logic [34:0] rsp_din, rsp_dout;

    xpm_fifo_async #(
        .CDC_SYNC_STAGES(2),
        .DOUT_RESET_VALUE("0"),
        .FIFO_MEMORY_TYPE("distributed"),
        .FIFO_READ_LATENCY(0),
        .FIFO_WRITE_DEPTH(16),
        .READ_DATA_WIDTH(35),
        .READ_MODE("fwft"),
        .WRITE_DATA_WIDTH(35)
    ) u_rsp_fifo (
        .rst(!ui_resetn),
        .wr_clk(ui_clk),
        .wr_en(rsp_wr_en),
        .din(rsp_din),
        .full(rsp_full),
        .rd_clk(cpu_clk),
        .rd_en(rsp_rd_en),
        .dout(rsp_dout),
        .empty(rsp_empty),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .sleep(1'b0)
    );

    // Direct-to-DMEM stream FIFO: ui_clk -> cpu_clk
    // Payload: {dmem_addr(14), dmem_wdata(32)} = 46 bits, depth 32
    logic        dm_full, dm_empty, dm_rd_en;
    logic [45:0] dm_dout;

    xpm_fifo_async #(
        .CDC_SYNC_STAGES(2),
        .DOUT_RESET_VALUE("0"),
        .FIFO_MEMORY_TYPE("distributed"),
        .FIFO_READ_LATENCY(0),
        .FIFO_WRITE_DEPTH(32),
        .READ_DATA_WIDTH(46),
        .READ_MODE("fwft"),
        .WRITE_DATA_WIDTH(46)
    ) u_dmem_fifo (
        .rst(!ui_resetn),
        .wr_clk(ui_clk),
        .wr_en(ui_dmem_we && !dm_full),
        .din({ui_dmem_addr, ui_dmem_wdata}),
        .full(dm_full),
        .rd_clk(cpu_clk),
        .rd_en(dm_rd_en),
        .dout(dm_dout),
        .empty(dm_empty),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .sleep(1'b0)
    );

    assign ui_dmem_ready = !dm_full;
    assign dm_rd_en       = cpu_resetn && !dm_empty && !cpu_spad_busy;
    assign cpu_dmem_we    = dm_rd_en;
    assign cpu_dmem_addr  = dm_dout[45:32];
    assign cpu_dmem_wdata = dm_dout[31:0];

    // -------------------------------------------------------------------------
    // CPU-side AXI4-Lite slave FSM (100 MHz, single outstanding)
    // -------------------------------------------------------------------------
    typedef enum logic [1:0] { S_IDLE, S_WAIT_W, S_WAIT_RSP, S_SEND_RSP } s_state_t;
    s_state_t s_st;
    logic [31:0] s_addr_r;
    logic [7:0]  s_len_r;
    logic [2:0]  s_size_r;
    logic        s_wr_is_w;

    assign s_awready = cpu_resetn && (s_st == S_IDLE) && !req_full;
    assign s_arready = cpu_resetn && (s_st == S_IDLE) && !s_awvalid && !req_full;
    assign s_wready  = cpu_resetn && (s_st == S_WAIT_W) && !req_full;
    assign s_rlast   = s_rvalid;

    always_comb begin
        req_wr_en = 1'b0;
        req_din   = 80'd0;
        if (s_st == S_IDLE && s_arvalid && s_arready) begin
            req_wr_en = 1'b1;
            req_din   = {1'b0, s_arlen, s_arsize, s_araddr, 4'd0, 32'd0};
        end else if (s_st == S_WAIT_W && s_wvalid && s_wready) begin
            req_wr_en = 1'b1;
            req_din   = {1'b1, s_len_r, s_size_r, s_addr_r, s_wstrb, s_wdata};
        end
    end

    assign rsp_rd_en = (s_st == S_WAIT_RSP) && !rsp_empty;

    always_ff @(posedge cpu_clk) begin
        if (!cpu_resetn) begin
            s_st      <= S_IDLE;
            s_addr_r  <= 32'd0;
            s_len_r   <= 8'd0;
            s_size_r  <= 3'd0;
            s_wr_is_w <= 1'b0;
            s_bvalid  <= 1'b0;
            s_bresp   <= 2'b00;
            s_rvalid  <= 1'b0;
            s_rresp   <= 2'b00;
            s_rdata   <= 32'd0;
        end else begin
            case (s_st)
                S_IDLE: begin
                    if (s_awvalid && s_awready) begin
                        s_addr_r <= s_awaddr;
                        s_len_r  <= s_awlen;
                        s_size_r <= s_awsize;
                        s_st     <= S_WAIT_W;
                    end else if (s_arvalid && s_arready) begin
                        s_st <= S_WAIT_RSP;
                    end
                end
                S_WAIT_W: begin
                    if (s_wvalid && s_wready) begin
                        s_st <= S_WAIT_RSP;
                    end
                end
                S_WAIT_RSP: begin
                    if (!rsp_empty) begin
                        s_wr_is_w <= rsp_dout[34];
                        if (rsp_dout[34]) begin
                            s_bresp  <= rsp_dout[33:32];
                            s_bvalid <= 1'b1;
                        end else begin
                            s_rresp  <= rsp_dout[33:32];
                            s_rdata  <= rsp_dout[31:0];
                            s_rvalid <= 1'b1;
                        end
                        s_st <= S_SEND_RSP;
                    end
                end
                S_SEND_RSP: begin
                    if (s_wr_is_w && s_bvalid && s_bready) begin
                        s_bvalid <= 1'b0;
                        s_st     <= S_IDLE;
                    end else if (!s_wr_is_w && s_rvalid && s_rready) begin
                        s_rvalid <= 1'b0;
                        s_st     <= S_IDLE;
                    end
                end
            endcase
        end
    end

    // -------------------------------------------------------------------------
    // MIG-side AXI4-Lite master FSM (ui_clk)
    // -------------------------------------------------------------------------
    typedef enum logic [1:0] { M_IDLE, M_WR_ISSUE, M_WR_RSP, M_RD_RSP } m_state_t;
    m_state_t m_st;
    logic aw_sent, w_sent;

    assign m_awlen  = req_dout[78:71];
    assign m_awsize = req_dout[70:68];
    assign m_awaddr = req_dout[67:36];
    assign m_wstrb  = req_dout[35:32];
    assign m_wdata  = req_dout[31:0];
    assign m_wlast  = 1'b1;
    assign m_arlen  = req_dout[78:71];
    assign m_arsize = req_dout[70:68];
    assign m_araddr = req_dout[67:36];

    assign m_awvalid = (m_st == M_WR_ISSUE) && !aw_sent;
    assign m_wvalid  = (m_st == M_WR_ISSUE) && !w_sent;
    assign m_bready  = (m_st == M_WR_RSP) && !rsp_full;
    assign m_arvalid = (m_st == M_IDLE) && !req_empty && !req_dout[79];
    assign m_rready  = (m_st == M_RD_RSP) && !rsp_full;

    assign req_rd_en = (m_st == M_WR_RSP && m_bvalid && m_bready) ||
                       (m_st == M_RD_RSP && m_rvalid && m_rready);
    assign rsp_wr_en = req_rd_en;
    assign rsp_din   = (m_st == M_WR_RSP) ? {1'b1, m_bresp, 32'd0} : {1'b0, m_rresp, m_rdata};

    always_ff @(posedge ui_clk) begin
        if (!ui_resetn) begin
            m_st    <= M_IDLE;
            aw_sent <= 1'b0;
            w_sent  <= 1'b0;
        end else begin
            case (m_st)
                M_IDLE: begin
                    aw_sent <= 1'b0;
                    w_sent  <= 1'b0;
                    if (!req_empty) begin
                        if (req_dout[79]) begin
                            m_st <= M_WR_ISSUE;
                        end else if (m_arready) begin
                            m_st <= M_RD_RSP;
                        end
                    end
                end
                M_WR_ISSUE: begin
                    if (m_awvalid && m_awready) aw_sent <= 1'b1;
                    if (m_wvalid && m_wready)   w_sent  <= 1'b1;
                    if ((aw_sent || (m_awvalid && m_awready)) &&
                        (w_sent  || (m_wvalid  && m_wready))) begin
                        m_st <= M_WR_RSP;
                    end
                end
                M_WR_RSP: begin
                    if (m_bvalid && m_bready) m_st <= M_IDLE;
                end
                M_RD_RSP: begin
                    if (m_rvalid && m_rready) m_st <= M_IDLE;
                end
            endcase
        end
    end
endmodule
