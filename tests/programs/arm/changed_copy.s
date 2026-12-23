@ Copied functions that change themselves while they run, or are changed by what they call.
    .syntax unified
    .arm
    .text
    .globl main
work:
    push {r4, r5, r6, r7, r8, lr}
    mov r4, r0
    mov r5, r1
    mov r6, #0
    mov r8, #3
again:
    bl part
    add r6, r6, r0
    str r5, [r4, #(slot - work)]
    add r0, r4, #(slot - work)
    add r1, r0, #4
    mov r2, #0
    ldr r7, =0xf0002
    svc #0
    subs r8, r8, #1
    bne again
    mov r0, r6
    pop {r4, r5, r6, r7, r8, pc}
part:
slot:
    mov r0, #1
    bx lr
    .ltorg
@ Another function changes what follows the call.
other:
    push {r4, lr}
    add r0, r0, #(after - work)
    blx r2
after:
    mov r0, #1
    pop {r4, pc}
work_end:

poke:
    push {r7, lr}
    str r1, [r0]
    add r1, r0, #4
    mov r2, #0
    ldr r7, =0xf0002
    svc #0
    pop {r7, pc}
nothing:
    bx lr

main:
    push {r4, r5, r7, r8, r9, lr}
    mov r7, #192
    mov r0, #0
    mov r1, #4096
    mov r2, #7
    mov r3, #0x22
    mvn r4, #0
    mov r5, #0
    svc #0
    mov r8, r0
    ldr r1, =work
    ldr r2, =work_end
    sub r2, r2, r1
    bl memcpy
    mov r0, r8
    add r1, r8, #4096
    bl __clear_cache
    ldr r1, ten
    mov r0, r8
    blx r8
    bl show
    ldr r1, ten
    mov r0, r8
    blx r8
    bl show
    bl part
    bl show
    mov r0, r8
    ldr r1, ten
    ldr r2, =poke
    add r9, r8, #(other - work)
    blx r9
    bl show
    mov r0, r8
    ldr r2, =nothing
    ldr r9, =other
    blx r9
    bl show
    mov r0, #0
    pop {r4, r5, r7, r8, r9, pc}
show:
    push {r3, lr}
    mov r1, r0
    ldr r0, =text
    bl printf
    pop {r3, pc}
ten:
    mov r0, #10
    .data
text: .asciz "%d\n"
