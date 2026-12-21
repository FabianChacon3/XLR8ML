`timescale 1ns/1ps
// Post-route gate-level timing simulation (SDF) testbench for NEORV32 + AFib SoC.
// Decodes UART0 TX (SimUart=0, 19200 baud? Wait: we run at 100 MHz with fast baud divisor?
// Wait: with SimUart=0 at 19200 baud, 1 char takes 520 us! Using SimUart=1 prints via VHDL report
// only in RTL sim; in timesim Verilog, UART0_SIM_MODE writes to a simulation-only reg or we override
// baudrate! Let's run neorv32_uart0_setup(1000000, 0) (1 Mbaud -> 10 us/char) OR detect gpio/signature!)
module xlr8ml_sdf_tb;
    reg clk = 0;
    reg resetn = 0;
    wire uart_tx;
    integer violations = 0;

    always #5.0 clk = ~clk; // 100 MHz

    xlr8ml_nexys_top dut (
        .clk_0(clk),
        .resetn_0(resetn),
        .uart0_rxd_i_0(1'b1),
        .uart0_txd_o_0(uart_tx)
    );

    // 5 Mbaud UART receiver (20 cycles/bit = 200 ns/bit) for fast gate-level SDF decode
    localparam real BIT_NS = 200.0;
    reg [7:0] rx_byte;
    reg [8*256-1:0] line_buf = "";
    integer line_len = 0;

    initial begin
        #200;
        @(posedge clk);
        #2;
        resetn = 1;
        $display("SDF_RESET_RELEASED t=%0t", $time);
    end

    // Periodic heartbeat every 50 us so gate-level progress is visible
    initial begin
        forever begin
            #50000;
            $display("SDF_HB t=%0t uart_tx=%b line_len=%0d", $time, uart_tx, line_len);
        end
    end

    always begin
        @(negedge uart_tx);
        #(BIT_NS * 0.5);
        if (uart_tx === 1'b0) begin
            for (int i = 0; i < 8; i = i + 1) begin
                #BIT_NS;
                rx_byte[i] = uart_tx;
            end
            #BIT_NS; // stop bit
            if (rx_byte == 8'h0a) begin
                $display("SDF_UART: %0s", line_buf);
                if (line_len >= 15 && line_buf[8*15-1:0] == "END_SDF_VAL_OK!") begin
                    $display("SDF_TIMING_SIM_PASS");
                    $finish;
                end
                line_buf = "";
                line_len = 0;
            end else if (rx_byte != 8'h0d) begin
                line_buf = {line_buf[8*255-1:0], rx_byte};
                line_len = line_len + 1;
            end
        end
    end
endmodule
