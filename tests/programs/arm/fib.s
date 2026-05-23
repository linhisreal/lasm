@ fib(47) fits in 32 bits; printing divides by 10 with umull by the reciprocal.
    .syntax unified
    .arm
    .bss
buf: .space 16

    .text
    .global main
main:
    push {r4, lr}
    mov r4, #0
1:
    mov r0, r4
    bl fib
    bl print_u32
    add r4, r4, #1
    cmp r4, #47
    ble 1b
    mov r0, #0
    pop {r4, pc}

fib:
    mov r1, #0
    mov r2, #1
    cmp r0, #0
    beq 2f
1:
    add r3, r1, r2
    mov r1, r2
    mov r2, r3
    subs r0, r0, #1
    bne 1b
2:
    mov r0, r1
    bx lr

@ Digits are written backwards from the end of buf, newline last.
print_u32:
    push {r4, r5, r6, lr}
    ldr r1, =buf + 15
    mov r2, #10
    strb r2, [r1]
    mov r3, #1
    ldr r4, =0xCCCCCCCD
1:
    umull r5, r6, r0, r4
    lsr r6, r6, #3
    add r5, r6, r6, lsl #2
    sub r5, r0, r5, lsl #1
    add r5, r5, #'0'
    strb r5, [r1, #-1]!
    add r3, r3, #1
    movs r0, r6
    bne 1b
    mov r2, r3
    mov r0, #1
    mov r7, #4
    svc #0
    pop {r4, r5, r6, pc}
