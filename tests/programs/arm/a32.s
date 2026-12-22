    .syntax unified
    .arm
    .data
table:
    .word 0x10203040
    .word 0x20406080
    .word 0x306090c0
    .word 0x4080c100
    .word 0x50a0f140
    .word 0x60c12180
    .word 0x70e151c0
    .word 0x81018200
    .word 0x9121b240
    .word 0xa141e280
    .word 0xb16212c0
    .word 0xc1824300
    .p2align 3
scratch: .space 64
hexbuf: .ascii "00000000 0\n"
    .text
    .global main
main:
    push {r4-r11, lr}
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmn r0, #0
    adds r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmn r0, #0
    subs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmn r0, #0
    rsbs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmn r0, #0
    adcs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmn r0, #0
    sbcs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmn r0, #0
    rscs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmn r0, #0
    ands r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmn r0, #0
    orrs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmn r0, #0
    eors r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmn r0, #0
    bics r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmn r0, #0
    add r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmn r0, #0
    adc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmn r0, #0
    sbc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmn r0, #0
    rsc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmn r0, #0
    cmp r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmn r0, #0
    cmn r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmn r0, #0
    tst r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmn r0, #0
    teq r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmp r0, r0
    adds r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmp r0, r0
    subs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmp r0, r0
    rsbs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmp r0, r0
    adcs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmp r0, r0
    sbcs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmp r0, r0
    rscs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmp r0, r0
    ands r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmp r0, r0
    orrs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmp r0, r0
    eors r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmp r0, r0
    bics r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmp r0, r0
    add r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmp r0, r0
    adc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmp r0, r0
    sbc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmp r0, r0
    rsc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmp r0, r0
    cmp r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmp r0, r0
    cmn r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmp r0, r0
    tst r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    cmp r0, r0
    teq r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmn r0, #0
    adds r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmn r0, #0
    subs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmn r0, #0
    rsbs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmn r0, #0
    adcs r0, r1, r2
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmn r0, #0
    sbcs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmn r0, #0
    rscs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmn r0, #0
    ands r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmn r0, #0
    orrs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmn r0, #0
    eors r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmn r0, #0
    bics r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmn r0, #0
    add r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmn r0, #0
    adc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmn r0, #0
    sbc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmn r0, #0
    rsc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmn r0, #0
    cmp r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmn r0, #0
    cmn r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmn r0, #0
    tst r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmn r0, #0
    teq r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmp r0, r0
    adds r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmp r0, r0
    subs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmp r0, r0
    rsbs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmp r0, r0
    adcs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmp r0, r0
    sbcs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmp r0, r0
    rscs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmp r0, r0
    ands r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmp r0, r0
    orrs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmp r0, r0
    eors r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmp r0, r0
    bics r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmp r0, r0
    add r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmp r0, r0
    adc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmp r0, r0
    sbc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmp r0, r0
    rsc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmp r0, r0
    cmp r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmp r0, r0
    cmn r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmp r0, r0
    tst r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    cmp r0, r0
    teq r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmn r0, #0
    adds r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmn r0, #0
    subs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmn r0, #0
    rsbs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmn r0, #0
    adcs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmn r0, #0
    sbcs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmn r0, #0
    rscs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmn r0, #0
    ands r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmn r0, #0
    orrs r0, r1, r2
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmn r0, #0
    eors r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmn r0, #0
    bics r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmn r0, #0
    add r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmn r0, #0
    adc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmn r0, #0
    sbc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmn r0, #0
    rsc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmn r0, #0
    cmp r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmn r0, #0
    cmn r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmn r0, #0
    tst r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmn r0, #0
    teq r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmp r0, r0
    adds r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmp r0, r0
    subs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmp r0, r0
    rsbs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmp r0, r0
    adcs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmp r0, r0
    sbcs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmp r0, r0
    rscs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmp r0, r0
    ands r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmp r0, r0
    orrs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmp r0, r0
    eors r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmp r0, r0
    bics r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmp r0, r0
    add r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmp r0, r0
    adc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmp r0, r0
    sbc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmp r0, r0
    rsc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmp r0, r0
    cmp r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmp r0, r0
    cmn r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmp r0, r0
    tst r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    cmp r0, r0
    teq r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmn r0, #0
    adds r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmn r0, #0
    subs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmn r0, #0
    rsbs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmn r0, #0
    adcs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmn r0, #0
    sbcs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmn r0, #0
    rscs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmn r0, #0
    ands r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmn r0, #0
    orrs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmn r0, #0
    eors r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmn r0, #0
    bics r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmn r0, #0
    add r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmn r0, #0
    adc r0, r1, r2
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmn r0, #0
    sbc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmn r0, #0
    rsc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmn r0, #0
    cmp r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmn r0, #0
    cmn r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmn r0, #0
    tst r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmn r0, #0
    teq r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmp r0, r0
    adds r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmp r0, r0
    subs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmp r0, r0
    rsbs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmp r0, r0
    adcs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmp r0, r0
    sbcs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmp r0, r0
    rscs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmp r0, r0
    ands r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmp r0, r0
    orrs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmp r0, r0
    eors r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmp r0, r0
    bics r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmp r0, r0
    add r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmp r0, r0
    adc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmp r0, r0
    sbc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmp r0, r0
    rsc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmp r0, r0
    cmp r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmp r0, r0
    cmn r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmp r0, r0
    tst r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    cmp r0, r0
    teq r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmn r0, #0
    adds r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmn r0, #0
    subs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmn r0, #0
    rsbs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmn r0, #0
    adcs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmn r0, #0
    sbcs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmn r0, #0
    rscs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmn r0, #0
    ands r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmn r0, #0
    orrs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmn r0, #0
    eors r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmn r0, #0
    bics r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmn r0, #0
    add r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmn r0, #0
    adc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmn r0, #0
    sbc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmn r0, #0
    rsc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmn r0, #0
    cmp r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmn r0, #0
    cmn r1, r2
    mov r0, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmn r0, #0
    tst r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmn r0, #0
    teq r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmp r0, r0
    adds r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmp r0, r0
    subs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmp r0, r0
    rsbs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmp r0, r0
    adcs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmp r0, r0
    sbcs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmp r0, r0
    rscs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmp r0, r0
    ands r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmp r0, r0
    orrs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmp r0, r0
    eors r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmp r0, r0
    bics r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmp r0, r0
    add r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmp r0, r0
    adc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmp r0, r0
    sbc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmp r0, r0
    rsc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmp r0, r0
    cmp r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmp r0, r0
    cmn r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmp r0, r0
    tst r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    cmp r0, r0
    teq r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmn r0, #0
    adds r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmn r0, #0
    subs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmn r0, #0
    rsbs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmn r0, #0
    adcs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmn r0, #0
    sbcs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmn r0, #0
    rscs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmn r0, #0
    ands r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmn r0, #0
    orrs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmn r0, #0
    eors r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmn r0, #0
    bics r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmn r0, #0
    add r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmn r0, #0
    adc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmn r0, #0
    sbc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmn r0, #0
    rsc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmn r0, #0
    cmp r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmn r0, #0
    cmn r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmn r0, #0
    tst r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmn r0, #0
    teq r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmp r0, r0
    adds r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmp r0, r0
    subs r0, r1, r2
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmp r0, r0
    rsbs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmp r0, r0
    adcs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmp r0, r0
    sbcs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmp r0, r0
    rscs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmp r0, r0
    ands r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmp r0, r0
    orrs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmp r0, r0
    eors r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmp r0, r0
    bics r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmp r0, r0
    add r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmp r0, r0
    adc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmp r0, r0
    sbc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmp r0, r0
    rsc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmp r0, r0
    cmp r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmp r0, r0
    cmn r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmp r0, r0
    tst r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    cmp r0, r0
    teq r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmn r0, #0
    adds r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmn r0, #0
    subs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmn r0, #0
    rsbs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmn r0, #0
    adcs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmn r0, #0
    sbcs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmn r0, #0
    rscs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmn r0, #0
    ands r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmn r0, #0
    orrs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmn r0, #0
    eors r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmn r0, #0
    bics r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmn r0, #0
    add r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmn r0, #0
    adc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmn r0, #0
    sbc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmn r0, #0
    rsc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmn r0, #0
    cmp r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmn r0, #0
    cmn r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmn r0, #0
    tst r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmn r0, #0
    teq r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmp r0, r0
    adds r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmp r0, r0
    subs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmp r0, r0
    rsbs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmp r0, r0
    adcs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmp r0, r0
    sbcs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmp r0, r0
    rscs r0, r1, r2
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmp r0, r0
    ands r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmp r0, r0
    orrs r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmp r0, r0
    eors r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmp r0, r0
    bics r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmp r0, r0
    add r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmp r0, r0
    adc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmp r0, r0
    sbc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmp r0, r0
    rsc r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmp r0, r0
    cmp r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmp r0, r0
    cmn r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmp r0, r0
    tst r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    cmp r0, r0
    teq r1, r2
    mov r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmn r0, #0
    movs r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmn r0, #0
    mvns r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmn r0, #0
    movs r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmn r0, #0
    mvns r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmn r0, #0
    movs r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmn r0, #0
    mvns r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmn r0, #0
    movs r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmn r0, #0
    mvns r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmn r0, #0
    movs r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmn r0, #0
    mvns r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmn r0, #0
    movs r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmn r0, #0
    mvns r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmn r0, #0
    movs r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmn r0, #0
    mvns r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmn r0, #0
    movs r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmn r0, #0
    mvns r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmn r0, #0
    movs r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmn r0, #0
    mvns r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmn r0, #0
    ands r0, r1, #0xff
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmn r0, #0
    ands r0, r1, #0x100
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmn r0, #0
    ands r0, r1, #0xff000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmn r0, #0
    ands r0, r1, #0x80000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmn r0, #0
    ands r0, r1, #0xf000000f
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmn r0, #0
    lsls r0, r1, #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmn r0, #0
    asrs r0, r1, #4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmn r0, #0
    rrxs r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    mov r3, #5
    cmn r0, #0
    add r0, r3, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    mov r3, #5
    cmn r0, #0
    rsb r0, r3, r1, lsl #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmp r0, r0
    movs r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmp r0, r0
    mvns r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmp r0, r0
    movs r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmp r0, r0
    mvns r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmp r0, r0
    movs r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmp r0, r0
    mvns r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmp r0, r0
    movs r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmp r0, r0
    mvns r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmp r0, r0
    movs r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmp r0, r0
    mvns r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmp r0, r0
    movs r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmp r0, r0
    mvns r0, r1, asr #32
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmp r0, r0
    movs r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmp r0, r0
    mvns r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmp r0, r0
    movs r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmp r0, r0
    mvns r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmp r0, r0
    movs r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmp r0, r0
    mvns r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmp r0, r0
    ands r0, r1, #0xff
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmp r0, r0
    ands r0, r1, #0x100
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmp r0, r0
    ands r0, r1, #0xff000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmp r0, r0
    ands r0, r1, #0x80000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmp r0, r0
    ands r0, r1, #0xf000000f
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmp r0, r0
    lsls r0, r1, #3
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmp r0, r0
    asrs r0, r1, #4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    cmp r0, r0
    rrxs r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    mov r3, #5
    cmp r0, r0
    add r0, r3, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    mov r3, #5
    cmp r0, r0
    rsb r0, r3, r1, lsl #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmn r0, #0
    movs r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmn r0, #0
    mvns r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmn r0, #0
    movs r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmn r0, #0
    mvns r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmn r0, #0
    movs r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmn r0, #0
    mvns r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmn r0, #0
    movs r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmn r0, #0
    mvns r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmn r0, #0
    movs r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmn r0, #0
    mvns r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmn r0, #0
    movs r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmn r0, #0
    mvns r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmn r0, #0
    movs r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmn r0, #0
    mvns r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmn r0, #0
    movs r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmn r0, #0
    mvns r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmn r0, #0
    movs r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmn r0, #0
    mvns r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmn r0, #0
    ands r0, r1, #0xff
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmn r0, #0
    ands r0, r1, #0x100
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmn r0, #0
    ands r0, r1, #0xff000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmn r0, #0
    ands r0, r1, #0x80000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmn r0, #0
    ands r0, r1, #0xf000000f
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmn r0, #0
    lsls r0, r1, #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmn r0, #0
    asrs r0, r1, #4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmn r0, #0
    rrxs r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    mov r3, #5
    cmn r0, #0
    add r0, r3, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    mov r3, #5
    cmn r0, #0
    rsb r0, r3, r1, lsl #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmp r0, r0
    movs r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmp r0, r0
    mvns r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmp r0, r0
    movs r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmp r0, r0
    mvns r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmp r0, r0
    movs r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmp r0, r0
    mvns r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmp r0, r0
    movs r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmp r0, r0
    mvns r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmp r0, r0
    movs r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmp r0, r0
    mvns r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmp r0, r0
    movs r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmp r0, r0
    mvns r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmp r0, r0
    movs r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmp r0, r0
    mvns r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmp r0, r0
    movs r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmp r0, r0
    mvns r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmp r0, r0
    movs r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmp r0, r0
    mvns r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmp r0, r0
    ands r0, r1, #0xff
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmp r0, r0
    ands r0, r1, #0x100
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmp r0, r0
    ands r0, r1, #0xff000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmp r0, r0
    ands r0, r1, #0x80000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmp r0, r0
    ands r0, r1, #0xf000000f
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmp r0, r0
    lsls r0, r1, #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmp r0, r0
    asrs r0, r1, #4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    cmp r0, r0
    rrxs r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    mov r3, #5
    cmp r0, r0
    add r0, r3, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    mov r3, #5
    cmp r0, r0
    rsb r0, r3, r1, lsl #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmn r0, #0
    movs r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmn r0, #0
    mvns r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmn r0, #0
    movs r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmn r0, #0
    mvns r0, r1, lsl #31
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmn r0, #0
    movs r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmn r0, #0
    mvns r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmn r0, #0
    movs r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmn r0, #0
    mvns r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmn r0, #0
    movs r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmn r0, #0
    mvns r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmn r0, #0
    movs r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmn r0, #0
    mvns r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmn r0, #0
    movs r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmn r0, #0
    mvns r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmn r0, #0
    movs r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmn r0, #0
    mvns r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmn r0, #0
    movs r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmn r0, #0
    mvns r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmn r0, #0
    ands r0, r1, #0xff
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmn r0, #0
    ands r0, r1, #0x100
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmn r0, #0
    ands r0, r1, #0xff000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmn r0, #0
    ands r0, r1, #0x80000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmn r0, #0
    ands r0, r1, #0xf000000f
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmn r0, #0
    lsls r0, r1, #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmn r0, #0
    asrs r0, r1, #4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmn r0, #0
    rrxs r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    mov r3, #5
    cmn r0, #0
    add r0, r3, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    mov r3, #5
    cmn r0, #0
    rsb r0, r3, r1, lsl #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmp r0, r0
    movs r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmp r0, r0
    mvns r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmp r0, r0
    movs r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmp r0, r0
    mvns r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmp r0, r0
    movs r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmp r0, r0
    mvns r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmp r0, r0
    movs r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmp r0, r0
    mvns r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmp r0, r0
    movs r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmp r0, r0
    mvns r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmp r0, r0
    movs r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmp r0, r0
    mvns r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmp r0, r0
    movs r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmp r0, r0
    mvns r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmp r0, r0
    movs r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmp r0, r0
    mvns r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmp r0, r0
    movs r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmp r0, r0
    mvns r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmp r0, r0
    ands r0, r1, #0xff
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmp r0, r0
    ands r0, r1, #0x100
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmp r0, r0
    ands r0, r1, #0xff000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmp r0, r0
    ands r0, r1, #0x80000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmp r0, r0
    ands r0, r1, #0xf000000f
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmp r0, r0
    lsls r0, r1, #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmp r0, r0
    asrs r0, r1, #4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    cmp r0, r0
    rrxs r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    mov r3, #5
    cmp r0, r0
    add r0, r3, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    mov r3, #5
    cmp r0, r0
    rsb r0, r3, r1, lsl #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmn r0, #0
    movs r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmn r0, #0
    mvns r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmn r0, #0
    movs r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmn r0, #0
    mvns r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmn r0, #0
    movs r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmn r0, #0
    mvns r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmn r0, #0
    movs r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmn r0, #0
    mvns r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmn r0, #0
    movs r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmn r0, #0
    mvns r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmn r0, #0
    movs r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmn r0, #0
    mvns r0, r1, asr #32
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmn r0, #0
    movs r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmn r0, #0
    mvns r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmn r0, #0
    movs r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmn r0, #0
    mvns r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmn r0, #0
    movs r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmn r0, #0
    mvns r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmn r0, #0
    ands r0, r1, #0xff
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmn r0, #0
    ands r0, r1, #0x100
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmn r0, #0
    ands r0, r1, #0xff000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmn r0, #0
    ands r0, r1, #0x80000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmn r0, #0
    ands r0, r1, #0xf000000f
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmn r0, #0
    lsls r0, r1, #3
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmn r0, #0
    asrs r0, r1, #4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmn r0, #0
    rrxs r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    mov r3, #5
    cmn r0, #0
    add r0, r3, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    mov r3, #5
    cmn r0, #0
    rsb r0, r3, r1, lsl #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmp r0, r0
    movs r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmp r0, r0
    mvns r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmp r0, r0
    movs r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmp r0, r0
    mvns r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmp r0, r0
    movs r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmp r0, r0
    mvns r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmp r0, r0
    movs r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmp r0, r0
    mvns r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmp r0, r0
    movs r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmp r0, r0
    mvns r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmp r0, r0
    movs r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmp r0, r0
    mvns r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmp r0, r0
    movs r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmp r0, r0
    mvns r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmp r0, r0
    movs r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmp r0, r0
    mvns r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmp r0, r0
    movs r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmp r0, r0
    mvns r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmp r0, r0
    ands r0, r1, #0xff
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmp r0, r0
    ands r0, r1, #0x100
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmp r0, r0
    ands r0, r1, #0xff000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmp r0, r0
    ands r0, r1, #0x80000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmp r0, r0
    ands r0, r1, #0xf000000f
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmp r0, r0
    lsls r0, r1, #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmp r0, r0
    asrs r0, r1, #4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    cmp r0, r0
    rrxs r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    mov r3, #5
    cmp r0, r0
    add r0, r3, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    mov r3, #5
    cmp r0, r0
    rsb r0, r3, r1, lsl #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmn r0, #0
    movs r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmn r0, #0
    mvns r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmn r0, #0
    movs r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmn r0, #0
    mvns r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmn r0, #0
    movs r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmn r0, #0
    mvns r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmn r0, #0
    movs r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmn r0, #0
    mvns r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmn r0, #0
    movs r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmn r0, #0
    mvns r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmn r0, #0
    movs r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmn r0, #0
    mvns r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmn r0, #0
    movs r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmn r0, #0
    mvns r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmn r0, #0
    movs r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmn r0, #0
    mvns r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmn r0, #0
    movs r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmn r0, #0
    mvns r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmn r0, #0
    ands r0, r1, #0xff
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmn r0, #0
    ands r0, r1, #0x100
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmn r0, #0
    ands r0, r1, #0xff000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmn r0, #0
    ands r0, r1, #0x80000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmn r0, #0
    ands r0, r1, #0xf000000f
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmn r0, #0
    lsls r0, r1, #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmn r0, #0
    asrs r0, r1, #4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmn r0, #0
    rrxs r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    mov r3, #5
    cmn r0, #0
    add r0, r3, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    mov r3, #5
    cmn r0, #0
    rsb r0, r3, r1, lsl #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmp r0, r0
    movs r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmp r0, r0
    mvns r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmp r0, r0
    movs r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmp r0, r0
    mvns r0, r1, lsl #31
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmp r0, r0
    movs r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmp r0, r0
    mvns r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmp r0, r0
    movs r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmp r0, r0
    mvns r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmp r0, r0
    movs r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmp r0, r0
    mvns r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmp r0, r0
    movs r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmp r0, r0
    mvns r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmp r0, r0
    movs r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmp r0, r0
    mvns r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmp r0, r0
    movs r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmp r0, r0
    mvns r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmp r0, r0
    movs r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmp r0, r0
    mvns r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmp r0, r0
    ands r0, r1, #0xff
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmp r0, r0
    ands r0, r1, #0x100
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmp r0, r0
    ands r0, r1, #0xff000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmp r0, r0
    ands r0, r1, #0x80000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmp r0, r0
    ands r0, r1, #0xf000000f
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmp r0, r0
    lsls r0, r1, #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmp r0, r0
    asrs r0, r1, #4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    cmp r0, r0
    rrxs r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    mov r3, #5
    cmp r0, r0
    add r0, r3, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    mov r3, #5
    cmp r0, r0
    rsb r0, r3, r1, lsl #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmn r0, #0
    movs r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmn r0, #0
    mvns r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmn r0, #0
    movs r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmn r0, #0
    mvns r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmn r0, #0
    movs r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmn r0, #0
    mvns r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmn r0, #0
    movs r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmn r0, #0
    mvns r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmn r0, #0
    movs r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmn r0, #0
    mvns r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmn r0, #0
    movs r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmn r0, #0
    mvns r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmn r0, #0
    movs r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmn r0, #0
    mvns r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmn r0, #0
    movs r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmn r0, #0
    mvns r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmn r0, #0
    movs r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmn r0, #0
    mvns r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmn r0, #0
    ands r0, r1, #0xff
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmn r0, #0
    ands r0, r1, #0x100
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmn r0, #0
    ands r0, r1, #0xff000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmn r0, #0
    ands r0, r1, #0x80000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmn r0, #0
    ands r0, r1, #0xf000000f
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmn r0, #0
    lsls r0, r1, #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmn r0, #0
    asrs r0, r1, #4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmn r0, #0
    rrxs r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    mov r3, #5
    cmn r0, #0
    add r0, r3, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    mov r3, #5
    cmn r0, #0
    rsb r0, r3, r1, lsl #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmp r0, r0
    movs r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmp r0, r0
    mvns r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmp r0, r0
    movs r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmp r0, r0
    mvns r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmp r0, r0
    movs r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmp r0, r0
    mvns r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmp r0, r0
    movs r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmp r0, r0
    mvns r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmp r0, r0
    movs r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmp r0, r0
    mvns r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmp r0, r0
    movs r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmp r0, r0
    mvns r0, r1, asr #32
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmp r0, r0
    movs r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmp r0, r0
    mvns r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmp r0, r0
    movs r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmp r0, r0
    mvns r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmp r0, r0
    movs r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmp r0, r0
    mvns r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmp r0, r0
    ands r0, r1, #0xff
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmp r0, r0
    ands r0, r1, #0x100
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmp r0, r0
    ands r0, r1, #0xff000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmp r0, r0
    ands r0, r1, #0x80000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmp r0, r0
    ands r0, r1, #0xf000000f
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmp r0, r0
    lsls r0, r1, #3
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmp r0, r0
    asrs r0, r1, #4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    cmp r0, r0
    rrxs r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    mov r3, #5
    cmp r0, r0
    add r0, r3, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    mov r3, #5
    cmp r0, r0
    rsb r0, r3, r1, lsl #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmn r0, #0
    movs r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmn r0, #0
    mvns r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmn r0, #0
    movs r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmn r0, #0
    mvns r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmn r0, #0
    movs r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmn r0, #0
    mvns r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmn r0, #0
    movs r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmn r0, #0
    mvns r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmn r0, #0
    movs r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmn r0, #0
    mvns r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmn r0, #0
    movs r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmn r0, #0
    mvns r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmn r0, #0
    movs r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmn r0, #0
    mvns r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmn r0, #0
    movs r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmn r0, #0
    mvns r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmn r0, #0
    movs r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmn r0, #0
    mvns r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmn r0, #0
    ands r0, r1, #0xff
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmn r0, #0
    ands r0, r1, #0x100
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmn r0, #0
    ands r0, r1, #0xff000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmn r0, #0
    ands r0, r1, #0x80000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmn r0, #0
    ands r0, r1, #0xf000000f
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmn r0, #0
    lsls r0, r1, #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmn r0, #0
    asrs r0, r1, #4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmn r0, #0
    rrxs r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    mov r3, #5
    cmn r0, #0
    add r0, r3, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    mov r3, #5
    cmn r0, #0
    rsb r0, r3, r1, lsl #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmp r0, r0
    movs r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmp r0, r0
    mvns r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmp r0, r0
    movs r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmp r0, r0
    mvns r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmp r0, r0
    movs r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmp r0, r0
    mvns r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmp r0, r0
    movs r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmp r0, r0
    mvns r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmp r0, r0
    movs r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmp r0, r0
    mvns r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmp r0, r0
    movs r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmp r0, r0
    mvns r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmp r0, r0
    movs r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmp r0, r0
    mvns r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmp r0, r0
    movs r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmp r0, r0
    mvns r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmp r0, r0
    movs r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmp r0, r0
    mvns r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmp r0, r0
    ands r0, r1, #0xff
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmp r0, r0
    ands r0, r1, #0x100
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmp r0, r0
    ands r0, r1, #0xff000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmp r0, r0
    ands r0, r1, #0x80000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmp r0, r0
    ands r0, r1, #0xf000000f
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmp r0, r0
    lsls r0, r1, #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmp r0, r0
    asrs r0, r1, #4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    cmp r0, r0
    rrxs r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    mov r3, #5
    cmp r0, r0
    add r0, r3, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xfffffffe
    mov r3, #5
    cmp r0, r0
    rsb r0, r3, r1, lsl #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmn r0, #0
    movs r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmn r0, #0
    mvns r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmn r0, #0
    movs r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmn r0, #0
    mvns r0, r1, lsl #31
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmn r0, #0
    movs r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmn r0, #0
    mvns r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmn r0, #0
    movs r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmn r0, #0
    mvns r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmn r0, #0
    movs r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmn r0, #0
    mvns r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmn r0, #0
    movs r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmn r0, #0
    mvns r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmn r0, #0
    movs r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmn r0, #0
    mvns r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmn r0, #0
    movs r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmn r0, #0
    mvns r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmn r0, #0
    movs r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmn r0, #0
    mvns r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmn r0, #0
    ands r0, r1, #0xff
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmn r0, #0
    ands r0, r1, #0x100
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmn r0, #0
    ands r0, r1, #0xff000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmn r0, #0
    ands r0, r1, #0x80000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmn r0, #0
    ands r0, r1, #0xf000000f
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmn r0, #0
    lsls r0, r1, #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmn r0, #0
    asrs r0, r1, #4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmn r0, #0
    rrxs r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    mov r3, #5
    cmn r0, #0
    add r0, r3, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    mov r3, #5
    cmn r0, #0
    rsb r0, r3, r1, lsl #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmp r0, r0
    movs r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmp r0, r0
    mvns r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmp r0, r0
    movs r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmp r0, r0
    mvns r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmp r0, r0
    movs r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmp r0, r0
    mvns r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmp r0, r0
    movs r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmp r0, r0
    mvns r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmp r0, r0
    movs r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmp r0, r0
    mvns r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmp r0, r0
    movs r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmp r0, r0
    mvns r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmp r0, r0
    movs r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmp r0, r0
    mvns r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmp r0, r0
    movs r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmp r0, r0
    mvns r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmp r0, r0
    movs r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmp r0, r0
    mvns r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmp r0, r0
    ands r0, r1, #0xff
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmp r0, r0
    ands r0, r1, #0x100
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmp r0, r0
    ands r0, r1, #0xff000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmp r0, r0
    ands r0, r1, #0x80000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmp r0, r0
    ands r0, r1, #0xf000000f
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmp r0, r0
    lsls r0, r1, #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmp r0, r0
    asrs r0, r1, #4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    cmp r0, r0
    rrxs r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    mov r3, #5
    cmp r0, r0
    add r0, r3, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =31
    mov r3, #5
    cmp r0, r0
    rsb r0, r3, r1, lsl #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmn r0, #0
    movs r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmn r0, #0
    mvns r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmn r0, #0
    movs r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmn r0, #0
    mvns r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmn r0, #0
    movs r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmn r0, #0
    mvns r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmn r0, #0
    movs r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmn r0, #0
    mvns r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmn r0, #0
    movs r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmn r0, #0
    mvns r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmn r0, #0
    movs r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmn r0, #0
    mvns r0, r1, asr #32
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmn r0, #0
    movs r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmn r0, #0
    mvns r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmn r0, #0
    movs r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmn r0, #0
    mvns r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmn r0, #0
    movs r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmn r0, #0
    mvns r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmn r0, #0
    ands r0, r1, #0xff
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmn r0, #0
    ands r0, r1, #0x100
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmn r0, #0
    ands r0, r1, #0xff000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmn r0, #0
    ands r0, r1, #0x80000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmn r0, #0
    ands r0, r1, #0xf000000f
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmn r0, #0
    lsls r0, r1, #3
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmn r0, #0
    asrs r0, r1, #4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmn r0, #0
    rrxs r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    mov r3, #5
    cmn r0, #0
    add r0, r3, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    mov r3, #5
    cmn r0, #0
    rsb r0, r3, r1, lsl #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmp r0, r0
    movs r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmp r0, r0
    mvns r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmp r0, r0
    movs r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmp r0, r0
    mvns r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmp r0, r0
    movs r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmp r0, r0
    mvns r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmp r0, r0
    movs r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmp r0, r0
    mvns r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmp r0, r0
    movs r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmp r0, r0
    mvns r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmp r0, r0
    movs r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmp r0, r0
    mvns r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmp r0, r0
    movs r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmp r0, r0
    mvns r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmp r0, r0
    movs r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmp r0, r0
    mvns r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmp r0, r0
    movs r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmp r0, r0
    mvns r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmp r0, r0
    ands r0, r1, #0xff
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmp r0, r0
    ands r0, r1, #0x100
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmp r0, r0
    ands r0, r1, #0xff000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmp r0, r0
    ands r0, r1, #0x80000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmp r0, r0
    ands r0, r1, #0xf000000f
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmp r0, r0
    lsls r0, r1, #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmp r0, r0
    asrs r0, r1, #4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    cmp r0, r0
    rrxs r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    mov r3, #5
    cmp r0, r0
    add r0, r3, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =32
    mov r3, #5
    cmp r0, r0
    rsb r0, r3, r1, lsl #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmn r0, #0
    movs r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmn r0, #0
    mvns r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmn r0, #0
    movs r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmn r0, #0
    mvns r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmn r0, #0
    movs r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmn r0, #0
    mvns r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmn r0, #0
    movs r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmn r0, #0
    mvns r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmn r0, #0
    movs r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmn r0, #0
    mvns r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmn r0, #0
    movs r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmn r0, #0
    mvns r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmn r0, #0
    movs r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmn r0, #0
    mvns r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmn r0, #0
    movs r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmn r0, #0
    mvns r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmn r0, #0
    movs r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmn r0, #0
    mvns r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmn r0, #0
    ands r0, r1, #0xff
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmn r0, #0
    ands r0, r1, #0x100
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmn r0, #0
    ands r0, r1, #0xff000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmn r0, #0
    ands r0, r1, #0x80000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmn r0, #0
    ands r0, r1, #0xf000000f
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmn r0, #0
    lsls r0, r1, #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmn r0, #0
    asrs r0, r1, #4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmn r0, #0
    rrxs r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    mov r3, #5
    cmn r0, #0
    add r0, r3, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    mov r3, #5
    cmn r0, #0
    rsb r0, r3, r1, lsl #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmp r0, r0
    movs r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmp r0, r0
    mvns r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmp r0, r0
    movs r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmp r0, r0
    mvns r0, r1, lsl #31
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmp r0, r0
    movs r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmp r0, r0
    mvns r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmp r0, r0
    movs r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmp r0, r0
    mvns r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmp r0, r0
    movs r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmp r0, r0
    mvns r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmp r0, r0
    movs r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmp r0, r0
    mvns r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmp r0, r0
    movs r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmp r0, r0
    mvns r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmp r0, r0
    movs r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmp r0, r0
    mvns r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmp r0, r0
    movs r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmp r0, r0
    mvns r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmp r0, r0
    ands r0, r1, #0xff
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmp r0, r0
    ands r0, r1, #0x100
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmp r0, r0
    ands r0, r1, #0xff000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmp r0, r0
    ands r0, r1, #0x80000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmp r0, r0
    ands r0, r1, #0xf000000f
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmp r0, r0
    lsls r0, r1, #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmp r0, r0
    asrs r0, r1, #4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    cmp r0, r0
    rrxs r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    mov r3, #5
    cmp r0, r0
    add r0, r3, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =33
    mov r3, #5
    cmp r0, r0
    rsb r0, r3, r1, lsl #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmn r0, #0
    movs r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmn r0, #0
    mvns r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmn r0, #0
    movs r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmn r0, #0
    mvns r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmn r0, #0
    movs r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmn r0, #0
    mvns r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmn r0, #0
    movs r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmn r0, #0
    mvns r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmn r0, #0
    movs r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmn r0, #0
    mvns r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmn r0, #0
    movs r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmn r0, #0
    mvns r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmn r0, #0
    movs r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmn r0, #0
    mvns r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmn r0, #0
    movs r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmn r0, #0
    mvns r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmn r0, #0
    movs r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmn r0, #0
    mvns r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =0
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =1
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =31
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =32
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =33
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =255
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =256
    cmn r0, #0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmn r0, #0
    ands r0, r1, #0xff
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmn r0, #0
    ands r0, r1, #0x100
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmn r0, #0
    ands r0, r1, #0xff000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmn r0, #0
    ands r0, r1, #0x80000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmn r0, #0
    ands r0, r1, #0xf000000f
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmn r0, #0
    lsls r0, r1, #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmn r0, #0
    asrs r0, r1, #4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmn r0, #0
    rrxs r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    mov r3, #5
    cmn r0, #0
    add r0, r3, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    mov r3, #5
    cmn r0, #0
    rsb r0, r3, r1, lsl #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmp r0, r0
    movs r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmp r0, r0
    mvns r0, r1, lsl #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmp r0, r0
    movs r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmp r0, r0
    mvns r0, r1, lsl #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmp r0, r0
    movs r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmp r0, r0
    mvns r0, r1, lsr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmp r0, r0
    movs r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmp r0, r0
    mvns r0, r1, lsr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmp r0, r0
    movs r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmp r0, r0
    mvns r0, r1, asr #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmp r0, r0
    movs r0, r1, asr #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmp r0, r0
    mvns r0, r1, asr #32
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmp r0, r0
    movs r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmp r0, r0
    mvns r0, r1, ror #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmp r0, r0
    movs r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmp r0, r0
    mvns r0, r1, ror #31
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmp r0, r0
    movs r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmp r0, r0
    mvns r0, r1, rrx
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =0
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =1
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =31
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =32
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =33
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =255
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, lsl r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, lsr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, asr r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    ldr r3, =256
    cmp r0, r0
    movs r0, r1, ror r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmp r0, r0
    ands r0, r1, #0xff
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmp r0, r0
    ands r0, r1, #0x100
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmp r0, r0
    ands r0, r1, #0xff000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmp r0, r0
    ands r0, r1, #0x80000000
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmp r0, r0
    ands r0, r1, #0xf000000f
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmp r0, r0
    lsls r0, r1, #3
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmp r0, r0
    asrs r0, r1, #4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    cmp r0, r0
    rrxs r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    mov r3, #5
    cmp r0, r0
    add r0, r3, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xff
    mov r3, #5
    cmp r0, r0
    rsb r0, r3, r1, lsl #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    muls r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r3, #9
    mla r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r3, #9
    mls r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    umull r0, r3, r1, r2
    eor r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    smull r0, r3, r1, r2
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #3
    mov r3, #4
    umlals r0, r3, r1, r2
    eor r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #3
    mov r3, #4
    smlal r0, r3, r1, r2
    sub r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    sdiv r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    udiv r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    muls r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r3, #9
    mla r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r3, #9
    mls r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    umull r0, r3, r1, r2
    eor r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    smull r0, r3, r1, r2
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #3
    mov r3, #4
    umlals r0, r3, r1, r2
    eor r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #3
    mov r3, #4
    smlal r0, r3, r1, r2
    sub r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    sdiv r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    udiv r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    muls r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r3, #9
    mla r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r3, #9
    mls r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    umull r0, r3, r1, r2
    eor r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    smull r0, r3, r1, r2
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #3
    mov r3, #4
    umlals r0, r3, r1, r2
    eor r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #3
    mov r3, #4
    smlal r0, r3, r1, r2
    sub r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    sdiv r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    udiv r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    muls r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r3, #9
    mla r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r3, #9
    mls r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    umull r0, r3, r1, r2
    eor r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    smull r0, r3, r1, r2
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #3
    mov r3, #4
    umlals r0, r3, r1, r2
    eor r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #3
    mov r3, #4
    smlal r0, r3, r1, r2
    sub r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    sdiv r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    udiv r0, r1, r2
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    muls r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r3, #9
    mla r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r3, #9
    mls r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    umull r0, r3, r1, r2
    eor r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    smull r0, r3, r1, r2
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #3
    mov r3, #4
    umlals r0, r3, r1, r2
    eor r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #3
    mov r3, #4
    smlal r0, r3, r1, r2
    sub r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    sdiv r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    udiv r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    muls r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r3, #9
    mla r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r3, #9
    mls r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    umull r0, r3, r1, r2
    eor r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    smull r0, r3, r1, r2
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #3
    mov r3, #4
    umlals r0, r3, r1, r2
    eor r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #3
    mov r3, #4
    smlal r0, r3, r1, r2
    sub r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    sdiv r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    udiv r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    muls r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r3, #9
    mla r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r3, #9
    mls r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    umull r0, r3, r1, r2
    eor r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    smull r0, r3, r1, r2
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #3
    mov r3, #4
    umlals r0, r3, r1, r2
    eor r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #3
    mov r3, #4
    smlal r0, r3, r1, r2
    sub r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    sdiv r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    udiv r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    cmp r1, r2
    moveq r0, #1
    addeq r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    tst r1, r2
    moveq r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    adds r3, r1, r2
    moveq r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    cmp r1, #1
    cmpeq r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    cmp r1, r2
    movne r0, #1
    addne r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    tst r1, r2
    movne r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    adds r3, r1, r2
    movne r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    cmp r1, #1
    cmpne r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    cmp r1, r2
    movhs r0, #1
    addhs r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    tst r1, r2
    movhs r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    adds r3, r1, r2
    movhs r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    cmp r1, #1
    cmphs r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    cmp r1, r2
    movlo r0, #1
    addlo r0, r0, #2
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    tst r1, r2
    movlo r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    adds r3, r1, r2
    movlo r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    cmp r1, #1
    cmplo r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    cmp r1, r2
    movmi r0, #1
    addmi r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    tst r1, r2
    movmi r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    adds r3, r1, r2
    movmi r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    cmp r1, #1
    cmpmi r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    cmp r1, r2
    movpl r0, #1
    addpl r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    tst r1, r2
    movpl r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    adds r3, r1, r2
    movpl r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    cmp r1, #1
    cmppl r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    cmp r1, r2
    movvs r0, #1
    addvs r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    tst r1, r2
    movvs r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    adds r3, r1, r2
    movvs r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    cmp r1, #1
    cmpvs r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    cmp r1, r2
    movvc r0, #1
    addvc r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    tst r1, r2
    movvc r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    adds r3, r1, r2
    movvc r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    cmp r1, #1
    cmpvc r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    cmp r1, r2
    movhi r0, #1
    addhi r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    tst r1, r2
    movhi r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    adds r3, r1, r2
    movhi r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    cmp r1, #1
    cmphi r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    cmp r1, r2
    movls r0, #1
    addls r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    tst r1, r2
    movls r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    adds r3, r1, r2
    movls r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    cmp r1, #1
    cmpls r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    cmp r1, r2
    movge r0, #1
    addge r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    tst r1, r2
    movge r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    adds r3, r1, r2
    movge r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    cmp r1, #1
    cmpge r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    cmp r1, r2
    movlt r0, #1
    addlt r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    tst r1, r2
    movlt r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    adds r3, r1, r2
    movlt r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    cmp r1, #1
    cmplt r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    cmp r1, r2
    movgt r0, #1
    addgt r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    tst r1, r2
    movgt r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    adds r3, r1, r2
    movgt r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    cmp r1, #1
    cmpgt r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    cmp r1, r2
    movle r0, #1
    addle r0, r0, #2
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    tst r1, r2
    movle r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    adds r3, r1, r2
    movle r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, #0
    cmp r1, #1
    cmple r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    cmp r1, r2
    moveq r0, #1
    addeq r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    tst r1, r2
    moveq r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    adds r3, r1, r2
    moveq r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    cmp r1, #1
    cmpeq r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    cmp r1, r2
    movne r0, #1
    addne r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    tst r1, r2
    movne r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    adds r3, r1, r2
    movne r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    cmp r1, #1
    cmpne r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    cmp r1, r2
    movhs r0, #1
    addhs r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    tst r1, r2
    movhs r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    adds r3, r1, r2
    movhs r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    cmp r1, #1
    cmphs r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    cmp r1, r2
    movlo r0, #1
    addlo r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    tst r1, r2
    movlo r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    adds r3, r1, r2
    movlo r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    cmp r1, #1
    cmplo r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    cmp r1, r2
    movmi r0, #1
    addmi r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    tst r1, r2
    movmi r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    adds r3, r1, r2
    movmi r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    cmp r1, #1
    cmpmi r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    cmp r1, r2
    movpl r0, #1
    addpl r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    tst r1, r2
    movpl r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    adds r3, r1, r2
    movpl r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    cmp r1, #1
    cmppl r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    cmp r1, r2
    movvs r0, #1
    addvs r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    tst r1, r2
    movvs r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    adds r3, r1, r2
    movvs r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    cmp r1, #1
    cmpvs r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    cmp r1, r2
    movvc r0, #1
    addvc r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    tst r1, r2
    movvc r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    adds r3, r1, r2
    movvc r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    cmp r1, #1
    cmpvc r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    cmp r1, r2
    movhi r0, #1
    addhi r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    tst r1, r2
    movhi r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    adds r3, r1, r2
    movhi r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    cmp r1, #1
    cmphi r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    cmp r1, r2
    movls r0, #1
    addls r0, r0, #2
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    tst r1, r2
    movls r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    adds r3, r1, r2
    movls r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    cmp r1, #1
    cmpls r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    cmp r1, r2
    movge r0, #1
    addge r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    tst r1, r2
    movge r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    adds r3, r1, r2
    movge r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    cmp r1, #1
    cmpge r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    cmp r1, r2
    movlt r0, #1
    addlt r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    tst r1, r2
    movlt r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    adds r3, r1, r2
    movlt r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    cmp r1, #1
    cmplt r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    cmp r1, r2
    movgt r0, #1
    addgt r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    tst r1, r2
    movgt r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    adds r3, r1, r2
    movgt r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    cmp r1, #1
    cmpgt r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    cmp r1, r2
    movle r0, #1
    addle r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    tst r1, r2
    movle r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    adds r3, r1, r2
    movle r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, #0
    cmp r1, #1
    cmple r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    cmp r1, r2
    moveq r0, #1
    addeq r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    tst r1, r2
    moveq r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    adds r3, r1, r2
    moveq r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    cmp r1, #1
    cmpeq r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    cmp r1, r2
    movne r0, #1
    addne r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    tst r1, r2
    movne r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    adds r3, r1, r2
    movne r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    cmp r1, #1
    cmpne r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    cmp r1, r2
    movhs r0, #1
    addhs r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    tst r1, r2
    movhs r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    adds r3, r1, r2
    movhs r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    cmp r1, #1
    cmphs r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    cmp r1, r2
    movlo r0, #1
    addlo r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    tst r1, r2
    movlo r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    adds r3, r1, r2
    movlo r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    cmp r1, #1
    cmplo r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    cmp r1, r2
    movmi r0, #1
    addmi r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    tst r1, r2
    movmi r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    adds r3, r1, r2
    movmi r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    cmp r1, #1
    cmpmi r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    cmp r1, r2
    movpl r0, #1
    addpl r0, r0, #2
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    tst r1, r2
    movpl r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    adds r3, r1, r2
    movpl r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    cmp r1, #1
    cmppl r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    cmp r1, r2
    movvs r0, #1
    addvs r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    tst r1, r2
    movvs r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    adds r3, r1, r2
    movvs r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    cmp r1, #1
    cmpvs r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    cmp r1, r2
    movvc r0, #1
    addvc r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    tst r1, r2
    movvc r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    adds r3, r1, r2
    movvc r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    cmp r1, #1
    cmpvc r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    cmp r1, r2
    movhi r0, #1
    addhi r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    tst r1, r2
    movhi r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    adds r3, r1, r2
    movhi r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    cmp r1, #1
    cmphi r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    cmp r1, r2
    movls r0, #1
    addls r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    tst r1, r2
    movls r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    adds r3, r1, r2
    movls r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    cmp r1, #1
    cmpls r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    cmp r1, r2
    movge r0, #1
    addge r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    tst r1, r2
    movge r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    adds r3, r1, r2
    movge r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    cmp r1, #1
    cmpge r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    cmp r1, r2
    movlt r0, #1
    addlt r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    tst r1, r2
    movlt r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    adds r3, r1, r2
    movlt r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    cmp r1, #1
    cmplt r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    cmp r1, r2
    movgt r0, #1
    addgt r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    tst r1, r2
    movgt r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    adds r3, r1, r2
    movgt r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    cmp r1, #1
    cmpgt r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    cmp r1, r2
    movle r0, #1
    addle r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    tst r1, r2
    movle r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    adds r3, r1, r2
    movle r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, #0
    cmp r1, #1
    cmple r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    cmp r1, r2
    moveq r0, #1
    addeq r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    tst r1, r2
    moveq r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    adds r3, r1, r2
    moveq r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    cmp r1, #1
    cmpeq r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    cmp r1, r2
    movne r0, #1
    addne r0, r0, #2
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    tst r1, r2
    movne r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    adds r3, r1, r2
    movne r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    cmp r1, #1
    cmpne r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    cmp r1, r2
    movhs r0, #1
    addhs r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    tst r1, r2
    movhs r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    adds r3, r1, r2
    movhs r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    cmp r1, #1
    cmphs r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    cmp r1, r2
    movlo r0, #1
    addlo r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    tst r1, r2
    movlo r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    adds r3, r1, r2
    movlo r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    cmp r1, #1
    cmplo r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    cmp r1, r2
    movmi r0, #1
    addmi r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    tst r1, r2
    movmi r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    adds r3, r1, r2
    movmi r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    cmp r1, #1
    cmpmi r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    cmp r1, r2
    movpl r0, #1
    addpl r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    tst r1, r2
    movpl r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    adds r3, r1, r2
    movpl r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    cmp r1, #1
    cmppl r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    cmp r1, r2
    movvs r0, #1
    addvs r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    tst r1, r2
    movvs r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    adds r3, r1, r2
    movvs r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    cmp r1, #1
    cmpvs r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    cmp r1, r2
    movvc r0, #1
    addvc r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    tst r1, r2
    movvc r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    adds r3, r1, r2
    movvc r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    cmp r1, #1
    cmpvc r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    cmp r1, r2
    movhi r0, #1
    addhi r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    tst r1, r2
    movhi r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    adds r3, r1, r2
    movhi r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    cmp r1, #1
    cmphi r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    cmp r1, r2
    movls r0, #1
    addls r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    tst r1, r2
    movls r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    adds r3, r1, r2
    movls r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    cmp r1, #1
    cmpls r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    cmp r1, r2
    movge r0, #1
    addge r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    tst r1, r2
    movge r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    adds r3, r1, r2
    movge r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    cmp r1, #1
    cmpge r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    cmp r1, r2
    movlt r0, #1
    addlt r0, r0, #2
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    tst r1, r2
    movlt r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    adds r3, r1, r2
    movlt r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    cmp r1, #1
    cmplt r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    cmp r1, r2
    movgt r0, #1
    addgt r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    tst r1, r2
    movgt r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    adds r3, r1, r2
    movgt r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    cmp r1, #1
    cmpgt r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    cmp r1, r2
    movle r0, #1
    addle r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    tst r1, r2
    movle r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    adds r3, r1, r2
    movle r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, #0
    cmp r1, #1
    cmple r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    cmp r1, r2
    moveq r0, #1
    addeq r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    tst r1, r2
    moveq r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    adds r3, r1, r2
    moveq r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    cmp r1, #1
    cmpeq r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    cmp r1, r2
    movne r0, #1
    addne r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    tst r1, r2
    movne r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    adds r3, r1, r2
    movne r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    cmp r1, #1
    cmpne r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    cmp r1, r2
    movhs r0, #1
    addhs r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    tst r1, r2
    movhs r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    adds r3, r1, r2
    movhs r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    cmp r1, #1
    cmphs r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    cmp r1, r2
    movlo r0, #1
    addlo r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    tst r1, r2
    movlo r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    adds r3, r1, r2
    movlo r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    cmp r1, #1
    cmplo r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    cmp r1, r2
    movmi r0, #1
    addmi r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    tst r1, r2
    movmi r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    adds r3, r1, r2
    movmi r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    cmp r1, #1
    cmpmi r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    cmp r1, r2
    movpl r0, #1
    addpl r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    tst r1, r2
    movpl r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    adds r3, r1, r2
    movpl r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    cmp r1, #1
    cmppl r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    cmp r1, r2
    movvs r0, #1
    addvs r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    tst r1, r2
    movvs r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    adds r3, r1, r2
    movvs r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    cmp r1, #1
    cmpvs r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    cmp r1, r2
    movvc r0, #1
    addvc r0, r0, #2
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    tst r1, r2
    movvc r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    adds r3, r1, r2
    movvc r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    cmp r1, #1
    cmpvc r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    cmp r1, r2
    movhi r0, #1
    addhi r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    tst r1, r2
    movhi r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    adds r3, r1, r2
    movhi r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    cmp r1, #1
    cmphi r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    cmp r1, r2
    movls r0, #1
    addls r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    tst r1, r2
    movls r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    adds r3, r1, r2
    movls r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    cmp r1, #1
    cmpls r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    cmp r1, r2
    movge r0, #1
    addge r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    tst r1, r2
    movge r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    adds r3, r1, r2
    movge r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    cmp r1, #1
    cmpge r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    cmp r1, r2
    movlt r0, #1
    addlt r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    tst r1, r2
    movlt r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    adds r3, r1, r2
    movlt r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    cmp r1, #1
    cmplt r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    cmp r1, r2
    movgt r0, #1
    addgt r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    tst r1, r2
    movgt r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    adds r3, r1, r2
    movgt r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    cmp r1, #1
    cmpgt r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    cmp r1, r2
    movle r0, #1
    addle r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    tst r1, r2
    movle r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    adds r3, r1, r2
    movle r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, #0
    cmp r1, #1
    cmple r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    cmp r1, r2
    moveq r0, #1
    addeq r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    tst r1, r2
    moveq r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    adds r3, r1, r2
    moveq r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    cmp r1, #1
    cmpeq r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    cmp r1, r2
    movne r0, #1
    addne r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    tst r1, r2
    movne r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    adds r3, r1, r2
    movne r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    cmp r1, #1
    cmpne r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    cmp r1, r2
    movhs r0, #1
    addhs r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    tst r1, r2
    movhs r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    adds r3, r1, r2
    movhs r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    cmp r1, #1
    cmphs r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    cmp r1, r2
    movlo r0, #1
    addlo r0, r0, #2
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    tst r1, r2
    movlo r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    adds r3, r1, r2
    movlo r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    cmp r1, #1
    cmplo r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    cmp r1, r2
    movmi r0, #1
    addmi r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    tst r1, r2
    movmi r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    adds r3, r1, r2
    movmi r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    cmp r1, #1
    cmpmi r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    cmp r1, r2
    movpl r0, #1
    addpl r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    tst r1, r2
    movpl r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    adds r3, r1, r2
    movpl r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    cmp r1, #1
    cmppl r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    cmp r1, r2
    movvs r0, #1
    addvs r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    tst r1, r2
    movvs r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    adds r3, r1, r2
    movvs r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    cmp r1, #1
    cmpvs r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    cmp r1, r2
    movvc r0, #1
    addvc r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    tst r1, r2
    movvc r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    adds r3, r1, r2
    movvc r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    cmp r1, #1
    cmpvc r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    cmp r1, r2
    movhi r0, #1
    addhi r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    tst r1, r2
    movhi r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    adds r3, r1, r2
    movhi r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    cmp r1, #1
    cmphi r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    cmp r1, r2
    movls r0, #1
    addls r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    tst r1, r2
    movls r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    adds r3, r1, r2
    movls r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    cmp r1, #1
    cmpls r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    cmp r1, r2
    movge r0, #1
    addge r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    tst r1, r2
    movge r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    adds r3, r1, r2
    movge r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    cmp r1, #1
    cmpge r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    cmp r1, r2
    movlt r0, #1
    addlt r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    tst r1, r2
    movlt r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    adds r3, r1, r2
    movlt r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    cmp r1, #1
    cmplt r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    cmp r1, r2
    movgt r0, #1
    addgt r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    tst r1, r2
    movgt r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    adds r3, r1, r2
    movgt r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    cmp r1, #1
    cmpgt r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    cmp r1, r2
    movle r0, #1
    addle r0, r0, #2
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    tst r1, r2
    movle r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    adds r3, r1, r2
    movle r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, #0
    cmp r1, #1
    cmple r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    cmp r1, r2
    moveq r0, #1
    addeq r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    tst r1, r2
    moveq r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    adds r3, r1, r2
    moveq r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    cmp r1, #1
    cmpeq r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    cmp r1, r2
    movne r0, #1
    addne r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    tst r1, r2
    movne r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    adds r3, r1, r2
    movne r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    cmp r1, #1
    cmpne r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    cmp r1, r2
    movhs r0, #1
    addhs r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    tst r1, r2
    movhs r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    adds r3, r1, r2
    movhs r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    cmp r1, #1
    cmphs r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    cmp r1, r2
    movlo r0, #1
    addlo r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    tst r1, r2
    movlo r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    adds r3, r1, r2
    movlo r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    cmp r1, #1
    cmplo r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    cmp r1, r2
    movmi r0, #1
    addmi r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    tst r1, r2
    movmi r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    adds r3, r1, r2
    movmi r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    cmp r1, #1
    cmpmi r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    cmp r1, r2
    movpl r0, #1
    addpl r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    tst r1, r2
    movpl r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    adds r3, r1, r2
    movpl r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    cmp r1, #1
    cmppl r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    cmp r1, r2
    movvs r0, #1
    addvs r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    tst r1, r2
    movvs r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    adds r3, r1, r2
    movvs r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    cmp r1, #1
    cmpvs r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    cmp r1, r2
    movvc r0, #1
    addvc r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    tst r1, r2
    movvc r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    adds r3, r1, r2
    movvc r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    cmp r1, #1
    cmpvc r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    cmp r1, r2
    movhi r0, #1
    addhi r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    tst r1, r2
    movhi r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    adds r3, r1, r2
    movhi r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    cmp r1, #1
    cmphi r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    cmp r1, r2
    movls r0, #1
    addls r0, r0, #2
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    tst r1, r2
    movls r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    adds r3, r1, r2
    movls r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    cmp r1, #1
    cmpls r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    cmp r1, r2
    movge r0, #1
    addge r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    tst r1, r2
    movge r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    adds r3, r1, r2
    movge r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    cmp r1, #1
    cmpge r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    cmp r1, r2
    movlt r0, #1
    addlt r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    tst r1, r2
    movlt r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    adds r3, r1, r2
    movlt r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    cmp r1, #1
    cmplt r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    cmp r1, r2
    movgt r0, #1
    addgt r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    tst r1, r2
    movgt r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    adds r3, r1, r2
    movgt r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    cmp r1, #1
    cmpgt r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    cmp r1, r2
    movle r0, #1
    addle r0, r0, #2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    tst r1, r2
    movle r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    adds r3, r1, r2
    movle r0, #1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, #0
    cmp r1, #1
    cmple r2, #0
    moveq r0, #5
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =table + 16
    mov r5, #4
    mov r1, #0
    ldr r0, [r4, #4]
    ldr r9, =table
    sub r4, r4, r9
    eor r0, r0, r4
    eor r0, r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =table + 16
    mov r5, #4
    mov r1, #0
    ldr r0, [r4, #4]!
    ldr r9, =table
    sub r4, r4, r9
    eor r0, r0, r4
    eor r0, r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =table + 16
    mov r5, #4
    mov r1, #0
    ldr r0, [r4], #4
    ldr r9, =table
    sub r4, r4, r9
    eor r0, r0, r4
    eor r0, r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =table + 16
    mov r5, #4
    mov r1, #0
    ldr r0, [r4, -r5]
    ldr r9, =table
    sub r4, r4, r9
    eor r0, r0, r4
    eor r0, r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =table + 16
    mov r5, #4
    mov r1, #0
    ldr r0, [r4, r5, lsl #1]
    ldr r9, =table
    sub r4, r4, r9
    eor r0, r0, r4
    eor r0, r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =table + 16
    mov r5, #4
    mov r1, #0
    ldr r0, [r4, -r5, lsl #1]!
    ldr r9, =table
    sub r4, r4, r9
    eor r0, r0, r4
    eor r0, r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =table + 16
    mov r5, #4
    mov r1, #0
    ldr r0, [r4], r5
    ldr r9, =table
    sub r4, r4, r9
    eor r0, r0, r4
    eor r0, r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =table + 16
    mov r5, #4
    mov r1, #0
    ldr r0, [r4], -r5
    ldr r9, =table
    sub r4, r4, r9
    eor r0, r0, r4
    eor r0, r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =table + 16
    mov r5, #4
    mov r1, #0
    ldrb r0, [r4, #3]
    ldr r9, =table
    sub r4, r4, r9
    eor r0, r0, r4
    eor r0, r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =table + 16
    mov r5, #4
    mov r1, #0
    ldrsb r0, [r4, #7]
    ldr r9, =table
    sub r4, r4, r9
    eor r0, r0, r4
    eor r0, r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =table + 16
    mov r5, #4
    mov r1, #0
    ldrh r0, [r4, #2]
    ldr r9, =table
    sub r4, r4, r9
    eor r0, r0, r4
    eor r0, r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =table + 16
    mov r5, #4
    mov r1, #0
    ldrsh r0, [r4, #6]
    ldr r9, =table
    sub r4, r4, r9
    eor r0, r0, r4
    eor r0, r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =table + 16
    mov r5, #4
    mov r1, #0
    ldrsh r0, [r4], #2
    ldr r9, =table
    sub r4, r4, r9
    eor r0, r0, r4
    eor r0, r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =table + 16
    mov r5, #4
    mov r1, #0
    ldrd r0, r1, [r4, #8]
    ldr r9, =table
    sub r4, r4, r9
    eor r0, r0, r4
    eor r0, r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =table + 16
    mov r5, #4
    mov r1, #0
    ldrd r0, r1, [r4], #8
    ldr r9, =table
    sub r4, r4, r9
    eor r0, r0, r4
    eor r0, r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =table + 16
    mov r5, #4
    mov r1, #0
    ldr r0, [r4, r5, asr #1]
    ldr r9, =table
    sub r4, r4, r9
    eor r0, r0, r4
    eor r0, r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =table + 16
    mov r5, #4
    mov r1, #0
    ldr r0, [r4, #-4]
    ldr r9, =table
    sub r4, r4, r9
    eor r0, r0, r4
    eor r0, r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =table + 16
    mov r5, #4
    mov r1, #0
    ldrb r0, [r4, r5]
    ldr r9, =table
    sub r4, r4, r9
    eor r0, r0, r4
    eor r0, r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =scratch + 16
    mov r5, #4
    ldr r6, =0xa1b2c3d4
    ldr r7, =0x01020304
    str r6, [r4, #4]
    ldr r1, =scratch
    ldm r1, {r0, r2, r3, r8, r9, r10, r11, r12}
    eor r0, r0, r2
    eor r0, r0, r3, ror #3
    eor r0, r0, r8, ror #5
    eor r0, r0, r9, ror #7
    eor r0, r0, r10, ror #9
    eor r0, r0, r11, ror #11
    eor r0, r0, r12, ror #13
    sub r4, r4, r1
    eor r0, r0, r4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =scratch + 16
    mov r5, #4
    ldr r6, =0xa1b2c3d4
    ldr r7, =0x01020304
    str r6, [r4, #4]!
    ldr r1, =scratch
    ldm r1, {r0, r2, r3, r8, r9, r10, r11, r12}
    eor r0, r0, r2
    eor r0, r0, r3, ror #3
    eor r0, r0, r8, ror #5
    eor r0, r0, r9, ror #7
    eor r0, r0, r10, ror #9
    eor r0, r0, r11, ror #11
    eor r0, r0, r12, ror #13
    sub r4, r4, r1
    eor r0, r0, r4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =scratch + 16
    mov r5, #4
    ldr r6, =0xa1b2c3d4
    ldr r7, =0x01020304
    str r6, [r4], #-4
    ldr r1, =scratch
    ldm r1, {r0, r2, r3, r8, r9, r10, r11, r12}
    eor r0, r0, r2
    eor r0, r0, r3, ror #3
    eor r0, r0, r8, ror #5
    eor r0, r0, r9, ror #7
    eor r0, r0, r10, ror #9
    eor r0, r0, r11, ror #11
    eor r0, r0, r12, ror #13
    sub r4, r4, r1
    eor r0, r0, r4
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =scratch + 16
    mov r5, #4
    ldr r6, =0xa1b2c3d4
    ldr r7, =0x01020304
    strb r6, [r4, #1]
    ldr r1, =scratch
    ldm r1, {r0, r2, r3, r8, r9, r10, r11, r12}
    eor r0, r0, r2
    eor r0, r0, r3, ror #3
    eor r0, r0, r8, ror #5
    eor r0, r0, r9, ror #7
    eor r0, r0, r10, ror #9
    eor r0, r0, r11, ror #11
    eor r0, r0, r12, ror #13
    sub r4, r4, r1
    eor r0, r0, r4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =scratch + 16
    mov r5, #4
    ldr r6, =0xa1b2c3d4
    ldr r7, =0x01020304
    strh r6, [r4, #2]
    ldr r1, =scratch
    ldm r1, {r0, r2, r3, r8, r9, r10, r11, r12}
    eor r0, r0, r2
    eor r0, r0, r3, ror #3
    eor r0, r0, r8, ror #5
    eor r0, r0, r9, ror #7
    eor r0, r0, r10, ror #9
    eor r0, r0, r11, ror #11
    eor r0, r0, r12, ror #13
    sub r4, r4, r1
    eor r0, r0, r4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =scratch + 16
    mov r5, #4
    ldr r6, =0xa1b2c3d4
    ldr r7, =0x01020304
    strd r6, r7, [r4, #8]
    ldr r1, =scratch
    ldm r1, {r0, r2, r3, r8, r9, r10, r11, r12}
    eor r0, r0, r2
    eor r0, r0, r3, ror #3
    eor r0, r0, r8, ror #5
    eor r0, r0, r9, ror #7
    eor r0, r0, r10, ror #9
    eor r0, r0, r11, ror #11
    eor r0, r0, r12, ror #13
    sub r4, r4, r1
    eor r0, r0, r4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =scratch + 16
    mov r5, #4
    ldr r6, =0xa1b2c3d4
    ldr r7, =0x01020304
    str r6, [r4, -r5]
    ldr r1, =scratch
    ldm r1, {r0, r2, r3, r8, r9, r10, r11, r12}
    eor r0, r0, r2
    eor r0, r0, r3, ror #3
    eor r0, r0, r8, ror #5
    eor r0, r0, r9, ror #7
    eor r0, r0, r10, ror #9
    eor r0, r0, r11, ror #11
    eor r0, r0, r12, ror #13
    sub r4, r4, r1
    eor r0, r0, r4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =scratch + 16
    mov r5, #4
    ldr r6, =0xa1b2c3d4
    ldr r7, =0x01020304
    strh r6, [r4], r5
    ldr r1, =scratch
    ldm r1, {r0, r2, r3, r8, r9, r10, r11, r12}
    eor r0, r0, r2
    eor r0, r0, r3, ror #3
    eor r0, r0, r8, ror #5
    eor r0, r0, r9, ror #7
    eor r0, r0, r10, ror #9
    eor r0, r0, r11, ror #11
    eor r0, r0, r12, ror #13
    sub r4, r4, r1
    eor r0, r0, r4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =table + 16
    mov r0, #0
    mov r1, #0
    mov r2, #0
    ldmia r4!, {r0, r1, r2}
    eor r0, r0, r1, ror #4
    eor r0, r0, r2, ror #8
    ldr r9, =table
    sub r4, r4, r9
    eor r0, r0, r4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =table + 16
    mov r0, #0
    mov r1, #0
    mov r2, #0
    ldmib r4!, {r0, r1, r2}
    eor r0, r0, r1, ror #4
    eor r0, r0, r2, ror #8
    ldr r9, =table
    sub r4, r4, r9
    eor r0, r0, r4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =table + 16
    mov r0, #0
    mov r1, #0
    mov r2, #0
    ldmda r4!, {r0, r1, r2}
    eor r0, r0, r1, ror #4
    eor r0, r0, r2, ror #8
    ldr r9, =table
    sub r4, r4, r9
    eor r0, r0, r4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =table + 16
    mov r0, #0
    mov r1, #0
    mov r2, #0
    ldmdb r4!, {r0, r1, r2}
    eor r0, r0, r1, ror #4
    eor r0, r0, r2, ror #8
    ldr r9, =table
    sub r4, r4, r9
    eor r0, r0, r4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =table + 16
    mov r0, #0
    mov r1, #0
    mov r2, #0
    ldm r4, {r0-r2}
    eor r0, r0, r1, ror #4
    eor r0, r0, r2, ror #8
    ldr r9, =table
    sub r4, r4, r9
    eor r0, r0, r4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =table + 16
    mov r0, #0
    mov r1, #0
    mov r2, #0
    ldmfd r4!, {r1, r2}
    eor r0, r0, r1, ror #4
    eor r0, r0, r2, ror #8
    ldr r9, =table
    sub r4, r4, r9
    eor r0, r0, r4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =scratch + 16
    mov r5, #9
    ldr r6, =0xa1b2c3d4
    ldr r7, =0x01020304
    stmia r4!, {r6, r7}
    ldr r1, =scratch
    ldm r1, {r0, r2, r3, r8, r9, r10, r11, r12}
    eor r0, r0, r2
    eor r0, r0, r3, ror #3
    eor r0, r0, r8, ror #5
    eor r0, r0, r9, ror #7
    eor r0, r0, r10, ror #9
    eor r0, r0, r11, ror #11
    eor r0, r0, r12, ror #13
    sub r4, r4, r1
    eor r0, r0, r4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =scratch + 16
    mov r5, #9
    ldr r6, =0xa1b2c3d4
    ldr r7, =0x01020304
    stmib r4, {r6, r7}
    ldr r1, =scratch
    ldm r1, {r0, r2, r3, r8, r9, r10, r11, r12}
    eor r0, r0, r2
    eor r0, r0, r3, ror #3
    eor r0, r0, r8, ror #5
    eor r0, r0, r9, ror #7
    eor r0, r0, r10, ror #9
    eor r0, r0, r11, ror #11
    eor r0, r0, r12, ror #13
    sub r4, r4, r1
    eor r0, r0, r4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =scratch + 16
    mov r5, #9
    ldr r6, =0xa1b2c3d4
    ldr r7, =0x01020304
    stmda r4!, {r6, r7}
    ldr r1, =scratch
    ldm r1, {r0, r2, r3, r8, r9, r10, r11, r12}
    eor r0, r0, r2
    eor r0, r0, r3, ror #3
    eor r0, r0, r8, ror #5
    eor r0, r0, r9, ror #7
    eor r0, r0, r10, ror #9
    eor r0, r0, r11, ror #11
    eor r0, r0, r12, ror #13
    sub r4, r4, r1
    eor r0, r0, r4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =scratch + 16
    mov r5, #9
    ldr r6, =0xa1b2c3d4
    ldr r7, =0x01020304
    stmdb r4!, {r6, r7}
    ldr r1, =scratch
    ldm r1, {r0, r2, r3, r8, r9, r10, r11, r12}
    eor r0, r0, r2
    eor r0, r0, r3, ror #3
    eor r0, r0, r8, ror #5
    eor r0, r0, r9, ror #7
    eor r0, r0, r10, ror #9
    eor r0, r0, r11, ror #11
    eor r0, r0, r12, ror #13
    sub r4, r4, r1
    eor r0, r0, r4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r4, =scratch + 16
    mov r5, #9
    ldr r6, =0xa1b2c3d4
    ldr r7, =0x01020304
    stmfd r4!, {r5-r7}
    ldr r1, =scratch
    ldm r1, {r0, r2, r3, r8, r9, r10, r11, r12}
    eor r0, r0, r2
    eor r0, r0, r3, ror #3
    eor r0, r0, r8, ror #5
    eor r0, r0, r9, ror #7
    eor r0, r0, r10, ror #9
    eor r0, r0, r11, ror #11
    eor r0, r0, r12, ror #13
    sub r4, r4, r1
    eor r0, r0, r4
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    mov r0, #1
    ldr r4, =table
    cmp r0, #1
    ldreq r0, [r4]
    ldrne r0, [r4, #4]
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    mov r0, #1
    ldr r4, =scratch
    cmp r0, #2
    streq r0, [r4]
    strne r4, [r4, #4]
    ldr r0, [r4, #4]
    sub r0, r0, r4
    ldr r1, [r4]
    add r0, r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    mov r0, #3
    cmp r0, #3
    bleq .Lplus
    blne .Lplus
    add r0, r0, #0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    mov r0, #3
    movw r0, #0x1234
    movt r0, #0xabcd
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    movt r0, #0x55
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    clz r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    rev r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    rev16 r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    revsh r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    rbit r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    ubfx r0, r1, #3, #9
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    sbfx r0, r1, #4, #28
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    ubfx r0, r1, #0, #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    uxtb r0, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    uxth r0, r1, ror #16
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    sxtb r0, r1, ror #24
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    sxth r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    uxtab r0, r2, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    uxtah r0, r2, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    sxtab r0, r2, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    sxtah r0, r2, r1, ror #16
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    smmul r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    smmulr r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r3, #7
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    rbit r0, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, r2
    bfi r0, r1, #5, #11
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, r2
    bfc r0, #8, #16
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    ldr r3, =0x12345678
    smmla r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    ldr r3, =0x12345678
    smmlar r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    ldr r3, =0x12345678
    smmls r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    ldr r3, =0x12345678
    smmlsr r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    ldr r0, =0xffffffff
    ldr r3, =0xfffffffe
    umaal r0, r3, r1, r2
    eor r0, r0, r3, ror #7
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    ldr r4, =scratch
    str r1, [r4]
    ldrex r0, [r4]
    strex r3, r2, [r4]
    ldr r5, [r4]
    add r0, r0, r5
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    ldr r4, =scratch
    str r1, [r4]
    ldrexb r0, [r4]
    strexb r3, r2, [r4]
    ldr r5, [r4]
    add r0, r0, r5
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    ldr r4, =scratch
    str r1, [r4]
    ldrexh r0, [r4]
    strexh r3, r2, [r4]
    ldr r5, [r4]
    add r0, r0, r5
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    ldr r4, =scratch
    mov r6, r1
    mov r7, r2
    ldrexd r8, r9, [r4]
    strexd r3, r6, r7, [r4]
    ldrd r8, r9, [r4]
    eor r0, r8, r9, ror #3
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, r1
    mov r1, r2
    bl __aeabi_uidiv
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, r1
    mov r1, r2
    bl __aeabi_idiv
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, r1
    mov r1, r2
    bl __aeabi_uidivmod
    eor r0, r0, r1, ror #5
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ldr r2, =1
    mov r0, r1
    mov r1, r2
    bl __aeabi_idivmod
    eor r0, r0, r1, ror #5
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    clz r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    rev r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    rev16 r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    revsh r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    rbit r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    ubfx r0, r1, #3, #9
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    sbfx r0, r1, #4, #28
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    ubfx r0, r1, #0, #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    uxtb r0, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    uxth r0, r1, ror #16
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    sxtb r0, r1, ror #24
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    sxth r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    uxtab r0, r2, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    uxtah r0, r2, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    sxtab r0, r2, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    sxtah r0, r2, r1, ror #16
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    smmul r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    smmulr r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r3, #7
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    rbit r0, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, r2
    bfi r0, r1, #5, #11
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, r2
    bfc r0, #8, #16
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    ldr r3, =0x12345678
    smmla r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    ldr r3, =0x12345678
    smmlar r0, r1, r2, r3
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    ldr r3, =0x12345678
    smmls r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    ldr r3, =0x12345678
    smmlsr r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    ldr r0, =0xffffffff
    ldr r3, =0xfffffffe
    umaal r0, r3, r1, r2
    eor r0, r0, r3, ror #7
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    ldr r4, =scratch
    str r1, [r4]
    ldrex r0, [r4]
    strex r3, r2, [r4]
    ldr r5, [r4]
    add r0, r0, r5
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    ldr r4, =scratch
    str r1, [r4]
    ldrexb r0, [r4]
    strexb r3, r2, [r4]
    ldr r5, [r4]
    add r0, r0, r5
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    ldr r4, =scratch
    str r1, [r4]
    ldrexh r0, [r4]
    strexh r3, r2, [r4]
    ldr r5, [r4]
    add r0, r0, r5
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    ldr r4, =scratch
    mov r6, r1
    mov r7, r2
    ldrexd r8, r9, [r4]
    strexd r3, r6, r7, [r4]
    ldrd r8, r9, [r4]
    eor r0, r8, r9, ror #3
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, r1
    mov r1, r2
    bl __aeabi_uidiv
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, r1
    mov r1, r2
    bl __aeabi_idiv
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, r1
    mov r1, r2
    bl __aeabi_uidivmod
    eor r0, r0, r1, ror #5
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ldr r2, =1
    mov r0, r1
    mov r1, r2
    bl __aeabi_idivmod
    eor r0, r0, r1, ror #5
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    clz r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    rev r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    rev16 r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    revsh r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    rbit r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    ubfx r0, r1, #3, #9
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    sbfx r0, r1, #4, #28
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    ubfx r0, r1, #0, #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    uxtb r0, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    uxth r0, r1, ror #16
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    sxtb r0, r1, ror #24
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    sxth r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    uxtab r0, r2, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    uxtah r0, r2, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    sxtab r0, r2, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    sxtah r0, r2, r1, ror #16
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    smmul r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    smmulr r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r3, #7
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    rbit r0, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, r2
    bfi r0, r1, #5, #11
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, r2
    bfc r0, #8, #16
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    ldr r3, =0x12345678
    smmla r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    ldr r3, =0x12345678
    smmlar r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    ldr r3, =0x12345678
    smmls r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    ldr r3, =0x12345678
    smmlsr r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    ldr r0, =0xffffffff
    ldr r3, =0xfffffffe
    umaal r0, r3, r1, r2
    eor r0, r0, r3, ror #7
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    ldr r4, =scratch
    str r1, [r4]
    ldrex r0, [r4]
    strex r3, r2, [r4]
    ldr r5, [r4]
    add r0, r0, r5
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    ldr r4, =scratch
    str r1, [r4]
    ldrexb r0, [r4]
    strexb r3, r2, [r4]
    ldr r5, [r4]
    add r0, r0, r5
    add r0, r0, r3
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    ldr r4, =scratch
    str r1, [r4]
    ldrexh r0, [r4]
    strexh r3, r2, [r4]
    ldr r5, [r4]
    add r0, r0, r5
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    ldr r4, =scratch
    mov r6, r1
    mov r7, r2
    ldrexd r8, r9, [r4]
    strexd r3, r6, r7, [r4]
    ldrd r8, r9, [r4]
    eor r0, r8, r9, ror #3
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, r1
    mov r1, r2
    bl __aeabi_uidiv
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, r1
    mov r1, r2
    bl __aeabi_idiv
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, r1
    mov r1, r2
    bl __aeabi_uidivmod
    eor r0, r0, r1, ror #5
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =5
    ldr r2, =7
    mov r0, r1
    mov r1, r2
    bl __aeabi_idivmod
    eor r0, r0, r1, ror #5
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    clz r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    rev r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    rev16 r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    revsh r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    rbit r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    ubfx r0, r1, #3, #9
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    sbfx r0, r1, #4, #28
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    ubfx r0, r1, #0, #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    uxtb r0, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    uxth r0, r1, ror #16
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    sxtb r0, r1, ror #24
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    sxth r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    uxtab r0, r2, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    uxtah r0, r2, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    sxtab r0, r2, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    sxtah r0, r2, r1, ror #16
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    smmul r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    smmulr r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r3, #7
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    rbit r0, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, r2
    bfi r0, r1, #5, #11
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, r2
    bfc r0, #8, #16
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    ldr r3, =0x12345678
    smmla r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    ldr r3, =0x12345678
    smmlar r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    ldr r3, =0x12345678
    smmls r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    ldr r3, =0x12345678
    smmlsr r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    ldr r0, =0xffffffff
    ldr r3, =0xfffffffe
    umaal r0, r3, r1, r2
    eor r0, r0, r3, ror #7
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    ldr r4, =scratch
    str r1, [r4]
    ldrex r0, [r4]
    strex r3, r2, [r4]
    ldr r5, [r4]
    add r0, r0, r5
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    ldr r4, =scratch
    str r1, [r4]
    ldrexb r0, [r4]
    strexb r3, r2, [r4]
    ldr r5, [r4]
    add r0, r0, r5
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    ldr r4, =scratch
    str r1, [r4]
    ldrexh r0, [r4]
    strexh r3, r2, [r4]
    ldr r5, [r4]
    add r0, r0, r5
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    ldr r4, =scratch
    mov r6, r1
    mov r7, r2
    ldrexd r8, r9, [r4]
    strexd r3, r6, r7, [r4]
    ldrd r8, r9, [r4]
    eor r0, r8, r9, ror #3
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, r1
    mov r1, r2
    bl __aeabi_uidiv
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, r1
    mov r1, r2
    bl __aeabi_idiv
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, r1
    mov r1, r2
    bl __aeabi_uidivmod
    eor r0, r0, r1, ror #5
    cmp r0, r0
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    mov r0, r1
    mov r1, r2
    bl __aeabi_idivmod
    eor r0, r0, r1, ror #5
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    clz r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    rev r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    rev16 r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    revsh r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    rbit r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    ubfx r0, r1, #3, #9
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    sbfx r0, r1, #4, #28
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    ubfx r0, r1, #0, #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    uxtb r0, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    uxth r0, r1, ror #16
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    sxtb r0, r1, ror #24
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    sxth r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    uxtab r0, r2, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    uxtah r0, r2, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    sxtab r0, r2, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    sxtah r0, r2, r1, ror #16
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    smmul r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    smmulr r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r3, #7
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    rbit r0, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, r2
    bfi r0, r1, #5, #11
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, r2
    bfc r0, #8, #16
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    ldr r3, =0x12345678
    smmla r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    ldr r3, =0x12345678
    smmlar r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    ldr r3, =0x12345678
    smmls r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    ldr r3, =0x12345678
    smmlsr r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    ldr r0, =0xffffffff
    ldr r3, =0xfffffffe
    umaal r0, r3, r1, r2
    eor r0, r0, r3, ror #7
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    ldr r4, =scratch
    str r1, [r4]
    ldrex r0, [r4]
    strex r3, r2, [r4]
    ldr r5, [r4]
    add r0, r0, r5
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    ldr r4, =scratch
    str r1, [r4]
    ldrexb r0, [r4]
    strexb r3, r2, [r4]
    ldr r5, [r4]
    add r0, r0, r5
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    ldr r4, =scratch
    str r1, [r4]
    ldrexh r0, [r4]
    strexh r3, r2, [r4]
    ldr r5, [r4]
    add r0, r0, r5
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    ldr r4, =scratch
    mov r6, r1
    mov r7, r2
    ldrexd r8, r9, [r4]
    strexd r3, r6, r7, [r4]
    ldrd r8, r9, [r4]
    eor r0, r8, r9, ror #3
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, r1
    mov r1, r2
    bl __aeabi_uidiv
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, r1
    mov r1, r2
    bl __aeabi_idiv
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, r1
    mov r1, r2
    bl __aeabi_uidivmod
    eor r0, r0, r1, ror #5
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ldr r2, =0
    mov r0, r1
    mov r1, r2
    bl __aeabi_idivmod
    eor r0, r0, r1, ror #5
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    clz r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    rev r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    rev16 r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    revsh r0, r1
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    rbit r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    ubfx r0, r1, #3, #9
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    sbfx r0, r1, #4, #28
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    ubfx r0, r1, #0, #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    uxtb r0, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    uxth r0, r1, ror #16
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    sxtb r0, r1, ror #24
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    sxth r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    uxtab r0, r2, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    uxtah r0, r2, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    sxtab r0, r2, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    sxtah r0, r2, r1, ror #16
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    smmul r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    smmulr r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r3, #7
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    rbit r0, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, r2
    bfi r0, r1, #5, #11
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, r2
    bfc r0, #8, #16
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    ldr r3, =0x12345678
    smmla r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    ldr r3, =0x12345678
    smmlar r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    ldr r3, =0x12345678
    smmls r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    ldr r3, =0x12345678
    smmlsr r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    ldr r0, =0xffffffff
    ldr r3, =0xfffffffe
    umaal r0, r3, r1, r2
    eor r0, r0, r3, ror #7
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    ldr r4, =scratch
    str r1, [r4]
    ldrex r0, [r4]
    strex r3, r2, [r4]
    ldr r5, [r4]
    add r0, r0, r5
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    ldr r4, =scratch
    str r1, [r4]
    ldrexb r0, [r4]
    strexb r3, r2, [r4]
    ldr r5, [r4]
    add r0, r0, r5
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    ldr r4, =scratch
    str r1, [r4]
    ldrexh r0, [r4]
    strexh r3, r2, [r4]
    ldr r5, [r4]
    add r0, r0, r5
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    ldr r4, =scratch
    mov r6, r1
    mov r7, r2
    ldrexd r8, r9, [r4]
    strexd r3, r6, r7, [r4]
    ldrd r8, r9, [r4]
    eor r0, r8, r9, ror #3
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, r1
    mov r1, r2
    bl __aeabi_uidiv
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, r1
    mov r1, r2
    bl __aeabi_idiv
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, r1
    mov r1, r2
    bl __aeabi_uidivmod
    eor r0, r0, r1, ror #5
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x12345678
    ldr r2, =0x9abcdef0
    mov r0, r1
    mov r1, r2
    bl __aeabi_idivmod
    eor r0, r0, r1, ror #5
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    clz r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    rev r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    rev16 r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    revsh r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    rbit r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    ubfx r0, r1, #3, #9
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    sbfx r0, r1, #4, #28
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    ubfx r0, r1, #0, #32
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    uxtb r0, r1, ror #8
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    uxth r0, r1, ror #16
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    sxtb r0, r1, ror #24
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    sxth r0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    uxtab r0, r2, r1, ror #8
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    uxtah r0, r2, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    sxtab r0, r2, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    sxtah r0, r2, r1, ror #16
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    smmul r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    smmulr r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r3, #7
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    rbit r0, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, r2
    bfi r0, r1, #5, #11
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, r2
    bfc r0, #8, #16
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    ldr r3, =0x12345678
    smmla r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    ldr r3, =0x12345678
    smmlar r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    ldr r3, =0x12345678
    smmls r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    ldr r3, =0x12345678
    smmlsr r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    ldr r0, =0xffffffff
    ldr r3, =0xfffffffe
    umaal r0, r3, r1, r2
    eor r0, r0, r3, ror #7
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    ldr r4, =scratch
    str r1, [r4]
    ldrex r0, [r4]
    strex r3, r2, [r4]
    ldr r5, [r4]
    add r0, r0, r5
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    ldr r4, =scratch
    str r1, [r4]
    ldrexb r0, [r4]
    strexb r3, r2, [r4]
    ldr r5, [r4]
    add r0, r0, r5
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    ldr r4, =scratch
    str r1, [r4]
    ldrexh r0, [r4]
    strexh r3, r2, [r4]
    ldr r5, [r4]
    add r0, r0, r5
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    ldr r4, =scratch
    mov r6, r1
    mov r7, r2
    ldrexd r8, r9, [r4]
    strexd r3, r6, r7, [r4]
    ldrd r8, r9, [r4]
    eor r0, r8, r9, ror #3
    add r0, r0, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, r1
    mov r1, r2
    bl __aeabi_uidiv
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, r1
    mov r1, r2
    bl __aeabi_idiv
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, r1
    mov r1, r2
    bl __aeabi_uidivmod
    eor r0, r0, r1, ror #5
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =1
    ldr r2, =0x80000000
    mov r0, r1
    mov r1, r2
    bl __aeabi_idivmod
    eor r0, r0, r1, ror #5
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    mov r2, #0
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    mov r2, #0
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    mov r2, #0
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    mov r2, #1
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    mov r2, #1
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    mov r2, #1
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    mov r2, #31
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    mov r2, #31
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    mov r2, #31
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    mov r2, #32
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    mov r2, #32
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    mov r2, #32
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    mov r2, #33
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    mov r2, #33
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    mov r2, #33
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    mov r2, #63
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    mov r2, #63
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    mov r2, #63
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    ldr r2, =0x80000000
    ldr r3, =1
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    ldr r2, =0x80000000
    ldr r3, =1
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    ldr r2, =0x80000000
    ldr r3, =1
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    ldr r2, =0x7fffffff
    ldr r3, =1
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    ldr r2, =0x7fffffff
    ldr r3, =1
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    ldr r2, =0x7fffffff
    ldr r3, =1
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    ldr r2, =5
    ldr r3, =7
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    ldr r2, =5
    ldr r3, =7
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    ldr r2, =5
    ldr r3, =7
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    ldr r2, =0xffffffff
    ldr r3, =0xffffffff
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    ldr r2, =0xffffffff
    ldr r3, =0xffffffff
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    ldr r2, =0xffffffff
    ldr r3, =0xffffffff
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    ldr r2, =0x12345678
    ldr r3, =0x9abcdef0
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    ldr r2, =0x12345678
    ldr r3, =0x9abcdef0
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    ldr r2, =0x12345678
    ldr r3, =0x9abcdef0
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    ldr r2, =1
    ldr r3, =0x80000000
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    ldr r2, =1
    ldr r3, =0x80000000
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x80000000
    ldr r1, =1
    ldr r2, =1
    ldr r3, =0x80000000
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    mov r2, #0
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    mov r2, #0
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    mov r2, #0
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    mov r2, #1
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    mov r2, #1
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    mov r2, #1
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    mov r2, #31
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    mov r2, #31
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    mov r2, #31
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    mov r2, #32
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    mov r2, #32
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    mov r2, #32
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    mov r2, #33
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    mov r2, #33
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    mov r2, #33
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    mov r2, #63
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    mov r2, #63
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    mov r2, #63
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    ldr r2, =0x80000000
    ldr r3, =1
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    ldr r2, =0x80000000
    ldr r3, =1
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    ldr r2, =0x80000000
    ldr r3, =1
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    ldr r2, =0x7fffffff
    ldr r3, =1
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    ldr r2, =0x7fffffff
    ldr r3, =1
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    ldr r2, =0x7fffffff
    ldr r3, =1
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    ldr r2, =5
    ldr r3, =7
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    ldr r2, =5
    ldr r3, =7
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    ldr r2, =5
    ldr r3, =7
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    ldr r2, =0xffffffff
    ldr r3, =0xffffffff
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    ldr r2, =0xffffffff
    ldr r3, =0xffffffff
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    ldr r2, =0xffffffff
    ldr r3, =0xffffffff
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    ldr r2, =0x12345678
    ldr r3, =0x9abcdef0
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    ldr r2, =0x12345678
    ldr r3, =0x9abcdef0
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    ldr r2, =0x12345678
    ldr r3, =0x9abcdef0
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    ldr r2, =1
    ldr r3, =0x80000000
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    ldr r2, =1
    ldr r3, =0x80000000
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x7fffffff
    ldr r1, =1
    ldr r2, =1
    ldr r3, =0x80000000
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    mov r2, #0
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    mov r2, #0
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    mov r2, #0
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    mov r2, #1
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    mov r2, #1
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    mov r2, #1
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    mov r2, #31
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    mov r2, #31
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    mov r2, #31
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    mov r2, #32
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    mov r2, #32
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    mov r2, #32
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    mov r2, #33
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    mov r2, #33
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    mov r2, #33
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    mov r2, #63
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    mov r2, #63
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    mov r2, #63
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    ldr r2, =0x80000000
    ldr r3, =1
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    ldr r2, =0x80000000
    ldr r3, =1
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    ldr r2, =0x80000000
    ldr r3, =1
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    ldr r2, =0x7fffffff
    ldr r3, =1
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    ldr r2, =0x7fffffff
    ldr r3, =1
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    ldr r2, =0x7fffffff
    ldr r3, =1
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    ldr r2, =5
    ldr r3, =7
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    ldr r2, =5
    ldr r3, =7
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    ldr r2, =5
    ldr r3, =7
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    ldr r2, =0xffffffff
    ldr r3, =0xffffffff
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    ldr r2, =0xffffffff
    ldr r3, =0xffffffff
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    ldr r2, =0xffffffff
    ldr r3, =0xffffffff
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    ldr r2, =0x12345678
    ldr r3, =0x9abcdef0
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    ldr r2, =0x12345678
    ldr r3, =0x9abcdef0
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    ldr r2, =0x12345678
    ldr r3, =0x9abcdef0
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    ldr r2, =1
    ldr r3, =0x80000000
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    ldr r2, =1
    ldr r3, =0x80000000
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =5
    ldr r1, =7
    ldr r2, =1
    ldr r3, =0x80000000
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    mov r2, #0
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    mov r2, #0
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    mov r2, #0
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    mov r2, #1
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    mov r2, #1
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    mov r2, #1
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    mov r2, #31
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    mov r2, #31
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    mov r2, #31
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    mov r2, #32
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    mov r2, #32
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    mov r2, #32
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    mov r2, #33
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    mov r2, #33
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    mov r2, #33
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    mov r2, #63
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    mov r2, #63
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    mov r2, #63
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    ldr r2, =0x80000000
    ldr r3, =1
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    ldr r2, =0x80000000
    ldr r3, =1
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    ldr r2, =0x80000000
    ldr r3, =1
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    ldr r2, =0x7fffffff
    ldr r3, =1
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    ldr r2, =0x7fffffff
    ldr r3, =1
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    ldr r2, =0x7fffffff
    ldr r3, =1
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    ldr r2, =5
    ldr r3, =7
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    ldr r2, =5
    ldr r3, =7
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    ldr r2, =5
    ldr r3, =7
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    ldr r3, =0xffffffff
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    ldr r3, =0xffffffff
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    ldr r2, =0xffffffff
    ldr r3, =0xffffffff
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    ldr r2, =0x12345678
    ldr r3, =0x9abcdef0
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    ldr r2, =0x12345678
    ldr r3, =0x9abcdef0
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    ldr r2, =0x12345678
    ldr r3, =0x9abcdef0
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    ldr r2, =1
    ldr r3, =0x80000000
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    ldr r2, =1
    ldr r3, =0x80000000
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0xffffffff
    ldr r1, =0xffffffff
    ldr r2, =1
    ldr r3, =0x80000000
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    mov r2, #0
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    mov r2, #0
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    mov r2, #0
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    mov r2, #1
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    mov r2, #1
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    mov r2, #1
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    mov r2, #31
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    mov r2, #31
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    mov r2, #31
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    mov r2, #32
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    mov r2, #32
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    mov r2, #32
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    mov r2, #33
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    mov r2, #33
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    mov r2, #33
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    mov r2, #63
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    mov r2, #63
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    mov r2, #63
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    ldr r2, =0x80000000
    ldr r3, =1
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    ldr r2, =0x80000000
    ldr r3, =1
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    ldr r2, =0x80000000
    ldr r3, =1
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    ldr r2, =0x7fffffff
    ldr r3, =1
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    ldr r2, =0x7fffffff
    ldr r3, =1
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    ldr r2, =0x7fffffff
    ldr r3, =1
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    ldr r2, =5
    ldr r3, =7
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    ldr r2, =5
    ldr r3, =7
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    ldr r2, =5
    ldr r3, =7
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    ldr r2, =0xffffffff
    ldr r3, =0xffffffff
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    ldr r2, =0xffffffff
    ldr r3, =0xffffffff
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    ldr r2, =0xffffffff
    ldr r3, =0xffffffff
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    ldr r2, =0x12345678
    ldr r3, =0x9abcdef0
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    ldr r2, =0x12345678
    ldr r3, =0x9abcdef0
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    ldr r2, =0x12345678
    ldr r3, =0x9abcdef0
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    ldr r2, =1
    ldr r3, =0x80000000
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    ldr r2, =1
    ldr r3, =0x80000000
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0
    ldr r1, =0
    ldr r2, =1
    ldr r3, =0x80000000
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    mov r2, #0
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    mov r2, #0
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    mov r2, #0
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    mov r2, #1
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    mov r2, #1
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    mov r2, #1
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    mov r2, #31
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    mov r2, #31
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    mov r2, #31
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    mov r2, #32
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    mov r2, #32
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    mov r2, #32
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    mov r2, #33
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    mov r2, #33
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    mov r2, #33
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    mov r2, #63
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    mov r2, #63
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    mov r2, #63
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    ldr r2, =0x80000000
    ldr r3, =1
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    ldr r2, =0x80000000
    ldr r3, =1
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    ldr r2, =0x80000000
    ldr r3, =1
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    ldr r2, =0x7fffffff
    ldr r3, =1
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    ldr r2, =0x7fffffff
    ldr r3, =1
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    ldr r2, =0x7fffffff
    ldr r3, =1
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    ldr r2, =5
    ldr r3, =7
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    ldr r2, =5
    ldr r3, =7
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    ldr r2, =5
    ldr r3, =7
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    ldr r2, =0xffffffff
    ldr r3, =0xffffffff
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    ldr r2, =0xffffffff
    ldr r3, =0xffffffff
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    ldr r2, =0xffffffff
    ldr r3, =0xffffffff
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    ldr r2, =0x12345678
    ldr r3, =0x9abcdef0
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    ldr r2, =0x12345678
    ldr r3, =0x9abcdef0
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    ldr r2, =0x12345678
    ldr r3, =0x9abcdef0
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    ldr r2, =1
    ldr r3, =0x80000000
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    ldr r2, =1
    ldr r3, =0x80000000
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =0x12345678
    ldr r1, =0x9abcdef0
    ldr r2, =1
    ldr r3, =0x80000000
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    mov r2, #0
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    mov r2, #0
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    mov r2, #0
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    mov r2, #1
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    mov r2, #1
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    mov r2, #1
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    mov r2, #31
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    mov r2, #31
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    mov r2, #31
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    mov r2, #32
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    mov r2, #32
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    mov r2, #32
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    mov r2, #33
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    mov r2, #33
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    mov r2, #33
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    mov r2, #63
    bl __aeabi_llsl
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    mov r2, #63
    bl __aeabi_llsr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    mov r2, #63
    bl __aeabi_lasr
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    ldr r2, =0x80000000
    ldr r3, =1
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    ldr r2, =0x80000000
    ldr r3, =1
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    ldr r2, =0x80000000
    ldr r3, =1
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    ldr r2, =0x7fffffff
    ldr r3, =1
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    ldr r2, =0x7fffffff
    ldr r3, =1
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    ldr r2, =0x7fffffff
    ldr r3, =1
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    ldr r2, =5
    ldr r3, =7
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    ldr r2, =5
    ldr r3, =7
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    ldr r2, =5
    ldr r3, =7
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    ldr r2, =0xffffffff
    ldr r3, =0xffffffff
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    ldr r2, =0xffffffff
    ldr r3, =0xffffffff
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    ldr r2, =0xffffffff
    ldr r3, =0xffffffff
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    ldr r2, =0x12345678
    ldr r3, =0x9abcdef0
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    ldr r2, =0x12345678
    ldr r3, =0x9abcdef0
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    ldr r2, =0x12345678
    ldr r3, =0x9abcdef0
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    ldr r2, =1
    ldr r3, =0x80000000
    bl __aeabi_lmul
    eor r0, r0, r1, ror #9
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    ldr r2, =1
    ldr r3, =0x80000000
    bl __aeabi_uldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r0, =1
    ldr r1, =0x80000000
    ldr r2, =1
    ldr r3, =0x80000000
    bl __aeabi_ldivmod
    eor r0, r0, r1, ror #9
    eor r0, r0, r2, ror #17
    eor r0, r0, r3, ror #25
    cmp r0, r0
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fff8000
    ldr r2, =0x80007fff
    smulbb r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fff8000
    ldr r2, =0x80007fff
    ldr r3, =0x7ffffff0
    smlabb r0, r1, r2, r3
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fff8000
    ldr r2, =0x80007fff
    ldr r3, =0xfffffff0
    mov r0, #1
    smlalbb r3, r0, r1, r2
    eor r0, r0, r3, ror #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fff8000
    ldr r2, =0x80007fff
    smulbt r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fff8000
    ldr r2, =0x80007fff
    ldr r3, =0x7ffffff0
    smlabt r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fff8000
    ldr r2, =0x80007fff
    ldr r3, =0xfffffff0
    mov r0, #1
    smlalbt r3, r0, r1, r2
    eor r0, r0, r3, ror #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fff8000
    ldr r2, =0x80007fff
    smulwb r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fff8000
    ldr r2, =0x80007fff
    ldr r3, =0x80000005
    smlawb r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fff8000
    ldr r2, =0x80007fff
    smultb r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fff8000
    ldr r2, =0x80007fff
    ldr r3, =0x7ffffff0
    smlatb r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fff8000
    ldr r2, =0x80007fff
    ldr r3, =0xfffffff0
    mov r0, #1
    smlaltb r3, r0, r1, r2
    eor r0, r0, r3, ror #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fff8000
    ldr r2, =0x80007fff
    smultt r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fff8000
    ldr r2, =0x80007fff
    ldr r3, =0x7ffffff0
    smlatt r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fff8000
    ldr r2, =0x80007fff
    ldr r3, =0xfffffff0
    mov r0, #1
    smlaltt r3, r0, r1, r2
    eor r0, r0, r3, ror #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fff8000
    ldr r2, =0x80007fff
    smulwt r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fff8000
    ldr r2, =0x80007fff
    ldr r3, =0x80000005
    smlawt r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80008000
    ldr r2, =0x80008000
    smulbb r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80008000
    ldr r2, =0x80008000
    ldr r3, =0x7ffffff0
    smlabb r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80008000
    ldr r2, =0x80008000
    ldr r3, =0xfffffff0
    mov r0, #1
    smlalbb r3, r0, r1, r2
    eor r0, r0, r3, ror #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80008000
    ldr r2, =0x80008000
    smulbt r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80008000
    ldr r2, =0x80008000
    ldr r3, =0x7ffffff0
    smlabt r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80008000
    ldr r2, =0x80008000
    ldr r3, =0xfffffff0
    mov r0, #1
    smlalbt r3, r0, r1, r2
    eor r0, r0, r3, ror #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80008000
    ldr r2, =0x80008000
    smulwb r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80008000
    ldr r2, =0x80008000
    ldr r3, =0x80000005
    smlawb r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80008000
    ldr r2, =0x80008000
    smultb r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80008000
    ldr r2, =0x80008000
    ldr r3, =0x7ffffff0
    smlatb r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80008000
    ldr r2, =0x80008000
    ldr r3, =0xfffffff0
    mov r0, #1
    smlaltb r3, r0, r1, r2
    eor r0, r0, r3, ror #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80008000
    ldr r2, =0x80008000
    smultt r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80008000
    ldr r2, =0x80008000
    ldr r3, =0x7ffffff0
    smlatt r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80008000
    ldr r2, =0x80008000
    ldr r3, =0xfffffff0
    mov r0, #1
    smlaltt r3, r0, r1, r2
    eor r0, r0, r3, ror #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80008000
    ldr r2, =0x80008000
    smulwt r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80008000
    ldr r2, =0x80008000
    ldr r3, =0x80000005
    smlawt r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x1234fedc
    ldr r2, =0xffff0001
    smulbb r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x1234fedc
    ldr r2, =0xffff0001
    ldr r3, =0x7ffffff0
    smlabb r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x1234fedc
    ldr r2, =0xffff0001
    ldr r3, =0xfffffff0
    mov r0, #1
    smlalbb r3, r0, r1, r2
    eor r0, r0, r3, ror #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x1234fedc
    ldr r2, =0xffff0001
    smulbt r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x1234fedc
    ldr r2, =0xffff0001
    ldr r3, =0x7ffffff0
    smlabt r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x1234fedc
    ldr r2, =0xffff0001
    ldr r3, =0xfffffff0
    mov r0, #1
    smlalbt r3, r0, r1, r2
    eor r0, r0, r3, ror #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x1234fedc
    ldr r2, =0xffff0001
    smulwb r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x1234fedc
    ldr r2, =0xffff0001
    ldr r3, =0x80000005
    smlawb r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x1234fedc
    ldr r2, =0xffff0001
    smultb r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x1234fedc
    ldr r2, =0xffff0001
    ldr r3, =0x7ffffff0
    smlatb r0, r1, r2, r3
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x1234fedc
    ldr r2, =0xffff0001
    ldr r3, =0xfffffff0
    mov r0, #1
    smlaltb r3, r0, r1, r2
    eor r0, r0, r3, ror #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x1234fedc
    ldr r2, =0xffff0001
    smultt r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x1234fedc
    ldr r2, =0xffff0001
    ldr r3, =0x7ffffff0
    smlatt r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x1234fedc
    ldr r2, =0xffff0001
    ldr r3, =0xfffffff0
    mov r0, #1
    smlaltt r3, r0, r1, r2
    eor r0, r0, r3, ror #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x1234fedc
    ldr r2, =0xffff0001
    smulwt r0, r1, r2
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x1234fedc
    ldr r2, =0xffff0001
    ldr r3, =0x80000005
    smlawt r0, r1, r2, r3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ssat r0, #8, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    usat r0, #8, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ssat r0, #32, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    usat r0, #0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    usat r0, #31, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ssat r0, #1, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    ssat r0, #16, r1, lsl #9
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0
    usat r0, #5, r1, asr #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =127
    ssat r0, #8, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =127
    usat r0, #8, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =127
    ssat r0, #32, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =127
    usat r0, #0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =127
    usat r0, #31, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =127
    ssat r0, #1, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =127
    ssat r0, #16, r1, lsl #9
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =127
    usat r0, #5, r1, asr #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =128
    ssat r0, #8, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =128
    usat r0, #8, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =128
    ssat r0, #32, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =128
    usat r0, #0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =128
    usat r0, #31, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =128
    ssat r0, #1, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =128
    ssat r0, #16, r1, lsl #9
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =128
    usat r0, #5, r1, asr #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =-129
    ssat r0, #8, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =-129
    usat r0, #8, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =-129
    ssat r0, #32, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =-129
    usat r0, #0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =-129
    usat r0, #31, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =-129
    ssat r0, #1, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =-129
    ssat r0, #16, r1, lsl #9
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =-129
    usat r0, #5, r1, asr #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ssat r0, #8, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    usat r0, #8, r1
    bl show
    b 2f
    .ltorg
2:
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ssat r0, #32, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    usat r0, #0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    usat r0, #31, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ssat r0, #1, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    ssat r0, #16, r1, lsl #9
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x7fffffff
    usat r0, #5, r1, asr #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ssat r0, #8, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    usat r0, #8, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ssat r0, #32, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    usat r0, #0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    usat r0, #31, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ssat r0, #1, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    ssat r0, #16, r1, lsl #9
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =0x80000000
    usat r0, #5, r1, asr #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =255
    ssat r0, #8, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =255
    usat r0, #8, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =255
    ssat r0, #32, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =255
    usat r0, #0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =255
    usat r0, #31, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =255
    ssat r0, #1, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =255
    ssat r0, #16, r1, lsl #9
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =255
    usat r0, #5, r1, asr #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =256
    ssat r0, #8, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =256
    usat r0, #8, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =256
    ssat r0, #32, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =256
    usat r0, #0, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =256
    usat r0, #31, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =256
    ssat r0, #1, r1
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =256
    ssat r0, #16, r1, lsl #9
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    ldr r1, =256
    usat r0, #5, r1, asr #3
    bl show
    ldr r1, =scratch
    mov r2, #0
    mov r3, #16
1:
    str r2, [r1], #4
    subs r3, r3, #1
    bne 1b
    mov r1, #300
    mov r0, #9
    cmp r1, #0
    usatne r0, #8, r1
    smulbbeq r0, r1, r1
    bl show
    mov r0, #0
    pop {r4-r11, pc}
.Lplus:
    add r0, r0, #10
    bx lr

@ Prints r0 in hex and the NZCV flags as one hex digit, keeping nothing.
show:
    mrs r12, apsr
    mov r3, r12, lsr #28
    ldr r1, =hexbuf
    cmp r3, #10
    addlo r3, r3, #48
    addhs r3, r3, #87
    strb r3, [r1, #9]
    mov r2, #8
1:
    and r3, r0, #15
    cmp r3, #10
    addlo r3, r3, #48
    addhs r3, r3, #87
    subs r2, r2, #1
    strb r3, [r1, r2]
    lsr r0, r0, #4
    bne 1b
    mov r0, #1
    mov r2, #11
    mov r7, #4
    svc #0
    bx lr
