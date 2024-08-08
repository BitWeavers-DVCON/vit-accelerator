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
quietly virtual function -install /top/u_accelerator/mv_multiplier_0/inst/accumulator -env /top/u_accelerator/mv_multiplier_0/inst/accumulator { &{/top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[31], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[30], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[29], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[28], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[27], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[26], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[25], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[24], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[23], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[22], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[21], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[20], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[19], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[18], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[17], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[16], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[15], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[14], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[13], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[12], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[11], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[10], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[9], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[8], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[7], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[6], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[5], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[4], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[3], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[2], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[1], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[0] }} bram_din_1
quietly virtual function -install /top/u_accelerator/mv_multiplier_0/inst/accumulator -env /top/u_accelerator/mv_multiplier_0/inst/accumulator { &{/top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[63], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[62], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[61], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[60], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[59], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[58], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[57], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[56], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[55], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[54], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[53], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[52], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[51], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[50], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[49], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[48], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[47], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[46], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[45], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[44], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[43], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[42], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[41], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[40], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[39], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[38], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[37], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[36], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[35], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[34], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[33], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[32] }} bram_din_2
quietly virtual function -install /top/u_accelerator/mv_multiplier_0/inst/accumulator -env /top/u_accelerator/mv_multiplier_0/inst/accumulator { &{/top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[95], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[94], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[93], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[92], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[91], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[90], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[89], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[88], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[87], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[86], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[85], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[84], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[83], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[82], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[81], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[80], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[79], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[78], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[77], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[76], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[75], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[74], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[73], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[72], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[71], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[70], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[69], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[68], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[67], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[66], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[65], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[64] }} bram_din_3
quietly virtual function -install /top/u_accelerator/mv_multiplier_0/inst/accumulator -env /top/u_accelerator/mv_multiplier_0/inst/accumulator { &{/top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[127], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[126], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[125], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[124], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[123], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[122], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[121], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[120], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[119], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[118], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[117], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[116], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[115], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[114], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[113], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[112], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[111], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[110], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[109], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[108], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[107], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[106], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[105], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[104], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[103], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[102], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[101], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[100], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[99], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[98], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[97], /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina[96] }} bram_din_4
quietly WaveActivateNextPane {} 0
add wave -noupdate /top/u_clock_gen/clk
add wave -noupdate /top/u_clock_gen/reset
add wave -noupdate -group AXI_M -group {Write Address} /top/u_vit_axi4_if/awaddr
add wave -noupdate -group AXI_M -group {Write Address} /top/u_vit_axi4_if/awburst
add wave -noupdate -group AXI_M -group {Write Address} /top/u_vit_axi4_if/awcache
add wave -noupdate -group AXI_M -group {Write Address} /top/u_vit_axi4_if/awid
add wave -noupdate -group AXI_M -group {Write Address} /top/u_vit_axi4_if/awlen
add wave -noupdate -group AXI_M -group {Write Address} /top/u_vit_axi4_if/awlock
add wave -noupdate -group AXI_M -group {Write Address} /top/u_vit_axi4_if/awprot
add wave -noupdate -group AXI_M -group {Write Address} /top/u_vit_axi4_if/awqos
add wave -noupdate -group AXI_M -group {Write Address} /top/u_vit_axi4_if/awready
add wave -noupdate -group AXI_M -group {Write Address} /top/u_vit_axi4_if/awregion
add wave -noupdate -group AXI_M -group {Write Address} /top/u_vit_axi4_if/awsize
add wave -noupdate -group AXI_M -group {Write Address} /top/u_vit_axi4_if/awuser
add wave -noupdate -group AXI_M -group {Write Address} /top/u_vit_axi4_if/awvalid
add wave -noupdate -group AXI_M -group {Write Response} /top/u_vit_axi4_if/bid
add wave -noupdate -group AXI_M -group {Write Response} /top/u_vit_axi4_if/bready
add wave -noupdate -group AXI_M -group {Write Response} /top/u_vit_axi4_if/bresp
add wave -noupdate -group AXI_M -group {Write Response} /top/u_vit_axi4_if/buser
add wave -noupdate -group AXI_M -group {Write Response} /top/u_vit_axi4_if/bvalid
add wave -noupdate -group AXI_M -group {Write Data} /top/u_vit_axi4_if/wdata
add wave -noupdate -group AXI_M -group {Write Data} /top/u_vit_axi4_if/wlast
add wave -noupdate -group AXI_M -group {Write Data} /top/u_vit_axi4_if/wready
add wave -noupdate -group AXI_M -group {Write Data} /top/u_vit_axi4_if/wstrb
add wave -noupdate -group AXI_M -group {Write Data} /top/u_vit_axi4_if/wuser
add wave -noupdate -group AXI_M -group {Write Data} /top/u_vit_axi4_if/wvalid
add wave -noupdate -group AXI_M -expand -group {Read Data} /top/u_vit_axi4_if/rdata
add wave -noupdate -group AXI_M -expand -group {Read Data} /top/u_vit_axi4_if/rid
add wave -noupdate -group AXI_M -expand -group {Read Data} /top/u_vit_axi4_if/rlast
add wave -noupdate -group AXI_M -expand -group {Read Data} /top/u_vit_axi4_if/rready
add wave -noupdate -group AXI_M -expand -group {Read Data} /top/u_vit_axi4_if/rresp
add wave -noupdate -group AXI_M -expand -group {Read Data} /top/u_vit_axi4_if/ruser
add wave -noupdate -group AXI_M -expand -group {Read Data} /top/u_vit_axi4_if/rvalid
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
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/inst/vector_mult_res
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/inst/vector_mult_res_valid
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/inst/vector_data_valid
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/inst/load_vector
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/inst/data
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/inst/tmp_base_addr
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/inst/tmp_output_bram_addra
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/inst/tmp_output_bram_addrb
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/inst/num_in_vector_blocks
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/inst/output_vector_len
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/inst/q_z_data
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/inst/q_z_weight
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/inst/vector_data_valid_qout
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/inst/load_vector_qout
add wave -noupdate -group mv_multiplier /top/u_accelerator/mv_multiplier_0/inst/data_qout
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/i_clk
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/i_rstn
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/i_data_valid
add wave -noupdate -group mv_mult_acc -radix decimal -radixshowbase 0 /top/u_accelerator/mv_multiplier_0/inst/accumulator/i_data
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/i_num_in_vector_blocks
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/i_output_vector_len
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_data_valid
add wave -noupdate -group mv_mult_acc -radix unsigned -radixshowbase 0 /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_addra
add wave -noupdate -group mv_mult_acc -color Gold -radix decimal -radixshowbase 0 /top/u_accelerator/mv_multiplier_0/inst/accumulator/bram_din_1
add wave -noupdate -group mv_mult_acc -color Gold -radix decimal -radixshowbase 0 /top/u_accelerator/mv_multiplier_0/inst/accumulator/bram_din_2
add wave -noupdate -group mv_mult_acc -color Gold -radix decimal -radixshowbase 0 /top/u_accelerator/mv_multiplier_0/inst/accumulator/bram_din_3
add wave -noupdate -group mv_mult_acc -color Gold -radix decimal -radixshowbase 0 /top/u_accelerator/mv_multiplier_0/inst/accumulator/bram_din_4
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_dina
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_ena
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_wea
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_addrb
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/i_bram_doutb
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/o_bram_enb
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/out_reg_pos_count
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/cycle_count
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/fetch_bram_addr
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/fetch_input_data
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/fetch_bram_en
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/fetch_cycle_count
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/acc_bram_addr
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/acc_input_data
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/acc_bram_en
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/acc_cycle_count
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/wait_bram_addr
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/wait_input_data
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/wait_bram_en
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/wait_cycle_count
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/wb_bram_addr
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/wb_input_data
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/wb_bram_en
add wave -noupdate -group mv_mult_acc /top/u_accelerator/mv_multiplier_0/inst/accumulator/wb_cycle_count
add wave -noupdate -group mv_mult_acc -radix decimal -radixshowbase 0 /top/u_accelerator/mv_multiplier_0/inst/accumulator/new_value
add wave -noupdate -group vec_mult /top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/i_clk
add wave -noupdate -group vec_mult /top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/i_rstn
add wave -noupdate -group vec_mult /top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/i_load_vector
add wave -noupdate -group vec_mult /top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/i_data_valid
add wave -noupdate -group vec_mult /top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/i_data
add wave -noupdate -group vec_mult /top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data_valid
add wave -noupdate -group vec_mult -radix decimal -childformat {{{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[31]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[30]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[29]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[28]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[27]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[26]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[25]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[24]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[23]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[22]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[21]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[20]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[19]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[18]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[17]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[16]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[15]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[14]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[13]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[12]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[11]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[10]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[9]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[8]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[7]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[6]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[5]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[4]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[3]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[2]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[1]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[0]} -radix decimal}} -radixshowbase 0 -subitemconfig {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[31]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[30]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[29]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[28]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[27]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[26]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[25]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[24]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[23]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[22]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[21]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[20]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[19]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[18]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[17]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[16]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[15]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[14]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[13]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[12]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[11]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[10]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[9]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[8]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[7]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[6]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[5]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[4]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[3]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[2]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[1]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data[0]} {-height 17 -radix decimal -radixshowbase 0}} /top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/o_data
add wave -noupdate -group vec_mult -radix decimal -radixshowbase 0 /top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/vector_data
add wave -noupdate -group vec_mult -radix decimal -childformat {{{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[63]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[62]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[61]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[60]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[59]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[58]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[57]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[56]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[55]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[54]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[53]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[52]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[51]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[50]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[49]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[48]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[47]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[46]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[45]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[44]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[43]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[42]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[41]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[40]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[39]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[38]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[37]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[36]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[35]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[34]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[33]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[32]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[31]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[30]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[29]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[28]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[27]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[26]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[25]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[24]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[23]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[22]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[21]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[20]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[19]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[18]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[17]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[16]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[15]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[14]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[13]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[12]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[11]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[10]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[9]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[8]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[7]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[6]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[5]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[4]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[3]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[2]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[1]} -radix decimal} {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[0]} -radix decimal}} -radixshowbase 0 -subitemconfig {{/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[63]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[62]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[61]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[60]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[59]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[58]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[57]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[56]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[55]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[54]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[53]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[52]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[51]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[50]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[49]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[48]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[47]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[46]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[45]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[44]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[43]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[42]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[41]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[40]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[39]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[38]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[37]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[36]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[35]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[34]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[33]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[32]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[31]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[30]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[29]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[28]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[27]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[26]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[25]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[24]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[23]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[22]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[21]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[20]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[19]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[18]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[17]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[16]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[15]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[14]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[13]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[12]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[11]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[10]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[9]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[8]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[7]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[6]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[5]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[4]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[3]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[2]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[1]} {-height 17 -radix decimal -radixshowbase 0} {/top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data[0]} {-height 17 -radix decimal -radixshowbase 0}} /top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/weight_data
add wave -noupdate -group vec_mult /top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/element_multiply_hold
add wave -noupdate -group vec_mult /top/u_accelerator/mv_multiplier_0/inst/vector_multiplier/valid_buffer
add wave -noupdate -group mv_pre_quant /top/u_accelerator/mv_multiplier_0/inst/pre_quant/clk
add wave -noupdate -group mv_pre_quant /top/u_accelerator/mv_multiplier_0/inst/pre_quant/rstn
add wave -noupdate -group mv_pre_quant /top/u_accelerator/mv_multiplier_0/inst/pre_quant/i_load_vector
add wave -noupdate -group mv_pre_quant /top/u_accelerator/mv_multiplier_0/inst/pre_quant/i_data_valid
add wave -noupdate -group mv_pre_quant -radix decimal -radixshowbase 0 /top/u_accelerator/mv_multiplier_0/inst/pre_quant/i_data
add wave -noupdate -group mv_pre_quant -radix decimal -radixshowbase 0 /top/u_accelerator/mv_multiplier_0/inst/pre_quant/z_vector
add wave -noupdate -group mv_pre_quant -radix decimal -radixshowbase 0 /top/u_accelerator/mv_multiplier_0/inst/pre_quant/z_weight
add wave -noupdate -group mv_pre_quant /top/u_accelerator/mv_multiplier_0/inst/pre_quant/o_data_valid
add wave -noupdate -group mv_pre_quant /top/u_accelerator/mv_multiplier_0/inst/pre_quant/o_load_vector
add wave -noupdate -group mv_pre_quant -radix decimal -radixshowbase 0 /top/u_accelerator/mv_multiplier_0/inst/pre_quant/o_data
add wave -noupdate -group mv_pre_quant -radix decimal -radixshowbase 0 /top/u_accelerator/mv_multiplier_0/inst/pre_quant/z_current
add wave -noupdate -group mv_pre_quant -radix decimal -radixshowbase 0 /top/u_accelerator/mv_multiplier_0/inst/pre_quant/sub_data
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
add wave -noupdate /top/ddr_memory/din
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/clk
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/rstn
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/d_addr
add wave -noupdate -group post_quant -radix decimal -radixshowbase 0 /top/u_accelerator/post_quantization_0/inst/d_din
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/d_en
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/o_addr
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/o_dout
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/o_we
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/o_en
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/ready_out
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/valid_in
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/config_in
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/in_counter
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/out_counter
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/total_vector_len
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/out_write_counter
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/d_base
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/n_rows
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/o_base
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/out_n_rows
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/relu_en
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/valid_pattern
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/d_valid_in
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/d_valid_out
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/q_m
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/q_n
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/q_z
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/in_counter_done
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/out_counter_done
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/o_data
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/state
add wave -noupdate -group post_quant /top/u_accelerator/post_quantization_0/inst/next_state
add wave -noupdate -expand -group ddr /top/u_vit_ddr_if/ddr_mem_addr
add wave -noupdate -expand -group ddr /top/u_vit_ddr_if/ddr_mem_clk
add wave -noupdate -expand -group ddr /top/u_vit_ddr_if/ddr_mem_din
add wave -noupdate -expand -group ddr /top/u_vit_ddr_if/ddr_mem_dout
add wave -noupdate -expand -group ddr /top/u_vit_ddr_if/ddr_mem_en
add wave -noupdate -expand -group ddr /top/u_vit_ddr_if/ddr_mem_rst
add wave -noupdate -expand -group ddr /top/u_vit_ddr_if/ddr_mem_we
add wave -noupdate -group partial_buff /top/u_accelerator/partial_output_buffer/clka
add wave -noupdate -group partial_buff /top/u_accelerator/partial_output_buffer/ena
add wave -noupdate -group partial_buff /top/u_accelerator/partial_output_buffer/wea
add wave -noupdate -group partial_buff /top/u_accelerator/partial_output_buffer/addra
add wave -noupdate -group partial_buff /top/u_accelerator/partial_output_buffer/dina
add wave -noupdate -group partial_buff /top/u_accelerator/partial_output_buffer/clkb
add wave -noupdate -group partial_buff /top/u_accelerator/partial_output_buffer/enb
add wave -noupdate -group partial_buff /top/u_accelerator/partial_output_buffer/addrb
add wave -noupdate -group partial_buff /top/u_accelerator/partial_output_buffer/doutb
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {1614121 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 188
configure wave -valuecolwidth 73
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
WaveRestoreZoom {178963 ps} {75343213 ps}
