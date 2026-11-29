`timescale 1ns/1ps

module dataflow_strip_case #(
    parameter integer FLOW = 0,
    parameter integer LANES = 8,
    parameter integer OUTPUT_CHANNELS = 4,
    parameter integer INPUT_CHANNELS = 8,
    parameter integer FILTER = 3
) (
    output reg passed = 0
);
    localparam integer STRIP = LANES + FILTER - 1;
    localparam integer A_BYTES = FILTER*STRIP*INPUT_CHANNELS;
    localparam integer B_BYTES = FILTER*FILTER*INPUT_CHANNELS*OUTPUT_CHANNELS;
    localparam integer OUTPUTS = LANES*OUTPUT_CHANNELS;
    localparam integer GROUPS = (INPUT_CHANNELS + LANES - 1) / LANES;
    localparam integer CYCLES =
        (FLOW == 0) ? FILTER*FILTER*INPUT_CHANNELS + 1 :
        (FLOW == 1) ? GROUPS*FILTER*FILTER*(1 + LANES) + 1 :
                       GROUPS*FILTER*(STRIP + FILTER*LANES) + 1;

    reg clk = 0;
    always #5 clk = !clk;
    reg reset = 1;
    reg start = 0;
    reg [8*A_BYTES-1:0] a = 0;
    reg [8*B_BYTES-1:0] b = 0;
    wire busy, done;
    wire [32*OUTPUTS-1:0] c;

    conv_dataflow_tile #(.FLOW(FLOW), .LANES(LANES), .OUTPUT_CHANNELS(OUTPUT_CHANNELS),
                         .INPUT_CHANNELS(INPUT_CHANNELS), .FILTER(FILTER)) dut (
        .clk(clk), .reset(reset), .start(start), .activations(a), .weights(b),
        .busy(busy), .done(done), .results(c)
    );

    reg [31:0] random_state = 32'h20261129;
    function automatic [7:0] next_byte();
        random_state = 32'd1664525 * random_state + 32'd1013904223;
        next_byte = random_state[31:24];
    endfunction

    task automatic exercise(input integer pattern);
        reg signed [7:0] activation, weight;
        reg signed [31:0] expected [0:OUTPUTS-1];
        reg [32*OUTPUTS-1:0] prior;
        integer cycles;
        begin
            @(negedge clk);
            for (integer i = 0; i < A_BYTES; i++) begin
                case (pattern)
                    0: a[i*8 +: 8] = (i == INPUT_CHANNELS+1) ? 8'hcd : 8'h00;
                    1, 2: a[i*8 +: 8] = 8'h80;
                    3: a[i*8 +: 8] = 0;
                    default: a[i*8 +: 8] = next_byte();
                endcase
            end
            for (integer i = 0; i < B_BYTES; i++) begin
                case (pattern)
                    0: b[i*8 +: 8] = 8'(3*i + 5);
                    1: b[i*8 +: 8] = 8'h80;
                    2, 3: b[i*8 +: 8] = 8'h7f;
                    default: b[i*8 +: 8] = next_byte();
                endcase
            end
            for (integer x = 0; x < LANES; x++) begin
                for (integer out_ch = 0; out_ch < OUTPUT_CHANNELS; out_ch++) begin
                    expected[x*OUTPUT_CHANNELS+out_ch] = 0;
                    for (integer y = 0; y < FILTER; y++) begin
                        for (integer dx = 0; dx < FILTER; dx++) begin
                            for (integer ic = 0; ic < INPUT_CHANNELS; ic++) begin
                                activation = a[((y*STRIP + x+dx)*INPUT_CHANNELS + ic)*8 +: 8];
                                weight = b[(((y*FILTER + dx)*INPUT_CHANNELS + ic)
                                           *OUTPUT_CHANNELS + out_ch)*8 +: 8];
                                expected[x*OUTPUT_CHANNELS+out_ch] += activation * weight;
                            end
                        end
                    end
                end
            end

            prior = c;
            start = 1;
            @(posedge clk);
            #1;
            if (!busy || done || c !== prior) $fatal(1, "Acceptance handshake failed");
            @(negedge clk);
            start = 0;
            a = 'x;
            b = 'x;
            cycles = 0;
            while (!done && cycles < CYCLES + 4) begin
                @(posedge clk);
                #1;
                cycles++;
                if (!done && (!busy || c !== prior)) $fatal(1, "Published before done");
            end
            if (!done || busy || cycles != CYCLES)
                $fatal(1, "Flow %0d, expected %0d cycles, observed %0d", FLOW, CYCLES, cycles);
            for (integer i = 0; i < OUTPUTS; i++) begin
                if (c[i*32 +: 32] !== expected[i])
                    $fatal(1, "Flow %0d, filter %0d, case %0d, output %0d, got %0d expected %0d",
                           FLOW, FILTER, pattern, i, $signed(c[i*32 +: 32]), expected[i]);
            end
            $display("FLOW_CASE,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",
                     FLOW, LANES, OUTPUT_CHANNELS, INPUT_CHANNELS, FILTER, pattern, cycles, OUTPUTS);
            @(posedge clk);
            #1;
            if (busy || done) $fatal(1, "Done pulse persisted");
        end
    endtask

    initial begin
        repeat (2) @(negedge clk);
        reset = 0;
        for (integer pattern = 0; pattern < 6; pattern++) exercise(pattern);
        passed = 1;
    end
endmodule

module tb_conv_dataflows;
    wire [11:0] complete;
    wire [2:0] edge_complete;

    for (genvar flow = 0; flow < 3; flow++) begin : modes
        for (genvar shape = 0; shape < 2; shape++) begin : shapes
            for (genvar kernel = 0; kernel < 2; kernel++) begin : kernels
                localparam integer LANES = shape == 0 ? 4 : 8;
                localparam integer FILTER = kernel == 0 ? 1 : 3;
                dataflow_strip_case #(.FLOW(flow), .LANES(LANES), .FILTER(FILTER))
                    main (.passed(complete[flow*4 + shape*2 + kernel]));
            end
        end
        dataflow_strip_case #(.FLOW(flow), .LANES(4), .OUTPUT_CHANNELS(3), .INPUT_CHANNELS(5))
            edge_case (.passed(edge_complete[flow]));
    end

    initial begin
        wait ((&complete) && (&edge_complete));
        $display("FLOW_SWEEP_PASS");
        $finish;
    end
endmodule
