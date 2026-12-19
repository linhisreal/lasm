main:
    li s0, 40
    li s1, 0
1:
    mv a0, s1
    call f
    addi s1, s1, 1
    blt s1, s0, 1b
    lw a0, 0(zero)
    ret
f:
    addi a0, a0, 1000
    ret
