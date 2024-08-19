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
    localparam  D_BRAM_WIDTH            = 64;
    localparam  D_BRAM_DEPTH            = 512;
    localparam  W_BRAM_WIDTH            = 64;
    localparam  W_BRAM_DEPTH            = 8192;
    localparam  P_BRAM_WIDTH            = 4;
    localparam  P_BRAM_DEPTH            = 1024;
    localparam  CONFIG_WIDTH            = 32;
    localparam  MEM_ADDR_WIDTH          = 32;
    localparam  MEM_BASE_ADDR           = 32'hC4000000;
    localparam  DATA_BASE_ADDR          = 32'hC0000000;
    localparam  WEIGHT_BASE_ADDR        = 32'hC2000000;

    localparam  INPUT_WIDTH             = 8;
    localparam  VECTOR_LEN              = D_BRAM_WIDTH;
    localparam  VECTOR_LEN_CNT_WIDTH    = 16;
    localparam  VECTOR_BLK_CNT_WIDTH    = 16;
    localparam  OUTPUT_WIDTH            = 32;
    localparam  TMP_BRAM_ADDR_WIDTH     = $clog2(P_BRAM_DEPTH);
    localparam  TMP_BRAM_DATA_WIDTH     = P_BRAM_WIDTH * OUTPUT_WIDTH;
    localparam  DATA_BRAM_ADDR_WIDTH    = $clog2(D_BRAM_DEPTH);
    localparam  WEIGHT_BRAM_ADDR_WIDTH  = $clog2(W_BRAM_DEPTH);

    localparam  PQ_INPUT_WIDTH          = OUTPUT_WIDTH;
    localparam  PQ_OUTPUT_WIDTH         = INPUT_WIDTH;

    localparam  DATA_BRAM_WIDTH         = D_BRAM_WIDTH * 8;
    localparam  WEIGHT_BRAM_WIDTH       = W_BRAM_WIDTH * 8;

    localparam W_BYTE_ADDR_WIDTH        = $clog2(W_BRAM_WIDTH*W_BRAM_DEPTH);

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
    logic                                           m_axi_cdma_arready;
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

    logic   [191:0]                                 m_axi_awaddr;
    logic   [23:0]                                  m_axi_awlen;
    logic   [8:0]                                   m_axi_awsize;
    logic   [5:0]                                   m_axi_awburst;
    logic   [2:0]                                   m_axi_awlock;
    logic   [11:0]                                  m_axi_awcache;
    logic   [8:0]                                   m_axi_awprot;
    logic   [11:0]                                  m_axi_awregion;
    logic   [11:0]                                  m_axi_awqos;
    logic   [2:0]                                   m_axi_awvalid;
    logic   [2:0]                                   m_axi_awready;
    logic   [95:0]                                  m_axi_wdata;
    logic   [11:0]                                  m_axi_wstrb;
    logic   [2:0]                                   m_axi_wlast;
    logic   [2:0]                                   m_axi_wvalid;
    logic   [2:0]                                   m_axi_wready;
    logic   [5:0]                                   m_axi_bresp;
    logic   [2:0]                                   m_axi_bvalid;
    logic   [2:0]                                   m_axi_bready;
    logic   [191:0]                                 m_axi_araddr;
    logic   [23:0]                                  m_axi_arlen;
    logic   [8:0]                                   m_axi_arsize;
    logic   [5:0]                                   m_axi_arburst;
    logic   [2:0]                                   m_axi_arlock;
    logic   [11:0]                                  m_axi_arcache;
    logic   [8:0]                                   m_axi_arprot;
    logic   [11:0]                                  m_axi_arregion;
    logic   [11:0]                                  m_axi_arqos;
    logic   [2:0]                                   m_axi_arvalid;
    logic   [2:0]                                   m_axi_arready;
    logic   [95:0]                                  m_axi_rdata;
    logic   [5:0]                                   m_axi_rresp;
    logic   [2:0]                                   m_axi_rlast;
    logic   [2:0]                                   m_axi_rvalid;
    logic   [2:0]                                   m_axi_rready;

    logic   [VECTOR_LEN-1:0][INPUT_WIDTH-1:0]       i_input_data;
    logic   [TMP_BRAM_ADDR_WIDTH-1:0]               o_output_bram_addra;
    logic   [TMP_BRAM_DATA_WIDTH-1:0]               o_output_bram_dina;
    logic                                           o_output_bram_ena;
    logic                                           o_output_bram_wea;
    logic   [TMP_BRAM_ADDR_WIDTH-1:0]               o_output_bram_addrb;
    logic                                           o_output_bram_enb;
    logic   [DATA_BRAM_ADDR_WIDTH-1:0]              o_data_bram_rd_addr;
    logic                                           o_data_bram_en;
    logic   [WEIGHT_BRAM_ADDR_WIDTH-1:0]            o_weights_bram_rd_addr;
    logic                                           o_weights_bram_en;

    logic   [$clog2(P_BRAM_DEPTH) - 1:0]            pq_d_addr;
    logic                                           pq_d_en;
    logic   [$clog2(D_BRAM_DEPTH) - 1:0]            pq_o_addr;
    logic   [D_BRAM_WIDTH-1:0][PQ_OUTPUT_WIDTH-1:0] pq_o_dout;
    logic                                           pq_o_we;
    logic                                           pq_o_en;

    logic                                           data_bram_rst_a;
    logic                                           data_bram_clk_a;
    logic                                           data_bram_en_a;
    logic   [3:0]                                   data_bram_we_a;
    logic   [14:0]                                  data_bram_addr_a;
    logic   [31:0]                                  data_bram_wrdata_a;
    logic   [31:0]                                  data_bram_rddata_a;
    logic                                           data_bram_enb;
    logic   [0:0]                                   data_bram_web;
    logic   [8:0]                                   data_bram_addrb;
    logic   [511:0]                                 data_bram_dinb;

    logic                                           weight_bram_rst_a;
    logic                                           weight_bram_clk_a;
    logic                                           weight_bram_en_a;
    logic   [3:0]                                   weight_bram_we_a;
    logic   [W_BYTE_ADDR_WIDTH-1:0]                 weight_bram_addr_a;
    logic   [31:0]                                  weight_bram_wrdata_a;
    logic   [31:0]                                  weight_bram_rddata_a;
    logic                                           weight_bram_enb;
    logic   [0:0]                                   weight_bram_web;
    logic   [WEIGHT_BRAM_ADDR_WIDTH-1:0]            weight_bram_addrb;
    logic   [511:0]                                 weight_bram_dinb;
    logic   [511:0]                                 weight_bram_doutb;

    logic                                           partial_output_bram_ena;
    logic   [0:0]                                   partial_output_bram_wea;
    logic   [9:0]                                   partial_output_bram_addra;
    logic   [127:0]                                 partial_output_bram_dina;
    logic                                           partial_output_bram_enb;
    logic   [9:0]                                   partial_output_bram_addrb;
    logic   [127:0]                                 partial_output_bram_doutb;

    logic   [$clog2(W_BRAM_DEPTH)-1:0]              w2t_o_waddr;
    logic                                           w2t_o_wen;
    logic   [$clog2(P_BRAM_DEPTH)-1:0]              w2t_o_taddr;
    logic   [TMP_BRAM_DATA_WIDTH-1:0]               w2t_o_tdata;
    logic                                           w2t_o_ten;
    logic                                           w2t_o_twea;

    //////////////////////////////////////////////////////////////////////////////////
    // Assignments
    //////////////////////////////////////////////////////////////////////////////////
    assign m_axi_gmem_AWVALID           = m_axi_awvalid[2];
    assign m_axi_awready[2]             = m_axi_gmem_AWREADY;
    assign m_axi_gmem_AWADDR            = m_axi_awaddr[191:128];
    assign m_axi_gmem_AWID              = 0;
    assign m_axi_gmem_AWLEN             = m_axi_awlen[23:16];
    assign m_axi_gmem_AWSIZE            = m_axi_awsize[8:6];
    assign m_axi_gmem_AWBURST           = m_axi_awburst[5:4];
    assign m_axi_gmem_AWLOCK            = m_axi_awlock[2];
    assign m_axi_gmem_AWCACHE           = m_axi_awcache[11:8];
    assign m_axi_gmem_AWPROT            = m_axi_awprot[8:6];
    assign m_axi_gmem_AWQOS             = m_axi_awqos[11:8];
    assign m_axi_gmem_AWREGION          = m_axi_awregion[11:8];
    assign m_axi_gmem_AWUSER            = 0;

    assign m_axi_gmem_WVALID            = m_axi_wvalid[2];
    assign m_axi_wready[2]              = m_axi_gmem_WREADY;
    assign m_axi_gmem_WDATA             = m_axi_wdata[95:64];
    assign m_axi_gmem_WSTRB             = m_axi_wstrb[11:8];
    assign m_axi_gmem_WLAST             = m_axi_wlast[2];
    assign m_axi_gmem_WID               = 0;
    assign m_axi_gmem_WUSER             = 0;

    assign m_axi_gmem_ARVALID           = m_axi_arvalid[2];
    assign m_axi_arready[2]             = m_axi_gmem_ARREADY;
    assign m_axi_gmem_ARADDR            = m_axi_araddr[191:128];
    assign m_axi_gmem_ARID              = 0;
    assign m_axi_gmem_ARLEN             = m_axi_arlen[23:16];
    assign m_axi_gmem_ARSIZE            = m_axi_arsize[8:6];
    assign m_axi_gmem_ARBURST           = m_axi_arburst[5:4];
    assign m_axi_gmem_ARLOCK            = m_axi_arlock[2];
    assign m_axi_gmem_ARCACHE           = m_axi_arcache[11:8];
    assign m_axi_gmem_ARPROT            = m_axi_arprot[8:6];
    assign m_axi_gmem_ARQOS             = m_axi_arqos[11:8];
    assign m_axi_gmem_ARREGION          = m_axi_arregion[11:8];
    assign m_axi_gmem_ARUSER            = 0;

    assign m_axi_rvalid[2]              = m_axi_gmem_RVALID;
    assign m_axi_gmem_RREADY            = m_axi_rready[2];
    assign m_axi_rdata[95:64]           = m_axi_gmem_RDATA;
    assign m_axi_rlast[2]               = m_axi_gmem_RLAST;
    assign m_axi_rresp[5:4]             = m_axi_gmem_RRESP;

    assign m_axi_bvalid[2]              = m_axi_gmem_BVALID;
    assign m_axi_gmem_BREADY            = m_axi_bready[2];
    assign m_axi_bresp[5:4]             = m_axi_gmem_BRESP;

    assign weight_bram_web              = 1'b0;
    assign weight_bram_dinb             = '0;

    //////////////////////////////////////////////////////////////////////////////////
    // Modules
    //////////////////////////////////////////////////////////////////////////////////

    // AXI4_Config_Slave
    axi_slave_v1_0 u_axi_slave_v1_0 (
        .config_out      (config_out),
        .done            (done),

        .s00_axi_aclk    (ap_clk),
        .s00_axi_aresetn (ap_rst_n),

        .s00_axi_araddr  (s_axi_control_ARADDR[5:0]),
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

        .s00_axi_awaddr  (s_axi_control_AWADDR[5:0]),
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
        .s00_axi_wlast   (1'b1),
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
        .w_byte_addra     (weight_bram_addr_a),
        .w_byte_ena       (weight_bram_en_a)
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


    // AXI Crossbar

    axi_crossbar_0 u_axi_crossbar_0 (
        .aclk          (ap_clk),
        .aresetn       (ap_rst_n),
        .m_axi_araddr  (m_axi_araddr),
        .m_axi_arburst (m_axi_arburst),
        .m_axi_arcache (m_axi_arcache),
        .m_axi_arlen   (m_axi_arlen),
        .m_axi_arlock  (m_axi_arlock),
        .m_axi_arprot  (m_axi_arprot),
        .m_axi_arqos   (m_axi_arqos),
        .m_axi_arready (m_axi_arready),
        .m_axi_arregion(m_axi_arregion),
        .m_axi_arsize  (m_axi_arsize),
        .m_axi_arvalid (m_axi_arvalid),
        .m_axi_awaddr  (m_axi_awaddr),
        .m_axi_awburst (m_axi_awburst),
        .m_axi_awcache (m_axi_awcache),
        .m_axi_awlen   (m_axi_awlen),
        .m_axi_awlock  (m_axi_awlock),
        .m_axi_awprot  (m_axi_awprot),
        .m_axi_awqos   (m_axi_awqos),
        .m_axi_awready (m_axi_awready),
        .m_axi_awregion(m_axi_awregion),
        .m_axi_awsize  (m_axi_awsize),
        .m_axi_awvalid (m_axi_awvalid),
        .m_axi_bready  (m_axi_bready),
        .m_axi_bresp   (m_axi_bresp),
        .m_axi_bvalid  (m_axi_bvalid),
        .m_axi_rdata   (m_axi_rdata),
        .m_axi_rlast   (m_axi_rlast),
        .m_axi_rready  (m_axi_rready),
        .m_axi_rresp   (m_axi_rresp),
        .m_axi_rvalid  (m_axi_rvalid),
        .m_axi_wdata   (m_axi_wdata),
        .m_axi_wlast   (m_axi_wlast),
        .m_axi_wready  (m_axi_wready),
        .m_axi_wstrb   (m_axi_wstrb),
        .m_axi_wvalid  (m_axi_wvalid),
        .s_axi_araddr  (m_axi_cdma_araddr),
        .s_axi_arburst (m_axi_cdma_arburst),
        .s_axi_arcache (m_axi_cdma_arcache),
        .s_axi_arlen   (m_axi_cdma_arlen),
        .s_axi_arlock  (),
        .s_axi_arprot  (m_axi_cdma_arprot),
        .s_axi_arqos   (),
        .s_axi_arready (m_axi_cdma_arready),
        .s_axi_arsize  (m_axi_cdma_arsize),
        .s_axi_arvalid (m_axi_cdma_arvalid),
        .s_axi_awaddr  (m_axi_cdma_awaddr),
        .s_axi_awburst (m_axi_cdma_awburst),
        .s_axi_awcache (m_axi_cdma_awcache),
        .s_axi_awlen   (m_axi_cdma_awlen),
        .s_axi_awlock  (),
        .s_axi_awprot  (m_axi_cdma_awprot),
        .s_axi_awqos   (),
        .s_axi_awready (m_axi_cdma_awready),
        .s_axi_awsize  (m_axi_cdma_awsize),
        .s_axi_awvalid (m_axi_cdma_awvalid),
        .s_axi_bready  (m_axi_cdma_bready),
        .s_axi_bresp   (m_axi_cdma_bresp),
        .s_axi_bvalid  (m_axi_cdma_bvalid),
        .s_axi_rdata   (m_axi_cdma_rdata),
        .s_axi_rlast   (m_axi_cdma_rlast),
        .s_axi_rready  (m_axi_cdma_rready),
        .s_axi_rresp   (m_axi_cdma_rresp),
        .s_axi_rvalid  (m_axi_cdma_rvalid),
        .s_axi_wdata   (m_axi_cdma_wdata),
        .s_axi_wlast   (m_axi_cdma_wlast),
        .s_axi_wready  (m_axi_cdma_wready),
        .s_axi_wstrb   (m_axi_cdma_wstrb),
        .s_axi_wvalid  (m_axi_cdma_wvalid)
    );


    // Data BRAM Controller
    data_bram_ctrl u_data_bram_ctrl (
        .bram_addr_a  (data_bram_addr_a),
        .bram_clk_a   (data_bram_clk_a),
        .bram_en_a    (data_bram_en_a),
        .bram_rddata_a(data_bram_rddata_a),
        .bram_rst_a   (data_bram_rst_a),
        .bram_we_a    (data_bram_we_a),
        .bram_wrdata_a(data_bram_wrdata_a),
        .s_axi_aclk   (ap_clk),
        .s_axi_araddr (m_axi_araddr[14:0]),
        .s_axi_arburst(m_axi_arburst[1:0]),
        .s_axi_arcache(m_axi_arcache[3:0]),
        .s_axi_aresetn(ap_rst_n),
        .s_axi_arlen  (m_axi_arlen[7:0]),
        .s_axi_arlock (m_axi_arlock[0]),
        .s_axi_arprot (m_axi_arprot[2:0]),
        .s_axi_arready(m_axi_arready[0]),
        .s_axi_arsize (m_axi_arsize[2:0]),
        .s_axi_arvalid(m_axi_arvalid[0]),
        .s_axi_awaddr (m_axi_awaddr[14:0]),
        .s_axi_awburst(m_axi_awburst[1:0]),
        .s_axi_awcache(m_axi_awcache[3:0]),
        .s_axi_awlen  (m_axi_awlen[7:0]),
        .s_axi_awlock (m_axi_awlock[0]),
        .s_axi_awprot (m_axi_awprot[2:0]),
        .s_axi_awready(m_axi_awready[0]),
        .s_axi_awsize (m_axi_awsize[2:0]),
        .s_axi_awvalid(m_axi_awvalid[0]),
        .s_axi_bready (m_axi_bready[0]),
        .s_axi_bresp  (m_axi_bresp[1:0]),
        .s_axi_bvalid (m_axi_bvalid[0]),
        .s_axi_rdata  (m_axi_rdata[31:0]),
        .s_axi_rlast  (m_axi_rlast[0]),
        .s_axi_rready (m_axi_rready[0]),
        .s_axi_rresp  (m_axi_rresp[1:0]),
        .s_axi_rvalid (m_axi_rvalid[0]),
        .s_axi_wdata  (m_axi_wdata[31:0]),
        .s_axi_wlast  (m_axi_wlast[0]),
        .s_axi_wready (m_axi_wready[0]),
        .s_axi_wstrb  (m_axi_wstrb[3:0]),
        .s_axi_wvalid (m_axi_wvalid[0])
    );


    // Weight BRAM Controller


    weight_bram_ctrl u_weight_bram_ctrl (
        .bram_addr_a  (weight_bram_addr_a),
        .bram_clk_a   (weight_bram_clk_a),
        .bram_en_a    (weight_bram_en_a),
        .bram_rddata_a(weight_bram_rddata_a),
        .bram_rst_a   (weight_bram_rst_a),
        .bram_we_a    (weight_bram_we_a),
        .bram_wrdata_a(weight_bram_wrdata_a),
        .s_axi_aclk   (ap_clk),
        .s_axi_araddr (m_axi_araddr[64+:W_BYTE_ADDR_WIDTH]),
        .s_axi_arburst(m_axi_arburst[3:2]),
        .s_axi_arcache(m_axi_arcache[7:4]),
        .s_axi_aresetn(ap_rst_n),
        .s_axi_arlen  (m_axi_arlen[15:8]),
        .s_axi_arlock (m_axi_arlock[1]),
        .s_axi_arprot (m_axi_arprot[5:3]),
        .s_axi_arready(m_axi_arready[1]),
        .s_axi_arsize (m_axi_arsize[5:3]),
        .s_axi_arvalid(m_axi_arvalid[1]),
        .s_axi_awaddr (m_axi_awaddr[64+:W_BYTE_ADDR_WIDTH]),
        .s_axi_awburst(m_axi_awburst[3:2]),
        .s_axi_awcache(m_axi_awcache[7:4]),
        .s_axi_awlen  (m_axi_awlen[15:8]),
        .s_axi_awlock (m_axi_awlock[1]),
        .s_axi_awprot (m_axi_awprot[5:3]),
        .s_axi_awready(m_axi_awready[1]),
        .s_axi_awsize (m_axi_awsize[5:3]),
        .s_axi_awvalid(m_axi_awvalid[1]),
        .s_axi_bready (m_axi_bready[1]),
        .s_axi_bresp  (m_axi_bresp[3:2]),
        .s_axi_bvalid (m_axi_bvalid[1]),
        .s_axi_rdata  (m_axi_rdata[63:32]),
        .s_axi_rlast  (m_axi_rlast[1]),
        .s_axi_rready (m_axi_rready[1]),
        .s_axi_rresp  (m_axi_rresp[3:2]),
        .s_axi_rvalid (m_axi_rvalid[1]),
        .s_axi_wdata  (m_axi_wdata[63:32]),
        .s_axi_wlast  (m_axi_wlast[1]),
        .s_axi_wready (m_axi_wready[1]),
        .s_axi_wstrb  (m_axi_wstrb[7:4]),
        .s_axi_wvalid (m_axi_wvalid[1])
    );


    // Data BRAM
    data_buffer u_data_buffer (
        .addra(data_bram_addr_a[14:2]),
        .addrb(data_bram_addrb),
        .clka (data_bram_clk_a),
        .clkb (ap_clk),
        .dina (data_bram_wrdata_a),
        .dinb (data_bram_dinb),
        .douta(data_bram_rddata_a),
        .doutb(i_input_data),
        .ena  (data_bram_en_a),
        .enb  (data_bram_enb),
        .wea  (data_bram_we_a[0]),
        .web  (data_bram_web)
    );


    // Weight BRAM
    weight_buffer u_weight_buffer (
        .addra(weight_bram_addr_a[W_BYTE_ADDR_WIDTH-1:2]),
        .addrb(weight_bram_addrb),
        .clka (weight_bram_clk_a),
        .clkb (ap_clk),
        .dina (weight_bram_wrdata_a),
        .dinb (weight_bram_dinb),
        .douta(weight_bram_rddata_a),
        .doutb(weight_bram_doutb),
        .ena  (weight_bram_en_a),
        .enb  (weight_bram_enb),
        .wea  (weight_bram_we_a[0]),
        .web  (weight_bram_web)
    );


    // Partial Output BRAM
    partial_output_buffer u_partial_output_buffer (
        .addra(partial_output_bram_addra),
        .addrb(partial_output_bram_addrb),
        .clka (ap_clk),
        .clkb (ap_clk),
        .dina (partial_output_bram_dina),
        .doutb(partial_output_bram_doutb),
        .ena  (partial_output_bram_ena),
        .enb  (partial_output_bram_enb),
        .wea  (partial_output_bram_wea)
    );


    // Data BRAM Mux
    bram_write_port_mux #(
        .ADDR_WIDTH(DATA_BRAM_ADDR_WIDTH),
        .DATA_WIDTH(DATA_BRAM_WIDTH)
    )
    u_bram_read_write_port_mux (
        .addr0   (pq_o_addr),
        .addr1   (o_data_bram_rd_addr),
        .addr_out(data_bram_addrb),
        .din0    (pq_o_dout),
        .din1    (),
        .din_out (data_bram_dinb),
        .en0     (pq_o_en),
        .en1     (o_data_bram_en),
        .en_out  (data_bram_enb),
        .sel     (d_bram_sel_mv),
        .we0     (pq_o_we),
        .we1     (),
        .we_out  (data_bram_web)
    );


    // Weight to Temp Buffer
    Weight_to_Temp_Buffer #(
        .WEIGHT_BUF_WIDTH(WEIGHT_BRAM_WIDTH),
        .WEIGHT_BUF_DEPTH(W_BRAM_DEPTH),
        .TMP_BUF_WIDTH   (TMP_BRAM_DATA_WIDTH),
        .TMP_BUF_DEPTH   (P_BRAM_DEPTH)
    )
    u_Weight_to_Temp_Buffer (
        .i_clk            (ap_clk),
        .i_num_transfers  (copy_num_rows),
        .i_rstn           (ap_rst_n),
        .i_start_signal   (copy_start),
        .i_tbuf_start_addr(copy_p_start_addr),
        .i_wbuf_start_addr(copy_w_start_addr),
        .i_wdata          (weight_bram_doutb),
        .o_finish_signal  (copy_done),
        .o_taddr          (w2t_o_taddr),
        .o_tdata          (w2t_o_tdata),
        .o_ten            (w2t_o_ten),
        .o_twea           (w2t_o_twea),
        .o_waddr          (w2t_o_waddr),
        .o_wen            (w2t_o_wen)
    );


    // Weight BRAM Mux
    bram_read_port_mux #(
        .ADDR_WIDTH(WEIGHT_BRAM_ADDR_WIDTH)
    )
    w_bram_read_port_mux (
        .addr0   (w2t_o_waddr),
        .addr1   (o_weights_bram_rd_addr),
        .addr_out(weight_bram_addrb),
        .en0     (w2t_o_wen),
        .en1     (o_weights_bram_en),
        .en_out  (weight_bram_enb),
        .sel     (w_bram_rd_sel_mv)
    );


    // Partial Output BRAM Read Mux
    bram_read_port_mux #(
        .ADDR_WIDTH(TMP_BRAM_ADDR_WIDTH)
    )
    p_bram_read_port_mux (
        .addr0   (pq_d_addr),
        .addr1   (o_output_bram_addrb),
        .addr_out(partial_output_bram_addrb),
        .en0     (pq_d_en),
        .en1     (o_output_bram_enb),
        .en_out  (partial_output_bram_enb),
        .sel     (p_bram_rd_sel_mv)
    );


    // Partial Output BRAM Write Mux
    bram_write_port_mux #(
        .ADDR_WIDTH(TMP_BRAM_ADDR_WIDTH),
        .DATA_WIDTH(TMP_BRAM_DATA_WIDTH)
    )
    u_bram_write_port_mux (
        .addr0   (w2t_o_taddr),
        .addr1   (o_output_bram_addra),
        .addr_out(partial_output_bram_addra),
        .din0    (w2t_o_tdata),
        .din1    (o_output_bram_dina),
        .din_out (partial_output_bram_dina),
        .en0     (w2t_o_ten),
        .en1     (o_output_bram_ena),
        .en_out  (partial_output_bram_ena),
        .sel     (p_bram_wr_sel_mv),
        .we0     (w2t_o_twea),
        .we1     (o_output_bram_wea),
        .we_out  (partial_output_bram_wea)
    );

    // MV Multiplier
    Mv_Multiplier #(
        .INPUT_WIDTH           (INPUT_WIDTH),
        .VECTOR_LEN            (VECTOR_LEN),
        .VECTOR_LEN_CNT_WIDTH  (VECTOR_LEN_CNT_WIDTH),
        .VECTOR_BLK_CNT_WIDTH  (VECTOR_BLK_CNT_WIDTH),
        .OUTPUT_WIDTH          (OUTPUT_WIDTH),
        .TMP_BRAM_ADDR_WIDTH   (TMP_BRAM_ADDR_WIDTH),
        .TMP_BRAM_DATA_WIDTH   (TMP_BRAM_DATA_WIDTH),
        .DATA_BRAM_ADDR_WIDTH  (DATA_BRAM_ADDR_WIDTH),
        .WEIGHT_BRAM_ADDR_WIDTH(WEIGHT_BRAM_ADDR_WIDTH),
        .CONFIG_LEN            (CONFIG_WIDTH)
    )
    u_Mv_Multiplier (
        .i_clk                 (ap_clk),
        .i_config              (mv_config),
        .i_config_valid        (mv_c_valid),
        .i_input_data          (i_input_data),
        .i_output_bram_doutb   (partial_output_bram_doutb),
        .i_rstn                (ap_rst_n),
        .i_stall               (mv_stall),
        .i_weights_data        (weight_bram_doutb),
        .o_data_bram_en        (o_data_bram_en),
        .o_data_bram_rd_addr   (o_data_bram_rd_addr),
        .o_data_valid          (mv_comp_done),
        .o_new_in_vector       (mv_vector_done),
        .o_output_bram_addra   (o_output_bram_addra),
        .o_output_bram_addrb   (o_output_bram_addrb),
        .o_output_bram_dina    (o_output_bram_dina),
        .o_output_bram_ena     (o_output_bram_ena),
        .o_output_bram_enb     (o_output_bram_enb),
        .o_output_bram_wea     (o_output_bram_wea),
        .o_ready               (mv_c_ready),
        .o_weights_bram_en     (o_weights_bram_en),
        .o_weights_bram_rd_addr(o_weights_bram_rd_addr)
    );


    // Post Quantizer

    multiplier_post_quant_top #(
        .D_BRAM_WIDTH(P_BRAM_WIDTH),
        .D_BRAM_DEPTH(P_BRAM_DEPTH),
        .O_BRAM_WIDTH(D_BRAM_WIDTH),
        .O_BRAM_DEPTH(D_BRAM_DEPTH),
        .CONFIG_WIDTH(CONFIG_WIDTH),
        .INPUT_WIDTH (PQ_INPUT_WIDTH),
        .OUTPUT_WIDTH(PQ_OUTPUT_WIDTH)
    )
    u_multiplier_post_quant_top (
        .clk      (ap_clk),
        .config_in(postq_config),
        .d_addr   (pq_d_addr),
        .d_din    (partial_output_bram_doutb),
        .d_en     (pq_d_en),
        .o_addr   (pq_o_addr),
        .o_dout   (pq_o_dout),
        .o_en     (pq_o_en),
        .o_we     (pq_o_we),
        .ready_out(postq_c_ready),
        .rstn     (ap_rst_n),
        .valid_in (postq_c_valid)
    );

endmodule