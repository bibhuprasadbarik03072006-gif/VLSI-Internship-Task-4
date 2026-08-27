`timescale 1ns/1ps
module tb_mealy_fsm;

    reg clk = 0;
    reg reset;
    reg in;
    wire out;

    mealy_fsm uut (
        .clk(clk),
        .reset(reset),
        .in(in),
        .out(out)
    );

    always #5 clk = ~clk;  // 10ns clock period

    initial begin
        $dumpfile("mealy_fsm.vcd");
        $dumpvars(0, tb_mealy_fsm);

        reset = 1; in = 0;
        #12 reset = 0;

        // Drive input sequence: 0 1 1 1 0 1 1
        #10 in = 0;
        #10 in = 1;   // S0 -> S1
        #10 in = 1;   // stays S1, out should go high
        #10 in = 1;   // out stays high
        #10 in = 0;   // S1 -> S0
        #10 in = 1;   // S0 -> S1
        #10 in = 1;   // out should go high again

        #30;
        $finish;
    end

    initial begin
        $monitor("Time=%0t reset=%b in=%b out=%b", $time, reset, in, out);
    end

endmodule
