// `casp` as it was assembled, and the same words written at run time.
.arch armv8.1-a
.data
.balign 16
cell: .quad 5, 6
.text
.global _start
_start:
    mov x0, #0
    mov x1, #4096
    mov x2, #7
    mov x3, #0x22
    mov x4, #-1
    mov x5, #0
    mov x8, #222
    svc #0
    mov x19, x0
    adr x20, words
    mov x21, #0
1:  ldr w1, [x20, x21, lsl #2]
    str w1, [x19, x21, lsl #2]
    add x21, x21, #1
    cmp x21, #8
    b.ne 1b
    dc cvau, x19
    dsb ish
    ic ivau, x19
    dsb ish
    isb

    adr x22, built
    bl all
    mov x22, x19
    bl all
    mov x0, #0
    mov x8, #93
    svc #0

all:
    mov x25, x30
    adrp x4, cell
    add x4, x4, :lo12:cell
    mov x0, #5
    mov x1, #6
    stp x0, x1, [x4]
    mov x1, #7
    mov x24, #4
2:  mov x2, #100
    mov x3, #200
    blr x22
    mov x23, x1
    bl show
    mov x0, x23
    bl show
    ldp x0, x23, [x4]
    bl show
    mov x0, x23
    bl show
    // What was there, so the next one goes through; then 32-bit pairs.
    ldp x0, x1, [x4]
    cmp x24, #2
    b.ne 3f
    ldp w0, w1, [x4]
    orr x0, x0, #1 << 40
    add x22, x22, #8
3:  subs x24, x24, #1
    b.ne 2b
    mov x30, x25
    ret

built:
    caspal x0, x1, x2, x3, [x4]
    ret
    casp w0, w1, w2, w3, [x4]
    ret
words:
    .word 0x4860fc82, 0xd65f03c0, 0x08207c82, 0xd65f03c0, 0, 0, 0, 0

show:
    stp x4, x30, [sp, #-32]!
    add x9, sp, #31
    mov w10, #10
    strb w10, [x9]
    mov x11, #10
4:  udiv x12, x0, x11
    msub x13, x12, x11, x0
    add w13, w13, #48
    strb w13, [x9, #-1]!
    mov x0, x12
    cbnz x0, 4b
    add x2, sp, #32
    sub x2, x2, x9
    mov x1, x9
    mov x0, #1
    mov x8, #64
    svc #0
    ldp x4, x30, [sp], #32
    ret
