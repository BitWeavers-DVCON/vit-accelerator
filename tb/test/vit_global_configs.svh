class vit_global_configs;

    bit [31:0]      vit_acc_base_addr = 32'h0;

    bit [31:0]      mem_d_rd_start_addr = 0;
    bit [31:0]      mem_d_wr_start_addr = 32'd8920578;
    bit [31:0]      mem_b_start_addr = 32'd4096;
    bit [31:0]      mem_w_start_addr = 32'd7170;

endclass

