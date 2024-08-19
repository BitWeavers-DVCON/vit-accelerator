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
    logic   [63:0]          s_axi_wdata;
    logic   [7:0]           s_axi_wstrb;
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
    logic   [63:0]          s_axi_rdata;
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

    Accelerator_Top u_Accelerator_Top (
        .m_axi_araddr (s_axi_araddr),
        .m_axi_arburst(s_axi_arburst),
        .m_axi_arcache(s_axi_arcache),
        .m_axi_arid   (),
        .m_axi_arlen  (s_axi_arlen),
        .m_axi_arlock (s_axi_arlock),
        .m_axi_arprot (s_axi_arprot),
        .m_axi_arqos  (),
        .m_axi_arready(s_axi_arready),
        .m_axi_arsize (s_axi_arsize),
        .m_axi_arvalid(s_axi_arvalid),
        .m_axi_awaddr (s_axi_awaddr),
        .m_axi_awburst(s_axi_awburst),
        .m_axi_awcache(s_axi_awcache),
        .m_axi_awid   (),
        .m_axi_awlen  (s_axi_awlen),
        .m_axi_awlock (s_axi_awlock),
        .m_axi_awprot (s_axi_awprot),
        .m_axi_awqos  (),
        .m_axi_awready(s_axi_awready),
        .m_axi_awsize (s_axi_awsize),
        .m_axi_awvalid(s_axi_awvalid),
        .m_axi_bid    (),
        .m_axi_bready (s_axi_bready),
        .m_axi_bresp  (s_axi_bresp),
        .m_axi_bvalid (s_axi_bvalid),
        .m_axi_rdata  (s_axi_rdata),
        .m_axi_rid    (),
        .m_axi_rlast  (s_axi_rlast),
        .m_axi_rready (s_axi_rready),
        .m_axi_rresp  (s_axi_rresp),
        .m_axi_rvalid (s_axi_rvalid),
        .m_axi_wdata  (s_axi_wdata),
        .m_axi_wlast  (s_axi_wlast),
        .m_axi_wready (s_axi_wready),
        .m_axi_wstrb  (s_axi_wstrb),
        .m_axi_wvalid (s_axi_wvalid),
        .s_axi_aclk   (clk),
        .s_axi_araddr (u_vit_axi4_if.araddr),
        .s_axi_arburst(u_vit_axi4_if.arburst),
        .s_axi_arcache(u_vit_axi4_if.arcache),
        .s_axi_aresetn(~reset),
        .s_axi_arid   (u_vit_axi4_if.arid),
        .s_axi_arlen  (u_vit_axi4_if.arlen),
        .s_axi_arlock (u_vit_axi4_if.arlock),
        .s_axi_arprot (u_vit_axi4_if.arprot),
        .s_axi_arqos  (u_vit_axi4_if.arqos),
        .s_axi_arready(u_vit_axi4_if.arready),
        .s_axi_arsize (u_vit_axi4_if.arsize),
        .s_axi_arvalid(u_vit_axi4_if.arvalid),
        .s_axi_awaddr (u_vit_axi4_if.awaddr),
        .s_axi_awburst(u_vit_axi4_if.awburst),
        .s_axi_awcache(u_vit_axi4_if.awcache),
        .s_axi_awid   (u_vit_axi4_if.awid),
        .s_axi_awlen  (u_vit_axi4_if.awlen),
        .s_axi_awlock (u_vit_axi4_if.awlock),
        .s_axi_awprot (u_vit_axi4_if.awprot),
        .s_axi_awqos  (u_vit_axi4_if.awqos),
        .s_axi_awready(u_vit_axi4_if.awready),
        .s_axi_awsize (u_vit_axi4_if.awsize),
        .s_axi_awvalid(u_vit_axi4_if.awvalid),
        .s_axi_bid    (u_vit_axi4_if.bid),
        .s_axi_bready (u_vit_axi4_if.bready),
        .s_axi_bresp  (u_vit_axi4_if.bresp),
        .s_axi_bvalid (u_vit_axi4_if.bvalid),
        .s_axi_rdata  (u_vit_axi4_if.rdata),
        .s_axi_rid    (u_vit_axi4_if.rid),
        .s_axi_rlast  (u_vit_axi4_if.rlast),
        .s_axi_rready (u_vit_axi4_if.rready),
        .s_axi_rresp  (u_vit_axi4_if.rresp),
        .s_axi_rvalid (u_vit_axi4_if.rvalid),
        .s_axi_wdata  (u_vit_axi4_if.wdata),
        .s_axi_wlast  (u_vit_axi4_if.wlast),
        .s_axi_wready (u_vit_axi4_if.wready),
        .s_axi_wstrb  (u_vit_axi4_if.wstrb),
        .s_axi_wvalid (u_vit_axi4_if.wvalid)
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
