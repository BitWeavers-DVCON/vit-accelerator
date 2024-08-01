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

    initial begin
        reset_rtl_0 = 0;
        start = 0;
        #100 reset_rtl_0 = 1;
        #100 reset_rtl_0 = 0;

        #1000;

        mem_d_rd_start_addr = 0;
        mem_d_wr_start_addr = 0;
        mem_b_start_addr = 32'd64;
        mem_w_start_addr = 32'd162;
        
        #10 start = 1;
        #20 start = 0;

        wait (done == 1);

        $finish();
    end

endmodule
