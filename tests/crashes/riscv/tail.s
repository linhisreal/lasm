main:
    addi sp, sp, -16
    sw ra, 12(sp)
    li a0, 5
    call f
    call h
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
f:
    addi a0, a0, 1
    j g
g:
    addi a0, a0, 100
    ret
h:
    lw a0, 0(zero)
    ret
