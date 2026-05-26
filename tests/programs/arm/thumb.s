# exit: 42
    .syntax unified
    .text
    .global main
    .arm
main:
    push {r4-r8, lr}
    ldr r0, =from_thumb
    blx r0
    mov r4, r0
    adr r0, 1f + 1
    mov lr, pc
    bx r0
    b 2f
    .thumb
1:
    adds r4, r4, #1
    bx lr
    .arm
2:
    mov r0, r4
    bl print_num
    blx table_sum
    bl print_num
    blx halves
    bl print_num
    mov r0, #42
    pop {r4-r8, pc}

    .thumb
    .thumb_func
from_thumb:
    push.w {r4, lr}
    movs r4, #0
    movs r1, #10
.Lloop:
    ands.w r2, r1, #1
    ite ne
    addne r4, r4, r1
    subeq.n r4, r4, #1
    subs r1, r1, #1
    bne .Lloop
    cbz r1, .Lpc
    movs r4, #99
.Lpc:
    movs r1, #7
    cbnz r1, .Lhere
    movs r4, #99
.Lhere:
    cmp r1, #7
    itttt eq
    addeq r4, r4, #100
    moveq r3, #1
    lsleq r3, r3, #10
    addeq r4, r4, r3
    ldr r0, .Lmsg
.Lbase:
    add r0, pc
    ldrb r0, [r0]
    add r0, r0, r4
    pop.w {r4, pc}
    .p2align 2
.Lmsg:
    .long text - (.Lbase + 4)

@ Runs every entry of a byte table, whose offsets are far apart in lasm's four-byte slots.
    .thumb_func
table_sum:
    push {r4, r5, lr}
    movs r4, #0
    movs r5, #0
.Lnext:
    cmp r5, #3
    bhi .Ldone
.Ltb:
    tbb [pc, r5]
.Ltable:
    .byte (.Lcase0 - (.Ltb + 4)) / 2
    .byte (.Lcase1 - .Ltable) / 2, (.Lcase2 - .Ltable) / 2
    .byte (.Lcase0 - .Ltable) / 2
    .p2align 1
.Lcase0:
    adds r4, #1
    b .Lstep
.Lcase1:
    adds r4, #10
    b .Lstep
.Lcase2:
    adds r4, #100
.Lstep:
    adds r5, #1
    b .Lnext
.Ldone:
    mov r0, r4
    pop {r4, r5, pc}

    .thumb_func
halves:
    movs r1, #1
    tbh [pc, r1, lsl #1]
.Lwide:
    .2byte (.Lbad - .Lwide) / 2
    .hword (.Lgood - .Lwide) / 2
.Lbad:
    movs r0, #0
    bx lr
.Lgood:
    movw r0, #1234
    orn r1, r1, r1
    rsbs r1, #0
    adds r0, r0, r1
    addw r0, r0, #4000
    subw r0, r0, #1
    bx lr

    .p2align 2
    .arm
print_num:
    push {r4, lr}
    ldr r1, =buf + 11
    mov r3, #10
1:
    udiv r2, r0, r3
    mls r12, r2, r3, r0
    add r12, r12, #48
    strb r12, [r1, #-1]!
    movs r0, r2
    bne 1b
    ldr r2, =buf + 12
    sub r2, r2, r1
    mov r0, #1
    mov r7, #4
    svc #0
    pop {r4, pc}

    .data
text: .ascii "A"
buf: .ascii "           \n"
