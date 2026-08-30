@ Copied functions that change themselves while they run, or are changed by what they call.
    .syntax unified
    .thumb
    .text
    .globl main
    .balign 4
work_base:
    .thumb_func
work:
    push {r4, r5, r6, r7, r8, lr}
    mov r4, r0
    mov r5, r1
    mov r6, #0
    mov r8, #3
again:
    bl part
    add r6, r6, r0
    str r5, [r4, #(slot - work_base)]
    add r0, r4, #(slot - work_base)
    add r1, r0, #4
    mov r2, #0
    ldr r7, =0xf0002
    svc #0
    subs r8, r8, #1
    bne again
    mov r0, r6
    pop {r4, r5, r6, r7, r8, pc}
    .thumb_func
part:
slot:
    mov.w r0, #1
    bx lr
    .ltorg
@ Another function changes what follows the call.
other_base:
    .thumb_func
other:
    push {r4, lr}
    add r0, r0, #(after - work_base)
    blx r2
after:
    mov.w r0, #1
    pop {r4, pc}
    .balign 4
work_end:

    .thumb_func
poke:
    push {r7, lr}
    str r1, [r0]
    add r1, r0, #4
    mov r2, #0
    ldr r7, =0xf0002
    svc #0
    pop {r7, pc}
    .thumb_func
nothing:
    bx lr

    .thumb_func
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
    bic r1, r1, #1
    ldr r2, =work_end
    bic r2, r2, #1
    sub r2, r2, r1
    bl memcpy
    mov r0, r8
    add r1, r8, #4096
    bl __clear_cache
    ldr r1, ten
    mov r0, r8
    add r9, r8, #1
    blx r9
    bl show
    ldr r1, ten
    mov r0, r8
    add r9, r8, #1
    blx r9
    bl show
    bl part
    bl show
    mov r0, r8
    ldr r1, ten
    ldr r2, =poke
    add r9, r8, #(other_base - work_base)
    orr r9, r9, #1
    blx r9
    bl show
    mov r0, r8
    ldr r2, =nothing
    ldr r9, =other
    blx r9
    bl show
    mov r0, #0
    pop {r4, r5, r7, r8, r9, pc}
    .thumb_func
show:
    push {r3, lr}
    mov r1, r0
    ldr r0, =text
    bl printf
    pop {r3, pc}
    .balign 4
ten:
    mov.w r0, #10
    .data
text: .asciz "%d\n"
