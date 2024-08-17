`timescale 1ns / 1ps

module top_2018();
    import vit_test_pkg::*;
    import uvm_pkg::*;

    `include "test/ddr_agent/vit_ddr_configs.sv"

    logic                   clk;
    logic                   reset;

    vit_ddr_if u_vit_ddr_if ();

    memory_sim #(
        .DATA_WIDTH(MEM_DATA_WIDTH),
        .DEPTH(MEM_DEPTH),
        .WB_MEM_DEPTH(WB_MEM_DEPTH),
        .DATA_MEM_DEPTH(DATA_MEM_DEPTH),
        .WB_FILE(WB_FILE),
        .DATA_FILE(DATA_FILE)
    ) ddr_memory (
        .byte_addr(u_vit_ddr_if.ddr_mem_addr),
        .clk(u_vit_ddr_if.ddr_mem_clk),
        .rst(u_vit_ddr_if.ddr_mem_rst),
        .en(u_vit_ddr_if.ddr_mem_en),
        .we(u_vit_ddr_if.ddr_mem_we[0]),
        .din(u_vit_ddr_if.ddr_mem_din),
        .dout(u_vit_ddr_if.ddr_mem_dout)
    );

    clock_gen u_clock_gen (
        .clk(clk),
        .reset(reset)
    );

    vit_axi4_if u_vit_axi4_if (
        .clk  (clk),
        .reset(reset)
    );

    accelerator u_accelerator (
        .ap_clk               (clk),
        // .ap_local_block       (),
        .ap_rst_n             (~reset),
        // .interrupt            (),
        // .m_axi_gmem_ARADDR    (m_axi_gmem_ARADDR),
        // .m_axi_gmem_ARBURST   (m_axi_gmem_ARBURST),
        // .m_axi_gmem_ARCACHE   (m_axi_gmem_ARCACHE),
        // .m_axi_gmem_ARID      (m_axi_gmem_ARID),
        // .m_axi_gmem_ARLEN     (m_axi_gmem_ARLEN),
        // .m_axi_gmem_ARLOCK    (m_axi_gmem_ARLOCK),
        // .m_axi_gmem_ARPROT    (m_axi_gmem_ARPROT),
        // .m_axi_gmem_ARQOS     (m_axi_gmem_ARQOS),
        // .m_axi_gmem_ARREADY   (m_axi_gmem_ARREADY),
        // .m_axi_gmem_ARREGION  (m_axi_gmem_ARREGION),
        // .m_axi_gmem_ARSIZE    (m_axi_gmem_ARSIZE),
        // .m_axi_gmem_ARUSER    (m_axi_gmem_ARUSER),
        // .m_axi_gmem_ARVALID   (m_axi_gmem_ARVALID),
        // .m_axi_gmem_AWADDR    (m_axi_gmem_AWADDR),
        // .m_axi_gmem_AWBURST   (m_axi_gmem_AWBURST),
        // .m_axi_gmem_AWCACHE   (m_axi_gmem_AWCACHE),
        // .m_axi_gmem_AWID      (m_axi_gmem_AWID),
        // .m_axi_gmem_AWLEN     (m_axi_gmem_AWLEN),
        // .m_axi_gmem_AWLOCK    (m_axi_gmem_AWLOCK),
        // .m_axi_gmem_AWPROT    (m_axi_gmem_AWPROT),
        // .m_axi_gmem_AWQOS     (m_axi_gmem_AWQOS),
        // .m_axi_gmem_AWREADY   (m_axi_gmem_AWREADY),
        // .m_axi_gmem_AWREGION  (m_axi_gmem_AWREGION),
        // .m_axi_gmem_AWSIZE    (m_axi_gmem_AWSIZE),
        // .m_axi_gmem_AWUSER    (m_axi_gmem_AWUSER),
        // .m_axi_gmem_AWVALID   (m_axi_gmem_AWVALID),
        // .m_axi_gmem_BID       (m_axi_gmem_BID),
        // .m_axi_gmem_BREADY    (m_axi_gmem_BREADY),
        // .m_axi_gmem_BRESP     (m_axi_gmem_BRESP),
        // .m_axi_gmem_BUSER     (m_axi_gmem_BUSER),
        // .m_axi_gmem_BVALID    (m_axi_gmem_BVALID),
        // .m_axi_gmem_RDATA     (m_axi_gmem_RDATA),
        // .m_axi_gmem_RID       (m_axi_gmem_RID),
        // .m_axi_gmem_RLAST     (m_axi_gmem_RLAST),
        // .m_axi_gmem_RREADY    (m_axi_gmem_RREADY),
        // .m_axi_gmem_RRESP     (m_axi_gmem_RRESP),
        // .m_axi_gmem_RUSER     (m_axi_gmem_RUSER),
        // .m_axi_gmem_RVALID    (m_axi_gmem_RVALID),
        // .m_axi_gmem_WDATA     (m_axi_gmem_WDATA),
        // .m_axi_gmem_WID       (m_axi_gmem_WID),
        // .m_axi_gmem_WLAST     (m_axi_gmem_WLAST),
        // .m_axi_gmem_WREADY    (m_axi_gmem_WREADY),
        // .m_axi_gmem_WSTRB     (m_axi_gmem_WSTRB),
        // .m_axi_gmem_WUSER     (m_axi_gmem_WUSER),
        // .m_axi_gmem_WVALID    (m_axi_gmem_WVALID),
        .s_axi_control_ARADDR (u_vit_axi4_if.araddr),
        .s_axi_control_ARREADY(u_vit_axi4_if.arready),
        .s_axi_control_ARVALID(u_vit_axi4_if.arvalid),
        .s_axi_control_AWADDR (u_vit_axi4_if.awaddr),
        .s_axi_control_AWREADY(u_vit_axi4_if.awready),
        .s_axi_control_AWVALID(u_vit_axi4_if.awvalid),
        .s_axi_control_BREADY (u_vit_axi4_if.bready),
        .s_axi_control_BRESP  (u_vit_axi4_if.bresp),
        .s_axi_control_BVALID (u_vit_axi4_if.bvalid),
        .s_axi_control_RDATA  (u_vit_axi4_if.rdata),
        .s_axi_control_RREADY (u_vit_axi4_if.rready),
        .s_axi_control_RRESP  (u_vit_axi4_if.rresp),
        .s_axi_control_RVALID (u_vit_axi4_if.rvalid),
        .s_axi_control_WDATA  (u_vit_axi4_if.wdata),
        .s_axi_control_WREADY (u_vit_axi4_if.wready),
        .s_axi_control_WSTRB  (u_vit_axi4_if.wstrb),
        .s_axi_control_WVALID (u_vit_axi4_if.wvalid)
    );
    

    initial begin
        uvm_config_db#(virtual vit_axi4_if)::set(uvm_root::get(), "*", "m_vit_axi4_vif", u_vit_axi4_if);
        uvm_config_db#(virtual vit_ddr_if)::set(uvm_root::get(), "*", "m_vit_ddr_vif", u_vit_ddr_if);
        run_test("vit_test");
    end

endmodule
