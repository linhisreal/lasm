main:
    li t0, 1000000
spin:
    addi t0, t0, -1
    bnez t0, spin
    li a0, 0
    ret
