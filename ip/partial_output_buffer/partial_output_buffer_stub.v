// Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2018.1 (lin64) Build 2188600 Wed Apr  4 18:39:19 MDT 2018
// Date        : Sat Aug 17 17:19:10 2024
// Host        : msi-linux running 64-bit Debian GNU/Linux 12 (bookworm)
// Command     : write_verilog -force -mode synth_stub
//               /home/dakshina/Projects/DVCon/Repos/vit-accelerator/hw_2018/hw_2018.srcs/sources_1/ip/partial_output_buffer/partial_output_buffer_stub.v
// Design      : partial_output_buffer
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7k160tlffv676-2L
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* x_core_info = "blk_mem_gen_v8_4_1,Vivado 2018.1" *)
module partial_output_buffer(clka, ena, wea, addra, dina, clkb, enb, addrb, doutb)
/* synthesis syn_black_box black_box_pad_pin="clka,ena,wea[0:0],addra[9:0],dina[127:0],clkb,enb,addrb[9:0],doutb[127:0]" */;
  input clka;
  input ena;
  input [0:0]wea;
  input [9:0]addra;
  input [127:0]dina;
  input clkb;
  input enb;
  input [9:0]addrb;
  output [127:0]doutb;
endmodule
