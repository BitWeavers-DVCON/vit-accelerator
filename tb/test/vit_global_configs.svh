`include "test/ddr_agent/vit_ddr_configs.sv"

class vit_global_configs;

    bit [31:0]      mem_d_rd_start_addr_offset = 4096;
    bit [31:0]      vit_acc_base_addr = 32'h0;

    bit [31:0]      mem_d_rd_start_addr = WB_MEM_DEPTH;
    bit [31:0]      mem_d_wr_start_addr = WB_MEM_DEPTH + DATA_MEM_DEPTH;
    bit [31:0]      mem_b_start_addr = 32'd0;
    bit [31:0]      mem_w_start_addr = 32'd3074;

endclass

