in 0 0_0 # a0
in 1 0_1 # a1
in 2 0_2 # a2
in 3 1_0 # b0
in 4 1_1 # b1
in 5 1_2 # b2
ref 6 # r0
ref 7 # r1
ref 8 # s1
xor 6 7 # 9 r0+r1
xor 9 0 # 10
xor 10 1 # 11
xor 11 2 # 12 X2
xor 6 8 # 13 r0+s1
xor 13 3 # 14
xor 14 4 # 15
xor 15 5 # 16 Y2
out 6 0_0 # 17 X0
out 7 0_1 # 18 X1
out 12 0_2 # 19 X2
out 6 1_0 # 20 Y0
out 8 1_1 # 21 Y1
out 16 1_2 # 22 Y2
