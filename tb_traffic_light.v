`timescale 1ns/1ps
module tb_traffic_light;

    reg clk = 0;
    reg reset;
    wire [2:0] light;

    traffic_light uut (
        .clk(clk),
        .reset(reset),
        .light(light)
    );

    always #5 clk = ~clk;  // 10ns clock period

    initial begin
        $dumpfile("traffic_light.vcd");
        $dumpvars(0, tb_traffic_light);

        reset = 1;
        #12 reset = 0;

        #150;
        $finish;
    end

    initial begin
        $monitor("Time=%0t reset=%b light=%b", $time, reset, light);
    end

endmodule
