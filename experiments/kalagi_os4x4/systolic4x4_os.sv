// Output-stationary array. The default interface preserves the 4x4 integration.
module systolic4x4_os #(
    parameter integer K = 4,
    parameter integer ROWS = 4,
    parameter integer COLS = 4
) (
    input  wire                    clk,
    input  wire                    reset,
    input  wire                    start,
    input  wire [ROWS*K*8-1:0]        matrix_a,
    input  wire [K*COLS*8-1:0]        matrix_b,
    output reg                     busy,
    output reg                     done,
    output reg  [ROWS*COLS*32-1:0]      matrix_c
);
    localparam integer MAX_EDGE = (ROWS > COLS) ? ROWS : COLS;
    localparam integer LAST_ISSUE = K + MAX_EDGE - 2;
    localparam integer PHASE_WIDTH = $clog2(LAST_ISSUE + 2);

    reg [ROWS*K*8-1:0] tile_a;
    reg [K*COLS*8-1:0] tile_b;
    reg [PHASE_WIDTH-1:0] issue_phase;
    reg publish;

    reg signed [7:0] east [0:ROWS-1][0:COLS-1];
    reg signed [7:0] south [0:ROWS-1][0:COLS-1];
    reg east_valid [0:ROWS-1][0:COLS-1];
    reg south_valid [0:ROWS-1][0:COLS-1];
    reg east_last [0:ROWS-1][0:COLS-1];
    reg south_last [0:ROWS-1][0:COLS-1];
    reg signed [31:0] accum [0:ROWS-1][0:COLS-1];
    wire bottom_right_last;

    always @(posedge clk) begin
        if (reset) begin
            busy <= 0;
            done <= 0;
            publish <= 0;
            issue_phase <= 0;
            tile_a <= 0;
            tile_b <= 0;
            matrix_c <= 0;
        end else begin
            done <= 0;
            if (start && !busy) begin
                busy <= 1;
                publish <= 0;
                issue_phase <= 0;
                tile_a <= matrix_a;
                tile_b <= matrix_b;
            end else if (busy) begin
                if (publish) begin
                    for (integer row = 0; row < ROWS; row = row + 1) begin
                        for (integer col = 0; col < COLS; col = col + 1) begin
                            matrix_c[(row*COLS + col)*32 +: 32] <= accum[row][col];
                        end
                    end
                    busy <= 0;
                    done <= 1;
                    publish <= 0;
                end else begin
                    if (issue_phase <= LAST_ISSUE) begin
                        issue_phase <= issue_phase + 1'b1;
                    end
                    // The final operands travel through the same pipeline as the data.
                    publish <= bottom_right_last;
                end
            end
        end
    end

    genvar r, c;
    generate
        for (r = 0; r < ROWS; r = r + 1) begin : rows
            for (c = 0; c < COLS; c = c + 1) begin : cols
                wire signed [7:0] a_in;
                wire signed [7:0] b_in;
                wire a_valid, b_valid;
                wire a_last, b_last;

                if (c == 0) begin : west
                    assign a_valid = (issue_phase >= r) && (issue_phase < K + r);
                    assign a_in = a_valid ? tile_a[(r*K + (int'(issue_phase) - r))*8 +: 8] : 8'b0;
                    assign a_last = a_valid && (issue_phase == K + r - 1);
                end else begin : from_west
                    assign a_in = east[r][c-1];
                    assign a_valid = east_valid[r][c-1];
                    assign a_last = east_last[r][c-1];
                end

                if (r == 0) begin : north
                    assign b_valid = (issue_phase >= c) && (issue_phase < K + c);
                    assign b_in = b_valid ? tile_b[((int'(issue_phase) - c)*COLS + c)*8 +: 8] : 8'b0;
                    assign b_last = b_valid && (issue_phase == K + c - 1);
                end else begin : from_north
                    assign b_in = south[r-1][c];
                    assign b_valid = south_valid[r-1][c];
                    assign b_last = south_last[r-1][c];
                end

                if (r == ROWS-1 && c == COLS-1) begin : finish_signal
                    assign bottom_right_last = a_valid && b_valid && a_last && b_last;
                end

`ifdef XLR8ML_FORCE_DSP
                (* use_dsp = "yes" *)
`endif
                wire signed [15:0] product = a_in * b_in;
                wire signed [31:0] product_extended = {{16{product[15]}}, product};

                always @(posedge clk) begin
                    if (reset || (start && !busy)) begin
                        east[r][c] <= 0;
                        south[r][c] <= 0;
                        east_valid[r][c] <= 0;
                        south_valid[r][c] <= 0;
                        east_last[r][c] <= 0;
                        south_last[r][c] <= 0;
                        accum[r][c] <= 0;
                    end else if (busy && !publish) begin
                        east[r][c] <= a_in;
                        south[r][c] <= b_in;
                        east_valid[r][c] <= a_valid;
                        south_valid[r][c] <= b_valid;
                        east_last[r][c] <= a_last;
                        south_last[r][c] <= b_last;
                        if (a_valid && b_valid) begin
                            accum[r][c] <= accum[r][c] + product_extended;
                        end
                    end
                end
            end
        end
    endgenerate
endmodule
