`timescale 1ns / 1ps

module weight_to_temp_buffer_tb;

    // localparams
    localparam int WEIGHT_BUF_WIDTH = 512; // in bits
    localparam int WEIGHT_BUF_DEPTH = 2048;
    localparam int TMP_BUF_WIDTH = 64; // in bits
    localparam int TMP_BUF_DEPTH = 2048;
    localparam CLK_PERIOD = 10; // 100 MHz clock
    localparam int SUB_CNT_LIMIT = WEIGHT_BUF_WIDTH / TMP_BUF_WIDTH;

    // Signals
    logic i_clk, i_rstn;
    logic [$clog2(WEIGHT_BUF_DEPTH)-1:0] o_waddr;
    logic [WEIGHT_BUF_WIDTH-1:0] i_wdata;
    logic o_wen;
    logic [$clog2(TMP_BUF_DEPTH)-1:0] o_taddr;
    logic [TMP_BUF_WIDTH-1:0] o_tdata;
    logic o_ten, o_twea;
    logic [$clog2(WEIGHT_BUF_DEPTH)-1:0] i_wbuf_start_addr;
    logic [$clog2(TMP_BUF_DEPTH)-1:0] i_tbuf_start_addr;
    logic [$clog2(WEIGHT_BUF_DEPTH)-1:0] i_num_transfers;
    logic i_start_signal;
    logic o_finish_signal;

    logic [SUB_CNT_LIMIT-1:0][TMP_BUF_WIDTH-1:0] weight_buffer_data;
    logic [SUB_CNT_LIMIT-1:0][TMP_BUF_WIDTH-1:0] temp_buffer_data;

    // Instantiate the DUT (Device Under Test)
    Weight_to_Temp_Buffer #(
        .WEIGHT_BUF_WIDTH(WEIGHT_BUF_WIDTH),
        .WEIGHT_BUF_DEPTH(WEIGHT_BUF_DEPTH),
        .TMP_BUF_WIDTH(TMP_BUF_WIDTH),
        .TMP_BUF_DEPTH(TMP_BUF_DEPTH)
    ) dut (.*);

    // Instantiate source BRAM (Weight Buffer)
    weight_buffer weight_bram (
        .clka(i_clk),
        .ena(o_wen),
        .wea(1'b0),
        .addra(o_waddr),
        .dina({WEIGHT_BUF_WIDTH{1'b0}}),
        .douta(i_wdata)
    );

    // Instantiate destination BRAM (Temp Buffer)
    temp_buffer temp_bram (
        .clka(i_clk),
        .ena(o_ten),
        .wea(o_twea),
        .addra(o_taddr),
        .dina(o_tdata),
        .douta()
    );

    // Clock generation
    initial begin
        i_clk = 1'b0;
        forever #(CLK_PERIOD/2) i_clk = ~i_clk;
    end

    // Test sequence
    initial begin
        // Reset the DUT
        i_rstn = 1'b1;
        #100;
        i_rstn = 1'b0;
        i_start_signal = 1'b0;
        i_wbuf_start_addr = 1;
        i_tbuf_start_addr = 3;
        i_num_transfers = 4;
        # (2 * CLK_PERIOD);
        i_rstn = 1'b1;

        // Start the transfer
        i_start_signal = 1'b1;
        # CLK_PERIOD;
        i_start_signal = 1'b0;

        // Wait for the transfer to complete
        wait(o_finish_signal);

        #20;

        for (int i = 0; i < i_num_transfers; i++) begin
            weight_buffer_data = weight_bram.inst.native_mem_module.blk_mem_gen_v8_4_8_inst.memory[i_wbuf_start_addr + i];
            for (int j = 0; j < SUB_CNT_LIMIT; j++) begin
                temp_buffer_data[j] = temp_bram.inst.native_mem_module.blk_mem_gen_v8_4_8_inst.memory[i_tbuf_start_addr + i*SUB_CNT_LIMIT + j];
            end

            assert (temp_buffer_data == weight_buffer_data)
                $display("Line %d fetched", i_wbuf_start_addr + i);
            else
                $error("Line %d outputs does not match: result = %p, expected = %p", i_wbuf_start_addr + i, temp_buffer_data, weight_buffer_data);
        end

        // Finish simulation
        $finish;
    end

endmodule
