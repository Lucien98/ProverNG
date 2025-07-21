in 0 0_1 # a[1]
in 1 0_0 # a[0]
in 2 1_1 # b[1]
in 3 1_0 # b[0]
ref 4 # r[0]
and 3 1 # U28
and 2 0 # U29
xor 3 4 # U30
xor 4 2 # U31
not 4 # U34
reg 1 # \a_i_0s_current_state_reg
reg 0 # \a_i_1s_current_state_reg
nor 0 9 # U35
nor 1 9 # U36
reg 5 # \mul_pipe_s1_0s_current_state_reg
reg 8 # \s_reg_0_1s_current_state_reg
reg 6 # \mul_pipe_s1_1s_current_state_reg
reg 7 # \s_reg_1_0s_current_state_reg
and 11 17 # U32
and 10 15 # U33
reg 14 # \mul_pipe_s2_0s_current_state_reg
reg 13 # \p_0_reg_0_1s_current_state_reg
reg 16 # \mul_pipe_s2_1s_current_state_reg
reg 12 # \p_0_reg_1_0s_current_state_reg
reg 19 # \p_1_reg_0_1s_current_state_reg
reg 21 # \p_0_pipe_0_1s_current_state_reg
reg 18 # \p_1_reg_1_0s_current_state_reg
reg 23 # \p_0_pipe_1_0s_current_state_reg
xnor 22 27 # U37
xnor 20 25 # U39
xnor 28 26 # U38
xnor 29 24 # U40
out 30 0_1 # c[1]
out 31 0_0 # c[0]
