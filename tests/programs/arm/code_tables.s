# exit: 0
@ Reads machine code through addresses kept in tables, lists and structures.
.syntax unified
.arch armv7ve
.fpu neon-vfpv4
.text
.arm
.global _start
_start:
    ldr r5, =table
    mov r6, #0
1:  add r3, r5, r6, lsl #3
    ldm r3, {r0, r1}
    bl sum
    bl show
    add r6, r6, #1
    cmp r6, #3
    bne 1b

    movw r8, #:lower16:head
    movt r8, #:upper16:head
    ldr r8, [r8]
2:  ldr r0, [r8, #4]
    mov r1, #1
    bl sum
    bl show
    ldr r8, [r8]
    cmp r8, #0
    bne 2b

    sub sp, sp, #16
    vldr d16, [r5, #8]
    vstr d16, [sp, #8]
    mov r0, sp
    ldr r1, =twice
    bl install
    ldr r3, [sp]
    ldr r0, [r3]
    bl show
    add r3, sp, #8
    ldr r3, [r3]
    ldr r0, [r3, #4]
    bl show
    add sp, sp, #16
    mov r0, #0
    mov r7, #1
    svc #0

install:
    str r1, [r0]
    bx lr

sum:
    bic r0, r0, #1
    mov r2, #0
1:  ldr r3, [r0], #4
    eor r2, r3, r2, ror #27
    subs r1, r1, #1
    bne 1b
    mov r0, r2
    bx lr

show:
    ldr r1, =text
    mov r2, #8
2:  lsr r3, r0, #28
    lsl r0, r0, #4
    cmp r3, #10
    addlo r3, r3, #48
    addhs r3, r3, #87
    strb r3, [r1], #1
    subs r2, r2, #1
    bne 2b
    mov r3, #10
    strb r3, [r1]
    mov r0, #1
    ldr r1, =text
    mov r2, #9
    mov r7, #4
    svc #0
    bx lr

.arm
.p2align 2
twice:
    add r0, r0, r0
    bx lr
half:
    vmov.f32 s1, #0.5
    vmul.f32 s0, s0, s1
    bx lr
.thumb
.thumb_func
.type swap, %function
swap:
    vrev64.32 q0, q0
    bx lr
    nop

.data
.balign 4
table:
    .word twice, 2
    .word half, 3
    .word swap, 2
first:
    .word second, half
second:
    .word 0, swap
head:
    .word first
text: .skip 9
