module fpga_bootrom #(
    parameter ADDR_WIDTH = 32,
    parameter DATA_WIDTH = 32
) (
    input logic CLK, CEN,
    input logic [ADDR_WIDTH-1:0] A,
    output logic [DATA_WIDTH-1:0] Q
);
    localparam WORDS = 2 ** ADDR_WIDTH;
    logic [DATA_WIDTH-1:0] contents [0:WORDS-1];
    initial begin
        for (int i = 0; i < WORDS; ++i) contents[i] = 32'h0000006f;
        $readmemh("pulpissimo.hex", contents);
    end
    always_ff @(posedge CLK)
        if (!CEN) Q <= contents[A];
endmodule

