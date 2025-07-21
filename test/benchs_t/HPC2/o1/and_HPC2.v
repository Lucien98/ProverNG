/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : L-2016.03-SP1
// Date      : Fri Nov 29 23:24:38 2024
/////////////////////////////////////////////////////////////


module and_HPC2 ( a, b, r, clk, c );
(* SILVER="0_[1:0]" *)  input [1:0] a;
(* SILVER="1_[1:0]" *)  input [1:0] b;
(* SILVER="refresh" *)  input [0:0] r;
(* SILVER="0_[1:0]" *)  output [1:0] c;
(* SILVER="clock" *)  input clk;
  wire   \z[1][1] , \z[0][0] , \s_in[1][0] , \s_in[0][1] , \p_0_in[1][0] ,
         \p_0_in[0][1] , \s_out[1][0] , \s_out[0][1] , \p_1_in[1][0] ,
         \p_1_in[0][1] , \p_0_pipe_out[1][0] , \p_0_pipe_out[0][1] ,
         \p_1_out[1][0] , \p_1_out[0][1] , \p_0_out[1][0] , \p_0_out[0][1] ,
         n10, n11, n12;
  wire   [1:0] mul;
  wire   [1:0] mul_s1_out;
  wire   [1:0] a_reg;

  AND2_X1 U28 ( .A1(b[0]), .A2(a[0]), .ZN(mul[0]) );
  AND2_X1 U29 ( .A1(b[1]), .A2(a[1]), .ZN(mul[1]) );
  XOR2_X1 U30 ( .A(b[0]), .B(r[0]), .Z(\s_in[1][0] ) );
  XOR2_X1 U31 ( .A(r[0]), .B(b[1]), .Z(\s_in[0][1] ) );
  AND2_X1 U32 ( .A1(a_reg[1]), .A2(\s_out[1][0] ), .ZN(\p_1_in[1][0] ) );
  AND2_X1 U33 ( .A1(a_reg[0]), .A2(\s_out[0][1] ), .ZN(\p_1_in[0][1] ) );
  INV_X1 U34 ( .A(r[0]), .ZN(n10) );
  NOR2_X1 U35 ( .A1(a[1]), .A2(n10), .ZN(\p_0_in[1][0] ) );
  NOR2_X1 U36 ( .A1(a[0]), .A2(n10), .ZN(\p_0_in[0][1] ) );
  XNOR2_X1 U37 ( .A(\z[1][1] ), .B(\p_0_pipe_out[1][0] ), .ZN(n11) );
  XNOR2_X1 U38 ( .A(n11), .B(\p_1_out[1][0] ), .ZN(c[1]) );
  XNOR2_X1 U39 ( .A(\z[0][0] ), .B(\p_0_pipe_out[0][1] ), .ZN(n12) );
  XNOR2_X1 U40 ( .A(n12), .B(\p_1_out[0][1] ), .ZN(c[0]) );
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
endmodule

