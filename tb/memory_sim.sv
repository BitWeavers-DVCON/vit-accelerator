`timescale 1ns/1ps

module memory_sim #(
	parameter DATA_WIDTH = 32,
    parameter DEPTH = 16384,
	parameter ADDR_WIDTH = $clog2(DEPTH * DATA_WIDTH / 8)    // Byte address
)(
	input logic [ADDR_WIDTH-1:0] byte_addr,
	input logic clk, rst,
	input logic en, we, 
    input logic [DATA_WIDTH-1:0] din,
	output logic [DATA_WIDTH-1:0] dout
);
	
	// Location to save written data (associative array)
	logic [DATA_WIDTH-1:0] mem[*]; 
    
    logic [ADDR_WIDTH-2-1:0] addr;
    logic [DATA_WIDTH-1:0] cur_data;

    assign addr = byte_addr >> 2;

    int fd;
    string txt;
    logic [ADDR_WIDTH-2-1:0] cur_addr = 0;

    initial begin
        fd = $fopen("../../../../../init_files/vit_full_mem_data.mem", "r");
    end
	
	always @(posedge clk) begin	
		if (rst) begin
			dout <= 'b0;
		end 
        else if (en) begin
			if (addr == cur_addr) begin
                $fgets(txt, fd);
                dout <= txt.atohex();
                cur_addr <= cur_addr + 1;
            end else begin
                dout <= dout;
                cur_addr <= cur_addr;
            end

            if (we) begin
                mem[addr] = din;
            end
		end 
        else begin
            dout <= dout;
            cur_addr <= cur_addr;
        end
	end

endmodule