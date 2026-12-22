# exit: 0
.syntax unified
.arch armv7-a
.fpu neon-vfpv4
.text
.thumb
.global _start
.type _start, %function
_start:
    ldr r0, =value
    lsr r0, r0, #12
    lsl r0, r0, #12
    mov r1, #8192
    mov r2, #7
    mov r7, #125
    svc #0
    bl value
    bl show
    bl halves
    bl show
    adr r4, pool
    ldr r1, [r4, #4]
    add r1, r1, #0x110
    str r1, [r4, #4]
    str r1, [r4, #8]
    bl value
    bl show
    bl halves
    bl show
    movs r5, #3
2:  adr r4, pool
    ldr r0, =0x12345678
    add r3, r0, r5
    str r3, [r4, #4]
    subs r5, r5, #1
    bne 2b
    bl show
    bl far
    bl show
    mov r0, #0
    mov r7, #1
    svc #0
.type value, %function
value:
    ldr r0, =0x12345678
    bx lr
.type halves, %function
halves:
    vldr s1, =0x12345678
    vldr d1, =0x9abcdef012345678
    vmov r1, s1
    vmov r2, r3, d1
    add r0, r1, r2
    eor r0, r0, r3
    ldr r1, =0x5
    add r0, r0, r1
    bx lr
.balign 8
pool:
    .ltorg
.type show, %function
show:
    push {r1, r4, r5, lr}
    ldr r1, =line
    mov r2, #7
5:  and r4, r0, #15
    add r4, r4, #97
    strb r4, [r1, r2]
    lsr r0, r0, #4
    subs r2, r2, #1
    bpl 5b
    mov r0, #1
    mov r2, #9
    mov r7, #4
    svc #0
    pop {r1, r4, r5, pc}
.type far, %function
far:
    ldr r0, =line
    movw r1, #:lower16:line
    movt r1, #:upper16:line
    sub r0, r0, r1
    bx lr
.data
line: .ascii "00000000\n"
