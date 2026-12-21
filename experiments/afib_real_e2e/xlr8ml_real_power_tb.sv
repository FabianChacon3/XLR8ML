// Captura SAIF sobre la primera inferencia real completa de CNN1_cal_INT8 en el netlist posruteo.
`timescale 1ns/1ps
module xlr8ml_real_power_tb;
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
`ifdef AFIB_USE_ARADDR
            if (dut.m_araddr[7:0] === 8'h0c)
                window_start = 1;
`else
            if (dut.m_awaddr[7:0] === 8'h0c)
                window_start = 1;
`endif
        end
    end

    always @(posedge dut.gemm_bvalid) begin
        if (window_start && !window_end) begin
            writes = writes + 1;
            if (writes == 414)
                window_end = 1;
        end
    end

    always @(posedge dut.gemm_rvalid) begin
        if (window_start && !window_end)
            reads = reads + 1;
    end
endmodule
