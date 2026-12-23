in 0 0_0 # a0
in 1 0_1 # a1
in 2 1_0 # b0
in 3 1_1 # b1
in 4 2_0 # c0
in 5 2_1 # c1
in 6 3_0 # d0
in 7 3_1 # d1
ref 8 # rho_a
ref 9 # rho_b
ref 10 # rho_c
ref 11 # rho_d
ref 12 # r_x
ref 13 # r_y
xor 0 8 # ahat0
reg 14 10_0 # Reg(A.a share0)
xor 1 8 # ahat1
reg 16 10_1 # Reg(A.a share1)
xor 2 9 # bhat0
reg 18 11_0 # Reg(A.b share0)
xor 3 9 # bhat1
reg 20 11_1 # Reg(A.b share1)
xor 4 10 # chat0
reg 22 12_0 # Reg(B.c share0)
xor 5 10 # chat1
reg 24 12_1 # Reg(B.c share1)
xor 6 11 # dhat0
reg 26 13_0 # Reg(B.d share0)
xor 7 11 # dhat1
reg 28 13_1 # Reg(B.d share1)
and 15 23 # D00 ac
and 19 27 # D00 bd
and 15 27 # D00 ad
and 19 23 # D00 bc
xor 30 31
xor 34 32 # D00 x
xor 30 31
xor 36 33 # D00 y
and 15 25 # D01 ac
and 19 29 # D01 bd
and 15 29 # D01 ad
and 19 25 # D01 bc
xor 38 39
xor 42 40 # D01 x
xor 38 39
xor 44 41 # D01 y
and 17 23 # D10 ac
and 21 27 # D10 bd
and 17 27 # D10 ad
and 21 23 # D10 bc
xor 46 47
xor 50 48 # D10 x
xor 46 47
xor 52 49 # D10 y
and 17 25 # D11 ac
and 21 29 # D11 bd
and 17 29 # D11 ad
and 21 25 # D11 bc
xor 54 55
xor 58 56 # D11 x
xor 54 55
xor 60 57 # D11 y
reg 35 20_0 # Reg(D00.x)
reg 37 21_0 # Reg(D00.y)
xor 43 12 # D01.x+r_x
reg 64 20_1 # Reg(D01.x+r_x)
xor 45 13 # D01.y+r_y
reg 66 21_1 # Reg(D01.y+r_y)
xor 51 12 # D10.x+r_x
reg 68 20_2 # Reg(D10.x+r_x)
xor 53 13 # D10.y+r_y
reg 70 21_2 # Reg(D10.y+r_y)
reg 59 20_3 # Reg(D11.x)
reg 61 21_3 # Reg(D11.y)
xor 62 65 # AB.x share0
xor 69 72 # AB.x share1
xor 63 67 # AB.y share0
xor 71 73 # AB.y share1
out 15 0_0 # A.a share0
out 17 0_1 # A.a share1
out 19 1_0 # A.b share0
out 21 1_1 # A.b share1
out 23 2_0 # B.c share0
out 25 2_1 # B.c share1
out 27 3_0 # B.d share0
out 29 3_1 # B.d share1
out 74 4_0 # AB.x share0
out 75 4_1 # AB.x share1
out 76 5_0 # AB.y share0
out 77 5_1 # AB.y share1
