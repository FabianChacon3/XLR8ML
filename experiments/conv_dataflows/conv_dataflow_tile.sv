// Three fixed-convolution dataflows with a common strip interface and MAC geometry.
// FLOW=0: output-stationary; FLOW=1: weight-stationary; FLOW=2: row-stationary (1-D row pairs).
module conv_dataflow_tile #(
    parameter integer FLOW = 0,
    parameter integer LANES = 8,
    parameter integer OUTPUT_CHANNELS = 4,
    parameter integer INPUT_CHANNELS = 8,
    parameter integer FILTER = 3,
    parameter integer WINDOW_FEEDER = 0,
    parameter integer STRIDE = 1
) (
    input  wire clk,
    input  wire reset,
    input  wire start,
    input  wire [(WINDOW_FEEDER ? LANES*FILTER*FILTER : FILTER*((LANES-1)*STRIDE+FILTER))*INPUT_CHANNELS*8-1:0] activations,
    input  wire expanded_windows,
    input  wire [FILTER*FILTER*INPUT_CHANNELS*OUTPUT_CHANNELS*8-1:0] weights,
    output reg busy,
    output reg done,
    output wire [LANES*OUTPUT_CHANNELS*32-1:0] results
);
    localparam integer STRIP = (LANES-1)*STRIDE + FILTER;
    localparam integer GROUPS = (INPUT_CHANNELS + LANES - 1) / LANES;
    localparam integer REDUCTION_LANES = 2 ** $clog2(LANES);
    localparam integer FILTER_BITS = FILTER > 1 ? $clog2(FILTER) : 1;
    localparam integer INPUT_BITS = INPUT_CHANNELS > 1 ? $clog2(INPUT_CHANNELS) : 1;
    localparam integer PIXEL_BITS = LANES > 1 ? $clog2(LANES) : 1;
    localparam integer GROUP_BITS = GROUPS > 1 ? $clog2(GROUPS) : 1;
    localparam integer STRIP_BITS = STRIP > 1 ? $clog2(STRIP) : 1;

    reg [$bits(activations)-1:0] activation_tile;
    reg [$bits(weights)-1:0] weight_tile;
    reg expanded_tile;
    wire accept = start && !busy && !reset;

    always @(posedge clk) begin
        if (accept) begin
            activation_tile <= activations;
            weight_tile <= weights;
            expanded_tile <= expanded_windows;
        end
    end

    function automatic signed [7:0] input_sample(input [$bits(activations)-1:0] data, input integer row, x, channel);
        input_sample = data[((row*STRIP + x)*INPUT_CHANNELS + channel)*8 +: 8];
    endfunction

    function automatic signed [7:0] filter_sample(input [$bits(weights)-1:0] data, input integer row, col, channel, output_ch);
        filter_sample = data[(((row*FILTER + col)*INPUT_CHANNELS + channel)
                                    *OUTPUT_CHANNELS + output_ch)*8 +: 8];
    endfunction

    generate
        if (FLOW == 0) begin : output_stationary
            reg [FILTER_BITS-1:0] row, col;
            reg [INPUT_BITS-1:0] channel;
            reg publish, complete;
            wire signed [7:0] shared_activation [0:LANES-1];
            wire signed [7:0] shared_weight [0:OUTPUT_CHANNELS-1];
            wire signed [7:0] mac_activation [0:LANES-1];
            wire signed [7:0] mac_weight [0:OUTPUT_CHANNELS-1];

            for (genvar pixel = 0; pixel < LANES; pixel++) begin : activation_stream
                if (WINDOW_FEEDER) begin : compare_layouts
                    wire [7:0] window_sample = activation_tile[
                        (((pixel*FILTER + int'(row))*FILTER + int'(col))*INPUT_CHANNELS + int'(channel))*8 +: 8];
                    assign shared_activation[pixel] = expanded_tile ? window_sample :
                        input_sample(activation_tile, int'(row), pixel*STRIDE+int'(col), int'(channel));
                    // Preload tap zero on acceptance. The counters then select the
                    // next tap while the registered current tap enters the DSP.
                    reg signed [7:0] operand;
                    always @(posedge clk) begin
                        if (accept)
                            operand <= expanded_windows ?
                                activations[(pixel*FILTER*FILTER*INPUT_CHANNELS)*8 +: 8] :
                                input_sample(activations, 0, pixel*STRIDE, 0);
                        else if (busy)
                            operand <= shared_activation[pixel];
                    end
                    assign mac_activation[pixel] = operand;
                end else begin : compact_only
                    assign shared_activation[pixel] = input_sample(activation_tile, int'(row), pixel*STRIDE+int'(col), int'(channel));
                    assign mac_activation[pixel] = shared_activation[pixel];
                end
            end
            for (genvar out_ch = 0; out_ch < OUTPUT_CHANNELS; out_ch++) begin : weight_stream
                assign shared_weight[out_ch] = filter_sample(weight_tile, int'(row), int'(col), int'(channel), out_ch);
                if (WINDOW_FEEDER) begin : registered_operand
                    reg signed [7:0] operand;
                    always @(posedge clk) begin
                        if (accept) operand <= filter_sample(weights, 0, 0, 0, out_ch);
                        else if (busy) operand <= shared_weight[out_ch];
                    end
                    assign mac_weight[out_ch] = operand;
                end else begin : direct_operand
                    assign mac_weight[out_ch] = shared_weight[out_ch];
                end
            end

            for (genvar pixel = 0; pixel < LANES; pixel++) begin : output_pixel
                for (genvar out_ch = 0; out_ch < OUTPUT_CHANNELS; out_ch++) begin : output_channel
                    reg signed [31:0] sum, result;
                    (* use_dsp = "yes" *) wire signed [15:0] product =
                        mac_activation[pixel] * mac_weight[out_ch];
                    always @(posedge clk) begin
                        if (reset) begin
                            sum <= 0;
                            result <= 0;
                        end else if (accept) begin
                            sum <= 0;
                        end else if (busy) begin
                            // The window feeder preloads its first tap. Publish
                            // accumulates its registered last tap; complete then
                            // preserves the original 28-cycle VWW latency.
                            if (WINDOW_FEEDER && complete) result <= sum;
                            else if (publish) begin
                                if (WINDOW_FEEDER) sum <= sum + {{16{product[15]}}, product};
                                else result <= sum;
                            end else sum <= sum + {{16{product[15]}}, product};
                        end
                    end
                    assign results[(pixel*OUTPUT_CHANNELS+out_ch)*32 +: 32] = result;
                end
            end

            always @(posedge clk) begin
                if (reset) begin
                    busy <= 0;
                    done <= 0;
                    publish <= 0;
                    complete <= 0;
                    row <= 0;
                    col <= 0;
                    channel <= 0;
                end else begin
                    done <= 0;
                    if (accept) begin
                        busy <= 1;
                        publish <= 0;
                        complete <= 0;
                        row <= 0;
                        col <= 0;
                        if (WINDOW_FEEDER && INPUT_CHANNELS > 1) channel <= 1;
                        else channel <= 0;
                    end else if (busy && ((WINDOW_FEEDER && complete) || (!WINDOW_FEEDER && publish))) begin
                        busy <= 0;
                        done <= 1;
                    end else if (busy && publish) begin
                        if (WINDOW_FEEDER) begin
                            publish <= 0;
                            complete <= 1;
                        end
                    end else if (busy) begin
                        if (channel != INPUT_CHANNELS-1) begin
                            channel <= channel + 1'b1;
                        end else begin
                            channel <= 0;
                            if (col != FILTER-1) col <= col + 1'b1;
                            else begin
                                col <= 0;
                                if (row != FILTER-1) row <= row + 1'b1;
                                else publish <= 1;
                            end
                        end
                    end
                end
            end
        end else begin : channel_parallel
            localparam bit KEEP_ROWS = FLOW == 2;
            localparam integer ACTIVATION_LOADS = KEEP_ROWS ? STRIP : 1;
            localparam [1:0] LOAD = 0, RUN = 1, PUBLISH = 2;
            reg [1:0] state;
            reg [FILTER_BITS-1:0] row, col;
            reg [GROUP_BITS-1:0] channel_group;
            reg [STRIP_BITS-1:0] load_x;
            reg [PIXEL_BITS-1:0] pixel;
            wire signed [7:0] operands [0:LANES-1];
            wire signed [31:0] row_sum [0:OUTPUT_CHANNELS-1];

            for (genvar lane = 0; lane < LANES; lane++) begin : activation_lanes
                wire [31:0] channel = int'(channel_group)*LANES + lane;
                if (KEEP_ROWS) begin : retain
                    // One column per preload cycle, broadcast to all output channels.
                    reg signed [7:0] held [0:STRIP-1];
                    always @(posedge clk) begin
                        if (!reset && busy && state == LOAD)
                            held[load_x] <= channel < INPUT_CHANNELS ?
                                            input_sample(activation_tile, int'(row), int'(load_x), int'(channel)) : 8'sd0;
                    end
                    assign operands[lane] = held[int'(pixel) + int'(col)];
                end else begin : stream
                    assign operands[lane] = channel < INPUT_CHANNELS ?
                        input_sample(activation_tile, int'(row), int'(pixel) + int'(col), int'(channel)) : 8'sd0;
                end
            end

            for (genvar out_ch = 0; out_ch < OUTPUT_CHANNELS; out_ch++) begin : output_channel
                wire signed [31:0] tree [1:2*REDUCTION_LANES-1];
                reg signed [31:0] sums [0:LANES-1];
                reg signed [31:0] result [0:LANES-1];
                for (genvar i = 1; i < REDUCTION_LANES; i++) begin : reduce
                    assign tree[i] = tree[2*i] + tree[2*i+1];
                end
                for (genvar lane = 0; lane < REDUCTION_LANES; lane++) begin : products
                    if (lane < LANES) begin : populated
                        wire [31:0] channel = int'(channel_group)*LANES + lane;
                        wire signed [7:0] w;
                        if (KEEP_ROWS) begin : retain
                            reg signed [7:0] held [0:FILTER-1];
                            always @(posedge clk) begin
                                if (!reset && busy && state == LOAD && load_x < FILTER)
                                    held[load_x] <= channel < INPUT_CHANNELS ?
                                        filter_sample(weight_tile, int'(row), int'(load_x), int'(channel), out_ch) : 8'sd0;
                            end
                            assign w = held[col];
                        end else begin : retain_one
                            reg signed [7:0] held;
                            always @(posedge clk) begin
                                if (!reset && busy && state == LOAD)
                                    held <= channel < INPUT_CHANNELS ?
                                        filter_sample(weight_tile, int'(row), int'(col), int'(channel), out_ch) : 8'sd0;
                            end
                            assign w = held;
                        end

                        (* use_dsp = "yes" *) wire signed [15:0] product = operands[lane] * w;
                        assign tree[REDUCTION_LANES+lane] = {{16{product[15]}}, product};
                    end else begin : padding
                        assign tree[REDUCTION_LANES+lane] = 32'sd0;
                    end
                end

                assign row_sum[out_ch] = tree[1];
                always @(posedge clk) begin
                    if (reset || accept) begin
                        for (integer x = 0; x < LANES; x++) sums[x] <= 0;
                    end else if (busy && state == RUN) begin
                        sums[pixel] <= sums[pixel] + row_sum[out_ch];
                    end
                    if (reset) begin
                        for (integer x = 0; x < LANES; x++) result[x] <= 0;
                    end else if (busy && state == PUBLISH) begin
                        for (integer x = 0; x < LANES; x++) result[x] <= sums[x];
                    end
                end

                for (genvar x = 0; x < LANES; x++) begin : output_pixel
                    assign results[(x*OUTPUT_CHANNELS+out_ch)*32 +: 32] = result[x];
                end
            end

            always @(posedge clk) begin
                if (reset) begin
                    busy <= 0;
                    done <= 0;
                    state <= LOAD;
                    row <= 0;
                    col <= 0;
                    channel_group <= 0;
                    load_x <= 0;
                    pixel <= 0;
                end else begin
                    done <= 0;
                    if (accept) begin
                        busy <= 1;
                        state <= LOAD;
                        row <= 0;
                        col <= 0;
                        channel_group <= 0;
                        load_x <= 0;
                        pixel <= 0;
                    end else if (busy) begin
                        case (state)
                            LOAD: begin
                                if (load_x != ACTIVATION_LOADS-1) load_x <= load_x + 1'b1;
                                else begin
                                    load_x <= 0;
                                    state <= RUN;
                                end
                            end
                            RUN: begin
                                if (pixel != LANES-1) pixel <= pixel + 1'b1;
                                else begin
                                    pixel <= 0;
                                    state <= LOAD;
                                    if (col != FILTER-1) begin
                                        col <= col + 1'b1;
                                        if (KEEP_ROWS) state <= RUN;
                                    end else begin
                                        col <= 0;
                                        if (row != FILTER-1) row <= row + 1'b1;
                                        else begin
                                            row <= 0;
                                            if (channel_group != GROUPS-1) channel_group <= channel_group + 1'b1;
                                            else state <= PUBLISH;
                                        end
                                    end
                                end
                            end
                            PUBLISH: begin
                                busy <= 0;
                                done <= 1;
                            end
                            default: state <= LOAD;
                        endcase
                    end
                end
            end
        end
    endgenerate
endmodule
