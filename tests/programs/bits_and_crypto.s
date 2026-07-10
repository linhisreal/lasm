    .data
    .p2align 2
pairs:
    .word 0, 0, 0xffffffff, 0xffffffff, 1, 0x80000000, 0x12345678, 0x03020100
    .word 0xdeadbeef, 0x76543210, 0x80000001, 0x1f, 0x00ff00ff, 0x89abcdef, 0x63636363, 0x13a7f05c
    .word 0xc3d2e1f0, 0, 0x7fffffff, 0x07010204
spare:
    .word 0
    .p2align 6
line:
    .zero 128
text:
    .ascii "00000000\n"

    .text
    .globl _start
_start:
    li s1, 0
    la s0, pairs
    li s2, 10
case0:
    lw a1, 0(s0)
    lw a2, 4(s0)
    clmul a0, a1, a2
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case0
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case1:
    lw a1, 0(s0)
    lw a2, 4(s0)
    clmulh a0, a1, a2
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case1
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case2:
    lw a1, 0(s0)
    lw a2, 4(s0)
    clmulr a0, a1, a2
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case2
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case3:
    lw a1, 0(s0)
    lw a2, 4(s0)
    pack a0, a1, a2
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case3
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case4:
    lw a1, 0(s0)
    lw a2, 4(s0)
    packh a0, a1, a2
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case4
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case5:
    lw a1, 0(s0)
    lw a2, 4(s0)
    xperm4 a0, a1, a2
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case5
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case6:
    lw a1, 0(s0)
    lw a2, 4(s0)
    xperm8 a0, a1, a2
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case6
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case7:
    lw a1, 0(s0)
    lw a2, 4(s0)
    sha512sig0h a0, a1, a2
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case7
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case8:
    lw a1, 0(s0)
    lw a2, 4(s0)
    sha512sig0l a0, a1, a2
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case8
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case9:
    lw a1, 0(s0)
    lw a2, 4(s0)
    sha512sig1h a0, a1, a2
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case9
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case10:
    lw a1, 0(s0)
    lw a2, 4(s0)
    sha512sig1l a0, a1, a2
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case10
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case11:
    lw a1, 0(s0)
    lw a2, 4(s0)
    sha512sum0r a0, a1, a2
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case11
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case12:
    lw a1, 0(s0)
    lw a2, 4(s0)
    sha512sum1r a0, a1, a2
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case12
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case13:
    lw a1, 0(s0)
    lw a2, 4(s0)
    czero.eqz a0, a1, a2
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case13
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case14:
    lw a1, 0(s0)
    lw a2, 4(s0)
    czero.nez a0, a1, a2
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case14
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case15:
    lw a1, 0(s0)
    lw a2, 4(s0)
    brev8 a0, a1
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case15
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case16:
    lw a1, 0(s0)
    lw a2, 4(s0)
    zip a0, a1
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case16
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case17:
    lw a1, 0(s0)
    lw a2, 4(s0)
    unzip a0, a1
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case17
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case18:
    lw a1, 0(s0)
    lw a2, 4(s0)
    sha256sig0 a0, a1
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case18
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case19:
    lw a1, 0(s0)
    lw a2, 4(s0)
    sha256sig1 a0, a1
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case19
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case20:
    lw a1, 0(s0)
    lw a2, 4(s0)
    sha256sum0 a0, a1
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case20
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case21:
    lw a1, 0(s0)
    lw a2, 4(s0)
    sha256sum1 a0, a1
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case21
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case22:
    lw a1, 0(s0)
    lw a2, 4(s0)
    sm3p0 a0, a1
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case22
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case23:
    lw a1, 0(s0)
    lw a2, 4(s0)
    sm3p1 a0, a1
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case23
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case24:
    lw a1, 0(s0)
    lw a2, 4(s0)
    aes32esi a0, a1, a2, 0
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case24
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case25:
    lw a1, 0(s0)
    lw a2, 4(s0)
    aes32esi a0, a1, a2, 1
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case25
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case26:
    lw a1, 0(s0)
    lw a2, 4(s0)
    aes32esi a0, a1, a2, 2
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case26
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case27:
    lw a1, 0(s0)
    lw a2, 4(s0)
    aes32esi a0, a1, a2, 3
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case27
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case28:
    lw a1, 0(s0)
    lw a2, 4(s0)
    aes32esmi a0, a1, a2, 0
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case28
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case29:
    lw a1, 0(s0)
    lw a2, 4(s0)
    aes32esmi a0, a1, a2, 1
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case29
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case30:
    lw a1, 0(s0)
    lw a2, 4(s0)
    aes32esmi a0, a1, a2, 2
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case30
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case31:
    lw a1, 0(s0)
    lw a2, 4(s0)
    aes32esmi a0, a1, a2, 3
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case31
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case32:
    lw a1, 0(s0)
    lw a2, 4(s0)
    aes32dsi a0, a1, a2, 0
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case32
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case33:
    lw a1, 0(s0)
    lw a2, 4(s0)
    aes32dsi a0, a1, a2, 1
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case33
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case34:
    lw a1, 0(s0)
    lw a2, 4(s0)
    aes32dsi a0, a1, a2, 2
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case34
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case35:
    lw a1, 0(s0)
    lw a2, 4(s0)
    aes32dsi a0, a1, a2, 3
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case35
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case36:
    lw a1, 0(s0)
    lw a2, 4(s0)
    aes32dsmi a0, a1, a2, 0
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case36
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case37:
    lw a1, 0(s0)
    lw a2, 4(s0)
    aes32dsmi a0, a1, a2, 1
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case37
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case38:
    lw a1, 0(s0)
    lw a2, 4(s0)
    aes32dsmi a0, a1, a2, 2
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case38
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case39:
    lw a1, 0(s0)
    lw a2, 4(s0)
    aes32dsmi a0, a1, a2, 3
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case39
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case40:
    lw a1, 0(s0)
    lw a2, 4(s0)
    sm4ed a0, a1, a2, 0
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case40
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case41:
    lw a1, 0(s0)
    lw a2, 4(s0)
    sm4ed a0, a1, a2, 1
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case41
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case42:
    lw a1, 0(s0)
    lw a2, 4(s0)
    sm4ed a0, a1, a2, 2
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case42
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case43:
    lw a1, 0(s0)
    lw a2, 4(s0)
    sm4ed a0, a1, a2, 3
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case43
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case44:
    lw a1, 0(s0)
    lw a2, 4(s0)
    sm4ks a0, a1, a2, 0
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case44
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case45:
    lw a1, 0(s0)
    lw a2, 4(s0)
    sm4ks a0, a1, a2, 1
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case45
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case46:
    lw a1, 0(s0)
    lw a2, 4(s0)
    sm4ks a0, a1, a2, 2
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case46
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case47:
    lw a1, 0(s0)
    lw a2, 4(s0)
    sm4ks a0, a1, a2, 3
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case47
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case48:
    lw a1, 0(s0)
    lw a2, 4(s0)
    mv a0, a1
    aes32esmi a0, a0, a2, 1
    clmul a0, a0, a0
    czero.eqz a0, a0, a2
    pack a0, a2, a0
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case48
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case49:
    lw a1, 0(s0)
    lw a2, 4(s0)
    mv a0, a1
    c.not a0
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case49
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case50:
    lw a1, 0(s0)
    lw a2, 4(s0)
    mv a0, a1
    c.mul a0, a2
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case50
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case51:
    lw a1, 0(s0)
    lw a2, 4(s0)
    mv a0, a1
    c.zext.b a0
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case51
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case52:
    lw a1, 0(s0)
    lw a2, 4(s0)
    mv a0, a1
    c.sext.b a0
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case52
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case53:
    lw a1, 0(s0)
    lw a2, 4(s0)
    mv a0, a1
    c.zext.h a0
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case53
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case54:
    lw a1, 0(s0)
    lw a2, 4(s0)
    mv a0, a1
    c.sext.h a0
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case54
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case55:
    lw a1, 0(s0)
    lw a2, 4(s0)
    addi a4, s0, 4
    c.lbu a0, 1(a4)
    c.lhu a5, 2(a4)
    add a0, a0, a5
    c.lh a5, 0(a4)
    xor a0, a0, a5
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case55
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case56:
    lw a1, 0(s0)
    lw a2, 4(s0)
    la a4, spare
    sw a1, 0(a4)
    c.sb a2, 3(a4)
    c.sh a2, 0(a4)
    lw a0, 0(a4)
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case56
    call hex
    li s1, 0
    la s0, pairs
    li s2, 10
case57:
    lw a1, 0(s0)
    lw a2, 4(s0)
    la a4, line
    sw a1, 20(a4)
    sw a2, 64(a4)
    addi a5, a4, 17
    cbo.zero (a5)
    lw a0, 20(a4)
    lw a5, 64(a4)
    add a0, a0, a5
    li a3, 0x01000193
    mul s1, s1, a3
    xor s1, s1, a0
    addi s0, s0, 8
    addi s2, s2, -1
    bnez s2, case57
    call hex
    prefetch.r 0(sp)
    prefetch.w 32(sp)
    prefetch.i 0(sp)
    cbo.clean (sp)
    cbo.flush (sp)
    cbo.inval (sp)
    ntl.p1
    ntl.all
    li a0, 0
    li a7, 93
    ecall

hex:
    la a1, text
    addi a2, a1, 8
    mv a0, s1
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
