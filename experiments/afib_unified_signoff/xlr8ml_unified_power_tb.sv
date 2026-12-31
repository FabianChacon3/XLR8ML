`timescale 1ns/1ps
module xlr8ml_unified_power_tb;
    reg clk = 0;
    reg resetn = 0;
    wire uart_tx;
    reg window_start = 0, window_end = 0, checked = 0;
    integer writes = 0, reads = 0, conv_starts = 0, vec_starts = 0;
    integer cnn1_cycles = 0;
    reg [11:0] addr;
    reg [31:0] data;
    reg have_aw = 0, have_w = 0;
    reg [31:0] result_word = 0;

    always #5 clk = ~clk;
    initial #200 resetn = 1;

    xlr8ml_nexys_top dut (
        .clk_0(clk), .resetn_0(resetn), .uart0_rxd_i_0(1'b1), .uart0_txd_o_0(uart_tx)
    );

    // Count completed AXI transactions, with separate AW/W handshakes.
    // The v2 target accepts these as single-beat writes, one outstanding.
    always @(posedge clk) begin
        if (resetn) begin
            if (dut.m_awvalid && dut.m_awready) begin
                if (have_aw) $fatal(1, "Unexpected overlapping AW");
                // All firmware accesses are aligned 32-bit words; the low
                // two address bits may be constant-folded in the netlist.
                addr = {dut.m_awaddr[11:2], 2'b00};
                have_aw = 1;
            end
            if (dut.m_wvalid && dut.m_wready) begin
                if (have_w) $fatal(1, "Unexpected overlapping W");
                data = dut.m_wdata;
                have_w = 1;
            end
            if (dut.m_bvalid && dut.m_bready) begin
                // The bridge consumes BRESP[1] as the error flag. Synthesis
                // removes unused BRESP[0] (the routed netlist leaves it open).
                // Both SLVERR and DECERR have bit 1 set.
                if (!have_aw || !have_w || dut.m_bresp[1] !== 1'b0)
                    $fatal(1, "Invalid or failed AXI response addr=%h AW=%b W=%b BRESP=%b", addr, have_aw, have_w, dut.m_bresp);
                have_aw = 0;
                have_w = 0;
                if (!window_start && addr == 12'h43c) begin
                    if (data !== 32'h0) $fatal(1, "Bad start marker");
                    window_start = 1;
                end else if (window_start && !window_end) begin
                    if (addr == 12'h47c) begin
                        cnn1_cycles = data;
                        if (writes != 414 || conv_starts != 19 || vec_starts != 35)
                            $fatal(1, "Incorrect CNN1 transactions: %0d %0d %0d", writes, conv_starts, vec_starts);
                        if (cnn1_cycles <= 0) $fatal(1, "Invalid firmware cycle count");
                        window_end = 1;
                    end else begin
                        writes = writes + 1;
                        if (addr == 12'h018) conv_starts = conv_starts + 1;
                        if (addr == 12'h12c) vec_starts = vec_starts + 1;
                    end
                end else if (window_end && !checked && addr == 12'h438) begin
                    result_word = data;
                    // First real sample: z-score hash and all logits match reference.
                    if (data !== 32'h000cba25) $fatal(1, "CNN1 reference mismatch: %h", data);
                    checked = 1;
                end
            end
            if (window_start && !window_end && dut.m_rvalid && dut.m_rready)
                reads = reads + 1;
        end
    end
endmodule
