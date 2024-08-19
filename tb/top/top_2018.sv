`timescale 1ns / 1ps

module top_2018();
    import vit_test_pkg::*;
    import uvm_pkg::*;

    `include "test/ddr_agent/vit_ddr_configs.sv"

    logic                   clk;
    logic                   reset;

    logic   [25:0]          s_axi_awaddr;
    logic   [7:0]           s_axi_awlen;
    logic   [2:0]           s_axi_awsize;
    logic   [1:0]           s_axi_awburst;
    logic                   s_axi_awlock;
    logic   [3:0]           s_axi_awcache;
    logic   [2:0]           s_axi_awprot;
    logic                   s_axi_awvalid;
    logic                   s_axi_awready;
    logic   [31:0]          s_axi_wdata;
    logic   [3:0]           s_axi_wstrb;
    logic                   s_axi_wlast;
    logic                   s_axi_wvalid;
    logic                   s_axi_wready;
    logic   [1:0]           s_axi_bresp;
    logic                   s_axi_bvalid;
    logic                   s_axi_bready;
    logic   [25:0]          s_axi_araddr;
    logic   [7:0]           s_axi_arlen;
    logic   [2:0]           s_axi_arsize;
    logic   [1:0]           s_axi_arburst;
    logic                   s_axi_arlock;
    logic   [3:0]           s_axi_arcache;
    logic   [2:0]           s_axi_arprot;
    logic                   s_axi_arvalid;
    logic                   s_axi_arready;
    logic   [31:0]          s_axi_rdata;
    logic   [1:0]           s_axi_rresp;
    logic                   s_axi_rlast;
    logic                   s_axi_rvalid;
    logic                   s_axi_rready;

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
        .m_axi_gmem_ARADDR    (s_axi_araddr),
        .m_axi_gmem_ARBURST   (s_axi_arburst),
        .m_axi_gmem_ARCACHE   (s_axi_arcache),
        .m_axi_gmem_ARID      (),
        .m_axi_gmem_ARLEN     (s_axi_arlen),
        .m_axi_gmem_ARLOCK    (s_axi_arlock),
        .m_axi_gmem_ARPROT    (s_axi_arprot),
        .m_axi_gmem_ARQOS     (),
        .m_axi_gmem_ARREADY   (s_axi_arready),
        .m_axi_gmem_ARREGION  (),
        .m_axi_gmem_ARSIZE    (s_axi_arsize),
        .m_axi_gmem_ARUSER    (),
        .m_axi_gmem_ARVALID   (s_axi_arvalid),
        .m_axi_gmem_AWADDR    (s_axi_awaddr),
        .m_axi_gmem_AWBURST   (s_axi_awburst),
        .m_axi_gmem_AWCACHE   (s_axi_awcache),
        .m_axi_gmem_AWID      (),
        .m_axi_gmem_AWLEN     (s_axi_awlen),
        .m_axi_gmem_AWLOCK    (s_axi_awlock),
        .m_axi_gmem_AWPROT    (s_axi_awprot),
        .m_axi_gmem_AWQOS     (),
        .m_axi_gmem_AWREADY   (s_axi_awready),
        .m_axi_gmem_AWREGION  (),
        .m_axi_gmem_AWSIZE    (s_axi_awsize),
        .m_axi_gmem_AWUSER    (),
        .m_axi_gmem_AWVALID   (s_axi_awvalid),
        .m_axi_gmem_BID       (),
        .m_axi_gmem_BREADY    (s_axi_bready),
        .m_axi_gmem_BRESP     (s_axi_bresp),
        .m_axi_gmem_BUSER     (),
        .m_axi_gmem_BVALID    (s_axi_bvalid),
        .m_axi_gmem_RDATA     (s_axi_rdata),
        .m_axi_gmem_RID       (),
        .m_axi_gmem_RLAST     (s_axi_rlast),
        .m_axi_gmem_RREADY    (s_axi_rready),
        .m_axi_gmem_RRESP     (s_axi_rresp),
        .m_axi_gmem_RUSER     (),
        .m_axi_gmem_RVALID    (s_axi_rvalid),
        .m_axi_gmem_WDATA     (s_axi_wdata),
        .m_axi_gmem_WID       (),
        .m_axi_gmem_WLAST     (s_axi_wlast),
        .m_axi_gmem_WREADY    (s_axi_wready),
        .m_axi_gmem_WSTRB     (s_axi_wstrb),
        .m_axi_gmem_WUSER     (),
        .m_axi_gmem_WVALID    (s_axi_wvalid),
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

    

    design_1_axi_bram_ctrl_0_0 u_design_1_axi_bram_ctrl_0_0 (
        .bram_addr_a  (u_vit_ddr_if.ddr_mem_addr),
        .bram_clk_a   (u_vit_ddr_if.ddr_mem_clk),
        .bram_en_a    (u_vit_ddr_if.ddr_mem_en),
        .bram_rddata_a(u_vit_ddr_if.ddr_mem_dout),
        .bram_rst_a   (u_vit_ddr_if.ddr_mem_rst),
        .bram_we_a    (u_vit_ddr_if.ddr_mem_we),
        .bram_wrdata_a(u_vit_ddr_if.ddr_mem_din),
        .s_axi_aclk   (clk),
        .s_axi_araddr (s_axi_araddr),
        .s_axi_arburst(s_axi_arburst),
        .s_axi_arcache(s_axi_arcache),
        .s_axi_aresetn(~reset),
        .s_axi_arlen  (s_axi_arlen),
        .s_axi_arlock (s_axi_arlock),
        .s_axi_arprot (s_axi_arprot),
        .s_axi_arready(s_axi_arready),
        .s_axi_arsize (s_axi_arsize),
        .s_axi_arvalid(s_axi_arvalid),
        .s_axi_awaddr (s_axi_awaddr),
        .s_axi_awburst(s_axi_awburst),
        .s_axi_awcache(s_axi_awcache),
        .s_axi_awlen  (s_axi_awlen),
        .s_axi_awlock (s_axi_awlock),
        .s_axi_awprot (s_axi_awprot),
        .s_axi_awready(s_axi_awready),
        .s_axi_awsize (s_axi_awsize),
        .s_axi_awvalid(s_axi_awvalid),
        .s_axi_bready (s_axi_bready),
        .s_axi_bresp  (s_axi_bresp),
        .s_axi_bvalid (s_axi_bvalid),
        .s_axi_rdata  (s_axi_rdata),
        .s_axi_rlast  (s_axi_rlast),
        .s_axi_rready (s_axi_rready),
        .s_axi_rresp  (s_axi_rresp),
        .s_axi_rvalid (s_axi_rvalid),
        .s_axi_wdata  (s_axi_wdata),
        .s_axi_wlast  (s_axi_wlast),
        .s_axi_wready (s_axi_wready),
        .s_axi_wstrb  (s_axi_wstrb),
        .s_axi_wvalid (s_axi_wvalid)
    );
    

    initial begin
        uvm_config_db#(virtual vit_axi4_if)::set(uvm_root::get(), "*", "m_vit_axi4_vif", u_vit_axi4_if);
        uvm_config_db#(virtual vit_ddr_if)::set(uvm_root::get(), "*", "m_vit_ddr_vif", u_vit_ddr_if);
        run_test("vit_test");
    end

    initial begin
        forever begin
            $display("Time: %t ms", $realtime/1000000000);
            #1000000ns;
        end
    end

endmodule
