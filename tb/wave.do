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
add wave -noupdate -expand -group AXI_M -expand -group {Write Address} /top/u_vit_axi4_if/awaddr
add wave -noupdate -expand -group AXI_M -expand -group {Write Address} /top/u_vit_axi4_if/awburst
add wave -noupdate -expand -group AXI_M -expand -group {Write Address} /top/u_vit_axi4_if/awcache
add wave -noupdate -expand -group AXI_M -expand -group {Write Address} /top/u_vit_axi4_if/awid
add wave -noupdate -expand -group AXI_M -expand -group {Write Address} /top/u_vit_axi4_if/awlen
add wave -noupdate -expand -group AXI_M -expand -group {Write Address} /top/u_vit_axi4_if/awlock
add wave -noupdate -expand -group AXI_M -expand -group {Write Address} /top/u_vit_axi4_if/awprot
add wave -noupdate -expand -group AXI_M -expand -group {Write Address} /top/u_vit_axi4_if/awqos
add wave -noupdate -expand -group AXI_M -expand -group {Write Address} /top/u_vit_axi4_if/awready
add wave -noupdate -expand -group AXI_M -expand -group {Write Address} /top/u_vit_axi4_if/awregion
add wave -noupdate -expand -group AXI_M -expand -group {Write Address} /top/u_vit_axi4_if/awsize
add wave -noupdate -expand -group AXI_M -expand -group {Write Address} /top/u_vit_axi4_if/awuser
add wave -noupdate -expand -group AXI_M -expand -group {Write Address} /top/u_vit_axi4_if/awvalid
add wave -noupdate -expand -group AXI_M -group {Write Response} /top/u_vit_axi4_if/bid
add wave -noupdate -expand -group AXI_M -group {Write Response} /top/u_vit_axi4_if/bready
add wave -noupdate -expand -group AXI_M -group {Write Response} /top/u_vit_axi4_if/bresp
add wave -noupdate -expand -group AXI_M -group {Write Response} /top/u_vit_axi4_if/buser
add wave -noupdate -expand -group AXI_M -group {Write Response} /top/u_vit_axi4_if/bvalid
add wave -noupdate -expand -group AXI_M -expand -group {Write Data} /top/u_vit_axi4_if/wdata
add wave -noupdate -expand -group AXI_M -expand -group {Write Data} /top/u_vit_axi4_if/wlast
add wave -noupdate -expand -group AXI_M -expand -group {Write Data} /top/u_vit_axi4_if/wready
add wave -noupdate -expand -group AXI_M -expand -group {Write Data} /top/u_vit_axi4_if/wstrb
add wave -noupdate -expand -group AXI_M -expand -group {Write Data} /top/u_vit_axi4_if/wuser
add wave -noupdate -expand -group AXI_M -expand -group {Write Data} /top/u_vit_axi4_if/wvalid
add wave -noupdate -expand -group AXI_M -group {Read Data} /top/u_vit_axi4_if/rdata
add wave -noupdate -expand -group AXI_M -group {Read Data} /top/u_vit_axi4_if/rid
add wave -noupdate -expand -group AXI_M -group {Read Data} /top/u_vit_axi4_if/rlast
add wave -noupdate -expand -group AXI_M -group {Read Data} /top/u_vit_axi4_if/rready
add wave -noupdate -expand -group AXI_M -group {Read Data} /top/u_vit_axi4_if/rresp
add wave -noupdate -expand -group AXI_M -group {Read Data} /top/u_vit_axi4_if/ruser
add wave -noupdate -expand -group AXI_M -group {Read Data} /top/u_vit_axi4_if/rvalid
add wave -noupdate -expand -group AXI_M -group {Read Address} /top/u_vit_axi4_if/araddr
add wave -noupdate -expand -group AXI_M -group {Read Address} /top/u_vit_axi4_if/arburst
add wave -noupdate -expand -group AXI_M -group {Read Address} /top/u_vit_axi4_if/arcache
add wave -noupdate -expand -group AXI_M -group {Read Address} /top/u_vit_axi4_if/arid
add wave -noupdate -expand -group AXI_M -group {Read Address} /top/u_vit_axi4_if/arlen
add wave -noupdate -expand -group AXI_M -group {Read Address} /top/u_vit_axi4_if/arlock
add wave -noupdate -expand -group AXI_M -group {Read Address} /top/u_vit_axi4_if/arprot
add wave -noupdate -expand -group AXI_M -group {Read Address} /top/u_vit_axi4_if/arqos
add wave -noupdate -expand -group AXI_M -group {Read Address} /top/u_vit_axi4_if/arready
add wave -noupdate -expand -group AXI_M -group {Read Address} /top/u_vit_axi4_if/arregion
add wave -noupdate -expand -group AXI_M -group {Read Address} /top/u_vit_axi4_if/arsize
add wave -noupdate -expand -group AXI_M -group {Read Address} /top/u_vit_axi4_if/aruser
add wave -noupdate -expand -group AXI_M -group {Read Address} /top/u_vit_axi4_if/arvalid
add wave -noupdate -expand -group config_out /top/u_accelerator/axi_slave_0/data_0
add wave -noupdate -expand -group config_out /top/u_accelerator/axi_slave_0/data_1
add wave -noupdate -expand -group config_out /top/u_accelerator/axi_slave_0/data_2
add wave -noupdate -expand -group config_out /top/u_accelerator/axi_slave_0/data_3
add wave -noupdate -expand -group config_out /top/u_accelerator/axi_slave_0/data_4
add wave -noupdate -expand -group config_out /top/u_accelerator/axi_slave_0/data_5
add wave -noupdate -expand -group config_out /top/u_accelerator/axi_slave_0/data_6
add wave -noupdate -expand -group config_out /top/u_accelerator/axi_slave_0/data_7
add wave -noupdate -expand -group config_out /top/u_accelerator/axi_slave_0/data_8
add wave -noupdate -expand -group config_out /top/u_accelerator/axi_slave_0/data_9
add wave -noupdate -expand -group config_out /top/u_accelerator/axi_slave_0/data_10
add wave -noupdate -expand -group config_out /top/u_accelerator/axi_slave_0/data_11
add wave -noupdate -expand -group config_out /top/u_accelerator/axi_slave_0/data_12
add wave -noupdate -expand -group config_out /top/u_accelerator/axi_slave_0/data_13
add wave -noupdate -expand -group config_out /top/u_accelerator/axi_slave_0/data_14
add wave -noupdate -expand -group config_out /top/u_accelerator/axi_slave_0/data_15001
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {3084973 ps} 0}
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
WaveRestoreZoom {2747209 ps} {3150147 ps}
