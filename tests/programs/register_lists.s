    .data
    .p2align 4
cells:
    .word 0x80ff7f01, 0x12345678, 0x9abcdef0, 0
text:
    .ascii "00000000\n"

    .text
    .globl _start
_start:
    addi sp, sp, -16
    li s0, 1
    li s1, 2
    li s2, 3
    li s3, 4
    li s4, 5
    li s5, 6
    li s6, 7
    li s7, 8
    li s8, 9
    li s9, 10
    li s10, 11
    li s11, 12
    li a0, 100
    mv s1, sp
    call all
    sub a1, sp, s1
    add a0, a0, a1
    li s1, 2
    call mix
    call some
    call mix
    li a0, 77
    call clear
    call mix
    li a0, 5
    li a1, 9
    call moves
    call mix
    li a0, 0
    li a7, 93
    ecall

all:
    cm.push {ra, s0-s11}, -112
    li s0, 0
    li s5, 0
    li s11, 0
    lw a1, 108(sp)
    lw a2, 64(sp)
    add a0, a0, a1
    add a0, a0, a2
    cm.popret {ra, s0-s11}, 112

some:
    cm.push {ra, s0-s2}, -32
    li s0, 50
    li s1, 60
    li s2, 70
    lw a0, 28(sp)
    cm.pop {ra, s0-s2}, 32
    ret

clear:
    cm.push {ra}, -64
    li ra, 0
    cm.popretz {ra}, 64

moves:
    cm.push {ra, s0}, -16
    cm.mvsa01 s0, s7
    cm.mva01s s7, s0
    slli a0, a0, 4
    add a0, a0, a1
    li s7, 8
    cm.popret {ra, s0}, 16

# Prints a mix of a0 and every saved register.
mix:
    li a3, 31
    mul a0, a0, a3
    add a0, a0, s0
    mul a0, a0, a3
    add a0, a0, s1
    mul a0, a0, a3
    add a0, a0, s2
    mul a0, a0, a3
    add a0, a0, s5
    mul a0, a0, a3
    add a0, a0, s7
    mul a0, a0, a3
    add a0, a0, s10
    mul a0, a0, a3
    add a0, a0, s11
print:
    la a1, text
    addi a2, a1, 8
1:
    andi a3, a0, 15
    srli a0, a0, 4
    addi a3, a3, 48
    li a4, 58
    bltu a3, a4, 2f
    addi a3, a3, 39
2:
    addi a2, a2, -1
    sb a3, 0(a2)
    bne a2, a1, 1b
    li a0, 1
    li a2, 9
    li a7, 64
    ecall
    ret
