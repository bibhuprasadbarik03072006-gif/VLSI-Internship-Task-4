`timescale 1ns/1ps
module tb_sequence_detector;

    reg clk = 0;
    reg reset;
    reg in;
    wire detected;

    sequence_detector uut (
        .clk(clk),
        .reset(reset),
        .in(in),
        .detected(detected)
    );

    always #5 clk = ~clk;  // 10ns clock period

    initial begin
        $dumpfile("sequence_detector.vcd");
        $dumpvars(0, tb_sequence_detector);

        reset = 1; in = 0;
        #12 reset = 0;

        // Serial stream: 1 0 1 1 0 1 1
        // Contains overlapping "1011" matches at bit4 and bit7
        #10 in = 1;
        #10 in = 0;
        #10 in = 1;
        #10 in = 1;   // -> detected should pulse here (1st match)
        #10 in = 0;
        #10 in = 1;
        #10 in = 1;   // -> detected should pulse here (2nd, overlapping match)

        #30;
        $finish;
    end

    initial begin
        $monitor("Time=%0t reset=%b in=%b detected=%b", $time, reset, in, detected);
    end

endmodule
