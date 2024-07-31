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
        
        #500;

        ready_valid_if_0_data = {32'h00000040, 32'hC0000000, 32'hC2000000};
        ready_valid_if_0_master_valid = 1;

        wait (ready_valid_if_0_slave_ready == 1);
        #50;
        wait (ready_valid_if_0_slave_ready == 0);

        ready_valid_if_0_master_valid = 0;

        wait (ready_valid_if_0_slave_ready == 1);

        ready_valid_if_0_data = {32'h00000010, 32'hC4000000, 32'hC2000000};
        ready_valid_if_0_master_valid = 1;

        wait (ready_valid_if_0_slave_ready == 1);
        #50;
        wait (ready_valid_if_0_slave_ready == 0);

        ready_valid_if_0_master_valid = 0;

        wait (ready_valid_if_0_slave_ready == 1);

        ready_valid_if_0_data = {32'h00000010, 32'hC4000010, 32'hC2000000};
        ready_valid_if_0_master_valid = 1;

        wait (ready_valid_if_0_slave_ready == 1);
        #50;
        wait (ready_valid_if_0_slave_ready == 0);

        ready_valid_if_0_master_valid = 0;

        wait (ready_valid_if_0_slave_ready == 1);

        $finish();
    end

endmodule
