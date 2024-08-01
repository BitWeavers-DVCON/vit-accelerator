module Weight_to_Temp_Buffer #(
    parameter int WEIGHT_BUF_WIDTH = 512, // in bits
    parameter int WEIGHT_BUF_DEPTH = 2048,
    parameter int TMP_BUF_WIDTH = 128, // in bits
    parameter int TMP_BUF_DEPTH = 2048
)(
    input logic i_clk, i_rstn,

    // ports for weight buffer interfacing
    output logic [$clog2(WEIGHT_BUF_DEPTH)-1:0] o_waddr,
    input logic unsigned [WEIGHT_BUF_WIDTH-1:0] i_wdata,
    output logic o_wen,

    // ports for temp buffer interfacing
    output logic [$clog2(TMP_BUF_DEPTH)-1:0] o_taddr,
    output logic unsigned [TMP_BUF_WIDTH-1:0] o_tdata,
    output logic o_ten, o_twea,

    // ports for configurations
    input logic [$clog2(WEIGHT_BUF_DEPTH)-1:0] i_wbuf_start_addr,
    input logic [$clog2(TMP_BUF_DEPTH)-1:0] i_tbuf_start_addr,
    input logic [$clog2(WEIGHT_BUF_DEPTH)-1:0] i_num_transfers,
    input i_start_signal,
    output logic o_finish_signal
);

// local parameters
localparam int WEIGHT_BUF_ADDR_WIDTH = $clog2(WEIGHT_BUF_DEPTH);
localparam int TMP_BUF_ADDR_WIDTH =  $clog2(TMP_BUF_DEPTH);
localparam int SUB_CNT_LIMIT = WEIGHT_BUF_WIDTH / TMP_BUF_WIDTH;
localparam int SUB_CNT_WIDTH = $clog2(SUB_CNT_LIMIT);

// internal registers
logic [WEIGHT_BUF_ADDR_WIDTH-1:0] counter;
logic [SUB_CNT_WIDTH:0] sub_counter;

// states
enum logic [2:0] {
    IDLE, 
    WFETCH_1,
    WFETCH_2,
    WFETCH_3,
    TWRITE
} state, next_state;

// combinational assignments
assign o_wen = (state == WFETCH_1) || (state == WFETCH_2) || (state == WFETCH_3);
assign o_ten = (state == TWRITE);
assign o_twea = (state == TWRITE);
assign o_finish_signal = (state == TWRITE) && (next_state == IDLE);

// next state decoder
always_comb begin
    case (state)
        IDLE:           next_state = (i_start_signal) ? WFETCH_1 : IDLE;
        WFETCH_1:       next_state = WFETCH_2;
        WFETCH_2:       next_state = WFETCH_3;
        WFETCH_3:       next_state = TWRITE;
        TWRITE:         next_state = (sub_counter == SUB_CNT_LIMIT) ? ((counter == i_num_transfers) ? IDLE : (WFETCH_1)) : TWRITE;
        default:        next_state = IDLE;
    endcase
end

// state sequencer
always_ff@(posedge i_clk) begin
    if (i_rstn == 0) begin
        state <= IDLE;
        counter <= 0;
        sub_counter <= 0;
    end
    else begin
        state <= next_state;
    end

    if (next_state == WFETCH_1) begin
        o_waddr <= i_wbuf_start_addr + counter;
        counter <= counter + 1;
        sub_counter <= 0;
    end

    if (next_state == TWRITE) begin
        for (int i=0; i<2**SUB_CNT_WIDTH; i++) begin
            if (i == sub_counter)
                o_tdata <= i_wdata[i*TMP_BUF_WIDTH+:TMP_BUF_WIDTH];
        end

        o_taddr <= i_tbuf_start_addr + sub_counter + (counter-1)*SUB_CNT_LIMIT;
        sub_counter <= sub_counter + 1;
    end

    if (state == TWRITE && next_state == IDLE) begin
        counter <= 0;
    end
end


endmodule