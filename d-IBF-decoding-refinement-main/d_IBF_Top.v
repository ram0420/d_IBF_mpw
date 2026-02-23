
`include "headers.v"
module d_IBF_Top (
    input clk, reset, Start,
    input [7:0] inValue,
    output [7:0] outValue,
    output set;
)

parameter ONE_CELL_SIZE = 176;
parameter IBF_SIZE  = 40;

reg [ONE_CELL_SIZE-1:0] IBF1 [0:IBF_SIZE-1];
reg [ONE_CELL_SIZE-1:0] IBF2 [0:IBF_SIZE-1];
reg [ONE_CELL_SIZE-1:0] dIBF [0:IBF_SIZE-1];

reg [4:0] ibf_row_count ; // 8bit씩 22번 필요
reg [6:0] ibf_cell_count ; // 80 필요

reg [1:0] State, nextState;




// ///////////////////// State ////////////////////

parameter IDLE = 2'b00, state_Load = 2'b01, state_dIBFbuild = 2'b10, state_dIBFdecoding = 2'b11;

// current state (Sequential)
always @(posedge clk, negedge reset)
	if (reset) State <= IDLE;
	else State <= nextState;

// next state (combinational)
always @(*) 
	case (State) 
        IDLE : if (Start) nextState <= state_Load;
            else nextState = IDLE;
        // IBF1, IBF2 load 끝나면 dIBFbuild 시작
		state_Load: if (load_done) nextState = state_dIBFbuild;
		   else nextState = state_Load;
        // dIBF build 끝나면 state 
		state_dIBFbuild:
            if (progDone) nextState = state_Load;
		    else nextState = sate_IBFprogram;
	        default: nextState = state_Load;
        state_dIBFdecoding: 
  	endcase


/////////////////////// Load : 8bit씩 들어오는 inValue를 순서대로 IBF1, IBF2로 Set ////////////////////
// row count 

always @(posedge clk) begin
    if (reset) begin
        ibf_row_count <= 0;
        ibf_cell_count <= 0;
        load_done <= 0;
    end
    else if ((State == state_Load)&&!load_done) begin
        ibf_row_count <= ibf_row_count +1 ;
        if (ibf_row_count == 21) begin
            ibf_row_count <= 0;
            ibf_cell_count <= ibf_cell_count +1 ;
            if (ibf_cell_count == 79) begin
                load_done <= 1;
            end
        end
    end
    else begin
        ibf_row_count <= 0;
        ibf_cell_count <= 0;
        load_done <= 0;
    end
end

always @(posedge clk) begin
    if (reset) begin
        for (i = 0 ; i<IBF_SIZE; i=i+1) begin
            IBF1[i] <= 0;
            IBF2[i] <= 0;
        end
    end
    else if (State == state_Load && !load_done) begin 
        if (ibf_cell_count < 40) begin
            IBF1[ibf_cell_count][8*ibf_row_count:8*ibf_row_count+7] <= inValue;
        end
        else begin
            IBF2[ibf_cell_count-40][8*ibf_row_count:8*ibf_row_count+7] <= inValue;
        end
    end
end



/////////////////////// dIBF build :  ////////////////////

integer i;
always @(posedge clk) begin
		if (reset) for (i=0; i<22; i=i+1) d_IBF[i] <= 'b0;
		else if (State == state_dIBFbuild) begin
		   for (i=0; i<`IBFSize; i=i+1) begin
			d_IBF[i][`CellSize-1:`CellSize-`KeyField] 
			= IBF1[i][`CellSize-1:`CellSize-`KeyField] ^ IBF2[i][`CellSize-1:`CellSize-`KeyField];
			//$display ("time = %d, d_IBF[%d] = %d ", $time, i, d_IBF[i]);

			d_IBF[i][`CellSize-`KeyField-1: `CellSize-`KeyField-`SigField] 
			= IBF1[i][`CellSize-`KeyField-1: `CellSize-`KeyField-`SigField] ^ IBF2[i][`CellSize-`KeyField-1: `CellSize-`KeyField-`SigField];

			count = IBF1[i][`CellSize-`KeyField-`SigField-1: `CellSize-`KeyField-`SigField-`CountField] 
				- IBF2[i][`CellSize-`KeyField-`SigField-1: `CellSize-`KeyField-`SigField-`CountField];

			d_IBF[i][`CellSize-`KeyField-`SigField-1: `CellSize-`KeyField-`SigField-`CountField] = count;
/*
			count1 = IBF1[i][`CellSize-`KeyField-`SigField-1: `CellSize-`KeyField-`SigField-`CountField];
			count2 = IBF2[i][`CellSize-`KeyField-`SigField-1: `CellSize-`KeyField-`SigField-`CountField];

			if (count1 > count2) 
			d_IBF[i][`CellSize-`KeyField-`SigField-1: `CellSize-`KeyField-`SigField-`CountField] 
			= IBF1[i][`CellSize-`KeyField-`SigField-1: `CellSize-`KeyField-`SigField-`CountField] 
				- IBF2[i][`CellSize-`KeyField-`SigField-1: `CellSize-`KeyField-`SigField-`CountField];
			else 
			d_IBF[i][`CellSize-`KeyField-`SigField-1: `CellSize-`KeyField-`SigField-`CountField] 
			= IBF2[i][`CellSize-`KeyField-`SigField-1: `CellSize-`KeyField-`SigField-`CountField] 
				- IBF1[i][`CellSize-`KeyField-`SigField-1: `CellSize-`KeyField-`SigField-`CountField];
*/
		  end
		end


endmodule