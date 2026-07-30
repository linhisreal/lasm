# exit: 0
    .text
    .globl main
main:
    stp x19, x30, [sp, #-16]!
    ldr x19, =data
    ldp q0, q1, [x19], #32
    ldr q2, [x19], #16
    sqrdmlah v0.4h, v1.4h, v2.4h
    bl show
    ldp q0, q1, [x19], #32
    ldr q2, [x19], #16
    sqrdmlah v0.4h, v1.4h, v2.h[7]
    bl show
    ldp q0, q1, [x19], #32
    ldr q2, [x19], #16
    sqrdmlah v0.8h, v1.8h, v2.8h
    bl show
    ldp q0, q1, [x19], #32
    ldr q2, [x19], #16
    sqrdmlah v0.8h, v1.8h, v2.h[7]
    bl show
    ldp q0, q1, [x19], #32
    ldr q2, [x19], #16
    sqrdmlah v0.2s, v1.2s, v2.2s
    bl show
    ldp q0, q1, [x19], #32
    ldr q2, [x19], #16
    sqrdmlah v0.2s, v1.2s, v2.s[3]
    bl show
    ldp q0, q1, [x19], #32
    ldr q2, [x19], #16
    sqrdmlah v0.4s, v1.4s, v2.4s
    bl show
    ldp q0, q1, [x19], #32
    ldr q2, [x19], #16
    sqrdmlah v0.4s, v1.4s, v2.s[3]
    bl show
    ldp q0, q1, [x19], #32
    ldr q2, [x19], #16
    sqrdmlah h0, h1, h2
    bl show
    ldp q0, q1, [x19], #32
    ldr q2, [x19], #16
    sqrdmlah h0, h1, v2.h[1]
    bl show
    ldp q0, q1, [x19], #32
    ldr q2, [x19], #16
    sqrdmlah s0, s1, s2
    bl show
    ldp q0, q1, [x19], #32
    ldr q2, [x19], #16
    sqrdmlah s0, s1, v2.s[1]
    bl show
    ldp q0, q1, [x19], #32
    ldr q2, [x19], #16
    sqrdmlsh v0.4h, v1.4h, v2.4h
    bl show
    ldp q0, q1, [x19], #32
    ldr q2, [x19], #16
    sqrdmlsh v0.4h, v1.4h, v2.h[7]
    bl show
    ldp q0, q1, [x19], #32
    ldr q2, [x19], #16
    sqrdmlsh v0.8h, v1.8h, v2.8h
    bl show
    ldp q0, q1, [x19], #32
    ldr q2, [x19], #16
    sqrdmlsh v0.8h, v1.8h, v2.h[7]
    bl show
    ldp q0, q1, [x19], #32
    ldr q2, [x19], #16
    sqrdmlsh v0.2s, v1.2s, v2.2s
    bl show
    ldp q0, q1, [x19], #32
    ldr q2, [x19], #16
    sqrdmlsh v0.2s, v1.2s, v2.s[3]
    bl show
    ldp q0, q1, [x19], #32
    ldr q2, [x19], #16
    sqrdmlsh v0.4s, v1.4s, v2.4s
    bl show
    ldp q0, q1, [x19], #32
    ldr q2, [x19], #16
    sqrdmlsh v0.4s, v1.4s, v2.s[3]
    bl show
    ldp q0, q1, [x19], #32
    ldr q2, [x19], #16
    sqrdmlsh h0, h1, h2
    bl show
    ldp q0, q1, [x19], #32
    ldr q2, [x19], #16
    sqrdmlsh h0, h1, v2.h[1]
    bl show
    ldp q0, q1, [x19], #32
    ldr q2, [x19], #16
    sqrdmlsh s0, s1, s2
    bl show
    ldp q0, q1, [x19], #32
    ldr q2, [x19], #16
    sqrdmlsh s0, s1, v2.s[1]
    bl show
    ldp q0, q1, [x19], #32
    ldr q2, [x19], #16
    pmull v0.1q, v1.1d, v2.1d
    bl show
    ldp q0, q1, [x19], #32
    ldr q2, [x19], #16
    pmull2 v0.1q, v1.2d, v2.2d
    bl show
    ldp q0, q1, [x19], #32
    ldr q2, [x19], #16
    pmull v0.8h, v1.8b, v2.8b
    bl show
    mov w0, #0
    ldp x19, x30, [sp], #16
    ret
show:
    ldr x4, =buf
    str q0, [x4]
    ldr x1, =txt
    mov w5, #4
1:  ldr w6, [x4], #4
    mov w7, #8
2:  lsr w0, w6, #28
    lsl w6, w6, #4
    cmp w0, #10
    add w2, w0, #48
    add w3, w0, #87
    csel w0, w2, w3, lo
    strb w0, [x1], #1
    subs w7, w7, #1
    bne 2b
    subs w5, w5, #1
    bne 1b
    mov w0, #10
    strb w0, [x1]
    ldr x1, =txt
    mov x0, #1
    mov x2, #33
    mov x8, #64
    svc #0
    ret
    .ltorg
    .data
    .align 4
data:
    .word 0x28e62f1d, 0x7fffffff, 0x7fffffff, 0x1, 0x40004000, 0x10002, 0x249f9a1c, 0x0, 0x54c36efa, 0xffffffff, 0x80000000, 0xa16cf0f9
    .word 0x89e5e65c, 0xcd0eb678, 0xf5939f76, 0xffffffff, 0x3767cf8c, 0x1, 0x7fffffff, 0x40004000, 0x7fff8000, 0x1, 0xffffffff, 0xfd5a9f9c
    .word 0xffffffff, 0xf02b24f5, 0xffffffff, 0x10002, 0x6ad5b25, 0xadd6d565, 0x80008000, 0x10002, 0x1, 0x7fff8000, 0x95d90871, 0x1df6ab07
    .word 0x23340ad1, 0xb45e5893, 0x10002, 0xffffffff, 0x7fff8000, 0x6f6876c3, 0x53ab20b5, 0xc000c000, 0xfac325d, 0x30bd740e, 0xc7f47828, 0x0
    .word 0x80007fff, 0xeaf13211, 0x80000000, 0x3027e2fd, 0x71cecc75, 0x80008000, 0x10002, 0x10002, 0xc000c000, 0xc000c000, 0x9da74ebb, 0x80008000
    .word 0x232420a9, 0x7fff8000, 0xe3c4a368, 0xaee58b6, 0x40004000, 0xa6a33196, 0x1c3ccd6a, 0x14d7f4a2, 0x7fff8000, 0x38a8b3ce, 0x80007fff, 0x1
    .word 0x80008000, 0x80007fff, 0x1caf608f, 0xc000c000, 0xffffffff, 0x9aa87127, 0x1, 0xc000c000, 0x80008000, 0x1, 0x7fff8000, 0xc000c000
    .word 0x40004000, 0x80008000, 0x11c377d9, 0xc000c000, 0xc000c000, 0x10002, 0x24bb247b, 0xea4ad06d, 0x80000000, 0x51cf9613, 0x1, 0xf7623c9c
    .word 0x80000000, 0x61c526ec, 0xc9a8589e, 0xffffffff, 0xc000c000, 0x72789418, 0xa80873b4, 0x80007fff, 0xb4347075, 0x80000000, 0x80007fff, 0xffffffff
    .word 0x10002, 0x80007fff, 0xcd9d0902, 0x279644d8, 0xd24efbaa, 0xc000c000, 0xaa9aaecd, 0x5084f052, 0x10002, 0x80008000, 0x40004000, 0x40004000
    .word 0x80008000, 0x5973c2ca, 0x0, 0x80008000, 0xffffffff, 0x0, 0xba2fd4a7, 0x77779b8e, 0x40004000, 0x10002, 0x79a13052, 0x4c1f4cf1
    .word 0xf0f4df15, 0x4001530a, 0x7fffffff, 0x1, 0x3be4f8eb, 0xffffffff, 0x0, 0x7fffffff, 0x0, 0x28b84bfd, 0x10002, 0xc000c000
    .word 0x871301b7, 0xaec988cf, 0x8a109fb3, 0x7fff8000, 0x69898559, 0x50f5a7e0, 0xfe6cd918, 0x10002, 0x9ad1dca3, 0x7fffffff, 0xc000c000, 0x40004000
    .word 0x2ee98482, 0x80000000, 0xc000c000, 0x3945f250, 0x69a851a2, 0x80000000, 0x10002, 0x80000000, 0x338b7549, 0x584051f3, 0x0, 0x9711ee63
    .word 0x233d1ced, 0xc000c000, 0x0, 0x7219ce6a, 0x56a26ad1, 0x10002, 0x98d5b96f, 0x7fff8000, 0x7fffffff, 0xc55ab48e, 0x7fffffff, 0x63c3c972
    .word 0x40004000, 0x7fffffff, 0x0, 0x4773b24e, 0x1, 0x80000000, 0x10002, 0x0, 0xe7436fab, 0x58068be9, 0x7fff8000, 0x10002
    .word 0x80007fff, 0x9e9c3db0, 0x80000000, 0x80008000, 0x0, 0x6e22097b, 0xc000c000, 0xc000c000, 0x40004000, 0x7fff8000, 0x80008000, 0x7fff8000
    .word 0x40004000, 0xba61a42f, 0x80008000, 0xac9e6974, 0x365c652c, 0xffffffff, 0x38c17fdd, 0x9493f46c, 0x80007fff, 0x2403032d, 0xd28fb6fc, 0x7fff8000
    .word 0x10002, 0x0, 0x6325d54a, 0x1ddfc15c, 0xc000c000, 0x4c1e0a1f, 0x1, 0xee091ce1, 0x3fd48542, 0x88baecb0, 0x80000000, 0x87ce1e02
    .word 0xa641acf5, 0xc93058b5, 0x339befec, 0x54c0467c, 0x16dca47c, 0x18ec2cd0, 0x7fffffff, 0x0, 0x2ac1f707, 0x7fff8000, 0x7fffffff, 0x80007fff
    .word 0x65987c50, 0x1, 0x10002, 0xffffffff, 0x80007fff, 0xfca9014f, 0x80008000, 0x777f81fa, 0x7fff8000, 0x6b3aa0d9, 0x1, 0x80008000
    .word 0x27ec5bb4, 0xffffffff, 0xaede12bc, 0xffffffff, 0x80007fff, 0xc000c000, 0x53706bfd, 0x35143799, 0x80007fff, 0x7fffffff, 0x7fff8000, 0x7fffffff
    .word 0x8e2e365b, 0x7fffffff, 0xffffffff, 0xffffffff, 0x463cd97, 0x3ab344ba, 0xffffffff, 0x80007fff, 0x36b53290, 0x1c1ed840, 0x80007fff, 0xc000c000
    .word 0x1, 0x80000000, 0x7fffffff, 0x40004000, 0x40004000, 0xeb507a03, 0xffffffff, 0x80008000, 0x86ec243c, 0x80007fff, 0xab380c8a, 0x6dd67f32
    .word 0xdf2953b5, 0x40004000, 0x10002, 0x80008000, 0x10002, 0x1, 0x10002, 0x80007fff, 0x40004000, 0x40004000, 0x0, 0x7fffffff
    .word 0x7fff8000, 0xcc7b9625, 0x40004000, 0xaba5f641, 0x1, 0x0, 0x17853134, 0xffffffff, 0xc2e5ec11, 0x10002, 0x9c2cd03a, 0x7fff8000
    .word 0xb819cf74, 0x7fff8000, 0x10002, 0x2d607a17, 0xe9db7806, 0x10002, 0x0, 0x7fffffff, 0xe4a4fd47, 0xc25b21b7, 0x5b5d58fa, 0x0
buf: .space 32
txt: .space 68
