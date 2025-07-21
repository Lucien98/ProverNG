/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : L-2016.03-SP1
// Date      : Fri Nov 29 23:29:13 2024
/////////////////////////////////////////////////////////////


module and_HPC2 ( a, b, r, clk, c );
(* SILVER="0_[2:0]" *)  input [2:0] a;
(* SILVER="1_[2:0]" *)  input [2:0] b;
(* SILVER="{refresh0},{refresh1}" *)  input [2:0] r;
(* SILVER="0_[2:0]" *)  output [2:0] c;
(* SILVER="clock" *)  input clk;
  wire   \z[2][2] , \z[1][1] , \z[0][0] , \s_in[2][1] , \s_in[2][0] ,
         \s_in[1][2] , \s_in[1][0] , \s_in[0][2] , \s_in[0][1] ,
         \p_0_in[2][1] , \p_0_in[2][0] , \p_0_in[1][2] , \p_0_in[1][0] ,
         \p_0_in[0][2] , \p_0_in[0][1] , \s_out[2][1] , \s_out[2][0] ,
         \s_out[1][2] , \s_out[1][0] , \s_out[0][2] , \s_out[0][1] ,
         \p_1_in[2][1] , \p_1_in[2][0] , \p_1_in[1][2] , \p_1_in[1][0] ,
         \p_1_in[0][2] , \p_1_in[0][1] , \p_0_pipe_out[2][1] ,
         \p_0_pipe_out[2][0] , \p_0_pipe_out[1][2] , \p_0_pipe_out[1][0] ,
         \p_0_pipe_out[0][2] , \p_0_pipe_out[0][1] , \p_1_out[2][1] ,
         \p_1_out[2][0] , \p_1_out[1][2] , \p_1_out[1][0] , \p_1_out[0][2] ,
         \p_1_out[0][1] , \p_0_out[2][1] , \p_0_out[2][0] , \p_0_out[1][2] ,
         \p_0_out[1][0] , \p_0_out[0][2] , \p_0_out[0][1] , n37, n38, n39, n40,
         n41, n42, n43, n44, n45, n46, n47, n48;
  wire   [2:0] mul;
  wire   [2:0] mul_s1_out;
  wire   [2:0] a_reg;

  AND2_X1 U74 ( .A1(b[0]), .A2(a[0]), .ZN(mul[0]) );
  AND2_X1 U75 ( .A1(b[2]), .A2(a[2]), .ZN(mul[2]) );
  AND2_X1 U76 ( .A1(b[1]), .A2(a[1]), .ZN(mul[1]) );
  XOR2_X1 U77 ( .A(b[1]), .B(r[2]), .Z(\s_in[2][1] ) );
  XOR2_X1 U78 ( .A(b[0]), .B(r[1]), .Z(\s_in[2][0] ) );
  XOR2_X1 U79 ( .A(r[2]), .B(b[2]), .Z(\s_in[1][2] ) );
  XOR2_X1 U80 ( .A(b[0]), .B(r[0]), .Z(\s_in[1][0] ) );
  XOR2_X1 U81 ( .A(r[1]), .B(b[2]), .Z(\s_in[0][2] ) );
  XOR2_X1 U82 ( .A(b[1]), .B(r[0]), .Z(\s_in[0][1] ) );
  AND2_X1 U83 ( .A1(a_reg[2]), .A2(\s_out[2][1] ), .ZN(\p_1_in[2][1] ) );
  AND2_X1 U84 ( .A1(a_reg[2]), .A2(\s_out[2][0] ), .ZN(\p_1_in[2][0] ) );
  AND2_X1 U85 ( .A1(a_reg[1]), .A2(\s_out[1][2] ), .ZN(\p_1_in[1][2] ) );
  AND2_X1 U86 ( .A1(a_reg[1]), .A2(\s_out[1][0] ), .ZN(\p_1_in[1][0] ) );
  AND2_X1 U87 ( .A1(a_reg[0]), .A2(\s_out[0][2] ), .ZN(\p_1_in[0][2] ) );
  AND2_X1 U88 ( .A1(a_reg[0]), .A2(\s_out[0][1] ), .ZN(\p_1_in[0][1] ) );
  INV_X1 U89 ( .A(r[2]), .ZN(n37) );
  NOR2_X1 U90 ( .A1(a[2]), .A2(n37), .ZN(\p_0_in[2][1] ) );
  INV_X1 U91 ( .A(r[1]), .ZN(n38) );
  NOR2_X1 U92 ( .A1(a[2]), .A2(n38), .ZN(\p_0_in[2][0] ) );
  NOR2_X1 U93 ( .A1(a[1]), .A2(n37), .ZN(\p_0_in[1][2] ) );
  INV_X1 U94 ( .A(r[0]), .ZN(n39) );
  NOR2_X1 U95 ( .A1(a[1]), .A2(n39), .ZN(\p_0_in[1][0] ) );
  NOR2_X1 U96 ( .A1(a[0]), .A2(n38), .ZN(\p_0_in[0][2] ) );
  NOR2_X1 U97 ( .A1(a[0]), .A2(n39), .ZN(\p_0_in[0][1] ) );
  XOR2_X1 U98 ( .A(\p_1_out[2][0] ), .B(\p_1_out[2][1] ), .Z(n41) );
  XNOR2_X1 U99 ( .A(\z[2][2] ), .B(\p_0_pipe_out[2][1] ), .ZN(n40) );
  XNOR2_X1 U100 ( .A(n41), .B(n40), .ZN(n42) );
  XOR2_X1 U101 ( .A(\p_0_pipe_out[2][0] ), .B(n42), .Z(c[2]) );
  XOR2_X1 U102 ( .A(\p_1_out[1][0] ), .B(\p_1_out[1][2] ), .Z(n44) );
  XNOR2_X1 U103 ( .A(\z[1][1] ), .B(\p_0_pipe_out[1][2] ), .ZN(n43) );
  XNOR2_X1 U104 ( .A(n44), .B(n43), .ZN(n45) );
  XOR2_X1 U105 ( .A(\p_0_pipe_out[1][0] ), .B(n45), .Z(c[1]) );
  XOR2_X1 U106 ( .A(\p_1_out[0][1] ), .B(\p_1_out[0][2] ), .Z(n47) );
  XNOR2_X1 U107 ( .A(\z[0][0] ), .B(\p_0_pipe_out[0][2] ), .ZN(n46) );
  XNOR2_X1 U108 ( .A(n47), .B(n46), .ZN(n48) );
  XOR2_X1 U109 ( .A(\p_0_pipe_out[0][1] ), .B(n48), .Z(c[0]) );
  DFF_X1 \mul_pipe_s1_0/s_current_state_reg  ( .D(mul[0]), .CK(clk), .Q(
        mul_s1_out[0]) );
  DFF_X1 \mul_pipe_s2_0/s_current_state_reg  ( .D(mul_s1_out[0]), .CK(clk), 
        .Q(\z[0][0] ) );
  DFF_X1 \a_i_0/s_current_state_reg  ( .D(a[0]), .CK(clk), .Q(a_reg[0]) );
  DFF_X1 \s_reg_0_1/s_current_state_reg  ( .D(\s_in[0][1] ), .CK(clk), .Q(
        \s_out[0][1] ) );
  DFF_X1 \p_0_reg_0_1/s_current_state_reg  ( .D(\p_0_in[0][1] ), .CK(clk), .Q(
        \p_0_out[0][1] ) );
  DFF_X1 \p_1_reg_0_1/s_current_state_reg  ( .D(\p_1_in[0][1] ), .CK(clk), .Q(
        \p_1_out[0][1] ) );
  DFF_X1 \p_0_pipe_0_1/s_current_state_reg  ( .D(\p_0_out[0][1] ), .CK(clk), 
        .Q(\p_0_pipe_out[0][1] ) );
  DFF_X1 \s_reg_0_2/s_current_state_reg  ( .D(\s_in[0][2] ), .CK(clk), .Q(
        \s_out[0][2] ) );
  DFF_X1 \p_0_reg_0_2/s_current_state_reg  ( .D(\p_0_in[0][2] ), .CK(clk), .Q(
        \p_0_out[0][2] ) );
  DFF_X1 \p_1_reg_0_2/s_current_state_reg  ( .D(\p_1_in[0][2] ), .CK(clk), .Q(
        \p_1_out[0][2] ) );
  DFF_X1 \p_0_pipe_0_2/s_current_state_reg  ( .D(\p_0_out[0][2] ), .CK(clk), 
        .Q(\p_0_pipe_out[0][2] ) );
  DFF_X1 \mul_pipe_s1_1/s_current_state_reg  ( .D(mul[1]), .CK(clk), .Q(
        mul_s1_out[1]) );
  DFF_X1 \mul_pipe_s2_1/s_current_state_reg  ( .D(mul_s1_out[1]), .CK(clk), 
        .Q(\z[1][1] ) );
  DFF_X1 \a_i_1/s_current_state_reg  ( .D(a[1]), .CK(clk), .Q(a_reg[1]) );
  DFF_X1 \s_reg_1_0/s_current_state_reg  ( .D(\s_in[1][0] ), .CK(clk), .Q(
        \s_out[1][0] ) );
  DFF_X1 \p_0_reg_1_0/s_current_state_reg  ( .D(\p_0_in[1][0] ), .CK(clk), .Q(
        \p_0_out[1][0] ) );
  DFF_X1 \p_1_reg_1_0/s_current_state_reg  ( .D(\p_1_in[1][0] ), .CK(clk), .Q(
        \p_1_out[1][0] ) );
  DFF_X1 \p_0_pipe_1_0/s_current_state_reg  ( .D(\p_0_out[1][0] ), .CK(clk), 
        .Q(\p_0_pipe_out[1][0] ) );
  DFF_X1 \s_reg_1_2/s_current_state_reg  ( .D(\s_in[1][2] ), .CK(clk), .Q(
        \s_out[1][2] ) );
  DFF_X1 \p_0_reg_1_2/s_current_state_reg  ( .D(\p_0_in[1][2] ), .CK(clk), .Q(
        \p_0_out[1][2] ) );
  DFF_X1 \p_1_reg_1_2/s_current_state_reg  ( .D(\p_1_in[1][2] ), .CK(clk), .Q(
        \p_1_out[1][2] ) );
  DFF_X1 \p_0_pipe_1_2/s_current_state_reg  ( .D(\p_0_out[1][2] ), .CK(clk), 
        .Q(\p_0_pipe_out[1][2] ) );
  DFF_X1 \mul_pipe_s1_2/s_current_state_reg  ( .D(mul[2]), .CK(clk), .Q(
        mul_s1_out[2]) );
  DFF_X1 \mul_pipe_s2_2/s_current_state_reg  ( .D(mul_s1_out[2]), .CK(clk), 
        .Q(\z[2][2] ) );
  DFF_X1 \a_i_2/s_current_state_reg  ( .D(a[2]), .CK(clk), .Q(a_reg[2]) );
  DFF_X1 \s_reg_2_0/s_current_state_reg  ( .D(\s_in[2][0] ), .CK(clk), .Q(
        \s_out[2][0] ) );
  DFF_X1 \p_0_reg_2_0/s_current_state_reg  ( .D(\p_0_in[2][0] ), .CK(clk), .Q(
        \p_0_out[2][0] ) );
  DFF_X1 \p_1_reg_2_0/s_current_state_reg  ( .D(\p_1_in[2][0] ), .CK(clk), .Q(
        \p_1_out[2][0] ) );
  DFF_X1 \p_0_pipe_2_0/s_current_state_reg  ( .D(\p_0_out[2][0] ), .CK(clk), 
        .Q(\p_0_pipe_out[2][0] ) );
  DFF_X1 \s_reg_2_1/s_current_state_reg  ( .D(\s_in[2][1] ), .CK(clk), .Q(
        \s_out[2][1] ) );
  DFF_X1 \p_0_reg_2_1/s_current_state_reg  ( .D(\p_0_in[2][1] ), .CK(clk), .Q(
        \p_0_out[2][1] ) );
  DFF_X1 \p_1_reg_2_1/s_current_state_reg  ( .D(\p_1_in[2][1] ), .CK(clk), .Q(
        \p_1_out[2][1] ) );
  DFF_X1 \p_0_pipe_2_1/s_current_state_reg  ( .D(\p_0_out[2][1] ), .CK(clk), 
        .Q(\p_0_pipe_out[2][1] ) );
endmodule

