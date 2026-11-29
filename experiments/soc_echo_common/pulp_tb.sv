module pulp_tb;
    timeunit 1ns;
    timeprecision 1ps;
    logic sys_clk = 0;
    logic tck = 0;
    logic resetn = 0;
    tri1 uart_rx;
    always #5 sys_clk = ~sys_clk;
    always #50 tck = ~tck;
    initial begin
        #1000 resetn = 1;
        #5ms;
        $fatal(1, "Echo benchmark timed out");
    end
    xilinx_pulpissimo dut (
        .sys_clk(sys_clk), .pad_reset_n(resetn), .pad_jtag_tck(tck),
        .pad_jtag_tdi(1'b0), .pad_jtag_tms(1'b1), .pad_uart_rx(uart_rx)
    );
endmodule

