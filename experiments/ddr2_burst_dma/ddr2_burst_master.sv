// Copies aligned words between an AXI4 DDR2 window and synchronous BRAM.
module ddr2_burst_master (
    input  logic        clk, resetn,
    input  logic        start, to_ddr, single_beat,
    input  logic [31:0] ddr_byte_address, bram_byte_offset, byte_count,
    output logic        busy, done, error,

    output logic        ram_en, ram_we,
    output logic [10:0] ram_addr,
    output logic [31:0] ram_wdata,
    input  logic [31:0] ram_rdata,
    input  logic        ram_write_ready,

    output logic [26:0] awaddr, araddr,
    output logic [7:0]  awlen, arlen,
    output logic        awvalid, arvalid,
    input  logic        awready, arready,
    output logic [31:0] wdata,
    output logic        wvalid, wlast,
    input  logic        wready,
    input  logic [1:0]  bresp, rresp,
    input  logic        bvalid, rvalid, rlast,
    output logic        bready, rready,
    input  logic [31:0] rdata
);
    typedef enum logic [3:0] {
        IDLE, PLAN, READ_ADDRESS, READ_DATA, READ_DRAIN,
        WRITE_ADDRESS, WRITE_FETCH, WRITE_DATA, WRITE_RESPONSE, CHUNK_DONE
    } state_t;
    state_t state;
    logic direction, use_single;
    logic [26:0] ddr_addr;
    logic [10:0] local_word;
    logic [11:0] words_left;
    logic [5:0]  beats_left;

    wire [10:0] page_words = 11'd1024 - {1'b0, ddr_addr[11:2]};
    wire [5:0] limit = use_single ? 6'd1 : 6'd32;
    wire [5:0] requested = (words_left < {6'd0, limit}) ? words_left[5:0] : limit;
    wire [5:0] chunk = (page_words < {5'd0, requested}) ? page_words[5:0] : requested;
    wire command_valid =
        (ddr_byte_address[31:27] == 0) && (bram_byte_offset[31:13] == 0) &&
        (byte_count[31:14] == 0) && (byte_count != 0) &&
        ((ddr_byte_address[1:0] | bram_byte_offset[1:0] | byte_count[1:0]) == 0) &&
        ({1'b0, ddr_byte_address[26:0]} + {14'd0, byte_count[13:0]} <= 28'h8000000) &&
        ({2'd0, bram_byte_offset[12:0]} + {1'b0, byte_count[13:0]} <= 15'd8192);

    assign busy = (state != IDLE);
    assign awaddr = ddr_addr;
    assign araddr = ddr_addr;
    assign awlen = {2'b00, beats_left} - 8'd1;
    assign arlen = awlen;
    assign awvalid = (state == WRITE_ADDRESS);
    assign arvalid = (state == READ_ADDRESS);
    assign wvalid = (state == WRITE_DATA);
    assign wdata = ram_rdata;
    assign wlast = wvalid && (beats_left == 1);
    assign bready = (state == WRITE_RESPONSE);
    assign rready = state == READ_DRAIN || (state == READ_DATA && (error || ram_write_ready));
    wire read_beat = state == READ_DATA && rvalid && rready;

    assign ram_we = read_beat && rresp == 0 && !error && rlast == (beats_left == 1);
    assign ram_en = (state == WRITE_FETCH) || ram_we;
    assign ram_addr = local_word;
    assign ram_wdata = rdata;

    always_ff @(posedge clk) begin
        if (!resetn) begin
            state <= IDLE;
            direction <= 0;
            use_single <= 0;
            ddr_addr <= 0;
            local_word <= 0;
            words_left <= 0;
            beats_left <= 0;
            done <= 0;
            error <= 0;
        end else begin
            // Each accepted data beat consumes exactly one address in both memories.
            if (read_beat || (wvalid && wready)) begin
                local_word <= local_word + 11'd1;
                ddr_addr <= ddr_addr + 27'd4;
                words_left <= words_left - 12'd1;
                beats_left <= beats_left - 6'd1;
            end

            case (state)
                IDLE: if (start) begin
                    done <= !command_valid;
                    error <= !command_valid;
                    if (command_valid) begin
                        direction <= to_ddr;
                        use_single <= single_beat;
                        ddr_addr <= ddr_byte_address[26:0];
                        local_word <= bram_byte_offset[12:2];
                        words_left <= byte_count[13:2];
                        state <= PLAN;
                    end
                end
                PLAN: begin
                    beats_left <= chunk;
                    state <= direction ? WRITE_ADDRESS : READ_ADDRESS;
                end
                READ_ADDRESS: if (arready) state <= READ_DATA;
                READ_DATA: if (read_beat) begin
                    if (rresp != 0 || rlast != (beats_left == 1)) error <= 1;
                    if (rlast) state <= CHUNK_DONE;
                    else if (beats_left == 1) state <= READ_DRAIN;
                end
                // Keep accepting a malformed response until the slave ends it.
                READ_DRAIN: if (rvalid && rlast) state <= CHUNK_DONE;
                WRITE_ADDRESS: if (awready) state <= WRITE_FETCH;
                WRITE_FETCH: state <= WRITE_DATA;
                WRITE_DATA: if (wready) begin
                    state <= (beats_left == 1) ? WRITE_RESPONSE : WRITE_FETCH;
                end
                WRITE_RESPONSE: if (bvalid) begin
                    if (bresp != 0) error <= 1;
                    state <= CHUNK_DONE;
                end
                CHUNK_DONE: begin
                    if (words_left == 0 || error) begin
                        done <= 1;
                        state <= IDLE;
                    end else begin
                        state <= PLAN;
                    end
                end
                default: state <= IDLE;
            endcase
        end
    end
endmodule
