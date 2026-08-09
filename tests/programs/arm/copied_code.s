# exit: 0
@ Copies A32 and Thumb functions into memory and calls the copies.
.syntax unified
.arch armv7ve
.fpu neon-vfpv4
.text
.arm
.global _start
_start:
    mov r0, #0
    mov r1, #4096
    mov r2, #7
    mov r3, #0x22
    mvn r4, #0
    mov r5, #0
    mov r7, #192
    svc #0
    mov r8, r0

    ldr r1, =work
    ldr r2, =work_end
    sub r2, r2, r1
    bl copy
    mov r0, #10
    blx r8
    bl show

    add r0, r8, #1024
    ldr r1, =thumb_work
    bic r1, r1, #1
    ldr r2, =thumb_end
    sub r2, r2, r1
    bl copy
    mov r0, #7
    add r9, r8, #1024
    orr r9, r9, #1
    blx r9
    bl show

    @ The same place again, with other code.
    mov r0, r8
    ldr r1, =twice
    mov r2, #8
    bl copy
    mov r0, #21
    blx r8
    bl show
    mov r0, #0
    mov r7, #1
    svc #0

copy:
    push {r4, r7, lr}
    add r3, r0, r2
    mov r4, r0
1:  ldrb r5, [r1], #1
    strb r5, [r4], #1
    cmp r4, r3
    bne 1b
    mov r1, r3
    mov r2, #0
    movw r7, #2
    movt r7, #15
    svc #0
    pop {r4, r7, pc}

work:
    push {r4, r5, lr}
    mov r4, #0
    mov r5, r0
1:  sub r5, r5, #1
    and r0, r5, #3
    bl pick
    add r4, r4, r0
    cmp r5, #0
    bne 1b
    vldr s0, factor
    vmov s1, r4
    vcvt.f32.s32 s1, s1
    vmul.f32 s0, s0, s1
    vcvt.s32.f32 s0, s0
    vmov r0, s0
    pop {r4, r5, pc}
pick:
    adr r3, numbers
    ldr r0, [r3, r0, lsl #2]
    bx lr
factor: .float 2.5
numbers: .word 3, -1, 40, 1000
work_end:

twice:
    add r0, r0, r0
    bx lr

.thumb
.thumb_func
.type thumb_work, %function
thumb_work:
thumb_start:
    push {r4, lr}
    movs r4, #0
1:  mla r4, r4, r0, r0
    subs r0, #1
    bne 1b
    ldr r1, big
    eor r0, r4, r1
    pop {r4, pc}
    .balign 4
big: .word 0x12345678
thumb_end:
.arm
.balign 4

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

.data
text: .skip 9
