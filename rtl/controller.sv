
module controller #(
    // Data buffer
    parameter D_BRAM_WIDTH = 64,    // in bytes
    parameter D_BRAM_DEPTH = 256,
    parameter D_ADDR_WIDTH = $clog2(D_BRAM_DEPTH),

    // Weight buffer
    parameter W_BRAM_WIDTH = 64,    // in bytes
    parameter W_BRAM_DEPTH = 1024,
    parameter W_ADDR_WIDTH = $clog2(W_BRAM_DEPTH),

    // Partial output buffer
    parameter P_BRAM_WIDTH = 1,     // in words (32-bit)
    parameter P_BRAM_DEPTH = 2048,
    parameter P_ADDR_WIDTH = $clog2(P_BRAM_DEPTH),

    parameter CONFIG_WIDTH = 32,
    parameter DATA_WIDTH = 8,
    parameter INTERM_WIDTH = 32, // output of MV or MM multipliers
    parameter EXP_WIDTH = $clog2(INTERM_WIDTH),

    // BRAM  base addresses for CDMA 
    parameter MEM_ADDR_WIDTH = 32,
    parameter [MEM_ADDR_WIDTH-1:0] MEM_BASE_ADDR = 32'hC4000000,
    parameter [MEM_ADDR_WIDTH-1:0] DATA_BASE_ADDR = 32'hC0000000,
    parameter [MEM_ADDR_WIDTH-1:0] WEIGHT_BASE_ADDR = 32'hC2000000,

    parameter int NUM_1D_DENSE_LAYERS = 3,   
    
    // Dimensions of vectors for the 1D dense layers from 1st to last
    parameter [15:0] LAYER_SIZES[NUM_1D_DENSE_LAYERS+1] = {16384, 2048, 1024, 2},

    // Quantization parameters for each layer
    // TODO: fetch these from memory
    parameter [DATA_WIDTH-1:0]  QZ_DATA[NUM_1D_DENSE_LAYERS+1]  = {-120, -120, -120, -120}, // q_z for vector data
    parameter [DATA_WIDTH-1:0]  QZ_WEIGHTS[NUM_1D_DENSE_LAYERS] = {10, 10, 10},
    parameter [31:0]            QM_OUT[NUM_1D_DENSE_LAYERS]     = {32'd1350620978, 32'd1350620978, 32'd1350620978},
    parameter [EXP_WIDTH-1:0]   QN_OUT[NUM_1D_DENSE_LAYERS]     = {5'd9, 5'd9, 5'd9},
    parameter [NUM_1D_DENSE_LAYERS-1:0]               RELU      = {1'b1, 1'b1, 1'b1}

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
    output logic [2:0][MEM_ADDR_WIDTH-1:0] fetch_config,      // Data about what to fetch

    // Interface to connect with weight-to-temp copying module
    input logic copy_done,
    output logic copy_start,
    output logic [W_ADDR_WIDTH-1:0] copy_w_start_addr,
    output logic [P_ADDR_WIDTH-1:0] copy_p_start_addr,
    output logic [W_ADDR_WIDTH-1:0] copy_num_rows,

    output logic p_bram_rd_sel_mv,   // If 1, MV can read from BRAM otherwise postq 
    output logic p_bram_wr_sel_mv,   // If 1, MV can write to BRAM otherwise copying module 
    output logic w_bram_rd_sel_mv,   // If 1, MV can read otherwise copying module
    output logic d_bram_sel_mv,   // If 1, MV can read otherwise postq can write

    // Last weight buffer write byte address, for multiple weight fetching logic
    input logic [W_ADDR_WIDTH + $clog2(W_BRAM_WIDTH) - 1:0] w_byte_addra,
    input logic w_byte_ena
);

    localparam MV_NUM_CONFIGS = 3;
    localparam POSTQ_NUM_CONFIGS = 4;

    // Log to enable bit shifting
    localparam [7:0] D_BRAM_WIDTH_LOG = $clog2(D_BRAM_WIDTH);
    localparam [7:0] W_BRAM_WIDTH_LOG = $clog2(W_BRAM_WIDTH);
    localparam [7:0] P_BRAM_WIDTH_LOG = $clog2(P_BRAM_WIDTH);

    // Log of layer sizes, used for finding number of weights later
    typedef bit [7:0] _layer_sizes_type [NUM_1D_DENSE_LAYERS+1];
    function _layer_sizes_type LOG_SIZE();
        for (int i = 0; i < NUM_1D_DENSE_LAYERS+1; i++) begin
            LOG_SIZE[i] = int'($clog2(LAYER_SIZES[i]));
        end
    endfunction

    localparam bit [7:0] LOG_LAYER_SIZES[NUM_1D_DENSE_LAYERS+1] = LOG_SIZE();

    // Total number of weights in bytes
    function automatic int TOTAL_1D_WEIGHT_SIZE();
        int sum;
        sum = 0;
        for (int i = 0; i < NUM_1D_DENSE_LAYERS; i++) begin
            sum = sum + (LAYER_SIZES[i] * LAYER_SIZES[i+1]);
        end
        return sum;
    endfunction

    localparam [31:0] TOTAL_1D_WEIGHT_BYTES = TOTAL_1D_WEIGHT_SIZE();

    function automatic int TOTAL_1D_BIAS_COUNT();
        int sum;
        sum = 0;
        for (int i = 0; i < NUM_1D_DENSE_LAYERS; i++) begin
            sum = sum + LAYER_SIZES[i+1];
        end
        return sum;
    endfunction

    localparam [31:0] TOTAL_1D_BIAS_BYTES = 4 * TOTAL_1D_BIAS_COUNT();

    // Base addresses for each BRAM
    // Data buffer needs both read and write
    logic [D_ADDR_WIDTH-1:0] d_rd_start_addr = 0; 
    logic [D_ADDR_WIDTH-1:0] d_wr_start_addr = (LAYER_SIZES[0] >> $clog2(D_BRAM_WIDTH));
    logic [W_ADDR_WIDTH-1:0] w_start_addr = 0;
    logic [P_ADDR_WIDTH-1:0] p_start_addr = 0;

    // Starting BRAM addresses, will be changed sequentially for each layer computation
    logic [D_ADDR_WIDTH-1:0] d_rd_base;
    logic [D_ADDR_WIDTH-1:0] d_wr_base;
    logic [W_ADDR_WIDTH-1:0] w_base;
    logic [P_ADDR_WIDTH-1:0] p_base;

    // Starting memory addresses for data, biases and weights in a given layer
    logic [MEM_ADDR_WIDTH-1:0] mem_w_base;

    // External signals
    logic start;    // Start signal
    logic [MEM_ADDR_WIDTH-1:0] mem_d_rd_start_addr;   // data read start
    logic [MEM_ADDR_WIDTH-1:0] mem_d_wr_start_addr;   // data write start
    logic [MEM_ADDR_WIDTH-1:0] mem_b_start_addr;      // biases read start

    // Post-quantization config buffer contents for each layer
    logic                   [CONFIG_WIDTH-1:0]                postq_config_buffer[NUM_1D_DENSE_LAYERS][POSTQ_NUM_CONFIGS];

    // Matrix-vector multiplier config buffer contents for each layer
    logic                   [CONFIG_WIDTH-1:0]              mv_config_buffer[NUM_1D_DENSE_LAYERS][MV_NUM_CONFIGS];

    // Configurations for each layer, except for addresses

    /*** post-quantization ***/
    // Configurations, given from MSB to LSB
    // 0: address of data buffer (output), address of temp buffer (input)
    //      [11 bit, 11 bit]
    // 1: no. of rows to process, valid pattern (default is 11111.., only exception could be the layer with 2 outputs) - 
    //      and relu_enable 
    //      [11 bit, VECTOR_LEN bits, 1 bit]
    // 2: q_m (32 bit)
    // 3: q_z, q_n (8 bit, 5 bit)

    localparam [P_BRAM_WIDTH-1:0] VALID_PATTERN = {(P_BRAM_WIDTH){1'b1}};

    // Assign configurations for each layer
    genvar i;
    generate
        for (i = 0; i < NUM_1D_DENSE_LAYERS; i++) begin 
            // address configs are combinationally given, they will be changed by d_base, p_base etc sequentially
            assign postq_config_buffer[i][0] = {{(CONFIG_WIDTH - D_ADDR_WIDTH - P_ADDR_WIDTH){1'b0}}, d_wr_base, p_base}; // out_base, in_base

            assign postq_config_buffer[i][1] = {{(CONFIG_WIDTH - P_ADDR_WIDTH - P_BRAM_WIDTH - 1){1'b0}}, 
                                                ((LAYER_SIZES[i+1] < P_BRAM_WIDTH) ? 1 : (LAYER_SIZES[i+1] >> P_BRAM_WIDTH_LOG)), // n_rows
                                                VALID_PATTERN, RELU[i]}; // valid_pattern, relu_en

            assign postq_config_buffer[i][2] = QM_OUT[i];
            assign postq_config_buffer[i][3] = {{(CONFIG_WIDTH - EXP_WIDTH - DATA_WIDTH){1'b0}}, QZ_DATA[i+1], QN_OUT[i]};   // q_z, q_n
        end
    endgenerate

    /*** MV-quantization ***/
    // Configurations, given from MSB to LSB
    // 0: address of weight buffer (input), address of data buffer (input)
    //      [No. of bits are parameterized]
    // 1: output vector length, input vector length (of the actual dense layer)
    //      [16 bit, 16 bit]
    // 2: q_z, address of temp buffer (output)
    //      [8 bit, parameterized]

    // Assign configurations for each layer
    generate
        for (i = 0; i < NUM_1D_DENSE_LAYERS; i++) begin 
            // address configs are combinationally given, they will be changed by d_base, p_base etc sequentially
            assign mv_config_buffer[i][0] = {{(CONFIG_WIDTH - D_ADDR_WIDTH - W_ADDR_WIDTH){1'b0}}, w_base, d_rd_base}; // w_base, d_base

            assign mv_config_buffer[i][1] = {LAYER_SIZES[i+1], LAYER_SIZES[i]}; // output_vector_len, input_vector_len

            assign mv_config_buffer[i][2] = {{(CONFIG_WIDTH - P_ADDR_WIDTH - 2*DATA_WIDTH){1'b0}}, QZ_WEIGHTS[i], QZ_DATA[i], p_base};   // q_z, o_base
        end
    endgenerate

    // Other registers and variables
    logic [15:0] in_counter;
    logic [2:0] dense_idx;  // which dense layer are we in currently
    logic [31:0] weight_left_counter, fetch_weight_bytes;   // how many weights left to fetch
    logic fetch_weight_start, fetch_weight_start_prev;
    logic fetch_prev_valid; 
    logic copy_bias_done;
    logic [W_ADDR_WIDTH-1:0] w_read_pointer, w_write_pointer;   // To check whether weights have been loaded
    logic [7:0] w_block_size_log;    // Log of no. of rows needed for one computation block

    // States
    enum logic [3:0] {
        IDLE,
        FETCH_D,    // Start fetching data
        FETCH_B,    // Start fetching biases
        FETCH_W,    // Wait until bias fetching is done
        SET_ADDR,   // Set BRAM base addresses
        MV_WAIT_READY,  // Wait until MV multiplier is ready
        MV_CONFIG,      // Give configs to MV multiplier
        MV_WAIT_DONE,   // Wait until multiplication is done
        POSTQ_WAIT_READY,   // Wait until post quantization module is ready
        POSTQ_CONFIG,       // Give configs to post quantization
        POSTQ_WAIT_DONE,    // Wait until post quantization is done
        WRITE_D,            // Write final output to memory
        WRITE_WAIT_DONE     // Wait until write is done
    } state, next_state;

    // Start signal
    assign start = ext_config[0][0];

    // Computation for all layers done
    assign done = (state == WRITE_WAIT_DONE) && (next_state == IDLE);

    // Give P-BRAM read access to MV multiplier 
    assign p_bram_rd_sel_mv = (state == MV_CONFIG) || (state == MV_WAIT_DONE);  // otherwise postq
    assign p_bram_wr_sel_mv = (state == MV_CONFIG) || (state == MV_WAIT_DONE);  // otherwise weight to temp
    assign w_bram_rd_sel_mv = (state == MV_CONFIG) || (state == MV_WAIT_DONE);  // otherwise weight to temp
    assign d_bram_sel_mv    = (state == MV_CONFIG) || (state == MV_WAIT_DONE); // otherwise postq can write

    // Copy data to temp buffer when waiting for weights to be fetched and biases have not been copied yet
    assign copy_start = (state == FETCH_W) && (next_state == SET_ADDR) && (!copy_bias_done);
    assign copy_w_start_addr = w_start_addr;
    assign copy_p_start_addr = p_start_addr;
    assign copy_num_rows = (TOTAL_1D_BIAS_BYTES >> $clog2(W_BRAM_WIDTH)) + 1;

    assign fetch_weight_bytes = (weight_left_counter > W_BRAM_WIDTH * W_BRAM_DEPTH) ? (W_BRAM_WIDTH * W_BRAM_DEPTH) : weight_left_counter;

    assign w_block_size_log = LOG_LAYER_SIZES[dense_idx+1]; 

    // Stall if read pointer is in the same position as write pointer
    assign mv_stall = ((w_read_pointer >> w_block_size_log) == (w_write_pointer >> w_block_size_log));

    // State machine
    always_comb begin : stateMachine
        case (state)
            IDLE:               next_state = (start) ? FETCH_D : IDLE;
            FETCH_D:            next_state = (fetch_c_ready && fetch_prev_valid) ? FETCH_B : FETCH_D;
            FETCH_B:            next_state = (fetch_c_ready && fetch_prev_valid) ? FETCH_W : FETCH_B;  
            FETCH_W:            next_state = (fetch_c_ready) ? SET_ADDR : FETCH_W;
            SET_ADDR:           next_state = MV_WAIT_READY;
            MV_WAIT_READY:      next_state = (mv_c_ready && copy_bias_done) ? MV_CONFIG : MV_WAIT_READY;
            MV_CONFIG:          next_state = (in_counter == MV_NUM_CONFIGS - 1) ? MV_WAIT_DONE : MV_CONFIG;
            MV_WAIT_DONE:       next_state = (mv_comp_done) ? POSTQ_WAIT_READY : MV_WAIT_DONE;  
            POSTQ_WAIT_READY:   next_state = (postq_c_ready) ? POSTQ_CONFIG : POSTQ_WAIT_READY;
            POSTQ_CONFIG:       next_state = (in_counter == POSTQ_NUM_CONFIGS - 1) ? POSTQ_WAIT_DONE : POSTQ_CONFIG;
            POSTQ_WAIT_DONE:    next_state = (postq_c_ready) ? ((dense_idx == NUM_1D_DENSE_LAYERS-1) ? WRITE_D : SET_ADDR) : POSTQ_WAIT_DONE;
            WRITE_D:            next_state = (fetch_c_ready && fetch_prev_valid) ? WRITE_WAIT_DONE : WRITE_D;
            WRITE_WAIT_DONE:    next_state = (fetch_c_ready) ? IDLE : WRITE_WAIT_DONE;
            default:            next_state = IDLE;
        endcase
    end

    // State assignment
    always_ff @(posedge clk) begin
        state <= (!rstn) ? IDLE : next_state;
    end

    // Other sequential assignments (saved variables)
    always_ff @(posedge clk) begin
        if (!rstn || (state == IDLE)) begin
            fetch_prev_valid <= 0;
            fetch_weight_start_prev <= 0;
            copy_bias_done <= 0;
            w_write_pointer <= w_start_addr;
        end
        else begin
            fetch_prev_valid <= fetch_c_valid;    // Previous value of fetch_c_valid
            fetch_weight_start_prev <= fetch_weight_start;
            copy_bias_done <= (copy_done) ? 1 : copy_bias_done;     // update value to 1 only if done is given

            if (state == FETCH_W) begin
                w_write_pointer <= w_start_addr;
            end else if (fetch_weight_start_prev && (!fetch_weight_start)) begin
                // End of weight fetching
                w_write_pointer <= w_write_pointer + 1;
            end else begin
                w_write_pointer <= (w_byte_ena) ? (w_byte_addra >> W_BRAM_WIDTH_LOG) : w_write_pointer;
            end
        end
    end

    // w_read_pointer assignment 
    always_ff @(posedge clk) begin
        if (!rstn) w_read_pointer <= 'b0;
        else if (state == IDLE) w_read_pointer <= 'b0;
        else if (state == MV_CONFIG) w_read_pointer <= w_base;   // Starting address for that layer
        // Add the amount of rows used by mv_vector_done
        else if (state == MV_WAIT_DONE) w_read_pointer <= (mv_vector_done) ? (w_read_pointer + LAYER_SIZES[dense_idx+1]) : w_read_pointer;
        else w_read_pointer <= w_read_pointer;
    end

    always_ff @( posedge clk ) begin : stateAction
        if (!rstn) begin
            in_counter <= 'b0;
            dense_idx <= 'b0;

            mv_c_valid <= 0;
            postq_c_valid <= 0;
            mv_config <= 'b0;
            postq_config <= 'b0;

            d_rd_base <= 'b0;
            d_wr_base <= 'b0;
            w_base <= 'b0;
            p_base <= 'b0;
        end
        else begin
            case (state)
                IDLE : begin
                    in_counter <= 'b0;
                    dense_idx <= 'b0;
                end

                FETCH_D : begin
                    
                end

                FETCH_B : begin
                    
                end

                FETCH_W : begin
                    
                end

                SET_ADDR : begin
                    // Set the starting addresses
                    if (dense_idx == 0) begin   // data are at starting addresses
                        d_rd_base <= d_rd_start_addr;
                        d_wr_base <= d_wr_start_addr;
                        w_base <= w_start_addr;
                        p_base <= p_start_addr;
                    end
                    else begin
                        // Increment the addresses based on the layer sizes of the previous dense layer
                        d_rd_base <= d_wr_base;     // Previous written output is the input for the next layer
                        d_wr_base <= d_wr_base + (LAYER_SIZES[dense_idx] >> D_BRAM_WIDTH_LOG);
                        w_base <= w_base + ((LAYER_SIZES[dense_idx-1] >> W_BRAM_WIDTH_LOG) << LOG_LAYER_SIZES[dense_idx]);
                        p_base <= p_base + postq_config_buffer[dense_idx-1][1][(P_BRAM_WIDTH+1)+:P_ADDR_WIDTH];   // no. of output rows
                    end
                end

                MV_WAIT_READY : begin
                    // Wait until mv multiplier is ready
                    in_counter <= 'b0;
                end

                MV_CONFIG : begin
                    // Send configs and increment config counter
                    mv_c_valid <= 1;
                    mv_config <= mv_config_buffer[dense_idx][in_counter];
                    in_counter <= in_counter + 1;
                end

                MV_WAIT_DONE : begin
                    // Wait until multiplier done
                    mv_c_valid <= 0;
                end

                POSTQ_WAIT_READY : begin
                    // Wait until post quantization module is ready
                    in_counter <= 'b0;
                    // Keep the first config given
                    postq_c_valid <= 1;
                    postq_config <= postq_config_buffer[dense_idx][0];
                end

                POSTQ_CONFIG : begin
                    // Send configs and increment config counter
                    postq_c_valid <= 1;
                    postq_config <= postq_config_buffer[dense_idx][in_counter];
                    in_counter <= in_counter + 1;
                end

                POSTQ_WAIT_DONE : begin
                    // Wait until post quantization done
                    postq_c_valid <= 0;
                    if (postq_c_ready) begin
                        dense_idx <= dense_idx + 1;
                    end else begin
                        dense_idx <= dense_idx;
                    end
                end

                WRITE_D : begin
                    
                end

                WRITE_WAIT_DONE : begin
                    
                end

                default : begin
                    in_counter <= in_counter;
                    dense_idx <= dense_idx;

                    mv_c_valid <= mv_c_valid;
                    postq_c_valid <= postq_c_valid;
                    mv_config <= mv_config;
                    postq_config <= postq_config;

                    d_rd_base <= d_rd_base;
                    d_wr_base <= d_wr_base;
                    w_base <= w_base;
                    p_base <= p_base;
                end 
            endcase
        end
    end

    // Data fetching sequential logic 

    always_ff @( posedge clk ) begin : fetchAction
        if (!rstn) begin
            fetch_c_valid <= 0;
            fetch_config <= 'b0;
            weight_left_counter <= TOTAL_1D_WEIGHT_BYTES;
            fetch_weight_start <= 0;

            mem_d_rd_start_addr <= 'b0;
            mem_d_wr_start_addr <= 'b0;
            mem_b_start_addr <= 'b0;
            mem_w_base <= 'b0;
        end
        else begin
            case (state)
                IDLE : begin
                    weight_left_counter <= TOTAL_1D_WEIGHT_BYTES;
                    fetch_weight_start <= 0;
                    
                    // Save external configurations (memory base addresses)
                    if (start) begin
                        mem_d_rd_start_addr <= ext_config[1];
                        mem_d_wr_start_addr <= ext_config[2];
                        mem_b_start_addr <= ext_config[3];
                        mem_w_base <= ext_config[4];
                    end else begin
                        mem_d_rd_start_addr <= mem_d_rd_start_addr;
                        mem_d_wr_start_addr <= mem_d_wr_start_addr;
                        mem_b_start_addr <= mem_b_start_addr;
                        mem_w_base <= mem_w_base;
                    end
                end

                FETCH_D : begin
                    // Fetch the data, one time process
                    // Format: {num bytes, dest address, source address}
                    if (fetch_c_ready) begin
                        fetch_c_valid <= (fetch_prev_valid) ? 0 : 1;
                        fetch_config <= {LAYER_SIZES[0], 
                                        DATA_BASE_ADDR + (d_rd_start_addr << D_BRAM_WIDTH_LOG),    // Convert to byte address
                                        MEM_BASE_ADDR + (mem_d_rd_start_addr << 2)};
                    end 
                    else begin
                        fetch_c_valid <= 0;
                        fetch_config <= fetch_config;
                    end
                end

                FETCH_B : begin
                    // Fetch the biases, one time process
                    if (fetch_c_ready) begin   
                        // Fetch the bias values into weight buffer
                        fetch_c_valid <= (fetch_prev_valid) ? 0 : 1;
                        fetch_config <= {TOTAL_1D_BIAS_BYTES, 
                                        WEIGHT_BASE_ADDR + (w_start_addr << W_BRAM_WIDTH_LOG), 
                                        MEM_BASE_ADDR + (mem_b_start_addr << 2)};
                    end 
                    else begin
                        fetch_c_valid <= 0;
                        fetch_config <= fetch_config;
                    end
                end

                WRITE_D : begin
                    // Write output back to memory
                    if (fetch_c_ready) begin
                        fetch_c_valid <= (fetch_prev_valid) ? 0 : 1;
                        fetch_config <= {LAYER_SIZES[NUM_1D_DENSE_LAYERS], 
                                        MEM_BASE_ADDR + (mem_d_wr_start_addr << 2),
                                        DATA_BASE_ADDR + (d_wr_base << D_BRAM_WIDTH_LOG)};    // Convert to byte address
                    end 
                    else begin
                        fetch_c_valid <= 0;
                        fetch_config <= fetch_config;
                    end
                end

                WRITE_WAIT_DONE : begin
                    
                end

                default : begin
                    // During the computation stages, fetch weights if needed
                    if ((|fetch_weight_bytes) && fetch_c_ready) begin   // Ready is asserted
                        // Fetch the weight values into weight buffer
                        // Fetch all if there is space, otherwise fetch until full
                        fetch_c_valid <= (fetch_prev_valid) ? 0 : 1;
                        fetch_config <= {fetch_weight_bytes, 
                                        WEIGHT_BASE_ADDR + (w_start_addr << W_BRAM_WIDTH_LOG), 
                                        MEM_BASE_ADDR + (mem_w_base << 2)};
                        weight_left_counter <= (fetch_prev_valid) ? (weight_left_counter - fetch_weight_bytes) : weight_left_counter;
                        mem_w_base <= (fetch_prev_valid) ? (mem_w_base + (fetch_weight_bytes >> 2)) : mem_w_base;
                        fetch_weight_start <= 1;
                    end 
                    else begin
                        fetch_c_valid <= 0;
                        fetch_config <= fetch_config;   // Keep previous
                        weight_left_counter <= weight_left_counter;
                        mem_w_base <= mem_w_base;
                        fetch_weight_start <= (fetch_c_ready) ? 0 : fetch_weight_start;     // Indicate weight fetching done
                    end
                end
            endcase
        end
    end

endmodule