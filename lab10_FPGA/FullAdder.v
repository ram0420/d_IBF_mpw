`timescale 1ns / 1ns

module FullAdder (clk, rst, x, y, Cin, Cout, Sum);

input clk, rst;
input x, y, Cin;

output	Cout, Sum;

reg Cout, Sum;

always @ (posedge clk or negedge rst) begin
	if(!rst) begin
		Sum 	<= 1'b0;
		Cout 	<= 1'b0;
	end
	else begin
		Sum	<= x ^ y ^ Cin;
		Cout	<= (x & y) | (x & Cin) | (y & Cin);
	end
end

endmodule
