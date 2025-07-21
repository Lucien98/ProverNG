

module and_OPINI2 ( a, b, r, clk, c );
(* SILVER="0_[1:0]" *)  input [1:0] a;
(* SILVER="1_[1:0]" *)  input [1:0] b;
(* SILVER="{refresh0},{refresh1}" *)  input [1:0] r;
(* SILVER="0_[1:0]" *)  output [1:0] c;
(* SILVER="clock" *)  input clk;
  wire   hpc2_n6 , hpc2_n5 , hpc2_n4 , hpc2_p_0_out_0__1_ ,
         hpc2_p_0_out_1__0_ , hpc2_p_1_out_0__1_ , hpc2_p_1_out_1__0_ ,
         hpc2_p_0_pipe_out_0__1_ , hpc2_p_0_pipe_out_1__0_ ,
         hpc2_p_1_in_0__1_ , hpc2_p_1_in_1__0_ , hpc2_s_out_0__1_ ,
         hpc2_s_out_1__0_ , hpc2_p_0_in_0__1_ , hpc2_p_0_in_1__0_ ,
         hpc2_s_in_0__1_ , hpc2_s_in_1__0_ , hpc2_z_1__1_ , hpc2_z_0__0_ ;
  wire   [1:0] d;
  wire   [1:0] s_regPipe;
  wire   [1:0] c_regIn;
  wire   [1:0] hpc2_a_reg ;
  wire   [1:0] hpc2_mul_s1_out ;
  wire   [1:0] hpc2_mul ;

  XOR2_X1 U6 ( .A(d[1]), .B(s_regPipe[1]), .Z(c_regIn[1]) );
  XOR2_X1 U7 ( .A(d[0]), .B(s_regPipe[0]), .Z(c_regIn[0]) );
  XNOR2_X1 hpc2_U14  ( .A(hpc2_n6 ), .B(hpc2_p_1_out_0__1_ ), .ZN(d[0]) );
  XNOR2_X1 hpc2_U13  ( .A(hpc2_z_0__0_ ), .B(hpc2_p_0_pipe_out_0__1_ ), 
        .ZN(hpc2_n6 ) );
  XNOR2_X1 hpc2_U12  ( .A(hpc2_n5 ), .B(hpc2_p_1_out_1__0_ ), .ZN(d[1]) );
  XNOR2_X1 hpc2_U11  ( .A(hpc2_z_1__1_ ), .B(hpc2_p_0_pipe_out_1__0_ ), 
        .ZN(hpc2_n5 ) );
  NOR2_X1 hpc2_U10  ( .A1(a[0]), .A2(hpc2_n4 ), .ZN(hpc2_p_0_in_0__1_ ) );
  NOR2_X1 hpc2_U9  ( .A1(a[1]), .A2(hpc2_n4 ), .ZN(hpc2_p_0_in_1__0_ ) );
  INV_X1 hpc2_U8  ( .A(r[1]), .ZN(hpc2_n4 ) );
  AND2_X1 hpc2_U7  ( .A1(hpc2_a_reg [0]), .A2(hpc2_s_out_0__1_ ), .ZN(
        hpc2_p_1_in_0__1_ ) );
  AND2_X1 hpc2_U6  ( .A1(hpc2_a_reg [1]), .A2(hpc2_s_out_1__0_ ), .ZN(
        hpc2_p_1_in_1__0_ ) );
  XOR2_X1 hpc2_U5  ( .A(r[1]), .B(b[1]), .Z(hpc2_s_in_0__1_ ) );
  XOR2_X1 hpc2_U4  ( .A(b[0]), .B(r[1]), .Z(hpc2_s_in_1__0_ ) );
  AND2_X1 hpc2_U3  ( .A1(b[0]), .A2(a[0]), .ZN(hpc2_mul [0]) );
  AND2_X1 hpc2_U2  ( .A1(b[1]), .A2(a[1]), .ZN(hpc2_mul [1]) );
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
  DFF_X1 s_reg_0_s_current_state_reg  ( .D(r[0]), .CK(clk), .Q(s_regPipe[0])
         );
  DFF_X1 c_reg_0_s_current_state_reg  ( .D(c_regIn[0]), .CK(clk), .Q(c[0]) );
  DFF_X1 s_reg_1_s_current_state_reg  ( .D(r[0]), .CK(clk), .Q(s_regPipe[1])
         );
  DFF_X1 c_reg_1_s_current_state_reg  ( .D(c_regIn[1]), .CK(clk), .Q(c[1]) );
endmodule

