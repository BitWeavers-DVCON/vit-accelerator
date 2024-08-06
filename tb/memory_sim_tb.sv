`timescale 1ns / 1ps

module memory_sim_tb();

    localparam MEM_WIDTH = 4;
    localparam DATA_WIDTH = 8;
    localparam MEM_DEPTH = 16384;
    localparam MEM_DATA_WIDTH = MEM_WIDTH * DATA_WIDTH;
    localparam MEM_ADDR_WIDTH = $clog2(MEM_DEPTH * MEM_WIDTH);

    logic [MEM_ADDR_WIDTH-1:0] ddr_mem_addr;
    logic clk;
    logic [MEM_DATA_WIDTH-1:0] ddr_mem_din;
    logic [MEM_DATA_WIDTH-1:0] ddr_mem_dout;
    logic ddr_mem_en;
    logic rst;
    logic [3:0] ddr_mem_we;

    logic [31:0] mem_d_wr_start_addr = 32'd4786;

    memory_sim #(
        .DATA_WIDTH(MEM_DATA_WIDTH),
        .DEPTH(MEM_DEPTH)
    ) ddr_memory (
        .byte_addr(ddr_mem_addr),
        .clk(clk),
        .rst(rst),
        .en(ddr_mem_en),
        .we(ddr_mem_we[0]),
        .din(ddr_mem_din),
        .dout(ddr_mem_dout)
    );

    initial begin
        clk = 0;
        forever begin
            #5 clk = ~clk;
        end
    end


    initial begin
        rst = 0;
        #10 rst = 1;
        #10 rst = 0;
        # 20
        ddr_mem_en = 1;

        for (int i = 0; i < 100; i += 4) begin
            ddr_mem_addr = i;
            @(posedge clk) #1
            $display("Memory [%d] = %h", i>>2, ddr_mem_dout);
        end

        #30
        ddr_mem_addr = ddr_mem_addr + 4;
        @(posedge clk) #1
        $display("Memory [%d] = %h", ddr_mem_addr>>2, ddr_mem_dout);

        #10
        ddr_mem_we = 1;
        ddr_mem_addr = 8588;
        ddr_mem_din = 32'h00001234;
        #10 ddr_mem_we = 0;

        #20
        $display("Memory [%d] = %h", ddr_mem_addr>>2, memory_sim.mem[ddr_mem_addr>>2]);


        for (int i = 400; i < 1200; i += 4) begin
            ddr_mem_addr = i;
            @(posedge clk) #1
            $display("Memory [%d] = %h", i>>2, ddr_mem_dout);
        end


        for (int i = 100; i < 400; i += 4) begin
            ddr_mem_addr = i;
            @(posedge clk) #1
            $display("Memory [%d] = %h", i>>2, ddr_mem_dout);
        end
        
        $finish();
    end

endmodule
