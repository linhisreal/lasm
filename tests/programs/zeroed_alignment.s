# exit: 0
    .text
    .global main
main:
    la a0, wide
    andi a0, a0, 63
    ret
    .data
    .byte 1
    .bss
    .balign 64
wide:
    .zero 4
