`timescale 1ns/1ps
module tb_moore_fsm;

    reg clk = 0;
    reg reset;
    wire [1:0] state;

    moore_fsm uut (
        .clk(clk),
        .reset(reset),
        .state(state)
    );

    always #5 clk = ~clk;  // 10ns clock period

    initial begin
        $dumpfile("moore_fsm.vcd");
        $dumpvars(0, tb_moore_fsm);

        reset = 1;
        #12 reset = 0;

        #100;
        $finish;
    end

    initial begin
        $monitor("Time=%0t reset=%b state=%b", $time, reset, state);
    end

endmodule
