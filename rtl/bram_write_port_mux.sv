
module bram_write_port_mux #(
    ADDR_WIDTH = 16,
    DATA_WIDTH = 8
)(
    input logic [ADDR_WIDTH-1:0] addr0, addr1,
    input logic [DATA_WIDTH-1:0] din0, din1,
    input logic en0, en1,
    input logic we0, we1,
    input logic sel,
    output logic [ADDR_WIDTH-1:0] addr_out,
    output logic [DATA_WIDTH-1:0] din_out,
    output logic en_out,
    output logic we_out
);
    assign addr_out = sel ? addr1 : addr0;
    assign din_out = sel ? din1 : din0;
    assign en_out = sel ? en1 : en0;
    assign we_out = sel ? we1 : we0;

endmodule

