onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /top/clk_100MHz
add wave -noupdate /top/reset_rtl_0
add wave -noupdate /top/dut/clk_wiz/clk_out1
add wave -noupdate -group CDMA_AXI_LITE /top/dut/axi_lite_master_0/m00_axi_init_axi_txn
add wave -noupdate -group CDMA_AXI_LITE /top/dut/axi_lite_master_0/m00_axi_aclk
add wave -noupdate -group CDMA_AXI_LITE /top/dut/axi_lite_master_0/m00_axi_aresetn
add wave -noupdate -group CDMA_AXI_LITE -color Salmon /top/dut/axi_lite_master_0/m00_axi_awaddr
add wave -noupdate -group CDMA_AXI_LITE -color Salmon /top/dut/axi_lite_master_0/m00_axi_awprot
add wave -noupdate -group CDMA_AXI_LITE -color Salmon /top/dut/axi_lite_master_0/m00_axi_awvalid
add wave -noupdate -group CDMA_AXI_LITE -color Salmon /top/dut/axi_lite_master_0/m00_axi_awready
add wave -noupdate -group CDMA_AXI_LITE -color {Violet Red} /top/dut/axi_lite_master_0/m00_axi_wdata
add wave -noupdate -group CDMA_AXI_LITE -color {Violet Red} /top/dut/axi_lite_master_0/m00_axi_wstrb
add wave -noupdate -group CDMA_AXI_LITE -color {Violet Red} /top/dut/axi_lite_master_0/m00_axi_wvalid
add wave -noupdate -group CDMA_AXI_LITE -color {Violet Red} /top/dut/axi_lite_master_0/m00_axi_wready
add wave -noupdate -group CDMA_AXI_LITE /top/dut/axi_lite_master_0/m00_axi_bresp
add wave -noupdate -group CDMA_AXI_LITE /top/dut/axi_lite_master_0/m00_axi_bvalid
add wave -noupdate -group CDMA_AXI_LITE /top/dut/axi_lite_master_0/m00_axi_bready
add wave -noupdate -group CDMA_AXI_LITE -color Turquoise /top/dut/axi_lite_master_0/m00_axi_araddr
add wave -noupdate -group CDMA_AXI_LITE -color Turquoise /top/dut/axi_lite_master_0/m00_axi_arprot
add wave -noupdate -group CDMA_AXI_LITE -color Turquoise /top/dut/axi_lite_master_0/m00_axi_arvalid
add wave -noupdate -group CDMA_AXI_LITE -color Turquoise /top/dut/axi_lite_master_0/m00_axi_arready
add wave -noupdate -group CDMA_AXI_LITE -color {Medium Slate Blue} /top/dut/axi_lite_master_0/m00_axi_rdata
add wave -noupdate -group CDMA_AXI_LITE -color {Medium Slate Blue} /top/dut/axi_lite_master_0/m00_axi_rresp
add wave -noupdate -group CDMA_AXI_LITE -color {Medium Slate Blue} /top/dut/axi_lite_master_0/m00_axi_rvalid
add wave -noupdate -group CDMA_AXI_LITE -color {Medium Slate Blue} /top/dut/axi_lite_master_0/m00_axi_rready
add wave -noupdate -expand -group CDMA_AXI_M /top/dut/axi_cdma_0/m_axi_arready
add wave -noupdate -expand -group CDMA_AXI_M /top/dut/axi_cdma_0/m_axi_arvalid
add wave -noupdate -expand -group CDMA_AXI_M -color Salmon /top/dut/axi_cdma_0/m_axi_araddr
add wave -noupdate -expand -group CDMA_AXI_M -color Salmon /top/dut/axi_cdma_0/m_axi_arlen
add wave -noupdate -expand -group CDMA_AXI_M -color Salmon /top/dut/axi_cdma_0/m_axi_arsize
add wave -noupdate -expand -group CDMA_AXI_M -color Salmon /top/dut/axi_cdma_0/m_axi_arburst
add wave -noupdate -expand -group CDMA_AXI_M -color Salmon /top/dut/axi_cdma_0/m_axi_arprot
add wave -noupdate -expand -group CDMA_AXI_M -color Salmon /top/dut/axi_cdma_0/m_axi_arcache
add wave -noupdate -expand -group CDMA_AXI_M -color Green /top/dut/axi_cdma_0/m_axi_rready
add wave -noupdate -expand -group CDMA_AXI_M -color Green /top/dut/axi_cdma_0/m_axi_rvalid
add wave -noupdate -expand -group CDMA_AXI_M -color Green /top/dut/axi_cdma_0/m_axi_rdata
add wave -noupdate -expand -group CDMA_AXI_M -color Green /top/dut/axi_cdma_0/m_axi_rresp
add wave -noupdate -expand -group CDMA_AXI_M -color Green /top/dut/axi_cdma_0/m_axi_rlast
add wave -noupdate -expand -group CDMA_AXI_M -color {Medium Aquamarine} /top/dut/axi_cdma_0/m_axi_awready
add wave -noupdate -expand -group CDMA_AXI_M -color {Medium Aquamarine} /top/dut/axi_cdma_0/m_axi_awvalid
add wave -noupdate -expand -group CDMA_AXI_M -color {Medium Aquamarine} /top/dut/axi_cdma_0/m_axi_awaddr
add wave -noupdate -expand -group CDMA_AXI_M -color {Medium Aquamarine} /top/dut/axi_cdma_0/m_axi_awlen
add wave -noupdate -expand -group CDMA_AXI_M -color {Medium Aquamarine} /top/dut/axi_cdma_0/m_axi_awsize
add wave -noupdate -expand -group CDMA_AXI_M -color {Medium Aquamarine} /top/dut/axi_cdma_0/m_axi_awburst
add wave -noupdate -expand -group CDMA_AXI_M -color {Medium Aquamarine} /top/dut/axi_cdma_0/m_axi_awprot
add wave -noupdate -expand -group CDMA_AXI_M -color {Medium Aquamarine} /top/dut/axi_cdma_0/m_axi_awcache
add wave -noupdate -expand -group CDMA_AXI_M -color Magenta /top/dut/axi_cdma_0/m_axi_wready
add wave -noupdate -expand -group CDMA_AXI_M -color Magenta /top/dut/axi_cdma_0/m_axi_wvalid
add wave -noupdate -expand -group CDMA_AXI_M -color Magenta /top/dut/axi_cdma_0/m_axi_wdata
add wave -noupdate -expand -group CDMA_AXI_M -color Magenta /top/dut/axi_cdma_0/m_axi_wstrb
add wave -noupdate -expand -group CDMA_AXI_M -color Magenta /top/dut/axi_cdma_0/m_axi_wlast
add wave -noupdate -expand -group CDMA_AXI_M /top/dut/axi_cdma_0/m_axi_bready
add wave -noupdate -expand -group CDMA_AXI_M /top/dut/axi_cdma_0/m_axi_bvalid
add wave -noupdate -expand -group CDMA_AXI_M /top/dut/axi_cdma_0/m_axi_bresp
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {1478301 ps} 0}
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
WaveRestoreZoom {1464179 ps} {1779179 ps}
