# exit: 9
    .text
    .globl main
greeting:
    .asciz "constants beside code\n"
    .balign 4
cases:
    .word .Lzero, .Lone, .Ltwo

pick:
    la t0, cases
    slli a0, a0, 2
    add t0, t0, a0
    lw t0, 0(t0)
    jr t0
.Lzero:
    li a0, 1
    ret
.Lone:
    li a0, 2
    ret
.Ltwo:
    lla t0, tail
    lbu a0, 0(t0)
    ret

main:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    la a0, greeting
    call printf
    li a0, 0
    call pick
    mv s0, a0
    li a0, 1
    lw t0, pointer
    jalr t0
    add s0, s0, a0
    li a0, 2
    call pick
    add a0, a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
pointer:
    .word pick
tail:
    .byte 6
