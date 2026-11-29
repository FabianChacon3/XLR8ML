// Simulation-only clocks with the stock 10 MHz, 5 MHz and 8 MHz outputs.
module xilinx_clk_mngr (
    input logic resetn, clk_in1,
    output logic clk_out1 = 0, clk_out2 = 0,
    output wire locked
);
    timeunit 1ps;
    timeprecision 1ps;
    always #50000 clk_out1 = resetn & ~clk_out1;
    always #100000 clk_out2 = resetn & ~clk_out2;
    assign locked = resetn;
endmodule

module xilinx_slow_clk_mngr (
    input logic resetn, clk_in1,
    output logic clk_out1 = 0
);
    timeunit 1ps;
    timeprecision 1ps;
    always #62500 clk_out1 = resetn & ~clk_out1;
endmodule
