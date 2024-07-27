`timescale 1ns / 1ps

module top();

    logic       [31:0]      M_AXI_0_araddr;
    logic       [1:0]       M_AXI_0_arburst;
    logic       [3:0]       M_AXI_0_arcache;
    logic       [7:0]       M_AXI_0_arlen;
    logic       [2:0]       M_AXI_0_arprot;
    logic                   M_AXI_0_arready;
    logic       [2:0]       M_AXI_0_arsize;
    logic                   M_AXI_0_arvalid;
    logic       [31:0]      M_AXI_0_awaddr;
    logic       [1:0]       M_AXI_0_awburst;
    logic       [3:0]       M_AXI_0_awcache;
    logic       [7:0]       M_AXI_0_awlen;
    logic       [2:0]       M_AXI_0_awprot;
    logic                   M_AXI_0_awready;
    logic       [2:0]       M_AXI_0_awsize;
    logic                   M_AXI_0_awvalid;
    logic                   M_AXI_0_bready;
    logic       [1:0]       M_AXI_0_bresp;
    logic                   M_AXI_0_bvalid;
    logic       [31:0]      M_AXI_0_rdata;
    logic                   M_AXI_0_rlast;
    logic                   M_AXI_0_rready;
    logic       [1:0]       M_AXI_0_rresp;
    logic                   M_AXI_0_rvalid;
    logic       [31:0]      M_AXI_0_wdata;
    logic                   M_AXI_0_wlast;
    logic                   M_AXI_0_wready;
    logic       [3:0]       M_AXI_0_wstrb;
    logic                   M_AXI_0_wvalid;
    logic                   clk_100MHz;
    logic       [95:0]      ready_valid_if_0_data;
    logic                   ready_valid_if_0_master_valid;
    logic                   ready_valid_if_0_slave_ready;
    logic                   reset_rtl_0;

    accelerator dut (
        .M_AXI_0_araddr(M_AXI_0_araddr),
        .M_AXI_0_arburst(M_AXI_0_arburst),
        .M_AXI_0_arcache(M_AXI_0_arcache),
        .M_AXI_0_arlen(M_AXI_0_arlen),
        .M_AXI_0_arprot(M_AXI_0_arprot),
        .M_AXI_0_arready(M_AXI_0_arready),
        .M_AXI_0_arvalid(M_AXI_0_arvalid),
        .M_AXI_0_awaddr(M_AXI_0_awaddr),
        .M_AXI_0_awburst(M_AXI_0_awburst),
        .M_AXI_0_awcache(M_AXI_0_awcache),
        .M_AXI_0_awlen(M_AXI_0_awlen),
        .M_AXI_0_awprot(M_AXI_0_awprot),
        .M_AXI_0_awready(M_AXI_0_awready),
        .M_AXI_0_awvalid(M_AXI_0_awvalid),
        .M_AXI_0_bready(M_AXI_0_bready),
        .M_AXI_0_bresp(M_AXI_0_bresp),
        .M_AXI_0_bvalid(M_AXI_0_bvalid),
        .M_AXI_0_rdata(M_AXI_0_rdata),
        .M_AXI_0_rlast(M_AXI_0_rlast),
        .M_AXI_0_rready(M_AXI_0_rready),
        .M_AXI_0_rresp(M_AXI_0_rresp),
        .M_AXI_0_rvalid(M_AXI_0_rvalid),
        .M_AXI_0_wdata(M_AXI_0_wdata),
        .M_AXI_0_wlast(M_AXI_0_wlast),
        .M_AXI_0_wready(M_AXI_0_wready),
        .M_AXI_0_wstrb(M_AXI_0_wstrb),
        .M_AXI_0_wvalid(M_AXI_0_wvalid),
        .clk_100MHz(clk_100MHz),
        .ready_valid_if_0_data(ready_valid_if_0_data),
        .ready_valid_if_0_master_valid(ready_valid_if_0_master_valid),
        .ready_valid_if_0_slave_ready(ready_valid_if_0_slave_ready),
        .reset_rtl_0(reset_rtl_0)
    );

    initial begin
        clk_100MHz = 0;
        forever begin
            #5 clk_100MHz = ~clk_100MHz;
        end
    end

    initial begin
        reset_rtl_0 = 0;
        #100 reset_rtl_0 = 1;
        #100 reset_rtl_0 = 0;
        #500
        $finish();
    end

endmodule
