`timescale 1ps/1ps

module ddr2_burst_tb;
    localparam logic [31:0] CSR = 32'he0000000, BRAM = 32'he0002000;
    bit sys_clk = 0, ref_clk = 0, sys_resetn = 0;
    always #5000 sys_clk = ~sys_clk;
    always #2500 ref_clk = ~ref_clk;
    initial #200000 sys_resetn = 1;

    wire ui_clk, ui_reset, calibrated;
    wire [12:0] ddr_addr;
    wire [2:0] ddr_ba;
    wire ddr_ras_n, ddr_cas_n, ddr_we_n, ddr_ck_p, ddr_ck_n, ddr_cke, ddr_cs_n, ddr_odt;
    wire [1:0] ddr_dm, ddr_dqs_p, ddr_dqs_n;
    wire [15:0] ddr_dq;

    wire s_awready, s_arready, s_wready, s_bvalid, s_rvalid, s_rlast;
    wire [1:0] s_bresp, s_rresp;
    wire [31:0] s_rdata;

`ifdef NEORV32_SMOKE
    wire [31:0] s_awaddr, s_araddr, s_wdata, report_gpio;
    wire [7:0] s_awlen, s_arlen;
    wire [2:0] s_awsize, s_arsize;
    wire [3:0] s_wstrb;
    wire s_awvalid, s_arvalid, s_wvalid, s_wlast, s_bready, s_rready;
    ddr2_probe_soc host (
        .clk(ui_clk), .resetn(!ui_reset), .ddr_ready(calibrated), .report_gpio,
        .awaddr(s_awaddr), .araddr(s_araddr), .wdata(s_wdata),
        .awlen(s_awlen), .arlen(s_arlen), .awsize(s_awsize), .arsize(s_arsize), .wstrb(s_wstrb),
        .awvalid(s_awvalid), .arvalid(s_arvalid), .wvalid(s_wvalid), .wlast(s_wlast),
        .bready(s_bready), .rready(s_rready), .awready(s_awready), .arready(s_arready),
        .wready(s_wready), .bvalid(s_bvalid), .rvalid(s_rvalid), .rlast(s_rlast),
        .bresp(s_bresp), .rresp(s_rresp), .rdata(s_rdata)
    );
`else
    logic [31:0] s_awaddr, s_araddr, s_wdata;
    wire [7:0] s_awlen = 0, s_arlen = 0;
    wire [2:0] s_awsize = 2, s_arsize = 2;
    wire [3:0] s_wstrb = 4'hf;
    wire s_wlast = 1;
    bit s_awvalid, s_arvalid, s_wvalid;
    bit s_bready = 1, s_rready = 1;
`endif

    ddr2_burst_top dut (.dmem_ready(1'b1), .dmem_we(), .dmem_addr(), .dmem_wdata(), .*);

    ddr2_model #(.DEBUG(0)) memory (
        .ck(ddr_ck_p), .ck_n(ddr_ck_n), .cke(ddr_cke), .cs_n(ddr_cs_n),
        .ras_n(ddr_ras_n), .cas_n(ddr_cas_n), .we_n(ddr_we_n), .ba(ddr_ba),
        .addr(ddr_addr), .dq(ddr_dq), .dqs(ddr_dqs_p), .dqs_n(ddr_dqs_n),
        .dm_rdqs(ddr_dm), .rdqs_n(), .odt(ddr_odt)
    );

`ifdef NEORV32_SMOKE
    initial begin
        wait (calibrated && !ui_reset);
        wait (report_gpio[31] === 1'b1);
        if (report_gpio !== 32'h8000_0001)
            $fatal(1, "NEORV32 smoke test failed, GPIO=%h", report_gpio);
        $display("DDR2_BURST_NEORV32_PASS");
        $finish;
    end
`else
    task automatic store(input logic [31:0] address, value);
        @(negedge ui_clk);
        s_awaddr = address;
        s_wdata = value;
        s_awvalid = 1;
        s_wvalid = 1;
        while (s_awvalid || s_wvalid) begin
            @(posedge ui_clk);
            begin
                automatic bit aw_taken = s_awvalid && s_awready;
                automatic bit w_taken = s_wvalid && s_wready;
                @(negedge ui_clk);
                if (aw_taken) s_awvalid = 0;
                if (w_taken) s_wvalid = 0;
            end
        end
        do @(posedge ui_clk); while (!s_bvalid);
        if (s_bresp !== 0) $fatal(1, "Host write %h BRESP=%h", address, s_bresp);
    endtask

    task automatic load(input logic [31:0] address, output logic [31:0] value);
        @(negedge ui_clk);
        s_araddr = address;
        s_arvalid = 1;
        do @(posedge ui_clk); while (!s_arready);
        @(negedge ui_clk);
        s_arvalid = 0;
        do @(posedge ui_clk); while (!s_rvalid);
        if (s_rresp !== 0 || s_rlast !== 1) $fatal(1, "Host read %h RRESP=%h", address, s_rresp);
        value = s_rdata;
    endtask

    int cycle = 0;
    int commands = 0, beats = 0, responses = 0, outstanding = 0, beat_goal = 0;
    int local_cycles = 0, first_cycle = 0;
    logic [26:0] next_address;
    bit check_traffic = 0, single_mode, write_mode;
    bit previous_busy = 0;

    always @(posedge ui_clk) begin
        cycle = cycle + 1;
        if (dut.dma.busy && !previous_busy) first_cycle = cycle;
        if (!dut.dma.busy && previous_busy) local_cycles = cycle - first_cycle;
        previous_busy = dut.dma.busy;
        if (calibrated && !ui_reset) begin
            if ((dut.awvalid && dut.awready) || (dut.arvalid && dut.arready)) begin
                automatic bit write_address = dut.awvalid && dut.awready;
                automatic int address = write_address ? dut.awaddr : dut.araddr;
                automatic int length = 1 + (write_address ? dut.awlen : dut.arlen);
                automatic int expected_length = single_mode ? 1 : 32;
                if ((4096 - address % 4096) / 4 < expected_length)
                    expected_length = (4096 - address % 4096) / 4;
                if (beat_goal - beats < expected_length) expected_length = beat_goal - beats;
                if (!check_traffic || outstanding != 0 || write_address != write_mode ||
                    address !== int'(next_address) || length != expected_length)
                    $fatal(1, "AXI address %h/%h length %d/%d", address, next_address, length, expected_length);
                next_address = next_address + length * 4;
                commands = commands + 1;
                outstanding = length;
            end
            if (dut.wvalid && dut.wready) begin
                if (!write_mode || outstanding <= 0 || dut.wlast !== (outstanding == 1))
                    $fatal(1, "AXI write beat or WLAST out of sequence");
                outstanding = outstanding - 1;
                beats = beats + 1;
            end
            if (dut.bvalid && dut.bready) begin
                if (!write_mode || outstanding != 0 || dut.bresp !== 0)
                    $fatal(1, "AXI BRESP=%h outstanding=%d", dut.bresp, outstanding);
                responses = responses + 1;
            end
            if (dut.rvalid && dut.rready) begin
                if (write_mode || outstanding <= 0 || dut.rlast !== (outstanding == 1) || dut.rresp !== 0)
                    $fatal(1, "AXI read beat, RLAST or RRESP out of sequence");
                outstanding = outstanding - 1;
                beats = beats + 1;
            end
        end
    end

    task automatic transfer(input bit to_ddr, single, input int ddroff, localoff, words);
        logic [31:0] status;
        store(CSR + 4, ddroff);
        store(CSR + 8, localoff);
        store(CSR + 12, words * 4);
        @(negedge ui_clk);
        single_mode = single;
        write_mode = to_ddr;
        next_address = ddroff[26:0];
        beat_goal = words;
        beats = 0;
        commands = 0;
        responses = 0;
        check_traffic = 1;
        store(CSR, {29'd0, single, to_ddr, 1'b1});
        do load(CSR, status); while (status[0]);
        if (status !== 2 || beats != words || outstanding != 0 || (to_ddr && responses != commands))
            $fatal(1, "Status %h, transferred %d/%d words, address commands %d", status, beats, words, commands);
        $display("BURST_RESULT,%0d,%0d,%0d,%0d,%0d,%0d,%0d",
                 single, to_ddr, ddroff, localoff, words * 4, commands, local_cycles);
        check_traffic = 0;
    endtask

    function automatic logic [31:0] pattern(input int seed, index);
        return 32'h9e37_79b9 * (index + 1) ^ (32'h66ab_1431 * seed);
    endfunction

    task automatic round_trip(input bit single, input int ddroff, localoff, words, seed);
        logic [31:0] actual;
        for (int i = 0; i < words; i++) store(BRAM + localoff + i * 4, pattern(seed, i));
        transfer(1, single, ddroff, localoff, words);
        // A different local destination detects stale BRAM, even for the same DDR address.
        for (int i = 0; i < words; i++) store(BRAM + 4096 + localoff + i * 4, ~pattern(seed, i));
        transfer(0, single, ddroff, 4096 + localoff, words);
        for (int i = 0; i < words; i++) begin
            load(BRAM + 4096 + localoff + i * 4, actual);
            if (actual !== pattern(seed, i)) $fatal(1, "Word %d expected %h got %h", i, pattern(seed, i), actual);
        end
    endtask

    task automatic invalid_range(input int ddroff, localoff, byte_count);
        logic [31:0] status;
        store(CSR + 4, ddroff);
        store(CSR + 8, localoff);
        store(CSR + 12, byte_count);
        store(CSR, 3);
        load(CSR, status);
        if (status !== 6) $fatal(1, "Descriptor error expected, status=%h", status);
    endtask

    time clock_start;
    initial begin
        wait (calibrated && !ui_reset);
        @(posedge ui_clk);
        clock_start = $time;
        @(posedge ui_clk);
        $display("BURST_UI_PERIOD_PS,%0d", $time - clock_start);
        invalid_range('h2, 0, 4);
        invalid_range('h07ff_fffc, 0, 8);
        invalid_range('h100, 8188, 8);
        invalid_range('h100, 0, 0);
        round_trip(1, 'h2000, 0, 64, 1);
        round_trip(0, 'h2000, 0, 64, 2);
        round_trip(0, 'h4000, 0, 256, 3);
        round_trip(1, 'h4000, 0, 256, 4);
        round_trip(0, 'h0ff8, 16, 37, 5);
        $display("DDR2_BURST_PASS");
        $finish;
    end
`endif

    initial begin
        #1ms;
        $fatal(1, "DDR2 burst watchdog, calibrated=%b", calibrated);
    end
endmodule
