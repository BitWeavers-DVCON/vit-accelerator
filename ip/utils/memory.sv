
module memory #(
	parameter DATA_WIDTH = 32,
    parameter DEPTH = 16384,
	parameter ADDR_WIDTH = $clog2(DEPTH * DATA_WIDTH / 8)    // Byte address
)(
	input logic [ADDR_WIDTH-1:0] byte_addr,
	input logic clk, rstn,
	input logic en, we, 
    input logic [DATA_WIDTH-1:0] din,
	output logic [DATA_WIDTH-1:0] dout
);
	
	// Memory: NUM_LOCS locations with 4 bytes each
	logic [DATA_WIDTH-1:0] mem [0:DEPTH-1];
    logic [ADDR_WIDTH-2-1:0] addr;

    assign addr = byte_addr >> 2;
	
	always @(posedge clk) begin	
		if (!rstn) begin
			mem <= '{default:0};
		end 
        else if (en) begin
			dout <= mem[addr];
            mem[addr] <= (we) ? din : mem[addr];
		end 
        else begin
            dout <= dout;
            mem <= mem;
        end
	end

endmodule