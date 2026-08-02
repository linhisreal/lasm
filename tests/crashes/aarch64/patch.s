    .text
    .global main
main:
    adr x0, patch
    ldr w1, [x0]
    add w1, w1, #1, lsl #10
    str w1, [x0]
    bl patch
    ret
patch:
    add x2, x2, #1
    ret
