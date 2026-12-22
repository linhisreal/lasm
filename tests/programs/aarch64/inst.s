# exit: 0
// Instructions given as numbers.
.equ NOP, 0xD503201F
.text
.global _start
_start:
    .inst NOP, 0xD2800000 | 7 << 5 | 9  // nop, then mov x9, #7
    mov x0, x9
    bl show
    bl f
    bl show
    mov x0, #0
    mov x8, #93
    .inst 0xD4000001

f:
    .inst 0xa9be7bfd  // stp x29, x30, [sp, #-32]!
    .inst 0x910003fd  // mov x29, sp
    .inst 0xf9000bf3  // str x19, [sp, #16]
    .inst 0x52800033  // mov w19, #0x1
    .inst 0xd2800149  // mov x9, #0xa
    .inst 0x1b097e73  // mul w19, w19, w9
    .inst 0xd1000529  // sub x9, x9, #0x1
    .inst 0xb5ffffc9  // cbnz
    .inst 0x13931e69  // ror w9, w19, #7
    .inst 0xd3443e6a  // ubfx x10, x19, #4, #12
    .inst 0xca0a0d20  // eor x0, x9, x10, lsl #3
    .inst 0xf101901f  // cmp x0, #0x64
    .inst 0x9a9f8400  // csinc x0, x0, xzr, hi
    .inst 0x920c9c00  // and x0, x0, #0xff00ff00ff00ff0
    .inst 0x9ac90800  // udiv x0, x0, x9
    .inst 0x9b09cc00  // msub x0, x0, x9, x19
    .inst 0xf9400bf3  // ldr x19, [sp, #16]
    .inst 0xa8c27bfd  // ldp x29, x30, [sp], #32
    .inst 0xd503245f  // bti c
    .inst 0xd65f03c0  // ret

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
text: .skip 17
