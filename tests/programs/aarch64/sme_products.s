# exit: 0
// The output is worked out by hand: qemu 8.2 gets the byte products and the cleared columns wrong.
    .arch armv9-a+sme+sme-i16i64
    .text
    .global _start
_start:
    smstart
    ldr x1, =numbers
    ldr z0, [x1]
    ldr z1, [x1, #1, mul vl]
    ldr z2, [x1, #2, mul vl]
    ldr z3, [x1, #3, mul vl]
    ldr x1, =flags
    ldr p1, [x1]
    ldr p2, [x1, #1, mul vl]
    ldr p3, [x1, #2, mul vl]
    ldr p4, [x1, #3, mul vl]
    ldr p5, [x1, #4, mul vl]
    smopa za0.s, p1/m, p2/m, z0.b, z1.b
    umops za1.s, p1/m, p2/m, z1.b, z2.b
    usmopa za2.s, p1/m, p2/m, z2.b, z3.b
    sumops za3.s, p1/m, p2/m, z3.b, z0.b
    bl rows
    umopa za0.d, p1/m, p2/m, z0.h, z2.h
    umops za5.d, p1/m, p2/m, z1.h, z3.h
    bl rows
    ptrue p0.b
    dup z4.b, #-18
    mov w12, #15
1:  mov za0h.b[w12, 0], p0/m, z4.b
    subs w12, w12, #1
    b.pl 1b
    mov w12, #2
    ldr x1, =bytes
    ld1w {za1v.s[w12, 0]}, p3/z, [x1]
    bl rows
    zero {za}
    ldr x1, =halves
    ldr z5, [x1]
    ldr z6, [x1, #1, mul vl]
    fmopa za0.s, p4/m, p5/m, z5.h, z6.h
    bl rows
    mov x0, #0
    mov x8, #93
    svc #0

// Prints the rows of za in hex and keeps the vectors.
rows:
    ldr x2, =saved
    str z0, [x2]
    str z1, [x2, #1, mul vl]
    str z2, [x2, #2, mul vl]
    str z3, [x2, #3, mul vl]
    str p1, [x2, #32, mul vl]
    str p2, [x2, #33, mul vl]
    str p3, [x2, #34, mul vl]
    str p4, [x2, #35, mul vl]
    str p5, [x2, #36, mul vl]
    mov w13, #0
2:  ldr x3, =row
    str za[w13, 0], [x3]
    add x3, x3, #16
    ldr x4, =line
    mov w5, #16
3:  ldrb w6, [x3, #-1]!
    lsr w7, w6, #4
    and w6, w6, #15
    add w8, w7, #48
    add w9, w7, #87
    cmp w7, #10
    csel w7, w8, w9, lo
    strb w7, [x4], #1
    add w8, w6, #48
    add w9, w6, #87
    cmp w6, #10
    csel w6, w8, w9, lo
    strb w6, [x4], #1
    subs w5, w5, #1
    b.ne 3b
    mov w7, #10
    strb w7, [x4]
    mov x0, #1
    ldr x1, =line
    mov x2, #33
    mov x8, #64
    svc #0
    smstart sm
    add w13, w13, #1
    cmp w13, #16
    b.ne 2b
    ldr x2, =saved
    ldr z0, [x2]
    ldr z1, [x2, #1, mul vl]
    ldr z2, [x2, #2, mul vl]
    ldr z3, [x2, #3, mul vl]
    ldr p1, [x2, #32, mul vl]
    ldr p2, [x2, #33, mul vl]
    ldr p3, [x2, #34, mul vl]
    ldr p4, [x2, #35, mul vl]
    ldr p5, [x2, #36, mul vl]
    ret

    .data
    .balign 16
numbers:
    .quad 0x799aea5e218b973c, 0x78d6e8039b1094a0
    .quad 0x8a78b7fe313b8d42, 0x3b26dca365798cd6
    .quad 0x3bd6385edde26a2, 0xa97f5c22810c6ab
    .quad 0x987944ddd207c74d, 0x6debc9b663e0ebb8
flags:
    .hword 0xb7d9, 0x6ef3, 0x1011, 0x55, 0x54
    .balign 16
bytes:
    .byte 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16
halves:
    .hword 0x7c00, 0, 0x3c00, 0x4000, 0, 0, 0, 0
    .hword 0x4200, 0x4500, 0x4200, 0x4500, 0, 0, 0, 0
    .bss
    .balign 16
saved: .skip 80
row: .skip 16
line: .skip 40
