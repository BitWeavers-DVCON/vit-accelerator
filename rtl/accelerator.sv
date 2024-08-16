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
    localparam  D_BRAM_WIDTH        = 64;
    localparam  D_BRAM_DEPTH        = 512;
    localparam  W_BRAM_WIDTH        = 64;
    localparam  W_BRAM_DEPTH        = 16384;
    localparam  P_BRAM_WIDTH        = 4;
    localparam  P_BRAM_DEPTH        = 1024;
    localparam  CONFIG_WIDTH        = 32;
    localparam  MEM_ADDR_WIDTH      = 32;
    localparam  MEM_BASE_ADDR       = 32'hC4000000;
    localparam  DATA_BASE_ADDR      = 32'hC0000000;
    localparam  WEIGHT_BASE_ADDR    = 32'hC2000000;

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

    input  logic                    m_axi_gmem_BVALID;
    output logic                    m_axi_gmem_BREADY;
    input  logic [1:0]              m_axi_gmem_BRESP;
    input  logic                    m_axi_gmem_BID;
    input  logic                    m_axi_gmem_BUSER;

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
    logic   [15:0][31:0]                            config_out;
    logic                                           done;

    logic                                           postq_c_ready;
    logic                                           postq_c_valid;
    logic   [CONFIG_WIDTH-1:0]                      postq_config;
    logic                                           mv_c_ready;
    logic                                           mv_comp_done;
    logic                                           mv_vector_done;
    logic                                           mv_c_valid;
    logic   [CONFIG_WIDTH-1:0]                      mv_config;
    logic                                           mv_stall;
    logic                                           fetch_c_ready;
    logic                                           fetch_c_valid;
    logic   [2:0][31:0]                             fetch_config;
    logic                                           copy_done;
    logic                                           copy_start;
    logic   [$clog2(W_BRAM_DEPTH)-1:0]              copy_w_start_addr;
    logic   [$clog2(P_BRAM_DEPTH)-1:0]              copy_p_start_addr;
    logic   [$clog2(W_BRAM_DEPTH)-1:0]              copy_num_rows;
    logic                                           p_bram_rd_sel_mv;
    logic                                           p_bram_wr_sel_mv;
    logic                                           w_bram_rd_sel_mv;
    logic                                           d_bram_sel_mv;
    logic   [$clog2(W_BRAM_WIDTH * W_BRAM_DEPTH) - 1:0]   w_byte_addra;
    logic                                           w_byte_ena;

    logic                                           cdma_introut;
    logic   [5 : 0]                                 m_axi_lite_awaddr;
    logic   [2 : 0]                                 m_axi_lite_awprot;
    logic                                           m_axi_lite_awvalid;
    logic                                           m_axi_lite_awready;
    logic   [31 : 0]                                m_axi_lite_wdata;
    logic   [3 : 0]                                 m_axi_lite_wstrb;
    logic                                           m_axi_lite_wvalid;
    logic                                           m_axi_lite_wready;
    logic   [1 : 0]                                 m_axi_lite_bresp;
    logic                                           m_axi_lite_bvalid;
    logic                                           m_axi_lite_bready;
    logic   [5 : 0]                                 m_axi_lite_araddr;
    logic   [2 : 0]                                 m_axi_lite_arprot;
    logic                                           m_axi_lite_arvalid;
    logic                                           m_axi_lite_arready;
    logic   [31 : 0]                                m_axi_lite_rdata;
    logic   [1 : 0]                                 m_axi_lite_rresp;
    logic                                           m_axi_lite_rvalid;
    logic                                           m_axi_lite_rready;

    logic                                           m_axi_cdma_arvalid;
    logic   [63:0]                                  m_axi_cdma_araddr;
    logic   [7:0]                                   m_axi_cdma_arlen;
    logic   [2:0]                                   m_axi_cdma_arsize;
    logic   [1:0]                                   m_axi_cdma_arburst;
    logic   [2:0]                                   m_axi_cdma_arprot;
    logic   [3:0]                                   m_axi_cdma_arcache;
    logic                                           m_axi_cdma_rready;
    logic                                           m_axi_cdma_rvalid;
    logic   [31:0]                                  m_axi_cdma_rdata;
    logic   [1:0]                                   m_axi_cdma_rresp;
    logic                                           m_axi_cdma_rlast;
    logic                                           m_axi_cdma_awready;
    logic                                           m_axi_cdma_awvalid;
    logic   [63:0]                                  m_axi_cdma_awaddr;
    logic   [7:0]                                   m_axi_cdma_awlen;
    logic   [2:0]                                   m_axi_cdma_awsize;
    logic   [1:0]                                   m_axi_cdma_awburst;
    logic   [2:0]                                   m_axi_cdma_awprot;
    logic   [3:0]                                   m_axi_cdma_awcache;
    logic                                           m_axi_cdma_wready;
    logic                                           m_axi_cdma_wvalid;
    logic   [31:0]                                  m_axi_cdma_wdata;
    logic   [3:0]                                   m_axi_cdma_wstrb;
    logic                                           m_axi_cdma_wlast;
    logic                                           m_axi_cdma_bready;
    logic                                           m_axi_cdma_bvalid;
    logic   [1:0]                                   m_axi_cdma_bresp;

    //////////////////////////////////////////////////////////////////////////////////
    // Modules
    //////////////////////////////////////////////////////////////////////////////////

    // AXI4_Config_Slave
    axi_slave_v1_0 u_axi_slave_v1_0 (
        .config_out      (config_out),
        .done            (done),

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
        .s00_axi_rlast   (),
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


    // Main controller
    controller_top #(
        .D_BRAM_WIDTH    (D_BRAM_WIDTH),
        .D_BRAM_DEPTH    (D_BRAM_DEPTH),
        .W_BRAM_WIDTH    (W_BRAM_WIDTH),
        .W_BRAM_DEPTH    (W_BRAM_DEPTH),
        .P_BRAM_WIDTH    (P_BRAM_WIDTH),
        .P_BRAM_DEPTH    (P_BRAM_DEPTH),
        .CONFIG_WIDTH    (CONFIG_WIDTH),
        .MEM_ADDR_WIDTH  (MEM_ADDR_WIDTH),
        .MEM_BASE_ADDR   (MEM_BASE_ADDR),
        .DATA_BASE_ADDR  (DATA_BASE_ADDR),
        .WEIGHT_BASE_ADDR(WEIGHT_BASE_ADDR)
    )
    u_controller_top (
        .clk              (ap_clk),

        .copy_done        (copy_done),
        .copy_num_rows    (copy_num_rows),
        .copy_p_start_addr(copy_p_start_addr),
        .copy_start       (copy_start),
        .copy_w_start_addr(copy_w_start_addr),
        .d_bram_sel_mv    (d_bram_sel_mv),
        .done             (done),
        .ext_config       (config_out),
        .fetch_c_ready    (fetch_c_ready),
        .fetch_c_valid    (fetch_c_valid),
        .fetch_config     (fetch_config),
        .mv_c_ready       (mv_c_ready),
        .mv_c_valid       (mv_c_valid),
        .mv_comp_done     (mv_comp_done),
        .mv_config        (mv_config),
        .mv_stall         (mv_stall),
        .mv_vector_done   (mv_vector_done),
        .p_bram_rd_sel_mv (p_bram_rd_sel_mv),
        .p_bram_wr_sel_mv (p_bram_wr_sel_mv),
        .postq_c_ready    (postq_c_ready),
        .postq_c_valid    (postq_c_valid),
        .postq_config     (postq_config),
        .rstn             (ap_rst_n),
        .w_bram_rd_sel_mv (w_bram_rd_sel_mv),
        .w_byte_addra     (w_byte_addra),
        .w_byte_ena       (w_byte_ena)
    );


    // AXI Lite Master

    axi_lite_master_v1_0 #(
        .C_M00_AXI_ADDR_WIDTH (6)
    )
    u_axi_lite_master_v1_0 (
        .cdma_introut        (cdma_introut),
        .data_in             (fetch_config),
        .m00_axi_aclk        (ap_clk),
        .m00_axi_araddr      (m_axi_lite_araddr),
        .m00_axi_aresetn     (ap_rst_n),
        .m00_axi_arprot      (m_axi_lite_arprot),
        .m00_axi_arready     (m_axi_lite_arready),
        .m00_axi_arvalid     (m_axi_lite_arvalid),
        .m00_axi_awaddr      (m_axi_lite_awaddr),
        .m00_axi_awprot      (m_axi_lite_awprot),
        .m00_axi_awready     (m_axi_lite_awready),
        .m00_axi_awvalid     (m_axi_lite_awvalid),
        .m00_axi_bready      (m_axi_lite_bready),
        .m00_axi_bresp       (m_axi_lite_bresp),
        .m00_axi_bvalid      (m_axi_lite_bvalid),
        .m00_axi_init_axi_txn(fetch_c_valid),
        .m00_axi_rdata       (m_axi_lite_rdata),
        .m00_axi_rready      (m_axi_lite_rready),
        .m00_axi_rresp       (m_axi_lite_rresp),
        .m00_axi_rvalid      (m_axi_lite_rvalid),
        .m00_axi_wdata       (m_axi_lite_wdata),
        .m00_axi_wready      (m_axi_lite_wready),
        .m00_axi_wstrb       (m_axi_lite_wstrb),
        .m00_axi_wvalid      (m_axi_lite_wvalid),
        .slave_ready         (fetch_c_ready)
    );


    // AXI CDMA

    axi_cdma_0 u_axi_cdma_0 (
        .cdma_introut      (cdma_introut),
        .cdma_tvect_out    (),
        .m_axi_aclk        (ap_clk),
        .m_axi_araddr      (m_axi_cdma_araddr),
        .m_axi_arburst     (m_axi_cdma_arburst),
        .m_axi_arcache     (m_axi_cdma_arcache),
        .m_axi_arlen       (m_axi_cdma_arlen),
        .m_axi_arprot      (m_axi_cdma_arprot),
        .m_axi_arready     (m_axi_cdma_arready),
        .m_axi_arsize      (m_axi_cdma_arsize),
        .m_axi_arvalid     (m_axi_cdma_arvalid),
        .m_axi_awaddr      (m_axi_cdma_awaddr),
        .m_axi_awburst     (m_axi_cdma_awburst),
        .m_axi_awcache     (m_axi_cdma_awcache),
        .m_axi_awlen       (m_axi_cdma_awlen),
        .m_axi_awprot      (m_axi_cdma_awprot),
        .m_axi_awready     (m_axi_cdma_awready),
        .m_axi_awsize      (m_axi_cdma_awsize),
        .m_axi_awvalid     (m_axi_cdma_awvalid),
        .m_axi_bready      (m_axi_cdma_bready),
        .m_axi_bresp       (m_axi_cdma_bresp),
        .m_axi_bvalid      (m_axi_cdma_bvalid),
        .m_axi_rdata       (m_axi_cdma_rdata),
        .m_axi_rlast       (m_axi_cdma_rlast),
        .m_axi_rready      (m_axi_cdma_rready),
        .m_axi_rresp       (m_axi_cdma_rresp),
        .m_axi_rvalid      (m_axi_cdma_rvalid),
        .m_axi_wdata       (m_axi_cdma_wdata),
        .m_axi_wlast       (m_axi_cdma_wlast),
        .m_axi_wready      (m_axi_cdma_wready),
        .m_axi_wstrb       (m_axi_cdma_wstrb),
        .m_axi_wvalid      (m_axi_cdma_wvalid),
        .s_axi_lite_aclk   (ap_clk),
        .s_axi_lite_araddr (m_axi_lite_araddr),
        .s_axi_lite_aresetn(ap_rst_n),
        .s_axi_lite_arready(m_axi_lite_arready),
        .s_axi_lite_arvalid(m_axi_lite_arvalid),
        .s_axi_lite_awaddr (m_axi_lite_awaddr),
        .s_axi_lite_awready(m_axi_lite_awready),
        .s_axi_lite_awvalid(m_axi_lite_awvalid),
        .s_axi_lite_bready (m_axi_lite_bready),
        .s_axi_lite_bresp  (m_axi_lite_bresp),
        .s_axi_lite_bvalid (m_axi_lite_bvalid),
        .s_axi_lite_rdata  (m_axi_lite_rdata),
        .s_axi_lite_rready (m_axi_lite_rready),
        .s_axi_lite_rresp  (m_axi_lite_rresp),
        .s_axi_lite_rvalid (m_axi_lite_rvalid),
        .s_axi_lite_wdata  (m_axi_lite_wdata),
        .s_axi_lite_wready (m_axi_lite_wready),
        .s_axi_lite_wvalid (m_axi_lite_wvalid)
    );

endmodule