onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /top_2018/clk
add wave -noupdate -expand -group AXI_M -group {Write Address} /top_2018/u_vit_axi4_if/awaddr
add wave -noupdate -expand -group AXI_M -group {Write Address} /top_2018/u_vit_axi4_if/awburst
add wave -noupdate -expand -group AXI_M -group {Write Address} /top_2018/u_vit_axi4_if/awcache
add wave -noupdate -expand -group AXI_M -group {Write Address} /top_2018/u_vit_axi4_if/awid
add wave -noupdate -expand -group AXI_M -group {Write Address} /top_2018/u_vit_axi4_if/awlen
add wave -noupdate -expand -group AXI_M -group {Write Address} /top_2018/u_vit_axi4_if/awlock
add wave -noupdate -expand -group AXI_M -group {Write Address} /top_2018/u_vit_axi4_if/awprot
add wave -noupdate -expand -group AXI_M -group {Write Address} /top_2018/u_vit_axi4_if/awqos
add wave -noupdate -expand -group AXI_M -group {Write Address} /top_2018/u_vit_axi4_if/awready
add wave -noupdate -expand -group AXI_M -group {Write Address} /top_2018/u_vit_axi4_if/awregion
add wave -noupdate -expand -group AXI_M -group {Write Address} /top_2018/u_vit_axi4_if/awsize
add wave -noupdate -expand -group AXI_M -group {Write Address} /top_2018/u_vit_axi4_if/awuser
add wave -noupdate -expand -group AXI_M -group {Write Address} /top_2018/u_vit_axi4_if/awvalid
add wave -noupdate -expand -group AXI_M -group {Write Data} /top_2018/u_vit_axi4_if/wdata
add wave -noupdate -expand -group AXI_M -group {Write Data} /top_2018/u_vit_axi4_if/wlast
add wave -noupdate -expand -group AXI_M -group {Write Data} /top_2018/u_vit_axi4_if/wready
add wave -noupdate -expand -group AXI_M -group {Write Data} /top_2018/u_vit_axi4_if/wstrb
add wave -noupdate -expand -group AXI_M -group {Write Data} /top_2018/u_vit_axi4_if/wuser
add wave -noupdate -expand -group AXI_M -group {Write Data} /top_2018/u_vit_axi4_if/wvalid
add wave -noupdate -expand -group AXI_M -group {Write Response} /top_2018/u_vit_axi4_if/bid
add wave -noupdate -expand -group AXI_M -group {Write Response} /top_2018/u_vit_axi4_if/bready
add wave -noupdate -expand -group AXI_M -group {Write Response} /top_2018/u_vit_axi4_if/bresp
add wave -noupdate -expand -group AXI_M -group {Write Response} /top_2018/u_vit_axi4_if/buser
add wave -noupdate -expand -group AXI_M -group {Write Response} /top_2018/u_vit_axi4_if/bvalid
add wave -noupdate -expand -group AXI_M -group {Read Data} /top_2018/u_vit_axi4_if/rdata
add wave -noupdate -expand -group AXI_M -group {Read Data} /top_2018/u_vit_axi4_if/rid
add wave -noupdate -expand -group AXI_M -group {Read Data} /top_2018/u_vit_axi4_if/rlast
add wave -noupdate -expand -group AXI_M -group {Read Data} /top_2018/u_vit_axi4_if/rready
add wave -noupdate -expand -group AXI_M -group {Read Data} /top_2018/u_vit_axi4_if/rresp
add wave -noupdate -expand -group AXI_M -group {Read Data} /top_2018/u_vit_axi4_if/ruser
add wave -noupdate -expand -group AXI_M -group {Read Data} /top_2018/u_vit_axi4_if/rvalid
add wave -noupdate -expand -group AXI_M -group {Read Address} /top_2018/u_vit_axi4_if/araddr
add wave -noupdate -expand -group AXI_M -group {Read Address} /top_2018/u_vit_axi4_if/arburst
add wave -noupdate -expand -group AXI_M -group {Read Address} /top_2018/u_vit_axi4_if/arcache
add wave -noupdate -expand -group AXI_M -group {Read Address} /top_2018/u_vit_axi4_if/arid
add wave -noupdate -expand -group AXI_M -group {Read Address} /top_2018/u_vit_axi4_if/arlen
add wave -noupdate -expand -group AXI_M -group {Read Address} /top_2018/u_vit_axi4_if/arlock
add wave -noupdate -expand -group AXI_M -group {Read Address} /top_2018/u_vit_axi4_if/arprot
add wave -noupdate -expand -group AXI_M -group {Read Address} /top_2018/u_vit_axi4_if/arqos
add wave -noupdate -expand -group AXI_M -group {Read Address} /top_2018/u_vit_axi4_if/arready
add wave -noupdate -expand -group AXI_M -group {Read Address} /top_2018/u_vit_axi4_if/arregion
add wave -noupdate -expand -group AXI_M -group {Read Address} /top_2018/u_vit_axi4_if/arsize
add wave -noupdate -expand -group AXI_M -group {Read Address} /top_2018/u_vit_axi4_if/aruser
add wave -noupdate -expand -group AXI_M -group {Read Address} /top_2018/u_vit_axi4_if/arvalid
add wave -noupdate -group config_out -expand /top_2018/u_Accelerator_Top/u_accelerator/u_controller_top/ext_config
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_aclk
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_aresetn
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_awaddr
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_awlen
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_awsize
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_awburst
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_awlock
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_awcache
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_awprot
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_awvalid
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_awready
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_wdata
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_wstrb
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_wlast
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_wvalid
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_wready
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_bresp
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_bvalid
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_bready
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_araddr
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_arlen
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_arsize
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_arburst
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_arlock
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_arcache
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_arprot
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_arvalid
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_arready
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_rdata
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_rresp
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_rlast
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_rvalid
add wave -noupdate -group mem_crtl /top_2018/u_design_1_axi_bram_ctrl_0_0/s_axi_rready
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {1702548 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 222
configure wave -valuecolwidth 118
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
WaveRestoreZoom {293611 ps} {1805599 ps}
