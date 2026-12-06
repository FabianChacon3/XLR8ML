`timescale 1ps/1ps

module ddr2_probe_tb;
    bit sys_clk = 0, ref_clk = 0, sys_resetn = 0;
    always #5000 sys_clk = ~sys_clk;
    always #2500 ref_clk = ~ref_clk;
    initial #200000 sys_resetn = 1;

    wire ui_clk, ui_reset, calibrated;
    wire [31:0] report_gpio;
    wire axi_resetn = !ui_reset;

    wire [12:0] ddr_addr;
    wire [2:0] ddr_ba;
    wire ddr_ras_n, ddr_cas_n, ddr_we_n, ddr_ck_p, ddr_ck_n, ddr_cke, ddr_cs_n, ddr_odt;
    wire [1:0] ddr_dm, ddr_dqs_p, ddr_dqs_n;
    wire [15:0] ddr_dq;

    wire [31:0] awaddr, araddr, wdata, rdata;
    wire [7:0] awlen, arlen;
    wire [2:0] awsize, arsize, awprot, arprot;
    wire [1:0] awburst, arburst, bresp, rresp;
    wire [3:0] awcache, arcache, wstrb;
    wire awvalid, awready, arvalid, arready, wvalid, wready, wlast;
    wire bvalid, bready, rvalid, rready, rlast;

    ddr2_probe_soc host (.clk(ui_clk), .resetn(axi_resetn), .ddr_ready(calibrated), .*);

    ddr2_mig mig (
        .sys_clk_i(sys_clk), .clk_ref_i(ref_clk), .sys_rst(sys_resetn),
        .ui_clk(ui_clk), .ui_clk_sync_rst(ui_reset), .init_calib_complete(calibrated),
        .aresetn(axi_resetn), .app_sr_req(1'b0), .app_ref_req(1'b0), .app_zq_req(1'b0),
        .ddr2_addr(ddr_addr), .ddr2_ba(ddr_ba), .ddr2_ras_n(ddr_ras_n),
        .ddr2_cas_n(ddr_cas_n), .ddr2_we_n(ddr_we_n), .ddr2_ck_p(ddr_ck_p),
        .ddr2_ck_n(ddr_ck_n), .ddr2_cke(ddr_cke), .ddr2_cs_n(ddr_cs_n),
        .ddr2_odt(ddr_odt), .ddr2_dm(ddr_dm), .ddr2_dq(ddr_dq),
        .ddr2_dqs_p(ddr_dqs_p), .ddr2_dqs_n(ddr_dqs_n),
        .s_axi_awaddr(awaddr[26:0]), .s_axi_awlen(awlen), .s_axi_awsize(awsize),
        .s_axi_awburst(awburst), .s_axi_awcache(awcache), .s_axi_awprot(awprot),
        .s_axi_awid(4'd0), .s_axi_awlock(1'b0), .s_axi_awqos(4'd0),
        .s_axi_awvalid(awvalid), .s_axi_awready(awready),
        .s_axi_wdata(wdata), .s_axi_wstrb(wstrb), .s_axi_wlast(wlast),
        .s_axi_wvalid(wvalid), .s_axi_wready(wready),
        .s_axi_bresp(bresp), .s_axi_bvalid(bvalid), .s_axi_bready(bready),
        .s_axi_araddr(araddr[26:0]), .s_axi_arlen(arlen), .s_axi_arsize(arsize),
        .s_axi_arburst(arburst), .s_axi_arcache(arcache), .s_axi_arprot(arprot),
        .s_axi_arid(4'd0), .s_axi_arlock(1'b0), .s_axi_arqos(4'd0),
        .s_axi_arvalid(arvalid), .s_axi_arready(arready),
        .s_axi_rdata(rdata), .s_axi_rresp(rresp), .s_axi_rlast(rlast),
        .s_axi_rvalid(rvalid), .s_axi_rready(rready)
    );

    ddr2_model #(.DEBUG(0)) memory (
        .ck(ddr_ck_p), .ck_n(ddr_ck_n), .cke(ddr_cke), .cs_n(ddr_cs_n),
        .ras_n(ddr_ras_n), .cas_n(ddr_cas_n), .we_n(ddr_we_n), .ba(ddr_ba),
        .addr(ddr_addr), .dq(ddr_dq), .dqs(ddr_dqs_p), .dqs_n(ddr_dqs_n),
        .dm_rdqs(ddr_dm), .rdqs_n(), .odt(ddr_odt)
    );

    int unsigned write_addresses = 0, read_addresses = 0;
    int unsigned write_words = 0, read_words = 0, write_responses = 0;
    always @(posedge ui_clk) begin
        if (axi_resetn) begin
            assert (calibrated || !(awvalid || arvalid))
                else $fatal(1, "DDR2 access before calibration");
            if (awvalid && awready) begin
                assert (awlen == 0 && awsize == 2 && awaddr[31:27] == 5'b11000)
                    else $fatal(1, "Unexpected DDR2 write address %h len %d size %d", awaddr, awlen, awsize);
                write_addresses <= write_addresses + 1;
            end
            if (wvalid && wready) begin
                assert (wlast && wstrb == 4'hf) else $fatal(1, "Unexpected DDR2 write beat");
                write_words <= write_words + 1;
            end
            if (bvalid && bready) begin
                assert (bresp == 0) else $fatal(1, "DDR2 AXI write response %h", bresp);
                write_responses <= write_responses + 1;
            end
            if (arvalid && arready) begin
                assert (arlen == 0 && arsize == 2 && araddr[31:27] == 5'b11000)
                    else $fatal(1, "Unexpected DDR2 read address %h len %d size %d", araddr, arlen, arsize);
                read_addresses <= read_addresses + 1;
            end
            if (rvalid && rready) begin
                assert (rlast && rresp == 0) else $fatal(1, "DDR2 AXI read response %h", rresp);
                read_words <= read_words + 1;
            end
        end
    end

    int unsigned report_index = 0;
    int unsigned report_values [0:11];
    bit seen_strobe = 0, completed = 0;
    always @(posedge ui_clk) begin
        if (axi_resetn && report_gpio[31] != seen_strobe) begin
            seen_strobe = report_gpio[31];
            if (report_gpio[30]) begin
                assert (report_gpio[29:0] == 1 && report_index == 0)
                    else $fatal(1, "Firmware reported a failed or incomplete DDR2 case");
                completed <= 1;
            end else begin
                report_values[report_index] = {2'b00, report_gpio[29:0]};
                if (report_index == 11) begin
                    $display("DDR2_RESULT,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",
                             report_values[0], report_values[1], report_values[2], report_values[3],
                             report_values[4], report_values[5], report_values[6], report_values[7],
                             report_values[8], report_values[9], report_values[10], report_values[11]);
                    report_index = 0;
                end else begin
                    report_index = report_index + 1;
                end
            end
        end
    end

    time clock_start;
    initial begin
        wait (axi_resetn && calibrated);
        $display("DDR2_MIG_CALIBRATED,%0d", $time);
        @(posedge ui_clk);
        clock_start = $time;
        @(posedge ui_clk);
        $display("DDR2_UI_PERIOD_PS,%0d", $time - clock_start);
        wait (completed);
        $display("END_DDR2_TRANSPORT");
        $display("DDR2_AXI_COUNTS,%0d,%0d,%0d,%0d,%0d",
                 write_addresses, write_words, write_responses, read_addresses, read_words);
        $display("DDR2_TRANSPORT_PASS");
        $finish;
    end

    initial begin
        #40ms;
        $fatal(1, "DDR2 transport watchdog: calibrated=%b completed=%b AW=%0d AR=%0d",
               calibrated, completed, write_addresses, read_addresses);
    end
endmodule
