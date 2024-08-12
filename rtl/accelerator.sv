module accelerator(
        ap_local_block,
        ap_clk,
        ap_rst_n,

        m_axi_gmem_AWVALID,
        m_axi_gmem_AWREADY,
        m_axi_gmem_AWADDR,
        m_axi_gmem_AWID,
        m_axi_gmem_AWLEN,
        m_axi_gmem_AWSIZE,
        m_axi_gmem_AWBURST,
        m_axi_gmem_AWLOCK,
        m_axi_gmem_AWCACHE,
        m_axi_gmem_AWPROT,
        m_axi_gmem_AWQOS,
        m_axi_gmem_AWREGION,
        m_axi_gmem_AWUSER,

        m_axi_gmem_WVALID,
        m_axi_gmem_WREADY,
        m_axi_gmem_WDATA,
        m_axi_gmem_WSTRB,
        m_axi_gmem_WLAST,
        m_axi_gmem_WID,
        m_axi_gmem_WUSER,

        m_axi_gmem_ARVALID,
        m_axi_gmem_ARREADY,
        m_axi_gmem_ARADDR,
        m_axi_gmem_ARID,
        m_axi_gmem_ARLEN,
        m_axi_gmem_ARSIZE,
        m_axi_gmem_ARBURST,
        m_axi_gmem_ARLOCK,
        m_axi_gmem_ARCACHE,
        m_axi_gmem_ARPROT,
        m_axi_gmem_ARQOS,
        m_axi_gmem_ARREGION,
        m_axi_gmem_ARUSER,

        m_axi_gmem_RVALID,
        m_axi_gmem_RREADY,
        m_axi_gmem_RDATA,
        m_axi_gmem_RLAST,
        m_axi_gmem_RID,
        m_axi_gmem_RUSER,
        m_axi_gmem_RRESP,

        m_axi_gmem_BVALID,
        m_axi_gmem_BREADY,
        m_axi_gmem_BRESP,
        m_axi_gmem_BID,
        m_axi_gmem_BUSER,

        s_axi_control_AWVALID,
        s_axi_control_AWREADY,
        s_axi_control_AWADDR,

        s_axi_control_WVALID,
        s_axi_control_WREADY,
        s_axi_control_WDATA,
        s_axi_control_WSTRB,

        s_axi_control_ARVALID,
        s_axi_control_ARREADY,
        s_axi_control_ARADDR,

        s_axi_control_RVALID,
        s_axi_control_RREADY,
        s_axi_control_RDATA,
        s_axi_control_RRESP,

        s_axi_control_BVALID,
        s_axi_control_BREADY,
        s_axi_control_BRESP,

        interrupt
    );

    //////////////////////////////////////////////////////////////////////////////////
    // Local parameters
    //////////////////////////////////////////////////////////////////////////////////


    //////////////////////////////////////////////////////////////////////////////////
    // I/O Ports
    //////////////////////////////////////////////////////////////////////////////////
    input   logic                   ap_local_block;
    input   logic                   ap_clk;
    input   logic                   ap_rst_n;

    // AXI4 Master Ports
    output  logic                   m_axi_gmem_AWVALID;
    input   logic                   m_axi_gmem_AWREADY;
    output  logic [63:0]            m_axi_gmem_AWADDR;
    output  logic                   m_axi_gmem_AWID;
    output  logic [7:0]             m_axi_gmem_AWLEN;
    output  logic [2:0]             m_axi_gmem_AWSIZE;
    output  logic [1:0]             m_axi_gmem_AWBURST;
    output  logic                   m_axi_gmem_AWLOCK;
    output  logic [3:0]             m_axi_gmem_AWCACHE;
    output  logic [2:0]             m_axi_gmem_AWPROT;
    output  logic [3:0]             m_axi_gmem_AWQOS;
    output  logic [3:0]             m_axi_gmem_AWREGION;
    output  logic                   m_axi_gmem_AWUSER;

    output  logic                   m_axi_gmem_WVALID;
    input   logic                   m_axi_gmem_WREADY;
    output  logic [31:0]            m_axi_gmem_WDATA;
    output  logic [3:0]             m_axi_gmem_WSTRB;
    output  logic                   m_axi_gmem_WLAST;
    output  logic                   m_axi_gmem_WID;
    output  logic                   m_axi_gmem_WUSER;

    output  logic                   m_axi_gmem_ARVALID;
    input   logic                   m_axi_gmem_ARREADY;
    output  logic [63:0]            m_axi_gmem_ARADDR;
    output  logic                   m_axi_gmem_ARID;
    output  logic [7:0]             m_axi_gmem_ARLEN;
    output  logic [2:0]             m_axi_gmem_ARSIZE;
    output  logic [1:0]             m_axi_gmem_ARBURST;
    output  logic                   m_axi_gmem_ARLOCK;
    output  logic [3:0]             m_axi_gmem_ARCACHE;
    output  logic [2:0]             m_axi_gmem_ARPROT;
    output  logic [3:0]             m_axi_gmem_ARQOS;
    output  logic [3:0]             m_axi_gmem_ARREGION;
    output  logic                   m_axi_gmem_ARUSER;

    input   logic                   m_axi_gmem_RVALID;
    output  logic                   m_axi_gmem_RREADY;
    input   logic [31:0]            m_axi_gmem_RDATA;
    input   logic                   m_axi_gmem_RLAST;
    input   logic                   m_axi_gmem_RID;
    input   logic                   m_axi_gmem_RUSER;
    input   logic [1:0]             m_axi_gmem_RRESP;

    output  logic                   m_axi_gmem_BVALID;
    input   logic                   m_axi_gmem_BREADY;
    output  logic [1:0]             m_axi_gmem_BRESP;
    output  logic                   m_axi_gmem_BID;
    output  logic                   m_axi_gmem_BUSER;

    // AXI4-Lite Slave Ports
    input   logic                   s_axi_control_AWVALID;
    output  logic                   s_axi_control_AWREADY;
    input   logic [6:0]             s_axi_control_AWADDR;

    input   logic                   s_axi_control_WVALID;
    output  logic                   s_axi_control_WREADY;
    input   logic [31:0]            s_axi_control_WDATA;
    input   logic [3:0]             s_axi_control_WSTRB;

    input   logic                   s_axi_control_ARVALID;
    output  logic                   s_axi_control_ARREADY;
    input   logic [6:0]             s_axi_control_ARADDR;

    output  logic                   s_axi_control_RVALID;
    input   logic                   s_axi_control_RREADY;
    output  logic [31:0]            s_axi_control_RDATA;
    output  logic [1:0]             s_axi_control_RRESP;

    output  logic                   s_axi_control_BVALID;
    input   logic                   s_axi_control_BREADY;
    output  logic [1:0]             s_axi_control_BRESP;

    // Interrupt Ports
    output  logic                   interrupt;


    //////////////////////////////////////////////////////////////////////////////////
    // Internal nets
    //////////////////////////////////////////////////////////////////////////////////
    logic   [15:0][31:0]            config_out;
    logic                           done;

    //////////////////////////////////////////////////////////////////////////////////
    // Modules
    //////////////////////////////////////////////////////////////////////////////////

    // AXI4_Config_Slave
    axi_slave_v1_0 u_axi_slave_v1_0 (
        // Users to add ports here
        .config_out      (config_out),
        .done            (done),
        // Ports of Axi Slave Bus Interface S00_AXI
        .s00_axi_aclk    (ap_clk),
        .s00_axi_aresetn (ap_rst_n),

        .s00_axi_araddr  (s_axi_control_ARADDR),
        .s00_axi_arburst (2'b01),
        .s00_axi_arcache (4'd3),
        .s00_axi_arid    (),
        .s00_axi_arlen   (8'h00),
        .s00_axi_arlock  (),
        .s00_axi_arprot  (3'b000),
        .s00_axi_arqos   (),
        .s00_axi_arready (s_axi_control_ARREADY),
        .s00_axi_arregion(),
        .s00_axi_arsize  (3'h2),
        .s00_axi_aruser  (),
        .s00_axi_arvalid (s_axi_control_ARVALID),

        .s00_axi_awaddr  (s_axi_control_AWADDR),
        .s00_axi_awburst (2'b01),
        .s00_axi_awcache (4'd3),
        .s00_axi_awid    (),
        .s00_axi_awlen   (8'h00),
        .s00_axi_awlock  (),
        .s00_axi_awprot  (3'b000),
        .s00_axi_awqos   (),
        .s00_axi_awready (s_axi_control_AWREADY),
        .s00_axi_awregion(),
        .s00_axi_awsize  (3'h2),
        .s00_axi_awuser  (),
        .s00_axi_awvalid (s_axi_control_AWVALID),

        .s00_axi_bid     (),
        .s00_axi_bready  (s_axi_control_BREADY),
        .s00_axi_bresp   (s_axi_control_BRESP),
        .s00_axi_buser   (),
        .s00_axi_bvalid  (s_axi_control_BVALID),

        .s00_axi_rdata   (s_axi_control_RDATA),
        .s00_axi_rid     (),
        .s00_axi_rlast   (1'b0),
        .s00_axi_rready  (s_axi_control_RREADY),
        .s00_axi_rresp   (s_axi_control_RRESP),
        .s00_axi_ruser   (),
        .s00_axi_rvalid  (s_axi_control_RVALID),
        
        .s00_axi_wdata   (s_axi_control_WDATA),
        .s00_axi_wlast   (1'b0),
        .s00_axi_wready  (s_axi_control_WREADY),
        .s00_axi_wstrb   (s_axi_control_WSTRB),
        .s00_axi_wuser   (),
        .s00_axi_wvalid  (s_axi_control_WVALID)
    );

endmodule