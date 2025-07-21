/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : L-2016.03-SP1
// Date      : Fri Nov 29 23:16:45 2024
/////////////////////////////////////////////////////////////


module and_OPINI2 ( a, b, r, clk, c );
(* SILVER="0_[3:0]" *)  input [3:0] a;
(* SILVER="1_[3:0]" *)  input [3:0] b;
(* SILVER="refresh" *)  input [8:0] r;
(* SILVER="0_[3:0]" *)  output [3:0] c;
(* SILVER="clock" *)  input clk;
  wire   \s_sum[3] , n4, \hpc2/n52 , \hpc2/n51 , \hpc2/n50 , \hpc2/n49 ,
         \hpc2/n48 , \hpc2/n47 , \hpc2/n46 , \hpc2/n45 , \hpc2/n44 ,
         \hpc2/n43 , \hpc2/n42 , \hpc2/n41 , \hpc2/n40 , \hpc2/n39 ,
         \hpc2/n38 , \hpc2/n37 , \hpc2/n36 , \hpc2/n35 , \hpc2/n34 ,
         \hpc2/n33 , \hpc2/n32 , \hpc2/n31 , \hpc2/n30 , \hpc2/n29 ,
         \hpc2/n28 , \hpc2/n27 , \hpc2/p_0_out[0][1] , \hpc2/p_0_out[0][2] ,
         \hpc2/p_0_out[0][3] , \hpc2/p_0_out[1][0] , \hpc2/p_0_out[1][2] ,
         \hpc2/p_0_out[1][3] , \hpc2/p_0_out[2][0] , \hpc2/p_0_out[2][1] ,
         \hpc2/p_0_out[2][3] , \hpc2/p_0_out[3][0] , \hpc2/p_0_out[3][1] ,
         \hpc2/p_0_out[3][2] , \hpc2/p_1_out[0][1] , \hpc2/p_1_out[0][2] ,
         \hpc2/p_1_out[0][3] , \hpc2/p_1_out[1][0] , \hpc2/p_1_out[1][2] ,
         \hpc2/p_1_out[1][3] , \hpc2/p_1_out[2][0] , \hpc2/p_1_out[2][1] ,
         \hpc2/p_1_out[2][3] , \hpc2/p_1_out[3][0] , \hpc2/p_1_out[3][1] ,
         \hpc2/p_1_out[3][2] , \hpc2/p_0_pipe_out[0][1] ,
         \hpc2/p_0_pipe_out[0][2] , \hpc2/p_0_pipe_out[0][3] ,
         \hpc2/p_0_pipe_out[1][0] , \hpc2/p_0_pipe_out[1][2] ,
         \hpc2/p_0_pipe_out[1][3] , \hpc2/p_0_pipe_out[2][0] ,
         \hpc2/p_0_pipe_out[2][1] , \hpc2/p_0_pipe_out[2][3] ,
         \hpc2/p_0_pipe_out[3][0] , \hpc2/p_0_pipe_out[3][1] ,
         \hpc2/p_0_pipe_out[3][2] , \hpc2/p_1_in[0][1] , \hpc2/p_1_in[0][2] ,
         \hpc2/p_1_in[0][3] , \hpc2/p_1_in[1][0] , \hpc2/p_1_in[1][2] ,
         \hpc2/p_1_in[1][3] , \hpc2/p_1_in[2][0] , \hpc2/p_1_in[2][1] ,
         \hpc2/p_1_in[2][3] , \hpc2/p_1_in[3][0] , \hpc2/p_1_in[3][1] ,
         \hpc2/p_1_in[3][2] , \hpc2/s_out[0][1] , \hpc2/s_out[0][2] ,
         \hpc2/s_out[0][3] , \hpc2/s_out[1][0] , \hpc2/s_out[1][2] ,
         \hpc2/s_out[1][3] , \hpc2/s_out[2][0] , \hpc2/s_out[2][1] ,
         \hpc2/s_out[2][3] , \hpc2/s_out[3][0] , \hpc2/s_out[3][1] ,
         \hpc2/s_out[3][2] , \hpc2/p_0_in[0][1] , \hpc2/p_0_in[0][2] ,
         \hpc2/p_0_in[0][3] , \hpc2/p_0_in[1][0] , \hpc2/p_0_in[1][2] ,
         \hpc2/p_0_in[1][3] , \hpc2/p_0_in[2][0] , \hpc2/p_0_in[2][1] ,
         \hpc2/p_0_in[2][3] , \hpc2/p_0_in[3][0] , \hpc2/p_0_in[3][1] ,
         \hpc2/p_0_in[3][2] , \hpc2/s_in[0][1] , \hpc2/s_in[0][2] ,
         \hpc2/s_in[0][3] , \hpc2/s_in[1][0] , \hpc2/s_in[1][2] ,
         \hpc2/s_in[1][3] , \hpc2/s_in[2][0] , \hpc2/s_in[2][1] ,
         \hpc2/s_in[2][3] , \hpc2/s_in[3][0] , \hpc2/s_in[3][1] ,
         \hpc2/s_in[3][2] , \hpc2/z[3][3] , \hpc2/z[2][2] , \hpc2/z[1][1] ,
         \hpc2/z[0][0] ;
  wire   [3:0] d;
  wire   [3:0] s_regPipe;
  wire   [3:0] c_regIn;
  wire   [3:0] \hpc2/a_reg ;
  wire   [3:0] \hpc2/mul_s1_out ;
  wire   [3:0] \hpc2/mul ;

  XNOR2_X1 U14 ( .A(r[0]), .B(r[1]), .ZN(n4) );
  XNOR2_X1 U15 ( .A(n4), .B(r[2]), .ZN(\s_sum[3] ) );
  XOR2_X1 U16 ( .A(d[3]), .B(s_regPipe[3]), .Z(c_regIn[3]) );
  XOR2_X1 U17 ( .A(d[2]), .B(s_regPipe[2]), .Z(c_regIn[2]) );
  XOR2_X1 U18 ( .A(d[1]), .B(s_regPipe[1]), .Z(c_regIn[1]) );
  XOR2_X1 U19 ( .A(d[0]), .B(s_regPipe[0]), .Z(c_regIn[0]) );
  XNOR2_X1 \hpc2/U71  ( .A(\hpc2/n52 ), .B(\hpc2/n51 ), .ZN(d[0]) );
  XNOR2_X1 \hpc2/U70  ( .A(\hpc2/p_0_pipe_out[0][1] ), .B(\hpc2/p_1_out[0][3] ), .ZN(\hpc2/n51 ) );
  XOR2_X1 \hpc2/U69  ( .A(\hpc2/n50 ), .B(\hpc2/p_1_out[0][2] ), .Z(\hpc2/n52 ) );
  XNOR2_X1 \hpc2/U68  ( .A(\hpc2/n49 ), .B(\hpc2/n48 ), .ZN(\hpc2/n50 ) );
  XNOR2_X1 \hpc2/U67  ( .A(\hpc2/p_1_out[0][1] ), .B(\hpc2/p_0_pipe_out[0][2] ), .ZN(\hpc2/n48 ) );
  XOR2_X1 \hpc2/U66  ( .A(\hpc2/p_0_pipe_out[0][3] ), .B(\hpc2/z[0][0] ), .Z(
        \hpc2/n49 ) );
  XNOR2_X1 \hpc2/U65  ( .A(\hpc2/n47 ), .B(\hpc2/n46 ), .ZN(d[1]) );
  XNOR2_X1 \hpc2/U64  ( .A(\hpc2/p_0_pipe_out[1][0] ), .B(\hpc2/p_1_out[1][3] ), .ZN(\hpc2/n46 ) );
  XOR2_X1 \hpc2/U63  ( .A(\hpc2/n45 ), .B(\hpc2/p_1_out[1][2] ), .Z(\hpc2/n47 ) );
  XNOR2_X1 \hpc2/U62  ( .A(\hpc2/n44 ), .B(\hpc2/n43 ), .ZN(\hpc2/n45 ) );
  XNOR2_X1 \hpc2/U61  ( .A(\hpc2/p_1_out[1][0] ), .B(\hpc2/p_0_pipe_out[1][2] ), .ZN(\hpc2/n43 ) );
  XOR2_X1 \hpc2/U60  ( .A(\hpc2/p_0_pipe_out[1][3] ), .B(\hpc2/z[1][1] ), .Z(
        \hpc2/n44 ) );
  XNOR2_X1 \hpc2/U59  ( .A(\hpc2/n42 ), .B(\hpc2/n41 ), .ZN(d[2]) );
  XNOR2_X1 \hpc2/U58  ( .A(\hpc2/p_0_pipe_out[2][0] ), .B(\hpc2/p_1_out[2][3] ), .ZN(\hpc2/n41 ) );
  XOR2_X1 \hpc2/U57  ( .A(\hpc2/n40 ), .B(\hpc2/p_1_out[2][1] ), .Z(\hpc2/n42 ) );
  XNOR2_X1 \hpc2/U56  ( .A(\hpc2/n39 ), .B(\hpc2/n38 ), .ZN(\hpc2/n40 ) );
  XNOR2_X1 \hpc2/U55  ( .A(\hpc2/p_1_out[2][0] ), .B(\hpc2/p_0_pipe_out[2][1] ), .ZN(\hpc2/n38 ) );
  XOR2_X1 \hpc2/U54  ( .A(\hpc2/p_0_pipe_out[2][3] ), .B(\hpc2/z[2][2] ), .Z(
        \hpc2/n39 ) );
  XNOR2_X1 \hpc2/U53  ( .A(\hpc2/n37 ), .B(\hpc2/n36 ), .ZN(d[3]) );
  XNOR2_X1 \hpc2/U52  ( .A(\hpc2/p_0_pipe_out[3][0] ), .B(\hpc2/p_1_out[3][2] ), .ZN(\hpc2/n36 ) );
  XOR2_X1 \hpc2/U51  ( .A(\hpc2/n35 ), .B(\hpc2/p_1_out[3][1] ), .Z(\hpc2/n37 ) );
  XNOR2_X1 \hpc2/U50  ( .A(\hpc2/n34 ), .B(\hpc2/n33 ), .ZN(\hpc2/n35 ) );
  XNOR2_X1 \hpc2/U49  ( .A(\hpc2/p_1_out[3][0] ), .B(\hpc2/p_0_pipe_out[3][1] ), .ZN(\hpc2/n33 ) );
  XOR2_X1 \hpc2/U48  ( .A(\hpc2/p_0_pipe_out[3][2] ), .B(\hpc2/z[3][3] ), .Z(
        \hpc2/n34 ) );
  NOR2_X1 \hpc2/U47  ( .A1(a[0]), .A2(\hpc2/n32 ), .ZN(\hpc2/p_0_in[0][1] ) );
  NOR2_X1 \hpc2/U46  ( .A1(a[0]), .A2(\hpc2/n31 ), .ZN(\hpc2/p_0_in[0][2] ) );
  NOR2_X1 \hpc2/U45  ( .A1(a[0]), .A2(\hpc2/n30 ), .ZN(\hpc2/p_0_in[0][3] ) );
  NOR2_X1 \hpc2/U44  ( .A1(a[1]), .A2(\hpc2/n32 ), .ZN(\hpc2/p_0_in[1][0] ) );
  NOR2_X1 \hpc2/U43  ( .A1(a[1]), .A2(\hpc2/n29 ), .ZN(\hpc2/p_0_in[1][2] ) );
  NOR2_X1 \hpc2/U42  ( .A1(a[1]), .A2(\hpc2/n28 ), .ZN(\hpc2/p_0_in[1][3] ) );
  NOR2_X1 \hpc2/U41  ( .A1(a[2]), .A2(\hpc2/n31 ), .ZN(\hpc2/p_0_in[2][0] ) );
  NOR2_X1 \hpc2/U40  ( .A1(a[2]), .A2(\hpc2/n29 ), .ZN(\hpc2/p_0_in[2][1] ) );
  NOR2_X1 \hpc2/U39  ( .A1(a[2]), .A2(\hpc2/n27 ), .ZN(\hpc2/p_0_in[2][3] ) );
  NOR2_X1 \hpc2/U38  ( .A1(a[3]), .A2(\hpc2/n30 ), .ZN(\hpc2/p_0_in[3][0] ) );
  NOR2_X1 \hpc2/U37  ( .A1(a[3]), .A2(\hpc2/n28 ), .ZN(\hpc2/p_0_in[3][1] ) );
  NOR2_X1 \hpc2/U36  ( .A1(a[3]), .A2(\hpc2/n27 ), .ZN(\hpc2/p_0_in[3][2] ) );
  AND2_X1 \hpc2/U35  ( .A1(\hpc2/a_reg [0]), .A2(\hpc2/s_out[0][1] ), .ZN(
        \hpc2/p_1_in[0][1] ) );
  AND2_X1 \hpc2/U34  ( .A1(\hpc2/a_reg [0]), .A2(\hpc2/s_out[0][2] ), .ZN(
        \hpc2/p_1_in[0][2] ) );
  AND2_X1 \hpc2/U33  ( .A1(\hpc2/a_reg [0]), .A2(\hpc2/s_out[0][3] ), .ZN(
        \hpc2/p_1_in[0][3] ) );
  AND2_X1 \hpc2/U32  ( .A1(\hpc2/a_reg [1]), .A2(\hpc2/s_out[1][0] ), .ZN(
        \hpc2/p_1_in[1][0] ) );
  AND2_X1 \hpc2/U31  ( .A1(\hpc2/a_reg [1]), .A2(\hpc2/s_out[1][2] ), .ZN(
        \hpc2/p_1_in[1][2] ) );
  AND2_X1 \hpc2/U30  ( .A1(\hpc2/a_reg [1]), .A2(\hpc2/s_out[1][3] ), .ZN(
        \hpc2/p_1_in[1][3] ) );
  AND2_X1 \hpc2/U29  ( .A1(\hpc2/a_reg [2]), .A2(\hpc2/s_out[2][0] ), .ZN(
        \hpc2/p_1_in[2][0] ) );
  AND2_X1 \hpc2/U28  ( .A1(\hpc2/a_reg [2]), .A2(\hpc2/s_out[2][1] ), .ZN(
        \hpc2/p_1_in[2][1] ) );
  AND2_X1 \hpc2/U27  ( .A1(\hpc2/a_reg [2]), .A2(\hpc2/s_out[2][3] ), .ZN(
        \hpc2/p_1_in[2][3] ) );
  AND2_X1 \hpc2/U26  ( .A1(\hpc2/a_reg [3]), .A2(\hpc2/s_out[3][0] ), .ZN(
        \hpc2/p_1_in[3][0] ) );
  AND2_X1 \hpc2/U25  ( .A1(\hpc2/a_reg [3]), .A2(\hpc2/s_out[3][1] ), .ZN(
        \hpc2/p_1_in[3][1] ) );
  AND2_X1 \hpc2/U24  ( .A1(\hpc2/a_reg [3]), .A2(\hpc2/s_out[3][2] ), .ZN(
        \hpc2/p_1_in[3][2] ) );
  XNOR2_X1 \hpc2/U23  ( .A(b[1]), .B(\hpc2/n32 ), .ZN(\hpc2/s_in[0][1] ) );
  XNOR2_X1 \hpc2/U22  ( .A(b[2]), .B(\hpc2/n31 ), .ZN(\hpc2/s_in[0][2] ) );
  XNOR2_X1 \hpc2/U21  ( .A(\hpc2/n30 ), .B(b[3]), .ZN(\hpc2/s_in[0][3] ) );
  XNOR2_X1 \hpc2/U20  ( .A(b[0]), .B(\hpc2/n32 ), .ZN(\hpc2/s_in[1][0] ) );
  INV_X1 \hpc2/U19  ( .A(r[3]), .ZN(\hpc2/n32 ) );
  XNOR2_X1 \hpc2/U18  ( .A(b[2]), .B(\hpc2/n29 ), .ZN(\hpc2/s_in[1][2] ) );
  XNOR2_X1 \hpc2/U17  ( .A(\hpc2/n28 ), .B(b[3]), .ZN(\hpc2/s_in[1][3] ) );
  XNOR2_X1 \hpc2/U16  ( .A(b[0]), .B(\hpc2/n31 ), .ZN(\hpc2/s_in[2][0] ) );
  INV_X1 \hpc2/U15  ( .A(r[4]), .ZN(\hpc2/n31 ) );
  XNOR2_X1 \hpc2/U14  ( .A(b[1]), .B(\hpc2/n29 ), .ZN(\hpc2/s_in[2][1] ) );
  INV_X1 \hpc2/U13  ( .A(r[6]), .ZN(\hpc2/n29 ) );
  XNOR2_X1 \hpc2/U12  ( .A(\hpc2/n27 ), .B(b[3]), .ZN(\hpc2/s_in[2][3] ) );
  XNOR2_X1 \hpc2/U11  ( .A(b[0]), .B(\hpc2/n30 ), .ZN(\hpc2/s_in[3][0] ) );
  INV_X1 \hpc2/U10  ( .A(r[5]), .ZN(\hpc2/n30 ) );
  XNOR2_X1 \hpc2/U9  ( .A(b[1]), .B(\hpc2/n28 ), .ZN(\hpc2/s_in[3][1] ) );
  INV_X1 \hpc2/U8  ( .A(r[7]), .ZN(\hpc2/n28 ) );
  XNOR2_X1 \hpc2/U7  ( .A(b[2]), .B(\hpc2/n27 ), .ZN(\hpc2/s_in[3][2] ) );
  INV_X1 \hpc2/U6  ( .A(r[8]), .ZN(\hpc2/n27 ) );
  AND2_X1 \hpc2/U5  ( .A1(b[0]), .A2(a[0]), .ZN(\hpc2/mul [0]) );
  AND2_X1 \hpc2/U4  ( .A1(b[1]), .A2(a[1]), .ZN(\hpc2/mul [1]) );
  AND2_X1 \hpc2/U3  ( .A1(b[2]), .A2(a[2]), .ZN(\hpc2/mul [2]) );
  AND2_X1 \hpc2/U2  ( .A1(b[3]), .A2(a[3]), .ZN(\hpc2/mul [3]) );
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
  DFF_X1 \s_reg_0/s_current_state_reg  ( .D(r[0]), .CK(clk), .Q(s_regPipe[0])
         );
  DFF_X1 \c_reg_0/s_current_state_reg  ( .D(c_regIn[0]), .CK(clk), .Q(c[0]) );
  DFF_X1 \s_reg_1/s_current_state_reg  ( .D(r[1]), .CK(clk), .Q(s_regPipe[1])
         );
  DFF_X1 \c_reg_1/s_current_state_reg  ( .D(c_regIn[1]), .CK(clk), .Q(c[1]) );
  DFF_X1 \s_reg_2/s_current_state_reg  ( .D(r[2]), .CK(clk), .Q(s_regPipe[2])
         );
  DFF_X1 \c_reg_2/s_current_state_reg  ( .D(c_regIn[2]), .CK(clk), .Q(c[2]) );
  DFF_X1 \s_reg_3/s_current_state_reg  ( .D(\s_sum[3] ), .CK(clk), .Q(
        s_regPipe[3]) );
  DFF_X1 \c_reg_3/s_current_state_reg  ( .D(c_regIn[3]), .CK(clk), .Q(c[3]) );
endmodule

