
module bram_write_port_mux #(
    parameter ADDR_WIDTH = 16,
    parameter DATA_WIDTH = 8
)(
    input [ADDR_WIDTH-1:0] addr0, addr1,
    input [DATA_WIDTH-1:0] din0, din1,
    input en0, en1,
    input we0, we1,
    input sel,
    output [ADDR_WIDTH-1:0] addr_out,
    output [DATA_WIDTH-1:0] din_out,
    output en_out,
    output we_out
);
    assign addr_out = sel ? addr1 : addr0;
    assign din_out = sel ? din1 : din0;
    assign en_out = sel ? en1 : en0;
    assign we_out = sel ? we1 : we0;

endmodule

