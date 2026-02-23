`timescale 1ns / 1ns

module Adder4 (clk, rst, x, y, Cin, Cout, Sum);

input clk, rst;
input [3:0] x, y;
input Cin;

output	Cout;
output	[3:0] Sum;

wire [3:0] C;

FullAdder FA0 (clk, rst, x[0], y[0], Cin, C[1], Sum[0]);
FullAdder FA1 (clk, rst, x[1], y[1], C[1], C[2], Sum[1]);
FullAdder FA2 (clk, rst, x[2], y[2], C[2], C[3], Sum[2]);
FullAdder FA3 (clk, rst, x[3], y[3], C[3], Cout, Sum[3]);

endmodule
