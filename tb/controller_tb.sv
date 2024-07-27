`timescale 1ns / 1ps

module controller_tb;

    // Data buffer
    localparam D_BRAM_WIDTH = 64;    // in bytes
    localparam D_BRAM_DEPTH = 256;
    localparam D_ADDR_WIDTH = $clog2(D_BRAM_DEPTH);

    // Weight buffer
    localparam W_BRAM_WIDTH = 64;    // in bytes
    localparam W_BRAM_DEPTH = 1024;
    localparam W_ADDR_WIDTH = $clog2(W_BRAM_DEPTH);

    // Partial buffer
    localparam P_BRAM_WIDTH = 1;     // in words (32-bit)
    localparam P_BRAM_DEPTH = 2048;
    localparam P_ADDR_WIDTH = $clog2(P_BRAM_DEPTH);

    localparam CONFIG_WIDTH = 32;
    localparam DATA_WIDTH = 8;
    localparam INTERM_WIDTH = 32; // of MV or MM multipliers
    localparam EXP_WIDTH = $clog2(INTERM_WIDTH);

    localparam NUM_1D_DENSE_LAYERS = 3;   
    
    // Dimensions of vectors for the 1D dense layers from 1st to last
    localparam [15:0] LAYER_SIZES[NUM_1D_DENSE_LAYERS+1] = {16384, 2048, 1024, 2};

    // Quantization localparams for each layer
    localparam [DATA_WIDTH-1:0]  QZ_DATA[NUM_1D_DENSE_LAYERS+1]  = {-120, -120, -120, -120}; // q_z for vector data
    localparam [DATA_WIDTH-1:0]  QZ_WEIGHTS[NUM_1D_DENSE_LAYERS] = {10, 10, 10};
    localparam [31:0]            QM_OUT[NUM_1D_DENSE_LAYERS]     = {32'd1350620978, 32'd1350620978, 32'd1350620978};
    localparam [EXP_WIDTH-1:0]   QN_OUT[NUM_1D_DENSE_LAYERS]     = {5'd9, 5'd9, 5'd9};

    logic clk, rstn, start;

    // Base addresses for each BRAM
    // Data buffer needs both read and write
    logic [D_ADDR_WIDTH-1:0] d_rd_start_addr; 
    logic [D_ADDR_WIDTH-1:0] d_wr_start_addr;
    logic [W_ADDR_WIDTH-1:0] w_start_addr;
    logic [P_ADDR_WIDTH-1:0] p_start_addr;
    
    logic done;  // to signal that all computations are done

    // Ready-valid interface for post-quantization module
    logic postq_c_ready;
    logic postq_c_valid;
    logic [CONFIG_WIDTH-1:0] postq_config;

    // Ready-valid interface for MV multiplication module
    logic mv_c_ready;
    logic mv_comp_done;
    logic mv_c_valid;
    logic [CONFIG_WIDTH-1:0] mv_config;

    // Signals for inputting data into data BRAM
    logic unsigned [D_ADDR_WIDTH-1:0] d_addra;
    logic signed [D_BRAM_WIDTH-1:0][DATA_WIDTH-1:0] d_dina;
    logic d_ena;
    logic d_wea;

    // Reading from data BRAM
    logic unsigned [D_ADDR_WIDTH-1:0] d_addrb;
    logic signed [D_BRAM_WIDTH-1:0][DATA_WIDTH-1:0] d_doutb;
    logic d_enb;

    // Signals for inputting data into weight BRAM
    logic unsigned [W_ADDR_WIDTH-1:0] w_addra;
    logic signed [W_BRAM_WIDTH-1:0][DATA_WIDTH-1:0] w_dina;
    logic w_ena;
    logic w_wea;

    // Reading from weight BRAM
    logic unsigned [W_ADDR_WIDTH-1:0] w_addrb;
    logic signed [W_BRAM_WIDTH-1:0][DATA_WIDTH-1:0] w_doutb;
    logic w_enb;

    // Signals for writing data into partial output BRAM
    logic unsigned [P_ADDR_WIDTH-1:0] p_addra;
    logic signed [P_BRAM_WIDTH-1:0][INTERM_WIDTH-1:0] p_dina;
    logic p_ena;
    logic p_wea;

    // Reading from weight BRAM, multiplex between the two modules
    logic unsigned [P_ADDR_WIDTH-1:0] p_addrb, p_addrb_mv, p_addrb_postq;
    logic signed [P_BRAM_WIDTH-1:0][INTERM_WIDTH-1:0] p_doutb;
    logic p_enb, p_enb_mv, p_enb_postq;
    logic p_bram_rd_sel_mv;   // If 1, MV can ready from BRAM otherwise postq

    /*** Module Instantiation ***/

    // Controller
    controller #(
        .D_BRAM_WIDTH(D_BRAM_WIDTH),
        .D_BRAM_DEPTH(D_BRAM_DEPTH),
        .W_BRAM_WIDTH(W_BRAM_WIDTH),
        .W_BRAM_DEPTH(W_BRAM_DEPTH),
        .P_BRAM_WIDTH(P_BRAM_WIDTH),
        .P_BRAM_DEPTH(P_BRAM_DEPTH),
        .CONFIG_WIDTH(CONFIG_WIDTH),
        .DATA_WIDTH(DATA_WIDTH),
        .INTERM_WIDTH(INTERM_WIDTH),
        .NUM_1D_DENSE_LAYERS(NUM_1D_DENSE_LAYERS),
        .LAYER_SIZES(LAYER_SIZES),
        .QZ_DATA(QZ_DATA),
        .QZ_WEIGHTS(QZ_WEIGHTS),
        .QM_OUT(QM_OUT),
        .QN_OUT(QN_OUT)
    ) main_controller (.*);

    // 


endmodule