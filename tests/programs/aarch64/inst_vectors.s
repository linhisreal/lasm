# exit: 0
// Floating point, NEON and `adrp` given as numbers, from C clang compiled.
.arch armv8.4-a
.text
.global _start
_start:
    ldr x0, =floats
    ldr x1, =bytes
    ldr x2, =out
    bl f
    bl show
    bl g
    mov x8, #93
    svc #0

// 0 if `adrp` gives this page.
g:
    adr x9, 1f
1:  .inst 0xb0000000  // adrp x0, #0x1000
    and x9, x9, #~0xfff
    sub x0, x0, x9
    sub x0, x0, #1, lsl #12
    ldr x9, =bytes
    .inst 0x9940412a  // ldapur w10, [x9, #4]
    .inst 0x1aca594b  // crc32cw w11, w10, w10
    ldr w10, =0x0
    sub w11, w11, w10
    orr w0, w0, w11
    ret

f:
    .inst 0xad401003  // ldp q3, q4, [x0]
    .inst 0x4f00f486  // fmov v6.4s, #2.50000000
    .inst 0x0c404020  // ld3 { v0.8b, v1.8b, v2.8b }, [x1]
    .inst 0xaa1f03e8  // mov x8, xzr
    .inst 0x4ea31c65  // mov v5.16b, v3.16b
    .inst 0x4fa31085  // fmla v5.4s, v4.4s, v3.s[1]
    .inst 0x2f09a447  // ushll v7.8h, v2.8b, #0x1
    .inst 0x2e218007  // umlal v7.8h, v0.8b, v1.8b
    .inst 0x6ea4e460  // fcmgt v0.4s, v3.4s, v4.4s
    .inst 0x1e3c1002  // fmov s2, #-0.50000000
    .inst 0x6e26dca1  // fmul v1.4s, v5.4s, v6.4s
    .inst 0x2f0c9ce3  // uqrshrn v3.8b, v7.8h, #0x4
    .inst 0x3c828040  // stur q0, [x2, #0x28]
    .inst 0x1e2e1000  // fmov s0, #1.00000000
    .inst 0x4ea1b824  // fcvtzs v4.4s, v1.4s
    .inst 0x2f00e401  // movi d1, #0000000000000000
    .inst 0xad001c45  // stp q5, q7, [x2]
    .inst 0xfd001043  // str d3, [x2, #0x20]
    .inst 0x3c838044  // stur q4, [x2, #0x38]
    .inst 0xbc687803  // ldr s3, [x0, x8, lsl #2]
    .inst 0x91000508  // add x8, x8, #0x1
    .inst 0x1e620104  // scvtf d4, w8
    .inst 0xf100211f  // cmp x8, #0x8
    .inst 0x1e22c065  // fcvt d5, s3
    .inst 0x1f030800  // fmadd s0, s0, s3, s2
    .inst 0x1e6418a4  // fdiv d4, d5, d4
    .inst 0x1e642821  // fadd d1, d1, d4
    .inst 0x54ffff01  // b.ne
    .inst 0x1e22c002  // fcvt d2, s0
    .inst 0x1e211003  // fmov s3, #3.00000000
    .inst 0x3940002b  // ldrb w11, [x1]
    .inst 0x1e390009  // fcvtzu w9, s0
    .inst 0x1e58f028  // fcvtzs w8, d1, #0x4
    .inst 0x3940042c  // ldrb w12, [x1, #0x1]
    .inst 0x1e232000  // fcmp s0, s3
    .inst 0x1e622822  // fadd d2, d1, d2
    .inst 0x1e78004a  // fcvtzs w10, d2
    .inst 0x1a8ac129  // csel w9, w9, w10, gt
    .inst 0x6b0c017f  // cmp w11, w12
    .inst 0x29092448  // stp w8, w9, [x2, #0x48]
    .inst 0x540000a9  // b.ls
    .inst 0x39400828  // ldrb w8, [x1, #0x2]
    .inst 0x0b080508  // add w8, w8, w8, lsl #1
    .inst 0xb9005048  // str w8, [x2, #0x50]
    .inst 0xd65f03c0  // ret
    .inst 0x39400c28  // ldrb w8, [x1, #0x3]
    .inst 0x51001d08  // sub w8, w8, #0x7
    .inst 0xb9005048  // str w8, [x2, #0x50]
    .inst 0xd65f03c0  // ret

// Writes the 21 words at `out` as hex.
show:
    ldr x4, =out
    mov x5, #21
1:  ldr w0, [x4], #4
    ldr x1, =text
    mov x2, #8
2:  lsr w3, w0, #28
    lsl w0, w0, #4
    add w6, w3, #48
    add w7, w3, #87
    cmp w3, #10
    csel w3, w6, w7, lo
    strb w3, [x1], #1
    subs x2, x2, #1
    b.ne 2b
    mov w3, #10
    strb w3, [x1]
    mov x0, #1
    ldr x1, =text
    mov x2, #9
    mov x8, #64
    svc #0
    subs x5, x5, #1
    b.ne 1b
    ret

.data
.balign 16
floats: .float 1.5, -2.25, 3.75, 0.5, 4.0, 1.25, -6.5, 2.0
bytes: .byte 200, 3, 77, 9, 250, 16, 31, 8, 129, 5, 64, 99, 1, 2, 180, 7, 13, 241, 90, 33, 60, 71, 22, 255
.bss
.balign 16
out: .skip 84
text: .skip 9
