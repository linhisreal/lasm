# exit: 0
    .arch armv9-a+sme+sme-i16i64
    .text
    .global _start
_start:
    // Streaming mode and za start off, and `za` starts at zero.
    mrs x0, svcr
    bl show
    rdsvl x0, #1
    bl show
    smstart
    mrs x19, svcr
    ptrue p0.s
    ptrue p1.b
    // A product of matrices, a column by a row at a time.
    adr x1, left
    adr x2, right
    zero {za0.s}
    ld1w {z0.s}, p0/z, [x1]
    ld1w {z1.s}, p0/z, [x1, #1, mul vl]
    ld1w {z2.s}, p0/z, [x1, #2, mul vl]
    ld1w {z3.s}, p0/z, [x1, #3, mul vl]
    ld1w {z4.s}, p0/z, [x2]
    ld1w {z5.s}, p0/z, [x2, #1, mul vl]
    ld1w {z6.s}, p0/z, [x2, #2, mul vl]
    ld1w {z7.s}, p0/z, [x2, #3, mul vl]
    fmopa za0.s, p0/m, p0/m, z0.s, z4.s
    fmopa za0.s, p0/m, p0/m, z1.s, z5.s
    fmopa za0.s, p0/m, p0/m, z2.s, z6.s
    fmopa za0.s, p0/m, p0/m, z3.s, z7.s
    // Its rows go out, and its columns to another tile.
    ldr x3, =product
    mov w12, #0
1:  st1w {za0h.s[w12, 0]}, p0, [x3]
    mov z16.s, p0/m, za0v.s[w12, 0]
    mov za1h.s[w12, 0], p0/m, z16.s
    add x3, x3, #16
    add w12, w12, #1
    cmp w12, #4
    b.ne 1b
    // A system call ends streaming mode and leaves za.
    mov x0, x19
    bl show
    mrs x0, svcr
    bl show
    ldr x20, =product
    mov w21, #16
2:  ldr s0, [x20], #4
    fcvtzs x0, s0
    bl show
    subs w21, w21, #1
    b.ne 2b
    // Row 2 of the turned tile, straight from za.
    ldr x20, =product
    mov w13, #9
    str za[w13, 0], [x20]
    ldp s0, s1, [x20]
    fcvtzs x0, s0
    bl show
    fcvtzs x0, s1
    bl show
    // Halfword products into 64 bits.
    smstart sm
    ptrue p1.b
    index z0.h, #-3, #2
    index z1.h, #5, #-3
    zero {za}
    smopa za2.d, p1/m, p1/m, z0.h, z1.h
    smops za2.d, p1/m, p1/m, z1.h, z1.h
    mov w12, #0
    ldr x20, =product
    st1d {za2h.d[w12, 0]}, p1, [x20]
    st1d {za2h.d[w12, 1]}, p1, [x20, x12, lsl #3]
    ldr x21, [x20]
    st1d {za2v.d[w12, 1]}, p1, [x20]
    ldr x22, [x20, #8]
    // Leaving clears the vectors, and turning za on clears it.
    msr svcrsm, #0
    umov x23, v0.d[0]
    smstop za
    smstart za
    mov w12, #2
    str za[w12, 0], [x20]
    ldr x24, [x20]
    smstop
    mov x0, x21
    bl show
    mov x0, x22
    bl show
    mov x0, x23
    bl show
    mov x0, x24
    bl show
    mrs x0, svcr
    bl show
    mov x0, #0
    mov x8, #93
    svc #0

// Prints x0 as a signed number.
show:
    ldr x1, =text + 31
    mov w2, #10
    strb w2, [x1]
    cmp x0, #0
    cneg x3, x0, mi
    cset w6, mi
1:  udiv x4, x3, x2
    msub x5, x4, x2, x3
    add w5, w5, #48
    strb w5, [x1, #-1]!
    mov x3, x4
    cbnz x3, 1b
    cbz w6, 2f
    mov w5, #'-'
    strb w5, [x1, #-1]!
2:  ldr x2, =text + 32
    sub x2, x2, x1
    mov x0, #1
    mov x8, #64
    svc #0
    ret

    .balign 16
left:
    .float 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16
right:
    .float 2, 0, 1, 3, -1, 4, 2, 0, 5, 1, -2, 6, 0, 3, 7, -4
    .bss
    .balign 16
product: .skip 64
text: .skip 32
