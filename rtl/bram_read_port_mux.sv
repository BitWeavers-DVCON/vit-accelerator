
module bram_read_port_mux #(
    ADDR_WIDTH = 16
)(
    input logic [ADDR_WIDTH-1:0] addr0, addr1,
    input logic en0, en1,
    input logic sel,
    output logic [ADDR_WIDTH-1:0] addr_out,
    output logic en_out
);
    assign addr_out = sel ? addr1 : addr0;
    assign en_out = sel ? en1 : en0;

endmodule

