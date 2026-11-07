# exit: 44
    .text
    .global main
main:
    mov x1, #-1
    uxtw x0, w1
    uxtw x1, w1
    cmp x0, x1
    lsr x2, x0, #32
    cset w3, eq
    mov w0, #43
    add x0, x0, x2
    add w0, w0, w3
    ret
