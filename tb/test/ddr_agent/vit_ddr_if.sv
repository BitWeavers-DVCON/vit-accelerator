`timescale 1ns / 1ps

interface vit_ddr_if();

    `include "vit_ddr_configs.sv"

    logic   [MEM_ADDR_WIDTH-1:0]            ddr_mem_addr;
    logic                                   ddr_mem_clk;
    logic   [MEM_DATA_WIDTH-1:0]            ddr_mem_din;
    logic   [MEM_DATA_WIDTH-1:0]            ddr_mem_dout;
    logic                                   ddr_mem_en;
    logic                                   ddr_mem_rst;
    logic   [3:0]                           ddr_mem_we;


endinterface : vit_ddr_if