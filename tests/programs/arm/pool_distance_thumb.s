    .syntax unified
    .text
    .thumb
    .globl main
    .thumb_func
main:
    push {r4, lr}
    mov r1, #0
    add r1, r1, #(b - a)
    mov r2, #0
    add r2, r2, #(c - b)
    mov r3, #0
    add r3, r3, #(d - c)
    add r0, r1, r2, lsl #8
    add r0, r0, r3, lsl #16
    mov r1, r0
    ldr r0, =text
    bl printf
    mov r0, #0
    pop {r4, pc}
a:  ldr r1, =0x12345679
    .ltorg
b:  ldr r1, =0x12345679
    ldr r2, =0x22345679
c:  ldr.w r1, =0x12345679
    nop
d:  .ltorg
    .data
text: .asciz "%x\n"
