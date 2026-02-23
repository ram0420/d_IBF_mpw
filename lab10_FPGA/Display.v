`timescale 1ns / 1ns

module Display (clk, rst, x, y, Cout, Sum, led_x, led_y, seg, digit);

input clk, rst; 
input [3:0] x, y;
input Cout;
input [3:0] Sum;

output [3:0] led_x, led_y;
output [6:0] seg;
output [7:0] digit; 

reg [3:0] led_x, led_y;
reg seg_Cout;
reg [3:0] seg_Sum;

reg [6:0] seg;
reg [13:0] seg1;
reg [7:0] digit;

reg [31:0] count;
reg clk_10000;

always @ (posedge clk or negedge rst) begin
	if(!rst) begin
		led_x 	 <= 4'b0;
		led_y 	 <= 4'b0;
		seg_Cout <= 1'b0;
		seg_Sum  <= 4'b0;
	end
	else begin
		led_x	 <= x;
		led_y	 <= y;
		seg_Cout <= Cout;
		seg_Sum  <= Sum;
	end
end

parameter zero  = 7'b0000001,
	  one   = 7'b1001111,
	  two   = 7'b0010010,
	  three = 7'b0000110,
	  four  = 7'b1001100,
	  five  = 7'b0100100,
	  six   = 7'b0100000,
	  seven = 7'b0001111,
	  eight = 7'b0000000,
	  nine  = 7'b0000100;

always @ (seg_Sum or seg_Cout) begin
	case ({seg_Cout, seg_Sum})
		5'b00000: seg1 = {zero, zero };
		5'b00001: seg1 = {zero, one  };
		5'b00010: seg1 = {zero, two  };
		5'b00011: seg1 = {zero, three};
		5'b00100: seg1 = {zero, four };
		5'b00101: seg1 = {zero, five };
		5'b00110: seg1 = {zero, six  };
		5'b00111: seg1 = {zero, seven};
		5'b01000: seg1 = {zero, eight};
		5'b01001: seg1 = {zero, nine };
		
		5'b01010: seg1 = {one , zero };
		5'b01011: seg1 = {one , one  };
		5'b01100: seg1 = {one , two  };
		5'b01101: seg1 = {one , three};
		5'b01110: seg1 = {one , four };
		5'b01111: seg1 = {one , five };
		5'b10000: seg1 = {one , six  };
		5'b10001: seg1 = {one , seven};
		5'b10010: seg1 = {one , eight};
		5'b10011: seg1 = {one , nine };

		5'b10100: seg1 = {two , zero };
		5'b10101: seg1 = {two , one  };
		5'b10110: seg1 = {two , two  };
		5'b10111: seg1 = {two , three};
		5'b11000: seg1 = {two , four };
		5'b11001: seg1 = {two , five };
		5'b11010: seg1 = {two , six  };
		5'b11011: seg1 = {two , seven};
		5'b11100: seg1 = {two , eight};
		5'b11101: seg1 = {two , nine };
		
		5'b11110: seg1 = {three, zero};
		default: seg1 = 14'b0;
	endcase
end

always @ ( posedge clk or negedge rst) begin
	if(!rst) begin
		count <= 32'b0;
		clk_10000 <= 0;
	end
	else begin
		if(count == 32'd10000) begin
			count <= 32'b0;
			clk_10000 <= ~clk_10000;
		end
		else begin
			count <= count + 1;
		end
	end
end

always @ ( posedge clk_10000 or negedge rst) begin
	if(!rst) begin
		digit <= 8'b1111_1110;
	end
	else if(clk_10000) begin
		digit <= {digit[6:0], digit[7]};
	end
end

always @(digit or seg1) begin
	case (digit)
		8'b1111_1110: seg = seg1[6:0];
		8'b1111_1101: seg = seg1[13:7];
		8'b1111_1011, 8'b1111_0111, 8'b1110_1111, 8'b1101_1111, 8'b1011_1111, 8'b0111_1111:
			seg = 7'b1111_111;
		default: seg = 7'b0;
	endcase
end

endmodule
