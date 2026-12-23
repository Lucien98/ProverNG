in 0 0_0 # a[0]
in 1 0_1 # a[1]
in 2 1_0 # b[0]
in 3 1_1 # b[1]
ref 4 # r
ref 5 # R
ref 6 # R1
xor 2 4 # 7: b0+r
and 0 7 # 8: a0(b0+r)
and 3 6 # 9: b1R1
and 4 0 # 10: ra0
xor 10 5 # 11: ra0+R
xor 1 6 # 12: a1+R1
and 3 12 # 13: b1(a1+R1)
reg 8 0_0 # 14: Reg(a0(b0+r))
reg 9 0_1 # 15: Reg(b1R1)
reg 11 0_2 # 16: Reg(ra0+R)
reg 13 0_3 # 17: Reg(b1(a1+R1))
reg 5 0_4 # 18: Reg(R)
xor 14 15 # 19: Reg(a0(b0+r))+Reg(b1R1)
xor 19 16 # 20: x00
and 0 3 # 21: x01=a0b1
and 1 2 # 22: x10=a1b0
xor 17 18 # 23: x11=Reg(b1(a1+R1))+Reg(R)
reg 20 1_0 # 24: Reg(x00)
reg 21 1_1 # 25: Reg(x01)
reg 22 1_2 # 26: Reg(x10)
reg 23 1_3 # 27: Reg(x11)
xor 24 25 # 28: Reg(x00)+Reg(x01)
xor 26 27 # 29: Reg(x10)+Reg(x11)
out 28 0_0 # 30: c[0]
out 29 0_1 # 31: c[1]