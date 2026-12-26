# exit: 0
    .text
    .global main
main:
    adrp x1, .Lanchor
    ldr x2, [x1, #:lo12:.Lanchor]
    ldr w3, main
    ldr x0, =wide
    and x0, x0, 63
    add x0, x0, x2
    ret
    .data
    .byte 1
    .bss
    .align 3
    .set .Lanchor, . + 0
    .zero 8
    .balign 64
wide:
    .zero 4
