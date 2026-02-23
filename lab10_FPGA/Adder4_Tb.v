`timescale 1ns / 1ns

module Adder4_Tb;

reg clk = 1'b0;
reg rst = 1'b0;
reg [3:0] x, y;
reg Cin = 1'b0;

wire Cout;
wire [3:0] Sum;

reg [3:0] mem_a [0:5];
reg [3:0] mem_b [0:5];

reg [2:0] line;
reg [1:0] count1;
reg clk_10000;

Adder4 A4 (clk, rst, x, y, Cin, Cout, Sum);

initial begin
	$readmemb("data_a.mem", mem_a);
	$readmemb("data_b.mem", mem_b);
	#10 rst=1'b1;
end

always #4 clk = ~clk;

always @ (posedge clk or negedge rst) begin
	if(!rst) begin
		count1 <= 2'b00;
		clk_10000 <= 0;
	end
	else begin
		if(count1 == 2'd3) begin
			count1 <= 2'b00;
			clk_10000 <= ~clk_10000;
		end
		else begin
			count1 <= count1 + 1;
		end
	end
end

always @ (posedge clk_10000 or negedge rst) begin
	if(!rst)
		line <= 3'b0;
	else begin
		if(line < 5)
			line <= line + 1;
		else
			line <= 3'b0;
	end
end

always @ (posedge clk_10000 or negedge rst) begin
	if(!rst) begin
		x <= 1'b0;
		y <= 1'b0;
	end
	else begin
		x <= mem_a[line];
		y <= mem_b[line];
	end
end	

endmodule
