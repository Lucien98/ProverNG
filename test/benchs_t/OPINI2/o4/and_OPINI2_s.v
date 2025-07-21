

module and_OPINI2 ( a, b, r, clk, c );
(* SILVER="0_[4:0]" *)  input [4:0] a;
(* SILVER="1_[4:0]" *)  input [4:0] b;
(* SILVER="refresh" *)  input [13:0] r;
(* SILVER="0_[4:0]" *)  output [4:0] c;
(* SILVER="clock" *)  input clk;
  wire   s_sum_4_ , n7, n8, hpc2_n90 , hpc2_n89 , hpc2_n88 , hpc2_n87 ,
         hpc2_n86 , hpc2_n85 , hpc2_n84 , hpc2_n83 , hpc2_n82 ,
         hpc2_n81 , hpc2_n80 , hpc2_n79 , hpc2_n78 , hpc2_n77 ,
         hpc2_n76 , hpc2_n75 , hpc2_n74 , hpc2_n73 , hpc2_n72 ,
         hpc2_n71 , hpc2_n70 , hpc2_n69 , hpc2_n68 , hpc2_n67 ,
         hpc2_n66 , hpc2_n65 , hpc2_n64 , hpc2_n63 , hpc2_n62 ,
         hpc2_n61 , hpc2_n60 , hpc2_n59 , hpc2_n58 , hpc2_n57 ,
         hpc2_n56 , hpc2_n55 , hpc2_n54 , hpc2_n53 , hpc2_n52 ,
         hpc2_n51 , hpc2_n50 , hpc2_n49 , hpc2_n48 , hpc2_n47 ,
         hpc2_n46 , hpc2_p_0_out_0__1_ , hpc2_p_0_out_0__2_ ,
         hpc2_p_0_out_0__3_ , hpc2_p_0_out_0__4_ , hpc2_p_0_out_1__0_ ,
         hpc2_p_0_out_1__2_ , hpc2_p_0_out_1__3_ , hpc2_p_0_out_1__4_ ,
         hpc2_p_0_out_2__0_ , hpc2_p_0_out_2__1_ , hpc2_p_0_out_2__3_ ,
         hpc2_p_0_out_2__4_ , hpc2_p_0_out_3__0_ , hpc2_p_0_out_3__1_ ,
         hpc2_p_0_out_3__2_ , hpc2_p_0_out_3__4_ , hpc2_p_0_out_4__0_ ,
         hpc2_p_0_out_4__1_ , hpc2_p_0_out_4__2_ , hpc2_p_0_out_4__3_ ,
         hpc2_p_1_out_0__1_ , hpc2_p_1_out_0__2_ , hpc2_p_1_out_0__3_ ,
         hpc2_p_1_out_0__4_ , hpc2_p_1_out_1__0_ , hpc2_p_1_out_1__2_ ,
         hpc2_p_1_out_1__3_ , hpc2_p_1_out_1__4_ , hpc2_p_1_out_2__0_ ,
         hpc2_p_1_out_2__1_ , hpc2_p_1_out_2__3_ , hpc2_p_1_out_2__4_ ,
         hpc2_p_1_out_3__0_ , hpc2_p_1_out_3__1_ , hpc2_p_1_out_3__2_ ,
         hpc2_p_1_out_3__4_ , hpc2_p_1_out_4__0_ , hpc2_p_1_out_4__1_ ,
         hpc2_p_1_out_4__2_ , hpc2_p_1_out_4__3_ , hpc2_p_0_pipe_out_0__1_ ,
         hpc2_p_0_pipe_out_0__2_ , hpc2_p_0_pipe_out_0__3_ ,
         hpc2_p_0_pipe_out_0__4_ , hpc2_p_0_pipe_out_1__0_ ,
         hpc2_p_0_pipe_out_1__2_ , hpc2_p_0_pipe_out_1__3_ ,
         hpc2_p_0_pipe_out_1__4_ , hpc2_p_0_pipe_out_2__0_ ,
         hpc2_p_0_pipe_out_2__1_ , hpc2_p_0_pipe_out_2__3_ ,
         hpc2_p_0_pipe_out_2__4_ , hpc2_p_0_pipe_out_3__0_ ,
         hpc2_p_0_pipe_out_3__1_ , hpc2_p_0_pipe_out_3__2_ ,
         hpc2_p_0_pipe_out_3__4_ , hpc2_p_0_pipe_out_4__0_ ,
         hpc2_p_0_pipe_out_4__1_ , hpc2_p_0_pipe_out_4__2_ ,
         hpc2_p_0_pipe_out_4__3_ , hpc2_p_1_in_0__1_ , hpc2_p_1_in_0__2_ ,
         hpc2_p_1_in_0__3_ , hpc2_p_1_in_0__4_ , hpc2_p_1_in_1__0_ ,
         hpc2_p_1_in_1__2_ , hpc2_p_1_in_1__3_ , hpc2_p_1_in_1__4_ ,
         hpc2_p_1_in_2__0_ , hpc2_p_1_in_2__1_ , hpc2_p_1_in_2__3_ ,
         hpc2_p_1_in_2__4_ , hpc2_p_1_in_3__0_ , hpc2_p_1_in_3__1_ ,
         hpc2_p_1_in_3__2_ , hpc2_p_1_in_3__4_ , hpc2_p_1_in_4__0_ ,
         hpc2_p_1_in_4__1_ , hpc2_p_1_in_4__2_ , hpc2_p_1_in_4__3_ ,
         hpc2_s_out_0__1_ , hpc2_s_out_0__2_ , hpc2_s_out_0__3_ ,
         hpc2_s_out_0__4_ , hpc2_s_out_1__0_ , hpc2_s_out_1__2_ ,
         hpc2_s_out_1__3_ , hpc2_s_out_1__4_ , hpc2_s_out_2__0_ ,
         hpc2_s_out_2__1_ , hpc2_s_out_2__3_ , hpc2_s_out_2__4_ ,
         hpc2_s_out_3__0_ , hpc2_s_out_3__1_ , hpc2_s_out_3__2_ ,
         hpc2_s_out_3__4_ , hpc2_s_out_4__0_ , hpc2_s_out_4__1_ ,
         hpc2_s_out_4__2_ , hpc2_s_out_4__3_ , hpc2_p_0_in_0__1_ ,
         hpc2_p_0_in_0__2_ , hpc2_p_0_in_0__3_ , hpc2_p_0_in_0__4_ ,
         hpc2_p_0_in_1__0_ , hpc2_p_0_in_1__2_ , hpc2_p_0_in_1__3_ ,
         hpc2_p_0_in_1__4_ , hpc2_p_0_in_2__0_ , hpc2_p_0_in_2__1_ ,
         hpc2_p_0_in_2__3_ , hpc2_p_0_in_2__4_ , hpc2_p_0_in_3__0_ ,
         hpc2_p_0_in_3__1_ , hpc2_p_0_in_3__2_ , hpc2_p_0_in_3__4_ ,
         hpc2_p_0_in_4__0_ , hpc2_p_0_in_4__1_ , hpc2_p_0_in_4__2_ ,
         hpc2_p_0_in_4__3_ , hpc2_s_in_0__1_ , hpc2_s_in_0__2_ ,
         hpc2_s_in_0__3_ , hpc2_s_in_0__4_ , hpc2_s_in_1__0_ ,
         hpc2_s_in_1__2_ , hpc2_s_in_1__3_ , hpc2_s_in_1__4_ ,
         hpc2_s_in_2__0_ , hpc2_s_in_2__1_ , hpc2_s_in_2__3_ ,
         hpc2_s_in_2__4_ , hpc2_s_in_3__0_ , hpc2_s_in_3__1_ ,
         hpc2_s_in_3__2_ , hpc2_s_in_3__4_ , hpc2_s_in_4__0_ ,
         hpc2_s_in_4__1_ , hpc2_s_in_4__2_ , hpc2_s_in_4__3_ ,
         hpc2_z_4__4_ , hpc2_z_3__3_ , hpc2_z_2__2_ , hpc2_z_1__1_ ,
         hpc2_z_0__0_ ;
  wire   [4:0] d;
  wire   [4:0] s_regPipe;
  wire   [4:0] c_regIn;
  wire   [4:0] hpc2_a_reg ;
  wire   [4:0] hpc2_mul_s1_out ;
  wire   [4:0] hpc2_mul ;

  XOR2_X1 U18 ( .A(r[2]), .B(r[3]), .Z(n8) );
  XNOR2_X1 U19 ( .A(r[1]), .B(r[0]), .ZN(n7) );
  XNOR2_X1 U20 ( .A(n8), .B(n7), .ZN(s_sum_4_ ) );
  XOR2_X1 U21 ( .A(d[4]), .B(s_regPipe[4]), .Z(c_regIn[4]) );
  XOR2_X1 U22 ( .A(d[3]), .B(s_regPipe[3]), .Z(c_regIn[3]) );
  XOR2_X1 U23 ( .A(d[2]), .B(s_regPipe[2]), .Z(c_regIn[2]) );
  XOR2_X1 U24 ( .A(d[1]), .B(s_regPipe[1]), .Z(c_regIn[1]) );
  XOR2_X1 U25 ( .A(d[0]), .B(s_regPipe[0]), .Z(c_regIn[0]) );
  XNOR2_X1 hpc2_U116  ( .A(hpc2_n90 ), .B(hpc2_n89 ), .ZN(d[0]) );
  XNOR2_X1 hpc2_U115  ( .A(hpc2_n88 ), .B(hpc2_n87 ), .ZN(hpc2_n89 ) );
  XNOR2_X1 hpc2_U114  ( .A(hpc2_p_0_pipe_out_0__1_ ), .B(
        hpc2_p_0_pipe_out_0__3_ ), .ZN(hpc2_n87 ) );
  XOR2_X1 hpc2_U113  ( .A(hpc2_n86 ), .B(hpc2_p_0_pipe_out_0__4_ ), .Z(
        hpc2_n88 ) );
  XNOR2_X1 hpc2_U112  ( .A(hpc2_n85 ), .B(hpc2_n84 ), .ZN(hpc2_n86 ) );
  XNOR2_X1 hpc2_U111  ( .A(hpc2_p_0_pipe_out_0__2_ ), .B(
        hpc2_p_1_out_0__2_ ), .ZN(hpc2_n84 ) );
  XOR2_X1 hpc2_U110  ( .A(hpc2_p_1_out_0__1_ ), .B(hpc2_p_1_out_0__4_ ), 
        .Z(hpc2_n85 ) );
  XNOR2_X1 hpc2_U109  ( .A(hpc2_p_1_out_0__3_ ), .B(hpc2_z_0__0_ ), .ZN(
        hpc2_n90 ) );
  XNOR2_X1 hpc2_U108  ( .A(hpc2_n83 ), .B(hpc2_n82 ), .ZN(d[1]) );
  XNOR2_X1 hpc2_U107  ( .A(hpc2_n81 ), .B(hpc2_n80 ), .ZN(hpc2_n82 ) );
  XNOR2_X1 hpc2_U106  ( .A(hpc2_p_0_pipe_out_1__0_ ), .B(
        hpc2_p_0_pipe_out_1__3_ ), .ZN(hpc2_n80 ) );
  XOR2_X1 hpc2_U105  ( .A(hpc2_n79 ), .B(hpc2_p_0_pipe_out_1__4_ ), .Z(
        hpc2_n81 ) );
  XNOR2_X1 hpc2_U104  ( .A(hpc2_n78 ), .B(hpc2_n77 ), .ZN(hpc2_n79 ) );
  XNOR2_X1 hpc2_U103  ( .A(hpc2_p_0_pipe_out_1__2_ ), .B(
        hpc2_p_1_out_1__2_ ), .ZN(hpc2_n77 ) );
  XOR2_X1 hpc2_U102  ( .A(hpc2_p_1_out_1__0_ ), .B(hpc2_p_1_out_1__4_ ), 
        .Z(hpc2_n78 ) );
  XNOR2_X1 hpc2_U101  ( .A(hpc2_p_1_out_1__3_ ), .B(hpc2_z_1__1_ ), .ZN(
        hpc2_n83 ) );
  XNOR2_X1 hpc2_U100  ( .A(hpc2_n76 ), .B(hpc2_n75 ), .ZN(d[2]) );
  XNOR2_X1 hpc2_U99  ( .A(hpc2_n74 ), .B(hpc2_n73 ), .ZN(hpc2_n75 ) );
  XNOR2_X1 hpc2_U98  ( .A(hpc2_p_0_pipe_out_2__0_ ), .B(
        hpc2_p_0_pipe_out_2__3_ ), .ZN(hpc2_n73 ) );
  XOR2_X1 hpc2_U97  ( .A(hpc2_n72 ), .B(hpc2_p_0_pipe_out_2__4_ ), .Z(
        hpc2_n74 ) );
  XNOR2_X1 hpc2_U96  ( .A(hpc2_n71 ), .B(hpc2_n70 ), .ZN(hpc2_n72 ) );
  XNOR2_X1 hpc2_U95  ( .A(hpc2_p_0_pipe_out_2__1_ ), .B(hpc2_p_1_out_2__1_ ), .ZN(hpc2_n70 ) );
  XOR2_X1 hpc2_U94  ( .A(hpc2_p_1_out_2__0_ ), .B(hpc2_p_1_out_2__4_ ), .Z(
        hpc2_n71 ) );
  XNOR2_X1 hpc2_U93  ( .A(hpc2_p_1_out_2__3_ ), .B(hpc2_z_2__2_ ), .ZN(
        hpc2_n76 ) );
  XNOR2_X1 hpc2_U92  ( .A(hpc2_n69 ), .B(hpc2_n68 ), .ZN(d[3]) );
  XNOR2_X1 hpc2_U91  ( .A(hpc2_n67 ), .B(hpc2_n66 ), .ZN(hpc2_n68 ) );
  XNOR2_X1 hpc2_U90  ( .A(hpc2_p_0_pipe_out_3__0_ ), .B(
        hpc2_p_0_pipe_out_3__2_ ), .ZN(hpc2_n66 ) );
  XOR2_X1 hpc2_U89  ( .A(hpc2_n65 ), .B(hpc2_p_0_pipe_out_3__4_ ), .Z(
        hpc2_n67 ) );
  XNOR2_X1 hpc2_U88  ( .A(hpc2_n64 ), .B(hpc2_n63 ), .ZN(hpc2_n65 ) );
  XNOR2_X1 hpc2_U87  ( .A(hpc2_p_0_pipe_out_3__1_ ), .B(hpc2_p_1_out_3__1_ ), .ZN(hpc2_n63 ) );
  XOR2_X1 hpc2_U86  ( .A(hpc2_p_1_out_3__0_ ), .B(hpc2_p_1_out_3__4_ ), .Z(
        hpc2_n64 ) );
  XNOR2_X1 hpc2_U85  ( .A(hpc2_p_1_out_3__2_ ), .B(hpc2_z_3__3_ ), .ZN(
        hpc2_n69 ) );
  XNOR2_X1 hpc2_U84  ( .A(hpc2_n62 ), .B(hpc2_n61 ), .ZN(d[4]) );
  XNOR2_X1 hpc2_U83  ( .A(hpc2_n60 ), .B(hpc2_n59 ), .ZN(hpc2_n61 ) );
  XNOR2_X1 hpc2_U82  ( .A(hpc2_p_0_pipe_out_4__1_ ), .B(
        hpc2_p_0_pipe_out_4__3_ ), .ZN(hpc2_n59 ) );
  XOR2_X1 hpc2_U81  ( .A(hpc2_n58 ), .B(hpc2_z_4__4_ ), .Z(hpc2_n60 ) );
  XNOR2_X1 hpc2_U80  ( .A(hpc2_n57 ), .B(hpc2_n56 ), .ZN(hpc2_n58 ) );
  XNOR2_X1 hpc2_U79  ( .A(hpc2_p_1_out_4__2_ ), .B(hpc2_p_0_pipe_out_4__0_ ), .ZN(hpc2_n56 ) );
  XOR2_X1 hpc2_U78  ( .A(hpc2_p_0_pipe_out_4__2_ ), .B(hpc2_p_1_out_4__0_ ), 
        .Z(hpc2_n57 ) );
  XNOR2_X1 hpc2_U77  ( .A(hpc2_p_1_out_4__3_ ), .B(hpc2_p_1_out_4__1_ ), 
        .ZN(hpc2_n62 ) );
  NOR2_X1 hpc2_U76  ( .A1(a[0]), .A2(hpc2_n55 ), .ZN(hpc2_p_0_in_0__1_ ) );
  NOR2_X1 hpc2_U75  ( .A1(a[0]), .A2(hpc2_n54 ), .ZN(hpc2_p_0_in_0__2_ ) );
  NOR2_X1 hpc2_U74  ( .A1(a[0]), .A2(hpc2_n53 ), .ZN(hpc2_p_0_in_0__3_ ) );
  NOR2_X1 hpc2_U73  ( .A1(a[0]), .A2(hpc2_n52 ), .ZN(hpc2_p_0_in_0__4_ ) );
  NOR2_X1 hpc2_U72  ( .A1(a[1]), .A2(hpc2_n55 ), .ZN(hpc2_p_0_in_1__0_ ) );
  NOR2_X1 hpc2_U71  ( .A1(a[1]), .A2(hpc2_n51 ), .ZN(hpc2_p_0_in_1__2_ ) );
  NOR2_X1 hpc2_U70  ( .A1(a[1]), .A2(hpc2_n50 ), .ZN(hpc2_p_0_in_1__3_ ) );
  NOR2_X1 hpc2_U69  ( .A1(a[1]), .A2(hpc2_n49 ), .ZN(hpc2_p_0_in_1__4_ ) );
  NOR2_X1 hpc2_U68  ( .A1(a[2]), .A2(hpc2_n54 ), .ZN(hpc2_p_0_in_2__0_ ) );
  NOR2_X1 hpc2_U67  ( .A1(a[2]), .A2(hpc2_n51 ), .ZN(hpc2_p_0_in_2__1_ ) );
  NOR2_X1 hpc2_U66  ( .A1(a[2]), .A2(hpc2_n48 ), .ZN(hpc2_p_0_in_2__3_ ) );
  NOR2_X1 hpc2_U65  ( .A1(a[2]), .A2(hpc2_n47 ), .ZN(hpc2_p_0_in_2__4_ ) );
  NOR2_X1 hpc2_U64  ( .A1(a[3]), .A2(hpc2_n53 ), .ZN(hpc2_p_0_in_3__0_ ) );
  NOR2_X1 hpc2_U63  ( .A1(a[3]), .A2(hpc2_n50 ), .ZN(hpc2_p_0_in_3__1_ ) );
  NOR2_X1 hpc2_U62  ( .A1(a[3]), .A2(hpc2_n48 ), .ZN(hpc2_p_0_in_3__2_ ) );
  NOR2_X1 hpc2_U61  ( .A1(a[3]), .A2(hpc2_n46 ), .ZN(hpc2_p_0_in_3__4_ ) );
  NOR2_X1 hpc2_U60  ( .A1(a[4]), .A2(hpc2_n52 ), .ZN(hpc2_p_0_in_4__0_ ) );
  NOR2_X1 hpc2_U59  ( .A1(a[4]), .A2(hpc2_n49 ), .ZN(hpc2_p_0_in_4__1_ ) );
  NOR2_X1 hpc2_U58  ( .A1(a[4]), .A2(hpc2_n47 ), .ZN(hpc2_p_0_in_4__2_ ) );
  NOR2_X1 hpc2_U57  ( .A1(a[4]), .A2(hpc2_n46 ), .ZN(hpc2_p_0_in_4__3_ ) );
  AND2_X1 hpc2_U56  ( .A1(hpc2_a_reg [0]), .A2(hpc2_s_out_0__1_ ), .ZN(
        hpc2_p_1_in_0__1_ ) );
  AND2_X1 hpc2_U55  ( .A1(hpc2_a_reg [0]), .A2(hpc2_s_out_0__2_ ), .ZN(
        hpc2_p_1_in_0__2_ ) );
  AND2_X1 hpc2_U54  ( .A1(hpc2_a_reg [0]), .A2(hpc2_s_out_0__3_ ), .ZN(
        hpc2_p_1_in_0__3_ ) );
  AND2_X1 hpc2_U53  ( .A1(hpc2_a_reg [0]), .A2(hpc2_s_out_0__4_ ), .ZN(
        hpc2_p_1_in_0__4_ ) );
  AND2_X1 hpc2_U52  ( .A1(hpc2_a_reg [1]), .A2(hpc2_s_out_1__0_ ), .ZN(
        hpc2_p_1_in_1__0_ ) );
  AND2_X1 hpc2_U51  ( .A1(hpc2_a_reg [1]), .A2(hpc2_s_out_1__2_ ), .ZN(
        hpc2_p_1_in_1__2_ ) );
  AND2_X1 hpc2_U50  ( .A1(hpc2_a_reg [1]), .A2(hpc2_s_out_1__3_ ), .ZN(
        hpc2_p_1_in_1__3_ ) );
  AND2_X1 hpc2_U49  ( .A1(hpc2_a_reg [1]), .A2(hpc2_s_out_1__4_ ), .ZN(
        hpc2_p_1_in_1__4_ ) );
  AND2_X1 hpc2_U48  ( .A1(hpc2_a_reg [2]), .A2(hpc2_s_out_2__0_ ), .ZN(
        hpc2_p_1_in_2__0_ ) );
  AND2_X1 hpc2_U47  ( .A1(hpc2_a_reg [2]), .A2(hpc2_s_out_2__1_ ), .ZN(
        hpc2_p_1_in_2__1_ ) );
  AND2_X1 hpc2_U46  ( .A1(hpc2_a_reg [2]), .A2(hpc2_s_out_2__3_ ), .ZN(
        hpc2_p_1_in_2__3_ ) );
  AND2_X1 hpc2_U45  ( .A1(hpc2_a_reg [2]), .A2(hpc2_s_out_2__4_ ), .ZN(
        hpc2_p_1_in_2__4_ ) );
  AND2_X1 hpc2_U44  ( .A1(hpc2_a_reg [3]), .A2(hpc2_s_out_3__0_ ), .ZN(
        hpc2_p_1_in_3__0_ ) );
  AND2_X1 hpc2_U43  ( .A1(hpc2_a_reg [3]), .A2(hpc2_s_out_3__1_ ), .ZN(
        hpc2_p_1_in_3__1_ ) );
  AND2_X1 hpc2_U42  ( .A1(hpc2_a_reg [3]), .A2(hpc2_s_out_3__2_ ), .ZN(
        hpc2_p_1_in_3__2_ ) );
  AND2_X1 hpc2_U41  ( .A1(hpc2_a_reg [3]), .A2(hpc2_s_out_3__4_ ), .ZN(
        hpc2_p_1_in_3__4_ ) );
  AND2_X1 hpc2_U40  ( .A1(hpc2_a_reg [4]), .A2(hpc2_s_out_4__0_ ), .ZN(
        hpc2_p_1_in_4__0_ ) );
  AND2_X1 hpc2_U39  ( .A1(hpc2_a_reg [4]), .A2(hpc2_s_out_4__1_ ), .ZN(
        hpc2_p_1_in_4__1_ ) );
  AND2_X1 hpc2_U38  ( .A1(hpc2_a_reg [4]), .A2(hpc2_s_out_4__2_ ), .ZN(
        hpc2_p_1_in_4__2_ ) );
  AND2_X1 hpc2_U37  ( .A1(hpc2_a_reg [4]), .A2(hpc2_s_out_4__3_ ), .ZN(
        hpc2_p_1_in_4__3_ ) );
  XNOR2_X1 hpc2_U36  ( .A(b[1]), .B(hpc2_n55 ), .ZN(hpc2_s_in_0__1_ ) );
  XNOR2_X1 hpc2_U35  ( .A(b[2]), .B(hpc2_n54 ), .ZN(hpc2_s_in_0__2_ ) );
  XNOR2_X1 hpc2_U34  ( .A(b[3]), .B(hpc2_n53 ), .ZN(hpc2_s_in_0__3_ ) );
  XNOR2_X1 hpc2_U33  ( .A(hpc2_n52 ), .B(b[4]), .ZN(hpc2_s_in_0__4_ ) );
  XNOR2_X1 hpc2_U32  ( .A(b[0]), .B(hpc2_n55 ), .ZN(hpc2_s_in_1__0_ ) );
  INV_X1 hpc2_U31  ( .A(r[4]), .ZN(hpc2_n55 ) );
  XNOR2_X1 hpc2_U30  ( .A(b[2]), .B(hpc2_n51 ), .ZN(hpc2_s_in_1__2_ ) );
  XNOR2_X1 hpc2_U29  ( .A(b[3]), .B(hpc2_n50 ), .ZN(hpc2_s_in_1__3_ ) );
  XNOR2_X1 hpc2_U28  ( .A(hpc2_n49 ), .B(b[4]), .ZN(hpc2_s_in_1__4_ ) );
  XNOR2_X1 hpc2_U27  ( .A(b[0]), .B(hpc2_n54 ), .ZN(hpc2_s_in_2__0_ ) );
  INV_X1 hpc2_U26  ( .A(r[5]), .ZN(hpc2_n54 ) );
  XNOR2_X1 hpc2_U25  ( .A(b[1]), .B(hpc2_n51 ), .ZN(hpc2_s_in_2__1_ ) );
  INV_X1 hpc2_U24  ( .A(r[8]), .ZN(hpc2_n51 ) );
  XNOR2_X1 hpc2_U23  ( .A(b[3]), .B(hpc2_n48 ), .ZN(hpc2_s_in_2__3_ ) );
  XNOR2_X1 hpc2_U22  ( .A(hpc2_n47 ), .B(b[4]), .ZN(hpc2_s_in_2__4_ ) );
  XNOR2_X1 hpc2_U21  ( .A(b[0]), .B(hpc2_n53 ), .ZN(hpc2_s_in_3__0_ ) );
  INV_X1 hpc2_U20  ( .A(r[6]), .ZN(hpc2_n53 ) );
  XNOR2_X1 hpc2_U19  ( .A(b[1]), .B(hpc2_n50 ), .ZN(hpc2_s_in_3__1_ ) );
  INV_X1 hpc2_U18  ( .A(r[9]), .ZN(hpc2_n50 ) );
  XNOR2_X1 hpc2_U17  ( .A(b[2]), .B(hpc2_n48 ), .ZN(hpc2_s_in_3__2_ ) );
  INV_X1 hpc2_U16  ( .A(r[11]), .ZN(hpc2_n48 ) );
  XNOR2_X1 hpc2_U15  ( .A(hpc2_n46 ), .B(b[4]), .ZN(hpc2_s_in_3__4_ ) );
  XNOR2_X1 hpc2_U14  ( .A(b[0]), .B(hpc2_n52 ), .ZN(hpc2_s_in_4__0_ ) );
  INV_X1 hpc2_U13  ( .A(r[7]), .ZN(hpc2_n52 ) );
  XNOR2_X1 hpc2_U12  ( .A(b[1]), .B(hpc2_n49 ), .ZN(hpc2_s_in_4__1_ ) );
  INV_X1 hpc2_U11  ( .A(r[10]), .ZN(hpc2_n49 ) );
  XNOR2_X1 hpc2_U10  ( .A(b[2]), .B(hpc2_n47 ), .ZN(hpc2_s_in_4__2_ ) );
  INV_X1 hpc2_U9  ( .A(r[12]), .ZN(hpc2_n47 ) );
  XNOR2_X1 hpc2_U8  ( .A(b[3]), .B(hpc2_n46 ), .ZN(hpc2_s_in_4__3_ ) );
  INV_X1 hpc2_U7  ( .A(r[13]), .ZN(hpc2_n46 ) );
  AND2_X1 hpc2_U6  ( .A1(b[0]), .A2(a[0]), .ZN(hpc2_mul [0]) );
  AND2_X1 hpc2_U5  ( .A1(b[1]), .A2(a[1]), .ZN(hpc2_mul [1]) );
  AND2_X1 hpc2_U4  ( .A1(b[2]), .A2(a[2]), .ZN(hpc2_mul [2]) );
  AND2_X1 hpc2_U3  ( .A1(b[3]), .A2(a[3]), .ZN(hpc2_mul [3]) );
  AND2_X1 hpc2_U2  ( .A1(b[4]), .A2(a[4]), .ZN(hpc2_mul [4]) );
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
  DFF_X1 hpc2_s_reg_0_4_s_current_state_reg  ( .D(hpc2_s_in_0__4_ ), .CK(clk), .Q(hpc2_s_out_0__4_ ) );
  DFF_X1 hpc2_p_0_reg_0_4_s_current_state_reg  ( .D(hpc2_p_0_in_0__4_ ), 
        .CK(clk), .Q(hpc2_p_0_out_0__4_ ) );
  DFF_X1 hpc2_p_1_reg_0_4_s_current_state_reg  ( .D(hpc2_p_1_in_0__4_ ), 
        .CK(clk), .Q(hpc2_p_1_out_0__4_ ) );
  DFF_X1 hpc2_p_0_pipe_0_4_s_current_state_reg  ( .D(hpc2_p_0_out_0__4_ ), 
        .CK(clk), .Q(hpc2_p_0_pipe_out_0__4_ ) );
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
  DFF_X1 hpc2_s_reg_1_4_s_current_state_reg  ( .D(hpc2_s_in_1__4_ ), .CK(clk), .Q(hpc2_s_out_1__4_ ) );
  DFF_X1 hpc2_p_0_reg_1_4_s_current_state_reg  ( .D(hpc2_p_0_in_1__4_ ), 
        .CK(clk), .Q(hpc2_p_0_out_1__4_ ) );
  DFF_X1 hpc2_p_1_reg_1_4_s_current_state_reg  ( .D(hpc2_p_1_in_1__4_ ), 
        .CK(clk), .Q(hpc2_p_1_out_1__4_ ) );
  DFF_X1 hpc2_p_0_pipe_1_4_s_current_state_reg  ( .D(hpc2_p_0_out_1__4_ ), 
        .CK(clk), .Q(hpc2_p_0_pipe_out_1__4_ ) );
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
  DFF_X1 hpc2_s_reg_2_4_s_current_state_reg  ( .D(hpc2_s_in_2__4_ ), .CK(clk), .Q(hpc2_s_out_2__4_ ) );
  DFF_X1 hpc2_p_0_reg_2_4_s_current_state_reg  ( .D(hpc2_p_0_in_2__4_ ), 
        .CK(clk), .Q(hpc2_p_0_out_2__4_ ) );
  DFF_X1 hpc2_p_1_reg_2_4_s_current_state_reg  ( .D(hpc2_p_1_in_2__4_ ), 
        .CK(clk), .Q(hpc2_p_1_out_2__4_ ) );
  DFF_X1 hpc2_p_0_pipe_2_4_s_current_state_reg  ( .D(hpc2_p_0_out_2__4_ ), 
        .CK(clk), .Q(hpc2_p_0_pipe_out_2__4_ ) );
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
  DFF_X1 hpc2_s_reg_3_4_s_current_state_reg  ( .D(hpc2_s_in_3__4_ ), .CK(clk), .Q(hpc2_s_out_3__4_ ) );
  DFF_X1 hpc2_p_0_reg_3_4_s_current_state_reg  ( .D(hpc2_p_0_in_3__4_ ), 
        .CK(clk), .Q(hpc2_p_0_out_3__4_ ) );
  DFF_X1 hpc2_p_1_reg_3_4_s_current_state_reg  ( .D(hpc2_p_1_in_3__4_ ), 
        .CK(clk), .Q(hpc2_p_1_out_3__4_ ) );
  DFF_X1 hpc2_p_0_pipe_3_4_s_current_state_reg  ( .D(hpc2_p_0_out_3__4_ ), 
        .CK(clk), .Q(hpc2_p_0_pipe_out_3__4_ ) );
  DFF_X1 hpc2_mul_pipe_s1_4_s_current_state_reg  ( .D(hpc2_mul [4]), .CK(clk), .Q(hpc2_mul_s1_out [4]) );
  DFF_X1 hpc2_mul_pipe_s2_4_s_current_state_reg  ( .D(hpc2_mul_s1_out [4]), 
        .CK(clk), .Q(hpc2_z_4__4_ ) );
  DFF_X1 hpc2_a_i_4_s_current_state_reg  ( .D(a[4]), .CK(clk), .Q(
        hpc2_a_reg [4]) );
  DFF_X1 hpc2_s_reg_4_0_s_current_state_reg  ( .D(hpc2_s_in_4__0_ ), .CK(clk), .Q(hpc2_s_out_4__0_ ) );
  DFF_X1 hpc2_p_0_reg_4_0_s_current_state_reg  ( .D(hpc2_p_0_in_4__0_ ), 
        .CK(clk), .Q(hpc2_p_0_out_4__0_ ) );
  DFF_X1 hpc2_p_1_reg_4_0_s_current_state_reg  ( .D(hpc2_p_1_in_4__0_ ), 
        .CK(clk), .Q(hpc2_p_1_out_4__0_ ) );
  DFF_X1 hpc2_p_0_pipe_4_0_s_current_state_reg  ( .D(hpc2_p_0_out_4__0_ ), 
        .CK(clk), .Q(hpc2_p_0_pipe_out_4__0_ ) );
  DFF_X1 hpc2_s_reg_4_1_s_current_state_reg  ( .D(hpc2_s_in_4__1_ ), .CK(clk), .Q(hpc2_s_out_4__1_ ) );
  DFF_X1 hpc2_p_0_reg_4_1_s_current_state_reg  ( .D(hpc2_p_0_in_4__1_ ), 
        .CK(clk), .Q(hpc2_p_0_out_4__1_ ) );
  DFF_X1 hpc2_p_1_reg_4_1_s_current_state_reg  ( .D(hpc2_p_1_in_4__1_ ), 
        .CK(clk), .Q(hpc2_p_1_out_4__1_ ) );
  DFF_X1 hpc2_p_0_pipe_4_1_s_current_state_reg  ( .D(hpc2_p_0_out_4__1_ ), 
        .CK(clk), .Q(hpc2_p_0_pipe_out_4__1_ ) );
  DFF_X1 hpc2_s_reg_4_2_s_current_state_reg  ( .D(hpc2_s_in_4__2_ ), .CK(clk), .Q(hpc2_s_out_4__2_ ) );
  DFF_X1 hpc2_p_0_reg_4_2_s_current_state_reg  ( .D(hpc2_p_0_in_4__2_ ), 
        .CK(clk), .Q(hpc2_p_0_out_4__2_ ) );
  DFF_X1 hpc2_p_1_reg_4_2_s_current_state_reg  ( .D(hpc2_p_1_in_4__2_ ), 
        .CK(clk), .Q(hpc2_p_1_out_4__2_ ) );
  DFF_X1 hpc2_p_0_pipe_4_2_s_current_state_reg  ( .D(hpc2_p_0_out_4__2_ ), 
        .CK(clk), .Q(hpc2_p_0_pipe_out_4__2_ ) );
  DFF_X1 hpc2_s_reg_4_3_s_current_state_reg  ( .D(hpc2_s_in_4__3_ ), .CK(clk), .Q(hpc2_s_out_4__3_ ) );
  DFF_X1 hpc2_p_0_reg_4_3_s_current_state_reg  ( .D(hpc2_p_0_in_4__3_ ), 
        .CK(clk), .Q(hpc2_p_0_out_4__3_ ) );
  DFF_X1 hpc2_p_1_reg_4_3_s_current_state_reg  ( .D(hpc2_p_1_in_4__3_ ), 
        .CK(clk), .Q(hpc2_p_1_out_4__3_ ) );
  DFF_X1 hpc2_p_0_pipe_4_3_s_current_state_reg  ( .D(hpc2_p_0_out_4__3_ ), 
        .CK(clk), .Q(hpc2_p_0_pipe_out_4__3_ ) );
  DFF_X1 s_reg_0_s_current_state_reg  ( .D(r[0]), .CK(clk), .Q(s_regPipe[0])
         );
  DFF_X1 c_reg_0_s_current_state_reg  ( .D(c_regIn[0]), .CK(clk), .Q(c[0]) );
  DFF_X1 s_reg_1_s_current_state_reg  ( .D(r[1]), .CK(clk), .Q(s_regPipe[1])
         );
  DFF_X1 c_reg_1_s_current_state_reg  ( .D(c_regIn[1]), .CK(clk), .Q(c[1]) );
  DFF_X1 s_reg_2_s_current_state_reg  ( .D(r[2]), .CK(clk), .Q(s_regPipe[2])
         );
  DFF_X1 c_reg_2_s_current_state_reg  ( .D(c_regIn[2]), .CK(clk), .Q(c[2]) );
  DFF_X1 s_reg_3_s_current_state_reg  ( .D(r[3]), .CK(clk), .Q(s_regPipe[3])
         );
  DFF_X1 c_reg_3_s_current_state_reg  ( .D(c_regIn[3]), .CK(clk), .Q(c[3]) );
  DFF_X1 s_reg_4_s_current_state_reg  ( .D(s_sum_4_ ), .CK(clk), .Q(
        s_regPipe[4]) );
  DFF_X1 c_reg_4_s_current_state_reg  ( .D(c_regIn[4]), .CK(clk), .Q(c[4]) );
endmodule

