`timescale 1ns/1ps

module memory_sim #(
	parameter DATA_WIDTH = 32,
    parameter BUS_DATA_WIDTH = 64,
    parameter DEPTH = 16384,
	parameter ADDR_WIDTH = $clog2(DEPTH * DATA_WIDTH / 8),    // Byte address
    parameter WB_MEM_DEPTH = 100,
    parameter DATA_MEM_DEPTH = 200,
    parameter string WB_FILE = "../../../../../init_files/vit_full_weight_data.mem",
    parameter string DATA_FILE = "../../../../../init_files/vit_full_vector_data.mem"
)(
	input logic [ADDR_WIDTH-1:0] byte_addr,
	input logic clk, rst,
	input logic en, we, 
    input logic [BUS_DATA_WIDTH-1:0] din,
	output logic [BUS_DATA_WIDTH-1:0] dout
);
    localparam WB_MEM_SADDR = 0;
    localparam DATA_MEM_SADDR = WB_MEM_DEPTH;

	// Location to save written data (associative array)
	logic [DATA_WIDTH-1:0] mem[*]; 
    
    logic [ADDR_WIDTH-2-1:0] addr;

    assign addr = byte_addr >> 2;

    int fd_wb, fd_data;
    string txt0, txt1;
    logic [ADDR_WIDTH-2-1:0] wb_cur_addr = 0;
    logic [ADDR_WIDTH-2-1:0] data_cur_addr = 0;

    initial begin
        fd_wb = $fopen(WB_FILE, "r");
        fd_data = $fopen(DATA_FILE, "r");
    end
	
	always @(posedge clk) begin	
		if (rst) begin
			dout <= 'b0;
		end 
        else if (en) begin
            if (addr < WB_MEM_DEPTH) begin
                // address is in the WB memory
                if (addr == wb_cur_addr) begin
                    $fgets(txt0, fd_wb);
                    $fgets(txt1, fd_wb);
                    dout[0+:DATA_WIDTH] <= txt0.atohex();
                    dout[DATA_WIDTH+:DATA_WIDTH] <= txt1.atohex();

                    if (addr == WB_MEM_DEPTH-1) begin
                        // the last memory address has been read
                        $fclose(fd_wb);
                        fd_wb = $fopen(WB_FILE, "r");
                        wb_cur_addr <= 0;
                    end
                    else begin
                        wb_cur_addr <= wb_cur_addr + 2;
                    end
                end
            end
            else begin
                // address is in the DATA memory
                if (addr-WB_MEM_DEPTH == data_cur_addr) begin
                    $fgets(txt0, fd_data);
                    $fgets(txt1, fd_data);
                    dout[0+:DATA_WIDTH] <= txt0.atohex();
                    dout[DATA_WIDTH+:DATA_WIDTH] <= txt1.atohex();

                    if (addr-WB_MEM_DEPTH == DATA_MEM_DEPTH) begin
                        // the last memory address has been read
                        $fclose(fd_data);
                        fd_data = $fopen(DATA_FILE, "r");
                        data_cur_addr <= 0;
                    end
                    else begin
                        data_cur_addr <= data_cur_addr + 2;
                    end
                end
            end

			// if (addr == cur_addr) begin
            //     $fgets(txt, fd);
            //     dout <= txt.atohex();
            //     cur_addr <= cur_addr + 1;
            // end else begin
            //     dout <= dout;
            //     cur_addr <= cur_addr;
            // end

            if (we) begin
                mem[addr] = din[0+:DATA_WIDTH];
                mem[addr+1] = din[DATA_WIDTH+:DATA_WIDTH];
            end
		end 
        // else begin
        //     dout <= dout;
        //     cur_addr <= cur_addr;
        // end
	end

endmodule