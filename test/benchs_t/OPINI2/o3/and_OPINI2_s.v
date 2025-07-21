

module and_OPINI2 ( a, b, r, clk, c );
(* SILVER="0_[3:0]" *)  input [3:0] a;
(* SILVER="1_[3:0]" *)  input [3:0] b;
(* SILVER="refresh" *)  input [8:0] r;
(* SILVER="0_[3:0]" *)  output [3:0] c;
(* SILVER="clock" *)  input clk;
  wire   s_sum_3_ , n4, hpc2_n52 , hpc2_n51 , hpc2_n50 , hpc2_n49 ,
         hpc2_n48 , hpc2_n47 , hpc2_n46 , hpc2_n45 , hpc2_n44 ,
         hpc2_n43 , hpc2_n42 , hpc2_n41 , hpc2_n40 , hpc2_n39 ,
         hpc2_n38 , hpc2_n37 , hpc2_n36 , hpc2_n35 , hpc2_n34 ,
         hpc2_n33 , hpc2_n32 , hpc2_n31 , hpc2_n30 , hpc2_n29 ,
         hpc2_n28 , hpc2_n27 , hpc2_p_0_out_0__1_ , hpc2_p_0_out_0__2_ ,
         hpc2_p_0_out_0__3_ , hpc2_p_0_out_1__0_ , hpc2_p_0_out_1__2_ ,
         hpc2_p_0_out_1__3_ , hpc2_p_0_out_2__0_ , hpc2_p_0_out_2__1_ ,
         hpc2_p_0_out_2__3_ , hpc2_p_0_out_3__0_ , hpc2_p_0_out_3__1_ ,
         hpc2_p_0_out_3__2_ , hpc2_p_1_out_0__1_ , hpc2_p_1_out_0__2_ ,
         hpc2_p_1_out_0__3_ , hpc2_p_1_out_1__0_ , hpc2_p_1_out_1__2_ ,
         hpc2_p_1_out_1__3_ , hpc2_p_1_out_2__0_ , hpc2_p_1_out_2__1_ ,
         hpc2_p_1_out_2__3_ , hpc2_p_1_out_3__0_ , hpc2_p_1_out_3__1_ ,
         hpc2_p_1_out_3__2_ , hpc2_p_0_pipe_out_0__1_ ,
         hpc2_p_0_pipe_out_0__2_ , hpc2_p_0_pipe_out_0__3_ ,
         hpc2_p_0_pipe_out_1__0_ , hpc2_p_0_pipe_out_1__2_ ,
         hpc2_p_0_pipe_out_1__3_ , hpc2_p_0_pipe_out_2__0_ ,
         hpc2_p_0_pipe_out_2__1_ , hpc2_p_0_pipe_out_2__3_ ,
         hpc2_p_0_pipe_out_3__0_ , hpc2_p_0_pipe_out_3__1_ ,
         hpc2_p_0_pipe_out_3__2_ , hpc2_p_1_in_0__1_ , hpc2_p_1_in_0__2_ ,
         hpc2_p_1_in_0__3_ , hpc2_p_1_in_1__0_ , hpc2_p_1_in_1__2_ ,
         hpc2_p_1_in_1__3_ , hpc2_p_1_in_2__0_ , hpc2_p_1_in_2__1_ ,
         hpc2_p_1_in_2__3_ , hpc2_p_1_in_3__0_ , hpc2_p_1_in_3__1_ ,
         hpc2_p_1_in_3__2_ , hpc2_s_out_0__1_ , hpc2_s_out_0__2_ ,
         hpc2_s_out_0__3_ , hpc2_s_out_1__0_ , hpc2_s_out_1__2_ ,
         hpc2_s_out_1__3_ , hpc2_s_out_2__0_ , hpc2_s_out_2__1_ ,
         hpc2_s_out_2__3_ , hpc2_s_out_3__0_ , hpc2_s_out_3__1_ ,
         hpc2_s_out_3__2_ , hpc2_p_0_in_0__1_ , hpc2_p_0_in_0__2_ ,
         hpc2_p_0_in_0__3_ , hpc2_p_0_in_1__0_ , hpc2_p_0_in_1__2_ ,
         hpc2_p_0_in_1__3_ , hpc2_p_0_in_2__0_ , hpc2_p_0_in_2__1_ ,
         hpc2_p_0_in_2__3_ , hpc2_p_0_in_3__0_ , hpc2_p_0_in_3__1_ ,
         hpc2_p_0_in_3__2_ , hpc2_s_in_0__1_ , hpc2_s_in_0__2_ ,
         hpc2_s_in_0__3_ , hpc2_s_in_1__0_ , hpc2_s_in_1__2_ ,
         hpc2_s_in_1__3_ , hpc2_s_in_2__0_ , hpc2_s_in_2__1_ ,
         hpc2_s_in_2__3_ , hpc2_s_in_3__0_ , hpc2_s_in_3__1_ ,
         hpc2_s_in_3__2_ , hpc2_z_3__3_ , hpc2_z_2__2_ , hpc2_z_1__1_ ,
         hpc2_z_0__0_ ;
  wire   [3:0] d;
  wire   [3:0] s_regPipe;
  wire   [3:0] c_regIn;
  wire   [3:0] hpc2_a_reg ;
  wire   [3:0] hpc2_mul_s1_out ;
  wire   [3:0] hpc2_mul ;

  XNOR2_X1 U14 ( .A(r[0]), .B(r[1]), .ZN(n4) );
  XNOR2_X1 U15 ( .A(n4), .B(r[2]), .ZN(s_sum_3_ ) );
  XOR2_X1 U16 ( .A(d[3]), .B(s_regPipe[3]), .Z(c_regIn[3]) );
  XOR2_X1 U17 ( .A(d[2]), .B(s_regPipe[2]), .Z(c_regIn[2]) );
  XOR2_X1 U18 ( .A(d[1]), .B(s_regPipe[1]), .Z(c_regIn[1]) );
  XOR2_X1 U19 ( .A(d[0]), .B(s_regPipe[0]), .Z(c_regIn[0]) );
  XNOR2_X1 hpc2_U71  ( .A(hpc2_n52 ), .B(hpc2_n51 ), .ZN(d[0]) );
  XNOR2_X1 hpc2_U70  ( .A(hpc2_p_0_pipe_out_0__1_ ), .B(hpc2_p_1_out_0__3_ ), .ZN(hpc2_n51 ) );
  XOR2_X1 hpc2_U69  ( .A(hpc2_n50 ), .B(hpc2_p_1_out_0__2_ ), .Z(hpc2_n52 ) );
  XNOR2_X1 hpc2_U68  ( .A(hpc2_n49 ), .B(hpc2_n48 ), .ZN(hpc2_n50 ) );
  XNOR2_X1 hpc2_U67  ( .A(hpc2_p_1_out_0__1_ ), .B(hpc2_p_0_pipe_out_0__2_ ), .ZN(hpc2_n48 ) );
  XOR2_X1 hpc2_U66  ( .A(hpc2_p_0_pipe_out_0__3_ ), .B(hpc2_z_0__0_ ), .Z(
        hpc2_n49 ) );
  XNOR2_X1 hpc2_U65  ( .A(hpc2_n47 ), .B(hpc2_n46 ), .ZN(d[1]) );
  XNOR2_X1 hpc2_U64  ( .A(hpc2_p_0_pipe_out_1__0_ ), .B(hpc2_p_1_out_1__3_ ), .ZN(hpc2_n46 ) );
  XOR2_X1 hpc2_U63  ( .A(hpc2_n45 ), .B(hpc2_p_1_out_1__2_ ), .Z(hpc2_n47 ) );
  XNOR2_X1 hpc2_U62  ( .A(hpc2_n44 ), .B(hpc2_n43 ), .ZN(hpc2_n45 ) );
  XNOR2_X1 hpc2_U61  ( .A(hpc2_p_1_out_1__0_ ), .B(hpc2_p_0_pipe_out_1__2_ ), .ZN(hpc2_n43 ) );
  XOR2_X1 hpc2_U60  ( .A(hpc2_p_0_pipe_out_1__3_ ), .B(hpc2_z_1__1_ ), .Z(
        hpc2_n44 ) );
  XNOR2_X1 hpc2_U59  ( .A(hpc2_n42 ), .B(hpc2_n41 ), .ZN(d[2]) );
  XNOR2_X1 hpc2_U58  ( .A(hpc2_p_0_pipe_out_2__0_ ), .B(hpc2_p_1_out_2__3_ ), .ZN(hpc2_n41 ) );
  XOR2_X1 hpc2_U57  ( .A(hpc2_n40 ), .B(hpc2_p_1_out_2__1_ ), .Z(hpc2_n42 ) );
  XNOR2_X1 hpc2_U56  ( .A(hpc2_n39 ), .B(hpc2_n38 ), .ZN(hpc2_n40 ) );
  XNOR2_X1 hpc2_U55  ( .A(hpc2_p_1_out_2__0_ ), .B(hpc2_p_0_pipe_out_2__1_ ), .ZN(hpc2_n38 ) );
  XOR2_X1 hpc2_U54  ( .A(hpc2_p_0_pipe_out_2__3_ ), .B(hpc2_z_2__2_ ), .Z(
        hpc2_n39 ) );
  XNOR2_X1 hpc2_U53  ( .A(hpc2_n37 ), .B(hpc2_n36 ), .ZN(d[3]) );
  XNOR2_X1 hpc2_U52  ( .A(hpc2_p_0_pipe_out_3__0_ ), .B(hpc2_p_1_out_3__2_ ), .ZN(hpc2_n36 ) );
  XOR2_X1 hpc2_U51  ( .A(hpc2_n35 ), .B(hpc2_p_1_out_3__1_ ), .Z(hpc2_n37 ) );
  XNOR2_X1 hpc2_U50  ( .A(hpc2_n34 ), .B(hpc2_n33 ), .ZN(hpc2_n35 ) );
  XNOR2_X1 hpc2_U49  ( .A(hpc2_p_1_out_3__0_ ), .B(hpc2_p_0_pipe_out_3__1_ ), .ZN(hpc2_n33 ) );
  XOR2_X1 hpc2_U48  ( .A(hpc2_p_0_pipe_out_3__2_ ), .B(hpc2_z_3__3_ ), .Z(
        hpc2_n34 ) );
  NOR2_X1 hpc2_U47  ( .A1(a[0]), .A2(hpc2_n32 ), .ZN(hpc2_p_0_in_0__1_ ) );
  NOR2_X1 hpc2_U46  ( .A1(a[0]), .A2(hpc2_n31 ), .ZN(hpc2_p_0_in_0__2_ ) );
  NOR2_X1 hpc2_U45  ( .A1(a[0]), .A2(hpc2_n30 ), .ZN(hpc2_p_0_in_0__3_ ) );
  NOR2_X1 hpc2_U44  ( .A1(a[1]), .A2(hpc2_n32 ), .ZN(hpc2_p_0_in_1__0_ ) );
  NOR2_X1 hpc2_U43  ( .A1(a[1]), .A2(hpc2_n29 ), .ZN(hpc2_p_0_in_1__2_ ) );
  NOR2_X1 hpc2_U42  ( .A1(a[1]), .A2(hpc2_n28 ), .ZN(hpc2_p_0_in_1__3_ ) );
  NOR2_X1 hpc2_U41  ( .A1(a[2]), .A2(hpc2_n31 ), .ZN(hpc2_p_0_in_2__0_ ) );
  NOR2_X1 hpc2_U40  ( .A1(a[2]), .A2(hpc2_n29 ), .ZN(hpc2_p_0_in_2__1_ ) );
  NOR2_X1 hpc2_U39  ( .A1(a[2]), .A2(hpc2_n27 ), .ZN(hpc2_p_0_in_2__3_ ) );
  NOR2_X1 hpc2_U38  ( .A1(a[3]), .A2(hpc2_n30 ), .ZN(hpc2_p_0_in_3__0_ ) );
  NOR2_X1 hpc2_U37  ( .A1(a[3]), .A2(hpc2_n28 ), .ZN(hpc2_p_0_in_3__1_ ) );
  NOR2_X1 hpc2_U36  ( .A1(a[3]), .A2(hpc2_n27 ), .ZN(hpc2_p_0_in_3__2_ ) );
  AND2_X1 hpc2_U35  ( .A1(hpc2_a_reg [0]), .A2(hpc2_s_out_0__1_ ), .ZN(
        hpc2_p_1_in_0__1_ ) );
  AND2_X1 hpc2_U34  ( .A1(hpc2_a_reg [0]), .A2(hpc2_s_out_0__2_ ), .ZN(
        hpc2_p_1_in_0__2_ ) );
  AND2_X1 hpc2_U33  ( .A1(hpc2_a_reg [0]), .A2(hpc2_s_out_0__3_ ), .ZN(
        hpc2_p_1_in_0__3_ ) );
  AND2_X1 hpc2_U32  ( .A1(hpc2_a_reg [1]), .A2(hpc2_s_out_1__0_ ), .ZN(
        hpc2_p_1_in_1__0_ ) );
  AND2_X1 hpc2_U31  ( .A1(hpc2_a_reg [1]), .A2(hpc2_s_out_1__2_ ), .ZN(
        hpc2_p_1_in_1__2_ ) );
  AND2_X1 hpc2_U30  ( .A1(hpc2_a_reg [1]), .A2(hpc2_s_out_1__3_ ), .ZN(
        hpc2_p_1_in_1__3_ ) );
  AND2_X1 hpc2_U29  ( .A1(hpc2_a_reg [2]), .A2(hpc2_s_out_2__0_ ), .ZN(
        hpc2_p_1_in_2__0_ ) );
  AND2_X1 hpc2_U28  ( .A1(hpc2_a_reg [2]), .A2(hpc2_s_out_2__1_ ), .ZN(
        hpc2_p_1_in_2__1_ ) );
  AND2_X1 hpc2_U27  ( .A1(hpc2_a_reg [2]), .A2(hpc2_s_out_2__3_ ), .ZN(
        hpc2_p_1_in_2__3_ ) );
  AND2_X1 hpc2_U26  ( .A1(hpc2_a_reg [3]), .A2(hpc2_s_out_3__0_ ), .ZN(
        hpc2_p_1_in_3__0_ ) );
  AND2_X1 hpc2_U25  ( .A1(hpc2_a_reg [3]), .A2(hpc2_s_out_3__1_ ), .ZN(
        hpc2_p_1_in_3__1_ ) );
  AND2_X1 hpc2_U24  ( .A1(hpc2_a_reg [3]), .A2(hpc2_s_out_3__2_ ), .ZN(
        hpc2_p_1_in_3__2_ ) );
  XNOR2_X1 hpc2_U23  ( .A(b[1]), .B(hpc2_n32 ), .ZN(hpc2_s_in_0__1_ ) );
  XNOR2_X1 hpc2_U22  ( .A(b[2]), .B(hpc2_n31 ), .ZN(hpc2_s_in_0__2_ ) );
  XNOR2_X1 hpc2_U21  ( .A(hpc2_n30 ), .B(b[3]), .ZN(hpc2_s_in_0__3_ ) );
  XNOR2_X1 hpc2_U20  ( .A(b[0]), .B(hpc2_n32 ), .ZN(hpc2_s_in_1__0_ ) );
  INV_X1 hpc2_U19  ( .A(r[3]), .ZN(hpc2_n32 ) );
  XNOR2_X1 hpc2_U18  ( .A(b[2]), .B(hpc2_n29 ), .ZN(hpc2_s_in_1__2_ ) );
  XNOR2_X1 hpc2_U17  ( .A(hpc2_n28 ), .B(b[3]), .ZN(hpc2_s_in_1__3_ ) );
  XNOR2_X1 hpc2_U16  ( .A(b[0]), .B(hpc2_n31 ), .ZN(hpc2_s_in_2__0_ ) );
  INV_X1 hpc2_U15  ( .A(r[4]), .ZN(hpc2_n31 ) );
  XNOR2_X1 hpc2_U14  ( .A(b[1]), .B(hpc2_n29 ), .ZN(hpc2_s_in_2__1_ ) );
  INV_X1 hpc2_U13  ( .A(r[6]), .ZN(hpc2_n29 ) );
  XNOR2_X1 hpc2_U12  ( .A(hpc2_n27 ), .B(b[3]), .ZN(hpc2_s_in_2__3_ ) );
  XNOR2_X1 hpc2_U11  ( .A(b[0]), .B(hpc2_n30 ), .ZN(hpc2_s_in_3__0_ ) );
  INV_X1 hpc2_U10  ( .A(r[5]), .ZN(hpc2_n30 ) );
  XNOR2_X1 hpc2_U9  ( .A(b[1]), .B(hpc2_n28 ), .ZN(hpc2_s_in_3__1_ ) );
  INV_X1 hpc2_U8  ( .A(r[7]), .ZN(hpc2_n28 ) );
  XNOR2_X1 hpc2_U7  ( .A(b[2]), .B(hpc2_n27 ), .ZN(hpc2_s_in_3__2_ ) );
  INV_X1 hpc2_U6  ( .A(r[8]), .ZN(hpc2_n27 ) );
  AND2_X1 hpc2_U5  ( .A1(b[0]), .A2(a[0]), .ZN(hpc2_mul [0]) );
  AND2_X1 hpc2_U4  ( .A1(b[1]), .A2(a[1]), .ZN(hpc2_mul [1]) );
  AND2_X1 hpc2_U3  ( .A1(b[2]), .A2(a[2]), .ZN(hpc2_mul [2]) );
  AND2_X1 hpc2_U2  ( .A1(b[3]), .A2(a[3]), .ZN(hpc2_mul [3]) );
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
  DFF_X1 hpc2_s_reg_0_3_s_current_state_reg  ( .D(hpc2_s_in_0__3_ ), .CK(clk), .Q(hpc2_s_out_0__3_ ) );
  DFF_X1 hpc2_p_0_reg_0_3_s_current_state_reg  ( .D(hpc2_p_0_in_0__3_ ), 
        .CK(clk), .Q(hpc2_p_0_out_0__3_ ) );
  DFF_X1 hpc2_p_1_reg_0_3_s_current_state_reg  ( .D(hpc2_p_1_in_0__3_ ), 
        .CK(clk), .Q(hpc2_p_1_out_0__3_ ) );
  DFF_X1 hpc2_p_0_pipe_0_3_s_current_state_reg  ( .D(hpc2_p_0_out_0__3_ ), 
        .CK(clk), .Q(hpc2_p_0_pipe_out_0__3_ ) );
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
  DFF_X1 hpc2_s_reg_1_3_s_current_state_reg  ( .D(hpc2_s_in_1__3_ ), .CK(clk), .Q(hpc2_s_out_1__3_ ) );
  DFF_X1 hpc2_p_0_reg_1_3_s_current_state_reg  ( .D(hpc2_p_0_in_1__3_ ), 
        .CK(clk), .Q(hpc2_p_0_out_1__3_ ) );
  DFF_X1 hpc2_p_1_reg_1_3_s_current_state_reg  ( .D(hpc2_p_1_in_1__3_ ), 
        .CK(clk), .Q(hpc2_p_1_out_1__3_ ) );
  DFF_X1 hpc2_p_0_pipe_1_3_s_current_state_reg  ( .D(hpc2_p_0_out_1__3_ ), 
        .CK(clk), .Q(hpc2_p_0_pipe_out_1__3_ ) );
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
  DFF_X1 hpc2_s_reg_2_3_s_current_state_reg  ( .D(hpc2_s_in_2__3_ ), .CK(clk), .Q(hpc2_s_out_2__3_ ) );
  DFF_X1 hpc2_p_0_reg_2_3_s_current_state_reg  ( .D(hpc2_p_0_in_2__3_ ), 
        .CK(clk), .Q(hpc2_p_0_out_2__3_ ) );
  DFF_X1 hpc2_p_1_reg_2_3_s_current_state_reg  ( .D(hpc2_p_1_in_2__3_ ), 
        .CK(clk), .Q(hpc2_p_1_out_2__3_ ) );
  DFF_X1 hpc2_p_0_pipe_2_3_s_current_state_reg  ( .D(hpc2_p_0_out_2__3_ ), 
        .CK(clk), .Q(hpc2_p_0_pipe_out_2__3_ ) );
  DFF_X1 hpc2_mul_pipe_s1_3_s_current_state_reg  ( .D(hpc2_mul [3]), .CK(clk), .Q(hpc2_mul_s1_out [3]) );
  DFF_X1 hpc2_mul_pipe_s2_3_s_current_state_reg  ( .D(hpc2_mul_s1_out [3]), 
        .CK(clk), .Q(hpc2_z_3__3_ ) );
  DFF_X1 hpc2_a_i_3_s_current_state_reg  ( .D(a[3]), .CK(clk), .Q(
        hpc2_a_reg [3]) );
  DFF_X1 hpc2_s_reg_3_0_s_current_state_reg  ( .D(hpc2_s_in_3__0_ ), .CK(clk), .Q(hpc2_s_out_3__0_ ) );
  DFF_X1 hpc2_p_0_reg_3_0_s_current_state_reg  ( .D(hpc2_p_0_in_3__0_ ), 
        .CK(clk), .Q(hpc2_p_0_out_3__0_ ) );
  DFF_X1 hpc2_p_1_reg_3_0_s_current_state_reg  ( .D(hpc2_p_1_in_3__0_ ), 
        .CK(clk), .Q(hpc2_p_1_out_3__0_ ) );
  DFF_X1 hpc2_p_0_pipe_3_0_s_current_state_reg  ( .D(hpc2_p_0_out_3__0_ ), 
        .CK(clk), .Q(hpc2_p_0_pipe_out_3__0_ ) );
  DFF_X1 hpc2_s_reg_3_1_s_current_state_reg  ( .D(hpc2_s_in_3__1_ ), .CK(clk), .Q(hpc2_s_out_3__1_ ) );
  DFF_X1 hpc2_p_0_reg_3_1_s_current_state_reg  ( .D(hpc2_p_0_in_3__1_ ), 
        .CK(clk), .Q(hpc2_p_0_out_3__1_ ) );
  DFF_X1 hpc2_p_1_reg_3_1_s_current_state_reg  ( .D(hpc2_p_1_in_3__1_ ), 
        .CK(clk), .Q(hpc2_p_1_out_3__1_ ) );
  DFF_X1 hpc2_p_0_pipe_3_1_s_current_state_reg  ( .D(hpc2_p_0_out_3__1_ ), 
        .CK(clk), .Q(hpc2_p_0_pipe_out_3__1_ ) );
  DFF_X1 hpc2_s_reg_3_2_s_current_state_reg  ( .D(hpc2_s_in_3__2_ ), .CK(clk), .Q(hpc2_s_out_3__2_ ) );
  DFF_X1 hpc2_p_0_reg_3_2_s_current_state_reg  ( .D(hpc2_p_0_in_3__2_ ), 
        .CK(clk), .Q(hpc2_p_0_out_3__2_ ) );
  DFF_X1 hpc2_p_1_reg_3_2_s_current_state_reg  ( .D(hpc2_p_1_in_3__2_ ), 
        .CK(clk), .Q(hpc2_p_1_out_3__2_ ) );
  DFF_X1 hpc2_p_0_pipe_3_2_s_current_state_reg  ( .D(hpc2_p_0_out_3__2_ ), 
        .CK(clk), .Q(hpc2_p_0_pipe_out_3__2_ ) );
  DFF_X1 s_reg_0_s_current_state_reg  ( .D(r[0]), .CK(clk), .Q(s_regPipe[0])
         );
  DFF_X1 c_reg_0_s_current_state_reg  ( .D(c_regIn[0]), .CK(clk), .Q(c[0]) );
  DFF_X1 s_reg_1_s_current_state_reg  ( .D(r[1]), .CK(clk), .Q(s_regPipe[1])
         );
  DFF_X1 c_reg_1_s_current_state_reg  ( .D(c_regIn[1]), .CK(clk), .Q(c[1]) );
  DFF_X1 s_reg_2_s_current_state_reg  ( .D(r[2]), .CK(clk), .Q(s_regPipe[2])
         );
  DFF_X1 c_reg_2_s_current_state_reg  ( .D(c_regIn[2]), .CK(clk), .Q(c[2]) );
  DFF_X1 s_reg_3_s_current_state_reg  ( .D(s_sum_3_ ), .CK(clk), .Q(
        s_regPipe[3]) );
  DFF_X1 c_reg_3_s_current_state_reg  ( .D(c_regIn[3]), .CK(clk), .Q(c[3]) );
endmodule

