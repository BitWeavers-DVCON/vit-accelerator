`timescale 1ns / 1ps

module clock_gen(
        clk,
        reset
    );

    localparam      CLK_PERIOD          = 10;

    output logic    clk;
    output logic    reset;

    initial begin
        reset = 1;
        $display("Clock Generator -> Asserting global reset signal");
        repeat(40) begin
            @(posedge clk);
        end
        reset = 0;
    end

    initial begin
        clk = 0;
        forever begin
            #CLK_PERIOD clk = ~clk;
        end
    end

endmodule