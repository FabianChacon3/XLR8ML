module pulp_echo_link (
    input logic clk, resetn,
    AXI_BUS.Slave bus
);
    always_ff @(posedge clk) begin
        if (bus.aw_valid && bus.aw_ready) bus.b_id <= bus.aw_id;
        if (bus.ar_valid && bus.ar_ready) bus.r_id <= bus.ar_id;
    end
    assign bus.b_user = '0;
    assign bus.r_user = '0;
    assign bus.r_last = bus.r_valid;

    xlr8ml_axi_echo_target target (
        .clk(clk), .resetn(resetn),
        .awaddr(bus.aw_addr), .awlen(bus.aw_len), .awsize(bus.aw_size),
        .awvalid(bus.aw_valid), .awready(bus.aw_ready),
        .wdata(bus.w_data), .wstrb(bus.w_strb), .wlast(bus.w_last),
        .wvalid(bus.w_valid), .wready(bus.w_ready),
        .araddr(bus.ar_addr), .arlen(bus.ar_len), .arsize(bus.ar_size),
        .arvalid(bus.ar_valid), .arready(bus.ar_ready),
        .rdata(bus.r_data), .rresp(bus.r_resp), .rvalid(bus.r_valid), .rready(bus.r_ready),
        .bresp(bus.b_resp), .bvalid(bus.b_valid), .bready(bus.b_ready),
        .write_count_o(), .read_count_o()
    );
endmodule

