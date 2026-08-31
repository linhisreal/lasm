# exit: 6
@ Code a program writes that reads the thread pointer, in A32 and in Thumb.
    .syntax unified
    .arm
    .text
    .globl main
main:
    push {r4, r5, r6, lr}
    mov r0, #0
    mov r1, #4096
    mov r2, #7
    mov r3, #0x22
    mvn r4, #0
    mov r5, #0
    mov r7, #192
    svc #0
    mov r6, r0

    @ mrc p15, 0, r0, c13, c0, 3; bx lr
    ldr r1, =0xee1d0f70
    ldr r2, =0xe12fff1e
    stm r6, {r1, r2}
    @ The same in Thumb.
    ldr r1, =0x0f70ee1d
    ldr r2, =0x00004770
    str r1, [r6, #8]
    str r2, [r6, #12]
    mov r0, r6
    add r1, r6, #16
    mov r2, #0
    ldr r7, =0xf0002
    svc #0

    blx r6
    mrc p15, 0, r4, c13, c0, 3
    subs r5, r0, r4
    add r1, r6, #9
    blx r1
    subs r0, r0, r4
    orr r0, r0, r5
    add r0, r0, #6
    pop {r4, r5, r6, pc}
    .ltorg
