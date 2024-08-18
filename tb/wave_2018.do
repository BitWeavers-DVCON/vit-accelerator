onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /top_2018/clk
add wave -noupdate -group AXI_M -expand -group {Write Address} /top_2018/u_vit_axi4_if/awaddr
add wave -noupdate -group AXI_M -expand -group {Write Address} /top_2018/u_vit_axi4_if/awburst
add wave -noupdate -group AXI_M -expand -group {Write Address} /top_2018/u_vit_axi4_if/awcache
add wave -noupdate -group AXI_M -expand -group {Write Address} /top_2018/u_vit_axi4_if/awid
add wave -noupdate -group AXI_M -expand -group {Write Address} /top_2018/u_vit_axi4_if/awlen
add wave -noupdate -group AXI_M -expand -group {Write Address} /top_2018/u_vit_axi4_if/awlock
add wave -noupdate -group AXI_M -expand -group {Write Address} /top_2018/u_vit_axi4_if/awprot
add wave -noupdate -group AXI_M -expand -group {Write Address} /top_2018/u_vit_axi4_if/awqos
add wave -noupdate -group AXI_M -expand -group {Write Address} /top_2018/u_vit_axi4_if/awready
add wave -noupdate -group AXI_M -expand -group {Write Address} /top_2018/u_vit_axi4_if/awregion
add wave -noupdate -group AXI_M -expand -group {Write Address} /top_2018/u_vit_axi4_if/awsize
add wave -noupdate -group AXI_M -expand -group {Write Address} /top_2018/u_vit_axi4_if/awuser
add wave -noupdate -group AXI_M -expand -group {Write Address} /top_2018/u_vit_axi4_if/awvalid
add wave -noupdate -group AXI_M -expand -group {Write Data} /top_2018/u_vit_axi4_if/wdata
add wave -noupdate -group AXI_M -expand -group {Write Data} /top_2018/u_vit_axi4_if/wlast
add wave -noupdate -group AXI_M -expand -group {Write Data} /top_2018/u_vit_axi4_if/wready
add wave -noupdate -group AXI_M -expand -group {Write Data} /top_2018/u_vit_axi4_if/wstrb
add wave -noupdate -group AXI_M -expand -group {Write Data} /top_2018/u_vit_axi4_if/wuser
add wave -noupdate -group AXI_M -expand -group {Write Data} /top_2018/u_vit_axi4_if/wvalid
add wave -noupdate -group AXI_M -expand -group {Write Response} /top_2018/u_vit_axi4_if/bid
add wave -noupdate -group AXI_M -expand -group {Write Response} /top_2018/u_vit_axi4_if/bready
add wave -noupdate -group AXI_M -expand -group {Write Response} /top_2018/u_vit_axi4_if/bresp
add wave -noupdate -group AXI_M -expand -group {Write Response} /top_2018/u_vit_axi4_if/buser
add wave -noupdate -group AXI_M -expand -group {Write Response} /top_2018/u_vit_axi4_if/bvalid
add wave -noupdate -group AXI_M -group {Read Data} /top_2018/u_vit_axi4_if/rdata
add wave -noupdate -group AXI_M -group {Read Data} /top_2018/u_vit_axi4_if/rid
add wave -noupdate -group AXI_M -group {Read Data} /top_2018/u_vit_axi4_if/rlast
add wave -noupdate -group AXI_M -group {Read Data} /top_2018/u_vit_axi4_if/rready
add wave -noupdate -group AXI_M -group {Read Data} /top_2018/u_vit_axi4_if/rresp
add wave -noupdate -group AXI_M -group {Read Data} /top_2018/u_vit_axi4_if/ruser
add wave -noupdate -group AXI_M -group {Read Data} /top_2018/u_vit_axi4_if/rvalid
add wave -noupdate -group AXI_M -group {Read Address} /top_2018/u_vit_axi4_if/araddr
add wave -noupdate -group AXI_M -group {Read Address} /top_2018/u_vit_axi4_if/arburst
add wave -noupdate -group AXI_M -group {Read Address} /top_2018/u_vit_axi4_if/arcache
add wave -noupdate -group AXI_M -group {Read Address} /top_2018/u_vit_axi4_if/arid
add wave -noupdate -group AXI_M -group {Read Address} /top_2018/u_vit_axi4_if/arlen
add wave -noupdate -group AXI_M -group {Read Address} /top_2018/u_vit_axi4_if/arlock
add wave -noupdate -group AXI_M -group {Read Address} /top_2018/u_vit_axi4_if/arprot
add wave -noupdate -group AXI_M -group {Read Address} /top_2018/u_vit_axi4_if/arqos
add wave -noupdate -group AXI_M -group {Read Address} /top_2018/u_vit_axi4_if/arready
add wave -noupdate -group AXI_M -group {Read Address} /top_2018/u_vit_axi4_if/arregion
add wave -noupdate -group AXI_M -group {Read Address} /top_2018/u_vit_axi4_if/arsize
add wave -noupdate -group AXI_M -group {Read Address} /top_2018/u_vit_axi4_if/aruser
add wave -noupdate -group AXI_M -group {Read Address} /top_2018/u_vit_axi4_if/arvalid
add wave -noupdate -group config_out -expand /top_2018/u_accelerator/u_controller_top/ext_config
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/clk
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/rstn
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/done
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/ext_config
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/postq_c_ready
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/postq_c_valid
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/postq_config
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/mv_c_ready
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/mv_comp_done
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/mv_vector_done
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/mv_c_valid
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/mv_config
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/mv_stall
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/fetch_c_ready
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/fetch_c_valid
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/fetch_config
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/copy_done
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/copy_start
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/copy_w_start_addr
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/copy_p_start_addr
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/copy_num_rows
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/p_bram_rd_sel_mv
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/p_bram_wr_sel_mv
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/w_bram_rd_sel_mv
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/d_bram_sel_mv
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/w_byte_addra
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/w_byte_ena
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/d_rd_start_addr
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/d_wr_start_addr
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/w_start_addr
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/p_start_addr
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/d_rd_base
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/d_wr_base
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/w_base
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/p_base
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/mem_w_base
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/start
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/mem_d_rd_start_addr
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/mem_d_wr_start_addr
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/mem_b_start_addr
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/in_counter
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/dense_idx
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/weight_left_counter
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/fetch_weight_bytes
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/fetch_weight_start
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/fetch_weight_start_prev
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/fetch_prev_valid
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/copy_bias_done
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/w_read_pointer
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/w_write_pointer
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/w_block_size_log
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/state
add wave -noupdate -group main_ctrl /top_2018/u_accelerator/u_controller_top/main_controller/next_state
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/data_in
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/cdma_introut
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/slave_ready
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/INIT_AXI_TXN
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/M_AXI_ACLK
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/M_AXI_ARESETN
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/M_AXI_AWADDR
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/M_AXI_AWPROT
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/M_AXI_AWVALID
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/M_AXI_AWREADY
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/M_AXI_WDATA
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/M_AXI_WSTRB
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/M_AXI_WVALID
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/M_AXI_WREADY
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/M_AXI_BRESP
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/M_AXI_BVALID
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/M_AXI_BREADY
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/M_AXI_ARADDR
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/M_AXI_ARPROT
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/M_AXI_ARVALID
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/M_AXI_ARREADY
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/M_AXI_RDATA
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/M_AXI_RRESP
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/M_AXI_RVALID
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/M_AXI_RREADY
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/data_in_saved
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/addr_offset
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/data_offset
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/mst_exec_state
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/axi_awvalid
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/axi_wvalid
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/axi_arvalid
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/axi_rready
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/axi_bready
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/axi_awaddr
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/axi_wdata
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/axi_araddr
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/start_single_write
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/start_single_read
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/write_issued
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/read_issued
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/writes_done
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/reads_done
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/write_index
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/read_index
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/expected_rdata
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/read_mismatch
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/last_write
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/last_read
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/init_txn_ff
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/init_txn_ff2
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/init_txn_edge
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/init_txn_pulse
add wave -noupdate -group axi_lite_master /top_2018/u_accelerator/u_axi_lite_master_v1_0/axi_lite_master_v1_0_M00_AXI_inst/wait_count
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_awaddr
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_awlen
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_awsize
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_awburst
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_awlock
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_awcache
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_awprot
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_awqos
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_awvalid
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_awready
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_wdata
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_wstrb
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_wlast
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_wvalid
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_wready
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_bresp
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_bvalid
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_bready
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_araddr
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_arlen
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_arsize
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_arburst
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_arlock
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_arcache
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_arprot
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_arqos
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_arvalid
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_arready
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_rdata
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_rresp
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_rlast
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_rvalid
add wave -noupdate -group cdma_in /top_2018/u_accelerator/u_axi_crossbar_0/s_axi_rready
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
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_aclk
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_aresetn
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_awaddr
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_awlen
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_awsize
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_awburst
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_awlock
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_awcache
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_awprot
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_awvalid
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_awready
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_wdata
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_wstrb
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_wlast
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_wvalid
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_wready
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_bresp
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_bvalid
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_bready
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_araddr
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_arlen
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_arsize
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_arburst
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_arlock
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_arcache
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_arprot
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_arvalid
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_arready
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_rdata
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_rresp
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_rlast
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_rvalid
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/s_axi_rready
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/bram_rst_a
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/bram_clk_a
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/bram_en_a
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/bram_we_a
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/bram_addr_a
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/bram_wrdata_a
add wave -noupdate -group data_ctrl /top_2018/u_accelerator/u_data_bram_ctrl/bram_rddata_a
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_aclk
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_aresetn
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_awaddr
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_awlen
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_awsize
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_awburst
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_awlock
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_awcache
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_awprot
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_awvalid
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_awready
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_wdata
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_wstrb
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_wlast
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_wvalid
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_wready
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_bresp
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_bvalid
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_bready
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_araddr
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_arlen
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_arsize
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_arburst
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_arlock
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_arcache
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_arprot
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_arvalid
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_arready
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_rdata
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_rresp
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_rlast
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_rvalid
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/s_axi_rready
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/bram_rst_a
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/bram_clk_a
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/bram_en_a
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/bram_we_a
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/bram_addr_a
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/bram_wrdata_a
add wave -noupdate -group weight_ctrl /top_2018/u_accelerator/u_weight_bram_ctrl/bram_rddata_a
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {3081412 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 222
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
WaveRestoreZoom {29025 ps} {12219525 ps}
