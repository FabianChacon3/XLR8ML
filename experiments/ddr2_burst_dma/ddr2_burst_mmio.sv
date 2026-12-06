// 32-bit, single-beat AXI host for DMA registers and an 8 KiB staging BRAM.
module ddr2_burst_mmio #(
    parameter bit ENABLE_DMEM_WRITE = 0
) (
    input  logic clk, resetn,
    input  logic [31:0] s_awaddr, s_araddr, s_wdata,
    input  logic [7:0] s_awlen, s_arlen,
    input  logic [2:0] s_awsize, s_arsize,
    input  logic [3:0] s_wstrb,
    input  logic s_awvalid, s_arvalid, s_wvalid, s_wlast, s_bready, s_rready,
    output logic s_awready, s_arready, s_wready, s_bvalid, s_rvalid, s_rlast,
    output logic [1:0] s_bresp, s_rresp,
    output logic [31:0] s_rdata,

    input  logic dmem_ready,
    output logic dmem_we,
    output logic [13:0] dmem_addr,
    output logic [31:0] dmem_wdata,

    output logic [26:0] awaddr, araddr,
    output logic [7:0] awlen, arlen,
    output logic awvalid, arvalid, wvalid, wlast, bready, rready,
    input  logic awready, arready, wready, bvalid, rvalid, rlast,
    output logic [31:0] wdata,
    input  logic [31:0] rdata,
    input  logic [1:0] bresp, rresp
);
    localparam logic [1:0] OKAY = 2'b00, SLVERR = 2'b10, DECERR = 2'b11;

    function automatic logic is_bram(input logic [31:0] address);
        return address[31:13] == 19'h70001;
    endfunction
    function automatic logic is_control(input logic [31:0] address);
        return address[31:4] == 28'he000000;
    endfunction
    function automatic logic is_word(input logic [31:0] address,
                                     input logic [7:0] len, input logic [2:0] size);
        return address[1:0] == 0 && len == 0 && size == 2;
    endfunction

    logic aw_pending, w_pending, read_pending;
    logic [31:0] host_address, host_data;
    logic host_write_address_valid, host_write_data_valid;
    logic [31:0] ddr_byte_address, bram_byte_offset, byte_count;
    logic busy, done, error;
    logic ram_en, ram_we;
    logic [10:0] ram_addr;
    logic [31:0] ram_wdata, ram_rdata;
    logic direct_active;

    wire submit = aw_pending && w_pending;
    wire valid_store = submit && host_write_address_valid && host_write_data_valid && !busy;
    wire direct_request = ENABLE_DMEM_WRITE && host_data[3];
    wire start = valid_store && host_address == 32'he0000000 &&
                 host_data[0] && host_data[31:4] == 0 && (!host_data[3] || ENABLE_DMEM_WRITE);
    // In direct mode the engine addresses the block from zero. Validate the
    // destination separately before adding its offset in the 64 KiB DMEM.
    wire invalid_direct = direct_request && (host_data[1] ||
        bram_byte_offset[31:16] != 0 || bram_byte_offset[1:0] != 0 ||
        ({1'b0, bram_byte_offset[15:0]} + {3'd0, byte_count[13:0]} > 17'd65536));
    wire cpu_write = valid_store && is_bram(host_address);
    wire cpu_read = s_arvalid && s_arready && is_bram(s_araddr) &&
                    is_word(s_araddr, s_arlen, s_arsize) && !busy;

    assign s_awready = resetn && !aw_pending && !s_bvalid;
    assign s_wready  = resetn && !w_pending && !s_bvalid;
    assign s_arready = resetn && !s_rvalid && !read_pending && !cpu_write;
    assign s_rlast = s_rvalid;
    assign dmem_we = resetn && direct_active && ram_we;
    assign dmem_addr = direct_active ? bram_byte_offset[15:2] + {3'd0, ram_addr} : 14'd0;
    assign dmem_wdata = direct_active ? ram_wdata : 32'd0;

    ddr2_burst_master engine (
        .clk, .resetn, .start, .to_ddr(host_data[1]), .single_beat(host_data[2]),
        .ddr_byte_address, .bram_byte_offset(direct_request ? 32'd0 : bram_byte_offset),
        .byte_count(invalid_direct ? 32'd0 : byte_count), .busy, .done, .error,
        .ram_en, .ram_we, .ram_addr, .ram_wdata, .ram_rdata,
        .ram_write_ready(!direct_active || dmem_ready),
        .awaddr, .araddr, .awlen, .arlen, .awvalid, .arvalid, .awready, .arready,
        .wdata, .wvalid, .wlast, .wready, .bresp, .rresp, .bvalid, .rvalid, .rlast,
        .bready, .rready, .rdata
    );

    // CPU and DMA have exclusive ownership while a descriptor is active.
    (* ram_style = "block" *) logic [31:0] bram [0:2047];
    wire memory_enable = (ram_en && !direct_active) || cpu_read || cpu_write;
    wire memory_write = (ram_we && !direct_active) || cpu_write;
    wire [10:0] memory_index = busy ? ram_addr :
                               cpu_write ? host_address[12:2] : s_araddr[12:2];
    wire [31:0] memory_data = busy ? ram_wdata : host_data;
    always_ff @(posedge clk) begin
        if (memory_enable) begin
            if (memory_write) bram[memory_index] <= memory_data;
            else ram_rdata <= bram[memory_index];
        end
    end

    always_ff @(posedge clk) begin
        if (!resetn) begin
            aw_pending <= 0;
            w_pending <= 0;
            read_pending <= 0;
            host_address <= 0;
            host_data <= 0;
            host_write_address_valid <= 0;
            host_write_data_valid <= 0;
            direct_active <= 0;
            ddr_byte_address <= 0;
            bram_byte_offset <= 0;
            byte_count <= 0;
            s_bvalid <= 0;
            s_rvalid <= 0;
            s_bresp <= OKAY;
            s_rresp <= OKAY;
            s_rdata <= 0;
        end else begin
            if (start) direct_active <= direct_request;
            if (s_awvalid && s_awready) begin
                aw_pending <= 1;
                host_address <= s_awaddr;
                host_write_address_valid <= is_word(s_awaddr, s_awlen, s_awsize);
            end
            if (s_wvalid && s_wready) begin
                w_pending <= 1;
                host_data <= s_wdata;
                host_write_data_valid <= s_wlast && s_wstrb == 4'hf;
            end
            if (s_bvalid && s_bready) s_bvalid <= 0;
            if (submit) begin
                aw_pending <= 0;
                w_pending <= 0;
                s_bvalid <= 1;
                s_bresp <= OKAY;
                if (!(is_bram(host_address) || is_control(host_address))) s_bresp <= DECERR;
                else if (!valid_store) s_bresp <= SLVERR;
                else if (is_control(host_address)) begin
                    case (host_address[3:2])
                        0: if (!start) s_bresp <= SLVERR;
                        1: ddr_byte_address <= host_data;
                        2: bram_byte_offset <= host_data;
                        3: byte_count <= host_data;
                    endcase
                end
            end

            if (s_rvalid && s_rready) s_rvalid <= 0;
            if (read_pending) begin
                read_pending <= 0;
                s_rdata <= ram_rdata;
                s_rvalid <= 1;
            end
            if (s_arvalid && s_arready) begin
                s_rdata <= 0;
                s_rresp <= OKAY;
                if (cpu_read) read_pending <= 1;
                else begin
                    s_rvalid <= 1;
                    if (!(is_bram(s_araddr) || is_control(s_araddr))) s_rresp <= DECERR;
                    else if (!is_word(s_araddr, s_arlen, s_arsize) || is_bram(s_araddr)) s_rresp <= SLVERR;
                    else begin
                        case (s_araddr[3:2])
                            0: s_rdata <= {29'd0, error, done, busy};
                            1: s_rdata <= ddr_byte_address;
                            2: s_rdata <= bram_byte_offset;
                            3: s_rdata <= byte_count;
                        endcase
                    end
                end
            end
        end
    end
endmodule
