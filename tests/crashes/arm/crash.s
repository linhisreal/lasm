    .data
digits: .zero 24
    .text
main:
    push {r11, lr}
    mov r0, #10
    bl fib
    bl print_u32
    pop {r11, pc}
fib:
    cmp r0, #2
    bxlt lr
    push {r4, r5, r11, lr}
    mov r4, r0
    sub r0, r0, #1
    bl fib
    mov r5, r0
    sub r0, r4, #2
    bl fib
    add r0, r0, r5
    pop {r4, r5, r11, pc}
print_u32:
    ldr r1, =digits
    add r1, r1, #0x200000
    strb r0, [r1, #23]
    bx lr
