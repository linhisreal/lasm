# exit: 0
    .text
    .globl main
main:
    stp x29, x30, [sp, #-16]!
    mov w0, #0x1f
    bl fetestexcept
    bl digit
    fmov d1, #1.0
    fmov d2, #3.0
    fdiv d3, d1, d2
    fmov x0, d3
    bl digit
    mov w0, #0x1f
    bl fetestexcept
    lsr w0, w0, #1
    bl digit
    mov w0, #0x1f
    bl feclearexcept
    fmov d1, #1.0
    fsub d2, d1, d1
    fdiv d3, d1, d2
    fdiv d3, d2, d2
    mov w0, #0x1f
    bl fetestexcept
    bl digit
    mov w0, #2
    bl feclearexcept
    mov w0, #0x1f
    bl fetestexcept
    bl digit
    mov w0, #0x400000
    bl fesetround
    bl digit
    bl fegetround
    lsr w0, w0, #22
    bl digit
    fmov d1, #1.0
    fmov d2, #3.0
    fdiv d3, d1, d2
    fmov x0, d3
    bl digit
    fmov d0, #2.5
    bl lrint
    bl digit
    mov w0, #0x800000
    bl fesetround
    fmov d0, #2.5
    bl lrint
    bl digit
    mov w0, #0x400
    bl fesetround
    bl digit
    bl fegetround
    lsr w0, w0, #22
    bl digit
    msr fpsr, xzr
    movi v0.4s, #0x7f, lsl #24
    sqadd v1.4s, v0.4s, v0.4s
    mrs x0, fpsr
    lsr w0, w0, #27
    bl digit
    mov w0, #0x90000000
    msr nzcv, x0
    cset w0, vs
    bl digit
    mrs x0, nzcv
    lsr w0, w0, #28
    bl digit
    mov x0, #-1
    msr fpsr, x0
    mrs x0, fpsr
    lsr w0, w0, #4
    bl digit
    msr fpcr, xzr
    msr fpsr, xzr
    mov w0, #0
    ldp x29, x30, [sp], #16
    ret
digit:
    and w0, w0, #15
    add w0, w0, #65
    ldr x1, =char
    strb w0, [x1]
    mov w2, #10
    strb w2, [x1, #1]
    mov x0, #1
    mov x2, #2
    mov x8, #64
    svc #0
    ret
    .ltorg
    .bss
char:
    .space 4
