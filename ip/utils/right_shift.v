
module right_shift #(
    parameter SHIFT = 2,
    parameter OUTPUT_WIDTH = 11     // BRAM address width
)(
    input [OUTPUT_WIDTH+SHIFT-1:0] in_addr,
    output [OUTPUT_WIDTH-1:0] out_addr
);
    assign out_addr = in_addr >> SHIFT;

endmodule