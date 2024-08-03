`timescale 1ns / 1ps

module fetch_controller_tb();

    localparam MEM_WIDTH = 4;
    localparam DATA_WIDTH = 8;
    localparam MEM_DEPTH = 16384;
    localparam MEM_DATA_WIDTH = MEM_WIDTH * DATA_WIDTH;
    localparam MEM_ADDR_WIDTH = $clog2(MEM_DEPTH * MEM_WIDTH);

    logic clk_100MHz;
    logic reset_rtl_0;
    logic start, done;
    logic [31:0] mem_d_rd_start_addr, mem_d_wr_start_addr, mem_w_start_addr, mem_b_start_addr;

    logic [MEM_ADDR_WIDTH-1:0] ddr_mem_addr;
    logic ddr_mem_clk;
    logic [MEM_DATA_WIDTH-1:0] ddr_mem_din;
    logic [MEM_DATA_WIDTH-1:0] ddr_mem_dout;
    logic ddr_mem_en;
    logic ddr_mem_rst;
    logic [3:0] ddr_mem_we;

    accelerator dut (.*);

    memory #(
        .DATA_WIDTH(MEM_DATA_WIDTH),
        .DEPTH(MEM_DEPTH)
    ) ddr_memory (
        .byte_addr(ddr_mem_addr),
        .clk(ddr_mem_clk),
        .rstn(ddr_mem_rst),
        .en(ddr_mem_en),
        .we(ddr_mem_we[0]),
        .din(ddr_mem_din),
        .dout(ddr_mem_dout)
    );

    initial begin
        clk_100MHz = 0;
        forever begin
            #5 clk_100MHz = ~clk_100MHz;
        end
    end

    // Loading memory
    initial begin
        $readmemh("mem_data.mem", ddr_memory.mem);
    end

    // Variables needed for verification
    localparam LAST_LAYER_SIZE = 2;
    localparam int OUT_N_ROWS = (LAST_LAYER_SIZE < MEM_WIDTH) ? 1 : LAST_LAYER_SIZE/MEM_WIDTH;
    int fd;
    string txt;
    int exp_res_i = 0;
    int res_i;
    logic signed [LAST_LAYER_SIZE-1:0][DATA_WIDTH-1:0] expected_result, result;
    logic signed [MEM_WIDTH-1:0][DATA_WIDTH-1:0] result_data_line;

    initial begin
        reset_rtl_0 = 0;
        start = 0;
        #100 reset_rtl_0 = 1;
        #100 reset_rtl_0 = 0;

        #1000;

        mem_d_rd_start_addr = 0;
        mem_d_wr_start_addr = 32'd4786;
        mem_b_start_addr = 32'd64;
        mem_w_start_addr = 32'd162;
        
        #10 start = 1;
        #20 start = 0;

        wait (done == 1);

        #20;

        // Read result
        res_i = 0;
        for (int i=0; i<OUT_N_ROWS; i++) begin
            result_data_line = ddr_memory.mem[mem_d_wr_start_addr + i];

            read_out: for (int j = 0; j < MEM_WIDTH; j++) begin
                result[res_i] = result_data_line[j];
                res_i = res_i + 1;
                if (res_i == LAST_LAYER_SIZE) disable read_out;
            end
        end

        // Read expected result
        fd = $fopen("results.txt", "r");

        read_file: while(!$feof(fd)) begin
            $fgets(txt, fd);
            expected_result[exp_res_i] = txt.atoi();
            exp_res_i = exp_res_i+1;
            if (exp_res_i == LAST_LAYER_SIZE) disable read_file;
        end

        // comparing the expected result with the actual result
        assert (expected_result == result)
            $display("Test passed");
        else
            $error("Outputs does not match: result = %p, expected = %p", result, expected_result);

        $finish();
    end

endmodule
