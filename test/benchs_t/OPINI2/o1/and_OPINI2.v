/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : L-2016.03-SP1
// Date      : Fri Nov 29 23:14:17 2024
/////////////////////////////////////////////////////////////


module and_OPINI2 ( a, b, r, clk, c );
(* SILVER="0_[1:0]" *)  input [1:0] a;
(* SILVER="1_[1:0]" *)  input [1:0] b;
(* SILVER="{refresh0},{refresh1}" *)  input [1:0] r;
(* SILVER="0_[1:0]" *)  output [1:0] c;
(* SILVER="clock" *)  input clk;
  wire   \hpc2/n6 , \hpc2/n5 , \hpc2/n4 , \hpc2/p_0_out[0][1] ,
         \hpc2/p_0_out[1][0] , \hpc2/p_1_out[0][1] , \hpc2/p_1_out[1][0] ,
         \hpc2/p_0_pipe_out[0][1] , \hpc2/p_0_pipe_out[1][0] ,
         \hpc2/p_1_in[0][1] , \hpc2/p_1_in[1][0] , \hpc2/s_out[0][1] ,
         \hpc2/s_out[1][0] , \hpc2/p_0_in[0][1] , \hpc2/p_0_in[1][0] ,
         \hpc2/s_in[0][1] , \hpc2/s_in[1][0] , \hpc2/z[1][1] , \hpc2/z[0][0] ;
  wire   [1:0] d;
  wire   [1:0] s_regPipe;
  wire   [1:0] c_regIn;
  wire   [1:0] \hpc2/a_reg ;
  wire   [1:0] \hpc2/mul_s1_out ;
  wire   [1:0] \hpc2/mul ;

  XOR2_X1 U6 ( .A(d[1]), .B(s_regPipe[1]), .Z(c_regIn[1]) );
  XOR2_X1 U7 ( .A(d[0]), .B(s_regPipe[0]), .Z(c_regIn[0]) );
  XNOR2_X1 \hpc2/U14  ( .A(\hpc2/n6 ), .B(\hpc2/p_1_out[0][1] ), .ZN(d[0]) );
  XNOR2_X1 \hpc2/U13  ( .A(\hpc2/z[0][0] ), .B(\hpc2/p_0_pipe_out[0][1] ), 
        .ZN(\hpc2/n6 ) );
  XNOR2_X1 \hpc2/U12  ( .A(\hpc2/n5 ), .B(\hpc2/p_1_out[1][0] ), .ZN(d[1]) );
  XNOR2_X1 \hpc2/U11  ( .A(\hpc2/z[1][1] ), .B(\hpc2/p_0_pipe_out[1][0] ), 
        .ZN(\hpc2/n5 ) );
  NOR2_X1 \hpc2/U10  ( .A1(a[0]), .A2(\hpc2/n4 ), .ZN(\hpc2/p_0_in[0][1] ) );
  NOR2_X1 \hpc2/U9  ( .A1(a[1]), .A2(\hpc2/n4 ), .ZN(\hpc2/p_0_in[1][0] ) );
  INV_X1 \hpc2/U8  ( .A(r[1]), .ZN(\hpc2/n4 ) );
  AND2_X1 \hpc2/U7  ( .A1(\hpc2/a_reg [0]), .A2(\hpc2/s_out[0][1] ), .ZN(
        \hpc2/p_1_in[0][1] ) );
  AND2_X1 \hpc2/U6  ( .A1(\hpc2/a_reg [1]), .A2(\hpc2/s_out[1][0] ), .ZN(
        \hpc2/p_1_in[1][0] ) );
  XOR2_X1 \hpc2/U5  ( .A(r[1]), .B(b[1]), .Z(\hpc2/s_in[0][1] ) );
  XOR2_X1 \hpc2/U4  ( .A(b[0]), .B(r[1]), .Z(\hpc2/s_in[1][0] ) );
  AND2_X1 \hpc2/U3  ( .A1(b[0]), .A2(a[0]), .ZN(\hpc2/mul [0]) );
  AND2_X1 \hpc2/U2  ( .A1(b[1]), .A2(a[1]), .ZN(\hpc2/mul [1]) );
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
  DFF_X1 \s_reg_0/s_current_state_reg  ( .D(r[0]), .CK(clk), .Q(s_regPipe[0])
         );
  DFF_X1 \c_reg_0/s_current_state_reg  ( .D(c_regIn[0]), .CK(clk), .Q(c[0]) );
  DFF_X1 \s_reg_1/s_current_state_reg  ( .D(r[0]), .CK(clk), .Q(s_regPipe[1])
         );
  DFF_X1 \c_reg_1/s_current_state_reg  ( .D(c_regIn[1]), .CK(clk), .Q(c[1]) );
endmodule

