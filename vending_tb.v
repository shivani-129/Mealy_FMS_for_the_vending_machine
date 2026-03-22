`timescale 1ns/1ps

module vending_tb;

reg clk, rst;
reg [1:0] coin;
wire dispense;
wire [1:0] change;

vending_machine uut (
    .clk(clk),
    .rst(rst),
    .coin(coin),
    .dispense(dispense),
    .change(change)
);

// clock
always #5 clk = ~clk;

initial begin
    $dumpfile("vending.vcd");
    $dumpvars(0);

    clk = 0;
    rst = 1;
    coin = 0;

    #10 rst = 0;

    // TEST CASE 1: 5 + 10
    #10 coin = 2'b01;
    #10 coin = 2'b10;

    // TEST CASE 2: 10 + 5
    #10 coin = 2'b10;
    #10 coin = 2'b01;

    // TEST CASE 3: 10 + 10 (extra money → change)
    #10 coin = 2'b10;
    #10 coin = 2'b10;

    // TEST CASE 4: no coin idle
    #10 coin = 2'b00;

    // TEST CASE 5: continuous coins
    #10 coin = 2'b01;
    #10 coin = 2'b01;
    #10 coin = 2'b01;

    #30 $finish;
end

endmodule