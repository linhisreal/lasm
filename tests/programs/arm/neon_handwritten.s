# exit: 0
    .syntax unified
    .arch armv7ve
    .fpu neon
    .global main
    .data
    .balign 16
numbers: .word 1, 2, 3, 4, 5, 6, 7, 8
line:    .ascii "0000000000000000\n"
    .text
main:
    push {r4-r8, lr}
    ldr r4, =numbers
    vld1.64 {d0, d1}, [r4, :128]!
    vld1.64 d2, [r4, :64]!
    vld1.32 {d3[0]}, [r4, :32]!
    vld1.32 d3[1], [r4]
    vadd.i32 q0, q0, q1
    ldr r5, =numbers
    vst1.64 d1, [r5]!
    vst1.32 d0[1], [r5]!
    ldr r5, =numbers
    ldmia r5, {r0, r1, r2, r3}
    add r6, r0, r1, lsl #8
    add r6, r6, r2, lsl #16
    mrrc p15, 1, r0, r1, c14
    mrrc p15, 1, r2, r3, c14
    subs r2, r2, r0
    sbcs r3, r3, r1
    addlt r6, r6, #1 << 24
    ldr r7, =line + 16
1:  and r0, r6, #15
    cmp r0, #10
    addlt r0, r0, #'0'
    addge r0, r0, #'a' - 10
    strb r0, [r7, #-1]!
    lsrs r6, r6, #4
    bne 1b
    mov r0, #1
    ldr r1, =line
    mov r2, #17
    mov r7, #4
    svc #0
    mov r0, #0
    pop {r4-r8, pc}
