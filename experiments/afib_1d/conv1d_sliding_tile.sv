// 1D output-stationary convolution strip engine (16 time lanes x 2 output channels).
// Uses compact BRAM storage for input sliding ring (64 time steps) and layer weights (<= 4 KiB),
// resident INT32 accumulation across input channels/passes, and zero-LUT-mux shift window feeding.
module conv1d_sliding_tile #(
    parameter integer LANES = 16,
    parameter integer OUT_CH = 2,
    parameter integer RING_WORDS = 256,
    parameter integer WEIGHT_WORDS = 1024,
    parameter integer PIPE_DSP = 0
) (
    input  wire        clk,
    input  wire        reset,
    // Configuration write (active only when !busy)
    input  wire        cfg_write,
    input  wire [2:0]  cfg_cin_log2,    // 0..4 -> C_in = 1,2,4,8,16
    input  wire [2:0]  cfg_cout_log2,   // 1..4 -> C_out = 2,4,8,16
    input  wire        cfg_stride2,     // 0 -> stride 1, 1 -> stride 2
    input  wire [3:0]  cfg_kernel_m1,   // 0..15 -> K = 1..16
    input  wire [11:0] cfg_len_in,      // 1..4095
    // Sequential 32-bit activation push (wraps at 16 << cin_log2 words = 64 time steps)
    input  wire        act_push,
    input  wire [31:0] act_wdata,
    // Weight BRAM write port (active only when !busy)
    input  wire        w_we,
    input  wire [9:0]  w_waddr,
    input  wire [31:0] w_wdata,
    // Tile launch
    input  wire        start,
    input  wire        acc_clear,
    input  wire [2:0]  out_group,       // pair of output channels (0..7)
    input  wire [11:0] out_pos,         // starting output time index
    output reg         busy,
    output reg         done,
    output wire [LANES*OUT_CH*32-1:0] results
);
    localparam integer MAX_WIN   = (LANES - 1) * 2 + 16; // 30 (8L), 46 (16L), 78 (32L)
    localparam integer RING_AW   = (RING_WORDS >= 512) ? 9 : 8;
    localparam integer SLOT_BITS = RING_AW - 2;          // 6 (64 steps) or 7 (128 steps)
    localparam [6:0]   S1_M1     = LANES - 1;
    localparam [6:0]   S2_M1     = 2 * (LANES - 1);

    // Synchronous single-port BRAMs (written when !busy, read when busy)
    (* ram_style = "block" *) reg [31:0] act_ram [0:RING_WORDS-1];
    (* ram_style = "block" *) reg [31:0] weight_ram [0:WEIGHT_WORDS-1];
    reg [31:0] act_ram_q, weight_ram_q;

    // Latched layer configuration
    reg [2:0]           cin_log2_r, cout_log2_r;
    reg                 stride2_r;
    reg [3:0]           kernel_m1_r;
    reg [11:0]          len_in_r;
    reg [RING_AW-1:0]   act_wr_ptr;

    // Latched tile configuration
    reg [2:0]  og_r;
    reg [11:0] out_pos_r;

    localparam [2:0] IDLE = 3'd0, PRELOAD = 3'd1, RUN = 3'd2, DRAIN = 3'd3, PUBLISH = 3'd4;
    reg [2:0]  state;
    reg [3:0]  ic;
    reg [6:0]  k_idx;
    reg [3:0]  tap;
    reg        prev_oob;
    reg [1:0]  prev_bsel;
    reg [1:0]  w_bsel_r;
    reg        pipe_v1, pipe_v2;
    reg [1:0]  drain_cnt;

    // Shift window + registered weight lanes driving DSPs
    reg signed [7:0]  win [0:MAX_WIN-1];
    (* max_fanout = 8 *) reg signed [7:0]  w_reg [0:OUT_CH-1];
    reg signed [31:0] sum [0:LANES-1][0:OUT_CH-1];
    reg signed [31:0] result [0:LANES-1][0:OUT_CH-1];

    wire [4:0] cin_m1_w = (5'd1 << cin_log2_r) - 5'd1;
    wire [3:0] cin_m1   = cin_m1_w[3:0];
    wire [6:0] preload_len = (stride2_r ? S2_M1 : S1_M1) + {3'b0, kernel_m1_r} + 7'd1;
    wire [RING_AW:0] ring_mask_ext = ({{(RING_AW+1-SLOT_BITS){1'b0}}, {1'b1, {(SLOT_BITS-2){1'b0}}}} << cin_log2_r) - {{RING_AW{1'b0}}, 1'b1};
    wire [RING_AW-1:0] ring_word_mask = ring_mask_ext[RING_AW-1:0];

    // Address generation for current PRELOAD sample index k_idx
    wire signed [15:0] pad_left = $signed({13'b0, kernel_m1_r[3:1]});
    wire signed [15:0] base_in  = $signed({3'b0, stride2_r ? {out_pos_r, 1'b0} : {1'b0, out_pos_r}}) - pad_left;
    wire signed [16:0] t_signed = $signed({base_in[15], base_in}) + $signed({10'b0, k_idx});
    wire cur_oob = (t_signed < 17'sd0) || (t_signed >= $signed({5'b0, len_in_r}));
    wire [SLOT_BITS-1:0] slot = t_signed[SLOT_BITS-1:0];
    wire [RING_AW+1:0] act_byte_addr = ({{(RING_AW+2-SLOT_BITS){1'b0}}, slot} << cin_log2_r) | {{(RING_AW-2){1'b0}}, ic};
    wire [RING_AW-1:0] act_raddr = act_byte_addr[RING_AW+1:2];

    // Address generation for weight BRAM prefetch
    wire [3:0] next_tap = (state == PRELOAD) ? ((k_idx == preload_len) ? 4'd1 : 4'd0) : (tap + 4'd2);
    wire [7:0] tap_ic = ({4'b0, next_tap} << cin_log2_r) | {4'b0, ic};
    wire [11:0] w_byte_addr = (OUT_CH == 2)
        ? (({4'b0, tap_ic} << cout_log2_r) | {8'b0, og_r, 1'b0})
        : (({4'b0, tap_ic} << cout_log2_r) | {9'b0, og_r});
    wire [9:0] w_raddr = w_byte_addr[11:2];

    wire [RING_AW-1:0] act_waddr = act_wr_ptr;
    wire               act_we = act_push && !busy && !reset;
    wire               weight_we = w_we && !busy && !reset;
    wire [RING_AW-1:0] act_addr_mux = busy ? act_raddr : act_waddr;
    wire [9:0]         w_addr_mux = busy ? w_raddr : w_waddr;

    always @(posedge clk) begin
        if (act_we)
            act_ram[act_addr_mux] <= act_wdata;
        act_ram_q <= act_ram[act_addr_mux];

        if (weight_we)
            weight_ram[w_addr_mux] <= w_wdata;
        weight_ram_q <= weight_ram[w_addr_mux];
    end

    reg signed [7:0] preload_byte;
    always @* begin
        if (prev_oob) begin
            preload_byte = 8'sd0;
        end else begin
            case (prev_bsel)
                2'd0: preload_byte = act_ram_q[7:0];
                2'd1: preload_byte = act_ram_q[15:8];
                2'd2: preload_byte = act_ram_q[23:16];
                2'd3: preload_byte = act_ram_q[31:24];
            endcase
        end
    end

    // LANES x OUT_CH DSP48E1 MAC array (PIPE_DSP=1 adds AREG/BREG + MREG)
    for (genvar p = 0; p < LANES; p++) begin : g_lane
        wire signed [7:0] lane_act = stride2_r ? win[2*p] : win[p];
        for (genvar oc = 0; oc < OUT_CH; oc++) begin : g_oc
            if (PIPE_DSP != 0) begin : g_pipe
                (* use_dsp = "yes" *) reg signed [7:0]  lane_act_r;
                (* use_dsp = "yes" *) reg signed [7:0]  w_pipe_r;
                (* use_dsp = "yes" *) reg signed [15:0] prod_r;
                always @(posedge clk) begin
                    lane_act_r <= lane_act;
                    w_pipe_r   <= w_reg[oc];
                    prod_r     <= lane_act_r * w_pipe_r;
                end
                always @(posedge clk) begin
                    if (reset) begin
                        sum[p][oc] <= 32'sd0;
                        result[p][oc] <= 32'sd0;
                    end else if (start && !busy && acc_clear) begin
                        sum[p][oc] <= 32'sd0;
                    end else if (pipe_v2) begin
                        sum[p][oc] <= sum[p][oc] + $signed({{16{prod_r[15]}}, prod_r});
                    end else if (state == PUBLISH) begin
                        result[p][oc] <= sum[p][oc];
                    end
                end
            end else begin : g_comb
                (* use_dsp = "yes" *) wire signed [15:0] product = lane_act * w_reg[oc];
                always @(posedge clk) begin
                    if (reset) begin
                        sum[p][oc] <= 32'sd0;
                        result[p][oc] <= 32'sd0;
                    end else if (start && !busy && acc_clear) begin
                        sum[p][oc] <= 32'sd0;
                    end else if (state == RUN) begin
                        sum[p][oc] <= sum[p][oc] + $signed({{16{product[15]}}, product});
                    end else if (state == PUBLISH) begin
                        result[p][oc] <= sum[p][oc];
                    end
                end
            end
            assign results[(p*OUT_CH + oc)*32 +: 32] = result[p][oc];
        end
    end

    integer wi, oc_i;
    always @(posedge clk) begin
        if (reset) begin
            busy <= 1'b0;
            done <= 1'b0;
            state <= IDLE;
            cin_log2_r <= 3'd0;
            cout_log2_r <= 3'd1;
            stride2_r <= 1'b0;
            kernel_m1_r <= 4'd15;
            len_in_r <= 12'd1;
            act_wr_ptr <= {RING_AW{1'b0}};
            og_r <= 3'd0;
            out_pos_r <= 12'd0;
            ic <= 4'd0;
            k_idx <= 7'd0;
            tap <= 4'd0;
            prev_oob <= 1'b1;
            prev_bsel <= 2'd0;
            w_bsel_r <= 2'd0;
            pipe_v1 <= 1'b0;
            pipe_v2 <= 1'b0;
            drain_cnt <= 2'd0;
            for (oc_i = 0; oc_i < OUT_CH; oc_i = oc_i + 1)
                w_reg[oc_i] <= 8'sd0;
        end else begin
            done <= 1'b0;
            pipe_v1 <= (state == RUN);
            pipe_v2 <= pipe_v1;

            if (!busy && cfg_write) begin
                cin_log2_r  <= cfg_cin_log2;
                cout_log2_r <= cfg_cout_log2;
                stride2_r   <= cfg_stride2;
                kernel_m1_r <= cfg_kernel_m1;
                len_in_r    <= cfg_len_in;
                act_wr_ptr  <= {RING_AW{1'b0}};
            end else if (!busy && act_push) begin
                act_wr_ptr <= (act_wr_ptr + {{(RING_AW-1){1'b0}}, 1'b1}) & ring_word_mask;
            end

            case (state)
                IDLE: begin
                    if (start) begin
                        busy <= 1'b1;
                        og_r <= out_group;
                        out_pos_r <= out_pos;
                        ic <= 4'd0;
                        k_idx <= 7'd0;
                        state <= PRELOAD;
                    end
                end
                PRELOAD: begin
                    prev_oob <= cur_oob;
                    prev_bsel <= act_byte_addr[1:0];
                    if (k_idx != 7'd0)
                        win[k_idx - 7'd1] <= preload_byte;
                    w_bsel_r <= w_byte_addr[1:0];
                    if (k_idx == preload_len) begin
                        for (oc_i = 0; oc_i < OUT_CH; oc_i = oc_i + 1) begin
                            case ((OUT_CH == 2) ? {w_bsel_r[1], oc_i[0]} : w_bsel_r)
                                2'd0: w_reg[oc_i] <= weight_ram_q[7:0];
                                2'd1: w_reg[oc_i] <= weight_ram_q[15:8];
                                2'd2: w_reg[oc_i] <= weight_ram_q[23:16];
                                2'd3: w_reg[oc_i] <= weight_ram_q[31:24];
                            endcase
                        end
                        tap <= 4'd0;
                        state <= RUN;
                    end else begin
                        k_idx <= k_idx + 7'd1;
                    end
                end
                RUN: begin
                    for (wi = 0; wi < MAX_WIN - 1; wi = wi + 1)
                        win[wi] <= win[wi + 1];
                    w_bsel_r <= w_byte_addr[1:0];
                    for (oc_i = 0; oc_i < OUT_CH; oc_i = oc_i + 1) begin
                        case ((OUT_CH == 2) ? {w_bsel_r[1], oc_i[0]} : w_bsel_r)
                            2'd0: w_reg[oc_i] <= weight_ram_q[7:0];
                            2'd1: w_reg[oc_i] <= weight_ram_q[15:8];
                            2'd2: w_reg[oc_i] <= weight_ram_q[23:16];
                            2'd3: w_reg[oc_i] <= weight_ram_q[31:24];
                        endcase
                    end
                    if (tap == kernel_m1_r) begin
                        if (ic == cin_m1) begin
                            if (PIPE_DSP != 0) begin
                                drain_cnt <= 2'd1;
                                state <= DRAIN;
                            end else begin
                                state <= PUBLISH;
                            end
                        end else begin
                            ic <= ic + 4'd1;
                            k_idx <= 7'd0;
                            state <= PRELOAD;
                        end
                    end else begin
                        tap <= tap + 4'd1;
                    end
                end
                DRAIN: begin
                    if (drain_cnt == 2'd0)
                        state <= PUBLISH;
                    else
                        drain_cnt <= drain_cnt - 2'd1;
                end
                PUBLISH: begin
                    busy <= 1'b0;
                    done <= 1'b1;
                    state <= IDLE;
                end
                default: state <= IDLE;
            endcase
        end
    end
endmodule
