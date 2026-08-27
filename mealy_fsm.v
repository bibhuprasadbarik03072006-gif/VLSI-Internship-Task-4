// ============================================================
// Mealy FSM - Output depends on current state AND input
// out = 1 when input = 1 while the FSM is in state S1
// ============================================================
module mealy_fsm(
    input clk,
    input reset,
    input in,
    output reg out
);

    parameter S0 = 1'b0, S1 = 1'b1;
    reg state;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= S0;
            out   <= 0;
        end else begin
            case(state)
                S0: begin
                    if (in) begin
                        state <= S1;
                        out   <= 0;
                    end else begin
                        state <= S0;
                        out   <= 0;
                    end
                end
                S1: begin
                    if (in) begin
                        out   <= 1;   // input=1 while in S1 -> output high
                        state <= S1;
                    end else begin
                        state <= S0;
                        out   <= 0;
                    end
                end
                default: begin
                    state <= S0;
                    out   <= 0;
                end
            endcase
        end
    end

endmodule
