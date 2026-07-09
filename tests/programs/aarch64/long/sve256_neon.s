# exit: 32
.arch armv9-a+sha2
.text
.global _start
// What NEON writes to clears the upper half; what it reads, or stores, doesn't.
_start:
    adr x19, writes
    bl try
    mov x0, #0
    mov x1, #4096
    mov x2, #7
    mov x3, #0x22
    mov x4, #-1
    mov x5, #0
    mov x8, #222
    svc #0
    mov x19, x0
    adr x1, writes
    mov x2, #writes_end - writes
1:  ldr w3, [x1], #4
    str w3, [x0], #4
    subs x2, x2, #4
    b.ne 1b
    ic ivau, x19
    dsb ish
    isb
    bl try
    cntb x0
    mov x8, #93
    svc #0

// Prints `x` for each of z0 to z29 that still has something in its upper half.
try:
    mov x29, x30
    mov z0.b, #1
    mov z1.d, z0.d
    mov z2.d, z0.d
    mov z3.d, z0.d
    mov z4.d, z0.d
    mov z5.d, z0.d
    mov z6.d, z0.d
    mov z7.d, z0.d
    mov z8.d, z0.d
    mov z9.d, z0.d
    mov z10.d, z0.d
    mov z11.d, z0.d
    mov z12.d, z0.d
    mov z13.d, z0.d
    mov z14.d, z0.d
    mov z15.d, z0.d
    mov z16.d, z0.d
    mov z17.d, z0.d
    mov z18.d, z0.d
    mov z19.d, z0.d
    mov z20.d, z0.d
    mov z21.d, z0.d
    mov z22.d, z0.d
    mov z23.d, z0.d
    mov z24.d, z0.d
    mov z25.d, z0.d
    mov z26.d, z0.d
    mov z27.d, z0.d
    mov z28.d, z0.d
    mov z29.d, z0.d
    ldr x1, =room
    blr x19
    ldr x1, =room
    str z0, [x1, #0, mul vl]
    str z1, [x1, #1, mul vl]
    str z2, [x1, #2, mul vl]
    str z3, [x1, #3, mul vl]
    str z4, [x1, #4, mul vl]
    str z5, [x1, #5, mul vl]
    str z6, [x1, #6, mul vl]
    str z7, [x1, #7, mul vl]
    str z8, [x1, #8, mul vl]
    str z9, [x1, #9, mul vl]
    str z10, [x1, #10, mul vl]
    str z11, [x1, #11, mul vl]
    str z12, [x1, #12, mul vl]
    str z13, [x1, #13, mul vl]
    str z14, [x1, #14, mul vl]
    str z15, [x1, #15, mul vl]
    str z16, [x1, #16, mul vl]
    str z17, [x1, #17, mul vl]
    str z18, [x1, #18, mul vl]
    str z19, [x1, #19, mul vl]
    str z20, [x1, #20, mul vl]
    str z21, [x1, #21, mul vl]
    str z22, [x1, #22, mul vl]
    str z23, [x1, #23, mul vl]
    str z24, [x1, #24, mul vl]
    str z25, [x1, #25, mul vl]
    str z26, [x1, #26, mul vl]
    str z27, [x1, #27, mul vl]
    str z28, [x1, #28, mul vl]
    str z29, [x1, #29, mul vl]
    ldr x2, =text
    mov w3, #30
2:  ldp x4, x5, [x1, #16]
    orr x4, x4, x5
    cmp x4, #0
    mov w5, #'.'
    mov w6, #'x'
    csel w5, w5, w6, eq
    strb w5, [x2], #1
    add x1, x1, #32
    subs w3, w3, #1
    b.ne 2b
    mov w5, #10
    strb w5, [x2]
    mov x0, #1
    ldr x1, =text
    mov x2, #31
    mov x8, #64
    svc #0
    ret x29

writes:
    add v1.4s, v2.4s, v3.4s
    fadd s2, s3, s4
    fcmp s3, s4
    fccmp d4, d5, #0, ne
    fcvtzs x9, d5
    fmov x10, d6
    fmov d7, x11
    scvtf s8, w9
    umov w10, v9.b[3]
    smov x10, v10.h[1]
    mov v11.s[1], w9
    ldr q12, [x1]
    str q13, [x1, #64]
    ldp q14, q15, [x1]
    stp q16, q17, [x1, #64]
    ld2 {v18.16b, v19.16b}, [x1]
    st1 {v20.16b, v21.16b}, [x1]
    ld1r {v22.4s}, [x1]
    ldr b23, [x1, #1]
    movi v24.16b, #7
    fcvtzu w9, s25, #3
    fcsel d26, d1, d2, eq
    dup v27.4s, w9
    sha256h q28, q2, v3.4s
    fmov v29.d[1], x9
    ret
writes_end:
    .ltorg

    .bss
    .balign 32
room: .skip 1024
text: .skip 32
