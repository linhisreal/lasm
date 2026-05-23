# exit: 2
@ Nested calls, stack frames, conditional execution and ldm/stm.
    .syntax unified
    .arm
    .data
nums: .word 3, 9, 1, 7, 12, 5
sums: .space 16

    .text
    .global main
main:
    push {r4-r7, lr}
    ldr r0, =nums
    mov r1, #6
    bl max
    mov r4, r0
    ldr r0, =nums
    ldm r0, {r1, r2, r3}
    add r1, r1, r2
    add r1, r1, r3
    ldr r5, =sums
    stmia r5!, {r1, r4}
    ldr r6, =sums
    ldr r7, [r6, #4]
    sub r5, r5, r6
    add r0, r1, r7
    add r0, r0, r5, lsl #1
    adds r0, r0, r4, lsr #2
    addne r0, r0, #4
    cmp r0, #100
    movgt r0, #0
    rsb r0, r0, #50
    pop {r4-r7, pc}

@ The largest of r1 words at r0.
max:
    push {r4, lr}
    ldr r2, [r0], #4
    subs r1, r1, #1
    beq 2f
1:
    ldr r3, [r0], #4
    cmp r3, r2
    movgt r2, r3
    subs r1, r1, #1
    bne 1b
2:
    mov r0, r2
    pop {r4, pc}
