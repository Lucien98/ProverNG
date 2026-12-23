in 0 0_0 # A0
in 1 0_1 # A1
in 2 1_0 # B0
in 3 1_1 # B1
xor 0 3 # A0 xor B1
reg 4 0_0 # robust probe frontier exposes A0 and B1
out 0 0_0 # Y0 = A0
out 1 0_1 # Y1 = A1
