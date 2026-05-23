    .syntax unified
    .arm
    .data
msg: .ascii "hello\n"

    .text
    .global main
main:
    mov r0, #1
    ldr r1, =msg
    mov r2, #6
    mov r7, #4
    svc #0
    mov r0, #0
    bx lr
