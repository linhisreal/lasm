# exit: 42
    .text
    .global main
main:
    ldr x0, :got:value
    ldr w0, [x0, 4]
    ldr x1, :got:value+4
    ldr w1, [x1]
    sub w1, w1, w0
    add w0, w0, w1
    ret
    .data
    .align 2
value:
    .word 1, 42
