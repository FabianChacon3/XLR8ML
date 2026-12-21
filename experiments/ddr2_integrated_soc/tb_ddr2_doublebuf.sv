`timescale 1ps/1ps

module tb_ddr2_doublebuf;
    bit sys_clk = 0, sys_resetn = 0;
    always #5000 sys_clk = ~sys_clk; // 100 MHz board clock

    wire uart_tx, mig_cal;
    wire [31:0] gpio;
    wire [12:0] ddr_addr;
    wire [2:0]  ddr_ba;
    wire ddr_ras_n, ddr_cas_n, ddr_we_n, ddr_ck_p, ddr_ck_n, ddr_cke, ddr_cs_n, ddr_odt;
    wire [1:0]  ddr_dm, ddr_dqs_p, ddr_dqs_n;
    wire [15:0] ddr_dq;

    // Track preload mode before releasing CPU (mux DMA slave port temporarily via force or preload inside hierarchy)
    xlr8ml_ddr2_soc_top dut (
        .sys_clk_100(sys_clk), .sys_resetn(sys_resetn),
        .uart0_rxd_i(1'b1), .uart0_txd_o(uart_tx),
        .mode_i(2'b00), .gpio_o(gpio), .mig_calibrated_o(mig_cal),
        .ddr_addr(ddr_addr), .ddr_ba(ddr_ba),
        .ddr_ras_n(ddr_ras_n), .ddr_cas_n(ddr_cas_n), .ddr_we_n(ddr_we_n),
        .ddr_ck_p(ddr_ck_p), .ddr_ck_n(ddr_ck_n), .ddr_cke(ddr_cke),
        .ddr_cs_n(ddr_cs_n), .ddr_odt(ddr_odt),
        .ddr_dm(ddr_dm), .ddr_dqs_p(ddr_dqs_p), .ddr_dqs_n(ddr_dqs_n), .ddr_dq(ddr_dq)
    );

    ddr2_model #(.DEBUG(0)) memory (
        .ck(ddr_ck_p), .ck_n(ddr_ck_n), .cke(ddr_cke), .cs_n(ddr_cs_n),
        .ras_n(ddr_ras_n), .cas_n(ddr_cas_n), .we_n(ddr_we_n), .ba(ddr_ba),
        .addr(ddr_addr), .dq(ddr_dq), .dqs(ddr_dqs_p), .dqs_n(ddr_dqs_n),
        .dm_rdqs(ddr_dm), .rdqs_n(), .odt(ddr_odt)
    );

    // Preload DDR2 via MIG-side host force before asserting calibrated to CPU!
    logic [31:0] preload_addr, preload_val;
    task dma_store(input logic [31:0] addr, input logic [31:0] val);
        @(negedge dut.ui_clk);
        preload_addr = addr;
        preload_val  = val;
        force dut.ui_awaddr  = preload_addr;
        force dut.ui_wdata   = preload_val;
        force dut.ui_awlen   = 8'd0;
        force dut.ui_awsize  = 3'd2;
        force dut.ui_wstrb   = 4'hf;
        force dut.ui_wlast   = 1'b1;
        force dut.ui_awvalid = 1'b1;
        force dut.ui_wvalid  = 1'b1;
        force dut.ui_bready  = 1'b1;
        @(posedge dut.ui_clk);
        while (!(dut.ui_awready && dut.ui_wready)) @(posedge dut.ui_clk);
        @(negedge dut.ui_clk);
        force dut.ui_awvalid = 1'b0;
        force dut.ui_wvalid  = 1'b0;
        while (!dut.ui_bvalid) @(posedge dut.ui_clk);
    endtask

    // Count overlap cycles (DMA busy AND Conv1D active simultaneously!)
    int overlap_cyc = 0;
    int dma_busy_cyc = 0;
    int conv_busy_cyc = 0;
    always @(posedge dut.clk_100) begin
        if (dut.u_ddr2.dma.busy) dma_busy_cyc++;
        if (dut.cpu_spad_busy)   conv_busy_cyc++;
        if (dut.u_ddr2.dma.busy && dut.cpu_spad_busy) overlap_cyc++;
    end

    // Periodic progress heartbeat so long MIG XSim runs are observable
    int hb_cnt = 0;
    always @(posedge dut.clk_100) begin
        hb_cnt++;
        if (hb_cnt == 5000) begin // every 50 us
            hb_cnt = 0;
            $display("HB t=%0t dma_busy=%0d conv_busy=%0d overlap=%0d gpio=0x%08x",
                     $time, dma_busy_cyc, conv_busy_cyc, overlap_cyc, gpio);
        end
    end

    logic [31:0] rng = 32'h20261221;
    initial begin
        force dut.mig_calib_cpu = 1'b0; // Hold CPU at calibration wait while preloading DDR2
        #200000 sys_resetn = 1;
        wait (mig_cal && !dut.ui_reset);
        $display("MIG_CALIBRATED_DUAL_CLOCK");

        // Preload input (256 B = 64 words) -> DDR 0x2000
        for (int w = 0; w < 64; w++) begin
            rng = 1664525 * rng + 1013904223;
            dma_store(32'he0002000 + 4 * w, rng);
        end
        dma_store(32'he0000004, 32'h00002000);
        dma_store(32'he0000008, 32'h0);
        dma_store(32'he000000c, 32'd256);
        dma_store(32'he0000000, 32'd3); // to_ddr=1, start=1
        wait (dut.u_ddr2.dma.done && !dut.u_ddr2.dma.busy);

        // Preload 3 weight banks (3 x 4 KiB = 12 KiB) -> DDR 0x4000..0x6FFF
        for (int k = 0; k < 3; k++) begin
            for (int w = 0; w < 1024; w++) begin
                rng = 1664525 * rng + 1013904223;
                dma_store(32'he0002000 + 4 * w, rng);
            end
            dma_store(32'he0000004, 32'h00004000 + k * 32'd4096);
            dma_store(32'he0000008, 32'h0);
            dma_store(32'he000000c, 32'd4096);
            dma_store(32'he0000000, 32'd3);
            wait (dut.u_ddr2.dma.done && !dut.u_ddr2.dma.busy);
        end

        // Release forced DMA slave signals and let NEORV32 run!
        release dut.ui_awaddr; release dut.ui_wdata; release dut.ui_awlen; release dut.ui_awsize;
        release dut.ui_wstrb;  release dut.ui_wlast; release dut.ui_awvalid; release dut.ui_wvalid;
        release dut.ui_bready;
        @(posedge dut.clk_100);
        release dut.mig_calib_cpu;
        $display("DDR2_PRELOAD_DONE_RELEASE_CPU");

        wait (gpio[31] === 1'b1);
        $display("TB_DONE,gpio=0x%08x,dma_busy_cyc=%0d,conv_busy_cyc=%0d,overlap_cyc=%0d",
                 gpio, dma_busy_cyc, conv_busy_cyc, overlap_cyc);
        if (gpio !== 32'h8000_0001) $fatal(1, "Double-buffer test failed! gpio=0x%08x", gpio);
        $finish;
    end
endmodule
