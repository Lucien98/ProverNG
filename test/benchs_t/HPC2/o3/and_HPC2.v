/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : L-2016.03-SP1
// Date      : Fri Nov 29 23:30:33 2024
/////////////////////////////////////////////////////////////


module and_HPC2 ( a, b, r, clk, c );
(* SILVER="0_[3:0]" *)  input [3:0] a;
(* SILVER="1_[3:0]" *)  input [3:0] b;
(* SILVER="refresh" *)  input [5:0] r;
(* SILVER="0_[3:0]" *)  output [3:0] c;
(* SILVER="clock" *)  input clk;
  wire   \z[3][3] , \z[2][2] , \z[1][1] , \z[0][0] , \s_in[3][2] ,
         \s_in[3][1] , \s_in[3][0] , \s_in[2][3] , \s_in[2][1] , \s_in[2][0] ,
         \s_in[1][3] , \s_in[1][2] , \s_in[1][0] , \s_in[0][3] , \s_in[0][2] ,
         \s_in[0][1] , \p_0_in[3][2] , \p_0_in[3][1] , \p_0_in[3][0] ,
         \p_0_in[2][3] , \p_0_in[2][1] , \p_0_in[2][0] , \p_0_in[1][3] ,
         \p_0_in[1][2] , \p_0_in[1][0] , \p_0_in[0][3] , \p_0_in[0][2] ,
         \p_0_in[0][1] , \s_out[3][2] , \s_out[3][1] , \s_out[3][0] ,
         \s_out[2][3] , \s_out[2][1] , \s_out[2][0] , \s_out[1][3] ,
         \s_out[1][2] , \s_out[1][0] , \s_out[0][3] , \s_out[0][2] ,
         \s_out[0][1] , \p_1_in[3][2] , \p_1_in[3][1] , \p_1_in[3][0] ,
         \p_1_in[2][3] , \p_1_in[2][1] , \p_1_in[2][0] , \p_1_in[1][3] ,
         \p_1_in[1][2] , \p_1_in[1][0] , \p_1_in[0][3] , \p_1_in[0][2] ,
         \p_1_in[0][1] , \p_0_pipe_out[3][2] , \p_0_pipe_out[3][1] ,
         \p_0_pipe_out[3][0] , \p_0_pipe_out[2][3] , \p_0_pipe_out[2][1] ,
         \p_0_pipe_out[2][0] , \p_0_pipe_out[1][3] , \p_0_pipe_out[1][2] ,
         \p_0_pipe_out[1][0] , \p_0_pipe_out[0][3] , \p_0_pipe_out[0][2] ,
         \p_0_pipe_out[0][1] , \p_1_out[3][2] , \p_1_out[3][1] ,
         \p_1_out[3][0] , \p_1_out[2][3] , \p_1_out[2][1] , \p_1_out[2][0] ,
         \p_1_out[1][3] , \p_1_out[1][2] , \p_1_out[1][0] , \p_1_out[0][3] ,
         \p_1_out[0][2] , \p_1_out[0][1] , \p_0_out[3][2] , \p_0_out[3][1] ,
         \p_0_out[3][0] , \p_0_out[2][3] , \p_0_out[2][1] , \p_0_out[2][0] ,
         \p_0_out[1][3] , \p_0_out[1][2] , \p_0_out[1][0] , \p_0_out[0][3] ,
         \p_0_out[0][2] , \p_0_out[0][1] , n79, n80, n81, n82, n83, n84, n85,
         n86, n87, n88, n89, n90, n91, n92, n93, n94, n95, n96, n97, n98, n99,
         n100, n101, n102, n103, n104;
  wire   [3:0] mul;
  wire   [3:0] mul_s1_out;
  wire   [3:0] a_reg;

  AND2_X1 U142 ( .A1(b[0]), .A2(a[0]), .ZN(mul[0]) );
  AND2_X1 U143 ( .A1(b[3]), .A2(a[3]), .ZN(mul[3]) );
  AND2_X1 U144 ( .A1(b[2]), .A2(a[2]), .ZN(mul[2]) );
  AND2_X1 U145 ( .A1(b[1]), .A2(a[1]), .ZN(mul[1]) );
  INV_X1 U146 ( .A(r[5]), .ZN(n79) );
  XNOR2_X1 U147 ( .A(b[2]), .B(n79), .ZN(\s_in[3][2] ) );
  INV_X1 U148 ( .A(r[4]), .ZN(n80) );
  XNOR2_X1 U149 ( .A(b[1]), .B(n80), .ZN(\s_in[3][1] ) );
  INV_X1 U150 ( .A(r[2]), .ZN(n82) );
  XNOR2_X1 U151 ( .A(b[0]), .B(n82), .ZN(\s_in[3][0] ) );
  XNOR2_X1 U152 ( .A(n79), .B(b[3]), .ZN(\s_in[2][3] ) );
  INV_X1 U153 ( .A(r[3]), .ZN(n81) );
  XNOR2_X1 U154 ( .A(b[1]), .B(n81), .ZN(\s_in[2][1] ) );
  INV_X1 U155 ( .A(r[1]), .ZN(n83) );
  XNOR2_X1 U156 ( .A(b[0]), .B(n83), .ZN(\s_in[2][0] ) );
  XNOR2_X1 U157 ( .A(n80), .B(b[3]), .ZN(\s_in[1][3] ) );
  XNOR2_X1 U158 ( .A(b[2]), .B(n81), .ZN(\s_in[1][2] ) );
  INV_X1 U159 ( .A(r[0]), .ZN(n84) );
  XNOR2_X1 U160 ( .A(b[0]), .B(n84), .ZN(\s_in[1][0] ) );
  XNOR2_X1 U161 ( .A(n82), .B(b[3]), .ZN(\s_in[0][3] ) );
  XNOR2_X1 U162 ( .A(b[2]), .B(n83), .ZN(\s_in[0][2] ) );
  XNOR2_X1 U163 ( .A(b[1]), .B(n84), .ZN(\s_in[0][1] ) );
  AND2_X1 U164 ( .A1(a_reg[3]), .A2(\s_out[3][2] ), .ZN(\p_1_in[3][2] ) );
  AND2_X1 U165 ( .A1(a_reg[3]), .A2(\s_out[3][1] ), .ZN(\p_1_in[3][1] ) );
  AND2_X1 U166 ( .A1(a_reg[3]), .A2(\s_out[3][0] ), .ZN(\p_1_in[3][0] ) );
  AND2_X1 U167 ( .A1(a_reg[2]), .A2(\s_out[2][3] ), .ZN(\p_1_in[2][3] ) );
  AND2_X1 U168 ( .A1(a_reg[2]), .A2(\s_out[2][1] ), .ZN(\p_1_in[2][1] ) );
  AND2_X1 U169 ( .A1(a_reg[2]), .A2(\s_out[2][0] ), .ZN(\p_1_in[2][0] ) );
  AND2_X1 U170 ( .A1(a_reg[1]), .A2(\s_out[1][3] ), .ZN(\p_1_in[1][3] ) );
  AND2_X1 U171 ( .A1(a_reg[1]), .A2(\s_out[1][2] ), .ZN(\p_1_in[1][2] ) );
  AND2_X1 U172 ( .A1(a_reg[1]), .A2(\s_out[1][0] ), .ZN(\p_1_in[1][0] ) );
  AND2_X1 U173 ( .A1(a_reg[0]), .A2(\s_out[0][3] ), .ZN(\p_1_in[0][3] ) );
  AND2_X1 U174 ( .A1(a_reg[0]), .A2(\s_out[0][2] ), .ZN(\p_1_in[0][2] ) );
  AND2_X1 U175 ( .A1(a_reg[0]), .A2(\s_out[0][1] ), .ZN(\p_1_in[0][1] ) );
  NOR2_X1 U176 ( .A1(a[3]), .A2(n79), .ZN(\p_0_in[3][2] ) );
  NOR2_X1 U177 ( .A1(a[3]), .A2(n80), .ZN(\p_0_in[3][1] ) );
  NOR2_X1 U178 ( .A1(a[3]), .A2(n82), .ZN(\p_0_in[3][0] ) );
  NOR2_X1 U179 ( .A1(a[2]), .A2(n79), .ZN(\p_0_in[2][3] ) );
  NOR2_X1 U180 ( .A1(a[2]), .A2(n81), .ZN(\p_0_in[2][1] ) );
  NOR2_X1 U181 ( .A1(a[2]), .A2(n83), .ZN(\p_0_in[2][0] ) );
  NOR2_X1 U182 ( .A1(a[1]), .A2(n80), .ZN(\p_0_in[1][3] ) );
  NOR2_X1 U183 ( .A1(a[1]), .A2(n81), .ZN(\p_0_in[1][2] ) );
  NOR2_X1 U184 ( .A1(a[1]), .A2(n84), .ZN(\p_0_in[1][0] ) );
  NOR2_X1 U185 ( .A1(a[0]), .A2(n82), .ZN(\p_0_in[0][3] ) );
  NOR2_X1 U186 ( .A1(a[0]), .A2(n83), .ZN(\p_0_in[0][2] ) );
  NOR2_X1 U187 ( .A1(a[0]), .A2(n84), .ZN(\p_0_in[0][1] ) );
  XOR2_X1 U188 ( .A(\p_0_pipe_out[3][2] ), .B(\z[3][3] ), .Z(n86) );
  XNOR2_X1 U189 ( .A(\p_1_out[3][0] ), .B(\p_0_pipe_out[3][1] ), .ZN(n85) );
  XNOR2_X1 U190 ( .A(n86), .B(n85), .ZN(n87) );
  XOR2_X1 U191 ( .A(n87), .B(\p_1_out[3][1] ), .Z(n89) );
  XNOR2_X1 U192 ( .A(\p_0_pipe_out[3][0] ), .B(\p_1_out[3][2] ), .ZN(n88) );
  XNOR2_X1 U193 ( .A(n89), .B(n88), .ZN(c[3]) );
  XOR2_X1 U194 ( .A(\p_0_pipe_out[2][3] ), .B(\z[2][2] ), .Z(n91) );
  XNOR2_X1 U195 ( .A(\p_1_out[2][0] ), .B(\p_0_pipe_out[2][1] ), .ZN(n90) );
  XNOR2_X1 U196 ( .A(n91), .B(n90), .ZN(n92) );
  XOR2_X1 U197 ( .A(n92), .B(\p_1_out[2][1] ), .Z(n94) );
  XNOR2_X1 U198 ( .A(\p_0_pipe_out[2][0] ), .B(\p_1_out[2][3] ), .ZN(n93) );
  XNOR2_X1 U199 ( .A(n94), .B(n93), .ZN(c[2]) );
  XOR2_X1 U200 ( .A(\p_0_pipe_out[1][3] ), .B(\z[1][1] ), .Z(n96) );
  XNOR2_X1 U201 ( .A(\p_1_out[1][0] ), .B(\p_0_pipe_out[1][2] ), .ZN(n95) );
  XNOR2_X1 U202 ( .A(n96), .B(n95), .ZN(n97) );
  XOR2_X1 U203 ( .A(n97), .B(\p_1_out[1][2] ), .Z(n99) );
  XNOR2_X1 U204 ( .A(\p_0_pipe_out[1][0] ), .B(\p_1_out[1][3] ), .ZN(n98) );
  XNOR2_X1 U205 ( .A(n99), .B(n98), .ZN(c[1]) );
  XOR2_X1 U206 ( .A(\p_0_pipe_out[0][3] ), .B(\z[0][0] ), .Z(n101) );
  XNOR2_X1 U207 ( .A(\p_1_out[0][1] ), .B(\p_0_pipe_out[0][2] ), .ZN(n100) );
  XNOR2_X1 U208 ( .A(n101), .B(n100), .ZN(n102) );
  XOR2_X1 U209 ( .A(n102), .B(\p_1_out[0][2] ), .Z(n104) );
  XNOR2_X1 U210 ( .A(\p_0_pipe_out[0][1] ), .B(\p_1_out[0][3] ), .ZN(n103) );
  XNOR2_X1 U211 ( .A(n104), .B(n103), .ZN(c[0]) );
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
endmodule

