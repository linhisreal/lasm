# exit: 42
.text
.globl main
main:
    addi sp, sp, -16
    sw ra, 12(sp)
    li a0, 40
    call t0, two_more
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
two_more:
    addi a0, a0, 2
    jr t0
