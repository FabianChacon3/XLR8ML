`timescale 1ns/1ps

module tb_systolic #(
    parameter integer K = 4,
    parameter integer ROWS = 4,
    parameter integer COLS = 4,
    parameter bit FINISH_SIM = 1
) (
    output bit passed = 0
);
    localparam integer EXPECTED_CYCLES = K + ROWS + COLS - 1;

    reg clk = 0;
    always #5 clk = !clk;

    reg reset = 1;
    reg start = 0;
    reg [ROWS*K*8-1:0] matrix_a = 0;
    reg [K*COLS*8-1:0] matrix_b = 0;
    wire busy, done;
    wire [ROWS*COLS*32-1:0] matrix_c;

    systolic4x4_os #(.K(K), .ROWS(ROWS), .COLS(COLS)) dut (
        .clk(clk), .reset(reset), .start(start),
        .matrix_a(matrix_a), .matrix_b(matrix_b),
        .busy(busy), .done(done), .matrix_c(matrix_c)
    );

    integer reference [0:ROWS-1][0:COLS-1];
    reg [31:0] prng = 32'h20261128;

    // Fixed sequence for signed INT8 test operands across simulators.
    function automatic [7:0] random_int8(input [31:0] state);
        random_int8 = state[31:24];
    endfunction

    task automatic run_case(input string name, input integer pattern);
        integer row, col, depth, cycles, actual, mismatches;
        reg signed [7:0] operand_a, operand_b;
        reg [ROWS*COLS*32-1:0] prior;
        begin
            @(negedge clk);
            for (row = 0; row < ROWS; row = row + 1) begin
                for (depth = 0; depth < K; depth = depth + 1) begin
                    case (pattern)
                        0: operand_a = row == depth ? 1 : 0;
                        1: operand_a = 8'sh80;
                        2: operand_a = 8'sh80;
                        3: operand_a = 0;
                        default: begin
                            prng = 32'd1664525 * prng + 32'd1013904223;
                            operand_a = random_int8(prng);
                        end
                    endcase
                    matrix_a[(row*K + depth)*8 +: 8] = operand_a;
                end
            end
            for (depth = 0; depth < K; depth = depth + 1) begin
                for (col = 0; col < COLS; col = col + 1) begin
                    case (pattern)
                        0: operand_b = 8'(5*depth + col - 10);
                        1: operand_b = 8'sh80;
                        2: operand_b = 8'sh7f;
                        3: operand_b = 8'sh7f;
                        default: begin
                            prng = 32'd1664525 * prng + 32'd1013904223;
                            operand_b = random_int8(prng);
                        end
                    endcase
                    matrix_b[(depth*COLS + col)*8 +: 8] = operand_b;
                end
            end
            for (row = 0; row < ROWS; row = row + 1) begin
                for (col = 0; col < COLS; col = col + 1) begin
                    reference[row][col] = 0;
                    for (depth = 0; depth < K; depth = depth + 1) begin
                        operand_a = matrix_a[(row*K + depth)*8 +: 8];
                        operand_b = matrix_b[(depth*COLS + col)*8 +: 8];
                        reference[row][col] = reference[row][col] + operand_a * operand_b;
                    end
                end
            end

            prior = matrix_c;
            start = 1;
            @(posedge clk);
            #1;
            if (!busy || done) begin
                $fatal(1, "Invalid flags upon start (%s)", name);
            end

            @(negedge clk);
            start = 0;
            matrix_a = 'x;
            matrix_b = 'x;
            cycles = 0;
            while (!done && cycles < EXPECTED_CYCLES + 4) begin
                @(posedge clk);
                #1;
                cycles = cycles + 1;
                if (!done && (!busy || matrix_c !== prior)) begin
                    $fatal(1, "Premature flag or result update (%s)", name);
                end
            end
            if (!done || busy || cycles != EXPECTED_CYCLES) begin
                $fatal(1, "Expected %0d start-to-done cycles, observed %0d (%s)",
                       EXPECTED_CYCLES, cycles, name);
            end

            mismatches = 0;
            for (row = 0; row < ROWS; row = row + 1) begin
                for (col = 0; col < COLS; col = col + 1) begin
                    actual = $signed(matrix_c[(row*COLS + col)*32 +: 32]);
                    if (actual !== reference[row][col]) begin
                        $display("Mismatch %s [%0d,%0d]: expected %0d, observed %0d",
                                 name, row, col, reference[row][col], actual);
                        mismatches = mismatches + 1;
                    end
                end
            end
            if (mismatches != 0) begin
                $fatal(1, "%0d output mismatches (%s)", mismatches, name);
            end
            $display("RESULT,%0d,%s,%0d,%0d,%0d,%0d",
                     K, name, cycles, ROWS*COLS*K, ROWS*COLS, mismatches);
            if (!FINISH_SIM) begin
                $display("TILE_SIZE,%0d,%0d,%0d,%s,%0d,%0d,%0d,%0d", ROWS, COLS, K,
                         name, cycles, ROWS*COLS*K, ROWS*COLS, mismatches);
            end
            @(posedge clk);
            #1;
            if (done || busy) begin
                $fatal(1, "Done must be a one-cycle pulse (%s)", name);
            end
        end
    endtask

    initial begin
        repeat (2) @(negedge clk);
        reset = 0;
        run_case("identity_signed", 0);
        run_case("all_minus128", 1);
        run_case("mixed_extremes", 2);
        run_case("zero_after_nonzero", 3);
        for (integer sample = 1; sample <= 8; sample = sample + 1) begin
            run_case($sformatf("pseudorandom_%0d", sample), 4);
        end
        $display("PASS K=%0d (12 tiles, %0d outputs)", K, 12*ROWS*COLS);
        passed = 1;
        if (FINISH_SIM) $finish;
    end
endmodule
