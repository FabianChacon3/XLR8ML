`timescale 1ns/1ps

module tb_tile_sweep;
    wire legacy_pass;
    wire [3:0] sweep_pass;

    tb_systolic #(.K(4), .FINISH_SIM(0)) legacy (.passed(legacy_pass));

    for (genvar shape = 0; shape < 4; shape = shape + 1) begin : test_shape
        localparam integer ROWS = (shape < 2) ? 4 : 8;
        localparam integer COLS = (shape % 2 == 0) ? 4 : 8;
        tb_systolic #(.K(8), .ROWS(ROWS), .COLS(COLS), .FINISH_SIM(0))
            tile (.passed(sweep_pass[shape]));
    end

    initial begin
        wait (legacy_pass && &sweep_pass);
        $display("TILE_SWEEP_PASS");
        $finish;
    end
endmodule
