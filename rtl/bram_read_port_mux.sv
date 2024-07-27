
module bram_read_port_mux #(
    ADDR_WIDTH = 16
)(
    input logic [ADDR_WIDTH-1:0] addr1, addr2,
    input logic en1, en2,
    input logic sel,
    output logic [ADDR_WIDTH-1:0] addr_out,
    output logic en_out
);
    assign addr_out = sel ? addr2 : addr1;
    assign en_out = sel ? en2 : en1;

endmodule

