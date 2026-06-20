main:
    addi sp, sp, -16
    sw ra, 12(sp)
    li a0, 0x200000
    la a1, src
    li a2, 8
    call memcpy
    lw ra, 12(sp)
    addi sp, sp, 16
    li a0, 0
    ret
.data
src: .word 1, 2
