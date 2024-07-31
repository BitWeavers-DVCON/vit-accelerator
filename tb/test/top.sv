`timescale 1ns / 1ps

module top();
    logic                   clk_100MHz;
    logic       [95:0]      ready_valid_if_0_data;
    logic                   ready_valid_if_0_master_valid;
    logic                   ready_valid_if_0_slave_ready;
    logic                   reset_rtl_0;

    accelerator dut (
        .clk_100MHz(clk_100MHz),
        .ready_valid_if_0_data(ready_valid_if_0_data),
        .ready_valid_if_0_master_valid(ready_valid_if_0_master_valid),
        .ready_valid_if_0_slave_ready(ready_valid_if_0_slave_ready),
        .reset_rtl_0(reset_rtl_0)
    );

    initial begin
        clk_100MHz = 0;
        forever begin
            #5 clk_100MHz = ~clk_100MHz;
        end
    end

    initial begin
        reset_rtl_0 = 0;
        ready_valid_if_0_master_valid = 0;
        #100 reset_rtl_0 = 1;
        #100 reset_rtl_0 = 0;
        
        @(ready_valid_if_0_slave_ready);

        @(negedge clk_100MHz);
        ready_valid_if_0_data = {32'h0000000F, 32'hC0000000, 32'hC2000000};
        ready_valid_if_0_master_valid = 1;
        @(negedge clk_100MHz);
        ready_valid_if_0_master_valid = 0;

        wait(~ready_valid_if_0_slave_ready);
        wait(ready_valid_if_0_slave_ready);

        // for (int i = 0; i < 10; i++) begin
        //     @(negedge clk_100MHz);
        // end

        @(negedge clk_100MHz);
        ready_valid_if_0_data = {32'h0000000F, 32'hC0000010, 32'hC2000010};
        ready_valid_if_0_master_valid = 1;
        @(negedge clk_100MHz);
        ready_valid_if_0_master_valid = 0;

        #2000;

        $finish();
    end

endmodule
