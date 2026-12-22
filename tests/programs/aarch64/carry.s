# exit: 0
// The carry instructions, bit counts and exclusive pairs.
.text
.global _start
_start:
    ldr x20, =rows
1:  ldp x21, x22, [x20], #16
    cmp x21, x22
    adc x0, x21, x22
    bl show
    cmp x21, x22
    sbc x0, x21, x22
    bl show
    cmp x21, x22
    adc w0, w21, w22
    bl show
    cmp x21, x22
    ngc x0, x22
    bl show
    cmp x21, x22
    adcs x0, x21, x22
    mrs x24, nzcv
    bl show
    mov x0, x24
    bl show
    cmp x21, x22
    sbcs x0, x21, x22
    mrs x24, nzcv
    bl show
    mov x0, x24
    bl show
    cmp x21, x22
    sbcs w0, w21, w22
    mrs x24, nzcv
    bl show
    mov x0, x24
    bl show
    cmp x21, x22
    adcs w0, w21, w22
    mrs x24, nzcv
    bl show
    mov x0, x24
    bl show
    cmp x21, x22
    ngcs x0, x21
    mrs x24, nzcv
    bl show
    mov x0, x24
    bl show
    cls x0, x21
    bl show
    cls w0, w21
    bl show
    rev64 x0, x21
    bl show
    ldr x23, =pair
    ldaxp x24, x25, [x23]
    add x24, x24, x21
    stlxp w0, x24, x22, [x23]
    bl show
    ldp x0, x24, [x23]
    bl show
    mov x0, x24
    bl show
    ldxp w24, w25, [x23]
    stxp w26, w25, w24, [x23]
    ldr x0, [x23]
    bl show
    ldr x0, =rows_end
    cmp x20, x0
    b.ne 1b
    mov x0, #0
    mov x8, #93
    svc #0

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
rows:
    .quad 0x7fffffff, 0x5eb561a421636369
    .quad 0xa02f34a6795b929e, 0x0
    .quad 0x80000000, 0x8000000000000000
    .quad 0xfee2947631162427, 0x7fffffff
    .quad 0x65aa9c8279f248b0, 0x8000000000000000
    .quad 0x7fffffff, 0x0
    .quad 0x1, 0xc21b609228ce6f24
    .quad 0x4d1fe09f0af438d2, 0x7fffffffffffffff
    .quad 0x9841811779061596, 0x100000000
    .quad 0x100000000, 0xba6676b3651c5253
    .quad 0xffffffffffffffff, 0x1
    .quad 0x80000000, 0x420b0ebe378c74dc
    .quad 0xc76abf436fa84dca, 0x100000000
    .quad 0x100000000, 0x7fffffff
rows_end:
pair: .quad 1, 2
text: .skip 17
