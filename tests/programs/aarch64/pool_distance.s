    .text
    .globl main
main:
    stp x29, x30, [sp, #-16]!
    mov w1, #0
    add w1, w1, #(b - a)
    ldr x0, =text
    bl printf
    mov w0, #0
    ldp x29, x30, [sp], #16
    ret
    .ltorg
a:  ldr x1, =0x1234567912345678
    .ltorg
b:  nop
    .data
text: .asciz "%x\n"
