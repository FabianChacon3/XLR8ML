// High-utilization 1D output-stationary convolution strip engine (LANES x OUT_CH).
// v2: Adds word-parallel 4-IC PRELOAD_FAST for C_in >= 4 (4 channels/cyc, zero SHIFT_ALIGN,
//     quad shift-window banks win0..win3, zero-stall ic_sub 0->1->2->3 transition inside RUN).
// Preserves C_in=1 (4 samples/cyc), C_in=2 (2 steps x 2 ch/cyc), and K==1 byte-by-byte fallback.
module conv1d_sliding_tile #(
    parameter integer LANES = 32,
    parameter integer OUT_CH = 2,
    parameter integer RING_WORDS = 256,
    parameter integer WEIGHT_WORDS = 1024,
    parameter integer PIPE_DSP = 0,
    parameter integer ADAPTIVE = 1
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
    // Sequential 32-bit activation push (wraps at ring_word_mask)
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
    localparam integer MAX_WIN_P = MAX_WIN + 6;          // alignment headroom (84 for 32L)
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

    localparam [2:0] IDLE         = 3'd0,
                     PRELOAD      = 3'd1,
                     RUN          = 3'd2,
                     DRAIN        = 3'd3,
                     PUBLISH      = 3'd4,
                     PRELOAD_FAST = 3'd5,
                     SHIFT_ALIGN  = 3'd6;
    reg [2:0]  state;
    reg [3:0]  ic;
    reg [6:0]  k_idx;
    reg [6:0]  w_idx;
    reg [1:0]  align_rem;
    reg [3:0]  tap;
    reg        prev_oob;
    reg [3:0]  prev_oob_vec;
    reg [1:0]  prev_bsel;
    reg [1:0]  w_bsel_r;
    reg        pipe_v1, pipe_v2;
    reg [1:0]  drain_cnt;

    // Quad shift-window banks + registered weight lanes driving DSPs
    reg signed [7:0]  win0 [0:MAX_WIN_P-1];
    reg signed [7:0]  win1 [0:MAX_WIN_P-1];
    reg signed [7:0]  win2 [0:MAX_WIN_P-1];
    reg signed [7:0]  win3 [0:MAX_WIN_P-1];
    (* max_fanout = 8 *) reg signed [7:0]  w_reg [0:WEIGHT_CHANNELS-1];
    reg signed [31:0] sum [0:LANES-1][0:OUT_CH-1];
    reg signed [31:0] result [0:LANES-1][0:OUT_CH-1];

    wire wide_mode = (ADAPTIVE != 0) && (cout_log2_r >= 2);
    wire [6:0] effective_lanes = wide_mode ? 7'd16 : LANES;
    wire [2:0] effective_out_ch = wide_mode ? 3'd4 : OUT_CH;
    localparam integer WEIGHT_CHANNELS = (ADAPTIVE != 0) ? 4 : OUT_CH;
    wire [6:0] spatial_span = wide_mode ? (stride2_r ? 7'd30 : 7'd15) :
                                                       (stride2_r ? S2_M1 : S1_M1);
    wire fast_c1   = (cin_log2_r == 3'd0);
    wire fast_c2   = (cin_log2_r == 3'd1) && (kernel_m1_r != 4'd0);
    wire fast_c4p  = (cin_log2_r >= 3'd2) && (kernel_m1_r != 4'd0);
    wire fast_mode = fast_c1 || fast_c2 || fast_c4p;

    wire [4:0] cin_m1_w = (5'd1 << cin_log2_r) - 5'd1;
    wire [3:0] cin_m1   = cin_m1_w[3:0];
    wire [6:0] preload_len = spatial_span + {3'b0, kernel_m1_r} + 7'd1;
    wire [RING_AW:0] ring_mask_ext = ({{(RING_AW+1-SLOT_BITS){1'b0}}, {1'b1, {(SLOT_BITS-2){1'b0}}}} << cin_log2_r) - {{RING_AW{1'b0}}, 1'b1};
    wire [RING_AW-1:0] ring_word_mask = ring_mask_ext[RING_AW-1:0];

    // Base input position (signed, negative when left-padded)
    wire signed [15:0] pad_left = $signed({13'b0, kernel_m1_r[3:1]});
    wire signed [15:0] base_in  = $signed({3'b0, stride2_r ? {out_pos_r, 1'b0} : {1'b0, out_pos_r}}) - pad_left;

    // Fallback byte-by-byte AND fast_c4p 4-ch-word address generation
    wire signed [16:0] t_signed = $signed({base_in[15], base_in}) + $signed({10'b0, k_idx});
    wire cur_oob = (t_signed < 17'sd0) || (t_signed >= $signed({5'b0, len_in_r}));
    wire [SLOT_BITS-1:0] slot = t_signed[SLOT_BITS-1:0];
    wire [RING_AW+1:0] act_byte_addr = ({{(RING_AW+2-SLOT_BITS){1'b0}}, slot} << cin_log2_r) | {{(RING_AW-2){1'b0}}, ic};
    wire [RING_AW-1:0] act_raddr_byte = act_byte_addr[RING_AW+1:2];

    // Word-parallel aligned address generation for C_in=1 and C_in=2
    wire signed [15:0] base_aligned_2 = {base_in[15:1], 1'b0};
    wire [1:0]         align_init_2   = {1'b0, base_in[0]};
    wire [7:0]         num_words_2_e  = ({1'b0, preload_len} + {7'b0, base_in[0]} + 8'd1) >> 1;
    wire signed [16:0] t_base_2       = $signed({base_aligned_2[15], base_aligned_2}) + $signed({9'b0, w_idx, 1'b0});
    wire [RING_AW-1:0] act_raddr_f2   = {{(RING_AW-(SLOT_BITS-1)){1'b0}}, t_base_2[SLOT_BITS-1:1]};

    wire signed [15:0] base_aligned_1 = {base_in[15:2], 2'b00};
    wire [1:0]         align_init_1   = base_in[1:0];
    wire [7:0]         num_words_1_e  = ({1'b0, preload_len} + {6'b0, base_in[1:0]} + 8'd3) >> 2;
    wire signed [16:0] t_base_1       = $signed({base_aligned_1[15], base_aligned_1}) + $signed({8'b0, w_idx, 2'b00});
    wire [RING_AW-1:0] act_raddr_f1   = {{(RING_AW-(SLOT_BITS-2)){1'b0}}, t_base_1[SLOT_BITS-1:2]};

    wire [6:0]         fast_words     = fast_c1 ? num_words_1_e[6:0] : num_words_2_e[6:0];
    wire [1:0]         align_init     = fast_c1 ? align_init_1 : (fast_c2 ? align_init_2 : 2'd0);
    wire signed [15:0] start_base_in = $signed({3'b0, stride2_r ? {out_pos, 1'b0} : {1'b0, out_pos}}) - pad_left;
    wire [1:0] start_align = fast_c1 ? start_base_in[1:0] :
                             (fast_c2 ? {1'b0, start_base_in[0]} : 2'd0);
    wire signed [16:0] len_in_s       = $signed({5'b0, len_in_r});
    wire [RING_AW-1:0] act_raddr      = (state == PRELOAD_FAST && !fast_c4p)
                                        ? (fast_c1 ? act_raddr_f1 : act_raddr_f2)
                                        : act_raddr_byte;

    // Weight BRAM prefetch (aligned with 1-cycle BRAM read + w_bsel_r)
    reg [3:0] prefetch_tap;
    reg [3:0] prefetch_ic;
    always @* begin
        prefetch_tap = tap + 4'd2;
        prefetch_ic  = ic;
        case (state)
            PRELOAD: begin
                prefetch_tap = (k_idx == preload_len) ? 4'd1 : 4'd0;
                prefetch_ic  = ic;
            end
            PRELOAD_FAST: begin
                if (fast_c4p) begin
                    prefetch_tap = (k_idx == preload_len) ? 4'd1 : 4'd0;
                    prefetch_ic  = ic;
                end else begin
                    prefetch_tap = ((w_idx == fast_words) && (align_rem == 2'd0)) ? 4'd1 : 4'd0;
                    prefetch_ic  = 4'd0;
                end
            end
            SHIFT_ALIGN: begin
                prefetch_tap = (align_rem == 2'd1) ? 4'd1 : 4'd0;
                prefetch_ic  = 4'd0;
            end
            RUN: begin
                if ((fast_c2 && (ic == 4'd0)) || (fast_c4p && (ic[1:0] != 2'b11))) begin
                    if (tap == (kernel_m1_r - 4'd1)) begin
                        prefetch_tap = 4'd0;
                        prefetch_ic  = ic + 4'd1;
                    end else if (tap == kernel_m1_r) begin
                        prefetch_tap = 4'd1;
                        prefetch_ic  = ic + 4'd1;
                    end else begin
                        prefetch_tap = tap + 4'd2;
                        prefetch_ic  = ic;
                    end
                end else begin
                    prefetch_tap = tap + 4'd2;
                    prefetch_ic  = ic;
                end
            end
            default: begin
                prefetch_tap = 4'd0;
                prefetch_ic  = 4'd0;
            end
        endcase
    end

    wire [7:0] tap_ic = ({4'b0, prefetch_tap} << cin_log2_r) | {4'b0, prefetch_ic};
    wire [11:0] w_byte_addr = (!wide_mode && OUT_CH == 2)
        ? (({4'b0, tap_ic} << cout_log2_r) | {8'b0, og_r, 1'b0})
        : (({4'b0, tap_ic} << cout_log2_r) | ({9'b0, og_r} << 2));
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
        wire signed [7:0] lane_act_0 = wide_mode ? (stride2_r ? win0[2*(p/2)] : win0[p/2]) : (stride2_r ? win0[2*p] : win0[p]);
        wire signed [7:0] lane_act_1 = wide_mode ? (stride2_r ? win1[2*(p/2)] : win1[p/2]) : (stride2_r ? win1[2*p] : win1[p]);
        wire signed [7:0] lane_act_2 = wide_mode ? (stride2_r ? win2[2*(p/2)] : win2[p/2]) : (stride2_r ? win2[2*p] : win2[p]);
        wire signed [7:0] lane_act_3 = wide_mode ? (stride2_r ? win3[2*(p/2)] : win3[p/2]) : (stride2_r ? win3[2*p] : win3[p]);
        wire signed [7:0] lane_act = (fast_c2 && ic[0]) ? lane_act_1 :
                                     fast_c4p ? (ic[1:0] == 2'd0 ? lane_act_0 :
                                                 ic[1:0] == 2'd1 ? lane_act_1 :
                                                 ic[1:0] == 2'd2 ? lane_act_2 : lane_act_3) :
                                     lane_act_0;
        for (genvar oc = 0; oc < OUT_CH; oc++) begin : g_oc
            if (PIPE_DSP != 0) begin : g_pipe
                (* use_dsp = "yes" *) reg signed [7:0]  lane_act_r;
                (* use_dsp = "yes" *) reg signed [7:0]  w_pipe_r;
                (* use_dsp = "yes" *) reg signed [15:0] prod_r;
                always @(posedge clk) begin
                    lane_act_r <= lane_act;
                    w_pipe_r   <= w_reg[wide_mode ? ((p%2)*2+oc) : oc];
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
                (* use_dsp = "yes" *) wire signed [15:0] product = lane_act * w_reg[wide_mode ? ((p%2)*2+oc) : oc];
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

    integer wi, oc_i, bi;
    reg [6:0] wr_base;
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
            w_idx <= 7'd0;
            align_rem <= 2'd0;
            tap <= 4'd0;
            prev_oob <= 1'b1;
            prev_oob_vec <= 4'b1111;
            prev_bsel <= 2'd0;
            w_bsel_r <= 2'd0;
            pipe_v1 <= 1'b0;
            pipe_v2 <= 1'b0;
            drain_cnt <= 2'd0;
            for (oc_i = 0; oc_i < WEIGHT_CHANNELS; oc_i = oc_i + 1)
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
                        w_idx <= 7'd0;
                        align_rem <= start_align;
                        if (fast_mode)
                            state <= PRELOAD_FAST;
                        else
                            state <= PRELOAD;
                    end
                end
                PRELOAD_FAST: begin
                    if (fast_c4p) begin
                        prev_oob <= cur_oob;
                        if (k_idx != 7'd0) begin
                            win0[k_idx - 7'd1] <= prev_oob ? 8'sd0 : $signed(act_ram_q[7:0]);
                            win1[k_idx - 7'd1] <= prev_oob ? 8'sd0 : $signed(act_ram_q[15:8]);
                            win2[k_idx - 7'd1] <= prev_oob ? 8'sd0 : $signed(act_ram_q[23:16]);
                            win3[k_idx - 7'd1] <= prev_oob ? 8'sd0 : $signed(act_ram_q[31:24]);
                        end
                        w_bsel_r <= w_byte_addr[1:0];
                        if (k_idx == preload_len) begin
                            for (oc_i = 0; oc_i < WEIGHT_CHANNELS; oc_i = oc_i + 1) begin
                                case (((!wide_mode && OUT_CH == 2) || cout_log2_r == 1) ? {w_bsel_r[1], oc_i[0]} : oc_i[1:0])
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
                    end else begin
                        if (fast_c1) begin
                            prev_oob_vec[0] <= (t_base_1 < 17'sd0) || (t_base_1 >= len_in_s);
                            prev_oob_vec[1] <= ((t_base_1 + 17'sd1) < 17'sd0) || ((t_base_1 + 17'sd1) >= len_in_s);
                            prev_oob_vec[2] <= ((t_base_1 + 17'sd2) < 17'sd0) || ((t_base_1 + 17'sd2) >= len_in_s);
                            prev_oob_vec[3] <= ((t_base_1 + 17'sd3) < 17'sd0) || ((t_base_1 + 17'sd3) >= len_in_s);
                            if (w_idx != 7'd0) begin
                                wr_base = w_idx - 7'd1;
                                for (bi = 0; bi < 4; bi = bi + 1) begin
                                    if (({2'b0, wr_base} * 4 + bi) < MAX_WIN_P) begin
                                        win0[wr_base * 4 + bi] <= prev_oob_vec[bi] ? 8'sd0 : $signed(act_ram_q[bi*8 +: 8]);
                                    end
                                end
                            end
                        end else begin
                            prev_oob_vec[0] <= (t_base_2 < 17'sd0) || (t_base_2 >= len_in_s);
                            prev_oob_vec[1] <= ((t_base_2 + 17'sd1) < 17'sd0) || ((t_base_2 + 17'sd1) >= len_in_s);
                            if (w_idx != 7'd0) begin
                                wr_base = w_idx - 7'd1;
                                if ((wr_base * 2) < MAX_WIN_P) begin
                                    win0[wr_base * 2]     <= prev_oob_vec[0] ? 8'sd0 : $signed(act_ram_q[7:0]);
                                    win1[wr_base * 2]     <= prev_oob_vec[0] ? 8'sd0 : $signed(act_ram_q[15:8]);
                                end
                                if ((wr_base * 2 + 1) < MAX_WIN_P) begin
                                    win0[wr_base * 2 + 1] <= prev_oob_vec[1] ? 8'sd0 : $signed(act_ram_q[23:16]);
                                    win1[wr_base * 2 + 1] <= prev_oob_vec[1] ? 8'sd0 : $signed(act_ram_q[31:24]);
                                end
                            end
                        end
                        w_bsel_r <= w_byte_addr[1:0];
                        if (w_idx == fast_words) begin
                            if (align_rem != 2'd0) begin
                                state <= SHIFT_ALIGN;
                            end else begin
                                for (oc_i = 0; oc_i < WEIGHT_CHANNELS; oc_i = oc_i + 1) begin
                                    case (((!wide_mode && OUT_CH == 2) || cout_log2_r == 1) ? {w_bsel_r[1], oc_i[0]} : oc_i[1:0])
                                        2'd0: w_reg[oc_i] <= weight_ram_q[7:0];
                                        2'd1: w_reg[oc_i] <= weight_ram_q[15:8];
                                        2'd2: w_reg[oc_i] <= weight_ram_q[23:16];
                                        2'd3: w_reg[oc_i] <= weight_ram_q[31:24];
                                    endcase
                                end
                                tap <= 4'd0;
                                state <= RUN;
                            end
                        end else begin
                            w_idx <= w_idx + 7'd1;
                        end
                    end
                end
                SHIFT_ALIGN: begin
                    for (wi = 0; wi < MAX_WIN_P - 1; wi = wi + 1) begin
                        win0[wi] <= win0[wi + 1];
                        if (fast_c2)
                            win1[wi] <= win1[wi + 1];
                    end
                    w_bsel_r <= w_byte_addr[1:0];
                    if (align_rem == 2'd1) begin
                        for (oc_i = 0; oc_i < WEIGHT_CHANNELS; oc_i = oc_i + 1) begin
                            case (((!wide_mode && OUT_CH == 2) || cout_log2_r == 1) ? {w_bsel_r[1], oc_i[0]} : oc_i[1:0])
                                2'd0: w_reg[oc_i] <= weight_ram_q[7:0];
                                2'd1: w_reg[oc_i] <= weight_ram_q[15:8];
                                2'd2: w_reg[oc_i] <= weight_ram_q[23:16];
                                2'd3: w_reg[oc_i] <= weight_ram_q[31:24];
                            endcase
                        end
                        align_rem <= 2'd0;
                        tap <= 4'd0;
                        state <= RUN;
                    end else begin
                        align_rem <= align_rem - 2'd1;
                    end
                end
                PRELOAD: begin
                    prev_oob <= cur_oob;
                    prev_bsel <= act_byte_addr[1:0];
                    if (k_idx != 7'd0)
                        win0[k_idx - 7'd1] <= preload_byte;
                    w_bsel_r <= w_byte_addr[1:0];
                    if (k_idx == preload_len) begin
                        for (oc_i = 0; oc_i < WEIGHT_CHANNELS; oc_i = oc_i + 1) begin
                            case (((!wide_mode && OUT_CH == 2) || cout_log2_r == 1) ? {w_bsel_r[1], oc_i[0]} : oc_i[1:0])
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
                    if (fast_c2 && ic[0]) begin
                        for (wi = 0; wi < MAX_WIN_P - 1; wi = wi + 1)
                            win1[wi] <= win1[wi + 1];
                    end else if (fast_c4p) begin
                        case (ic[1:0])
                            2'd0: for (wi = 0; wi < MAX_WIN_P - 1; wi = wi + 1) win0[wi] <= win0[wi + 1];
                            2'd1: for (wi = 0; wi < MAX_WIN_P - 1; wi = wi + 1) win1[wi] <= win1[wi + 1];
                            2'd2: for (wi = 0; wi < MAX_WIN_P - 1; wi = wi + 1) win2[wi] <= win2[wi + 1];
                            default: for (wi = 0; wi < MAX_WIN_P - 1; wi = wi + 1) win3[wi] <= win3[wi + 1];
                        endcase
                    end else begin
                        for (wi = 0; wi < MAX_WIN_P - 1; wi = wi + 1)
                            win0[wi] <= win0[wi + 1];
                    end
                    w_bsel_r <= w_byte_addr[1:0];
                    for (oc_i = 0; oc_i < WEIGHT_CHANNELS; oc_i = oc_i + 1) begin
                        case (((!wide_mode && OUT_CH == 2) || cout_log2_r == 1) ? {w_bsel_r[1], oc_i[0]} : oc_i[1:0])
                            2'd0: w_reg[oc_i] <= weight_ram_q[7:0];
                            2'd1: w_reg[oc_i] <= weight_ram_q[15:8];
                            2'd2: w_reg[oc_i] <= weight_ram_q[23:16];
                            2'd3: w_reg[oc_i] <= weight_ram_q[31:24];
                        endcase
                    end
                    if (tap == kernel_m1_r) begin
                        if ((fast_c2 && (ic == 4'd0)) || (fast_c4p && (ic[1:0] != 2'b11))) begin
                            ic  <= ic + 4'd1;
                            tap <= 4'd0;
                        end else if (ic == cin_m1) begin
                            if (PIPE_DSP != 0) begin
                                drain_cnt <= 2'd1;
                                state <= DRAIN;
                            end else begin
                                state <= PUBLISH;
                            end
                        end else begin
                            ic <= ic + 4'd1;
                            k_idx <= 7'd0;
                            state <= fast_c4p ? PRELOAD_FAST : PRELOAD;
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
