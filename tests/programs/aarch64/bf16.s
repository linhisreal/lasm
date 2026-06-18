# exit: 0
    .arch armv9-a+bf16
    .data
    .p2align 4
line: .ascii "0000000000000000\n"
floats: .word 0x3f800000, 0xbf800000, 0x40490fdb, 0x7f800000, 0xff800000, 0x7fc00001, 0x7f800001, 0x1, 0x7fffff, 0x800000, 0x7f7fffff, 0xff7fffff, 0x3f808000, 0x3f818000, 0x3f808001, 0x33333333, 0xc2f6e979, 0x80000000, 0xffff, 0x42280000, 0x1b4c24c2, 0x2b37d817, 0x6f3f0240, 0x5f7cc5d8, 0x2634f16f, 0xf0b9752, 0xd8407b1a, 0x6baf71d7, 0x4b78dc3d, 0x2425d75a, 0x7401f5ce, 0xec08693c, 0xbeb56955, 0xc3cf7fcf, 0xc3aa286a, 0xc0a80754, 0x4275ebe3, 0xbdcd0c15, 0xbedece95, 0x416a68b4, 0xbd6d1b5a, 0xc05b61df, 0xbd027e5d, 0xbc8c9196, 0xc1d09dd2, 0xc3c55dde, 0xc0b39e33, 0x3edbbf76, 0xc396bfa0, 0xc136e816, 0xc36832b6, 0xc1b48368
    .p2align 4
brains: .hword 0x3f80, 0xbf80, 0x4049, 0x7f80, 0xff80, 0x7fc0, 0x7f80, 0x0, 0x7f, 0x80, 0x7f7f, 0xff7f, 0x3f80, 0x3f81, 0x3f80, 0x3333, 0xc2f6, 0x8000, 0x0, 0x4228, 0x1b4c, 0x2b37, 0x6f3f, 0x5f7c, 0x2634, 0xf0b, 0xd840, 0x6baf, 0x4b78, 0x2425, 0x7401, 0xec08, 0xbeb5, 0xc3cf, 0xc3aa, 0xc0a8, 0x4275, 0xbdcd, 0xbede, 0x416a, 0xbd6d, 0xc05b, 0xbd02, 0xbc8c, 0xc1d0, 0xc3c5, 0xc0b3, 0x3edb, 0xc396, 0xc136, 0xc368, 0xc1b4, 0x4228, 0x0, 0x8000, 0xc2f6, 0x3333, 0x3f80, 0x3f81, 0x3f80, 0xff7f, 0x7f7f, 0x80, 0x7f, 0x0, 0x7f80, 0x7fc0, 0xff80, 0x7f80, 0x4049, 0xbf80, 0x3f80, 0xc1b4, 0xc368, 0xc136, 0xc396, 0x3edb, 0xc0b3, 0xc3c5, 0xc1d0, 0xbc8c, 0xbd02, 0xc05b, 0xbd6d, 0x416a, 0xbede, 0xbdcd, 0x4275, 0xc0a8, 0xc3aa, 0xc3cf, 0xbeb5, 0xec08, 0x7401, 0x2425, 0x4b78, 0x6baf, 0xd840, 0xf0b, 0x2634, 0x5f7c, 0x6f3f, 0x2b37, 0x1b4c
    .text
    .global _start
_start:
    mov x9, #0
    msr fpcr, x9
    msr fpsr, xzr
    mov x19, #0
5:
    ldr x9, =floats
    add x9, x9, x19
    ldr s1, [x9]
    movi v0.2d, #0
    bfcvt h0, s1
    mov x0, v0.d[0]
    mrs x9, fpsr
    orr x0, x0, x9, lsl #32
    msr fpsr, xzr
    bl show
    add x19, x19, #4
    cmp x19, #208
    b.ne 5b
    mov x19, #0
5:
    ldr x9, =floats
    add x9, x9, x19
    ldp q1, q2, [x9]
    movi v0.2d, #-1
    bfcvtn v0.4h, v1.4s
    bfcvtn2 v0.8h, v2.4s
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    add x19, x19, #16
    cmp x19, #176
    b.lo 5b
    mov x19, #0
5:
    ldr x9, =brains
    add x9, x9, x19
    ldp q1, q2, [x9]
    ldr x9, =floats
    add x9, x9, x19
    ldr q3, [x9]
    mov v0.16b, v3.16b
    bfdot v0.4s, v1.8h, v2.8h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfdot v0.2s, v1.4h, v2.4h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfdot v0.4s, v1.8h, v2.2h[3]
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmmla v0.4s, v1.8h, v2.8h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmlalb v0.4s, v1.8h, v2.8h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmlalt v0.4s, v1.8h, v2.8h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmlalb v0.4s, v1.8h, v2.h[5]
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmlalt v0.4s, v1.8h, v2.h[2]
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mrs x0, fpsr
    bl show
    msr fpsr, xzr
    add x19, x19, #16
    cmp x19, #192
    b.lo 5b
    b 9f
    .ltorg
9:
    mov x9, #4194304
    msr fpcr, x9
    msr fpsr, xzr
    mov x19, #0
5:
    ldr x9, =floats
    add x9, x9, x19
    ldr s1, [x9]
    movi v0.2d, #0
    bfcvt h0, s1
    mov x0, v0.d[0]
    mrs x9, fpsr
    orr x0, x0, x9, lsl #32
    msr fpsr, xzr
    bl show
    add x19, x19, #4
    cmp x19, #208
    b.ne 5b
    mov x19, #0
5:
    ldr x9, =floats
    add x9, x9, x19
    ldp q1, q2, [x9]
    movi v0.2d, #-1
    bfcvtn v0.4h, v1.4s
    bfcvtn2 v0.8h, v2.4s
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    add x19, x19, #16
    cmp x19, #176
    b.lo 5b
    mov x19, #0
5:
    ldr x9, =brains
    add x9, x9, x19
    ldp q1, q2, [x9]
    ldr x9, =floats
    add x9, x9, x19
    ldr q3, [x9]
    mov v0.16b, v3.16b
    bfdot v0.4s, v1.8h, v2.8h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfdot v0.2s, v1.4h, v2.4h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfdot v0.4s, v1.8h, v2.2h[3]
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmmla v0.4s, v1.8h, v2.8h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmlalb v0.4s, v1.8h, v2.8h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmlalt v0.4s, v1.8h, v2.8h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmlalb v0.4s, v1.8h, v2.h[5]
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmlalt v0.4s, v1.8h, v2.h[2]
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mrs x0, fpsr
    bl show
    msr fpsr, xzr
    add x19, x19, #16
    cmp x19, #192
    b.lo 5b
    b 9f
    .ltorg
9:
    mov x9, #8388608
    msr fpcr, x9
    msr fpsr, xzr
    mov x19, #0
5:
    ldr x9, =floats
    add x9, x9, x19
    ldr s1, [x9]
    movi v0.2d, #0
    bfcvt h0, s1
    mov x0, v0.d[0]
    mrs x9, fpsr
    orr x0, x0, x9, lsl #32
    msr fpsr, xzr
    bl show
    add x19, x19, #4
    cmp x19, #208
    b.ne 5b
    mov x19, #0
5:
    ldr x9, =floats
    add x9, x9, x19
    ldp q1, q2, [x9]
    movi v0.2d, #-1
    bfcvtn v0.4h, v1.4s
    bfcvtn2 v0.8h, v2.4s
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    add x19, x19, #16
    cmp x19, #176
    b.lo 5b
    mov x19, #0
5:
    ldr x9, =brains
    add x9, x9, x19
    ldp q1, q2, [x9]
    ldr x9, =floats
    add x9, x9, x19
    ldr q3, [x9]
    mov v0.16b, v3.16b
    bfdot v0.4s, v1.8h, v2.8h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfdot v0.2s, v1.4h, v2.4h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfdot v0.4s, v1.8h, v2.2h[3]
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmmla v0.4s, v1.8h, v2.8h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmlalb v0.4s, v1.8h, v2.8h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmlalt v0.4s, v1.8h, v2.8h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmlalb v0.4s, v1.8h, v2.h[5]
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmlalt v0.4s, v1.8h, v2.h[2]
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mrs x0, fpsr
    bl show
    msr fpsr, xzr
    add x19, x19, #16
    cmp x19, #192
    b.lo 5b
    b 9f
    .ltorg
9:
    mov x9, #12582912
    msr fpcr, x9
    msr fpsr, xzr
    mov x19, #0
5:
    ldr x9, =floats
    add x9, x9, x19
    ldr s1, [x9]
    movi v0.2d, #0
    bfcvt h0, s1
    mov x0, v0.d[0]
    mrs x9, fpsr
    orr x0, x0, x9, lsl #32
    msr fpsr, xzr
    bl show
    add x19, x19, #4
    cmp x19, #208
    b.ne 5b
    mov x19, #0
5:
    ldr x9, =floats
    add x9, x9, x19
    ldp q1, q2, [x9]
    movi v0.2d, #-1
    bfcvtn v0.4h, v1.4s
    bfcvtn2 v0.8h, v2.4s
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    add x19, x19, #16
    cmp x19, #176
    b.lo 5b
    mov x19, #0
5:
    ldr x9, =brains
    add x9, x9, x19
    ldp q1, q2, [x9]
    ldr x9, =floats
    add x9, x9, x19
    ldr q3, [x9]
    mov v0.16b, v3.16b
    bfdot v0.4s, v1.8h, v2.8h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfdot v0.2s, v1.4h, v2.4h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfdot v0.4s, v1.8h, v2.2h[3]
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmmla v0.4s, v1.8h, v2.8h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmlalb v0.4s, v1.8h, v2.8h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmlalt v0.4s, v1.8h, v2.8h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmlalb v0.4s, v1.8h, v2.h[5]
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmlalt v0.4s, v1.8h, v2.h[2]
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mrs x0, fpsr
    bl show
    msr fpsr, xzr
    add x19, x19, #16
    cmp x19, #192
    b.lo 5b
    b 9f
    .ltorg
9:
    mov x9, #16777216
    msr fpcr, x9
    msr fpsr, xzr
    mov x19, #0
5:
    ldr x9, =floats
    add x9, x9, x19
    ldr s1, [x9]
    movi v0.2d, #0
    bfcvt h0, s1
    mov x0, v0.d[0]
    mrs x9, fpsr
    orr x0, x0, x9, lsl #32
    msr fpsr, xzr
    bl show
    add x19, x19, #4
    cmp x19, #208
    b.ne 5b
    mov x19, #0
5:
    ldr x9, =floats
    add x9, x9, x19
    ldp q1, q2, [x9]
    movi v0.2d, #-1
    bfcvtn v0.4h, v1.4s
    bfcvtn2 v0.8h, v2.4s
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    add x19, x19, #16
    cmp x19, #176
    b.lo 5b
    mov x19, #0
5:
    ldr x9, =brains
    add x9, x9, x19
    ldp q1, q2, [x9]
    ldr x9, =floats
    add x9, x9, x19
    ldr q3, [x9]
    mov v0.16b, v3.16b
    bfdot v0.4s, v1.8h, v2.8h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfdot v0.2s, v1.4h, v2.4h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfdot v0.4s, v1.8h, v2.2h[3]
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmmla v0.4s, v1.8h, v2.8h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmlalb v0.4s, v1.8h, v2.8h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmlalt v0.4s, v1.8h, v2.8h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmlalb v0.4s, v1.8h, v2.h[5]
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmlalt v0.4s, v1.8h, v2.h[2]
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mrs x0, fpsr
    bl show
    msr fpsr, xzr
    add x19, x19, #16
    cmp x19, #192
    b.lo 5b
    b 9f
    .ltorg
9:
    mov x9, #33554432
    msr fpcr, x9
    msr fpsr, xzr
    mov x19, #0
5:
    ldr x9, =floats
    add x9, x9, x19
    ldr s1, [x9]
    movi v0.2d, #0
    bfcvt h0, s1
    mov x0, v0.d[0]
    mrs x9, fpsr
    orr x0, x0, x9, lsl #32
    msr fpsr, xzr
    bl show
    add x19, x19, #4
    cmp x19, #208
    b.ne 5b
    mov x19, #0
5:
    ldr x9, =floats
    add x9, x9, x19
    ldp q1, q2, [x9]
    movi v0.2d, #-1
    bfcvtn v0.4h, v1.4s
    bfcvtn2 v0.8h, v2.4s
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    add x19, x19, #16
    cmp x19, #176
    b.lo 5b
    mov x19, #0
5:
    ldr x9, =brains
    add x9, x9, x19
    ldp q1, q2, [x9]
    ldr x9, =floats
    add x9, x9, x19
    ldr q3, [x9]
    mov v0.16b, v3.16b
    bfdot v0.4s, v1.8h, v2.8h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfdot v0.2s, v1.4h, v2.4h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfdot v0.4s, v1.8h, v2.2h[3]
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmmla v0.4s, v1.8h, v2.8h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmlalb v0.4s, v1.8h, v2.8h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmlalt v0.4s, v1.8h, v2.8h
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmlalb v0.4s, v1.8h, v2.h[5]
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mov v0.16b, v3.16b
    bfmlalt v0.4s, v1.8h, v2.h[2]
    mov x0, v0.d[0]
    bl show
    mov x0, v0.d[1]
    bl show
    mrs x0, fpsr
    bl show
    msr fpsr, xzr
    add x19, x19, #16
    cmp x19, #192
    b.lo 5b
    b 9f
    .ltorg
9:
    mov x0, #0
    mov x8, #93
    svc #0

show:
    mov x10, #16
    ldr x11, =line
1:  sub x10, x10, #1
    and x12, x0, #15
    cmp x12, #10
    add x13, x12, #48
    add x14, x12, #87
    csel x12, x13, x14, lo
    strb w12, [x11, x10]
    lsr x0, x0, #4
    cbnz x10, 1b
    mov x0, #1
    mov x1, x11
    mov x2, #17
    mov x8, #64
    svc #0
    ret
