/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : L-2016.03-SP1
// Date      : Fri Nov 29 23:21:15 2024
/////////////////////////////////////////////////////////////


module and_OPINI2 ( a, b, r, clk, c );
(* SILVER="0_[4:0]" *)  input [4:0] a;
(* SILVER="1_[4:0]" *)  input [4:0] b;
(* SILVER="refresh" *)  input [13:0] r;
(* SILVER="0_[4:0]" *)  output [4:0] c;
(* SILVER="clock" *)  input clk;
  wire   \s_sum[4] , n7, n8, \hpc2/n90 , \hpc2/n89 , \hpc2/n88 , \hpc2/n87 ,
         \hpc2/n86 , \hpc2/n85 , \hpc2/n84 , \hpc2/n83 , \hpc2/n82 ,
         \hpc2/n81 , \hpc2/n80 , \hpc2/n79 , \hpc2/n78 , \hpc2/n77 ,
         \hpc2/n76 , \hpc2/n75 , \hpc2/n74 , \hpc2/n73 , \hpc2/n72 ,
         \hpc2/n71 , \hpc2/n70 , \hpc2/n69 , \hpc2/n68 , \hpc2/n67 ,
         \hpc2/n66 , \hpc2/n65 , \hpc2/n64 , \hpc2/n63 , \hpc2/n62 ,
         \hpc2/n61 , \hpc2/n60 , \hpc2/n59 , \hpc2/n58 , \hpc2/n57 ,
         \hpc2/n56 , \hpc2/n55 , \hpc2/n54 , \hpc2/n53 , \hpc2/n52 ,
         \hpc2/n51 , \hpc2/n50 , \hpc2/n49 , \hpc2/n48 , \hpc2/n47 ,
         \hpc2/n46 , \hpc2/p_0_out[0][1] , \hpc2/p_0_out[0][2] ,
         \hpc2/p_0_out[0][3] , \hpc2/p_0_out[0][4] , \hpc2/p_0_out[1][0] ,
         \hpc2/p_0_out[1][2] , \hpc2/p_0_out[1][3] , \hpc2/p_0_out[1][4] ,
         \hpc2/p_0_out[2][0] , \hpc2/p_0_out[2][1] , \hpc2/p_0_out[2][3] ,
         \hpc2/p_0_out[2][4] , \hpc2/p_0_out[3][0] , \hpc2/p_0_out[3][1] ,
         \hpc2/p_0_out[3][2] , \hpc2/p_0_out[3][4] , \hpc2/p_0_out[4][0] ,
         \hpc2/p_0_out[4][1] , \hpc2/p_0_out[4][2] , \hpc2/p_0_out[4][3] ,
         \hpc2/p_1_out[0][1] , \hpc2/p_1_out[0][2] , \hpc2/p_1_out[0][3] ,
         \hpc2/p_1_out[0][4] , \hpc2/p_1_out[1][0] , \hpc2/p_1_out[1][2] ,
         \hpc2/p_1_out[1][3] , \hpc2/p_1_out[1][4] , \hpc2/p_1_out[2][0] ,
         \hpc2/p_1_out[2][1] , \hpc2/p_1_out[2][3] , \hpc2/p_1_out[2][4] ,
         \hpc2/p_1_out[3][0] , \hpc2/p_1_out[3][1] , \hpc2/p_1_out[3][2] ,
         \hpc2/p_1_out[3][4] , \hpc2/p_1_out[4][0] , \hpc2/p_1_out[4][1] ,
         \hpc2/p_1_out[4][2] , \hpc2/p_1_out[4][3] , \hpc2/p_0_pipe_out[0][1] ,
         \hpc2/p_0_pipe_out[0][2] , \hpc2/p_0_pipe_out[0][3] ,
         \hpc2/p_0_pipe_out[0][4] , \hpc2/p_0_pipe_out[1][0] ,
         \hpc2/p_0_pipe_out[1][2] , \hpc2/p_0_pipe_out[1][3] ,
         \hpc2/p_0_pipe_out[1][4] , \hpc2/p_0_pipe_out[2][0] ,
         \hpc2/p_0_pipe_out[2][1] , \hpc2/p_0_pipe_out[2][3] ,
         \hpc2/p_0_pipe_out[2][4] , \hpc2/p_0_pipe_out[3][0] ,
         \hpc2/p_0_pipe_out[3][1] , \hpc2/p_0_pipe_out[3][2] ,
         \hpc2/p_0_pipe_out[3][4] , \hpc2/p_0_pipe_out[4][0] ,
         \hpc2/p_0_pipe_out[4][1] , \hpc2/p_0_pipe_out[4][2] ,
         \hpc2/p_0_pipe_out[4][3] , \hpc2/p_1_in[0][1] , \hpc2/p_1_in[0][2] ,
         \hpc2/p_1_in[0][3] , \hpc2/p_1_in[0][4] , \hpc2/p_1_in[1][0] ,
         \hpc2/p_1_in[1][2] , \hpc2/p_1_in[1][3] , \hpc2/p_1_in[1][4] ,
         \hpc2/p_1_in[2][0] , \hpc2/p_1_in[2][1] , \hpc2/p_1_in[2][3] ,
         \hpc2/p_1_in[2][4] , \hpc2/p_1_in[3][0] , \hpc2/p_1_in[3][1] ,
         \hpc2/p_1_in[3][2] , \hpc2/p_1_in[3][4] , \hpc2/p_1_in[4][0] ,
         \hpc2/p_1_in[4][1] , \hpc2/p_1_in[4][2] , \hpc2/p_1_in[4][3] ,
         \hpc2/s_out[0][1] , \hpc2/s_out[0][2] , \hpc2/s_out[0][3] ,
         \hpc2/s_out[0][4] , \hpc2/s_out[1][0] , \hpc2/s_out[1][2] ,
         \hpc2/s_out[1][3] , \hpc2/s_out[1][4] , \hpc2/s_out[2][0] ,
         \hpc2/s_out[2][1] , \hpc2/s_out[2][3] , \hpc2/s_out[2][4] ,
         \hpc2/s_out[3][0] , \hpc2/s_out[3][1] , \hpc2/s_out[3][2] ,
         \hpc2/s_out[3][4] , \hpc2/s_out[4][0] , \hpc2/s_out[4][1] ,
         \hpc2/s_out[4][2] , \hpc2/s_out[4][3] , \hpc2/p_0_in[0][1] ,
         \hpc2/p_0_in[0][2] , \hpc2/p_0_in[0][3] , \hpc2/p_0_in[0][4] ,
         \hpc2/p_0_in[1][0] , \hpc2/p_0_in[1][2] , \hpc2/p_0_in[1][3] ,
         \hpc2/p_0_in[1][4] , \hpc2/p_0_in[2][0] , \hpc2/p_0_in[2][1] ,
         \hpc2/p_0_in[2][3] , \hpc2/p_0_in[2][4] , \hpc2/p_0_in[3][0] ,
         \hpc2/p_0_in[3][1] , \hpc2/p_0_in[3][2] , \hpc2/p_0_in[3][4] ,
         \hpc2/p_0_in[4][0] , \hpc2/p_0_in[4][1] , \hpc2/p_0_in[4][2] ,
         \hpc2/p_0_in[4][3] , \hpc2/s_in[0][1] , \hpc2/s_in[0][2] ,
         \hpc2/s_in[0][3] , \hpc2/s_in[0][4] , \hpc2/s_in[1][0] ,
         \hpc2/s_in[1][2] , \hpc2/s_in[1][3] , \hpc2/s_in[1][4] ,
         \hpc2/s_in[2][0] , \hpc2/s_in[2][1] , \hpc2/s_in[2][3] ,
         \hpc2/s_in[2][4] , \hpc2/s_in[3][0] , \hpc2/s_in[3][1] ,
         \hpc2/s_in[3][2] , \hpc2/s_in[3][4] , \hpc2/s_in[4][0] ,
         \hpc2/s_in[4][1] , \hpc2/s_in[4][2] , \hpc2/s_in[4][3] ,
         \hpc2/z[4][4] , \hpc2/z[3][3] , \hpc2/z[2][2] , \hpc2/z[1][1] ,
         \hpc2/z[0][0] ;
  wire   [4:0] d;
  wire   [4:0] s_regPipe;
  wire   [4:0] c_regIn;
  wire   [4:0] \hpc2/a_reg ;
  wire   [4:0] \hpc2/mul_s1_out ;
  wire   [4:0] \hpc2/mul ;

  XOR2_X1 U18 ( .A(r[2]), .B(r[3]), .Z(n8) );
  XNOR2_X1 U19 ( .A(r[1]), .B(r[0]), .ZN(n7) );
  XNOR2_X1 U20 ( .A(n8), .B(n7), .ZN(\s_sum[4] ) );
  XOR2_X1 U21 ( .A(d[4]), .B(s_regPipe[4]), .Z(c_regIn[4]) );
  XOR2_X1 U22 ( .A(d[3]), .B(s_regPipe[3]), .Z(c_regIn[3]) );
  XOR2_X1 U23 ( .A(d[2]), .B(s_regPipe[2]), .Z(c_regIn[2]) );
  XOR2_X1 U24 ( .A(d[1]), .B(s_regPipe[1]), .Z(c_regIn[1]) );
  XOR2_X1 U25 ( .A(d[0]), .B(s_regPipe[0]), .Z(c_regIn[0]) );
  XNOR2_X1 \hpc2/U116  ( .A(\hpc2/n90 ), .B(\hpc2/n89 ), .ZN(d[0]) );
  XNOR2_X1 \hpc2/U115  ( .A(\hpc2/n88 ), .B(\hpc2/n87 ), .ZN(\hpc2/n89 ) );
  XNOR2_X1 \hpc2/U114  ( .A(\hpc2/p_0_pipe_out[0][1] ), .B(
        \hpc2/p_0_pipe_out[0][3] ), .ZN(\hpc2/n87 ) );
  XOR2_X1 \hpc2/U113  ( .A(\hpc2/n86 ), .B(\hpc2/p_0_pipe_out[0][4] ), .Z(
        \hpc2/n88 ) );
  XNOR2_X1 \hpc2/U112  ( .A(\hpc2/n85 ), .B(\hpc2/n84 ), .ZN(\hpc2/n86 ) );
  XNOR2_X1 \hpc2/U111  ( .A(\hpc2/p_0_pipe_out[0][2] ), .B(
        \hpc2/p_1_out[0][2] ), .ZN(\hpc2/n84 ) );
  XOR2_X1 \hpc2/U110  ( .A(\hpc2/p_1_out[0][1] ), .B(\hpc2/p_1_out[0][4] ), 
        .Z(\hpc2/n85 ) );
  XNOR2_X1 \hpc2/U109  ( .A(\hpc2/p_1_out[0][3] ), .B(\hpc2/z[0][0] ), .ZN(
        \hpc2/n90 ) );
  XNOR2_X1 \hpc2/U108  ( .A(\hpc2/n83 ), .B(\hpc2/n82 ), .ZN(d[1]) );
  XNOR2_X1 \hpc2/U107  ( .A(\hpc2/n81 ), .B(\hpc2/n80 ), .ZN(\hpc2/n82 ) );
  XNOR2_X1 \hpc2/U106  ( .A(\hpc2/p_0_pipe_out[1][0] ), .B(
        \hpc2/p_0_pipe_out[1][3] ), .ZN(\hpc2/n80 ) );
  XOR2_X1 \hpc2/U105  ( .A(\hpc2/n79 ), .B(\hpc2/p_0_pipe_out[1][4] ), .Z(
        \hpc2/n81 ) );
  XNOR2_X1 \hpc2/U104  ( .A(\hpc2/n78 ), .B(\hpc2/n77 ), .ZN(\hpc2/n79 ) );
  XNOR2_X1 \hpc2/U103  ( .A(\hpc2/p_0_pipe_out[1][2] ), .B(
        \hpc2/p_1_out[1][2] ), .ZN(\hpc2/n77 ) );
  XOR2_X1 \hpc2/U102  ( .A(\hpc2/p_1_out[1][0] ), .B(\hpc2/p_1_out[1][4] ), 
        .Z(\hpc2/n78 ) );
  XNOR2_X1 \hpc2/U101  ( .A(\hpc2/p_1_out[1][3] ), .B(\hpc2/z[1][1] ), .ZN(
        \hpc2/n83 ) );
  XNOR2_X1 \hpc2/U100  ( .A(\hpc2/n76 ), .B(\hpc2/n75 ), .ZN(d[2]) );
  XNOR2_X1 \hpc2/U99  ( .A(\hpc2/n74 ), .B(\hpc2/n73 ), .ZN(\hpc2/n75 ) );
  XNOR2_X1 \hpc2/U98  ( .A(\hpc2/p_0_pipe_out[2][0] ), .B(
        \hpc2/p_0_pipe_out[2][3] ), .ZN(\hpc2/n73 ) );
  XOR2_X1 \hpc2/U97  ( .A(\hpc2/n72 ), .B(\hpc2/p_0_pipe_out[2][4] ), .Z(
        \hpc2/n74 ) );
  XNOR2_X1 \hpc2/U96  ( .A(\hpc2/n71 ), .B(\hpc2/n70 ), .ZN(\hpc2/n72 ) );
  XNOR2_X1 \hpc2/U95  ( .A(\hpc2/p_0_pipe_out[2][1] ), .B(\hpc2/p_1_out[2][1] ), .ZN(\hpc2/n70 ) );
  XOR2_X1 \hpc2/U94  ( .A(\hpc2/p_1_out[2][0] ), .B(\hpc2/p_1_out[2][4] ), .Z(
        \hpc2/n71 ) );
  XNOR2_X1 \hpc2/U93  ( .A(\hpc2/p_1_out[2][3] ), .B(\hpc2/z[2][2] ), .ZN(
        \hpc2/n76 ) );
  XNOR2_X1 \hpc2/U92  ( .A(\hpc2/n69 ), .B(\hpc2/n68 ), .ZN(d[3]) );
  XNOR2_X1 \hpc2/U91  ( .A(\hpc2/n67 ), .B(\hpc2/n66 ), .ZN(\hpc2/n68 ) );
  XNOR2_X1 \hpc2/U90  ( .A(\hpc2/p_0_pipe_out[3][0] ), .B(
        \hpc2/p_0_pipe_out[3][2] ), .ZN(\hpc2/n66 ) );
  XOR2_X1 \hpc2/U89  ( .A(\hpc2/n65 ), .B(\hpc2/p_0_pipe_out[3][4] ), .Z(
        \hpc2/n67 ) );
  XNOR2_X1 \hpc2/U88  ( .A(\hpc2/n64 ), .B(\hpc2/n63 ), .ZN(\hpc2/n65 ) );
  XNOR2_X1 \hpc2/U87  ( .A(\hpc2/p_0_pipe_out[3][1] ), .B(\hpc2/p_1_out[3][1] ), .ZN(\hpc2/n63 ) );
  XOR2_X1 \hpc2/U86  ( .A(\hpc2/p_1_out[3][0] ), .B(\hpc2/p_1_out[3][4] ), .Z(
        \hpc2/n64 ) );
  XNOR2_X1 \hpc2/U85  ( .A(\hpc2/p_1_out[3][2] ), .B(\hpc2/z[3][3] ), .ZN(
        \hpc2/n69 ) );
  XNOR2_X1 \hpc2/U84  ( .A(\hpc2/n62 ), .B(\hpc2/n61 ), .ZN(d[4]) );
  XNOR2_X1 \hpc2/U83  ( .A(\hpc2/n60 ), .B(\hpc2/n59 ), .ZN(\hpc2/n61 ) );
  XNOR2_X1 \hpc2/U82  ( .A(\hpc2/p_0_pipe_out[4][1] ), .B(
        \hpc2/p_0_pipe_out[4][3] ), .ZN(\hpc2/n59 ) );
  XOR2_X1 \hpc2/U81  ( .A(\hpc2/n58 ), .B(\hpc2/z[4][4] ), .Z(\hpc2/n60 ) );
  XNOR2_X1 \hpc2/U80  ( .A(\hpc2/n57 ), .B(\hpc2/n56 ), .ZN(\hpc2/n58 ) );
  XNOR2_X1 \hpc2/U79  ( .A(\hpc2/p_1_out[4][2] ), .B(\hpc2/p_0_pipe_out[4][0] ), .ZN(\hpc2/n56 ) );
  XOR2_X1 \hpc2/U78  ( .A(\hpc2/p_0_pipe_out[4][2] ), .B(\hpc2/p_1_out[4][0] ), 
        .Z(\hpc2/n57 ) );
  XNOR2_X1 \hpc2/U77  ( .A(\hpc2/p_1_out[4][3] ), .B(\hpc2/p_1_out[4][1] ), 
        .ZN(\hpc2/n62 ) );
  NOR2_X1 \hpc2/U76  ( .A1(a[0]), .A2(\hpc2/n55 ), .ZN(\hpc2/p_0_in[0][1] ) );
  NOR2_X1 \hpc2/U75  ( .A1(a[0]), .A2(\hpc2/n54 ), .ZN(\hpc2/p_0_in[0][2] ) );
  NOR2_X1 \hpc2/U74  ( .A1(a[0]), .A2(\hpc2/n53 ), .ZN(\hpc2/p_0_in[0][3] ) );
  NOR2_X1 \hpc2/U73  ( .A1(a[0]), .A2(\hpc2/n52 ), .ZN(\hpc2/p_0_in[0][4] ) );
  NOR2_X1 \hpc2/U72  ( .A1(a[1]), .A2(\hpc2/n55 ), .ZN(\hpc2/p_0_in[1][0] ) );
  NOR2_X1 \hpc2/U71  ( .A1(a[1]), .A2(\hpc2/n51 ), .ZN(\hpc2/p_0_in[1][2] ) );
  NOR2_X1 \hpc2/U70  ( .A1(a[1]), .A2(\hpc2/n50 ), .ZN(\hpc2/p_0_in[1][3] ) );
  NOR2_X1 \hpc2/U69  ( .A1(a[1]), .A2(\hpc2/n49 ), .ZN(\hpc2/p_0_in[1][4] ) );
  NOR2_X1 \hpc2/U68  ( .A1(a[2]), .A2(\hpc2/n54 ), .ZN(\hpc2/p_0_in[2][0] ) );
  NOR2_X1 \hpc2/U67  ( .A1(a[2]), .A2(\hpc2/n51 ), .ZN(\hpc2/p_0_in[2][1] ) );
  NOR2_X1 \hpc2/U66  ( .A1(a[2]), .A2(\hpc2/n48 ), .ZN(\hpc2/p_0_in[2][3] ) );
  NOR2_X1 \hpc2/U65  ( .A1(a[2]), .A2(\hpc2/n47 ), .ZN(\hpc2/p_0_in[2][4] ) );
  NOR2_X1 \hpc2/U64  ( .A1(a[3]), .A2(\hpc2/n53 ), .ZN(\hpc2/p_0_in[3][0] ) );
  NOR2_X1 \hpc2/U63  ( .A1(a[3]), .A2(\hpc2/n50 ), .ZN(\hpc2/p_0_in[3][1] ) );
  NOR2_X1 \hpc2/U62  ( .A1(a[3]), .A2(\hpc2/n48 ), .ZN(\hpc2/p_0_in[3][2] ) );
  NOR2_X1 \hpc2/U61  ( .A1(a[3]), .A2(\hpc2/n46 ), .ZN(\hpc2/p_0_in[3][4] ) );
  NOR2_X1 \hpc2/U60  ( .A1(a[4]), .A2(\hpc2/n52 ), .ZN(\hpc2/p_0_in[4][0] ) );
  NOR2_X1 \hpc2/U59  ( .A1(a[4]), .A2(\hpc2/n49 ), .ZN(\hpc2/p_0_in[4][1] ) );
  NOR2_X1 \hpc2/U58  ( .A1(a[4]), .A2(\hpc2/n47 ), .ZN(\hpc2/p_0_in[4][2] ) );
  NOR2_X1 \hpc2/U57  ( .A1(a[4]), .A2(\hpc2/n46 ), .ZN(\hpc2/p_0_in[4][3] ) );
  AND2_X1 \hpc2/U56  ( .A1(\hpc2/a_reg [0]), .A2(\hpc2/s_out[0][1] ), .ZN(
        \hpc2/p_1_in[0][1] ) );
  AND2_X1 \hpc2/U55  ( .A1(\hpc2/a_reg [0]), .A2(\hpc2/s_out[0][2] ), .ZN(
        \hpc2/p_1_in[0][2] ) );
  AND2_X1 \hpc2/U54  ( .A1(\hpc2/a_reg [0]), .A2(\hpc2/s_out[0][3] ), .ZN(
        \hpc2/p_1_in[0][3] ) );
  AND2_X1 \hpc2/U53  ( .A1(\hpc2/a_reg [0]), .A2(\hpc2/s_out[0][4] ), .ZN(
        \hpc2/p_1_in[0][4] ) );
  AND2_X1 \hpc2/U52  ( .A1(\hpc2/a_reg [1]), .A2(\hpc2/s_out[1][0] ), .ZN(
        \hpc2/p_1_in[1][0] ) );
  AND2_X1 \hpc2/U51  ( .A1(\hpc2/a_reg [1]), .A2(\hpc2/s_out[1][2] ), .ZN(
        \hpc2/p_1_in[1][2] ) );
  AND2_X1 \hpc2/U50  ( .A1(\hpc2/a_reg [1]), .A2(\hpc2/s_out[1][3] ), .ZN(
        \hpc2/p_1_in[1][3] ) );
  AND2_X1 \hpc2/U49  ( .A1(\hpc2/a_reg [1]), .A2(\hpc2/s_out[1][4] ), .ZN(
        \hpc2/p_1_in[1][4] ) );
  AND2_X1 \hpc2/U48  ( .A1(\hpc2/a_reg [2]), .A2(\hpc2/s_out[2][0] ), .ZN(
        \hpc2/p_1_in[2][0] ) );
  AND2_X1 \hpc2/U47  ( .A1(\hpc2/a_reg [2]), .A2(\hpc2/s_out[2][1] ), .ZN(
        \hpc2/p_1_in[2][1] ) );
  AND2_X1 \hpc2/U46  ( .A1(\hpc2/a_reg [2]), .A2(\hpc2/s_out[2][3] ), .ZN(
        \hpc2/p_1_in[2][3] ) );
  AND2_X1 \hpc2/U45  ( .A1(\hpc2/a_reg [2]), .A2(\hpc2/s_out[2][4] ), .ZN(
        \hpc2/p_1_in[2][4] ) );
  AND2_X1 \hpc2/U44  ( .A1(\hpc2/a_reg [3]), .A2(\hpc2/s_out[3][0] ), .ZN(
        \hpc2/p_1_in[3][0] ) );
  AND2_X1 \hpc2/U43  ( .A1(\hpc2/a_reg [3]), .A2(\hpc2/s_out[3][1] ), .ZN(
        \hpc2/p_1_in[3][1] ) );
  AND2_X1 \hpc2/U42  ( .A1(\hpc2/a_reg [3]), .A2(\hpc2/s_out[3][2] ), .ZN(
        \hpc2/p_1_in[3][2] ) );
  AND2_X1 \hpc2/U41  ( .A1(\hpc2/a_reg [3]), .A2(\hpc2/s_out[3][4] ), .ZN(
        \hpc2/p_1_in[3][4] ) );
  AND2_X1 \hpc2/U40  ( .A1(\hpc2/a_reg [4]), .A2(\hpc2/s_out[4][0] ), .ZN(
        \hpc2/p_1_in[4][0] ) );
  AND2_X1 \hpc2/U39  ( .A1(\hpc2/a_reg [4]), .A2(\hpc2/s_out[4][1] ), .ZN(
        \hpc2/p_1_in[4][1] ) );
  AND2_X1 \hpc2/U38  ( .A1(\hpc2/a_reg [4]), .A2(\hpc2/s_out[4][2] ), .ZN(
        \hpc2/p_1_in[4][2] ) );
  AND2_X1 \hpc2/U37  ( .A1(\hpc2/a_reg [4]), .A2(\hpc2/s_out[4][3] ), .ZN(
        \hpc2/p_1_in[4][3] ) );
  XNOR2_X1 \hpc2/U36  ( .A(b[1]), .B(\hpc2/n55 ), .ZN(\hpc2/s_in[0][1] ) );
  XNOR2_X1 \hpc2/U35  ( .A(b[2]), .B(\hpc2/n54 ), .ZN(\hpc2/s_in[0][2] ) );
  XNOR2_X1 \hpc2/U34  ( .A(b[3]), .B(\hpc2/n53 ), .ZN(\hpc2/s_in[0][3] ) );
  XNOR2_X1 \hpc2/U33  ( .A(\hpc2/n52 ), .B(b[4]), .ZN(\hpc2/s_in[0][4] ) );
  XNOR2_X1 \hpc2/U32  ( .A(b[0]), .B(\hpc2/n55 ), .ZN(\hpc2/s_in[1][0] ) );
  INV_X1 \hpc2/U31  ( .A(r[4]), .ZN(\hpc2/n55 ) );
  XNOR2_X1 \hpc2/U30  ( .A(b[2]), .B(\hpc2/n51 ), .ZN(\hpc2/s_in[1][2] ) );
  XNOR2_X1 \hpc2/U29  ( .A(b[3]), .B(\hpc2/n50 ), .ZN(\hpc2/s_in[1][3] ) );
  XNOR2_X1 \hpc2/U28  ( .A(\hpc2/n49 ), .B(b[4]), .ZN(\hpc2/s_in[1][4] ) );
  XNOR2_X1 \hpc2/U27  ( .A(b[0]), .B(\hpc2/n54 ), .ZN(\hpc2/s_in[2][0] ) );
  INV_X1 \hpc2/U26  ( .A(r[5]), .ZN(\hpc2/n54 ) );
  XNOR2_X1 \hpc2/U25  ( .A(b[1]), .B(\hpc2/n51 ), .ZN(\hpc2/s_in[2][1] ) );
  INV_X1 \hpc2/U24  ( .A(r[8]), .ZN(\hpc2/n51 ) );
  XNOR2_X1 \hpc2/U23  ( .A(b[3]), .B(\hpc2/n48 ), .ZN(\hpc2/s_in[2][3] ) );
  XNOR2_X1 \hpc2/U22  ( .A(\hpc2/n47 ), .B(b[4]), .ZN(\hpc2/s_in[2][4] ) );
  XNOR2_X1 \hpc2/U21  ( .A(b[0]), .B(\hpc2/n53 ), .ZN(\hpc2/s_in[3][0] ) );
  INV_X1 \hpc2/U20  ( .A(r[6]), .ZN(\hpc2/n53 ) );
  XNOR2_X1 \hpc2/U19  ( .A(b[1]), .B(\hpc2/n50 ), .ZN(\hpc2/s_in[3][1] ) );
  INV_X1 \hpc2/U18  ( .A(r[9]), .ZN(\hpc2/n50 ) );
  XNOR2_X1 \hpc2/U17  ( .A(b[2]), .B(\hpc2/n48 ), .ZN(\hpc2/s_in[3][2] ) );
  INV_X1 \hpc2/U16  ( .A(r[11]), .ZN(\hpc2/n48 ) );
  XNOR2_X1 \hpc2/U15  ( .A(\hpc2/n46 ), .B(b[4]), .ZN(\hpc2/s_in[3][4] ) );
  XNOR2_X1 \hpc2/U14  ( .A(b[0]), .B(\hpc2/n52 ), .ZN(\hpc2/s_in[4][0] ) );
  INV_X1 \hpc2/U13  ( .A(r[7]), .ZN(\hpc2/n52 ) );
  XNOR2_X1 \hpc2/U12  ( .A(b[1]), .B(\hpc2/n49 ), .ZN(\hpc2/s_in[4][1] ) );
  INV_X1 \hpc2/U11  ( .A(r[10]), .ZN(\hpc2/n49 ) );
  XNOR2_X1 \hpc2/U10  ( .A(b[2]), .B(\hpc2/n47 ), .ZN(\hpc2/s_in[4][2] ) );
  INV_X1 \hpc2/U9  ( .A(r[12]), .ZN(\hpc2/n47 ) );
  XNOR2_X1 \hpc2/U8  ( .A(b[3]), .B(\hpc2/n46 ), .ZN(\hpc2/s_in[4][3] ) );
  INV_X1 \hpc2/U7  ( .A(r[13]), .ZN(\hpc2/n46 ) );
  AND2_X1 \hpc2/U6  ( .A1(b[0]), .A2(a[0]), .ZN(\hpc2/mul [0]) );
  AND2_X1 \hpc2/U5  ( .A1(b[1]), .A2(a[1]), .ZN(\hpc2/mul [1]) );
  AND2_X1 \hpc2/U4  ( .A1(b[2]), .A2(a[2]), .ZN(\hpc2/mul [2]) );
  AND2_X1 \hpc2/U3  ( .A1(b[3]), .A2(a[3]), .ZN(\hpc2/mul [3]) );
  AND2_X1 \hpc2/U2  ( .A1(b[4]), .A2(a[4]), .ZN(\hpc2/mul [4]) );
  DFF_X1 \hpc2/mul_pipe_s1_0/s_current_state_reg  ( .D(\hpc2/mul [0]), .CK(clk), .Q(\hpc2/mul_s1_out [0]) );
  DFF_X1 \hpc2/mul_pipe_s2_0/s_current_state_reg  ( .D(\hpc2/mul_s1_out [0]), 
        .CK(clk), .Q(\hpc2/z[0][0] ) );
  DFF_X1 \hpc2/a_i_0/s_current_state_reg  ( .D(a[0]), .CK(clk), .Q(
        \hpc2/a_reg [0]) );
  DFF_X1 \hpc2/s_reg_0_1/s_current_state_reg  ( .D(\hpc2/s_in[0][1] ), .CK(clk), .Q(\hpc2/s_out[0][1] ) );
  DFF_X1 \hpc2/p_0_reg_0_1/s_current_state_reg  ( .D(\hpc2/p_0_in[0][1] ), 
        .CK(clk), .Q(\hpc2/p_0_out[0][1] ) );
  DFF_X1 \hpc2/p_1_reg_0_1/s_current_state_reg  ( .D(\hpc2/p_1_in[0][1] ), 
        .CK(clk), .Q(\hpc2/p_1_out[0][1] ) );
  DFF_X1 \hpc2/p_0_pipe_0_1/s_current_state_reg  ( .D(\hpc2/p_0_out[0][1] ), 
        .CK(clk), .Q(\hpc2/p_0_pipe_out[0][1] ) );
  DFF_X1 \hpc2/s_reg_0_2/s_current_state_reg  ( .D(\hpc2/s_in[0][2] ), .CK(clk), .Q(\hpc2/s_out[0][2] ) );
  DFF_X1 \hpc2/p_0_reg_0_2/s_current_state_reg  ( .D(\hpc2/p_0_in[0][2] ), 
        .CK(clk), .Q(\hpc2/p_0_out[0][2] ) );
  DFF_X1 \hpc2/p_1_reg_0_2/s_current_state_reg  ( .D(\hpc2/p_1_in[0][2] ), 
        .CK(clk), .Q(\hpc2/p_1_out[0][2] ) );
  DFF_X1 \hpc2/p_0_pipe_0_2/s_current_state_reg  ( .D(\hpc2/p_0_out[0][2] ), 
        .CK(clk), .Q(\hpc2/p_0_pipe_out[0][2] ) );
  DFF_X1 \hpc2/s_reg_0_3/s_current_state_reg  ( .D(\hpc2/s_in[0][3] ), .CK(clk), .Q(\hpc2/s_out[0][3] ) );
  DFF_X1 \hpc2/p_0_reg_0_3/s_current_state_reg  ( .D(\hpc2/p_0_in[0][3] ), 
        .CK(clk), .Q(\hpc2/p_0_out[0][3] ) );
  DFF_X1 \hpc2/p_1_reg_0_3/s_current_state_reg  ( .D(\hpc2/p_1_in[0][3] ), 
        .CK(clk), .Q(\hpc2/p_1_out[0][3] ) );
  DFF_X1 \hpc2/p_0_pipe_0_3/s_current_state_reg  ( .D(\hpc2/p_0_out[0][3] ), 
        .CK(clk), .Q(\hpc2/p_0_pipe_out[0][3] ) );
  DFF_X1 \hpc2/s_reg_0_4/s_current_state_reg  ( .D(\hpc2/s_in[0][4] ), .CK(clk), .Q(\hpc2/s_out[0][4] ) );
  DFF_X1 \hpc2/p_0_reg_0_4/s_current_state_reg  ( .D(\hpc2/p_0_in[0][4] ), 
        .CK(clk), .Q(\hpc2/p_0_out[0][4] ) );
  DFF_X1 \hpc2/p_1_reg_0_4/s_current_state_reg  ( .D(\hpc2/p_1_in[0][4] ), 
        .CK(clk), .Q(\hpc2/p_1_out[0][4] ) );
  DFF_X1 \hpc2/p_0_pipe_0_4/s_current_state_reg  ( .D(\hpc2/p_0_out[0][4] ), 
        .CK(clk), .Q(\hpc2/p_0_pipe_out[0][4] ) );
  DFF_X1 \hpc2/mul_pipe_s1_1/s_current_state_reg  ( .D(\hpc2/mul [1]), .CK(clk), .Q(\hpc2/mul_s1_out [1]) );
  DFF_X1 \hpc2/mul_pipe_s2_1/s_current_state_reg  ( .D(\hpc2/mul_s1_out [1]), 
        .CK(clk), .Q(\hpc2/z[1][1] ) );
  DFF_X1 \hpc2/a_i_1/s_current_state_reg  ( .D(a[1]), .CK(clk), .Q(
        \hpc2/a_reg [1]) );
  DFF_X1 \hpc2/s_reg_1_0/s_current_state_reg  ( .D(\hpc2/s_in[1][0] ), .CK(clk), .Q(\hpc2/s_out[1][0] ) );
  DFF_X1 \hpc2/p_0_reg_1_0/s_current_state_reg  ( .D(\hpc2/p_0_in[1][0] ), 
        .CK(clk), .Q(\hpc2/p_0_out[1][0] ) );
  DFF_X1 \hpc2/p_1_reg_1_0/s_current_state_reg  ( .D(\hpc2/p_1_in[1][0] ), 
        .CK(clk), .Q(\hpc2/p_1_out[1][0] ) );
  DFF_X1 \hpc2/p_0_pipe_1_0/s_current_state_reg  ( .D(\hpc2/p_0_out[1][0] ), 
        .CK(clk), .Q(\hpc2/p_0_pipe_out[1][0] ) );
  DFF_X1 \hpc2/s_reg_1_2/s_current_state_reg  ( .D(\hpc2/s_in[1][2] ), .CK(clk), .Q(\hpc2/s_out[1][2] ) );
  DFF_X1 \hpc2/p_0_reg_1_2/s_current_state_reg  ( .D(\hpc2/p_0_in[1][2] ), 
        .CK(clk), .Q(\hpc2/p_0_out[1][2] ) );
  DFF_X1 \hpc2/p_1_reg_1_2/s_current_state_reg  ( .D(\hpc2/p_1_in[1][2] ), 
        .CK(clk), .Q(\hpc2/p_1_out[1][2] ) );
  DFF_X1 \hpc2/p_0_pipe_1_2/s_current_state_reg  ( .D(\hpc2/p_0_out[1][2] ), 
        .CK(clk), .Q(\hpc2/p_0_pipe_out[1][2] ) );
  DFF_X1 \hpc2/s_reg_1_3/s_current_state_reg  ( .D(\hpc2/s_in[1][3] ), .CK(clk), .Q(\hpc2/s_out[1][3] ) );
  DFF_X1 \hpc2/p_0_reg_1_3/s_current_state_reg  ( .D(\hpc2/p_0_in[1][3] ), 
        .CK(clk), .Q(\hpc2/p_0_out[1][3] ) );
  DFF_X1 \hpc2/p_1_reg_1_3/s_current_state_reg  ( .D(\hpc2/p_1_in[1][3] ), 
        .CK(clk), .Q(\hpc2/p_1_out[1][3] ) );
  DFF_X1 \hpc2/p_0_pipe_1_3/s_current_state_reg  ( .D(\hpc2/p_0_out[1][3] ), 
        .CK(clk), .Q(\hpc2/p_0_pipe_out[1][3] ) );
  DFF_X1 \hpc2/s_reg_1_4/s_current_state_reg  ( .D(\hpc2/s_in[1][4] ), .CK(clk), .Q(\hpc2/s_out[1][4] ) );
  DFF_X1 \hpc2/p_0_reg_1_4/s_current_state_reg  ( .D(\hpc2/p_0_in[1][4] ), 
        .CK(clk), .Q(\hpc2/p_0_out[1][4] ) );
  DFF_X1 \hpc2/p_1_reg_1_4/s_current_state_reg  ( .D(\hpc2/p_1_in[1][4] ), 
        .CK(clk), .Q(\hpc2/p_1_out[1][4] ) );
  DFF_X1 \hpc2/p_0_pipe_1_4/s_current_state_reg  ( .D(\hpc2/p_0_out[1][4] ), 
        .CK(clk), .Q(\hpc2/p_0_pipe_out[1][4] ) );
  DFF_X1 \hpc2/mul_pipe_s1_2/s_current_state_reg  ( .D(\hpc2/mul [2]), .CK(clk), .Q(\hpc2/mul_s1_out [2]) );
  DFF_X1 \hpc2/mul_pipe_s2_2/s_current_state_reg  ( .D(\hpc2/mul_s1_out [2]), 
        .CK(clk), .Q(\hpc2/z[2][2] ) );
  DFF_X1 \hpc2/a_i_2/s_current_state_reg  ( .D(a[2]), .CK(clk), .Q(
        \hpc2/a_reg [2]) );
  DFF_X1 \hpc2/s_reg_2_0/s_current_state_reg  ( .D(\hpc2/s_in[2][0] ), .CK(clk), .Q(\hpc2/s_out[2][0] ) );
  DFF_X1 \hpc2/p_0_reg_2_0/s_current_state_reg  ( .D(\hpc2/p_0_in[2][0] ), 
        .CK(clk), .Q(\hpc2/p_0_out[2][0] ) );
  DFF_X1 \hpc2/p_1_reg_2_0/s_current_state_reg  ( .D(\hpc2/p_1_in[2][0] ), 
        .CK(clk), .Q(\hpc2/p_1_out[2][0] ) );
  DFF_X1 \hpc2/p_0_pipe_2_0/s_current_state_reg  ( .D(\hpc2/p_0_out[2][0] ), 
        .CK(clk), .Q(\hpc2/p_0_pipe_out[2][0] ) );
  DFF_X1 \hpc2/s_reg_2_1/s_current_state_reg  ( .D(\hpc2/s_in[2][1] ), .CK(clk), .Q(\hpc2/s_out[2][1] ) );
  DFF_X1 \hpc2/p_0_reg_2_1/s_current_state_reg  ( .D(\hpc2/p_0_in[2][1] ), 
        .CK(clk), .Q(\hpc2/p_0_out[2][1] ) );
  DFF_X1 \hpc2/p_1_reg_2_1/s_current_state_reg  ( .D(\hpc2/p_1_in[2][1] ), 
        .CK(clk), .Q(\hpc2/p_1_out[2][1] ) );
  DFF_X1 \hpc2/p_0_pipe_2_1/s_current_state_reg  ( .D(\hpc2/p_0_out[2][1] ), 
        .CK(clk), .Q(\hpc2/p_0_pipe_out[2][1] ) );
  DFF_X1 \hpc2/s_reg_2_3/s_current_state_reg  ( .D(\hpc2/s_in[2][3] ), .CK(clk), .Q(\hpc2/s_out[2][3] ) );
  DFF_X1 \hpc2/p_0_reg_2_3/s_current_state_reg  ( .D(\hpc2/p_0_in[2][3] ), 
        .CK(clk), .Q(\hpc2/p_0_out[2][3] ) );
  DFF_X1 \hpc2/p_1_reg_2_3/s_current_state_reg  ( .D(\hpc2/p_1_in[2][3] ), 
        .CK(clk), .Q(\hpc2/p_1_out[2][3] ) );
  DFF_X1 \hpc2/p_0_pipe_2_3/s_current_state_reg  ( .D(\hpc2/p_0_out[2][3] ), 
        .CK(clk), .Q(\hpc2/p_0_pipe_out[2][3] ) );
  DFF_X1 \hpc2/s_reg_2_4/s_current_state_reg  ( .D(\hpc2/s_in[2][4] ), .CK(clk), .Q(\hpc2/s_out[2][4] ) );
  DFF_X1 \hpc2/p_0_reg_2_4/s_current_state_reg  ( .D(\hpc2/p_0_in[2][4] ), 
        .CK(clk), .Q(\hpc2/p_0_out[2][4] ) );
  DFF_X1 \hpc2/p_1_reg_2_4/s_current_state_reg  ( .D(\hpc2/p_1_in[2][4] ), 
        .CK(clk), .Q(\hpc2/p_1_out[2][4] ) );
  DFF_X1 \hpc2/p_0_pipe_2_4/s_current_state_reg  ( .D(\hpc2/p_0_out[2][4] ), 
        .CK(clk), .Q(\hpc2/p_0_pipe_out[2][4] ) );
  DFF_X1 \hpc2/mul_pipe_s1_3/s_current_state_reg  ( .D(\hpc2/mul [3]), .CK(clk), .Q(\hpc2/mul_s1_out [3]) );
  DFF_X1 \hpc2/mul_pipe_s2_3/s_current_state_reg  ( .D(\hpc2/mul_s1_out [3]), 
        .CK(clk), .Q(\hpc2/z[3][3] ) );
  DFF_X1 \hpc2/a_i_3/s_current_state_reg  ( .D(a[3]), .CK(clk), .Q(
        \hpc2/a_reg [3]) );
  DFF_X1 \hpc2/s_reg_3_0/s_current_state_reg  ( .D(\hpc2/s_in[3][0] ), .CK(clk), .Q(\hpc2/s_out[3][0] ) );
  DFF_X1 \hpc2/p_0_reg_3_0/s_current_state_reg  ( .D(\hpc2/p_0_in[3][0] ), 
        .CK(clk), .Q(\hpc2/p_0_out[3][0] ) );
  DFF_X1 \hpc2/p_1_reg_3_0/s_current_state_reg  ( .D(\hpc2/p_1_in[3][0] ), 
        .CK(clk), .Q(\hpc2/p_1_out[3][0] ) );
  DFF_X1 \hpc2/p_0_pipe_3_0/s_current_state_reg  ( .D(\hpc2/p_0_out[3][0] ), 
        .CK(clk), .Q(\hpc2/p_0_pipe_out[3][0] ) );
  DFF_X1 \hpc2/s_reg_3_1/s_current_state_reg  ( .D(\hpc2/s_in[3][1] ), .CK(clk), .Q(\hpc2/s_out[3][1] ) );
  DFF_X1 \hpc2/p_0_reg_3_1/s_current_state_reg  ( .D(\hpc2/p_0_in[3][1] ), 
        .CK(clk), .Q(\hpc2/p_0_out[3][1] ) );
  DFF_X1 \hpc2/p_1_reg_3_1/s_current_state_reg  ( .D(\hpc2/p_1_in[3][1] ), 
        .CK(clk), .Q(\hpc2/p_1_out[3][1] ) );
  DFF_X1 \hpc2/p_0_pipe_3_1/s_current_state_reg  ( .D(\hpc2/p_0_out[3][1] ), 
        .CK(clk), .Q(\hpc2/p_0_pipe_out[3][1] ) );
  DFF_X1 \hpc2/s_reg_3_2/s_current_state_reg  ( .D(\hpc2/s_in[3][2] ), .CK(clk), .Q(\hpc2/s_out[3][2] ) );
  DFF_X1 \hpc2/p_0_reg_3_2/s_current_state_reg  ( .D(\hpc2/p_0_in[3][2] ), 
        .CK(clk), .Q(\hpc2/p_0_out[3][2] ) );
  DFF_X1 \hpc2/p_1_reg_3_2/s_current_state_reg  ( .D(\hpc2/p_1_in[3][2] ), 
        .CK(clk), .Q(\hpc2/p_1_out[3][2] ) );
  DFF_X1 \hpc2/p_0_pipe_3_2/s_current_state_reg  ( .D(\hpc2/p_0_out[3][2] ), 
        .CK(clk), .Q(\hpc2/p_0_pipe_out[3][2] ) );
  DFF_X1 \hpc2/s_reg_3_4/s_current_state_reg  ( .D(\hpc2/s_in[3][4] ), .CK(clk), .Q(\hpc2/s_out[3][4] ) );
  DFF_X1 \hpc2/p_0_reg_3_4/s_current_state_reg  ( .D(\hpc2/p_0_in[3][4] ), 
        .CK(clk), .Q(\hpc2/p_0_out[3][4] ) );
  DFF_X1 \hpc2/p_1_reg_3_4/s_current_state_reg  ( .D(\hpc2/p_1_in[3][4] ), 
        .CK(clk), .Q(\hpc2/p_1_out[3][4] ) );
  DFF_X1 \hpc2/p_0_pipe_3_4/s_current_state_reg  ( .D(\hpc2/p_0_out[3][4] ), 
        .CK(clk), .Q(\hpc2/p_0_pipe_out[3][4] ) );
  DFF_X1 \hpc2/mul_pipe_s1_4/s_current_state_reg  ( .D(\hpc2/mul [4]), .CK(clk), .Q(\hpc2/mul_s1_out [4]) );
  DFF_X1 \hpc2/mul_pipe_s2_4/s_current_state_reg  ( .D(\hpc2/mul_s1_out [4]), 
        .CK(clk), .Q(\hpc2/z[4][4] ) );
  DFF_X1 \hpc2/a_i_4/s_current_state_reg  ( .D(a[4]), .CK(clk), .Q(
        \hpc2/a_reg [4]) );
  DFF_X1 \hpc2/s_reg_4_0/s_current_state_reg  ( .D(\hpc2/s_in[4][0] ), .CK(clk), .Q(\hpc2/s_out[4][0] ) );
  DFF_X1 \hpc2/p_0_reg_4_0/s_current_state_reg  ( .D(\hpc2/p_0_in[4][0] ), 
        .CK(clk), .Q(\hpc2/p_0_out[4][0] ) );
  DFF_X1 \hpc2/p_1_reg_4_0/s_current_state_reg  ( .D(\hpc2/p_1_in[4][0] ), 
        .CK(clk), .Q(\hpc2/p_1_out[4][0] ) );
  DFF_X1 \hpc2/p_0_pipe_4_0/s_current_state_reg  ( .D(\hpc2/p_0_out[4][0] ), 
        .CK(clk), .Q(\hpc2/p_0_pipe_out[4][0] ) );
  DFF_X1 \hpc2/s_reg_4_1/s_current_state_reg  ( .D(\hpc2/s_in[4][1] ), .CK(clk), .Q(\hpc2/s_out[4][1] ) );
  DFF_X1 \hpc2/p_0_reg_4_1/s_current_state_reg  ( .D(\hpc2/p_0_in[4][1] ), 
        .CK(clk), .Q(\hpc2/p_0_out[4][1] ) );
  DFF_X1 \hpc2/p_1_reg_4_1/s_current_state_reg  ( .D(\hpc2/p_1_in[4][1] ), 
        .CK(clk), .Q(\hpc2/p_1_out[4][1] ) );
  DFF_X1 \hpc2/p_0_pipe_4_1/s_current_state_reg  ( .D(\hpc2/p_0_out[4][1] ), 
        .CK(clk), .Q(\hpc2/p_0_pipe_out[4][1] ) );
  DFF_X1 \hpc2/s_reg_4_2/s_current_state_reg  ( .D(\hpc2/s_in[4][2] ), .CK(clk), .Q(\hpc2/s_out[4][2] ) );
  DFF_X1 \hpc2/p_0_reg_4_2/s_current_state_reg  ( .D(\hpc2/p_0_in[4][2] ), 
        .CK(clk), .Q(\hpc2/p_0_out[4][2] ) );
  DFF_X1 \hpc2/p_1_reg_4_2/s_current_state_reg  ( .D(\hpc2/p_1_in[4][2] ), 
        .CK(clk), .Q(\hpc2/p_1_out[4][2] ) );
  DFF_X1 \hpc2/p_0_pipe_4_2/s_current_state_reg  ( .D(\hpc2/p_0_out[4][2] ), 
        .CK(clk), .Q(\hpc2/p_0_pipe_out[4][2] ) );
  DFF_X1 \hpc2/s_reg_4_3/s_current_state_reg  ( .D(\hpc2/s_in[4][3] ), .CK(clk), .Q(\hpc2/s_out[4][3] ) );
  DFF_X1 \hpc2/p_0_reg_4_3/s_current_state_reg  ( .D(\hpc2/p_0_in[4][3] ), 
        .CK(clk), .Q(\hpc2/p_0_out[4][3] ) );
  DFF_X1 \hpc2/p_1_reg_4_3/s_current_state_reg  ( .D(\hpc2/p_1_in[4][3] ), 
        .CK(clk), .Q(\hpc2/p_1_out[4][3] ) );
  DFF_X1 \hpc2/p_0_pipe_4_3/s_current_state_reg  ( .D(\hpc2/p_0_out[4][3] ), 
        .CK(clk), .Q(\hpc2/p_0_pipe_out[4][3] ) );
  DFF_X1 \s_reg_0/s_current_state_reg  ( .D(r[0]), .CK(clk), .Q(s_regPipe[0])
         );
  DFF_X1 \c_reg_0/s_current_state_reg  ( .D(c_regIn[0]), .CK(clk), .Q(c[0]) );
  DFF_X1 \s_reg_1/s_current_state_reg  ( .D(r[1]), .CK(clk), .Q(s_regPipe[1])
         );
  DFF_X1 \c_reg_1/s_current_state_reg  ( .D(c_regIn[1]), .CK(clk), .Q(c[1]) );
  DFF_X1 \s_reg_2/s_current_state_reg  ( .D(r[2]), .CK(clk), .Q(s_regPipe[2])
         );
  DFF_X1 \c_reg_2/s_current_state_reg  ( .D(c_regIn[2]), .CK(clk), .Q(c[2]) );
  DFF_X1 \s_reg_3/s_current_state_reg  ( .D(r[3]), .CK(clk), .Q(s_regPipe[3])
         );
  DFF_X1 \c_reg_3/s_current_state_reg  ( .D(c_regIn[3]), .CK(clk), .Q(c[3]) );
  DFF_X1 \s_reg_4/s_current_state_reg  ( .D(\s_sum[4] ), .CK(clk), .Q(
        s_regPipe[4]) );
  DFF_X1 \c_reg_4/s_current_state_reg  ( .D(c_regIn[4]), .CK(clk), .Q(c[4]) );
endmodule

