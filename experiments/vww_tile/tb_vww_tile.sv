`timescale 1ns/1ps
module tb_vww_tile;
    `include "vectors.svh"
    reg clk = 0;
    always #5 clk = ~clk;
    reg reset = 1, start = 0;
    reg [255:0] a = 0, b = 0;
    wire busy, done;
    wire [511:0] c;
    systolic4x4_os #(.K(8)) dut (
        .clk(clk), .reset(reset), .start(start),
        .matrix_a(a), .matrix_b(b), .busy(busy), .done(done), .matrix_c(c)
    );

    integer row, col, index, cycles;
    reg signed [31:0] actual, raw_ref, correction, centered, centered_ref;
    initial begin
        repeat (2) @(negedge clk);
        reset = 0;
        a = TEST_A;
        b = TEST_B;
        start = 1;
        @(posedge clk);
        #1;
        if (busy !== 1'b1 || done !== 1'b0) $fatal(1, "No aceptó start");
        @(negedge clk);
        start = 0;
        a = 'x;
        b = 'x;
        cycles = 0;
        while (done === 1'b0 && cycles < 20) begin
            @(posedge clk);
            #1;
            cycles = cycles + 1;
        end
        if (done !== 1'b1 || busy !== 1'b0 || cycles != 15)
            $fatal(1, "Latencia inválida: %0d ciclos", cycles);
        for (row = 0; row < 4; row = row + 1)
            for (col = 0; col < 4; col = col + 1) begin
                index = (row * 4 + col) * 32;
                actual = $signed(c[index +: 32]);
                raw_ref = $signed(TEST_RAW[index +: 32]);
                correction = $signed(TEST_CORRECTION[col*32 +: 32]);
                centered = actual + correction;
                centered_ref = $signed(TEST_CORRECTED[index +: 32]);
                if (actual !== raw_ref || centered !== centered_ref)
                    $fatal(1, "Diferencia en píxel %0d, canal %0d", row, col);
                $display("RESULT,%0d,%0d,%0d,%0d,%0d,%0d,%0d",
                         row, col, actual, raw_ref, correction, centered, centered_ref);
            end
        $display("PASS: %0d cycles, 16 raw accumulations, 16 corrected in testbench", cycles);
        $finish;
    end
endmodule
