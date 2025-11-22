# exit: 20
# Loops of 63, 64, 65 and 128 iterations land just before, on and after the loop budget.
main:
    li a0, 0
    li t0, 63
a:
    addi a0, a0, 1
    addi t0, t0, -1
    bnez t0, a
    li t0, 64
b:
    addi a0, a0, 1
    addi t0, t0, -1
    bnez t0, b
    li t0, 65
c:
    addi a0, a0, 1
    addi t0, t0, -1
    bnez t0, c
    li t0, 128
d:
    addi a0, a0, 1
    addi t0, t0, -1
    bnez t0, d
    addi a0, a0, -300
    ret
