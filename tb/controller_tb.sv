`timescale 1ns / 1ps

module controller_tb;

    localparam VECTOR_LEN = 16;     // Amount of parallelism for MV multiplier

    // Data buffer
    localparam D_BRAM_WIDTH = VECTOR_LEN;    // in bytes
    localparam D_BRAM_DEPTH = 256;
    localparam D_ADDR_WIDTH = $clog2(D_BRAM_DEPTH);

    // Weight buffer
    localparam W_BRAM_WIDTH = VECTOR_LEN;    // in bytes
    localparam W_BRAM_DEPTH = 2048;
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
    localparam [15:0] LAYER_SIZES[NUM_1D_DENSE_LAYERS+1] = {256, 64, 32, 2};

    // Quantization localparams for each layer
    localparam [DATA_WIDTH-1:0]  QZ_DATA[NUM_1D_DENSE_LAYERS+1]  = {-128, -128, -128, -128}; // q_z for vector data
    localparam [DATA_WIDTH-1:0]  QZ_WEIGHTS[NUM_1D_DENSE_LAYERS] = {0, 0, 0};
    localparam [31:0]            QM_OUT[NUM_1D_DENSE_LAYERS]     = {32'd2103822502, 32'd1733204841, 32'd1200914518};
    localparam [EXP_WIDTH-1:0]   QN_OUT[NUM_1D_DENSE_LAYERS]     = {5'd11, 5'd8, 5'd6};
    localparam [NUM_1D_DENSE_LAYERS-1:0]              RELU       = 3'b011;

    logic clk, rstn, start;

    // Base addresses for each BRAM
    // Data buffer needs both read and write
    logic [D_ADDR_WIDTH-1:0] d_rd_start_addr; 
    logic [D_ADDR_WIDTH-1:0] d_wr_start_addr, d_wr_end_addr;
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
        .QN_OUT(QN_OUT),
        .RELU(RELU)
    ) main_controller (.*);

    // Matrix-vector multiplier
    Mv_Multiplier #(
        .INPUT_WIDTH(DATA_WIDTH),
        .VECTOR_LEN(D_BRAM_WIDTH),  // Should be = W_BRAM_WIDTH
        .OUTPUT_WIDTH(INTERM_WIDTH),
        .TMP_BRAM_ADDR_WIDTH(P_ADDR_WIDTH),
        .TMP_BRAM_DATA_WIDTH(INTERM_WIDTH),
        .DATA_BRAM_ADDR_WIDTH(D_ADDR_WIDTH),
        .WEIGHT_BRAM_ADDR_WIDTH(W_ADDR_WIDTH),
        .CONFIG_LEN(CONFIG_WIDTH)
    ) multiplier (
        .i_clk(clk),
        .i_rstn(rstn),
        .i_config_valid(mv_c_valid),
        .i_config(mv_config),
        .i_input_data(d_doutb), // Data read from data BRAM
        .i_weights_data(w_doutb),   // Data read from weight BRAM
        .o_data_valid(mv_comp_done),
        .o_ready(mv_c_ready),
        .o_output_bram_addra(p_addra),
        .o_output_bram_dina(p_dina),
        .o_output_bram_ena(p_ena),
        .o_output_bram_wea(p_wea),
        .o_output_bram_addrb(p_addrb_mv),
        .i_output_bram_doutb(p_doutb),
        .o_output_bram_enb(p_enb_mv),
        .o_data_bram_rd_addr(d_addrb),
        .o_data_bram_en(d_enb),
        .o_weights_bram_rd_addr(w_addrb),
        .o_weights_bram_en(w_enb)
    );

    // Post-quantization module
    multiplier_post_quant_top #(
        .INPUT_WIDTH(INTERM_WIDTH), 
        .OUTPUT_WIDTH(DATA_WIDTH),
        .D_BRAM_WIDTH(P_BRAM_WIDTH),    // P is the input for this module
        .D_BRAM_DEPTH(P_BRAM_DEPTH),
        .O_BRAM_WIDTH(D_BRAM_WIDTH),
        .O_BRAM_DEPTH(D_BRAM_DEPTH),
        .CONFIG_WIDTH(CONFIG_WIDTH)) 
    post_quant_module (
        .clk(clk),
        .rstn(rstn),
        .d_addr(p_addrb_postq),
        .d_din(p_doutb),
        .d_en(p_enb_postq),
        .o_addr(d_addra),
        .o_dout(d_dina),
        .o_we(d_wea),
        .o_en(d_ena),
        .ready_out(postq_c_ready),
        .valid_in(postq_c_valid),
        .config_in(postq_config)
    );

    // Partial output buffer mux, 1 means mv
    bram_read_port_mux #(.ADDR_WIDTH(P_ADDR_WIDTH)) p_rd_mux (
        .addr1(p_addrb_postq),
        .addr2(p_addrb_mv),
        .addr_out(p_addrb),
        .en1(p_enb_postq),
        .en2(p_enb_mv),
        .en_out(p_enb),
        .sel(p_bram_rd_sel_mv)
    );

    // Define BRAMs
    temp_buffer_w32_d2048 partial_buffer (   //Temp_Buffer
        .clka(clk), 
        .ena(p_ena), 
        .wea(p_wea), 
        .addra(p_addra), 
        .dina(p_dina), 
        .clkb(clk), 
        .enb(p_enb), 
        .addrb(p_addrb), 
        .doutb(p_doutb));

    data_buffer_w512_d256 data_buffer (
        .clka(clk), 
        .ena(d_ena), 
        .wea(d_wea), 
        .addra(d_addra), 
        .dina(d_dina), 
        .clkb(clk), 
        .enb(d_enb), 
        .addrb(d_addrb), 
        .doutb(d_doutb));

    weight_buffer_w512_d1024 weight_buffer (
        .clka(clk), 
        .ena(w_ena), 
        .wea(w_wea), 
        .addra(w_addra), 
        .dina(w_dina), 
        .clkb(clk), 
        .enb(w_enb), 
        .addrb(w_addrb), 
        .doutb(w_doutb));

    // starting the clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Variables needed for verification
    localparam LAST_LAYER_SIZE = LAYER_SIZES[NUM_1D_DENSE_LAYERS];
    localparam int OUT_N_ROWS = (LAST_LAYER_SIZE < D_BRAM_WIDTH) ? 1 : LAST_LAYER_SIZE/D_BRAM_WIDTH;
    int fd;
    string txt;
    int exp_res_i = 0;
    int res_i;
    logic [LAST_LAYER_SIZE-1:0][DATA_WIDTH-1:0] expected_result, result;
    logic [D_BRAM_WIDTH-1:0][DATA_WIDTH-1:0] result_data_line;

    // stimulating the dut
    initial begin
        #1 rstn = 0;
        start = 0;

        #100 rstn = 1;

        d_rd_start_addr = 0;
        d_wr_start_addr = (LAYER_SIZES[0] >> $clog2(D_BRAM_WIDTH));
        w_start_addr = 0;
        p_start_addr = 0;

        start = 1;
        #20 start = 0;

        wait (done == 1);

        #20;

        // Read result
        res_i = 0;
        for (int i=0; i<OUT_N_ROWS; i++) begin
            result_data_line = data_buffer.inst.native_mem_module.blk_mem_gen_v8_4_8_inst.memory[d_wr_end_addr + i];

            read_out: for (int j = 0; j < D_BRAM_WIDTH; j++) begin
                result[res_i] = result_data_line[j];
                res_i = res_i + 1;
                if (res_i == LAST_LAYER_SIZE) disable read_out;
            end
        end

        // Read expected result
        fd = $fopen("results.txt", "r");

        read_file: while(!$feof(fd)) begin
            $fgets(txt, fd);
            expected_result[exp_res_i] = txt.atoi();
            exp_res_i = exp_res_i+1;
            if (exp_res_i == LAST_LAYER_SIZE) disable read_file;
        end

        // comparing the expected result with the actual result
        assert (expected_result == result)
            $display("Test passed");
        else
            $error("Outputs does not match: result = %p, expected = %p", result, expected_result);

        $finish;
    end

endmodule