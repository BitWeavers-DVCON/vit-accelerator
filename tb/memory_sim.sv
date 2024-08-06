`timescale 1ns/1ps

module memory_sim #(
	parameter DATA_WIDTH = 32,
    parameter DEPTH = 16384,
	parameter ADDR_WIDTH = $clog2(DEPTH * DATA_WIDTH / 8),    // Byte address
    parameter WB_MEM_DEPTH = 100,
    parameter DATA_MEM_DEPTH = 200
)(
	input logic [ADDR_WIDTH-1:0] byte_addr,
	input logic clk, rst,
	input logic en, we, 
    input logic [DATA_WIDTH-1:0] din,
	output logic [DATA_WIDTH-1:0] dout
);
    localparam WB_MEM_SADDR = 0;
    localparam DATA_MEM_SADDR = WB_MEM_DEPTH;

	
	// Location to save written data (associative array)
	logic [DATA_WIDTH-1:0] mem[*]; 
    
    logic [ADDR_WIDTH-2-1:0] addr;
    logic [DATA_WIDTH-1:0] cur_data;

    assign addr = byte_addr >> 2;

    int fd;
    int fd_wb, fd_data;
    string txt;
    logic [ADDR_WIDTH-2-1:0] cur_addr = 0;
    logic [ADDR_WIDTH-2-1:0] wb_cur_addr = 0;
    logic [ADDR_WIDTH-2-1:0] data_cur_addr = 0;

    initial begin
        fd = $fopen("../../../../../vit-accelerator/init_files/vit_full_mem_data.mem", "r");
        
        fd_wb = $fopen("../../../../../vit-accelerator/tb/mem_files/weight_bias.mem", "r");
        fd_data = $fopen("../../../../../vit-accelerator/tb/mem_files/data.mem", "r");
        fd_wb = $fopen("../../../../../init_files/vit_full_weight_data.mem", "r");
        fd_data = $fopen("../../../../../init_files/vit_full_vector_data.mem", "r");
    end
	
	always @(posedge clk) begin	
		if (rst) begin
			dout <= 'b0;
		end 
        else if (en) begin
            if (addr < WB_MEM_DEPTH) begin
                // address is in the WB memory
                if (addr == wb_cur_addr) begin
                    $fgets(txt, fd_wb);
                    dout <= txt.atohex();

                    if (addr == WB_MEM_DEPTH-1) begin
                        // the last memory address has been read
                        $fclose(fd_wb);
                        fd_wb = $fopen("../../../../../tb/mem_files/weight_bias.mem", "r");
                        wb_cur_addr <= 0;
                    end
                    else begin
                        wb_cur_addr <= wb_cur_addr + 1;
                    end
                end
            end
            else begin
                // address is in the DATA memory
                if (addr-WB_MEM_DEPTH == data_cur_addr) begin
                    $fgets(txt, fd_data);
                    dout <= txt.atohex();

                    if (addr-WB_MEM_DEPTH == DATA_MEM_DEPTH) begin
                        // the last memory address has been read
                        $fclose(fd_data);
                        fd_data = $fopen("../../../../../tb/mem_files/data.mem", "r");
                        data_cur_addr <= 0;
                    end
                    else begin
                        data_cur_addr <= data_cur_addr + 1;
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
                mem[addr] = din;
            end
		end 
        // else begin
        //     dout <= dout;
        //     cur_addr <= cur_addr;
        // end
	end

endmodule