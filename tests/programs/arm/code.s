# exit: 0
# Reads its own ARM and Thumb instructions; code.out comes from qemu-arm.
    .syntax unified
    .arch armv7-a
    .text
    .global main
    .arm
main:
    push {r4, lr}
    adr r0, sample
    adr r1, sample_end
    bl sum
    bl show
    movw r1, #:lower16:sample
    movt r1, #:upper16:sample
    ldr r0, [r1, #4]
    bl show
    ldr r2, =sample
    ldrh r0, [r2, #10]
    bl show
    ldr r0, [pc, #-8]
    bl show
    ldr r0, sample+8
    bl show
    ldr r0, =copy
    ldr r1, =small
    mov r2, #16
    bl memcpy
    ldr r0, =copy
    add r1, r0, #16
    bl sum
    bl show
    ldr r0, =small
    ldr r1, =small_end
    bl sum
    bl show
    mov r0, #0
    pop {r4, pc}

@ Mixes the words from r0 up to r1 into r0.
sum:
    mov r2, #0
1:
    cmp r0, r1
    bhs 2f
    ldr r3, [r0], #4
    eor r2, r3, r2, ror #27
    b 1b
2:
    mov r0, r2
    bx lr
    .ltorg

sample:
    add r0, r1, r2, lsl #3
    ldrne r5, [r6, #24]!
    strd r2, r3, [r4], #-8
    mov r4, #0x1200
    mvnseq r3, r1
    push {r4-r6, lr}
    umull r0, r1, r2, r3
    bl sample
    ldr r9, =0x11223344
    beq sample_end
    bx lr
    .balign 16
sample_end:
    bx lr

    .thumb
    .balign 4
small:
    adds r0, r1, r2
    ldr r5, [r6, #24]
    ldr.w r5, [r6, #240]
    ite eq
    moveq r0, #1
    movne r0, #2
    push {r4, r5, lr}
    add.w r8, r9, #0xff00
    bne small
    bl small
    b.w small_end
    ldr r3, =0x11223344
    cbz r0, small_end
    nop
    pop {r4, r5, pc}
    .balign 8
small_end:
    bx lr
    .balign 4
    .arm

@ Prints r0 as eight hex digits.
show:
    push {r4, r7, lr}
    ldr r4, =line
    mov r3, #0
1:
    ror r0, r0, #28
    and r1, r0, #15
    cmp r1, #9
    addls r1, r1, #'0'
    addhi r1, r1, #'a' - 10
    strb r1, [r4, r3]
    add r3, r3, #1
    cmp r3, #8
    bne 1b
    mov r0, #1
    mov r1, r4
    mov r2, #9
    mov r7, #4
    svc #0
    pop {r4, r7, pc}

    .data
line: .ascii "00000000\n"
    .bss
    .balign 8
copy: .skip 16
