

module and_OPINI2 ( a, b, r, clk, c );
(* SILVER="0_[2:0]" *)  input [2:0] a;
(* SILVER="1_[2:0]" *)  input [2:0] b;
(* SILVER="{refresh0},{refresh1}" *)  input [4:0] r;
(* SILVER="0_[2:0]" *)  output [2:0] c;
(* SILVER="clock" *)  input clk;
  wire   s_sum_2_ , hpc2_n24 , hpc2_n23 , hpc2_n22 , hpc2_n21 ,
         hpc2_n20 , hpc2_n19 , hpc2_n18 , hpc2_n17 , hpc2_n16 ,
         hpc2_n15 , hpc2_n14 , hpc2_n13 , hpc2_p_0_out_0__1_ ,
         hpc2_p_0_out_0__2_ , hpc2_p_0_out_1__0_ , hpc2_p_0_out_1__2_ ,
         hpc2_p_0_out_2__0_ , hpc2_p_0_out_2__1_ , hpc2_p_1_out_0__1_ ,
         hpc2_p_1_out_0__2_ , hpc2_p_1_out_1__0_ , hpc2_p_1_out_1__2_ ,
         hpc2_p_1_out_2__0_ , hpc2_p_1_out_2__1_ , hpc2_p_0_pipe_out_0__1_ ,
         hpc2_p_0_pipe_out_0__2_ , hpc2_p_0_pipe_out_1__0_ ,
         hpc2_p_0_pipe_out_1__2_ , hpc2_p_0_pipe_out_2__0_ ,
         hpc2_p_0_pipe_out_2__1_ , hpc2_p_1_in_0__1_ , hpc2_p_1_in_0__2_ ,
         hpc2_p_1_in_1__0_ , hpc2_p_1_in_1__2_ , hpc2_p_1_in_2__0_ ,
         hpc2_p_1_in_2__1_ , hpc2_s_out_0__1_ , hpc2_s_out_0__2_ ,
         hpc2_s_out_1__0_ , hpc2_s_out_1__2_ , hpc2_s_out_2__0_ ,
         hpc2_s_out_2__1_ , hpc2_p_0_in_0__1_ , hpc2_p_0_in_0__2_ ,
         hpc2_p_0_in_1__0_ , hpc2_p_0_in_1__2_ , hpc2_p_0_in_2__0_ ,
         hpc2_p_0_in_2__1_ , hpc2_s_in_0__1_ , hpc2_s_in_0__2_ ,
         hpc2_s_in_1__0_ , hpc2_s_in_1__2_ , hpc2_s_in_2__0_ ,
         hpc2_s_in_2__1_ , hpc2_z_2__2_ , hpc2_z_1__1_ , hpc2_z_0__0_ ;
  wire   [2:0] d;
  wire   [2:0] s_regPipe;
  wire   [2:0] c_regIn;
  wire   [2:0] hpc2_a_reg ;
  wire   [2:0] hpc2_mul_s1_out ;
  wire   [2:0] hpc2_mul ;

  XOR2_X1 U10 ( .A(r[0]), .B(r[1]), .Z(s_sum_2_ ) );
  XOR2_X1 U11 ( .A(d[2]), .B(s_regPipe[2]), .Z(c_regIn[2]) );
  XOR2_X1 U12 ( .A(d[1]), .B(s_regPipe[1]), .Z(c_regIn[1]) );
  XOR2_X1 U13 ( .A(d[0]), .B(s_regPipe[0]), .Z(c_regIn[0]) );
  XOR2_X1 hpc2_U37  ( .A(hpc2_p_0_pipe_out_0__1_ ), .B(hpc2_n24 ), .Z(d[0])
         );
  XNOR2_X1 hpc2_U36  ( .A(hpc2_n23 ), .B(hpc2_n22 ), .ZN(hpc2_n24 ) );
  XNOR2_X1 hpc2_U35  ( .A(hpc2_z_0__0_ ), .B(hpc2_p_0_pipe_out_0__2_ ), 
        .ZN(hpc2_n22 ) );
  XOR2_X1 hpc2_U34  ( .A(hpc2_p_1_out_0__1_ ), .B(hpc2_p_1_out_0__2_ ), .Z(
        hpc2_n23 ) );
  XOR2_X1 hpc2_U33  ( .A(hpc2_p_0_pipe_out_1__0_ ), .B(hpc2_n21 ), .Z(d[1])
         );
  XNOR2_X1 hpc2_U32  ( .A(hpc2_n20 ), .B(hpc2_n19 ), .ZN(hpc2_n21 ) );
  XNOR2_X1 hpc2_U31  ( .A(hpc2_z_1__1_ ), .B(hpc2_p_0_pipe_out_1__2_ ), 
        .ZN(hpc2_n19 ) );
  XOR2_X1 hpc2_U30  ( .A(hpc2_p_1_out_1__0_ ), .B(hpc2_p_1_out_1__2_ ), .Z(
        hpc2_n20 ) );
  XOR2_X1 hpc2_U29  ( .A(hpc2_p_0_pipe_out_2__0_ ), .B(hpc2_n18 ), .Z(d[2])
         );
  XNOR2_X1 hpc2_U28  ( .A(hpc2_n17 ), .B(hpc2_n16 ), .ZN(hpc2_n18 ) );
  XNOR2_X1 hpc2_U27  ( .A(hpc2_z_2__2_ ), .B(hpc2_p_0_pipe_out_2__1_ ), 
        .ZN(hpc2_n16 ) );
  XOR2_X1 hpc2_U26  ( .A(hpc2_p_1_out_2__0_ ), .B(hpc2_p_1_out_2__1_ ), .Z(
        hpc2_n17 ) );
  NOR2_X1 hpc2_U25  ( .A1(a[0]), .A2(hpc2_n15 ), .ZN(hpc2_p_0_in_0__1_ ) );
  NOR2_X1 hpc2_U24  ( .A1(a[0]), .A2(hpc2_n14 ), .ZN(hpc2_p_0_in_0__2_ ) );
  NOR2_X1 hpc2_U23  ( .A1(a[1]), .A2(hpc2_n15 ), .ZN(hpc2_p_0_in_1__0_ ) );
  INV_X1 hpc2_U22  ( .A(r[2]), .ZN(hpc2_n15 ) );
  NOR2_X1 hpc2_U21  ( .A1(a[1]), .A2(hpc2_n13 ), .ZN(hpc2_p_0_in_1__2_ ) );
  NOR2_X1 hpc2_U20  ( .A1(a[2]), .A2(hpc2_n14 ), .ZN(hpc2_p_0_in_2__0_ ) );
  INV_X1 hpc2_U19  ( .A(r[3]), .ZN(hpc2_n14 ) );
  NOR2_X1 hpc2_U18  ( .A1(a[2]), .A2(hpc2_n13 ), .ZN(hpc2_p_0_in_2__1_ ) );
  INV_X1 hpc2_U17  ( .A(r[4]), .ZN(hpc2_n13 ) );
  AND2_X1 hpc2_U16  ( .A1(hpc2_a_reg [0]), .A2(hpc2_s_out_0__1_ ), .ZN(
        hpc2_p_1_in_0__1_ ) );
  AND2_X1 hpc2_U15  ( .A1(hpc2_a_reg [0]), .A2(hpc2_s_out_0__2_ ), .ZN(
        hpc2_p_1_in_0__2_ ) );
  AND2_X1 hpc2_U14  ( .A1(hpc2_a_reg [1]), .A2(hpc2_s_out_1__0_ ), .ZN(
        hpc2_p_1_in_1__0_ ) );
  AND2_X1 hpc2_U13  ( .A1(hpc2_a_reg [1]), .A2(hpc2_s_out_1__2_ ), .ZN(
        hpc2_p_1_in_1__2_ ) );
  AND2_X1 hpc2_U12  ( .A1(hpc2_a_reg [2]), .A2(hpc2_s_out_2__0_ ), .ZN(
        hpc2_p_1_in_2__0_ ) );
  AND2_X1 hpc2_U11  ( .A1(hpc2_a_reg [2]), .A2(hpc2_s_out_2__1_ ), .ZN(
        hpc2_p_1_in_2__1_ ) );
  XOR2_X1 hpc2_U10  ( .A(b[1]), .B(r[2]), .Z(hpc2_s_in_0__1_ ) );
  XOR2_X1 hpc2_U9  ( .A(r[3]), .B(b[2]), .Z(hpc2_s_in_0__2_ ) );
  XOR2_X1 hpc2_U8  ( .A(b[0]), .B(r[2]), .Z(hpc2_s_in_1__0_ ) );
  XOR2_X1 hpc2_U7  ( .A(r[4]), .B(b[2]), .Z(hpc2_s_in_1__2_ ) );
  XOR2_X1 hpc2_U6  ( .A(b[0]), .B(r[3]), .Z(hpc2_s_in_2__0_ ) );
  XOR2_X1 hpc2_U5  ( .A(b[1]), .B(r[4]), .Z(hpc2_s_in_2__1_ ) );
  AND2_X1 hpc2_U4  ( .A1(b[0]), .A2(a[0]), .ZN(hpc2_mul [0]) );
  AND2_X1 hpc2_U3  ( .A1(b[1]), .A2(a[1]), .ZN(hpc2_mul [1]) );
  AND2_X1 hpc2_U2  ( .A1(b[2]), .A2(a[2]), .ZN(hpc2_mul [2]) );
  DFF_X1 hpc2_mul_pipe_s1_0_s_current_state_reg  ( .D(hpc2_mul [0]), .CK(clk), .Q(hpc2_mul_s1_out [0]) );
  DFF_X1 hpc2_mul_pipe_s2_0_s_current_state_reg  ( .D(hpc2_mul_s1_out [0]), 
        .CK(clk), .Q(hpc2_z_0__0_ ) );
  DFF_X1 hpc2_a_i_0_s_current_state_reg  ( .D(a[0]), .CK(clk), .Q(
        hpc2_a_reg [0]) );
  DFF_X1 hpc2_s_reg_0_1_s_current_state_reg  ( .D(hpc2_s_in_0__1_ ), .CK(clk), .Q(hpc2_s_out_0__1_ ) );
  DFF_X1 hpc2_p_0_reg_0_1_s_current_state_reg  ( .D(hpc2_p_0_in_0__1_ ), 
        .CK(clk), .Q(hpc2_p_0_out_0__1_ ) );
  DFF_X1 hpc2_p_1_reg_0_1_s_current_state_reg  ( .D(hpc2_p_1_in_0__1_ ), 
        .CK(clk), .Q(hpc2_p_1_out_0__1_ ) );
  DFF_X1 hpc2_p_0_pipe_0_1_s_current_state_reg  ( .D(hpc2_p_0_out_0__1_ ), 
        .CK(clk), .Q(hpc2_p_0_pipe_out_0__1_ ) );
  DFF_X1 hpc2_s_reg_0_2_s_current_state_reg  ( .D(hpc2_s_in_0__2_ ), .CK(clk), .Q(hpc2_s_out_0__2_ ) );
  DFF_X1 hpc2_p_0_reg_0_2_s_current_state_reg  ( .D(hpc2_p_0_in_0__2_ ), 
        .CK(clk), .Q(hpc2_p_0_out_0__2_ ) );
  DFF_X1 hpc2_p_1_reg_0_2_s_current_state_reg  ( .D(hpc2_p_1_in_0__2_ ), 
        .CK(clk), .Q(hpc2_p_1_out_0__2_ ) );
  DFF_X1 hpc2_p_0_pipe_0_2_s_current_state_reg  ( .D(hpc2_p_0_out_0__2_ ), 
        .CK(clk), .Q(hpc2_p_0_pipe_out_0__2_ ) );
  DFF_X1 hpc2_mul_pipe_s1_1_s_current_state_reg  ( .D(hpc2_mul [1]), .CK(clk), .Q(hpc2_mul_s1_out [1]) );
  DFF_X1 hpc2_mul_pipe_s2_1_s_current_state_reg  ( .D(hpc2_mul_s1_out [1]), 
        .CK(clk), .Q(hpc2_z_1__1_ ) );
  DFF_X1 hpc2_a_i_1_s_current_state_reg  ( .D(a[1]), .CK(clk), .Q(
        hpc2_a_reg [1]) );
  DFF_X1 hpc2_s_reg_1_0_s_current_state_reg  ( .D(hpc2_s_in_1__0_ ), .CK(clk), .Q(hpc2_s_out_1__0_ ) );
  DFF_X1 hpc2_p_0_reg_1_0_s_current_state_reg  ( .D(hpc2_p_0_in_1__0_ ), 
        .CK(clk), .Q(hpc2_p_0_out_1__0_ ) );
  DFF_X1 hpc2_p_1_reg_1_0_s_current_state_reg  ( .D(hpc2_p_1_in_1__0_ ), 
        .CK(clk), .Q(hpc2_p_1_out_1__0_ ) );
  DFF_X1 hpc2_p_0_pipe_1_0_s_current_state_reg  ( .D(hpc2_p_0_out_1__0_ ), 
        .CK(clk), .Q(hpc2_p_0_pipe_out_1__0_ ) );
  DFF_X1 hpc2_s_reg_1_2_s_current_state_reg  ( .D(hpc2_s_in_1__2_ ), .CK(clk), .Q(hpc2_s_out_1__2_ ) );
  DFF_X1 hpc2_p_0_reg_1_2_s_current_state_reg  ( .D(hpc2_p_0_in_1__2_ ), 
        .CK(clk), .Q(hpc2_p_0_out_1__2_ ) );
  DFF_X1 hpc2_p_1_reg_1_2_s_current_state_reg  ( .D(hpc2_p_1_in_1__2_ ), 
        .CK(clk), .Q(hpc2_p_1_out_1__2_ ) );
  DFF_X1 hpc2_p_0_pipe_1_2_s_current_state_reg  ( .D(hpc2_p_0_out_1__2_ ), 
        .CK(clk), .Q(hpc2_p_0_pipe_out_1__2_ ) );
  DFF_X1 hpc2_mul_pipe_s1_2_s_current_state_reg  ( .D(hpc2_mul [2]), .CK(clk), .Q(hpc2_mul_s1_out [2]) );
  DFF_X1 hpc2_mul_pipe_s2_2_s_current_state_reg  ( .D(hpc2_mul_s1_out [2]), 
        .CK(clk), .Q(hpc2_z_2__2_ ) );
  DFF_X1 hpc2_a_i_2_s_current_state_reg  ( .D(a[2]), .CK(clk), .Q(
        hpc2_a_reg [2]) );
  DFF_X1 hpc2_s_reg_2_0_s_current_state_reg  ( .D(hpc2_s_in_2__0_ ), .CK(clk), .Q(hpc2_s_out_2__0_ ) );
  DFF_X1 hpc2_p_0_reg_2_0_s_current_state_reg  ( .D(hpc2_p_0_in_2__0_ ), 
        .CK(clk), .Q(hpc2_p_0_out_2__0_ ) );
  DFF_X1 hpc2_p_1_reg_2_0_s_current_state_reg  ( .D(hpc2_p_1_in_2__0_ ), 
        .CK(clk), .Q(hpc2_p_1_out_2__0_ ) );
  DFF_X1 hpc2_p_0_pipe_2_0_s_current_state_reg  ( .D(hpc2_p_0_out_2__0_ ), 
        .CK(clk), .Q(hpc2_p_0_pipe_out_2__0_ ) );
  DFF_X1 hpc2_s_reg_2_1_s_current_state_reg  ( .D(hpc2_s_in_2__1_ ), .CK(clk), .Q(hpc2_s_out_2__1_ ) );
  DFF_X1 hpc2_p_0_reg_2_1_s_current_state_reg  ( .D(hpc2_p_0_in_2__1_ ), 
        .CK(clk), .Q(hpc2_p_0_out_2__1_ ) );
  DFF_X1 hpc2_p_1_reg_2_1_s_current_state_reg  ( .D(hpc2_p_1_in_2__1_ ), 
        .CK(clk), .Q(hpc2_p_1_out_2__1_ ) );
  DFF_X1 hpc2_p_0_pipe_2_1_s_current_state_reg  ( .D(hpc2_p_0_out_2__1_ ), 
        .CK(clk), .Q(hpc2_p_0_pipe_out_2__1_ ) );
  DFF_X1 s_reg_0_s_current_state_reg  ( .D(r[0]), .CK(clk), .Q(s_regPipe[0])
         );
  DFF_X1 c_reg_0_s_current_state_reg  ( .D(c_regIn[0]), .CK(clk), .Q(c[0]) );
  DFF_X1 s_reg_1_s_current_state_reg  ( .D(r[1]), .CK(clk), .Q(s_regPipe[1])
         );
  DFF_X1 c_reg_1_s_current_state_reg  ( .D(c_regIn[1]), .CK(clk), .Q(c[1]) );
  DFF_X1 s_reg_2_s_current_state_reg  ( .D(s_sum_2_ ), .CK(clk), .Q(
        s_regPipe[2]) );
  DFF_X1 c_reg_2_s_current_state_reg  ( .D(c_regIn[2]), .CK(clk), .Q(c[2]) );
endmodule

