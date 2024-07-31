interface vit_axi4_if(
    clk,
    reset
);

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
endinterface