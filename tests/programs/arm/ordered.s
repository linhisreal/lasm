# exit: 0
    .syntax unified
    .arch armv8-a
    .data
    .p2align 3
cells: .word 0, 0, 0x8081f2f3, 0x7f123456
line: .ascii "00000000\n"
    .text
    .global _start
    .arm
_start:
    ldr r1, =cells
    ldr r2, =0x89abcdef
    stl r2, [r1]
    stlb r2, [r1]
    add r3, r1, #4
    stlh r2, [r3]
    lda r4, [r1]
    ldab r5, [r1]
    ldah r6, [r3]
    bl mix
againa:
    ldaex r4, [r1]
    add r4, r4, #3
    stlex r5, r4, [r1]
    cmp r5, #0
    bne againa
    ldaexd r6, r7, [r1]
    adds r6, r6, r7
    adc r7, r7, #0
    stlexd r8, r6, r7, [r1]
    ldaexb r5, [r1]
    stlexb r9, r4, [r1]
    ldaexh r8, [r3]
    stlexh r9, r5, [r3]
    ldr r4, [r1]
    ldr r6, [r1, #4]
    bl mix
    mcr p15, 0, r0, c7, c10, 5
    sevl
    csdb
    cmp r4, r4
    ldaeq r4, [r3]
    stlne r2, [r3]
    add r8, r1, #8
    ldrt r4, [r8], #4
    ldrbt r5, [r8], #-3
    ldrsbt r6, [r8], #1
    bl mix
    ldrht r4, [r8], #-2
    ldrsht r5, [r8]
    strt r4, [r8], #4
    strbt r4, [r8], #1
    mov r6, #1
    strht r5, [r8], r6
    sub r6, r8, r1
    ldr r5, [r1, #12]
    bl mix
    ldr r0, =thumb
    blx r0
    mov r0, #0
    mov r7, #1
    svc #0
    .ltorg
@ Prints r4, r5 and r6 mixed into one word.
    .type mix, %function
mix:
    push {r0-r9, lr}
    eor r8, r4, r5, ror #9
    eor r8, r8, r6, ror #21
    ldr r1, =line
    mov r2, #7
1:  and r3, r8, #15
    cmp r3, #10
    addlt r3, r3, #48
    addge r3, r3, #87
    strb r3, [r1, r2]
    lsr r8, r8, #4
    subs r2, r2, #1
    bpl 1b
    mov r0, #1
    mov r2, #9
    mov r7, #4
    svc #0
    pop {r0-r9, pc}
    .ltorg
    .thumb
    .thumb_func
thumb:
    push {r4-r11, lr}
    ldr r1, =cells
    ldr r2, =0x89abcdef
    stl r2, [r1]
    stlb r2, [r1]
    add r3, r1, #4
    stlh r2, [r3]
    lda r4, [r1]
    ldab r5, [r1]
    ldah r6, [r3]
    bl mix
againt:
    ldaex r4, [r1]
    add r4, r4, #3
    stlex r5, r4, [r1]
    cmp r5, #0
    bne againt
    ldaexd r6, r7, [r1]
    adds r6, r6, r7
    adc r7, r7, #0
    stlexd r8, r6, r7, [r1]
    ldaexb r5, [r1]
    stlexb r9, r4, [r1]
    ldaexh r8, [r3]
    stlexh r9, r5, [r3]
    ldr r4, [r1]
    ldr r6, [r1, #4]
    bl mix
    dbg #1
    ldrt r4, [r1, #8]
    ldrbt r5, [r1, #9]
    ldrsbt r6, [r1, #9]
    bl mix
    ldrht r4, [r1, #10]
    ldrsht r5, [r1, #10]
    strt r4, [r1, #12]
    strbt r4, [r1, #14]
    strht r5, [r1, #8]
    ldrd r5, r6, [r1, #8]
    bl mix
    pop {r4-r11, pc}
    .ltorg
