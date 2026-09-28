# exit: 0
# vector-bits: 512
.arch armv9-a+sme
.text
.global main
main:
    stp x29, x30, [sp, #-16]!
    smstart
    ptrue p0.s
    ptrue p1.h
    mov w12, #0
    mov w0, #0x80000000
    mov z3.s, w0
    mova za0h.s[w12, 0], p0/m, z3.s
    mov z4.h, #0
    fmov z2.h, #1.0
    // p0 has every other lane off, which is +0 and isn't negated: -0 + (-0 * 1 + 0 * 1) is +0.
    fmops za0.s, p0/m, p1/m, z4.h, z2.h
    mova z5.s, p0/m, za0h.s[w12, 0]
    fmov w1, s5
    // With both lanes on it stays -0.
    mova za0h.s[w12, 0], p0/m, z3.s
    fmops za0.s, p1/m, p1/m, z4.h, z2.h
    mova z5.s, p0/m, za0h.s[w12, 0]
    fmov w2, s5
    smstop
    adrp x0, text
    add x0, x0, :lo12:text
    bl printf
    mov w0, #0
    ldp x29, x30, [sp], #16
    ret
.section .rodata
text: .string "%08x %08x\n"
