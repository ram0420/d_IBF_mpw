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

BUFX2 _37_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(_35_),
    .Y(Cout)
);

BUFX2 _38_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(\FA3.Sum ),
    .Y(Sum[3])
);

BUFX2 _39_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(\FA2.Sum ),
    .Y(Sum[2])
);

BUFX2 _40_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(\FA1.Sum ),
    .Y(Sum[1])
);

BUFX2 _41_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(\FA0.Sum ),
    .Y(Sum[0])
);

DFFSR _42_ (
    .vdd(vdd),
    .gnd(gnd),
    .CLK(clk),
    .D(_23_),
    .Q(_35_),
    .R(rst),
    .S(vdd)
);

NAND2X1 _43_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(_13_),
    .B(_15_),
    .Y(_22_)
);

NAND3X1 _44_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(_9_),
    .B(_10_),
    .C(_14_),
    .Y(_15_)
);

OR2X2 _45_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(x[3]),
    .B(y[3]),
    .Y(_14_)
);

OAI21X1 _46_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(_11_),
    .B(_12_),
    .C(\FA2.Cout ),
    .Y(_13_)
);

AND2X2 _47_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(x[3]),
    .B(y[3]),
    .Y(_12_)
);

AOI21X1 _48_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(_9_),
    .B(_10_),
    .C(_11_),
    .Y(_23_)
);

NOR2X1 _49_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(x[3]),
    .B(y[3]),
    .Y(_11_)
);

NAND2X1 _50_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(x[3]),
    .B(y[3]),
    .Y(_10_)
);

INVX1 _51_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(\FA2.Cout ),
    .Y(_9_)
);

DFFSR _52_ (
    .vdd(vdd),
    .gnd(gnd),
    .CLK(clk),
    .D(_1_),
    .Q(\FA2.Cout ),
    .R(rst),
    .S(vdd)
);

NAND2X1 _53_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(_17_),
    .B(_36_),
    .Y(_0_)
);

NAND3X1 _54_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(_34_),
    .B(_31_),
    .C(_16_),
    .Y(_36_)
);

OR2X2 _55_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(x[2]),
    .B(y[2]),
    .Y(_16_)
);

OAI21X1 _56_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(_21_),
    .B(_20_),
    .C(\FA1.Cout ),
    .Y(_17_)
);

AND2X2 _57_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(x[2]),
    .B(y[2]),
    .Y(_20_)
);

AOI21X1 _58_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(_34_),
    .B(_31_),
    .C(_21_),
    .Y(_1_)
);

NOR2X1 _59_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(x[2]),
    .B(y[2]),
    .Y(_21_)
);

NAND2X1 _60_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(x[2]),
    .B(y[2]),
    .Y(_31_)
);

INVX1 _61_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(\FA1.Cout ),
    .Y(_34_)
);

DFFSR _62_ (
    .vdd(vdd),
    .gnd(gnd),
    .CLK(clk),
    .D(_32_),
    .Q(\FA1.Cout ),
    .R(rst),
    .S(vdd)
);

NAND2X1 _63_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(_4_),
    .B(_2_),
    .Y(_33_)
);

NAND3X1 _64_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(_8_),
    .B(_7_),
    .C(_3_),
    .Y(_2_)
);

OR2X2 _65_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(x[1]),
    .B(y[1]),
    .Y(_3_)
);

OAI21X1 _66_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(_6_),
    .B(_5_),
    .C(\FA0.Cout ),
    .Y(_4_)
);

AND2X2 _67_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(x[1]),
    .B(y[1]),
    .Y(_5_)
);

AOI21X1 _68_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(_8_),
    .B(_7_),
    .C(_6_),
    .Y(_32_)
);

NOR2X1 _69_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(x[1]),
    .B(y[1]),
    .Y(_6_)
);

NAND2X1 _70_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(x[1]),
    .B(y[1]),
    .Y(_7_)
);

INVX1 _71_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(\FA0.Cout ),
    .Y(_8_)
);

DFFSR _72_ (
    .vdd(vdd),
    .gnd(gnd),
    .CLK(clk),
    .D(_18_),
    .Q(\FA0.Cout ),
    .R(rst),
    .S(vdd)
);

NAND2X1 _73_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(_26_),
    .B(_24_),
    .Y(_19_)
);

NAND3X1 _74_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(_30_),
    .B(_29_),
    .C(_25_),
    .Y(_24_)
);

OR2X2 _75_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(x[0]),
    .B(y[0]),
    .Y(_25_)
);

OAI21X1 _76_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(_28_),
    .B(_27_),
    .C(Cin),
    .Y(_26_)
);

AND2X2 _77_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(x[0]),
    .B(y[0]),
    .Y(_27_)
);

AOI21X1 _78_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(_30_),
    .B(_29_),
    .C(_28_),
    .Y(_18_)
);

NOR2X1 _79_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(x[0]),
    .B(y[0]),
    .Y(_28_)
);

NAND2X1 _80_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(x[0]),
    .B(y[0]),
    .Y(_29_)
);

INVX1 _81_ (
    .vdd(vdd),
    .gnd(gnd),
    .A(Cin),
    .Y(_30_)
);

DFFSR _82_ (
    .vdd(vdd),
    .gnd(gnd),
    .CLK(clk),
    .D(_22_),
    .Q(\FA3.Sum ),
    .R(rst),
    .S(vdd)
);

DFFSR _83_ (
    .vdd(vdd),
    .gnd(gnd),
    .CLK(clk),
    .D(_0_),
    .Q(\FA2.Sum ),
    .R(rst),
    .S(vdd)
);

DFFSR _84_ (
    .vdd(vdd),
    .gnd(gnd),
    .CLK(clk),
    .D(_33_),
    .Q(\FA1.Sum ),
    .R(rst),
    .S(vdd)
);

DFFSR _85_ (
    .vdd(vdd),
    .gnd(gnd),
    .CLK(clk),
    .D(_19_),
    .Q(\FA0.Sum ),
    .R(rst),
    .S(vdd)
);

endmodule
