`timescale 1ns / 1ps

module top();
    import vit_test_pkg::*;
    import uvm_pkg::*;

    localparam MEM_WIDTH = 4;
    localparam DATA_WIDTH = 8;
    localparam MEM_DEPTH = 16777216;
    localparam MEM_DATA_WIDTH = MEM_WIDTH * DATA_WIDTH;
    localparam MEM_ADDR_WIDTH = $clog2(MEM_DEPTH * MEM_WIDTH);

    logic                   clk;
    logic                   reset;

    logic [MEM_ADDR_WIDTH-1:0] ddr_mem_addr;
    logic ddr_mem_clk;
    logic [MEM_DATA_WIDTH-1:0] ddr_mem_din;
    logic [MEM_DATA_WIDTH-1:0] ddr_mem_dout;
    logic ddr_mem_en;
    logic ddr_mem_rst;
    logic [3:0] ddr_mem_we;

    memory #(
        .DATA_WIDTH(MEM_DATA_WIDTH),
        .DEPTH(MEM_DEPTH)
    ) ddr_memory (
        .byte_addr(ddr_mem_addr),
        .clk(ddr_mem_clk),
        .rst(ddr_mem_rst),
        .en(ddr_mem_en),
        .we(ddr_mem_we[0]),
        .din(ddr_mem_din),
        .dout(ddr_mem_dout)
    );

    clock_gen u_clock_gen (
        .clk(clk),
        .reset(reset)
    );

    vit_axi4_if u_vit_axi4_if (
        .clk  (clk),
        .reset(!u_accelerator.rst_clk_wiz_100M.peripheral_aresetn)
    );

    accelerator u_accelerator (
        .S00_AXI_0_araddr             (u_vit_axi4_if.araddr),
        .S00_AXI_0_arburst            (u_vit_axi4_if.arburst),
        .S00_AXI_0_arcache            (u_vit_axi4_if.arcache),
        // .S00_AXI_0_arid               (u_vit_axi4_if.arid),
        .S00_AXI_0_arlen              (u_vit_axi4_if.arlen),
        .S00_AXI_0_arlock             (u_vit_axi4_if.arlock),
        .S00_AXI_0_arprot             (u_vit_axi4_if.arprot),
        .S00_AXI_0_arqos              (u_vit_axi4_if.arqos),
        .S00_AXI_0_arready            (u_vit_axi4_if.arready),
        .S00_AXI_0_arregion           (u_vit_axi4_if.arregion),
        .S00_AXI_0_arsize             (u_vit_axi4_if.arsize),
        // .S00_AXI_0_aruser             (u_vit_axi4_if.aruser),
        .S00_AXI_0_arvalid            (u_vit_axi4_if.arvalid),
        .S00_AXI_0_awaddr             (u_vit_axi4_if.awaddr),
        .S00_AXI_0_awburst            (u_vit_axi4_if.awburst),
        .S00_AXI_0_awcache            (u_vit_axi4_if.awcache),
        // .S00_AXI_0_awid               (u_vit_axi4_if.awid),
        .S00_AXI_0_awlen              (u_vit_axi4_if.awlen),
        .S00_AXI_0_awlock             (u_vit_axi4_if.awlock),
        .S00_AXI_0_awprot             (u_vit_axi4_if.awprot),
        .S00_AXI_0_awqos              (u_vit_axi4_if.awqos),
        .S00_AXI_0_awready            (u_vit_axi4_if.awready),
        .S00_AXI_0_awregion           (u_vit_axi4_if.awregion),
        .S00_AXI_0_awsize             (u_vit_axi4_if.awsize),
        // .S00_AXI_0_awuser             (u_vit_axi4_if.awuser),
        .S00_AXI_0_awvalid            (u_vit_axi4_if.awvalid),
        // .S00_AXI_0_bid                (u_vit_axi4_if.bid),
        .S00_AXI_0_bready             (u_vit_axi4_if.bready),
        .S00_AXI_0_bresp              (u_vit_axi4_if.bresp),
        // .S00_AXI_0_buser              (u_vit_axi4_if.buser),
        .S00_AXI_0_bvalid             (u_vit_axi4_if.bvalid),
        .S00_AXI_0_rdata              (u_vit_axi4_if.rdata),
        // .S00_AXI_0_rid                (u_vit_axi4_if.rid),
        .S00_AXI_0_rlast              (u_vit_axi4_if.rlast),
        .S00_AXI_0_rready             (u_vit_axi4_if.rready),
        .S00_AXI_0_rresp              (u_vit_axi4_if.rresp),
        // .S00_AXI_0_ruser              (u_vit_axi4_if.ruser),
        .S00_AXI_0_rvalid             (u_vit_axi4_if.rvalid),
        .S00_AXI_0_wdata              (u_vit_axi4_if.wdata),
        .S00_AXI_0_wlast              (u_vit_axi4_if.wlast),
        .S00_AXI_0_wready             (u_vit_axi4_if.wready),
        .S00_AXI_0_wstrb              (u_vit_axi4_if.wstrb),
        // .S00_AXI_0_wuser              (u_vit_axi4_if.wuser),
        .S00_AXI_0_wvalid             (u_vit_axi4_if.wvalid),
        .clk_100MHz                   (clk),
        .reset_rtl_0                  (reset),
        .ddr_mem_addr                 (ddr_mem_addr),
        .ddr_mem_clk                  (ddr_mem_clk),
        .ddr_mem_din                  (ddr_mem_din),
        .ddr_mem_dout                 (ddr_mem_dout),
        .ddr_mem_en                   (ddr_mem_en),
        .ddr_mem_rst                  (ddr_mem_rst),
        .ddr_mem_we                   (ddr_mem_we)
    );

    initial begin
        uvm_config_db#(virtual vit_axi4_if)::set(uvm_root::get(), "*", "m_vit_axi4_vif", u_vit_axi4_if);
        run_test("vit_test");
    end

    initial begin
        wait(u_accelerator.rst_clk_wiz_100M.peripheral_aresetn);
        $readmemh("../init_files/vit_full_mem_data.mem", ddr_memory.mem);
    end

endmodule
