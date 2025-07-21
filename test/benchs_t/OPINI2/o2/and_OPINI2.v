/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : L-2016.03-SP1
// Date      : Fri Nov 29 20:53:36 2024
/////////////////////////////////////////////////////////////


module and_OPINI2 ( a, b, r, clk, c );
(* SILVER="0_[2:0]" *)  input [2:0] a;
(* SILVER="1_[2:0]" *)  input [2:0] b;
(* SILVER="refresh" *)  input [4:0] r;
(* SILVER="0_[2:0]" *)  output [2:0] c;
(* SILVER="clock" *)  input clk;
  wire   \s_sum[2] , \hpc2/n24 , \hpc2/n23 , \hpc2/n22 , \hpc2/n21 ,
         \hpc2/n20 , \hpc2/n19 , \hpc2/n18 , \hpc2/n17 , \hpc2/n16 ,
         \hpc2/n15 , \hpc2/n14 , \hpc2/n13 , \hpc2/p_0_out[0][1] ,
         \hpc2/p_0_out[0][2] , \hpc2/p_0_out[1][0] , \hpc2/p_0_out[1][2] ,
         \hpc2/p_0_out[2][0] , \hpc2/p_0_out[2][1] , \hpc2/p_1_out[0][1] ,
         \hpc2/p_1_out[0][2] , \hpc2/p_1_out[1][0] , \hpc2/p_1_out[1][2] ,
         \hpc2/p_1_out[2][0] , \hpc2/p_1_out[2][1] , \hpc2/p_0_pipe_out[0][1] ,
         \hpc2/p_0_pipe_out[0][2] , \hpc2/p_0_pipe_out[1][0] ,
         \hpc2/p_0_pipe_out[1][2] , \hpc2/p_0_pipe_out[2][0] ,
         \hpc2/p_0_pipe_out[2][1] , \hpc2/p_1_in[0][1] , \hpc2/p_1_in[0][2] ,
         \hpc2/p_1_in[1][0] , \hpc2/p_1_in[1][2] , \hpc2/p_1_in[2][0] ,
         \hpc2/p_1_in[2][1] , \hpc2/s_out[0][1] , \hpc2/s_out[0][2] ,
         \hpc2/s_out[1][0] , \hpc2/s_out[1][2] , \hpc2/s_out[2][0] ,
         \hpc2/s_out[2][1] , \hpc2/p_0_in[0][1] , \hpc2/p_0_in[0][2] ,
         \hpc2/p_0_in[1][0] , \hpc2/p_0_in[1][2] , \hpc2/p_0_in[2][0] ,
         \hpc2/p_0_in[2][1] , \hpc2/s_in[0][1] , \hpc2/s_in[0][2] ,
         \hpc2/s_in[1][0] , \hpc2/s_in[1][2] , \hpc2/s_in[2][0] ,
         \hpc2/s_in[2][1] , \hpc2/z[2][2] , \hpc2/z[1][1] , \hpc2/z[0][0] ;
  wire   [2:0] d;
  wire   [2:0] s_regPipe;
  wire   [2:0] c_regIn;
  wire   [2:0] \hpc2/a_reg ;
  wire   [2:0] \hpc2/mul_s1_out ;
  wire   [2:0] \hpc2/mul ;

  XOR2_X1 U10 ( .A(r[0]), .B(r[1]), .Z(\s_sum[2] ) );
  XOR2_X1 U11 ( .A(d[2]), .B(s_regPipe[2]), .Z(c_regIn[2]) );
  XOR2_X1 U12 ( .A(d[1]), .B(s_regPipe[1]), .Z(c_regIn[1]) );
  XOR2_X1 U13 ( .A(d[0]), .B(s_regPipe[0]), .Z(c_regIn[0]) );
  XOR2_X1 \hpc2/U37  ( .A(\hpc2/p_0_pipe_out[0][1] ), .B(\hpc2/n24 ), .Z(d[0])
         );
  XNOR2_X1 \hpc2/U36  ( .A(\hpc2/n23 ), .B(\hpc2/n22 ), .ZN(\hpc2/n24 ) );
  XNOR2_X1 \hpc2/U35  ( .A(\hpc2/z[0][0] ), .B(\hpc2/p_0_pipe_out[0][2] ), 
        .ZN(\hpc2/n22 ) );
  XOR2_X1 \hpc2/U34  ( .A(\hpc2/p_1_out[0][1] ), .B(\hpc2/p_1_out[0][2] ), .Z(
        \hpc2/n23 ) );
  XOR2_X1 \hpc2/U33  ( .A(\hpc2/p_0_pipe_out[1][0] ), .B(\hpc2/n21 ), .Z(d[1])
         );
  XNOR2_X1 \hpc2/U32  ( .A(\hpc2/n20 ), .B(\hpc2/n19 ), .ZN(\hpc2/n21 ) );
  XNOR2_X1 \hpc2/U31  ( .A(\hpc2/z[1][1] ), .B(\hpc2/p_0_pipe_out[1][2] ), 
        .ZN(\hpc2/n19 ) );
  XOR2_X1 \hpc2/U30  ( .A(\hpc2/p_1_out[1][0] ), .B(\hpc2/p_1_out[1][2] ), .Z(
        \hpc2/n20 ) );
  XOR2_X1 \hpc2/U29  ( .A(\hpc2/p_0_pipe_out[2][0] ), .B(\hpc2/n18 ), .Z(d[2])
         );
  XNOR2_X1 \hpc2/U28  ( .A(\hpc2/n17 ), .B(\hpc2/n16 ), .ZN(\hpc2/n18 ) );
  XNOR2_X1 \hpc2/U27  ( .A(\hpc2/z[2][2] ), .B(\hpc2/p_0_pipe_out[2][1] ), 
        .ZN(\hpc2/n16 ) );
  XOR2_X1 \hpc2/U26  ( .A(\hpc2/p_1_out[2][0] ), .B(\hpc2/p_1_out[2][1] ), .Z(
        \hpc2/n17 ) );
  NOR2_X1 \hpc2/U25  ( .A1(a[0]), .A2(\hpc2/n15 ), .ZN(\hpc2/p_0_in[0][1] ) );
  NOR2_X1 \hpc2/U24  ( .A1(a[0]), .A2(\hpc2/n14 ), .ZN(\hpc2/p_0_in[0][2] ) );
  NOR2_X1 \hpc2/U23  ( .A1(a[1]), .A2(\hpc2/n15 ), .ZN(\hpc2/p_0_in[1][0] ) );
  INV_X1 \hpc2/U22  ( .A(r[2]), .ZN(\hpc2/n15 ) );
  NOR2_X1 \hpc2/U21  ( .A1(a[1]), .A2(\hpc2/n13 ), .ZN(\hpc2/p_0_in[1][2] ) );
  NOR2_X1 \hpc2/U20  ( .A1(a[2]), .A2(\hpc2/n14 ), .ZN(\hpc2/p_0_in[2][0] ) );
  INV_X1 \hpc2/U19  ( .A(r[3]), .ZN(\hpc2/n14 ) );
  NOR2_X1 \hpc2/U18  ( .A1(a[2]), .A2(\hpc2/n13 ), .ZN(\hpc2/p_0_in[2][1] ) );
  INV_X1 \hpc2/U17  ( .A(r[4]), .ZN(\hpc2/n13 ) );
  AND2_X1 \hpc2/U16  ( .A1(\hpc2/a_reg [0]), .A2(\hpc2/s_out[0][1] ), .ZN(
        \hpc2/p_1_in[0][1] ) );
  AND2_X1 \hpc2/U15  ( .A1(\hpc2/a_reg [0]), .A2(\hpc2/s_out[0][2] ), .ZN(
        \hpc2/p_1_in[0][2] ) );
  AND2_X1 \hpc2/U14  ( .A1(\hpc2/a_reg [1]), .A2(\hpc2/s_out[1][0] ), .ZN(
        \hpc2/p_1_in[1][0] ) );
  AND2_X1 \hpc2/U13  ( .A1(\hpc2/a_reg [1]), .A2(\hpc2/s_out[1][2] ), .ZN(
        \hpc2/p_1_in[1][2] ) );
  AND2_X1 \hpc2/U12  ( .A1(\hpc2/a_reg [2]), .A2(\hpc2/s_out[2][0] ), .ZN(
        \hpc2/p_1_in[2][0] ) );
  AND2_X1 \hpc2/U11  ( .A1(\hpc2/a_reg [2]), .A2(\hpc2/s_out[2][1] ), .ZN(
        \hpc2/p_1_in[2][1] ) );
  XOR2_X1 \hpc2/U10  ( .A(b[1]), .B(r[2]), .Z(\hpc2/s_in[0][1] ) );
  XOR2_X1 \hpc2/U9  ( .A(r[3]), .B(b[2]), .Z(\hpc2/s_in[0][2] ) );
  XOR2_X1 \hpc2/U8  ( .A(b[0]), .B(r[2]), .Z(\hpc2/s_in[1][0] ) );
  XOR2_X1 \hpc2/U7  ( .A(r[4]), .B(b[2]), .Z(\hpc2/s_in[1][2] ) );
  XOR2_X1 \hpc2/U6  ( .A(b[0]), .B(r[3]), .Z(\hpc2/s_in[2][0] ) );
  XOR2_X1 \hpc2/U5  ( .A(b[1]), .B(r[4]), .Z(\hpc2/s_in[2][1] ) );
  AND2_X1 \hpc2/U4  ( .A1(b[0]), .A2(a[0]), .ZN(\hpc2/mul [0]) );
  AND2_X1 \hpc2/U3  ( .A1(b[1]), .A2(a[1]), .ZN(\hpc2/mul [1]) );
  AND2_X1 \hpc2/U2  ( .A1(b[2]), .A2(a[2]), .ZN(\hpc2/mul [2]) );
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
  DFF_X1 \s_reg_0/s_current_state_reg  ( .D(r[0]), .CK(clk), .Q(s_regPipe[0])
         );
  DFF_X1 \c_reg_0/s_current_state_reg  ( .D(c_regIn[0]), .CK(clk), .Q(c[0]) );
  DFF_X1 \s_reg_1/s_current_state_reg  ( .D(r[1]), .CK(clk), .Q(s_regPipe[1])
         );
  DFF_X1 \c_reg_1/s_current_state_reg  ( .D(c_regIn[1]), .CK(clk), .Q(c[1]) );
  DFF_X1 \s_reg_2/s_current_state_reg  ( .D(\s_sum[2] ), .CK(clk), .Q(
        s_regPipe[2]) );
  DFF_X1 \c_reg_2/s_current_state_reg  ( .D(c_regIn[2]), .CK(clk), .Q(c[2]) );
endmodule

