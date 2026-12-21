`timescale 1ns/1ps

module l2_probe #(
    parameter logic [31:0] FIRST = 0,
    parameter logic [31:0] STRIDE = 4,
    parameter logic [31:0] WORD_TAG = 0
) (
    input logic clk,
    input logic resetn,
    XBAR_TCDM_BUS.Master bus,
    output logic done
);
    localparam logic [31:0] LAST = FIRST + 1023 * STRIDE;
    localparam logic [31:0] FIRST_DATA = 32'h15a0_0000 ^ WORD_TAG;
    localparam logic [31:0] LAST_DATA = 32'hc43b_0000 ^ WORD_TAG;

    task automatic exchange(input logic [31:0] addr,
                            input logic read_word,
                            input logic [31:0] data);
        @(negedge clk);
        bus.add = addr;
        bus.wen = read_word;
        bus.wdata = data;
        bus.be = 4'hf;
        bus.req = 1;
        @(posedge clk);
        #1;
        if (bus.gnt !== 1'b1 || bus.r_valid !== 1'b1 || bus.r_opc !== 1'b0)
            $fatal(1, "No valid response at %08x", addr);
        if (read_word && bus.r_rdata !== data)
            $fatal(1, "%08x: expected %08x, got %08x", addr, data, bus.r_rdata);
    endtask

    initial begin
        bus.req = 0;
        bus.wen = 1;
        bus.add = 0;
        bus.wdata = 0;
        bus.be = 0;
        done = 0;
        wait (resetn);
        exchange(FIRST, 0, FIRST_DATA);
        exchange(LAST, 0, LAST_DATA);
        exchange(FIRST, 1, FIRST_DATA);
        exchange(LAST, 1, LAST_DATA);
        @(negedge clk);
        bus.req = 0;
        done = 1;
    end
endmodule

module l2_24k_tb;
    logic clk = 0;
    logic resetn = 0;
    logic [5:0] done;
    always #5 clk = ~clk;

    XBAR_TCDM_BUS shared_ports[4]();
    XBAR_TCDM_BUS private_ports[2]();

    l2_ram_multi_bank #(.NB_BANKS(4), .BANK_SIZE_INTL_SRAM(1024)) dut (
        .clk_i(clk), .rst_ni(resetn), .init_ni(1'b1), .test_mode_i(1'b0),
        .mem_slave(shared_ports), .mem_pri_slave(private_ports)
    );

    for (genvar bank = 0; bank < 4; bank++) begin : shared_banks
        l2_probe #(
            .FIRST(32'h1c01_0000 + 4 * bank), .STRIDE(16), .WORD_TAG(bank)
        ) probe (clk, resetn, shared_ports[bank], done[bank]);
    end
    l2_probe #(.FIRST(32'h1c00_0000), .WORD_TAG(4))
        private_bank0 (clk, resetn, private_ports[0], done[4]);
    l2_probe #(.FIRST(32'h1c00_8000), .WORD_TAG(5))
        private_bank1 (clk, resetn, private_ports[1], done[5]);

    initial begin
        #110;
        resetn = 1;
        wait (&done);
        $display("L2_24K_PASS,6,12");
        $finish;
    end
    initial begin
        #1000;
        $fatal(1, "Timed out");
    end
endmodule
