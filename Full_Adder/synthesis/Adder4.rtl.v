/* Verilog module written by vlog2Verilog (qflow) */
/* With explicit power connections */

module Adder4(
    inout vdd,
    inout gnd,
    input clk,
    input rst,
    input [3:0] x,
    input [3:0] y,
    input Cin,
    output Cout,
    output [3:0] Sum
);

wire [3:0] x ;
wire [3:0] y ;
wire _19_ ;
wire _16_ ;
wire _13_ ;
wire _7_ ;
wire _10_ ;
wire _4_ ;
wire _1_ ;
wire clk ;
wire _36_ ;
wire \FA0.Cout  ;
wire _33_ ;
wire _30_ ;
wire _27_ ;
wire _24_ ;
wire _21_ ;
wire _18_ ;
wire Cout ;
wire \FA1.Cout  ;
wire _15_ ;
wire _9_ ;
wire _12_ ;
wire _6_ ;
wire rst ;
wire \FA1.Sum  ;
wire \FA3.Sum  ;
wire _3_ ;
wire _0_ ;
wire _35_ ;
wire _32_ ;
wire _29_ ;
wire _26_ ;
wire _23_ ;
wire Cin ;
wire _20_ ;
wire _17_ ;
wire _14_ ;
wire _8_ ;
wire _11_ ;
wire _5_ ;
wire \FA0.Sum  ;
wire \FA2.Sum  ;
wire _2_ ;
wire [3:0] Sum ;
wire \FA2.Cout  ;
wire _34_ ;
wire _31_ ;
wire _28_ ;
wire _25_ ;
wire _22_ ;

NAND2X1 _60_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(x[2]),
    .B(y[2]),
    .Y(_31_)
);

AND2X2 _57_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(x[2]),
    .B(y[2]),
    .Y(_20_)
);

FILL FILL22350x10950 (
    .gnd(gnd),
    .vdd(vdd)
);

NAND3X1 _54_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(_34_),
    .B(_31_),
    .C(_16_),
    .Y(_36_)
);

INVX1 _51_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(\FA2.Cout ),
    .Y(_9_)
);

AOI21X1 _48_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(_9_),
    .B(_10_),
    .C(_11_),
    .Y(_23_)
);

OR2X2 _45_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(x[3]),
    .B(y[3]),
    .Y(_14_)
);

DFFSR _83_ (
    .gnd(gnd),
    .vdd(vdd),
    .R(rst),
    .S(vdd),
    .D(_0_),
    .CLK(clk),
    .Q(\FA2.Sum )
);

DFFSR _42_ (
    .gnd(gnd),
    .vdd(vdd),
    .R(rst),
    .S(vdd),
    .D(_23_),
    .CLK(clk),
    .Q(_35_)
);

NAND2X1 _80_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(x[0]),
    .B(y[0]),
    .Y(_29_)
);

BUFX2 _39_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(\FA2.Sum ),
    .Y(Sum[2])
);

AND2X2 _77_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(x[0]),
    .B(y[0]),
    .Y(_27_)
);

FILL FILL22350x7350 (
    .gnd(gnd),
    .vdd(vdd)
);

NAND3X1 _74_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(_30_),
    .B(_29_),
    .C(_25_),
    .Y(_24_)
);

INVX1 _71_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(\FA0.Cout ),
    .Y(_8_)
);

AOI21X1 _68_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(_8_),
    .B(_7_),
    .C(_6_),
    .Y(_32_)
);

FILL FILL22650x3750 (
    .gnd(gnd),
    .vdd(vdd)
);

OR2X2 _65_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(x[1]),
    .B(y[1]),
    .Y(_3_)
);

DFFSR _62_ (
    .gnd(gnd),
    .vdd(vdd),
    .R(rst),
    .S(vdd),
    .D(_32_),
    .CLK(clk),
    .Q(\FA1.Cout )
);

NOR2X1 _59_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(x[2]),
    .B(y[2]),
    .Y(_21_)
);

OAI21X1 _56_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(_21_),
    .B(_20_),
    .C(\FA1.Cout ),
    .Y(_17_)
);

FILL FILL22650x150 (
    .gnd(gnd),
    .vdd(vdd)
);

NAND2X1 _53_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(_17_),
    .B(_36_),
    .Y(_0_)
);

NAND2X1 _50_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(x[3]),
    .B(y[3]),
    .Y(_10_)
);

AND2X2 _47_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(x[3]),
    .B(y[3]),
    .Y(_12_)
);

DFFSR _85_ (
    .gnd(gnd),
    .vdd(vdd),
    .R(rst),
    .S(vdd),
    .D(_19_),
    .CLK(clk),
    .Q(\FA0.Sum )
);

NAND3X1 _44_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(_9_),
    .B(_10_),
    .C(_14_),
    .Y(_15_)
);

DFFSR _82_ (
    .gnd(gnd),
    .vdd(vdd),
    .R(rst),
    .S(vdd),
    .D(_22_),
    .CLK(clk),
    .Q(\FA3.Sum )
);

NOR2X1 _79_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(x[0]),
    .B(y[0]),
    .Y(_28_)
);

BUFX2 _41_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(\FA0.Sum ),
    .Y(Sum[0])
);

BUFX2 _38_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(\FA3.Sum ),
    .Y(Sum[3])
);

OAI21X1 _76_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(_28_),
    .B(_27_),
    .C(Cin),
    .Y(_26_)
);

NAND2X1 _73_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(_26_),
    .B(_24_),
    .Y(_19_)
);

NAND2X1 _70_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(x[1]),
    .B(y[1]),
    .Y(_7_)
);

AND2X2 _67_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(x[1]),
    .B(y[1]),
    .Y(_5_)
);

NAND3X1 _64_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(_8_),
    .B(_7_),
    .C(_3_),
    .Y(_2_)
);

FILL FILL22350x3750 (
    .gnd(gnd),
    .vdd(vdd)
);

INVX1 _61_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(\FA1.Cout ),
    .Y(_34_)
);

AOI21X1 _58_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(_34_),
    .B(_31_),
    .C(_21_),
    .Y(_1_)
);

OR2X2 _55_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(x[2]),
    .B(y[2]),
    .Y(_16_)
);

DFFSR _52_ (
    .gnd(gnd),
    .vdd(vdd),
    .R(rst),
    .S(vdd),
    .D(_1_),
    .CLK(clk),
    .Q(\FA2.Cout )
);

NOR2X1 _49_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(x[3]),
    .B(y[3]),
    .Y(_11_)
);

FILL FILL22650x7350 (
    .gnd(gnd),
    .vdd(vdd)
);

OAI21X1 _46_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(_11_),
    .B(_12_),
    .C(\FA2.Cout ),
    .Y(_13_)
);

DFFSR _84_ (
    .gnd(gnd),
    .vdd(vdd),
    .R(rst),
    .S(vdd),
    .D(_33_),
    .CLK(clk),
    .Q(\FA1.Sum )
);

FILL FILL22650x10950 (
    .gnd(gnd),
    .vdd(vdd)
);

NAND2X1 _43_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(_13_),
    .B(_15_),
    .Y(_22_)
);

INVX1 _81_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(Cin),
    .Y(_30_)
);

AOI21X1 _78_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(_30_),
    .B(_29_),
    .C(_28_),
    .Y(_18_)
);

BUFX2 _40_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(\FA1.Sum ),
    .Y(Sum[1])
);

BUFX2 _37_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(_35_),
    .Y(Cout)
);

OR2X2 _75_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(x[0]),
    .B(y[0]),
    .Y(_25_)
);

FILL FILL22050x7350 (
    .gnd(gnd),
    .vdd(vdd)
);

DFFSR _72_ (
    .gnd(gnd),
    .vdd(vdd),
    .R(rst),
    .S(vdd),
    .D(_18_),
    .CLK(clk),
    .Q(\FA0.Cout )
);

NOR2X1 _69_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(x[1]),
    .B(y[1]),
    .Y(_6_)
);

OAI21X1 _66_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(_6_),
    .B(_5_),
    .C(\FA0.Cout ),
    .Y(_4_)
);

NAND2X1 _63_ (
    .gnd(gnd),
    .vdd(vdd),
    .A(_4_),
    .B(_2_),
    .Y(_33_)
);

endmodule
