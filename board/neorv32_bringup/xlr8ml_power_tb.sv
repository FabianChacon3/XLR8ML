// Observes the first uncached VWW AXI burst of software work in the routed netlist.
`timescale 1ns/1ps
module xlr8ml_power_tb;
    reg clk = 0;
    reg resetn = 0;
    wire uart_tx;
    reg window_start = 0;
    reg window_end = 0;
    integer writes = 0;
    integer reads = 0;

    always #5 clk = ~clk;
    initial #200 resetn = 1;

    xlr8ml_nexys_top dut (
        .clk_0(clk), .resetn_0(resetn), .uart0_rxd_i_0(1'b1), .uart0_txd_o_0(uart_tx)
    );

`ifdef AFIB_USE_GEMM_AWVALID
    always @(posedge dut.gemm_awvalid) begin
`else
    always @(posedge dut.m_awvalid) begin
`endif
        if (resetn && !window_start) begin
`ifdef AFIB_SAIF
`ifdef AFIB_USE_ARADDR
            if (dut.m_araddr[7:0] !== 8'h0c)
                $fatal(1, "First operation should configure AFib Conv1D at offset 0x0c.");
`else
            if (dut.m_awaddr[7:0] !== 8'h0c)
                $fatal(1, "First operation should configure AFib Conv1D at offset 0x0c.");
`endif
`else
            if (dut.m_awaddr[7:0] !== 8'h10)
                $fatal(1, "First operation should load A at offset 0x10.");
`endif
            window_start = 1;
        end
    end

    always @(posedge dut.gemm_bvalid) begin
        if (window_start && !window_end)
            writes = writes + 1;
    end

    always @(posedge dut.gemm_rvalid) begin
        if (window_start && !window_end) begin
            reads = reads + 1;
`ifdef AFIB_SAIF
            if (reads == 84) begin
                if (writes < 28)
                    $fatal(1, "Unexpected AFib write count at SAIF window end: %0d", writes);
                window_end = 1;
            end
`else
            // Four tiles, each expected to make one status read and 16 C reads.
            if (reads == 68) begin
                if (writes != 44)
                    $fatal(1, "Unexpected write count at final accumulation read: %0d", writes);
                window_end = 1;
            end
`endif
        end
    end
endmodule

