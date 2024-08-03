onerror {resume}
quietly virtual signal -install /top/u_accelerator/axi_slave_0 { /top/u_accelerator/axi_slave_0/config_out[31:0]} data_0
quietly virtual signal -install /top/u_accelerator/axi_slave_0 { /top/u_accelerator/axi_slave_0/config_out[63:32]} data_1
quietly virtual signal -install /top/u_accelerator/axi_slave_0 { /top/u_accelerator/axi_slave_0/config_out[95:64]} data_2
quietly virtual signal -install /top/u_accelerator/axi_slave_0 { /top/u_accelerator/axi_slave_0/config_out[127:96]} data_3
quietly virtual signal -install /top/u_accelerator/axi_slave_0 { /top/u_accelerator/axi_slave_0/config_out[159:128]} data_4
quietly virtual signal -install /top/u_accelerator/axi_slave_0 { /top/u_accelerator/axi_slave_0/config_out[191:160]} data_5
quietly virtual signal -install /top/u_accelerator/axi_slave_0 { /top/u_accelerator/axi_slave_0/config_out[223:192]} data_6
quietly virtual signal -install /top/u_accelerator/axi_slave_0 { /top/u_accelerator/axi_slave_0/config_out[255:225]} data_7
quietly virtual signal -install /top/u_accelerator/axi_slave_0 { /top/u_accelerator/axi_slave_0/config_out[287:257]} data_8
quietly virtual signal -install /top/u_accelerator/axi_slave_0 { /top/u_accelerator/axi_slave_0/config_out[319:288]} data_9
quietly virtual signal -install /top/u_accelerator/axi_slave_0 { /top/u_accelerator/axi_slave_0/config_out[351:321]} data_10
quietly virtual signal -install /top/u_accelerator/axi_slave_0 { /top/u_accelerator/axi_slave_0/config_out[383:353]} data_11
quietly virtual signal -install /top/u_accelerator/axi_slave_0 { /top/u_accelerator/axi_slave_0/config_out[415:384]} data_12
quietly virtual signal -install /top/u_accelerator/axi_slave_0 { /top/u_accelerator/axi_slave_0/config_out[447:416]} data_13
quietly virtual signal -install /top/u_accelerator/axi_slave_0 { /top/u_accelerator/axi_slave_0/config_out[479:448]} data_14
quietly virtual signal -install /top/u_accelerator/axi_slave_0 { /top/u_accelerator/axi_slave_0/config_out[511:481]} data_15
quietly virtual signal -install /top/u_accelerator/axi_slave_0 { (context /top/u_accelerator/axi_slave_0 )&{ config_out[31:0] , config_out[63:32] , config_out[95:64] , config_out[127:96] , config_out[159:128] , config_out[191:160] , config_out[223:192] , config_out[255:225] , config_out[287:257] , config_out[319:288] , config_out[351:321] , config_out[383:353] , config_out[415:384] , config_out[447:416] , config_out[479:448] , config_out[511:481] }} config_
quietly virtual signal -install /top/u_accelerator/axi_slave_0 { /top/u_accelerator/axi_slave_0/config_out[511:480]} data_15001
quietly WaveActivateNextPane {} 0
add wave -noupdate /top/u_clock_gen/clk
add wave -noupdate /top/u_clock_gen/reset
add wave -noupdate -group AXI_M -expand -group {Write Address} /top/u_vit_axi4_if/awaddr
add wave -noupdate -group AXI_M -expand -group {Write Address} /top/u_vit_axi4_if/awburst
add wave -noupdate -group AXI_M -expand -group {Write Address} /top/u_vit_axi4_if/awcache
add wave -noupdate -group AXI_M -expand -group {Write Address} /top/u_vit_axi4_if/awid
add wave -noupdate -group AXI_M -expand -group {Write Address} /top/u_vit_axi4_if/awlen
add wave -noupdate -group AXI_M -expand -group {Write Address} /top/u_vit_axi4_if/awlock
add wave -noupdate -group AXI_M -expand -group {Write Address} /top/u_vit_axi4_if/awprot
add wave -noupdate -group AXI_M -expand -group {Write Address} /top/u_vit_axi4_if/awqos
add wave -noupdate -group AXI_M -expand -group {Write Address} /top/u_vit_axi4_if/awready
add wave -noupdate -group AXI_M -expand -group {Write Address} /top/u_vit_axi4_if/awregion
add wave -noupdate -group AXI_M -expand -group {Write Address} /top/u_vit_axi4_if/awsize
add wave -noupdate -group AXI_M -expand -group {Write Address} /top/u_vit_axi4_if/awuser
add wave -noupdate -group AXI_M -expand -group {Write Address} /top/u_vit_axi4_if/awvalid
add wave -noupdate -group AXI_M -group {Write Response} /top/u_vit_axi4_if/bid
add wave -noupdate -group AXI_M -group {Write Response} /top/u_vit_axi4_if/bready
add wave -noupdate -group AXI_M -group {Write Response} /top/u_vit_axi4_if/bresp
add wave -noupdate -group AXI_M -group {Write Response} /top/u_vit_axi4_if/buser
add wave -noupdate -group AXI_M -group {Write Response} /top/u_vit_axi4_if/bvalid
add wave -noupdate -group AXI_M -expand -group {Write Data} /top/u_vit_axi4_if/wdata
add wave -noupdate -group AXI_M -expand -group {Write Data} /top/u_vit_axi4_if/wlast
add wave -noupdate -group AXI_M -expand -group {Write Data} /top/u_vit_axi4_if/wready
add wave -noupdate -group AXI_M -expand -group {Write Data} /top/u_vit_axi4_if/wstrb
add wave -noupdate -group AXI_M -expand -group {Write Data} /top/u_vit_axi4_if/wuser
add wave -noupdate -group AXI_M -expand -group {Write Data} /top/u_vit_axi4_if/wvalid
add wave -noupdate -group AXI_M -group {Read Data} /top/u_vit_axi4_if/rdata
add wave -noupdate -group AXI_M -group {Read Data} /top/u_vit_axi4_if/rid
add wave -noupdate -group AXI_M -group {Read Data} /top/u_vit_axi4_if/rlast
add wave -noupdate -group AXI_M -group {Read Data} /top/u_vit_axi4_if/rready
add wave -noupdate -group AXI_M -group {Read Data} /top/u_vit_axi4_if/rresp
add wave -noupdate -group AXI_M -group {Read Data} /top/u_vit_axi4_if/ruser
add wave -noupdate -group AXI_M -group {Read Data} /top/u_vit_axi4_if/rvalid
add wave -noupdate -group AXI_M -group {Read Address} /top/u_vit_axi4_if/araddr
add wave -noupdate -group AXI_M -group {Read Address} /top/u_vit_axi4_if/arburst
add wave -noupdate -group AXI_M -group {Read Address} /top/u_vit_axi4_if/arcache
add wave -noupdate -group AXI_M -group {Read Address} /top/u_vit_axi4_if/arid
add wave -noupdate -group AXI_M -group {Read Address} /top/u_vit_axi4_if/arlen
add wave -noupdate -group AXI_M -group {Read Address} /top/u_vit_axi4_if/arlock
add wave -noupdate -group AXI_M -group {Read Address} /top/u_vit_axi4_if/arprot
add wave -noupdate -group AXI_M -group {Read Address} /top/u_vit_axi4_if/arqos
add wave -noupdate -group AXI_M -group {Read Address} /top/u_vit_axi4_if/arready
add wave -noupdate -group AXI_M -group {Read Address} /top/u_vit_axi4_if/arregion
add wave -noupdate -group AXI_M -group {Read Address} /top/u_vit_axi4_if/arsize
add wave -noupdate -group AXI_M -group {Read Address} /top/u_vit_axi4_if/aruser
add wave -noupdate -group AXI_M -group {Read Address} /top/u_vit_axi4_if/arvalid
add wave -noupdate -group config_out /top/u_accelerator/axi_slave_0/data_0
add wave -noupdate -group config_out /top/u_accelerator/axi_slave_0/data_1
add wave -noupdate -group config_out /top/u_accelerator/axi_slave_0/data_2
add wave -noupdate -group config_out /top/u_accelerator/axi_slave_0/data_3
add wave -noupdate -group config_out /top/u_accelerator/axi_slave_0/data_4
add wave -noupdate -group config_out /top/u_accelerator/axi_slave_0/data_5
add wave -noupdate -group config_out /top/u_accelerator/axi_slave_0/data_6
add wave -noupdate -group config_out /top/u_accelerator/axi_slave_0/data_7
add wave -noupdate -group config_out /top/u_accelerator/axi_slave_0/data_8
add wave -noupdate -group config_out /top/u_accelerator/axi_slave_0/data_9
add wave -noupdate -group config_out /top/u_accelerator/axi_slave_0/data_10
add wave -noupdate -group config_out /top/u_accelerator/axi_slave_0/data_11
add wave -noupdate -group config_out /top/u_accelerator/axi_slave_0/data_12
add wave -noupdate -group config_out /top/u_accelerator/axi_slave_0/data_13
add wave -noupdate -group config_out /top/u_accelerator/axi_slave_0/data_14
add wave -noupdate -group config_out /top/u_accelerator/axi_slave_0/data_15001
add wave -noupdate -group axi_lite_master /top/u_accelerator/axi_lite_master_0/data_in
add wave -noupdate -group axi_lite_master /top/u_accelerator/axi_lite_master_0/cdma_introut
add wave -noupdate -group axi_lite_master /top/u_accelerator/axi_lite_master_0/slave_ready
add wave -noupdate -group axi_lite_master /top/u_accelerator/axi_lite_master_0/m00_axi_init_axi_txn
add wave -noupdate -group axi_lite_master /top/u_accelerator/axi_lite_master_0/m00_axi_aclk
add wave -noupdate -group axi_lite_master /top/u_accelerator/axi_lite_master_0/m00_axi_aresetn
add wave -noupdate -group axi_lite_master /top/u_accelerator/axi_lite_master_0/m00_axi_awaddr
add wave -noupdate -group axi_lite_master /top/u_accelerator/axi_lite_master_0/m00_axi_awprot
add wave -noupdate -group axi_lite_master /top/u_accelerator/axi_lite_master_0/m00_axi_awvalid
add wave -noupdate -group axi_lite_master /top/u_accelerator/axi_lite_master_0/m00_axi_awready
add wave -noupdate -group axi_lite_master /top/u_accelerator/axi_lite_master_0/m00_axi_wdata
add wave -noupdate -group axi_lite_master /top/u_accelerator/axi_lite_master_0/m00_axi_wstrb
add wave -noupdate -group axi_lite_master /top/u_accelerator/axi_lite_master_0/m00_axi_wvalid
add wave -noupdate -group axi_lite_master /top/u_accelerator/axi_lite_master_0/m00_axi_wready
add wave -noupdate -group axi_lite_master /top/u_accelerator/axi_lite_master_0/m00_axi_bresp
add wave -noupdate -group axi_lite_master /top/u_accelerator/axi_lite_master_0/m00_axi_bvalid
add wave -noupdate -group axi_lite_master /top/u_accelerator/axi_lite_master_0/m00_axi_bready
add wave -noupdate -group axi_lite_master /top/u_accelerator/axi_lite_master_0/m00_axi_araddr
add wave -noupdate -group axi_lite_master /top/u_accelerator/axi_lite_master_0/m00_axi_arprot
add wave -noupdate -group axi_lite_master /top/u_accelerator/axi_lite_master_0/m00_axi_arvalid
add wave -noupdate -group axi_lite_master /top/u_accelerator/axi_lite_master_0/m00_axi_arready
add wave -noupdate -group axi_lite_master /top/u_accelerator/axi_lite_master_0/m00_axi_rdata
add wave -noupdate -group axi_lite_master /top/u_accelerator/axi_lite_master_0/m00_axi_rresp
add wave -noupdate -group axi_lite_master /top/u_accelerator/axi_lite_master_0/m00_axi_rvalid
add wave -noupdate -group axi_lite_master /top/u_accelerator/axi_lite_master_0/m00_axi_rready
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_aclk
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_aresetn
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_awaddr
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_awlen
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_awsize
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_awburst
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_awlock
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_awcache
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_awprot
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_awvalid
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_awready
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_wdata
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_wstrb
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_wlast
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_wvalid
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_wready
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_bresp
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_bvalid
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_bready
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_araddr
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_arlen
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_arsize
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_arburst
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_arlock
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_arcache
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_arprot
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_arvalid
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_arready
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_rdata
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_rresp
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_rlast
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_rvalid
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/s_axi_rready
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/bram_rst_a
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/bram_clk_a
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/bram_en_a
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/bram_we_a
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/bram_addr_a
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/bram_wrdata_a
add wave -noupdate -group data_bram_ctrl /top/u_accelerator/data_bram_ctrl/bram_rddata_a
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_aclk
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_aresetn
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_awaddr
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_awlen
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_awsize
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_awburst
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_awlock
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_awcache
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_awprot
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_awvalid
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_awready
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_wdata
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_wstrb
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_wlast
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_wvalid
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_wready
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_bresp
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_bvalid
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_bready
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_araddr
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_arlen
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_arsize
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_arburst
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_arlock
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_arcache
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_arprot
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_arvalid
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_arready
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_rdata
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_rresp
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_rlast
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_rvalid
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/s_axi_rready
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/bram_rst_a
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/bram_clk_a
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/bram_en_a
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/bram_we_a
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/bram_addr_a
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/bram_wrdata_a
add wave -noupdate -group mem_bram_ctrl /top/u_accelerator/mem_bram_ctrl/bram_rddata_a
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_aclk
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_aresetn
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_awaddr
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_awlen
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_awsize
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_awburst
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_awlock
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_awcache
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_awprot
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_awvalid
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_awready
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_wdata
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_wstrb
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_wlast
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_wvalid
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_wready
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_bresp
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_bvalid
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_bready
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_araddr
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_arlen
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_arsize
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_arburst
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_arlock
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_arcache
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_arprot
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_arvalid
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_arready
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_rdata
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_rresp
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_rlast
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_rvalid
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/s_axi_rready
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/bram_rst_a
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/bram_clk_a
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/bram_en_a
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/bram_we_a
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/bram_addr_a
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/bram_wrdata_a
add wave -noupdate -group weight_bram_ctrl /top/u_accelerator/weight_bram_ctrl/bram_rddata_a
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/i_clk
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/i_rstn
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/i_stall
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/i_config_valid
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/i_config
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/i_input_data
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/i_weights_data
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/o_new_in_vector
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/o_data_valid
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/o_ready
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/o_output_bram_addra
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/o_output_bram_dina
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/o_output_bram_ena
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/o_output_bram_wea
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/o_output_bram_addrb
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/i_output_bram_doutb
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/o_output_bram_enb
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/o_data_bram_rd_addr
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/o_data_bram_en
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/o_weights_bram_rd_addr
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/o_weights_bram_en
add wave -noupdate -group main_controller /top/u_accelerator/main_controller_0/clk
add wave -noupdate -group main_controller /top/u_accelerator/main_controller_0/rstn
add wave -noupdate -group main_controller /top/u_accelerator/main_controller_0/done
add wave -noupdate -group main_controller /top/u_accelerator/main_controller_0/ext_config
add wave -noupdate -group main_controller /top/u_accelerator/main_controller_0/postq_c_ready
add wave -noupdate -group main_controller /top/u_accelerator/main_controller_0/postq_c_valid
add wave -noupdate -group main_controller /top/u_accelerator/main_controller_0/postq_config
add wave -noupdate -group main_controller /top/u_accelerator/main_controller_0/mv_c_ready
add wave -noupdate -group main_controller /top/u_accelerator/main_controller_0/mv_comp_done
add wave -noupdate -group main_controller /top/u_accelerator/main_controller_0/mv_vector_done
add wave -noupdate -group main_controller /top/u_accelerator/main_controller_0/mv_c_valid
add wave -noupdate -group main_controller /top/u_accelerator/main_controller_0/mv_config
add wave -noupdate -group main_controller /top/u_accelerator/main_controller_0/mv_stall
add wave -noupdate -group main_controller /top/u_accelerator/main_controller_0/fetch_c_ready
add wave -noupdate -group main_controller /top/u_accelerator/main_controller_0/fetch_c_valid
add wave -noupdate -group main_controller /top/u_accelerator/main_controller_0/fetch_config
add wave -noupdate -group main_controller /top/u_accelerator/main_controller_0/copy_done
add wave -noupdate -group main_controller /top/u_accelerator/main_controller_0/copy_start
add wave -noupdate -group main_controller /top/u_accelerator/main_controller_0/copy_w_start_addr
add wave -noupdate -group main_controller /top/u_accelerator/main_controller_0/copy_p_start_addr
add wave -noupdate -group main_controller /top/u_accelerator/main_controller_0/copy_num_rows
add wave -noupdate -group main_controller /top/u_accelerator/main_controller_0/p_bram_rd_sel_mv
add wave -noupdate -group main_controller /top/u_accelerator/main_controller_0/p_bram_wr_sel_mv
add wave -noupdate -group main_controller /top/u_accelerator/main_controller_0/w_bram_rd_sel_mv
add wave -noupdate -group main_controller /top/u_accelerator/main_controller_0/d_bram_sel_mv
add wave -noupdate -group main_controller /top/u_accelerator/main_controller_0/w_byte_addra
add wave -noupdate -group main_controller /top/u_accelerator/main_controller_0/w_byte_ena
add wave -noupdate /top/u_accelerator/main_controller_0/inst/main_controller/state
add wave -noupdate /top/u_accelerator/main_controller_0/inst/main_controller/mv_comp_done
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {129540676 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {128357821 ps} {130422179 ps}
