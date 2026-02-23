//Written by prof. Hyesook Lim at Ewha Womans University (2023.01).
//This code programs two IBFs by calling IBF_Programming twice for "Set1.txt" and "Set2.txt".
`timescale 1ns/1ps
`include "headers.v"

module TwoIBFProgramming_Tb;

reg clk = 0, reset = 1;
reg simStart = 1, Start = 0;
reg insertDone;
wire Done1, Done2, Done;

reg [`KeyField-1:0] LUT1 [0 : `SetSize - 1];
reg [`KeyField-1:0] LUT2 [0 : `Set2Size - 1];
reg [`SetLen:0] memAddr;
wire [`KeyField-1:0]  inValue1, inValue2;
reg no1=1'b0, no2=1'b1;

initial $readmemb ("Set1.txt", LUT1);
initial $readmemb ("Set2.txt", LUT2);


always #5 clk = ~clk; //clock generation
initial #10 reset = 0; //reset de-activation

// always @(*) begin
// 	$display ("%t, reset : %d, simStart :%d, Start : %d", $time, reset, simStart, Start);
// 	$display ("%d", memAddr);
// end

initial begin
	#10 simStart = 1;
	#10 simStart = 0;
end

always @(negedge clk) begin
	if (reset) Start <= 0;
	else if (simStart) Start <= 1;
	else if (Done) Start <= 1;
	else Start <= 0; 
	// $display ("%d", Start); 
	end

assign inValue1 = LUT1[memAddr];
assign inValue2 = LUT2[memAddr];

assign Done = Done1 && Done2;

always @(posedge clk)
	if (reset) memAddr <= 0;
	else if (Done) begin
		 memAddr <= memAddr + 1;
		//  $display ("%d", memAddr);
	end

always @(negedge clk)
	if (reset) insertDone <= 0;
	else insertDone <= (memAddr == `Set2Size) ? 1: 0;

IBF_Programming IBF1 (clk, reset, Start, insertDone, no1, inValue1, Done1);
IBF_Programming IBF2 (clk, reset, Start, insertDone, no2, inValue2, Done2);


always @(posedge insertDone) begin
		$display ("Programming Complete");
		#20 $finish;
end

endmodule
