# exit: 0
// fmlal with FPCR's FZ16 and AHP set: FZ16 flushes its operands, AHP doesn't apply to it.
.arch armv8.2-a+fp16fml
.text
.global _start
_start:
    ldr x20, =controls
    ldr x0, =rows
    ldp q1, q2, [x0]
    ldr q3, [x0, #32]
1:  ldr w0, [x20], #4
    msr fpcr, x0
    msr fpsr, xzr
    mov v0.16b, v3.16b
    fmlal v0.4s, v1.4h, v2.4h
    bl show
    mov v0.16b, v3.16b
    fmlsl2 v0.4s, v1.4h, v2.4h
    bl show
    mrs x1, fpsr
    movi v0.2d, #0
    mov v0.s[0], w1
    bl show
    ldr x0, =controls_end
    cmp x20, x0
    b.ne 1b
    mov x0, #0
    mov x8, #93
    svc #0

show:
    ldr x1, =text
    mov x2, #33
    mov w3, #10
    strb w3, [x1, #32]
    mov x4, #31
    mov x5, v0.d[0]
    mov x6, v0.d[1]
2:  and w3, w5, #15
    extr x5, x6, x5, #4
    lsr x6, x6, #4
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
rows:
    .hword 0x3C00, 0x83FF, 0x0104, 0x0000, 0x7C00, 0x7E00, 0x03FF, 0x7C01
    .hword 0x03FF, 0x7BFF, 0x3C00, 0x7BFF, 0x3C00, 0x7800, 0x7800, 0x3C00
    .word 0xBF800000, 0x00000001, 0x00000000, 0x3F800000
controls:
    .word 0, 1 << 19, 1 << 26, 1 << 19 | 1 << 26, 1 << 25
controls_end:
text: .skip 33
