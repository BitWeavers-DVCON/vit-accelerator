`timescale 1ns / 1ps

interface vit_axi4_if(
        clk,
        reset
    );
    import vit_test_pkg::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh"

    input                                   clk;
    input                                   reset;

    logic           [5:0]                   araddr;
    logic           [1:0]                   arburst;
    logic           [3:0]                   arcache;
    logic           [0:0]                   arid;
    logic           [7:0]                   arlen;
    logic                                   arlock;
    logic           [2:0]                   arprot;
    logic           [3:0]                   arqos;
    logic                                   arready;
    logic           [3:0]                   arregion;
    logic           [2:0]                   arsize;
    logic           [0:0]                   aruser;
    logic                                   arvalid;
    logic           [5:0]                   awaddr;
    logic           [1:0]                   awburst;
    logic           [3:0]                   awcache;
    logic           [0:0]                   awid;
    logic           [7:0]                   awlen;
    logic                                   awlock;
    logic           [2:0]                   awprot;
    logic           [3:0]                   awqos;
    logic                                   awready;
    logic           [3:0]                   awregion;
    logic           [2:0]                   awsize;
    logic           [0:0]                   awuser;
    logic                                   awvalid;
    logic           [0:0]                   bid;
    logic                                   bready;
    logic           [1:0]                   bresp;
    logic           [0:0]                   buser;
    logic                                   bvalid;
    logic           [31:0]                  rdata;
    logic           [0:0]                   rid;
    logic                                   rlast;
    logic                                   rready;
    logic           [1:0]                   rresp;
    logic           [0:0]                   ruser;
    logic                                   rvalid;
    logic           [31:0]                  wdata;
    logic                                   wlast;
    logic                                   wready;
    logic           [3:0]                   wstrb;
    logic           [0:0]                   wuser;
    logic                                   wvalid;

    task write(vit_axi4_item item);
        `uvm_info("DRV", "Driving AXI4 signals", UVM_LOW)
        `uvm_info("DRV", item.convert2string(), UVM_LOW)
        // Send the address
        @(posedge clk);
        #1;
        awvalid         = 1;
        awaddr          = item.m_addr;
        awlen           = item.m_data.size() - 1;
        awsize          = 2;
        awburst         = 1;
        awcache         = 3;
        awprot          = 0;
        bready          = 0;
        rready          = 0;

        // Wait for the ready signal
        wait(awready);
        @(posedge clk);
        awvalid         = 0;

        // Send the data
        @(posedge clk);
        while (item.m_data.size()) begin
            #1;
            wvalid          = 1;
            wdata           = item.m_data.pop_front();
            wstrb           = 15;
            wlast           = item.m_data.size() == 0;
            @(posedge clk);
            wait(wready);
        end
        @(posedge clk);
        wvalid          = 0;
        wlast           = 0;

        // Wait for the response
        #1;
        bready          = 1;
        wait(bvalid);
        if(bresp != 0) begin
            `uvm_error("AXI4", "Error response from slave")
        end
        @(posedge clk);
        bready          = 0;
        @(posedge clk);
    endtask

    task read(vit_axi4_item item);
        `uvm_info("DRV", "Driving AXI4 signals", UVM_HIGH)
        `uvm_info("DRV", item.convert2string(), UVM_HIGH)
        // Send the address
        @(posedge clk);
        #1;
        arvalid         = 1;
        araddr          = item.m_addr;
        arlen           = 0;
        arsize          = 2;
        arburst         = 1;
        arcache         = 3;
        arprot          = 0;

        // Wait for the ready signal
        wait(arready);
        @(posedge clk);
        arvalid         = 0;

        // Wait for the response
        @(posedge clk);
        #1;
        rready          = 1;
        wait(rvalid);
        if(rresp != 0) begin
            `uvm_error("AXI4", "Error response from slave")
        end
        item.m_data.push_back(rdata);
        @(posedge clk);
        #1;
        rready          = 0;
        @(posedge clk);
    endtask



endinterface