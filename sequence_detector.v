// ============================================================
// Sequence Detector - detects overlapping occurrences of "1011"
// in a serial input stream (Mealy-style detected pulse on 'in')
// States: S0=no match, S1="1", S2="10", S3="101"
// ============================================================
module sequence_detector(
    input clk,
    input reset,
    input in,
    output reg detected
);

    parameter S0 = 2'b00, S1 = 2'b01, S2 = 2'b10, S3 = 2'b11;
    reg [1:0] state;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state    <= S0;
            detected <= 0;
        end else begin
            detected <= 0; // default each cycle, pulses high only on match
            case(state)
                S0: state <= (in) ? S1 : S0;
                S1: state <= (in) ? S1 : S2;
                S2: state <= (in) ? S3 : S0;
                S3: begin
                    if (in) begin
                        detected <= 1;
                        state    <= S1;   // overlap: last bit '1' may start next match
                    end else begin
                        state <= S2;
                    end
                end
                default: state <= S0;
            endcase
        end
    end

endmodule
