`timescale 1ns/1ps

module vending_machine(
    input clk,
    input rst,
    input [1:0] coin,   // 00=no coin, 01=₹5, 10=₹10
    output reg dispense,
    output reg [1:0] change
);

parameter S0=0, S1=1, S2=2;
reg [1:0] state, next_state;

// State register
always @(posedge clk or posedge rst) begin
    if (rst)
        state <= S0;
    else
        state <= next_state;
end

// Next state + OUTPUT (MEALY)
always @(*) begin
    // defaults
    next_state = state;
    dispense = 0;
    change = 0;

    case(state)

        S0: begin
            if (coin == 2'b01) begin
                next_state = S1;
            end
            else if (coin == 2'b10) begin
                next_state = S2;
            end
        end

        S1: begin
            if (coin == 2'b01) begin
                next_state = S2;
            end
            else if (coin == 2'b10) begin
                next_state = S0;
                dispense = 1;     // ₹5 + ₹10 = ₹15
            end
        end

        S2: begin
            if (coin == 2'b01) begin
                next_state = S0;
                dispense = 1;     // ₹10 + ₹5 = ₹15
            end
            else if (coin == 2'b10) begin
                next_state = S0;
                dispense = 1;
                change = 2'b01;   // ₹20 → return ₹5
            end
        end

        default: next_state = S0;

    endcase
end

endmodule