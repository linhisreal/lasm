# exit: 0
// A program that checksums its own float and NEON code, then runs it.
.text
.global _start
_start:
    adr x0, blend
    adr x1, blend_end
    mov w2, #0
1:  ldr w3, [x0], #4
    ror w2, w2, #27
    eor w2, w2, w3
    cmp x0, x1
    b.lo 1b
    mov w0, w2
    bl show
    adr x0, blend
    ldr q0, [x0]
    ldp q1, q2, [x0, #16]
    bl blend
    fmov x0, d0
    bl show
    mov x0, v0.d[1]
    bl show
    mov x0, #0
    mov x8, #93
    svc #0

blend:
    shll v3.8h, v0.8b, #8
    rbit v4.16b, v1.16b
    dup s5, v2.s[3]
    uaddw2 v3.8h, v3.8h, v4.16b
    scvtf v6.4s, v0.4s, #16
    fcvtl v7.2d, v6.2s
    fmla v7.2d, v7.2d, v7.d[1]
    fmov v16.2d, #1.5
    fsub v7.2d, v7.2d, v16.2d
    fcvtzs v7.2d, v7.2d
    tbl v17.16b, {v0.16b, v1.16b}, v2.16b
    ld1r {v18.4h}, [x0]
    movi v19.2d, #0xff00ff00ff00ff00
    bsl v19.16b, v3.16b, v17.16b
    sqrdmulh v20.4s, v1.4s, v2.s[1]
    addp v0.4s, v19.4s, v20.4s
    eor v0.16b, v0.16b, v7.16b
    ucvtf d21, x0
    fcmp d21, #0.0
    fcsel d21, d21, d16, eq
    ext v0.16b, v0.16b, v18.16b, #3
    add v0.2d, v0.2d, v21.2d
    ret
blend_end:

// Writes x0 as hex.
show:
    ldr x1, =text
    mov x2, #17
    mov w3, #10
    strb w3, [x1, #16]
    mov x4, #15
2:  and w3, w0, #15
    lsr x0, x0, #4
    add w7, w3, #48
    add w9, w3, #87
    cmp w3, #10
    csel w3, w7, w9, lo
    strb w3, [x1, x4]
    subs x4, x4, #1
    b.pl 2b
    mov x0, #1
    mov x8, #64
    svc #0
    ret

.data
.p2align 4
text: .skip 17
