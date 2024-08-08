
module controller_top #(
    // Data buffer
    parameter D_BRAM_WIDTH = 64,    // in bytes
    parameter D_BRAM_DEPTH = 256,

    // Weight buffer
    parameter W_BRAM_WIDTH = 64,    // in bytes
    parameter W_BRAM_DEPTH = 1024,

    // Partial output buffer
    parameter P_BRAM_WIDTH = 1,     // in words (32-bit)
    parameter P_BRAM_DEPTH = 2048,

    parameter CONFIG_WIDTH = 32,

    // BRAM  base addresses for CDMA 
    parameter MEM_ADDR_WIDTH = 32,
    parameter [MEM_ADDR_WIDTH-1:0] MEM_BASE_ADDR = 32'hC4000000,
    parameter [MEM_ADDR_WIDTH-1:0] DATA_BASE_ADDR = 32'hC0000000,
    parameter [MEM_ADDR_WIDTH-1:0] WEIGHT_BASE_ADDR = 32'hC2000000

)(
    input logic clk, rstn,
    
    output logic done,  // to signal that all computations are done
    // TODO: check how the control is given back to the CPU

    // External configurations given by CPU
    // [0] : start
    // [1] : starting memory address for data
    // [2] : starting memory address to write data
    // [3] : starting memory address for biases
    // [4] : starting memory address for weights
    input logic [15:0][MEM_ADDR_WIDTH-1:0] ext_config,

    // Ready-valid interface for post-quantization module
    input logic postq_c_ready,
    output logic postq_c_valid,
    output logic [CONFIG_WIDTH-1:0] postq_config,

    // Ready-valid interface for MV multiplication module
    input logic mv_c_ready,
    input logic mv_comp_done,
    input logic mv_vector_done,
    output logic mv_c_valid,
    output logic [CONFIG_WIDTH-1:0] mv_config,
    output logic mv_stall,

    // Ready valid interface for memory fetch
    input logic fetch_c_ready,
    output logic fetch_c_valid,
    output logic [2:0][31:0] fetch_config,      // Data about what to fetch

    // Interface to connect with weight-to-temp copying module
    input logic copy_done,
    output logic copy_start,
    output logic [$clog2(W_BRAM_DEPTH)-1:0] copy_w_start_addr,
    output logic [$clog2(P_BRAM_DEPTH)-1:0] copy_p_start_addr,
    output logic [$clog2(W_BRAM_DEPTH)-1:0] copy_num_rows,

    output logic p_bram_rd_sel_mv,   // If 1, MV can ready from BRAM otherwise postq 
    output logic p_bram_wr_sel_mv,   // If 1, MV can write to BRAM otherwise copying module 
    output logic w_bram_rd_sel_mv,   // If 1, MV can read otherwise copying module
    output logic d_bram_sel_mv,   // If 1, MV can read otherwise postq can write

    // Last weight buffer write byte address, for multiple weight fetching logic
    input logic [$clog2(W_BRAM_WIDTH * W_BRAM_DEPTH) - 1:0] w_byte_addra,
    input logic w_byte_ena
);

    localparam D_ADDR_WIDTH = $clog2(D_BRAM_DEPTH);
    localparam W_ADDR_WIDTH = $clog2(W_BRAM_DEPTH);
    localparam P_ADDR_WIDTH = $clog2(P_BRAM_DEPTH);

    localparam DATA_WIDTH = 8;
    localparam INTERM_WIDTH = 32; // of MV or MM multipliers
    localparam EXP_WIDTH = $clog2(INTERM_WIDTH);

    /* Layer configurations - fixed for the accelerator */

    localparam NUM_1D_DENSE_LAYERS = 3;   
    
    // Dimensions of vectors for the 1D dense layers from 1st to last
    localparam [15:0] LAYER_SIZES[NUM_1D_DENSE_LAYERS+1] = {16384, 2048, 1024, 2};

    // Quantization localparams for each layer
    localparam [DATA_WIDTH-1:0]  QZ_DATA[NUM_1D_DENSE_LAYERS+1]  = {1, -111, -120, 58}; // q_z for vector data
    localparam [DATA_WIDTH-1:0]  QZ_WEIGHTS[NUM_1D_DENSE_LAYERS] = {0, 0, 0};
    localparam [31:0]            QM_OUT[NUM_1D_DENSE_LAYERS]     = {32'd1215853459, 32'd1350620978, 32'd1934030384};
    localparam [EXP_WIDTH-1:0]   QN_OUT[NUM_1D_DENSE_LAYERS]     = {5'd10, 5'd9, 5'd9};
    localparam [NUM_1D_DENSE_LAYERS-1:0]              RELU       = 3'b011; 

    /*localparam NUM_1D_DENSE_LAYERS = 2;   
    
    // Dimensions of vectors for the 1D dense layers from 1st to last
    localparam [15:0] LAYER_SIZES[NUM_1D_DENSE_LAYERS+1] = {2048, 1024, 2};

    // Quantization localparams for each layer
    localparam [DATA_WIDTH-1:0]  QZ_DATA[NUM_1D_DENSE_LAYERS+1]  = {-111, -120, 58}; // q_z for vector data
    localparam [DATA_WIDTH-1:0]  QZ_WEIGHTS[NUM_1D_DENSE_LAYERS] = {0, 0};
    localparam [31:0]            QM_OUT[NUM_1D_DENSE_LAYERS]     = {32'd1350620978, 32'd1934030384};
    localparam [EXP_WIDTH-1:0]   QN_OUT[NUM_1D_DENSE_LAYERS]     = {5'd9, 5'd9};
    localparam [NUM_1D_DENSE_LAYERS-1:0]              RELU       = 2'b01; */

    /*localparam NUM_1D_DENSE_LAYERS = 3;   
    
    // Dimensions of vectors for the 1D dense layers from 1st to last
    localparam [15:0] LAYER_SIZES[NUM_1D_DENSE_LAYERS+1] = {256, 64, 32, 2};
    // Quantization localparams for each layer
    localparam [DATA_WIDTH-1:0]  QZ_DATA[NUM_1D_DENSE_LAYERS+1]  = {-128, -128, -128, -128}; // q_z for vector data
    localparam [DATA_WIDTH-1:0]  QZ_WEIGHTS[NUM_1D_DENSE_LAYERS] = {0, 0, 0};
    localparam [31:0]            QM_OUT[NUM_1D_DENSE_LAYERS]     = {32'd1741966150, 32'd1592878093, 32'd1626456533};
    localparam [EXP_WIDTH-1:0]   QN_OUT[NUM_1D_DENSE_LAYERS]     = {5'd11, 5'd8, 5'd6};
    localparam [NUM_1D_DENSE_LAYERS-1:0]              RELU       = 3'b011;*/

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
        .QN_OUT(QN_OUT),
        .RELU(RELU),
        .MEM_BASE_ADDR(MEM_BASE_ADDR),
        .DATA_BASE_ADDR(DATA_BASE_ADDR),
        .WEIGHT_BASE_ADDR(WEIGHT_BASE_ADDR)
    ) main_controller (.*);

endmodule