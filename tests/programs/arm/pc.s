# exit: 0
# Code that counts bytes from pc; pc.out comes from qemu-arm.
    .syntax unified
    .arch armv7ve
    .fpu neon-vfpv4
    .text
    .arm
    .global main
main:
    push {r4-r8, lr}
    bl arm_loads
    mov r4, #0
1:
    mov r0, r4
    bl arm_add_table
    bl show
    mov r0, r4
    bl arm_ldr_table
    bl show
    mov r0, r4
    bl arm_pairs
    bl show
    add r4, r4, #1
    cmp r4, #5
    blo 1b
    bl arm_calls
    bl arm_inline
    blx thumb_part
    mov r0, #0
    pop {r4-r8, pc}

arm_loads:
    push {r4, lr}
    ldr r0, [pc, #12]
    bl show
    add r1, pc, #8
    ldr r0, [r1, #4]
    b .+16
    .word 0x11223344
    .word 0x55667788
    .word 0x99aabbcc
    bl show
    ldrd r2, r3, [pc, #4]
    add r0, r2, r3
    b 1f
    .word 1000, 234
1:
    bl show
    vldr d0, [pc, #4]
    vmov r0, r1, d0
    b 1f
    .word 7, 9
1:
    add r0, r0, r1
    bl show
    sub r1, pc, #20
    ldr r0, [r1]
    bl show
    ldr r0, =0x12345678
    b 1f
    .ltorg
1:
    bl show
    ldr r0, [pc, #-16]
    bl show
    pop {r4, pc}

arm_add_table:
    cmp r0, #3
    addls pc, pc, r0, asl #2
    b 9f
    b 1f
    b 2f
    b 3f
    b 4f
1:  mov r0, #10
    bx lr
2:  mov r0, #20
    bx lr
3:  mov r0, #30
    bx lr
4:  mov r0, #40
    bx lr
9:  mov r0, #99
    bx lr

arm_ldr_table:
    cmp r0, #3
    ldrls pc, [pc, r0, lsl #2]
    b 9f
    .word 1f, 2f, 3f, 4f
1:  mov r0, #11
    bx lr
2:  mov r0, #21
    bx lr
3:  mov r0, #31
    bx lr
4:  mov r0, #41
    bx lr
9:  mov r0, #98
    bx lr

arm_pairs:
    and r0, r0, #3
    mov r1, r0
    add pc, pc, r1, lsl #3
    nop
    mov r0, #100
    bx lr
    mov r0, #101
    bx lr
    mov r0, #102
    bx lr
    mov r0, #103
    bx lr

arm_calls:
    push {r4, lr}
    ldr r3, =seven
    mov lr, pc
    bx r3
    bl show
    add lr, pc, #4
    ldr r3, =seven
    bx r3
    bl show
    adr r3, seven + 8
    blx r3
    bl show
    pop {r4, pc}
seven:
    mov r0, #7
    bx lr
    mov r0, #8
    bx lr

@ The text after the call is the argument, and the callee returns past it.
arm_inline:
    push {r4, lr}
    bl say
    .asciz "inline text\n"
    .align 2
    bl say
    .asciz "again\n"
    .align 2
    pop {r4, pc}
say:
    mov r1, lr
    mov r2, #0
1:
    ldrb r3, [lr], #1
    cmp r3, #0
    addne r2, r2, #1
    bne 1b
    add lr, lr, #3
    bic lr, lr, #3
    push {r7, lr}
    mov r0, #1
    mov r7, #4
    svc #0
    pop {r7, pc}

    .thumb
    .thumb_func
thumb_part:
    push {r4-r7, lr}
    bl thumb_loads
    movs r4, #0
1:
    mov r0, r4
    bl thumb_add_pc
    blx show
    mov r0, r4
    bl thumb_tbb
    blx show
    mov r0, r4
    bl thumb_lr_table
    blx show
    mov r0, r4
    bl thumb_ldr_pc
    blx show
    mov r0, r4
    bl thumb_steps
    blx show
    adds r4, #1
    cmp r4, #4
    blo 1b
    bl thumb_inline
    pop {r4-r7, pc}

    .thumb_func
thumb_loads:
    push {r4, lr}
    ldr r0, [pc, #8]
    blx show
    nop
    b 1f
    .align 2
    .word 0x01020304
1:
    mov r0, pc
    adr r1, 2f
    subs r0, r1, r0
    blx show
    mov r1, pc
    add r1, #6
    ldrh r0, [r1]
    b 1f
2:
    .hword 0xbeef, 0xcafe
1:
    blx show
    b .+6
    movs r0, #1
    movs r0, #2
    blx show
    ldr r0, =0x89abcdef
    ldr r8, =0x89abcdef
    add r0, r8
    b 1f
    .ltorg
1:
    blx show
    pop {r4, pc}

    .thumb_func
thumb_add_pc:
    lsls r0, r0, #1
    add pc, r0
    nop
    b 1f
    b 2f
    b 3f
    movs r0, #54
    bx lr
1:  movs r0, #51
    bx lr
2:  movs r0, #52
    bx lr
3:  movs r0, #53
    bx lr

    .thumb_func
thumb_tbb:
    tbb [pc, r0]
    .byte 2, 4, 6, 8
    movs r0, #61
    bx lr
    movs r0, #62
    bx lr
    movs r0, #63
    bx lr
    movs r0, #64
    bx lr

    .thumb_func
thumb_lr_table:
    push {r4, lr}
    bl step
    .byte 2, 4, 6, 8
    movs r0, #71
    pop {r4, pc}
    movs r0, #72
    pop {r4, pc}
    movs r0, #73
    pop {r4, pc}
    movs r0, #74
    pop {r4, pc}
    .thumb_func
step:
    mov r1, lr
    lsrs r1, r1, #1
    lsls r1, r1, #1
    ldrb r1, [r1, r0]
    lsls r1, r1, #1
    add lr, r1
    bx lr

    .thumb_func
thumb_ldr_pc:
    adr r1, 9f
    ldr pc, [r1, r0, lsl #2]
    .align 2
9:
    .word 1f + 1, 2f + 1, 3f + 1, 4f + 1
1:  movs r0, #81
    bx lr
2:  movs r0, #82
    bx lr
3:  movs r0, #83
    bx lr
4:  movs r0, #84
    bx lr

    .thumb_func
thumb_steps:
    adr r1, 1f
    adds r1, r1, r0, lsl #2
    adds r1, r1, #1
    bx r1
    .align 2
1:
    adds r0, #90
    bx lr
    adds r0, #100
    bx lr
    adds r0, #110
    bx lr
    adds r0, #120
    bx lr

    .thumb_func
thumb_inline:
    push {r4, lr}
    bl thumb_say
    .asciz "from Thumb\n"
    .align 1
    pop {r4, pc}
    .thumb_func
thumb_say:
    mov r3, lr
    subs r3, #1
    mov r1, r3
    movs r2, #0
1:
    ldrb r0, [r3]
    adds r3, #1
    cbz r0, 2f
    adds r2, #1
    b 1b
2:
    adds r3, #1
    lsrs r3, r3, #1
    lsls r3, r3, #1
    adds r3, #1
    push {r3, r7}
    movs r0, #1
    movs r7, #4
    svc #0
    pop {r3, r7}
    bx r3

    .arm
@ Prints r0 in hexadecimal and keeps every register but the flags.
show:
    push {r0-r3, r7, r12, lr}
    sub sp, sp, #12
    mov r3, #8
    mov r2, sp
1:
    lsr r1, r0, #28
    lsl r0, r0, #4
    cmp r1, #10
    addlo r1, r1, #48
    addhs r1, r1, #87
    strb r1, [r2], #1
    subs r3, r3, #1
    bne 1b
    mov r1, #10
    strb r1, [r2]
    mov r0, #1
    mov r1, sp
    mov r2, #9
    mov r7, #4
    svc #0
    add sp, sp, #12
    pop {r0-r3, r7, r12, pc}
