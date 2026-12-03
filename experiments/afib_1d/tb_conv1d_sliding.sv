module tb_conv1d_sliding #(
    parameter integer TB_LANES = 16,
    parameter integer TB_OUT_CH = 2,
    parameter integer TB_RING_WORDS = 256,
    parameter integer TB_PIPE_DSP = 0
);
    reg clk = 0;
    always #5 clk = ~clk;

    reg reset = 1;
    reg cfg_write = 0;
    reg [2:0] cfg_cin_log2 = 0, cfg_cout_log2 = 1;
    reg cfg_stride2 = 0;
    reg [3:0] cfg_kernel_m1 = 15;
    reg [11:0] cfg_len_in = 1;
    reg act_push = 0;
    reg [31:0] act_wdata = 0;
    reg w_we = 0;
    reg [9:0] w_waddr = 0;
    reg [31:0] w_wdata = 0;
    reg start = 0, acc_clear = 1;
    reg [2:0] out_group = 0;
    reg [11:0] out_pos = 0;
    wire busy, done;
    wire [TB_LANES*TB_OUT_CH*32-1:0] results;

    conv1d_sliding_tile #(
        .LANES(TB_LANES),
        .OUT_CH(TB_OUT_CH),
        .RING_WORDS(TB_RING_WORDS),
        .PIPE_DSP(TB_PIPE_DSP)
    ) dut (
        .clk(clk), .reset(reset),
        .cfg_write(cfg_write), .cfg_cin_log2(cfg_cin_log2), .cfg_cout_log2(cfg_cout_log2),
        .cfg_stride2(cfg_stride2), .cfg_kernel_m1(cfg_kernel_m1), .cfg_len_in(cfg_len_in),
        .act_push(act_push), .act_wdata(act_wdata),
        .w_we(w_we), .w_waddr(w_waddr), .w_wdata(w_wdata),
        .start(start), .acc_clear(acc_clear), .out_group(out_group), .out_pos(out_pos),
        .busy(busy), .done(done), .results(results)
    );

    reg signed [7:0] act_mem [0:4095];
    reg signed [7:0] w_mem [0:4095];
    integer mismatches = 0;
    integer total_checked = 0;

    task push_word(input [31:0] word);
        begin
            @(negedge clk);
            act_push <= 1;
            act_wdata <= word;
            @(posedge clk);
            @(negedge clk);
            act_push <= 0;
        end
    endtask

    task run_layer_test(
        input integer len_in,
        input integer cin_l2,
        input integer cout_l2,
        input integer stride2,
        input integer kernel_m1,
        input integer seed
    );
        integer cin, cout, k, stride, pad_left, len_out, n_act_bytes, n_w_bytes;
        integer i, pos, p, og, ic, tap, t_in, next_push_step, need_end_step, w_idx;
        reg [31:0] rng;
        reg signed [31:0] exp_sum, got_sum;
        begin
            cin = 1 << cin_l2;
            cout = 1 << cout_l2;
            k = kernel_m1 + 1;
            pad_left = (k - 1) / 2;
            stride = stride2 ? 2 : 1;
            len_out = (len_in + stride - 1) / stride;
            n_act_bytes = len_in * cin;
            n_w_bytes = k * cin * cout;
            rng = seed;
            for (i = 0; i < 4096; i = i + 1) begin
                rng = 32'd1664525 * rng + 32'd1013904223;
                act_mem[i] = (i < n_act_bytes) ? $signed(rng[31:24]) : 8'sd0;
            end
            for (i = 0; i < n_w_bytes; i = i + 1) begin
                rng = 32'd1664525 * rng + 32'd1013904223;
                w_mem[i] = $signed(rng[31:24]);
            end

            @(negedge clk);
            cfg_write <= 1;
            cfg_cin_log2 <= cin_l2[2:0];
            cfg_cout_log2 <= cout_l2[2:0];
            cfg_stride2 <= stride2[0];
            cfg_kernel_m1 <= kernel_m1[3:0];
            cfg_len_in <= len_in[11:0];
            @(posedge clk);
            @(negedge clk);
            cfg_write <= 0;

            for (i = 0; i < (n_w_bytes + 3) / 4; i = i + 1) begin
                @(negedge clk);
                w_we <= 1;
                w_waddr <= i[9:0];
                w_wdata <= {w_mem[4*i+3], w_mem[4*i+2], w_mem[4*i+1], w_mem[4*i+0]};
                @(posedge clk);
            end
            @(negedge clk);
            w_we <= 0;

            next_push_step = 0;
            for (pos = 0; pos < len_out; pos = pos + TB_LANES) begin
                need_end_step = (pos + TB_LANES - 1) * stride - pad_left + k;
                if (need_end_step > len_in) need_end_step = len_in;
                // Align next_push_step upward by 4/cin steps so pushes are 32-bit word aligned
                while (next_push_step < need_end_step) begin
                    if (cin == 1) begin
                        push_word({act_mem[next_push_step+3], act_mem[next_push_step+2],
                                   act_mem[next_push_step+1], act_mem[next_push_step+0]});
                        next_push_step = next_push_step + 4;
                    end else if (cin == 2) begin
                        push_word({act_mem[2*(next_push_step+1)+1], act_mem[2*(next_push_step+1)+0],
                                   act_mem[2*next_push_step+1],     act_mem[2*next_push_step+0]});
                        next_push_step = next_push_step + 2;
                    end else begin
                        for (w_idx = 0; w_idx < cin / 4; w_idx = w_idx + 1) begin
                            push_word({act_mem[next_push_step*cin + 4*w_idx + 3],
                                       act_mem[next_push_step*cin + 4*w_idx + 2],
                                       act_mem[next_push_step*cin + 4*w_idx + 1],
                                       act_mem[next_push_step*cin + 4*w_idx + 0]});
                        end
                        next_push_step = next_push_step + 1;
                    end
                end

                for (og = 0; og < cout / TB_OUT_CH; og = og + 1) begin
                    @(negedge clk);
                    start <= 1;
                    acc_clear <= 1;
                    out_group <= og[2:0];
                    out_pos <= pos[11:0];
                    @(posedge clk);
                    @(negedge clk);
                    start <= 0;
                    wait (done == 1);
                    @(posedge clk);

                    for (p = 0; p < TB_LANES; p = p + 1) begin
                        if (pos + p < len_out) begin
                            for (ic = 0; ic < TB_OUT_CH; ic = ic + 1) begin
                                exp_sum = 0;
                                for (tap = 0; tap < k; tap = tap + 1) begin
                                    t_in = (pos + p) * stride - pad_left + tap;
                                    if (t_in >= 0 && t_in < len_in) begin
                                        for (w_idx = 0; w_idx < cin; w_idx = w_idx + 1) begin
                                            exp_sum = exp_sum + $signed(act_mem[t_in*cin + w_idx]) *
                                                      $signed(w_mem[((tap*cin + w_idx)*cout) + og*TB_OUT_CH + ic]);
                                        end
                                    end
                                end
                                got_sum = $signed(results[(p*TB_OUT_CH + ic)*32 +: 32]);
                                total_checked = total_checked + 1;
                                if (got_sum !== exp_sum) begin
                                    $display("MISMATCH len=%0d cin=%0d cout=%0d s2=%0d k=%0d pos=%0d og=%0d ic=%0d exp=%0d got=%0d",
                                             len_in, cin, cout, stride2, k, pos+p, og, ic, exp_sum, got_sum);
                                    mismatches = mismatches + 1;
                                end
                            end
                        end
                    end
                end
            end
        end
    endtask

    initial begin
        repeat (4) @(posedge clk);
        reset <= 0;
        // Cover C0(2049,1->2), C2(2049,2->2,s=2), C5(513,2->4), C12(129,16->16), plus K=1 & K=8 checks
        run_layer_test(65,   0, 1, 0, 15, 32'h1111); // C_in=1, C_out=2, s=1, K=16, partial tail
        run_layer_test(67,   1, 1, 1, 15, 32'h2222); // C_in=2, C_out=2, s=2, K=16, odd tail
        run_layer_test(35,   1, 2, 0, 15, 32'h3333); // C_in=2, C_out=4, s=1, K=16
        run_layer_test(65,   4, 3, 0, 15, 32'h4445); // C_in=16, C_out=8, s=1, K=16
        if (TB_OUT_CH == 2)
            run_layer_test(129,  4, 4, 0, 15, 32'h4444); // C_in=16, C_out=16, s=1, K=16 (full CNN4 C12!)
        run_layer_test(33,   2, 2, 0,  0, 32'h5555); // K=1 check
        run_layer_test(33,   3, 3, 1,  7, 32'h6666); // K=8, s=2, C_in=8, C_out=8

        // Check acc_clear=0 resident accumulation across two passes (2x result)
        run_layer_test(TB_LANES, 1, 1, 0, 15, 32'h7777);
        @(negedge clk);
        start <= 1; acc_clear <= 0; out_group <= (TB_OUT_CH == 1) ? 3'd1 : 3'd0; out_pos <= 0;
        @(posedge clk);
        @(negedge clk);
        start <= 0;
        wait (done == 1);
        @(posedge clk);
        begin : check_acc_clear0
            integer p2, oc2, tap2, t_in2, ic2, ch_idx;
            reg signed [31:0] expected_2x, got_2x;
            for (p2 = 0; p2 < TB_LANES; p2 = p2 + 1) begin
                for (oc2 = 0; oc2 < TB_OUT_CH; oc2 = oc2 + 1) begin
                    ch_idx = (TB_OUT_CH == 1) ? 1 : oc2;
                    expected_2x = 0;
                    for (tap2 = 0; tap2 < 16; tap2 = tap2 + 1) begin
                        t_in2 = p2 - 7 + tap2;
                        if (t_in2 >= 0 && t_in2 < TB_LANES) begin
                            for (ic2 = 0; ic2 < 2; ic2 = ic2 + 1)
                                expected_2x = expected_2x + 2 * $signed(act_mem[t_in2*2 + ic2]) *
                                              $signed(w_mem[((tap2*2 + ic2)*2) + ch_idx]);
                        end
                    end
                    got_2x = $signed(results[(p2*TB_OUT_CH + oc2)*32 +: 32]);
                    total_checked = total_checked + 1;
                    if (got_2x !== expected_2x) begin
                        $display("MISMATCH acc_clear=0 p=%0d oc=%0d exp=%0d got=%0d", p2, oc2, expected_2x, got_2x);
                        mismatches = mismatches + 1;
                    end
                end
            end
        end

        $display("TB_CONV1D_SLIDING,lanes=%0d,och=%0d,pipe=%0d,checked=%0d,mismatches=%0d",
                 TB_LANES, TB_OUT_CH, TB_PIPE_DSP, total_checked, mismatches);
        if (mismatches != 0) $fatal(1, "Unit test failed");
        $finish;
    end
endmodule
