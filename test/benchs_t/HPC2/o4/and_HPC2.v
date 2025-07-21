/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : L-2016.03-SP1
// Date      : Fri Nov 29 23:31:41 2024
/////////////////////////////////////////////////////////////


module and_HPC2 ( a, b, r, clk, c );
(* SILVER="0_[4:0]" *)  input [4:0] a;
(* SILVER="1_[4:0]" *)  input [4:0] b;
(* SILVER="refresh" *)  input [9:0] r;
(* SILVER="0_[4:0]" *)  output [4:0] c;
(* SILVER="clock" *)  input clk;
  wire   \z[4][4] , \z[3][3] , \z[2][2] , \z[1][1] , \z[0][0] , \s_in[4][3] ,
         \s_in[4][2] , \s_in[4][1] , \s_in[4][0] , \s_in[3][4] , \s_in[3][2] ,
         \s_in[3][1] , \s_in[3][0] , \s_in[2][4] , \s_in[2][3] , \s_in[2][1] ,
         \s_in[2][0] , \s_in[1][4] , \s_in[1][3] , \s_in[1][2] , \s_in[1][0] ,
         \s_in[0][4] , \s_in[0][3] , \s_in[0][2] , \s_in[0][1] ,
         \p_0_in[4][3] , \p_0_in[4][2] , \p_0_in[4][1] , \p_0_in[4][0] ,
         \p_0_in[3][4] , \p_0_in[3][2] , \p_0_in[3][1] , \p_0_in[3][0] ,
         \p_0_in[2][4] , \p_0_in[2][3] , \p_0_in[2][1] , \p_0_in[2][0] ,
         \p_0_in[1][4] , \p_0_in[1][3] , \p_0_in[1][2] , \p_0_in[1][0] ,
         \p_0_in[0][4] , \p_0_in[0][3] , \p_0_in[0][2] , \p_0_in[0][1] ,
         \s_out[4][3] , \s_out[4][2] , \s_out[4][1] , \s_out[4][0] ,
         \s_out[3][4] , \s_out[3][2] , \s_out[3][1] , \s_out[3][0] ,
         \s_out[2][4] , \s_out[2][3] , \s_out[2][1] , \s_out[2][0] ,
         \s_out[1][4] , \s_out[1][3] , \s_out[1][2] , \s_out[1][0] ,
         \s_out[0][4] , \s_out[0][3] , \s_out[0][2] , \s_out[0][1] ,
         \p_1_in[4][3] , \p_1_in[4][2] , \p_1_in[4][1] , \p_1_in[4][0] ,
         \p_1_in[3][4] , \p_1_in[3][2] , \p_1_in[3][1] , \p_1_in[3][0] ,
         \p_1_in[2][4] , \p_1_in[2][3] , \p_1_in[2][1] , \p_1_in[2][0] ,
         \p_1_in[1][4] , \p_1_in[1][3] , \p_1_in[1][2] , \p_1_in[1][0] ,
         \p_1_in[0][4] , \p_1_in[0][3] , \p_1_in[0][2] , \p_1_in[0][1] ,
         \p_0_pipe_out[4][3] , \p_0_pipe_out[4][2] , \p_0_pipe_out[4][1] ,
         \p_0_pipe_out[4][0] , \p_0_pipe_out[3][4] , \p_0_pipe_out[3][2] ,
         \p_0_pipe_out[3][1] , \p_0_pipe_out[3][0] , \p_0_pipe_out[2][4] ,
         \p_0_pipe_out[2][3] , \p_0_pipe_out[2][1] , \p_0_pipe_out[2][0] ,
         \p_0_pipe_out[1][4] , \p_0_pipe_out[1][3] , \p_0_pipe_out[1][2] ,
         \p_0_pipe_out[1][0] , \p_0_pipe_out[0][4] , \p_0_pipe_out[0][3] ,
         \p_0_pipe_out[0][2] , \p_0_pipe_out[0][1] , \p_1_out[4][3] ,
         \p_1_out[4][2] , \p_1_out[4][1] , \p_1_out[4][0] , \p_1_out[3][4] ,
         \p_1_out[3][2] , \p_1_out[3][1] , \p_1_out[3][0] , \p_1_out[2][4] ,
         \p_1_out[2][3] , \p_1_out[2][1] , \p_1_out[2][0] , \p_1_out[1][4] ,
         \p_1_out[1][3] , \p_1_out[1][2] , \p_1_out[1][0] , \p_1_out[0][4] ,
         \p_1_out[0][3] , \p_1_out[0][2] , \p_1_out[0][1] , \p_0_out[4][3] ,
         \p_0_out[4][2] , \p_0_out[4][1] , \p_0_out[4][0] , \p_0_out[3][4] ,
         \p_0_out[3][2] , \p_0_out[3][1] , \p_0_out[3][0] , \p_0_out[2][4] ,
         \p_0_out[2][3] , \p_0_out[2][1] , \p_0_out[2][0] , \p_0_out[1][4] ,
         \p_0_out[1][3] , \p_0_out[1][2] , \p_0_out[1][0] , \p_0_out[0][4] ,
         \p_0_out[0][3] , \p_0_out[0][2] , \p_0_out[0][1] , n136, n137, n138,
         n139, n140, n141, n142, n143, n144, n145, n146, n147, n148, n149,
         n150, n151, n152, n153, n154, n155, n156, n157, n158, n159, n160,
         n161, n162, n163, n164, n165, n166, n167, n168, n169, n170, n171,
         n172, n173, n174, n175, n176, n177, n178, n179, n180;
  wire   [4:0] mul;
  wire   [4:0] mul_s1_out;
  wire   [4:0] a_reg;

  AND2_X1 U232 ( .A1(b[0]), .A2(a[0]), .ZN(mul[0]) );
  AND2_X1 U233 ( .A1(b[4]), .A2(a[4]), .ZN(mul[4]) );
  AND2_X1 U234 ( .A1(b[3]), .A2(a[3]), .ZN(mul[3]) );
  AND2_X1 U235 ( .A1(b[2]), .A2(a[2]), .ZN(mul[2]) );
  AND2_X1 U236 ( .A1(b[1]), .A2(a[1]), .ZN(mul[1]) );
  INV_X1 U237 ( .A(r[9]), .ZN(n136) );
  XNOR2_X1 U238 ( .A(b[3]), .B(n136), .ZN(\s_in[4][3] ) );
  INV_X1 U239 ( .A(r[8]), .ZN(n137) );
  XNOR2_X1 U240 ( .A(b[2]), .B(n137), .ZN(\s_in[4][2] ) );
  INV_X1 U241 ( .A(r[6]), .ZN(n139) );
  XNOR2_X1 U242 ( .A(b[1]), .B(n139), .ZN(\s_in[4][1] ) );
  INV_X1 U243 ( .A(r[3]), .ZN(n142) );
  XNOR2_X1 U244 ( .A(b[0]), .B(n142), .ZN(\s_in[4][0] ) );
  XNOR2_X1 U245 ( .A(n136), .B(b[4]), .ZN(\s_in[3][4] ) );
  INV_X1 U246 ( .A(r[7]), .ZN(n138) );
  XNOR2_X1 U247 ( .A(b[2]), .B(n138), .ZN(\s_in[3][2] ) );
  INV_X1 U248 ( .A(r[5]), .ZN(n140) );
  XNOR2_X1 U249 ( .A(b[1]), .B(n140), .ZN(\s_in[3][1] ) );
  INV_X1 U250 ( .A(r[2]), .ZN(n143) );
  XNOR2_X1 U251 ( .A(b[0]), .B(n143), .ZN(\s_in[3][0] ) );
  XNOR2_X1 U252 ( .A(n137), .B(b[4]), .ZN(\s_in[2][4] ) );
  XNOR2_X1 U253 ( .A(b[3]), .B(n138), .ZN(\s_in[2][3] ) );
  INV_X1 U254 ( .A(r[4]), .ZN(n141) );
  XNOR2_X1 U255 ( .A(b[1]), .B(n141), .ZN(\s_in[2][1] ) );
  INV_X1 U256 ( .A(r[1]), .ZN(n144) );
  XNOR2_X1 U257 ( .A(b[0]), .B(n144), .ZN(\s_in[2][0] ) );
  XNOR2_X1 U258 ( .A(n139), .B(b[4]), .ZN(\s_in[1][4] ) );
  XNOR2_X1 U259 ( .A(b[3]), .B(n140), .ZN(\s_in[1][3] ) );
  XNOR2_X1 U260 ( .A(b[2]), .B(n141), .ZN(\s_in[1][2] ) );
  INV_X1 U261 ( .A(r[0]), .ZN(n145) );
  XNOR2_X1 U262 ( .A(b[0]), .B(n145), .ZN(\s_in[1][0] ) );
  XNOR2_X1 U263 ( .A(n142), .B(b[4]), .ZN(\s_in[0][4] ) );
  XNOR2_X1 U264 ( .A(b[3]), .B(n143), .ZN(\s_in[0][3] ) );
  XNOR2_X1 U265 ( .A(b[2]), .B(n144), .ZN(\s_in[0][2] ) );
  XNOR2_X1 U266 ( .A(b[1]), .B(n145), .ZN(\s_in[0][1] ) );
  AND2_X1 U267 ( .A1(a_reg[4]), .A2(\s_out[4][3] ), .ZN(\p_1_in[4][3] ) );
  AND2_X1 U268 ( .A1(a_reg[4]), .A2(\s_out[4][2] ), .ZN(\p_1_in[4][2] ) );
  AND2_X1 U269 ( .A1(a_reg[4]), .A2(\s_out[4][1] ), .ZN(\p_1_in[4][1] ) );
  AND2_X1 U270 ( .A1(a_reg[4]), .A2(\s_out[4][0] ), .ZN(\p_1_in[4][0] ) );
  AND2_X1 U271 ( .A1(a_reg[3]), .A2(\s_out[3][4] ), .ZN(\p_1_in[3][4] ) );
  AND2_X1 U272 ( .A1(a_reg[3]), .A2(\s_out[3][2] ), .ZN(\p_1_in[3][2] ) );
  AND2_X1 U273 ( .A1(a_reg[3]), .A2(\s_out[3][1] ), .ZN(\p_1_in[3][1] ) );
  AND2_X1 U274 ( .A1(a_reg[3]), .A2(\s_out[3][0] ), .ZN(\p_1_in[3][0] ) );
  AND2_X1 U275 ( .A1(a_reg[2]), .A2(\s_out[2][4] ), .ZN(\p_1_in[2][4] ) );
  AND2_X1 U276 ( .A1(a_reg[2]), .A2(\s_out[2][3] ), .ZN(\p_1_in[2][3] ) );
  AND2_X1 U277 ( .A1(a_reg[2]), .A2(\s_out[2][1] ), .ZN(\p_1_in[2][1] ) );
  AND2_X1 U278 ( .A1(a_reg[2]), .A2(\s_out[2][0] ), .ZN(\p_1_in[2][0] ) );
  AND2_X1 U279 ( .A1(a_reg[1]), .A2(\s_out[1][4] ), .ZN(\p_1_in[1][4] ) );
  AND2_X1 U280 ( .A1(a_reg[1]), .A2(\s_out[1][3] ), .ZN(\p_1_in[1][3] ) );
  AND2_X1 U281 ( .A1(a_reg[1]), .A2(\s_out[1][2] ), .ZN(\p_1_in[1][2] ) );
  AND2_X1 U282 ( .A1(a_reg[1]), .A2(\s_out[1][0] ), .ZN(\p_1_in[1][0] ) );
  AND2_X1 U283 ( .A1(a_reg[0]), .A2(\s_out[0][4] ), .ZN(\p_1_in[0][4] ) );
  AND2_X1 U284 ( .A1(a_reg[0]), .A2(\s_out[0][3] ), .ZN(\p_1_in[0][3] ) );
  AND2_X1 U285 ( .A1(a_reg[0]), .A2(\s_out[0][2] ), .ZN(\p_1_in[0][2] ) );
  AND2_X1 U286 ( .A1(a_reg[0]), .A2(\s_out[0][1] ), .ZN(\p_1_in[0][1] ) );
  NOR2_X1 U287 ( .A1(a[4]), .A2(n136), .ZN(\p_0_in[4][3] ) );
  NOR2_X1 U288 ( .A1(a[4]), .A2(n137), .ZN(\p_0_in[4][2] ) );
  NOR2_X1 U289 ( .A1(a[4]), .A2(n139), .ZN(\p_0_in[4][1] ) );
  NOR2_X1 U290 ( .A1(a[4]), .A2(n142), .ZN(\p_0_in[4][0] ) );
  NOR2_X1 U291 ( .A1(a[3]), .A2(n136), .ZN(\p_0_in[3][4] ) );
  NOR2_X1 U292 ( .A1(a[3]), .A2(n138), .ZN(\p_0_in[3][2] ) );
  NOR2_X1 U293 ( .A1(a[3]), .A2(n140), .ZN(\p_0_in[3][1] ) );
  NOR2_X1 U294 ( .A1(a[3]), .A2(n143), .ZN(\p_0_in[3][0] ) );
  NOR2_X1 U295 ( .A1(a[2]), .A2(n137), .ZN(\p_0_in[2][4] ) );
  NOR2_X1 U296 ( .A1(a[2]), .A2(n138), .ZN(\p_0_in[2][3] ) );
  NOR2_X1 U297 ( .A1(a[2]), .A2(n141), .ZN(\p_0_in[2][1] ) );
  NOR2_X1 U298 ( .A1(a[2]), .A2(n144), .ZN(\p_0_in[2][0] ) );
  NOR2_X1 U299 ( .A1(a[1]), .A2(n139), .ZN(\p_0_in[1][4] ) );
  NOR2_X1 U300 ( .A1(a[1]), .A2(n140), .ZN(\p_0_in[1][3] ) );
  NOR2_X1 U301 ( .A1(a[1]), .A2(n141), .ZN(\p_0_in[1][2] ) );
  NOR2_X1 U302 ( .A1(a[1]), .A2(n145), .ZN(\p_0_in[1][0] ) );
  NOR2_X1 U303 ( .A1(a[0]), .A2(n142), .ZN(\p_0_in[0][4] ) );
  NOR2_X1 U304 ( .A1(a[0]), .A2(n143), .ZN(\p_0_in[0][3] ) );
  NOR2_X1 U305 ( .A1(a[0]), .A2(n144), .ZN(\p_0_in[0][2] ) );
  NOR2_X1 U306 ( .A1(a[0]), .A2(n145), .ZN(\p_0_in[0][1] ) );
  XNOR2_X1 U307 ( .A(\p_1_out[4][3] ), .B(\p_1_out[4][1] ), .ZN(n152) );
  XOR2_X1 U308 ( .A(\p_0_pipe_out[4][2] ), .B(\p_1_out[4][0] ), .Z(n147) );
  XNOR2_X1 U309 ( .A(\p_1_out[4][2] ), .B(\p_0_pipe_out[4][0] ), .ZN(n146) );
  XNOR2_X1 U310 ( .A(n147), .B(n146), .ZN(n148) );
  XOR2_X1 U311 ( .A(n148), .B(\z[4][4] ), .Z(n150) );
  XNOR2_X1 U312 ( .A(\p_0_pipe_out[4][1] ), .B(\p_0_pipe_out[4][3] ), .ZN(n149) );
  XNOR2_X1 U313 ( .A(n150), .B(n149), .ZN(n151) );
  XNOR2_X1 U314 ( .A(n152), .B(n151), .ZN(c[4]) );
  XNOR2_X1 U315 ( .A(\p_1_out[3][2] ), .B(\z[3][3] ), .ZN(n159) );
  XOR2_X1 U316 ( .A(\p_1_out[3][0] ), .B(\p_1_out[3][4] ), .Z(n154) );
  XNOR2_X1 U317 ( .A(\p_0_pipe_out[3][1] ), .B(\p_1_out[3][1] ), .ZN(n153) );
  XNOR2_X1 U318 ( .A(n154), .B(n153), .ZN(n155) );
  XOR2_X1 U319 ( .A(n155), .B(\p_0_pipe_out[3][4] ), .Z(n157) );
  XNOR2_X1 U320 ( .A(\p_0_pipe_out[3][0] ), .B(\p_0_pipe_out[3][2] ), .ZN(n156) );
  XNOR2_X1 U321 ( .A(n157), .B(n156), .ZN(n158) );
  XNOR2_X1 U322 ( .A(n159), .B(n158), .ZN(c[3]) );
  XNOR2_X1 U323 ( .A(\p_1_out[2][3] ), .B(\z[2][2] ), .ZN(n166) );
  XOR2_X1 U324 ( .A(\p_1_out[2][0] ), .B(\p_1_out[2][4] ), .Z(n161) );
  XNOR2_X1 U325 ( .A(\p_0_pipe_out[2][1] ), .B(\p_1_out[2][1] ), .ZN(n160) );
  XNOR2_X1 U326 ( .A(n161), .B(n160), .ZN(n162) );
  XOR2_X1 U327 ( .A(n162), .B(\p_0_pipe_out[2][4] ), .Z(n164) );
  XNOR2_X1 U328 ( .A(\p_0_pipe_out[2][0] ), .B(\p_0_pipe_out[2][3] ), .ZN(n163) );
  XNOR2_X1 U329 ( .A(n164), .B(n163), .ZN(n165) );
  XNOR2_X1 U330 ( .A(n166), .B(n165), .ZN(c[2]) );
  XNOR2_X1 U331 ( .A(\p_1_out[1][3] ), .B(\z[1][1] ), .ZN(n173) );
  XOR2_X1 U332 ( .A(\p_1_out[1][0] ), .B(\p_1_out[1][4] ), .Z(n168) );
  XNOR2_X1 U333 ( .A(\p_0_pipe_out[1][2] ), .B(\p_1_out[1][2] ), .ZN(n167) );
  XNOR2_X1 U334 ( .A(n168), .B(n167), .ZN(n169) );
  XOR2_X1 U335 ( .A(n169), .B(\p_0_pipe_out[1][4] ), .Z(n171) );
  XNOR2_X1 U336 ( .A(\p_0_pipe_out[1][0] ), .B(\p_0_pipe_out[1][3] ), .ZN(n170) );
  XNOR2_X1 U337 ( .A(n171), .B(n170), .ZN(n172) );
  XNOR2_X1 U338 ( .A(n173), .B(n172), .ZN(c[1]) );
  XNOR2_X1 U339 ( .A(\p_1_out[0][3] ), .B(\z[0][0] ), .ZN(n180) );
  XOR2_X1 U340 ( .A(\p_1_out[0][1] ), .B(\p_1_out[0][4] ), .Z(n175) );
  XNOR2_X1 U341 ( .A(\p_0_pipe_out[0][2] ), .B(\p_1_out[0][2] ), .ZN(n174) );
  XNOR2_X1 U342 ( .A(n175), .B(n174), .ZN(n176) );
  XOR2_X1 U343 ( .A(n176), .B(\p_0_pipe_out[0][4] ), .Z(n178) );
  XNOR2_X1 U344 ( .A(\p_0_pipe_out[0][1] ), .B(\p_0_pipe_out[0][3] ), .ZN(n177) );
  XNOR2_X1 U345 ( .A(n178), .B(n177), .ZN(n179) );
  XNOR2_X1 U346 ( .A(n180), .B(n179), .ZN(c[0]) );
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
  DFF_X1 \s_reg_0_3/s_current_state_reg  ( .D(\s_in[0][3] ), .CK(clk), .Q(
        \s_out[0][3] ) );
  DFF_X1 \p_0_reg_0_3/s_current_state_reg  ( .D(\p_0_in[0][3] ), .CK(clk), .Q(
        \p_0_out[0][3] ) );
  DFF_X1 \p_1_reg_0_3/s_current_state_reg  ( .D(\p_1_in[0][3] ), .CK(clk), .Q(
        \p_1_out[0][3] ) );
  DFF_X1 \p_0_pipe_0_3/s_current_state_reg  ( .D(\p_0_out[0][3] ), .CK(clk), 
        .Q(\p_0_pipe_out[0][3] ) );
  DFF_X1 \s_reg_0_4/s_current_state_reg  ( .D(\s_in[0][4] ), .CK(clk), .Q(
        \s_out[0][4] ) );
  DFF_X1 \p_0_reg_0_4/s_current_state_reg  ( .D(\p_0_in[0][4] ), .CK(clk), .Q(
        \p_0_out[0][4] ) );
  DFF_X1 \p_1_reg_0_4/s_current_state_reg  ( .D(\p_1_in[0][4] ), .CK(clk), .Q(
        \p_1_out[0][4] ) );
  DFF_X1 \p_0_pipe_0_4/s_current_state_reg  ( .D(\p_0_out[0][4] ), .CK(clk), 
        .Q(\p_0_pipe_out[0][4] ) );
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
  DFF_X1 \s_reg_1_3/s_current_state_reg  ( .D(\s_in[1][3] ), .CK(clk), .Q(
        \s_out[1][3] ) );
  DFF_X1 \p_0_reg_1_3/s_current_state_reg  ( .D(\p_0_in[1][3] ), .CK(clk), .Q(
        \p_0_out[1][3] ) );
  DFF_X1 \p_1_reg_1_3/s_current_state_reg  ( .D(\p_1_in[1][3] ), .CK(clk), .Q(
        \p_1_out[1][3] ) );
  DFF_X1 \p_0_pipe_1_3/s_current_state_reg  ( .D(\p_0_out[1][3] ), .CK(clk), 
        .Q(\p_0_pipe_out[1][3] ) );
  DFF_X1 \s_reg_1_4/s_current_state_reg  ( .D(\s_in[1][4] ), .CK(clk), .Q(
        \s_out[1][4] ) );
  DFF_X1 \p_0_reg_1_4/s_current_state_reg  ( .D(\p_0_in[1][4] ), .CK(clk), .Q(
        \p_0_out[1][4] ) );
  DFF_X1 \p_1_reg_1_4/s_current_state_reg  ( .D(\p_1_in[1][4] ), .CK(clk), .Q(
        \p_1_out[1][4] ) );
  DFF_X1 \p_0_pipe_1_4/s_current_state_reg  ( .D(\p_0_out[1][4] ), .CK(clk), 
        .Q(\p_0_pipe_out[1][4] ) );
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
  DFF_X1 \s_reg_2_3/s_current_state_reg  ( .D(\s_in[2][3] ), .CK(clk), .Q(
        \s_out[2][3] ) );
  DFF_X1 \p_0_reg_2_3/s_current_state_reg  ( .D(\p_0_in[2][3] ), .CK(clk), .Q(
        \p_0_out[2][3] ) );
  DFF_X1 \p_1_reg_2_3/s_current_state_reg  ( .D(\p_1_in[2][3] ), .CK(clk), .Q(
        \p_1_out[2][3] ) );
  DFF_X1 \p_0_pipe_2_3/s_current_state_reg  ( .D(\p_0_out[2][3] ), .CK(clk), 
        .Q(\p_0_pipe_out[2][3] ) );
  DFF_X1 \s_reg_2_4/s_current_state_reg  ( .D(\s_in[2][4] ), .CK(clk), .Q(
        \s_out[2][4] ) );
  DFF_X1 \p_0_reg_2_4/s_current_state_reg  ( .D(\p_0_in[2][4] ), .CK(clk), .Q(
        \p_0_out[2][4] ) );
  DFF_X1 \p_1_reg_2_4/s_current_state_reg  ( .D(\p_1_in[2][4] ), .CK(clk), .Q(
        \p_1_out[2][4] ) );
  DFF_X1 \p_0_pipe_2_4/s_current_state_reg  ( .D(\p_0_out[2][4] ), .CK(clk), 
        .Q(\p_0_pipe_out[2][4] ) );
  DFF_X1 \mul_pipe_s1_3/s_current_state_reg  ( .D(mul[3]), .CK(clk), .Q(
        mul_s1_out[3]) );
  DFF_X1 \mul_pipe_s2_3/s_current_state_reg  ( .D(mul_s1_out[3]), .CK(clk), 
        .Q(\z[3][3] ) );
  DFF_X1 \a_i_3/s_current_state_reg  ( .D(a[3]), .CK(clk), .Q(a_reg[3]) );
  DFF_X1 \s_reg_3_0/s_current_state_reg  ( .D(\s_in[3][0] ), .CK(clk), .Q(
        \s_out[3][0] ) );
  DFF_X1 \p_0_reg_3_0/s_current_state_reg  ( .D(\p_0_in[3][0] ), .CK(clk), .Q(
        \p_0_out[3][0] ) );
  DFF_X1 \p_1_reg_3_0/s_current_state_reg  ( .D(\p_1_in[3][0] ), .CK(clk), .Q(
        \p_1_out[3][0] ) );
  DFF_X1 \p_0_pipe_3_0/s_current_state_reg  ( .D(\p_0_out[3][0] ), .CK(clk), 
        .Q(\p_0_pipe_out[3][0] ) );
  DFF_X1 \s_reg_3_1/s_current_state_reg  ( .D(\s_in[3][1] ), .CK(clk), .Q(
        \s_out[3][1] ) );
  DFF_X1 \p_0_reg_3_1/s_current_state_reg  ( .D(\p_0_in[3][1] ), .CK(clk), .Q(
        \p_0_out[3][1] ) );
  DFF_X1 \p_1_reg_3_1/s_current_state_reg  ( .D(\p_1_in[3][1] ), .CK(clk), .Q(
        \p_1_out[3][1] ) );
  DFF_X1 \p_0_pipe_3_1/s_current_state_reg  ( .D(\p_0_out[3][1] ), .CK(clk), 
        .Q(\p_0_pipe_out[3][1] ) );
  DFF_X1 \s_reg_3_2/s_current_state_reg  ( .D(\s_in[3][2] ), .CK(clk), .Q(
        \s_out[3][2] ) );
  DFF_X1 \p_0_reg_3_2/s_current_state_reg  ( .D(\p_0_in[3][2] ), .CK(clk), .Q(
        \p_0_out[3][2] ) );
  DFF_X1 \p_1_reg_3_2/s_current_state_reg  ( .D(\p_1_in[3][2] ), .CK(clk), .Q(
        \p_1_out[3][2] ) );
  DFF_X1 \p_0_pipe_3_2/s_current_state_reg  ( .D(\p_0_out[3][2] ), .CK(clk), 
        .Q(\p_0_pipe_out[3][2] ) );
  DFF_X1 \s_reg_3_4/s_current_state_reg  ( .D(\s_in[3][4] ), .CK(clk), .Q(
        \s_out[3][4] ) );
  DFF_X1 \p_0_reg_3_4/s_current_state_reg  ( .D(\p_0_in[3][4] ), .CK(clk), .Q(
        \p_0_out[3][4] ) );
  DFF_X1 \p_1_reg_3_4/s_current_state_reg  ( .D(\p_1_in[3][4] ), .CK(clk), .Q(
        \p_1_out[3][4] ) );
  DFF_X1 \p_0_pipe_3_4/s_current_state_reg  ( .D(\p_0_out[3][4] ), .CK(clk), 
        .Q(\p_0_pipe_out[3][4] ) );
  DFF_X1 \mul_pipe_s1_4/s_current_state_reg  ( .D(mul[4]), .CK(clk), .Q(
        mul_s1_out[4]) );
  DFF_X1 \mul_pipe_s2_4/s_current_state_reg  ( .D(mul_s1_out[4]), .CK(clk), 
        .Q(\z[4][4] ) );
  DFF_X1 \a_i_4/s_current_state_reg  ( .D(a[4]), .CK(clk), .Q(a_reg[4]) );
  DFF_X1 \s_reg_4_0/s_current_state_reg  ( .D(\s_in[4][0] ), .CK(clk), .Q(
        \s_out[4][0] ) );
  DFF_X1 \p_0_reg_4_0/s_current_state_reg  ( .D(\p_0_in[4][0] ), .CK(clk), .Q(
        \p_0_out[4][0] ) );
  DFF_X1 \p_1_reg_4_0/s_current_state_reg  ( .D(\p_1_in[4][0] ), .CK(clk), .Q(
        \p_1_out[4][0] ) );
  DFF_X1 \p_0_pipe_4_0/s_current_state_reg  ( .D(\p_0_out[4][0] ), .CK(clk), 
        .Q(\p_0_pipe_out[4][0] ) );
  DFF_X1 \s_reg_4_1/s_current_state_reg  ( .D(\s_in[4][1] ), .CK(clk), .Q(
        \s_out[4][1] ) );
  DFF_X1 \p_0_reg_4_1/s_current_state_reg  ( .D(\p_0_in[4][1] ), .CK(clk), .Q(
        \p_0_out[4][1] ) );
  DFF_X1 \p_1_reg_4_1/s_current_state_reg  ( .D(\p_1_in[4][1] ), .CK(clk), .Q(
        \p_1_out[4][1] ) );
  DFF_X1 \p_0_pipe_4_1/s_current_state_reg  ( .D(\p_0_out[4][1] ), .CK(clk), 
        .Q(\p_0_pipe_out[4][1] ) );
  DFF_X1 \s_reg_4_2/s_current_state_reg  ( .D(\s_in[4][2] ), .CK(clk), .Q(
        \s_out[4][2] ) );
  DFF_X1 \p_0_reg_4_2/s_current_state_reg  ( .D(\p_0_in[4][2] ), .CK(clk), .Q(
        \p_0_out[4][2] ) );
  DFF_X1 \p_1_reg_4_2/s_current_state_reg  ( .D(\p_1_in[4][2] ), .CK(clk), .Q(
        \p_1_out[4][2] ) );
  DFF_X1 \p_0_pipe_4_2/s_current_state_reg  ( .D(\p_0_out[4][2] ), .CK(clk), 
        .Q(\p_0_pipe_out[4][2] ) );
  DFF_X1 \s_reg_4_3/s_current_state_reg  ( .D(\s_in[4][3] ), .CK(clk), .Q(
        \s_out[4][3] ) );
  DFF_X1 \p_0_reg_4_3/s_current_state_reg  ( .D(\p_0_in[4][3] ), .CK(clk), .Q(
        \p_0_out[4][3] ) );
  DFF_X1 \p_1_reg_4_3/s_current_state_reg  ( .D(\p_1_in[4][3] ), .CK(clk), .Q(
        \p_1_out[4][3] ) );
  DFF_X1 \p_0_pipe_4_3/s_current_state_reg  ( .D(\p_0_out[4][3] ), .CK(clk), 
        .Q(\p_0_pipe_out[4][3] ) );
endmodule

