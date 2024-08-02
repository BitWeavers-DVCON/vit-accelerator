`timescale 1ns / 1ps

module fetch_controller_tb();
    logic clk_100MHz;
    logic reset_rtl_0;
    logic start, done;
    logic [31:0] mem_d_rd_start_addr, mem_d_wr_start_addr, mem_w_start_addr, mem_b_start_addr;

    accelerator dut (.*);

    initial begin
        clk_100MHz = 0;
        forever begin
            #5 clk_100MHz = ~clk_100MHz;
        end
    end

    // Variables needed for verification
    localparam MEM_WIDTH = 4;
    localparam DATA_WIDTH = 8;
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
            result_data_line = dut.mem_bram.inst.native_mem_module.blk_mem_gen_v8_4_8_inst.memory[mem_d_wr_start_addr + i];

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
