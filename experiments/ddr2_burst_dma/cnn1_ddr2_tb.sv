`timescale 1ps/1ps

module cnn1_ddr2_tb;
    localparam int INPUT_WORDS = 513;
    bit sys_clk, ref_clk, phy_resetn, phy_clocks_on, cpu_ready, fast_clock;
    bit cpu_clock_on = 1;
    bit use_ui_clock, cpu_owns_bus;
    localparam int mode = `CNN1_MODE;
    wire ui_clk, ui_reset, calibrated;
    wire clk = cpu_clock_on && (use_ui_clock ? ui_clk : fast_clock);
    wire [31:0] gpio;
    wire dmem_ready, dmem_we;
    wire [13:0] dmem_addr;
    wire [31:0] dmem_wdata;

    always #5000 if (phy_clocks_on) sys_clk = ~sys_clk;
    always #2500 if (phy_clocks_on) ref_clk = ~ref_clk;
    initial begin
        forever begin
            wait (cpu_clock_on && !use_ui_clock);
            #6154 fast_clock = 1;
            #6153 fast_clock = 0;
        end
    end

    wire [12:0] ddr_addr;
    wire [2:0] ddr_ba;
    wire ddr_ras_n, ddr_cas_n, ddr_we_n, ddr_ck_p, ddr_ck_n, ddr_cke, ddr_cs_n, ddr_odt;
    wire [1:0] ddr_dm, ddr_dqs_p, ddr_dqs_n;
    wire [15:0] ddr_dq;

    wire [31:0] awaddr, araddr, wdata, rdata;
    wire [7:0] awlen, arlen;
    wire [2:0] awsize, arsize;
    wire [3:0] wstrb;
    wire awvalid, arvalid, wvalid, wlast, bready, rready;
    wire dma_awready, dma_arready, dma_wready, dma_bvalid, dma_rvalid;
    wire awready = cpu_owns_bus && dma_awready;
    wire arready = cpu_owns_bus && dma_arready;
    wire wready = cpu_owns_bus && dma_wready;
    wire bvalid = cpu_owns_bus && dma_bvalid;
    wire rvalid = cpu_owns_bus && dma_rvalid;
    wire [1:0] bresp, rresp;
    logic [31:0] preload_address, preload_data;
    bit preload_valid;

    xlr8ml_nexys_top soc (
        .clk_0(clk), .resetn_0(cpu_ready), .uart0_rxd_i_0(1'b1),
        .mode_i(mode[1:0]), .gpio_o(gpio),
        .dmem_ready_o(dmem_ready), .dmem_we_i(dmem_we),
        .dmem_addr_i(dmem_addr), .dmem_wdata_i(dmem_wdata),
        .ddr_awaddr(awaddr), .ddr_araddr(araddr), .ddr_wdata(wdata), .ddr_rdata(rdata),
        .ddr_awlen(awlen), .ddr_arlen(arlen), .ddr_awsize(awsize), .ddr_arsize(arsize),
        .ddr_wstrb(wstrb), .ddr_wlast(wlast), .ddr_awvalid(awvalid), .ddr_awready(awready),
        .ddr_arvalid(arvalid), .ddr_arready(arready), .ddr_wvalid(wvalid), .ddr_wready(wready),
        .ddr_bvalid(bvalid), .ddr_bready(bready), .ddr_bresp(bresp),
        .ddr_rvalid(rvalid), .ddr_rready(rready), .ddr_rresp(rresp)
    );

    ddr2_burst_top #(.ENABLE_DMEM_WRITE(mode == 3)) dut (
        .sys_resetn(phy_resetn),
        .s_awaddr(cpu_owns_bus ? awaddr : preload_address),
        .s_wdata(cpu_owns_bus ? wdata : preload_data),
        .s_awlen(cpu_owns_bus ? awlen : 8'd0), .s_awsize(cpu_owns_bus ? awsize : 3'd2),
        .s_wstrb(cpu_owns_bus ? wstrb : 4'hf), .s_wlast(cpu_owns_bus ? wlast : 1'b1),
        .s_awvalid(cpu_owns_bus ? awvalid : preload_valid),
        .s_wvalid(cpu_owns_bus ? wvalid : preload_valid),
        .s_bready(cpu_owns_bus ? bready : 1'b1),
        .s_araddr(araddr), .s_arlen(arlen), .s_arsize(arsize), .s_arvalid(cpu_owns_bus && arvalid),
        .s_rready(cpu_owns_bus && rready), .s_awready(dma_awready), .s_wready(dma_wready), .s_arready(dma_arready),
        .s_bvalid(dma_bvalid), .s_bresp(bresp), .s_rvalid(dma_rvalid), .s_rresp(rresp), .s_rdata(rdata), .s_rlast(),
        .*
    );

    ddr2_model #(.DEBUG(0)) memory (
        .ck(ddr_ck_p), .ck_n(ddr_ck_n), .cke(ddr_cke), .cs_n(ddr_cs_n),
        .ras_n(ddr_ras_n), .cas_n(ddr_cas_n), .we_n(ddr_we_n), .ba(ddr_ba),
        .addr(ddr_addr), .dq(ddr_dq), .dqs(ddr_dqs_p), .dqs_n(ddr_dqs_n),
        .dm_rdqs(ddr_dm), .rdqs_n(), .odt(ddr_odt)
    );

    task automatic store(input logic [31:0] address, value);
        @(negedge ui_clk);
        preload_address = address;
        preload_data = value;
        preload_valid = 1;
        @(posedge ui_clk);
        if (!dma_awready || !dma_wready) $fatal(1, "Preload host is not ready");
        @(negedge ui_clk);
        preload_valid = 0;
        do @(posedge ui_clk); while (!dma_bvalid);
        if (bresp !== 0) $fatal(1, "Preload write failed at %h", address);
    endtask

    logic [31:0] expected_input [INPUT_WORDS];
    int read_addresses = 0, read_words = 0, preload_words = 0, host_input_words = 0;
    int direct_words = 0;
    always @(posedge ui_clk) begin
        if (dut.wvalid && dut.wready && !cpu_owns_bus) preload_words++;
        if (dut.arvalid && dut.arready) begin
            if (!cpu_owns_bus || dut.araddr !== 27'h2000 + 4 * read_words ||
                (mode == 1 && dut.arlen !== 0) ||
                (mode >= 2 && dut.arlen !== (read_words == 512 ? 0 : 31)))
                $fatal(1, "Unexpected CNN1 read address=%h len=%d", dut.araddr, dut.arlen);
            read_addresses++;
        end
        if (dut.rvalid && dut.rready) begin
            if (dut.rresp !== 0) $fatal(1, "CNN1 DDR2 read failed");
            read_words++;
        end
        if (arvalid && arready && araddr[31:13] == 19'h70001)
            host_input_words++;
        if (dmem_we) begin
            if (mode != 3 || !use_ui_clock || !dmem_ready || direct_words >= INPUT_WORDS)
                $fatal(1, "Unexpected write to the CNN1 scratchpad");
            if (int'(dmem_addr) !== int'(dut.dma.bram_byte_offset[15:2]) + direct_words ||
                dmem_wdata !== expected_input[direct_words])
                $fatal(1, "Incorrect scratchpad address or data at input word %d", direct_words);
            direct_words++;
        end
    end

    logic [31:0] rng = 32'h20261201, data_word;
    time start_period;
    initial begin
        #200000;
        @(negedge clk);
        cpu_ready = 1;
        if (mode != 0) begin
            // Pause the CPU with its first DMA register write still pending.
            // This excludes the simulated board preparation from mcycle.
            wait (awvalid === 1'b1);
            @(negedge clk);
            if (awaddr !== 32'he0000004) $fatal(1, "Unexpected first CNN1 DMA request");
            cpu_clock_on = 0;
            phy_clocks_on = 1;
            $display("CNN1_DDR_BOOTED,%0d", mode);
            #200000 phy_resetn = 1;
            wait (calibrated && !ui_reset);
            @(posedge ui_clk);
            start_period = $time;
            @(posedge ui_clk);
            if ($time - start_period != 12307) $fatal(1, "Unexpected MIG user clock period");
            for (int w = 0; w < INPUT_WORDS; w++) begin
                data_word = 0;
                for (int b = 0; b < 4; b++) begin
                    if (4 * w + b < 2049) begin
                        rng = 1664525 * rng + 1013904223;
                        data_word[8*b +: 8] = rng[31:24] ^ 8'h80;
                    end
                end
                expected_input[w] = data_word;
                store(32'he0002000 + 4 * w, data_word);
            end
            store(32'he0000004, 32'h2000);
            store(32'he0000008, 0);
            store(32'he000000c, 4 * INPUT_WORDS);
            store(32'he0000000, 3);
            wait (dut.dma.done && !dut.dma.busy);
            if (dut.dma.error || preload_words != INPUT_WORDS) $fatal(1, "CNN1 preload failed");
            @(negedge ui_clk);
            $display("CNN1_DDR_PRELOADED,%0d", mode);
            cpu_owns_bus = 1;
            use_ui_clock = 1;
            cpu_clock_on = 1;
            wait (gpio[0] === 1'b1);
            @(negedge ui_clk);
            if (host_input_words != (mode == 3 ? 0 : INPUT_WORDS) ||
                direct_words != (mode == 3 ? INPUT_WORDS : 0) || read_words != INPUT_WORDS ||
                read_addresses != (mode == 1 ? INPUT_WORDS : 17))
                $fatal(1, "CNN1 input traffic differed from the requested transfer");
            // No DDR2 traffic remains. Keep CPU timing and stop the pin-level
            // model during the entirely on-chip part of the inference.
            use_ui_clock = 0;
            phy_resetn = 0;
            phy_clocks_on = 0;
            $display("CNN1_DDR_FETCHED,%0d,%0d,%0d,%0d", mode, read_addresses, read_words, host_input_words);
            if (mode == 3) $display("CNN1_DDR_DIRECT_WRITES,%0d", direct_words);
        end
        wait (gpio[31] === 1'b1);
        @(negedge clk);
        $display("CNN1_DDR_PASS,%0d", mode);
        $finish;
    end

    initial begin
        wait (phy_clocks_on);
        #750us;
        if (phy_clocks_on) $fatal(1, "CNN1 DDR2 load watchdog, mode=%d", mode);
    end

    initial begin
        #50ms;
        $fatal(1, "CNN1 completion watchdog, mode=%d", mode);
    end
endmodule
