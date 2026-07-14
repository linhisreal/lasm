# Zimop, landing pads, shadow stack hints and Zcmt.
    .text
    .globl main
main:
    addi sp, sp, -16
    sw ra, 12(sp)
    lpad 0
    li a1, 77
    mop.r.0 a1, sp
    li a2, 78
    mop.r.31 a2, a2
    li a3, 79
    mop.rr.7 a3, sp, sp
    c.mop.1
    c.mop.15
    sspush ra
    li a4, 80
    ssrdp a4
    sspopchk ra
    add a1, a1, a2
    add a1, a1, a3
    add a1, a1, a4
    addi a0, a1, 'A'
    call put

    la t0, table
    csrw jvt, t0
    csrr t1, jvt
    sub t1, t1, t0
    addi a0, t1, 'B'
    call put
    cm.jalt 33
    cm.jt 2
    li a0, '!'
    call put

second:
    li a0, 'D'
    call put
    li a0, 10
    call put
    li a0, 0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

third:
    li a0, 'C'
put:
    addi sp, sp, -16
    sb a0, 0(sp)
    li a0, 1
    mv a1, sp
    li a2, 1
    li a7, 64
    ecall
    addi sp, sp, 16
    ret

    .section .rodata
    .p2align 6
table:
    .word 0, 0, second
    .space 120
    .word third
