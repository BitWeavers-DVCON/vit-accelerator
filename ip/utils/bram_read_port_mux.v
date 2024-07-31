
module bram_read_port_mux #(
    parameter ADDR_WIDTH = 16
)(
    input [ADDR_WIDTH-1:0] addr0, addr1,
    input en0, en1,
    input sel,
    output [ADDR_WIDTH-1:0] addr_out,
    output en_out
);
    assign addr_out = sel ? addr1 : addr0;
    assign en_out = sel ? en1 : en0;

endmodule

