@ Written by tools/prelude/build.py from the C files beside it.

strcmp:
    ldrb r3, [r0]
    mov r12, #0
    cmp r3, #0
    beq .l0_0
    add r0, r0, #1
.l0_1:
    ldrb r2, [r1]
    cmp r3, r2
    bne .l0_2
    ldrb r3, [r0], #1
    add r1, r1, #1
    cmp r3, #0
    bne .l0_1
    b .l0_0
.l0_2:
    mov r12, r3
.l0_0:
    ldrb r0, [r1]
    sub r0, r12, r0
    bx lr

strncmp:
    push {r11, lr}
    mov lr, r0
    mov r0, #0
    cmp r2, #0
    popeq {r11, pc}
.l1_0:
    ldrb r3, [lr]
    ldrb r12, [r1]
    cmp r3, #0
    beq .l1_1
    cmp r3, r12
    bne .l1_1
    subs r2, r2, #1
    add r1, r1, #1
    add lr, lr, #1
    bne .l1_0
    pop {r11, pc}
.l1_1:
    sub r0, r3, r12
    pop {r11, pc}

strcoll:
    ldrb r3, [r0]
    mov r12, #0
    cmp r3, #0
    beq .l2_0
    add r0, r0, #1
.l2_1:
    ldrb r2, [r1]
    cmp r3, r2
    bne .l2_2
    ldrb r3, [r0], #1
    add r1, r1, #1
    cmp r3, #0
    bne .l2_1
    b .l2_0
.l2_2:
    mov r12, r3
.l2_0:
    ldrb r0, [r1]
    sub r0, r12, r0
    bx lr

strncasecmp:
    mov r12, r0
    mov r0, #0
    cmp r2, #0
    bxeq lr
.l3_0:
    push {r4, lr}
.l3_1:
    ldrb lr, [r1]
    ldrb r3, [r12]
    sub r4, lr, #65
    cmp r4, #26
    sub r4, r3, #65
    addlo lr, lr, #32
    cmp r4, #26
    addlo r3, r3, #32
    cmp r3, #0
    beq .l3_2
    cmp r3, lr
    bne .l3_2
    add r1, r1, #1
    add r12, r12, #1
    subs r2, r2, #1
    bne .l3_1
    b .l3_3
.l3_2:
    sub r0, r3, lr
.l3_3:
    pop {r4, lr}
    bx lr

strcasecmp:
    push {r11, lr}
    mov r12, #0
.l4_0:
    ldrb lr, [r1, -r12]
    ldrb r2, [r0, -r12]
    sub r3, lr, #65
    cmp r3, #26
    sub r3, r2, #65
    addlo lr, lr, #32
    cmp r3, #26
    addlo r2, r2, #32
    cmp r2, #0
    beq .l4_1
    cmp r2, lr
    bne .l4_1
    sub r12, r12, #1
    cmp r12, #1
    bne .l4_0
    mov r0, #0
    pop {r11, pc}
.l4_1:
    sub r0, r2, lr
    pop {r11, pc}

stpcpy:
    ldrb r2, [r1]
    strb r2, [r0]
    cmp r2, #0
    bxeq lr
.l5_0:
    add r1, r1, #1
.l5_1:
    ldrb r2, [r1], #1
    strb r2, [r0, #1]!
    cmp r2, #0
    bne .l5_1
    bx lr

strcpy:
    ldrb r2, [r1]
    strb r2, [r0]
    cmp r2, #0
    bxeq lr
.l6_0:
    add r2, r0, #1
    add r1, r1, #1
.l6_1:
    ldrb r3, [r1], #1
    strb r3, [r2], #1
    cmp r3, #0
    bne .l6_1
    bx lr

stpncpy:
    push {r4, r5, r6, lr}
    mov r4, r2
    mov r5, r0
    mov r6, #0
    cmp r2, #0
    beq .l7_0
.l7_1:
    ldrb r0, [r1, r6]
    cmp r0, #0
    beq .l7_0
    add r6, r6, #1
    cmp r4, r6
    bne .l7_1
    mov r6, r4
.l7_0:
    mov r0, r5
    mov r2, r6
    bl memcpy
    add r5, r5, r6
    sub r2, r4, r6
    mov r1, #0
    mov r0, r5
    bl memset
    mov r0, r5
    pop {r4, r5, r6, pc}

strnlen:
    cmp r1, #0
    moveq r0, #0
    bxeq lr
.l8_0:
    mov r2, r0
    mov r0, #0
.l8_1:
    ldrb r3, [r2, r0]
    cmp r3, #0
    bxeq lr
.l8_2:
    add r0, r0, #1
    cmp r1, r0
    bne .l8_1
    mov r0, r1
    bx lr

strncpy:
    push {r4, lr}
    mov r4, r0
    bl stpncpy
    mov r0, r4
    pop {r4, pc}

strcat:
    push {r4, r5, r11, lr}
    mov r5, r1
    mov r4, r0
    bl strlen
    ldrb r1, [r5]
    strb r1, [r4, r0]
    cmp r1, #0
    beq .l10_0
    add r0, r0, r4
    add r1, r5, #1
    add r0, r0, #1
.l10_1:
    ldrb r2, [r1], #1
    strb r2, [r0], #1
    cmp r2, #0
    bne .l10_1
.l10_0:
    mov r0, r4
    pop {r4, r5, r11, pc}

strncat:
    push {r4, r5, r6, r7, r8, lr}
    mov r7, r2
    mov r5, r1
    mov r4, r0
    bl strlen
    mov r8, #0
    cmp r7, #0
    mov r6, #0
    beq .l11_0
.l11_1:
    ldrb r1, [r5, r6]
    cmp r1, #0
    beq .l11_0
    add r6, r6, #1
    cmp r7, r6
    bne .l11_1
    mov r6, r7
.l11_0:
    add r7, r4, r0
    mov r1, r5
    mov r2, r6
    mov r0, r7
    bl memcpy
    mov r0, r4
    strb r8, [r7, r6]
    pop {r4, r5, r6, r7, r8, pc}

memchr:
    mov r3, r0
    mov r0, #0
    cmp r2, #0
    bxeq lr
.l12_0:
    uxtb r12, r1
.l12_1:
    ldrb r1, [r3]
    cmp r1, r12
    moveq r0, r3
    bxeq lr
.l12_2:
    add r3, r3, #1
    subs r2, r2, #1
    bne .l12_1
    bx lr

memrchr:
    uxtb r1, r1
.l13_0:
    cmp r2, #0
    moveq r0, #0
    bxeq lr
.l13_1:
    add r3, r0, r2
    sub r2, r2, #1
    ldrb r3, [r3, #-1]
    cmp r3, r1
    addeq r0, r0, r2
    bxeq lr
    b .l13_0

rawmemchr:
    sub r0, r0, #1
    uxtb r1, r1
.l14_0:
    ldrb r2, [r0, #1]!
    cmp r2, r1
    bne .l14_0
    bx lr

mempcpy:
    push {r4, lr}
    mov r4, r2
    bl memcpy
    add r0, r0, r4
    pop {r4, pc}

bcmp:
    push {r11, lr}
    mov lr, r0
    mov r0, #0
    cmp r2, #0
    popeq {r11, pc}
.l16_0:
    ldrb r12, [r1]
    ldrb r3, [lr]
    cmp r3, r12
    bne .l16_1
    subs r2, r2, #1
    add lr, lr, #1
    add r1, r1, #1
    bne .l16_0
    pop {r11, pc}
.l16_1:
    mov r0, #1
    pop {r11, pc}

bzero:
    mov r2, r1
    mov r1, #0
    b memset

bcopy:
    mov r3, r0
    mov r0, r1
    mov r1, r3
    b memmove

strchrnul:
    sub r0, r0, #1
    uxtb r1, r1
.l19_0:
    ldrb r2, [r0, #1]!
    cmp r2, #0
    cmpne r2, r1
    bne .l19_0
    bx lr

strchr:
    sub r0, r0, #1
    uxtb r1, r1
.l20_0:
    ldrb r2, [r0, #1]!
    cmp r2, #0
    cmpne r2, r1
    bne .l20_0
    cmp r2, r1
    movne r0, #0
    bx lr

strrchr:
    push {r4, r5, r11, lr}
    mov r5, r1
    mov r4, r0
    bl strlen
    rsb r0, r0, #0
    uxtb r1, r5
.l21_0:
    cmp r0, #1
    beq .l21_1
    ldrb r2, [r4, -r0]
    add r0, r0, #1
    cmp r2, r1
    bne .l21_0
    sub r0, r4, r0
    add r0, r0, #1
    pop {r4, r5, r11, pc}
.l21_1:
    mov r0, #0
    pop {r4, r5, r11, pc}

memmem:
    cmp r3, #0
    beq .l22_0
    mov r12, #0
    cmp r1, r3
    blo .l22_1
    push {r4, lr}
.l22_2:
    mov r12, #0
.l22_3:
    ldrb lr, [r2, r12]
    ldrb r4, [r0, r12]
    cmp r4, lr
    bne .l22_4
    add r12, r12, #1
    cmp r3, r12
    bne .l22_3
    b .l22_5
.l22_4:
    sub r1, r1, #1
    add r0, r0, #1
    mov r12, #0
    cmp r1, r3
    bhs .l22_2
    b .l22_6
.l22_0:
    mov r12, r0
    b .l22_1
.l22_5:
    mov r12, r0
.l22_6:
    pop {r4, lr}
.l22_1:
    mov r0, r12
    bx lr

strstr:
    push {r4, r5, r6, lr}
    mov r5, r1
    mov r4, r0
    bl strlen
    mov r6, r0
    mov r0, r5
    bl strlen
    cmp r0, #0
    beq .l23_0
.l23_1:
    mov r1, #0
    cmp r6, r0
    blo .l23_2
    mov r1, #0
.l23_3:
    ldrb r2, [r5, r1]
    ldrb r3, [r4, r1]
    cmp r3, r2
    bne .l23_4
    add r1, r1, #1
    cmp r0, r1
    bne .l23_3
    b .l23_0
.l23_4:
    add r4, r4, #1
    sub r6, r6, #1
    b .l23_1
.l23_0:
    mov r1, r4
.l23_2:
    mov r0, r1
    pop {r4, r5, r6, pc}

strspn:
    push {r11, lr}
    ldrb lr, [r0]
    cmp lr, #0
    beq .l24_0
    mov r12, r0
    mov r0, #0
.l24_1:
    mov r2, r1
.l24_2:
    ldrb r3, [r2], #1
    cmp r3, #0
    cmpne r3, lr
    bne .l24_2
    cmp r3, lr
    bne .l24_3
    add r0, r0, #1
    ldrb lr, [r12, r0]
    cmp lr, #0
    bne .l24_1
.l24_3:
    pop {r11, pc}
.l24_0:
    mov r0, #0
    pop {r11, pc}

strcspn:
    push {r11, lr}
    ldrb lr, [r0]
    cmp lr, #0
    beq .l25_0
    mov r12, r0
    mov r0, #0
.l25_1:
    mov r2, r1
.l25_2:
    ldrb r3, [r2], #1
    cmp r3, #0
    cmpne r3, lr
    bne .l25_2
    cmp r3, lr
    addne r0, r0, #1
    ldrbne lr, [r12, r0]
    cmpne lr, #0
    bne .l25_1
    pop {r11, pc}
.l25_0:
    mov r0, #0
    pop {r11, pc}

strpbrk:
    push {r11, lr}
    ldrb lr, [r0]
    cmp lr, #0
    beq .l26_0
    mov r12, #0
.l26_1:
    mov r2, r1
.l26_2:
    ldrb r3, [r2], #1
    cmp r3, #0
    cmpne r3, lr
    bne .l26_2
    cmp r3, lr
    beq .l26_3
    add r12, r12, #1
    ldrb lr, [r0, r12]
    cmp lr, #0
    bne .l26_1
.l26_0:
    mov r0, #0
    pop {r11, pc}
.l26_3:
    add r0, r0, r12
    pop {r11, pc}

strtok_r:
    cmp r0, #0
    ldreq r0, [r2]
    push {r4, r5, r11, lr}
    ldrb r3, [r0]
    mov r12, #0
    mov lr, #0
    cmp r3, #0
    beq .l27_0
.l27_1:
    mov r4, r1
.l27_2:
    ldrb r5, [r4], #1
    cmp r5, #0
    cmpne r5, r3
    bne .l27_2
    cmp r5, r3
    bne .l27_3
    add lr, lr, #1
    ldrb r3, [r0, lr]
    cmp r3, #0
    bne .l27_1
.l27_0:
    add r1, r0, lr
    str r1, [r2]
    strb r12, [r0, lr]
    mov r0, #0
    pop {r4, r5, r11, pc}
.l27_3:
    add r0, r0, lr
    mov r12, #0
.l27_4:
    mov r4, r1
.l27_5:
    ldrb r5, [r4], #1
    cmp r5, #0
    cmpne r5, r3
    bne .l27_5
    cmp r5, r3
    addne r12, r12, #1
    ldrbne r3, [r0, r12]
    cmpne r3, #0
    bne .l27_4
    mov r1, r0
    ldrb r3, [r1, r12]!
    cmp r3, #0
    mov r3, r1
    addne r3, r3, #1
    cmp r12, #0
    str r3, [r2]
    mov r2, #0
    moveq r0, #0
    strb r2, [r1]
    pop {r4, r5, r11, pc}

strtok:
    movw r2, :lower16:__lasm_token
    movt r2, :upper16:__lasm_token
    b strtok_r

strsep:
    push {r4, r5, r11, lr}
    mov lr, r0
    ldr r0, [r0]
    cmp r0, #0
    beq .l29_0
    ldrb r3, [r0]
    mov r12, #0
    mov r2, r0
    mov r4, #0
    cmp r3, #0
    beq .l29_1
    mov r2, #0
.l29_2:
    mov r4, r1
.l29_3:
    ldrb r5, [r4], #1
    cmp r5, #0
    cmpne r5, r3
    bne .l29_3
    cmp r5, r3
    beq .l29_4
    add r2, r2, #1
    ldrb r3, [r0, r2]
    cmp r3, #0
    bne .l29_2
    add r2, r0, r2
    mov r4, #0
    b .l29_1
.l29_4:
    add r2, r0, r2
    add r4, r2, #1
.l29_1:
    str r4, [lr]
    strb r12, [r2]
.l29_0:
    pop {r4, r5, r11, pc}

strndup:
    push {r4, r5, r6, lr}
    mov r4, r0
    mov r5, #0
    cmp r1, #0
    beq .l30_0
.l30_1:
    ldrb r0, [r4, r5]
    cmp r0, #0
    beq .l30_0
    add r5, r5, #1
    cmp r1, r5
    bne .l30_1
    mov r5, r1
.l30_0:
    add r0, r5, #1
    bl malloc
    mov r6, r0
    cmp r0, #0
    beq .l30_2
    mov r0, r6
    mov r1, r4
    mov r2, r5
    bl memcpy
    mov r0, #0
    strb r0, [r6, r5]
.l30_2:
    mov r0, r6
    pop {r4, r5, r6, pc}

strdup:
    mvn r1, #0
    b strndup

__stpcpy_chk:
    push {r4, r5, r6, lr}
    mov r4, r0
    mov r0, r1
    mov r6, r2
    mov r5, r1
    bl strlen
    add r0, r0, #1
    cmp r0, r6
    bhi .l32_0
    ldrb r0, [r5]
    strb r0, [r4]
    cmp r0, #0
    beq .l32_1
    add r0, r5, #1
.l32_2:
    ldrb r1, [r0], #1
    strb r1, [r4, #1]!
    cmp r1, #0
    bne .l32_2
.l32_1:
    mov r0, r4
    pop {r4, r5, r6, pc}
.l32_0:
    bl __chk_fail

__strcpy_chk:
    push {r4, r5, r6, lr}
    mov r4, r0
    mov r0, r1
    mov r6, r2
    mov r5, r1
    bl strlen
    add r0, r0, #1
    cmp r0, r6
    bhi .l33_0
    ldrb r0, [r5]
    strb r0, [r4]
    cmp r0, #0
    beq .l33_1
    add r0, r4, #1
    add r1, r5, #1
.l33_2:
    ldrb r2, [r1], #1
    strb r2, [r0], #1
    cmp r2, #0
    bne .l33_2
.l33_1:
    mov r0, r4
    pop {r4, r5, r6, pc}
.l33_0:
    bl __chk_fail

__strncpy_chk:
    push {r4, lr}
    cmp r2, r3
    bhi .l34_0
    mov r4, r0
    bl stpncpy
    mov r0, r4
    pop {r4, pc}
.l34_0:
    bl __chk_fail

__strcat_chk:
    push {r4, r5, r6, r7, r11, lr}
    mov r6, r2
    mov r5, r1
    mov r4, r0
    bl strlen
    mov r7, r0
    mov r0, r5
    bl strlen
    add r0, r7, r0
    add r0, r0, #1
    cmp r0, r6
    bhi .l35_0
    mov r0, r4
    bl strlen
    ldrb r1, [r5]
    strb r1, [r4, r0]
    cmp r1, #0
    beq .l35_1
    add r0, r0, r4
    add r1, r5, #1
    add r0, r0, #1
.l35_2:
    ldrb r2, [r1], #1
    strb r2, [r0], #1
    cmp r2, #0
    bne .l35_2
.l35_1:
    mov r0, r4
    pop {r4, r5, r6, r7, r11, pc}
.l35_0:
    bl __chk_fail

__strncat_chk:
    push {r4, r5, r6, r7, r11, lr}
    mov r7, r3
    mov r4, r2
    mov r5, r1
    mov r6, r0
    bl strlen
    mov r1, #0
    cmp r4, #0
    beq .l36_0
.l36_1:
    ldrb r2, [r5, r1]
    cmp r2, #0
    beq .l36_0
    add r1, r1, #1
    cmp r4, r1
    bne .l36_1
    mov r1, r4
.l36_0:
    add r0, r0, r1
    add r0, r0, #1
    cmp r0, r7
    blhi __chk_fail
    mov r0, r6
    mov r1, r5
    mov r2, r4
    pop {r4, r5, r6, r7, r11, lr}
    b strncat

isdigit:
    sub r1, r0, #48
    mov r0, #0
    cmp r1, #10
    movwlo r0, #1
    bx lr

islower:
    sub r1, r0, #97
    mov r0, #0
    cmp r1, #26
    movwlo r0, #1
    bx lr

isupper:
    sub r1, r0, #65
    mov r0, #0
    cmp r1, #26
    movwlo r0, #1
    bx lr

isalpha:
    orr r0, r0, #32
    sub r1, r0, #97
    mov r0, #0
    cmp r1, #26
    movwlo r0, #1
    bx lr

isalnum:
    sub r1, r0, #48
    orr r0, r0, #32
    cmp r1, #10
    mov r1, #0
    sub r0, r0, #97
    movwlo r1, #1
    mov r2, #0
    cmp r0, #26
    movwlo r2, #1
    orr r0, r2, r1
    bx lr

isxdigit:
    sub r1, r0, #48
    orr r0, r0, #32
    cmp r1, #10
    mov r1, #0
    sub r0, r0, #97
    movwlo r1, #1
    mov r2, #0
    cmp r0, #6
    movwlo r2, #1
    orr r0, r1, r2
    bx lr

isspace:
    sub r1, r0, #9
    sub r0, r0, #32
    clz r0, r0
    mov r2, #0
    cmp r1, #5
    lsr r0, r0, #5
    movwlo r2, #1
    orr r0, r0, r2
    bx lr

isblank:
    sub r1, r0, #32
    sub r0, r0, #9
    clz r0, r0
    clz r1, r1
    lsr r0, r0, #5
    lsr r1, r1, #5
    orr r0, r1, r0
    bx lr

iscntrl:
    cmp r0, #32
    sub r0, r0, #127
    clz r0, r0
    mov r1, #0
    movwlo r1, #1
    lsr r0, r0, #5
    orr r0, r1, r0
    bx lr

isprint:
    sub r1, r0, #32
    mov r0, #0
    cmp r1, #95
    movwlo r0, #1
    bx lr

isgraph:
    sub r1, r0, #33
    mov r0, #0
    cmp r1, #94
    movwlo r0, #1
    bx lr

ispunct:
    sub r2, r0, #127
    mov r1, #0
    cmn r2, #94
    blo .l48_0
    sub r1, r0, #58
    orr r0, r0, #32
    cmn r1, #10
    mov r1, #0
    sub r0, r0, #123
    movwlo r1, #1
    mov r2, #0
    cmn r0, #26
    movwlo r2, #1
    and r1, r2, r1
.l48_0:
    mov r0, r1
    bx lr

tolower:
    sub r1, r0, #91
    cmn r1, #26
    addhs r0, r0, #32
    bx lr

toupper:
    sub r1, r0, #123
    cmn r1, #26
    subhs r0, r0, #32
    bx lr

__chk_fail:
    bl abort

__memcpy_chk:
    cmp r2, r3
    blhi __chk_fail
    b memcpy

__memmove_chk:
    cmp r2, r3
    blhi __chk_fail
    b memmove

__memset_chk:
    cmp r2, r3
    blhi __chk_fail
    b memset

__lasm_token:
    .long 0
    .balign 4

_exit:
    mov r3, r0
    mov r7, #1
    mov r1, #0
    mov r2, #0
.l56_0:
    mov r0, r3
    svc #0
    b .l56_0

_Exit:
    mov r3, r0
    mov r7, #1
    mov r1, #0
    mov r2, #0
.l57_0:
    mov r0, r3
    svc #0
    b .l57_0

atexit:
    movw r2, :lower16:__lasm_hook_count
    mvn r1, #0
    movt r2, :upper16:__lasm_hook_count
    ldr r3, [r2]
    cmp r3, #32
    beq .l58_0
    movw r1, :lower16:__lasm_hooks
    movt r1, :upper16:__lasm_hooks
    str r0, [r1, r3, lsl #2]
    mov r1, #0
    add r0, r3, #1
    str r0, [r2]
.l58_0:
    mov r0, r1
    bx lr

exit:
    movw r5, :lower16:__lasm_hook_count
    mov r4, r0
    movt r5, :upper16:__lasm_hook_count
    ldr r0, [r5]
    cmp r0, #0
    beq .l59_0
    movw r6, :lower16:__lasm_hooks
    movt r6, :upper16:__lasm_hooks
.l59_1:
    sub r0, r0, #1
    str r0, [r5]
    ldr r1, [r6, r0, lsl #2]
    blx r1
    ldr r0, [r5]
    cmp r0, #0
    bne .l59_1
.l59_0:
    mov r7, #1
    mov r1, #0
    mov r2, #0
.l59_2:
    mov r0, r4
    svc #0
    b .l59_2

abort:
    mov r7, #1
    mov r1, #0
    mov r2, #0
.l60_0:
    mov r0, #134
    svc #0
    b .l60_0

__assert_fail:
    sub sp, sp, #8
    str r0, [sp]
    movw r0, :lower16:.l61_0
    movt r0, :upper16:.l61_0
    bl printf
    mov r7, #1
    mov r1, #0
    mov r2, #0
.l61_1:
    mov r0, #134
    svc #0
    b .l61_1
    .section .rodata
.l61_0:
    .asciz "%s:%u: %s: Assertion `%s' failed.\n"
    .balign 4

__errno_location:
    movw r0, :lower16:__lasm_errno
    movt r0, :upper16:__lasm_errno
    bx lr

__errno:
    movw r0, :lower16:__lasm_errno
    movt r0, :upper16:__lasm_errno
    bx lr

__lasm_release:
    push {r4, lr}
    movw r3, :lower16:__lasm_free
    mov r1, #0
    movt r3, :upper16:__lasm_free
.l64_0:
    mov r2, r1
    ldr r1, [r3]
    cmp r1, #0
    beq .l64_1
    add r3, r1, #4
    cmp r1, r0
    blo .l64_0
.l64_1:
    cmp r1, #0
    str r1, [r0, #4]
    beq .l64_2
    ldr r12, [r0]
    add r3, r0, r12
    add r3, r3, #16
    cmp r3, r1
    bne .l64_3
    ldr r4, [r1]
    ldr r1, [r1, #4]
    add r3, r12, r4
    add r4, r3, #16
    str r4, [r0]
    str r1, [r0, #4]
    b .l64_3
.l64_2:
    mov r1, #0
.l64_3:
    cmp r2, #0
    beq .l64_4
    ldr r3, [r2]
    add r4, r2, r3
    add r4, r4, #16
    cmp r4, r0
    strne r0, [r2, #4]
    popne {r4, pc}
.l64_5:
    ldr r0, [r0]
    add r0, r3, r0
    add r0, r0, #16
    strd r0, r1, [r2]
    pop {r4, pc}
.l64_4:
    movw r1, :lower16:__lasm_free
    movt r1, :upper16:__lasm_free
    str r0, [r1]
    pop {r4, pc}

__lasm_grow:
    push {r4, r5, r7, lr}
    movw r4, :lower16:__lasm_break
    mov r12, r0
    movt r4, :upper16:__lasm_break
    ldr r0, [r4]
    cmp r0, #0
    bne .l65_0
    mov r0, #0
    mov r7, #45
    mov r1, #0
    mov r2, #0
    svc #0
    add r0, r0, #15
    bic r0, r0, #15
    str r0, [r4]
.l65_0:
    add r1, r12, #15
    mov lr, #0
    add r5, r1, #65536
    mov r7, #45
    mov r1, #0
    mov r2, #0
    bfc r5, #0, #16
    add r3, r0, r5
    mov r0, r3
    svc #0
    cmp r3, r0
    beq .l65_1
    ldr r0, [r4]
    add r5, r12, #16
    add r3, r0, r5
    mov r0, r3
    svc #0
    cmp r3, r0
    bne .l65_2
.l65_1:
    ldr r0, [r4]
    sub r1, r5, #16
    str r3, [r4]
    str r1, [r0]
    bl __lasm_release
    mov lr, #1
.l65_2:
    mov r0, lr
    pop {r4, r5, r7, pc}

malloc:
    cmn r0, #-2147483633
    blo .l66_0
    movw r0, :lower16:__lasm_errno
    mov r1, #12
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mov r0, #0
    bx lr
.l66_0:
    push {r4, r5, r6, lr}
    add r1, r0, #15
    movw r6, :lower16:__lasm_free
    bic r4, r1, #-2147483633
    cmp r0, #0
    movweq r4, #16
    movt r6, :upper16:__lasm_free
.l66_1:
    ldr r5, [r6]
    cmp r5, #0
    beq .l66_2
    ldr r0, [r5]
    cmp r0, r4
    bhs .l66_3
.l66_4:
    mov r1, r5
    ldr r5, [r5, #4]
    cmp r5, #0
    beq .l66_2
    ldr r0, [r5]
    cmp r0, r4
    blo .l66_4
    b .l66_5
.l66_2:
    mov r0, r4
    bl __lasm_grow
    cmp r0, #0
    bne .l66_1
    movw r0, :lower16:__lasm_errno
    mov r1, #12
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mov r0, #0
    pop {r4, r5, r6, pc}
.l66_5:
    add r6, r1, #4
.l66_3:
    ldr r1, [r5, #4]
    str r1, [r6]
    sub r1, r0, r4
    cmp r1, #32
    blo .l66_6
    mov r0, r5
    sub r1, r1, #16
    str r4, [r0], r4
    str r1, [r0, #16]!
    bl __lasm_release
.l66_6:
    add r0, r5, #16
    pop {r4, r5, r6, pc}

free:
    cmp r0, #0
    bxeq lr
.l67_0:
    sub r0, r0, #16
    b __lasm_release

calloc:
    push {r4, lr}
    umull r4, r0, r0, r1
    cmp r0, #0
    movwne r0, #1
    cmp r0, #0
    mvnne r4, #0
    mov r0, r4
    bl malloc
    cmp r0, #0
    beq .l68_0
    mov r1, #0
    mov r2, r4
    pop {r4, lr}
    b memset
.l68_0:
    mov r0, #0
    pop {r4, pc}

realloc:
    cmp r0, #0
    beq .l69_0
    push {r4, r5, r6, lr}
    sub r5, r0, #16
    mov r4, r0
    cmp r1, #0
    beq .l69_1
    ldr r0, [r5]
    cmp r0, r1
    bhs .l69_2
    mov r0, r1
    bl malloc
    cmp r0, #0
    beq .l69_3
    ldr r2, [r4, #-16]
    mov r1, r4
    mov r6, r0
    bl memcpy
    mov r0, r5
    bl __lasm_release
    mov r4, r6
    b .l69_4
.l69_0:
    mov r0, r1
    b malloc
.l69_1:
    mov r0, r5
    bl __lasm_release
.l69_3:
    mov r4, #0
    b .l69_4
.l69_2:
    add r1, r1, #15
    bic r1, r1, #15
    sub r0, r0, r1
    cmp r0, #32
    blo .l69_4
    sub r2, r0, #16
    mov r0, r4
    str r2, [r0, r1]!
    str r1, [r4, #-16]
    bl __lasm_release
.l69_4:
    mov r0, r4
    pop {r4, r5, r6, pc}

aligned_alloc:
    push {r4, r5, r11, lr}
    mov r4, r1
    cmp r0, #16
    bhi .l70_0
    mov r0, r4
    pop {r4, r5, r11, lr}
    b malloc
.l70_0:
    mov r5, r0
    add r0, r0, r4
    add r0, r0, #32
    bl malloc
    cmp r0, #0
    beq .l70_1
    udiv r1, r0, r5
    mls r1, r1, r5, r0
    cmp r1, #0
    beq .l70_2
    add r2, r5, r0
    mov r1, r0
    ldr r3, [r1, #-16]!
    add r2, r2, #31
    rsb r5, r5, #0
    and r5, r2, r5
    add r2, r0, r3
    sub r0, r5, r0
    sub r2, r2, r5
    sub r0, r0, #16
    str r2, [r5, #-16]
    str r0, [r1]
    mov r0, r1
    bl __lasm_release
    b .l70_3
.l70_1:
    mov r5, #0
    b .l70_4
.l70_2:
    mov r5, r0
.l70_3:
    add r1, r4, #15
    ldr r0, [r5, #-16]
    bic r1, r1, #15
    sub r0, r0, r1
    cmp r0, #32
    blo .l70_4
    sub r2, r0, #16
    mov r0, r5
    str r2, [r0, r1]!
    str r1, [r5, #-16]
    bl __lasm_release
.l70_4:
    mov r0, r5
    pop {r4, r5, r11, pc}

memalign:
    b aligned_alloc

posix_memalign:
    push {r4, lr}
    mov r4, r0
    mov r0, r1
    mov r1, r2
    bl aligned_alloc
    cmp r0, #0
    moveq r0, #12
    strne r0, [r4]
    movne r0, #0
    pop {r4, pc}

abs:
    cmp r0, #0
    rsbmi r0, r0, #0
    bx lr

labs:
    cmp r0, #0
    rsbmi r0, r0, #0
    bx lr

llabs:
    eor r0, r0, r1, asr #31
    eor r2, r1, r1, asr #31
    subs r0, r0, r1, asr #31
    sbc r1, r2, r1, asr #31
    bx lr

__lasm_number:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #12
    add r7, r0, #1
    mov r6, r2
    mov r5, r0
    str r1, [sp, #8]
.l76_0:
    ldrb r0, [r7, #-1]
    bl isspace
    add r7, r7, #1
    cmp r0, #0
    bne .l76_0
    ldrb r0, [r7, #-2]
    str r0, [sp, #4]
    sub r0, r0, #43
    bic r0, r0, #2
    clz r0, r0
    lsr r4, r0, #5
    add r3, r7, r4
    mvn r0, #16
    tst r6, r0
    ldrbeq r0, [r3, #-2]
    cmpeq r0, #48
    beq .l76_1
.l76_2:
    mvn r0, #2
    tst r6, r0
    bne .l76_3
    ldr r0, [sp, #56]
    ands r0, r0, #2
    beq .l76_3
    ldrb r0, [r3, #-2]
    cmp r0, #48
    bne .l76_3
    ldrb r0, [r3, #-1]
    and r0, r0, #223
    cmp r0, #66
    bne .l76_3
    ldrb r0, [r7, r4]!
    mov r1, #2
    and r0, r0, #254
    cmp r0, #48
    mov r0, r7
    beq .l76_4
.l76_3:
    sub r0, r3, #2
    cmp r6, #0
    beq .l76_5
    mov r1, r6
    b .l76_4
.l76_5:
    ldrb r2, [r3, #-2]
    mov r1, #10
    cmp r2, #48
    movweq r1, #8
.l76_4:
    mov r6, #0
    mov r12, #0
    mov lr, #0
.l76_6:
    ldrb r4, [r0]
    sub r2, r4, #48
    cmp r2, #10
    blo .l76_7
    orr r4, r4, #32
    sub r2, r4, #97
    cmp r2, #26
    mov r2, #99
    sublo r2, r4, #87
.l76_7:
    cmp r2, r1
    bhs .l76_8
    asrs r8, r1, #31
    umull r4, r5, lr, r1
    mov r7, r12
    mov r3, lr
    umull r9, r10, r8, r12
    movwne r8, #1
    cmp lr, #0
    movwne r3, #1
    umull r11, r12, r12, r1
    cmp r5, #0
    movwne r5, #1
    and r3, r3, r8
    cmp r10, #0
    add r4, r4, r9
    orr r3, r3, r5
    movwne r10, #1
    adds r5, r12, r4
    mov r12, r7
    mov r7, #0
    adc r4, r7, #0
    orr r3, r3, r10
    adds r2, r11, r2
    orr r3, r3, r4
    adcs r5, r5, #0
    adc r4, r7, #0
    cmp r3, #0
    moveq lr, r5
    add r5, r0, #1
    moveq r12, r2
    orr r2, r3, r4
    orr r6, r6, r2
    mov r0, r5
    b .l76_6
.l76_8:
    ldr r0, [sp, #8]
    ldr r3, [sp, #4]
    cmp r0, #0
    ldr r1, [sp, #56]
    strne r5, [r0]
    sub r0, r3, #45
    clz r0, r0
    lsr r0, r0, #5
    and r4, r1, r0
    ldr r0, [sp, #48]
    adds r2, r4, r0
    ldr r0, [sp, #52]
    adc r5, r0, #0
    cmp r6, #0
    bne .l76_9
    subs r0, r2, r12
    sbcs r0, r5, lr
    blo .l76_9
    rsbs r0, r12, #0
    rsc r1, lr, #0
    cmp r3, #45
    movne r0, r12
    movne r1, lr
    b .l76_10
.l76_9:
    movw r0, :lower16:__lasm_errno
    mov r1, #34
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    rsbs r0, r2, #0
    rsc r1, r5, #0
    cmp r4, #0
    moveq r1, r5
    moveq r0, r2
.l76_10:
    add sp, sp, #12
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l76_1:
    ldrb r0, [r3, #-1]
    and r0, r0, #223
    cmp r0, #88
    bne .l76_2
    mov r0, r7
    mov r1, #16
    ldrb r2, [r0, r4]!
    sub lr, r2, #48
    cmp lr, #10
    blo .l76_4
    orr r2, r2, #32
    sub r2, r2, #97
    cmp r2, #6
    bhs .l76_2
    b .l76_4

strtoll:
    push {r11, lr}
    sub sp, sp, #16
    mov r12, #1
    mvn r3, #0
    mvn lr, #-2147483648
    stm sp, {r3, lr}
    str r12, [sp, #8]
    bl __lasm_number
    add sp, sp, #16
    pop {r11, pc}

__isoc23_strtoll:
    push {r11, lr}
    sub sp, sp, #16
    mov r12, #3
    mvn r3, #0
    mvn lr, #-2147483648
    stm sp, {r3, lr}
    str r12, [sp, #8]
    bl __lasm_number
    add sp, sp, #16
    pop {r11, pc}

strtoull:
    push {r11, lr}
    sub sp, sp, #16
    mvn r3, #0
    mov r12, #0
    str r3, [sp]
    stmib sp, {r3, r12}
    bl __lasm_number
    add sp, sp, #16
    pop {r11, pc}

__isoc23_strtoull:
    push {r11, lr}
    sub sp, sp, #16
    mvn r3, #0
    mov r12, #2
    str r3, [sp]
    stmib sp, {r3, r12}
    bl __lasm_number
    add sp, sp, #16
    pop {r11, pc}

strtol:
    push {r11, lr}
    sub sp, sp, #16
    mov r12, #1
    mvn r3, #-2147483648
    mov lr, #0
    stm sp, {r3, lr}
    str r12, [sp, #8]
    bl __lasm_number
    add sp, sp, #16
    pop {r11, pc}

__isoc23_strtol:
    push {r11, lr}
    sub sp, sp, #16
    mov r12, #3
    mvn r3, #-2147483648
    mov lr, #0
    stm sp, {r3, lr}
    str r12, [sp, #8]
    bl __lasm_number
    add sp, sp, #16
    pop {r11, pc}

strtoul:
    push {r11, lr}
    sub sp, sp, #16
    mov r12, #0
    mvn r3, #0
    stm sp, {r3, r12}
    str r12, [sp, #8]
    bl __lasm_number
    add sp, sp, #16
    pop {r11, pc}

__isoc23_strtoul:
    push {r11, lr}
    sub sp, sp, #16
    mov r12, #2
    mvn r3, #0
    mov lr, #0
    stm sp, {r3, lr}
    str r12, [sp, #8]
    bl __lasm_number
    add sp, sp, #16
    pop {r11, pc}

atoi:
    push {r11, lr}
    sub sp, sp, #16
    mov r1, #1
    mov r2, #0
    mvn r3, #-2147483648
    str r2, [sp, #4]
    str r1, [sp, #8]
    mov r1, #0
    mov r2, #10
    str r3, [sp]
    bl __lasm_number
    add sp, sp, #16
    pop {r11, pc}

atol:
    push {r11, lr}
    sub sp, sp, #16
    mov r1, #1
    mov r2, #0
    mvn r3, #-2147483648
    str r2, [sp, #4]
    str r1, [sp, #8]
    mov r1, #0
    mov r2, #10
    str r3, [sp]
    bl __lasm_number
    add sp, sp, #16
    pop {r11, pc}

atoll:
    push {r11, lr}
    sub sp, sp, #16
    mov r1, #1
    mvn r2, #-2147483648
    mvn r3, #0
    str r2, [sp, #4]
    str r1, [sp, #8]
    mov r1, #0
    mov r2, #10
    str r3, [sp]
    bl __lasm_number
    add sp, sp, #16
    pop {r11, pc}

qsort:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #60
    mul r6, r2, r1
    mov r8, r0
    str r3, [sp, #44]
    mov r5, r2
    mov r7, r1
    mov r0, r6
    bl malloc
    mov r4, r0
    cmp r7, #2
    blo .l88_0
    cmp r5, #0
    cmpne r4, #0
    bne .l88_1
.l88_0:
    cmp r4, #0
    bne .l88_2
    add sp, sp, #60
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l88_1:
    mov r2, #1
    lsl r0, r5, #1
    str r6, [sp, #4]
    str r0, [sp, #16]
    str r8, [sp, #8]
    str r4, [sp, #12]
    str r4, [sp, #56]
    str r7, [sp, #20]
.l88_3:
    ldr r1, [sp, #56]
    mov r10, #0
    str r8, [sp, #56]
    ldr r0, [sp, #16]
    mul r0, r0, r2
    str r0, [sp, #24]
    lsl r0, r2, #1
    str r0, [sp, #32]
    mov r0, r1
    str r1, [sp, #52]
    str r1, [sp, #40]
    str r2, [sp, #28]
.l88_4:
    ldr r0, [sp, #32]
    mov r4, r7
    add r0, r10, r0
    str r0, [sp, #36]
    cmp r0, r7
    movlo r4, r0
    add r0, r10, r2
    cmp r0, r7
    movhs r0, r7
    cmp r10, r4
    str r0, [sp, #48]
    bhs .l88_5
    ldr r11, [sp, #40]
    mov r7, r10
    ldr r8, [sp, #48]
.l88_6:
    mov r9, r7
    cmp r8, r4
    bne .l88_7
    ldr r0, [sp, #52]
    add r7, r9, #1
    mla r0, r10, r5, r0
    mov r8, r4
    b .l88_8
.l88_7:
    ldr r0, [sp, #48]
    mov r6, r8
    cmp r9, r0
    bhs .l88_9
    ldr r1, [sp, #56]
    mla r0, r9, r5, r1
    ldr r2, [sp, #44]
    mla r1, r6, r5, r1
    blx r2
    cmp r0, #1
    blt .l88_10
    add r8, r6, #1
    mov r0, r11
    b .l88_11
.l88_9:
    ldr r0, [sp, #52]
    add r8, r6, #1
    mla r0, r10, r5, r0
.l88_11:
    mov r7, r9
    mov r9, r6
.l88_8:
    ldr r1, [sp, #56]
    mov r2, r5
    mla r1, r9, r5, r1
    bl memcpy
    add r10, r10, #1
    add r11, r11, r5
    cmp r10, r4
    blo .l88_6
    b .l88_5
.l88_10:
    add r7, r9, #1
    mov r8, r6
    mov r0, r11
    b .l88_8
.l88_5:
    ldr r0, [sp, #24]
    ldr r1, [sp, #40]
    add r1, r1, r0
    str r1, [sp, #40]
    ldr r7, [sp, #20]
    ldr r10, [sp, #36]
    ldr r2, [sp, #28]
    cmp r10, r7
    blo .l88_4
    ldr r1, [sp, #52]
    ldr r2, [sp, #32]
    cmp r2, r7
    mov r8, r1
    blo .l88_3
    ldr r0, [sp, #8]
    ldr r4, [sp, #12]
    cmp r1, r0
    beq .l88_2
    ldr r2, [sp, #4]
    bl memcpy
.l88_2:
    sub r0, r4, #16
    add sp, sp, #60
    pop {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    b __lasm_release

bsearch:
    push {r4, r5, r6, r7, r8, r9, r11, lr}
    cmp r2, #0
    beq .l89_0
    ldr r9, [sp, #32]
    mov r4, r3
    mov r5, r2
    mov r6, r1
    mov r8, r0
.l89_1:
    lsr r0, r5, #1
    mla r7, r0, r4, r6
    mov r0, r8
    mov r1, r7
    blx r9
    cmp r0, #0
    beq .l89_2
    subgt r5, r5, #1
    cmp r0, #0
    addgt r6, r7, r4
    lsr r5, r5, #1
    cmp r5, #0
    bne .l89_1
.l89_0:
    mov r7, #0
.l89_2:
    mov r0, r7
    pop {r4, r5, r6, r7, r8, r9, r11, pc}

srand:
    push {r4, r5, r6, lr}
    movw r5, :lower16:__lasm_random
    mov r2, r0
    cmp r0, #1
    mov r4, #0
    movls r2, #1
    movt r5, :upper16:__lasm_random
    movw r6, #16807
.l90_0:
    smull r0, r1, r2, r6
    str r2, [r5, -r4, lsl #2]
    mvn r2, #-2147483648
    mov r3, #0
    bl __aeabi_ldivmod
    cmp r2, #0
    sub r4, r4, #1
    submi r2, r2, #-2147483647
    cmn r4, #31
    bne .l90_0
    movw r0, :lower16:__lasm_random_at
    movw r4, #310
    movt r0, :upper16:__lasm_random_at
    mov r1, #3
    str r1, [r0]
.l90_1:
    bl rand
    subs r4, r4, #1
    bne .l90_1
    pop {r4, r5, r6, pc}

rand:
    push {r4, lr}
    movw r4, :lower16:__lasm_random
    movt r4, :upper16:__lasm_random
    ldrd r0, r1, [r4]
    orrs r0, r0, r1
    moveq r0, #1
    bleq srand
    movw r0, :lower16:__lasm_random_at
    mvn r2, #2
    movt r0, :upper16:__lasm_random_at
    ldr r1, [r0]
    cmp r1, #3
    movwlo r2, #28
    ldr r3, [r4, r1, lsl #2]
    add r2, r2, r1
    ldr r2, [r4, r2, lsl #2]
    add r2, r3, r2
    subs r3, r1, #30
    addne r3, r1, #1
    str r3, [r0]
    lsr r0, r2, #1
    str r2, [r4, r1, lsl #2]
    pop {r4, pc}

random:
    b rand

srandom:
    b srand

__lasm_hook_count:
    .long 0
    .balign 4

__lasm_hooks:
    .zero 128
    .balign 4

__lasm_errno:
    .long 0
    .balign 4

__lasm_free:
    .long 0
    .balign 4

__lasm_break:
    .long 0
    .balign 4

__lasm_random:
    .zero 124
    .balign 4

__lasm_random_at:
    .long 0
    .balign 4

__lasm_variable:
    movw r2, :lower16:environ
    mov r12, r0
    movt r2, :upper16:environ
    ldr r0, [r2]
    cmp r0, #0
    movweq r0, :lower16:__lasm_no_variables
    movteq r0, :upper16:__lasm_no_variables
    streq r0, [r2]
    push {r4, lr}
    ldr lr, [r0]
.l101_0:
    cmp lr, #0
    beq .l101_1
    mov r2, #0
    cmp r1, #0
    beq .l101_2
.l101_3:
    ldrb r3, [r12, r2]
    ldrb r4, [lr, r2]
    cmp r4, r3
    bne .l101_2
    add r2, r2, #1
    cmp r1, r2
    bne .l101_3
    b .l101_4
.l101_2:
    cmp r2, r1
    bne .l101_5
.l101_4:
    ldrb r2, [lr, r1]
    cmp r2, #61
    beq .l101_1
.l101_5:
    ldr lr, [r0, #4]!
    b .l101_0
.l101_1:
    pop {r4, pc}

getenv:
    push {r4, r5, r11, lr}
    mov r4, r0
    bl strlen
    mov r5, r0
    mov r0, r4
    mov r1, r5
    bl __lasm_variable
    ldr r0, [r0]
    add r1, r0, r5
    cmp r0, #0
    addne r0, r1, #1
    cmp r5, #0
    moveq r0, r5
    pop {r4, r5, r11, pc}

secure_getenv:
    push {r4, r5, r11, lr}
    mov r4, r0
    bl strlen
    mov r5, r0
    mov r0, r4
    mov r1, r5
    bl __lasm_variable
    ldr r0, [r0]
    add r1, r0, r5
    cmp r0, #0
    addne r0, r1, #1
    cmp r5, #0
    moveq r0, r5
    pop {r4, r5, r11, pc}

putenv:
    push {r4, r5, r6, r7, r11, lr}
    mov r4, r0
    mov r1, #0
    cmp r0, #0
    bne .l104_0
    b .l104_1
.l104_2:
    add r1, r1, #1
.l104_0:
    ldrb r0, [r4, r1]
    cmp r0, #0
    cmpne r0, #61
    bne .l104_2
.l104_1:
    mov r0, r4
    bl __lasm_variable
    ldr r1, [r0]
    cmp r1, #0
    beq .l104_3
    str r4, [r0]
    mov r0, #0
    pop {r4, r5, r6, r7, r11, pc}
.l104_3:
    movw r7, :lower16:environ
    movt r7, :upper16:environ
    ldr r1, [r7]
    sub r5, r0, r1
    add r0, r5, #8
    bl malloc
    cmp r0, #0
    beq .l104_4
    ldr r1, [r7]
    mov r2, r5
    mov r6, r0
    bl memcpy
    mov r1, r6
    mov r0, #0
    str r4, [r1, r5]!
    str r0, [r1, #4]
    str r6, [r7]
    pop {r4, r5, r6, r7, r11, pc}
.l104_4:
    movw r0, :lower16:__lasm_errno
    mov r1, #12
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mvn r0, #0
    pop {r4, r5, r6, r7, r11, pc}

setenv:
    push {r4, r5, r6, r7, r8, r9, r11, lr}
    mov r4, r1
    cmp r0, #0
    beq .l105_0
    mov r6, r2
    mov r5, r0
    mov r7, #0
    b .l105_1
.l105_2:
    sub r7, r7, #1
.l105_1:
    ldrb r0, [r5, -r7]
    cmp r0, #0
    cmpne r0, #61
    bne .l105_2
    mov r0, r4
    bl strlen
    cmp r7, #0
    beq .l105_3
    mov r9, r0
    ldrb r0, [r5, -r7]
    cmp r0, #0
    bne .l105_3
    rsb r8, r7, #0
    cmp r6, #0
    beq .l105_4
.l105_5:
    sub r0, r9, r7
    add r0, r0, #2
    bl malloc
    cmp r0, #0
    beq .l105_6
    mov r1, r5
    mov r2, r8
    mov r6, r0
    add r9, r9, #1
    bl memcpy
    mov r0, #61
    mov r1, r6
    strb r0, [r1, -r7]!
    mov r2, r9
    add r0, r1, #1
    mov r1, r4
    bl memcpy
    mov r0, r6
    pop {r4, r5, r6, r7, r8, r9, r11, lr}
    b putenv
.l105_0:
    mov r0, r4
    bl strlen
.l105_3:
    movw r0, :lower16:__lasm_errno
    mov r1, #22
.l105_7:
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mvn r0, #0
.l105_8:
    pop {r4, r5, r6, r7, r8, r9, r11, pc}
.l105_4:
    mov r0, r5
    mov r1, r8
    bl __lasm_variable
    ldr r1, [r0]
    mov r0, #0
    cmp r1, #0
    bne .l105_8
    b .l105_5
.l105_6:
    movw r0, :lower16:__lasm_errno
    mov r1, #12
    b .l105_7

unsetenv:
    cmp r0, #0
    beq .l106_0
    mov r1, #0
    b .l106_1
.l106_2:
    sub r1, r1, #1
.l106_1:
    ldrb r2, [r0, -r1]
    cmp r2, #0
    cmpne r2, #61
    bne .l106_2
    cmp r1, #0
    beq .l106_0
    ldrb r2, [r0, -r1]
    cmp r2, #0
    beq .l106_3
.l106_0:
    movw r0, :lower16:__lasm_errno
    mov r1, #22
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mvn r0, #0
    bx lr
.l106_3:
    push {r11, lr}
    rsb r1, r1, #0
    bl __lasm_variable
    ldr r2, [r0]
    mov r1, r0
    mov r0, #0
    cmp r2, #0
    popeq {r11, pc}
.l106_4:
    add r1, r1, #4
.l106_5:
    ldr r2, [r1]
    str r2, [r1, #-4]
    add r1, r1, #4
    cmp r2, #0
    bne .l106_5
    pop {r11, pc}

clearenv:
    movw r0, :lower16:environ
    movw r1, :lower16:__lasm_no_variables
    movt r0, :upper16:environ
    movt r1, :upper16:__lasm_no_variables
    str r1, [r0]
    mov r0, #0
    bx lr

__lasm_no_variables:
    .zero 4
    .balign 4

environ:
    .long __lasm_no_variables
    .balign 4

fwrite:
    push {r4, r5, r6, r7, r11, lr}
    mul r6, r2, r1
    mov lr, r1
    mov r12, #0
    mov r5, #0
    cmp r6, #0
    beq .l110_0
    mov r4, r0
    mov r7, #4
.l110_1:
    mov r0, r3
    add r1, r4, r5
    sub r2, r6, r5
    svc #0
    cmp r0, #0
    ble .l110_2
    add r5, r0, r5
    cmp r5, r6
    blo .l110_1
    b .l110_0
.l110_2:
    cmp r3, #63
    bhi .l110_0
    mov r0, #1
    subs r6, r3, #32
    lsl r4, r0, r3
    rsb r3, r3, #32
    movw r1, :lower16:__lasm_unwritten
    movwpl r4, #0
    lsr r3, r0, r3
    cmp r6, #0
    movt r1, :upper16:__lasm_unwritten
    lslpl r3, r0, r6
    ldm r1, {r2, r7}
    orr r3, r7, r3
    orr r2, r2, r4
    strd r2, r3, [r1]
.l110_0:
    cmp lr, #0
    udivne r12, r5, lr
    mov r0, r12
    pop {r4, r5, r6, r7, r11, pc}

fputc:
    push {r4, r5, r7, lr}
    sub sp, sp, #4
    mov r3, r1
    strb r0, [sp, #3]
    mov r0, r3
    cmp r3, #63
    add r1, sp, #3
    mov r7, #4
    mov r2, #1
    svc #0
    bhi .l111_0
    cmp r0, #0
    bgt .l111_0
    mov lr, #1
    subs r1, r3, #32
    lsl r2, lr, r3
    rsb r3, r3, #32
    movw r12, :lower16:__lasm_unwritten
    movwpl r2, #0
    lsr r3, lr, r3
    cmp r1, #0
    movt r12, :upper16:__lasm_unwritten
    lslpl r3, lr, r1
    ldrd r4, r5, [r12]
    orr r3, r5, r3
    orr r2, r4, r2
    strd r2, r3, [r12]
.l111_0:
    ldrb r1, [sp, #3]
    cmp r0, #1
    mvnlt r1, #0
    mov r0, r1
    add sp, sp, #4
    pop {r4, r5, r7, pc}

putc:
    b fputc

putchar:
    push {r7, lr}
    sub sp, sp, #4
    strb r0, [sp, #3]
    mov r0, #1
    add r1, sp, #3
    mov r7, #4
    mov r2, #1
    svc #0
    cmp r0, #0
    bgt .l113_0
    movw r1, :lower16:__lasm_unwritten
    movt r1, :upper16:__lasm_unwritten
    ldr r2, [r1]
    orr r2, r2, #2
    str r2, [r1]
.l113_0:
    ldrb r1, [sp, #3]
    cmp r0, #1
    mvnlt r1, #0
    mov r0, r1
    add sp, sp, #4
    pop {r7, pc}

fputs:
    push {r4, r5, r6, lr}
    mov r4, r1
    mov r5, r0
    bl strlen
    mov r6, r0
    mov r0, r5
    mov r1, #1
    mov r2, r6
    mov r3, r4
    bl fwrite
    mvn r1, #0
    cmp r0, r6
    movweq r1, #1
    mov r0, r1
    pop {r4, r5, r6, pc}

fflush:
    mov r0, #0
    bx lr

__lasm_put:
    push {r4, r5, r6, lr}
    ldr r3, [r0, #20]
    mov r4, r2
    mov r6, r1
    mov r5, r0
    cmp r3, #0
    beq .l116_0
    mov r0, r5
    mov r1, r6
    mov r2, r4
    pop {r4, r5, r6, lr}
    bx r3
.l116_0:
    ldr r0, [r5, #4]
    ldr r1, [r5, #12]
    cmp r0, #0
    add r1, r1, r4
    str r1, [r5, #12]
    beq .l116_1
    ldr r1, [r5, #8]
    cmp r1, r4
    movlo r4, r1
    mov r1, r6
    mov r2, r4
    bl memcpy
    ldrd r0, r1, [r5, #4]
    sub r1, r1, r4
    add r0, r0, r4
    strd r0, r1, [r5, #4]
    pop {r4, r5, r6, pc}
.l116_1:
    ldr r2, [r5, #16]
    add r0, r2, r4
    cmp r0, #256
    bls .l116_2
    ldr r3, [r5]
    add r0, r5, #28
    mov r1, #1
    bl fwrite
    mov r2, #0
    str r2, [r5, #16]
.l116_2:
    cmp r4, #256
    bls .l116_3
    ldr r3, [r5]
    mov r0, r6
    mov r1, #1
    mov r2, r4
    pop {r4, r5, r6, lr}
    b fwrite
.l116_3:
    add r0, r5, r2
    mov r1, r6
    add r0, r0, #28
    mov r2, r4
    bl memcpy
    ldr r0, [r5, #16]
    add r0, r0, r4
    str r0, [r5, #16]
    pop {r4, r5, r6, pc}

__lasm_repeat:
    push {r4, r5, r6, lr}
    sub sp, sp, #8
    cmp r2, #1
    strb r1, [sp, #7]
    blt .l117_0
    add r6, r2, #1
    add r5, sp, #7
    mov r4, r0
.l117_1:
    mov r0, r4
    mov r1, r5
    mov r2, #1
    bl __lasm_put
    sub r6, r6, #1
    cmp r6, #1
    bhi .l117_1
.l117_0:
    add sp, sp, #8
    pop {r4, r5, r6, pc}

puts:
    push {r4, r5, r11, lr}
    sub sp, sp, #288
    mov r4, r0
    mov r0, #0
    mov r1, #1
    str r0, [sp, #20]
    str r0, [sp, #8]
    str r0, [sp, #24]
    str r0, [sp, #16]
    mov r0, r4
    str r1, [sp, #4]
    bl strlen
    add r5, sp, #4
    mov r2, r0
    mov r1, r4
    mov r0, r5
    bl __lasm_put
    movw r1, :lower16:.l118_0
    mov r0, r5
    movt r1, :upper16:.l118_0
    mov r2, #1
    bl __lasm_put
    ldr r3, [sp, #4]
    add r0, r5, #28
    ldr r2, [sp, #20]
    mov r1, #1
    bl fwrite
    ldr r0, [sp, #16]
    add sp, sp, #288
    pop {r4, r5, r11, pc}
    .section .rodata
.l118_0:
    .asciz "\n"
    .balign 4

__lasm_field:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #4
    str r1, [sp]
    mov r4, r0
    ldr r5, [sp, #48]
    mov r0, r3
    ldr r9, [sp, #40]
    mov r10, r3
    mov r7, r2
    ldr r11, [sp, #44]
    add r8, r9, r5
    bl strlen
    mov r6, r0
    ldr r0, [r4, #20]
    add r1, r8, r6
    sub r7, r7, r1
    cmp r0, #0
    beq .l119_0
    cmp r5, #1
    blt .l119_0
    mov r0, r11
    mov r1, r5
.l119_1:
    ldrb r2, [r0], #1
    and r2, r2, #192
    cmp r2, #128
    addeq r7, r7, #1
    subs r1, r1, #1
    bne .l119_1
.l119_0:
    ldr r0, [sp]
    tst r0, #1
    bne .l119_2
    mov r0, r4
    mov r1, #32
    mov r2, r7
    bl __lasm_repeat
    mov r0, r4
    mov r1, r10
    mov r2, r6
    bl __lasm_put
    mov r0, r4
    mov r1, #48
    mov r2, r9
    bl __lasm_repeat
    mov r0, r4
    mov r1, r11
    mov r2, r5
    add sp, sp, #4
    pop {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    b __lasm_put
.l119_2:
    mov r0, r4
    mov r1, r10
    mov r2, r6
    bl __lasm_put
    mov r0, r4
    mov r1, #48
    mov r2, r9
    bl __lasm_repeat
    mov r0, r4
    mov r1, r11
    mov r2, r5
    bl __lasm_put
    mov r0, r4
    mov r1, #32
    mov r2, r7
    add sp, sp, #4
    pop {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    b __lasm_repeat

__lasm_digits:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #412
    mov r8, r2
    ldmib r0, {r2, r3, r7}
    add r12, sp, #40
    ldr r5, [r0]
    stm r12, {r2, r3, r7}
    orr r2, r2, r5
    orr r2, r2, r3
    str r5, [sp, #36]
    orrs r2, r2, r7
    beq .l120_0
    ldr r0, [r0, #16]
    cmn r0, #1
    lsr r7, r0, #31
    bgt .l120_1
    ands r2, r5, #1
    bne .l120_1
    add r2, sp, #36
.l120_2:
    mov r3, #0
.l120_3:
    sub r7, r2, r3, lsl #2
    ldr r6, [r7, #4]
    lsl r7, r6, #31
    orr r7, r7, r5, lsr #1
    str r7, [r2, -r3, lsl #2]
    sub r3, r3, #1
    cmn r3, #3
    mov r5, r6
    bne .l120_3
    ldr r3, [sp, #48]
    cmn r0, #1
    ldr r5, [sp, #36]
    mov r7, #0
    movwlt r7, #1
    cmn r0, #2
    lsr r3, r3, #1
    str r3, [sp, #48]
    add r3, r0, #1
    bgt .l120_4
    ands r0, r5, #1
    mov r0, r3
    beq .l120_2
    b .l120_4
.l120_0:
    mov r0, #48
    strb r0, [r1]
    mov r1, #1
    mov r0, #1
    b .l120_5
.l120_1:
    mov r3, r0
.l120_4:
    movw r6, #51712
    str r8, [sp, #12]
    mov r11, #0
    movt r6, #15258
    mov r8, #3
    str r7, [sp, #16]
    str r3, [sp, #20]
    str r1, [sp, #8]
.l120_6:
    add r0, sp, #36
    mov r1, #0
    cmp r11, #1
    ldr r9, [r0, r8, lsl #2]
    lsr r0, r9, #16
    blt .l120_7
    add r5, sp, #52
    mov r10, r11
.l120_8:
    ldr r2, [r5]
    mov r3, #0
    adds r4, r0, r2, lsl #16
    lsr r0, r2, #16
    adc r1, r0, r1
    mov r2, r6
    mov r0, r4
    bl __aeabi_uldivmod
    mls r2, r0, r6, r4
    subs r10, r10, #1
    str r2, [r5], #4
    bne .l120_8
.l120_7:
    orrs r2, r0, r1
    beq .l120_9
    mov r2, r6
    mov r3, #0
    bl __aeabi_uldivmod
    add r10, sp, #52
    str r2, [r10, r11, lsl #2]
    add r11, r11, #1
    b .l120_10
.l120_9:
    add r10, sp, #52
.l120_10:
    uxth r0, r9
    mov r1, #0
    cmp r11, #1
    blt .l120_11
    mov r5, r11
    mov r7, r10
.l120_12:
    ldr r2, [r7]
    mov r3, #0
    adds r4, r0, r2, lsl #16
    lsr r0, r2, #16
    adc r1, r0, r1
    mov r2, r6
    mov r0, r4
    bl __aeabi_uldivmod
    mls r2, r0, r6, r4
    subs r5, r5, #1
    str r2, [r7], #4
    bne .l120_12
.l120_11:
    orrs r2, r0, r1
    beq .l120_13
    mov r2, r6
    mov r3, #0
    bl __aeabi_uldivmod
    str r2, [r10, r11, lsl #2]
    add r11, r11, #1
.l120_13:
    sub r0, r8, #1
    cmp r8, #0
    mov r8, r0
    bne .l120_6
    ldr r0, [sp, #16]
    cmp r0, #0
    beq .l120_14
    ldr r1, [sp, #20]
    rsb r0, r1, #0
    cmn r1, #12
    bgt .l120_15
    movw r9, #19025
    movw r8, #51712
    movt r9, #3725
    movt r8, #15258
.l120_16:
    mov r1, r0
    cmp r11, #1
    blt .l120_17
    str r1, [sp, #16]
    mov r7, #0
    mov r0, #0
    mov r1, #0
.l120_18:
    ldr r2, [r10, r7, lsl #2]
    mov r4, r0
    mov r5, r1
    mov r3, #0
    umlal r4, r5, r2, r9
    mov r2, r8
    mov r0, r4
    mov r1, r5
    bl __aeabi_uldivmod
    mls r2, r0, r6, r4
    str r2, [r10, r7, lsl #2]
    add r7, r7, #1
    cmp r11, r7
    bne .l120_18
    subs r2, r4, r6
    sbcs r2, r5, #0
    blo .l120_19
    mov r2, r8
    mov r3, #0
    bl __aeabi_uldivmod
    movw r0, #65535
    add r7, r11, #1
    movt r0, #42851
    str r2, [r10, r11, lsl #2]
    subs r0, r0, r4
    movw r0, #46771
    movt r0, #3552
    sbcs r0, r0, r5
    bhs .l120_20
    movw r2, #0
    movw r3, #46771
    mov r0, r4
    mov r1, r5
    movt r2, #42852
    movt r3, #3552
    bl __aeabi_uldivmod
    add r11, r11, #2
    str r0, [r10, r7, lsl #2]
    b .l120_19
.l120_20:
    mov r11, r7
.l120_19:
    ldr r1, [sp, #16]
.l120_17:
    sub r0, r1, #12
    cmp r1, #23
    bgt .l120_16
.l120_15:
    mov r8, #1
    cmp r0, #0
    beq .l120_21
.l120_22:
    add r8, r8, r8, lsl #2
    subs r0, r0, #1
    bne .l120_22
.l120_21:
    cmp r11, #1
    blt .l120_23
    mov r7, #0
    mov r10, #0
    mov r1, #0
.l120_24:
    add r9, sp, #52
    mov r5, r10
    mov r4, r1
    movw r2, #51712
    ldr r0, [r9, r7, lsl #2]
    movt r2, #15258
    mov r3, #0
    umlal r5, r4, r0, r8
    mov r0, r5
    mov r1, r4
    bl __aeabi_uldivmod
    mov r10, r0
    mls r0, r0, r6, r5
    str r0, [r9, r7, lsl #2]
    add r7, r7, #1
    cmp r11, r7
    bne .l120_24
    subs r0, r5, r6
    sbcs r0, r4, #0
    blo .l120_25
    movw r2, #51712
    mov r0, r10
    movt r2, #15258
    mov r3, #0
    mov r7, r1
    bl __aeabi_uldivmod
    add r0, sp, #52
    movw r1, #65535
    movt r1, #42851
    add r6, r11, #1
    str r2, [r0, r11, lsl #2]
    movw r0, #46771
    movt r0, #3552
    subs r1, r1, r5
    sbcs r0, r0, r4
    b .l120_26
.l120_14:
    ldr r0, [sp, #20]
    cmp r0, #29
    blt .l120_27
    ldr r0, [sp, #20]
    movw r8, #51712
    movt r8, #15258
.l120_28:
    mov r9, r0
    cmp r11, #1
    blt .l120_29
    mov r7, #0
    mov r0, #0
    mov r1, #0
.l120_30:
    ldr r2, [r10, r7, lsl #2]
    adds r5, r0, r2, lsl #29
    lsr r3, r2, #3
    adc r4, r3, r1
    mov r2, r8
    mov r0, r5
    mov r3, #0
    mov r1, r4
    bl __aeabi_uldivmod
    mls r2, r0, r6, r5
    str r2, [r10, r7, lsl #2]
    add r7, r7, #1
    cmp r11, r7
    bne .l120_30
    subs r2, r5, r6
    sbcs r2, r4, #0
    blo .l120_29
    mov r2, r8
    mov r3, #0
    bl __aeabi_uldivmod
    movw r0, #65535
    add r7, r11, #1
    movt r0, #42851
    str r2, [r10, r11, lsl #2]
    subs r0, r0, r5
    movw r0, #46771
    movt r0, #3552
    sbcs r0, r0, r4
    bhs .l120_31
    movw r2, #0
    movw r3, #46771
    mov r0, r5
    mov r1, r4
    movt r2, #42852
    movt r3, #3552
    bl __aeabi_uldivmod
    add r11, r11, #2
    str r0, [r10, r7, lsl #2]
    b .l120_29
.l120_31:
    mov r11, r7
.l120_29:
    sub r0, r9, #29
    cmp r9, #57
    bgt .l120_28
    b .l120_32
.l120_27:
    ldr r0, [sp, #20]
.l120_32:
    cmp r11, #1
    blt .l120_33
    mov r5, #0
    mov r10, #0
    mov r1, #0
    str r0, [sp, #20]
.l120_34:
    add r9, sp, #52
    ldr r3, [sp, #20]
    ldr r0, [r9, r5, lsl #2]
    rsb r2, r3, #32
    lsr r7, r0, r2
    subs r2, r3, #32
    lslpl r7, r0, r2
    lsl r0, r0, r3
    movwpl r0, #0
    adds r4, r0, r10
    adc r8, r7, r1
    movw r2, #51712
    mov r0, r4
    movt r2, #15258
    mov r1, r8
    mov r3, #0
    bl __aeabi_uldivmod
    mov r10, r0
    mls r0, r0, r6, r4
    str r0, [r9, r5, lsl #2]
    add r5, r5, #1
    cmp r11, r5
    bne .l120_34
    mov r0, #0
    str r0, [sp, #20]
    subs r0, r4, r6
    sbcs r0, r8, #0
    bhs .l120_35
.l120_25:
    mov r6, r11
    ldr r8, [sp, #12]
    b .l120_36
.l120_23:
    mov r0, #0
    ldr r8, [sp, #12]
.l120_37:
    ldr r1, [sp, #20]
.l120_38:
    add r1, r0, r1
.l120_5:
    str r1, [r8]
    add sp, sp, #412
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l120_33:
    ldr r8, [sp, #12]
    mov r1, #0
    mov r0, #0
    b .l120_38
.l120_35:
    movw r2, #51712
    mov r0, #0
    str r0, [sp, #20]
    movt r2, #15258
    mov r0, r10
    mov r3, #0
    mov r7, r1
    bl __aeabi_uldivmod
    add r0, sp, #52
    movw r1, #65535
    movt r1, #42851
    add r6, r11, #1
    str r2, [r0, r11, lsl #2]
    movw r0, #46771
    movt r0, #3552
    subs r1, r1, r4
    sbcs r0, r0, r8
.l120_26:
    ldr r8, [sp, #12]
    bhs .l120_36
    movw r2, #51712
    mov r0, r10
    movt r2, #15258
    mov r1, r7
    mov r3, #0
    bl __aeabi_uldivmod
    add r1, sp, #52
    str r0, [r1, r6, lsl #2]
    add r6, r11, #2
.l120_36:
    ldr r3, [sp, #8]
    movw r1, #52429
    add r2, sp, #27
    add lr, sp, #52
    mov r0, #0
    movt r1, #52428
    mov r9, r6
.l120_39:
    mov r12, r9
    sub r9, r9, #1
    mov r7, #8
    ldr r5, [lr, r9, lsl #2]
.l120_40:
    umull r4, r6, r5, r1
    lsr r6, r6, #3
    add r4, r6, r6, lsl #2
    sub r5, r5, r4, lsl #1
    orr r5, r5, #48
    strb r5, [r2, r7]
    sub r7, r7, #1
    cmn r7, #1
    mov r5, r6
    bne .l120_40
    mov r7, #0
    cmp r0, #0
    beq .l120_41
.l120_42:
    ldrb r6, [r2, r7]
    add r7, r7, #1
    cmp r7, #9
    strb r6, [r3, r0]
    add r0, r0, #1
    bne .l120_42
.l120_43:
    cmp r12, #1
    bgt .l120_39
    b .l120_37
.l120_41:
    ldrb r6, [r2, r7]
    cmp r6, #48
    bne .l120_42
    add r6, r7, #1
    cmp r7, #8
    mov r7, r6
    blo .l120_41
    b .l120_43

__lasm_float:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #860
    mov r4, r0
    ldr r0, [r1, #20]
    mov r5, r3
    mov r6, r2
    cmp r0, #0
    beq .l121_0
    movw r11, :lower16:.l121_1
    movt r11, :upper16:.l121_1
    b .l121_2
.l121_0:
    tst r5, #2
    bne .l121_3
    movw r0, :lower16:.l121_4
    movw r11, :lower16:.l121_5
    movt r0, :upper16:.l121_4
    movt r11, :upper16:.l121_5
    tst r5, #4
    moveq r11, r0
    b .l121_2
.l121_3:
    movw r11, :lower16:.l121_6
    movt r11, :upper16:.l121_6
.l121_2:
    ldr r0, [r1, #24]
    ldr r10, [sp, #896]
    cmp r0, #0
    beq .l121_7
    movw r3, :lower16:.l121_8
    movw r7, :lower16:.l121_9
    cmp r0, #1
    movt r3, :upper16:.l121_8
    movt r7, :upper16:.l121_9
    movw r0, :lower16:.l121_10
    moveq r7, r3
    movw r3, :lower16:.l121_11
    movt r0, :upper16:.l121_10
    movt r3, :upper16:.l121_11
    moveq r3, r0
    tst r5, #32
    mov r1, #3
    mov r2, #0
    moveq r3, r7
    stm sp, {r2, r3}
    mov r0, r4
    str r1, [sp, #8]
    mov r1, r5
    mov r2, r10
    mov r3, r11
    bl __lasm_field
    b .l121_12
.l121_7:
    add r8, sp, #50
    add r2, sp, #36
    mov r0, r1
    ldr r7, [sp, #900]
    mov r1, r8
    bl __lasm_digits
    ldrb lr, [sp, #50]
    cmp r7, #0
    movwmi r7, #6
    cmp r6, #103
    bne .l121_13
    cmp r7, #1
    movls r7, #1
    cmp r7, r0
    bge .l121_14
    ldrb r1, [r8, r7]
    mov r2, #0
    cmp r1, #53
    movwhi r2, #1
    bne .l121_15
    add r1, r8, r7
    ldrb r1, [r1, #-1]
    and r2, r1, #1
    add r1, r7, #1
    cmp r1, r0
    bhs .l121_15
    cmp r2, #0
    bne .l121_15
    add r2, r8, #1
    mov r3, r7
.l121_16:
    ldrb r1, [r2, r3]
    add r6, r3, #2
    cmp r6, r0
    bge .l121_17
    add r3, r3, #1
    cmp r1, #48
    beq .l121_16
.l121_17:
    subs r2, r1, #48
    movwne r2, #1
.l121_15:
    cmp r2, #0
    mov r0, r7
    beq .l121_14
    rsb r0, r7, #1
    mov r2, #48
.l121_18:
    ldrb r1, [r8, -r0]
    cmp r1, #57
    bne .l121_19
    strb r2, [r8, -r0]
    add r0, r0, #1
    cmp r0, #1
    bne .l121_18
    mov r0, #49
    cmp r7, #1
    strb r0, [sp, #50]
    blt .l121_20
    add r0, r8, #1
    mov r1, #48
    mov r2, r7
.l121_21:
    strb r1, [r0], #1
    subs r2, r2, #1
    bne .l121_21
.l121_20:
    ldr r0, [sp, #36]
    add r0, r0, #1
    str r0, [sp, #36]
    add r0, r7, #1
    b .l121_14
.l121_13:
    ldr r9, [sp, #36]
    mov r1, #0
    cmp r6, #101
    beq .l121_22
    cmp lr, #48
    bne .l121_22
    mov r8, r7
    str r0, [sp, #24]
    b .l121_23
.l121_22:
    add r2, r7, #1
    cmp r6, #101
    mov r10, r2
    addne r10, r9, r7
    cmp r10, r0
    movge r10, r0
    bge .l121_24
    cmn r10, #1
    ble .l121_25
    ldrb r1, [r8, r10]
    mov r3, #0
    mov r12, #0
    cmp r1, #53
    movwhi r3, #1
    bne .l121_26
    cmp r10, #0
    addne r1, r8, r10
    ldrbne r1, [r1, #-1]
    andne r12, r1, #1
    add r1, r10, #1
    cmp r1, r0
    bge .l121_27
    cmp r12, #0
    mov r3, r12
    bne .l121_26
    add r12, r8, #1
    str r2, [sp, #24]
    mov r2, r10
.l121_28:
    ldrb r1, [r12, r2]
    add r3, r2, #2
    cmp r3, r0
    bge .l121_29
    add r2, r2, #1
    cmp r1, #48
    beq .l121_28
.l121_29:
    ldr r2, [sp, #24]
    subs r3, r1, #48
    movwne r3, #1
    b .l121_26
.l121_24:
    mov r10, r0
    b .l121_30
.l121_19:
    add r1, r1, #1
    strb r1, [r8, -r0]
    mov r0, r7
.l121_14:
    cmp r0, r7
    movge r0, r7
    tst r5, #8
    bne .l121_31
    cmp r0, #2
    blt .l121_31
    sub r1, r8, #1
.l121_32:
    ldrb r2, [r1, r0]
    cmp r2, #48
    bne .l121_31
    sub r0, r0, #1
    add r2, r0, #1
    cmp r2, #2
    bhi .l121_32
    mov r1, #1
    b .l121_33
.l121_31:
    mov r1, r0
.l121_33:
    ldr r9, [sp, #36]
    tst r5, #8
    mov r0, r7
    str r1, [sp, #24]
    moveq r0, r1
    subs r8, r0, r9
    mov r1, #0
    sub r12, r0, #1
    movle r8, r1
    cmn r9, #3
    blt .l121_34
    cmp r9, r7
    ble .l121_23
    b .l121_34
.l121_25:
    mov r0, #48
    mov r10, #0
    strb r0, [sp, #50]
    b .l121_30
.l121_27:
    mov r3, r12
.l121_26:
    cmp r3, #0
    beq .l121_35
    cmp r10, #0
    beq .l121_36
    rsb r0, r10, #1
    mov r3, #48
.l121_37:
    ldrb r1, [r8, -r0]
    cmp r1, #57
    bne .l121_38
    strb r3, [r8, -r0]
    add r0, r0, #1
    cmp r0, #1
    bne .l121_37
    mov r0, #49
    mov r1, r2
    cmp r10, #0
    strb r0, [sp, #50]
    beq .l121_39
    cmp r10, #1
    mov r0, r10
    add r2, r8, #1
    movle r0, #1
    mov r3, #48
.l121_40:
    strb r3, [r2], #1
    subs r0, r0, #1
    bne .l121_40
    b .l121_39
.l121_36:
    mov r0, #49
    mov r1, r2
    strb r0, [sp, #50]
.l121_39:
    add r10, r10, #1
    add r9, r9, #1
    mov r2, r1
    b .l121_35
.l121_38:
    add r1, r1, #1
    strb r1, [r8, -r0]
.l121_35:
    mov r1, #0
.l121_30:
    cmp r6, #101
    bne .l121_41
    cmp r10, r2
    mov r12, r7
    movlt r2, r10
    ldr r10, [sp, #896]
    str r2, [sp, #24]
.l121_34:
    and r0, r5, #32
    movw r7, #52429
    eor r0, r0, #101
    strb r0, [sp, #42]
    subs r0, lr, #48
    mov r1, #43
    subne r0, r9, #1
    add r3, sp, #30
    cmp r0, #0
    mov r2, #0
    rsbmi r0, r0, #0
    movwmi r1, #45
    movt r7, #52428
    strb r1, [sp, #43]
.l121_42:
    mov r1, r0
    umull r0, r6, r0, r7
    cmp r2, #0
    lsr r0, r6, #3
    add r6, r0, r0, lsl #2
    sub r6, r1, r6, lsl #1
    orr r6, r6, #48
    strb r6, [r3, r2]
    add r6, r2, #1
    mov r2, r6
    beq .l121_42
    sub r1, r1, #10
    mov r2, r6
    cmn r1, #19
    blo .l121_42
    add r0, r3, r6
    add r1, sp, #42
    add r2, r1, #2
    sub r0, r0, #1
    mov r1, #0
.l121_43:
    ldrb r3, [r0, -r1]
    strb r3, [r2, r1]
    add r1, r1, #1
    cmp r6, r1
    bne .l121_43
    add r1, r1, #2
    mov r9, #1
    mov r8, r12
    b .l121_23
.l121_41:
    str r10, [sp, #24]
    mov r8, r7
    ldr r10, [sp, #896]
.l121_23:
    and r0, r5, #8
    str r1, [sp, #20]
    orrs r6, r8, r0
    add r0, r1, r8
    addne r0, r0, #1
    cmp r9, #1
    mov r1, r9
    movle r1, #1
    add r7, r0, r1
    mov r0, r11
    bl strlen
    add r0, r7, r0
    ands r7, r5, #17
    sub r10, r10, r0
    bne .l121_44
    mov r0, r4
    mov r1, #32
    mov r2, r10
    bl __lasm_repeat
.l121_44:
    mov r0, r11
    bl strlen
    mov r2, r0
    mov r0, r4
    mov r1, r11
    bl __lasm_put
    cmp r7, #16
    bne .l121_45
    mov r0, r4
    mov r1, #48
    mov r2, r10
    bl __lasm_repeat
.l121_45:
    cmp r9, #1
    blt .l121_46
    ldr r0, [sp, #24]
    mov r7, r9
    add r1, sp, #50
    cmp r0, r9
    movlt r7, r0
    mov r0, r4
    mov r2, r7
    bl __lasm_put
    sub r2, r9, r7
    mov r0, r4
    mov r1, #48
    bl __lasm_repeat
    b .l121_47
.l121_46:
    movw r1, :lower16:.l121_48
    mov r0, r4
    movt r1, :upper16:.l121_48
    mov r2, #1
    bl __lasm_put
.l121_47:
    cmp r6, #0
    beq .l121_49
    movw r1, :lower16:.l121_50
    mov r0, r4
    movt r1, :upper16:.l121_50
    mov r2, #1
    bl __lasm_put
.l121_49:
    rsb r0, r9, #0
    mov r1, #48
    and r7, r0, r9, asr #31
    mov r0, r4
    cmp r7, r8
    movge r7, r8
    mov r2, r7
    bl __lasm_repeat
    ldr r1, [sp, #24]
    bic r0, r9, r9, asr #31
    sub r7, r8, r7
    subs r6, r1, r0
    add r1, sp, #50
    movle r6, #0
    cmp r6, r7
    movge r6, r7
    add r1, r1, r0
    mov r0, r4
    mov r2, r6
    bl __lasm_put
    sub r2, r7, r6
    mov r0, r4
    mov r1, #48
    bl __lasm_repeat
    ldr r2, [sp, #20]
    add r1, sp, #42
    mov r0, r4
    bl __lasm_put
    tst r5, #1
    beq .l121_12
    mov r0, r4
    mov r1, #32
    mov r2, r10
    bl __lasm_repeat
.l121_12:
    add sp, sp, #860
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
    .section .rodata
.l121_1:
    .asciz "-"
.l121_4:
    .zero 1
.l121_5:
    .asciz " "
.l121_6:
    .asciz "+"
.l121_8:
    .asciz "inf"
.l121_9:
    .asciz "nan"
.l121_10:
    .asciz "INF"
.l121_11:
    .asciz "NAN"
.l121_48:
    .asciz "0"
.l121_50:
    .asciz "."
    .balign 4

__lasm_hexfloat:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #100
    movw lr, :lower16:.l122_0
    str r3, [sp, #4]
    movw r3, :lower16:.l122_1
    mov r10, r2
    ands r6, r2, #32
    movt r3, :upper16:.l122_1
    movt lr, :upper16:.l122_0
    ldr r2, [r1, #20]
    moveq lr, r3
    and r3, r10, #6
    orrs r3, r2, r3
    mov r7, #0
    mov r3, #0
    str r7, [sp, #56]
    beq .l122_2
    mov r3, #43
    tst r10, #2
    movweq r3, #32
    cmp r2, #0
    movne r3, #45
    strb r3, [sp, #56]
    mov r3, #1
.l122_2:
    ldrd r4, r5, [r1, #8]
    mov r8, #112
    str r0, [sp, #8]
    add r0, sp, #56
    orr r0, r3, r0
    orrs r3, r5, r4
    movweq r8, #52
    ubfx r3, r8, #5, #2
    str r6, [sp]
    eor r6, r6, #120
    strb r6, [r0, #1]
    ldr r3, [r1, r3, lsl #2]
    mov r6, #48
    strb r6, [r0]
    and r0, r8, #20
    mov r6, #15
    and r11, r6, r3, lsr r0
    lsr r5, r3, r0
    mov r0, #0
.l122_3:
    ldr r3, [r1, r0, lsl #2]
    add r0, r0, #1
    cmp r3, #0
    orrne r7, r7, #1
    cmp r0, #4
    bne .l122_3
    sub r3, r8, #4
    add r6, sp, #27
    lsr r9, r8, #2
    mov r4, #0
    mov r0, #15
.l122_4:
    asr r2, r3, #31
    and r12, r3, #28
    add r2, r3, r2, lsr #27
    sub r3, r3, #4
    asr r2, r2, #5
    ldr r2, [r1, r2, lsl #2]
    and r2, r0, r2, lsr r12
    strb r2, [r6, r4]
    add r4, r4, #1
    cmp r9, r4
    bne .l122_4
    ldr r12, [sp, #136]
    cmn r12, #1
    ble .l122_5
    cmp r9, r12
    ble .l122_6
    cmp r12, #0
    ldrb r3, [r6, r12]
    addne r0, r12, r6
    andeq r2, r5, #1
    ldrbne r0, [r0, #-1]
    andne r2, r0, #1
    add r0, r12, #1
    mov r12, #0
    cmp r0, r9
    bhs .l122_7
    ldr r5, [sp, #136]
    add r0, r6, r0
    mvn r4, r5
    add r4, r4, r9
.l122_8:
    ldrb r5, [r0], #1
    subs r4, r4, #1
    orr r12, r12, r5
    bne .l122_8
    cmp r12, #0
    movwne r12, #1
.l122_7:
    cmp r3, #8
    bhi .l122_9
    cmp r2, #0
    movwne r2, #1
    cmp r3, #8
    bne .l122_10
    orrs r0, r12, r2
    beq .l122_10
.l122_9:
    ldr r12, [sp, #136]
    cmp r12, #0
    beq .l122_11
    sub r0, r6, #1
    mov r3, #0
    mov r5, r12
.l122_12:
    ldrb r4, [r0, r5]
    cmp r4, #15
    bne .l122_13
    subs r2, r5, #1
    strb r3, [r0, r5]
    mov r5, r2
    bne .l122_12
.l122_11:
    add r11, r11, #1
    b .l122_14
.l122_5:
    add r0, sp, #27
    sub r0, r0, #1
.l122_15:
    cmp r9, #0
    beq .l122_16
    ldrb r2, [r0, r9]
    sub r9, r9, #1
    cmp r2, #0
    beq .l122_15
    add r9, r9, #1
    b .l122_6
.l122_16:
    mov r9, #0
    b .l122_6
.l122_10:
    ldr r12, [sp, #136]
.l122_14:
    mov r9, r12
    b .l122_6
.l122_13:
    add r0, r6, r5
    add r2, r4, #1
    mov r9, r12
    strb r2, [r0, #-1]
.l122_6:
    cmp r7, #0
    ldrne r0, [r1, #16]
    and r1, r11, #15
    addne r5, r0, r8
    moveq r5, #0
    cmp r11, #16
    movweq r1, #1
    addeq r5, r5, #4
    ldrb r1, [lr, r1]
    cmp r12, #0
    strb r1, [sp, #60]
    bgt .l122_17
    and r1, r10, #8
    mov r7, #1
    orrs r1, r9, r1
    beq .l122_18
.l122_17:
    mov r1, #46
    mov r7, #2
    strb r1, [sp, #61]
.l122_18:
    cmp r9, #1
    blt .l122_19
    add r1, sp, #60
    mov r3, r9
.l122_20:
    ldrb r2, [r6], #1
    subs r3, r3, #1
    ldrb r2, [lr, r2]
    strb r2, [r1, r7]
    add r7, r7, #1
    bne .l122_20
.l122_19:
    ldr r0, [sp]
    cmp r5, #0
    movw r3, #52429
    mov r2, #0
    eor r1, r0, #112
    strb r1, [sp, #19]
    mov r1, #43
    movt r3, #52428
    movwmi r1, #45
    cmp r5, #0
    strb r1, [sp, #20]
    add r1, sp, #13
    rsbmi r5, r5, #0
    sub r1, r1, #1
.l122_21:
    umull r6, r4, r5, r3
    add r2, r2, #1
    cmp r5, #9
    lsr r0, r4, #3
    add r6, r0, r0, lsl #2
    sub r6, r5, r6, lsl #1
    mov r5, r0
    orr r6, r6, #48
    strb r6, [r1, #1]!
    bhi .l122_21
    add r0, sp, #19
    mov r6, #0
    add r0, r0, #2
.l122_22:
    ldrb r3, [r1, -r6]
    strb r3, [r0, r6]
    add r6, r6, #1
    cmp r2, r6
    bne .l122_22
    ldr r1, [sp, #4]
    cmp r9, r12
    mov r0, r12
    mov r5, r12
    add r1, r9, r1
    movgt r0, r9
    sub r1, r1, r7
    sub r4, r1, r0
    add r0, sp, #56
    bl strlen
    sub r0, r4, r0
    subs r4, r5, r9
    sub r0, r0, r6
    ldr r5, [sp, #8]
    movle r4, #0
    sub r11, r0, #2
    ands r9, r10, #17
    bne .l122_23
    mov r0, r5
    mov r1, #32
    mov r2, r11
    bl __lasm_repeat
.l122_23:
    add r8, r6, #2
    add r6, sp, #56
    mov r0, r6
    bl strlen
    mov r2, r0
    mov r0, r5
    mov r1, r6
    bl __lasm_put
    cmp r9, #16
    bne .l122_24
    mov r0, r5
    mov r1, #48
    mov r2, r11
    bl __lasm_repeat
.l122_24:
    add r1, sp, #60
    mov r0, r5
    mov r2, r7
    bl __lasm_put
    mov r0, r5
    mov r1, #48
    mov r2, r4
    bl __lasm_repeat
    add r1, sp, #19
    mov r0, r5
    mov r2, r8
    bl __lasm_put
    tst r10, #1
    beq .l122_25
    mov r0, r5
    mov r1, #32
    mov r2, r11
    bl __lasm_repeat
.l122_25:
    add sp, sp, #100
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
    .section .rodata
.l122_0:
    .asciz "0123456789ABCDEF"
.l122_1:
    .asciz "0123456789abcdef"
    .balign 4

__lasm_wide_text:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #12
    ldr r6, [sp, #48]
    mov r9, r1
    mov r10, r0
    cmp r3, #0
    str r2, [sp, #4]
    beq .l123_0
    add r5, sp, #8
    mov r7, r3
    mov r4, #0
    mov r11, #0
.l123_1:
    ldr r1, [r6, r4, lsl #2]
    cmp r1, #0
    beq .l123_2
    mov r0, r5
    mov r2, #0
    bl wcrtomb
    cmn r0, #1
    ble .l123_3
    ldr r1, [r10, #20]
    cmp r1, #0
    movne r0, #1
    add r8, r0, r11
    cmp r7, #0
    bmi .l123_4
    cmp r8, r7
    bgt .l123_2
.l123_4:
    add r4, r4, #1
    cmp r7, #0
    mov r11, r8
    bmi .l123_1
    cmp r8, r7
    mov r11, r8
    blt .l123_1
    b .l123_5
.l123_0:
    mov r8, #0
    mov r4, #0
    b .l123_5
.l123_2:
    mov r8, r11
.l123_5:
    tst r9, #1
    bne .l123_6
    ldr r0, [sp, #4]
    mov r1, #32
    sub r2, r0, r8
    mov r0, r10
    bl __lasm_repeat
.l123_6:
    cmp r4, #0
    beq .l123_7
    add r5, sp, #8
.l123_8:
    ldr r1, [r6], #4
    mov r0, r5
    mov r2, #0
    bl wcrtomb
    mov r2, r0
    mov r0, r10
    mov r1, r5
    bl __lasm_put
    subs r4, r4, #1
    bne .l123_8
.l123_7:
    tst r9, #1
    beq .l123_9
    ldr r0, [sp, #4]
    mov r1, #32
    sub r2, r0, r8
    mov r0, r10
    bl __lasm_repeat
    b .l123_9
.l123_3:
    mov r0, #1
    str r0, [r10, #24]
.l123_9:
    add sp, sp, #12
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}

__lasm_print:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #124
    str r0, [sp, #28]
    add r0, sp, #32
    mov r4, r2
    mov r11, r1
    sub r0, r0, #1
    str r0, [sp, #16]
    str r2, [sp, #20]
.l124_0:
    add r6, r11, #1
    mov r8, #0
    b .l124_1
.l124_2:
    add r6, r6, #1
    add r8, r8, #1
.l124_1:
    ldrb r0, [r11, r8]
    cmp r0, #0
    cmpne r0, #37
    bne .l124_2
    ldr r0, [sp, #28]
    mov r1, r11
    mov r2, r8
    bl __lasm_put
    mov r1, r11
    ldrb r0, [r1, r8]!
    cmp r0, #0
    beq .l124_3
    add lr, sp, #32
    mov r7, #0
    mov r12, #0
.l124_4:
    ldrb r0, [r6]
    cmp r0, #42
    ble .l124_5
    cmp r0, #48
    beq .l124_6
    mov r2, #1
    cmp r0, #45
    beq .l124_7
    cmp r0, #43
    bne .l124_8
    mov r2, #2
    b .l124_7
.l124_5:
    cmp r0, #32
    beq .l124_9
    cmp r0, #35
    bne .l124_10
    mov r2, #8
    b .l124_7
.l124_9:
    mov r2, #4
    b .l124_7
.l124_6:
    mov r2, #16
.l124_7:
    orr r7, r2, r7
    add r6, r6, #1
    b .l124_4
.l124_10:
    cmp r0, #42
    bne .l124_8
    ldr r0, [r4]
    add r2, r0, #4
    str r2, [r4]
    ldr r2, [r0]
    ldrb r0, [r6, #1]!
    cmp r2, #0
    mov r10, r2
    orr r7, r7, r2, lsr #31
    rsbmi r10, r2, #0
    b .l124_11
.l124_8:
    mov r10, #0
.l124_11:
    sub r2, r0, #48
    cmp r2, #9
    bhi .l124_12
.l124_13:
    add r3, r10, r10, lsl #2
    ldrb r2, [r6, #1]!
    add r0, r0, r3, lsl #1
    sub r10, r0, #48
    sub r0, r2, #48
    cmp r0, #10
    mov r0, r2
    blo .l124_13
    b .l124_14
.l124_12:
    mov r2, r0
.l124_14:
    mvn r9, #0
    cmp r2, #46
    bne .l124_15
    mov r3, r6
    mov r9, #0
    ldrb r0, [r3, #1]!
    cmp r0, #42
    bne .l124_16
    ldr r2, [r4]
    add r0, r2, #4
    str r0, [r4]
    ldrb r0, [r6, #2]!
    ldr r9, [r2]
    mov r3, r6
.l124_16:
    sub r2, r0, #48
    cmp r2, #9
    bhi .l124_17
.l124_18:
    add r6, r9, r9, lsl #2
    ldrb r2, [r3, #1]!
    add r0, r0, r6, lsl #1
    sub r9, r0, #48
    sub r0, r2, #48
    cmp r0, #10
    mov r0, r2
    blo .l124_18
    b .l124_19
.l124_15:
    mov r3, r6
    b .l124_19
.l124_17:
    mov r2, r0
.l124_19:
    mov r6, #0
    mov r0, #4
.l124_20:
    cmp r2, #107
    ble .l124_21
    cmp r2, #115
    bgt .l124_22
    cmp r2, #108
    beq .l124_23
    cmp r2, #113
    beq .l124_24
    b .l124_25
.l124_21:
    cmp r2, #76
    beq .l124_26
    cmp r2, #104
    beq .l124_27
    cmp r2, #106
    bne .l124_25
.l124_24:
    cmp r2, #108
    mov r0, #8
    orreq r6, r6, #1
    beq .l124_28
    b .l124_29
.l124_22:
    cmp r2, #116
    cmpne r2, #122
    bne .l124_25
    mov r0, #4
    b .l124_29
.l124_23:
    cmp r0, #4
    mov r6, #1
    movwne r0, #8
.l124_28:
    mov r2, r3
    ldrb r5, [r2, #1]!
    cmp r5, #108
    moveq r3, r2
    movweq r0, #8
    b .l124_29
.l124_27:
    add r0, r0, r0, lsr #31
    asr r0, r0, #1
    b .l124_29
.l124_26:
    mov r0, #16
.l124_29:
    ldrb r2, [r3, #1]!
    b .l124_20
.l124_25:
    strb r12, [sp, #98]
    strh r12, [sp, #96]
    sub r12, r2, #65
    cmp r12, #6
    bhi .l124_30
    mov r4, #1
    mov r5, #113
    tst r5, r4, lsl r12
    ldr r4, [sp, #20]
    addne r2, r2, #32
    orrne r7, r7, #32
.l124_30:
    add r5, r3, #1
    str r5, [sp, #24]
    and r5, r2, #239
    mov r12, #0
    cmp r5, #67
    orreq r2, r2, #32
    movweq r6, #1
    cmp r2, #104
    bgt .l124_31
    cmp r2, #98
    ble .l124_32
    sub r5, r2, #101
    cmp r5, #3
    blo .l124_33
    cmp r2, #99
    beq .l124_34
    cmp r2, #100
    beq .l124_35
    b .l124_36
.l124_31:
    sub r5, r2, #105
    cmp r5, #15
    bhi .l124_36
    mov r4, #1
    movw r12, #37057
    tst r12, r4, lsl r5
    ldr r4, [sp, #20]
    mov r12, #0
    beq .l124_37
.l124_35:
    cmp r2, #112
    bne .l124_38
    ldr r1, [r4]
    add r3, r1, #4
    str r3, [r4]
    ldr r8, [r1]
    cmp r8, #0
    beq .l124_39
    orr r7, r7, #8
    mov r1, #0
    b .l124_40
.l124_32:
    cmp r2, #96
    bgt .l124_41
    cmp r2, #37
    beq .l124_42
    cmp r2, #88
    beq .l124_35
    cmp r2, #0
    bne .l124_36
    b .l124_3
.l124_38:
    ldr r1, [r4]
    cmp r0, #8
    blt .l124_43
    add r1, r1, #7
    bic r1, r1, #7
    add r3, r1, #8
    str r3, [r4]
    ldr r8, [r1]
    ldr r1, [r1, #4]
    b .l124_44
.l124_37:
    cmp r5, #5
    beq .l124_45
    cmp r5, #10
    bne .l124_36
    ldr r0, [r4]
    cmp r6, #0
    add r1, r0, #4
    str r1, [r4]
    ldr r0, [r0]
    cmpne r0, #0
    bne .l124_46
    movw r5, :lower16:.l124_47
    movw r1, :lower16:.l124_48
    cmp r9, #5
    movt r5, :upper16:.l124_47
    movt r1, :upper16:.l124_48
    movhi r5, r1
    cmp r0, #0
    movne r5, r0
    cmn r9, #1
    ble .l124_49
    ldr r0, [sp, #28]
    ldr r0, [r0, #20]
    cmp r0, #0
    beq .l124_50
    ldrb r2, [r5]
    cmp r2, #0
    beq .l124_51
    add r1, r5, #1
    mov r0, #0
.l124_52:
    and r2, r2, #192
    cmp r2, #128
    beq .l124_53
    cmp r9, #0
    beq .l124_54
    sub r9, r9, #1
.l124_53:
    ldrb r2, [r1, r0]
    add r0, r0, #1
    cmp r2, #0
    bne .l124_52
    b .l124_54
.l124_41:
    cmp r2, #97
    beq .l124_33
    cmp r2, #98
    beq .l124_35
.l124_36:
    add r0, r11, r8
    sub r0, r3, r0
    add r2, r0, #1
    ldr r0, [sp, #28]
    b .l124_55
.l124_33:
    ldr r0, [r4]
    add r0, r0, #7
    bic r0, r0, #7
    add r1, r0, #8
    str r1, [r4]
    ldr r1, [r0, #4]
    movw r4, #1075
    ldr r6, [r0]
    str r12, [sp, #44]
    lsr r0, r1, #31
    str r12, [sp, #40]
    str r6, [sp, #32]
    mov r3, r1
    str r0, [sp, #52]
    ubfx r0, r1, #20, #11
    cmp r0, #0
    bfc r3, #20, #12
    mov r1, r0
    movwne r1, #1
    cmp r0, #1
    orr r1, r3, r1, lsl #20
    str r1, [sp, #36]
    mov r1, #1
    movhi r1, r0
    sub r1, r1, r4
    str r1, [sp, #48]
    orrs r1, r6, r3
    movw r3, #2047
    mov r1, #2
    movweq r1, #1
    cmp r0, r3
    movne r1, r12
    cmp r2, #97
    str r1, [sp, #56]
    bne .l124_56
    cmp r0, r3
    beq .l124_56
    ldr r0, [sp, #28]
    mov r1, lr
    mov r2, r7
    mov r3, r10
    str r9, [sp]
    bl __lasm_hexfloat
    b .l124_57
.l124_43:
    add r3, r1, #4
    str r3, [r4]
    ldr r8, [r1]
    mov r1, #0
.l124_44:
    ldr r6, [sp, #16]
    cmp r2, #105
    cmpne r2, #100
    bne .l124_40
    cmp r0, #7
    bgt .l124_58
    cmp r0, #4
    beq .l124_59
    sxtb r1, r8
    cmp r0, #2
    sxtheq r1, r8
    mov r8, r1
.l124_59:
    asr r1, r8, #31
.l124_58:
    eor r0, r8, r1, asr #31
    eor r3, r1, r1, asr #31
    subs r8, r0, r1, asr #31
    sbc r5, r3, r1, asr #31
    cmp r1, #0
    bmi .l124_60
    ands r0, r7, #6
    beq .l124_61
.l124_60:
    tst r7, #2
    mov r0, #43
    movweq r0, #32
    cmn r1, #1
    movle r0, #45
    strb r0, [sp, #96]
    b .l124_61
.l124_40:
    cmp r0, #3
    bgt .l124_62
    cmp r0, #2
    mov r0, #255
    movweq r0, #65535
    and r8, r8, r0
    mov r5, #0
    b .l124_63
.l124_56:
    ldr r0, [sp, #28]
    mov r1, lr
    mov r3, r7
    str r10, [sp]
    str r9, [sp, #4]
    bl __lasm_float
.l124_57:
    ldr r11, [sp, #24]
    ldr r4, [sp, #20]
    b .l124_0
.l124_62:
    mov r5, r1
.l124_63:
    ldr r6, [sp, #16]
    cmp r2, #98
    beq .l124_64
    cmp r2, #111
    bne .l124_61
    mov r0, #3
    mov r11, #1
    b .l124_65
.l124_61:
    and r0, r2, #223
    cmp r2, #112
    sub r0, r0, #88
    clz r0, r0
    lsr r0, r0, #5
    lsl r0, r0, #2
    movweq r0, #4
    b .l124_66
.l124_39:
    movw r0, :lower16:.l124_67
    str r12, [sp]
    movt r0, :upper16:.l124_67
    str r0, [sp, #4]
    mov r0, #5
    b .l124_68
.l124_64:
    mov r0, #1
.l124_66:
    mov r11, #0
.l124_65:
    orrs r3, r8, r5
    andsne r1, r7, #8
    bne .l124_69
    cmp r0, #0
    beq .l124_70
.l124_71:
    movw r12, :lower16:.l124_72
    movw r1, :lower16:.l124_73
    cmp r2, #88
    movt r12, :upper16:.l124_72
    movt r1, :upper16:.l124_73
    moveq r12, r1
    cmp r3, #0
    bne .l124_74
    mov r5, #64
    b .l124_75
.l124_69:
    cmp r0, #0
    beq .l124_70
    cmp r0, #4
    cmpne r0, #1
    bne .l124_71
    mov r1, #48
    cmp r2, #112
    strb r1, [sp, #96]
    mov r1, r2
    movweq r1, #120
    movw r12, :lower16:.l124_72
    strb r1, [sp, #97]
    movw r1, :lower16:.l124_73
    cmp r2, #88
    movt r12, :upper16:.l124_72
    movt r1, :upper16:.l124_73
    moveq r12, r1
.l124_74:
    mvn r1, #0
    mov r2, #63
    mvn r3, r1, lsl r0
.l124_76:
    and r6, r8, r3
    eor r4, r0, #31
    lsl r1, r5, #1
    ldrb r6, [r12, r6]
    strb r6, [lr, r2]
    lsr r6, r8, r0
    orr r8, r6, r1, lsl r4
    sub r2, r2, #1
    orrs r1, r8, r5, lsr r0
    lsr r5, r5, r0
    bne .l124_76
    ldr r4, [sp, #20]
    add r5, r2, #1
.l124_75:
    add r3, sp, #96
    b .l124_77
.l124_70:
    cmp r5, #0
    bne .l124_78
    mov r5, #64
    b .l124_79
.l124_78:
    mov r6, #63
.l124_80:
    mov r0, r8
    mov r1, r5
    mov r2, #10
    mov r3, #0
    bl __aeabi_uldivmod
    add r2, r0, r0, lsl #2
    add lr, sp, #32
    cmp r5, #9
    mov r5, r1
    sub r2, r8, r2, lsl #1
    mov r8, r0
    orr r2, r2, #48
    strb r2, [lr, r6]
    sub r6, r6, #1
    bhi .l124_80
    add r5, r6, #1
    ldr r6, [sp, #16]
    mov r8, r0
.l124_79:
    movw r2, #52429
    add r3, sp, #96
    cmp r8, #0
    movt r2, #52428
    beq .l124_77
.l124_81:
    umull r0, r1, r8, r2
    cmp r8, #10
    lsr r0, r1, #3
    add r1, r0, r0, lsl #2
    sub r1, r8, r1, lsl #1
    mov r8, r0
    orr r1, r1, #48
    strb r1, [r6, r5]
    sub r5, r5, #1
    bhs .l124_81
.l124_77:
    rsb r8, r5, #64
    cmp r9, #0
    mov r0, r9
    movwmi r0, #1
    sub r6, r0, r8
    cmn r9, #1
    bgt .l124_82
    and r0, r7, #17
    cmp r0, #16
    bne .l124_82
    mov r0, r3
    add r4, r5, r10
    bl strlen
    sub r0, r4, r0
    ldr r4, [sp, #20]
    sub r0, r0, #64
    add r3, sp, #96
    cmp r0, r6
    add lr, sp, #32
    movgt r6, r0
.l124_82:
    cmp r6, #1
    mov r1, #1
    movgt r1, r6
    tst r7, #8
    moveq r1, r6
    cmp r11, #0
    moveq r1, r6
    add r0, lr, r5
    bic r1, r1, r1, asr #31
    str r1, [sp]
    stmib sp, {r0, r8}
    mov r1, r7
    mov r2, r10
    ldr r0, [sp, #28]
    b .l124_83
.l124_34:
    cmp r6, #0
    beq .l124_84
    ldr r0, [r4]
    add r1, r0, #4
    str r1, [r4]
    ldr r0, [r0]
    str r12, [sp, #36]
    cmp r0, #0
    str r0, [sp, #32]
    beq .l124_85
    ldr r0, [sp, #28]
    mov r1, r7
    mov r2, r10
    mvn r3, #0
    str lr, [sp]
    b .l124_86
.l124_42:
    ldr r0, [sp, #28]
    movw r1, :lower16:.l124_87
    movt r1, :upper16:.l124_87
    mov r2, #1
.l124_55:
    bl __lasm_put
    ldr r11, [sp, #24]
    b .l124_0
.l124_45:
    ldr r1, [r4]
    cmp r0, #2
    add r2, r1, #4
    str r2, [r4]
    ldr r2, [sp, #28]
    ldr r1, [r1]
    ldr r2, [r2, #12]
    beq .l124_88
    cmp r0, #4
    beq .l124_89
    cmp r0, #8
    bne .l124_90
    stm r1, {r2, r12}
    ldr r11, [sp, #24]
    b .l124_0
.l124_84:
    ldr r0, [r4]
    add r1, r0, #4
    str r1, [r4]
    ldr r0, [r0]
    strb r0, [sp, #100]
    b .l124_91
.l124_46:
    str r0, [sp]
    mov r1, r7
    ldr r0, [sp, #28]
    mov r2, r10
    mov r3, r9
.l124_86:
    bl __lasm_wide_text
    ldr r11, [sp, #24]
    b .l124_0
.l124_89:
    str r2, [r1]
    ldr r11, [sp, #24]
    b .l124_0
.l124_88:
    strh r2, [r1]
    ldr r11, [sp, #24]
    b .l124_0
.l124_90:
    strb r2, [r1]
    ldr r11, [sp, #24]
    b .l124_0
.l124_49:
    mov r0, r5
    bl strlen
    b .l124_92
.l124_85:
    strb r12, [sp, #100]
.l124_91:
    add r0, sp, #100
    str r0, [sp, #4]
    str r12, [sp]
    mov r0, #1
    b .l124_68
.l124_50:
    mov r0, r5
    mov r1, r9
    bl strnlen
.l124_92:
    mov r12, #0
.l124_54:
    str r12, [sp]
    str r5, [sp, #4]
.l124_68:
    str r0, [sp, #8]
    movw r3, :lower16:.l124_47
    ldr r0, [sp, #28]
    mov r1, r7
    mov r2, r10
    movt r3, :upper16:.l124_47
.l124_83:
    bl __lasm_field
    ldr r11, [sp, #24]
    b .l124_0
.l124_51:
    mov r0, #0
    b .l124_54
.l124_3:
    add sp, sp, #124
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
    .section .rodata
.l124_47:
    .zero 1
.l124_48:
    .asciz "(null)"
.l124_67:
    .asciz "(nil)"
.l124_72:
    .asciz "0123456789abcdef"
.l124_73:
    .asciz "0123456789ABCDEF"
.l124_87:
    .asciz "%"
    .balign 4

vfprintf:
    push {r4, r5, r11, lr}
    sub sp, sp, #296
    add r5, sp, #8
    mov r4, r0
    mov r0, #0
    str r2, [sp, #292]
    stmib sp, {r2, r4}
    add r2, sp, #4
    str r0, [sp, #24]
    str r0, [sp, #12]
    str r0, [sp, #32]
    str r0, [sp, #28]
    str r0, [sp, #20]
    mov r0, r5
    bl __lasm_print
    ldr r2, [sp, #24]
    add r0, r5, #28
    mov r1, #1
    mov r3, r4
    bl fwrite
    ldr r1, [sp, #32]
    ldr r0, [sp, #20]
    cmp r1, #0
    mvnne r0, #0
    add sp, sp, #296
    pop {r4, r5, r11, pc}

vsnprintf:
    push {r4, r5, r6, lr}
    sub sp, sp, #296
    mov r4, #0
    mov r12, r2
    subs r2, r1, #1
    str r3, [sp, #292]
    movlo r2, r4
    cmp r1, #0
    str r2, [sp, #16]
    add r2, sp, #7
    movne r2, r0
    add r0, sp, #8
    str r2, [sp, #12]
    mov r2, sp
    mov r1, r12
    str r4, [sp, #24]
    str r4, [sp, #32]
    str r4, [sp, #28]
    str r4, [sp, #20]
    str r3, [sp]
    bl __lasm_print
    ldr r0, [sp, #12]
    strb r4, [r0]
    ldr r1, [sp, #32]
    ldr r0, [sp, #20]
    cmp r1, #0
    mvnne r0, #0
    add sp, sp, #296
    pop {r4, r5, r6, pc}

vsprintf:
    mov r3, r2
    mov r2, r1
    mvn r1, #-2147483648
    b vsnprintf

vprintf:
    mov r2, r1
    mov r1, r0
    mov r0, #1
    b vfprintf

printf:
    sub sp, sp, #12
    push {r11, lr}
    sub sp, sp, #4
    mov r12, r0
    add r0, sp, #12
    stm r0, {r1, r2, r3}
    add r2, sp, #12
    mov r0, #1
    mov r1, r12
    str r2, [sp]
    bl vfprintf
    add sp, sp, #4
    pop {r11, lr}
    add sp, sp, #12
    bx lr

fprintf:
    sub sp, sp, #8
    push {r11, lr}
    sub sp, sp, #8
    str r2, [sp, #16]
    add r2, sp, #16
    str r3, [sp, #20]
    str r2, [sp, #4]
    bl vfprintf
    add sp, sp, #8
    pop {r11, lr}
    add sp, sp, #8
    bx lr

sprintf:
    sub sp, sp, #8
    push {r11, lr}
    sub sp, sp, #8
    mov r12, r1
    str r3, [sp, #20]
    add r3, sp, #16
    str r2, [sp, #16]
    mvn r1, #-2147483648
    mov r2, r12
    str r3, [sp, #4]
    bl vsnprintf
    add sp, sp, #8
    pop {r11, lr}
    add sp, sp, #8
    bx lr

snprintf:
    sub sp, sp, #4
    push {r11, lr}
    sub sp, sp, #4
    str r3, [sp, #12]
    add r3, sp, #12
    str r3, [sp]
    bl vsnprintf
    add sp, sp, #4
    pop {r11, lr}
    add sp, sp, #4
    bx lr

__printf_chk:
    sub sp, sp, #8
    push {r11, lr}
    sub sp, sp, #8
    str r2, [sp, #16]
    add r2, sp, #16
    mov r0, #1
    str r3, [sp, #20]
    str r2, [sp, #4]
    bl vfprintf
    add sp, sp, #8
    pop {r11, lr}
    add sp, sp, #8
    bx lr

__fprintf_chk:
    sub sp, sp, #4
    push {r11, lr}
    sub sp, sp, #4
    mov r1, r2
    add r2, sp, #12
    str r3, [sp, #12]
    str r2, [sp]
    bl vfprintf
    add sp, sp, #4
    pop {r11, lr}
    add sp, sp, #4
    bx lr

__vsnprintf_chk:
    push {r11, lr}
    cmp r3, r1
    blo .l135_0
    ldr r3, [sp, #12]
    ldr r2, [sp, #8]
    pop {r11, lr}
    b vsnprintf
.l135_0:
    bl __chk_fail

__vsprintf_chk:
    push {r4, lr}
    mov r12, r3
    ldr r3, [sp, #8]
    cmn r2, #-2147483647
    mov r1, r2
    mov r4, r2
    mvnhs r1, #-2147483648
    mov r2, r12
    bl vsnprintf
    cmp r0, r4
    poplo {r4, pc}
.l136_0:
    bl __chk_fail

__vprintf_chk:
    mov r0, #1
    b vfprintf

__vfprintf_chk:
    mov r1, r2
    mov r2, r3
    b vfprintf

__snprintf_chk:
    push {r11, lr}
    sub sp, sp, #8
    cmp r3, r1
    add r2, sp, #20
    str r2, [sp, #4]
    blo .l139_0
    ldr r2, [sp, #16]
    ldr r3, [sp, #4]
    bl vsnprintf
    add sp, sp, #8
    pop {r11, pc}
.l139_0:
    bl __chk_fail

__sprintf_chk:
    push {r4, lr}
    sub sp, sp, #8
    mov r12, r3
    add r3, sp, #16
    cmn r2, #-2147483647
    mov r1, r2
    mov r4, r2
    mvnhs r1, #-2147483648
    mov r2, r12
    str r3, [sp, #4]
    bl vsnprintf
    cmp r0, r4
    addlo sp, sp, #8
    poplo {r4, pc}
.l140_0:
    bl __chk_fail

__lasm_wide_file:
    push {r4, r5, r6, r7, r11, lr}
    mov r4, r0
    ldr r7, [r0, #12]
    mov r0, #0
    mov r5, r2
    str r0, [r4, #20]
    mov r0, r4
    mov r6, r1
    bl __lasm_put
    movw r0, :lower16:__lasm_wide_file
    cmp r5, #0
    movt r0, :upper16:__lasm_wide_file
    str r0, [r4, #20]
    beq .l141_0
.l141_1:
    ldrb r0, [r6], #1
    and r0, r0, #192
    cmp r0, #128
    addne r7, r7, #1
    subs r5, r5, #1
    bne .l141_1
.l141_0:
    str r7, [r4, #12]
    pop {r4, r5, r6, r7, r11, pc}

__lasm_wide_memory:
    cmp r2, #0
    bxeq lr
.l142_0:
    push {r4, r5, r6, r7, r8, r9, r11, lr}
    sub sp, sp, #8
    add r9, sp, #4
    mov r4, r2
    mov r5, r1
    mov r6, r0
    mov r8, #0
    mov r7, #0
.l142_1:
    add r1, r5, r7
    sub r2, r4, r7
    mov r0, r9
    mov r3, #0
    str r8, [sp, #4]
    bl mbrtowc
    ldr r1, [r6, #8]
    cmp r0, #1
    movle r0, #1
    add r7, r0, r7
    cmp r1, #0
    ldrne r2, [r6, #4]
    ldrne r1, [sp, #4]
    strne r1, [r2], #4
    ldrne r1, [r6, #8]
    ldr r0, [r6, #12]
    subne r3, r1, #1
    add r0, r0, #1
    str r0, [r6, #12]
    strdne r2, r3, [r6, #4]
    cmp r7, r4
    blo .l142_1
    add sp, sp, #8
    pop {r4, r5, r6, r7, r8, r9, r11, lr}
    bx lr

__lasm_print_wide:
    push {r4, r5, r6, r7, r8, r10, r11, lr}
    add r11, sp, #24
    sub sp, sp, #8
    mov r5, r2
    mov r4, r0
    str r1, [r11, #-28]
    str r1, [r11, #-32]
    sub sp, sp, #8
    sub r1, r11, #32
    mov r7, #0
    mov r0, #0
    mvn r2, #0
    mov r3, #0
    str r7, [sp]
    mvn r6, #0
    bl wcsnrtombs
    add sp, sp, #8
    cmp r0, #0
    bmi .l143_0
    add r1, r0, #8
    mov r8, sp
    bic r1, r1, #7
    sub r6, sp, r1
    mov sp, r6
    sub sp, sp, #8
    add r3, r0, #1
    sub r1, r11, #28
    mov r0, r6
    mvn r2, #0
    str r7, [sp]
    bl wcsnrtombs
    add sp, sp, #8
    mov r0, r4
    mov r1, r6
    mov r2, r5
    str r7, [r4, #24]
    str r7, [r4, #12]
    str r7, [r4, #16]
    bl __lasm_print
    ldr r6, [r4, #24]
    cmp r6, #0
    mvnne r6, #0
    mov sp, r8
.l143_0:
    mov r0, r6
    sub sp, r11, #24
    pop {r4, r5, r6, r7, r8, r10, r11, pc}

vfwprintf:
    push {r4, r5, r11, lr}
    sub sp, sp, #296
    mov r4, r0
    movw r0, :lower16:__lasm_wide_file
    movt r0, :upper16:__lasm_wide_file
    add r5, sp, #8
    str r0, [sp, #28]
    mov r0, #0
    str r2, [sp, #292]
    stmib sp, {r2, r4}
    add r2, sp, #4
    str r0, [sp, #12]
    mov r0, r5
    bl __lasm_print_wide
    mov r1, r0
    mvn r0, #0
    cmp r1, #0
    bne .l144_0
    ldr r2, [sp, #24]
    add r0, r5, #28
    mov r1, #1
    mov r3, r4
    bl fwrite
    ldr r0, [sp, #20]
.l144_0:
    add sp, sp, #296
    pop {r4, r5, r11, pc}

vswprintf:
    push {r4, r5, r6, lr}
    sub sp, sp, #296
    cmp r1, #0
    str r3, [sp, #292]
    beq .l145_0
    mov r4, r1
    movw r1, :lower16:__lasm_wide_memory
    sub r3, r4, #1
    movt r1, :upper16:__lasm_wide_memory
    str r3, [sp, #16]
    add r3, sp, #4
    str r1, [sp, #28]
    ldr r1, [sp, #292]
    str r0, [sp, #12]
    add r0, sp, #8
    str r1, [sp, #4]
    mov r1, r2
    mov r2, r3
    bl __lasm_print_wide
    mov r1, r0
    ldr r0, [sp, #12]
    mov r2, #0
    str r2, [r0]
    mvn r2, #0
    ldr r0, [sp, #20]
    cmp r0, r4
    movhs r0, r2
    cmp r1, #0
    movne r0, r2
    b .l145_1
.l145_0:
    mvn r0, #0
.l145_1:
    add sp, sp, #296
    pop {r4, r5, r6, pc}

vwprintf:
    mov r2, r1
    mov r1, r0
    mov r0, #1
    b vfwprintf

wprintf:
    sub sp, sp, #12
    push {r11, lr}
    sub sp, sp, #4
    mov r12, r0
    add r0, sp, #12
    stm r0, {r1, r2, r3}
    add r2, sp, #12
    mov r0, #1
    mov r1, r12
    str r2, [sp]
    bl vfwprintf
    add sp, sp, #4
    pop {r11, lr}
    add sp, sp, #12
    bx lr

fwprintf:
    sub sp, sp, #8
    push {r11, lr}
    sub sp, sp, #8
    str r2, [sp, #16]
    add r2, sp, #16
    str r3, [sp, #20]
    str r2, [sp, #4]
    bl vfwprintf
    add sp, sp, #8
    pop {r11, lr}
    add sp, sp, #8
    bx lr

swprintf:
    sub sp, sp, #4
    push {r11, lr}
    sub sp, sp, #4
    str r3, [sp, #12]
    add r3, sp, #12
    str r3, [sp]
    bl vswprintf
    add sp, sp, #4
    pop {r11, lr}
    add sp, sp, #4
    bx lr

__wprintf_chk:
    sub sp, sp, #8
    push {r11, lr}
    sub sp, sp, #8
    str r2, [sp, #16]
    add r2, sp, #16
    mov r0, #1
    str r3, [sp, #20]
    str r2, [sp, #4]
    bl vfwprintf
    add sp, sp, #8
    pop {r11, lr}
    add sp, sp, #8
    bx lr

__fwprintf_chk:
    sub sp, sp, #4
    push {r11, lr}
    sub sp, sp, #4
    mov r1, r2
    add r2, sp, #12
    str r3, [sp, #12]
    str r2, [sp]
    bl vfwprintf
    add sp, sp, #4
    pop {r11, lr}
    add sp, sp, #4
    bx lr

__swprintf_chk:
    push {r11, lr}
    sub sp, sp, #8
    cmp r3, r1
    blo .l152_0
    ldr r2, [sp, #16]
    add r3, sp, #20
    str r3, [sp, #4]
    bl vswprintf
    add sp, sp, #8
    pop {r11, pc}
.l152_0:
    bl __chk_fail

stdin:
    .long 0
    .balign 4

stdout:
    .long 1
    .balign 4

stderr:
    .long 2
    .balign 4

__lasm_unwritten:
    .long 0, 0
    .balign 4

syscall:
    sub sp, sp, #12
    push {r4, r5, r7, lr}
    sub sp, sp, #28
    add r12, sp, #44
    stm r12, {r1, r2, r3}
    add r1, sp, #44
    mov r2, #0
    mov r3, sp
    str r1, [sp, #24]
.l157_0:
    add r5, r1, r2
    add r5, r5, #4
    str r5, [sp, #24]
    ldr r5, [r1, r2]
    str r5, [r3, r2]
    add r2, r2, #4
    cmp r2, #24
    bne .l157_0
    ldr r12, [sp]
    mov r7, r0
    ldmib sp, {r1, r2, r3, r4, r5}
    mov r0, r12
    svc #0
    cmn r0, #4096
    bls .l157_1
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l157_1:
    add sp, sp, #28
    pop {r4, r5, r7, lr}
    add sp, sp, #12
    bx lr

read:
    push {r7, lr}
    mov r7, #3
    svc #0
    cmn r0, #4096
    popls {r7, pc}
.l158_0:
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    pop {r7, pc}

write:
    push {r7, lr}
    mov r7, #4
    svc #0
    cmn r0, #4096
    popls {r7, pc}
.l159_0:
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    pop {r7, pc}

close:
    push {r7, lr}
    mov r7, #6
    mov r1, #0
    mov r2, #0
    svc #0
    cmn r0, #4096
    popls {r7, pc}
.l160_0:
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    pop {r7, pc}

__lasm_openat:
    push {r4, r5, r7, lr}
    movw r7, #322
    mov r4, #0
    mov r5, #0
    svc #0
    cmn r0, #4096
    bls .l161_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l161_0:
    pop {r4, r5, r7, pc}

open:
    sub sp, sp, #8
    push {r4, r5, r7, lr}
    sub sp, sp, #4
    mov r12, r1
    add r1, sp, #20
    str r1, [sp]
    tst r12, #64
    ldrne r1, [sp]
    movw r7, #322
    str r2, [sp, #20]
    mov r2, r12
    str r3, [sp, #24]
    mov r3, #0
    ldrne r3, [r1]
    mov r1, r0
    mvn r0, #99
    mov r4, #0
    mov r5, #0
    svc #0
    cmn r0, #4096
    bls .l162_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l162_0:
    add sp, sp, #4
    pop {r4, r5, r7, lr}
    add sp, sp, #8
    bx lr

openat:
    sub sp, sp, #4
    push {r4, r5, r7, lr}
    sub sp, sp, #4
    str r3, [sp, #20]
    add r3, sp, #20
    str r3, [sp]
    mov r3, #0
    tst r2, #64
    movw r7, #322
    ldrne r3, [sp]
    mov r4, #0
    mov r5, #0
    ldrne r3, [r3]
    svc #0
    cmn r0, #4096
    bls .l163_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l163_0:
    add sp, sp, #4
    pop {r4, r5, r7, lr}
    add sp, sp, #4
    bx lr

open64:
    sub sp, sp, #8
    push {r4, r5, r7, lr}
    sub sp, sp, #4
    mov r12, r1
    add r1, sp, #20
    str r1, [sp]
    tst r12, #64
    ldrne r1, [sp]
    movw r7, #322
    str r2, [sp, #20]
    mov r2, r12
    str r3, [sp, #24]
    mov r3, #0
    ldrne r3, [r1]
    mov r1, r0
    mvn r0, #99
    mov r4, #0
    mov r5, #0
    svc #0
    cmn r0, #4096
    bls .l164_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l164_0:
    add sp, sp, #4
    pop {r4, r5, r7, lr}
    add sp, sp, #8
    bx lr

openat64:
    sub sp, sp, #4
    push {r4, r5, r7, lr}
    sub sp, sp, #4
    str r3, [sp, #20]
    add r3, sp, #20
    str r3, [sp]
    mov r3, #0
    tst r2, #64
    movw r7, #322
    ldrne r3, [sp]
    mov r4, #0
    mov r5, #0
    ldrne r3, [r3]
    svc #0
    cmn r0, #4096
    bls .l165_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l165_0:
    add sp, sp, #4
    pop {r4, r5, r7, lr}
    add sp, sp, #4
    bx lr

creat:
    push {r4, r5, r7, lr}
    mov r3, r1
    mov r1, r0
    mvn r0, #99
    movw r7, #322
    movw r2, #577
    mov r4, #0
    mov r5, #0
    svc #0
    cmn r0, #4096
    bls .l166_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l166_0:
    pop {r4, r5, r7, pc}

creat64:
    push {r4, r5, r7, lr}
    mov r3, r1
    mov r1, r0
    mvn r0, #99
    movw r7, #322
    movw r2, #577
    mov r4, #0
    mov r5, #0
    svc #0
    cmn r0, #4096
    bls .l167_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l167_0:
    pop {r4, r5, r7, pc}

lseek:
    push {r7, lr}
    mov r7, #19
    svc #0
    cmn r0, #4096
    popls {r7, pc}
.l168_0:
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    pop {r7, pc}

unlink:
    push {r7, lr}
    mov r1, r0
    mvn r0, #99
    mov r7, #328
    mov r2, #0
    svc #0
    cmn r0, #4096
    popls {r7, pc}
.l169_0:
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    pop {r7, pc}

remove:
    push {r7, lr}
    mov r1, r0
    mvn r0, #99
    mov r7, #328
    mov r2, #0
    svc #0
    cmn r0, #4096
    bls .l170_0
    rsb r2, r0, #0
    movw r0, :lower16:__lasm_errno
    movt r0, :upper16:__lasm_errno
    str r2, [r0]
    mvn r0, #0
    b .l170_1
.l170_0:
    movw r2, :lower16:__lasm_errno
    movt r2, :upper16:__lasm_errno
    ldr r2, [r2]
.l170_1:
    cmn r0, #1
    popgt {r7, pc}
.l170_2:
    cmp r2, #21
    bne .l170_3
    mov r0, r1
    pop {r7, lr}
    b rmdir
.l170_3:
    pop {r7, pc}

rename:
    push {r4, r5, r7, lr}
    mov r3, r1
    mov r1, r0
    mvn r0, #99
    movw r7, #382
    mvn r2, #99
    mov r4, #0
    mov r5, #0
    svc #0
    cmn r0, #4096
    bls .l171_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l171_0:
    pop {r4, r5, r7, pc}

fdopen:
    cmp r0, #63
    bls .l172_0
.l172_1:
    movw r0, :lower16:__lasm_errno
    mov r1, #22
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mov r0, #0
    bx lr
.l172_0:
    ldrb r1, [r1]
    sub r2, r1, #97
    cmp r2, #22
    bhi .l172_1
    movw r3, #1
    mov r1, #1
    movt r3, #66
    tst r3, r1, lsl r2
    beq .l172_1
    push {r4, r5, r11, lr}
    movw r12, :lower16:__lasm_unwritten
    lsl r3, r1, r0
    movt r12, :upper16:__lasm_unwritten
    subs r2, r0, #32
    ldrd r4, r5, [r12]
    movwpl r3, #0
    cmp r2, #0
    bic r4, r4, r3
    rsb r3, r0, #32
    lsr r3, r1, r3
    lslpl r3, r1, r2
    add r1, r0, r0, lsl #1
    movw r2, :lower16:__lasm_streams
    bic r5, r5, r3
    movt r2, :upper16:__lasm_streams
    add r1, r2, r1, lsl #2
    mov r2, #0
    strd r4, r5, [r12]
    str r2, [r1, #8]
    pop {r4, r5, r11, pc}

fopen:
    push {r4, r5, r7, lr}
    ldrb lr, [r1]
    sub r2, lr, #97
    cmp r2, #22
    bhi .l173_0
    movw r3, #1
    mov r4, #1
    movt r3, #66
    tst r3, r4, lsl r2
    beq .l173_0
    add r2, r1, #1
    mov r3, #0
    mov r4, #0
    b .l173_1
.l173_2:
    cmp r1, #120
    orreq r4, r4, #128
    cmp r1, #43
    orreq r3, r3, #1
.l173_1:
    ldrb r1, [r2], #1
    cmp r1, #0
    cmpne r1, #44
    bne .l173_2
    subs r1, lr, #114
    mov r2, #0
    movwne r1, #1
    cmp r3, #0
    movne r1, #2
    cmp lr, #97
    movweq r2, #1088
    cmp lr, #119
    movweq r2, #576
    orr r1, r2, r1
    orr r2, r1, r4
    mov r1, r0
    movw r3, #438
    mvn r0, #99
    mov r12, #0
    movw r7, #322
    mov r4, #0
    mov r5, #0
    svc #0
    mov r3, r0
    cmn r0, #4096
    bls .l173_3
    movw r1, :lower16:__lasm_errno
    rsb r0, r3, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    b .l173_4
.l173_3:
    cmp r3, #0
    bmi .l173_4
    mov r12, r3
    cmp r3, #64
    blo .l173_5
    mov r0, r12
    mov r7, #6
    mov r1, #0
    mov r2, #0
    svc #0
    mov r1, #24
    movw r0, :lower16:__lasm_errno
    b .l173_6
.l173_0:
    movw r0, :lower16:__lasm_errno
    mov r1, #22
.l173_6:
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mov r12, #0
    b .l173_4
.l173_5:
    tst r2, #1024
    beq .l173_7
    movw r4, #61440
    mov r0, r12
    movt r4, #65535
    mov r7, #19
    mov r1, #0
    mov r2, #2
    svc #0
    cmp r0, r4
    movwhi r1, :lower16:__lasm_errno
    rsbhi r0, r0, #0
    movthi r1, :upper16:__lasm_errno
    strhi r0, [r1]
.l173_7:
    movw lr, :lower16:__lasm_unwritten
    mov r0, #1
    movt lr, :upper16:__lasm_unwritten
    lsl r4, r0, r3
    subs r1, r3, #32
    ldm lr, {r2, r5}
    movwpl r4, #0
    bic r2, r2, r4
    rsb r4, r3, #32
    cmp r1, #0
    str r2, [lr]
    lsr r4, r0, r4
    lslpl r4, r0, r1
    bic r1, r5, r4
    add r0, r3, r3, lsl #1
    str r1, [lr, #4]
    movw r1, :lower16:__lasm_streams
    movt r1, :upper16:__lasm_streams
    add r0, r1, r0, lsl #2
    mov r1, #0
    str r1, [r0, #8]
.l173_4:
    mov r0, r12
    pop {r4, r5, r7, pc}

fopen64:
    b fopen

fclose:
    push {r7, lr}
    mov r7, #6
    mov r1, #0
    mov r2, #0
    svc #0
    cmn r0, #4096
    popls {r7, pc}
.l175_0:
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    pop {r7, pc}

fileno:
    bx lr

__lasm_take:
    push {r4, r5, r7, lr}
    mov r4, r0
    add r0, r2, r2, lsl #1
    mov r12, r1
    movw r1, :lower16:__lasm_streams
    movt r1, :upper16:__lasm_streams
    add r5, r1, r0, lsl #2
    mov lr, r2
    cmp r12, #0
    beq .l177_0
    add r0, r5, #8
    mov r3, #0
.l177_1:
    ldrh r1, [r0]
    cmp r1, #0
    beq .l177_2
    sub r1, r1, #1
    strh r1, [r0]
    sxth r1, r1
    ldrb r1, [r5, r1]
    strb r1, [r4, r3]
    add r3, r3, #1
    cmp r12, r3
    bne .l177_1
    mov r3, r12
    b .l177_3
.l177_0:
    mov r3, #0
.l177_2:
    cmp r3, r12
    bhs .l177_3
    mov r7, #3
.l177_4:
    mov r0, lr
    add r1, r4, r3
    sub r2, r12, r3
    svc #0
    cmn r0, #4096
    bhi .l177_5
    cmp r0, #0
    ble .l177_6
    add r3, r0, r3
    cmp r3, r12
    blo .l177_4
    b .l177_3
.l177_5:
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mov r0, #2
    b .l177_7
.l177_6:
    mov r0, #2
    movweq r0, #1
.l177_7:
    ldrh r1, [r5, #10]
    orr r0, r1, r0
    strh r0, [r5, #10]
.l177_3:
    mov r0, r3
    pop {r4, r5, r7, pc}

fread:
    mov r12, r0
    mov r0, #0
    cmp r1, #0
    bxeq lr
.l178_0:
    push {r4, lr}
    mov r4, r1
    umull r1, r2, r1, r2
    cmp r2, #0
    bne .l178_1
    mov r0, r12
    mov r2, r3
    bl __lasm_take
    udiv r0, r0, r4
.l178_1:
    pop {r4, lr}
    bx lr

__fread_chk:
    push {r4, lr}
    mov r4, r2
    mov r2, r1
    umull r1, r3, r4, r3
    cmp r3, #0
    bne .l179_0
    cmp r1, r2
    bhi .l179_0
    cmp r4, #0
    beq .l179_1
    ldr r2, [sp, #8]
    bl __lasm_take
    udiv r0, r0, r4
    pop {r4, pc}
.l179_1:
    mov r0, #0
    pop {r4, pc}
.l179_0:
    bl __chk_fail

fgetc:
    push {r11, lr}
    sub sp, sp, #8
    mov r2, r0
    add r0, sp, #7
    mov r1, #1
    bl __lasm_take
    ldrb r1, [sp, #7]
    cmp r0, #0
    mvneq r1, #0
    mov r0, r1
    add sp, sp, #8
    pop {r11, pc}

getc:
    push {r11, lr}
    sub sp, sp, #8
    mov r2, r0
    add r0, sp, #7
    mov r1, #1
    bl __lasm_take
    ldrb r1, [sp, #7]
    cmp r0, #0
    mvneq r1, #0
    mov r0, r1
    add sp, sp, #8
    pop {r11, pc}

_IO_getc:
    push {r11, lr}
    sub sp, sp, #8
    mov r2, r0
    add r0, sp, #7
    mov r1, #1
    bl __lasm_take
    ldrb r1, [sp, #7]
    cmp r0, #0
    mvneq r1, #0
    mov r0, r1
    add sp, sp, #8
    pop {r11, pc}

getchar:
    push {r11, lr}
    sub sp, sp, #8
    add r0, sp, #7
    mov r1, #1
    mov r2, #0
    bl __lasm_take
    ldrb r1, [sp, #7]
    cmp r0, #0
    mvneq r1, #0
    mov r0, r1
    add sp, sp, #8
    pop {r11, pc}

ungetc:
    push {r11, lr}
    mvn lr, #0
    cmn r0, #1
    beq .l184_0
    add r1, r1, r1, lsl #1
    movw r2, :lower16:__lasm_streams
    movt r2, :upper16:__lasm_streams
    add r1, r2, r1, lsl #2
    mov r3, r1
    ldrsh r12, [r3, #8]!
    uxth r2, r12
    cmp r2, #8
    beq .l184_0
    add r2, r2, #1
    strh r2, [r3]
    strb r0, [r1, r12]
    uxtb lr, r0
    ldrh r2, [r1, #10]
    bic r2, r2, #1
    strh r2, [r1, #10]
.l184_0:
    mov r0, lr
    pop {r11, pc}

fgets:
    cmp r1, #1
    movlt r0, #0
    bxlt lr
.l185_0:
    push {r4, r5, r6, r7, r8, r9, r11, lr}
    sub sp, sp, #8
    sub r7, r1, #1
    add r9, sp, #7
    mov r6, r2
    mov r8, r1
    mov r4, r0
    mov r5, #0
.l185_1:
    cmp r7, r5
    beq .l185_2
    mov r0, r9
    mov r1, #1
    mov r2, r6
    bl __lasm_take
    cmp r0, #0
    beq .l185_3
    ldrb r0, [sp, #7]
    strb r0, [r4, r5]
    add r5, r5, #1
    cmp r0, #10
    bne .l185_1
    b .l185_4
.l185_2:
    mov r5, r7
.l185_3:
    cmp r8, #1
    beq .l185_4
    mov r0, #0
    cmp r5, #0
    beq .l185_5
.l185_4:
    mov r0, #0
    strb r0, [r4, r5]
    mov r0, r4
.l185_5:
    add sp, sp, #8
    pop {r4, r5, r6, r7, r8, r9, r11, pc}

__fgets_chk:
    cmp r2, #1
    blt .l186_0
    cmp r2, r1
    bhi .l186_1
.l186_0:
    mov r1, r2
    mov r2, r3
    b fgets
.l186_1:
    push {r11, lr}
    bl __chk_fail

getdelim:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #12
    mov r10, r3
    mov r11, r1
    mov r4, r0
    mov r5, #0
    mvn r8, #0
    str r2, [sp, #4]
.l187_0:
    add r0, sp, #11
    mov r1, #1
    mov r2, r10
    bl __lasm_take
    mov r6, r0
    orrs r0, r0, r5
    beq .l187_1
    ldr r0, [r4]
    ldrb r9, [sp, #11]
    cmp r0, #0
    beq .l187_2
    ldr r1, [r11]
    add r2, r5, #2
    cmp r2, r1
    bls .l187_3
    cmp r1, #59
    mov r7, #120
    lslhi r7, r1, #1
    b .l187_4
.l187_2:
    mov r7, #120
.l187_4:
    mov r1, r7
    bl realloc
    cmp r0, #0
    beq .l187_1
    str r7, [r11]
    str r0, [r4]
.l187_3:
    cmp r6, #0
    strbne r9, [r0, r5]
    addne r5, r5, #1
    beq .l187_5
    ldr r0, [sp, #4]
    cmp r9, r0
    bne .l187_0
.l187_5:
    ldr r0, [r4]
    mov r1, #0
    mov r8, r5
    strb r1, [r0, r5]
.l187_1:
    mov r0, r8
    add sp, sp, #12
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}

getline:
    mov r3, r2
    mov r2, #10
    b getdelim

fseek:
    mov r3, r0
    cmp r2, #1
    bne .l189_0
    movw r0, :lower16:__lasm_streams
    add r12, r3, r3, lsl #1
    movt r0, :upper16:__lasm_streams
    add r0, r0, r12, lsl #2
    ldrsh r0, [r0, #8]
    sub r1, r1, r0
.l189_0:
    push {r7, lr}
    mov r7, #19
    mov r0, r3
    svc #0
    cmn r0, #4096
    pop {r7, lr}
    bls .l189_1
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    b .l189_2
.l189_1:
    cmp r0, #0
    bmi .l189_2
    movw r1, :lower16:__lasm_streams
    add r0, r3, r3, lsl #1
    movt r1, :upper16:__lasm_streams
    add r1, r1, r0, lsl #2
    mov r0, #0
    ldrh r2, [r1, #10]
    strh r0, [r1, #8]
    bic r2, r2, #1
    strh r2, [r1, #10]
    bx lr
.l189_2:
    mvn r0, #0
    bx lr

ftell:
    push {r7, lr}
    mov r3, r0
    mov r7, #19
    mov r1, #0
    mov r2, #1
    svc #0
    cmn r0, #4096
    bls .l190_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    pop {r7, pc}
.l190_0:
    cmp r0, #0
    addpl r1, r3, r3, lsl #1
    movwpl r2, :lower16:__lasm_streams
    movtpl r2, :upper16:__lasm_streams
    addpl r1, r2, r1, lsl #2
    ldrshpl r1, [r1, #8]
    subpl r0, r0, r1
    pop {r7, pc}

fseeko:
    b fseek

ftello:
    push {r7, lr}
    mov r3, r0
    mov r7, #19
    mov r1, #0
    mov r2, #1
    svc #0
    cmn r0, #4096
    bls .l192_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    pop {r7, pc}
.l192_0:
    cmp r0, #0
    addpl r1, r3, r3, lsl #1
    movwpl r2, :lower16:__lasm_streams
    movtpl r2, :upper16:__lasm_streams
    addpl r1, r2, r1, lsl #2
    ldrshpl r1, [r1, #8]
    subpl r0, r0, r1
    pop {r7, pc}

fgetpos:
    push {r7, lr}
    mov r12, r1
    mov r3, r0
    mov r7, #19
    mov r1, #0
    mov r2, #1
    svc #0
    cmn r0, #4096
    bls .l193_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    b .l193_1
.l193_0:
    cmp r0, #0
    addpl r1, r3, r3, lsl #1
    movwpl r2, :lower16:__lasm_streams
    movtpl r2, :upper16:__lasm_streams
    addpl r1, r2, r1, lsl #2
    ldrshpl r1, [r1, #8]
    subpl r0, r0, r1
.l193_1:
    str r0, [r12]
    asr r0, r0, #31
    pop {r7, pc}

fsetpos:
    push {r7, lr}
    mov r3, r0
    ldr r1, [r1]
    mov r7, #19
    mov r2, #0
    svc #0
    cmn r0, #4096
    bls .l194_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    b .l194_1
.l194_0:
    cmp r0, #0
    bmi .l194_1
    movw r1, :lower16:__lasm_streams
    add r0, r3, r3, lsl #1
    movt r1, :upper16:__lasm_streams
    add r1, r1, r0, lsl #2
    mov r0, #0
    ldrh r2, [r1, #10]
    strh r0, [r1, #8]
    bic r2, r2, #1
    strh r2, [r1, #10]
    pop {r7, pc}
.l194_1:
    mvn r0, #0
    pop {r7, pc}

lseek64:
    teq r3, r2, asr #31
    bne .l195_0
    push {r7, lr}
    ldr r3, [sp, #8]
    mov r7, #19
    mov r1, r2
    mov r2, r3
    svc #0
    cmn r0, #4096
    pop {r7, lr}
    bls .l195_1
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l195_1:
    asr r1, r0, #31
    bx lr
.l195_0:
    movw r0, :lower16:__lasm_errno
    mov r1, #22
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mvn r0, #0
    mvn r1, #0
    bx lr

fseeko64:
    teq r3, r2, asr #31
    bne .l196_0
    ldr r3, [sp]
    mov r1, r2
    mov r2, r3
    b fseek
.l196_0:
    movw r0, :lower16:__lasm_errno
    mov r1, #22
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mvn r0, #0
    bx lr

ftello64:
    push {r7, lr}
    mov r3, r0
    mov r7, #19
    mov r1, #0
    mov r2, #1
    svc #0
    cmn r0, #4096
    bls .l197_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    b .l197_1
.l197_0:
    cmp r0, #0
    addpl r1, r3, r3, lsl #1
    movwpl r2, :lower16:__lasm_streams
    movtpl r2, :upper16:__lasm_streams
    addpl r1, r2, r1, lsl #2
    ldrshpl r1, [r1, #8]
    subpl r0, r0, r1
.l197_1:
    asr r1, r0, #31
    pop {r7, pc}

feof:
    add r0, r0, r0, lsl #1
    movw r1, :lower16:__lasm_streams
    movt r1, :upper16:__lasm_streams
    add r0, r1, r0, lsl #2
    ldrh r0, [r0, #10]
    and r0, r0, #1
    bx lr

ferror:
    add r1, r0, r0, lsl #1
    movw r2, :lower16:__lasm_streams
    movt r2, :upper16:__lasm_streams
    add r1, r2, r1, lsl #2
    ldrh r2, [r1, #10]
    mov r1, #1
    tst r2, #2
    bne .l199_0
    movw r1, :lower16:__lasm_unwritten
    movt r1, :upper16:__lasm_unwritten
    ldrd r2, r3, [r1]
    lsr r1, r2, r0
    rsb r2, r0, #32
    subs r0, r0, #32
    orr r1, r1, r3, lsl r2
    lsrpl r1, r3, r0
    and r1, r1, #1
.l199_0:
    mov r0, r1
    bx lr

clearerr:
    push {r4, r5, r11, lr}
    movw r12, :lower16:__lasm_unwritten
    mov r1, #1
    movt r12, :upper16:__lasm_unwritten
    lsl r3, r1, r0
    subs r2, r0, #32
    ldrd r4, r5, [r12]
    movwpl r3, #0
    cmp r2, #0
    bic r4, r4, r3
    rsb r3, r0, #32
    add r0, r0, r0, lsl #1
    lsr r3, r1, r3
    lslpl r3, r1, r2
    movw r1, :lower16:__lasm_streams
    bic r5, r5, r3
    movt r1, :upper16:__lasm_streams
    add r0, r1, r0, lsl #2
    mov r1, #0
    strd r4, r5, [r12]
    strh r1, [r0, #10]
    pop {r4, r5, r11, pc}

rewind:
    push {r4, r5, r7, lr}
    movw r12, :lower16:__lasm_streams
    mov r3, r0
    mov r7, #19
    mov r1, #0
    mov r2, #0
    svc #0
    cmn r0, #4096
    movt r12, :upper16:__lasm_streams
    bls .l201_0
    movw r2, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r2, :upper16:__lasm_errno
    str r0, [r2]
    b .l201_1
.l201_0:
    cmp r0, #0
    addpl r0, r3, r3, lsl #1
    addpl r0, r12, r0, lsl #2
    strhpl r2, [r0, #8]
.l201_1:
    movw lr, :lower16:__lasm_unwritten
    mov r0, #1
    movt lr, :upper16:__lasm_unwritten
    lsl r1, r0, r3
    subs r2, r3, #32
    ldrd r4, r5, [lr]
    movwpl r1, #0
    cmp r2, #0
    bic r4, r4, r1
    rsb r1, r3, #32
    lsr r1, r0, r1
    lslpl r1, r0, r2
    add r0, r3, r3, lsl #1
    bic r5, r5, r1
    mov r1, #0
    add r0, r12, r0, lsl #2
    strd r4, r5, [lr]
    strh r1, [r0, #10]
    pop {r4, r5, r7, pc}

setvbuf:
    mov r0, #0
    bx lr

setbuf:
    bx lr

setlinebuf:
    bx lr

strerror:
    push {r4, lr}
    mov r2, r0
    movw r0, :lower16:__lasm_errors
    movt r0, :upper16:__lasm_errors
    add r4, r0, #1
    mov r0, #25
.l205_0:
    ldrb r1, [r4, #-1]
    cmp r1, r2
    beq .l205_1
    subs r0, r0, #1
    add r4, r4, #53
    bne .l205_0
    movw r4, :lower16:__lasm_error_text
    movw r1, :lower16:.l205_2
    movt r4, :upper16:__lasm_error_text
    movt r1, :upper16:.l205_2
    mov r0, r4
    bl sprintf
.l205_1:
    mov r0, r4
    pop {r4, pc}
    .section .rodata
.l205_2:
    .asciz "Unknown error %d"
    .balign 4

perror:
    push {r4, lr}
    mov r4, r0
    movw r0, :lower16:__lasm_errno
    movt r0, :upper16:__lasm_errno
    ldr r0, [r0]
    bl strerror
    cmp r4, #0
    mov r3, r0
    ldrbne r0, [r4]
    cmpne r0, #0
    bne .l206_0
    movw r1, :lower16:.l206_1
    mov r0, #2
    movt r1, :upper16:.l206_1
    mov r2, r3
    pop {r4, lr}
    b fprintf
.l206_0:
    movw r1, :lower16:.l206_2
    mov r0, #2
    movt r1, :upper16:.l206_2
    mov r2, r4
    pop {r4, lr}
    b fprintf
    .section .rodata
.l206_1:
    .asciz "%s\n"
.l206_2:
    .asciz "%s: %s\n"
    .balign 4

__lasm_streams:
    .zero 768
    .balign 4

__lasm_errors:
    .byte 0
    .asciz "Success\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 1
    .asciz "Operation not permitted\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 2
    .asciz "No such file or directory\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 5
    .asciz "Input/output error\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 9
    .asciz "Bad file descriptor\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 11
    .asciz "Resource temporarily unavailable\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 12
    .asciz "Cannot allocate memory\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 13
    .asciz "Permission denied\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 14
    .asciz "Bad address\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 16
    .asciz "Device or resource busy\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 17
    .asciz "File exists\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 20
    .asciz "Not a directory\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 21
    .asciz "Is a directory\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 22
    .asciz "Invalid argument\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 24
    .asciz "Too many open files\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 27
    .asciz "File too large\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 28
    .asciz "No space left on device\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 29
    .asciz "Illegal seek\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 30
    .asciz "Read-only file system\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 32
    .asciz "Broken pipe\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 33
    .asciz "Numerical argument out of domain\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 34
    .asciz "Numerical result out of range\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 39
    .asciz "Directory not empty\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 75
    .asciz "Value too large for defined data type\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 84
    .asciz "Invalid or incomplete multibyte or wide character\000\000"
    .balign 4

__lasm_error_text:
    .zero 32
    .balign 4

__lasm_checked:
    cmn r0, #4096
    bxls lr
.l210_0:
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    bx lr

mkdirat:
    push {r7, lr}
    movw r7, #323
    svc #0
    cmn r0, #4096
    popls {r7, pc}
.l211_0:
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    pop {r7, pc}

mkdir:
    push {r7, lr}
    mov r2, r1
    mov r1, r0
    mvn r0, #99
    movw r7, #323
    svc #0
    cmn r0, #4096
    popls {r7, pc}
.l212_0:
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    pop {r7, pc}

unlinkat:
    push {r7, lr}
    mov r7, #328
    svc #0
    cmn r0, #4096
    popls {r7, pc}
.l213_0:
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    pop {r7, pc}

rmdir:
    push {r7, lr}
    mov r1, r0
    mvn r0, #99
    mov r7, #328
    mov r2, #512
    svc #0
    cmn r0, #4096
    popls {r7, pc}
.l214_0:
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    pop {r7, pc}

renameat:
    push {r4, r5, r7, lr}
    movw r7, #382
    mov r4, #0
    mov r5, #0
    svc #0
    cmn r0, #4096
    bls .l215_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l215_0:
    pop {r4, r5, r7, pc}

chdir:
    push {r7, lr}
    mov r7, #12
    mov r1, #0
    mov r2, #0
    svc #0
    cmn r0, #4096
    popls {r7, pc}
.l216_0:
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    pop {r7, pc}

fchdir:
    push {r7, lr}
    mov r7, #133
    mov r1, #0
    mov r2, #0
    svc #0
    cmn r0, #4096
    popls {r7, pc}
.l217_0:
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    pop {r7, pc}

getcwd:
    push {r4, r5, r7, lr}
    mov r5, r1
    cmp r0, #0
    beq .l218_0
    mov r3, r0
    mov r4, #0
    cmp r5, #0
    bne .l218_1
    movw r0, :lower16:__lasm_errno
    mov r1, #22
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    b .l218_2
.l218_0:
    cmp r5, #0
    movweq r5, #4096
    mov r0, r5
    bl malloc
    mov r3, r0
    cmp r0, #0
    mov r4, r0
    beq .l218_2
.l218_1:
    mov r0, r3
    mov r7, #183
    mov r1, r5
    mov r2, #0
    svc #0
    cmn r0, #4096
    bls .l218_3
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    b .l218_4
.l218_3:
    cmn r0, #1
    ble .l218_4
    cmp r4, #0
    beq .l218_5
    mov r0, r4
    bl strlen
    add r1, r0, #1
    mov r0, r4
    pop {r4, r5, r7, lr}
    b realloc
.l218_4:
    mov r0, r4
    bl free
.l218_2:
    mov r3, #0
.l218_5:
    mov r0, r3
    pop {r4, r5, r7, pc}

faccessat:
    push {r7, lr}
    movw r7, #334
    svc #0
    cmn r0, #4096
    popls {r7, pc}
.l219_0:
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    pop {r7, pc}

access:
    push {r7, lr}
    mov r2, r1
    mov r1, r0
    mvn r0, #99
    movw r7, #334
    svc #0
    cmn r0, #4096
    popls {r7, pc}
.l220_0:
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    pop {r7, pc}

fchmodat:
    push {r7, lr}
    movw r7, #333
    svc #0
    cmn r0, #4096
    popls {r7, pc}
.l221_0:
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    pop {r7, pc}

chmod:
    push {r7, lr}
    mov r2, r1
    mov r1, r0
    mvn r0, #99
    movw r7, #333
    svc #0
    cmn r0, #4096
    popls {r7, pc}
.l222_0:
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    pop {r7, pc}

fchmod:
    push {r7, lr}
    mov r7, #94
    mov r2, #0
    svc #0
    cmn r0, #4096
    popls {r7, pc}
.l223_0:
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    pop {r7, pc}

umask:
    push {r7, lr}
    mov r7, #60
    mov r1, #0
    mov r2, #0
    svc #0
    pop {r7, pc}

truncate:
    push {r7, lr}
    asr r2, r1, #31
    mov r7, #92
    svc #0
    cmn r0, #4096
    popls {r7, pc}
.l225_0:
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    pop {r7, pc}

ftruncate:
    push {r7, lr}
    asr r2, r1, #31
    mov r7, #93
    svc #0
    cmn r0, #4096
    popls {r7, pc}
.l226_0:
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    pop {r7, pc}

truncate64:
    push {r7, lr}
    mov r1, r2
    mvn r2, #0
    teq r3, r1, asr #31
    mov r7, #92
    movne r1, r2
    asr r2, r1, #31
    svc #0
    cmn r0, #4096
    popls {r7, pc}
.l227_0:
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    pop {r7, pc}

ftruncate64:
    push {r7, lr}
    mov r1, r2
    mvn r2, #0
    teq r3, r1, asr #31
    mov r7, #93
    movne r1, r2
    asr r2, r1, #31
    svc #0
    cmn r0, #4096
    popls {r7, pc}
.l228_0:
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    pop {r7, pc}

dup:
    push {r7, lr}
    mov r7, #41
    mov r1, #0
    mov r2, #0
    svc #0
    cmn r0, #4096
    popls {r7, pc}
.l229_0:
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    pop {r7, pc}

dup3:
    push {r7, lr}
    movw r7, #358
    svc #0
    cmn r0, #4096
    popls {r7, pc}
.l230_0:
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    pop {r7, pc}

dup2:
    push {r4, r7, r11, lr}
    movw r3, #61440
    mov r4, r0
    movt r3, #65535
    cmp r0, r1
    bne .l231_0
    mov r0, r4
    mov r7, #41
    mov r1, #0
    mov r2, #0
    svc #0
    cmp r0, r3
    bls .l231_1
    rsb r0, r0, #0
    b .l231_2
.l231_0:
    mov r0, r4
    movw r7, #358
    mov r2, #0
    svc #0
    mov r4, r0
    cmp r0, r3
    bls .l231_3
    rsb r0, r4, #0
.l231_2:
    movw r1, :lower16:__lasm_errno
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
.l231_4:
    mvn r4, #0
    b .l231_3
.l231_1:
    cmp r0, #0
    bmi .l231_4
    bl close
.l231_3:
    mov r0, r4
    pop {r4, r7, r11, pc}

__lasm_statx:
    push {r4, r5, r7, lr}
    mov r4, r3
    movw r7, #397
    movw r3, #2047
    mov r5, #0
    svc #0
    cmn r0, #4096
    bls .l232_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l232_0:
    pop {r4, r5, r7, pc}

fstatat:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #276
    add r5, sp, #16
    mov r4, r2
    mov r2, r3
    mov r3, r5
    bl __lasm_statx
    cmp r0, #0
    bmi .l233_0
    add r1, r5, #64
    add r2, r5, #48
    str r1, [sp, #12]
    add r1, r5, #96
    mov r10, #1
    add lr, r5, #32
    add r0, r5, #40
    str r1, [sp, #8]
    ldr r3, [sp, #40]
    add r1, r4, #8
    str r10, [r4]
    add r8, r5, #112
    ldrd r10, r11, [r2]
    ldrh r2, [sp, #44]
    str r2, [r4, #16]
    str r3, [r4, #28]
    ldrd r2, r3, [lr]
    strd r2, r3, [r1]
    add r2, r1, #28
    ldm r0, {r6, r9}
    mov r0, #0
    ldr r12, [sp, #20]
    stm r2, {r0, r6, r9, r12}
    add r2, r1, #44
    stm r2, {r0, r10, r11}
    ldr r2, [sp, #8]
    ldr r7, [sp, #32]
    ldr r3, [sp, #88]
    ldr r10, [r2]
    ldr r9, [r2, #4]
    ldr r2, [sp, #12]
    str r7, [r4, #20]
    ldr r5, [sp, #36]
    ldrd r6, r7, [r2]
    ldr r2, [sp, #136]
    str r3, [r1, #64]
    add r3, r1, #68
    str r2, [r1, #80]
    ldr r2, [sp, #120]
    str r0, [r4, #4]
    str r5, [r4, #24]
    ldrd r4, r5, [r8]
    str r0, [r1, #24]
    str r6, [r1, #56]
    str r7, [r1, #60]
    stm r3, {r0, r4, r5}
    str r0, [r1, #84]
    str r10, [r1, #88]
    str r9, [r1, #92]
    str r2, [r1, #96]
    str r0, [r1, #100]
    b .l233_1
.l233_0:
    mvn r0, #0
.l233_1:
    add sp, sp, #276
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}

__fstatat64_time64:
    b fstatat

__stat64_time64:
    mov r2, r1
    mov r1, r0
    mvn r0, #99
    mov r3, #0
    b fstatat

__lstat64_time64:
    mov r2, r1
    mov r1, r0
    mvn r0, #99
    mov r3, #0
    b fstatat

__fstat64_time64:
    mov r2, r1
    movw r1, :lower16:.l237_0
    movt r1, :upper16:.l237_0
    mov r3, #4096
    b fstatat
    .section .rodata
.l237_0:
    .zero 1
    .balign 4

__lasm_stat32:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #268
    add r5, sp, #8
    mov r4, r2
    mov r2, r3
    mov r3, r5
    bl __lasm_statx
    cmp r0, #0
    bmi .l238_0
    add r12, r5, #32
    add r0, r5, #96
    ldr r1, [sp, #28]
    add r9, r5, #40
    add r10, r5, #48
    add r8, r5, #64
    add r11, r5, #112
    ldr r7, [sp, #24]
    ldr r2, [sp, #32]
    mov r5, #1
    ldrh r3, [sp, #36]
    add r6, r4, #32
    str r1, [r4, #24]
    ldr r1, [r0]
    ldr r0, [r12]
    add r12, r4, #40
    str r5, [r4]
    str r2, [r4, #28]
    str r7, [r4, #20]
    str r3, [r4, #16]
    ldr r2, [r9]
    ldr r9, [r10]
    ldr r10, [r8]
    ldr r8, [r11]
    str r0, [r4, #12]
    mov r0, #0
    ldr r7, [sp, #80]
    ldr r3, [sp, #128]
    ldr r5, [sp, #112]
    ldr lr, [sp, #12]
    str r0, [r4, #4]
    str r0, [r4, #8]
    str r0, [r6]
    str r0, [r6, #4]
    str r0, [r6, #48]
    str r0, [r6, #52]
    str r5, [r4, #76]
    stm r12, {r0, r2, lr}
    str r9, [r4, #52]
    str r10, [r4, #56]
    str r7, [r4, #60]
    str r8, [r4, #64]
    str r3, [r4, #68]
    str r1, [r4, #72]
    b .l238_1
.l238_0:
    mvn r0, #0
.l238_1:
    add sp, sp, #268
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}

fstatat64:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #276
    add r5, sp, #16
    mov r4, r2
    mov r2, r3
    mov r3, r5
    bl __lasm_statx
    cmp r0, #0
    bmi .l239_0
    mov r10, #1
    add lr, r5, #48
    add r3, r5, #96
    ldr r7, [sp, #36]
    str r10, [r4]
    add r0, r5, #32
    ldrh r10, [sp, #44]
    add r1, r4, #32
    str r7, [r4, #24]
    add r12, r5, #40
    str r10, [r4, #16]
    add r9, r5, #64
    ldr r10, [lr]
    add r8, r5, #112
    ldr r7, [lr, #4]
    ldm r0, {r0, r5}
    ldr r11, [r3]
    mov r3, #0
    ldr r2, [sp, #20]
    ldr r6, [sp, #40]
    str r5, [sp, #8]
    str r10, [r1, #32]
    str r7, [r1, #36]
    add r7, r1, #12
    str r2, [sp, #12]
    ldr r2, [sp, #32]
    str r6, [r4, #28]
    ldm r12, {r6, r12}
    stm r7, {r3, r6, r12}
    ldr r7, [sp, #8]
    str r2, [r4, #20]
    ldr r9, [r9]
    ldr r8, [r8]
    ldr lr, [sp, #88]
    ldr r2, [sp, #136]
    ldr r5, [sp, #120]
    str r0, [r1, #64]
    str r3, [r1]
    str r3, [r1, #4]
    str r3, [r1, #8]
    str r7, [r1, #68]
    ldr r1, [sp, #12]
    str r1, [r4, #56]
    str r3, [r4, #4]
    str r3, [r4, #8]
    str r3, [r4, #60]
    str r9, [r4, #72]
    str lr, [r4, #76]
    str r8, [r4, #80]
    str r2, [r4, #84]
    str r11, [r4, #88]
    str r5, [r4, #92]
    str r0, [r4, #12]
    b .l239_1
.l239_0:
    mvn r3, #0
.l239_1:
    mov r0, r3
    add sp, sp, #276
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}

stat:
    mov r2, r1
    mov r1, r0
    mvn r0, #99
    mov r3, #0
    b __lasm_stat32

lstat:
    mov r2, r1
    mov r1, r0
    mvn r0, #99
    mov r3, #0
    b __lasm_stat32

fstat:
    mov r2, r1
    movw r1, :lower16:.l242_0
    movt r1, :upper16:.l242_0
    mov r3, #4096
    b __lasm_stat32
    .section .rodata
.l242_0:
    .zero 1
    .balign 4

__xstat:
    mvn r0, #99
    mov r3, #0
    b __lasm_stat32

__lxstat:
    mvn r0, #99
    mov r3, #0
    b __lasm_stat32

__fxstat:
    mov r0, r1
    movw r1, :lower16:.l245_0
    movt r1, :upper16:.l245_0
    mov r3, #4096
    b __lasm_stat32
    .section .rodata
.l245_0:
    .zero 1
    .balign 4

stat64:
    mov r2, r1
    mov r1, r0
    mvn r0, #99
    mov r3, #0
    b fstatat64

lstat64:
    mov r2, r1
    mov r1, r0
    mvn r0, #99
    mov r3, #0
    b fstatat64

fstat64:
    mov r2, r1
    movw r1, :lower16:.l248_0
    movt r1, :upper16:.l248_0
    mov r3, #4096
    b fstatat64
    .section .rodata
.l248_0:
    .zero 1
    .balign 4

isatty:
    push {r11, lr}
    sub sp, sp, #256
    movw r1, :lower16:.l249_0
    mov r3, sp
    movt r1, :upper16:.l249_0
    mov r2, #4096
    bl __lasm_statx
    mov r1, r0
    mov r0, #0
    cmp r1, #0
    bmi .l249_1
    ldrh r0, [sp, #28]
    and r1, r0, #61440
    mov r0, #1
    cmp r1, #8192
    beq .l249_1
    movw r0, :lower16:__lasm_errno
    mov r1, #25
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mov r0, #0
.l249_1:
    add sp, sp, #256
    pop {r11, pc}
    .section .rodata
.l249_0:
    .zero 1
    .balign 4

fdopendir:
    push {r4, lr}
    mov r4, r0
    mov r0, #2336
    bl malloc
    cmp r0, #0
    movne r1, #0
    strne r4, [r0]
    strne r1, [r0, #4]
    strne r1, [r0, #8]
    strne r1, [r0, #12]
    pop {r4, pc}

opendir:
    push {r4, r5, r11, lr}
    mov r1, r0
    mvn r0, #99
    mov r2, #16384
    mov r3, #0
    mov r4, #0
    bl __lasm_openat
    cmp r0, #0
    bmi .l251_0
    mov r5, r0
    mov r0, #2336
    bl malloc
    cmp r0, #0
    beq .l251_1
    mov r4, r0
    mov r0, #0
    str r5, [r4]
    str r0, [r4, #4]
    str r0, [r4, #8]
    str r0, [r4, #12]
    b .l251_0
.l251_1:
    mov r0, r5
    bl close
    mov r4, #0
.l251_0:
    mov r0, r4
    pop {r4, r5, r11, pc}

closedir:
    push {r4, lr}
    ldr r4, [r0]
    bl free
    mov r0, r4
    pop {r4, lr}
    b close

dirfd:
    ldr r0, [r0]
    bx lr

readdir64:
    mov r3, r0
    ldrd r0, r1, [r0, #4]
    cmp r0, r1
    blt .l254_0
    push {r7, lr}
    mov r12, #0
    ldr r0, [r3]
    str r12, [r3, #4]
    mov r7, #217
    add r1, r3, #16
    mov r2, #2048
    svc #0
    cmn r0, #4096
    pop {r7, lr}
    bls .l254_1
    mvn r1, #0
    rsb r0, r0, #0
    str r1, [r3, #8]
    movw r1, :lower16:__lasm_errno
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    b .l254_2
.l254_1:
    cmp r0, #1
    str r0, [r3, #8]
    blt .l254_2
    ldr r0, [r3, #4]
.l254_0:
    add r1, r3, r0
    ldrh r12, [r1, #32]
    ldr r2, [r1, #24]
    add r0, r0, r12
    add r12, r1, #16
    str r2, [r3, #12]
    str r0, [r3, #4]
.l254_2:
    mov r0, r12
    bx lr

readdir:
    push {r4, r5, r6, lr}
    mov r4, r0
    bl readdir64
    cmp r0, #0
    beq .l255_0
    ldr r1, [r0]
    add r6, r0, #19
    str r1, [r4, #2064]!
    mov r1, #268
    ldr r2, [r0, #8]
    add r5, r4, #11
    ldrb r3, [r0, #18]
    mov r0, r6
    strh r1, [r4, #8]
    str r2, [r4, #4]
    strb r3, [r4, #10]
    bl strlen
    add r2, r0, #1
    mov r0, r5
    mov r1, r6
    bl memcpy
    b .l255_1
.l255_0:
    mov r4, #0
.l255_1:
    mov r0, r4
    pop {r4, r5, r6, pc}

telldir:
    ldr r0, [r0, #12]
    bx lr

seekdir:
    push {r4, r5, r6, lr}
    mov r5, r0
    ldr r0, [r0]
    mov r2, #0
    mov r4, r1
    mov r6, #0
    bl lseek
    str r6, [r5, #4]
    str r6, [r5, #8]
    str r4, [r5, #12]
    pop {r4, r5, r6, pc}

rewinddir:
    push {r4, r5, r11, lr}
    mov r4, r0
    ldr r0, [r0]
    mov r1, #0
    mov r2, #0
    mov r5, #0
    bl lseek
    str r5, [r4, #4]
    str r5, [r4, #8]
    str r5, [r4, #12]
    pop {r4, r5, r11, pc}

alphasort64:
    ldr r0, [r0]
    ldr r1, [r1]
    add r0, r0, #19
    add r1, r1, #19
    b strcmp

scandir64:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #4
    mov r9, r3
    mov r4, r2
    mov r8, r1
    bl opendir
    cmp r0, #0
    beq .l260_0
    mov r5, r0
    mov r10, #0
    mov r6, #0
    mov r11, #0
.l260_1:
    mov r0, r5
    bl readdir64
    cmp r0, #0
    beq .l260_2
    mov r7, r0
    cmp r4, #0
    beq .l260_3
    mov r0, r7
    blx r4
    cmp r0, #0
    beq .l260_1
.l260_3:
    cmp r6, r11
    bne .l260_4
    lsl r11, r6, #1
    cmp r6, #0
    movweq r11, #16
    mov r0, r10
    lsl r1, r11, #2
    bl realloc
    mov r10, r0
.l260_4:
    ldrh r0, [r7, #16]
    bl malloc
    ldrh r2, [r7, #16]
    mov r1, r7
    str r0, [r10, r6, lsl #2]
    bl memcpy
    add r6, r6, #1
    b .l260_1
.l260_2:
    mov r0, r5
    ldr r4, [r5]
    bl free
    mov r0, r4
    bl close
    cmp r9, #0
    beq .l260_5
    mov r0, r10
    mov r1, r6
    mov r2, #4
    mov r3, r9
    bl qsort
.l260_5:
    str r10, [r8]
    b .l260_6
.l260_0:
    mvn r6, #0
.l260_6:
    mov r0, r6
    add sp, sp, #4
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}

__lasm_unique:
    push {r4, r5, r11, lr}
    mov r5, r1
    mov r4, r0
    bl strlen
    mov r1, r0
    mov r0, #0
    cmp r5, #0
    bmi .l261_0
    sub r1, r1, r5
    cmp r1, #6
    blt .l261_0
    add r2, r4, r1
    mov r3, #6
    sub r1, r2, #6
.l261_1:
    ldrb r5, [r2, -r3]
    cmp r5, #88
    bne .l261_0
    subs r3, r3, #1
    bne .l261_1
    mov r0, r1
.l261_0:
    pop {r4, r5, r11, pc}

__lasm_letters:
    push {r4, lr}
    movw r1, :lower16:__lasm_name_seed
    movw r12, #62303
    movt r1, :upper16:__lasm_name_seed
    movw r3, #26125
    ldr r2, [r1]
    movt r12, #15470
    movt r3, #25
    mov lr, #26
    mla r2, r2, r3, r12
    movw r12, #60495
    movt r12, #20164
    str r2, [r1]
    mov r1, #0
.l262_0:
    umull r3, r4, r2, r12
    lsr r3, r4, #3
    mls r2, r3, lr, r2
    add r2, r2, #97
    strb r2, [r0, -r1]
    sub r1, r1, #1
    cmn r1, #6
    mov r2, r3
    bne .l262_0
    pop {r4, pc}

mkostemps:
    push {r4, r5, r6, r7, r11, lr}
    mov r6, r2
    mov r4, r0
    bl __lasm_unique
    cmp r0, #0
    beq .l263_0
    movw r7, :lower16:__lasm_errno
    orr r6, r6, #194
    mov r5, r0
    movt r7, :upper16:__lasm_errno
.l263_1:
    mov r0, r5
    bl __lasm_letters
    mvn r0, #99
    mov r1, r4
    mov r2, r6
    mov r3, #384
    bl __lasm_openat
    cmn r0, #1
    bgt .l263_2
    ldr r1, [r7]
    cmp r1, #17
    beq .l263_1
.l263_2:
    pop {r4, r5, r6, r7, r11, pc}
.l263_0:
    movw r0, :lower16:__lasm_errno
    mov r1, #22
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mvn r0, #0
    pop {r4, r5, r6, r7, r11, pc}

mkstemps:
    mov r2, #0
    b mkostemps

mkostemp:
    mov r2, r1
    mov r1, #0
    b mkostemps

mkstemp:
    mov r1, #0
    mov r2, #0
    b mkostemps

mkstemp64:
    mov r1, #0
    mov r2, #0
    b mkostemps

mkdtemp:
    push {r4, r5, r6, r7, r11, lr}
    mov r1, #0
    mov r4, r0
    mov r6, #0
    bl __lasm_unique
    cmp r0, #0
    beq .l268_0
    movw r6, :lower16:__lasm_errno
    mov r5, r0
    movt r6, :upper16:__lasm_errno
    movw r7, #323
.l268_1:
    mov r0, r5
    bl __lasm_letters
    mvn r0, #99
    mov r1, r4
    mov r2, #448
    svc #0
    cmn r0, #4096
    bls .l268_2
    rsb r0, r0, #0
    str r0, [r6]
    b .l268_3
.l268_2:
    cmp r0, #0
    beq .l268_4
    ldr r0, [r6]
.l268_3:
    cmp r0, #17
    beq .l268_1
    mov r6, #0
    b .l268_5
.l268_0:
    movw r0, :lower16:__lasm_errno
    mov r1, #22
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    b .l268_5
.l268_4:
    mov r6, r4
.l268_5:
    mov r0, r6
    pop {r4, r5, r6, r7, r11, pc}

tmpnam:
    push {r4, r5, r6, r7, r11, lr}
    movw r4, :lower16:__lasm_temporary
    cmp r0, #0
    movt r4, :upper16:__lasm_temporary
    movw r6, :lower16:.l269_0
    movne r4, r0
    add r5, r4, #9
    movt r6, :upper16:.l269_0
    movw r7, #334
.l269_1:
    mov r0, r4
    mov r1, r6
    mov r2, #16
    bl memcpy
    mov r0, r5
    bl __lasm_letters
    mvn r0, #99
    mov r1, r4
    mov r2, #0
    svc #0
    cmn r0, #4096
    bhi .l269_2
    cmp r0, #0
    beq .l269_1
    b .l269_3
.l269_2:
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
.l269_3:
    mov r0, r4
    pop {r4, r5, r6, r7, r11, pc}
    .section .rodata
    .balign 8
.l269_0:
    .asciz "/tmp/fileXXXXXX"
    .balign 4

tmpfile:
    push {r4, r5, r11, lr}
    sub sp, sp, #16
    movw r12, :lower16:.l270_0
    mov r0, sp
    movt r12, :upper16:.l270_0
    mov r2, r0
    ldm r12, {r1, r3, r4, r5}
    stm r2, {r1, r3, r4, r5}
    mov r1, #0
    mov r2, #0
    mov r4, #0
    bl mkostemps
    cmp r0, #0
    bmi .l270_1
    mov r5, r0
    mov r0, sp
    bl unlink
    movw r1, :lower16:.l270_2
    mov r0, r5
    movt r1, :upper16:.l270_2
    bl fdopen
    mov r4, r0
.l270_1:
    mov r0, r4
    add sp, sp, #16
    pop {r4, r5, r11, pc}
    .section .rodata
    .balign 8
.l270_0:
    .asciz "/tmp/fileXXXXXX"
.l270_2:
    .asciz "w+"
    .balign 4

tmpfile64:
    b tmpfile

__lasm_name_seed:
    .long 0
    .balign 4

__lasm_temporary:
    .zero 20
    .balign 4

__lasm_fives:
    push {r4, r5, r6, r7, r11, lr}
    cmp r1, #13
    blt .l274_0
    movw lr, #29589
    movt lr, #18626
.l274_1:
    mov r12, r1
    ldr r1, [r0]
    cmp r1, #1
    blt .l274_2
    mov r3, #0
    mov r2, #0
    mov r5, #0
.l274_3:
    add r6, r0, r2, lsl #2
    mov r4, r3
    add r2, r2, #1
    ldr r7, [r6, #4]
    cmp r1, r2
    umlal r5, r4, r7, lr
    str r5, [r6, #4]
    mov r5, r4
    bne .l274_3
    cmp r4, #0
    movne r3, r0
    addne r2, r1, #1
    strne r2, [r3], r1, lsl #2
    strne r4, [r3, #4]
.l274_2:
    sub r1, r12, #13
    cmp r12, #25
    bgt .l274_1
.l274_0:
    mov r2, #1
    cmp r1, #0
    beq .l274_4
.l274_5:
    add r2, r2, r2, lsl #2
    subs r1, r1, #1
    bne .l274_5
.l274_4:
    ldr r12, [r0]
    cmp r12, #1
    blt .l274_6
    mov lr, #0
    mov r1, #0
    mov r4, #0
.l274_7:
    add r5, r0, r1, lsl #2
    mov r3, lr
    add r1, r1, #1
    ldr r6, [r5, #4]
    cmp r12, r1
    umlal r4, r3, r6, r2
    str r4, [r5, #4]
    mov r4, r3
    bne .l274_7
    cmp r3, #0
    addne r1, r12, #1
    strne r1, [r0], r12, lsl #2
    strne r3, [r0, #4]
.l274_6:
    pop {r4, r5, r6, r7, r11, pc}

__lasm_raise:
    push {r4, r5, r6, r7, r8, r9, r10, lr}
    ldr r2, [r0]
    mov r3, #0
    add r2, r0, r2, lsl #2
    str r3, [r2, #4]
    asr r2, r1, #31
    add r2, r1, r2, lsr #27
    ldr r3, [r0]
    asr r12, r2, #5
    cmp r3, #0
    bmi .l275_0
    bic r2, r2, #31
    add r4, r0, r12, lsl #2
    sub lr, r1, r2
    add r2, r0, r3, lsl #2
    add r2, r2, #4
    add r9, r4, #4
    rsb r8, lr, #32
.l275_1:
    mov r6, r3
    subs r3, r3, #1
    mov r7, #0
    adc r4, r7, #0
    cmp lr, #0
    mov r10, r2
    cmpne r4, #0
    ldr r5, [r2], #-4
    ldrne r4, [r10, #-4]
    lsrne r7, r4, r8
    lsl r4, r5, lr
    orr r4, r7, r4
    str r4, [r9, r6, lsl #2]
    add r4, r3, #1
    cmp r4, #0
    bgt .l275_1
.l275_0:
    cmp r1, #32
    blt .l275_2
    add r1, r0, #4
    mov r2, #0
    mov r3, r12
.l275_3:
    str r2, [r1], #4
    subs r3, r3, #1
    bne .l275_3
.l275_2:
    ldr r1, [r0]
    add r1, r1, r12
    add r2, r0, r1, lsl #2
    ldr r2, [r2, #4]
    cmp r2, #0
    addne r1, r1, #1
    str r1, [r0]
    pop {r4, r5, r6, r7, r8, r9, r10, pc}

__lasm_round:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #36
    mov r10, r0
    ldr r0, [r0]
    mov r9, r1
    ldr r1, [r1]
    mov r7, r2
    str r3, [sp, #4]
    lsl r2, r0, #2
    ldr r2, [r2, r10]
    lsl r3, r1, #2
    ldr r3, [r3, r9]
    clz r2, r2
    rsb r0, r2, r0, lsl #5
    clz r2, r3
    sub r1, r2, r1, lsl #5
    add r4, r1, r0
    cmn r4, #1
    ble .l276_0
    mov r0, r9
    mov r1, r4
    b .l276_1
.l276_0:
    rsb r1, r4, #0
    mov r0, r10
.l276_1:
    bl __lasm_raise
    ldr lr, [r9]
    add r3, r4, r7
    ldr r0, [r10]
    mov r1, #0
    cmp r0, lr
    movgt lr, r0
.l276_2:
    add r2, r0, #1
    add r0, r10, r0, lsl #2
    str r2, [r10]
    str r1, [r0, #4]
    ldr r0, [r10]
    cmp r0, lr
    ble .l276_2
    ldr r0, [r9]
    cmp r0, lr
    bgt .l276_3
    mov r1, #0
.l276_4:
    add r2, r0, #1
    add r0, r9, r0, lsl #2
    str r2, [r9]
    str r1, [r0, #4]
    ldr r0, [r9]
    cmp r0, lr
    ble .l276_4
.l276_3:
    add r1, lr, #1
    str r1, [sp, #32]
    cmp r1, #1
    mov r0, r1
    movge r0, #1
    sub r8, r0, #1
    mov r0, r1
.l276_5:
    cmp r0, #1
    ble .l276_6
    ldr r7, [r9, r0, lsl #2]
    ldr r4, [r10, r0, lsl #2]
    sub r0, r0, #1
    cmp r4, r7
    beq .l276_5
    b .l276_7
.l276_6:
    add r0, r9, r8, lsl #2
    ldr r7, [r0, #4]
    add r0, r10, r8, lsl #2
    ldr r4, [r0, #4]
.l276_7:
    cmp lr, #0
    str r3, [sp, #8]
    bmi .l276_8
    ldr r1, [sp, #32]
    add r0, r9, #4
    add r3, r10, #4
    mov r12, #0
    mov r2, #0
    mov r11, #0
.l276_9:
    ldr r6, [r3]
    cmp r4, r7
    blo .l276_10
    ldr r5, [r0]
    adds r5, r11, r5
    adc r11, r12, #0
    subs r6, r6, r5
    rsc r5, r11, #0
    lsr r11, r5, #31
.l276_10:
    orr r2, r2, r6, lsl #1
    str r2, [r3], #4
    add r0, r0, #4
    subs r1, r1, #1
    lsr r2, r6, #31
    bne .l276_9
.l276_8:
    cmp r4, r7
    bhs .l276_11
    ldr r1, [sp, #32]
.l276_12:
    cmp r1, #1
    ble .l276_13
    ldr r7, [r9, r1, lsl #2]
    ldr r0, [r10, r1, lsl #2]
    sub r1, r1, #1
    cmp r0, r7
    beq .l276_12
    b .l276_14
.l276_11:
    ldr r1, [sp, #8]
    b .l276_15
.l276_13:
    add r0, r9, r8, lsl #2
    ldr r7, [r0, #4]
    add r0, r10, r8, lsl #2
    ldr r0, [r0, #4]
.l276_14:
    cmp lr, #0
    bmi .l276_16
    ldr r1, [sp, #32]
    add r4, r9, #4
    add r3, r10, #4
    mov r12, #0
    mov r2, #0
    mov r11, #0
.l276_17:
    ldr r6, [r3]
    cmp r0, r7
    blo .l276_18
    ldr r5, [r4]
    adds r5, r11, r5
    adc r11, r12, #0
    subs r6, r6, r5
    rsc r5, r11, #0
    lsr r11, r5, #31
.l276_18:
    orr r2, r2, r6, lsl #1
    str r2, [r3], #4
    add r4, r4, #4
    subs r1, r1, #1
    lsr r2, r6, #31
    bne .l276_17
.l276_16:
    ldr r1, [sp, #8]
    sub r1, r1, #1
.l276_15:
    ldr r2, [sp, #72]
    mov r0, #0
    str r0, [r2]
    str r0, [r2, #4]
    str r0, [r2, #8]
    str r0, [r2, #12]
    ldr r0, [sp, #4]
    ldr r2, [r0, #4]
    ldr r3, [r0]
    subs r0, r1, r2
    addlt r3, r3, r0
    str r3, [sp, #28]
    cmp r3, #0
    bmi .l276_19
    str r2, [sp]
    str r1, [sp, #8]
    beq .l276_20
    add r0, r9, #4
    str r0, [sp, #24]
    add r0, r0, r8, lsl #2
    str r0, [sp, #16]
    add r0, r10, #4
    str r0, [sp, #20]
    add r0, r0, r8, lsl #2
    mov r11, #1
    mov r12, #0
    mov r8, #0
    str r0, [sp, #12]
.l276_21:
    ldr r5, [sp, #72]
    ldm r5, {r0, r1, r2, r3}
    lsl r4, r1, #1
    lsl r3, r3, #1
    orr r3, r3, r2, lsr #31
    lsl r2, r2, #1
    orr r1, r2, r1, lsr #31
    str r1, [r5, #8]
    ldr r1, [sp, #32]
    orr r4, r4, r0, lsr #31
    orr r0, r11, r0, lsl #1
    str r3, [r5, #12]
    stm r5, {r0, r4}
.l276_22:
    cmp r1, #1
    ble .l276_23
    ldr r4, [r9, r1, lsl #2]
    ldr r0, [r10, r1, lsl #2]
    sub r1, r1, #1
    cmp r0, r4
    beq .l276_22
    b .l276_24
.l276_23:
    ldr r0, [sp, #16]
    ldr r4, [r0]
    ldr r0, [sp, #12]
    ldr r0, [r0]
.l276_24:
    cmp lr, #0
    bmi .l276_25
    ldr r3, [sp, #24]
    mov r7, #0
    ldr r1, [sp, #20]
    mov r11, #0
    ldr r2, [sp, #32]
.l276_26:
    ldr r5, [r1]
    cmp r0, r4
    blo .l276_27
    ldr r6, [r3]
    adds r6, r11, r6
    adc r11, r12, #0
    subs r5, r5, r6
    rsc r6, r11, #0
    lsr r11, r6, #31
.l276_27:
    orr r6, r7, r5, lsl #1
    str r6, [r1], #4
    add r3, r3, #4
    subs r2, r2, #1
    lsr r7, r5, #31
    bne .l276_26
.l276_25:
    cmp r0, r4
    ldr r0, [sp, #28]
    mov r11, #0
    add r8, r8, #1
    movwhs r11, #1
    cmp r8, r0
    blt .l276_21
    b .l276_28
.l276_19:
    movw r0, :lower16:__lasm_errno
    mov r1, #34
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mov r0, r2
    b .l276_29
.l276_20:
    mov r11, #1
.l276_28:
    ldr r0, [sp, #8]
    cmp lr, #0
    bmi .l276_30
    ldr r6, [sp]
    add r1, r10, #4
    add r2, lr, #1
    mov r7, #0
.l276_31:
    ldr r3, [r1], #4
    subs r2, r2, #1
    orr r7, r3, r7
    bne .l276_31
    b .l276_32
.l276_30:
    mov r7, #0
    ldr r6, [sp]
.l276_32:
    cmp r0, r6
    bge .l276_33
    orrs r1, r11, r7
    beq .l276_34
    movw r1, :lower16:__lasm_errno
    mov r2, #34
    movt r1, :upper16:__lasm_errno
    str r2, [r1]
.l276_33:
    cmp r11, #0
    beq .l276_34
    cmp r7, #0
    bne .l276_35
    ldr r1, [sp, #72]
    ldrb r1, [r1]
    tst r1, #1
    beq .l276_34
.l276_35:
    mov r2, #0
.l276_36:
    ldr r3, [sp, #72]
    ldr r1, [r3, -r2, lsl #2]
    adds r1, r1, #1
    str r1, [r3, -r2, lsl #2]
    bne .l276_34
    sub r1, r2, #1
    cmn r2, #3
    mov r2, r1
    bne .l276_36
.l276_34:
    ldr r1, [sp, #4]
    ldr r7, [sp, #72]
    ldr r3, [r1]
    ldr r1, [r1, #8]
    asr r2, r3, #31
    add r2, r3, r2, lsr #27
    asr r2, r2, #5
    ldr r2, [r7, r2, lsl #2]
    and r7, r3, #31
    mov r3, #1
    and r2, r3, r2, lsr r7
    add r2, r2, r0
    cmp r2, r1
    ble .l276_37
    movw r0, :lower16:__lasm_errno
    mov r1, #34
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mvn r0, #-2147483648
    b .l276_29
.l276_37:
    cmp r0, r6
    ldrlt r0, [sp, #4]
    ldrlt r0, [r0, #4]
.l276_29:
    add sp, sp, #36
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}

__lasm_read:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #844
    mov r12, r2
    mov r2, #0
    mov r10, r1
    cmp r0, r1
    str r0, [r3, #28]
    str r2, [r3]
    bhs .l277_0
    ldrb r2, [r0]
    sub r2, r2, #45
    clz r2, r2
    lsr r2, r2, #5
    str r2, [r3, #4]
    ldrb r2, [r0]
    cmp r2, #43
    cmpne r2, #45
    addeq r0, r0, #1
    b .l277_1
.l277_0:
    str r2, [r3, #4]
.l277_1:
    movw r7, :lower16:.l277_2
    subs r1, r10, r0
    mov r2, #0
    mov r6, #105
    movlo r1, r2
    movt r7, :upper16:.l277_2
.l277_3:
    cmp r1, r2
    beq .l277_4
    ldrb r5, [r0, r2]
    sub r4, r5, #65
    cmp r4, #26
    addlo r5, r5, #32
    cmp r5, r6
    bne .l277_5
    add r6, r7, r2
    add r2, r2, #1
    cmp r2, #8
    ldrb r6, [r6, #1]
    bne .l277_3
    mov r1, #2
    str r1, [r3]
    mov r1, #8
    b .l277_6
.l277_4:
    mov r2, r1
.l277_5:
    cmp r2, #2
    bls .l277_7
    mov r1, #2
    cmp r2, #8
    str r1, [r3]
    mov r1, #3
    moveq r1, #8
.l277_6:
    add r0, r0, r1
    str r0, [r3, #28]
.l277_8:
    add sp, sp, #844
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l277_7:
    movw r7, :lower16:.l277_9
    mov r2, #0
    mov r6, #110
    movt r7, :upper16:.l277_9
.l277_10:
    cmp r1, r2
    beq .l277_11
    ldrb r5, [r0, r2]
    sub r4, r5, #65
    cmp r4, #26
    addlo r5, r5, #32
    cmp r5, r6
    bne .l277_12
    add r6, r7, r2
    add r2, r2, #1
    cmp r2, #3
    ldrb r6, [r6, #1]
    bne .l277_10
    b .l277_13
.l277_12:
    mov r1, r2
.l277_11:
    cmp r1, #3
    bne .l277_14
.l277_13:
    add r2, r0, #3
    mov r1, #3
    cmp r2, r10
    str r2, [r3, #28]
    str r1, [r3]
    bhs .l277_8
    ldrb r2, [r0, #3]
    cmp r2, #40
    bne .l277_8
    add r2, r0, #4
    cmp r2, r10
    bhs .l277_8
    sub r0, r10, r0
    sub r0, r0, #4
.l277_15:
    ldrb r7, [r2]
    cmp r7, #95
    beq .l277_16
    sub r1, r7, #48
    cmp r1, #10
    blo .l277_16
    sub r1, r7, #65
    cmp r1, #26
    mov r1, r7
    addlo r1, r1, #32
    sub r1, r1, #97
    cmp r1, #25
    bhi .l277_17
.l277_16:
    subs r0, r0, #1
    add r2, r2, #1
    bne .l277_15
    b .l277_8
.l277_14:
    mov r11, #0
    cmp r0, r10
    str r3, [sp, #16]
    str r12, [sp, #12]
    bhs .l277_18
    ldrb r2, [r0]
    cmp r2, #48
    bne .l277_18
    add r1, r0, #1
    mov r2, #0
    cmp r1, r10
    mov r7, #0
    ldrblo r2, [r1]
    sub r3, r2, #65
    cmp r3, #26
    addlo r2, r2, #32
    cmp r2, #120
    bne .l277_19
    add r3, r0, #2
    mov r2, #0
    cmp r3, r10
    bhs .l277_20
    ldrb r3, [r0, #2]
    mov r7, #2
    uxtb r3, r3
    cmp r3, #46
    movweq r7, #3
    add r3, r0, r7
    cmp r3, r10
    bhs .l277_20
    ldrb r2, [r3]
    sub r3, r2, #48
    cmp r3, #10
    blo .l277_21
.l277_20:
    sub r3, r2, #65
    cmp r3, #26
    mvn r3, #0
    addlo r2, r2, #32
    sub r7, r2, #97
    cmp r7, #6
    sublo r3, r2, #87
.l277_21:
    mov r2, #2
    bic r2, r2, r3, lsr #30
    add r0, r0, r2
    mvn r2, r3
    lsr r7, r2, #31
    b .l277_19
.l277_18:
    mov r7, #0
.l277_19:
    cmp r7, #0
    mov r1, #16
    movweq r1, #10
    mov r9, #268435456
    str r1, [sp, #24]
    add r1, sp, #440
    movweq r9, #51712
    add r1, r1, #4
    str r7, [sp, #28]
    movteq r9, #15258
    str r1, [sp, #20]
    mov r1, #0
    mov r7, #1
    mov r8, #0
    mov r2, #0
    mov lr, #0
    mov r5, #0
    str r11, [sp, #440]
    str r1, [sp, #32]
.l277_22:
    cmp r0, r10
    bhs .l277_23
    ldrb r3, [r0]
    cmp lr, #0
    mov r12, lr
    movwne r12, #1
    cmp r3, #46
    cmpeq lr, #0
    beq .l277_24
    sub r6, r3, #48
    cmp r6, #10
    bhs .l277_25
    b .l277_26
.l277_23:
    cmp lr, #0
    mov r12, lr
    movwne r12, #1
    mov r3, #0
.l277_25:
    ldr r1, [sp, #28]
    cmp r1, #0
    beq .l277_27
    sub r4, r3, #65
    cmp r4, #26
    addlo r3, r3, #32
    sub r4, r3, #97
    cmp r4, #5
    bhi .l277_27
    sub r6, r3, #87
.l277_26:
    mov r1, r10
    orrs r10, r6, r11
    add r11, r11, #1
    movne r10, r11
    cmp r10, #780
    ble .l277_28
    ldr r3, [sp, #32]
    orr r3, r6, r3
    str r3, [sp, #32]
    eor r3, r12, #1
    add r8, r8, r3
    b .l277_29
.l277_28:
    ldr r3, [sp, #24]
    sub r8, r8, lr
    mul r7, r7, r3
    mla r2, r2, r3, r6
    cmp r7, r9
    bne .l277_30
    ldr r12, [sp, #440]
    mov r4, #0
    cmp r12, #1
    blt .l277_31
    ldr r5, [sp, #20]
    mov r6, r12
.l277_32:
    ldr r3, [r5]
    mov r7, r4
    subs r6, r6, #1
    umlal r2, r7, r3, r9
    str r2, [r5], #4
    mov r2, r7
    bne .l277_32
    mov r2, r7
.l277_31:
    orrs r4, r2, r4
    mov r7, #1
    addne r3, r12, #1
    strne r3, [sp, #440]
    addne r3, sp, #440
    mov r11, r10
    addne r3, r3, r12, lsl #2
    strne r2, [r3, #4]
    mov r2, #0
.l277_29:
    mov r5, #1
    b .l277_33
.l277_30:
    mov r5, #1
    mov r11, r10
.l277_33:
    mov r10, r1
.l277_34:
    add r0, r0, #1
    b .l277_22
.l277_24:
    mov lr, #1
    b .l277_34
.l277_27:
    cmp r5, #0
    ldr r9, [sp, #16]
    ldr r1, [sp, #12]
    ldr r5, [sp, #28]
    beq .l277_8
    mov lr, r8
    mov r8, r1
    cmp r7, #1
    beq .l277_35
    ldr r12, [sp, #440]
    cmp r12, #1
    blt .l277_36
    add r1, sp, #440
    mov r5, #0
    add r4, r1, #4
    mov r3, r12
.l277_37:
    ldr r1, [r4]
    mov r6, r5
    subs r3, r3, #1
    umlal r2, r6, r1, r7
    str r2, [r4], #4
    mov r2, r6
    bne .l277_37
    mov r2, r6
    b .l277_38
.l277_36:
    mov r5, #0
.l277_38:
    orrs r3, r2, r5
    ldr r5, [sp, #28]
    addne r1, r12, #1
    strne r1, [sp, #440]
    addne r1, sp, #440
    addne r1, r1, r12, lsl #2
    strne r2, [r1, #4]
.l277_35:
    ldr r1, [sp, #32]
    cmp r1, #0
    beq .l277_39
    ldr r12, [sp, #440]
    cmp r12, #1
    blt .l277_40
    add r1, sp, #440
    ldr r4, [sp, #24]
    add r3, r1, #4
    mov r5, #0
    mov r7, #1
    mov r2, r12
.l277_41:
    ldr r1, [r3]
    mov r6, r5
    subs r2, r2, #1
    umlal r7, r6, r1, r4
    str r7, [r3], #4
    mov r7, r6
    bne .l277_41
    ldr r5, [sp, #28]
    cmp r6, #0
    mov r3, r8
    bne .l277_42
    b .l277_43
.l277_39:
    mov r3, r8
    b .l277_44
.l277_40:
    mov r6, #1
    mov r3, r8
.l277_42:
    add r1, r12, #1
    str r1, [sp, #440]
    add r1, sp, #440
    add r1, r1, r12, lsl #2
    str r6, [r1, #4]
.l277_43:
    sub lr, lr, #1
.l277_44:
    str r0, [r9, #28]
    cmp r0, r10
    mov r7, #0
    mov r2, #0
    ldrblo r7, [r0]
    sub r1, r7, #65
    cmp r1, #26
    mov r1, #112
    addlo r7, r7, #32
    cmp r5, #0
    movweq r1, #101
    cmp r7, r1
    bne .l277_45
    add r7, r0, #1
    cmp r7, r10
    bhs .l277_46
    ldrb r1, [r7]
    cmp r1, #45
    beq .l277_47
    cmp r1, #43
    mov r5, #0
    bne .l277_48
.l277_47:
    add r7, r0, #2
    sub r0, r1, #45
    clz r0, r0
    lsr r5, r0, #5
    b .l277_48
.l277_46:
    mov r5, #0
.l277_48:
    cmp r7, r10
    bhs .l277_49
    ldrb r0, [r7]
    sub r12, r0, #58
    cmn r12, #10
    blo .l277_50
    movw r4, #57600
    mvn r1, r7
    add r6, r1, r10
    movt r4, #1525
.l277_51:
    add r1, r2, r2, lsl #2
    cmp r2, r4
    add r1, r0, r1, lsl #1
    sublt r2, r1, #48
    cmp r6, #0
    beq .l277_52
    add r7, r7, #1
    sub r6, r6, #1
    ldrb r0, [r7]
    sub r1, r0, #48
    cmp r1, #9
    bls .l277_51
.l277_50:
    cmn r12, #10
    strhs r7, [r9, #28]
    b .l277_49
.l277_17:
    cmp r7, #41
    addeq r0, r2, #1
    streq r0, [r3, #28]
    b .l277_8
.l277_52:
    mov r7, r10
    str r7, [r9, #28]
.l277_49:
    cmp r5, #0
    ldr r5, [sp, #28]
    rsbne r2, r2, #0
.l277_45:
    ldr r1, [sp, #440]
    mov r7, #0
    mov r4, r9
    ldr r6, [r3, #4]
    str r7, [r4, #12]!
    mov r0, #1
    cmp r1, #0
    str r0, [r9]
    str r7, [r9, #16]
    str r7, [r9, #20]
    str r7, [r9, #24]
    str r6, [r9, #8]
    beq .l277_8
    ldr r1, [r3, #8]
    cmp r5, #0
    str r0, [sp, #36]
    lslne lr, lr, #2
    str r0, [sp, #40]
    movw r0, #21846
    movt r0, #21845
    add r7, r2, lr
    smmul r2, r1, r0
    cmp r5, #0
    asr r1, r7, #31
    add r1, r7, r1, lsr #30
    mov r6, r7
    asrne r6, r1, #2
    add r1, r6, r11
    add r2, r2, r2, lsr #31
    cmp r1, r2
    ble .l277_53
    mvn r0, #-2147483648
    str r0, [r9, #8]
    b .l277_54
.l277_53:
    ldr r2, [r3, #4]
    smmul r0, r2, r0
    add r0, r0, r0, lsr #31
    sub r0, r0, #20
    cmp r1, r0
    bge .l277_55
.l277_54:
    movw r0, :lower16:__lasm_errno
    mov r1, #34
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    b .l277_8
.l277_55:
    cmp r5, #0
    bne .l277_56
    cmp r7, #0
    beq .l277_56
    add r1, sp, #440
    add r0, sp, #36
    movgt r0, r1
    cmp r7, #0
    mov r1, r7
    rsbmi r1, r7, #0
    bl __lasm_fives
    mov r3, r8
.l277_56:
    add r0, sp, #440
    add r1, sp, #36
    mov r2, r7
    str r4, [sp]
    bl __lasm_round
    str r0, [r9, #8]
    b .l277_8
    .section .rodata
.l277_2:
    .asciz "infinity"
.l277_9:
    .asciz "nan"
    .balign 4

strtof:
    push {r4, r5, r6, lr}
    sub sp, sp, #32
    sub r6, r0, #1
    mov r4, r1
    mov r5, r0
.l278_0:
    ldrb r0, [r6, #1]!
    bl isspace
    cmp r0, #0
    bne .l278_0
    movw r2, :lower16:__lasm_formats
    mov r3, sp
    movt r2, :upper16:__lasm_formats
    mov r0, r6
    mvn r1, #0
    bl __lasm_read
    ldr r1, [sp]
    cmp r4, #0
    beq .l278_1
    ldr r0, [sp, #28]
    cmp r1, #0
    moveq r0, r5
    str r0, [r4]
.l278_1:
    movw r0, #0
    cmp r1, #1
    movt r0, #32640
    bgt .l278_2
    cmp r1, #0
    beq .l278_3
    cmp r1, #1
    bne .l278_4
    ldr r1, [sp, #8]
    cmn r1, #-2147483647
    ldrne r0, [sp, #12]
    addne r0, r0, r1, lsl #23
    addne r0, r0, #1056964608
    b .l278_5
.l278_2:
    cmp r1, #2
    beq .l278_5
    cmp r1, #3
    bne .l278_4
    add r0, r0, #4194304
    b .l278_5
.l278_4:
    mov r0, #0
.l278_5:
    ldr r1, [sp, #4]
    orr r0, r0, r1, lsl #31
.l278_6:
    vmov s0, r0
    add sp, sp, #32
    pop {r4, r5, r6, pc}
.l278_3:
    mov r0, #0
    b .l278_6

strtof.soft:
    push {r4, r5, r6, lr}
    sub sp, sp, #32
    sub r6, r0, #1
    mov r4, r1
    mov r5, r0
.l279_0:
    ldrb r0, [r6, #1]!
    bl isspace
    cmp r0, #0
    bne .l279_0
    movw r2, :lower16:__lasm_formats
    mov r3, sp
    movt r2, :upper16:__lasm_formats
    mov r0, r6
    mvn r1, #0
    bl __lasm_read
    ldr r1, [sp]
    cmp r4, #0
    beq .l279_1
    ldr r0, [sp, #28]
    cmp r1, #0
    moveq r0, r5
    str r0, [r4]
.l279_1:
    movw r0, #0
    cmp r1, #1
    movt r0, #32640
    bgt .l279_2
    cmp r1, #0
    beq .l279_3
    cmp r1, #1
    bne .l279_4
    ldr r1, [sp, #8]
    cmn r1, #-2147483647
    ldrne r0, [sp, #12]
    addne r0, r0, r1, lsl #23
    addne r0, r0, #1056964608
    b .l279_5
.l279_2:
    cmp r1, #2
    beq .l279_5
    cmp r1, #3
    bne .l279_4
    add r0, r0, #4194304
    b .l279_5
.l279_4:
    mov r0, #0
.l279_5:
    ldr r1, [sp, #4]
    orr r0, r0, r1, lsl #31
.l279_6:
    add sp, sp, #32
    pop {r4, r5, r6, pc}
.l279_3:
    mov r0, #0
    b .l279_6

strtod:
    push {r4, r5, r6, lr}
    sub sp, sp, #32
    sub r6, r0, #1
    mov r4, r1
    mov r5, r0
.l280_0:
    ldrb r0, [r6, #1]!
    bl isspace
    cmp r0, #0
    bne .l280_0
    movw r0, :lower16:__lasm_formats
    mov r3, sp
    movt r0, :upper16:__lasm_formats
    add r2, r0, #12
    mov r0, r6
    mvn r1, #0
    bl __lasm_read
    ldr r2, [sp]
    cmp r4, #0
    beq .l280_1
    ldr r0, [sp, #28]
    cmp r2, #0
    moveq r0, r5
    str r0, [r4]
.l280_1:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    cmp r2, #1
    bgt .l280_2
    cmp r2, #0
    beq .l280_3
    cmp r2, #1
    bne .l280_4
    ldr r2, [sp, #8]
    cmn r2, #-2147483647
    beq .l280_5
    movw r3, #1022
    ldr r1, [sp, #16]
    add r2, r2, r3
    ldr r0, [sp, #12]
    add r1, r1, r2, lsl #20
    b .l280_5
.l280_2:
    cmp r2, #2
    beq .l280_5
    cmp r2, #3
    bne .l280_4
    movw r1, #0
    movt r1, #32760
    b .l280_5
.l280_4:
    mov r1, #0
.l280_5:
    ldr r2, [sp, #4]
    orr r1, r1, r2, lsl #31
    vmov d0, r0, r1
.l280_6:
    add sp, sp, #32
    pop {r4, r5, r6, pc}
.l280_3:
    vmov d0, r0, r0
    b .l280_6

strtod.soft:
    push {r4, r5, r6, lr}
    sub sp, sp, #32
    sub r6, r0, #1
    mov r4, r1
    mov r5, r0
.l281_0:
    ldrb r0, [r6, #1]!
    bl isspace
    cmp r0, #0
    bne .l281_0
    movw r0, :lower16:__lasm_formats
    mov r3, sp
    movt r0, :upper16:__lasm_formats
    add r2, r0, #12
    mov r0, r6
    mvn r1, #0
    bl __lasm_read
    ldr r2, [sp]
    cmp r4, #0
    beq .l281_1
    ldr r0, [sp, #28]
    cmp r2, #0
    moveq r0, r5
    str r0, [r4]
.l281_1:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    cmp r2, #1
    bgt .l281_2
    cmp r2, #0
    beq .l281_3
    cmp r2, #1
    bne .l281_4
    ldr r2, [sp, #8]
    cmn r2, #-2147483647
    beq .l281_5
    movw r3, #1022
    ldr r1, [sp, #16]
    add r2, r2, r3
    ldr r0, [sp, #12]
    add r1, r1, r2, lsl #20
    b .l281_5
.l281_2:
    cmp r2, #2
    beq .l281_5
    cmp r2, #3
    bne .l281_4
    movw r1, #0
    movt r1, #32760
    b .l281_5
.l281_4:
    mov r1, #0
.l281_5:
    ldr r2, [sp, #4]
    orr r1, r1, r2, lsl #31
    vmov d16, r0, r1
.l281_6:
    vmov r0, r1, d16
    add sp, sp, #32
    pop {r4, r5, r6, pc}
.l281_3:
    vmov d16, r0, r0
    b .l281_6

strtold:
    push {r4, r5, r6, lr}
    sub sp, sp, #32
    sub r6, r0, #1
    mov r4, r1
    mov r5, r0
.l282_0:
    ldrb r0, [r6, #1]!
    bl isspace
    cmp r0, #0
    bne .l282_0
    movw r0, :lower16:__lasm_formats
    mov r3, sp
    movt r0, :upper16:__lasm_formats
    add r2, r0, #24
    mov r0, r6
    mvn r1, #0
    bl __lasm_read
    ldr r2, [sp]
    cmp r4, #0
    beq .l282_1
    ldr r0, [sp, #28]
    cmp r2, #0
    moveq r0, r5
    str r0, [r4]
.l282_1:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    cmp r2, #1
    bgt .l282_2
    cmp r2, #0
    beq .l282_3
    cmp r2, #1
    bne .l282_4
    ldr r2, [sp, #8]
    cmn r2, #-2147483647
    beq .l282_5
    movw r3, #1022
    ldr r1, [sp, #16]
    add r2, r2, r3
    ldr r0, [sp, #12]
    add r1, r1, r2, lsl #20
    b .l282_5
.l282_2:
    cmp r2, #2
    beq .l282_5
    cmp r2, #3
    bne .l282_4
    movw r1, #0
    movt r1, #32760
    b .l282_5
.l282_4:
    mov r1, #0
.l282_5:
    ldr r2, [sp, #4]
    orr r1, r1, r2, lsl #31
    vmov d0, r0, r1
.l282_6:
    add sp, sp, #32
    pop {r4, r5, r6, pc}
.l282_3:
    vmov d0, r0, r0
    b .l282_6

strtold.soft:
    push {r4, r5, r6, lr}
    sub sp, sp, #32
    sub r6, r0, #1
    mov r4, r1
    mov r5, r0
.l283_0:
    ldrb r0, [r6, #1]!
    bl isspace
    cmp r0, #0
    bne .l283_0
    movw r0, :lower16:__lasm_formats
    mov r3, sp
    movt r0, :upper16:__lasm_formats
    add r2, r0, #24
    mov r0, r6
    mvn r1, #0
    bl __lasm_read
    ldr r2, [sp]
    cmp r4, #0
    beq .l283_1
    ldr r0, [sp, #28]
    cmp r2, #0
    moveq r0, r5
    str r0, [r4]
.l283_1:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    cmp r2, #1
    bgt .l283_2
    cmp r2, #0
    beq .l283_3
    cmp r2, #1
    bne .l283_4
    ldr r2, [sp, #8]
    cmn r2, #-2147483647
    beq .l283_5
    movw r3, #1022
    ldr r1, [sp, #16]
    add r2, r2, r3
    ldr r0, [sp, #12]
    add r1, r1, r2, lsl #20
    b .l283_5
.l283_2:
    cmp r2, #2
    beq .l283_5
    cmp r2, #3
    bne .l283_4
    movw r1, #0
    movt r1, #32760
    b .l283_5
.l283_4:
    mov r1, #0
.l283_5:
    ldr r2, [sp, #4]
    orr r1, r1, r2, lsl #31
    vmov d16, r0, r1
.l283_6:
    vmov r0, r1, d16
    add sp, sp, #32
    pop {r4, r5, r6, pc}
.l283_3:
    vmov d16, r0, r0
    b .l283_6

atof:
    mov r1, #0
    b strtod

__lasm_float_text:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #4
    mov r4, r0
    mov r10, #1
    mov r8, #101
    mov r7, #0
    cmp r1, #0
    beq .l285_0
    mov r9, r1
    ldr r1, [r4, #20]
    cmp r1, #0
    beq .l285_1
    ldr r0, [r4, #4]
    ldr r3, [r4, #8]
    cmp r0, r3
    bhs .l285_2
    ldr r1, [r4]
    ldrb r0, [r1, r0]
    b .l285_3
.l285_1:
    ldrd r0, r1, [r4]
    ldrb r0, [r0, r1]
    cmp r0, #0
    bne .l285_3
    b .l285_4
.l285_2:
    mov r0, r4
    blx r1
    cmp r0, #0
    bmi .l285_4
.l285_3:
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
    cmp r0, #45
    cmpne r0, #43
    bne .l285_5
    ldr r0, [r4, #4]
    subs r9, r9, #1
    add r0, r0, #1
    str r0, [r4, #4]
    beq .l285_0
    ldr r1, [r4, #20]
    cmp r1, #0
    beq .l285_6
    ldr r2, [r4, #8]
    cmp r0, r2
    bhs .l285_7
    ldr r1, [r4]
    ldrb r0, [r1, r0]
    b .l285_8
.l285_0:
    mov r5, #0
    b .l285_9
.l285_6:
    ldr r1, [r4]
    ldrb r0, [r1, r0]
    cmp r0, #0
    bne .l285_8
    b .l285_4
.l285_7:
    mov r0, r4
    blx r1
    cmp r0, #0
    bmi .l285_4
.l285_8:
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
.l285_5:
    cmp r0, #48
    beq .l285_10
    cmp r0, #110
    beq .l285_11
    cmp r0, #105
    bne .l285_4
    movw r5, :lower16:.l285_12
    sub r10, r9, #3
    mov r6, #0
    mov r7, #105
    movt r5, :upper16:.l285_12
.l285_13:
    cmp r9, r6
    mov r0, #0
    beq .l285_14
    ldr r1, [r4, #20]
    cmp r1, #0
    beq .l285_15
    ldr r0, [r4, #4]
    ldr r3, [r4, #8]
    cmp r0, r3
    bhs .l285_16
    ldr r1, [r4]
    ldrb r0, [r1, r0]
    b .l285_14
.l285_15:
    ldrd r0, r1, [r4]
    ldrb r0, [r0, r1]
    cmp r0, #0
    beq .l285_17
.l285_14:
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
.l285_18:
    cmp r0, r7
    bne .l285_19
    ldr r0, [r4, #4]
    add r1, r0, #1
    add r0, r5, r6
    str r1, [r4, #4]
    add r6, r6, #1
    ldrb r7, [r0, #1]
    cmp r6, #3
    bne .l285_13
    b .l285_20
.l285_16:
    mov r0, r4
    blx r1
    cmp r0, #0
    bpl .l285_14
.l285_17:
    mov r0, #0
    b .l285_18
.l285_4:
    mov r5, r9
.l285_9:
    mov r6, #0
    b .l285_21
.l285_11:
    movw r10, :lower16:.l285_22
    sub r8, r9, #3
    mov r5, #110
    mov r7, #0
    movt r10, :upper16:.l285_22
    mov r6, #0
.l285_23:
    adds r11, r9, r7
    mov r0, #0
    beq .l285_24
    ldr r1, [r4, #20]
    cmp r1, #0
    beq .l285_25
    ldr r0, [r4, #4]
    ldr r3, [r4, #8]
    cmp r0, r3
    bhs .l285_26
    ldr r1, [r4]
    ldrb r0, [r1, r0]
    b .l285_24
.l285_25:
    ldrd r0, r1, [r4]
    ldrb r0, [r0, r1]
    cmp r0, #0
    beq .l285_27
.l285_24:
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
.l285_28:
    cmp r0, r5
    bne .l285_29
    sub r1, r10, r7
    ldr r0, [r4, #4]
    sub r7, r7, #1
    ldrb r5, [r1, #1]
    add r0, r0, #1
    str r0, [r4, #4]
    cmn r7, #3
    clz r0, r5
    lsr r6, r0, #5
    bne .l285_23
    b .l285_30
.l285_26:
    mov r0, r4
    blx r1
    cmp r0, #0
    bpl .l285_24
.l285_27:
    mov r0, #0
    b .l285_28
.l285_10:
    ldr r0, [r4, #4]
    subs r5, r9, #1
    add r0, r0, #1
    str r0, [r4, #4]
    beq .l285_31
    ldr r1, [r4, #20]
    cmp r1, #0
    beq .l285_32
    ldr r2, [r4, #8]
    cmp r0, r2
    bhs .l285_33
    ldr r1, [r4]
    ldrb r0, [r1, r0]
    b .l285_34
.l285_30:
    mov r11, r8
.l285_29:
    mvn r0, #0
    subs r0, r11, r0
    movwne r0, #1
    and r6, r6, r0
    b .l285_35
.l285_20:
    mov r0, #0
    cmp r9, #2
    beq .l285_19
    cmp r9, #3
    beq .l285_36
    ldr r2, [r4, #20]
    cmp r2, #0
    beq .l285_37
    ldr r0, [r4, #8]
    cmp r1, r0
    bhs .l285_38
    ldr r0, [r4]
    ldrb r0, [r0, r1]
    b .l285_36
.l285_19:
    mov r6, #0
    b .l285_35
.l285_31:
    mov r0, #0
    b .l285_34
.l285_32:
    ldr r1, [r4]
    ldrb r0, [r1, r0]
    cmp r0, #0
    beq .l285_39
.l285_34:
    sub r1, r0, #65
    mov r10, #1
    cmp r1, #26
    mov r6, #1
    addlo r0, r0, #32
    cmp r0, #120
    bne .l285_21
    ldr r0, [r4, #4]
    sub r5, r9, #2
    mov r10, #0
    mov r8, #112
    add r0, r0, #1
    str r0, [r4, #4]
    b .l285_9
.l285_33:
    mov r0, r4
    blx r1
    cmp r0, #0
    bpl .l285_34
.l285_39:
    mov r10, #1
    mov r6, #1
    b .l285_21
.l285_40:
    mov r7, #1
.l285_41:
    ldr r0, [r4, #4]
    add r0, r0, #1
    str r0, [r4, #4]
.l285_21:
    sub r5, r5, #1
    cmn r5, #1
    beq .l285_42
    ldr r1, [r4, #20]
    cmp r1, #0
    beq .l285_43
    ldr r0, [r4, #4]
    ldr r3, [r4, #8]
    cmp r0, r3
    bhs .l285_44
    ldr r1, [r4]
    ldrb r0, [r1, r0]
    b .l285_45
.l285_42:
    mov r0, #0
    b .l285_45
.l285_43:
    ldrd r0, r1, [r4]
    ldrb r0, [r0, r1]
    cmp r0, #0
    beq .l285_46
.l285_45:
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
    sub r1, r0, #48
    cmp r1, #10
    bhs .l285_47
    b .l285_48
.l285_44:
    mov r0, r4
    blx r1
    cmp r0, #0
    bpl .l285_45
.l285_46:
    mov r0, #0
.l285_47:
    cmp r10, #0
    bne .l285_49
    sub r1, r0, #65
    cmp r1, #26
    mov r1, r0
    addlo r1, r1, #32
    sub r1, r1, #97
    cmp r1, #6
    bhs .l285_49
.l285_48:
    mov r6, #1
    b .l285_41
.l285_49:
    cmp r0, #46
    cmpeq r7, #0
    beq .l285_40
    cmp r6, #0
    beq .l285_35
    cmp r0, r8
    bne .l285_35
    ldr r0, [r4, #4]
    cmp r5, #0
    add r0, r0, #1
    str r0, [r4, #4]
    beq .l285_50
    ldr r1, [r4, #20]
    cmp r1, #0
    beq .l285_51
    ldr r2, [r4, #8]
    cmp r0, r2
    bhs .l285_52
    ldr r1, [r4]
    ldrb r0, [r1, r0]
    b .l285_53
.l285_50:
    mov r5, #0
    b .l285_54
.l285_51:
    ldr r1, [r4]
    ldrb r0, [r1, r0]
    cmp r0, #0
    bne .l285_53
    b .l285_54
.l285_52:
    mov r0, r4
    blx r1
    cmp r0, #0
    bmi .l285_54
.l285_53:
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
    cmp r0, #43
    cmpne r0, #45
    beq .l285_55
    b .l285_54
.l285_37:
    ldr r0, [r4]
    ldrb r0, [r0, r1]
    cmp r0, #0
    beq .l285_56
.l285_36:
    sub r1, r0, #65
    mov r6, #1
    cmp r1, #26
    addlo r0, r0, #32
    cmp r0, #105
    bne .l285_35
    sub r8, r9, #8
    movw r9, :lower16:.l285_57
    mov r5, #105
    mov r6, #0
    movt r9, :upper16:.l285_57
    mov r7, #0
.l285_58:
    adds r11, r10, r6
    mov r0, #0
    beq .l285_59
    ldr r1, [r4, #20]
    cmp r1, #0
    beq .l285_60
    ldr r0, [r4, #4]
    ldr r3, [r4, #8]
    cmp r0, r3
    bhs .l285_61
    ldr r1, [r4]
    ldrb r0, [r1, r0]
    b .l285_59
.l285_60:
    ldrd r0, r1, [r4]
    ldrb r0, [r0, r1]
    cmp r0, #0
    beq .l285_62
.l285_59:
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
.l285_63:
    cmp r0, r5
    bne .l285_64
    sub r1, r9, r6
    ldr r0, [r4, #4]
    sub r6, r6, #1
    ldrb r5, [r1, #1]
    add r0, r0, #1
    str r0, [r4, #4]
    cmn r6, #5
    clz r0, r5
    lsr r7, r0, #5
    bne .l285_58
    b .l285_65
.l285_61:
    mov r0, r4
    blx r1
    cmp r0, #0
    bpl .l285_59
.l285_62:
    mov r0, #0
    b .l285_63
.l285_65:
    mov r11, r8
.l285_64:
    mvn r0, #0
    subs r0, r11, r0
    movwne r0, #1
    and r6, r7, r0
    b .l285_35
.l285_38:
    mov r0, r4
    blx r2
    cmp r0, #0
    bpl .l285_36
.l285_56:
    mov r6, #1
.l285_35:
    mov r0, r6
    add sp, sp, #4
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l285_55:
    ldr r0, [r4, #4]
    sub r5, r5, #1
    add r0, r0, #1
    str r0, [r4, #4]
.l285_54:
    cmp r5, #0
    beq .l285_66
    ldr r1, [r4, #20]
    cmp r1, #0
    beq .l285_67
    ldr r0, [r4, #4]
    ldr r3, [r4, #8]
    cmp r0, r3
    bhs .l285_68
    ldr r1, [r4]
    ldrb r0, [r1, r0]
    b .l285_69
.l285_66:
    mov r0, #0
    b .l285_69
.l285_67:
    ldrd r0, r1, [r4]
    ldrb r0, [r0, r1]
    cmp r0, #0
    bne .l285_69
    b .l285_35
.l285_68:
    mov r0, r4
    blx r1
    cmp r0, #0
    bmi .l285_35
.l285_69:
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
    sub r0, r0, #48
    cmp r0, #9
    bls .l285_55
    b .l285_35
    .section .rodata
.l285_12:
    .asciz "inf"
.l285_22:
    .asciz "nan"
.l285_57:
    .asciz "inity"
    .balign 4

__lasm_scan:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #76
    mov r6, r0
    ldrb r0, [r1]
    str r3, [sp, #8]
    cmp r0, #0
    str r2, [sp, #12]
    beq .l286_0
    mov r8, r1
    mov r9, #0
.l286_1:
    bl isspace
    cmp r0, #0
    beq .l286_2
.l286_3:
    ldr r1, [r6, #20]
    cmp r1, #0
    beq .l286_4
    ldr r0, [r6, #4]
    ldr r3, [r6, #8]
    cmp r0, r3
    bhs .l286_5
    ldr r1, [r6]
    ldrb r0, [r1, r0]
    b .l286_6
.l286_4:
    ldrd r0, r1, [r6]
    ldrb r0, [r0, r1]
    cmp r0, #0
    mvneq r0, #0
    b .l286_6
.l286_5:
    mov r0, r6
    blx r1
.l286_6:
    bl isspace
    cmp r0, #0
    beq .l286_7
    ldr r0, [r6, #4]
    add r0, r0, #1
    str r0, [r6, #4]
    b .l286_3
.l286_2:
    ldrb r1, [r8]
    cmp r1, #37
    bne .l286_8
    mov r1, r8
    mov r4, #0
    ldrb r0, [r1, #1]!
    str r0, [sp, #24]
    sub r0, r0, #42
    str r9, [sp, #28]
    clz r0, r0
    lsr r2, r0, #5
    ldrb r0, [r1, r2]!
    sub r3, r0, #48
    cmp r3, #9
    bhi .l286_9
    add r1, r8, r2
    mov r5, #0
    add r1, r1, #2
.l286_10:
    add r2, r5, r5, lsl #2
    ldrb r9, [r1], #1
    add r0, r0, r2, lsl #1
    sub r5, r0, #48
    sub r0, r9, #48
    cmp r0, #10
    mov r0, r9
    blo .l286_10
    sub r1, r1, #1
    b .l286_11
.l286_8:
    ldr r2, [r6, #20]
    cmp r2, #0
    beq .l286_12
    ldr r0, [r6, #4]
    ldr r3, [r6, #8]
    cmp r0, r3
    bhs .l286_13
    ldr r2, [r6]
    ldrb r0, [r2, r0]
    b .l286_14
.l286_9:
    mov r5, #0
    mov r9, r0
.l286_11:
    add r10, r1, #2
    add r11, r1, #1
    mov r7, #4
.l286_15:
    cmp r9, #109
    bgt .l286_16
    cmp r9, #105
    bgt .l286_17
    cmp r9, #76
    beq .l286_18
    cmp r9, #104
    bne .l286_19
    add r0, r7, r7, lsr #31
    asr r7, r0, #1
    b .l286_20
.l286_16:
    cmp r9, #115
    ble .l286_21
    cmp r9, #116
    cmpne r9, #122
    bne .l286_19
    mov r7, #4
    b .l286_20
.l286_17:
    cmp r9, #106
    beq .l286_22
    cmp r9, #108
    bne .l286_19
    cmp r4, #0
    mov r7, #8
    movweq r7, #4
    add r4, r4, #1
    b .l286_20
.l286_21:
    cmp r9, #113
    bne .l286_23
.l286_22:
    mov r7, #8
    b .l286_20
.l286_18:
    mov r7, #16
.l286_20:
    ldrb r9, [r11], #1
    add r10, r10, #1
    b .l286_15
.l286_23:
    cmp r9, #110
    bne .l286_19
    ldr r0, [sp, #24]
    sub r8, r11, #1
    cmp r0, #42
    bne .l286_24
    ldr r9, [sp, #28]
    b .l286_7
.l286_19:
    and r0, r9, #239
    orr r8, r9, #32
    cmp r0, #67
    moveq r9, r8
    movweq r4, #1
    uxtb r0, r9
    cmp r0, #91
    cmpne r0, #99
    bne .l286_25
.l286_26:
    ldr r1, [r6, #20]
    cmp r1, #0
    beq .l286_27
    ldr r0, [r6, #4]
    ldr r3, [r6, #8]
    cmp r0, r3
    bhs .l286_28
    ldr r1, [r6]
    ldrb r0, [r1, r0]
    b .l286_29
.l286_30:
    ldr r0, [r6, #4]
    add r0, r0, #1
    str r0, [r6, #4]
.l286_25:
    ldr r1, [r6, #20]
    cmp r1, #0
    beq .l286_31
    ldr r0, [r6, #4]
    ldr r3, [r6, #8]
    cmp r0, r3
    bhs .l286_32
    ldr r1, [r6]
    ldrb r0, [r1, r0]
    b .l286_33
.l286_31:
    ldrd r0, r1, [r6]
    ldrb r0, [r0, r1]
    cmp r0, #0
    mvneq r0, #0
    b .l286_33
.l286_32:
    mov r0, r6
    blx r1
.l286_33:
    bl isspace
    cmp r0, #0
    bne .l286_30
    b .l286_26
.l286_12:
    ldm r6, {r0, r3}
    ldrb r0, [r0, r3]
    cmp r0, #0
    mvneq r0, #0
    b .l286_14
.l286_13:
    mov r0, r6
    blx r2
    ldrb r1, [r8]
.l286_14:
    cmp r0, r1
    bne .l286_34
    ldr r0, [r6, #4]
    add r0, r0, #1
    str r0, [r6, #4]
    b .l286_7
.l286_24:
    ldr r2, [sp, #12]
    mov r12, #0
    ldr r9, [sp, #28]
    ldr r0, [r2]
    add r1, r0, #4
    str r1, [r2]
    ldr r2, [r6, #24]
    ldr r1, [r6, #4]
    ldr r0, [r0]
    cmp r2, #0
    cmpne r1, #0
    bne .l286_35
    mov r2, r1
    b .l286_36
.l286_27:
    ldrd r0, r1, [r6]
    ldrb r0, [r0, r1]
    cmp r0, #0
    bne .l286_29
    b .l286_37
.l286_28:
    mov r0, r6
    blx r1
    cmn r0, #1
    ble .l286_37
.l286_29:
    cmp r9, #37
    sub r1, r11, #1
    str r1, [sp, #36]
    bne .l286_38
    cmp r0, #37
    bne .l286_39
    ldr r0, [r6, #4]
    ldr r9, [sp, #28]
    add r0, r0, #1
    str r0, [r6, #4]
.l286_40:
    ldr r8, [sp, #36]
    b .l286_7
.l286_38:
    mvn r0, #90
    cmp r9, #99
    mvn r12, #-2147483648
    uxtab r0, r0, r9
    movweq r12, #1
    cmp r5, #0
    movne r12, r5
    cmp r0, #24
    bhi .l286_41
    movw r2, #257
    mov r1, #1
    movt r2, #256
    tst r2, r1, lsl r0
    beq .l286_41
    ldr r0, [sp, #24]
    mov r5, #0
    cmp r0, #42
    beq .l286_42
    ldr r2, [sp, #12]
    ldr r0, [r2]
    add r1, r0, #4
    str r1, [r2]
    ldr r5, [r0]
.l286_42:
    cmp r9, #91
    bne .l286_43
    ldrb r0, [r11]
    mov r1, r10
    sub r0, r0, #94
    clz r0, r0
    lsr r0, r0, #5
    ldrb r2, [r11, r0]
.l286_44:
    cmp r2, #0
    beq .l286_39
    ldrb r2, [r1, r0]
    add r1, r1, #1
    cmp r2, #93
    bne .l286_44
    add r0, r1, r0
    sub r0, r0, #1
    str r0, [sp, #36]
.l286_43:
    mov r0, #0
    str r4, [sp, #20]
    str r0, [sp, #44]
    str r0, [sp, #40]
    mov r0, #1
    str r0, [sp, #32]
.l286_45:
    ldr r1, [r6, #20]
    cmp r1, #0
    beq .l286_46
    ldr r0, [r6, #4]
    ldr r3, [r6, #8]
    cmp r0, r3
    bhs .l286_47
    ldr r1, [r6]
    ldrb r7, [r1, r0]
    b .l286_48
.l286_46:
    ldrd r0, r1, [r6]
    ldrb r7, [r0, r1]
    cmp r7, #0
    mvneq r7, #0
    b .l286_48
.l286_47:
    mov r0, r6
    mov r7, r12
    blx r1
    mov r12, r7
    mov r7, r0
.l286_48:
    ldr r0, [r6, #24]
    cmp r0, #0
    beq .l286_49
    cmn r7, #1
    ble .l286_49
    and r0, r7, #192
    mov r8, #0
    cmp r0, #128
    bne .l286_50
    b .l286_51
.l286_49:
    cmp r7, #0
    bmi .l286_52
.l286_50:
    cmp r12, #0
    beq .l286_52
    cmp r9, #115
    bne .l286_53
    mov r0, r7
    mov r8, r5
    mov r5, r12
    bl isspace
    mov r12, r5
    mov r5, r8
    mvn r8, #0
    cmp r0, #0
    beq .l286_51
    b .l286_52
.l286_53:
    mvn r8, #0
    cmp r9, #91
    bne .l286_51
    ldrb r1, [r11]
    str r12, [sp, #16]
    sub r0, r1, #94
    clz r0, r0
    lsr lr, r0, #5
    ldr r0, [sp, #36]
    add r2, r11, lr
    cmp r2, r0
    bhs .l286_54
    mov r3, lr
    str r1, [sp, #4]
.l286_55:
    mov r0, r11
    ldrb r1, [r0, r3]!
    cmp r1, #45
    bne .l286_56
    cmp r0, r2
    bls .l286_56
    ldr r12, [sp, #36]
    add r0, r10, r3
    cmp r0, r12
    bhs .l286_56
    add r1, r11, r3
    ldrb r1, [r1, #-1]
    cmp r7, r1
    blt .l286_57
    ldrb r0, [r0]
    cmp r7, r0
    bhi .l286_57
    b .l286_58
.l286_56:
    cmp r7, r1
    beq .l286_58
.l286_57:
    add r3, r3, #1
    ldr r1, [sp, #36]
    add r0, r11, r3
    cmp r0, r1
    blo .l286_55
    b .l286_54
.l286_58:
    ldr r0, [sp, #4]
    subs lr, r0, #94
    movwne lr, #1
.l286_54:
    ldr r12, [sp, #16]
    cmp lr, #0
    beq .l286_52
.l286_51:
    mov r0, #0
    cmp r5, #0
    str r0, [sp, #32]
    beq .l286_59
    cmp r4, #0
    beq .l286_60
    add r1, sp, #75
    add r3, sp, #40
    mov r0, r5
    mov r2, #1
    mov r4, r12
    strb r7, [sp, #75]
    bl mbrtowc
    cmn r0, #1
    beq .l286_61
    mov r1, #4
    bic r0, r1, r0, lsr #29
    mov r12, r4
    ldr r4, [sp, #20]
    add r0, r5, r0
    b .l286_59
.l286_60:
    strb r7, [r5], #1
    mov r0, r5
.l286_59:
    ldr r1, [r6, #4]
    add r12, r8, r12
    mov r5, r0
    add r1, r1, #1
    str r1, [r6, #4]
    b .l286_45
.l286_35:
    ldr r3, [r6]
    mov r2, r1
.l286_62:
    ldrb r5, [r3], #1
    and r5, r5, #192
    cmp r5, #128
    subeq r2, r2, #1
    subs r1, r1, #1
    bne .l286_62
.l286_36:
    cmp r7, #8
    mov r1, #8
    movge r7, r1
    cmp r7, #2
    beq .l286_63
    cmp r7, #4
    beq .l286_64
    cmp r7, #8
    bne .l286_65
    stm r0, {r2, r12}
    b .l286_7
.l286_52:
    ldr r1, [sp, #32]
    mov r0, #1
    tst r1, #1
    beq .l286_66
    ldr r9, [sp, #28]
    str r9, [sp]
    b .l286_67
.l286_64:
    str r2, [r0]
    b .l286_7
.l286_63:
    strh r2, [r0]
    b .l286_7
.l286_65:
    strb r2, [r0]
    b .l286_7
.l286_41:
    sub r0, r9, #65
    cmp r0, #26
    mvn r0, #96
    movhs r8, r9
    uxtab r0, r0, r8
    cmp r0, #23
    bhi .l286_39
    ldr r9, [sp, #28]
    movw r1, #49418
    mov r2, #1
    movt r1, #144
    tst r1, r2, lsl r0
    beq .l286_68
    ldr r1, [r6, #20]
    cmp r8, #112
    movweq r7, #4
    mov r10, r8
    cmp r1, #0
    beq .l286_69
    ldr r0, [r6, #4]
    ldr r3, [r6, #8]
    cmp r0, r3
    bhs .l286_70
    ldr r1, [r6]
    ldrb r1, [r1, r0]
    b .l286_71
.l286_66:
    cmp r9, #99
    ldr r9, [sp, #28]
    ldr r8, [sp, #36]
    mov r0, #0
    cmpne r5, #0
    beq .l286_72
    cmp r4, #0
    strbeq r0, [r5]
    strne r0, [r5]
.l286_72:
    ldr r0, [sp, #24]
    subs r0, r0, #42
    movwne r0, #1
    add r9, r9, r0
    mov r0, #4
    b .l286_73
.l286_61:
    ldr r9, [sp, #28]
    cmp r9, #0
    mov r0, r9
    mvneq r0, #0
    str r0, [sp]
    mov r0, #1
    b .l286_67
.l286_68:
    mov r1, #113
    tst r1, r2, lsl r0
    beq .l286_74
    mov r0, r6
    mov r1, r12
    ldr r5, [r6, #4]
    bl __lasm_float_text
    cmp r0, #0
    beq .l286_74
    ldr r0, [sp, #24]
    cmp r0, #42
    beq .l286_40
    cmp r4, #0
    mov r1, r4
    movwne r1, #1
    cmp r7, #16
    movweq r1, #2
    movw r2, :lower16:__lasm_formats
    ldrd r10, r11, [r6]
    add r1, r1, r1, lsl #1
    movt r2, :upper16:__lasm_formats
    add r3, sp, #40
    add r2, r2, r1, lsl #2
    add r0, r10, r5
    add r1, r10, r11
    bl __lasm_read
    ldr r3, [sp, #12]
    cmp r7, #16
    ldr r1, [sp, #40]
    ldr r0, [r3]
    add r2, r0, #4
    str r2, [r3]
    ldr r0, [r0]
    bne .l286_75
    mov r2, #0
    cmp r1, #3
    beq .l286_76
    ldr r8, [sp, #36]
    movw r3, #0
    movt r3, #32752
    cmp r1, #2
    bne .l286_77
    b .l286_78
.l286_69:
    ldrd r0, r1, [r6]
    ldrb r0, [r0, r1]
    cmp r0, #0
    mov r1, r0
    beq .l286_79
.l286_71:
    sub r0, r1, #65
    cmp r0, #26
    addlo r1, r1, #32
    str r1, [sp, #16]
    b .l286_80
.l286_70:
    mov r0, r6
    mov r4, r12
    blx r1
    mov r12, r4
    mov r1, r0
    cmp r0, #0
    bpl .l286_71
.l286_79:
    mov r0, #0
    str r0, [sp, #16]
.l286_80:
    mov r9, #0
    cmp r10, #105
    beq .l286_81
    mov r1, r10
    mov r9, #8
    cmp r10, #111
    beq .l286_81
    and r0, r1, #247
    mov r9, #16
    cmp r0, #112
    beq .l286_81
    cmp r1, #98
    mov r9, #10
    movweq r9, #2
.l286_81:
    ldr r0, [sp, #16]
    cmp r0, #45
    beq .l286_82
    ldr r1, [r6, #20]
    cmp r1, #0
    beq .l286_83
    ldr r0, [r6, #4]
    ldr r3, [r6, #8]
    cmp r0, r3
    bhs .l286_84
    ldr r1, [r6]
    ldrb r0, [r1, r0]
    b .l286_85
.l286_83:
    ldrd r0, r1, [r6]
    ldrb r0, [r0, r1]
    cmp r0, #0
    bne .l286_85
    b .l286_86
.l286_84:
    mov r0, r6
    mov r4, r12
    blx r1
    mov r12, r4
    cmp r0, #0
    bmi .l286_86
.l286_85:
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
    cmp r0, #43
    bne .l286_86
.l286_82:
    ldr r0, [r6, #4]
    subs r12, r12, #1
    add r0, r0, #1
    str r0, [r6, #4]
    beq .l286_87
.l286_86:
    ldr r1, [r6, #20]
    cmp r1, #0
    beq .l286_88
    ldr r0, [r6, #4]
    ldr r3, [r6, #8]
    cmp r0, r3
    bhs .l286_89
    ldr r1, [r6]
    ldrb r0, [r1, r0]
    b .l286_90
.l286_88:
    ldrd r0, r1, [r6]
    mov r5, r12
    ldrb r0, [r0, r1]
    cmp r0, #0
    bne .l286_90
    b .l286_91
.l286_87:
    mov r0, #0
    mov r12, #0
    b .l286_90
.l286_89:
    mov r0, r6
    mov r4, r12
    blx r1
    mov r12, r4
    cmp r0, #0
    mov r5, r4
    bmi .l286_91
.l286_90:
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
    cmp r0, #48
    bne .l286_92
    ldr r0, [r6, #4]
    subs r5, r12, #1
    add r0, r0, #1
    str r0, [r6, #4]
    beq .l286_93
    ldr r1, [r6, #20]
    cmp r1, #0
    beq .l286_94
    ldr r2, [r6, #8]
    cmp r0, r2
    bhs .l286_95
    ldr r1, [r6]
    ldrb r0, [r1, r0]
    b .l286_96
.l286_92:
    mov r5, r12
.l286_91:
    cmp r9, #0
    mov r4, #0
    movweq r9, #10
    b .l286_97
.l286_93:
    mov r0, #0
    b .l286_96
.l286_75:
    cmp r4, #0
    beq .l286_98
    ldr r8, [sp, #36]
    mov r2, #0
    cmp r1, #3
    beq .l286_99
    movw r3, #0
    cmp r1, #2
    movt r3, #32752
    beq .l286_78
.l286_77:
    cmp r1, #1
    bne .l286_100
    ldr r1, [sp, #48]
    cmn r1, #-2147483647
    beq .l286_78
    movw r7, #1022
    ldr r3, [sp, #56]
    add r1, r1, r7
    ldr r2, [sp, #52]
    add r3, r3, r1, lsl #20
    b .l286_78
.l286_94:
    ldr r1, [r6]
    ldrb r0, [r1, r0]
    cmp r0, #0
    bne .l286_96
    b .l286_101
.l286_95:
    mov r0, r6
    mov r4, r12
    blx r1
    mov r12, r4
    cmp r0, #0
    bmi .l286_101
.l286_96:
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
    tst r9, #10
    cmpeq r0, #120
    beq .l286_102
    cmp r9, #7
    bhi .l286_101
    ldr r1, [sp, #8]
    cmp r1, #0
    beq .l286_101
    cmp r0, #98
    bne .l286_101
    ldr r0, [r6, #4]
    sub r5, r12, #2
    mov r9, #2
    b .l286_103
.l286_101:
    cmp r9, #0
    mov r4, #1
    movweq r9, #8
    b .l286_97
.l286_102:
    ldr r0, [r6, #4]
    sub r5, r12, #2
    mov r9, #16
.l286_103:
    mov r4, #1
    add r0, r0, #1
    str r0, [r6, #4]
.l286_97:
    cmp r7, #8
    mov r12, #0
    mvneq r12, #0
    uxtb r0, r10
    cmp r0, #105
    mvn lr, #0
    cmpne r0, #100
    bne .l286_104
    lsrs r0, r12, #1
    ldr r2, [sp, #16]
    rrx r1, lr
    adds lr, r1, #1
    adc r12, r0, #0
    cmp r2, #45
    movne lr, r1
    movne r12, r0
.l286_104:
    sub r0, r10, #100
    sub r1, r10, #105
    clz r0, r0
    clz r1, r1
    mov r8, #0
    mov r11, #0
    mov r10, #0
    lsr r0, r0, #5
    lsr r1, r1, #5
    orr r0, r0, r1
    str r0, [sp, #4]
    str r9, [sp, #20]
.l286_105:
    cmp r5, #0
    mov r0, #0
    beq .l286_106
    ldr r1, [r6, #20]
    cmp r1, #0
    beq .l286_107
    ldr r0, [r6, #4]
    ldr r3, [r6, #8]
    cmp r0, r3
    bhs .l286_108
    ldr r1, [r6]
    ldrb r0, [r1, r0]
    b .l286_106
.l286_107:
    ldrd r0, r1, [r6]
    ldrb r0, [r0, r1]
    cmp r0, #0
    beq .l286_109
.l286_106:
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
    sub r1, r0, #48
    cmp r1, #10
    bhs .l286_110
    b .l286_111
.l286_108:
    mov r0, r6
    str r5, [sp, #32]
    mov r9, r12
    mov r5, lr
    blx r1
    mov lr, r5
    mov r12, r9
    ldr r9, [sp, #20]
    cmp r0, #0
    ldr r5, [sp, #32]
    bpl .l286_106
.l286_109:
    mov r0, #0
.l286_110:
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
    sub r1, r0, #97
    cmp r1, #5
    bhi .l286_112
    sub r1, r0, #87
.l286_111:
    cmp r1, r9
    bhs .l286_112
    umull r8, r0, r8, r9
    mov r4, #1
    umull r2, r3, r11, r9
    adds r11, r0, r2
    mov r2, #0
    adc r0, r2, #0
    cmp r3, #0
    movwne r3, #1
    orrs r0, r3, r0
    beq .l286_113
    mov r10, #1
    b .l286_114
.l286_113:
    adds r8, r8, r1
    adcs r11, r11, #0
    adc r0, r2, #0
    subs r1, lr, r8
    sbcs r1, r12, r11
    movwlo r10, #1
    cmp r0, #0
    movwne r10, #1
.l286_114:
    ldr r0, [r6, #4]
    sub r5, r5, #1
    add r0, r0, #1
    str r0, [r6, #4]
    b .l286_105
.l286_112:
    cmp r10, #0
    ldr r2, [sp, #4]
    movwne r0, :lower16:__lasm_errno
    movne r1, #34
    movtne r0, :upper16:__lasm_errno
    ldr r9, [sp, #28]
    strne r1, [r0]
    clz r0, r10
    movne r8, lr
    movne r11, r12
    lsr r0, r0, #5
    cmp r4, #0
    orr r0, r2, r0
    ldr r2, [sp, #16]
    ldr r1, [sp]
    sub r2, r2, #45
    moveq r1, r9
    clz r2, r2
    lsr r5, r2, #5
    rsbs r2, r8, #0
    rsc r3, r11, #0
    ands r0, r5, r0
    moveq r3, r11
    moveq r2, r8
    cmp r4, #0
    mov r0, #4
    movweq r0, #1
    beq .l286_115
    ldr r5, [sp, #24]
    ldr r8, [sp, #36]
    cmp r5, #42
    beq .l286_116
    ldr r5, [sp, #12]
    cmp r7, #8
    ldr r0, [r5]
    add r1, r0, #4
    str r1, [r5]
    ldr r0, [r0]
    mov r1, #8
    movge r7, r1
    cmp r7, #2
    beq .l286_117
    cmp r7, #4
    beq .l286_118
    cmp r7, #8
    beq .l286_119
    strb r2, [r0]
    b .l286_120
.l286_116:
    str r1, [sp]
    b .l286_73
.l286_115:
    str r1, [sp]
.l286_67:
    ldr r8, [sp, #36]
.l286_73:
    ldr r1, [sp]
    cmp r0, #4
    bne .l286_121
.l286_7:
    ldrb r0, [r8, #1]!
    mov r1, r9
    cmp r0, #0
    bne .l286_1
    b .l286_121
.l286_118:
    str r2, [r0]
    b .l286_120
.l286_117:
    strh r2, [r0]
    b .l286_120
.l286_100:
    mov r3, #0
    b .l286_78
.l286_98:
    ldr r8, [sp, #36]
    movw r2, #0
    movt r2, #32640
    cmp r1, #3
    beq .l286_122
    cmp r1, #2
    beq .l286_123
    cmp r1, #1
    bne .l286_124
    ldr r1, [sp, #48]
    cmn r1, #-2147483647
    ldrne r2, [sp, #52]
    addne r1, r2, r1, lsl #23
    addne r2, r1, #1056964608
    b .l286_123
.l286_76:
    ldr r8, [sp, #36]
.l286_99:
    movw r3, #0
    movt r3, #32760
.l286_78:
    ldr r1, [sp, #44]
    orr r3, r3, r1, lsl #31
.l286_119:
    strd r2, r3, [r0]
.l286_120:
    add r9, r9, #1
    b .l286_7
.l286_122:
    add r2, r2, #4194304
    b .l286_123
.l286_124:
    mov r2, #0
.l286_123:
    ldr r1, [sp, #44]
    orr r1, r2, r1, lsl #31
    str r1, [r0]
    b .l286_120
.l286_0:
    mov r1, #0
    b .l286_121
.l286_39:
    ldr r1, [sp, #28]
    b .l286_121
.l286_34:
    cmp r9, #0
    mov r1, r9
    mvneq r1, #0
    cmn r0, #1
    movgt r1, r9
    b .l286_121
.l286_37:
    ldr r1, [sp, #28]
    cmp r1, #0
    mvneq r1, #0
.l286_121:
    mov r0, r1
    add sp, sp, #76
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l286_74:
    mov r1, r9
    b .l286_121

__lasm_more:
    push {r4, r5, r6, lr}
    mov r5, r0
    ldr r0, [r0, #16]
    bl fgetc
    mov r4, r0
    cmp r0, #0
    bmi .l287_0
    ldrd r2, r3, [r5, #8]
    ldr r0, [r5]
    cmp r2, r3
    bne .l287_1
    lsl r6, r2, #1
    cmp r2, #0
    movweq r6, #256
    mov r1, r6
    bl realloc
    cmp r0, #0
    beq .l287_2
    ldr r2, [r5, #8]
    str r6, [r5, #12]
    str r0, [r5]
.l287_1:
    add r1, r2, #1
    str r1, [r5, #8]
    strb r4, [r0, r2]
.l287_0:
    mov r0, r4
    pop {r4, r5, r6, pc}
.l287_2:
    ldr r1, [r5, #16]
    mov r0, r4
    bl ungetc
    mvn r4, #0
    b .l287_0

__lasm_scan_file:
    push {r4, r5, r11, lr}
    sub sp, sp, #32
    mov r4, r0
    ldr r0, [sp, #48]
    str r0, [sp, #28]
    movw r0, :lower16:__lasm_more
    movt r0, :upper16:__lasm_more
    str r4, [sp, #20]
    str r0, [sp, #24]
    mov r0, #0
    str r0, [sp, #16]
    str r0, [sp, #12]
    str r0, [sp, #8]
    str r0, [sp, #4]
    add r0, sp, #4
    bl __lasm_scan
    mov r5, r0
    ldr r0, [sp, #8]
    ldr r1, [sp, #12]
    cmp r0, r1
    bhs .l288_0
    ldr r1, [sp, #4]
    ldrb r0, [r1, r0]
    mov r1, r4
    bl ungetc
.l288_0:
    ldr r0, [sp, #4]
    bl free
    mov r0, r5
    add sp, sp, #32
    pop {r4, r5, r11, pc}

vsscanf:
    push {r11, lr}
    sub sp, sp, #40
    str r2, [sp, #8]
    mov r3, #0
    str r2, [sp, #4]
    mov r2, #0
    str r0, [sp, #12]
    add r0, sp, #12
    str r2, [sp, #36]
    str r2, [sp, #32]
    str r2, [sp, #16]
    add r2, sp, #4
    bl __lasm_scan
    add sp, sp, #40
    pop {r11, pc}

sscanf:
    sub sp, sp, #8
    push {r11, lr}
    sub sp, sp, #32
    str r2, [sp, #40]
    add r2, sp, #40
    str r2, [sp]
    mov r2, #0
    stmib sp, {r0, r2}
    add r0, sp, #4
    str r3, [sp, #44]
    mov r3, #0
    str r2, [sp, #28]
    str r2, [sp, #24]
    mov r2, sp
    bl __lasm_scan
    add sp, sp, #32
    pop {r11, lr}
    add sp, sp, #8
    bx lr

vfscanf:
    push {r11, lr}
    sub sp, sp, #16
    str r2, [sp, #12]
    mov r3, #0
    str r2, [sp, #8]
    mov r2, #0
    str r2, [sp]
    add r2, sp, #8
    bl __lasm_scan_file
    add sp, sp, #16
    pop {r11, pc}

fscanf:
    sub sp, sp, #8
    push {r11, lr}
    sub sp, sp, #8
    str r2, [sp, #16]
    add r2, sp, #16
    str r2, [sp, #4]
    mov r2, #0
    str r2, [sp]
    add r2, sp, #4
    str r3, [sp, #20]
    mov r3, #0
    bl __lasm_scan_file
    add sp, sp, #8
    pop {r11, lr}
    add sp, sp, #8
    bx lr

vscanf:
    push {r11, lr}
    sub sp, sp, #16
    mov r3, r0
    add r2, sp, #8
    mov r0, #0
    str r1, [sp, #12]
    str r1, [sp, #8]
    mov r1, r3
    mov r3, #0
    str r0, [sp]
    bl __lasm_scan_file
    add sp, sp, #16
    pop {r11, pc}

scanf:
    sub sp, sp, #12
    push {r11, lr}
    sub sp, sp, #12
    mov r12, r0
    add r0, sp, #20
    stm r0, {r1, r2, r3}
    add r0, sp, #20
    add r2, sp, #8
    str r0, [sp, #8]
    mov r0, #0
    mov r1, r12
    mov r3, #0
    str r0, [sp]
    bl __lasm_scan_file
    add sp, sp, #12
    pop {r11, lr}
    add sp, sp, #12
    bx lr

__isoc99_vsscanf:
    push {r11, lr}
    sub sp, sp, #40
    str r2, [sp, #8]
    mov r3, #0
    str r2, [sp, #4]
    mov r2, #0
    str r0, [sp, #12]
    add r0, sp, #12
    str r2, [sp, #36]
    str r2, [sp, #32]
    str r2, [sp, #16]
    add r2, sp, #4
    bl __lasm_scan
    add sp, sp, #40
    pop {r11, pc}

__isoc99_sscanf:
    sub sp, sp, #8
    push {r11, lr}
    sub sp, sp, #32
    str r2, [sp, #40]
    add r2, sp, #40
    str r2, [sp]
    mov r2, #0
    stmib sp, {r0, r2}
    add r0, sp, #4
    str r3, [sp, #44]
    mov r3, #0
    str r2, [sp, #28]
    str r2, [sp, #24]
    mov r2, sp
    bl __lasm_scan
    add sp, sp, #32
    pop {r11, lr}
    add sp, sp, #8
    bx lr

__isoc99_vfscanf:
    push {r11, lr}
    sub sp, sp, #16
    str r2, [sp, #12]
    mov r3, #0
    str r2, [sp, #8]
    mov r2, #0
    str r2, [sp]
    add r2, sp, #8
    bl __lasm_scan_file
    add sp, sp, #16
    pop {r11, pc}

__isoc99_fscanf:
    sub sp, sp, #8
    push {r11, lr}
    sub sp, sp, #8
    str r2, [sp, #16]
    add r2, sp, #16
    str r2, [sp, #4]
    mov r2, #0
    str r2, [sp]
    add r2, sp, #4
    str r3, [sp, #20]
    mov r3, #0
    bl __lasm_scan_file
    add sp, sp, #8
    pop {r11, lr}
    add sp, sp, #8
    bx lr

__isoc99_vscanf:
    push {r11, lr}
    sub sp, sp, #16
    mov r3, r0
    add r2, sp, #8
    mov r0, #0
    str r1, [sp, #12]
    str r1, [sp, #8]
    mov r1, r3
    mov r3, #0
    str r0, [sp]
    bl __lasm_scan_file
    add sp, sp, #16
    pop {r11, pc}

__isoc99_scanf:
    sub sp, sp, #12
    push {r11, lr}
    sub sp, sp, #12
    mov r12, r0
    add r0, sp, #20
    stm r0, {r1, r2, r3}
    add r0, sp, #20
    add r2, sp, #8
    str r0, [sp, #8]
    mov r0, #0
    mov r1, r12
    mov r3, #0
    str r0, [sp]
    bl __lasm_scan_file
    add sp, sp, #12
    pop {r11, lr}
    add sp, sp, #12
    bx lr

__isoc23_vsscanf:
    push {r11, lr}
    sub sp, sp, #40
    str r2, [sp, #8]
    mov r3, #1
    str r2, [sp, #4]
    mov r2, #0
    str r0, [sp, #12]
    add r0, sp, #12
    str r2, [sp, #36]
    str r2, [sp, #32]
    str r2, [sp, #16]
    add r2, sp, #4
    bl __lasm_scan
    add sp, sp, #40
    pop {r11, pc}

__isoc23_sscanf:
    sub sp, sp, #8
    push {r11, lr}
    sub sp, sp, #32
    str r2, [sp, #40]
    add r2, sp, #40
    str r2, [sp]
    mov r2, #0
    stmib sp, {r0, r2}
    add r0, sp, #4
    str r3, [sp, #44]
    mov r3, #1
    str r2, [sp, #28]
    str r2, [sp, #24]
    mov r2, sp
    bl __lasm_scan
    add sp, sp, #32
    pop {r11, lr}
    add sp, sp, #8
    bx lr

__isoc23_vfscanf:
    push {r11, lr}
    sub sp, sp, #16
    str r2, [sp, #12]
    mov r3, #1
    str r2, [sp, #8]
    mov r2, #0
    str r2, [sp]
    add r2, sp, #8
    bl __lasm_scan_file
    add sp, sp, #16
    pop {r11, pc}

__isoc23_fscanf:
    sub sp, sp, #8
    push {r11, lr}
    sub sp, sp, #8
    str r2, [sp, #16]
    add r2, sp, #16
    str r2, [sp, #4]
    mov r2, #0
    str r2, [sp]
    add r2, sp, #4
    str r3, [sp, #20]
    mov r3, #1
    bl __lasm_scan_file
    add sp, sp, #8
    pop {r11, lr}
    add sp, sp, #8
    bx lr

__isoc23_vscanf:
    push {r11, lr}
    sub sp, sp, #16
    mov r3, r0
    add r2, sp, #8
    mov r0, #0
    str r1, [sp, #12]
    str r1, [sp, #8]
    mov r1, r3
    mov r3, #1
    str r0, [sp]
    bl __lasm_scan_file
    add sp, sp, #16
    pop {r11, pc}

__isoc23_scanf:
    sub sp, sp, #12
    push {r11, lr}
    sub sp, sp, #12
    mov r12, r0
    add r0, sp, #20
    stm r0, {r1, r2, r3}
    add r0, sp, #20
    add r2, sp, #8
    str r0, [sp, #8]
    mov r0, #0
    mov r1, r12
    mov r3, #1
    str r0, [sp]
    bl __lasm_scan_file
    add sp, sp, #12
    pop {r11, lr}
    add sp, sp, #12
    bx lr

__lasm_scan_wide:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    add r11, sp, #28
    sub sp, sp, #44
    mov r9, r3
    mov r7, r1
    mov r10, r0
    str r2, [r11, #-40]
    str r1, [r11, #-36]
    str r2, [r11, #-68]
    sub sp, sp, #8
    sub r1, r11, #68
    mov r6, #0
    mov r0, #0
    mvn r2, #0
    mov r3, #0
    str r6, [sp]
    mvn r5, #0
    bl wcsnrtombs
    add sp, sp, #8
    mov r8, r0
    cmp r7, #0
    beq .l307_0
    str r7, [r11, #-68]
    sub sp, sp, #8
    sub r1, r11, #68
    mov r0, #0
    mvn r2, #0
    mov r3, #0
    str r0, [sp]
    bl wcsnrtombs
    add sp, sp, #8
    mov r6, r0
.l307_0:
    cmp r8, #0
    cmppl r6, #0
    bmi .l307_1
    add r0, r8, #8
    str sp, [r11, #-72]
    bic r0, r0, #7
    sub r4, sp, r0
    mov sp, r4
    sub sp, sp, #8
    mov r0, #0
    add r3, r8, #1
    sub r1, r11, #40
    str r0, [sp]
    mov r0, r4
    mvn r2, #0
    bl wcsnrtombs
    add sp, sp, #8
    cmp r7, #0
    beq .l307_2
    add r7, r6, #1
    mov r0, #0
    ldr r10, [r11, #8]
    mov r8, #0
    mov r1, r7
    bl realloc
    cmp r0, #0
    beq .l307_3
    mov r6, r0
    sub sp, sp, #8
    sub r1, r11, #36
    mvn r2, #0
    mov r3, r7
    str r8, [sp]
    bl wcsnrtombs
    add sp, sp, #8
    mov r0, #1
    mov r1, r4
    str r0, [r11, #-44]
    sub r0, r11, #68
    mov r2, r9
    mov r3, r10
    str r8, [r11, #-48]
    str r8, [r11, #-52]
    str r8, [r11, #-56]
    str r8, [r11, #-60]
    str r8, [r11, #-64]
    str r6, [r11, #-68]
    bl __lasm_scan
    mov r5, r0
    mov r0, r6
    bl free
    b .l307_3
.l307_2:
    sub sp, sp, #8
    ldr r3, [r11, #8]
    mov r0, #1
    str r0, [sp]
    mov r0, r10
    mov r1, r4
    mov r2, r9
    bl __lasm_scan_file
    add sp, sp, #8
    mov r5, r0
.l307_3:
    ldr sp, [r11, #-72]
.l307_1:
    mov r0, r5
    sub sp, r11, #28
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}

vswscanf:
    push {r11, lr}
    sub sp, sp, #16
    mov r12, r1
    add r3, sp, #8
    mov r1, r0
    mov r0, #0
    str r2, [sp, #12]
    str r2, [sp, #8]
    mov r2, r12
    str r0, [sp]
    bl __lasm_scan_wide
    add sp, sp, #16
    pop {r11, pc}

swscanf:
    sub sp, sp, #8
    push {r11, lr}
    sub sp, sp, #8
    mov r12, r1
    mov r1, r0
    str r3, [sp, #20]
    add r0, sp, #16
    add r3, sp, #4
    str r2, [sp, #16]
    str r0, [sp, #4]
    mov r0, #0
    mov r2, r12
    str r0, [sp]
    bl __lasm_scan_wide
    add sp, sp, #8
    pop {r11, lr}
    add sp, sp, #8
    bx lr

vfwscanf:
    push {r11, lr}
    sub sp, sp, #16
    mov r12, r1
    add r3, sp, #8
    mov r1, #0
    str r2, [sp, #12]
    str r2, [sp, #8]
    mov r2, r12
    str r1, [sp]
    bl __lasm_scan_wide
    add sp, sp, #16
    pop {r11, pc}

fwscanf:
    sub sp, sp, #8
    push {r11, lr}
    sub sp, sp, #8
    mov r12, r1
    str r3, [sp, #20]
    add r1, sp, #16
    add r3, sp, #4
    str r2, [sp, #16]
    mov r2, r12
    str r1, [sp, #4]
    mov r1, #0
    str r1, [sp]
    bl __lasm_scan_wide
    add sp, sp, #8
    pop {r11, lr}
    add sp, sp, #8
    bx lr

vwscanf:
    push {r11, lr}
    sub sp, sp, #16
    add r3, sp, #8
    mov r2, r0
    mov r0, #0
    str r1, [sp, #12]
    str r1, [sp, #8]
    mov r1, #0
    str r0, [sp]
    bl __lasm_scan_wide
    add sp, sp, #16
    pop {r11, pc}

wscanf:
    sub sp, sp, #12
    push {r11, lr}
    sub sp, sp, #12
    mov r12, r0
    add r0, sp, #20
    stm r0, {r1, r2, r3}
    add r0, sp, #20
    add r3, sp, #8
    str r0, [sp, #8]
    mov r0, #0
    mov r1, #0
    mov r2, r12
    str r0, [sp]
    bl __lasm_scan_wide
    add sp, sp, #12
    pop {r11, lr}
    add sp, sp, #12
    bx lr

__isoc99_vswscanf:
    push {r11, lr}
    sub sp, sp, #16
    mov r12, r1
    add r3, sp, #8
    mov r1, r0
    mov r0, #0
    str r2, [sp, #12]
    str r2, [sp, #8]
    mov r2, r12
    str r0, [sp]
    bl __lasm_scan_wide
    add sp, sp, #16
    pop {r11, pc}

__isoc99_swscanf:
    sub sp, sp, #8
    push {r11, lr}
    sub sp, sp, #8
    mov r12, r1
    mov r1, r0
    str r3, [sp, #20]
    add r0, sp, #16
    add r3, sp, #4
    str r2, [sp, #16]
    str r0, [sp, #4]
    mov r0, #0
    mov r2, r12
    str r0, [sp]
    bl __lasm_scan_wide
    add sp, sp, #8
    pop {r11, lr}
    add sp, sp, #8
    bx lr

__isoc99_vfwscanf:
    push {r11, lr}
    sub sp, sp, #16
    mov r12, r1
    add r3, sp, #8
    mov r1, #0
    str r2, [sp, #12]
    str r2, [sp, #8]
    mov r2, r12
    str r1, [sp]
    bl __lasm_scan_wide
    add sp, sp, #16
    pop {r11, pc}

__isoc99_fwscanf:
    sub sp, sp, #8
    push {r11, lr}
    sub sp, sp, #8
    mov r12, r1
    str r3, [sp, #20]
    add r1, sp, #16
    add r3, sp, #4
    str r2, [sp, #16]
    mov r2, r12
    str r1, [sp, #4]
    mov r1, #0
    str r1, [sp]
    bl __lasm_scan_wide
    add sp, sp, #8
    pop {r11, lr}
    add sp, sp, #8
    bx lr

__isoc99_vwscanf:
    push {r11, lr}
    sub sp, sp, #16
    add r3, sp, #8
    mov r2, r0
    mov r0, #0
    str r1, [sp, #12]
    str r1, [sp, #8]
    mov r1, #0
    str r0, [sp]
    bl __lasm_scan_wide
    add sp, sp, #16
    pop {r11, pc}

__isoc99_wscanf:
    sub sp, sp, #12
    push {r11, lr}
    sub sp, sp, #12
    mov r12, r0
    add r0, sp, #20
    stm r0, {r1, r2, r3}
    add r0, sp, #20
    add r3, sp, #8
    str r0, [sp, #8]
    mov r0, #0
    mov r1, #0
    mov r2, r12
    str r0, [sp]
    bl __lasm_scan_wide
    add sp, sp, #12
    pop {r11, lr}
    add sp, sp, #12
    bx lr

__isoc23_vswscanf:
    push {r11, lr}
    sub sp, sp, #16
    mov r12, r1
    mov r1, r0
    mov r0, #1
    add r3, sp, #8
    str r0, [sp]
    mov r0, #0
    str r2, [sp, #12]
    str r2, [sp, #8]
    mov r2, r12
    bl __lasm_scan_wide
    add sp, sp, #16
    pop {r11, pc}

__isoc23_swscanf:
    sub sp, sp, #8
    push {r11, lr}
    sub sp, sp, #8
    mov r12, r1
    mov r1, r0
    add r0, sp, #16
    str r3, [sp, #20]
    str r0, [sp, #4]
    mov r0, #1
    add r3, sp, #4
    str r2, [sp, #16]
    str r0, [sp]
    mov r0, #0
    mov r2, r12
    bl __lasm_scan_wide
    add sp, sp, #8
    pop {r11, lr}
    add sp, sp, #8
    bx lr

__isoc23_vfwscanf:
    push {r11, lr}
    sub sp, sp, #16
    mov r12, r1
    mov r1, #1
    add r3, sp, #8
    str r1, [sp]
    str r2, [sp, #12]
    mov r1, #0
    str r2, [sp, #8]
    mov r2, r12
    bl __lasm_scan_wide
    add sp, sp, #16
    pop {r11, pc}

__isoc23_fwscanf:
    sub sp, sp, #8
    push {r11, lr}
    sub sp, sp, #8
    mov r12, r1
    add r1, sp, #16
    str r3, [sp, #20]
    add r3, sp, #4
    str r1, [sp, #4]
    mov r1, #1
    str r2, [sp, #16]
    mov r2, r12
    str r1, [sp]
    mov r1, #0
    bl __lasm_scan_wide
    add sp, sp, #8
    pop {r11, lr}
    add sp, sp, #8
    bx lr

__isoc23_vwscanf:
    push {r11, lr}
    sub sp, sp, #16
    mov r2, r0
    mov r0, #1
    add r3, sp, #8
    str r0, [sp]
    str r1, [sp, #12]
    mov r0, #0
    str r1, [sp, #8]
    mov r1, #0
    bl __lasm_scan_wide
    add sp, sp, #16
    pop {r11, pc}

__isoc23_wscanf:
    sub sp, sp, #12
    push {r11, lr}
    sub sp, sp, #12
    mov r12, r0
    add r0, sp, #20
    stm r0, {r1, r2, r3}
    add r0, sp, #20
    add r3, sp, #8
    str r0, [sp, #8]
    mov r0, #1
    str r0, [sp]
    mov r0, #0
    mov r1, #0
    mov r2, r12
    bl __lasm_scan_wide
    add sp, sp, #12
    pop {r11, lr}
    add sp, sp, #12
    bx lr

__lasm_formats:
    .long 24, 4294967170, 127, 53, 4294966274, 1023, 53, 4294966274
    .long 1023
    .balign 4

mbrtowc:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    movw r4, :lower16:.l327_0
    cmp r1, #0
    movt r4, :upper16:.l327_0
    movw lr, :lower16:__lasm_wide_state
    moveq r0, r1
    movweq r2, #1
    movne r4, r1
    movt lr, :upper16:__lasm_wide_state
    cmp r3, #0
    mvn r12, #1
    movne lr, r3
    cmp r2, #0
    beq .l327_1
    ldr r3, [lr, #4]
    cmp r3, #0
    beq .l327_2
    ldr r6, [lr]
    mov r5, #0
.l327_3:
    add r12, r3, r5
    add r1, r4, r5
    sub r4, r2, r5
    sub r9, r12, r2
    add r2, r3, r3, lsl #1
    mvn r5, #5
    mvn r10, #-1073741761
    add r2, r5, r2, lsl #1
.l327_4:
    mov r8, r6
    cmp r4, #0
    beq .l327_5
    ldrb r5, [r1]
    and r6, r5, #192
    cmp r6, #128
    bne .l327_6
    and r6, r10, r8, lsl #6
    and r7, r8, #-16777216
    orr r6, r6, r7
    and r5, r5, #63
    orr r6, r6, r5
    cmp r3, r8, lsr #24
    bic r11, r6, #-16777216
    bne .l327_7
    uxtb r5, r3
    lsl r7, r11, r2
    cmp r5, #3
    beq .l327_8
    cmp r5, #2
    bne .l327_7
    cmp r7, #2048
    blo .l327_6
    bfc r7, #0, #11
    cmp r7, #55296
    bne .l327_7
    b .l327_6
.l327_8:
    sub r5, r7, #1114112
    cmn r5, #1048576
    blo .l327_6
.l327_7:
    subs r3, r3, #1
    add r1, r1, #1
    sub r4, r4, #1
    sub r2, r2, #6
    bne .l327_4
    mov r1, #0
    cmp r0, #0
    str r1, [lr]
    str r1, [lr, #4]
    strne r11, [r0]
    b .l327_1
.l327_2:
    ldrsb r1, [r4]
    cmp r1, #0
    uxtb r12, r1
    bmi .l327_9
    cmp r0, #0
    strne r12, [r0]
    cmp r12, #0
    movwne r12, #1
    b .l327_1
.l327_5:
    strd r8, r9, [lr]
    mvn r12, #1
    b .l327_1
.l327_9:
    cmp r12, #194
    bhs .l327_10
.l327_6:
    mov r0, #0
    mov r1, #84
    str r0, [lr]
    mvn r12, #0
    str r0, [lr, #4]
    movw r0, :lower16:__lasm_errno
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
.l327_1:
    mov r0, r12
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l327_10:
    cmp r12, #224
    mov r3, #1
    movhs r3, #2
    mov r5, #1
    cmphs r12, #240
    bhs .l327_11
.l327_12:
    mov r1, #63
    and r1, r12, r1, lsr r3
    orr r6, r1, r3, lsl #24
    b .l327_3
.l327_11:
    mov r3, #3
    cmp r12, #244
    bhi .l327_6
    b .l327_12
    .section .rodata
.l327_0:
    .zero 1
    .balign 4

wcrtomb:
    mov r12, #1
    cmp r0, #0
    beq .l328_0
    cmp r1, #127
    bhi .l328_1
    strb r1, [r0]
    b .l328_0
.l328_1:
    lsr r2, r1, #16
    cmp r2, #16
    bhi .l328_2
    mov r2, r1
    bfc r2, #0, #11
    cmp r2, #55296
    beq .l328_2
    push {r4, lr}
    mov r3, #3
    cmp r1, #65536
    movwlo r3, #2
    cmp r1, #2048
    movwlo r3, #1
    add r12, r3, r3, lsl #1
    lsl r2, r12, #1
    lsr lr, r1, r2
    movw r2, #32640
    orr r2, lr, r2, lsr r3
    strb r2, [r0], #1
    mvn r2, #5
    mov lr, #2
    add r2, r2, r12, lsl #1
    add r12, r3, #1
.l328_3:
    lsr r4, r1, r2
    sub r2, r2, #6
    bfi r4, lr, #6, #26
    strb r4, [r0], #1
    subs r3, r3, #1
    bne .l328_3
    pop {r4, lr}
    b .l328_0
.l328_2:
    movw r0, :lower16:__lasm_errno
    mov r1, #84
    movt r0, :upper16:__lasm_errno
    mvn r12, #0
    str r1, [r0]
.l328_0:
    mov r0, r12
    bx lr

mbrlen:
    mov r3, r2
    mov r2, r1
    mov r1, r0
    mov r0, #0
    b mbrtowc

mbsinit:
    cmp r0, #0
    moveq r0, #1
    ldrne r0, [r0, #4]
    clzne r0, r0
    lsrne r0, r0, #5
    bx lr

__ctype_get_mb_cur_max:
    mov r0, #4
    bx lr

mbtowc:
    push {r11, lr}
    sub sp, sp, #8
    mov r3, #0
    cmp r1, #0
    str r3, [sp, #4]
    str r3, [sp]
    beq .l332_0
    mov r3, sp
    bl mbrtowc
    orr r3, r0, r0, asr #31
.l332_0:
    mov r0, r3
    add sp, sp, #8
    pop {r11, pc}

mblen:
    push {r11, lr}
    sub sp, sp, #8
    mov r2, r1
    mov r1, r0
    mov r0, #0
    cmp r1, #0
    str r0, [sp, #4]
    str r0, [sp]
    beq .l333_0
    mov r3, sp
    bl mbrtowc
    orr r0, r0, r0, asr #31
.l333_0:
    add sp, sp, #8
    pop {r11, pc}

wctomb:
    cmp r0, #0
    moveq r0, #0
    bxeq lr
.l334_0:
    b wcrtomb

mbsnrtowcs:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #4
    ldr r6, [r1]
    mov r8, r1
    clz r1, r3
    cmp r2, #0
    add r5, r6, r2
    mov r7, r0
    mvnmi r5, #0
    cmp r0, #0
    movwne r0, #1
    lsr r1, r1, #5
    mov r4, #0
    tst r0, r1
    bne .l335_0
    cmp r6, r5
    bhs .l335_0
    ldr r9, [sp, #40]
    mov r11, r3
    mov r10, sp
.l335_1:
    sub r2, r5, r6
    mov r0, r10
    mov r1, r6
    mov r3, r9
    bl mbrtowc
    cmn r0, #2
    beq .l335_2
    cmn r0, #1
    ble .l335_3
    cmp r7, #0
    beq .l335_4
    ldr r1, [sp]
    cmp r0, #0
    str r1, [r7, r4, lsl #2]
    bne .l335_5
    b .l335_6
.l335_4:
    cmp r0, #0
    beq .l335_7
.l335_5:
    add r4, r4, #1
    clz r2, r7
    cmp r4, r11
    mov r1, #0
    movwlo r1, #1
    lsr r2, r2, #5
    orr r1, r2, r1
    add r6, r6, r0
    cmp r1, #1
    bne .l335_0
    cmp r6, r5
    blo .l335_1
    b .l335_0
.l335_2:
    mov r6, r5
    b .l335_0
.l335_3:
    mvn r4, #0
.l335_0:
    cmp r7, #0
    strne r6, [r8]
.l335_7:
    mov r0, r4
    add sp, sp, #4
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l335_6:
    mov r6, #0
    str r6, [r8]
    b .l335_7

mbsrtowcs:
    push {r11, lr}
    sub sp, sp, #8
    mov r12, r2
    movw r2, :lower16:__lasm_text_state
    movt r2, :upper16:__lasm_text_state
    cmp r3, #0
    movne r2, r3
    mov r3, r12
    str r2, [sp]
    mvn r2, #0
    bl mbsnrtowcs
    add sp, sp, #8
    pop {r11, pc}

mbstowcs:
    push {r11, lr}
    sub sp, sp, #24
    str r1, [sp, #20]
    mov r1, #0
    str r1, [sp, #12]
    mov r3, r2
    str r1, [sp, #8]
    add r1, sp, #8
    str r1, [sp]
    add r1, sp, #20
    mvn r2, #0
    bl mbsnrtowcs
    add sp, sp, #24
    pop {r11, pc}

wcsnrtombs:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #4
    ldr r6, [r1]
    mov r8, r1
    mov r10, r0
    cmp r2, #0
    beq .l338_0
    mov r9, r3
    mov r7, r2
    mov r11, #0
    mov r4, sp
.l338_1:
    ldr r1, [r6]
    mov r0, r4
    bl wcrtomb
    cmn r0, #1
    ble .l338_2
    mov r1, r0
    add r0, r0, r11
    cmp r10, #0
    cmpne r0, r9
    bhi .l338_3
    cmp r10, #0
    cmpne r1, #0
    beq .l338_4
    add r2, r10, r11
    mov r3, #0
.l338_5:
    ldrb r5, [r4, r3]
    strb r5, [r2, r3]
    add r3, r3, #1
    cmp r3, r1
    blt .l338_5
.l338_4:
    ldr r1, [r6]
    cmp r1, #0
    beq .l338_6
    subs r7, r7, #1
    add r6, r6, #4
    mov r11, r0
    bne .l338_1
    b .l338_7
.l338_0:
    mov r0, #0
    b .l338_7
.l338_2:
    mvn r0, #0
.l338_7:
    cmp r10, #0
    bne .l338_8
    b .l338_9
.l338_6:
    mov r6, #0
    cmp r10, #0
    mov r0, r11
    strne r6, [r8]
    b .l338_9
.l338_3:
    mov r0, r11
.l338_8:
    str r6, [r8]
.l338_9:
    add sp, sp, #4
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}

wcsrtombs:
    push {r11, lr}
    sub sp, sp, #8
    mov r3, r2
    mvn r2, #0
    bl wcsnrtombs
    add sp, sp, #8
    pop {r11, pc}

wcstombs:
    push {r11, lr}
    sub sp, sp, #8
    str r1, [sp, #4]
    add r1, sp, #4
    mov r3, r2
    mvn r2, #0
    bl wcsnrtombs
    add sp, sp, #8
    pop {r11, pc}

btowc:
    cmp r0, #128
    mvnhs r0, #0
    bx lr

wctob:
    cmp r0, #128
    mvnhs r0, #0
    bx lr

__mbstowcs_chk:
    push {r11, lr}
    sub sp, sp, #24
    str r1, [sp, #20]
    mov r1, #0
    str r1, [sp, #12]
    mov r3, r2
    str r1, [sp, #8]
    add r1, sp, #8
    str r1, [sp]
    add r1, sp, #20
    mvn r2, #0
    bl mbsnrtowcs
    add sp, sp, #24
    pop {r11, pc}

__wcstombs_chk:
    push {r11, lr}
    sub sp, sp, #8
    str r1, [sp, #4]
    add r1, sp, #4
    mov r3, r2
    mvn r2, #0
    bl wcsnrtombs
    add sp, sp, #8
    pop {r11, pc}

wcslen:
    mov r1, #0
.l345_0:
    ldr r2, [r0, r1, lsl #2]
    add r1, r1, #1
    cmp r2, #0
    bne .l345_0
    sub r0, r1, #1
    bx lr

wcsnlen:
    cmp r1, #0
    moveq r0, #0
    bxeq lr
.l346_0:
    mov r2, r0
    mov r0, #0
.l346_1:
    ldr r3, [r2, r0, lsl #2]
    cmp r3, #0
    bxeq lr
.l346_2:
    add r0, r0, #1
    cmp r1, r0
    bne .l346_1
    mov r0, r1
    bx lr

wmemcpy:
    lsl r2, r2, #2
    b memcpy

wmemmove:
    lsl r2, r2, #2
    b memmove

wmemset:
    cmp r2, #0
    bxeq lr
.l349_0:
    mov r3, r0
.l349_1:
    str r1, [r3], #4
    subs r2, r2, #1
    bne .l349_1
    bx lr

wmemchr:
    mov r12, r0
    mov r0, #0
    cmp r2, #0
    bxeq lr
.l350_0:
    ldr r3, [r12]
    cmp r3, r1
    moveq r0, r12
    bxeq lr
.l350_1:
    add r12, r12, #4
    subs r2, r2, #1
    bne .l350_0
    bx lr

wmemcmp:
    push {r11, lr}
    mov lr, r0
    mov r0, #0
    cmp r2, #0
    popeq {r11, pc}
.l351_0:
    ldr r12, [r1]
    ldr r3, [lr]
    cmp r3, r12
    bne .l351_1
    add r1, r1, #4
    add lr, lr, #4
    subs r2, r2, #1
    bne .l351_0
    pop {r11, pc}
.l351_1:
    mov r0, #1
    mvnlo r0, #0
    pop {r11, pc}

wcpcpy:
    ldr r2, [r1]
    str r2, [r0]
    cmp r2, #0
    bxeq lr
.l352_0:
    add r1, r1, #4
.l352_1:
    ldr r2, [r1], #4
    str r2, [r0, #4]!
    cmp r2, #0
    bne .l352_1
    bx lr

wcscpy:
    ldr r2, [r1]
    str r2, [r0]
    cmp r2, #0
    bxeq lr
.l353_0:
    add r2, r0, #4
    add r1, r1, #4
.l353_1:
    ldr r3, [r1], #4
    str r3, [r2], #4
    cmp r3, #0
    bne .l353_1
    bx lr

wcsncpy:
    mov r3, #0
    cmp r2, #0
    beq .l354_0
.l354_1:
    ldr r12, [r1, r3, lsl #2]
    cmp r12, #0
    beq .l354_0
    str r12, [r0, r3, lsl #2]
    add r3, r3, #1
    cmp r2, r3
    bne .l354_1
    b .l354_2
.l354_0:
    cmp r2, r3
    bxls lr
.l354_3:
    add r1, r0, r3, lsl #2
    sub r2, r2, r3
    mov r3, #0
.l354_4:
    str r3, [r1], #4
    subs r2, r2, #1
    bne .l354_4
.l354_2:
    bx lr

wcscat:
    mov r2, r0
.l355_0:
    ldr r3, [r2], #4
    cmp r3, #0
    bne .l355_0
    ldr r3, [r1]
    str r3, [r2, #-4]
    cmp r3, #0
    bxeq lr
.l355_1:
    add r1, r1, #4
.l355_2:
    ldr r3, [r1], #4
    str r3, [r2], #4
    cmp r3, #0
    bne .l355_2
    bx lr

wcsncat:
    push {r4, r5, r6, r7, r11, lr}
    sub r5, r0, #4
    mov r4, r0
.l356_0:
    ldr r0, [r5, #4]!
    cmp r0, #0
    bne .l356_0
    mov r6, #0
    cmp r2, #0
    mov r7, #0
    beq .l356_1
.l356_2:
    ldr r0, [r1, r7, lsl #2]
    cmp r0, #0
    beq .l356_1
    add r7, r7, #1
    cmp r2, r7
    bne .l356_2
    mov r7, r2
.l356_1:
    lsl r2, r7, #2
    mov r0, r5
    bl memcpy
    mov r0, r4
    str r6, [r5, r7, lsl #2]
    pop {r4, r5, r6, r7, r11, pc}

wcsncmp:
    mov r3, r0
    mov r0, #0
    cmp r2, #0
    bxeq lr
.l357_0:
    push {r11, lr}
    sub r12, r2, #1
.l357_1:
    ldr lr, [r1]
    ldr r2, [r3]
    cmp r2, lr
    bne .l357_2
    cmp r2, #0
    beq .l357_3
    sub r2, r12, #1
    add r1, r1, #4
    add r3, r3, #4
    cmp r12, #0
    mov r12, r2
    bne .l357_1
    b .l357_3
.l357_2:
    mov r0, #1
    mvnlo r0, #0
.l357_3:
    pop {r11, lr}
    bx lr

wcscmp:
    mov r3, #0
.l358_0:
    ldr r12, [r1, -r3, lsl #2]
    ldr r2, [r0, -r3, lsl #2]
    cmp r2, r12
    bne .l358_1
    mov r12, #0
    cmp r2, #0
    beq .l358_2
    sub r2, r3, #1
    cmp r3, #2
    mov r3, r2
    bne .l358_0
    b .l358_2
.l358_1:
    mov r12, #1
    mvnlo r12, #0
.l358_2:
    mov r0, r12
    bx lr

wcscoll:
    mov r3, #0
.l359_0:
    ldr r12, [r1, -r3, lsl #2]
    ldr r2, [r0, -r3, lsl #2]
    cmp r2, r12
    bne .l359_1
    mov r12, #0
    cmp r2, #0
    beq .l359_2
    sub r2, r3, #1
    cmp r3, #2
    mov r3, r2
    bne .l359_0
    b .l359_2
.l359_1:
    mov r12, #1
    mvnlo r12, #0
.l359_2:
    mov r0, r12
    bx lr

wcschr:
    ldr r2, [r0]
.l360_0:
    cmp r2, r1
    bxeq lr
.l360_1:
    cmp r2, #0
    beq .l360_2
    ldr r2, [r0, #4]!
    b .l360_0
.l360_2:
    mov r0, #0
    bx lr

wcsrchr:
    mov r12, r0
    mov r0, #0
    mov r3, r12
.l361_0:
    ldr r2, [r3], #4
    cmp r2, r1
    moveq r0, r12
    cmp r2, #0
    mov r12, r3
    bne .l361_0
    bx lr

wcsspn:
    ldr r3, [r0]
    cmp r3, #0
    moveq r0, #0
    bxeq lr
.l362_0:
    push {r4, lr}
    ldr lr, [r1], #4
    mov r12, r0
    mov r0, #0
.l362_1:
    cmp lr, r3
    beq .l362_2
    mov r2, r1
    mov r4, lr
.l362_3:
    cmp r4, #0
    beq .l362_4
    ldr r4, [r2], #4
    cmp r4, r3
    bne .l362_3
.l362_2:
    add r0, r0, #1
    ldr r3, [r12, r0, lsl #2]
    cmp r3, #0
    bne .l362_1
.l362_4:
    pop {r4, pc}

wcscspn:
    ldr r3, [r0]
    cmp r3, #0
    moveq r0, #0
    bxeq lr
.l363_0:
    push {r4, lr}
    ldr lr, [r1], #4
    mov r12, r0
    mov r0, #0
.l363_1:
    cmp lr, r3
    beq .l363_2
    mov r2, r1
    mov r4, lr
.l363_3:
    cmp r4, #0
    beq .l363_4
    ldr r4, [r2], #4
    cmp r4, r3
    bne .l363_3
    b .l363_2
.l363_4:
    add r0, r0, #1
    ldr r3, [r12, r0, lsl #2]
    cmp r3, #0
    bne .l363_1
.l363_2:
    pop {r4, pc}

wcspbrk:
    push {r4, lr}
    ldr r3, [r0]
    cmp r3, #0
    beq .l364_0
    ldr r12, [r1], #4
    mov lr, #0
.l364_1:
    cmp r12, r3
    beq .l364_2
    mov r2, r1
    mov r4, r12
.l364_3:
    cmp r4, #0
    beq .l364_4
    ldr r4, [r2], #4
    cmp r4, r3
    bne .l364_3
    b .l364_2
.l364_4:
    add lr, lr, #1
    ldr r3, [r0, lr, lsl #2]
    cmp r3, #0
    bne .l364_1
    b .l364_2
.l364_0:
    mov lr, #0
.l364_2:
    ldr r1, [r0, lr, lsl #2]!
    cmp r1, #0
    moveq r0, r1
    pop {r4, pc}

wcsstr:
    push {r11, lr}
    mov r2, #2
    mov r3, r1
.l365_0:
    ldr r12, [r3], #4
    sub r2, r2, #1
    cmp r12, #0
    bne .l365_0
    cmp r2, #1
    popeq {r11, pc}
.l365_1:
    rsb r12, r2, #0
.l365_2:
    mov r3, #0
.l365_3:
    ldr lr, [r0, r3, lsl #2]
    ldr r2, [r1, r3, lsl #2]
    cmp lr, r2
    bne .l365_4
    cmp lr, #0
    beq .l365_5
    add r2, r3, #1
    cmp r12, r3
    mov r3, r2
    bne .l365_3
    b .l365_5
.l365_4:
    ldr r2, [r0]
    cmp r2, #0
    beq .l365_6
    add r0, r0, #4
    b .l365_2
.l365_6:
    mov r0, #0
.l365_5:
    pop {r11, pc}

wcstok:
    cmp r0, #0
    ldreq r0, [r2]
    cmpeq r0, #0
    moveq r0, #0
    bxeq lr
.l366_0:
    push {r4, r5, r11, lr}
    ldr r3, [r0]
    cmp r3, #0
    beq .l366_1
    ldr lr, [r1]
    mov r12, #0
.l366_2:
    cmp lr, r3
    beq .l366_3
    mov r4, #4
    mov r5, lr
.l366_4:
    cmp r5, #0
    beq .l366_5
    ldr r5, [r1, r4]
    add r4, r4, #4
    cmp r5, r3
    bne .l366_4
.l366_3:
    add r12, r12, #1
    ldr r3, [r0, r12, lsl #2]
    cmp r3, #0
    bne .l366_2
.l366_1:
    mov r0, #0
    str r0, [r2]
    pop {r4, r5, r11, pc}
.l366_5:
    ldr lr, [r1], #4
    add r0, r0, r12, lsl #2
    mov r12, #0
.l366_6:
    cmp lr, r3
    beq .l366_7
    mov r4, r1
    mov r5, lr
.l366_8:
    cmp r5, #0
    beq .l366_9
    ldr r5, [r4], #4
    cmp r5, r3
    bne .l366_8
    b .l366_7
.l366_9:
    add r12, r12, #1
    ldr r3, [r0, r12, lsl #2]
    cmp r3, #0
    bne .l366_6
.l366_7:
    mov r1, r0
    mov r5, #0
    ldr r3, [r1, r12, lsl #2]!
    str r5, [r1], #4
    cmp r3, #0
    moveq r1, r3
    str r1, [r2]
    pop {r4, r5, r11, pc}

wcsdup:
    push {r4, r5, r11, lr}
    mov r4, r0
    mov r5, #0
.l367_0:
    ldr r0, [r4, r5]
    add r5, r5, #4
    cmp r0, #0
    bne .l367_0
    mov r0, r5
    bl malloc
    cmp r0, #0
    beq .l367_1
    mov r1, r4
    mov r2, r5
    pop {r4, r5, r11, lr}
    b memcpy
.l367_1:
    mov r0, #0
    pop {r4, r5, r11, pc}

__lasm_in_class:
    movw r3, :lower16:__lasm_utf8
    mov r12, #0
    movt r3, :upper16:__lasm_utf8
    ldr r3, [r3]
    cmp r3, #0
    beq .l368_0
    cmp r2, #1
    blt .l368_0
    push {r4, lr}
    mov lr, #0
    mov r12, #1
.l368_1:
    add r3, lr, r2
    add r3, r3, r3, lsr #31
    asr r4, r3, #1
    ldr r4, [r1, r4, lsl #2]
    cmp r4, r0
    addls lr, r12, r3, asr #1
    asrhi r2, r3, #1
    cmp lr, r2
    blt .l368_1
    and r12, lr, #1
    pop {r4, lr}
.l368_0:
    mov r0, r12
    bx lr

__lasm_other_case:
    movw r3, :lower16:__lasm_utf8
    movt r3, :upper16:__lasm_utf8
    ldr r3, [r3]
    cmp r3, #0
    bxeq lr
.l369_0:
    push {r4, r5, r6, lr}
    mov lr, #0
    cmp r2, #1
    blt .l369_1
    mov r12, #1
    mov r3, r2
.l369_2:
    add r4, r3, lr
    add r4, r4, r4, lsr #31
    asr r5, r4, #1
    add r6, r1, r5, lsl #4
    ldr r6, [r6, #4]
    cmp r6, r0
    addlo lr, r12, r4, asr #1
    movhs r3, r5
    cmp lr, r3
    blt .l369_2
.l369_1:
    cmp lr, r2
    bge .l369_3
    add r1, r1, lr, lsl #4
    ldr r2, [r1]
    cmp r0, r2
    blo .l369_3
    ldr r3, [r1, #8]
    sub r2, r0, r2
    udiv r6, r2, r3
    mls r2, r6, r3, r2
    cmp r2, #0
    ldreq r1, [r1, #12]
    addeq r0, r1, r0
.l369_3:
    pop {r4, r5, r6, lr}
    bx lr

towlower:
    cmp r0, #127
    bhi .l370_0
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
    bx lr
.l370_0:
    movw r1, :lower16:__lasm_to_lower
    mov r2, #182
    movt r1, :upper16:__lasm_to_lower
    b __lasm_other_case

towupper:
    cmp r0, #127
    bhi .l371_0
    sub r1, r0, #97
    cmp r1, #26
    sublo r0, r0, #32
    bx lr
.l371_0:
    movw r1, :lower16:__lasm_to_upper
    mov r2, #200
    movt r1, :upper16:__lasm_to_upper
    b __lasm_other_case

iswupper:
    cmp r0, #127
    bhi .l372_0
    sub r1, r0, #65
    mov r0, #0
    cmp r1, #26
    movwlo r0, #1
    bx lr
.l372_0:
    movw r1, :lower16:__lasm_wide_upper
    movw r2, #1308
    movt r1, :upper16:__lasm_wide_upper
    b __lasm_in_class

iswlower:
    cmp r0, #127
    bhi .l373_0
    sub r1, r0, #97
    mov r0, #0
    cmp r1, #26
    movwlo r0, #1
    bx lr
.l373_0:
    movw r1, :lower16:__lasm_wide_lower
    movw r2, #1342
    movt r1, :upper16:__lasm_wide_lower
    b __lasm_in_class

iswdigit:
    sub r1, r0, #48
    mov r0, #0
    cmp r1, #10
    movwlo r0, #1
    bx lr

iswalpha:
    cmp r0, #127
    bhi .l375_0
    orr r0, r0, #32
    sub r1, r0, #97
    mov r0, #0
    cmp r1, #26
    movwlo r0, #1
    bx lr
.l375_0:
    movw r1, :lower16:__lasm_wide_alpha
    movw r2, #1544
    movt r1, :upper16:__lasm_wide_alpha
    b __lasm_in_class

iswalnum:
    sub r2, r0, #58
    mov r1, #1
    cmn r2, #11
    bhi .l376_0
    cmp r0, #127
    bhi .l376_1
    orr r0, r0, #32
    mov r1, #0
    sub r0, r0, #97
    cmp r0, #26
    movwlo r1, #1
.l376_0:
    mov r0, r1
    bx lr
.l376_1:
    movw r1, :lower16:__lasm_wide_alpha
    movw r2, #1544
    movt r1, :upper16:__lasm_wide_alpha
    b __lasm_in_class

iswxdigit:
    sub r1, r0, #48
    orr r0, r0, #32
    cmp r1, #10
    mov r1, #0
    sub r0, r0, #97
    movwlo r1, #1
    mov r2, #0
    cmp r0, #6
    movwlo r2, #1
    orr r0, r1, r2
    bx lr

iswspace:
    mov r1, r0
    cmp r0, #128
    blo .l378_0
    movw r0, :lower16:__lasm_utf8
    movt r0, :upper16:__lasm_utf8
    ldr r0, [r0]
    cmp r0, #0
    beq .l378_0
    mov r0, #1
    cmp r1, #5760
    beq .l378_1
    movw r2, #8199
    cmp r1, r2
    beq .l378_2
    sub r2, r1, #8192
    cmp r2, #11
    bhs .l378_2
.l378_1:
    bx lr
.l378_0:
    sub r0, r1, #9
    mov r2, #0
    cmp r0, #5
    sub r0, r1, #32
    clz r0, r0
    movwlo r2, #1
    lsr r0, r0, #5
    orr r0, r0, r2
    bx lr
.l378_2:
    movw r2, #8232
    sub r2, r1, r2
    cmp r2, #2
    bxlo lr
.l378_3:
    movw r2, #8287
    cmp r1, r2
    cmpne r1, #12288
    movne r0, #0
    bx lr

iswblank:
    cmp r0, #127
    bhi .l379_0
    sub r1, r0, #32
    sub r0, r0, #9
    clz r0, r0
    clz r1, r1
    lsr r0, r0, #5
    lsr r1, r1, #5
    orr r0, r1, r0
    bx lr
.l379_0:
    push {r4, lr}
    lsr r1, r0, #1
    movw r2, #4116
    subs r4, r1, r2
    movwne r4, #1
    bl iswspace
    cmp r0, #0
    movwne r0, #1
    and r0, r4, r0
    pop {r4, pc}

iswcntrl:
    mov r1, #1
    cmp r0, #32
    blo .l380_0
    cmp r0, #127
    beq .l380_0
    movw r1, :lower16:__lasm_utf8
    movt r1, :upper16:__lasm_utf8
    ldr r1, [r1]
    cmp r1, #0
    beq .l380_1
    movw r1, #61420
    movt r1, #65535
    add r1, r1, r0, lsr #1
    bic r0, r0, #31
    clz r1, r1
    sub r0, r0, #128
    clz r0, r0
    lsr r1, r1, #5
    lsr r0, r0, #5
    orr r1, r0, r1
    b .l380_0
.l380_1:
    mov r1, #0
.l380_0:
    mov r0, r1
    bx lr

iswgraph:
    cmp r0, #127
    bhi .l381_0
    sub r1, r0, #33
    mov r0, #0
    cmp r1, #94
    movwlo r0, #1
    bx lr
.l381_0:
    movw r1, :lower16:__lasm_wide_graph
    movw r2, #1426
    movt r1, :upper16:__lasm_wide_graph
    b __lasm_in_class

iswprint:
    push {r4, lr}
    mov r4, r0
    cmp r0, #127
    bhi .l382_0
    sub r1, r4, #32
    mov r0, #0
    cmp r1, #95
    movwlo r0, #1
    pop {r4, pc}
.l382_0:
    movw r1, :lower16:__lasm_wide_graph
    mov r0, r4
    movt r1, :upper16:__lasm_wide_graph
    movw r2, #1426
    bl __lasm_in_class
    mov r1, r0
    mov r0, #1
    cmp r1, #0
    popne {r4, pc}
.l382_1:
    mov r0, r4
    pop {r4, lr}
    b iswblank

iswpunct:
    push {r4, lr}
    mov r4, r0
    cmp r0, #127
    bhi .l383_0
    sub r1, r4, #33
    mov r0, #0
    cmp r1, #94
    movwlo r0, #1
    b .l383_1
.l383_0:
    movw r1, :lower16:__lasm_wide_graph
    mov r0, r4
    movt r1, :upper16:__lasm_wide_graph
    movw r2, #1426
    bl __lasm_in_class
.l383_1:
    cmp r0, #0
    beq .l383_2
    mov r0, r4
    bl iswalnum
    eor r0, r0, #1
    pop {r4, pc}
.l383_2:
    mov r0, #0
    pop {r4, pc}

wcwidth:
    push {r4, lr}
    mov r4, r0
    cmp r0, #127
    bhi .l384_0
    cmp r4, #0
    sub r0, r4, #32
    mvnne r4, #0
    cmp r0, #95
    movwlo r4, #1
    mov r0, r4
    pop {r4, pc}
.l384_0:
    movw r1, :lower16:__lasm_wide_none
    mov r0, r4
    movt r1, :upper16:__lasm_wide_none
    mov r2, #712
    bl __lasm_in_class
    mov r1, r0
    mov r0, #0
    cmp r1, #0
    beq .l384_1
    pop {r4, pc}
.l384_1:
    movw r1, :lower16:__lasm_wide_double
    mov r0, r4
    movt r1, :upper16:__lasm_wide_double
    mov r2, #254
    bl __lasm_in_class
    mov r1, r0
    mov r0, #2
    cmp r1, #0
    popne {r4, pc}
.l384_2:
    mov r0, r4
    bl iswprint
    mov r1, r0
    mov r0, #1
    cmp r1, #0
    mvneq r0, #0
    pop {r4, pc}

wcswidth:
    push {r4, r5, r6, lr}
    cmp r1, #0
    beq .l385_0
    mov r5, r1
    mov r6, r0
    mov r4, #0
.l385_1:
    ldr r0, [r6]
    cmp r0, #0
    beq .l385_2
    bl wcwidth
    cmp r0, #0
    bmi .l385_3
    subs r5, r5, #1
    add r4, r0, r4
    add r6, r6, #4
    bne .l385_1
    b .l385_2
.l385_0:
    mov r4, #0
    b .l385_2
.l385_3:
    mvn r4, #0
.l385_2:
    mov r0, r4
    pop {r4, r5, r6, pc}

wctype:
    push {r4, r5, r6, lr}
    movw r6, :lower16:__lasm_class_names
    mov r5, r0
    mov r4, #1
    movt r6, :upper16:__lasm_class_names
.l386_0:
    mov r0, r5
    mov r1, r6
    bl strcmp
    cmp r0, #0
    beq .l386_1
    add r4, r4, #1
    add r6, r6, #8
    cmp r4, #13
    bne .l386_0
    mov r4, #0
.l386_1:
    mov r0, r4
    pop {r4, r5, r6, pc}

iswctype:
    cmp r1, #6
    bgt .l387_0
    cmp r1, #3
    bgt .l387_1
    cmp r1, #1
    beq .l387_2
    cmp r1, #2
    beq .l387_3
    cmp r1, #3
    mov r1, #0
    bne .l387_4
    b iswblank
.l387_0:
    cmp r1, #9
    bgt .l387_5
    cmp r1, #7
    beq .l387_6
    cmp r1, #8
    beq .l387_7
    cmp r1, #9
    mov r1, #0
    bne .l387_4
    b iswpunct
.l387_1:
    cmp r1, #4
    beq .l387_8
    cmp r1, #5
    beq .l387_9
    cmp r1, #6
    mov r1, #0
    bne .l387_4
    cmp r0, #127
    bhi .l387_10
    sub r0, r0, #33
    cmp r0, #94
    b .l387_11
.l387_5:
    cmp r1, #10
    beq .l387_12
    cmp r1, #11
    beq .l387_13
    cmp r1, #12
    mov r1, #0
    bne .l387_4
    sub r1, r0, #48
    orr r0, r0, #32
    cmp r1, #10
    mov r1, #0
    sub r0, r0, #97
    movwlo r1, #1
    mov r2, #0
    cmp r0, #6
    movwlo r2, #1
    orr r1, r1, r2
    b .l387_4
.l387_2:
    b iswalnum
.l387_6:
    cmp r0, #127
    bls .l387_14
    movw r1, :lower16:__lasm_wide_lower
    movw r2, #1342
    movt r1, :upper16:__lasm_wide_lower
    b __lasm_in_class
.l387_8:
    mov r1, #1
    cmp r0, #32
    blo .l387_4
    cmp r0, #127
    beq .l387_4
    movw r1, :lower16:__lasm_utf8
    movt r1, :upper16:__lasm_utf8
    ldr r1, [r1]
    cmp r1, #0
    mov r1, #0
    beq .l387_4
    movw r1, #61420
    movt r1, #65535
    add r1, r1, r0, lsr #1
    bic r0, r0, #31
    clz r1, r1
    sub r0, r0, #128
    clz r0, r0
    lsr r1, r1, #5
    lsr r0, r0, #5
    orr r1, r0, r1
    b .l387_4
.l387_12:
    b iswspace
.l387_3:
    cmp r0, #127
    bhi .l387_15
    orr r0, r0, #32
.l387_14:
    sub r0, r0, #97
    b .l387_16
.l387_7:
    b iswprint
.l387_9:
    sub r0, r0, #48
    mov r1, #0
    cmp r0, #10
    b .l387_11
.l387_13:
    cmp r0, #127
    bhi .l387_17
    sub r0, r0, #65
.l387_16:
    mov r1, #0
    cmp r0, #26
.l387_11:
    movwlo r1, #1
.l387_4:
    mov r0, r1
    bx lr
.l387_10:
    movw r1, :lower16:__lasm_wide_graph
    movw r2, #1426
    movt r1, :upper16:__lasm_wide_graph
    b __lasm_in_class
.l387_15:
    movw r1, :lower16:__lasm_wide_alpha
    movw r2, #1544
    movt r1, :upper16:__lasm_wide_alpha
    b __lasm_in_class
.l387_17:
    movw r1, :lower16:__lasm_wide_upper
    movw r2, #1308
    movt r1, :upper16:__lasm_wide_upper
    b __lasm_in_class

wctrans:
    push {r4, lr}
    movw r1, :lower16:.l388_0
    mov r4, r0
    movt r1, :upper16:.l388_0
    bl strcmp
    cmp r0, #0
    beq .l388_1
    movw r1, :lower16:.l388_2
    mov r0, r4
    movt r1, :upper16:.l388_2
    bl strcmp
    clz r0, r0
    lsr r0, r0, #5
    lsl r0, r0, #1
    pop {r4, pc}
.l388_1:
    mov r0, #1
    pop {r4, pc}
    .section .rodata
.l388_0:
    .asciz "tolower"
.l388_2:
    .asciz "toupper"
    .balign 4

towctrans:
    cmp r1, #2
    beq .l389_0
    cmp r1, #1
    bxne lr
.l389_1:
    cmp r0, #127
    bhi .l389_2
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
    bx lr
.l389_0:
    cmp r0, #127
    bhi .l389_3
    sub r1, r0, #97
    cmp r1, #26
    sublo r0, r0, #32
    bx lr
.l389_2:
    movw r1, :lower16:__lasm_to_lower
    mov r2, #182
    movt r1, :upper16:__lasm_to_lower
    b __lasm_other_case
.l389_3:
    movw r1, :lower16:__lasm_to_upper
    mov r2, #200
    movt r1, :upper16:__lasm_to_upper
    b __lasm_other_case

wcscasecmp:
    push {r4, r5, r6, r7, r11, lr}
    movw r6, :lower16:__lasm_to_lower
    mov r4, r1
    mov r5, r0
    movt r6, :upper16:__lasm_to_lower
.l390_0:
    ldr r7, [r5]
    cmp r7, #127
    bhi .l390_1
    sub r0, r7, #65
    cmp r0, #26
    addlo r7, r7, #32
    b .l390_2
.l390_1:
    mov r0, r7
    mov r1, r6
    mov r2, #182
    bl __lasm_other_case
    mov r7, r0
.l390_2:
    ldr r0, [r4]
    cmp r0, #127
    bhi .l390_3
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
    b .l390_4
.l390_3:
    mov r1, r6
    mov r2, #182
    bl __lasm_other_case
.l390_4:
    cmp r7, r0
    bne .l390_5
    cmp r7, #0
    beq .l390_6
    add r4, r4, #4
    add r5, r5, #4
    b .l390_0
.l390_5:
    mov r0, #1
    mvnlo r0, #0
    pop {r4, r5, r6, r7, r11, pc}
.l390_6:
    mov r0, #0
    pop {r4, r5, r6, r7, r11, pc}

wcstol:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    add r11, sp, #28
    sub sp, sp, #12
    mov r8, r2
    mov r9, r1
    mov r5, r0
    mov r6, #0
    mov r10, #1
    mov r4, #107
.l391_0:
    ldr r7, [r5, r6, lsl #2]
    cmp r7, #127
    bhi .l391_1
    sub r0, r7, #58
    cmn r0, #11
    bhi .l391_2
    orr r0, r7, #32
    sub r0, r0, #123
    cmn r0, #27
    bhi .l391_2
.l391_1:
    mov r0, r7
    bl iswspace
    cmp r0, #0
    bne .l391_2
    sub r0, r7, #40
    cmp r0, #6
    bhi .l391_3
    tst r4, r10, lsl r0
    beq .l391_3
.l391_2:
    add r6, r6, #1
    b .l391_0
.l391_3:
    cmp r7, #95
    beq .l391_2
    add r0, r6, #8
    bic r0, r0, #7
    sub r7, sp, r0
    mov sp, r7
    cmp r6, #0
    beq .l391_4
    mov r0, #0
.l391_5:
    ldr r1, [r5, r0, lsl #2]
    strb r1, [r7, r0]
    add r0, r0, #1
    cmp r6, r0
    bne .l391_5
.l391_4:
    mov r0, #0
    sub r1, r11, #36
    strb r0, [r7, r6]
    mov r0, r7
    mov r2, r8
    bl strtol
    cmp r9, #0
    ldrne r1, [r11, #-36]
    subne r1, r1, r7
    addne r1, r5, r1, lsl #2
    strne r1, [r9]
    sub sp, r11, #28
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}

__isoc23_wcstol:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    add r11, sp, #28
    sub sp, sp, #12
    mov r8, r2
    mov r9, r1
    mov r5, r0
    mov r6, #0
    mov r10, #1
    mov r4, #107
.l392_0:
    ldr r7, [r5, r6, lsl #2]
    cmp r7, #127
    bhi .l392_1
    sub r0, r7, #58
    cmn r0, #11
    bhi .l392_2
    orr r0, r7, #32
    sub r0, r0, #123
    cmn r0, #27
    bhi .l392_2
.l392_1:
    mov r0, r7
    bl iswspace
    cmp r0, #0
    bne .l392_2
    sub r0, r7, #40
    cmp r0, #6
    bhi .l392_3
    tst r4, r10, lsl r0
    beq .l392_3
.l392_2:
    add r6, r6, #1
    b .l392_0
.l392_3:
    cmp r7, #95
    beq .l392_2
    add r0, r6, #8
    bic r0, r0, #7
    sub r7, sp, r0
    mov sp, r7
    cmp r6, #0
    beq .l392_4
    mov r0, #0
.l392_5:
    ldr r1, [r5, r0, lsl #2]
    strb r1, [r7, r0]
    add r0, r0, #1
    cmp r6, r0
    bne .l392_5
.l392_4:
    mov r0, #0
    sub r1, r11, #36
    strb r0, [r7, r6]
    mov r0, r7
    mov r2, r8
    bl __isoc23_strtol
    cmp r9, #0
    ldrne r1, [r11, #-36]
    subne r1, r1, r7
    addne r1, r5, r1, lsl #2
    strne r1, [r9]
    sub sp, r11, #28
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}

wcstoul:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    add r11, sp, #28
    sub sp, sp, #12
    mov r8, r2
    mov r9, r1
    mov r5, r0
    mov r6, #0
    mov r10, #1
    mov r4, #107
.l393_0:
    ldr r7, [r5, r6, lsl #2]
    cmp r7, #127
    bhi .l393_1
    sub r0, r7, #58
    cmn r0, #11
    bhi .l393_2
    orr r0, r7, #32
    sub r0, r0, #123
    cmn r0, #27
    bhi .l393_2
.l393_1:
    mov r0, r7
    bl iswspace
    cmp r0, #0
    bne .l393_2
    sub r0, r7, #40
    cmp r0, #6
    bhi .l393_3
    tst r4, r10, lsl r0
    beq .l393_3
.l393_2:
    add r6, r6, #1
    b .l393_0
.l393_3:
    cmp r7, #95
    beq .l393_2
    add r0, r6, #8
    bic r0, r0, #7
    sub r7, sp, r0
    mov sp, r7
    cmp r6, #0
    beq .l393_4
    mov r0, #0
.l393_5:
    ldr r1, [r5, r0, lsl #2]
    strb r1, [r7, r0]
    add r0, r0, #1
    cmp r6, r0
    bne .l393_5
.l393_4:
    mov r0, #0
    sub r1, r11, #36
    strb r0, [r7, r6]
    mov r0, r7
    mov r2, r8
    bl strtoul
    cmp r9, #0
    ldrne r1, [r11, #-36]
    subne r1, r1, r7
    addne r1, r5, r1, lsl #2
    strne r1, [r9]
    sub sp, r11, #28
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}

__isoc23_wcstoul:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    add r11, sp, #28
    sub sp, sp, #12
    mov r8, r2
    mov r9, r1
    mov r5, r0
    mov r6, #0
    mov r10, #1
    mov r4, #107
.l394_0:
    ldr r7, [r5, r6, lsl #2]
    cmp r7, #127
    bhi .l394_1
    sub r0, r7, #58
    cmn r0, #11
    bhi .l394_2
    orr r0, r7, #32
    sub r0, r0, #123
    cmn r0, #27
    bhi .l394_2
.l394_1:
    mov r0, r7
    bl iswspace
    cmp r0, #0
    bne .l394_2
    sub r0, r7, #40
    cmp r0, #6
    bhi .l394_3
    tst r4, r10, lsl r0
    beq .l394_3
.l394_2:
    add r6, r6, #1
    b .l394_0
.l394_3:
    cmp r7, #95
    beq .l394_2
    add r0, r6, #8
    bic r0, r0, #7
    sub r7, sp, r0
    mov sp, r7
    cmp r6, #0
    beq .l394_4
    mov r0, #0
.l394_5:
    ldr r1, [r5, r0, lsl #2]
    strb r1, [r7, r0]
    add r0, r0, #1
    cmp r6, r0
    bne .l394_5
.l394_4:
    mov r0, #0
    sub r1, r11, #36
    strb r0, [r7, r6]
    mov r0, r7
    mov r2, r8
    bl __isoc23_strtoul
    cmp r9, #0
    ldrne r1, [r11, #-36]
    subne r1, r1, r7
    addne r1, r5, r1, lsl #2
    strne r1, [r9]
    sub sp, r11, #28
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}

wcstoll:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    add r11, sp, #28
    sub sp, sp, #12
    mov r8, r2
    mov r9, r1
    mov r5, r0
    mov r6, #0
    mov r10, #1
    mov r4, #107
.l395_0:
    ldr r7, [r5, r6, lsl #2]
    cmp r7, #127
    bhi .l395_1
    sub r0, r7, #58
    cmn r0, #11
    bhi .l395_2
    orr r0, r7, #32
    sub r0, r0, #123
    cmn r0, #27
    bhi .l395_2
.l395_1:
    mov r0, r7
    bl iswspace
    cmp r0, #0
    bne .l395_2
    sub r0, r7, #40
    cmp r0, #6
    bhi .l395_3
    tst r4, r10, lsl r0
    beq .l395_3
.l395_2:
    add r6, r6, #1
    b .l395_0
.l395_3:
    cmp r7, #95
    beq .l395_2
    add r0, r6, #8
    bic r0, r0, #7
    sub r7, sp, r0
    mov sp, r7
    cmp r6, #0
    beq .l395_4
    mov r0, #0
.l395_5:
    ldr r1, [r5, r0, lsl #2]
    strb r1, [r7, r0]
    add r0, r0, #1
    cmp r6, r0
    bne .l395_5
.l395_4:
    mov r0, #0
    sub r1, r11, #36
    strb r0, [r7, r6]
    mov r0, r7
    mov r2, r8
    bl strtoll
    cmp r9, #0
    ldrne r2, [r11, #-36]
    subne r2, r2, r7
    addne r2, r5, r2, lsl #2
    strne r2, [r9]
    sub sp, r11, #28
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}

__isoc23_wcstoll:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    add r11, sp, #28
    sub sp, sp, #12
    mov r8, r2
    mov r9, r1
    mov r5, r0
    mov r6, #0
    mov r10, #1
    mov r4, #107
.l396_0:
    ldr r7, [r5, r6, lsl #2]
    cmp r7, #127
    bhi .l396_1
    sub r0, r7, #58
    cmn r0, #11
    bhi .l396_2
    orr r0, r7, #32
    sub r0, r0, #123
    cmn r0, #27
    bhi .l396_2
.l396_1:
    mov r0, r7
    bl iswspace
    cmp r0, #0
    bne .l396_2
    sub r0, r7, #40
    cmp r0, #6
    bhi .l396_3
    tst r4, r10, lsl r0
    beq .l396_3
.l396_2:
    add r6, r6, #1
    b .l396_0
.l396_3:
    cmp r7, #95
    beq .l396_2
    add r0, r6, #8
    bic r0, r0, #7
    sub r7, sp, r0
    mov sp, r7
    cmp r6, #0
    beq .l396_4
    mov r0, #0
.l396_5:
    ldr r1, [r5, r0, lsl #2]
    strb r1, [r7, r0]
    add r0, r0, #1
    cmp r6, r0
    bne .l396_5
.l396_4:
    mov r0, #0
    sub r1, r11, #36
    strb r0, [r7, r6]
    mov r0, r7
    mov r2, r8
    bl __isoc23_strtoll
    cmp r9, #0
    ldrne r2, [r11, #-36]
    subne r2, r2, r7
    addne r2, r5, r2, lsl #2
    strne r2, [r9]
    sub sp, r11, #28
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}

wcstoull:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    add r11, sp, #28
    sub sp, sp, #12
    mov r8, r2
    mov r9, r1
    mov r5, r0
    mov r6, #0
    mov r10, #1
    mov r4, #107
.l397_0:
    ldr r7, [r5, r6, lsl #2]
    cmp r7, #127
    bhi .l397_1
    sub r0, r7, #58
    cmn r0, #11
    bhi .l397_2
    orr r0, r7, #32
    sub r0, r0, #123
    cmn r0, #27
    bhi .l397_2
.l397_1:
    mov r0, r7
    bl iswspace
    cmp r0, #0
    bne .l397_2
    sub r0, r7, #40
    cmp r0, #6
    bhi .l397_3
    tst r4, r10, lsl r0
    beq .l397_3
.l397_2:
    add r6, r6, #1
    b .l397_0
.l397_3:
    cmp r7, #95
    beq .l397_2
    add r0, r6, #8
    bic r0, r0, #7
    sub r7, sp, r0
    mov sp, r7
    cmp r6, #0
    beq .l397_4
    mov r0, #0
.l397_5:
    ldr r1, [r5, r0, lsl #2]
    strb r1, [r7, r0]
    add r0, r0, #1
    cmp r6, r0
    bne .l397_5
.l397_4:
    mov r0, #0
    sub r1, r11, #36
    strb r0, [r7, r6]
    mov r0, r7
    mov r2, r8
    bl strtoull
    cmp r9, #0
    ldrne r2, [r11, #-36]
    subne r2, r2, r7
    addne r2, r5, r2, lsl #2
    strne r2, [r9]
    sub sp, r11, #28
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}

__isoc23_wcstoull:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    add r11, sp, #28
    sub sp, sp, #12
    mov r8, r2
    mov r9, r1
    mov r5, r0
    mov r6, #0
    mov r10, #1
    mov r4, #107
.l398_0:
    ldr r7, [r5, r6, lsl #2]
    cmp r7, #127
    bhi .l398_1
    sub r0, r7, #58
    cmn r0, #11
    bhi .l398_2
    orr r0, r7, #32
    sub r0, r0, #123
    cmn r0, #27
    bhi .l398_2
.l398_1:
    mov r0, r7
    bl iswspace
    cmp r0, #0
    bne .l398_2
    sub r0, r7, #40
    cmp r0, #6
    bhi .l398_3
    tst r4, r10, lsl r0
    beq .l398_3
.l398_2:
    add r6, r6, #1
    b .l398_0
.l398_3:
    cmp r7, #95
    beq .l398_2
    add r0, r6, #8
    bic r0, r0, #7
    sub r7, sp, r0
    mov sp, r7
    cmp r6, #0
    beq .l398_4
    mov r0, #0
.l398_5:
    ldr r1, [r5, r0, lsl #2]
    strb r1, [r7, r0]
    add r0, r0, #1
    cmp r6, r0
    bne .l398_5
.l398_4:
    mov r0, #0
    sub r1, r11, #36
    strb r0, [r7, r6]
    mov r0, r7
    mov r2, r8
    bl __isoc23_strtoull
    cmp r9, #0
    ldrne r2, [r11, #-36]
    subne r2, r2, r7
    addne r2, r5, r2, lsl #2
    strne r2, [r9]
    sub sp, r11, #28
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}

wcstof:
    push {r4, r5, r6, r7, r8, r9, r11, lr}
    add r11, sp, #24
    sub sp, sp, #8
    mov r8, r1
    mov r5, r0
    mov r7, #0
    mov r9, #1
    mov r4, #107
.l399_0:
    ldr r6, [r5, r7, lsl #2]
    cmp r6, #127
    bhi .l399_1
    sub r0, r6, #58
    cmn r0, #11
    bhi .l399_2
    orr r0, r6, #32
    sub r0, r0, #123
    cmn r0, #27
    bhi .l399_2
.l399_1:
    mov r0, r6
    bl iswspace
    cmp r0, #0
    bne .l399_2
    sub r0, r6, #40
    cmp r0, #6
    bhi .l399_3
    tst r4, r9, lsl r0
    beq .l399_3
.l399_2:
    add r7, r7, #1
    b .l399_0
.l399_3:
    cmp r6, #95
    beq .l399_2
    add r0, r7, #8
    bic r0, r0, #7
    sub r6, sp, r0
    mov sp, r6
    cmp r7, #0
    beq .l399_4
    mov r0, #0
.l399_5:
    ldr r1, [r5, r0, lsl #2]
    strb r1, [r6, r0]
    add r0, r0, #1
    cmp r7, r0
    bne .l399_5
.l399_4:
    mov r0, #0
    sub r1, r11, #32
    strb r0, [r6, r7]
    mov r0, r6
    bl strtof
    cmp r8, #0
    ldrne r0, [r11, #-32]
    subne r0, r0, r6
    addne r0, r5, r0, lsl #2
    strne r0, [r8]
    sub sp, r11, #24
    pop {r4, r5, r6, r7, r8, r9, r11, pc}

wcstof.soft:
    push {r4, r5, r6, r7, r8, r9, r11, lr}
    add r11, sp, #24
    sub sp, sp, #8
    mov r8, r1
    mov r5, r0
    mov r7, #0
    mov r9, #1
    mov r4, #107
.l400_0:
    ldr r6, [r5, r7, lsl #2]
    cmp r6, #127
    bhi .l400_1
    sub r0, r6, #58
    cmn r0, #11
    bhi .l400_2
    orr r0, r6, #32
    sub r0, r0, #123
    cmn r0, #27
    bhi .l400_2
.l400_1:
    mov r0, r6
    bl iswspace
    cmp r0, #0
    bne .l400_2
    sub r0, r6, #40
    cmp r0, #6
    bhi .l400_3
    tst r4, r9, lsl r0
    beq .l400_3
.l400_2:
    add r7, r7, #1
    b .l400_0
.l400_3:
    cmp r6, #95
    beq .l400_2
    add r0, r7, #8
    bic r0, r0, #7
    sub r6, sp, r0
    mov sp, r6
    cmp r7, #0
    beq .l400_4
    mov r0, #0
.l400_5:
    ldr r1, [r5, r0, lsl #2]
    strb r1, [r6, r0]
    add r0, r0, #1
    cmp r7, r0
    bne .l400_5
.l400_4:
    mov r0, #0
    sub r1, r11, #32
    strb r0, [r6, r7]
    mov r0, r6
    bl strtof
    cmp r8, #0
    ldrne r1, [r11, #-32]
    subne r1, r1, r6
    addne r1, r5, r1, lsl #2
    strne r1, [r8]
    sub sp, r11, #24
    pop {r4, r5, r6, r7, r8, r9, r11, pc}

wcstod:
    push {r4, r5, r6, r7, r8, r9, r11, lr}
    add r11, sp, #24
    sub sp, sp, #8
    mov r8, r1
    mov r5, r0
    mov r7, #0
    mov r9, #1
    mov r4, #107
.l401_0:
    ldr r6, [r5, r7, lsl #2]
    cmp r6, #127
    bhi .l401_1
    sub r0, r6, #58
    cmn r0, #11
    bhi .l401_2
    orr r0, r6, #32
    sub r0, r0, #123
    cmn r0, #27
    bhi .l401_2
.l401_1:
    mov r0, r6
    bl iswspace
    cmp r0, #0
    bne .l401_2
    sub r0, r6, #40
    cmp r0, #6
    bhi .l401_3
    tst r4, r9, lsl r0
    beq .l401_3
.l401_2:
    add r7, r7, #1
    b .l401_0
.l401_3:
    cmp r6, #95
    beq .l401_2
    add r0, r7, #8
    bic r0, r0, #7
    sub r6, sp, r0
    mov sp, r6
    cmp r7, #0
    beq .l401_4
    mov r0, #0
.l401_5:
    ldr r1, [r5, r0, lsl #2]
    strb r1, [r6, r0]
    add r0, r0, #1
    cmp r7, r0
    bne .l401_5
.l401_4:
    mov r0, #0
    sub r1, r11, #32
    strb r0, [r6, r7]
    mov r0, r6
    bl strtod
    cmp r8, #0
    ldrne r0, [r11, #-32]
    subne r0, r0, r6
    addne r0, r5, r0, lsl #2
    strne r0, [r8]
    sub sp, r11, #24
    pop {r4, r5, r6, r7, r8, r9, r11, pc}

wcstod.soft:
    push {r4, r5, r6, r7, r8, r9, r11, lr}
    add r11, sp, #24
    sub sp, sp, #8
    mov r8, r1
    mov r5, r0
    mov r7, #0
    mov r9, #1
    mov r4, #107
.l402_0:
    ldr r6, [r5, r7, lsl #2]
    cmp r6, #127
    bhi .l402_1
    sub r0, r6, #58
    cmn r0, #11
    bhi .l402_2
    orr r0, r6, #32
    sub r0, r0, #123
    cmn r0, #27
    bhi .l402_2
.l402_1:
    mov r0, r6
    bl iswspace
    cmp r0, #0
    bne .l402_2
    sub r0, r6, #40
    cmp r0, #6
    bhi .l402_3
    tst r4, r9, lsl r0
    beq .l402_3
.l402_2:
    add r7, r7, #1
    b .l402_0
.l402_3:
    cmp r6, #95
    beq .l402_2
    add r0, r7, #8
    bic r0, r0, #7
    sub r6, sp, r0
    mov sp, r6
    cmp r7, #0
    beq .l402_4
    mov r0, #0
.l402_5:
    ldr r1, [r5, r0, lsl #2]
    strb r1, [r6, r0]
    add r0, r0, #1
    cmp r7, r0
    bne .l402_5
.l402_4:
    mov r0, #0
    sub r1, r11, #32
    strb r0, [r6, r7]
    mov r0, r6
    bl strtod
    cmp r8, #0
    ldrne r2, [r11, #-32]
    subne r2, r2, r6
    addne r2, r5, r2, lsl #2
    strne r2, [r8]
    sub sp, r11, #24
    pop {r4, r5, r6, r7, r8, r9, r11, pc}

wcstold:
    push {r4, r5, r6, r7, r8, r9, r11, lr}
    add r11, sp, #24
    sub sp, sp, #8
    mov r8, r1
    mov r5, r0
    mov r7, #0
    mov r9, #1
    mov r4, #107
.l403_0:
    ldr r6, [r5, r7, lsl #2]
    cmp r6, #127
    bhi .l403_1
    sub r0, r6, #58
    cmn r0, #11
    bhi .l403_2
    orr r0, r6, #32
    sub r0, r0, #123
    cmn r0, #27
    bhi .l403_2
.l403_1:
    mov r0, r6
    bl iswspace
    cmp r0, #0
    bne .l403_2
    sub r0, r6, #40
    cmp r0, #6
    bhi .l403_3
    tst r4, r9, lsl r0
    beq .l403_3
.l403_2:
    add r7, r7, #1
    b .l403_0
.l403_3:
    cmp r6, #95
    beq .l403_2
    add r0, r7, #8
    bic r0, r0, #7
    sub r6, sp, r0
    mov sp, r6
    cmp r7, #0
    beq .l403_4
    mov r0, #0
.l403_5:
    ldr r1, [r5, r0, lsl #2]
    strb r1, [r6, r0]
    add r0, r0, #1
    cmp r7, r0
    bne .l403_5
.l403_4:
    mov r0, #0
    sub r1, r11, #32
    strb r0, [r6, r7]
    mov r0, r6
    bl strtold
    cmp r8, #0
    ldrne r0, [r11, #-32]
    subne r0, r0, r6
    addne r0, r5, r0, lsl #2
    strne r0, [r8]
    sub sp, r11, #24
    pop {r4, r5, r6, r7, r8, r9, r11, pc}

wcstold.soft:
    push {r4, r5, r6, r7, r8, r9, r11, lr}
    add r11, sp, #24
    sub sp, sp, #8
    mov r8, r1
    mov r5, r0
    mov r7, #0
    mov r9, #1
    mov r4, #107
.l404_0:
    ldr r6, [r5, r7, lsl #2]
    cmp r6, #127
    bhi .l404_1
    sub r0, r6, #58
    cmn r0, #11
    bhi .l404_2
    orr r0, r6, #32
    sub r0, r0, #123
    cmn r0, #27
    bhi .l404_2
.l404_1:
    mov r0, r6
    bl iswspace
    cmp r0, #0
    bne .l404_2
    sub r0, r6, #40
    cmp r0, #6
    bhi .l404_3
    tst r4, r9, lsl r0
    beq .l404_3
.l404_2:
    add r7, r7, #1
    b .l404_0
.l404_3:
    cmp r6, #95
    beq .l404_2
    add r0, r7, #8
    bic r0, r0, #7
    sub r6, sp, r0
    mov sp, r6
    cmp r7, #0
    beq .l404_4
    mov r0, #0
.l404_5:
    ldr r1, [r5, r0, lsl #2]
    strb r1, [r6, r0]
    add r0, r0, #1
    cmp r7, r0
    bne .l404_5
.l404_4:
    mov r0, #0
    sub r1, r11, #32
    strb r0, [r6, r7]
    mov r0, r6
    bl strtold
    cmp r8, #0
    ldrne r2, [r11, #-32]
    subne r2, r2, r6
    addne r2, r5, r2, lsl #2
    strne r2, [r8]
    sub sp, r11, #24
    pop {r4, r5, r6, r7, r8, r9, r11, pc}

fgetwc:
    push {r4, r5, r6, r7, r11, lr}
    sub sp, sp, #16
    add r5, sp, #4
    add r6, sp, #3
    add r7, sp, #8
    mov r4, r0
    mov r0, #0
    str r0, [sp, #12]
    str r0, [sp, #8]
.l405_0:
    mov r0, r4
    bl fgetc
    cmn r0, #1
    ble .l405_1
    strb r0, [sp, #3]
    mov r0, r5
    mov r1, r6
    mov r2, #1
    mov r3, r7
    bl mbrtowc
    cmn r0, #1
    bgt .l405_2
    bne .l405_0
    mvn r0, #0
    b .l405_3
.l405_1:
    ldr r1, [sp, #12]
    mvn r0, #0
    cmp r1, #0
    movwne r1, :lower16:__lasm_errno
    movne r2, #84
    movtne r1, :upper16:__lasm_errno
    strne r2, [r1]
    b .l405_3
.l405_2:
    ldr r0, [sp, #4]
.l405_3:
    add sp, sp, #16
    pop {r4, r5, r6, r7, r11, pc}

getwc:
    b fgetwc

getwchar:
    mov r0, #0
    b fgetwc

fgetws:
    push {r4, r5, r6, r7, r11, lr}
    cmp r1, #1
    mov r5, r2
    movle r1, #1
    sub r7, r1, #1
    mov r4, r0
    mov r6, #0
.l408_0:
    cmp r7, r6
    beq .l408_1
    mov r0, r5
    bl fgetwc
    cmn r0, #1
    beq .l408_2
    str r0, [r4, r6, lsl #2]
    add r6, r6, #1
    cmp r0, #10
    bne .l408_0
    b .l408_3
.l408_1:
    mov r6, r7
.l408_2:
    cmp r6, #0
    beq .l408_4
.l408_3:
    mov r0, #0
    str r0, [r4, r6, lsl #2]
    b .l408_5
.l408_4:
    mov r4, #0
.l408_5:
    mov r0, r4
    pop {r4, r5, r6, r7, r11, pc}

ungetwc:
    push {r4, lr}
    mov r4, r0
    mvn r0, #0
    cmp r4, #127
    pophi {r4, pc}
.l409_0:
    mov r0, r4
    bl ungetc
    cmn r0, #1
    mvnle r4, #0
    mov r0, r4
    pop {r4, pc}

fputwc:
    push {r4, r5, r6, lr}
    sub sp, sp, #8
    mov r4, r0
    add r0, sp, #4
    mov r5, r1
    mov r1, r4
    bl wcrtomb
    cmp r0, #1
    blt .l410_0
    mov r6, r0
    add r0, sp, #4
    mov r1, #1
    mov r2, r6
    mov r3, r5
    bl fwrite
    cmp r0, r6
    mvnne r4, #0
    b .l410_1
.l410_0:
    mvn r4, #0
.l410_1:
    mov r0, r4
    add sp, sp, #8
    pop {r4, r5, r6, pc}

putwc:
    b fputwc

putwchar:
    mov r1, #1
    b fputwc

fputws:
    push {r4, r5, r6, r7, r8, r9, r10, lr}
    sub sp, sp, #264
    cmp r0, #0
    str r0, [sp, #260]
    beq .l413_0
    add r5, sp, #4
    add r8, sp, #260
    mov r4, r1
    mvn r6, #0
.l413_1:
    mov r0, r5
    mov r1, r8
    mvn r2, #0
    mov r3, #256
    bl wcsnrtombs
    cmp r0, #0
    bmi .l413_2
    mov r7, r0
    mov r0, r5
    mov r1, #1
    mov r2, r7
    mov r3, r4
    bl fwrite
    cmp r0, r7
    bne .l413_2
    ldr r0, [sp, #260]
    cmp r0, #0
    bne .l413_1
.l413_0:
    mov r6, #1
.l413_2:
    mov r0, r6
    add sp, sp, #264
    pop {r4, r5, r6, r7, r8, r9, r10, pc}

fwide:
    mov r0, r1
    bx lr

__lasm_wide_state:
    .zero 8
    .balign 4

__lasm_text_state:
    .zero 8
    .balign 4

__lasm_wide_alpha:
    .long 65, 91, 97, 123, 170, 171, 181, 182
    .long 186, 187, 192, 215, 216, 247, 248, 706
    .long 710, 722, 736, 741, 748, 749, 750, 751
    .long 837, 838, 880, 885, 886, 888, 890, 894
    .long 895, 896, 902, 903, 904, 907, 908, 909
    .long 910, 930, 931, 1014, 1015, 1154, 1162, 1328
    .long 1329, 1367, 1369, 1370, 1376, 1417, 1456, 1470
    .long 1471, 1472, 1473, 1475, 1476, 1478, 1479, 1480
    .long 1488, 1515, 1519, 1523, 1552, 1563, 1568, 1624
    .long 1625, 1642, 1646, 1748, 1749, 1757, 1761, 1769
    .long 1773, 1789, 1791, 1792, 1808, 1856, 1869, 1970
    .long 1984, 2027, 2036, 2038, 2042, 2043, 2048, 2072
    .long 2074, 2093, 2112, 2137, 2144, 2155, 2160, 2184
    .long 2185, 2191, 2208, 2250, 2260, 2272, 2275, 2282
    .long 2288, 2364, 2365, 2381, 2382, 2385, 2389, 2404
    .long 2406, 2416, 2417, 2436, 2437, 2445, 2447, 2449
    .long 2451, 2473, 2474, 2481, 2482, 2483, 2486, 2490
    .long 2493, 2501, 2503, 2505, 2507, 2509, 2510, 2511
    .long 2519, 2520, 2524, 2526, 2527, 2532, 2534, 2546
    .long 2556, 2557, 2561, 2564, 2565, 2571, 2575, 2577
    .long 2579, 2601, 2602, 2609, 2610, 2612, 2613, 2615
    .long 2616, 2618, 2622, 2627, 2631, 2633, 2635, 2637
    .long 2641, 2642, 2649, 2653, 2654, 2655, 2662, 2678
    .long 2689, 2692, 2693, 2702, 2703, 2706, 2707, 2729
    .long 2730, 2737, 2738, 2740, 2741, 2746, 2749, 2758
    .long 2759, 2762, 2763, 2765, 2768, 2769, 2784, 2788
    .long 2790, 2800, 2809, 2813, 2817, 2820, 2821, 2829
    .long 2831, 2833, 2835, 2857, 2858, 2865, 2866, 2868
    .long 2869, 2874, 2877, 2885, 2887, 2889, 2891, 2893
    .long 2902, 2904, 2908, 2910, 2911, 2916, 2918, 2928
    .long 2929, 2930, 2946, 2948, 2949, 2955, 2958, 2961
    .long 2962, 2966, 2969, 2971, 2972, 2973, 2974, 2976
    .long 2979, 2981, 2984, 2987, 2990, 3002, 3006, 3011
    .long 3014, 3017, 3018, 3021, 3024, 3025, 3031, 3032
    .long 3046, 3056, 3072, 3085, 3086, 3089, 3090, 3113
    .long 3114, 3130, 3133, 3141, 3142, 3145, 3146, 3149
    .long 3157, 3159, 3160, 3163, 3165, 3166, 3168, 3172
    .long 3174, 3184, 3200, 3204, 3205, 3213, 3214, 3217
    .long 3218, 3241, 3242, 3252, 3253, 3258, 3261, 3269
    .long 3270, 3273, 3274, 3277, 3285, 3287, 3293, 3295
    .long 3296, 3300, 3302, 3312, 3313, 3316, 3328, 3341
    .long 3342, 3345, 3346, 3387, 3389, 3397, 3398, 3401
    .long 3402, 3405, 3406, 3407, 3412, 3416, 3423, 3428
    .long 3430, 3440, 3450, 3456, 3457, 3460, 3461, 3479
    .long 3482, 3506, 3507, 3516, 3517, 3518, 3520, 3527
    .long 3535, 3541, 3542, 3543, 3544, 3552, 3558, 3568
    .long 3570, 3572, 3585, 3643, 3648, 3655, 3661, 3662
    .long 3664, 3674, 3713, 3715, 3716, 3717, 3718, 3723
    .long 3724, 3748, 3749, 3750, 3751, 3770, 3771, 3774
    .long 3776, 3781, 3782, 3783, 3789, 3790, 3792, 3802
    .long 3804, 3808, 3840, 3841, 3872, 3882, 3904, 3912
    .long 3913, 3949, 3953, 3972, 3976, 3992, 3993, 4029
    .long 4096, 4151, 4152, 4153, 4155, 4170, 4176, 4254
    .long 4256, 4294, 4295, 4296, 4301, 4302, 4304, 4347
    .long 4348, 4681, 4682, 4686, 4688, 4695, 4696, 4697
    .long 4698, 4702, 4704, 4745, 4746, 4750, 4752, 4785
    .long 4786, 4790, 4792, 4799, 4800, 4801, 4802, 4806
    .long 4808, 4823, 4824, 4881, 4882, 4886, 4888, 4955
    .long 4992, 5008, 5024, 5110, 5112, 5118, 5121, 5741
    .long 5743, 5760, 5761, 5787, 5792, 5867, 5870, 5881
    .long 5888, 5908, 5919, 5940, 5952, 5972, 5984, 5997
    .long 5998, 6001, 6002, 6004, 6016, 6068, 6070, 6089
    .long 6103, 6104, 6108, 6109, 6112, 6122, 6160, 6170
    .long 6176, 6265, 6272, 6315, 6320, 6390, 6400, 6431
    .long 6432, 6444, 6448, 6457, 6470, 6510, 6512, 6517
    .long 6528, 6572, 6576, 6602, 6608, 6618, 6656, 6684
    .long 6688, 6751, 6753, 6773, 6784, 6794, 6800, 6810
    .long 6823, 6824, 6847, 6849, 6860, 6863, 6912, 6964
    .long 6965, 6980, 6981, 6989, 6992, 7002, 7040, 7082
    .long 7084, 7142, 7143, 7154, 7168, 7223, 7232, 7242
    .long 7245, 7294, 7296, 7305, 7312, 7355, 7357, 7360
    .long 7401, 7405, 7406, 7412, 7413, 7415, 7418, 7419
    .long 7424, 7616, 7655, 7669, 7680, 7958, 7960, 7966
    .long 7968, 8006, 8008, 8014, 8016, 8024, 8025, 8026
    .long 8027, 8028, 8029, 8030, 8031, 8062, 8064, 8117
    .long 8118, 8125, 8126, 8127, 8130, 8133, 8134, 8141
    .long 8144, 8148, 8150, 8156, 8160, 8173, 8178, 8181
    .long 8182, 8189, 8305, 8306, 8319, 8320, 8336, 8349
    .long 8450, 8451, 8455, 8456, 8458, 8468, 8469, 8470
    .long 8473, 8478, 8484, 8485, 8486, 8487, 8488, 8489
    .long 8490, 8494, 8495, 8506, 8508, 8512, 8517, 8522
    .long 8526, 8527, 8544, 8585, 9398, 9450, 11264, 11493
    .long 11499, 11503, 11506, 11508, 11520, 11558, 11559, 11560
    .long 11565, 11566, 11568, 11624, 11631, 11632, 11648, 11671
    .long 11680, 11687, 11688, 11695, 11696, 11703, 11704, 11711
    .long 11712, 11719, 11720, 11727, 11728, 11735, 11736, 11743
    .long 11744, 11776, 11823, 11824, 12293, 12296, 12321, 12330
    .long 12337, 12342, 12344, 12349, 12353, 12439, 12445, 12448
    .long 12449, 12539, 12540, 12544, 12549, 12592, 12593, 12687
    .long 12704, 12736, 12784, 12800, 13312, 19904, 19968, 42125
    .long 42192, 42238, 42240, 42509, 42512, 42540, 42560, 42607
    .long 42612, 42620, 42623, 42736, 42775, 42784, 42786, 42889
    .long 42891, 42955, 42960, 42962, 42963, 42964, 42965, 42970
    .long 42994, 43014, 43015, 43048, 43072, 43124, 43136, 43204
    .long 43205, 43206, 43216, 43226, 43250, 43256, 43259, 43260
    .long 43261, 43307, 43312, 43347, 43360, 43389, 43392, 43443
    .long 43444, 43456, 43471, 43482, 43488, 43519, 43520, 43575
    .long 43584, 43598, 43600, 43610, 43616, 43639, 43642, 43711
    .long 43712, 43713, 43714, 43715, 43739, 43742, 43744, 43760
    .long 43762, 43766, 43777, 43783, 43785, 43791, 43793, 43799
    .long 43808, 43815, 43816, 43823, 43824, 43867, 43868, 43882
    .long 43888, 44011, 44016, 44026, 44032, 55204, 55216, 55239
    .long 55243, 55292, 63744, 64110, 64112, 64218, 64256, 64263
    .long 64275, 64280, 64285, 64297, 64298, 64311, 64312, 64317
    .long 64318, 64319, 64320, 64322, 64323, 64325, 64326, 64434
    .long 64467, 64830, 64848, 64912, 64914, 64968, 65008, 65020
    .long 65136, 65141, 65142, 65277, 65296, 65306, 65313, 65339
    .long 65345, 65371, 65382, 65471, 65474, 65480, 65482, 65488
    .long 65490, 65496, 65498, 65501, 65536, 65548, 65549, 65575
    .long 65576, 65595, 65596, 65598, 65599, 65614, 65616, 65630
    .long 65664, 65787, 65856, 65909, 66176, 66205, 66208, 66257
    .long 66304, 66336, 66349, 66379, 66384, 66427, 66432, 66462
    .long 66464, 66500, 66504, 66512, 66513, 66518, 66560, 66718
    .long 66720, 66730, 66736, 66772, 66776, 66812, 66816, 66856
    .long 66864, 66916, 66928, 66939, 66940, 66955, 66956, 66963
    .long 66964, 66966, 66967, 66978, 66979, 66994, 66995, 67002
    .long 67003, 67005, 67072, 67383, 67392, 67414, 67424, 67432
    .long 67456, 67462, 67463, 67505, 67506, 67515, 67584, 67590
    .long 67592, 67593, 67594, 67638, 67639, 67641, 67644, 67645
    .long 67647, 67670, 67680, 67703, 67712, 67743, 67808, 67827
    .long 67828, 67830, 67840, 67862, 67872, 67898, 67968, 68024
    .long 68030, 68032, 68096, 68100, 68101, 68103, 68108, 68116
    .long 68117, 68120, 68121, 68150, 68192, 68221, 68224, 68253
    .long 68288, 68296, 68297, 68325, 68352, 68406, 68416, 68438
    .long 68448, 68467, 68480, 68498, 68608, 68681, 68736, 68787
    .long 68800, 68851, 68864, 68904, 68912, 68922, 69248, 69290
    .long 69291, 69293, 69296, 69298, 69376, 69405, 69415, 69416
    .long 69424, 69446, 69488, 69506, 69552, 69573, 69600, 69623
    .long 69632, 69702, 69734, 69744, 69745, 69750, 69760, 69817
    .long 69826, 69827, 69840, 69865, 69872, 69882, 69888, 69939
    .long 69942, 69952, 69956, 69960, 69968, 70003, 70006, 70007
    .long 70016, 70080, 70081, 70085, 70094, 70107, 70108, 70109
    .long 70144, 70162, 70163, 70197, 70199, 70200, 70206, 70210
    .long 70272, 70279, 70280, 70281, 70282, 70286, 70287, 70302
    .long 70303, 70313, 70320, 70377, 70384, 70394, 70400, 70404
    .long 70405, 70413, 70415, 70417, 70419, 70441, 70442, 70449
    .long 70450, 70452, 70453, 70458, 70461, 70469, 70471, 70473
    .long 70475, 70477, 70480, 70481, 70487, 70488, 70493, 70500
    .long 70656, 70722, 70723, 70726, 70727, 70731, 70736, 70746
    .long 70751, 70754, 70784, 70850, 70852, 70854, 70855, 70856
    .long 70864, 70874, 71040, 71094, 71096, 71103, 71128, 71134
    .long 71168, 71231, 71232, 71233, 71236, 71237, 71248, 71258
    .long 71296, 71350, 71352, 71353, 71360, 71370, 71424, 71451
    .long 71453, 71467, 71472, 71482, 71488, 71495, 71680, 71737
    .long 71840, 71914, 71935, 71943, 71945, 71946, 71948, 71956
    .long 71957, 71959, 71960, 71990, 71991, 71993, 71995, 71997
    .long 71999, 72003, 72016, 72026, 72096, 72104, 72106, 72152
    .long 72154, 72160, 72161, 72162, 72163, 72165, 72192, 72243
    .long 72245, 72255, 72272, 72344, 72349, 72350, 72368, 72441
    .long 72704, 72713, 72714, 72759, 72760, 72767, 72768, 72769
    .long 72784, 72794, 72818, 72848, 72850, 72872, 72873, 72887
    .long 72960, 72967, 72968, 72970, 72971, 73015, 73018, 73019
    .long 73020, 73022, 73023, 73026, 73027, 73028, 73030, 73032
    .long 73040, 73050, 73056, 73062, 73063, 73065, 73066, 73103
    .long 73104, 73106, 73107, 73111, 73112, 73113, 73120, 73130
    .long 73440, 73463, 73472, 73489, 73490, 73531, 73534, 73537
    .long 73552, 73562, 73648, 73649, 73728, 74650, 74752, 74863
    .long 74880, 75076, 77712, 77809, 77824, 78896, 78913, 78919
    .long 82944, 83527, 92160, 92729, 92736, 92767, 92768, 92778
    .long 92784, 92863, 92864, 92874, 92880, 92910, 92928, 92976
    .long 92992, 92996, 93008, 93018, 93027, 93048, 93053, 93072
    .long 93760, 93824, 93952, 94027, 94031, 94088, 94095, 94112
    .long 94176, 94178, 94179, 94180, 94192, 94194, 94208, 100344
    .long 100352, 101590, 101632, 101641, 110576, 110580, 110581, 110588
    .long 110589, 110591, 110592, 110883, 110898, 110899, 110928, 110931
    .long 110933, 110934, 110948, 110952, 110960, 111356, 113664, 113771
    .long 113776, 113789, 113792, 113801, 113808, 113818, 113822, 113823
    .long 119808, 119893, 119894, 119965, 119966, 119968, 119970, 119971
    .long 119973, 119975, 119977, 119981, 119982, 119994, 119995, 119996
    .long 119997, 120004, 120005, 120070, 120071, 120075, 120077, 120085
    .long 120086, 120093, 120094, 120122, 120123, 120127, 120128, 120133
    .long 120134, 120135, 120138, 120145, 120146, 120486, 120488, 120513
    .long 120514, 120539, 120540, 120571, 120572, 120597, 120598, 120629
    .long 120630, 120655, 120656, 120687, 120688, 120713, 120714, 120745
    .long 120746, 120771, 120772, 120780, 120782, 120832, 122624, 122655
    .long 122661, 122667, 122880, 122887, 122888, 122905, 122907, 122914
    .long 122915, 122917, 122918, 122923, 122928, 122990, 123023, 123024
    .long 123136, 123181, 123191, 123198, 123200, 123210, 123214, 123215
    .long 123536, 123566, 123584, 123628, 123632, 123642, 124112, 124140
    .long 124144, 124154, 124896, 124903, 124904, 124908, 124909, 124911
    .long 124912, 124927, 124928, 125125, 125184, 125252, 125255, 125256
    .long 125259, 125260, 125264, 125274, 126464, 126468, 126469, 126496
    .long 126497, 126499, 126500, 126501, 126503, 126504, 126505, 126515
    .long 126516, 126520, 126521, 126522, 126523, 126524, 126530, 126531
    .long 126535, 126536, 126537, 126538, 126539, 126540, 126541, 126544
    .long 126545, 126547, 126548, 126549, 126551, 126552, 126553, 126554
    .long 126555, 126556, 126557, 126558, 126559, 126560, 126561, 126563
    .long 126564, 126565, 126567, 126571, 126572, 126579, 126580, 126584
    .long 126585, 126589, 126590, 126591, 126592, 126602, 126603, 126620
    .long 126625, 126628, 126629, 126634, 126635, 126652, 127280, 127306
    .long 127312, 127338, 127344, 127370, 130032, 130042, 131072, 173792
    .long 173824, 177978, 177984, 178206, 178208, 183970, 183984, 191457
    .long 191472, 192094, 194560, 195102, 196608, 201547, 201552, 205744
    .balign 4

__lasm_wide_upper:
    .long 65, 91, 192, 215, 216, 223, 256, 257
    .long 258, 259, 260, 261, 262, 263, 264, 265
    .long 266, 267, 268, 269, 270, 271, 272, 273
    .long 274, 275, 276, 277, 278, 279, 280, 281
    .long 282, 283, 284, 285, 286, 287, 288, 289
    .long 290, 291, 292, 293, 294, 295, 296, 297
    .long 298, 299, 300, 301, 302, 303, 304, 305
    .long 306, 307, 308, 309, 310, 311, 313, 314
    .long 315, 316, 317, 318, 319, 320, 321, 322
    .long 323, 324, 325, 326, 327, 328, 330, 331
    .long 332, 333, 334, 335, 336, 337, 338, 339
    .long 340, 341, 342, 343, 344, 345, 346, 347
    .long 348, 349, 350, 351, 352, 353, 354, 355
    .long 356, 357, 358, 359, 360, 361, 362, 363
    .long 364, 365, 366, 367, 368, 369, 370, 371
    .long 372, 373, 374, 375, 376, 378, 379, 380
    .long 381, 382, 385, 387, 388, 389, 390, 392
    .long 393, 396, 398, 402, 403, 405, 406, 409
    .long 412, 414, 415, 417, 418, 419, 420, 421
    .long 422, 424, 425, 426, 428, 429, 430, 432
    .long 433, 436, 437, 438, 439, 441, 444, 445
    .long 452, 454, 455, 457, 458, 460, 461, 462
    .long 463, 464, 465, 466, 467, 468, 469, 470
    .long 471, 472, 473, 474, 475, 476, 478, 479
    .long 480, 481, 482, 483, 484, 485, 486, 487
    .long 488, 489, 490, 491, 492, 493, 494, 495
    .long 497, 499, 500, 501, 502, 505, 506, 507
    .long 508, 509, 510, 511, 512, 513, 514, 515
    .long 516, 517, 518, 519, 520, 521, 522, 523
    .long 524, 525, 526, 527, 528, 529, 530, 531
    .long 532, 533, 534, 535, 536, 537, 538, 539
    .long 540, 541, 542, 543, 544, 545, 546, 547
    .long 548, 549, 550, 551, 552, 553, 554, 555
    .long 556, 557, 558, 559, 560, 561, 562, 563
    .long 570, 572, 573, 575, 577, 578, 579, 583
    .long 584, 585, 586, 587, 588, 589, 590, 591
    .long 880, 881, 882, 883, 886, 887, 895, 896
    .long 902, 903, 904, 907, 908, 909, 910, 912
    .long 913, 930, 931, 940, 975, 976, 978, 981
    .long 984, 985, 986, 987, 988, 989, 990, 991
    .long 992, 993, 994, 995, 996, 997, 998, 999
    .long 1000, 1001, 1002, 1003, 1004, 1005, 1006, 1007
    .long 1012, 1013, 1015, 1016, 1017, 1019, 1021, 1072
    .long 1120, 1121, 1122, 1123, 1124, 1125, 1126, 1127
    .long 1128, 1129, 1130, 1131, 1132, 1133, 1134, 1135
    .long 1136, 1137, 1138, 1139, 1140, 1141, 1142, 1143
    .long 1144, 1145, 1146, 1147, 1148, 1149, 1150, 1151
    .long 1152, 1153, 1162, 1163, 1164, 1165, 1166, 1167
    .long 1168, 1169, 1170, 1171, 1172, 1173, 1174, 1175
    .long 1176, 1177, 1178, 1179, 1180, 1181, 1182, 1183
    .long 1184, 1185, 1186, 1187, 1188, 1189, 1190, 1191
    .long 1192, 1193, 1194, 1195, 1196, 1197, 1198, 1199
    .long 1200, 1201, 1202, 1203, 1204, 1205, 1206, 1207
    .long 1208, 1209, 1210, 1211, 1212, 1213, 1214, 1215
    .long 1216, 1218, 1219, 1220, 1221, 1222, 1223, 1224
    .long 1225, 1226, 1227, 1228, 1229, 1230, 1232, 1233
    .long 1234, 1235, 1236, 1237, 1238, 1239, 1240, 1241
    .long 1242, 1243, 1244, 1245, 1246, 1247, 1248, 1249
    .long 1250, 1251, 1252, 1253, 1254, 1255, 1256, 1257
    .long 1258, 1259, 1260, 1261, 1262, 1263, 1264, 1265
    .long 1266, 1267, 1268, 1269, 1270, 1271, 1272, 1273
    .long 1274, 1275, 1276, 1277, 1278, 1279, 1280, 1281
    .long 1282, 1283, 1284, 1285, 1286, 1287, 1288, 1289
    .long 1290, 1291, 1292, 1293, 1294, 1295, 1296, 1297
    .long 1298, 1299, 1300, 1301, 1302, 1303, 1304, 1305
    .long 1306, 1307, 1308, 1309, 1310, 1311, 1312, 1313
    .long 1314, 1315, 1316, 1317, 1318, 1319, 1320, 1321
    .long 1322, 1323, 1324, 1325, 1326, 1327, 1329, 1367
    .long 4256, 4294, 4295, 4296, 4301, 4302, 5024, 5110
    .long 7312, 7355, 7357, 7360, 7680, 7681, 7682, 7683
    .long 7684, 7685, 7686, 7687, 7688, 7689, 7690, 7691
    .long 7692, 7693, 7694, 7695, 7696, 7697, 7698, 7699
    .long 7700, 7701, 7702, 7703, 7704, 7705, 7706, 7707
    .long 7708, 7709, 7710, 7711, 7712, 7713, 7714, 7715
    .long 7716, 7717, 7718, 7719, 7720, 7721, 7722, 7723
    .long 7724, 7725, 7726, 7727, 7728, 7729, 7730, 7731
    .long 7732, 7733, 7734, 7735, 7736, 7737, 7738, 7739
    .long 7740, 7741, 7742, 7743, 7744, 7745, 7746, 7747
    .long 7748, 7749, 7750, 7751, 7752, 7753, 7754, 7755
    .long 7756, 7757, 7758, 7759, 7760, 7761, 7762, 7763
    .long 7764, 7765, 7766, 7767, 7768, 7769, 7770, 7771
    .long 7772, 7773, 7774, 7775, 7776, 7777, 7778, 7779
    .long 7780, 7781, 7782, 7783, 7784, 7785, 7786, 7787
    .long 7788, 7789, 7790, 7791, 7792, 7793, 7794, 7795
    .long 7796, 7797, 7798, 7799, 7800, 7801, 7802, 7803
    .long 7804, 7805, 7806, 7807, 7808, 7809, 7810, 7811
    .long 7812, 7813, 7814, 7815, 7816, 7817, 7818, 7819
    .long 7820, 7821, 7822, 7823, 7824, 7825, 7826, 7827
    .long 7828, 7829, 7838, 7839, 7840, 7841, 7842, 7843
    .long 7844, 7845, 7846, 7847, 7848, 7849, 7850, 7851
    .long 7852, 7853, 7854, 7855, 7856, 7857, 7858, 7859
    .long 7860, 7861, 7862, 7863, 7864, 7865, 7866, 7867
    .long 7868, 7869, 7870, 7871, 7872, 7873, 7874, 7875
    .long 7876, 7877, 7878, 7879, 7880, 7881, 7882, 7883
    .long 7884, 7885, 7886, 7887, 7888, 7889, 7890, 7891
    .long 7892, 7893, 7894, 7895, 7896, 7897, 7898, 7899
    .long 7900, 7901, 7902, 7903, 7904, 7905, 7906, 7907
    .long 7908, 7909, 7910, 7911, 7912, 7913, 7914, 7915
    .long 7916, 7917, 7918, 7919, 7920, 7921, 7922, 7923
    .long 7924, 7925, 7926, 7927, 7928, 7929, 7930, 7931
    .long 7932, 7933, 7934, 7935, 7944, 7952, 7960, 7966
    .long 7976, 7984, 7992, 8000, 8008, 8014, 8025, 8026
    .long 8027, 8028, 8029, 8030, 8031, 8032, 8040, 8048
    .long 8072, 8080, 8088, 8096, 8104, 8112, 8120, 8125
    .long 8136, 8141, 8152, 8156, 8168, 8173, 8184, 8189
    .long 8450, 8451, 8455, 8456, 8459, 8462, 8464, 8467
    .long 8469, 8470, 8473, 8478, 8484, 8485, 8486, 8487
    .long 8488, 8489, 8490, 8494, 8496, 8500, 8510, 8512
    .long 8517, 8518, 8544, 8560, 8579, 8580, 9398, 9424
    .long 11264, 11312, 11360, 11361, 11362, 11365, 11367, 11368
    .long 11369, 11370, 11371, 11372, 11373, 11377, 11378, 11379
    .long 11381, 11382, 11390, 11393, 11394, 11395, 11396, 11397
    .long 11398, 11399, 11400, 11401, 11402, 11403, 11404, 11405
    .long 11406, 11407, 11408, 11409, 11410, 11411, 11412, 11413
    .long 11414, 11415, 11416, 11417, 11418, 11419, 11420, 11421
    .long 11422, 11423, 11424, 11425, 11426, 11427, 11428, 11429
    .long 11430, 11431, 11432, 11433, 11434, 11435, 11436, 11437
    .long 11438, 11439, 11440, 11441, 11442, 11443, 11444, 11445
    .long 11446, 11447, 11448, 11449, 11450, 11451, 11452, 11453
    .long 11454, 11455, 11456, 11457, 11458, 11459, 11460, 11461
    .long 11462, 11463, 11464, 11465, 11466, 11467, 11468, 11469
    .long 11470, 11471, 11472, 11473, 11474, 11475, 11476, 11477
    .long 11478, 11479, 11480, 11481, 11482, 11483, 11484, 11485
    .long 11486, 11487, 11488, 11489, 11490, 11491, 11499, 11500
    .long 11501, 11502, 11506, 11507, 42560, 42561, 42562, 42563
    .long 42564, 42565, 42566, 42567, 42568, 42569, 42570, 42571
    .long 42572, 42573, 42574, 42575, 42576, 42577, 42578, 42579
    .long 42580, 42581, 42582, 42583, 42584, 42585, 42586, 42587
    .long 42588, 42589, 42590, 42591, 42592, 42593, 42594, 42595
    .long 42596, 42597, 42598, 42599, 42600, 42601, 42602, 42603
    .long 42604, 42605, 42624, 42625, 42626, 42627, 42628, 42629
    .long 42630, 42631, 42632, 42633, 42634, 42635, 42636, 42637
    .long 42638, 42639, 42640, 42641, 42642, 42643, 42644, 42645
    .long 42646, 42647, 42648, 42649, 42650, 42651, 42786, 42787
    .long 42788, 42789, 42790, 42791, 42792, 42793, 42794, 42795
    .long 42796, 42797, 42798, 42799, 42802, 42803, 42804, 42805
    .long 42806, 42807, 42808, 42809, 42810, 42811, 42812, 42813
    .long 42814, 42815, 42816, 42817, 42818, 42819, 42820, 42821
    .long 42822, 42823, 42824, 42825, 42826, 42827, 42828, 42829
    .long 42830, 42831, 42832, 42833, 42834, 42835, 42836, 42837
    .long 42838, 42839, 42840, 42841, 42842, 42843, 42844, 42845
    .long 42846, 42847, 42848, 42849, 42850, 42851, 42852, 42853
    .long 42854, 42855, 42856, 42857, 42858, 42859, 42860, 42861
    .long 42862, 42863, 42873, 42874, 42875, 42876, 42877, 42879
    .long 42880, 42881, 42882, 42883, 42884, 42885, 42886, 42887
    .long 42891, 42892, 42893, 42894, 42896, 42897, 42898, 42899
    .long 42902, 42903, 42904, 42905, 42906, 42907, 42908, 42909
    .long 42910, 42911, 42912, 42913, 42914, 42915, 42916, 42917
    .long 42918, 42919, 42920, 42921, 42922, 42927, 42928, 42933
    .long 42934, 42935, 42936, 42937, 42938, 42939, 42940, 42941
    .long 42942, 42943, 42944, 42945, 42946, 42947, 42948, 42952
    .long 42953, 42954, 42960, 42961, 42966, 42967, 42968, 42969
    .long 42997, 42998, 65313, 65339, 66560, 66600, 66736, 66772
    .long 66928, 66939, 66940, 66955, 66956, 66963, 66964, 66966
    .long 68736, 68787, 71840, 71872, 93760, 93792, 119808, 119834
    .long 119860, 119886, 119912, 119938, 119964, 119965, 119966, 119968
    .long 119970, 119971, 119973, 119975, 119977, 119981, 119982, 119990
    .long 120016, 120042, 120068, 120070, 120071, 120075, 120077, 120085
    .long 120086, 120093, 120120, 120122, 120123, 120127, 120128, 120133
    .long 120134, 120135, 120138, 120145, 120172, 120198, 120224, 120250
    .long 120276, 120302, 120328, 120354, 120380, 120406, 120432, 120458
    .long 120488, 120513, 120546, 120571, 120604, 120629, 120662, 120687
    .long 120720, 120745, 120778, 120779, 125184, 125218, 127280, 127306
    .long 127312, 127338, 127344, 127370
    .balign 4

__lasm_wide_lower:
    .long 97, 123, 170, 171, 181, 182, 186, 187
    .long 223, 247, 248, 256, 257, 258, 259, 260
    .long 261, 262, 263, 264, 265, 266, 267, 268
    .long 269, 270, 271, 272, 273, 274, 275, 276
    .long 277, 278, 279, 280, 281, 282, 283, 284
    .long 285, 286, 287, 288, 289, 290, 291, 292
    .long 293, 294, 295, 296, 297, 298, 299, 300
    .long 301, 302, 303, 304, 305, 306, 307, 308
    .long 309, 310, 311, 313, 314, 315, 316, 317
    .long 318, 319, 320, 321, 322, 323, 324, 325
    .long 326, 327, 328, 330, 331, 332, 333, 334
    .long 335, 336, 337, 338, 339, 340, 341, 342
    .long 343, 344, 345, 346, 347, 348, 349, 350
    .long 351, 352, 353, 354, 355, 356, 357, 358
    .long 359, 360, 361, 362, 363, 364, 365, 366
    .long 367, 368, 369, 370, 371, 372, 373, 374
    .long 375, 376, 378, 379, 380, 381, 382, 385
    .long 387, 388, 389, 390, 392, 393, 396, 398
    .long 402, 403, 405, 406, 409, 412, 414, 415
    .long 417, 418, 419, 420, 421, 422, 424, 425
    .long 426, 428, 429, 430, 432, 433, 436, 437
    .long 438, 439, 441, 443, 445, 448, 453, 455
    .long 456, 458, 459, 461, 462, 463, 464, 465
    .long 466, 467, 468, 469, 470, 471, 472, 473
    .long 474, 475, 476, 478, 479, 480, 481, 482
    .long 483, 484, 485, 486, 487, 488, 489, 490
    .long 491, 492, 493, 494, 495, 497, 498, 500
    .long 501, 502, 505, 506, 507, 508, 509, 510
    .long 511, 512, 513, 514, 515, 516, 517, 518
    .long 519, 520, 521, 522, 523, 524, 525, 526
    .long 527, 528, 529, 530, 531, 532, 533, 534
    .long 535, 536, 537, 538, 539, 540, 541, 542
    .long 543, 544, 545, 546, 547, 548, 549, 550
    .long 551, 552, 553, 554, 555, 556, 557, 558
    .long 559, 560, 561, 562, 563, 570, 572, 573
    .long 575, 577, 578, 579, 583, 584, 585, 586
    .long 587, 588, 589, 590, 591, 660, 661, 697
    .long 704, 706, 736, 741, 837, 838, 881, 882
    .long 883, 884, 887, 888, 890, 894, 912, 913
    .long 940, 975, 976, 978, 981, 984, 985, 986
    .long 987, 988, 989, 990, 991, 992, 993, 994
    .long 995, 996, 997, 998, 999, 1000, 1001, 1002
    .long 1003, 1004, 1005, 1006, 1007, 1012, 1013, 1014
    .long 1016, 1017, 1019, 1021, 1072, 1120, 1121, 1122
    .long 1123, 1124, 1125, 1126, 1127, 1128, 1129, 1130
    .long 1131, 1132, 1133, 1134, 1135, 1136, 1137, 1138
    .long 1139, 1140, 1141, 1142, 1143, 1144, 1145, 1146
    .long 1147, 1148, 1149, 1150, 1151, 1152, 1153, 1154
    .long 1163, 1164, 1165, 1166, 1167, 1168, 1169, 1170
    .long 1171, 1172, 1173, 1174, 1175, 1176, 1177, 1178
    .long 1179, 1180, 1181, 1182, 1183, 1184, 1185, 1186
    .long 1187, 1188, 1189, 1190, 1191, 1192, 1193, 1194
    .long 1195, 1196, 1197, 1198, 1199, 1200, 1201, 1202
    .long 1203, 1204, 1205, 1206, 1207, 1208, 1209, 1210
    .long 1211, 1212, 1213, 1214, 1215, 1216, 1218, 1219
    .long 1220, 1221, 1222, 1223, 1224, 1225, 1226, 1227
    .long 1228, 1229, 1230, 1232, 1233, 1234, 1235, 1236
    .long 1237, 1238, 1239, 1240, 1241, 1242, 1243, 1244
    .long 1245, 1246, 1247, 1248, 1249, 1250, 1251, 1252
    .long 1253, 1254, 1255, 1256, 1257, 1258, 1259, 1260
    .long 1261, 1262, 1263, 1264, 1265, 1266, 1267, 1268
    .long 1269, 1270, 1271, 1272, 1273, 1274, 1275, 1276
    .long 1277, 1278, 1279, 1280, 1281, 1282, 1283, 1284
    .long 1285, 1286, 1287, 1288, 1289, 1290, 1291, 1292
    .long 1293, 1294, 1295, 1296, 1297, 1298, 1299, 1300
    .long 1301, 1302, 1303, 1304, 1305, 1306, 1307, 1308
    .long 1309, 1310, 1311, 1312, 1313, 1314, 1315, 1316
    .long 1317, 1318, 1319, 1320, 1321, 1322, 1323, 1324
    .long 1325, 1326, 1327, 1328, 1376, 1417, 4304, 4347
    .long 4348, 4352, 5112, 5118, 7296, 7305, 7424, 7616
    .long 7681, 7682, 7683, 7684, 7685, 7686, 7687, 7688
    .long 7689, 7690, 7691, 7692, 7693, 7694, 7695, 7696
    .long 7697, 7698, 7699, 7700, 7701, 7702, 7703, 7704
    .long 7705, 7706, 7707, 7708, 7709, 7710, 7711, 7712
    .long 7713, 7714, 7715, 7716, 7717, 7718, 7719, 7720
    .long 7721, 7722, 7723, 7724, 7725, 7726, 7727, 7728
    .long 7729, 7730, 7731, 7732, 7733, 7734, 7735, 7736
    .long 7737, 7738, 7739, 7740, 7741, 7742, 7743, 7744
    .long 7745, 7746, 7747, 7748, 7749, 7750, 7751, 7752
    .long 7753, 7754, 7755, 7756, 7757, 7758, 7759, 7760
    .long 7761, 7762, 7763, 7764, 7765, 7766, 7767, 7768
    .long 7769, 7770, 7771, 7772, 7773, 7774, 7775, 7776
    .long 7777, 7778, 7779, 7780, 7781, 7782, 7783, 7784
    .long 7785, 7786, 7787, 7788, 7789, 7790, 7791, 7792
    .long 7793, 7794, 7795, 7796, 7797, 7798, 7799, 7800
    .long 7801, 7802, 7803, 7804, 7805, 7806, 7807, 7808
    .long 7809, 7810, 7811, 7812, 7813, 7814, 7815, 7816
    .long 7817, 7818, 7819, 7820, 7821, 7822, 7823, 7824
    .long 7825, 7826, 7827, 7828, 7829, 7838, 7839, 7840
    .long 7841, 7842, 7843, 7844, 7845, 7846, 7847, 7848
    .long 7849, 7850, 7851, 7852, 7853, 7854, 7855, 7856
    .long 7857, 7858, 7859, 7860, 7861, 7862, 7863, 7864
    .long 7865, 7866, 7867, 7868, 7869, 7870, 7871, 7872
    .long 7873, 7874, 7875, 7876, 7877, 7878, 7879, 7880
    .long 7881, 7882, 7883, 7884, 7885, 7886, 7887, 7888
    .long 7889, 7890, 7891, 7892, 7893, 7894, 7895, 7896
    .long 7897, 7898, 7899, 7900, 7901, 7902, 7903, 7904
    .long 7905, 7906, 7907, 7908, 7909, 7910, 7911, 7912
    .long 7913, 7914, 7915, 7916, 7917, 7918, 7919, 7920
    .long 7921, 7922, 7923, 7924, 7925, 7926, 7927, 7928
    .long 7929, 7930, 7931, 7932, 7933, 7934, 7935, 7944
    .long 7952, 7958, 7968, 7976, 7984, 7992, 8000, 8006
    .long 8016, 8024, 8032, 8040, 8048, 8062, 8064, 8072
    .long 8080, 8088, 8096, 8104, 8112, 8117, 8118, 8120
    .long 8126, 8127, 8130, 8133, 8134, 8136, 8144, 8148
    .long 8150, 8152, 8160, 8168, 8178, 8181, 8182, 8184
    .long 8305, 8306, 8319, 8320, 8336, 8349, 8458, 8459
    .long 8462, 8464, 8467, 8468, 8495, 8496, 8500, 8501
    .long 8505, 8506, 8508, 8510, 8518, 8522, 8526, 8527
    .long 8560, 8576, 8580, 8581, 9424, 9450, 11312, 11360
    .long 11361, 11362, 11365, 11367, 11368, 11369, 11370, 11371
    .long 11372, 11373, 11377, 11378, 11379, 11381, 11382, 11390
    .long 11393, 11394, 11395, 11396, 11397, 11398, 11399, 11400
    .long 11401, 11402, 11403, 11404, 11405, 11406, 11407, 11408
    .long 11409, 11410, 11411, 11412, 11413, 11414, 11415, 11416
    .long 11417, 11418, 11419, 11420, 11421, 11422, 11423, 11424
    .long 11425, 11426, 11427, 11428, 11429, 11430, 11431, 11432
    .long 11433, 11434, 11435, 11436, 11437, 11438, 11439, 11440
    .long 11441, 11442, 11443, 11444, 11445, 11446, 11447, 11448
    .long 11449, 11450, 11451, 11452, 11453, 11454, 11455, 11456
    .long 11457, 11458, 11459, 11460, 11461, 11462, 11463, 11464
    .long 11465, 11466, 11467, 11468, 11469, 11470, 11471, 11472
    .long 11473, 11474, 11475, 11476, 11477, 11478, 11479, 11480
    .long 11481, 11482, 11483, 11484, 11485, 11486, 11487, 11488
    .long 11489, 11490, 11491, 11493, 11500, 11501, 11502, 11503
    .long 11507, 11508, 11520, 11558, 11559, 11560, 11565, 11566
    .long 42561, 42562, 42563, 42564, 42565, 42566, 42567, 42568
    .long 42569, 42570, 42571, 42572, 42573, 42574, 42575, 42576
    .long 42577, 42578, 42579, 42580, 42581, 42582, 42583, 42584
    .long 42585, 42586, 42587, 42588, 42589, 42590, 42591, 42592
    .long 42593, 42594, 42595, 42596, 42597, 42598, 42599, 42600
    .long 42601, 42602, 42603, 42604, 42605, 42606, 42625, 42626
    .long 42627, 42628, 42629, 42630, 42631, 42632, 42633, 42634
    .long 42635, 42636, 42637, 42638, 42639, 42640, 42641, 42642
    .long 42643, 42644, 42645, 42646, 42647, 42648, 42649, 42650
    .long 42651, 42654, 42787, 42788, 42789, 42790, 42791, 42792
    .long 42793, 42794, 42795, 42796, 42797, 42798, 42799, 42802
    .long 42803, 42804, 42805, 42806, 42807, 42808, 42809, 42810
    .long 42811, 42812, 42813, 42814, 42815, 42816, 42817, 42818
    .long 42819, 42820, 42821, 42822, 42823, 42824, 42825, 42826
    .long 42827, 42828, 42829, 42830, 42831, 42832, 42833, 42834
    .long 42835, 42836, 42837, 42838, 42839, 42840, 42841, 42842
    .long 42843, 42844, 42845, 42846, 42847, 42848, 42849, 42850
    .long 42851, 42852, 42853, 42854, 42855, 42856, 42857, 42858
    .long 42859, 42860, 42861, 42862, 42863, 42873, 42874, 42875
    .long 42876, 42877, 42879, 42880, 42881, 42882, 42883, 42884
    .long 42885, 42886, 42887, 42888, 42892, 42893, 42894, 42895
    .long 42897, 42898, 42899, 42902, 42903, 42904, 42905, 42906
    .long 42907, 42908, 42909, 42910, 42911, 42912, 42913, 42914
    .long 42915, 42916, 42917, 42918, 42919, 42920, 42921, 42922
    .long 42927, 42928, 42933, 42934, 42935, 42936, 42937, 42938
    .long 42939, 42940, 42941, 42942, 42943, 42944, 42945, 42946
    .long 42947, 42948, 42952, 42953, 42954, 42955, 42961, 42962
    .long 42963, 42964, 42965, 42966, 42967, 42968, 42969, 42970
    .long 42994, 42997, 42998, 42999, 43000, 43003, 43824, 43867
    .long 43868, 43882, 43888, 43968, 64256, 64263, 64275, 64280
    .long 65345, 65371, 66600, 66640, 66776, 66812, 66967, 66978
    .long 66979, 66994, 66995, 67002, 67003, 67005, 67456, 67457
    .long 67459, 67462, 67463, 67505, 67506, 67515, 68800, 68851
    .long 71872, 71904, 93792, 93824, 119834, 119860, 119886, 119893
    .long 119894, 119912, 119938, 119964, 119990, 119994, 119995, 119996
    .long 119997, 120004, 120005, 120016, 120042, 120068, 120094, 120120
    .long 120146, 120172, 120198, 120224, 120250, 120276, 120302, 120328
    .long 120354, 120380, 120406, 120432, 120458, 120486, 120514, 120539
    .long 120540, 120546, 120572, 120597, 120598, 120604, 120630, 120655
    .long 120656, 120662, 120688, 120713, 120714, 120720, 120746, 120771
    .long 120772, 120778, 120779, 120780, 122624, 122634, 122635, 122655
    .long 122661, 122667, 122928, 122990, 125218, 125252
    .balign 4

__lasm_wide_graph:
    .long 33, 127, 160, 888, 890, 896, 900, 907
    .long 908, 909, 910, 930, 931, 1328, 1329, 1367
    .long 1369, 1419, 1421, 1424, 1425, 1480, 1488, 1515
    .long 1519, 1525, 1536, 1806, 1807, 1867, 1869, 1970
    .long 1984, 2043, 2045, 2094, 2096, 2111, 2112, 2140
    .long 2142, 2143, 2144, 2155, 2160, 2191, 2192, 2194
    .long 2200, 2436, 2437, 2445, 2447, 2449, 2451, 2473
    .long 2474, 2481, 2482, 2483, 2486, 2490, 2492, 2501
    .long 2503, 2505, 2507, 2511, 2519, 2520, 2524, 2526
    .long 2527, 2532, 2534, 2559, 2561, 2564, 2565, 2571
    .long 2575, 2577, 2579, 2601, 2602, 2609, 2610, 2612
    .long 2613, 2615, 2616, 2618, 2620, 2621, 2622, 2627
    .long 2631, 2633, 2635, 2638, 2641, 2642, 2649, 2653
    .long 2654, 2655, 2662, 2679, 2689, 2692, 2693, 2702
    .long 2703, 2706, 2707, 2729, 2730, 2737, 2738, 2740
    .long 2741, 2746, 2748, 2758, 2759, 2762, 2763, 2766
    .long 2768, 2769, 2784, 2788, 2790, 2802, 2809, 2816
    .long 2817, 2820, 2821, 2829, 2831, 2833, 2835, 2857
    .long 2858, 2865, 2866, 2868, 2869, 2874, 2876, 2885
    .long 2887, 2889, 2891, 2894, 2901, 2904, 2908, 2910
    .long 2911, 2916, 2918, 2936, 2946, 2948, 2949, 2955
    .long 2958, 2961, 2962, 2966, 2969, 2971, 2972, 2973
    .long 2974, 2976, 2979, 2981, 2984, 2987, 2990, 3002
    .long 3006, 3011, 3014, 3017, 3018, 3022, 3024, 3025
    .long 3031, 3032, 3046, 3067, 3072, 3085, 3086, 3089
    .long 3090, 3113, 3114, 3130, 3132, 3141, 3142, 3145
    .long 3146, 3150, 3157, 3159, 3160, 3163, 3165, 3166
    .long 3168, 3172, 3174, 3184, 3191, 3213, 3214, 3217
    .long 3218, 3241, 3242, 3252, 3253, 3258, 3260, 3269
    .long 3270, 3273, 3274, 3278, 3285, 3287, 3293, 3295
    .long 3296, 3300, 3302, 3312, 3313, 3316, 3328, 3341
    .long 3342, 3345, 3346, 3397, 3398, 3401, 3402, 3408
    .long 3412, 3428, 3430, 3456, 3457, 3460, 3461, 3479
    .long 3482, 3506, 3507, 3516, 3517, 3518, 3520, 3527
    .long 3530, 3531, 3535, 3541, 3542, 3543, 3544, 3552
    .long 3558, 3568, 3570, 3573, 3585, 3643, 3647, 3676
    .long 3713, 3715, 3716, 3717, 3718, 3723, 3724, 3748
    .long 3749, 3750, 3751, 3774, 3776, 3781, 3782, 3783
    .long 3784, 3791, 3792, 3802, 3804, 3808, 3840, 3912
    .long 3913, 3949, 3953, 3992, 3993, 4029, 4030, 4045
    .long 4046, 4059, 4096, 4294, 4295, 4296, 4301, 4302
    .long 4304, 4681, 4682, 4686, 4688, 4695, 4696, 4697
    .long 4698, 4702, 4704, 4745, 4746, 4750, 4752, 4785
    .long 4786, 4790, 4792, 4799, 4800, 4801, 4802, 4806
    .long 4808, 4823, 4824, 4881, 4882, 4886, 4888, 4955
    .long 4957, 4989, 4992, 5018, 5024, 5110, 5112, 5118
    .long 5120, 5760, 5761, 5789, 5792, 5881, 5888, 5910
    .long 5919, 5943, 5952, 5972, 5984, 5997, 5998, 6001
    .long 6002, 6004, 6016, 6110, 6112, 6122, 6128, 6138
    .long 6144, 6170, 6176, 6265, 6272, 6315, 6320, 6390
    .long 6400, 6431, 6432, 6444, 6448, 6460, 6464, 6465
    .long 6468, 6510, 6512, 6517, 6528, 6572, 6576, 6602
    .long 6608, 6619, 6622, 6684, 6686, 6751, 6752, 6781
    .long 6783, 6794, 6800, 6810, 6816, 6830, 6832, 6863
    .long 6912, 6989, 6992, 7039, 7040, 7156, 7164, 7224
    .long 7227, 7242, 7245, 7305, 7312, 7355, 7357, 7368
    .long 7376, 7419, 7424, 7958, 7960, 7966, 7968, 8006
    .long 8008, 8014, 8016, 8024, 8025, 8026, 8027, 8028
    .long 8029, 8030, 8031, 8062, 8064, 8117, 8118, 8133
    .long 8134, 8148, 8150, 8156, 8157, 8176, 8178, 8181
    .long 8182, 8191, 8199, 8200, 8203, 8232, 8234, 8287
    .long 8288, 8293, 8294, 8306, 8308, 8335, 8336, 8349
    .long 8352, 8385, 8400, 8433, 8448, 8588, 8592, 9255
    .long 9280, 9291, 9312, 11124, 11126, 11158, 11159, 11508
    .long 11513, 11558, 11559, 11560, 11565, 11566, 11568, 11624
    .long 11631, 11633, 11647, 11671, 11680, 11687, 11688, 11695
    .long 11696, 11703, 11704, 11711, 11712, 11719, 11720, 11727
    .long 11728, 11735, 11736, 11743, 11744, 11870, 11904, 11930
    .long 11931, 12020, 12032, 12246, 12272, 12288, 12289, 12352
    .long 12353, 12439, 12441, 12544, 12549, 12592, 12593, 12687
    .long 12688, 12772, 12783, 12831, 12832, 42125, 42128, 42183
    .long 42192, 42540, 42560, 42744, 42752, 42955, 42960, 42962
    .long 42963, 42964, 42965, 42970, 42994, 43053, 43056, 43066
    .long 43072, 43128, 43136, 43206, 43214, 43226, 43232, 43348
    .long 43359, 43389, 43392, 43470, 43471, 43482, 43486, 43519
    .long 43520, 43575, 43584, 43598, 43600, 43610, 43612, 43715
    .long 43739, 43767, 43777, 43783, 43785, 43791, 43793, 43799
    .long 43808, 43815, 43816, 43823, 43824, 43884, 43888, 44014
    .long 44016, 44026, 44032, 55204, 55216, 55239, 55243, 55292
    .long 57344, 64110, 64112, 64218, 64256, 64263, 64275, 64280
    .long 64285, 64311, 64312, 64317, 64318, 64319, 64320, 64322
    .long 64323, 64325, 64326, 64451, 64467, 64912, 64914, 64968
    .long 64975, 64976, 65008, 65050, 65056, 65107, 65108, 65127
    .long 65128, 65132, 65136, 65141, 65142, 65277, 65279, 65280
    .long 65281, 65471, 65474, 65480, 65482, 65488, 65490, 65496
    .long 65498, 65501, 65504, 65511, 65512, 65519, 65529, 65534
    .long 65536, 65548, 65549, 65575, 65576, 65595, 65596, 65598
    .long 65599, 65614, 65616, 65630, 65664, 65787, 65792, 65795
    .long 65799, 65844, 65847, 65935, 65936, 65949, 65952, 65953
    .long 66000, 66046, 66176, 66205, 66208, 66257, 66272, 66300
    .long 66304, 66340, 66349, 66379, 66384, 66427, 66432, 66462
    .long 66463, 66500, 66504, 66518, 66560, 66718, 66720, 66730
    .long 66736, 66772, 66776, 66812, 66816, 66856, 66864, 66916
    .long 66927, 66939, 66940, 66955, 66956, 66963, 66964, 66966
    .long 66967, 66978, 66979, 66994, 66995, 67002, 67003, 67005
    .long 67072, 67383, 67392, 67414, 67424, 67432, 67456, 67462
    .long 67463, 67505, 67506, 67515, 67584, 67590, 67592, 67593
    .long 67594, 67638, 67639, 67641, 67644, 67645, 67647, 67670
    .long 67671, 67743, 67751, 67760, 67808, 67827, 67828, 67830
    .long 67835, 67868, 67871, 67898, 67903, 67904, 67968, 68024
    .long 68028, 68048, 68050, 68100, 68101, 68103, 68108, 68116
    .long 68117, 68120, 68121, 68150, 68152, 68155, 68159, 68169
    .long 68176, 68185, 68192, 68256, 68288, 68327, 68331, 68343
    .long 68352, 68406, 68409, 68438, 68440, 68467, 68472, 68498
    .long 68505, 68509, 68521, 68528, 68608, 68681, 68736, 68787
    .long 68800, 68851, 68858, 68904, 68912, 68922, 69216, 69247
    .long 69248, 69290, 69291, 69294, 69296, 69298, 69373, 69416
    .long 69424, 69466, 69488, 69514, 69552, 69580, 69600, 69623
    .long 69632, 69710, 69714, 69750, 69759, 69827, 69837, 69838
    .long 69840, 69865, 69872, 69882, 69888, 69941, 69942, 69960
    .long 69968, 70007, 70016, 70112, 70113, 70133, 70144, 70162
    .long 70163, 70210, 70272, 70279, 70280, 70281, 70282, 70286
    .long 70287, 70302, 70303, 70314, 70320, 70379, 70384, 70394
    .long 70400, 70404, 70405, 70413, 70415, 70417, 70419, 70441
    .long 70442, 70449, 70450, 70452, 70453, 70458, 70459, 70469
    .long 70471, 70473, 70475, 70478, 70480, 70481, 70487, 70488
    .long 70493, 70500, 70502, 70509, 70512, 70517, 70656, 70748
    .long 70749, 70754, 70784, 70856, 70864, 70874, 71040, 71094
    .long 71096, 71134, 71168, 71237, 71248, 71258, 71264, 71277
    .long 71296, 71354, 71360, 71370, 71424, 71451, 71453, 71468
    .long 71472, 71495, 71680, 71740, 71840, 71923, 71935, 71943
    .long 71945, 71946, 71948, 71956, 71957, 71959, 71960, 71990
    .long 71991, 71993, 71995, 72007, 72016, 72026, 72096, 72104
    .long 72106, 72152, 72154, 72165, 72192, 72264, 72272, 72355
    .long 72368, 72441, 72448, 72458, 72704, 72713, 72714, 72759
    .long 72760, 72774, 72784, 72813, 72816, 72848, 72850, 72872
    .long 72873, 72887, 72960, 72967, 72968, 72970, 72971, 73015
    .long 73018, 73019, 73020, 73022, 73023, 73032, 73040, 73050
    .long 73056, 73062, 73063, 73065, 73066, 73103, 73104, 73106
    .long 73107, 73113, 73120, 73130, 73440, 73465, 73472, 73489
    .long 73490, 73531, 73534, 73562, 73648, 73649, 73664, 73714
    .long 73727, 74650, 74752, 74863, 74864, 74869, 74880, 75076
    .long 77712, 77811, 77824, 78934, 82944, 83527, 92160, 92729
    .long 92736, 92767, 92768, 92778, 92782, 92863, 92864, 92874
    .long 92880, 92910, 92912, 92918, 92928, 92998, 93008, 93018
    .long 93019, 93026, 93027, 93048, 93053, 93072, 93760, 93851
    .long 93952, 94027, 94031, 94088, 94095, 94112, 94176, 94181
    .long 94192, 94194, 94208, 100344, 100352, 101590, 101632, 101641
    .long 110576, 110580, 110581, 110588, 110589, 110591, 110592, 110883
    .long 110898, 110899, 110928, 110931, 110933, 110934, 110948, 110952
    .long 110960, 111356, 113664, 113771, 113776, 113789, 113792, 113801
    .long 113808, 113818, 113820, 113828, 118528, 118574, 118576, 118599
    .long 118608, 118724, 118784, 119030, 119040, 119079, 119081, 119275
    .long 119296, 119366, 119488, 119508, 119520, 119540, 119552, 119639
    .long 119648, 119673, 119808, 119893, 119894, 119965, 119966, 119968
    .long 119970, 119971, 119973, 119975, 119977, 119981, 119982, 119994
    .long 119995, 119996, 119997, 120004, 120005, 120070, 120071, 120075
    .long 120077, 120085, 120086, 120093, 120094, 120122, 120123, 120127
    .long 120128, 120133, 120134, 120135, 120138, 120145, 120146, 120486
    .long 120488, 120780, 120782, 121484, 121499, 121504, 121505, 121520
    .long 122624, 122655, 122661, 122667, 122880, 122887, 122888, 122905
    .long 122907, 122914, 122915, 122917, 122918, 122923, 122928, 122990
    .long 123023, 123024, 123136, 123181, 123184, 123198, 123200, 123210
    .long 123214, 123216, 123536, 123567, 123584, 123642, 123647, 123648
    .long 124112, 124154, 124896, 124903, 124904, 124908, 124909, 124911
    .long 124912, 124927, 124928, 125125, 125127, 125143, 125184, 125260
    .long 125264, 125274, 125278, 125280, 126065, 126133, 126209, 126270
    .long 126464, 126468, 126469, 126496, 126497, 126499, 126500, 126501
    .long 126503, 126504, 126505, 126515, 126516, 126520, 126521, 126522
    .long 126523, 126524, 126530, 126531, 126535, 126536, 126537, 126538
    .long 126539, 126540, 126541, 126544, 126545, 126547, 126548, 126549
    .long 126551, 126552, 126553, 126554, 126555, 126556, 126557, 126558
    .long 126559, 126560, 126561, 126563, 126564, 126565, 126567, 126571
    .long 126572, 126579, 126580, 126584, 126585, 126589, 126590, 126591
    .long 126592, 126602, 126603, 126620, 126625, 126628, 126629, 126634
    .long 126635, 126652, 126704, 126706, 126976, 127020, 127024, 127124
    .long 127136, 127151, 127153, 127168, 127169, 127184, 127185, 127222
    .long 127232, 127406, 127462, 127491, 127504, 127548, 127552, 127561
    .long 127568, 127570, 127584, 127590, 127744, 128728, 128732, 128749
    .long 128752, 128765, 128768, 128887, 128891, 128986, 128992, 129004
    .long 129008, 129009, 129024, 129036, 129040, 129096, 129104, 129114
    .long 129120, 129160, 129168, 129198, 129200, 129202, 129280, 129620
    .long 129632, 129646, 129648, 129661, 129664, 129673, 129680, 129726
    .long 129727, 129734, 129742, 129756, 129760, 129769, 129776, 129785
    .long 129792, 129939, 129940, 129995, 130032, 130042, 131072, 173792
    .long 173824, 177978, 177984, 178206, 178208, 183970, 183984, 191457
    .long 191472, 192094, 194560, 195102, 196608, 201547, 201552, 205744
    .long 917505, 917506, 917536, 917632, 917760, 918000, 983040, 1048574
    .long 1048576, 1114110
    .balign 4

__lasm_wide_none:
    .long 0, 1, 768, 880, 1155, 1162, 1425, 1470
    .long 1471, 1472, 1473, 1475, 1476, 1478, 1479, 1480
    .long 1552, 1563, 1564, 1565, 1611, 1632, 1648, 1649
    .long 1750, 1757, 1759, 1765, 1767, 1769, 1770, 1774
    .long 1809, 1810, 1840, 1867, 1958, 1969, 2027, 2036
    .long 2045, 2046, 2070, 2074, 2075, 2084, 2085, 2088
    .long 2089, 2094, 2137, 2140, 2200, 2208, 2250, 2274
    .long 2275, 2307, 2362, 2363, 2364, 2365, 2369, 2377
    .long 2381, 2382, 2385, 2392, 2402, 2404, 2433, 2434
    .long 2492, 2493, 2497, 2501, 2509, 2510, 2530, 2532
    .long 2558, 2559, 2561, 2563, 2620, 2621, 2625, 2627
    .long 2631, 2633, 2635, 2638, 2641, 2642, 2672, 2674
    .long 2677, 2678, 2689, 2691, 2748, 2749, 2753, 2758
    .long 2759, 2761, 2765, 2766, 2786, 2788, 2810, 2816
    .long 2817, 2818, 2876, 2877, 2879, 2880, 2881, 2885
    .long 2893, 2894, 2901, 2903, 2914, 2916, 2946, 2947
    .long 3008, 3009, 3021, 3022, 3072, 3073, 3076, 3077
    .long 3132, 3133, 3134, 3137, 3142, 3145, 3146, 3150
    .long 3157, 3159, 3170, 3172, 3201, 3202, 3260, 3261
    .long 3263, 3264, 3270, 3271, 3276, 3278, 3298, 3300
    .long 3328, 3330, 3387, 3389, 3393, 3397, 3405, 3406
    .long 3426, 3428, 3457, 3458, 3530, 3531, 3538, 3541
    .long 3542, 3543, 3633, 3634, 3636, 3643, 3655, 3663
    .long 3761, 3762, 3764, 3773, 3784, 3791, 3864, 3866
    .long 3893, 3894, 3895, 3896, 3897, 3898, 3953, 3967
    .long 3968, 3973, 3974, 3976, 3981, 3992, 3993, 4029
    .long 4038, 4039, 4141, 4145, 4146, 4152, 4153, 4155
    .long 4157, 4159, 4184, 4186, 4190, 4193, 4209, 4213
    .long 4226, 4227, 4229, 4231, 4237, 4238, 4253, 4254
    .long 4448, 4608, 4957, 4960, 5906, 5909, 5938, 5940
    .long 5970, 5972, 6002, 6004, 6068, 6070, 6071, 6078
    .long 6086, 6087, 6089, 6100, 6109, 6110, 6155, 6160
    .long 6277, 6279, 6313, 6314, 6432, 6435, 6439, 6441
    .long 6450, 6451, 6457, 6460, 6679, 6681, 6683, 6684
    .long 6742, 6743, 6744, 6751, 6752, 6753, 6754, 6755
    .long 6757, 6765, 6771, 6781, 6783, 6784, 6832, 6863
    .long 6912, 6916, 6964, 6965, 6966, 6971, 6972, 6973
    .long 6978, 6979, 7019, 7028, 7040, 7042, 7074, 7078
    .long 7080, 7082, 7083, 7086, 7142, 7143, 7144, 7146
    .long 7149, 7150, 7151, 7154, 7212, 7220, 7222, 7224
    .long 7376, 7379, 7380, 7393, 7394, 7401, 7405, 7406
    .long 7412, 7413, 7416, 7418, 7616, 7680, 8203, 8208
    .long 8234, 8239, 8288, 8293, 8294, 8304, 8400, 8433
    .long 11503, 11506, 11647, 11648, 11744, 11776, 12330, 12334
    .long 12441, 12443, 42607, 42611, 42612, 42622, 42654, 42656
    .long 42736, 42738, 43010, 43011, 43014, 43015, 43019, 43020
    .long 43045, 43047, 43052, 43053, 43204, 43206, 43232, 43250
    .long 43263, 43264, 43302, 43310, 43335, 43346, 43392, 43395
    .long 43443, 43444, 43446, 43450, 43452, 43454, 43493, 43494
    .long 43561, 43567, 43569, 43571, 43573, 43575, 43587, 43588
    .long 43596, 43597, 43644, 43645, 43696, 43697, 43698, 43701
    .long 43703, 43705, 43710, 43712, 43713, 43714, 43756, 43758
    .long 43766, 43767, 44005, 44006, 44008, 44009, 44013, 44014
    .long 55216, 55239, 55243, 55292, 64286, 64287, 65024, 65040
    .long 65056, 65072, 65279, 65280, 65529, 65532, 66045, 66046
    .long 66272, 66273, 66422, 66427, 68097, 68100, 68101, 68103
    .long 68108, 68112, 68152, 68155, 68159, 68160, 68325, 68327
    .long 68900, 68904, 69291, 69293, 69373, 69376, 69446, 69457
    .long 69506, 69510, 69633, 69634, 69688, 69703, 69744, 69745
    .long 69747, 69749, 69759, 69762, 69811, 69815, 69817, 69819
    .long 69826, 69827, 69888, 69891, 69927, 69932, 69933, 69941
    .long 70003, 70004, 70016, 70018, 70070, 70079, 70089, 70093
    .long 70095, 70096, 70191, 70194, 70196, 70197, 70198, 70200
    .long 70206, 70207, 70209, 70210, 70367, 70368, 70371, 70379
    .long 70400, 70402, 70459, 70461, 70464, 70465, 70502, 70509
    .long 70512, 70517, 70712, 70720, 70722, 70725, 70726, 70727
    .long 70750, 70751, 70835, 70841, 70842, 70843, 70847, 70849
    .long 70850, 70852, 71090, 71094, 71100, 71102, 71103, 71105
    .long 71132, 71134, 71219, 71227, 71229, 71230, 71231, 71233
    .long 71339, 71340, 71341, 71342, 71344, 71350, 71351, 71352
    .long 71453, 71456, 71458, 71462, 71463, 71468, 71727, 71736
    .long 71737, 71739, 71995, 71997, 71998, 71999, 72003, 72004
    .long 72148, 72152, 72154, 72156, 72160, 72161, 72193, 72203
    .long 72243, 72249, 72251, 72255, 72263, 72264, 72273, 72279
    .long 72281, 72284, 72330, 72343, 72344, 72346, 72752, 72759
    .long 72760, 72766, 72767, 72768, 72850, 72872, 72874, 72881
    .long 72882, 72884, 72885, 72887, 73009, 73015, 73018, 73019
    .long 73020, 73022, 73023, 73030, 73031, 73032, 73104, 73106
    .long 73109, 73110, 73111, 73112, 73459, 73461, 73472, 73474
    .long 73526, 73531, 73536, 73537, 73538, 73539, 78896, 78913
    .long 78919, 78934, 92912, 92917, 92976, 92983, 94031, 94032
    .long 94095, 94099, 94180, 94181, 113821, 113823, 113824, 113828
    .long 118528, 118574, 118576, 118599, 119143, 119146, 119155, 119171
    .long 119173, 119180, 119210, 119214, 119362, 119365, 121344, 121399
    .long 121403, 121453, 121461, 121462, 121476, 121477, 121499, 121504
    .long 121505, 121520, 122880, 122887, 122888, 122905, 122907, 122914
    .long 122915, 122917, 122918, 122923, 123023, 123024, 123184, 123191
    .long 123566, 123567, 123628, 123632, 124140, 124144, 125136, 125143
    .long 125252, 125259, 917505, 917506, 917536, 917632, 917760, 918000
    .balign 4

__lasm_wide_double:
    .long 4352, 4448, 8986, 8988, 9001, 9003, 9193, 9197
    .long 9200, 9201, 9203, 9204, 9725, 9727, 9748, 9750
    .long 9800, 9812, 9855, 9856, 9875, 9876, 9889, 9890
    .long 9898, 9900, 9917, 9919, 9924, 9926, 9934, 9935
    .long 9940, 9941, 9962, 9963, 9970, 9972, 9973, 9974
    .long 9978, 9979, 9981, 9982, 9989, 9990, 9994, 9996
    .long 10024, 10025, 10060, 10061, 10062, 10063, 10067, 10070
    .long 10071, 10072, 10133, 10136, 10160, 10161, 10175, 10176
    .long 11035, 11037, 11088, 11089, 11093, 11094, 11904, 11930
    .long 11931, 12020, 12032, 12246, 12272, 12330, 12334, 12351
    .long 12353, 12439, 12443, 12544, 12549, 12592, 12593, 12687
    .long 12688, 12772, 12783, 12831, 12832, 42125, 42128, 42183
    .long 43360, 43389, 44032, 55204, 63744, 64110, 64112, 64218
    .long 65040, 65050, 65072, 65107, 65108, 65127, 65128, 65132
    .long 65281, 65377, 65504, 65511, 94176, 94180, 94192, 94194
    .long 94208, 100344, 100352, 101590, 101632, 101641, 110576, 110580
    .long 110581, 110588, 110589, 110591, 110592, 110883, 110898, 110899
    .long 110928, 110931, 110933, 110934, 110948, 110952, 110960, 111356
    .long 126980, 126981, 127183, 127184, 127374, 127375, 127377, 127387
    .long 127488, 127491, 127504, 127548, 127552, 127561, 127568, 127570
    .long 127584, 127590, 127744, 127777, 127789, 127798, 127799, 127869
    .long 127870, 127892, 127904, 127947, 127951, 127956, 127968, 127985
    .long 127988, 127989, 127992, 128063, 128064, 128065, 128066, 128253
    .long 128255, 128318, 128331, 128335, 128336, 128360, 128378, 128379
    .long 128405, 128407, 128420, 128421, 128507, 128592, 128640, 128710
    .long 128716, 128717, 128720, 128723, 128725, 128728, 128732, 128736
    .long 128747, 128749, 128756, 128765, 128992, 129004, 129008, 129009
    .long 129292, 129339, 129340, 129350, 129351, 129536, 129648, 129661
    .long 129664, 129673, 129680, 129726, 129727, 129734, 129742, 129756
    .long 129760, 129769, 129776, 129785, 131072, 173792, 173824, 177978
    .long 177984, 178206, 178208, 183970, 183984, 191457, 191472, 192094
    .long 194560, 195102, 196608, 201547, 201552, 205744
    .balign 4

__lasm_to_upper:
    .long 97, 122, 1, 4294967264, 181, 181, 1, 743
    .long 224, 246, 1, 4294967264, 248, 254, 1, 4294967264
    .long 255, 255, 1, 121, 257, 303, 2, 4294967295
    .long 305, 305, 1, 4294967064, 307, 311, 2, 4294967295
    .long 314, 328, 2, 4294967295, 331, 375, 2, 4294967295
    .long 378, 382, 2, 4294967295, 383, 383, 1, 4294966996
    .long 384, 384, 1, 195, 387, 389, 2, 4294967295
    .long 392, 392, 1, 4294967295, 396, 396, 1, 4294967295
    .long 402, 402, 1, 4294967295, 405, 405, 1, 97
    .long 409, 409, 1, 4294967295, 410, 410, 1, 163
    .long 414, 414, 1, 130, 417, 421, 2, 4294967295
    .long 424, 424, 1, 4294967295, 429, 429, 1, 4294967295
    .long 432, 432, 1, 4294967295, 436, 438, 2, 4294967295
    .long 441, 441, 1, 4294967295, 445, 445, 1, 4294967295
    .long 447, 447, 1, 56, 453, 453, 1, 4294967295
    .long 454, 454, 1, 4294967294, 456, 456, 1, 4294967295
    .long 457, 457, 1, 4294967294, 459, 459, 1, 4294967295
    .long 460, 460, 1, 4294967294, 462, 476, 2, 4294967295
    .long 477, 477, 1, 4294967217, 479, 495, 2, 4294967295
    .long 498, 498, 1, 4294967295, 499, 499, 1, 4294967294
    .long 501, 501, 1, 4294967295, 505, 543, 2, 4294967295
    .long 547, 563, 2, 4294967295, 572, 572, 1, 4294967295
    .long 575, 576, 1, 10815, 578, 578, 1, 4294967295
    .long 583, 591, 2, 4294967295, 592, 592, 1, 10783
    .long 593, 593, 1, 10780, 594, 594, 1, 10782
    .long 595, 595, 1, 4294967086, 596, 596, 1, 4294967090
    .long 598, 599, 1, 4294967091, 601, 601, 1, 4294967094
    .long 603, 603, 1, 4294967093, 604, 604, 1, 42319
    .long 608, 608, 1, 4294967091, 609, 609, 1, 42315
    .long 611, 611, 1, 4294967089, 613, 613, 1, 42280
    .long 614, 614, 1, 42308, 616, 616, 1, 4294967087
    .long 617, 617, 1, 4294967085, 618, 618, 1, 42308
    .long 619, 619, 1, 10743, 620, 620, 1, 42305
    .long 623, 623, 1, 4294967085, 625, 625, 1, 10749
    .long 626, 626, 1, 4294967083, 629, 629, 1, 4294967082
    .long 637, 637, 1, 10727, 640, 640, 1, 4294967078
    .long 642, 642, 1, 42307, 643, 643, 1, 4294967078
    .long 647, 647, 1, 42282, 648, 648, 1, 4294967078
    .long 649, 649, 1, 4294967227, 650, 651, 1, 4294967079
    .long 652, 652, 1, 4294967225, 658, 658, 1, 4294967077
    .long 669, 669, 1, 42261, 670, 670, 1, 42258
    .long 837, 837, 1, 84, 881, 883, 2, 4294967295
    .long 887, 887, 1, 4294967295, 891, 893, 1, 130
    .long 940, 940, 1, 4294967258, 941, 943, 1, 4294967259
    .long 945, 961, 1, 4294967264, 962, 962, 1, 4294967265
    .long 963, 971, 1, 4294967264, 972, 972, 1, 4294967232
    .long 973, 974, 1, 4294967233, 976, 976, 1, 4294967234
    .long 977, 977, 1, 4294967239, 981, 981, 1, 4294967249
    .long 982, 982, 1, 4294967242, 983, 983, 1, 4294967288
    .long 985, 1007, 2, 4294967295, 1008, 1008, 1, 4294967210
    .long 1009, 1009, 1, 4294967216, 1010, 1010, 1, 7
    .long 1011, 1011, 1, 4294967180, 1013, 1013, 1, 4294967200
    .long 1016, 1016, 1, 4294967295, 1019, 1019, 1, 4294967295
    .long 1072, 1103, 1, 4294967264, 1104, 1119, 1, 4294967216
    .long 1121, 1153, 2, 4294967295, 1163, 1215, 2, 4294967295
    .long 1218, 1230, 2, 4294967295, 1231, 1231, 1, 4294967281
    .long 1233, 1327, 2, 4294967295, 1377, 1414, 1, 4294967248
    .long 4304, 4346, 1, 3008, 4349, 4351, 1, 3008
    .long 5112, 5117, 1, 4294967288, 7296, 7296, 1, 4294961042
    .long 7297, 7297, 1, 4294961043, 7298, 7298, 1, 4294961052
    .long 7299, 7300, 1, 4294961054, 7301, 7301, 1, 4294961053
    .long 7302, 7302, 1, 4294961060, 7303, 7303, 1, 4294961115
    .long 7304, 7304, 1, 35266, 7545, 7545, 1, 35332
    .long 7549, 7549, 1, 3814, 7566, 7566, 1, 35384
    .long 7681, 7829, 2, 4294967295, 7835, 7835, 1, 4294967237
    .long 7841, 7935, 2, 4294967295, 7936, 7943, 1, 8
    .long 7952, 7957, 1, 8, 7968, 7975, 1, 8
    .long 7984, 7991, 1, 8, 8000, 8005, 1, 8
    .long 8017, 8023, 2, 8, 8032, 8039, 1, 8
    .long 8048, 8049, 1, 74, 8050, 8053, 1, 86
    .long 8054, 8055, 1, 100, 8056, 8057, 1, 128
    .long 8058, 8059, 1, 112, 8060, 8061, 1, 126
    .long 8064, 8071, 1, 8, 8080, 8087, 1, 8
    .long 8096, 8103, 1, 8, 8112, 8113, 1, 8
    .long 8115, 8115, 1, 9, 8126, 8126, 1, 4294960091
    .long 8131, 8131, 1, 9, 8144, 8145, 1, 8
    .long 8160, 8161, 1, 8, 8165, 8165, 1, 7
    .long 8179, 8179, 1, 9, 8526, 8526, 1, 4294967268
    .long 8560, 8575, 1, 4294967280, 8580, 8580, 1, 4294967295
    .long 9424, 9449, 1, 4294967270, 11312, 11359, 1, 4294967248
    .long 11361, 11361, 1, 4294967295, 11365, 11365, 1, 4294956501
    .long 11366, 11366, 1, 4294956504, 11368, 11372, 2, 4294967295
    .long 11379, 11379, 1, 4294967295, 11382, 11382, 1, 4294967295
    .long 11393, 11491, 2, 4294967295, 11500, 11502, 2, 4294967295
    .long 11507, 11507, 1, 4294967295, 11520, 11557, 1, 4294960032
    .long 11559, 11559, 1, 4294960032, 11565, 11565, 1, 4294960032
    .long 42561, 42605, 2, 4294967295, 42625, 42651, 2, 4294967295
    .long 42787, 42799, 2, 4294967295, 42803, 42863, 2, 4294967295
    .long 42874, 42876, 2, 4294967295, 42879, 42887, 2, 4294967295
    .long 42892, 42892, 1, 4294967295, 42897, 42899, 2, 4294967295
    .long 42900, 42900, 1, 48, 42903, 42921, 2, 4294967295
    .long 42933, 42947, 2, 4294967295, 42952, 42954, 2, 4294967295
    .long 42961, 42961, 1, 4294967295, 42967, 42969, 2, 4294967295
    .long 42998, 42998, 1, 4294967295, 43859, 43859, 1, 4294966368
    .long 43888, 43967, 1, 4294928432, 65345, 65370, 1, 4294967264
    .long 66600, 66639, 1, 4294967256, 66776, 66811, 1, 4294967256
    .long 66967, 66977, 1, 4294967257, 66979, 66993, 1, 4294967257
    .long 66995, 67001, 1, 4294967257, 67003, 67004, 1, 4294967257
    .long 68800, 68850, 1, 4294967232, 71872, 71903, 1, 4294967264
    .long 93792, 93823, 1, 4294967264, 125218, 125251, 1, 4294967262
    .balign 4

__lasm_to_lower:
    .long 65, 90, 1, 32, 192, 214, 1, 32
    .long 216, 222, 1, 32, 256, 302, 2, 1
    .long 304, 304, 1, 4294967097, 306, 310, 2, 1
    .long 313, 327, 2, 1, 330, 374, 2, 1
    .long 376, 376, 1, 4294967175, 377, 381, 2, 1
    .long 385, 385, 1, 210, 386, 388, 2, 1
    .long 390, 390, 1, 206, 391, 391, 1, 1
    .long 393, 394, 1, 205, 395, 395, 1, 1
    .long 398, 398, 1, 79, 399, 399, 1, 202
    .long 400, 400, 1, 203, 401, 401, 1, 1
    .long 403, 403, 1, 205, 404, 404, 1, 207
    .long 406, 406, 1, 211, 407, 407, 1, 209
    .long 408, 408, 1, 1, 412, 412, 1, 211
    .long 413, 413, 1, 213, 415, 415, 1, 214
    .long 416, 420, 2, 1, 422, 422, 1, 218
    .long 423, 423, 1, 1, 425, 425, 1, 218
    .long 428, 428, 1, 1, 430, 430, 1, 218
    .long 431, 431, 1, 1, 433, 434, 1, 217
    .long 435, 437, 2, 1, 439, 439, 1, 219
    .long 440, 440, 1, 1, 444, 444, 1, 1
    .long 452, 452, 1, 2, 453, 453, 1, 1
    .long 455, 455, 1, 2, 456, 456, 1, 1
    .long 458, 458, 1, 2, 459, 475, 2, 1
    .long 478, 494, 2, 1, 497, 497, 1, 2
    .long 498, 500, 2, 1, 502, 502, 1, 4294967199
    .long 503, 503, 1, 4294967240, 504, 542, 2, 1
    .long 544, 544, 1, 4294967166, 546, 562, 2, 1
    .long 570, 570, 1, 10795, 571, 571, 1, 1
    .long 573, 573, 1, 4294967133, 574, 574, 1, 10792
    .long 577, 577, 1, 1, 579, 579, 1, 4294967101
    .long 580, 580, 1, 69, 581, 581, 1, 71
    .long 582, 590, 2, 1, 880, 882, 2, 1
    .long 886, 886, 1, 1, 895, 895, 1, 116
    .long 902, 902, 1, 38, 904, 906, 1, 37
    .long 908, 908, 1, 64, 910, 911, 1, 63
    .long 913, 929, 1, 32, 931, 939, 1, 32
    .long 975, 975, 1, 8, 984, 1006, 2, 1
    .long 1012, 1012, 1, 4294967236, 1015, 1015, 1, 1
    .long 1017, 1017, 1, 4294967289, 1018, 1018, 1, 1
    .long 1021, 1023, 1, 4294967166, 1024, 1039, 1, 80
    .long 1040, 1071, 1, 32, 1120, 1152, 2, 1
    .long 1162, 1214, 2, 1, 1216, 1216, 1, 15
    .long 1217, 1229, 2, 1, 1232, 1326, 2, 1
    .long 1329, 1366, 1, 48, 4256, 4293, 1, 7264
    .long 4295, 4295, 1, 7264, 4301, 4301, 1, 7264
    .long 5024, 5103, 1, 38864, 5104, 5109, 1, 8
    .long 7312, 7354, 1, 4294964288, 7357, 7359, 1, 4294964288
    .long 7680, 7828, 2, 1, 7838, 7838, 1, 4294959681
    .long 7840, 7934, 2, 1, 7944, 7951, 1, 4294967288
    .long 7960, 7965, 1, 4294967288, 7976, 7983, 1, 4294967288
    .long 7992, 7999, 1, 4294967288, 8008, 8013, 1, 4294967288
    .long 8025, 8031, 2, 4294967288, 8040, 8047, 1, 4294967288
    .long 8072, 8079, 1, 4294967288, 8088, 8095, 1, 4294967288
    .long 8104, 8111, 1, 4294967288, 8120, 8121, 1, 4294967288
    .long 8122, 8123, 1, 4294967222, 8124, 8124, 1, 4294967287
    .long 8136, 8139, 1, 4294967210, 8140, 8140, 1, 4294967287
    .long 8152, 8153, 1, 4294967288, 8154, 8155, 1, 4294967196
    .long 8168, 8169, 1, 4294967288, 8170, 8171, 1, 4294967184
    .long 8172, 8172, 1, 4294967289, 8184, 8185, 1, 4294967168
    .long 8186, 8187, 1, 4294967170, 8188, 8188, 1, 4294967287
    .long 8486, 8486, 1, 4294959779, 8490, 8490, 1, 4294958913
    .long 8491, 8491, 1, 4294959034, 8498, 8498, 1, 28
    .long 8544, 8559, 1, 16, 8579, 8579, 1, 1
    .long 9398, 9423, 1, 26, 11264, 11311, 1, 48
    .long 11360, 11360, 1, 1, 11362, 11362, 1, 4294956553
    .long 11363, 11363, 1, 4294963482, 11364, 11364, 1, 4294956569
    .long 11367, 11371, 2, 1, 11373, 11373, 1, 4294956516
    .long 11374, 11374, 1, 4294956547, 11375, 11375, 1, 4294956513
    .long 11376, 11376, 1, 4294956514, 11378, 11378, 1, 1
    .long 11381, 11381, 1, 1, 11390, 11391, 1, 4294956481
    .long 11392, 11490, 2, 1, 11499, 11501, 2, 1
    .long 11506, 11506, 1, 1, 42560, 42604, 2, 1
    .long 42624, 42650, 2, 1, 42786, 42798, 2, 1
    .long 42802, 42862, 2, 1, 42873, 42875, 2, 1
    .long 42877, 42877, 1, 4294931964, 42878, 42886, 2, 1
    .long 42891, 42891, 1, 1, 42893, 42893, 1, 4294925016
    .long 42896, 42898, 2, 1, 42902, 42920, 2, 1
    .long 42922, 42922, 1, 4294924988, 42923, 42923, 1, 4294924977
    .long 42924, 42924, 1, 4294924981, 42925, 42925, 1, 4294924991
    .long 42926, 42926, 1, 4294924988, 42928, 42928, 1, 4294925038
    .long 42929, 42929, 1, 4294925014, 42930, 42930, 1, 4294925035
    .long 42931, 42931, 1, 928, 42932, 42946, 2, 1
    .long 42948, 42948, 1, 4294967248, 42949, 42949, 1, 4294924989
    .long 42950, 42950, 1, 4294931912, 42951, 42953, 2, 1
    .long 42960, 42960, 1, 1, 42966, 42968, 2, 1
    .long 42997, 42997, 1, 1, 65313, 65338, 1, 32
    .long 66560, 66599, 1, 40, 66736, 66771, 1, 40
    .long 66928, 66938, 1, 39, 66940, 66954, 1, 39
    .long 66956, 66962, 1, 39, 66964, 66965, 1, 39
    .long 68736, 68786, 1, 64, 71840, 71871, 1, 32
    .long 93760, 93791, 1, 32, 125184, 125217, 1, 34
    .balign 4

__lasm_class_names:
    .asciz "alnum\000\000"
    .asciz "alpha\000\000"
    .asciz "blank\000\000"
    .asciz "cntrl\000\000"
    .asciz "digit\000\000"
    .asciz "graph\000\000"
    .asciz "lower\000\000"
    .asciz "print\000\000"
    .asciz "punct\000\000"
    .asciz "space\000\000"
    .asciz "upper\000\000"
    .asciz "xdigit\000"
    .balign 4

localeconv:
    movw r0, :lower16:__lasm_conventions
    movt r0, :upper16:__lasm_conventions
    bx lr

setlocale:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #4
    mov r5, #0
    cmp r0, #12
    bhi .l427_0
    mov r6, r1
    mov r4, r0
    cmp r1, #0
    beq .l427_1
    mov r0, #1
    cmp r4, #6
    lsl r7, r0, r4
    ldrb r0, [r6]
    movweq r7, #8127
    cmp r0, #0
    beq .l427_2
.l427_3:
    movw r1, :lower16:.l427_4
    mov r0, r6
    movt r1, :upper16:.l427_4
    bl strcmp
    movw r8, :lower16:__lasm_locale
    cmp r0, #0
    movt r8, :upper16:__lasm_locale
    beq .l427_5
    movw r1, :lower16:.l427_6
    mov r0, r6
    movt r1, :upper16:.l427_6
    bl strcmp
    cmp r0, #0
    beq .l427_5
    movw r1, :lower16:.l427_7
    mov r0, r6
    movt r1, :upper16:.l427_7
    bl strcmp
    cmp r0, #0
    beq .l427_8
    movw r1, :lower16:.l427_9
    mov r0, r6
    movt r1, :upper16:.l427_9
    bl strcmp
    cmp r0, #0
    bne .l427_0
.l427_8:
    ldr r0, [r8]
    orr r9, r0, r7
    b .l427_10
.l427_5:
    ldr r0, [r8]
    bic r9, r0, r7
.l427_10:
    movw r1, :lower16:__lasm_utf8
    and r0, r9, #1
    movt r1, :upper16:__lasm_utf8
    str r9, [r8]
    str r0, [r1]
    b .l427_11
.l427_1:
    movw r0, :lower16:__lasm_locale
    movt r0, :upper16:__lasm_locale
    ldr r9, [r0]
.l427_11:
    movw r8, :lower16:.l427_4
    cmp r4, #6
    movt r8, :upper16:.l427_4
    bne .l427_12
    cmp r9, #0
    movwne r0, #8127
    cmpne r9, r0
    bne .l427_13
    movw r5, :lower16:.l427_7
    cmp r9, #0
    movt r5, :upper16:.l427_7
    b .l427_14
.l427_12:
    movw r5, :lower16:.l427_7
    mov r0, #1
    movt r5, :upper16:.l427_7
    tst r0, r9, lsr r4
.l427_14:
    moveq r5, r8
.l427_0:
    mov r0, r5
    add sp, sp, #4
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l427_2:
    movw r0, :lower16:.l427_15
    movt r0, :upper16:.l427_15
    bl getenv
    cmp r0, #0
    movne r6, r0
    ldrbne r0, [r0]
    cmpne r0, #0
    bne .l427_3
    add r0, r4, r4, lsl #3
    movw r1, :lower16:__lasm_kinds
    movt r1, :upper16:__lasm_kinds
    add r0, r1, r0, lsl #1
    bl getenv
    cmp r0, #0
    movne r6, r0
    ldrbne r0, [r0]
    cmpne r0, #0
    bne .l427_3
    movw r0, :lower16:.l427_16
    movt r0, :upper16:.l427_16
    bl getenv
    cmp r0, #0
    beq .l427_17
    ldrb r1, [r0]
    movw r6, :lower16:.l427_7
    movt r6, :upper16:.l427_7
    cmp r1, #0
    movne r6, r0
    b .l427_3
.l427_13:
    movw r5, :lower16:__lasm_locale_name
    movw r4, :lower16:__lasm_kinds
    movt r5, :upper16:__lasm_locale_name
    mov r7, #0
    movt r4, :upper16:__lasm_kinds
    mov r11, #1
    mov r10, #61
.l427_18:
    cmp r7, #0
    beq .l427_19
    cmp r7, #6
    beq .l427_20
    mov r0, #59
    strb r0, [r5], #1
.l427_19:
    movw r6, :lower16:.l427_7
    tst r11, r9, lsr r7
    movt r6, :upper16:.l427_7
    mov r0, r5
    mov r1, r4
    moveq r6, r8
    bl strcpy
    bl strlen
    strb r10, [r5, r0]!
    mov r1, r6
    add r5, r5, #1
    mov r0, r5
    bl strcpy
    bl strlen
    add r5, r5, r0
.l427_20:
    add r7, r7, #1
    add r4, r4, #18
    cmp r7, #13
    bne .l427_18
    movw r5, :lower16:__lasm_locale_name
    movt r5, :upper16:__lasm_locale_name
    b .l427_0
.l427_17:
    movw r6, :lower16:.l427_7
    movt r6, :upper16:.l427_7
    b .l427_3
    .section .rodata
.l427_4:
    .asciz "C"
.l427_6:
    .asciz "POSIX"
.l427_7:
    .asciz "C.UTF-8"
.l427_9:
    .asciz "C.utf8"
.l427_15:
    .asciz "LC_ALL"
.l427_16:
    .asciz "LANG"
    .balign 4

strcoll:
    b strcmp

__lasm_conventions:
    .long .l429_0, .l429_1, .l429_1, .l429_1, .l429_1, .l429_1, .l429_1, .l429_1
    .long .l429_1, .l429_1
    .zero 14,127
    .zero 2
    .section .rodata
.l429_0:
    .asciz "."
.l429_1:
    .zero 1
    .balign 4

__lasm_kinds:
    .asciz "LC_CTYPE\000\000\000\000\000\000\000\000\000"
    .asciz "LC_NUMERIC\000\000\000\000\000\000\000"
    .asciz "LC_TIME\000\000\000\000\000\000\000\000\000\000"
    .asciz "LC_COLLATE\000\000\000\000\000\000\000"
    .asciz "LC_MONETARY\000\000\000\000\000\000"
    .asciz "LC_MESSAGES\000\000\000\000\000\000"
    .asciz "LC_ALL\000\000\000\000\000\000\000\000\000\000\000"
    .asciz "LC_PAPER\000\000\000\000\000\000\000\000\000"
    .asciz "LC_NAME\000\000\000\000\000\000\000\000\000\000"
    .asciz "LC_ADDRESS\000\000\000\000\000\000\000"
    .asciz "LC_TELEPHONE\000\000\000\000\000"
    .asciz "LC_MEASUREMENT\000\000\000"
    .asciz "LC_IDENTIFICATION"
    .balign 4

__lasm_locale:
    .long 0
    .balign 4

__lasm_utf8:
    .long 0
    .balign 4

__lasm_locale_name:
    .zero 256
    .balign 4

clock_gettime:
    push {r7, lr}
    movw r7, #263
    mov r2, #0
    svc #0
    cmn r0, #1
    bgt .l434_0
    movw r2, :lower16:__lasm_errno
    rsb r1, r0, #0
    movt r2, :upper16:__lasm_errno
    str r1, [r2]
.l434_0:
    asr r0, r0, #31
    pop {r7, pc}

gettimeofday:
    push {r7, lr}
    sub sp, sp, #8
    mov r3, r0
    mov r0, #0
    mov r1, sp
    movw r7, #263
    mov r2, #0
    svc #0
    cmn r0, #1
    bgt .l435_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
.l435_0:
    movw r2, #19923
    ldm sp, {r0, r1}
    movt r2, #4194
    umull r1, r2, r1, r2
    lsr r1, r2, #6
    strd r0, r1, [r3]
    mov r0, #0
    add sp, sp, #8
    pop {r7, pc}

time:
    push {r7, lr}
    sub sp, sp, #8
    mov r3, r0
    mov r0, #0
    mov r1, sp
    movw r7, #263
    mov r2, #0
    svc #0
    cmn r0, #1
    bgt .l436_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
.l436_0:
    ldr r0, [sp]
    cmp r3, #0
    strne r0, [r3]
    add sp, sp, #8
    pop {r7, pc}

clock:
    push {r7, lr}
    sub sp, sp, #8
    mov r0, #2
    mov r1, sp
    movw r7, #263
    mov r2, #0
    svc #0
    cmn r0, #1
    bgt .l437_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
.l437_0:
    movw r2, #19923
    ldm sp, {r0, r1}
    movt r2, #4194
    umull r1, r2, r1, r2
    movw r1, #15625
    mul r0, r0, r1
    lsr r1, r2, #6
    add r0, r1, r0, lsl #6
    add sp, sp, #8
    pop {r7, pc}

timespec_get:
    mov r2, r0
    mov r0, #0
    cmp r1, #1
    bne .l438_0
    push {r7, lr}
    mov r0, #0
    mov r1, r2
    movw r7, #263
    mov r2, #0
    svc #0
    mov r1, r0
    cmn r1, #1
    mov r0, #1
    pop {r7, lr}
    bxgt lr
.l438_1:
    movw r2, :lower16:__lasm_errno
    rsb r1, r1, #0
    movt r2, :upper16:__lasm_errno
    str r1, [r2]
.l438_0:
    bx lr

difftime:
    sub r0, r0, r1
    vmov s0, r0
    vcvt.f64.s32 d0, s0
    bx lr

difftime.soft:
    sub r0, r0, r1
    vmov s0, r0
    vcvt.f64.s32 d16, s0
    vmov r0, r1, d16
    bx lr

__clock_gettime64:
    push {r7, lr}
    movw r7, #403
    mov r2, #0
    svc #0
    cmn r0, #1
    bgt .l441_0
    movw r2, :lower16:__lasm_errno
    rsb r1, r0, #0
    movt r2, :upper16:__lasm_errno
    str r1, [r2]
.l441_0:
    asr r0, r0, #31
    pop {r7, pc}

__time64:
    push {r7, lr}
    sub sp, sp, #8
    mov r3, r0
    mov r0, #0
    mov r1, sp
    movw r7, #263
    mov r2, #0
    svc #0
    cmn r0, #1
    bgt .l442_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
.l442_0:
    ldr r0, [sp]
    cmp r3, #0
    asrne r1, r0, #31
    strdne r0, r1, [r3]
    asr r1, r0, #31
    add sp, sp, #8
    pop {r7, pc}

__gettimeofday64:
    push {r7, lr}
    sub sp, sp, #8
    mov r3, r0
    mov r0, #0
    mov r1, sp
    mov r12, #0
    movw r7, #263
    mov r2, #0
    svc #0
    cmn r0, #1
    bgt .l443_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
.l443_0:
    movw r2, #19923
    ldm sp, {r0, r1}
    movt r2, #4194
    umull r1, r2, r1, r2
    asr r1, r0, #31
    lsr r2, r2, #6
    stm r3, {r0, r1, r2, r12}
    mov r0, #0
    add sp, sp, #8
    pop {r7, pc}

__difftime64:
    push {r11, lr}
    subs r0, r0, r2
    sbc r1, r1, r3
    bl __aeabi_l2d
    vmov d0, r0, r1
    pop {r11, pc}

__difftime64.soft:
    push {r11, lr}
    subs r0, r0, r2
    sbc r1, r1, r3
    bl __aeabi_l2d
    pop {r11, pc}

__lasm_split:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #4
    mov r9, r2
    movw r2, #20864
    movt r2, #1
    mov r3, #0
    mov r6, r0
    bl __aeabi_ldivmod
    movw r2, #44672
    mvn r12, #0
    movt r2, #65534
    umull r2, r3, r0, r2
    movw r3, #1427
    movt r3, #65525
    adds r8, r2, r6
    adds r4, r0, r8, asr #31
    movw r0, #64108
    movt r0, #10
    asr r2, r8, #31
    adc r11, r2, r1
    adds r7, r4, r0
    movw r0, #49084
    adc r2, r11, #0
    movt r0, #8
    adds r0, r4, r0
    adc r1, r11, #0
    subs r3, r3, r4
    sbcs r3, r12, r11
    mov r3, #0
    movwlt r3, #1
    cmp r3, #0
    movne r1, r2
    movw r2, #15025
    movne r0, r7
    movt r2, #2
    mov r3, #0
    bl __aeabi_ldivmod
    movw r2, #50511
    movw r3, #32261
    movt r2, #65533
    movt r3, #6739
    mla r2, r0, r2, r7
    movw r10, #1615
    movt r10, #19571
    movw r6, #33275
    mov lr, #400
    movt r6, #58796
    umull r12, r0, r0, lr
    smmul r3, r2, r3
    smmul r7, r2, r10
    smmla r6, r2, r6, r2
    sub r3, r3, r2
    mla r0, r1, lr, r0
    movw r1, #39257
    asr r5, r3, #17
    add r3, r5, r3, lsr #31
    sub r5, r7, r2
    movt r1, #1838
    asr r7, r5, #10
    add r5, r7, r5, lsr #31
    asr r7, r6, #15
    add r6, r7, r6, lsr #31
    add r5, r5, r2
    movw r7, #63921
    add r5, r5, r6
    movt r7, #45964
    add r3, r5, r3
    smmul r5, r3, r10
    smmul r1, r3, r1
    smmla r7, r3, r7, r3
    sub r3, r5, r3
    movw r5, #305
    asr r6, r3, #10
    add r3, r6, r3, lsr #31
    add r2, r3, r2
    asr r3, r1, #10
    add r1, r3, r1, lsr #31
    add r1, r2, r1
    asr r2, r7, #8
    add r10, r2, r7, lsr #31
    mvn r2, #364
    mla r7, r10, r2, r1
    adds r1, r12, r10
    adc r2, r0, r10, asr #31
    movw r0, #63636
    movt r0, #65535
    cmp r7, r5
    movwgt r0, #63637
    movtgt r0, #65535
    adds r0, r1, r0
    sbc r1, r2, #0
    teq r1, r0, asr #31
    bne .l446_0
    str r0, [r9, #20]
    movw r0, #20864
    cmp r8, #0
    movt r0, #1
    addmi r8, r8, r0
    adds r0, r4, #4
    movw r6, #34953
    adc r1, r11, #0
    movt r6, #34952
    mov r2, #7
    mov r3, #0
    smmla r4, r8, r6, r8
    mov r11, #0
    bl __aeabi_ldivmod
    asr r0, r4, #5
    add r3, r7, r7, lsl #2
    add r0, r0, r4, lsr #31
    add r3, r3, #2
    cmp r2, #0
    smmla r1, r0, r6, r0
    movw r6, #32983
    movt r6, #54827
    smmla r3, r3, r6, r3
    addmi r2, r2, #7
    str r2, [r9, #24]
    asr r2, r3, #7
    add r3, r2, r3, lsr #31
    mov r2, #153
    mul r6, r3, r2
    movw r2, #46021
    movt r2, #37282
    smmla r2, r8, r2, r8
    asr r4, r2, #11
    add r2, r4, r2, lsr #31
    str r2, [r9, #8]
    movw r2, #306
    mvn r4, #9
    cmp r7, r2
    movwlt r4, #2
    add r3, r3, r4
    str r3, [r9, #16]
    add r3, r6, #2
    movw r6, #39321
    cmp r7, r5
    movt r6, #39321
    smmul r3, r3, r6
    rsb r6, r0, r0, lsl #4
    sub r6, r8, r6, lsl #2
    str r6, [r9]
    asr r6, r1, #5
    add r1, r6, r1, lsr #31
    rsb r1, r1, r1, lsl #4
    sub r0, r0, r1, lsl #2
    str r0, [r9, #4]
    asr r0, r3, #1
    add r0, r0, r3, lsr #31
    add r0, r7, r0
    add r0, r0, #1
    str r0, [r9, #12]
    bgt .l446_1
    add r0, r7, #59
    tst r10, #3
    bne .l446_2
    movw r1, #47184
    movw r2, #23593
    movt r1, #1310
    movt r2, #49807
    mla r1, r10, r2, r1
    movw r2, #23592
    movt r2, #655
    mov r3, #0
    ror r1, r1, #2
    cmp r1, r2
    and r1, r10, #12
    movwhi r3, #1
    clz r1, r1
    lsr r1, r1, #5
    orr r11, r3, r1
.l446_2:
    add r0, r0, r11
    b .l446_3
.l446_0:
    movw r0, :lower16:__lasm_errno
    mov r1, #75
    movt r0, :upper16:__lasm_errno
    mov r9, #0
    str r1, [r0]
    b .l446_4
.l446_1:
    sub r0, r7, r2
.l446_3:
    mov r1, #0
    strd r0, r1, [r9, #28]
.l446_4:
    mov r0, r9
    add sp, sp, #4
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}

__lasm_zone_time:
    push {r4, r5, r6, r7, r8, lr}
    ldr r3, [r0]
    movw lr, #34953
    mov r1, #0
    mov r4, #3600
    movt lr, #34952
    mov r8, #1073741824
    ldrb r12, [r3]
    cmp r12, #45
    cmpne r12, #43
    addeq r3, r3, #1
    streq r3, [r0]
.l447_0:
    ldrb r2, [r3]
    cmp r4, #3600
    mov r5, #59
    sub r6, r2, #58
    movweq r5, #167
    cmn r6, #10
    blo .l447_1
    add r3, r3, #1
    mov r6, #0
.l447_2:
    str r3, [r0]
    add r6, r6, r6, lsl #2
    ldrb r2, [r3, #-1]
    ldrb r7, [r3]
    add r3, r3, #1
    add r2, r2, r6, lsl #1
    sub r6, r2, #48
    sub r2, r7, #48
    cmp r2, #9
    bhi .l447_3
    cmp r6, r5
    ble .l447_2
.l447_3:
    cmp r6, r5
    bhi .l447_1
    mla r1, r6, r4, r1
    cmp r4, #1
    beq .l447_4
    cmp r7, #58
    bne .l447_4
    smmla r2, r4, lr, r4
    add r4, r4, #59
    cmp r4, #118
    str r3, [r0]
    asr r5, r2, #5
    add r2, r5, r2, lsr #31
    mov r4, r2
    bhi .l447_0
.l447_4:
    cmp r12, #45
    rsbeq r1, r1, #0
    mov r8, r1
.l447_1:
    mov r0, r8
    pop {r4, r5, r6, r7, r8, pc}

__lasm_zone_read:
    push {r4, r5, r6, r7, r11, lr}
    sub sp, sp, #16
    mov r7, r1
    mov r1, #0
    str r1, [r7, #32]
    movw r3, :lower16:.l448_0
    str r1, [r7, #36]
    movt r3, :upper16:.l448_0
    str r1, [r7, #40]
    mov r5, r7
    ldrb r2, [r0]
    cmp r2, #58
    ldrbeq r2, [r0, #1]!
    strb r1, [r7]
    cmp r2, #0
    strb r1, [r5, #16]!
    movne r3, r0
    mov r0, r3
    str r3, [sp, #4]
    ldrb r2, [r0], #1
    cmp r2, #60
    movne r0, r3
.l448_1:
    ldrb r3, [r0]
    uxtb r6, r3
    orr r4, r6, #32
    sub r4, r4, #97
    cmp r4, #26
    blo .l448_2
    cmp r2, #60
    bne .l448_3
    sub r4, r6, #48
    cmp r4, #10
    blo .l448_2
    cmp r6, #45
    cmpne r6, #43
    bne .l448_4
.l448_2:
    cmp r1, #14
    add r0, r0, #1
    strble r3, [r7, r1]
    addle r1, r1, #1
    b .l448_1
.l448_3:
    cmp r1, #2
    bgt .l448_5
.l448_6:
    mov r0, #0
    strb r0, [r7]
    b .l448_7
.l448_4:
    cmp r1, #3
    blt .l448_6
    cmp r6, #62
    bne .l448_6
    add r0, r0, #1
.l448_5:
    str r0, [sp, #4]
    add r0, sp, #4
    mov r6, #0
    strb r6, [r7, r1]
    bl __lasm_zone_time
    cmp r0, #1073741824
    beq .l448_7
    ldr r2, [sp, #4]
    rsb r0, r0, #0
    str r0, [r7, #32]
    str r0, [r7, #36]
    mov r0, r2
    ldrb r1, [r0], #1
    cmp r1, #60
    movne r0, r2
.l448_8:
    ldrb r2, [r0]
    uxtb r3, r2
    orr r4, r3, #32
    sub r4, r4, #97
    cmp r4, #26
    blo .l448_9
    cmp r1, #60
    bne .l448_10
    sub r4, r3, #48
    cmp r4, #10
    blo .l448_9
    cmp r3, #45
    cmpne r3, #43
    bne .l448_11
.l448_9:
    cmp r6, #14
    add r0, r0, #1
    strble r2, [r5, r6]
    addle r6, r6, #1
    b .l448_8
.l448_10:
    cmp r6, #2
    bgt .l448_12
.l448_13:
    mov r0, #0
    strb r0, [r5]
.l448_14:
    mov r1, r7
    ldrb r2, [r1, r0]!
    add r0, r0, #1
    cmp r0, #16
    strb r2, [r1, #16]
    bne .l448_14
    b .l448_7
.l448_11:
    cmp r6, #3
    blt .l448_13
    cmp r3, #62
    bne .l448_13
    add r0, r0, #1
.l448_12:
    mov r1, #0
    str r0, [sp, #4]
    strb r1, [r5, r6]
    ldr r1, [r7, #32]
    add r1, r1, #3600
    str r1, [r7, #36]
    ldrb r0, [r0]
    cmp r0, #0
    cmpne r0, #44
    bne .l448_15
.l448_16:
    ldr r2, [sp, #4]
    mov r0, #1
    str r0, [r7, #40]
    ldrb r0, [r2]
    cmp r0, #0
    beq .l448_17
    cmp r0, #44
    bne .l448_17
    movw r0, #7200
    mov r12, #0
    str r0, [r7, #52]
    mov r1, r2
    strb r12, [r7, #44]
    ldrb r0, [r1, #1]!
    cmp r0, #74
    beq .l448_18
    cmp r0, #77
    bne .l448_19
    mov r0, #77
    mov r1, r2
    strb r0, [r7, #44]
    mvn r0, #0
    ldrb r3, [r1, #2]!
    sub r6, r3, #58
    cmn r6, #10
    blo .l448_20
    add r1, r2, #3
    mov r0, #0
.l448_21:
    add r0, r0, r0, lsl #2
    ldrb r2, [r1], #1
    add r0, r3, r0, lsl #1
    sub r3, r2, #48
    sub r0, r0, #48
    cmp r3, #9
    bhi .l448_22
    cmp r0, #13
    mov r3, r2
    blt .l448_21
.l448_22:
    cmp r0, #12
    sub r1, r1, #1
    mvngt r0, #0
.l448_20:
    strh r0, [r7, #46]
    mov r12, r1
    ldrb r2, [r12], #1
    str r12, [sp, #12]
    cmp r2, #46
    bne .l448_17
    ldrb r5, [r12]
    mvn r3, #0
    sub r2, r5, #58
    cmn r2, #10
    blo .l448_23
    add r1, r1, #2
    mov r3, #0
.l448_24:
    add r3, r3, r3, lsl #2
    ldrb r2, [r1], #1
    add r3, r5, r3, lsl #1
    sub r6, r2, #48
    sub r3, r3, #48
    cmp r6, #9
    bhi .l448_25
    cmp r3, #6
    mov r5, r2
    blt .l448_24
.l448_25:
    cmp r3, #5
    sub r12, r1, #1
    mvngt r3, #0
.l448_23:
    add r1, r12, #1
    strh r3, [r7, #48]
    str r1, [sp, #12]
    ldrb r2, [r12]
    cmp r2, #46
    bne .l448_17
    ldrb r6, [r1]
    mvn r2, #0
    sub r5, r6, #58
    cmn r5, #10
    blo .l448_26
    add r1, r12, #2
    mov r2, #0
.l448_27:
    add r2, r2, r2, lsl #2
    ldrb r5, [r1], #1
    add r2, r6, r2, lsl #1
    sub r6, r5, #48
    sub r2, r2, #48
    cmp r6, #9
    bhi .l448_28
    cmp r2, #7
    mov r6, r5
    blt .l448_27
.l448_28:
    cmp r2, #6
    sub r1, r1, #1
    mvngt r2, #0
    str r1, [sp, #12]
.l448_26:
    sxth r0, r0
    cmp r0, #1
    strh r2, [r7, #50]
    blt .l448_17
    sxth r0, r3
    cmp r0, #1
    bge .l448_29
    b .l448_17
.l448_15:
    add r0, sp, #4
    bl __lasm_zone_time
    cmp r0, #1073741824
    rsbne r0, r0, #0
    strne r0, [r7, #36]
    b .l448_16
.l448_18:
    mov r0, #74
    mov r12, #1
    strb r0, [r7, #44]
    ldrb r0, [r2, #2]!
    mov r1, r2
.l448_19:
    sub r3, r0, #58
    movw r2, #65535
    cmn r3, #10
    bhs .l448_30
    strh r2, [r7, #50]
    b .l448_17
.l448_30:
    mov r6, #0
    movw r5, #366
.l448_31:
    add r6, r6, r6, lsl #2
    ldrb r3, [r1, #1]!
    add r0, r0, r6, lsl #1
    sub r6, r0, #48
    sub r0, r3, #48
    cmp r0, #9
    bhi .l448_32
    cmp r6, r5
    mov r0, r3
    blt .l448_31
.l448_32:
    movw r0, #365
    cmp r6, r0
    movle r2, r6
    str r1, [sp, #12]
    uxth r0, r2
    strh r2, [r7, #50]
    clz r0, r0
    lsr r0, r0, #5
    tst r12, r0
    bne .l448_17
.l448_29:
    sxth r0, r2
    cmp r0, #0
    bmi .l448_17
    ldrb r0, [r1]
    cmp r0, #47
    bne .l448_33
    add r0, r1, #1
    str r0, [sp, #12]
    add r0, sp, #12
    bl __lasm_zone_time
    cmp r0, #1073741824
    str r0, [r7, #52]
    beq .l448_17
    ldr r1, [sp, #12]
.l448_33:
    add r3, r1, #1
    str r1, [sp, #4]
    str r3, [sp, #8]
    ldrb r0, [r1]
    cmp r0, #44
    bne .l448_17
    movw r0, #7200
    mov r2, #0
    str r0, [r7, #64]
    strb r2, [r7, #56]
    ldrb r5, [r3]
    cmp r5, #74
    beq .l448_34
    cmp r5, #77
    bne .l448_35
    mov r0, #77
    add r3, r1, #2
    strb r0, [r7, #56]
    movw r0, #65535
    str r3, [sp, #8]
    ldrb r6, [r1, #2]
    sub r2, r6, #58
    cmn r2, #10
    movw r2, #65535
    blo .l448_36
    add r1, r1, #3
    mov r2, #0
.l448_37:
    add r2, r2, r2, lsl #2
    ldrb r3, [r1], #1
    add r2, r6, r2, lsl #1
    sub r6, r3, #48
    sub r2, r2, #48
    cmp r6, #9
    bhi .l448_38
    cmp r2, #13
    mov r6, r3
    blt .l448_37
.l448_38:
    cmp r2, #12
    sub r3, r1, #1
    movgt r2, r0
.l448_36:
    add r12, r3, #1
    strh r2, [r7, #58]
    str r12, [sp, #8]
    ldrb r1, [r3]
    cmp r1, #46
    bne .l448_17
    ldrb r6, [r12]
    movw lr, #65535
    sub r1, r6, #58
    cmn r1, #10
    blo .l448_39
    add r3, r3, #2
    mov lr, #0
.l448_40:
    add r1, lr, lr, lsl #2
    ldrb r5, [r3], #1
    add r1, r6, r1, lsl #1
    sub lr, r1, #48
    sub r1, r5, #48
    cmp r1, #9
    bhi .l448_41
    cmp lr, #6
    mov r6, r5
    blt .l448_40
.l448_41:
    cmp lr, #5
    sub r12, r3, #1
    movgt lr, r0
.l448_39:
    add r3, r12, #1
    strh lr, [r7, #60]
    str r3, [sp, #8]
    ldrb r1, [r12]
    cmp r1, #46
    bne .l448_17
    ldrb r1, [r3]
    sub r4, r1, #58
    cmn r4, #10
    blo .l448_42
    add r3, r12, #2
    mov r6, #0
.l448_43:
    add r6, r6, r6, lsl #2
    ldrb r5, [r3], #1
    add r1, r1, r6, lsl #1
    sub r6, r1, #48
    sub r1, r5, #48
    cmp r1, #9
    bhi .l448_44
    cmp r6, #7
    mov r1, r5
    blt .l448_43
.l448_44:
    sub r3, r3, #1
    cmp r6, #6
    movle r0, r6
    str r3, [sp, #8]
.l448_42:
    sxth r1, r2
    cmp r1, #1
    strh r0, [r7, #62]
    blt .l448_17
    sxth r1, lr
    cmp r1, #1
    bge .l448_45
    b .l448_17
.l448_34:
    mov r0, #74
    add r3, r1, #2
    strb r0, [r7, #56]
    mov r2, #1
    str r3, [sp, #8]
    ldrb r5, [r1, #2]
.l448_35:
    sub r0, r5, #58
    cmn r0, #10
    bhs .l448_46
    mvn r0, #0
    strh r0, [r7, #62]
    b .l448_17
.l448_46:
    mov r0, #0
    movw r1, #366
.l448_47:
    add r0, r0, r0, lsl #2
    ldrb r6, [r3, #1]!
    add r0, r5, r0, lsl #1
    sub r5, r6, #48
    sub r0, r0, #48
    cmp r5, #9
    bhi .l448_48
    cmp r0, r1
    mov r5, r6
    blt .l448_47
.l448_48:
    movw r1, #365
    cmp r0, r1
    mvngt r0, #0
    str r3, [sp, #8]
    uxth r1, r0
    strh r0, [r7, #62]
    clz r1, r1
    lsr r1, r1, #5
    tst r2, r1
    bne .l448_17
.l448_45:
    sxth r0, r0
    cmp r0, #0
    bmi .l448_17
    ldrb r0, [r3]
    cmp r0, #47
    bne .l448_7
    add r0, r3, #1
    str r0, [sp, #8]
    add r0, sp, #8
    bl __lasm_zone_time
    cmp r0, #1073741824
    str r0, [r7, #64]
    bne .l448_7
.l448_17:
    movw r1, :lower16:__lasm_zone_read.usual
    add r0, r7, #44
    movt r1, :upper16:__lasm_zone_read.usual
    mov r2, r1
    ldm r2, {r3, r5, r6}
    stm r0, {r3, r5, r6}
    add r0, r1, #12
    add r1, r7, #56
    ldm r0, {r2, r3, r7}
    stm r1, {r2, r3, r7}
.l448_7:
    add sp, sp, #16
    pop {r4, r5, r6, r7, r11, pc}
    .section .rodata
.l448_0:
    .asciz "UTC0"
    .balign 4

tzset:
    push {r4, lr}
    movw r0, :lower16:.l449_0
    movt r0, :upper16:.l449_0
    bl getenv
    mov r1, r0
    movw r0, :lower16:.l449_1
    movt r0, :upper16:.l449_1
    cmp r1, #0
    movne r0, r1
    movw r1, :lower16:__lasm_zone_text
    mov r3, #0
    movt r1, :upper16:__lasm_zone_text
.l449_2:
    ldrb r2, [r0, -r3]
    ldrb r4, [r1, -r3]
    cmp r4, r2
    bne .l449_3
    cmp r2, #0
    beq .l449_3
    sub r3, r3, #1
    cmn r3, #63
    bne .l449_2
    ldrb r2, [r0, #63]
    ldrb r4, [r1, #63]
.l449_3:
    cmp r4, r2
    popeq {r4, pc}
.l449_4:
    mov r2, #0
.l449_5:
    ldrb r3, [r0, r2]
    cmp r3, #0
    beq .l449_6
    strb r3, [r1, r2]
    add r2, r2, #1
    cmp r2, #63
    bne .l449_5
    mov r2, #63
.l449_6:
    movw r4, :lower16:__lasm_zone
    mov r3, #0
    movt r4, :upper16:__lasm_zone
    strb r3, [r1, r2]
    mov r1, r4
    bl __lasm_zone_read
    ldrd r0, r1, [r4, #32]
    movw r3, :lower16:timezone
    movt r3, :upper16:timezone
    rsb r2, r0, #0
    subs r0, r0, r1
    movw r1, :lower16:daylight
    movwne r0, #1
    movt r1, :upper16:daylight
    str r2, [r3]
    str r0, [r1]
    pop {r4, pc}
    .section .rodata
.l449_0:
    .asciz "TZ"
.l449_1:
    .zero 1
    .balign 4

__lasm_local:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #20
    mov r8, r2
    mov r4, r1
    mov r11, r0
    bl __lasm_split
    cmp r0, #0
    beq .l450_0
    movw r7, :lower16:__lasm_zone
    mov r10, #0
    movt r7, :upper16:__lasm_zone
    mov r5, #0
    ldr r0, [r7, #40]
    cmp r0, #0
    beq .l450_1
    ldr r0, [r8, #20]
    movw r1, #1899
    movw r9, #34079
    str r4, [sp, #16]
    cmp r0, #70
    movt r9, #20971
    movle r0, #70
    add r1, r0, r1
    movw r5, #1900
    add r4, r0, r5
    umull r2, r3, r1, r9
    str r4, [sp, #12]
    movw lr, #15025
    movt lr, #2
    umull r0, r5, r4, r9
    lsr r2, r3, #7
    movw r3, #65136
    movt r3, #65535
    mla r1, r2, r3, r1
    movw r3, #365
    lsr r0, r5, #7
    mov r5, #400
    mls r9, r0, r5, r4
    movw r4, #31457
    movt r4, #44564
    mul r3, r1, r3
    smmul r0, r1, r4
    asr r6, r3, #31
    umlal r3, r6, r2, lr
    asr r2, r1, #31
    add r2, r1, r2, lsr #30
    adds r1, r3, r2, asr #2
    asr r3, r0, #5
    add r0, r3, r0, lsr #31
    adc r2, r6, r2, asr #31
    adds r1, r1, r0
    adc r0, r2, r0, asr #31
    movw r2, #1734
    movt r2, #65525
    adds r6, r1, r2
    sbc r12, r0, #0
    mov r0, #0
    tst r9, #3
    bne .l450_2
    movw r1, #23593
    uxth r0, r9
    movt r1, #49807
    mov r2, #0
    mul r0, r0, r1
    movw r1, #23592
    movt r1, #655
    ror r0, r0, #2
    cmp r0, r1
    and r0, r9, #12
    movwhi r2, #1
    clz r0, r0
    lsr r0, r0, #5
    orr r0, r0, r2
.l450_2:
    ldrb r1, [r7, #44]
    cmp r1, #77
    beq .l450_3
    ldr r4, [sp, #16]
    cmp r1, #74
    bne .l450_4
    ldrsh r1, [r7, #50]
    mov r2, #0
    rsbs r3, r1, #59
    sbcs r3, r2, r1, asr #31
    movwlt r2, #1
    cmp r0, #0
    movwne r0, #1
    and r0, r0, r2
    adds r2, r6, r1
    adc r1, r12, r1, asr #31
    adds r0, r2, r0
    adc r1, r1, #0
    subs r0, r0, #1
    sbc r1, r1, #0
    b .l450_5
.l450_0:
    mov r10, #0
    b .l450_6
.l450_3:
    ldrh r2, [r7, #46]
    movw r1, #34079
    ldr r3, [sp, #12]
    movt r1, #20971
    stmib sp, {r6, r12}
    sxth r10, r2
    cmp r10, #3
    sublt r3, r3, #1
    umull r6, r5, r3, r1
    mov r1, #153
    mvn r6, #2
    movwlt r6, #9
    sxtah r6, r6, r2
    mul r1, r6, r1
    lsr r6, r5, #7
    movw r5, #65136
    movt r5, #65535
    mla r3, r6, r5, r3
    movw r5, #26215
    add r1, r1, #2
    movt r5, #26214
    smmul r1, r1, r5
    movw r5, #365
    mul r5, r3, r5
    asr r7, r1, #1
    add r1, r7, r1, lsr #31
    asr r7, r1, #31
    umlal r1, r7, r6, lr
    smmul r6, r3, r4
    ldr r4, [sp, #16]
    adds r1, r1, r5
    adc r7, r7, r5, asr #31
    asr r5, r3, #31
    add r3, r3, r5, lsr #30
    adds r1, r1, r3, asr #2
    adc r3, r7, r3, asr #31
    asr r7, r6, #5
    add r7, r7, r6, lsr #31
    adds r1, r1, r7
    adc r3, r3, r7, asr #31
    movw r7, #1428
    movt r7, #65525
    adds r1, r1, r7
    sbc r5, r3, #0
    cmp r2, #2
    bne .l450_7
    orr r6, r0, #28
    b .l450_8
.l450_4:
    ldrsh r1, [r7, #50]
    adds r0, r6, r1
    adc r1, r12, r1, asr #31
    b .l450_5
.l450_7:
    mov r0, #0
    cmp r10, #7
    movwgt r0, #1
    mov r6, #30
    eor r0, r0, r10
    tst r0, #1
    movwne r6, #31
.l450_8:
    adds r0, r1, #4
    mov r10, r1
    adc r1, r5, #0
    mov r2, #7
    mov r3, #0
    bl __aeabi_ldivmod
    movw r7, :lower16:__lasm_zone
    cmp r2, #0
    movt r7, :upper16:__lasm_zone
    addmi r2, r2, #7
    ldrsh r0, [r7, #50]
    movw r1, #9363
    movt r1, #37449
    movw lr, #15025
    sub r0, r0, r2
    ldrsh r2, [r7, #48]
    add r0, r0, #7
    movt lr, #2
    smmla r1, r0, r1, r0
    asr r3, r1, #2
    add r1, r3, r1, lsr #31
    sub r1, r1, r1, lsl #3
    add r0, r0, r1
    rsb r1, r2, r2, lsl #3
    add r0, r1, r0
    sub r1, r0, #7
    cmp r1, r6
    ldmib sp, {r6, r12}
    subge r1, r0, #14
    adds r0, r10, r1
    mov r10, #0
    adc r1, r5, r1, asr #31
.l450_5:
    movw r3, #20864
    movt r3, #1
    umull r0, r2, r0, r3
    mla r1, r1, r3, r2
    ldr r3, [r7, #52]
    ldr r2, [r7, #32]
    adds r0, r0, r3
    adc r1, r1, r3, asr #31
    subs r0, r0, r2
    sbc r5, r1, r2, asr #31
    str r0, [sp, #16]
    mov r0, #0
    tst r9, #3
    bne .l450_9
    movw r1, #23593
    uxth r0, r9
    movt r1, #49807
    mov r2, #0
    mul r0, r0, r1
    movw r1, #23592
    movt r1, #655
    ror r0, r0, #2
    cmp r0, r1
    and r0, r9, #12
    movwhi r2, #1
    clz r0, r0
    lsr r0, r0, #5
    orr r0, r0, r2
.l450_9:
    ldrb r1, [r7, #56]
    cmp r1, #77
    beq .l450_10
    cmp r1, #74
    bne .l450_11
    ldrsh r1, [r7, #62]
    mov r2, #0
    rsbs r3, r1, #59
    sbcs r3, r2, r1, asr #31
    movwlt r2, #1
    cmp r0, #0
    movwne r0, #1
    and r0, r0, r2
    adds r2, r6, r1
    adc r1, r12, r1, asr #31
    adds r0, r2, r0
    adc r1, r1, #0
    subs r0, r0, #1
    sbc r1, r1, #0
    b .l450_12
.l450_10:
    ldrh r2, [r7, #58]
    movw r1, #34079
    ldr r6, [sp, #12]
    movt r1, #20971
    str r5, [sp, #8]
    movw r5, #65136
    sxth r12, r2
    cmp r12, #3
    sublt r6, r6, #1
    movt r5, #65535
    umull r3, r7, r6, r1
    mov r1, #153
    mvn r3, #2
    movwlt r3, #9
    sxtah r3, r3, r2
    mul r1, r3, r1
    lsr r3, r7, #7
    mla r7, r3, r5, r6
    movw r5, #26215
    movt r5, #26214
    add r1, r1, #2
    smmul r1, r1, r5
    movw r5, #365
    mul r5, r7, r5
    asr r6, r1, #1
    add r1, r6, r1, lsr #31
    asr r6, r1, #31
    umlal r1, r6, r3, lr
    movw r3, #31457
    movt r3, #44564
    smmul r3, r7, r3
    adds r1, r1, r5
    adc r6, r6, r5, asr #31
    asr r5, r7, #31
    add r7, r7, r5, lsr #30
    adds r1, r1, r7, asr #2
    adc r7, r6, r7, asr #31
    asr r6, r3, #5
    add r3, r6, r3, lsr #31
    adds r1, r1, r3
    adc r3, r7, r3, asr #31
    movw r7, #1428
    movt r7, #65525
    adds r6, r1, r7
    sbc r5, r3, #0
    cmp r2, #2
    bne .l450_13
    orr r9, r0, #28
    b .l450_14
.l450_11:
    ldrsh r1, [r7, #62]
    adds r0, r6, r1
    adc r1, r12, r1, asr #31
    b .l450_12
.l450_13:
    mov r0, #0
    cmp r12, #7
    movwgt r0, #1
    mov r9, #30
    eor r0, r0, r12
    tst r0, #1
    movwne r9, #31
.l450_14:
    adds r0, r6, #4
    mov r2, #7
    adc r1, r5, #0
    mov r3, #0
    bl __aeabi_ldivmod
    movw r7, :lower16:__lasm_zone
    cmp r2, #0
    movt r7, :upper16:__lasm_zone
    addmi r2, r2, #7
    ldrsh r0, [r7, #62]
    movw r1, #9363
    movt r1, #37449
    sub r0, r0, r2
    ldrsh r2, [r7, #60]
    add r0, r0, #7
    smmla r1, r0, r1, r0
    asr r3, r1, #2
    add r1, r3, r1, lsr #31
    sub r1, r1, r1, lsl #3
    add r0, r0, r1
    rsb r1, r2, r2, lsl #3
    add r0, r1, r0
    sub r1, r0, #7
    cmp r1, r9
    subge r1, r0, #14
    adds r0, r6, r1
    adc r1, r5, r1, asr #31
    ldr r5, [sp, #8]
.l450_12:
    movw r3, #20864
    ldr r6, [sp, #16]
    movt r3, #1
    umull r0, r2, r0, r3
    mla r1, r1, r3, r2
    ldr r3, [r7, #64]
    ldr r2, [r7, #36]
    adds r0, r0, r3
    adc r3, r1, r3, asr #31
    subs r1, r0, r2
    sbc r0, r3, r2, asr #31
    subs r2, r1, r6
    sbcs r2, r0, r5
    bge .l450_15
    subs r3, r11, r6
    mov r2, #0
    sbcs r3, r4, r5
    mov r3, #0
    movwge r3, #1
    subs r1, r11, r1
    sbcs r0, r4, r0
    movwlt r2, #1
    orr r5, r2, r3
    b .l450_1
.l450_15:
    subs r1, r11, r1
    mov r2, #0
    sbcs r0, r4, r0
    mov r0, #0
    movwlt r0, #1
    subs r1, r11, r6
    sbcs r1, r4, r5
    movwge r2, #1
    and r5, r2, r0
.l450_1:
    add r6, r7, r5, lsl #2
    mov r2, r8
    ldr r0, [r6, #32]!
    asr r1, r0, #31
    adds r0, r0, r11
    adc r1, r1, r4
    bl __lasm_split
    cmp r0, #0
    strne r5, [r8, #32]
    movne r10, r8
    ldrne r0, [r6]
    addne r1, r7, r5, lsl #4
    strne r1, [r8, #40]
    strne r0, [r8, #36]
.l450_6:
    mov r0, r10
    add sp, sp, #20
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}

gmtime_r:
    mov r2, r1
    mov r1, #0
    str r1, [r2, #36]
    movw r1, :lower16:.l451_0
    ldr r0, [r0]
    movt r1, :upper16:.l451_0
    str r1, [r2, #40]
    asr r1, r0, #31
    b __lasm_split
    .section .rodata
.l451_0:
    .asciz "GMT"
    .balign 4

localtime_r:
    push {r4, r5, r11, lr}
    mov r4, r1
    mov r5, r0
    bl tzset
    ldr r0, [r5]
    mov r2, r4
    asr r1, r0, #31
    pop {r4, r5, r11, lr}
    b __lasm_local

gmtime:
    movw r2, :lower16:__lasm_date
    mov r1, #0
    movt r2, :upper16:__lasm_date
    str r1, [r2, #36]
    movw r1, :lower16:.l453_0
    ldr r0, [r0]
    movt r1, :upper16:.l453_0
    str r1, [r2, #40]
    asr r1, r0, #31
    b __lasm_split
    .section .rodata
.l453_0:
    .asciz "GMT"
    .balign 4

localtime:
    push {r4, lr}
    mov r4, r0
    bl tzset
    ldr r0, [r4]
    movw r2, :lower16:__lasm_date
    movt r2, :upper16:__lasm_date
    asr r1, r0, #31
    pop {r4, lr}
    b __lasm_local

__lasm_join:
    push {r4, r5, r6, r7, r8, lr}
    mov r4, r0
    ldrd r0, r1, [r0, #16]
    movw r2, #43691
    movt r2, #10922
    smmul r2, r0, r2
    asr r3, r2, #1
    add r2, r3, r2, lsr #31
    add r3, r2, r2, lsl #1
    sub r5, r0, r3, lsl #2
    mov r3, #0
    add r0, r2, r5, asr #31
    asr r2, r1, #31
    adds r1, r1, r0
    adc r0, r2, r0, asr #31
    cmp r5, #0
    addmi r5, r5, #12
    movw r2, #1900
    cmp r5, #2
    movwlt r2, #1899
    adds r6, r1, r2
    adc r2, r0, #0
    movw r0, #399
    subs r0, r6, r0
    sbc r1, r2, #0
    cmp r2, #0
    movpl r1, r2
    movpl r0, r6
    mov r2, #400
    bl __aeabi_ldivmod
    movw r12, #15025
    ldr r7, [r4, #12]
    movt r12, #2
    ldm r4, {r8, lr}
    umull r3, r2, r0, r12
    mla r2, r1, r12, r2
    ldr r12, [r4, #8]
    mov r1, #3600
    adds r3, r7, r3
    asr r7, r7, #31
    adc r2, r7, r2
    movw r7, #65136
    movt r7, #65535
    cmp r5, #2
    mla r0, r0, r7, r6
    movw r6, #65534
    movwlt r6, #10
    add r5, r6, r5
    mov r6, #153
    mul r5, r5, r6
    movw r6, #26215
    add r5, r5, #2
    smulbb r5, r6, r5
    asr r6, r5, #17
    add r5, r6, r5, lsr #31
    adds r3, r3, r5
    movw r6, #31457
    adc r2, r2, r5, asr #31
    movw r5, #365
    mul r5, r0, r5
    movt r6, #44564
    adds r3, r3, r5
    adc r2, r2, r5, asr #31
    asr r5, r0, #31
    add r5, r0, r5, lsr #30
    smmul r0, r0, r6
    mov r6, #60
    adds r3, r3, r5, asr #2
    smull r7, r6, lr, r6
    adc r2, r2, r5, asr #31
    smlal r7, r6, r12, r1
    asr r5, r0, #5
    add r0, r5, r0, lsr #31
    adds r3, r3, r0
    adc r0, r2, r0, asr #31
    movw r2, #20864
    movt r2, #1
    adds r1, r7, r8
    umull r3, r5, r3, r2
    mla r0, r0, r2, r5
    adc r2, r6, r8, asr #31
    adds r1, r3, r1
    adc r0, r0, r2
    movw r2, #19584
    movt r2, #34521
    adds r5, r1, r2
    sbc r6, r0, #14
    mov r2, r4
    mov r0, r5
    mov r1, r6
    bl __lasm_split
    cmp r0, #0
    mvneq r6, #0
    mvneq r5, #0
    mov r0, r5
    mov r1, r6
    pop {r4, r5, r6, r7, r8, pc}

__lasm_join_local:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #44
    mov r8, r0
    bl tzset
    mov r0, r8
    ldr r7, [r8, #32]
    bl __lasm_join
    mov r4, r0
    and r0, r0, r1
    mov r11, r1
    mvn r9, #0
    cmn r0, #1
    bne .l456_0
    ldr r0, [r8]
    cmp r0, #59
    bne .l456_1
.l456_0:
    movw r10, :lower16:__lasm_zone
    cmp r7, #1
    movt r10, :upper16:__lasm_zone
    ldr r0, [r10, #40]
    blt .l456_2
    cmp r0, #0
    bne .l456_2
    ldr r0, [r10, #32]
    subs r1, r4, r0
    sbc r0, r11, r0, asr #31
    subs r5, r1, #3600
    sbc r6, r0, #0
    b .l456_3
.l456_2:
    mov r1, #0
    cmp r7, #0
    movwgt r1, #1
    add r1, r10, r1, lsl #2
    ldr r1, [r1, #32]
    subs r5, r4, r1
    sbc r6, r11, r1, asr #31
    cmn r7, #1
    bgt .l456_3
    cmp r0, #0
    beq .l456_3
    mov r2, sp
    mov r0, r5
    mov r1, r6
    bl __lasm_local
    ldr r0, [sp, #32]
    cmp r0, #0
    beq .l456_3
    ldr r0, [r10, #36]
    mov r2, sp
    subs r4, r4, r0
    sbc r7, r11, r0, asr #31
    mov r0, r4
    mov r1, r7
    bl __lasm_local
    ldr r1, [sp, #32]
    cmp r0, #0
    movwne r0, #1
    cmp r1, #0
    movwne r1, #1
    ands r0, r0, r1
    movne r6, r7
    movne r5, r4
.l456_3:
    mov r0, r5
    mov r1, r6
    mov r2, r8
    bl __lasm_local
    cmp r0, #0
    moveq r6, r9
    moveq r5, r9
.l456_4:
    mov r0, r5
    mov r1, r6
    add sp, sp, #44
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l456_1:
    mvn r5, #0
    mvn r6, #0
    b .l456_4

mktime:
    push {r11, lr}
    bl __lasm_join_local
    teq r1, r0, asr #31
    popeq {r11, pc}
.l457_0:
    movw r0, :lower16:__lasm_errno
    mov r1, #75
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mvn r0, #0
    pop {r11, pc}

timegm:
    push {r11, lr}
    movw r1, :lower16:.l458_0
    mov r2, #0
    movt r1, :upper16:.l458_0
    str r2, [r0, #36]
    str r1, [r0, #40]
    bl __lasm_join
    teq r1, r0, asr #31
    popeq {r11, pc}
.l458_1:
    movw r0, :lower16:__lasm_errno
    mov r1, #75
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mvn r0, #0
    pop {r11, pc}
    .section .rodata
.l458_0:
    .asciz "GMT"
    .balign 4

__lasm_date_text:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #68
    mov r9, r3
    mov r6, r0
    str r2, [sp, #20]
    str r3, [sp, #8]
.l459_0:
    ldrb r0, [r1]
    cmp r0, #37
    beq .l459_1
    cmp r0, #0
    beq .l459_2
    ldrd r2, r3, [r6, #4]
    cmp r3, r2
    bhs .l459_3
    sub r7, r0, #97
    ldr r2, [r6]
    cmp r7, #26
    mov r7, r0
    sublo r7, r7, #32
    cmp r9, #0
    moveq r7, r0
    strb r7, [r2, r3]
    ldr r3, [r6, #8]
.l459_3:
    add r0, r3, #1
    str r0, [r6, #8]
    mov r11, r1
    b .l459_4
.l459_1:
    mov r4, r9
    mov r12, #0
    mov r3, #1
    mov r9, #0
    mov r11, r1
.l459_5:
    add r0, r11, #2
.l459_6:
    add r11, r11, #1
    mov r8, r9
    ldrb r9, [r11]
    cmp r9, #47
    bgt .l459_7
    cmp r9, #43
    cmpne r9, #45
    beq .l459_8
    b .l459_9
.l459_7:
    cmp r9, #48
    cmpne r9, #95
    bne .l459_10
.l459_8:
    add r0, r0, #1
    b .l459_6
.l459_9:
    cmp r9, #35
    bne .l459_11
    mov r12, #1
    mov r3, #0
    b .l459_12
.l459_10:
    cmp r9, #94
    bne .l459_11
    mov r4, #1
.l459_12:
    mov r9, r8
    b .l459_5
.l459_11:
    sub r7, r9, #48
    mov r10, #0
    cmp r7, #9
    str r4, [sp, #12]
    bhi .l459_13
    movw r2, #57600
    movt r2, #1525
.l459_14:
    add r5, r10, r10, lsl #2
    ldrb r7, [r0], #1
    cmp r10, r2
    add r5, r9, r5, lsl #1
    sublt r10, r5, #48
    sub r5, r7, #48
    cmp r5, #10
    mov r9, r7
    blo .l459_14
    sub r11, r0, #1
    mov r9, r7
.l459_13:
    ldr r0, [sp, #20]
    cmp r9, #79
    cmpne r9, #69
    mov r2, #48
    ldrbeq r9, [r11, #1]!
    ldr r7, [r0, #20]
    movw r0, #1900
    adds r4, r7, r0
    mov r0, #1
    asr r5, r7, #31
    adc lr, r5, #0
    str r0, [sp, #16]
    mov r0, #100
    cmp r9, #96
    bgt .l459_15
    cmp r9, #76
    ble .l459_16
    cmp r9, #84
    ble .l459_17
    cmp r9, #87
    bgt .l459_18
    cmp r9, #85
    beq .l459_19
    cmp r9, #86
    beq .l459_20
    cmp r9, #87
    bne .l459_21
    mov r0, #48
    movw r7, #9363
    str r0, [sp, #4]
    movt r7, #37449
    ldr r0, [sp, #20]
    ldrd r0, r1, [r0, #24]
    add r0, r0, #6
    smmla r2, r0, r7, r0
    asr r3, r2, #2
    add r2, r3, r2, lsr #31
    rsb r2, r2, r2, lsl #3
    sub r0, r2, r0
    add r0, r1, r0
    add r0, r0, #7
    smmla r0, r0, r7, r0
    b .l459_22
.l459_15:
    cmp r9, #108
    ble .l459_23
    cmp r9, #115
    ble .l459_24
    cmp r9, #119
    bgt .l459_25
    cmp r9, #116
    beq .l459_26
    mov r0, #48
    cmp r9, #117
    str r0, [sp, #4]
    beq .l459_27
    cmp r9, #119
    bne .l459_21
    ldr r0, [sp, #20]
    ldr r4, [r0, #24]
    b .l459_28
.l459_16:
    cmp r9, #67
    bgt .l459_29
    cmp r9, #64
    ble .l459_30
    cmp r9, #65
    beq .l459_31
    cmp r9, #66
    beq .l459_32
    cmp r9, #67
    bne .l459_21
    mov r0, #48
    mov r1, lr
    str r0, [sp, #4]
    mov r0, r4
    mov r2, #100
    mov r3, #0
    bl __aeabi_ldivmod
    adds r4, r0, r3, asr #31
    asr r2, r3, #31
    adc lr, r2, r1
    b .l459_33
.l459_23:
    cmp r9, #102
    bgt .l459_34
    cmp r9, #98
    ble .l459_35
    cmp r9, #99
    beq .l459_36
    cmp r9, #100
    beq .l459_37
    cmp r9, #101
    bne .l459_21
    ldr r0, [sp, #20]
    ldr r4, [r0, #12]
    mov r0, #32
    str r0, [sp, #4]
    b .l459_38
.l459_29:
    cmp r9, #70
    ble .l459_39
    cmp r9, #71
    beq .l459_20
    cmp r9, #72
    beq .l459_40
    cmp r9, #73
    beq .l459_41
    b .l459_21
.l459_34:
    cmp r9, #105
    ble .l459_42
    cmp r9, #106
    beq .l459_43
    cmp r9, #107
    beq .l459_44
    cmp r9, #108
    bne .l459_21
    mov r2, #32
.l459_41:
    ldr r0, [sp, #20]
    movw r1, #43691
    movt r1, #10922
    str r2, [sp, #4]
    ldr r0, [r0, #8]
    smmul r1, r0, r1
    asr r2, r1, #1
    add r1, r2, r1, lsr #31
    add r1, r1, r1, lsl #1
    sub r4, r0, r1, lsl #2
    cmp r4, #0
    movweq r4, #12
    b .l459_38
.l459_17:
    cmp r9, #81
    ble .l459_45
    cmp r9, #82
    beq .l459_46
    cmp r9, #83
    beq .l459_47
    cmp r9, #84
    beq .l459_48
    b .l459_21
.l459_24:
    cmp r9, #111
    mov r12, #1
    ble .l459_49
    cmp r9, #112
    beq .l459_50
    cmp r9, #114
    beq .l459_51
    cmp r9, #115
    bne .l459_21
    ldr r12, [sp, #20]
    add r0, sp, #24
    mov lr, r6
    mov r1, r0
    ldm r12!, {r2, r3, r4, r5, r7}
    stm r1!, {r2, r3, r4, r5, r7}
    ldm r12, {r2, r3, r4, r5, r6, r7}
    stm r1, {r2, r3, r4, r5, r6, r7}
    mov r6, lr
    bl __lasm_join_local
    mov r4, r0
    mov r0, #32
    mov lr, r1
    str r0, [sp, #4]
    b .l459_33
.l459_18:
    cmp r9, #88
    beq .l459_48
    cmp r9, #89
    str r2, [sp, #4]
    beq .l459_33
    cmp r9, #90
    bne .l459_21
    ldr r1, [sp, #20]
    ands r2, r3, #1
    ldr r7, [sp, #12]
    mov r12, r3
    moveq r7, r2
    movw r2, :lower16:.l459_52
    ldr r1, [r1, #40]
    movt r2, :upper16:.l459_52
    str r7, [sp, #12]
    cmp r1, #0
    moveq r1, r2
    b .l459_53
.l459_25:
    cmp r9, #120
    beq .l459_54
    cmp r9, #121
    beq .l459_55
    cmp r9, #122
    bne .l459_21
    ldr r1, [sp, #20]
    ldr r9, [sp, #8]
    ldr r0, [r1, #32]
    cmp r0, #0
    bmi .l459_4
    ldr r0, [r1, #36]
    movw r2, #34953
    movt r2, #34952
    movw r4, #52429
    cmp r0, #0
    add r5, sp, #24
    mov r1, r0
    movt r4, #52428
    rsbmi r1, r0, #0
    cmp r0, #0
    mov r0, #43
    umull r2, r3, r1, r2
    movwmi r0, #45
    strb r0, [sp, #24]
    lsr r2, r3, #5
    movw r3, #34953
    movt r3, #2184
    umull r3, r7, r2, r3
    movw r3, #46021
    movt r3, #37282
    umull r1, r3, r1, r3
    lsr r1, r7, #1
    lsl r1, r1, #4
    sub r1, r1, r7, lsr #1
    sub r1, r2, r1, lsl #2
    lsr r2, r3, #11
    mov r3, #100
    mla r2, r2, r3, r1
    mvn r1, #3
.l459_56:
    umull r3, r7, r2, r4
    lsr r3, r7, #3
    add r7, r3, r3, lsl #2
    sub r2, r2, r7, lsl #1
    orr r2, r2, #48
    strb r2, [r5, -r1]
    adds r1, r1, #1
    mov r2, r3
    blo .l459_56
    ldr r2, [r6, #4]
    mov r3, #0
    ldr r1, [r6, #8]
    strb r3, [sp, #29]
    cmp r1, r2
    ldrlo r2, [r6]
    strblo r0, [r2, r1]
    ldrlo r1, [r6, #8]
    cmp r8, #95
    add r0, r1, #1
    movne r1, #1
    cmpne r8, #45
    str r0, [r6, #8]
    bne .l459_57
    mov r1, #1
.l459_58:
    ldrb r2, [r5, r1]
    cmp r2, #48
    bne .l459_59
    cmp r8, #95
    bne .l459_60
    ldr r2, [r6, #4]
    cmp r0, r2
    bhs .l459_61
    ldr r2, [r6]
    mov r3, #32
    strb r3, [r2, r0]
    ldr r0, [r6, #8]
.l459_61:
    add r0, r0, #1
    str r0, [r6, #8]
.l459_60:
    add r1, r1, #1
    cmp r1, #4
    bne .l459_58
    mov r1, #4
    b .l459_57
.l459_30:
    cmp r9, #0
    beq .l459_62
    cmp r9, #37
    bne .l459_21
    movw r1, :lower16:.l459_63
    mov r12, #1
    movt r1, :upper16:.l459_63
    b .l459_53
.l459_35:
    cmp r9, #97
    beq .l459_31
    cmp r9, #98
    beq .l459_32
    b .l459_21
.l459_39:
    cmp r9, #68
    beq .l459_54
    cmp r9, #70
    bne .l459_21
    movw r5, :lower16:.l459_64
    movt r5, :upper16:.l459_64
    b .l459_65
.l459_42:
    cmp r9, #103
    beq .l459_20
    cmp r9, #104
    bne .l459_21
.l459_32:
    ldr r1, [sp, #20]
    movw r2, :lower16:__lasm_months
    movt r2, :upper16:__lasm_months
    ldr r1, [r1, #16]
    cmp r1, #12
    b .l459_66
.l459_20:
    mov r0, #48
    movw r2, #9363
    str r0, [sp, #4]
    movt r2, #37449
    ldr r0, [sp, #20]
    ldrd r0, r1, [r0, #24]
    add r0, r0, #6
    smmla r2, r0, r2, r0
    asr r3, r2, #2
    add r2, r3, r2, lsr #31
    rsb r2, r2, r2, lsl #3
    sub r0, r2, r0
    add r0, r1, r0
    str r0, [sp, #16]
    cmn r0, #4
    bgt .l459_67
    movw r0, #1899
    adds r4, r7, r0
    adc r7, r5, #0
    mov r2, #400
    mov r0, r4
    mov r3, #0
    mov r1, r7
    mov r5, #0
    bl __aeabi_ldivmod
    tst r2, #3
    bne .l459_68
    movw r0, #1308
    movw r1, #23593
    mla r0, r2, r1, r0
    uxth r1, r0
    lsr r1, r1, #2
    orr r0, r1, r0, lsl #14
    movw r1, #654
    uxth r0, r0
    cmp r0, r1
    and r1, r2, #12
    mov r0, #0
    clz r1, r1
    movwhi r0, #1
    lsr r1, r1, #5
    orr r5, r0, r1
.l459_68:
    ldr r0, [sp, #16]
    add r0, r0, r5
    add r0, r0, #368
    b .l459_69
.l459_45:
    cmp r9, #77
    beq .l459_70
    cmp r9, #80
    bne .l459_21
    ldr r1, [sp, #20]
    movw r2, :lower16:.l459_71
    movt r2, :upper16:.l459_71
    mov r12, #1
    ldr r1, [r1, #8]
    cmp r1, #11
    movw r1, :lower16:.l459_72
    movt r1, :upper16:.l459_72
    movgt r1, r2
    mov r2, #0
    str r2, [sp, #12]
    b .l459_53
.l459_49:
    cmp r9, #109
    beq .l459_73
    cmp r9, #110
    bne .l459_21
    movw r1, :lower16:.l459_74
    movt r1, :upper16:.l459_74
    b .l459_53
.l459_31:
    ldr r1, [sp, #20]
    movw r2, :lower16:__lasm_days
    movt r2, :upper16:__lasm_days
    ldr r1, [r1, #24]
    cmp r1, #7
.l459_66:
    add r3, r1, r1, lsl #2
    movw r1, :lower16:.l459_75
    movt r1, :upper16:.l459_75
    addlo r1, r2, r3, lsl #1
    ldr r2, [sp, #12]
    orr r2, r2, r12
    str r2, [sp, #12]
    sub r2, r9, #97
    mov r12, #1
    cmp r2, #7
    bhi .l459_53
    mov r3, #1
    mov r7, #131
    tst r7, r3, lsl r2
    movne r0, #3
.l459_53:
    ldr r9, [sp, #8]
    mov r2, #0
.l459_76:
    ldrb r3, [r1, r2]
    cmp r3, #0
    beq .l459_77
    add r2, r2, #1
    cmp r0, r2
    bne .l459_76
    mov r2, r0
.l459_77:
    cmp r10, r2
    ble .l459_78
    cmp r8, #43
    mov r3, #32
    ldr r7, [r6, #8]
    movweq r3, #48
    cmp r8, #48
    sub r0, r10, r2
    moveq r3, r8
.l459_79:
    ldr r5, [r6, #4]
    cmp r7, r5
    ldrlo r5, [r6]
    strblo r3, [r5, r7]
    ldrlo r7, [r6, #8]
    subs r0, r0, #1
    add r7, r7, #1
    str r7, [r6, #8]
    bne .l459_79
.l459_78:
    ldr r4, [sp, #12]
    cmp r2, #0
    beq .l459_4
.l459_80:
    cmp r4, #0
    beq .l459_81
    ldrb r0, [r1]
    sub r3, r0, #97
    cmp r3, #25
    bhi .l459_81
    sub r0, r0, #32
    b .l459_82
.l459_81:
    ldrb r3, [r1]
    sub r0, r3, #91
    cmn r0, #26
    mov r0, r3
    orrhs r0, r0, #32
    tst r12, #1
    movne r0, r3
.l459_82:
    ldr r8, [r6, #4]
    add r1, r1, #1
    ldr r3, [r6, #8]
    cmp r3, r8
    ldrlo r7, [r6]
    strblo r0, [r7, r3]
    ldrlo r3, [r6, #8]
    subs r2, r2, #1
    add r0, r3, #1
    str r0, [r6, #8]
    bne .l459_80
    b .l459_4
.l459_48:
    movw r5, :lower16:.l459_83
    movt r5, :upper16:.l459_83
    b .l459_65
.l459_54:
    movw r5, :lower16:.l459_84
    movt r5, :upper16:.l459_84
    b .l459_65
.l459_67:
    mov r0, r4
    mov r1, lr
    mov r2, #400
    mov r3, #0
    str r4, [sp]
    str lr, [sp, #12]
    bl __aeabi_ldivmod
    mov r1, #0
    tst r2, #3
    bne .l459_85
    movw r0, #1308
    movw r1, #23593
    mla r0, r2, r1, r0
    uxth r1, r0
    lsr r1, r1, #2
    orr r0, r1, r0, lsl #14
    movw r1, #654
    uxth r0, r0
    cmp r0, r1
    and r1, r2, #12
    mov r0, #0
    clz r1, r1
    movwhi r0, #1
    lsr r1, r1, #5
    orr r1, r0, r1
.l459_85:
    movw r0, #1901
    adds r4, r7, r0
    movw r0, #362
    adc r7, r5, #0
    orr r0, r1, r0
    ldr r1, [sp, #16]
    cmp r1, r0
    ldr r0, [sp]
    movlt r4, r0
    ldr r0, [sp, #12]
    movlt r7, r0
    mov r0, #0
    addlt r0, r1, #3
.l459_69:
    cmp r9, #71
    beq .l459_86
    cmp r9, #86
    bne .l459_87
    movw r1, #9363
    movt r1, #37449
    smmla r0, r0, r1, r0
    asr r1, r0, #2
    add r0, r1, r0, lsr #31
    add r4, r0, #1
    asr lr, r4, #31
    b .l459_88
.l459_36:
    movw r5, :lower16:.l459_89
    movt r5, :upper16:.l459_89
    b .l459_65
.l459_43:
    mov r0, #48
    str r0, [sp, #4]
    ldr r0, [sp, #20]
    ldr r0, [r0, #28]
    add r4, r0, #1
    mov r0, #3
    asr lr, r4, #31
    b .l459_90
.l459_86:
    mov lr, r7
    b .l459_88
.l459_46:
    movw r5, :lower16:.l459_91
    movt r5, :upper16:.l459_91
    b .l459_65
.l459_50:
    ldr r1, [sp, #20]
    movw r7, :lower16:.l459_92
    movt r7, :upper16:.l459_92
    ldr r2, [r1, #8]
    ands r1, r3, #1
    movw r3, :lower16:.l459_71
    movw r1, :lower16:.l459_93
    movt r3, :upper16:.l459_71
    movt r1, :upper16:.l459_93
    movne r3, r1
    movw r1, :lower16:.l459_72
    movt r1, :upper16:.l459_72
    movne r1, r7
    cmp r2, #11
    movgt r1, r3
    b .l459_53
.l459_37:
    mov r0, #48
    str r0, [sp, #4]
    ldr r0, [sp, #20]
    ldr r4, [r0, #12]
    b .l459_38
.l459_40:
    mov r0, #48
    b .l459_94
.l459_44:
    mov r0, #32
.l459_94:
    str r0, [sp, #4]
    ldr r0, [sp, #20]
    ldr r4, [r0, #8]
    b .l459_38
.l459_19:
    mov r0, #48
    str r0, [sp, #4]
    ldr r0, [sp, #20]
    ldrd r0, r1, [r0, #24]
    sub r0, r1, r0
    movw r1, #9363
    add r0, r0, #7
    movt r1, #37449
    smmla r0, r0, r1, r0
.l459_22:
    asr r1, r0, #2
    add r4, r1, r0, lsr #31
    b .l459_38
.l459_26:
    movw r1, :lower16:.l459_95
    mov r12, #1
    movt r1, :upper16:.l459_95
    b .l459_53
.l459_62:
    sub r11, r11, #1
.l459_21:
    ldr r9, [sp, #8]
    cmp r1, r11
    bhi .l459_4
    ldr r0, [r6, #8]
.l459_96:
    ldr r2, [r6, #4]
    cmp r0, r2
    bhs .l459_97
    ldr r2, [r6]
    ldrb r3, [r1]
    strb r3, [r2, r0]
    ldr r0, [r6, #8]
.l459_97:
    add r0, r0, #1
    add r1, r1, #1
    cmp r1, r11
    str r0, [r6, #8]
    bls .l459_96
    b .l459_4
.l459_47:
    mov r0, #48
    str r0, [sp, #4]
    ldr r0, [sp, #20]
    ldr r4, [r0]
    b .l459_38
.l459_51:
    movw r5, :lower16:.l459_98
    movt r5, :upper16:.l459_98
.l459_65:
    ldr r2, [sp, #20]
    add r0, sp, #24
    mov r1, #0
    cmp r10, #0
    str r1, [sp, #32]
    str r1, [sp, #28]
    str r1, [sp, #24]
    beq .l459_99
    ldr r3, [sp, #12]
    mov r1, r5
    bl __lasm_date_text
    ldr r0, [sp, #32]
    ldr r2, [sp, #20]
    sub r3, r10, r0
    cmp r3, #1
    blt .l459_99
    cmp r8, #43
    mov r0, #32
    ldr r1, [r6, #8]
    movweq r0, #48
    cmp r8, #48
    add r7, r3, #1
    moveq r0, r8
.l459_100:
    ldr r3, [r6, #4]
    sub r7, r7, #1
    cmp r1, r3
    ldrlo r3, [r6]
    strblo r0, [r3, r1]
    ldrlo r1, [r6, #8]
    cmp r7, #1
    add r1, r1, #1
    str r1, [r6, #8]
    bgt .l459_100
.l459_99:
    ldr r3, [sp, #12]
    mov r0, r6
    mov r1, r5
    bl __lasm_date_text
    ldr r9, [sp, #8]
    b .l459_4
.l459_27:
    ldr r0, [sp, #20]
    movw r1, #9363
    movt r1, #37449
    ldr r0, [r0, #24]
    add r0, r0, #6
    smmla r1, r0, r1, r0
    asr r2, r1, #2
    add r1, r2, r1, lsr #31
    sub r1, r1, r1, lsl #3
    add r0, r0, r1
    add r4, r0, #1
.l459_28:
    asr lr, r4, #31
    b .l459_33
.l459_55:
    mov r0, #48
    mov r1, lr
    str r0, [sp, #4]
    mov r0, r4
    mov r2, #100
    mov r3, #0
    bl __aeabi_ldivmod
    adds r4, r2, #100
    mvn r0, #100
    adc lr, r3, #0
    subs r0, r0, r2
    mvn r0, #0
    sbcs r0, r0, r3
    mov r0, #0
    movwlo r0, #1
    cmp r0, #0
    moveq lr, r3
    moveq r4, r2
    b .l459_101
.l459_70:
    mov r0, #48
    str r0, [sp, #4]
    ldr r0, [sp, #20]
    ldr r4, [r0, #4]
    b .l459_38
.l459_73:
    mov r0, #48
    str r0, [sp, #4]
    ldr r0, [sp, #20]
    ldr r0, [r0, #16]
    add r4, r0, #1
.l459_38:
    asr lr, r4, #31
.l459_101:
    mov r0, #2
.l459_90:
    str r0, [sp, #16]
.l459_33:
    eor r0, r4, lr, asr #31
    eor r1, lr, lr, asr #31
    subs r4, r0, lr, asr #31
    add r9, sp, #24
    sbc r7, r1, lr, asr #31
    asr r0, lr, #31
    mov r2, #0
    str lr, [sp, #12]
    str r0, [sp]
.l459_102:
    mov r5, r2
    mov r0, r4
    mov r1, r7
    mov r2, #10
    mov r3, #0
    bl __aeabi_uldivmod
    add r2, r0, r0, lsl #2
    rsbs r3, r4, #9
    rscs r3, r7, #0
    mov r7, r1
    sub r2, r4, r2, lsl #1
    mov r4, r0
    orr r2, r2, #48
    strb r2, [r9, r5]
    add r2, r5, #1
    blo .l459_102
    ldr r1, [sp, #16]
    subs r3, r8, #45
    ldr r7, [sp, #4]
    ldr r0, [r6, #8]
    movne r3, r1
    cmp r10, r3
    movgt r3, r10
    cmp r8, #45
    mov r1, #48
    ldr r12, [sp, #12]
    movweq r1, #32
    cmp r8, #95
    movweq r1, #32
    cmp r8, #0
    moveq r1, r7
    cmn r12, #1
    bgt .l459_103
    cmp r1, #48
    bne .l459_103
    ldr r7, [r6, #4]
    ldr lr, [sp]
    cmp r0, r7
    bhs .l459_104
    ldr r7, [r6]
    mov r4, #45
    strb r4, [r7, r0]
    ldr r0, [r6, #8]
.l459_104:
    ldr r9, [sp, #8]
    add r0, r0, #1
    str r0, [r6, #8]
    b .l459_105
.l459_103:
    ldr r9, [sp, #8]
    ldr lr, [sp]
.l459_105:
    add r7, r3, lr
    sub r2, r7, r2
    cmp r2, #1
    blt .l459_106
    sub r2, lr, r5
    add r7, sp, #24
    add r2, r3, r2
.l459_107:
    ldr r3, [r6, #4]
    sub r2, r2, #1
    cmp r0, r3
    ldrlo r3, [r6]
    strblo r1, [r3, r0]
    ldrlo r0, [r6, #8]
    cmp r2, #1
    add r0, r0, #1
    str r0, [r6, #8]
    bhi .l459_107
    b .l459_108
.l459_106:
    add r7, sp, #24
.l459_108:
    cmn r12, #1
    bgt .l459_109
    cmp r1, #48
    beq .l459_109
    ldr r1, [r6, #4]
    cmp r0, r1
    bhs .l459_110
    ldr r1, [r6]
    mov r2, #45
    strb r2, [r1, r0]
    ldr r0, [r6, #8]
.l459_110:
    add r0, r0, #1
    str r0, [r6, #8]
.l459_109:
    rsb r1, r5, #0
.l459_111:
    ldr r2, [r6, #4]
    cmp r0, r2
    bhs .l459_112
    ldr r2, [r6]
    ldrb r3, [r7, -r1]
    strb r3, [r2, r0]
    ldr r0, [r6, #8]
.l459_112:
    add r0, r0, #1
    add r1, r1, #1
    cmp r1, #1
    str r0, [r6, #8]
    bne .l459_111
.l459_4:
    add r1, r11, #1
    b .l459_0
.l459_87:
    mov r0, r4
    mov r1, r7
    mov r2, #100
    mov r3, #0
    bl __aeabi_ldivmod
    adds r4, r2, #100
    mvn r0, #100
    adc lr, r3, #0
    subs r0, r0, r2
    mvn r0, #0
    sbcs r0, r0, r3
    mov r0, #0
    movwlo r0, #1
    cmp r0, #0
    moveq lr, r3
    moveq r4, r2
.l459_88:
    cmp r9, #71
    mov r0, #2
    movweq r0, #1
    b .l459_90
.l459_59:
    cmp r1, #4
    bhi .l459_4
.l459_57:
    ldr r2, [r6, #4]
    cmp r0, r2
    bhs .l459_113
    ldr r2, [r6]
    ldrb r3, [r5, r1]
    strb r3, [r2, r0]
    ldr r0, [r6, #8]
.l459_113:
    add r0, r0, #1
    add r1, r1, #1
    cmp r1, #5
    str r0, [r6, #8]
    bne .l459_57
    b .l459_4
.l459_2:
    add sp, sp, #68
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
    .section .rodata
.l459_52:
    .zero 1
.l459_63:
    .asciz "%"
.l459_64:
    .asciz "%Y-%m-%d"
.l459_71:
    .asciz "pm"
.l459_72:
    .asciz "am"
.l459_74:
    .asciz "\n"
.l459_75:
    .asciz "?"
.l459_83:
    .asciz "%H:%M:%S"
.l459_84:
    .asciz "%m/%d/%y"
.l459_89:
    .asciz "%a %b %e %H:%M:%S %Y"
.l459_91:
    .asciz "%H:%M"
.l459_92:
    .asciz "AM"
.l459_93:
    .asciz "PM"
.l459_95:
    .asciz "\t"
.l459_98:
    .asciz "%I:%M:%S %p"
    .balign 4

strftime:
    push {r4, r5, r6, r7, r8, lr}
    sub sp, sp, #16
    mov r5, #0
    mov r8, r3
    mov r7, r2
    mov r6, r1
    mov r4, r0
    stmib sp, {r0, r1, r5}
    bl tzset
    add r0, sp, #4
    mov r1, r7
    mov r2, r8
    mov r3, #0
    bl __lasm_date_text
    ldr r0, [sp, #12]
    cmp r0, r6
    movlo r1, #0
    movlo r5, r0
    strblo r1, [r4, r0]
    mov r0, r5
    add sp, sp, #16
    pop {r4, r5, r6, r7, r8, pc}

asctime_r:
    push {r4, lr}
    movw r2, :lower16:.l461_0
    mov r3, r0
    mov r4, r1
    mov r0, r1
    movt r2, :upper16:.l461_0
    mov r1, #26
    bl strftime
    mov r0, r4
    pop {r4, pc}
    .section .rodata
.l461_0:
    .asciz "%a %b %e %H:%M:%S %Y\n"
    .balign 4

asctime:
    push {r4, lr}
    movw r4, :lower16:__lasm_date_line
    movw r2, :lower16:.l462_0
    movt r4, :upper16:__lasm_date_line
    mov r3, r0
    movt r2, :upper16:.l462_0
    mov r0, r4
    mov r1, #26
    bl strftime
    mov r0, r4
    pop {r4, pc}
    .section .rodata
.l462_0:
    .asciz "%a %b %e %H:%M:%S %Y\n"
    .balign 4

ctime_r:
    push {r4, r5, r11, lr}
    sub sp, sp, #48
    mov r4, r1
    mov r5, r0
    bl tzset
    ldr r0, [r5]
    add r2, sp, #4
    asr r1, r0, #31
    bl __lasm_local
    cmp r0, #0
    beq .l463_0
    movw r2, :lower16:.l463_1
    add r3, sp, #4
    movt r2, :upper16:.l463_1
    mov r0, r4
    mov r1, #26
    bl strftime
    b .l463_2
.l463_0:
    mov r4, #0
.l463_2:
    mov r0, r4
    add sp, sp, #48
    pop {r4, r5, r11, pc}
    .section .rodata
.l463_1:
    .asciz "%a %b %e %H:%M:%S %Y\n"
    .balign 4

ctime:
    movw r1, :lower16:__lasm_date_line
    movt r1, :upper16:__lasm_date_line
    b ctime_r

__gmtime64_r:
    push {r4, lr}
    mov r2, r1
    movw r1, :lower16:.l465_0
    mov r4, #0
    movt r1, :upper16:.l465_0
    str r4, [r2, #36]
    ldm r0, {r0, r3}
    str r1, [r2, #40]
    mov r1, r3
    pop {r4, lr}
    b __lasm_split
    .section .rodata
.l465_0:
    .asciz "GMT"
    .balign 4

__localtime64_r:
    push {r4, r5, r11, lr}
    mov r4, r1
    mov r5, r0
    bl tzset
    ldrd r0, r1, [r5]
    mov r2, r4
    pop {r4, r5, r11, lr}
    b __lasm_local

__gmtime64:
    push {r4, lr}
    movw r2, :lower16:__lasm_date
    movw r1, :lower16:.l467_0
    movt r2, :upper16:__lasm_date
    mov r4, #0
    movt r1, :upper16:.l467_0
    str r4, [r2, #36]
    ldm r0, {r0, r3}
    str r1, [r2, #40]
    mov r1, r3
    pop {r4, lr}
    b __lasm_split
    .section .rodata
.l467_0:
    .asciz "GMT"
    .balign 4

__localtime64:
    push {r4, lr}
    mov r4, r0
    bl tzset
    movw r2, :lower16:__lasm_date
    ldrd r0, r1, [r4]
    movt r2, :upper16:__lasm_date
    pop {r4, lr}
    b __lasm_local

__mktime64:
    b __lasm_join_local

__timegm64:
    movw r1, :lower16:.l470_0
    mov r2, #0
    movt r1, :upper16:.l470_0
    str r2, [r0, #36]
    str r1, [r0, #40]
    b __lasm_join
    .section .rodata
.l470_0:
    .asciz "GMT"
    .balign 4

__ctime64_r:
    push {r4, r5, r11, lr}
    sub sp, sp, #48
    mov r4, r1
    mov r5, r0
    bl tzset
    ldrd r0, r1, [r5]
    add r2, sp, #4
    bl __lasm_local
    cmp r0, #0
    beq .l471_0
    movw r2, :lower16:.l471_1
    add r3, sp, #4
    movt r2, :upper16:.l471_1
    mov r0, r4
    mov r1, #26
    bl strftime
    b .l471_2
.l471_0:
    mov r4, #0
.l471_2:
    mov r0, r4
    add sp, sp, #48
    pop {r4, r5, r11, pc}
    .section .rodata
.l471_1:
    .asciz "%a %b %e %H:%M:%S %Y\n"
    .balign 4

__ctime64:
    movw r1, :lower16:__lasm_date_line
    movt r1, :upper16:__lasm_date_line
    b __ctime64_r

__lasm_zone:
    .asciz "UTC\000\000\000\000\000\000\000\000\000\000\000\000"
    .asciz "UTC\000\000\000\000\000\000\000\000\000\000\000\000"
    .zero 8
    .long 0
    .zero 24
    .balign 4

tzname:
    .long __lasm_zone, __lasm_zone+16
    .balign 4

__lasm_zone_read.usual:
    .byte 77
    .zero 1
    .short 3, 2, 0
    .long 7200
    .byte 77
    .zero 1
    .short 11, 1, 0
    .long 7200
    .balign 4

__lasm_zone_text:
    .zero 64
    .balign 4

timezone:
    .long 0
    .balign 4

daylight:
    .long 0
    .balign 4

__lasm_date:
    .zero 44
    .balign 4

__lasm_days:
    .asciz "Sunday\000\000\000"
    .asciz "Monday\000\000\000"
    .asciz "Tuesday\000\000"
    .asciz "Wednesday"
    .asciz "Thursday\000"
    .asciz "Friday\000\000\000"
    .asciz "Saturday\000"
    .balign 4

__lasm_months:
    .asciz "January\000\000"
    .asciz "February\000"
    .asciz "March\000\000\000\000"
    .asciz "April\000\000\000\000"
    .asciz "May\000\000\000\000\000\000"
    .asciz "June\000\000\000\000\000"
    .asciz "July\000\000\000\000\000"
    .asciz "August\000\000\000"
    .asciz "September"
    .asciz "October\000\000"
    .asciz "November\000"
    .asciz "December\000"
    .balign 4

__lasm_date_line:
    .zero 32
    .balign 4

scalbn:
    cmp r0, #1024
    blt .l483_0
    movw r1, #0
    mov r2, #0
    movt r1, #32736
    vmov d16, r2, r1
    movw r1, #2046
    cmp r0, r1
    movlt r1, r0
    movw r0, #1023
    sub r1, r1, r0
    vmul.f64 d0, d0, d16
    movwhi r1, #1023
    b .l483_1
.l483_0:
    movw r1, #64514
    movt r1, #65535
    cmp r0, r1
    bge .l483_2
    mov r2, #56623104
    mov r3, #0
    vmov d16, r3, r2
    movw r2, #63544
    movt r2, #65535
    cmp r0, r2
    vmul.f64 d0, d0, d16
    bhi .l483_3
    vmul.f64 d0, d0, d16
    cmn r0, #2960
    movw r2, #1938
    addhs r1, r0, r2
    b .l483_1
.l483_2:
    mov r1, r0
    b .l483_1
.l483_3:
    movw r1, #969
    add r1, r0, r1
.l483_1:
    movw r0, #1023
    add r0, r1, r0
    mov r1, #0
    lsl r0, r0, #20
    vmov d16, r1, r0
    vmul.f64 d0, d0, d16
    bx lr

scalbn.soft:
    vmov d16, r0, r1
    cmp r2, #1024
    blt .l484_0
    movw r0, #0
    mov r1, #0
    movt r0, #32736
    vmov d17, r1, r0
    movw r0, #2046
    cmp r2, r0
    movw r1, #1023
    movlt r0, r2
    vmul.f64 d16, d16, d17
    sub r0, r0, r1
    movwhi r0, #1023
    b .l484_1
.l484_0:
    movw r0, #64514
    movt r0, #65535
    cmp r2, r0
    bge .l484_2
    mov r1, #56623104
    mov r3, #0
    vmov d17, r3, r1
    movw r1, #63544
    movt r1, #65535
    cmp r2, r1
    vmul.f64 d16, d16, d17
    bhi .l484_3
    vmul.f64 d16, d16, d17
    cmn r2, #2960
    movw r1, #1938
    addhs r0, r2, r1
    b .l484_1
.l484_2:
    mov r0, r2
    b .l484_1
.l484_3:
    movw r0, #969
    add r0, r2, r0
.l484_1:
    movw r1, #1023
    add r0, r0, r1
    mov r1, #0
    lsl r0, r0, #20
    vmov d17, r1, r0
    vmul.f64 d16, d16, d17
    vmov r0, r1, d16
    bx lr

ldexp:
    b scalbn

scalbln:
    movw r2, #55537
    movw r1, #9999
    movt r2, #65535
    cmp r0, r2
    movle r0, r2
    cmp r0, r1
    movge r0, r1
    b scalbn

scalbln.soft:
    movw r3, #55537
    movt r3, #65535
    cmp r2, r3
    movle r2, r3
    movw r3, #9999
    cmp r2, r3
    movge r2, r3
    b scalbn

scalbnf:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl scalbn
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

scalbnf.soft:
    push {r11, lr}
    vmov s0, r0
    mov r2, r1
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl scalbn
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

ldexpf:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl scalbn
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

ldexpf.soft:
    push {r11, lr}
    vmov s0, r0
    mov r2, r1
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl scalbn
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

__lasm_exp:
    vcmp.f64 d0, d0
    vmrs APSR_nzcv, fpscr
    bxvs lr
.l492_0:
    movw r1, #12288
    mov r0, #0
    movt r1, #16518
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l492_1
    movw r1, #0
    movt r1, #32752
    vmov d0, r0, r1
    bx lr
.l492_1:
    movw r1, #20480
    movt r1, #49287
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    vmovmi d0, r0, r0
    bxmi lr
.l492_2:
    vmov.f64 d16, #5.000000e-01
    movw r0, #5447
    movw r1, #33534
    movt r0, #16455
    movt r1, #25899
    movw r2, #40986
    movt r2, #6657
    vmov.f64 d18, d16
    vmov d17, r1, r0
    movw r0, #11842
    movw r1, #0
    movt r0, #49046
    vmla.f64 d18, d0, d17
    movt r1, #65248
    vmov d17, r1, r0
    vrintm.f64 d19, d18
    movw r0, #14831
    movw r1, #0
    vmla.f64 d0, d19, d17
    movt r0, #48538
    movt r1, #13664
    vmov d17, r1, r0
    movw r0, #15478
    movw r1, #32351
    movt r0, #48025
    vmul.f64 d17, d19, d17
    movt r1, #29440
    vadd.f64 d20, d17, d0
    vsub.f64 d21, d20, d0
    vsub.f64 d23, d20, d21
    vmov d22, r1, r0
    movw r1, #416
    vsub.f64 d17, d17, d21
    movt r1, #16170
    movw r0, #49516
    movt r0, #16214
    vmla.f64 d1, d19, d22
    vsub.f64 d19, d0, d23
    vcvtm.s32.f64 s0, d18
    vadd.f64 d17, d17, d19
    vadd.f64 d17, d1, d17
    vadd.f64 d19, d20, d17
    vmov d21, r2, r1
    movw r1, #27671
    movt r1, #5825
    vsub.f64 d20, d20, d19
    mov r2, #33554432
    vmov d22, r1, r0
    movw r0, #4369
    movw r1, #4369
    vmla.f64 d22, d19, d21
    movt r0, #16257
    movt r1, #4369
    vmov d21, r1, r0
    movw r0, #21845
    movw r1, #21845
    vmla.f64 d21, d19, d22
    movt r0, #16293
    movt r1, #21845
    vmov d22, r1, r0
    movw r0, #21845
    movt r0, #16325
    vmla.f64 d22, d19, d21
    vmov d21, r1, r0
    movw r0, #0
    vmla.f64 d21, d19, d22
    movt r0, #16800
    movw r1, :lower16:__lasm_exp_table
    movt r1, :upper16:__lasm_exp_table
    vmov.f64 d22, d16
    vmla.f64 d22, d19, d21
    vmul.f64 d21, d19, d19
    vadd.f64 d17, d17, d20
    vmla.f64 d17, d21, d22
    vmov d20, r2, r0
    vmov r0, s0
    vadd.f64 d22, d19, d17
    vsub.f64 d19, d19, d22
    and r2, r0, #31
    vadd.f64 d19, d17, d19
    asr r0, r0, #5
    add r1, r1, r2, lsl #4
    vldr d18, [r1]
    vldr d21, [r1, #8]
    movw r1, #64514
    vmul.f64 d23, d18, d20
    movt r1, #65535
    cmp r0, r1
    vmul.f64 d20, d22, d20
    vsub.f64 d24, d23, d18
    vsub.f64 d25, d20, d22
    vmul.f64 d26, d22, d18
    vsub.f64 d20, d20, d25
    vsub.f64 d23, d23, d24
    vmov.f64 d24, d26
    vnmls.f64 d24, d20, d23
    vsub.f64 d25, d22, d20
    vmla.f64 d24, d25, d23
    vsub.f64 d23, d18, d23
    vmla.f64 d24, d20, d23
    vmul.f64 d20, d22, d21
    vmla.f64 d24, d25, d23
    vmla.f64 d20, d19, d18
    vadd.f64 d17, d18, d26
    vsub.f64 d18, d18, d17
    vadd.f64 d19, d21, d24
    vadd.f64 d18, d26, d18
    vadd.f64 d19, d20, d19
    vadd.f64 d19, d18, d19
    vadd.f64 d0, d17, d19
    bgt .l492_3
    rsb r1, r0, #1
    mov r2, #0
    vsub.f64 d22, d17, d0
    lsl r1, r1, #20
    vmov d18, r2, r1
    movw r1, #0
    movt r1, #15536
    vadd.f64 d19, d19, d22
    vadd.f64 d20, d0, d18
    vsub.f64 d17, d20, d18
    vmov d21, r2, r1
    vsub.f64 d20, d0, d17
    vmul.f64 d18, d18, d21
    vmul.f64 d21, d18, d16
    vadd.f64 d16, d19, d20
    vcmp.f64 d16, d21
    vmrs APSR_nzcv, fpscr
    ble .l492_4
    vadd.f64 d0, d18, d17
    b scalbn
.l492_4:
    vmov.f64 d19, #-5.000000e-01
    vmul.f64 d19, d18, d19
    vcmp.f64 d16, d19
    vmrs APSR_nzcv, fpscr
    bpl .l492_5
    vsub.f64 d0, d17, d18
.l492_3:
    b scalbn
.l492_5:
    vmov.f64 d0, d17
    b scalbn

__lasm_exp.soft:
    vmov d17, r0, r1
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    bvs .l493_0
    movw r1, #12288
    mov r0, #0
    movt r1, #16518
    vmov d16, r0, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    ble .l493_1
    movw r1, #0
    movt r1, #32752
    vmov d17, r0, r1
    b .l493_0
.l493_1:
    movw r1, #20480
    movt r1, #49287
    vmov d16, r0, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bpl .l493_2
    vmov d17, r0, r0
.l493_0:
    vmov r0, r1, d17
    bx lr
.l493_2:
    vmov.f64 d16, #5.000000e-01
    movw r0, #5447
    movw r1, #33534
    movt r0, #16455
    movt r1, #25899
    vmov.f64 d20, d16
    vmov d19, r1, r0
    movw r0, #11842
    movw r1, #0
    movt r0, #49046
    vmla.f64 d20, d17, d19
    movt r1, #65248
    vmov d19, r1, r0
    vrintm.f64 d21, d20
    movw r0, #14831
    movw r1, #0
    vmla.f64 d17, d21, d19
    movt r0, #48538
    movt r1, #13664
    vcvtm.s32.f64 s0, d20
    vmov d19, r1, r0
    movw r0, #15478
    movw r1, #32351
    movt r0, #48025
    vmul.f64 d19, d21, d19
    movt r1, #29440
    vadd.f64 d22, d19, d17
    vsub.f64 d23, d22, d17
    vsub.f64 d25, d22, d23
    vmov d24, r1, r0
    movw r1, #416
    vmov d18, r2, r3
    movw r2, #40986
    vmla.f64 d18, d21, d24
    movt r1, #16170
    movt r2, #6657
    movw r0, #49516
    movt r0, #16214
    vsub.f64 d19, d19, d23
    vsub.f64 d17, d17, d25
    vadd.f64 d17, d19, d17
    vadd.f64 d17, d18, d17
    vadd.f64 d18, d22, d17
    vmov d19, r2, r1
    movw r1, #27671
    movt r1, #5825
    mov r2, #33554432
    vmov d21, r1, r0
    movw r0, #4369
    movw r1, #4369
    vmla.f64 d21, d18, d19
    movt r0, #16257
    movt r1, #4369
    vmov d19, r1, r0
    movw r0, #21845
    movw r1, #21845
    vmla.f64 d19, d18, d21
    movt r0, #16293
    movt r1, #21845
    vmov d21, r1, r0
    movw r0, #21845
    movt r0, #16325
    vmla.f64 d21, d18, d19
    vmov d19, r1, r0
    movw r0, #0
    vmla.f64 d19, d18, d21
    movt r0, #16800
    movw r1, :lower16:__lasm_exp_table
    movt r1, :upper16:__lasm_exp_table
    vmov.f64 d21, d16
    vmla.f64 d21, d18, d19
    vsub.f64 d19, d22, d18
    vmul.f64 d22, d18, d18
    vadd.f64 d17, d17, d19
    vmla.f64 d17, d22, d21
    vmov d19, r2, r0
    vmov r0, s0
    vadd.f64 d22, d18, d17
    vsub.f64 d18, d18, d22
    and r2, r0, #31
    vadd.f64 d17, d17, d18
    add r1, r1, r2, lsl #4
    asr r2, r0, #5
    movw r0, #64514
    movt r0, #65535
    cmp r2, r0
    vldmia r1, {d20, d21}
    vmul.f64 d23, d20, d19
    vmul.f64 d19, d22, d19
    vsub.f64 d24, d23, d20
    vsub.f64 d25, d19, d22
    vmul.f64 d26, d22, d20
    vsub.f64 d19, d19, d25
    vsub.f64 d23, d23, d24
    vmov.f64 d24, d26
    vnmls.f64 d24, d19, d23
    vsub.f64 d25, d22, d19
    vmla.f64 d24, d25, d23
    vsub.f64 d23, d20, d23
    vmla.f64 d24, d19, d23
    vmul.f64 d19, d22, d21
    vmla.f64 d24, d25, d23
    vmla.f64 d19, d17, d20
    vadd.f64 d18, d20, d26
    vsub.f64 d17, d20, d18
    vadd.f64 d20, d21, d24
    vadd.f64 d17, d26, d17
    vadd.f64 d19, d19, d20
    vadd.f64 d20, d17, d19
    vadd.f64 d17, d18, d20
    bgt .l493_3
    rsb r0, r2, #1
    mov r1, #0
    vsub.f64 d23, d18, d17
    lsl r0, r0, #20
    vmov d19, r1, r0
    movw r0, #0
    movt r0, #15536
    vadd.f64 d20, d20, d23
    vadd.f64 d21, d17, d19
    vsub.f64 d18, d21, d19
    vmov d22, r1, r0
    vsub.f64 d17, d17, d18
    vmul.f64 d19, d19, d22
    vmul.f64 d21, d19, d16
    vadd.f64 d16, d20, d17
    vcmp.f64 d16, d21
    vmrs APSR_nzcv, fpscr
    ble .l493_4
    vadd.f64 d17, d19, d18
    b .l493_3
.l493_4:
    vmov.f64 d17, #-5.000000e-01
    vmul.f64 d17, d19, d17
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l493_5
    vsub.f64 d17, d18, d19
    b .l493_3
.l493_5:
    vmov.f64 d17, d18
.l493_3:
    vmov r0, r1, d17
    b scalbn

exp:
    mov r0, #0
    vmov d1, r0, r0
    b __lasm_exp

exp.soft:
    mov r2, #0
    mov r3, #0
    b __lasm_exp

exp2:
    push {r11, lr}
    vpush {d8}
    movw r1, #12288
    mov r0, #0
    movt r1, #16529
    vabs.f64 d17, d0
    vmov d16, r0, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    ble .l496_0
    vmov d1, r0, r0
.l496_1:
    vpop {d8}
    pop {r11, lr}
    b __lasm_exp
.l496_0:
    vrintm.f64 d16, d0
    vcmp.f64 d16, d0
    vmrs APSR_nzcv, fpscr
    bne .l496_2
    vcvt.s32.f64 s2, d0
    vmov.f64 d0, #1.000000e+00
    b .l496_3
.l496_2:
    vmov.f64 d16, #5.000000e-01
    movw r1, #57344
    movt r1, #49295
    vadd.f64 d16, d0, d16
    vmov d17, r0, r1
    vrintm.f64 d8, d16
    vcmp.f64 d8, d17
    vmrs APSR_nzcv, fpscr
    ble .l496_4
    vsub.f64 d16, d0, d8
    movw r1, #0
    movt r1, #16800
    mov r2, #33554432
    vmov d17, r2, r1
    movw r1, #11842
    movw r2, #14831
    movt r1, #16358
    vmul.f64 d17, d16, d17
    movt r2, #65274
    vsub.f64 d19, d17, d16
    vmov d18, r2, r1
    movw r1, #11843
    vsub.f64 d17, d17, d19
    movt r1, #16358
    mov r2, #268435456
    vmul.f64 d18, d16, d18
    vmov.f64 d20, d18
    vmov d19, r0, r1
    movw r1, #23649
    movt r1, #15904
    vmov d23, r0, r0
    vnmls.f64 d20, d17, d19
    vmov d21, r2, r1
    movw r1, #48286
    movw r2, #32831
    movt r1, #15482
    vmls.f64 d20, d17, d21
    movt r2, #15161
    vsub.f64 d17, d16, d17
    vmla.f64 d20, d17, d19
    vmov d22, r2, r1
    vmls.f64 d20, d17, d21
    vmla.f64 d23, d16, d22
    vadd.f64 d16, d23, d20
    vadd.f64 d0, d18, d16
    vsub.f64 d17, d18, d0
    vadd.f64 d1, d16, d17
    bl __lasm_exp
    vcvt.s32.f64 s2, d8
.l496_3:
    vmov r0, s2
    vpop {d8}
    pop {r11, lr}
    b scalbn
.l496_4:
    movw r1, #0
    mov r2, #33554432
    movt r1, #16800
    vmov d22, r0, r0
    vmov d16, r2, r1
    movw r1, #11842
    movw r2, #14831
    movt r1, #16358
    vmul.f64 d16, d0, d16
    movt r2, #65274
    vsub.f64 d18, d16, d0
    vmov d17, r2, r1
    movw r1, #11843
    vsub.f64 d16, d16, d18
    movt r1, #16358
    mov r2, #268435456
    vmul.f64 d17, d0, d17
    vmov.f64 d19, d17
    vmov d18, r0, r1
    movw r1, #23649
    movt r1, #15904
    vnmls.f64 d19, d16, d18
    vmov d20, r2, r1
    movw r1, #48286
    movw r2, #32831
    movt r1, #15482
    vmls.f64 d19, d16, d20
    movt r2, #15161
    vsub.f64 d16, d0, d16
    vmla.f64 d19, d16, d18
    vmov d21, r2, r1
    vmls.f64 d19, d16, d20
    vmla.f64 d22, d0, d21
    vadd.f64 d16, d22, d19
    vadd.f64 d0, d17, d16
    vsub.f64 d17, d17, d0
    vadd.f64 d1, d16, d17
    b .l496_1

exp2.soft:
    push {r11, lr}
    vpush {d8}
    movw r2, #12288
    mov r3, #0
    movt r2, #16529
    vmov d16, r0, r1
    vmov d17, r3, r2
    mov r2, r1
    bfc r2, #31, #1
    vmov d18, r0, r2
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    ble .l497_0
    mov r2, #0
.l497_1:
    vpop {d8}
    pop {r11, lr}
    b __lasm_exp
.l497_0:
    vrintm.f64 d17, d16
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bne .l497_2
    vmov.f64 d17, #1.000000e+00
    vmov r0, r1, d17
    vcvt.s32.f64 s0, d16
    b .l497_3
.l497_2:
    vmov.f64 d17, #5.000000e-01
    movw r1, #57344
    movt r1, #49295
    mov r0, #0
    vadd.f64 d17, d16, d17
    vmov d18, r0, r1
    vrintm.f64 d8, d17
    vcmp.f64 d8, d18
    vmrs APSR_nzcv, fpscr
    ble .l497_4
    vsub.f64 d16, d16, d8
    movw r1, #0
    movt r1, #16800
    mov r2, #33554432
    vmov d17, r2, r1
    movw r1, #11842
    movw r2, #14831
    movt r1, #16358
    vmul.f64 d17, d16, d17
    movt r2, #65274
    vsub.f64 d19, d17, d16
    vmov d18, r2, r1
    movw r1, #11843
    vsub.f64 d17, d17, d19
    movt r1, #16358
    mov r2, #268435456
    vmul.f64 d18, d16, d18
    vmov.f64 d20, d18
    vmov d19, r0, r1
    movw r1, #23649
    movt r1, #15904
    vmov d23, r0, r0
    vnmls.f64 d20, d17, d19
    vmov d21, r2, r1
    movw r1, #48286
    movw r2, #32831
    movt r1, #15482
    vmls.f64 d20, d17, d21
    movt r2, #15161
    vsub.f64 d17, d16, d17
    vmla.f64 d20, d17, d19
    vmov d22, r2, r1
    vmls.f64 d20, d17, d21
    vmla.f64 d23, d16, d22
    vadd.f64 d16, d23, d20
    vadd.f64 d17, d18, d16
    vsub.f64 d18, d18, d17
    vadd.f64 d16, d16, d18
    vmov r0, r1, d17
    vmov r2, r3, d16
    bl __lasm_exp
    vcvt.s32.f64 s0, d8
.l497_3:
    vmov r2, s0
    vpop {d8}
    pop {r11, lr}
    b scalbn
.l497_4:
    movw r1, #0
    mov r2, #33554432
    movt r1, #16800
    vmov d23, r0, r0
    vmov d17, r2, r1
    movw r1, #11842
    movw r2, #14831
    movt r1, #16358
    vmul.f64 d17, d16, d17
    movt r2, #65274
    vsub.f64 d19, d17, d16
    vmov d18, r2, r1
    movw r1, #11843
    vsub.f64 d17, d17, d19
    movt r1, #16358
    mov r2, #268435456
    vmul.f64 d18, d16, d18
    vmov.f64 d20, d18
    vmov d19, r0, r1
    movw r1, #23649
    movt r1, #15904
    vnmls.f64 d20, d17, d19
    vmov d21, r2, r1
    movw r1, #48286
    movw r2, #32831
    movt r1, #15482
    vmls.f64 d20, d17, d21
    movt r2, #15161
    vsub.f64 d17, d16, d17
    vmla.f64 d20, d17, d19
    vmov d22, r2, r1
    vmls.f64 d20, d17, d21
    vmla.f64 d23, d16, d22
    vadd.f64 d16, d23, d20
    vadd.f64 d17, d18, d16
    vsub.f64 d18, d18, d17
    vadd.f64 d16, d16, d18
    vmov r0, r1, d17
    vmov r2, r3, d16
    b .l497_1

exp10:
    movw r1, #0
    mov r0, #0
    movt r1, #16505
    vabs.f64 d17, d0
    vmov d16, r0, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    ble .l498_0
    vmov.f64 d16, #3.000000e+00
    vmul.f64 d0, d0, d16
    vmov d1, r0, r0
    b __lasm_exp
.l498_0:
    movw r1, #0
    mov r2, #33554432
    movt r1, #16800
    vmov d22, r0, r0
    vmov d16, r2, r1
    movw r1, #27569
    movw r2, #21782
    movt r1, #16386
    vmul.f64 d16, d0, d16
    movt r2, #48053
    vsub.f64 d18, d16, d0
    vmov d17, r2, r1
    mov r2, #-1207959552
    vsub.f64 d16, d16, d18
    vmul.f64 d17, d0, d17
    vmov.f64 d19, d17
    vmov d18, r2, r1
    movw r1, #43688
    movt r1, #15965
    mov r2, #-1342177280
    vnmls.f64 d19, d16, d18
    vmov d20, r2, r1
    movw r1, #18605
    movw r2, #41961
    movt r1, #48303
    vmla.f64 d19, d16, d20
    movt r2, #18766
    vsub.f64 d16, d0, d16
    vmla.f64 d19, d16, d18
    vmov d21, r2, r1
    vmla.f64 d19, d16, d20
    vmla.f64 d22, d0, d21
    vadd.f64 d16, d22, d19
    vadd.f64 d0, d17, d16
    vsub.f64 d17, d17, d0
    vadd.f64 d1, d16, d17
    b __lasm_exp

exp10.soft:
    movw r3, #0
    vmov d16, r0, r1
    bfc r1, #31, #1
    movt r3, #16505
    mov r2, #0
    vmov d17, r2, r3
    vmov d18, r0, r1
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    ble .l499_0
    vmov.f64 d17, #3.000000e+00
    mov r3, #0
    vmul.f64 d16, d16, d17
    vmov r0, r1, d16
    b __lasm_exp
.l499_0:
    movw r0, #0
    mov r1, #33554432
    movt r0, #16800
    vmov d23, r2, r2
    vmov d17, r1, r0
    movw r0, #27569
    movw r1, #21782
    movt r0, #16386
    vmul.f64 d17, d16, d17
    movt r1, #48053
    vsub.f64 d19, d17, d16
    vmov d18, r1, r0
    mov r1, #-1207959552
    vsub.f64 d17, d17, d19
    vmul.f64 d18, d16, d18
    vmov.f64 d20, d18
    vmov d19, r1, r0
    movw r0, #43688
    movt r0, #15965
    mov r1, #-1342177280
    vnmls.f64 d20, d17, d19
    vmov d21, r1, r0
    movw r0, #18605
    movw r1, #41961
    movt r0, #48303
    vmla.f64 d20, d17, d21
    movt r1, #18766
    vsub.f64 d17, d16, d17
    vmla.f64 d20, d17, d19
    vmov d22, r1, r0
    vmla.f64 d20, d17, d21
    vmla.f64 d23, d16, d22
    vadd.f64 d16, d23, d20
    vadd.f64 d17, d18, d16
    vsub.f64 d18, d18, d17
    vadd.f64 d16, d16, d18
    vmov r0, r1, d17
    vmov r2, r3, d16
    b __lasm_exp

__lasm_expm1:
    vmov.f64 d16, #5.000000e-01
    movw r0, #5447
    movw r1, #33534
    movt r0, #16455
    movt r1, #25899
    movw r2, #416
    movw r3, #40986
    movt r2, #16170
    vmov.f64 d18, d16
    movt r3, #6657
    vmov d17, r1, r0
    movw r0, #11842
    movw r1, #0
    movt r0, #49046
    vmla.f64 d18, d0, d17
    movt r1, #65248
    vmov d17, r1, r0
    vrintm.f64 d19, d18
    movw r0, #14831
    movw r1, #0
    vmla.f64 d0, d19, d17
    movt r0, #48538
    movt r1, #13664
    vmov d17, r1, r0
    movw r0, #15478
    movw r1, #32351
    movt r0, #48025
    vmul.f64 d17, d19, d17
    movt r1, #29440
    vadd.f64 d20, d17, d0
    vsub.f64 d21, d20, d0
    vsub.f64 d24, d20, d21
    vmov d22, r1, r0
    mov r0, #0
    vmov d23, r0, r0
    movw r1, #49516
    vmla.f64 d23, d19, d22
    movt r1, #16214
    vsub.f64 d17, d17, d21
    vsub.f64 d19, d0, d24
    vcvtm.s32.f64 s0, d18
    vadd.f64 d17, d17, d19
    vadd.f64 d17, d23, d17
    vadd.f64 d19, d20, d17
    vmov d21, r3, r2
    movw r2, #27671
    movt r2, #5825
    vsub.f64 d20, d20, d19
    mov r3, #33554432
    vmov d22, r2, r1
    movw r1, #4369
    movw r2, #4369
    vmla.f64 d22, d19, d21
    movt r1, #16257
    movt r2, #4369
    vmov d21, r2, r1
    movw r1, #21845
    movw r2, #21845
    vmla.f64 d21, d19, d22
    movt r1, #16293
    movt r2, #21845
    vmov d22, r2, r1
    movw r1, #21845
    movt r1, #16325
    vmla.f64 d22, d19, d21
    vmov d21, r2, r1
    movw r2, #0
    vmla.f64 d21, d19, d22
    movt r2, #16800
    movw r1, :lower16:__lasm_exp_table
    movt r1, :upper16:__lasm_exp_table
    vmla.f64 d16, d19, d21
    vmul.f64 d21, d19, d19
    vadd.f64 d17, d17, d20
    vmla.f64 d17, d21, d16
    vmov d16, r3, r2
    vmov r2, s0
    vadd.f64 d21, d19, d17
    vsub.f64 d19, d19, d21
    and r3, r2, #31
    vmov.f64 d29, #-1.000000e+00
    add r1, r1, r3, lsl #4
    vldr d18, [r1]
    vldr d20, [r1, #8]
    movw r1, #1023
    vmul.f64 d22, d18, d16
    add r1, r1, r2, lsr #5
    lsl r1, r1, #20
    vmul.f64 d16, d21, d16
    vsub.f64 d23, d22, d18
    vsub.f64 d24, d16, d21
    vmul.f64 d25, d21, d18
    vsub.f64 d16, d16, d24
    vsub.f64 d22, d22, d23
    vmov.f64 d23, d25
    vnmls.f64 d23, d16, d22
    vsub.f64 d24, d21, d16
    vmla.f64 d23, d24, d22
    vsub.f64 d22, d18, d22
    vmla.f64 d23, d16, d22
    vadd.f64 d26, d18, d25
    vmov d27, r0, r1
    vmul.f64 d21, d21, d20
    vmul.f64 d28, d26, d27
    vadd.f64 d17, d17, d19
    vmla.f64 d23, d24, d22
    vadd.f64 d16, d28, d29
    vmla.f64 d21, d17, d18
    vsub.f64 d19, d16, d28
    vsub.f64 d17, d18, d26
    vadd.f64 d18, d20, d23
    vsub.f64 d20, d16, d19
    vadd.f64 d17, d25, d17
    vadd.f64 d18, d21, d18
    vsub.f64 d19, d29, d19
    vsub.f64 d20, d28, d20
    vadd.f64 d17, d17, d18
    vadd.f64 d18, d19, d20
    vmla.f64 d18, d17, d27
    vadd.f64 d0, d16, d18
    vsub.f64 d16, d16, d0
    vadd.f64 d1, d18, d16
    bx lr

__lasm_expm1.soft:
    vmov.f64 d16, #5.000000e-01
    movw r1, #5447
    movt r1, #16455
    mov r12, #0
    vmov d17, r2, r3
    movw r2, #33534
    movt r2, #25899
    vmov.f64 d19, d16
    movw r3, #416
    movt r3, #16170
    vmov d18, r2, r1
    movw r1, #11842
    movw r2, #0
    movt r1, #49046
    vmla.f64 d19, d17, d18
    movt r2, #65248
    vmov d18, r2, r1
    vrintm.f64 d20, d19
    movw r1, #14831
    movw r2, #0
    vmla.f64 d17, d20, d18
    movt r1, #48538
    movt r2, #13664
    vcvtm.s32.f64 s0, d19
    vmov d18, r2, r1
    movw r1, #15478
    movw r2, #32351
    movt r1, #48025
    vmul.f64 d18, d20, d18
    movt r2, #29440
    vadd.f64 d21, d18, d17
    vsub.f64 d22, d21, d17
    vsub.f64 d25, d21, d22
    vmov d23, r2, r1
    movw r1, #40986
    vmov d24, r12, r12
    movt r1, #6657
    vmla.f64 d24, d20, d23
    movw r2, #49516
    movt r2, #16214
    vsub.f64 d18, d18, d22
    vsub.f64 d17, d17, d25
    vadd.f64 d17, d18, d17
    vadd.f64 d17, d24, d17
    vadd.f64 d18, d21, d17
    vmov d20, r1, r3
    movw r1, #27671
    movt r1, #5825
    mov r3, #33554432
    vmov d22, r1, r2
    movw r1, #4369
    movw r2, #4369
    vmla.f64 d22, d18, d20
    movt r1, #16257
    movt r2, #4369
    vmov d20, r2, r1
    movw r1, #21845
    movw r2, #21845
    vmla.f64 d20, d18, d22
    movt r1, #16293
    movt r2, #21845
    vmov d22, r2, r1
    movw r1, #21845
    movt r1, #16325
    vmla.f64 d22, d18, d20
    vmov d20, r2, r1
    movw r2, #0
    vmla.f64 d20, d18, d22
    movt r2, #16800
    movw r1, :lower16:__lasm_exp_table
    movt r1, :upper16:__lasm_exp_table
    vmla.f64 d16, d18, d20
    vsub.f64 d20, d21, d18
    vmul.f64 d21, d18, d18
    vadd.f64 d17, d17, d20
    vmla.f64 d17, d21, d16
    vmov d16, r3, r2
    vmov r2, s0
    vadd.f64 d21, d18, d17
    vsub.f64 d18, d18, d21
    and r3, r2, #31
    vmov.f64 d29, #-1.000000e+00
    add r1, r1, r3, lsl #4
    vldmia r1, {d19, d20}
    movw r1, #1023
    add r1, r1, r2, lsr #5
    vadd.f64 d17, d17, d18
    lsl r1, r1, #20
    vmul.f64 d22, d19, d16
    vmul.f64 d16, d21, d16
    vsub.f64 d23, d22, d19
    vsub.f64 d24, d16, d21
    vmul.f64 d25, d21, d19
    vsub.f64 d16, d16, d24
    vsub.f64 d22, d22, d23
    vmov.f64 d23, d25
    vnmls.f64 d23, d16, d22
    vsub.f64 d24, d21, d16
    vmla.f64 d23, d24, d22
    vsub.f64 d22, d19, d22
    vmla.f64 d23, d16, d22
    vadd.f64 d26, d19, d25
    vmov d27, r12, r1
    vmul.f64 d21, d21, d20
    vmul.f64 d28, d26, d27
    vmla.f64 d23, d24, d22
    vadd.f64 d16, d28, d29
    vmla.f64 d21, d17, d19
    vsub.f64 d18, d16, d28
    vsub.f64 d17, d19, d26
    vadd.f64 d19, d20, d23
    vsub.f64 d20, d16, d18
    vadd.f64 d17, d25, d17
    vadd.f64 d19, d21, d19
    vsub.f64 d18, d29, d18
    vsub.f64 d20, d28, d20
    vadd.f64 d17, d17, d19
    vadd.f64 d18, d18, d20
    vmla.f64 d18, d17, d27
    vadd.f64 d17, d16, d18
    vsub.f64 d16, d16, d17
    vadd.f64 d16, d18, d16
    vstr d17, [r0]
    vstr d16, [r0, #8]
    bx lr

expm1:
    vcmp.f64 d0, #0
    vmrs APSR_nzcv, fpscr
    beq .l502_0
    bvs .l502_0
    b .l502_1
.l502_1:
    movw r1, #0
    mov r0, #0
    movt r1, #15504
    vabs.f64 d16, d0
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bxmi lr
.l502_2:
    movw r1, #10240
    movt r1, #16518
    vmov d17, r0, r1
    vcmp.f64 d0, d17
    vmrs APSR_nzcv, fpscr
    ble .l502_3
    vmov d1, r0, r0
    b __lasm_exp
.l502_3:
    movw r0, #0
    mov r1, #0
    movt r0, #49220
    vmov d17, r1, r0
    vcmp.f64 d0, d17
    vmrs APSR_nzcv, fpscr
    bpl .l502_4
    vmov.f64 d0, #-1.000000e+00
    bx lr
.l502_4:
    movw r0, #7759
    movw r1, #55470
    movt r0, #16246
    movt r1, #30303
    vmov d17, r1, r0
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l502_5
    movw r1, #416
    movw r2, #40986
    movt r1, #16170
    movt r2, #6657
    movw r0, #49516
    vmov d16, r2, r1
    movw r1, #27671
    movt r0, #16214
    movt r1, #5825
    vmul.f64 d18, d0, d0
    vmov d17, r1, r0
    movw r0, #4369
    movw r1, #4369
    vmla.f64 d17, d0, d16
    movt r0, #16257
    movt r1, #4369
    vmov d16, r1, r0
    movw r0, #21845
    vmla.f64 d16, d17, d0
    movw r1, #21845
    movt r0, #16293
    movt r1, #21845
    vmov.f64 d17, #5.000000e-01
    vmov d19, r1, r0
    movw r0, #21845
    movt r0, #16325
    vmla.f64 d19, d16, d0
    vmul.f64 d17, d18, d17
    vadd.f64 d20, d17, d0
    vmov d16, r1, r0
    vmla.f64 d16, d19, d0
    vsub.f64 d19, d0, d20
    vmul.f64 d18, d18, d0
    vadd.f64 d17, d17, d19
    vmla.f64 d17, d18, d16
    vadd.f64 d0, d20, d17
    bx lr
.l502_5:
    push {r11, lr}
    bl __lasm_expm1
    pop {r11, lr}
.l502_0:
    bx lr

expm1.soft:
    vmov d16, r0, r1
    vcmp.f64 d16, #0
    vmrs APSR_nzcv, fpscr
    beq .l503_0
    bvs .l503_0
    b .l503_1
.l503_1:
    movw r3, #0
    mov r2, r0
    movt r3, #15504
    mov r0, #0
    vmov d18, r0, r3
    vabs.f64 d17, d16
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l503_2
.l503_0:
    vmov r0, r1, d16
    bx lr
.l503_2:
    movw r3, #10240
    movt r3, #16518
    vmov d18, r0, r3
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    ble .l503_3
    mov r0, r2
    mov r2, #0
    mov r3, #0
    b __lasm_exp
.l503_3:
    movw r0, #0
    mov r3, #0
    movt r0, #49220
    vmov d18, r3, r0
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bpl .l503_4
    vmov.f64 d16, #-1.000000e+00
    b .l503_0
.l503_4:
    movw r0, #7759
    movw r3, #55470
    movt r0, #16246
    movt r3, #30303
    vmov d18, r3, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l503_5
    movw r1, #416
    movw r2, #40986
    movt r1, #16170
    movt r2, #6657
    movw r0, #49516
    vmov d17, r2, r1
    movw r1, #27671
    movt r0, #16214
    movt r1, #5825
    vmul.f64 d19, d16, d16
    vmov d18, r1, r0
    movw r0, #4369
    movw r1, #4369
    vmla.f64 d18, d16, d17
    movt r0, #16257
    movt r1, #4369
    vmov d17, r1, r0
    movw r0, #21845
    vmla.f64 d17, d18, d16
    movw r1, #21845
    movt r0, #16293
    movt r1, #21845
    vmov.f64 d18, #5.000000e-01
    vmov d20, r1, r0
    movw r0, #21845
    movt r0, #16325
    vmla.f64 d20, d17, d16
    vmul.f64 d18, d19, d18
    vadd.f64 d21, d18, d16
    vmov d17, r1, r0
    vmla.f64 d17, d20, d16
    vsub.f64 d20, d16, d21
    vmul.f64 d16, d19, d16
    vadd.f64 d18, d18, d20
    vmla.f64 d18, d16, d17
    vadd.f64 d16, d21, d18
    b .l503_0
.l503_5:
    push {r11, lr}
    sub sp, sp, #16
    mov r0, sp
    mov r3, r1
    bl __lasm_expm1
    vldr d16, [sp]
    add sp, sp, #16
    pop {r11, lr}
    b .l503_0

__lasm_log:
    movw r0, #0
    mov r12, #0
    movt r0, #17232
    vmov.f64 d20, #-1.000000e+00
    vmov d18, r12, r0
    mov r0, #1048576
    vmov d21, r12, r0
    movw r0, #0
    vcmp.f64 d21, d0
    movt r0, #16496
    vmrs APSR_nzcv, fpscr
    vmul.f64 d16, d0, d18
    vcmp.f64 d21, d0
    vmul.f64 d18, d1, d18
    vselgt.f64 d16, d16, d0
    vmov r2, r3, d16
    vmrs APSR_nzcv, fpscr
    vmov d16, r12, r0
    vcmp.f64 d0, d21
    vmov.f64 d28, #-5.000000e-01
    add r0, r3, #1671168
    add r1, r0, #-1073741824
    vselgt.f64 d18, d18, d1
    mov r0, r1
    bfc r0, #0, #20
    sub r0, r3, r0
    movw r3, :lower16:__lasm_log_table
    movt r3, :upper16:__lasm_log_table
    vmov d19, r2, r0
    and r2, r2, #-134217728
    vmul.f64 d16, d19, d16
    vcvt.s32.f64 s4, d16
    vmov d22, r2, r0
    movw r2, #29127
    vmov r0, s4
    movt r2, #49084
    vsub.f64 d19, d19, d22
    sub r0, r0, #180
    add r0, r0, r0, lsl #1
    add r0, r3, r0, lsl #3
    movw r3, #50972
    movt r3, #7281
    vldr d23, [r0]
    vldr d17, [r0, #8]
    vmla.f64 d20, d23, d22
    vmul.f64 d22, d19, d23
    vadd.f64 d19, d22, d20
    vsub.f64 d24, d19, d20
    vsub.f64 d25, d24, d19
    vldr d16, [r0, #16]
    movw r0, #1023
    sub r0, r0, r1, asr #20
    vsub.f64 d22, d22, d24
    lsl r0, r0, #20
    vadd.f64 d20, d20, d25
    vmov d24, r12, r0
    asr r0, r1, #20
    vadd.f64 d20, d22, d20
    cmp r0, #1000
    vmul.f64 d18, d18, d24
    vmov d22, r12, r12
    mvn r12, #53
    vselgt.f64 d18, d22, d18
    vmov.f64 d22, #1.250000e-01
    vmla.f64 d20, d18, d23
    vmov d23, r3, r2
    vmrs APSR_nzcv, fpscr
    vadd.f64 d18, d19, d20
    movw r2, #18724
    movw r3, #9362
    movt r2, #16322
    movt r3, #37449
    vmla.f64 d22, d18, d23
    addmi r0, r12, r1, asr #20
    movw r12, #21845
    movt r12, #16325
    movw r1, #0
    movt r1, #16800
    vmov d23, r3, r2
    movw r3, #11842
    vmls.f64 d23, d18, d22
    movt r3, #16358
    mov r2, #33554432
    vmov s0, r0
    movw r0, #8192
    movt r0, #65274
    vmov d24, r2, r1
    vmov d22, r0, r3
    movw r0, #21845
    movt r0, #21845
    movw r1, #39321
    vmov d25, r0, r12
    movw r2, #39322
    vmls.f64 d25, d18, d23
    movt r1, #16329
    movt r2, #39321
    vmov d23, r2, r1
    movw r2, #21845
    vmul.f64 d24, d18, d24
    movt r2, #16341
    movw r1, #61237
    movt r1, #15721
    vmls.f64 d23, d18, d25
    vsub.f64 d26, d24, d18
    vcvt.f64.s32 d21, s0
    vmov.f64 d25, #2.500000e-01
    vsub.f64 d24, d24, d26
    vmul.f64 d26, d18, d18
    vmls.f64 d25, d18, d23
    vmul.f64 d22, d21, d22
    vsub.f64 d30, d18, d24
    vmul.f64 d23, d26, d28
    vmul.f64 d3, d18, d26
    vnmls.f64 d26, d24, d24
    vadd.f64 d27, d22, d17
    vmov d1, r0, r2
    movw r0, #30323
    movt r0, #31036
    vmul.f64 d24, d24, d30
    vmov d2, r0, r1
    vmls.f64 d1, d18, d25
    vmla.f64 d16, d21, d2
    vadd.f64 d29, d27, d18
    vsub.f64 d19, d19, d18
    vadd.f64 d21, d26, d24
    vsub.f64 d31, d27, d22
    vsub.f64 d0, d29, d27
    vadd.f64 d19, d20, d19
    vadd.f64 d25, d29, d23
    vmul.f64 d26, d3, d1
    vadd.f64 d21, d24, d21
    vadd.f64 d16, d16, d19
    vsub.f64 d4, d27, d31
    vsub.f64 d5, d29, d0
    vsub.f64 d20, d25, d29
    vmla.f64 d21, d30, d30
    vmls.f64 d16, d18, d19
    vsub.f64 d17, d17, d31
    vsub.f64 d22, d22, d4
    vsub.f64 d31, d18, d0
    vsub.f64 d24, d20, d25
    vsub.f64 d27, d27, d5
    vadd.f64 d1, d25, d26
    vadd.f64 d17, d17, d22
    vadd.f64 d22, d31, d27
    vsub.f64 d18, d23, d20
    vadd.f64 d19, d29, d24
    vsub.f64 d20, d1, d25
    vmla.f64 d16, d21, d28
    vadd.f64 d18, d18, d19
    vadd.f64 d17, d17, d22
    vsub.f64 d19, d20, d1
    vadd.f64 d17, d17, d18
    vsub.f64 d18, d26, d20
    vadd.f64 d19, d25, d19
    vadd.f64 d16, d17, d16
    vadd.f64 d17, d18, d19
    vadd.f64 d16, d16, d17
    vadd.f64 d0, d1, d16
    vsub.f64 d17, d1, d0
    vadd.f64 d1, d16, d17
    bx lr

__lasm_log.soft:
    push {r11, lr}
    movw r1, #0
    mov r12, #0
    movt r1, #17232
    vmov d21, r2, r3
    vmov d18, r12, r1
    mov r1, #1048576
    vmov d22, r12, r1
    movw r1, #0
    vcmp.f64 d22, d21
    movt r1, #16496
    vmrs APSR_nzcv, fpscr
    vmul.f64 d16, d21, d18
    vmov.f64 d20, #-1.000000e+00
    vcmp.f64 d22, d21
    vselgt.f64 d16, d16, d21
    vmrs APSR_nzcv, fpscr
    vmov r3, r2, d16
    vldr d25, [sp, #8]
    vmov d16, r12, r1
    vmul.f64 d18, d25, d18
    vcmp.f64 d21, d22
    vmov.f64 d28, #-5.000000e-01
    add r1, r2, #1671168
    vselgt.f64 d18, d18, d25
    add lr, r1, #-1073741824
    mov r1, lr
    bfc r1, #0, #20
    sub r1, r2, r1
    and r2, r3, #-134217728
    vmov d19, r3, r1
    movw r3, :lower16:__lasm_log_table
    vmov d23, r2, r1
    movt r3, :upper16:__lasm_log_table
    vmul.f64 d16, d19, d16
    movw r2, #29127
    movt r2, #49084
    vcvt.s32.f64 s0, d16
    vmov r1, s0
    vsub.f64 d19, d19, d23
    sub r1, r1, #180
    add r1, r1, r1, lsl #1
    add r1, r3, r1, lsl #3
    movw r3, #50972
    movt r3, #7281
    vldr d24, [r1]
    vldr d17, [r1, #8]
    vmla.f64 d20, d24, d23
    vmul.f64 d23, d19, d24
    vadd.f64 d19, d23, d20
    vsub.f64 d26, d19, d20
    vsub.f64 d27, d26, d19
    vldr d16, [r1, #16]
    movw r1, #1023
    sub r1, r1, lr, asr #20
    vsub.f64 d23, d23, d26
    lsl r1, r1, #20
    vadd.f64 d20, d20, d27
    vmov d26, r12, r1
    asr r1, lr, #20
    vadd.f64 d20, d23, d20
    cmp r1, #1000
    vmul.f64 d18, d18, d26
    vmov d23, r12, r12
    mvn r12, #53
    vselgt.f64 d18, d23, d18
    vmov.f64 d23, #1.250000e-01
    vmla.f64 d20, d18, d24
    vmov d24, r3, r2
    vmrs APSR_nzcv, fpscr
    vadd.f64 d18, d19, d20
    movw r2, #18724
    movw r3, #9362
    movt r2, #16322
    movt r3, #37449
    vmla.f64 d23, d18, d24
    addmi r1, r12, lr, asr #20
    movw r12, #21845
    movt r12, #16325
    movw lr, #0
    movt lr, #16800
    vmov d24, r3, r2
    movw r2, #8192
    vmls.f64 d24, d18, d23
    movt r2, #65274
    mov r3, #33554432
    vmov s0, r1
    movw r1, #11842
    movt r1, #16358
    vmov d23, r3, lr
    vmov d22, r2, r1
    movw r1, #21845
    movt r1, #21845
    movw r2, #39321
    vmov d25, r1, r12
    movw r3, #39322
    vmls.f64 d25, d18, d24
    movt r2, #16329
    movt r3, #39321
    vmov d24, r3, r2
    movw r3, #21845
    vmul.f64 d23, d18, d23
    movt r3, #16341
    movw r2, #61237
    movt r2, #15721
    vmls.f64 d24, d18, d25
    vsub.f64 d26, d23, d18
    vcvt.f64.s32 d21, s0
    vmov.f64 d25, #2.500000e-01
    vsub.f64 d23, d23, d26
    vmul.f64 d26, d18, d18
    vmls.f64 d25, d18, d24
    vmul.f64 d22, d21, d22
    vsub.f64 d30, d18, d23
    vmul.f64 d24, d26, d28
    vmul.f64 d3, d18, d26
    vnmls.f64 d26, d23, d23
    vadd.f64 d27, d22, d17
    vmov d1, r1, r3
    movw r1, #30323
    movt r1, #31036
    vmul.f64 d23, d23, d30
    vmov d2, r1, r2
    vmls.f64 d1, d18, d25
    vmla.f64 d16, d21, d2
    vadd.f64 d29, d27, d18
    vsub.f64 d19, d19, d18
    vadd.f64 d21, d26, d23
    vsub.f64 d31, d27, d22
    vsub.f64 d0, d29, d27
    vadd.f64 d19, d20, d19
    vadd.f64 d25, d29, d24
    vmul.f64 d26, d3, d1
    vadd.f64 d21, d23, d21
    vadd.f64 d16, d16, d19
    vsub.f64 d4, d27, d31
    vsub.f64 d5, d29, d0
    vsub.f64 d20, d25, d29
    vmla.f64 d21, d30, d30
    vmls.f64 d16, d18, d19
    vsub.f64 d17, d17, d31
    vsub.f64 d31, d18, d0
    vsub.f64 d22, d22, d4
    vsub.f64 d23, d20, d25
    vsub.f64 d27, d27, d5
    vadd.f64 d0, d25, d26
    vadd.f64 d17, d17, d22
    vadd.f64 d22, d31, d27
    vsub.f64 d18, d24, d20
    vadd.f64 d19, d29, d23
    vsub.f64 d20, d0, d25
    vmla.f64 d16, d21, d28
    vadd.f64 d18, d18, d19
    vadd.f64 d17, d17, d22
    vsub.f64 d19, d20, d0
    vadd.f64 d17, d17, d18
    vsub.f64 d18, d26, d20
    vadd.f64 d19, d25, d19
    vadd.f64 d16, d17, d16
    vadd.f64 d17, d18, d19
    vadd.f64 d16, d16, d17
    vadd.f64 d17, d0, d16
    vsub.f64 d18, d0, d17
    vadd.f64 d16, d16, d18
    vstr d17, [r0]
    vstr d16, [r0, #8]
    pop {r11, pc}

log:
    push {r11, lr}
    vmov r1, r2, d0
    movw lr, #65535
    movt lr, #15
    mov r12, #0
    bic r0, r2, #-2147483648
    sub r3, r0, #1048576
    movw r0, #0
    movt r0, #32736
    cmp r3, r0
    mov r0, #0
    mov r3, #0
    movwlo r0, #1
    cmn r2, #1
    movwgt r3, #1
    subs r1, r1, #1
    and r0, r0, r3
    sbc r2, r2, #0
    mvn r3, #0
    subs r1, r1, r3
    sbcs r1, r2, lr
    mov r1, #0
    movwlo r1, #1
    orrs r0, r1, r0
    beq .l506_0
    vmov d1, r12, r12
    bl __lasm_log
    pop {r11, pc}
.l506_0:
    vcmp.f64 d0, #0
    movw r0, #0
    movt r0, #32760
    vmrs APSR_nzcv, fpscr
    vmov d16, r12, r0
    movw r0, #0
    movt r0, #65520
    vmovmi.f64 d0, d16
    vmov d16, r12, r0
    vseleq.f64 d0, d16, d0
    pop {r11, pc}

log.soft:
    push {r4, r5, r11, lr}
    sub sp, sp, #24
    bic r3, r1, #-2147483648
    mov r2, r0
    vmov d16, r0, r1
    movw r0, #0
    sub r3, r3, #1048576
    movt r0, #32736
    cmp r3, r0
    mov r0, #0
    movwlo r0, #1
    cmn r1, #1
    mov r3, #0
    movw r4, #65535
    movwgt r3, #1
    and lr, r0, r3
    subs r3, r2, #1
    mvn r5, #0
    sbc r0, r1, #0
    subs r3, r3, r5
    movt r4, #15
    sbcs r0, r0, r4
    mov r0, #0
    mov r12, #0
    movwlo r0, #1
    orrs r0, r0, lr
    beq .l507_0
    add r0, sp, #8
    mov r3, r1
    str r12, [sp]
    str r12, [sp, #4]
    bl __lasm_log
    vldr d16, [sp, #8]
    b .l507_1
.l507_0:
    vcmp.f64 d16, #0
    movw r0, #0
    movt r0, #32760
    vmrs APSR_nzcv, fpscr
    vmov d17, r12, r0
    movw r0, #0
    movt r0, #65520
    vmovmi.f64 d16, d17
    vmov d17, r12, r0
    vseleq.f64 d16, d17, d16
.l507_1:
    vmov r0, r1, d16
    add sp, sp, #24
    pop {r4, r5, r11, pc}

log2:
    push {r11, lr}
    vmov r1, r2, d0
    movw lr, #65535
    movt lr, #15
    mov r12, #0
    bic r0, r2, #-2147483648
    sub r3, r0, #1048576
    movw r0, #0
    movt r0, #32736
    cmp r3, r0
    mov r0, #0
    mov r3, #0
    movwlo r0, #1
    cmn r2, #1
    movwgt r3, #1
    subs r1, r1, #1
    and r0, r0, r3
    sbc r2, r2, #0
    mvn r3, #0
    subs r1, r1, r3
    sbcs r1, r2, lr
    mov r1, #0
    movwlo r1, #1
    orrs r0, r1, r0
    beq .l508_0
    vmov d1, r12, r12
    bl __lasm_log
    movw r0, #0
    mov r1, #33554432
    movt r0, #16800
    vmov d16, r1, r0
    movw r0, #5447
    movw r1, #33534
    movt r0, #16375
    vmul.f64 d16, d0, d16
    movt r1, #25899
    vsub.f64 d18, d16, d0
    vmov d17, r1, r0
    mov r1, #1744830464
    vsub.f64 d16, d16, d18
    vmul.f64 d19, d0, d17
    vmov.f64 d20, d19
    vmov d18, r1, r0
    movw r0, #41960
    movt r0, #15942
    mov r1, #268435456
    vnmls.f64 d20, d16, d18
    vmov d21, r1, r0
    movw r0, #30672
    vmul.f64 d17, d1, d17
    movw r1, #3364
    movt r0, #15479
    movt r1, #65498
    vmls.f64 d20, d16, d21
    vsub.f64 d16, d0, d16
    vmla.f64 d20, d16, d18
    vmov d22, r1, r0
    vmls.f64 d20, d16, d21
    vmla.f64 d17, d0, d22
    vadd.f64 d16, d17, d20
    vadd.f64 d0, d19, d16
    pop {r11, pc}
.l508_0:
    vcmp.f64 d0, #0
    movw r0, #0
    movt r0, #32760
    vmrs APSR_nzcv, fpscr
    vmov d16, r12, r0
    movw r0, #0
    movt r0, #65520
    vmovmi.f64 d0, d16
    vmov d16, r12, r0
    vseleq.f64 d0, d16, d0
    pop {r11, pc}

log2.soft:
    push {r4, r5, r11, lr}
    sub sp, sp, #24
    bic r3, r1, #-2147483648
    mov r2, r0
    vmov d16, r0, r1
    movw r0, #0
    sub r3, r3, #1048576
    movt r0, #32736
    cmp r3, r0
    mov r0, #0
    movwlo r0, #1
    cmn r1, #1
    mov r3, #0
    movw r4, #65535
    movwgt r3, #1
    and lr, r0, r3
    subs r3, r2, #1
    mvn r5, #0
    sbc r0, r1, #0
    subs r3, r3, r5
    movt r4, #15
    sbcs r0, r0, r4
    mov r0, #0
    mov r12, #0
    movwlo r0, #1
    orrs r0, r0, lr
    beq .l509_0
    add r0, sp, #8
    mov r3, r1
    str r12, [sp]
    str r12, [sp, #4]
    bl __lasm_log
    movw r0, #0
    mov r1, #33554432
    movt r0, #16800
    vldr d17, [sp, #8]
    vmov d16, r1, r0
    movw r0, #5447
    movw r1, #33534
    movt r0, #16375
    vmul.f64 d16, d17, d16
    movt r1, #25899
    vsub.f64 d20, d16, d17
    vmov d19, r1, r0
    mov r1, #1744830464
    vsub.f64 d16, d16, d20
    vmul.f64 d21, d17, d19
    vmov.f64 d22, d21
    vmov d20, r1, r0
    movw r0, #41960
    movt r0, #15942
    mov r1, #268435456
    vnmls.f64 d22, d16, d20
    vmov d23, r1, r0
    vldr d18, [sp, #16]
    movw r0, #30672
    movw r1, #3364
    vmls.f64 d22, d16, d23
    movt r0, #15479
    movt r1, #65498
    vsub.f64 d16, d17, d16
    vmla.f64 d22, d16, d20
    vmul.f64 d18, d18, d19
    vmov d19, r1, r0
    vmls.f64 d22, d16, d23
    vmla.f64 d18, d17, d19
    vadd.f64 d16, d18, d22
    vadd.f64 d16, d21, d16
    b .l509_1
.l509_0:
    vcmp.f64 d16, #0
    movw r0, #0
    movt r0, #32760
    vmrs APSR_nzcv, fpscr
    vmov d17, r12, r0
    movw r0, #0
    movt r0, #65520
    vmovmi.f64 d16, d17
    vmov d17, r12, r0
    vseleq.f64 d16, d17, d16
.l509_1:
    vmov r0, r1, d16
    add sp, sp, #24
    pop {r4, r5, r11, pc}

log10:
    push {r11, lr}
    vmov r1, r2, d0
    movw lr, #65535
    movt lr, #15
    mov r12, #0
    bic r0, r2, #-2147483648
    sub r3, r0, #1048576
    movw r0, #0
    movt r0, #32736
    cmp r3, r0
    mov r0, #0
    mov r3, #0
    movwlo r0, #1
    cmn r2, #1
    movwgt r3, #1
    subs r1, r1, #1
    and r0, r0, r3
    sbc r2, r2, #0
    mvn r3, #0
    subs r1, r1, r3
    sbcs r1, r2, lr
    mov r1, #0
    movwlo r1, #1
    orrs r0, r1, r0
    beq .l510_0
    vmov d1, r12, r12
    bl __lasm_log
    movw r0, #0
    mov r1, #33554432
    movt r0, #16800
    vmov d16, r1, r0
    movw r0, #52091
    movw r1, #58638
    movt r0, #16347
    vmul.f64 d16, d0, d16
    movt r1, #5414
    vsub.f64 d18, d16, d0
    vmov d17, r1, r0
    mov r1, #402653184
    vsub.f64 d16, d16, d18
    vmul.f64 d19, d0, d17
    vmov.f64 d20, d19
    vmov d18, r1, r0
    movw r0, #51415
    movt r0, #15910
    mov r1, #-1879048192
    vnmls.f64 d20, d16, d18
    vmov d21, r1, r0
    movw r0, #21333
    vmul.f64 d17, d1, d17
    movw r1, #64211
    movt r0, #15465
    movt r1, #47786
    vmls.f64 d20, d16, d21
    vsub.f64 d16, d0, d16
    vmla.f64 d20, d16, d18
    vmov d22, r1, r0
    vmls.f64 d20, d16, d21
    vmla.f64 d17, d0, d22
    vadd.f64 d16, d17, d20
    vadd.f64 d0, d19, d16
    pop {r11, pc}
.l510_0:
    vcmp.f64 d0, #0
    movw r0, #0
    movt r0, #32760
    vmrs APSR_nzcv, fpscr
    vmov d16, r12, r0
    movw r0, #0
    movt r0, #65520
    vmovmi.f64 d0, d16
    vmov d16, r12, r0
    vseleq.f64 d0, d16, d0
    pop {r11, pc}

log10.soft:
    push {r4, r5, r11, lr}
    sub sp, sp, #24
    bic r3, r1, #-2147483648
    mov r2, r0
    vmov d16, r0, r1
    movw r0, #0
    sub r3, r3, #1048576
    movt r0, #32736
    cmp r3, r0
    mov r0, #0
    movwlo r0, #1
    cmn r1, #1
    mov r3, #0
    movw r4, #65535
    movwgt r3, #1
    and lr, r0, r3
    subs r3, r2, #1
    mvn r5, #0
    sbc r0, r1, #0
    subs r3, r3, r5
    movt r4, #15
    sbcs r0, r0, r4
    mov r0, #0
    mov r12, #0
    movwlo r0, #1
    orrs r0, r0, lr
    beq .l511_0
    add r0, sp, #8
    mov r3, r1
    str r12, [sp]
    str r12, [sp, #4]
    bl __lasm_log
    movw r0, #0
    mov r1, #33554432
    movt r0, #16800
    vldr d17, [sp, #8]
    vmov d16, r1, r0
    movw r0, #52091
    movw r1, #58638
    movt r0, #16347
    vmul.f64 d16, d17, d16
    movt r1, #5414
    vsub.f64 d20, d16, d17
    vmov d19, r1, r0
    mov r1, #402653184
    vsub.f64 d16, d16, d20
    vmul.f64 d21, d17, d19
    vmov.f64 d22, d21
    vmov d20, r1, r0
    movw r0, #51415
    movt r0, #15910
    mov r1, #-1879048192
    vnmls.f64 d22, d16, d20
    vmov d23, r1, r0
    vldr d18, [sp, #16]
    movw r0, #21333
    movw r1, #64211
    vmls.f64 d22, d16, d23
    movt r0, #15465
    movt r1, #47786
    vsub.f64 d16, d17, d16
    vmla.f64 d22, d16, d20
    vmul.f64 d18, d18, d19
    vmov d19, r1, r0
    vmls.f64 d22, d16, d23
    vmla.f64 d18, d17, d19
    vadd.f64 d16, d18, d22
    vadd.f64 d16, d21, d16
    b .l511_1
.l511_0:
    vcmp.f64 d16, #0
    movw r0, #0
    movt r0, #32760
    vmrs APSR_nzcv, fpscr
    vmov d17, r12, r0
    movw r0, #0
    movt r0, #65520
    vmovmi.f64 d16, d17
    vmov d17, r12, r0
    vseleq.f64 d16, d17, d16
.l511_1:
    vmov r0, r1, d16
    add sp, sp, #24
    pop {r4, r5, r11, pc}

log1p:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    beq .l512_0
    bvs .l512_0
    b .l512_1
.l512_1:
    movw r1, #0
    vabs.f64 d16, d0
    movt r1, #15504
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bxmi lr
.l512_2:
    vmov.f64 d17, #-1.000000e+00
    vcmp.f64 d0, d17
    vmrs APSR_nzcv, fpscr
    bls .l512_3
    push {r11, lr}
    vmov.f64 d18, #1.000000e+00
    vadd.f64 d16, d0, d18
    vadd.f64 d17, d16, d17
    vsub.f64 d19, d17, d16
    vsub.f64 d17, d0, d17
    vadd.f64 d18, d19, d18
    vadd.f64 d1, d17, d18
    vmov.f64 d0, d16
    bl __lasm_log
    pop {r11, lr}
.l512_0:
    bx lr
.l512_3:
    vcmp.f64 d0, d17
    movw r0, :lower16:.l512_4
    movt r0, :upper16:.l512_4
    vmrs APSR_nzcv, fpscr
    addeq r0, r0, #8
    vldr d0, [r0]
    bx lr
    .section .rodata
    .balign 8
.l512_4:
    .long 0, 2146959360, 0, 4293918720
    .balign 4

log1p.soft:
    movw r3, #0
    mov r2, #0
    movt r3, #32752
    vmov d16, r0, r1
    vmov d17, r2, r3
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    beq .l513_0
    bvs .l513_0
    b .l513_1
.l513_1:
    bfc r1, #31, #1
    vmov d17, r0, r1
    movw r0, #0
    movt r0, #15504
    vmov d18, r2, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bmi .l513_0
    vmov.f64 d17, #-1.000000e+00
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bls .l513_2
    push {r11, lr}
    sub sp, sp, #24
    vmov.f64 d18, #1.000000e+00
    add r0, sp, #8
    vadd.f64 d19, d16, d18
    vadd.f64 d17, d19, d17
    vsub.f64 d20, d17, d19
    vmov r2, r3, d19
    vsub.f64 d16, d16, d17
    vadd.f64 d17, d20, d18
    vadd.f64 d16, d16, d17
    vstr d16, [sp]
    bl __lasm_log
    vldr d16, [sp, #8]
    add sp, sp, #24
    pop {r11, lr}
    b .l513_0
.l513_2:
    vcmp.f64 d16, d17
    movw r0, :lower16:.l513_3
    movt r0, :upper16:.l513_3
    vmrs APSR_nzcv, fpscr
    addeq r0, r0, #8
    vldr d16, [r0]
.l513_0:
    vmov r0, r1, d16
    bx lr
    .section .rodata
    .balign 8
.l513_3:
    .long 0, 2146959360, 0, 4293918720
    .balign 4

pow:
    vmov.f64 d16, #1.000000e+00
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    beq .l514_0
    push {r4, r5, r6, lr}
    vpush {d8, d9, d10}
    vcmp.f64 d1, #0
    vmov.f64 d9, d1
    vmrs APSR_nzcv, fpscr
    beq .l514_1
    vcmp.f64 d0, d9
    vmov.f64 d8, d0
    vmrs APSR_nzcv, fpscr
    bvs .l514_2
    vrintz.f64 d16, d9
    movw r0, #0
    vcmp.f64 d16, d9
    movt r0, #17216
    mov r6, #0
    mov r1, #0
    mov r4, #0
    vmrs APSR_nzcv, fpscr
    vmov d17, r6, r0
    vabs.f64 d10, d9
    mov r0, #0
    vcmp.f64 d10, d17
    movweq r0, #1
    vmrs APSR_nzcv, fpscr
    movwge r1, #1
    orr r5, r1, r0
    bpl .l514_3
    cmp r5, #0
    beq .l514_3
    vmov r0, r1, d9
    bl __aeabi_d2lz
    and r4, r0, #1
.l514_3:
    movw r0, #0
    vabs.f64 d0, d8
    movt r0, #32752
    vmov d16, r6, r0
    vcmp.f64 d10, d16
    vmrs APSR_nzcv, fpscr
    bne .l514_4
    mov r1, #0
    vmov.f64 d16, #1.000000e+00
    vmov d17, r1, r1
    vmov d18, r1, r0
    mov r0, #0
    vcmp.f64 d9, d17
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d0, d16
    movwle r0, #1
    vmrs APSR_nzcv, fpscr
    movwgt r1, #1
    teq r1, r0
    vseleq.f64 d17, d17, d18
    vmrs APSR_nzcv, fpscr
    b .l514_5
.l514_4:
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    beq .l514_6
    mov r1, #0
    vmov d16, r1, r0
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    beq .l514_6
    vmov d16, r1, r1
    mov r2, #0
    eor r3, r5, #1
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    movwmi r2, #1
    tst r2, r3
    bne .l514_7
    vmov.f64 d16, #1.000000e+00
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    beq .l514_8
    mov r2, #1140850688
    vmov d16, r1, r2
    vcmp.f64 d10, d16
    vmrs APSR_nzcv, fpscr
    ble .l514_9
    vmov d17, r1, r1
    vmov.f64 d16, #1.000000e+00
    vcmp.f64 d9, d17
    vmrs APSR_nzcv, fpscr
    vmov d18, r1, r0
    vcmp.f64 d0, d16
    mov r0, #0
    movwle r0, #1
    vmrs APSR_nzcv, fpscr
    movwgt r1, #1
    teq r1, r0
    vseleq.f64 d16, d17, d18
    b .l514_8
.l514_6:
    mov r1, #0
    vmov r2, r3, d8
    vmov d16, r1, r1
    vmov d17, r1, r0
    mov r0, #0
    vcmp.f64 d9, d16
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d8, d16
    lsr r2, r3, #31
    movwpl r0, #1
    vmrs APSR_nzcv, fpscr
    movweq r1, #1
    teq r1, r0
    vseleq.f64 d16, d16, d17
    cmp r4, #0
    vmov r0, r1, d16
    bfi r1, r2, #31, #1
    vmov d17, r0, r1
.l514_5:
    vseleq.f64 d16, d16, d17
.l514_1:
    vpop {d8, d9, d10}
    pop {r4, r5, r6, lr}
.l514_0:
    vmov.f64 d0, d16
    bx lr
.l514_7:
    movw r0, #0
    movt r0, #32760
    vmov d16, r1, r0
    b .l514_1
.l514_9:
    vmov d10, r1, r1
    vmov.f64 d1, d10
    bl __lasm_log
    movw r0, #0
    mov r1, #33554432
    movt r0, #16800
    vmul.f64 d20, d0, d9
    vmov d16, r1, r0
    vmul.f64 d21, d1, d9
    vmul.f64 d17, d0, d16
    vmul.f64 d16, d9, d16
    vsub.f64 d18, d17, d0
    vsub.f64 d19, d16, d9
    vsub.f64 d16, d16, d19
    vsub.f64 d17, d17, d18
    vmov.f64 d18, d20
    vnmls.f64 d18, d16, d17
    vsub.f64 d19, d9, d16
    vmla.f64 d18, d19, d17
    vsub.f64 d17, d0, d17
    vmla.f64 d18, d16, d17
    vmla.f64 d21, d0, d10
    vmla.f64 d18, d19, d17
    vadd.f64 d16, d21, d18
    vadd.f64 d0, d20, d16
    vsub.f64 d17, d20, d0
    vadd.f64 d1, d16, d17
    bl __lasm_exp
    vmov.f64 d16, d0
.l514_8:
    vneg.f64 d17, d16
    cmp r4, #0
    vcmp.f64 d8, #0
    vseleq.f64 d17, d16, d17
    vmrs APSR_nzcv, fpscr
    vmovmi.f64 d16, d17
    b .l514_1
.l514_2:
    vadd.f64 d16, d8, d9
    b .l514_1

pow.soft:
    push {r4, r5, r6, r7, r11, lr}
    vpush {d8, d9, d10}
    sub sp, sp, #24
    vmov.f64 d17, #1.000000e+00
    vmov d8, r0, r1
    vcmp.f64 d8, d17
    vmrs APSR_nzcv, fpscr
    beq .l515_0
    vmov d9, r2, r3
    vcmp.f64 d9, #0
    vmrs APSR_nzcv, fpscr
    beq .l515_0
    vcmp.f64 d8, d9
    vmrs APSR_nzcv, fpscr
    bvs .l515_1
    vrintz.f64 d16, d9
    movw r0, #0
    vcmp.f64 d16, d9
    movt r0, #17216
    mov r7, #0
    mov r4, r1
    mov r1, #0
    mov r5, #0
    vmrs APSR_nzcv, fpscr
    vmov d17, r7, r0
    vabs.f64 d10, d9
    mov r0, #0
    vcmp.f64 d10, d17
    movweq r0, #1
    vmrs APSR_nzcv, fpscr
    movwge r1, #1
    orr r6, r1, r0
    bpl .l515_2
    cmp r6, #0
    beq .l515_2
    mov r0, r2
    mov r1, r3
    bl __aeabi_d2lz
    and r5, r0, #1
.l515_2:
    movw r0, #0
    vabs.f64 d16, d8
    movt r0, #32752
    vmov d17, r7, r0
    vcmp.f64 d10, d17
    vmrs APSR_nzcv, fpscr
    bne .l515_3
    mov r1, #0
    vmov.f64 d17, #1.000000e+00
    vmov d18, r1, r1
    vmov d19, r1, r0
    mov r0, #0
    vcmp.f64 d9, d18
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d16, d17
    movwle r0, #1
    vmrs APSR_nzcv, fpscr
    movwgt r1, #1
    teq r1, r0
    vseleq.f64 d16, d18, d19
    vmrs APSR_nzcv, fpscr
    vseleq.f64 d17, d17, d16
    b .l515_0
.l515_3:
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    beq .l515_4
    mov r1, #0
    vmov d17, r1, r0
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    beq .l515_4
    vmov d17, r1, r1
    mov r2, #0
    eor r3, r6, #1
    vcmp.f64 d8, d17
    vmrs APSR_nzcv, fpscr
    movwmi r2, #1
    tst r2, r3
    bne .l515_5
    vmov.f64 d17, #1.000000e+00
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    beq .l515_6
    mov r1, #1140850688
    mov r4, #0
    vmov d17, r4, r1
    vcmp.f64 d10, d17
    vmrs APSR_nzcv, fpscr
    ble .l515_7
    vmov d18, r4, r4
    vmov.f64 d17, #1.000000e+00
    vcmp.f64 d9, d18
    vmrs APSR_nzcv, fpscr
    vmov d19, r4, r0
    vcmp.f64 d16, d17
    mov r0, #0
    movwle r0, #1
    vmrs APSR_nzcv, fpscr
    movwgt r4, #1
    teq r4, r0
    vseleq.f64 d17, d18, d19
    b .l515_6
.l515_4:
    mov r1, #0
    lsr r2, r4, #31
    vmov d16, r1, r1
    vmov d17, r1, r0
    mov r0, #0
    vcmp.f64 d9, d16
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d8, d16
    movwpl r0, #1
    vmrs APSR_nzcv, fpscr
    movweq r1, #1
    teq r1, r0
    vseleq.f64 d16, d16, d17
    cmp r5, #0
    vmov r0, r1, d16
    bfi r1, r2, #31, #1
    vmov d17, r0, r1
    vseleq.f64 d17, d16, d17
    b .l515_0
.l515_5:
    movw r0, #0
    movt r0, #32760
    vmov d17, r1, r0
    b .l515_0
.l515_7:
    vmov r2, r3, d16
    add r0, sp, #8
    str r4, [sp]
    str r4, [sp, #4]
    bl __lasm_log
    movw r0, #0
    mov r1, #33554432
    movt r0, #16800
    vldr d17, [sp, #8]
    vmov d16, r1, r0
    vldr d18, [sp, #16]
    vmul.f64 d22, d17, d9
    vmul.f64 d19, d9, d16
    vmul.f64 d16, d17, d16
    vsub.f64 d20, d19, d9
    vsub.f64 d21, d16, d17
    vsub.f64 d19, d19, d20
    vsub.f64 d16, d16, d21
    vmov.f64 d20, d22
    vnmls.f64 d20, d19, d16
    vsub.f64 d21, d9, d19
    vmla.f64 d20, d21, d16
    vsub.f64 d16, d17, d16
    vmla.f64 d20, d19, d16
    vmul.f64 d18, d18, d9
    vmov d23, r4, r4
    vmla.f64 d20, d21, d16
    vmla.f64 d18, d17, d23
    vadd.f64 d16, d18, d20
    vadd.f64 d17, d22, d16
    vsub.f64 d18, d22, d17
    vadd.f64 d16, d16, d18
    vmov r0, r1, d17
    vmov r2, r3, d16
    bl __lasm_exp
    vmov d17, r0, r1
.l515_6:
    vneg.f64 d16, d17
    cmp r5, #0
    vcmp.f64 d8, #0
    vseleq.f64 d16, d17, d16
    vmrs APSR_nzcv, fpscr
    vmovmi.f64 d17, d16
.l515_0:
    vmov r0, r1, d17
    add sp, sp, #24
    vpop {d8, d9, d10}
    pop {r4, r5, r6, r7, r11, pc}
.l515_1:
    vadd.f64 d17, d8, d9
    b .l515_0

cbrt:
    push {r11, lr}
    vpush {d8}
    vcmp.f64 d0, #0
    vmov.f64 d8, d0
    vmrs APSR_nzcv, fpscr
    beq .l516_0
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    vabs.f64 d0, d8
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bpl .l516_0
    vmov d1, r0, r0
    bl __lasm_log
    movw r0, #0
    mov r1, #33554432
    movt r0, #16800
    mov r2, #1476395008
    vmov d16, r1, r0
    movw r0, #21845
    movw r1, #21845
    movt r0, #16341
    vmul.f64 d16, d0, d16
    movt r1, #21845
    vsub.f64 d18, d16, d0
    vmov d17, r1, r0
    vsub.f64 d16, d16, d18
    vmul.f64 d19, d0, d17
    vmov.f64 d20, d19
    vmov d18, r2, r0
    movw r0, #21845
    movt r0, #15909
    vmul.f64 d17, d1, d17
    vnmls.f64 d20, d16, d18
    vmov d21, r2, r0
    movw r0, #21845
    movt r0, #15477
    vmls.f64 d20, d16, d21
    vsub.f64 d16, d0, d16
    vmla.f64 d20, d16, d18
    vmov d22, r1, r0
    vmls.f64 d20, d16, d21
    vmla.f64 d17, d0, d22
    vadd.f64 d16, d17, d20
    vadd.f64 d0, d19, d16
    vsub.f64 d17, d19, d0
    vadd.f64 d1, d16, d17
    bl __lasm_exp
    vmov r0, r1, d8
    vmov r0, r2, d0
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d0, r0, r2
    b .l516_1
.l516_0:
    vmov.f64 d0, d8
.l516_1:
    vpop {d8}
    pop {r11, pc}

cbrt.soft:
    push {r4, lr}
    sub sp, sp, #24
    vmov d16, r0, r1
    mov r4, r1
    vcmp.f64 d16, #0
    vmrs APSR_nzcv, fpscr
    beq .l517_0
    movw r2, #0
    mov r1, #0
    movt r2, #32752
    vabs.f64 d16, d16
    vmov d17, r1, r2
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l517_0
    vmov r2, r3, d16
    add r0, sp, #8
    str r1, [sp]
    str r1, [sp, #4]
    bl __lasm_log
    movw r0, #0
    mov r1, #33554432
    movt r0, #16800
    vldr d17, [sp, #8]
    vmov d16, r1, r0
    movw r0, #21845
    movw r1, #21845
    movt r0, #16341
    vmul.f64 d16, d17, d16
    movt r1, #21845
    mov r2, #1476395008
    vsub.f64 d20, d16, d17
    vmov d19, r1, r0
    vldr d18, [sp, #16]
    vsub.f64 d16, d16, d20
    vmul.f64 d21, d17, d19
    vmov.f64 d22, d21
    vmov d20, r2, r0
    movw r0, #21845
    movt r0, #15909
    vmul.f64 d18, d18, d19
    vnmls.f64 d22, d16, d20
    vmov d23, r2, r0
    movw r0, #21845
    movt r0, #15477
    vmls.f64 d22, d16, d23
    vsub.f64 d16, d17, d16
    vmla.f64 d22, d16, d20
    vmov d19, r1, r0
    vmls.f64 d22, d16, d23
    vmla.f64 d18, d17, d19
    vadd.f64 d16, d18, d22
    vadd.f64 d17, d21, d16
    vsub.f64 d18, d21, d17
    vadd.f64 d16, d16, d18
    vmov r0, r1, d17
    vmov r2, r3, d16
    bl __lasm_exp
    lsr r2, r4, #31
    bfi r1, r2, #31, #1
    b .l517_1
.l517_0:
    mov r1, r4
.l517_1:
    add sp, sp, #24
    pop {r4, pc}

__lasm_half_exp:
    vmov.f64 d16, #5.000000e-01
    movw r0, #5447
    movw r1, #33534
    movt r0, #16455
    movt r1, #25899
    movw r2, #40986
    movt r2, #6657
    vmov.f64 d18, d16
    vmov d17, r1, r0
    movw r0, #11842
    movw r1, #0
    movt r0, #49046
    vmla.f64 d18, d0, d17
    movt r1, #65248
    vmov d17, r1, r0
    vrintm.f64 d19, d18
    movw r0, #14831
    movw r1, #0
    vmla.f64 d0, d19, d17
    movt r0, #48538
    movt r1, #13664
    vmov d17, r1, r0
    movw r0, #15478
    movw r1, #32351
    movt r0, #48025
    vmul.f64 d17, d19, d17
    movt r1, #29440
    vadd.f64 d20, d17, d0
    vsub.f64 d21, d20, d0
    vsub.f64 d24, d20, d21
    vmov d22, r1, r0
    mov r0, #0
    vmov d23, r0, r0
    movw r1, #416
    vmla.f64 d23, d19, d22
    movt r1, #16170
    movw r0, #49516
    movt r0, #16214
    vsub.f64 d17, d17, d21
    vsub.f64 d19, d0, d24
    vcvtm.s32.f64 s0, d18
    vadd.f64 d17, d17, d19
    vadd.f64 d17, d23, d17
    vadd.f64 d19, d20, d17
    vmov d21, r2, r1
    movw r1, #27671
    movt r1, #5825
    vsub.f64 d20, d20, d19
    mov r2, #33554432
    vmov d22, r1, r0
    movw r0, #4369
    movw r1, #4369
    vmla.f64 d22, d19, d21
    movt r0, #16257
    movt r1, #4369
    vmov d21, r1, r0
    movw r0, #21845
    movw r1, #21845
    vmla.f64 d21, d19, d22
    movt r0, #16293
    movt r1, #21845
    vmov d22, r1, r0
    movw r0, #21845
    movt r0, #16325
    vmla.f64 d22, d19, d21
    vmov d21, r1, r0
    movw r0, #0
    vmla.f64 d21, d19, d22
    movt r0, #16800
    movw r1, :lower16:__lasm_exp_table
    movt r1, :upper16:__lasm_exp_table
    vmla.f64 d16, d19, d21
    vmul.f64 d21, d19, d19
    vadd.f64 d17, d17, d20
    vmla.f64 d17, d21, d16
    vmov d16, r2, r0
    vmov r0, s0
    vadd.f64 d21, d19, d17
    vsub.f64 d19, d19, d21
    and r2, r0, #31
    vadd.f64 d17, d17, d19
    add r1, r1, r2, lsl #4
    vldr d18, [r1]
    vldr d20, [r1, #8]
    mvn r1, #0
    vmul.f64 d22, d18, d16
    add r0, r1, r0, asr #5
    vmul.f64 d16, d21, d16
    vsub.f64 d23, d22, d18
    vsub.f64 d24, d16, d21
    vmul.f64 d25, d21, d18
    vsub.f64 d16, d16, d24
    vsub.f64 d22, d22, d23
    vmov.f64 d23, d25
    vnmls.f64 d23, d16, d22
    vsub.f64 d24, d21, d16
    vmla.f64 d23, d24, d22
    vsub.f64 d22, d18, d22
    vmla.f64 d23, d16, d22
    vmul.f64 d16, d21, d20
    vmla.f64 d23, d24, d22
    vmla.f64 d16, d17, d18
    vadd.f64 d19, d18, d25
    vsub.f64 d17, d18, d19
    vadd.f64 d18, d20, d23
    vadd.f64 d17, d25, d17
    vadd.f64 d16, d16, d18
    vadd.f64 d16, d17, d16
    vadd.f64 d0, d19, d16
    b scalbn

__lasm_half_exp.soft:
    vmov.f64 d16, #5.000000e-01
    movw r2, #5447
    movt r2, #16455
    mvn r3, #0
    vmov d17, r0, r1
    movw r0, #33534
    movt r0, #25899
    vmov.f64 d19, d16
    movw r1, #0
    movt r1, #65248
    vmov d18, r0, r2
    movw r0, #11842
    movt r0, #49046
    movw r2, #40986
    vmla.f64 d19, d17, d18
    movt r2, #6657
    vmov d18, r1, r0
    vrintm.f64 d20, d19
    movw r0, #14831
    movw r1, #0
    vmla.f64 d17, d20, d18
    movt r0, #48538
    movt r1, #13664
    vcvtm.s32.f64 s0, d19
    vmov d18, r1, r0
    movw r0, #15478
    movw r1, #32351
    movt r0, #48025
    vmul.f64 d18, d20, d18
    movt r1, #29440
    vadd.f64 d21, d18, d17
    vsub.f64 d22, d21, d17
    vsub.f64 d25, d21, d22
    vmov d23, r1, r0
    mov r0, #0
    vmov d24, r0, r0
    movw r1, #416
    vmla.f64 d24, d20, d23
    movt r1, #16170
    movw r0, #49516
    movt r0, #16214
    vsub.f64 d18, d18, d22
    vsub.f64 d17, d17, d25
    vadd.f64 d17, d18, d17
    vadd.f64 d17, d24, d17
    vadd.f64 d18, d21, d17
    vmov d20, r2, r1
    movw r1, #27671
    movt r1, #5825
    mov r2, #33554432
    vmov d22, r1, r0
    movw r0, #4369
    movw r1, #4369
    vmla.f64 d22, d18, d20
    movt r0, #16257
    movt r1, #4369
    vmov d20, r1, r0
    movw r0, #21845
    movw r1, #21845
    vmla.f64 d20, d18, d22
    movt r0, #16293
    movt r1, #21845
    vmov d22, r1, r0
    movw r0, #21845
    movt r0, #16325
    vmla.f64 d22, d18, d20
    vmov d20, r1, r0
    movw r1, #0
    vmla.f64 d20, d18, d22
    movt r1, #16800
    movw r0, :lower16:__lasm_exp_table
    movt r0, :upper16:__lasm_exp_table
    vmla.f64 d16, d18, d20
    vsub.f64 d20, d21, d18
    vmul.f64 d21, d18, d18
    vadd.f64 d17, d17, d20
    vmla.f64 d17, d21, d16
    vmov d16, r2, r1
    vmov r2, s0
    vadd.f64 d21, d18, d17
    vsub.f64 d18, d18, d21
    and r1, r2, #31
    vadd.f64 d17, d17, d18
    add r2, r3, r2, asr #5
    add r0, r0, r1, lsl #4
    vldmia r0, {d19, d20}
    vmul.f64 d22, d19, d16
    vmul.f64 d16, d21, d16
    vsub.f64 d23, d22, d19
    vsub.f64 d24, d16, d21
    vmul.f64 d25, d21, d19
    vsub.f64 d16, d16, d24
    vsub.f64 d22, d22, d23
    vmov.f64 d23, d25
    vnmls.f64 d23, d16, d22
    vsub.f64 d24, d21, d16
    vmla.f64 d23, d24, d22
    vsub.f64 d22, d19, d22
    vmla.f64 d23, d16, d22
    vmul.f64 d16, d21, d20
    vmla.f64 d23, d24, d22
    vmla.f64 d16, d17, d19
    vadd.f64 d18, d19, d25
    vsub.f64 d17, d19, d18
    vadd.f64 d19, d20, d23
    vadd.f64 d17, d25, d17
    vadd.f64 d16, d16, d19
    vadd.f64 d16, d17, d16
    vadd.f64 d16, d18, d16
    vmov r0, r1, d16
    b scalbn

sinh:
    push {r4, lr}
    vpush {d8}
    movw r0, #0
    mov r1, #0
    movt r0, #32752
    vmov.f64 d8, d0
    vmov d16, r1, r0
    vabs.f64 d0, d0
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bpl .l520_0
    movw r2, #0
    movt r2, #15920
    vmov d16, r1, r2
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bmi .l520_0
    movw r1, #31457
    movw r2, #5243
    movt r1, #16276
    movt r2, #18350
    vmov d16, r2, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bpl .l520_1
    vmul.f64 d16, d8, d8
    movw r1, #7651
    movw r2, #50996
    movt r1, #16071
    movt r2, #42326
    movw r0, #416
    movt r0, #16170
    vmov d17, r2, r1
    movw r1, #40986
    movt r1, #6657
    vmov d18, r1, r0
    movw r0, #4369
    movw r1, #4369
    vmla.f64 d18, d16, d17
    movt r0, #16257
    movt r1, #4369
    vmov d17, r1, r0
    movw r0, #21845
    movw r1, #21845
    vmla.f64 d17, d16, d18
    movt r0, #16325
    movt r1, #21845
    vmov d18, r1, r0
    vmla.f64 d18, d16, d17
    vmul.f64 d16, d16, d8
    vmla.f64 d8, d16, d18
.l520_0:
    vmov.f64 d0, d8
    b .l520_2
.l520_1:
    movw r1, #0
    mov r4, #0
    movt r1, #16452
    vmov d16, r4, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l520_3
    movw r1, #14336
    movt r1, #16518
    vmov d16, r4, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l520_4
    vmov d0, r4, r0
    b .l520_5
.l520_3:
    bl __lasm_expm1
    vmov.f64 d16, #1.000000e+00
    movw r0, #0
    movt r0, #16800
    mov r1, #33554432
    vadd.f64 d17, d0, d16
    vsub.f64 d18, d17, d0
    vsub.f64 d19, d17, d18
    vsub.f64 d16, d16, d18
    vsub.f64 d18, d0, d19
    vmov d20, r4, r4
    vadd.f64 d16, d16, d18
    vadd.f64 d19, d1, d20
    vadd.f64 d16, d19, d16
    vadd.f64 d18, d17, d16
    vdiv.f64 d19, d0, d18
    vmov d20, r1, r0
    vmul.f64 d24, d18, d19
    vmul.f64 d21, d18, d20
    vmul.f64 d20, d19, d20
    vsub.f64 d22, d21, d18
    vsub.f64 d23, d20, d19
    vsub.f64 d21, d21, d22
    vsub.f64 d20, d20, d23
    vmov.f64 d22, d24
    vnmls.f64 d22, d21, d20
    vsub.f64 d23, d18, d21
    vmla.f64 d22, d20, d23
    vsub.f64 d20, d19, d20
    vmla.f64 d22, d21, d20
    vmla.f64 d22, d23, d20
    vsub.f64 d20, d0, d24
    vsub.f64 d17, d17, d18
    vsub.f64 d20, d20, d22
    vadd.f64 d16, d16, d17
    vadd.f64 d17, d1, d20
    vmls.f64 d17, d19, d16
    vmov r0, r1, d8
    vdiv.f64 d16, d17, d18
    vadd.f64 d17, d19, d16
    vadd.f64 d18, d0, d17
    vsub.f64 d20, d18, d0
    vsub.f64 d19, d19, d17
    vsub.f64 d21, d18, d20
    vadd.f64 d16, d16, d19
    vsub.f64 d17, d17, d20
    vsub.f64 d19, d0, d21
    vadd.f64 d16, d1, d16
    vadd.f64 d17, d17, d19
    vadd.f64 d16, d16, d17
    vadd.f64 d16, d18, d16
    vmov.f64 d17, #5.000000e-01
    vmul.f64 d16, d16, d17
    vmov r0, r2, d16
    b .l520_6
.l520_4:
    bl __lasm_half_exp
.l520_5:
    vmov r0, r1, d8
    vmov r0, r2, d0
.l520_6:
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d0, r0, r2
.l520_2:
    vpop {d8}
    pop {r4, pc}

sinh.soft:
    push {r4, r5, r11, lr}
    sub sp, sp, #16
    mov r4, r1
    mov r2, r0
    movw r0, #0
    mov r3, r4
    bfc r3, #31, #1
    movt r0, #32752
    mov r1, #0
    vmov d16, r2, r4
    vmov d18, r1, r0
    vmov d17, r2, r3
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l521_0
    movw r5, #0
    movt r5, #15920
    vmov d18, r1, r5
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bmi .l521_0
    movw r1, #31457
    movw r5, #5243
    movt r1, #16276
    movt r5, #18350
    vmov d18, r5, r1
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l521_1
    vmul.f64 d17, d16, d16
    movw r1, #7651
    movw r2, #50996
    movt r1, #16071
    movt r2, #42326
    movw r0, #416
    movt r0, #16170
    vmov d18, r2, r1
    movw r1, #40986
    movt r1, #6657
    vmov d19, r1, r0
    movw r0, #4369
    movw r1, #4369
    vmla.f64 d19, d17, d18
    movt r0, #16257
    movt r1, #4369
    vmov d18, r1, r0
    movw r0, #21845
    movw r1, #21845
    vmla.f64 d18, d17, d19
    movt r0, #16325
    movt r1, #21845
    vmov d19, r1, r0
    vmla.f64 d19, d17, d18
    vmul.f64 d17, d17, d16
    vmla.f64 d16, d17, d19
.l521_0:
    vmov r0, r1, d16
    b .l521_2
.l521_1:
    movw r1, #0
    mov r5, #0
    movt r1, #16452
    vmov d16, r5, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    ble .l521_3
    movw r1, #14336
    movt r1, #16518
    vmov d16, r5, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    ble .l521_4
    vmov d16, r5, r0
    b .l521_5
.l521_3:
    mov r0, sp
    bl __lasm_expm1
    vmov.f64 d16, #1.000000e+00
    movw r0, #0
    movt r0, #16800
    mov r1, #33554432
    vldmia sp, {d17, d18}
    vmov d22, r5, r5
    vadd.f64 d19, d17, d16
    vsub.f64 d20, d19, d17
    vsub.f64 d21, d19, d20
    vsub.f64 d16, d16, d20
    vsub.f64 d20, d17, d21
    vadd.f64 d21, d18, d22
    vadd.f64 d16, d16, d20
    vadd.f64 d16, d21, d16
    vadd.f64 d20, d19, d16
    vdiv.f64 d21, d17, d20
    vmov d22, r1, r0
    vmul.f64 d26, d20, d21
    vmul.f64 d23, d20, d22
    vmul.f64 d22, d21, d22
    vsub.f64 d24, d23, d20
    vsub.f64 d25, d22, d21
    vsub.f64 d23, d23, d24
    vsub.f64 d22, d22, d25
    vmov.f64 d24, d26
    vnmls.f64 d24, d23, d22
    vsub.f64 d25, d20, d23
    vmla.f64 d24, d22, d25
    vsub.f64 d22, d21, d22
    vmla.f64 d24, d23, d22
    vmla.f64 d24, d25, d22
    vsub.f64 d22, d17, d26
    vsub.f64 d19, d19, d20
    vsub.f64 d22, d22, d24
    vadd.f64 d16, d16, d19
    vadd.f64 d19, d18, d22
    vmls.f64 d19, d21, d16
    vdiv.f64 d16, d19, d20
    vadd.f64 d19, d21, d16
    vadd.f64 d20, d17, d19
    vsub.f64 d22, d20, d17
    vsub.f64 d21, d21, d19
    vsub.f64 d23, d20, d22
    vadd.f64 d16, d16, d21
    vsub.f64 d19, d19, d22
    vsub.f64 d17, d17, d23
    vadd.f64 d16, d18, d16
    vadd.f64 d17, d19, d17
    vadd.f64 d16, d16, d17
    vadd.f64 d16, d20, d16
    vmov.f64 d17, #5.000000e-01
    vmul.f64 d16, d16, d17
    b .l521_5
.l521_4:
    mov r0, r2
    mov r1, r3
    bl __lasm_half_exp
    vmov d16, r0, r1
.l521_5:
    vmov r0, r1, d16
    lsr r2, r4, #31
    bfi r1, r2, #31, #1
.l521_2:
    add sp, sp, #16
    pop {r4, r5, r11, pc}

cosh:
    movw r0, #0
    mov r1, #0
    movt r0, #32752
    vabs.f64 d0, d0
    vmov d16, r1, r0
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l522_0:
    movw r2, #0
    movt r2, #16452
    vmov d16, r1, r2
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l522_1
    movw r2, #14336
    movt r2, #16518
    vmov d16, r1, r2
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    vmovgt d0, r1, r0
    bxgt lr
.l522_2:
    b __lasm_half_exp
.l522_1:
    vmov.f64 d16, #5.000000e-01
    movw r0, #5447
    movw r1, #33534
    movt r0, #16455
    movt r1, #25899
    movw r2, #416
    movw r3, #40986
    movt r2, #16170
    vmov.f64 d18, d16
    movt r3, #6657
    vmov d17, r1, r0
    movw r0, #11842
    movw r1, #0
    movt r0, #49046
    vmla.f64 d18, d0, d17
    movt r1, #65248
    vmov d17, r1, r0
    vrintm.f64 d19, d18
    movw r0, #14831
    movw r1, #0
    vmla.f64 d0, d19, d17
    movt r0, #48538
    movt r1, #13664
    vmov d17, r1, r0
    movw r0, #15478
    movw r1, #32351
    movt r0, #48025
    vmul.f64 d17, d19, d17
    movt r1, #29440
    vadd.f64 d20, d17, d0
    vsub.f64 d21, d20, d0
    vsub.f64 d24, d21, d20
    vmov d22, r1, r0
    mov r0, #0
    vmov d23, r0, r0
    movw r1, #49516
    vmla.f64 d23, d19, d22
    movt r1, #16214
    vsub.f64 d17, d17, d21
    vadd.f64 d19, d0, d24
    vcvtm.s32.f64 s0, d18
    vadd.f64 d17, d17, d19
    vadd.f64 d17, d23, d17
    vadd.f64 d19, d20, d17
    vmov d21, r3, r2
    movw r2, #27671
    movt r2, #5825
    vsub.f64 d20, d20, d19
    mov r3, #33554432
    vmov d22, r2, r1
    movw r1, #4369
    movw r2, #4369
    vmla.f64 d22, d19, d21
    movt r1, #16257
    movt r2, #4369
    vmov d21, r2, r1
    movw r1, #21845
    movw r2, #21845
    vmla.f64 d21, d19, d22
    movt r1, #16293
    movt r2, #21845
    vmov d22, r2, r1
    movw r1, #21845
    movt r1, #16325
    vmla.f64 d22, d19, d21
    vmov d21, r2, r1
    movw r1, #0
    vmla.f64 d21, d19, d22
    movt r1, #16800
    movw r2, :lower16:__lasm_exp_table
    movt r2, :upper16:__lasm_exp_table
    vmov.f64 d22, d16
    vmla.f64 d22, d19, d21
    vmul.f64 d21, d19, d19
    vadd.f64 d17, d17, d20
    vmla.f64 d17, d21, d22
    vmov d20, r3, r1
    vmov r1, s0
    vadd.f64 d22, d19, d17
    vmul.f64 d24, d22, d20
    and r3, r1, #31
    add r2, r2, r3, lsl #4
    vsub.f64 d26, d24, d22
    vldr d18, [r2]
    vsub.f64 d24, d24, d26
    vmul.f64 d23, d18, d20
    vsub.f64 d25, d23, d18
    vmul.f64 d27, d22, d18
    vsub.f64 d23, d23, d25
    vmov.f64 d25, d27
    vnmls.f64 d25, d24, d23
    vsub.f64 d26, d22, d24
    vmla.f64 d25, d26, d23
    vsub.f64 d23, d18, d23
    vmla.f64 d25, d24, d23
    vsub.f64 d19, d19, d22
    vldr d21, [r2, #8]
    movw r2, #1023
    vadd.f64 d17, d17, d19
    add r1, r2, r1, lsr #5
    lsl r1, r1, #20
    vmul.f64 d22, d22, d21
    vmla.f64 d25, d26, d23
    vmla.f64 d22, d17, d18
    vadd.f64 d19, d18, d27
    vsub.f64 d17, d18, d19
    vadd.f64 d18, d21, d25
    vadd.f64 d17, d27, d17
    vadd.f64 d18, d22, d18
    vadd.f64 d17, d17, d18
    vmov d21, r0, r1
    vmul.f64 d18, d19, d21
    vmul.f64 d17, d17, d21
    vadd.f64 d19, d18, d17
    vmov.f64 d21, #1.000000e+00
    vdiv.f64 d22, d21, d19
    vmul.f64 d23, d19, d20
    vmul.f64 d20, d22, d20
    vsub.f64 d24, d23, d19
    vsub.f64 d25, d20, d22
    vmul.f64 d26, d19, d22
    vsub.f64 d23, d23, d24
    vsub.f64 d20, d20, d25
    vmov.f64 d24, d26
    vnmls.f64 d24, d23, d20
    vsub.f64 d25, d19, d23
    vmla.f64 d24, d20, d25
    vsub.f64 d20, d22, d20
    vmla.f64 d24, d23, d20
    vmla.f64 d24, d25, d20
    vsub.f64 d18, d18, d19
    vsub.f64 d20, d21, d26
    vadd.f64 d17, d17, d18
    vsub.f64 d18, d20, d24
    vmls.f64 d18, d22, d17
    vdiv.f64 d18, d18, d19
    vadd.f64 d20, d22, d18
    vadd.f64 d21, d19, d20
    vsub.f64 d23, d21, d19
    vsub.f64 d22, d22, d20
    vsub.f64 d24, d21, d23
    vadd.f64 d18, d18, d22
    vsub.f64 d20, d20, d23
    vsub.f64 d19, d19, d24
    vadd.f64 d17, d17, d18
    vadd.f64 d18, d20, d19
    vadd.f64 d17, d17, d18
    vadd.f64 d17, d21, d17
    vmul.f64 d0, d17, d16
    bx lr

cosh.soft:
    movw r12, #0
    bfc r1, #31, #1
    movt r12, #32752
    mov r3, #0
    vmov d16, r3, r12
    vmov d17, r0, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bpl .l523_0
    movw r2, #0
    movt r2, #16452
    vmov d16, r3, r2
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    ble .l523_1
    movw r2, #14336
    movt r2, #16518
    vmov d16, r3, r2
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    ble .l523_2
    vmov d17, r3, r12
    b .l523_0
.l523_1:
    vmov.f64 d16, #5.000000e-01
    movw r0, #5447
    movw r1, #33534
    movt r0, #16455
    movt r1, #25899
    movw r2, #416
    movw r3, #40986
    movt r2, #16170
    vmov.f64 d19, d16
    movt r3, #6657
    vmov d18, r1, r0
    movw r0, #11842
    movw r1, #0
    movt r0, #49046
    vmla.f64 d19, d17, d18
    movt r1, #65248
    vmov d18, r1, r0
    vrintm.f64 d20, d19
    movw r0, #14831
    movw r1, #0
    vmla.f64 d17, d20, d18
    movt r0, #48538
    movt r1, #13664
    vcvtm.s32.f64 s0, d19
    vmov d18, r1, r0
    movw r0, #15478
    movw r1, #32351
    movt r0, #48025
    vmul.f64 d18, d20, d18
    movt r1, #29440
    vadd.f64 d21, d18, d17
    vsub.f64 d22, d21, d17
    vsub.f64 d25, d22, d21
    vmov d23, r1, r0
    mov r0, #0
    vmov d24, r0, r0
    movw r1, #49516
    vmla.f64 d24, d20, d23
    movt r1, #16214
    vsub.f64 d18, d18, d22
    vadd.f64 d17, d17, d25
    vadd.f64 d17, d18, d17
    vadd.f64 d17, d24, d17
    vadd.f64 d18, d21, d17
    vmov d20, r3, r2
    movw r2, #27671
    movt r2, #5825
    mov r3, #33554432
    vmov d22, r2, r1
    movw r1, #4369
    movw r2, #4369
    vmla.f64 d22, d18, d20
    movt r1, #16257
    movt r2, #4369
    vmov d20, r2, r1
    movw r1, #21845
    movw r2, #21845
    vmla.f64 d20, d18, d22
    movt r1, #16293
    movt r2, #21845
    vmov d22, r2, r1
    movw r1, #21845
    movt r1, #16325
    vmla.f64 d22, d18, d20
    vmov d20, r2, r1
    movw r1, #0
    vmla.f64 d20, d18, d22
    movt r1, #16800
    movw r2, :lower16:__lasm_exp_table
    movt r2, :upper16:__lasm_exp_table
    vmov.f64 d22, d16
    vmla.f64 d22, d18, d20
    vsub.f64 d20, d21, d18
    vmul.f64 d21, d18, d18
    vadd.f64 d17, d17, d20
    vmla.f64 d17, d21, d22
    vmov d20, r3, r1
    vmov r1, s0
    vadd.f64 d22, d18, d17
    vmul.f64 d24, d22, d20
    and r3, r1, #31
    add r2, r2, r3, lsl #4
    vsub.f64 d26, d24, d22
    vldr d19, [r2]
    vsub.f64 d24, d24, d26
    vmul.f64 d23, d19, d20
    vsub.f64 d25, d23, d19
    vmul.f64 d27, d22, d19
    vsub.f64 d23, d23, d25
    vmov.f64 d25, d27
    vnmls.f64 d25, d24, d23
    vsub.f64 d26, d22, d24
    vmla.f64 d25, d26, d23
    vsub.f64 d23, d19, d23
    vmla.f64 d25, d24, d23
    vsub.f64 d18, d18, d22
    vldr d21, [r2, #8]
    movw r2, #1023
    vadd.f64 d17, d17, d18
    add r1, r2, r1, lsr #5
    lsl r1, r1, #20
    vmul.f64 d22, d22, d21
    vmla.f64 d25, d26, d23
    vmla.f64 d22, d17, d19
    vadd.f64 d18, d19, d27
    vsub.f64 d17, d19, d18
    vadd.f64 d19, d21, d25
    vadd.f64 d17, d27, d17
    vadd.f64 d19, d22, d19
    vadd.f64 d17, d17, d19
    vmov d21, r0, r1
    vmul.f64 d18, d18, d21
    vmul.f64 d17, d17, d21
    vadd.f64 d19, d18, d17
    vmov.f64 d21, #1.000000e+00
    vdiv.f64 d22, d21, d19
    vmul.f64 d23, d19, d20
    vmul.f64 d20, d22, d20
    vsub.f64 d24, d23, d19
    vsub.f64 d25, d20, d22
    vmul.f64 d26, d19, d22
    vsub.f64 d23, d23, d24
    vsub.f64 d20, d20, d25
    vmov.f64 d24, d26
    vnmls.f64 d24, d23, d20
    vsub.f64 d25, d19, d23
    vmla.f64 d24, d20, d25
    vsub.f64 d20, d22, d20
    vmla.f64 d24, d23, d20
    vmla.f64 d24, d25, d20
    vsub.f64 d18, d18, d19
    vsub.f64 d20, d21, d26
    vadd.f64 d17, d17, d18
    vsub.f64 d18, d20, d24
    vmls.f64 d18, d22, d17
    vdiv.f64 d18, d18, d19
    vadd.f64 d20, d22, d18
    vadd.f64 d21, d19, d20
    vsub.f64 d23, d21, d19
    vsub.f64 d22, d22, d20
    vsub.f64 d24, d21, d23
    vadd.f64 d18, d18, d22
    vsub.f64 d20, d20, d23
    vsub.f64 d19, d19, d24
    vadd.f64 d17, d17, d18
    vadd.f64 d18, d20, d19
    vadd.f64 d17, d17, d18
    vadd.f64 d17, d21, d17
    vmul.f64 d17, d17, d16
.l523_0:
    vmov r0, r1, d17
    bx lr
.l523_2:
    b __lasm_half_exp

tanh:
    push {r11, lr}
    vpush {d8}
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    vabs.f64 d16, d0
    vmov d17, r0, r1
    vmov.f64 d8, d0
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l524_0
    movw r1, #0
    movt r1, #15920
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l524_1
.l524_2:
    vmov.f64 d0, d8
    b .l524_3
.l524_0:
    vcmp.f64 d8, d8
    vmrs APSR_nzcv, fpscr
    bvc .l524_4
    b .l524_2
.l524_1:
    vmov.f64 d17, #2.200000e+01
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    ble .l524_5
.l524_4:
    vmov.f64 d16, #1.000000e+00
.l524_6:
    vmov r0, r1, d8
    vmov r0, r2, d16
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d0, r0, r2
.l524_3:
    vpop {d8}
    pop {r11, pc}
.l524_5:
    movw r0, #31457
    movw r1, #5243
    movt r0, #16260
    movt r1, #18350
    vmov d17, r1, r0
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l524_7
    vmul.f64 d16, d8, d8
    movw r1, #25844
    movw r2, #4346
    movt r1, #49046
    movt r2, #34860
    movw r0, #41402
    movt r0, #16299
    vmov d17, r2, r1
    movw r1, #47644
    movt r1, #7073
    vmov d18, r1, r0
    movw r0, #4369
    movw r1, #4369
    vmla.f64 d18, d16, d17
    movt r0, #16321
    movt r1, #4369
    vmov d17, r1, r0
    movw r0, #21845
    movw r1, #21845
    vmls.f64 d17, d16, d18
    movt r0, #16341
    movt r1, #21845
    vmov d18, r1, r0
    vmls.f64 d18, d16, d17
    vmul.f64 d16, d16, d8
    vmls.f64 d8, d16, d18
    b .l524_2
.l524_7:
    vadd.f64 d0, d16, d16
    bl __lasm_expm1
    vmov.f64 d16, #2.000000e+00
    mov r0, #0
    mov r1, #33554432
    vadd.f64 d17, d0, d16
    vsub.f64 d18, d17, d0
    vsub.f64 d19, d17, d18
    vsub.f64 d16, d16, d18
    vsub.f64 d18, d0, d19
    vmov d20, r0, r0
    movw r0, #0
    vadd.f64 d16, d16, d18
    movt r0, #16800
    vadd.f64 d19, d1, d20
    vadd.f64 d16, d19, d16
    vadd.f64 d18, d17, d16
    vdiv.f64 d19, d0, d18
    vmov d20, r1, r0
    vmul.f64 d24, d18, d19
    vmul.f64 d21, d18, d20
    vmul.f64 d20, d19, d20
    vsub.f64 d22, d21, d18
    vsub.f64 d23, d20, d19
    vsub.f64 d21, d21, d22
    vsub.f64 d20, d20, d23
    vmov.f64 d22, d24
    vnmls.f64 d22, d21, d20
    vsub.f64 d23, d18, d21
    vmla.f64 d22, d20, d23
    vsub.f64 d20, d19, d20
    vmla.f64 d22, d21, d20
    vmla.f64 d22, d23, d20
    vsub.f64 d20, d0, d24
    vsub.f64 d17, d17, d18
    vsub.f64 d20, d20, d22
    vadd.f64 d16, d16, d17
    vadd.f64 d17, d1, d20
    vmls.f64 d17, d19, d16
    vdiv.f64 d16, d17, d18
    vadd.f64 d16, d19, d16
    b .l524_6

tanh.soft:
    push {r4, lr}
    sub sp, sp, #16
    movw r2, #0
    mov r4, r1
    movt r2, #32752
    mov r1, #0
    vmov d18, r1, r2
    mov r2, r4
    bfc r2, #31, #1
    vmov d16, r0, r4
    vmov d17, r0, r2
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l525_0
    movw r0, #0
    movt r0, #15920
    vmov d18, r1, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l525_1
.l525_2:
    vmov r0, r1, d16
    b .l525_3
.l525_0:
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    bvc .l525_4
    b .l525_2
.l525_1:
    vmov.f64 d18, #2.200000e+01
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    ble .l525_5
.l525_4:
    vmov.f64 d16, #1.000000e+00
.l525_6:
    vmov r0, r1, d16
    lsr r2, r4, #31
    bfi r1, r2, #31, #1
.l525_3:
    add sp, sp, #16
    pop {r4, pc}
.l525_5:
    movw r0, #31457
    movw r1, #5243
    movt r0, #16260
    movt r1, #18350
    vmov d18, r1, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l525_7
    vmul.f64 d17, d16, d16
    movw r1, #25844
    movw r2, #4346
    movt r1, #49046
    movt r2, #34860
    movw r0, #41402
    movt r0, #16299
    vmov d18, r2, r1
    movw r1, #47644
    movt r1, #7073
    vmov d19, r1, r0
    movw r0, #4369
    movw r1, #4369
    vmla.f64 d19, d17, d18
    movt r0, #16321
    movt r1, #4369
    vmov d18, r1, r0
    movw r0, #21845
    movw r1, #21845
    vmls.f64 d18, d17, d19
    movt r0, #16341
    movt r1, #21845
    vmov d19, r1, r0
    vmls.f64 d19, d17, d18
    vmul.f64 d17, d17, d16
    vmls.f64 d16, d17, d19
    b .l525_2
.l525_7:
    vadd.f64 d16, d17, d17
    mov r0, sp
    vmov r2, r3, d16
    bl __lasm_expm1
    vmov.f64 d16, #2.000000e+00
    mov r0, #0
    mov r1, #33554432
    vldmia sp, {d17, d18}
    vmov d22, r0, r0
    movw r0, #0
    movt r0, #16800
    vadd.f64 d19, d17, d16
    vsub.f64 d20, d19, d17
    vsub.f64 d21, d19, d20
    vsub.f64 d16, d16, d20
    vsub.f64 d20, d17, d21
    vadd.f64 d21, d18, d22
    vadd.f64 d16, d16, d20
    vadd.f64 d16, d21, d16
    vadd.f64 d20, d19, d16
    vdiv.f64 d21, d17, d20
    vmov d22, r1, r0
    vmul.f64 d26, d20, d21
    vmul.f64 d23, d20, d22
    vmul.f64 d22, d21, d22
    vsub.f64 d24, d23, d20
    vsub.f64 d25, d22, d21
    vsub.f64 d23, d23, d24
    vsub.f64 d22, d22, d25
    vmov.f64 d24, d26
    vnmls.f64 d24, d23, d22
    vsub.f64 d25, d20, d23
    vmla.f64 d24, d22, d25
    vsub.f64 d22, d21, d22
    vmla.f64 d24, d23, d22
    vmla.f64 d24, d25, d22
    vsub.f64 d17, d17, d26
    vsub.f64 d19, d19, d20
    vsub.f64 d17, d17, d24
    vadd.f64 d16, d16, d19
    vadd.f64 d17, d18, d17
    vmls.f64 d17, d21, d16
    vdiv.f64 d16, d17, d20
    vadd.f64 d16, d21, d16
    b .l525_6

asinh:
    push {r11, lr}
    vpush {d8}
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    vmov.f64 d8, d0
    vmov d16, r0, r1
    vabs.f64 d0, d0
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bpl .l526_0
    movw r1, #0
    movt r1, #15920
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bmi .l526_0
    movw r1, #0
    movt r1, #16816
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l526_1
    vmov d1, r0, r0
    bl __lasm_log
    movw r0, #11842
    movw r1, #14831
    movt r0, #16358
    movt r1, #65274
    vmov d16, r1, r0
    movw r0, #48286
    movw r1, #32831
    movt r0, #15482
    vadd.f64 d17, d0, d16
    movt r1, #15161
    vsub.f64 d18, d17, d0
    vsub.f64 d19, d17, d18
    vsub.f64 d16, d16, d18
    vsub.f64 d18, d0, d19
    vmov d20, r1, r0
    vadd.f64 d16, d16, d18
    vadd.f64 d19, d1, d20
    vadd.f64 d16, d19, d16
    vadd.f64 d16, d17, d16
    vmov r0, r1, d8
    vmov r0, r2, d16
    b .l526_2
.l526_1:
    vmul.f64 d16, d8, d8
    movw r0, #31457
    movw r1, #5243
    movt r0, #16260
    movt r1, #18350
    vmov d17, r1, r0
    vcmp.f64 d0, d17
    vmrs APSR_nzcv, fpscr
    bpl .l526_3
    movw r1, #7281
    movw r2, #29127
    movt r1, #49055
    movt r2, #50972
    movw r0, #56173
    vmov d17, r2, r1
    movw r1, #28087
    movt r0, #16294
    movt r1, #46811
    vmov d18, r1, r0
    movw r0, #13107
    movw r1, #13107
    vmla.f64 d18, d16, d17
    movt r0, #16307
    movt r1, #13107
    vmov d17, r1, r0
    movw r0, #21845
    movw r1, #21845
    vmls.f64 d17, d16, d18
    movt r0, #16325
    movt r1, #21845
    vmov d18, r1, r0
    vmls.f64 d18, d16, d17
    vmul.f64 d16, d16, d8
    vmls.f64 d8, d16, d18
.l526_0:
    vmov.f64 d0, d8
    b .l526_4
.l526_3:
    movw r0, #0
    mov r1, #33554432
    movt r0, #16800
    vmov.f64 d20, d16
    vmov d18, r1, r0
    vmov.f64 d21, #1.000000e+00
    vmul.f64 d17, d0, d18
    vsub.f64 d19, d17, d0
    vsub.f64 d17, d17, d19
    vsub.f64 d19, d0, d17
    vnmls.f64 d20, d17, d17
    vmul.f64 d17, d17, d19
    vadd.f64 d22, d16, d21
    vadd.f64 d20, d20, d17
    vsub.f64 d23, d22, d16
    vadd.f64 d17, d17, d20
    vsub.f64 d20, d23, d22
    vmla.f64 d17, d19, d19
    vsub.f64 d19, d21, d23
    vadd.f64 d16, d16, d20
    vadd.f64 d16, d19, d16
    vadd.f64 d16, d16, d17
    vadd.f64 d17, d22, d16
    vsub.f64 d19, d22, d17
    vadd.f64 d16, d16, d19
    vcmp.f64 d17, #0
    vmrs APSR_nzcv, fpscr
    beq .l526_5
    vsqrt.f64 d19, d17
    vmul.f64 d18, d19, d18
    vsub.f64 d20, d18, d19
    vsub.f64 d18, d18, d20
    vmul.f64 d20, d19, d19
    vmov.f64 d22, d20
    vsub.f64 d21, d19, d18
    vnmls.f64 d22, d18, d18
    vmul.f64 d18, d18, d21
    vadd.f64 d22, d22, d18
    vadd.f64 d18, d18, d22
    vmla.f64 d18, d21, d21
    vsub.f64 d17, d17, d20
    vsub.f64 d17, d17, d18
    vadd.f64 d18, d19, d19
    vadd.f64 d16, d16, d17
    vdiv.f64 d16, d16, d18
    vadd.f64 d17, d19, d16
    vsub.f64 d18, d19, d17
    vadd.f64 d16, d16, d18
.l526_5:
    vadd.f64 d18, d0, d17
    vsub.f64 d19, d18, d17
    vsub.f64 d20, d18, d19
    vsub.f64 d19, d0, d19
    vsub.f64 d17, d17, d20
    vadd.f64 d17, d19, d17
    vadd.f64 d16, d16, d17
    vadd.f64 d0, d18, d16
    vsub.f64 d17, d18, d0
    vadd.f64 d1, d16, d17
    bl __lasm_log
    vmov r0, r1, d8
    vmov r0, r2, d0
.l526_2:
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d0, r0, r2
.l526_4:
    vpop {d8}
    pop {r11, pc}

asinh.soft:
    push {r4, lr}
    sub sp, sp, #40
    mov r4, r1
    movw r1, #0
    mov r3, r4
    mov r2, r0
    bfc r3, #31, #1
    movt r1, #32752
    mov r0, #0
    vmov d17, r2, r4
    vmov d18, r0, r1
    vmov d16, r2, r3
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bpl .l527_0
    movw r1, #0
    movt r1, #15920
    vmov d18, r0, r1
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bmi .l527_0
    movw r1, #0
    movt r1, #16816
    vmov d18, r0, r1
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    ble .l527_1
    str r0, [sp]
    str r0, [sp, #4]
    add r0, sp, #24
    bl __lasm_log
    movw r0, #11842
    movw r1, #14831
    movt r0, #16358
    movt r1, #65274
    vmov d16, r1, r0
    vldr d17, [sp, #24]
    movw r0, #48286
    movw r1, #32831
    vadd.f64 d19, d17, d16
    movt r0, #15482
    movt r1, #15161
    vsub.f64 d20, d19, d17
    vsub.f64 d21, d19, d20
    vsub.f64 d16, d16, d20
    vsub.f64 d17, d17, d21
    vldr d18, [sp, #32]
    vmov d22, r1, r0
    vadd.f64 d16, d16, d17
    vadd.f64 d18, d18, d22
    vadd.f64 d16, d18, d16
    vadd.f64 d16, d19, d16
    vmov r0, r1, d16
    b .l527_2
.l527_1:
    vmul.f64 d18, d17, d17
    movw r0, #31457
    movw r1, #5243
    movt r0, #16260
    movt r1, #18350
    vmov d19, r1, r0
    vcmp.f64 d16, d19
    vmrs APSR_nzcv, fpscr
    bpl .l527_3
    movw r1, #7281
    movw r2, #29127
    movt r1, #49055
    movt r2, #50972
    movw r0, #56173
    vmov d16, r2, r1
    movw r1, #28087
    movt r0, #16294
    movt r1, #46811
    vmov d19, r1, r0
    movw r0, #13107
    movw r1, #13107
    vmla.f64 d19, d18, d16
    movt r0, #16307
    movt r1, #13107
    vmov d16, r1, r0
    movw r0, #21845
    movw r1, #21845
    vmls.f64 d16, d18, d19
    movt r0, #16325
    movt r1, #21845
    vmov d19, r1, r0
    vmls.f64 d19, d18, d16
    vmul.f64 d16, d18, d17
    vmls.f64 d17, d16, d19
.l527_0:
    vmov r0, r1, d17
    b .l527_4
.l527_3:
    movw r0, #0
    mov r1, #33554432
    movt r0, #16800
    vmov.f64 d21, d18
    vmov d19, r1, r0
    vmov.f64 d22, #1.000000e+00
    vmul.f64 d17, d16, d19
    vsub.f64 d20, d17, d16
    vsub.f64 d17, d17, d20
    vsub.f64 d20, d16, d17
    vnmls.f64 d21, d17, d17
    vmul.f64 d17, d17, d20
    vadd.f64 d23, d18, d22
    vadd.f64 d21, d21, d17
    vsub.f64 d24, d23, d18
    vadd.f64 d17, d17, d21
    vsub.f64 d21, d24, d23
    vmla.f64 d17, d20, d20
    vsub.f64 d20, d22, d24
    vadd.f64 d18, d18, d21
    vadd.f64 d18, d20, d18
    vadd.f64 d17, d18, d17
    vadd.f64 d18, d23, d17
    vsub.f64 d20, d23, d18
    vadd.f64 d17, d17, d20
    vcmp.f64 d18, #0
    vmrs APSR_nzcv, fpscr
    beq .l527_5
    vsqrt.f64 d20, d18
    vmul.f64 d19, d20, d19
    vsub.f64 d21, d19, d20
    vsub.f64 d19, d19, d21
    vmul.f64 d21, d20, d20
    vmov.f64 d23, d21
    vsub.f64 d22, d20, d19
    vnmls.f64 d23, d19, d19
    vmul.f64 d19, d19, d22
    vadd.f64 d23, d23, d19
    vadd.f64 d19, d19, d23
    vmla.f64 d19, d22, d22
    vsub.f64 d18, d18, d21
    vsub.f64 d18, d18, d19
    vadd.f64 d19, d20, d20
    vadd.f64 d17, d17, d18
    vdiv.f64 d17, d17, d19
    vadd.f64 d18, d20, d17
    vsub.f64 d19, d20, d18
    vadd.f64 d17, d17, d19
.l527_5:
    vadd.f64 d19, d16, d18
    add r0, sp, #8
    vsub.f64 d20, d19, d18
    vsub.f64 d21, d19, d20
    vsub.f64 d16, d16, d20
    vsub.f64 d18, d18, d21
    vadd.f64 d16, d16, d18
    vadd.f64 d16, d17, d16
    vadd.f64 d17, d19, d16
    vmov r2, r3, d17
    vsub.f64 d18, d19, d17
    vadd.f64 d16, d16, d18
    vstr d16, [sp]
    bl __lasm_log
    ldr r0, [sp, #8]
    ldr r1, [sp, #12]
.l527_2:
    lsr r2, r4, #31
    bfi r1, r2, #31, #1
.l527_4:
    add sp, sp, #40
    pop {r4, pc}

acosh:
    vmov.f64 d17, #1.000000e+00
    vcmp.f64 d0, d17
    vmrs APSR_nzcv, fpscr
    bge .l528_0
    vcmp.f64 d0, d0
    movw r0, #0
    movt r0, #32760
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov d16, r1, r0
    vselvs.f64 d16, d0, d16
    b .l528_1
.l528_0:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    beq .l528_1
    push {r11, lr}
    movw r1, #0
    movt r1, #16816
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l528_2
    mov r0, #0
    vmov d1, r0, r0
    bl __lasm_log
    movw r0, #11842
    movw r1, #14831
    movt r0, #16358
    movt r1, #65274
    vmov d16, r1, r0
    movw r0, #48286
    movw r1, #32831
    movt r0, #15482
    vadd.f64 d17, d0, d16
    movt r1, #15161
    vsub.f64 d18, d17, d0
    vsub.f64 d19, d17, d18
    vsub.f64 d16, d16, d18
    vsub.f64 d18, d0, d19
    vmov d20, r1, r0
    vadd.f64 d16, d16, d18
    vadd.f64 d19, d1, d20
    vadd.f64 d16, d19, d16
    vadd.f64 d16, d17, d16
    b .l528_3
.l528_2:
    vmov.f64 d16, #-1.000000e+00
    movw r0, #0
    movt r0, #16800
    mov r1, #33554432
    vadd.f64 d18, d0, d16
    vmov d21, r1, r0
    vadd.f64 d24, d18, d18
    vmul.f64 d19, d18, d21
    vsub.f64 d20, d19, d18
    vsub.f64 d19, d19, d20
    vmul.f64 d20, d18, d18
    vmov.f64 d23, d20
    vsub.f64 d22, d18, d19
    vnmls.f64 d23, d19, d19
    vmul.f64 d19, d19, d22
    vadd.f64 d25, d20, d24
    vadd.f64 d23, d23, d19
    vsub.f64 d26, d25, d20
    vadd.f64 d19, d19, d23
    vsub.f64 d23, d26, d25
    vmla.f64 d19, d22, d22
    vsub.f64 d22, d24, d26
    vadd.f64 d20, d20, d23
    vadd.f64 d20, d22, d20
    vadd.f64 d19, d20, d19
    vadd.f64 d20, d25, d19
    vsub.f64 d22, d25, d20
    vadd.f64 d19, d19, d22
    vcmp.f64 d20, #0
    vmrs APSR_nzcv, fpscr
    beq .l528_4
    vsqrt.f64 d22, d20
    vmul.f64 d21, d22, d21
    vsub.f64 d23, d21, d22
    vsub.f64 d21, d21, d23
    vmul.f64 d23, d22, d22
    vmov.f64 d25, d23
    vsub.f64 d24, d22, d21
    vnmls.f64 d25, d21, d21
    vmul.f64 d21, d21, d24
    vadd.f64 d25, d25, d21
    vadd.f64 d21, d21, d25
    vmla.f64 d21, d24, d24
    vsub.f64 d20, d20, d23
    vsub.f64 d20, d20, d21
    vadd.f64 d21, d22, d22
    vadd.f64 d19, d19, d20
    vdiv.f64 d19, d19, d21
    vadd.f64 d20, d22, d19
    vsub.f64 d21, d22, d20
    vadd.f64 d19, d19, d21
.l528_4:
    vadd.f64 d21, d18, d20
    vsub.f64 d22, d21, d20
    vsub.f64 d23, d21, d22
    vsub.f64 d18, d18, d22
    vsub.f64 d20, d20, d23
    vadd.f64 d18, d18, d20
    vadd.f64 d18, d19, d18
    vadd.f64 d19, d21, d18
    vadd.f64 d0, d19, d17
    vadd.f64 d16, d0, d16
    vsub.f64 d20, d16, d0
    vsub.f64 d21, d21, d19
    vsub.f64 d16, d19, d16
    vadd.f64 d17, d20, d17
    vadd.f64 d18, d18, d21
    vadd.f64 d16, d16, d17
    vadd.f64 d1, d18, d16
    bl __lasm_log
    vmov.f64 d16, d0
.l528_3:
    pop {r11, lr}
.l528_1:
    vmov.f64 d0, d16
    bx lr

acosh.soft:
    vmov.f64 d16, #1.000000e+00
    vmov d18, r0, r1
    vcmp.f64 d18, d16
    vmrs APSR_nzcv, fpscr
    bge .l529_0
    vcmp.f64 d18, d18
    movw r0, #0
    movt r0, #32760
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov d16, r1, r0
    vselvs.f64 d17, d18, d16
    b .l529_1
.l529_0:
    movw r3, #0
    mov r2, r0
    movt r3, #32752
    mov r0, #0
    vmov d17, r0, r3
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    beq .l529_1
    push {r11, lr}
    sub sp, sp, #40
    movw r3, #0
    movt r3, #16816
    vmov d17, r0, r3
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    ble .l529_2
    mov r0, #0
    mov r3, r1
    str r0, [sp]
    str r0, [sp, #4]
    add r0, sp, #24
    bl __lasm_log
    movw r0, #11842
    movw r1, #14831
    movt r0, #16358
    movt r1, #65274
    vmov d16, r1, r0
    vldr d17, [sp, #24]
    movw r0, #48286
    movw r1, #32831
    vadd.f64 d19, d17, d16
    movt r0, #15482
    movt r1, #15161
    vsub.f64 d20, d19, d17
    vsub.f64 d21, d19, d20
    vsub.f64 d16, d16, d20
    vsub.f64 d17, d17, d21
    vldr d18, [sp, #32]
    vmov d22, r1, r0
    vadd.f64 d16, d16, d17
    vadd.f64 d18, d18, d22
    vadd.f64 d16, d18, d16
    vadd.f64 d17, d19, d16
    b .l529_3
.l529_2:
    vmov.f64 d17, #-1.000000e+00
    movw r0, #0
    movt r0, #16800
    mov r1, #33554432
    vadd.f64 d18, d18, d17
    vmov d21, r1, r0
    vadd.f64 d24, d18, d18
    vmul.f64 d19, d18, d21
    vsub.f64 d20, d19, d18
    vsub.f64 d19, d19, d20
    vmul.f64 d20, d18, d18
    vmov.f64 d23, d20
    vsub.f64 d22, d18, d19
    vnmls.f64 d23, d19, d19
    vmul.f64 d19, d19, d22
    vadd.f64 d25, d20, d24
    vadd.f64 d23, d23, d19
    vsub.f64 d26, d25, d20
    vadd.f64 d19, d19, d23
    vsub.f64 d23, d26, d25
    vmla.f64 d19, d22, d22
    vsub.f64 d22, d24, d26
    vadd.f64 d20, d20, d23
    vadd.f64 d20, d22, d20
    vadd.f64 d19, d20, d19
    vadd.f64 d20, d25, d19
    vsub.f64 d22, d25, d20
    vadd.f64 d19, d19, d22
    vcmp.f64 d20, #0
    vmrs APSR_nzcv, fpscr
    beq .l529_4
    vsqrt.f64 d22, d20
    vmul.f64 d21, d22, d21
    vsub.f64 d23, d21, d22
    vsub.f64 d21, d21, d23
    vmul.f64 d23, d22, d22
    vmov.f64 d25, d23
    vsub.f64 d24, d22, d21
    vnmls.f64 d25, d21, d21
    vmul.f64 d21, d21, d24
    vadd.f64 d25, d25, d21
    vadd.f64 d21, d21, d25
    vmla.f64 d21, d24, d24
    vsub.f64 d20, d20, d23
    vsub.f64 d20, d20, d21
    vadd.f64 d21, d22, d22
    vadd.f64 d19, d19, d20
    vdiv.f64 d19, d19, d21
    vadd.f64 d20, d22, d19
    vsub.f64 d21, d22, d20
    vadd.f64 d19, d19, d21
.l529_4:
    vadd.f64 d21, d18, d20
    add r0, sp, #8
    vsub.f64 d22, d21, d20
    vsub.f64 d23, d21, d22
    vsub.f64 d18, d18, d22
    vsub.f64 d20, d20, d23
    vadd.f64 d18, d18, d20
    vadd.f64 d18, d19, d18
    vadd.f64 d19, d21, d18
    vadd.f64 d20, d19, d16
    vadd.f64 d17, d20, d17
    vsub.f64 d22, d17, d20
    vsub.f64 d21, d21, d19
    vsub.f64 d17, d19, d17
    vadd.f64 d16, d22, d16
    vmov r2, r3, d20
    vadd.f64 d18, d18, d21
    vadd.f64 d16, d17, d16
    vadd.f64 d16, d18, d16
    vstr d16, [sp]
    bl __lasm_log
    vldr d17, [sp, #8]
.l529_3:
    add sp, sp, #40
    pop {r11, lr}
.l529_1:
    vmov r0, r1, d17
    bx lr

atanh:
    push {r11, lr}
    vpush {d8}
    vmov.f64 d16, #1.000000e+00
    vabs.f64 d17, d0
    vcmp.f64 d17, d16
    vmov.f64 d8, d0
    vmrs APSR_nzcv, fpscr
    bpl .l530_0
    movw r0, #0
    mov r1, #0
    movt r0, #15920
    vmov d18, r1, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bmi .l530_1
    movw r0, #31457
    movw r1, #5243
    movt r0, #16260
    movt r1, #18350
    vmov d18, r1, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l530_2
    vmul.f64 d16, d8, d8
    movw r1, #29127
    movw r2, #50972
    movt r1, #16316
    movt r2, #7281
    movw r0, #18724
    movt r0, #16322
    vmov d17, r2, r1
    movw r1, #9362
    movt r1, #37449
    vmov d18, r1, r0
    movw r0, #39321
    movw r1, #39322
    vmla.f64 d18, d16, d17
    movt r0, #16329
    movt r1, #39321
    vmov d17, r1, r0
    movw r0, #21845
    movw r1, #21845
    vmla.f64 d17, d16, d18
    movt r0, #16341
    movt r1, #21845
    vmov d18, r1, r0
    vmla.f64 d18, d16, d17
    vmul.f64 d16, d16, d8
    vmla.f64 d8, d16, d18
    b .l530_1
.l530_0:
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bne .l530_3
    vmov r0, r1, d8
    lsr r0, r1, #31
    movw r1, #0
    movt r1, #32752
    bfi r1, r0, #31, #1
    mov r0, #0
    vmov d0, r0, r1
    b .l530_4
.l530_3:
    vcmp.f64 d8, d8
    movw r0, #0
    movt r0, #32760
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov d16, r1, r0
    vselvs.f64 d8, d8, d16
.l530_1:
    vmov.f64 d0, d8
.l530_4:
    vpop {d8}
    pop {r11, pc}
.l530_2:
    vsub.f64 d18, d16, d17
    movw r0, #0
    movt r0, #16800
    mov r1, #33554432
    vadd.f64 d19, d17, d16
    vdiv.f64 d20, d19, d18
    vmov d21, r1, r0
    vmul.f64 d25, d18, d20
    vmul.f64 d22, d18, d21
    vmul.f64 d21, d20, d21
    vsub.f64 d23, d22, d18
    vsub.f64 d24, d21, d20
    vsub.f64 d22, d22, d23
    vsub.f64 d21, d21, d24
    vmov.f64 d23, d25
    vnmls.f64 d23, d22, d21
    vsub.f64 d24, d18, d22
    vmla.f64 d23, d21, d24
    vsub.f64 d21, d20, d21
    vmla.f64 d23, d22, d21
    vmov.f64 d26, #-1.000000e+00
    vadd.f64 d27, d19, d26
    vadd.f64 d26, d18, d26
    vmla.f64 d23, d24, d21
    vsub.f64 d22, d27, d19
    vsub.f64 d29, d26, d18
    vsub.f64 d19, d19, d25
    vneg.f64 d28, d17
    vadd.f64 d21, d22, d16
    vsub.f64 d17, d17, d27
    vsub.f64 d22, d28, d26
    vadd.f64 d16, d29, d16
    vadd.f64 d17, d17, d21
    vsub.f64 d19, d19, d23
    vadd.f64 d16, d22, d16
    vadd.f64 d17, d17, d19
    vmls.f64 d17, d20, d16
    vdiv.f64 d16, d17, d18
    vadd.f64 d0, d20, d16
    vsub.f64 d17, d20, d0
    vadd.f64 d1, d16, d17
    bl __lasm_log
    vmov.f64 d16, #5.000000e-01
    vmul.f64 d16, d0, d16
    vmov r0, r1, d8
    vmov r0, r2, d16
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d0, r0, r2
    b .l530_4

atanh.soft:
    push {r4, lr}
    sub sp, sp, #24
    vmov.f64 d17, #1.000000e+00
    mov r4, r1
    vmov d16, r0, r1
    bfc r1, #31, #1
    vmov d18, r0, r1
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    bpl .l531_0
    movw r0, #0
    mov r1, #0
    movt r0, #15920
    vmov d19, r1, r0
    vcmp.f64 d18, d19
    vmrs APSR_nzcv, fpscr
    bmi .l531_1
    movw r0, #31457
    movw r1, #5243
    movt r0, #16260
    movt r1, #18350
    vmov d19, r1, r0
    vcmp.f64 d18, d19
    vmrs APSR_nzcv, fpscr
    bpl .l531_2
    vmul.f64 d17, d16, d16
    movw r1, #29127
    movw r2, #50972
    movt r1, #16316
    movt r2, #7281
    movw r0, #18724
    movt r0, #16322
    vmov d18, r2, r1
    movw r1, #9362
    movt r1, #37449
    vmov d19, r1, r0
    movw r0, #39321
    movw r1, #39322
    vmla.f64 d19, d17, d18
    movt r0, #16329
    movt r1, #39321
    vmov d18, r1, r0
    movw r0, #21845
    movw r1, #21845
    vmla.f64 d18, d17, d19
    movt r0, #16341
    movt r1, #21845
    vmov d19, r1, r0
    vmla.f64 d19, d17, d18
    vmul.f64 d17, d17, d16
    vmla.f64 d16, d17, d19
    b .l531_1
.l531_0:
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    bne .l531_3
    movw r1, #0
    lsr r0, r4, #31
    movt r1, #32752
    bfi r1, r0, #31, #1
    mov r0, #0
    b .l531_4
.l531_3:
    vcmp.f64 d16, d16
    movw r0, #0
    movt r0, #32760
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov d17, r1, r0
    vselvs.f64 d16, d16, d17
.l531_1:
    vmov r0, r1, d16
.l531_4:
    add sp, sp, #24
    pop {r4, pc}
.l531_2:
    vsub.f64 d16, d17, d18
    movw r0, #0
    movt r0, #16800
    mov r1, #33554432
    vadd.f64 d19, d18, d17
    vdiv.f64 d20, d19, d16
    vmov d21, r1, r0
    add r0, sp, #8
    vmul.f64 d25, d16, d20
    vmul.f64 d22, d16, d21
    vmul.f64 d21, d20, d21
    vsub.f64 d23, d22, d16
    vsub.f64 d24, d21, d20
    vsub.f64 d22, d22, d23
    vsub.f64 d21, d21, d24
    vmov.f64 d23, d25
    vnmls.f64 d23, d22, d21
    vsub.f64 d24, d16, d22
    vmla.f64 d23, d21, d24
    vsub.f64 d21, d20, d21
    vmla.f64 d23, d22, d21
    vmov.f64 d26, #-1.000000e+00
    vadd.f64 d27, d19, d26
    vadd.f64 d26, d16, d26
    vmla.f64 d23, d24, d21
    vsub.f64 d22, d27, d19
    vsub.f64 d29, d26, d16
    vsub.f64 d19, d19, d25
    vneg.f64 d28, d18
    vadd.f64 d21, d22, d17
    vsub.f64 d18, d18, d27
    vsub.f64 d22, d28, d26
    vadd.f64 d17, d29, d17
    vadd.f64 d18, d18, d21
    vsub.f64 d19, d19, d23
    vadd.f64 d17, d22, d17
    vadd.f64 d18, d18, d19
    vmls.f64 d18, d20, d17
    vdiv.f64 d16, d18, d16
    vadd.f64 d17, d20, d16
    vmov r2, r3, d17
    vsub.f64 d18, d20, d17
    vadd.f64 d16, d16, d18
    vstr d16, [sp]
    bl __lasm_log
    vmov.f64 d16, #5.000000e-01
    lsr r2, r4, #31
    vldr d17, [sp, #8]
    vmul.f64 d16, d17, d16
    vmov r0, r1, d16
    bfi r1, r2, #31, #1
    b .l531_4

__lasm_quarters:
    movw r1, #8699
    movw r12, #11544
    movt r1, #16361
    movt r12, #21572
    vmov d17, r12, r1
    vabs.f64 d16, d0
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bls .l532_0
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #84
    movw r1, #0
    mov r4, #0
    movt r1, #16688
    vmov d17, r4, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l532_1
    movw r1, #24368
    movw r2, #51331
    vmov.f64 d16, #5.000000e-01
    movt r1, #16356
    movt r2, #28105
    mov r3, #33554432
    vmov d17, r2, r1
    movw r2, #0
    movt r2, #16800
    movw r1, #8699
    movt r1, #49145
    vmla.f64 d16, d0, d17
    vmov d17, r3, r2
    movw r2, #0
    movt r2, #21568
    vrintm.f64 d19, d16
    vmov d18, r2, r1
    movw r2, #46177
    vmul.f64 d17, d19, d17
    movw r3, #0
    movt r2, #48592
    movt r3, #6752
    movw r1, #6538
    movt r1, #15267
    vmla.f64 d0, d19, d18
    vmov d18, r3, r2
    movw r2, #28787
    vsub.f64 d21, d17, d19
    movt r2, #11779
    vmul.f64 d18, d19, d18
    vmov d20, r2, r1
    mov r2, #805306368
    vadd.f64 d23, d18, d0
    vmul.f64 d22, d19, d20
    vsub.f64 d17, d17, d21
    vmov d21, r2, r1
    movw r1, #51448
    movt r1, #14831
    vsub.f64 d24, d23, d22
    mov r2, #-805306368
    vnmls.f64 d22, d17, d21
    vmov d25, r2, r1
    vsub.f64 d26, d23, d0
    vmls.f64 d22, d17, d25
    vsub.f64 d17, d19, d17
    vsub.f64 d27, d24, d23
    vnmul.f64 d19, d19, d20
    vmla.f64 d22, d17, d21
    vsub.f64 d20, d24, d27
    vsub.f64 d28, d23, d26
    vsub.f64 d21, d0, d28
    vcvtm.s32.f64 s0, d16
    vsub.f64 d18, d18, d26
    vsub.f64 d19, d19, d27
    vsub.f64 d20, d23, d20
    vmls.f64 d22, d17, d25
    vadd.f64 d17, d18, d21
    vadd.f64 d18, d19, d20
    vadd.f64 d17, d17, d18
    vsub.f64 d17, d17, d22
    vadd.f64 d18, d24, d17
    vsub.f64 d19, d24, d18
    vadd.f64 d17, d17, d19
    vstr d18, [r0]
    vstr d17, [r0, #8]
    vmov r0, s0
    and r1, r0, #3
    b .l532_2
.l532_0:
    mov r1, #0
    vstr d0, [r0]
    str r1, [r0, #8]
    str r1, [r0, #12]
    b .l532_3
.l532_1:
    vmov r5, r8, d16
    movw r1, #64459
    add r11, sp, #56
    add r1, r1, r8, lsr #20
    lsr lr, r8, #20
    bfc r8, #20, #12
    ubfx r9, r1, #5, #11
    movw r1, #1077
    cmp lr, r1
    movw r1, :lower16:__lasm_two_over_pi
    movls r9, r4
    movt r1, :upper16:__lasm_two_over_pi
    add r6, r1, r9, lsl #2
.l532_4:
    add r3, r9, r4
    mov r2, #0
    cmp r3, #37
    ldrls r2, [r6, r4, lsl #2]
    str r2, [r11, r4, lsl #2]
    add r4, r4, #1
    cmp r4, #7
    bne .l532_4
    add r10, sp, #20
    mov r2, #0
    mov r7, #0
    mov r3, #0
.l532_5:
    sub r6, r11, r7, lsl #2
    ldr r4, [r6, #24]
    mov r6, r2
    umlal r3, r6, r5, r4
    sub r4, r10, r7, lsl #2
    add r7, r7, #1
    cmp r7, #7
    str r3, [r4, #32]
    mov r3, r6
    bne .l532_5
    orr r3, r8, #1048576
    str r6, [sp, #24]
    mov r5, #0
    mov r6, #0
    mov r7, #0
.l532_6:
    sub r2, r10, r6, lsl #2
    sub r1, r11, r6, lsl #2
    add r6, r6, #1
    ldr r4, [r2, #28]
    ldr r1, [r1, #24]
    adds r4, r7, r4
    adc r7, r5, #0
    cmp r6, #7
    umlal r4, r7, r1, r3
    str r4, [r2, #28]
    bne .l532_6
    sub r1, lr, r9, lsl #5
    movw r2, #1043
    sub r1, r1, r2
    mov r4, #0
    mov lr, sp
    str r7, [sp, #20]
    asr r2, r1, #31
    add r3, r1, r2, lsr #27
    bic r2, r3, #31
    asr r3, r3, #5
    sub r2, r1, r2
    add r1, r10, r3, lsl #2
    add r5, r1, #4
.l532_7:
    cmp r3, #8
    bgt .l532_8
    add r1, r5, r4
    mov r7, #0
    cmp r3, #8
    ldr r6, [r1, #-4]
    beq .l532_9
    ldr r1, [r5, r4]
    b .l532_10
.l532_8:
    mov r7, #0
    mov r6, #0
.l532_9:
    mov r1, #0
.l532_10:
    orr r1, r7, r1
    rsb r7, r2, #32
    add r3, r3, #1
    lsr r7, r1, r7
    orr r6, r7, r6, lsl r2
    subs r7, r2, #32
    lslpl r6, r1, r7
    str r6, [lr, r4]
    add r4, r4, #4
    cmp r4, #20
    bne .l532_7
    ldm sp, {r2, r3}
    cmn r3, #1
    ble .l532_11
    mov r1, r3
    b .l532_12
.l532_11:
    add r1, lr, #4
    mov r7, #0
.l532_13:
    ldr r6, [r1, r7, lsl #2]
    mvn r6, r6
    str r6, [r1, r7, lsl #2]
    add r7, r7, #1
    cmp r7, #4
    bne .l532_13
    ldr r1, [sp, #4]
    add r2, r2, #1
.l532_12:
    vldr s4, [sp, #12]
    movw r7, #0
    vldr s2, [sp, #8]
    movw r6, #0
    vldr s6, [sp, #16]
    movt r7, #14320
    vcvt.f64.u32 d17, s4
    movt r6, #15856
    vmov s4, r1
    mov r1, #0
    vcvt.f64.u32 d16, s6
    vcvt.f64.u32 d18, s4
    vcvt.f64.u32 d19, s2
    vmov d20, r1, r6
    movw r6, #0
    vmov d22, r1, r7
    movw r7, #0
    movt r6, #14832
    movt r7, #15344
    vmov d21, r1, r6
    mov r6, #33554432
    vmov d23, r1, r7
    movw r7, #0
    vmul.f64 d16, d16, d22
    movt r7, #16800
    vmul.f64 d17, d17, d21
    vmul.f64 d18, d18, d20
    vmul.f64 d19, d19, d23
    vadd.f64 d20, d17, d16
    vadd.f64 d21, d18, d19
    vsub.f64 d22, d20, d17
    vsub.f64 d23, d21, d18
    vadd.f64 d24, d21, d20
    vsub.f64 d25, d20, d22
    vsub.f64 d26, d21, d23
    vsub.f64 d27, d24, d21
    vsub.f64 d16, d16, d22
    vsub.f64 d17, d17, d25
    vsub.f64 d19, d19, d23
    vsub.f64 d18, d18, d26
    vsub.f64 d22, d24, d27
    vadd.f64 d16, d16, d17
    vadd.f64 d17, d19, d18
    vsub.f64 d18, d20, d27
    vsub.f64 d19, d21, d22
    vadd.f64 d16, d17, d16
    vadd.f64 d17, d18, d19
    vadd.f64 d16, d17, d16
    vadd.f64 d17, d24, d16
    vmov d18, r6, r7
    movw r7, #8699
    movt r7, #16377
    mov r6, #1476395008
    vmul.f64 d18, d17, d18
    vsub.f64 d20, d18, d17
    vmov d19, r12, r7
    vsub.f64 d18, d18, d20
    vmul.f64 d21, d17, d19
    vmov.f64 d23, d21
    vmov d20, r6, r7
    movw r7, #56983
    movt r7, #15949
    mov r6, #1073741824
    vnmls.f64 d23, d18, d20
    vsub.f64 d22, d24, d17
    vmov d24, r6, r7
    movw r7, #42534
    vadd.f64 d16, d16, d22
    movw r6, #23559
    movt r7, #15505
    movt r6, #13076
    vmls.f64 d23, d18, d24
    vsub.f64 d18, d17, d18
    vmla.f64 d23, d18, d20
    vmul.f64 d16, d16, d19
    vmov d19, r6, r7
    mov r7, #0
    vmls.f64 d23, d18, d24
    vmla.f64 d16, d17, d19
    vadd.f64 d16, d16, d23
    vadd.f64 d17, d21, d16
    vsub.f64 d18, d21, d17
    vadd.f64 d16, d16, d18
    vmov d18, r1, r1
    vneg.f64 d19, d17
    vcmp.f64 d0, d18
    vmrs APSR_nzcv, fpscr
    vneg.f64 d20, d16
    vcmp.f64 d0, #0
    movwmi r7, #1
    cmn r3, #1
    movwgt r1, #1
    eors r1, r7, r1
    vseleq.f64 d17, d19, d17
    vseleq.f64 d16, d20, d16
    vmrs APSR_nzcv, fpscr
    vstr d17, [r0]
    vstr d16, [r0, #8]
    rsbmi r2, r2, #0
    and r1, r2, #3
.l532_2:
    add sp, sp, #84
    pop {r4, r5, r6, r7, r8, r9, r10, r11, lr}
.l532_3:
    mov r0, r1
    bx lr

__lasm_quarters.soft:
    movw r3, #8699
    movw r12, #11544
    vmov d16, r0, r1
    bfc r1, #31, #1
    movt r3, #16361
    movt r12, #21572
    vmov d18, r12, r3
    vmov d17, r0, r1
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bls .l533_0
    push {r4, r5, r6, r7, r8, r9, r10, lr}
    sub sp, sp, #84
    movw r3, #0
    mov r5, #0
    movt r3, #16688
    vmov d18, r5, r3
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l533_1
    movw r0, #24368
    movw r1, #51331
    vmov.f64 d17, #5.000000e-01
    movt r0, #16356
    movt r1, #28105
    mov r3, #33554432
    vmov d18, r1, r0
    movw r1, #0
    movt r1, #16800
    movw r0, #8699
    movt r0, #49145
    vmla.f64 d17, d16, d18
    vmov d18, r3, r1
    movw r1, #0
    movt r1, #21568
    vrintm.f64 d20, d17
    vmov d19, r1, r0
    movw r1, #46177
    vmul.f64 d18, d20, d18
    movw r3, #0
    movt r1, #48592
    movt r3, #6752
    movw r0, #6538
    vcvtm.s32.f64 s0, d17
    movt r0, #15267
    vmla.f64 d16, d20, d19
    vmov d19, r3, r1
    movw r1, #28787
    vsub.f64 d22, d18, d20
    movt r1, #11779
    vmul.f64 d19, d20, d19
    vmov d21, r1, r0
    mov r1, #805306368
    vadd.f64 d24, d19, d16
    vmul.f64 d23, d20, d21
    vsub.f64 d18, d18, d22
    vmov d22, r1, r0
    movw r0, #51448
    movt r0, #14831
    vsub.f64 d25, d24, d23
    mov r1, #-805306368
    vnmls.f64 d23, d18, d22
    vmov d26, r1, r0
    vsub.f64 d27, d24, d16
    vmls.f64 d23, d18, d26
    vsub.f64 d18, d20, d18
    vsub.f64 d28, d25, d24
    vnmul.f64 d20, d20, d21
    vmla.f64 d23, d18, d22
    vsub.f64 d21, d25, d28
    vsub.f64 d29, d24, d27
    vsub.f64 d19, d19, d27
    vsub.f64 d16, d16, d29
    vsub.f64 d20, d20, d28
    vsub.f64 d21, d24, d21
    vmls.f64 d23, d18, d26
    vadd.f64 d16, d19, d16
    vadd.f64 d18, d20, d21
    vadd.f64 d16, d16, d18
    vsub.f64 d16, d16, d23
    vadd.f64 d18, d25, d16
    vsub.f64 d19, d25, d18
    vadd.f64 d16, d16, d19
    vstr d18, [r2]
    vmov r0, s0
    vstr d16, [r2, #8]
    b .l533_2
.l533_0:
    mov r0, #0
    vstr d16, [r2]
    str r0, [r2, #8]
    str r0, [r2, #12]
    bx lr
.l533_1:
    movw r3, #64459
    lsr lr, r1, #20
    add r3, r3, r1, lsr #20
    bfc r1, #20, #12
    add r10, sp, #56
    ubfx r8, r3, #5, #11
    movw r3, #1077
    cmp lr, r3
    movw r3, :lower16:__lasm_two_over_pi
    movls r8, r5
    movt r3, :upper16:__lasm_two_over_pi
    add r6, r3, r8, lsl #2
.l533_3:
    add r7, r8, r5
    mov r3, #0
    cmp r7, #37
    ldrls r3, [r6, r5, lsl #2]
    str r3, [r10, r5, lsl #2]
    add r5, r5, #1
    cmp r5, #7
    bne .l533_3
    add r9, sp, #20
    mov r5, #0
    mov r7, #0
    mov r3, #0
.l533_4:
    sub r6, r10, r7, lsl #2
    ldr r4, [r6, #24]
    mov r6, r5
    umlal r3, r6, r0, r4
    sub r4, r9, r7, lsl #2
    add r7, r7, #1
    cmp r7, #7
    str r3, [r4, #32]
    mov r3, r6
    bne .l533_4
    orr r0, r1, #1048576
    str r6, [sp, #24]
    mov r1, #0
    mov r6, #0
    mov r7, #0
.l533_5:
    sub r3, r9, r6, lsl #2
    sub r5, r10, r6, lsl #2
    add r6, r6, #1
    ldr r4, [r3, #28]
    ldr r5, [r5, #24]
    adds r4, r7, r4
    adc r7, r1, #0
    cmp r6, #7
    umlal r4, r7, r5, r0
    str r4, [r3, #28]
    bne .l533_5
    sub r0, lr, r8, lsl #5
    movw r1, #1043
    sub r0, r0, r1
    mov r4, #0
    mov lr, sp
    str r7, [sp, #20]
    asr r1, r0, #31
    add r1, r0, r1, lsr #27
    bic r3, r1, #31
    asr r1, r1, #5
    sub r0, r0, r3
    add r3, r9, r1, lsl #2
    add r5, r3, #4
.l533_6:
    cmp r1, #8
    bgt .l533_7
    add r3, r5, r4
    mov r7, #0
    cmp r1, #8
    ldr r6, [r3, #-4]
    beq .l533_8
    ldr r3, [r5, r4]
    b .l533_9
.l533_7:
    mov r7, #0
    mov r6, #0
.l533_8:
    mov r3, #0
.l533_9:
    orr r3, r7, r3
    rsb r7, r0, #32
    add r1, r1, #1
    lsr r7, r3, r7
    orr r6, r7, r6, lsl r0
    subs r7, r0, #32
    lslpl r6, r3, r7
    str r6, [lr, r4]
    add r4, r4, #4
    cmp r4, #20
    bne .l533_6
    ldm sp, {r0, r1}
    cmn r1, #1
    ble .l533_10
    mov r3, r1
    b .l533_11
.l533_10:
    add r3, lr, #4
    mov r7, #0
.l533_12:
    ldr r6, [r3, r7, lsl #2]
    mvn r6, r6
    str r6, [r3, r7, lsl #2]
    add r7, r7, #1
    cmp r7, #4
    bne .l533_12
    ldr r3, [sp, #4]
    add r0, r0, #1
.l533_11:
    vldr s2, [sp, #12]
    movw r7, #0
    vldr s0, [sp, #8]
    movw r6, #0
    vldr s4, [sp, #16]
    movt r7, #14320
    vcvt.f64.u32 d18, s2
    movt r6, #15856
    vmov s2, r3
    mov r3, #0
    vcvt.f64.u32 d17, s4
    vcvt.f64.u32 d19, s2
    vcvt.f64.u32 d20, s0
    vmov d21, r3, r6
    movw r6, #0
    vmov d23, r3, r7
    movw r7, #0
    movt r6, #14832
    movt r7, #15344
    vmov d22, r3, r6
    mov r6, #33554432
    vmov d24, r3, r7
    movw r7, #0
    vmul.f64 d17, d17, d23
    movt r7, #16800
    vmul.f64 d18, d18, d22
    vmul.f64 d19, d19, d21
    vmul.f64 d20, d20, d24
    vadd.f64 d21, d18, d17
    vadd.f64 d22, d19, d20
    vsub.f64 d23, d21, d18
    vsub.f64 d24, d22, d19
    vadd.f64 d25, d22, d21
    vsub.f64 d26, d21, d23
    vsub.f64 d27, d22, d24
    vsub.f64 d28, d25, d22
    vsub.f64 d17, d17, d23
    vsub.f64 d18, d18, d26
    vsub.f64 d20, d20, d24
    vsub.f64 d19, d19, d27
    vsub.f64 d23, d25, d28
    vadd.f64 d17, d17, d18
    vadd.f64 d18, d20, d19
    vsub.f64 d19, d21, d28
    vsub.f64 d20, d22, d23
    vadd.f64 d17, d18, d17
    vadd.f64 d18, d19, d20
    vadd.f64 d17, d18, d17
    vadd.f64 d18, d25, d17
    vmov d19, r6, r7
    movw r7, #8699
    movt r7, #16377
    mov r6, #1476395008
    vmul.f64 d19, d18, d19
    vsub.f64 d21, d19, d18
    vmov d20, r12, r7
    vsub.f64 d19, d19, d21
    vmul.f64 d22, d18, d20
    vmov.f64 d24, d22
    vmov d21, r6, r7
    movw r7, #56983
    movt r7, #15949
    mov r6, #1073741824
    vnmls.f64 d24, d19, d21
    vsub.f64 d23, d25, d18
    vmov d25, r6, r7
    movw r7, #42534
    vadd.f64 d17, d17, d23
    movw r6, #23559
    movt r7, #15505
    movt r6, #13076
    vmls.f64 d24, d19, d25
    vsub.f64 d19, d18, d19
    vmla.f64 d24, d19, d21
    vmul.f64 d17, d17, d20
    vmov d20, r6, r7
    mov r7, #0
    vmls.f64 d24, d19, d25
    vmla.f64 d17, d18, d20
    vadd.f64 d17, d17, d24
    vadd.f64 d18, d22, d17
    vsub.f64 d19, d22, d18
    vadd.f64 d17, d17, d19
    vmov d19, r3, r3
    vneg.f64 d20, d18
    vcmp.f64 d16, d19
    vmrs APSR_nzcv, fpscr
    vneg.f64 d21, d17
    vcmp.f64 d16, #0
    movwmi r7, #1
    cmn r1, #1
    movwgt r3, #1
    eors r1, r7, r3
    vseleq.f64 d18, d20, d18
    vseleq.f64 d17, d21, d17
    vmrs APSR_nzcv, fpscr
    vstr d18, [r2]
    vstr d17, [r2, #8]
    rsbmi r0, r0, #0
.l533_2:
    and r0, r0, #3
    add sp, sp, #84
    pop {r4, r5, r6, r7, r8, r9, r10, pc}

__lasm_sin:
    vmul.f64 d16, d0, d0
    movw r1, #21191
    movw r2, #44362
    movt r1, #15593
    movt r2, #28720
    movw r0, #59379
    movt r0, #48490
    vmov d17, r2, r1
    movw r1, #47135
    movt r1, #59187
    vmov.f64 d19, #-5.000000e-01
    vmov d18, r1, r0
    movw r0, #4678
    movw r1, #27913
    vmla.f64 d18, d16, d17
    movt r0, #15846
    movt r1, #5032
    vmov d17, r1, r0
    movw r0, #58949
    movw r1, #17636
    vmla.f64 d17, d16, d18
    movt r0, #48730
    movt r1, #26613
    vmov d18, r1, r0
    movw r0, #7651
    movw r1, #50996
    vmla.f64 d18, d16, d17
    movt r0, #16071
    movt r1, #42326
    vmov d17, r1, r0
    movw r0, #416
    movw r1, #40986
    vmla.f64 d17, d16, d18
    movt r0, #48938
    movt r1, #6657
    vmov d18, r1, r0
    movw r0, #4369
    movw r1, #4369
    vmla.f64 d18, d16, d17
    movt r0, #16257
    movt r1, #4369
    vmov d17, r1, r0
    movw r0, #21845
    movw r1, #21845
    vmla.f64 d17, d16, d18
    movt r0, #49093
    movt r1, #21845
    vmov d18, r1, r0
    vmla.f64 d18, d16, d17
    vmov.f64 d20, #1.000000e+00
    vmul.f64 d17, d0, d16
    vmla.f64 d20, d16, d19
    vmul.f64 d16, d17, d18
    vmla.f64 d16, d1, d20
    vadd.f64 d0, d0, d16
    bx lr

__lasm_sin.soft:
    vmov d16, r0, r1
    movw r1, #21191
    movw r0, #44362
    movt r1, #15593
    vmul.f64 d17, d16, d16
    movt r0, #28720
    movw r12, #59379
    movt r12, #48490
    vmov d18, r0, r1
    movw r0, #47135
    movt r0, #59187
    movw r1, #27913
    vmov d19, r0, r12
    movw r0, #4678
    movt r0, #15846
    vmla.f64 d19, d17, d18
    movt r1, #5032
    vmov d18, r1, r0
    movw r0, #58949
    movw r1, #17636
    vmla.f64 d18, d17, d19
    movt r0, #48730
    movt r1, #26613
    vmov d19, r1, r0
    movw r0, #7651
    movw r1, #50996
    vmla.f64 d19, d17, d18
    movt r0, #16071
    movt r1, #42326
    vmov d18, r1, r0
    movw r0, #416
    movw r1, #40986
    vmla.f64 d18, d17, d19
    movt r0, #48938
    movt r1, #6657
    vmov d19, r1, r0
    movw r0, #4369
    movw r1, #4369
    vmla.f64 d19, d17, d18
    movt r0, #16257
    movt r1, #4369
    vmov d18, r1, r0
    movw r0, #21845
    movw r1, #21845
    vmla.f64 d18, d17, d19
    movt r0, #49093
    movt r1, #21845
    vmov d19, r1, r0
    vmla.f64 d19, d17, d18
    vmov.f64 d20, #-5.000000e-01
    vmov.f64 d21, #1.000000e+00
    vmul.f64 d18, d17, d16
    vmla.f64 d21, d17, d20
    vmul.f64 d17, d18, d19
    vmov d18, r2, r3
    vmla.f64 d17, d21, d18
    vadd.f64 d16, d17, d16
    vmov r0, r1, d16
    bx lr

__lasm_cos:
    vmul.f64 d16, d0, d0
    movw r1, #59379
    movw r2, #47135
    movt r1, #15658
    movt r2, #59187
    movw r0, #14708
    movt r0, #48553
    vmov d17, r2, r1
    movw r1, #31901
    movt r1, #43200
    vmov d18, r1, r0
    movw r0, #61144
    movw r1, #55448
    vmla.f64 d18, d16, d17
    movt r0, #15905
    movt r1, #61432
    vmov d17, r1, r0
    movw r0, #32335
    movw r1, #40796
    vmla.f64 d17, d16, d18
    movt r0, #48786
    movt r1, #46968
    vmov d18, r1, r0
    movw r0, #416
    movw r1, #40986
    vmla.f64 d18, d16, d17
    movt r0, #16122
    movt r1, #6657
    vmov d17, r1, r0
    movw r0, #49516
    vmla.f64 d17, d16, d18
    movw r1, #27671
    movt r0, #48982
    movt r1, #5825
    vmov.f64 d18, #-5.000000e-01
    vmov d19, r1, r0
    movw r0, #21845
    vmla.f64 d19, d16, d17
    movw r1, #21845
    movt r0, #16293
    movt r1, #21845
    vmul.f64 d18, d16, d18
    vmov.f64 d17, #1.000000e+00
    vadd.f64 d21, d18, d17
    vmov d20, r1, r0
    vmla.f64 d20, d16, d19
    vsub.f64 d17, d17, d21
    vmul.f64 d16, d16, d16
    vadd.f64 d17, d18, d17
    vmla.f64 d17, d16, d20
    vmls.f64 d17, d0, d1
    vadd.f64 d0, d21, d17
    bx lr

__lasm_cos.soft:
    vmov d16, r0, r1
    movw r1, #59379
    movw r0, #47135
    movt r1, #15658
    vmul.f64 d17, d16, d16
    movt r0, #59187
    movw r12, #14708
    movt r12, #48553
    vmov d18, r0, r1
    movw r0, #31901
    movt r0, #43200
    movw r1, #55448
    vmov d19, r0, r12
    movw r0, #61144
    movt r0, #15905
    vmla.f64 d19, d17, d18
    movt r1, #61432
    vmov d18, r1, r0
    movw r0, #32335
    movw r1, #40796
    vmla.f64 d18, d17, d19
    movt r0, #48786
    movt r1, #46968
    vmov d19, r1, r0
    movw r0, #416
    movw r1, #40986
    vmla.f64 d19, d17, d18
    movt r0, #16122
    movt r1, #6657
    vmov d18, r1, r0
    movw r0, #49516
    vmla.f64 d18, d17, d19
    movw r1, #27671
    movt r0, #48982
    movt r1, #5825
    vmov.f64 d19, #-5.000000e-01
    vmov d20, r1, r0
    movw r0, #21845
    vmla.f64 d20, d17, d18
    movw r1, #21845
    movt r0, #16293
    movt r1, #21845
    vmul.f64 d19, d17, d19
    vmov.f64 d18, #1.000000e+00
    vadd.f64 d22, d19, d18
    vmov d21, r1, r0
    vmla.f64 d21, d17, d20
    vsub.f64 d18, d18, d22
    vmul.f64 d17, d17, d17
    vadd.f64 d18, d19, d18
    vmla.f64 d18, d17, d21
    vmov d17, r2, r3
    vmls.f64 d18, d16, d17
    vadd.f64 d16, d22, d18
    vmov r0, r1, d16
    bx lr

sin:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    vabs.f64 d16, d0
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l538_0
    mov r1, #1044381696
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bxmi lr
.l538_1:
    push {r4, lr}
    sub sp, sp, #16
    mov r0, sp
    bl __lasm_quarters
    vldmia sp, {d0, d1}
    mov r4, r0
    tst r0, #1
    bne .l538_2
    bl __lasm_sin
    b .l538_3
.l538_0:
    vcmp.f64 d0, d0
    movw r1, #0
    movt r1, #32760
    vmrs APSR_nzcv, fpscr
    vmov d16, r0, r1
    vselvs.f64 d0, d0, d16
    bx lr
.l538_2:
    bl __lasm_cos
.l538_3:
    vmov.f64 d16, d0
    cmp r4, #2
    vneg.f64 d0, d0
    vmovlo.f64 d0, d16
    add sp, sp, #16
    pop {r4, lr}
    bx lr

sin.soft:
    movw r3, #0
    mov r2, #0
    movt r3, #32752
    vmov d16, r0, r1
    vmov d18, r2, r3
    mov r3, r1
    bfc r3, #31, #1
    vmov d17, r0, r3
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l539_0
    mov r3, #1044381696
    vmov d18, r2, r3
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bmi .l539_1
    push {r4, lr}
    sub sp, sp, #16
    mov r2, sp
    bl __lasm_quarters
    mov r4, r0
    ldm sp, {r0, r1, r2, r3}
    tst r4, #1
    bne .l539_2
    bl __lasm_sin
    b .l539_3
.l539_0:
    vcmp.f64 d16, d16
    movw r0, #0
    movt r0, #32760
    vmrs APSR_nzcv, fpscr
    vmov d17, r2, r0
    vselvs.f64 d16, d16, d17
    b .l539_1
.l539_2:
    bl __lasm_cos
.l539_3:
    vmov d17, r0, r1
    cmp r4, #2
    vneg.f64 d16, d17
    vmovlo.f64 d16, d17
    add sp, sp, #16
    pop {r4, lr}
.l539_1:
    vmov r0, r1, d16
    bx lr

cos:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    vabs.f64 d17, d0
    vmov d16, r0, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bpl .l540_0
    push {r4, lr}
    sub sp, sp, #16
    mov r0, sp
    bl __lasm_quarters
    vldmia sp, {d0, d1}
    add r4, r0, #1
    tst r0, #1
    bne .l540_1
    bl __lasm_cos
    b .l540_2
.l540_0:
    vcmp.f64 d0, d0
    movw r1, #0
    movt r1, #32760
    vmrs APSR_nzcv, fpscr
    vmov d16, r0, r1
    vselvs.f64 d0, d0, d16
    bx lr
.l540_1:
    bl __lasm_sin
.l540_2:
    vneg.f64 d16, d0
    tst r4, #2
    vseleq.f64 d0, d0, d16
    add sp, sp, #16
    pop {r4, pc}

cos.soft:
    movw r3, #0
    mov r2, #0
    movt r3, #32752
    vmov d16, r0, r1
    vmov d17, r2, r3
    mov r3, r1
    bfc r3, #31, #1
    vmov d18, r0, r3
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    bpl .l541_0
    push {r4, lr}
    sub sp, sp, #16
    mov r2, sp
    bl __lasm_quarters
    mov r12, r0
    ldm sp, {r0, r1, r2, r3}
    add r4, r12, #1
    tst r12, #1
    bne .l541_1
    bl __lasm_cos
    b .l541_2
.l541_0:
    vcmp.f64 d16, d16
    movw r0, #0
    movt r0, #32760
    vmrs APSR_nzcv, fpscr
    vmov d17, r2, r0
    vselvs.f64 d16, d16, d17
    b .l541_3
.l541_1:
    bl __lasm_sin
.l541_2:
    vmov d16, r0, r1
    tst r4, #2
    vneg.f64 d17, d16
    vseleq.f64 d16, d16, d17
    add sp, sp, #16
    pop {r4, lr}
.l541_3:
    vmov r0, r1, d16
    bx lr

sincos:
    push {r4, r5, r6, r7, r11, lr}
    vpush {d8, d9, d10}
    sub sp, sp, #16
    mov r5, r0
    movw r0, #0
    movt r0, #32752
    mov r7, #0
    vmov d16, r7, r0
    mov r4, r1
    vabs.f64 d10, d0
    vcmp.f64 d10, d16
    vmov.f64 d8, d0
    vmrs APSR_nzcv, fpscr
    bpl .l542_0
    vmov.f64 d0, d8
    mov r0, sp
    bl __lasm_quarters
    mov r6, r0
    mov r0, #1044381696
    vmov d16, r7, r0
    vldr d9, [sp]
    vcmp.f64 d10, d16
    vmrs APSR_nzcv, fpscr
    bpl .l542_1
    vldr d10, [sp, #8]
    b .l542_2
.l542_0:
    vcmp.f64 d8, d8
    movw r0, #0
    movt r0, #32760
    vmrs APSR_nzcv, fpscr
    vmov d16, r7, r0
    vselvs.f64 d16, d8, d16
    vstr d16, [r4]
    vstr d16, [r5]
    b .l542_3
.l542_1:
    vldr d10, [sp, #8]
    vmov.f64 d0, d9
    vmov.f64 d1, d10
    bl __lasm_sin
    vmov.f64 d8, d0
.l542_2:
    vmov.f64 d0, d9
    vmov.f64 d1, d10
    bl __lasm_cos
    ands r0, r6, #1
    vseleq.f64 d16, d8, d0
    vseleq.f64 d17, d0, d8
    vneg.f64 d18, d16
    cmp r6, #2
    add r0, r6, #1
    vneg.f64 d19, d17
    vmovlo.f64 d18, d16
    tst r0, #2
    vseleq.f64 d16, d17, d19
    vstr d18, [r5]
    vstr d16, [r4]
.l542_3:
    add sp, sp, #16
    vpop {d8, d9, d10}
    pop {r4, r5, r6, r7, r11, pc}

sincos.soft:
    push {r4, r5, r6, r7, r8, r9, r10, lr}
    vpush {d8, d9}
    sub sp, sp, #16
    mov r9, r2
    movw r2, #0
    movt r2, #32752
    mov r4, #0
    vmov d16, r4, r2
    mov r2, r1
    bfc r2, #31, #1
    vmov d8, r0, r1
    mov r8, r3
    vmov d9, r0, r2
    vcmp.f64 d9, d16
    vmrs APSR_nzcv, fpscr
    bpl .l543_0
    mov r2, sp
    bl __lasm_quarters
    mov r6, r0
    mov r0, #1044381696
    vmov d16, r4, r0
    ldm sp, {r7, r10}
    vcmp.f64 d9, d16
    vmrs APSR_nzcv, fpscr
    bpl .l543_1
    ldr r5, [sp, #8]
    ldr r4, [sp, #12]
    b .l543_2
.l543_0:
    vcmp.f64 d8, d8
    movw r0, #0
    movt r0, #32760
    vmrs APSR_nzcv, fpscr
    vmov d16, r4, r0
    vselvs.f64 d16, d8, d16
    vstr d16, [r8]
    vstr d16, [r9]
    b .l543_3
.l543_1:
    ldr r5, [sp, #8]
    mov r0, r7
    ldr r4, [sp, #12]
    mov r1, r10
    mov r2, r5
    mov r3, r4
    bl __lasm_sin
    vmov d8, r0, r1
.l543_2:
    mov r0, r7
    mov r1, r10
    mov r2, r5
    mov r3, r4
    bl __lasm_cos
    vmov d16, r0, r1
    ands r0, r6, #1
    vseleq.f64 d17, d8, d16
    vseleq.f64 d16, d16, d8
    vneg.f64 d18, d17
    cmp r6, #2
    add r0, r6, #1
    vneg.f64 d19, d16
    vmovlo.f64 d18, d17
    tst r0, #2
    vseleq.f64 d16, d16, d19
    vstr d18, [r9]
    vstr d16, [r8]
.l543_3:
    add sp, sp, #16
    vpop {d8, d9}
    pop {r4, r5, r6, r7, r8, r9, r10, pc}

tan:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    vabs.f64 d16, d0
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l544_0
    mov r1, #1044381696
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bxmi lr
.l544_1:
    push {r11, lr}
    sub sp, sp, #16
    mov r0, sp
    bl __lasm_quarters
    movw r1, #0
    vldr d18, [sp]
    movt r1, #16800
    mov r2, #33554432
    vmov d16, r2, r1
    mov r1, #0
    vmul.f64 d19, d18, d18
    movw r3, #44362
    movw r2, #59379
    movw r12, #47135
    movt r3, #28720
    movt r2, #48490
    movt r12, #59187
    tst r0, #1
    vmul.f64 d20, d18, d16
    vmul.f64 d23, d19, d16
    vsub.f64 d21, d20, d18
    vsub.f64 d21, d20, d21
    vsub.f64 d20, d23, d19
    vmul.f64 d22, d18, d19
    vsub.f64 d23, d23, d20
    vmov.f64 d20, d19
    vsub.f64 d24, d18, d21
    vnmls.f64 d20, d21, d21
    vmov.f64 d26, d22
    vmul.f64 d25, d21, d24
    vnmls.f64 d26, d21, d23
    vadd.f64 d20, d20, d25
    vadd.f64 d20, d25, d20
    vmla.f64 d26, d23, d24
    vmla.f64 d20, d24, d24
    vsub.f64 d23, d19, d23
    vmla.f64 d26, d21, d23
    vmul.f64 d25, d18, d20
    vmov d21, r1, r1
    movw r1, #21191
    vmla.f64 d26, d24, d23
    movt r1, #15593
    vmla.f64 d25, d19, d21
    vmov d29, r3, r1
    movw r3, #27913
    vadd.f64 d24, d26, d25
    movt r3, #5032
    movw r1, #4369
    movt r1, #4369
    vadd.f64 d25, d22, d24
    vmov.f64 d26, #-6.000000e+00
    vdiv.f64 d23, d25, d26
    vmul.f64 d27, d23, d16
    vsub.f64 d28, d27, d23
    vmul.f64 d31, d23, d26
    vsub.f64 d27, d27, d28
    vmov d30, r12, r2
    movw r2, #4678
    movt r2, #15846
    vmla.f64 d30, d19, d29
    vmov.f64 d29, d31
    vnmls.f64 d29, d27, d26
    vmov d28, r3, r2
    movw r2, #58949
    vmla.f64 d29, d27, d21
    movw r3, #17636
    movt r2, #48730
    movt r3, #26613
    vmla.f64 d28, d19, d30
    vsub.f64 d27, d23, d27
    vmla.f64 d29, d27, d26
    vmov d30, r3, r2
    movw r2, #7651
    vmla.f64 d29, d27, d21
    movw r3, #50996
    movt r2, #16071
    movt r3, #42326
    vmla.f64 d30, d19, d28
    vmov d28, r3, r2
    movw r3, #416
    movw r2, #40986
    vsub.f64 d27, d22, d25
    movt r3, #48938
    movt r2, #6657
    vsub.f64 d25, d25, d31
    vmla.f64 d28, d19, d30
    vadd.f64 d24, d24, d27
    vsub.f64 d25, d25, d29
    vmov d30, r2, r3
    movw r3, #4369
    movt r3, #16257
    vadd.f64 d24, d24, d25
    vmov d27, r1, r3
    movw r3, #59379
    movt r3, #15658
    movw r1, #14708
    vmov d25, r12, r3
    movw r3, #31901
    movt r1, #48553
    movt r3, #43200
    vmla.f64 d30, d19, d28
    vmov d28, r3, r1
    movw r1, #61144
    vmla.f64 d28, d19, d25
    movw r3, #55448
    movt r1, #15905
    movt r3, #61432
    vmls.f64 d24, d23, d21
    vmov d25, r3, r1
    movw r1, #32335
    vmla.f64 d27, d19, d30
    movw r3, #40796
    movt r1, #48786
    movt r3, #46968
    vmla.f64 d25, d19, d28
    vdiv.f64 d24, d24, d26
    vmul.f64 d22, d22, d27
    vmov d27, r3, r1
    movw r1, #416
    movt r1, #16122
    vmla.f64 d27, d19, d25
    vmul.f64 d22, d19, d22
    vadd.f64 d26, d23, d24
    vmov d25, r2, r1
    movw r1, #49516
    vmla.f64 d25, d19, d27
    movw r2, #27671
    movt r1, #48982
    movt r2, #5825
    vadd.f64 d28, d22, d26
    vsub.f64 d29, d28, d26
    vmov d30, r2, r1
    movw r1, #21845
    vmla.f64 d30, d19, d25
    movw r2, #21845
    movt r1, #16293
    movt r2, #21845
    vsub.f64 d23, d23, d26
    vsub.f64 d27, d28, d29
    vadd.f64 d23, d24, d23
    vsub.f64 d24, d26, d27
    vsub.f64 d22, d22, d29
    vmov d26, r2, r1
    vldr d17, [sp, #8]
    vmla.f64 d26, d19, d30
    vadd.f64 d22, d22, d24
    vadd.f64 d21, d23, d21
    vmov.f64 d25, #-5.000000e-01
    vmul.f64 d23, d19, d25
    vmul.f64 d19, d19, d19
    vadd.f64 d21, d21, d22
    vmov.f64 d24, #1.000000e+00
    vmul.f64 d19, d19, d26
    vadd.f64 d26, d28, d21
    vadd.f64 d22, d23, d24
    vmov.f64 d27, #-1.000000e+00
    vadd.f64 d27, d22, d27
    vadd.f64 d29, d22, d19
    vadd.f64 d30, d18, d26
    vmul.f64 d20, d20, d25
    vsub.f64 d0, d29, d22
    vsub.f64 d31, d27, d22
    vsub.f64 d28, d28, d26
    vsub.f64 d1, d30, d18
    vmls.f64 d20, d18, d17
    vadd.f64 d21, d21, d28
    vsub.f64 d23, d23, d27
    vadd.f64 d24, d31, d24
    vsub.f64 d27, d30, d1
    vsub.f64 d25, d0, d29
    vmla.f64 d21, d17, d22
    vadd.f64 d23, d23, d24
    vadd.f64 d24, d22, d25
    vsub.f64 d19, d19, d0
    vsub.f64 d25, d26, d1
    vsub.f64 d18, d18, d27
    vadd.f64 d17, d23, d20
    vadd.f64 d19, d19, d24
    vadd.f64 d18, d25, d18
    vadd.f64 d19, d17, d19
    vadd.f64 d20, d21, d18
    vadd.f64 d17, d29, d19
    vadd.f64 d18, d30, d20
    vsub.f64 d21, d29, d17
    vsub.f64 d22, d30, d18
    vadd.f64 d19, d19, d21
    vadd.f64 d20, d20, d22
    add sp, sp, #16
    pop {r11, lr}
    bne .l544_2
    vdiv.f64 d21, d18, d17
    vmul.f64 d22, d17, d16
    vmul.f64 d16, d21, d16
    vsub.f64 d23, d22, d17
    vsub.f64 d24, d16, d21
    vmul.f64 d25, d17, d21
    vsub.f64 d22, d22, d23
    vsub.f64 d16, d16, d24
    vmov.f64 d23, d25
    vnmls.f64 d23, d22, d16
    vsub.f64 d24, d17, d22
    vmla.f64 d23, d24, d16
    vsub.f64 d16, d21, d16
    vmla.f64 d23, d22, d16
    vmla.f64 d23, d24, d16
    vsub.f64 d16, d18, d25
    vsub.f64 d16, d16, d23
    vadd.f64 d16, d20, d16
    vmls.f64 d16, d19, d21
    vdiv.f64 d16, d16, d17
    vadd.f64 d0, d21, d16
    bx lr
.l544_0:
    vcmp.f64 d0, d0
    movw r1, #0
    movt r1, #32760
    vmrs APSR_nzcv, fpscr
    vmov d16, r0, r1
    vselvs.f64 d0, d0, d16
    bx lr
.l544_2:
    vdiv.f64 d21, d17, d18
    vmul.f64 d22, d18, d16
    vmul.f64 d16, d21, d16
    vsub.f64 d23, d22, d18
    vsub.f64 d24, d16, d21
    vmul.f64 d25, d18, d21
    vsub.f64 d22, d22, d23
    vsub.f64 d16, d16, d24
    vmov.f64 d23, d25
    vnmls.f64 d23, d22, d16
    vsub.f64 d24, d18, d22
    vmla.f64 d23, d16, d24
    vsub.f64 d16, d21, d16
    vmla.f64 d23, d22, d16
    vmla.f64 d23, d24, d16
    vsub.f64 d16, d17, d25
    vsub.f64 d16, d16, d23
    vadd.f64 d16, d19, d16
    vmls.f64 d16, d21, d20
    vdiv.f64 d16, d16, d18
    vadd.f64 d16, d21, d16
    vneg.f64 d0, d16
    bx lr

tan.soft:
    movw r3, #0
    mov r2, #0
    movt r3, #32752
    vmov d16, r0, r1
    vmov d18, r2, r3
    mov r3, r1
    bfc r3, #31, #1
    vmov d17, r0, r3
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l545_0
    mov r3, #1044381696
    vmov d18, r2, r3
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bmi .l545_1
    push {r11, lr}
    sub sp, sp, #16
    mov r2, sp
    bl __lasm_quarters
    movw r1, #0
    vldr d18, [sp]
    movt r1, #16800
    mov r2, #33554432
    vmov d16, r2, r1
    mov r1, #0
    vmul.f64 d19, d18, d18
    movw r3, #44362
    movw r2, #59379
    movw r12, #47135
    movt r3, #28720
    movt r2, #48490
    movt r12, #59187
    tst r0, #1
    vmul.f64 d20, d18, d16
    vmul.f64 d23, d19, d16
    vsub.f64 d21, d20, d18
    vsub.f64 d21, d20, d21
    vsub.f64 d20, d23, d19
    vmul.f64 d22, d18, d19
    vsub.f64 d23, d23, d20
    vmov.f64 d20, d19
    vsub.f64 d24, d18, d21
    vnmls.f64 d20, d21, d21
    vmov.f64 d26, d22
    vmul.f64 d25, d21, d24
    vnmls.f64 d26, d21, d23
    vadd.f64 d20, d20, d25
    vadd.f64 d20, d25, d20
    vmla.f64 d26, d23, d24
    vmla.f64 d20, d24, d24
    vsub.f64 d23, d19, d23
    vmla.f64 d26, d21, d23
    vmul.f64 d25, d18, d20
    vmov d21, r1, r1
    movw r1, #21191
    vmla.f64 d26, d24, d23
    movt r1, #15593
    vmla.f64 d25, d19, d21
    vmov d29, r3, r1
    movw r3, #27913
    vadd.f64 d24, d26, d25
    movt r3, #5032
    movw r1, #4369
    movt r1, #4369
    vadd.f64 d25, d22, d24
    vmov.f64 d26, #-6.000000e+00
    vdiv.f64 d23, d25, d26
    vmul.f64 d27, d23, d16
    vsub.f64 d28, d27, d23
    vmul.f64 d31, d23, d26
    vsub.f64 d27, d27, d28
    vmov d30, r12, r2
    movw r2, #4678
    movt r2, #15846
    vmla.f64 d30, d19, d29
    vmov.f64 d29, d31
    vnmls.f64 d29, d27, d26
    vmov d28, r3, r2
    movw r2, #58949
    vmla.f64 d29, d27, d21
    movw r3, #17636
    movt r2, #48730
    movt r3, #26613
    vmla.f64 d28, d19, d30
    vsub.f64 d27, d23, d27
    vmla.f64 d29, d27, d26
    vmov d30, r3, r2
    movw r2, #7651
    vmla.f64 d29, d27, d21
    movw r3, #50996
    movt r2, #16071
    movt r3, #42326
    vmla.f64 d30, d19, d28
    vmov d28, r3, r2
    movw r3, #416
    movw r2, #40986
    vsub.f64 d27, d22, d25
    movt r3, #48938
    movt r2, #6657
    vsub.f64 d25, d25, d31
    vmla.f64 d28, d19, d30
    vadd.f64 d24, d24, d27
    vsub.f64 d25, d25, d29
    vmov d30, r2, r3
    movw r3, #4369
    movt r3, #16257
    vadd.f64 d24, d24, d25
    vmov d27, r1, r3
    movw r3, #59379
    movt r3, #15658
    movw r1, #14708
    vmov d25, r12, r3
    movw r3, #31901
    movt r1, #48553
    movt r3, #43200
    vmla.f64 d30, d19, d28
    vmov d28, r3, r1
    movw r1, #61144
    vmla.f64 d28, d19, d25
    movw r3, #55448
    movt r1, #15905
    movt r3, #61432
    vmls.f64 d24, d23, d21
    vmov d25, r3, r1
    movw r1, #32335
    vmla.f64 d27, d19, d30
    movw r3, #40796
    movt r1, #48786
    movt r3, #46968
    vmla.f64 d25, d19, d28
    vdiv.f64 d24, d24, d26
    vmul.f64 d22, d22, d27
    vmov d27, r3, r1
    movw r1, #416
    movt r1, #16122
    vmla.f64 d27, d19, d25
    vmul.f64 d22, d19, d22
    vadd.f64 d26, d23, d24
    vmov d25, r2, r1
    movw r1, #49516
    vmla.f64 d25, d19, d27
    movw r2, #27671
    movt r1, #48982
    movt r2, #5825
    vadd.f64 d28, d22, d26
    vsub.f64 d29, d28, d26
    vmov d30, r2, r1
    movw r1, #21845
    vmla.f64 d30, d19, d25
    movw r2, #21845
    movt r1, #16293
    movt r2, #21845
    vsub.f64 d23, d23, d26
    vsub.f64 d27, d28, d29
    vadd.f64 d23, d24, d23
    vsub.f64 d24, d26, d27
    vsub.f64 d22, d22, d29
    vmov d26, r2, r1
    vldr d17, [sp, #8]
    vmla.f64 d26, d19, d30
    vadd.f64 d22, d22, d24
    vadd.f64 d21, d23, d21
    vmov.f64 d25, #-5.000000e-01
    vmul.f64 d23, d19, d25
    vmul.f64 d19, d19, d19
    vadd.f64 d21, d21, d22
    vmov.f64 d24, #1.000000e+00
    vmul.f64 d19, d19, d26
    vadd.f64 d26, d28, d21
    vadd.f64 d22, d23, d24
    vmov.f64 d27, #-1.000000e+00
    vadd.f64 d27, d22, d27
    vadd.f64 d29, d22, d19
    vadd.f64 d30, d18, d26
    vmul.f64 d20, d20, d25
    vsub.f64 d0, d29, d22
    vsub.f64 d31, d27, d22
    vsub.f64 d28, d28, d26
    vsub.f64 d1, d30, d18
    vmls.f64 d20, d18, d17
    vadd.f64 d21, d21, d28
    vsub.f64 d23, d23, d27
    vadd.f64 d24, d31, d24
    vsub.f64 d27, d30, d1
    vsub.f64 d25, d0, d29
    vmla.f64 d21, d17, d22
    vadd.f64 d23, d23, d24
    vadd.f64 d24, d22, d25
    vsub.f64 d19, d19, d0
    vsub.f64 d25, d26, d1
    vsub.f64 d18, d18, d27
    vadd.f64 d17, d23, d20
    vadd.f64 d19, d19, d24
    vadd.f64 d18, d25, d18
    vadd.f64 d19, d17, d19
    vadd.f64 d20, d21, d18
    vadd.f64 d17, d29, d19
    vadd.f64 d18, d30, d20
    vsub.f64 d21, d29, d17
    vsub.f64 d22, d30, d18
    vadd.f64 d19, d19, d21
    vadd.f64 d20, d20, d22
    add sp, sp, #16
    pop {r11, lr}
    bne .l545_2
    vdiv.f64 d21, d18, d17
    vmul.f64 d22, d17, d16
    vmul.f64 d16, d21, d16
    vsub.f64 d23, d22, d17
    vsub.f64 d24, d16, d21
    vmul.f64 d25, d17, d21
    vsub.f64 d22, d22, d23
    vsub.f64 d16, d16, d24
    vmov.f64 d23, d25
    vnmls.f64 d23, d22, d16
    vsub.f64 d24, d17, d22
    vmla.f64 d23, d24, d16
    vsub.f64 d16, d21, d16
    vmla.f64 d23, d22, d16
    vmla.f64 d23, d24, d16
    vsub.f64 d16, d18, d25
    vsub.f64 d16, d16, d23
    vadd.f64 d16, d20, d16
    vmls.f64 d16, d19, d21
    vdiv.f64 d16, d16, d17
    vadd.f64 d16, d21, d16
    b .l545_1
.l545_0:
    vcmp.f64 d16, d16
    movw r0, #0
    movt r0, #32760
    vmrs APSR_nzcv, fpscr
    vmov d17, r2, r0
    vselvs.f64 d16, d16, d17
.l545_1:
    vmov r0, r1, d16
    bx lr
.l545_2:
    vdiv.f64 d21, d17, d18
    vmul.f64 d22, d18, d16
    vmul.f64 d16, d21, d16
    vsub.f64 d23, d22, d18
    vsub.f64 d24, d16, d21
    vmul.f64 d25, d18, d21
    vsub.f64 d22, d22, d23
    vsub.f64 d16, d16, d24
    vmov.f64 d23, d25
    vnmls.f64 d23, d22, d16
    vsub.f64 d24, d18, d22
    vmla.f64 d23, d16, d24
    vsub.f64 d16, d21, d16
    vmla.f64 d23, d22, d16
    vmla.f64 d23, d24, d16
    vsub.f64 d16, d17, d25
    vsub.f64 d16, d16, d23
    vadd.f64 d16, d19, d16
    vmls.f64 d16, d21, d20
    vdiv.f64 d16, d16, d18
    vadd.f64 d16, d21, d16
    vneg.f64 d16, d16
    b .l545_1

__lasm_atan:
    vmov.f64 d17, #1.000000e+00
    movw r1, #0
    movt r1, #16800
    vcmp.f64 d0, d17
    vmrs APSR_nzcv, fpscr
    ble .l546_0
    vdiv.f64 d18, d17, d0
    mov r0, #33554432
    vmov d16, r0, r1
    vmul.f64 d22, d0, d18
    vmul.f64 d19, d0, d16
    vmul.f64 d16, d18, d16
    vsub.f64 d20, d19, d0
    vsub.f64 d21, d16, d18
    vsub.f64 d19, d19, d20
    vsub.f64 d16, d16, d21
    vmov.f64 d20, d22
    vnmls.f64 d20, d19, d16
    vsub.f64 d21, d0, d19
    vmla.f64 d20, d16, d21
    vsub.f64 d16, d18, d16
    vmla.f64 d20, d19, d16
    vmla.f64 d20, d21, d16
    vsub.f64 d16, d17, d22
    vsub.f64 d16, d16, d20
    vmls.f64 d16, d1, d18
    vdiv.f64 d19, d16, d0
    vadd.f64 d16, d18, d19
    vsub.f64 d18, d18, d16
    vadd.f64 d1, d19, d18
    b .l546_1
.l546_0:
    vmov.f64 d16, d0
.l546_1:
    vmov.f64 d18, #1.600000e+01
    vmov.f64 d19, #5.000000e-01
    vmla.f64 d19, d16, d18
    vcvt.s32.f64 s4, d19
    vmov r0, s4
    cmp r0, #0
    beq .l546_2
    vcvt.f64.s32 d18, s4
    movw r2, #0
    mov r3, #0
    movt r2, #16304
    vmov d19, r3, r2
    mov r2, #33554432
    vmov.f64 d24, #-1.000000e+00
    vmul.f64 d20, d18, d19
    vmul.f64 d21, d16, d20
    vsub.f64 d22, d16, d20
    vadd.f64 d23, d21, d17
    vsub.f64 d25, d22, d16
    vadd.f64 d24, d23, d24
    vnmul.f64 d18, d18, d19
    vsub.f64 d19, d22, d25
    vsub.f64 d26, d24, d23
    vmov d27, r3, r3
    vsub.f64 d16, d16, d19
    vsub.f64 d19, d21, d24
    vmov.f64 d24, d27
    vmla.f64 d24, d1, d20
    vsub.f64 d18, d18, d25
    vadd.f64 d21, d26, d17
    vadd.f64 d16, d18, d16
    vadd.f64 d18, d19, d21
    vadd.f64 d20, d1, d27
    vadd.f64 d16, d20, d16
    vadd.f64 d18, d24, d18
    vadd.f64 d19, d22, d16
    vadd.f64 d20, d23, d18
    vdiv.f64 d21, d19, d20
    vmov d24, r2, r1
    vmul.f64 d28, d20, d21
    vmul.f64 d25, d20, d24
    vmul.f64 d24, d21, d24
    vsub.f64 d26, d25, d20
    vsub.f64 d27, d24, d21
    vsub.f64 d25, d25, d26
    vsub.f64 d24, d24, d27
    vmov.f64 d26, d28
    vnmls.f64 d26, d25, d24
    vsub.f64 d27, d20, d25
    vmla.f64 d26, d24, d27
    vsub.f64 d24, d21, d24
    vmla.f64 d26, d25, d24
    vmla.f64 d26, d27, d24
    vsub.f64 d22, d22, d19
    vsub.f64 d19, d19, d28
    vsub.f64 d23, d23, d20
    vadd.f64 d16, d16, d22
    vsub.f64 d19, d19, d26
    vadd.f64 d18, d18, d23
    vadd.f64 d16, d16, d19
    vmls.f64 d16, d21, d18
    vdiv.f64 d18, d16, d20
    vadd.f64 d16, d21, d18
    vsub.f64 d19, d21, d16
    vadd.f64 d1, d18, d19
.l546_2:
    vmul.f64 d18, d16, d16
    movw r2, #17873
    movw r3, #5958
    movt r2, #49079
    movt r3, #29789
    movw r1, #29127
    movt r1, #16316
    vmov d19, r3, r2
    movw r2, #50972
    movt r2, #7281
    vcmp.f64 d0, d17
    vmov d20, r2, r1
    movw r1, #18724
    movw r2, #9362
    vmla.f64 d20, d18, d19
    movt r1, #49090
    movt r2, #37449
    vmov d19, r2, r1
    movw r1, #39321
    movw r2, #39322
    vmla.f64 d19, d18, d20
    movt r1, #16329
    movt r2, #39321
    vmov d20, r2, r1
    movw r1, #21845
    movw r2, #21845
    vmla.f64 d20, d18, d19
    movt r1, #49109
    movt r2, #21845
    vmov d19, r2, r1
    movw r1, :lower16:__lasm_atan_table
    vmla.f64 d19, d18, d20
    movt r1, :upper16:__lasm_atan_table
    add r0, r1, r0, lsl #4
    vmul.f64 d18, d16, d18
    vmla.f64 d1, d18, d19
    vldmia r0, {d19, d20}
    vadd.f64 d18, d16, d1
    vadd.f64 d21, d19, d18
    vsub.f64 d22, d21, d19
    vsub.f64 d16, d16, d18
    vsub.f64 d23, d21, d22
    vadd.f64 d16, d1, d16
    vsub.f64 d18, d18, d22
    vsub.f64 d19, d19, d23
    vadd.f64 d16, d20, d16
    vadd.f64 d18, d18, d19
    vadd.f64 d18, d16, d18
    vadd.f64 d16, d21, d18
    vsub.f64 d19, d21, d16
    vadd.f64 d1, d18, d19
    vmrs APSR_nzcv, fpscr
    ble .l546_3
    movw r0, #8699
    movw r1, #11544
    movt r0, #16377
    movt r1, #21572
    vmov d17, r1, r0
    movw r0, #8699
    movt r0, #49145
    vsub.f64 d18, d17, d16
    vmov d19, r1, r0
    movw r0, #42534
    vneg.f64 d16, d16
    movw r1, #23559
    movt r0, #15505
    movt r1, #13076
    vadd.f64 d19, d18, d19
    vsub.f64 d20, d19, d18
    vsub.f64 d16, d16, d19
    vadd.f64 d17, d20, d17
    vmov d21, r1, r0
    vadd.f64 d16, d16, d17
    vsub.f64 d19, d21, d1
    vadd.f64 d17, d19, d16
    vadd.f64 d16, d18, d17
    vsub.f64 d18, d18, d16
    vadd.f64 d1, d17, d18
.l546_3:
    vmov.f64 d0, d16
    bx lr

__lasm_atan.soft:
    push {r11, lr}
    vmov.f64 d16, #1.000000e+00
    ldr r12, [sp, #12]
    ldr r1, [sp, #8]
    vmov d17, r2, r3
    vcmp.f64 d17, d16
    vmov d18, r1, r12
    movw r12, #0
    vmrs APSR_nzcv, fpscr
    movt r12, #16800
    ble .l547_0
    vdiv.f64 d20, d16, d17
    mov r1, #33554432
    vmov d19, r1, r12
    vmul.f64 d24, d20, d17
    vmul.f64 d21, d17, d19
    vmul.f64 d19, d20, d19
    vsub.f64 d22, d21, d17
    vsub.f64 d23, d19, d20
    vsub.f64 d21, d21, d22
    vsub.f64 d19, d19, d23
    vmov.f64 d22, d24
    vnmls.f64 d22, d21, d19
    vsub.f64 d23, d17, d21
    vmla.f64 d22, d19, d23
    vsub.f64 d19, d20, d19
    vmla.f64 d22, d21, d19
    vmla.f64 d22, d23, d19
    vsub.f64 d19, d16, d24
    vsub.f64 d19, d19, d22
    vmls.f64 d19, d20, d18
    vdiv.f64 d18, d19, d17
    vadd.f64 d19, d20, d18
    vsub.f64 d20, d20, d19
    vadd.f64 d18, d18, d20
    b .l547_1
.l547_0:
    vmov.f64 d19, d17
.l547_1:
    vmov.f64 d20, #1.600000e+01
    vmov.f64 d21, #5.000000e-01
    vmla.f64 d21, d19, d20
    vcvt.s32.f64 s0, d21
    vmov lr, s0
    cmp lr, #0
    beq .l547_2
    vcvt.f64.s32 d20, s0
    movw r3, #0
    mov r2, #0
    movt r3, #16304
    vmov d21, r2, r3
    vmov.f64 d26, #-1.000000e+00
    vmul.f64 d22, d20, d21
    vmul.f64 d23, d19, d22
    vsub.f64 d24, d19, d22
    vadd.f64 d25, d23, d16
    vsub.f64 d27, d24, d19
    vadd.f64 d26, d25, d26
    vnmul.f64 d20, d20, d21
    vsub.f64 d21, d24, d27
    vsub.f64 d28, d26, d25
    vmov d29, r2, r2
    mov r2, #33554432
    vsub.f64 d19, d19, d21
    vsub.f64 d21, d23, d26
    vmov.f64 d26, d29
    vmla.f64 d26, d18, d22
    vsub.f64 d20, d20, d27
    vadd.f64 d23, d28, d16
    vadd.f64 d19, d20, d19
    vadd.f64 d18, d18, d29
    vadd.f64 d20, d21, d23
    vadd.f64 d18, d18, d19
    vadd.f64 d19, d26, d20
    vadd.f64 d20, d24, d18
    vadd.f64 d21, d25, d19
    vdiv.f64 d22, d20, d21
    vmov d23, r2, r12
    vmul.f64 d29, d21, d22
    vmul.f64 d26, d21, d23
    vmul.f64 d23, d22, d23
    vsub.f64 d27, d26, d21
    vsub.f64 d28, d23, d22
    vsub.f64 d26, d26, d27
    vsub.f64 d23, d23, d28
    vmov.f64 d27, d29
    vnmls.f64 d27, d26, d23
    vsub.f64 d28, d21, d26
    vmla.f64 d27, d23, d28
    vsub.f64 d23, d22, d23
    vmla.f64 d27, d26, d23
    vmla.f64 d27, d28, d23
    vsub.f64 d23, d24, d20
    vsub.f64 d20, d20, d29
    vsub.f64 d24, d25, d21
    vadd.f64 d18, d18, d23
    vsub.f64 d20, d20, d27
    vadd.f64 d19, d19, d24
    vadd.f64 d18, d18, d20
    vmls.f64 d18, d22, d19
    vdiv.f64 d18, d18, d21
    vadd.f64 d19, d22, d18
    vsub.f64 d20, d22, d19
    vadd.f64 d18, d18, d20
.l547_2:
    vmul.f64 d20, d19, d19
    movw r3, #17873
    movw r1, #5958
    movt r3, #49079
    movt r1, #29789
    movw r2, #29127
    movt r2, #16316
    vmov d21, r1, r3
    movw r1, #50972
    movt r1, #7281
    vcmp.f64 d17, d16
    vmov d22, r1, r2
    movw r1, #18724
    movw r2, #9362
    vmla.f64 d22, d20, d21
    movt r1, #49090
    movt r2, #37449
    vmov d21, r2, r1
    movw r1, #39321
    movw r2, #39322
    vmla.f64 d21, d20, d22
    movt r1, #16329
    movt r2, #39321
    vmov d22, r2, r1
    movw r1, #21845
    movw r2, #21845
    vmla.f64 d22, d20, d21
    movt r1, #49109
    movt r2, #21845
    vmov d21, r2, r1
    movw r1, :lower16:__lasm_atan_table
    vmla.f64 d21, d20, d22
    movt r1, :upper16:__lasm_atan_table
    add r1, r1, lr, lsl #4
    vmul.f64 d20, d19, d20
    vmla.f64 d18, d20, d21
    vldmia r1, {d21, d22}
    vadd.f64 d20, d19, d18
    vadd.f64 d23, d21, d20
    vsub.f64 d24, d23, d21
    vsub.f64 d19, d19, d20
    vsub.f64 d25, d23, d24
    vadd.f64 d18, d18, d19
    vsub.f64 d19, d20, d24
    vsub.f64 d20, d21, d25
    vadd.f64 d18, d22, d18
    vadd.f64 d19, d19, d20
    vadd.f64 d18, d18, d19
    vadd.f64 d19, d23, d18
    vsub.f64 d20, d23, d19
    vadd.f64 d18, d18, d20
    vmrs APSR_nzcv, fpscr
    vstr d19, [r0]
    vstr d18, [r0, #8]
    pople {r11, pc}
.l547_3:
    movw r1, #8699
    movw r2, #11544
    movt r1, #16377
    movt r2, #21572
    vmov d16, r2, r1
    movw r1, #8699
    movt r1, #49145
    vsub.f64 d17, d16, d19
    vmov d20, r2, r1
    movw r1, #42534
    vneg.f64 d19, d19
    movw r2, #23559
    movt r1, #15505
    movt r2, #13076
    vadd.f64 d20, d17, d20
    vsub.f64 d21, d20, d17
    vsub.f64 d19, d19, d20
    vadd.f64 d16, d21, d16
    vmov d22, r2, r1
    vadd.f64 d16, d19, d16
    vsub.f64 d18, d22, d18
    vadd.f64 d16, d18, d16
    vadd.f64 d18, d17, d16
    vsub.f64 d17, d17, d18
    vadd.f64 d16, d16, d17
    vstr d18, [r0]
    vstr d16, [r0, #8]
    pop {r11, pc}

atan:
    push {r11, lr}
    vpush {d8}
    vcmp.f64 d0, d0
    vmov.f64 d8, d0
    vmrs APSR_nzcv, fpscr
    bvs .l548_0
    mov r1, #1044381696
    mov r0, #0
    vmov d16, r0, r1
    vabs.f64 d0, d8
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bmi .l548_0
    movw r1, #0
    movt r1, #17328
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l548_1
    vmov r0, r1, d8
    lsr r0, r1, #31
    movw r1, #8699
    movt r1, #16377
    bfi r1, r0, #31, #1
    movw r0, #11544
    movt r0, #21572
    vmov d0, r0, r1
    b .l548_2
.l548_0:
    vmov.f64 d0, d8
    b .l548_2
.l548_1:
    vmov d1, r0, r0
    bl __lasm_atan
    vmov r0, r1, d8
    vmov r0, r2, d0
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d0, r0, r2
.l548_2:
    vpop {d8}
    pop {r11, pc}

atan.soft:
    push {r4, lr}
    sub sp, sp, #24
    vmov d16, r0, r1
    mov r4, r1
    mov r2, r0
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    bvs .l549_0
    mov r3, r4
    mov r1, #1044381696
    bfc r3, #31, #1
    mov r0, #0
    vmov d17, r0, r1
    vmov d16, r2, r3
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bmi .l549_0
    movw r1, #0
    movt r1, #17328
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    ble .l549_1
    movw r1, #8699
    lsr r0, r4, #31
    movt r1, #16377
    bfi r1, r0, #31, #1
    movw r0, #11544
    movt r0, #21572
    b .l549_2
.l549_0:
    mov r0, r2
    mov r1, r4
    b .l549_2
.l549_1:
    str r0, [sp]
    str r0, [sp, #4]
    add r0, sp, #8
    bl __lasm_atan
    ldr r1, [sp, #12]
    lsr r2, r4, #31
    ldr r0, [sp, #8]
    bfi r1, r2, #31, #1
.l549_2:
    add sp, sp, #24
    pop {r4, pc}

atan2:
    push {r4, r5, r6, lr}
    vpush {d8}
    vcmp.f64 d1, d0
    vmov.f64 d8, d0
    vmrs APSR_nzcv, fpscr
    bvs .l550_0
    vmov r0, r4, d1
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    bne .l550_1
    vmov r0, r1, d8
    cmp r4, #0
    lsr r0, r1, #31
    movw r1, #8699
    movt r1, #16393
    bfi r1, r0, #31, #1
    movw r0, #11544
    movt r0, #21572
    vmov d16, r0, r1
    vselge.f64 d0, d8, d16
    b .l550_2
.l550_1:
    vcmp.f64 d1, #0
    vmrs APSR_nzcv, fpscr
    bne .l550_3
    vmov r0, r1, d8
    lsr r0, r1, #31
    movw r1, #8699
    movt r1, #16377
.l550_4:
    bfi r1, r0, #31, #1
    movw r0, #11544
    movt r0, #21572
    vmov d0, r0, r1
    b .l550_2
.l550_3:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    vabs.f64 d17, d8
    vmov d18, r0, r1
    vabs.f64 d16, d1
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    vcmpne.f64 d16, d18
    vmrsne APSR_nzcv, fpscr
    bne .l550_5
    vcmp.f64 d16, d18
    movw r1, :lower16:.l550_6
    movt r1, :upper16:.l550_6
    vmrs APSR_nzcv, fpscr
    vmov d19, r0, r0
    vcmp.f64 d17, d18
    movw r0, #55676
    movt r0, #16386
    addne r1, r1, #8
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d16, d18
    vldr d20, [r1]
    movw r1, #8658
    movt r1, #32563
    vseleq.f64 d19, d20, d19
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d17, d18
    vmov d20, r1, r0
    movw r0, #8699
    movw r1, #11544
    movt r0, #16393
    movt r1, #21572
    vseleq.f64 d16, d20, d19
    vmrs APSR_nzcv, fpscr
    vmov d20, r1, r0
    vmov r0, r1, d8
    vseleq.f64 d16, d16, d20
    cmp r4, #0
    vselge.f64 d16, d19, d16
    vmov r0, r2, d16
    b .l550_7
.l550_5:
    movw r0, #0
    mov r1, #0
    movt r0, #24368
    vmov d18, r1, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    vcmple.f64 d16, d18
    vmrsle APSR_nzcv, fpscr
    ble .l550_8
    movw r0, #0
    movt r0, #6768
    b .l550_9
.l550_8:
    movw r2, #0
    movt r2, #9968
    vmov d18, r1, r2
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    vcmppl.f64 d16, d18
    vmrspl APSR_nzcv, fpscr
    bpl .l550_10
.l550_9:
    vmov d18, r1, r0
    vmul.f64 d16, d16, d18
    vmul.f64 d17, d17, d18
.l550_10:
    movw r1, #0
    mov r0, #0
    movt r1, #15408
    vmov d18, r0, r1
    vmul.f64 d18, d16, d18
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l550_11
    cmn r4, #1
    ble .l550_12
    vdiv.f64 d0, d8, d1
    b .l550_2
.l550_11:
    movw r1, #0
    movw r5, #23559
    movt r1, #17328
    movw r6, #11544
    vmov d18, r0, r1
    movt r5, #13076
    movt r6, #21572
    vmul.f64 d18, d16, d18
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    ble .l550_13
    movw r0, #8699
    movw r1, #42534
    movt r0, #16377
    movt r1, #15505
    vmov d1, r5, r1
    vmov d0, r6, r0
    b .l550_14
.l550_13:
    vdiv.f64 d18, d17, d16
    movw r0, #0
    movt r0, #16800
    mov r1, #33554432
    vmov d19, r1, r0
    mov r0, #0
    vmul.f64 d23, d16, d18
    vmul.f64 d20, d16, d19
    vmul.f64 d19, d18, d19
    vsub.f64 d21, d20, d16
    vsub.f64 d22, d19, d18
    vsub.f64 d20, d20, d21
    vsub.f64 d19, d19, d22
    vmov.f64 d21, d23
    vnmls.f64 d21, d20, d19
    vsub.f64 d22, d16, d20
    vmla.f64 d21, d22, d19
    vsub.f64 d19, d18, d19
    vmla.f64 d21, d20, d19
    vmla.f64 d21, d22, d19
    vsub.f64 d17, d17, d23
    vsub.f64 d17, d17, d21
    vmov d19, r0, r0
    vadd.f64 d17, d17, d19
    vmls.f64 d17, d18, d19
    vdiv.f64 d16, d17, d16
    vadd.f64 d0, d18, d16
    vsub.f64 d17, d18, d0
    vadd.f64 d1, d16, d17
    bl __lasm_atan
.l550_14:
    cmn r4, #1
    bgt .l550_15
    movw r0, #8699
    vneg.f64 d19, d0
    movt r0, #16393
    vmov d16, r6, r0
    movw r0, #8699
    movt r0, #49161
    vsub.f64 d17, d16, d0
    vmov d18, r6, r0
    movw r0, #42534
    movt r0, #15521
    vadd.f64 d18, d17, d18
    vsub.f64 d20, d18, d17
    vsub.f64 d18, d19, d18
    vadd.f64 d16, d20, d16
    vmov d21, r5, r0
    vadd.f64 d16, d18, d16
    vsub.f64 d19, d21, d1
    vadd.f64 d16, d19, d16
    vadd.f64 d0, d17, d16
.l550_15:
    vmov r0, r1, d8
    vmov r0, r2, d0
.l550_7:
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d0, r0, r2
.l550_2:
    vpop {d8}
    pop {r4, r5, r6, pc}
.l550_12:
    vmov r0, r1, d8
    lsr r0, r1, #31
    movw r1, #8699
    movt r1, #16393
    b .l550_4
.l550_0:
    vadd.f64 d0, d8, d1
    b .l550_2
    .section .rodata
    .balign 8
.l550_6:
    .long 1413754136, 1072243195, 1413754136, 1073291771
    .balign 4

atan2.soft:
    push {r4, r5, r11, lr}
    sub sp, sp, #24
    vmov d18, r0, r1
    vmov d19, r2, r3
    vcmp.f64 d19, d18
    vmrs APSR_nzcv, fpscr
    bvs .l551_0
    vcmp.f64 d18, #0
    mov r5, r3
    mov r4, r1
    vmrs APSR_nzcv, fpscr
    bne .l551_1
    movw r1, #8699
    lsr r0, r4, #31
    movt r1, #16393
    cmp r5, #0
    bfi r1, r0, #31, #1
    movw r0, #11544
    movt r0, #21572
    vmov d16, r0, r1
    vselge.f64 d16, d18, d16
.l551_2:
    vmov r0, r1, d16
    b .l551_3
.l551_1:
    vcmp.f64 d19, #0
    vmrs APSR_nzcv, fpscr
    bne .l551_4
    movw r1, #8699
    lsr r0, r4, #31
    movt r1, #16377
.l551_5:
    bfi r1, r0, #31, #1
    movw r0, #11544
    movt r0, #21572
    b .l551_3
.l551_4:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    vabs.f64 d17, d18
    vmov d20, r0, r1
    vabs.f64 d16, d19
    vcmp.f64 d17, d20
    vmrs APSR_nzcv, fpscr
    vcmpne.f64 d16, d20
    vmrsne APSR_nzcv, fpscr
    bne .l551_6
    vcmp.f64 d16, d20
    movw r1, :lower16:.l551_7
    movt r1, :upper16:.l551_7
    vmrs APSR_nzcv, fpscr
    vmov d18, r0, r0
    vcmp.f64 d17, d20
    movw r0, #55676
    movt r0, #16386
    addne r1, r1, #8
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d16, d20
    vldr d19, [r1]
    movw r1, #8658
    movt r1, #32563
    vseleq.f64 d18, d19, d18
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d17, d20
    vmov d19, r1, r0
    movw r0, #8699
    movw r1, #11544
    movt r0, #16393
    movt r1, #21572
    vseleq.f64 d16, d19, d18
    vmrs APSR_nzcv, fpscr
    vmov d19, r1, r0
    vseleq.f64 d16, d16, d19
    cmp r5, #0
    vselge.f64 d16, d18, d16
    b .l551_8
.l551_6:
    movw r0, #0
    mov r1, #0
    movt r0, #24368
    vmov d20, r1, r0
    vcmp.f64 d17, d20
    vmrs APSR_nzcv, fpscr
    vcmple.f64 d16, d20
    vmrsle APSR_nzcv, fpscr
    ble .l551_9
    movw r0, #0
    movt r0, #6768
    b .l551_10
.l551_9:
    movw r2, #0
    movt r2, #9968
    vmov d20, r1, r2
    vcmp.f64 d17, d20
    vmrs APSR_nzcv, fpscr
    vcmppl.f64 d16, d20
    vmrspl APSR_nzcv, fpscr
    bpl .l551_11
.l551_10:
    vmov d20, r1, r0
    vmul.f64 d16, d16, d20
    vmul.f64 d17, d17, d20
.l551_11:
    movw r1, #0
    mov r0, #0
    movt r1, #15408
    vmov d20, r0, r1
    vmul.f64 d20, d16, d20
    vcmp.f64 d17, d20
    vmrs APSR_nzcv, fpscr
    bpl .l551_12
    cmn r5, #1
    ble .l551_13
    vdiv.f64 d16, d18, d19
    b .l551_2
.l551_12:
    movw r1, #0
    movt r1, #17328
    vmov d18, r0, r1
    vmul.f64 d18, d16, d18
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    bpl .l551_14
    movw r0, #42534
    movw r1, #11544
    movt r0, #15505
    movt r1, #21572
    str r0, [sp, #20]
    movw r0, #8699
    movt r0, #16377
    vmov d16, r1, r0
    movw r0, #23559
    movt r0, #13076
    str r0, [sp, #16]
    b .l551_15
.l551_14:
    vdiv.f64 d18, d17, d16
    movw r0, #0
    movt r0, #16800
    mov r1, #33554432
    vmov d19, r1, r0
    mov r0, #0
    vmul.f64 d23, d16, d18
    vmul.f64 d20, d16, d19
    vmul.f64 d19, d18, d19
    vsub.f64 d21, d20, d16
    vsub.f64 d22, d19, d18
    vsub.f64 d20, d20, d21
    vsub.f64 d19, d19, d22
    vmov.f64 d21, d23
    vnmls.f64 d21, d20, d19
    vsub.f64 d22, d16, d20
    vmla.f64 d21, d22, d19
    vsub.f64 d19, d18, d19
    vmla.f64 d21, d20, d19
    vmla.f64 d21, d22, d19
    vsub.f64 d17, d17, d23
    vsub.f64 d17, d17, d21
    vmov d19, r0, r0
    vadd.f64 d17, d17, d19
    vmls.f64 d17, d18, d19
    vdiv.f64 d16, d17, d16
    vadd.f64 d17, d18, d16
    vsub.f64 d18, d18, d17
    vadd.f64 d16, d16, d18
    vmov r0, r1, d16
    vmov r2, r3, d17
    strd r0, r1, [sp]
    add r0, sp, #8
    bl __lasm_atan
    vldr d16, [sp, #8]
.l551_15:
    cmn r5, #1
    bgt .l551_8
    movw r0, #8699
    movw r1, #11544
    movt r0, #16393
    movt r1, #21572
    vmov d17, r1, r0
    movw r0, #8699
    movt r0, #49161
    vldr d21, [sp, #16]
    vsub.f64 d18, d17, d16
    vmov d19, r1, r0
    movw r0, #42534
    vneg.f64 d16, d16
    movw r1, #23559
    movt r0, #15521
    movt r1, #13076
    vadd.f64 d19, d18, d19
    vsub.f64 d20, d19, d18
    vsub.f64 d16, d16, d19
    vadd.f64 d17, d20, d17
    vmov d22, r1, r0
    vadd.f64 d16, d16, d17
    vsub.f64 d19, d22, d21
    vadd.f64 d16, d19, d16
    vadd.f64 d16, d18, d16
.l551_8:
    vmov r0, r1, d16
    lsr r2, r4, #31
    bfi r1, r2, #31, #1
.l551_3:
    add sp, sp, #24
    pop {r4, r5, r11, pc}
.l551_13:
    movw r1, #8699
    lsr r0, r4, #31
    movt r1, #16393
    b .l551_5
.l551_0:
    vadd.f64 d16, d18, d19
    b .l551_2
    .section .rodata
    .balign 8
.l551_7:
    .long 1413754136, 1072243195, 1413754136, 1073291771
    .balign 4

asin:
    push {r11, lr}
    vpush {d8}
    vmov.f64 d17, #1.000000e+00
    vabs.f64 d16, d0
    vcmp.f64 d16, d17
    vmov.f64 d8, d0
    vmrs APSR_nzcv, fpscr
    bls .l552_0
    vcmp.f64 d8, d8
    movw r0, #0
    movt r0, #32760
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov d16, r1, r0
    vselvs.f64 d8, d8, d16
    b .l552_1
.l552_0:
    mov r0, #1044381696
    mov r1, #0
    vmov d18, r1, r0
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bpl .l552_2
.l552_1:
    vmov.f64 d0, d8
    b .l552_3
.l552_2:
    movw r0, #0
    mov r2, #33554432
    movt r0, #16800
    vmov.f64 d23, #-1.000000e+00
    vmov d19, r2, r0
    vmul.f64 d18, d16, d19
    vsub.f64 d20, d18, d16
    vsub.f64 d18, d18, d20
    vmul.f64 d20, d8, d8
    vmov.f64 d22, d20
    vsub.f64 d21, d16, d18
    vnmls.f64 d22, d18, d18
    vmul.f64 d18, d18, d21
    vadd.f64 d22, d22, d18
    vsub.f64 d20, d17, d20
    vadd.f64 d18, d18, d22
    vadd.f64 d23, d20, d23
    vnmul.f64 d22, d8, d8
    vmla.f64 d18, d21, d21
    vsub.f64 d24, d23, d20
    vsub.f64 d21, d22, d23
    vadd.f64 d17, d24, d17
    vmov d22, r1, r1
    vadd.f64 d17, d21, d17
    vsub.f64 d18, d22, d18
    vadd.f64 d18, d17, d18
    vadd.f64 d17, d20, d18
    vsub.f64 d20, d20, d17
    vadd.f64 d18, d18, d20
    vcmp.f64 d17, #0
    vmrs APSR_nzcv, fpscr
    beq .l552_4
    vsqrt.f64 d20, d17
    vmul.f64 d19, d20, d19
    vsub.f64 d21, d19, d20
    vsub.f64 d19, d19, d21
    vmul.f64 d21, d20, d20
    vmov.f64 d23, d21
    vsub.f64 d22, d20, d19
    vnmls.f64 d23, d19, d19
    vmul.f64 d19, d19, d22
    vadd.f64 d23, d23, d19
    vadd.f64 d19, d19, d23
    vmla.f64 d19, d22, d22
    vsub.f64 d17, d17, d21
    vsub.f64 d17, d17, d19
    vadd.f64 d19, d20, d20
    vadd.f64 d17, d18, d17
    vdiv.f64 d18, d17, d19
    vadd.f64 d17, d20, d18
    vsub.f64 d19, d20, d17
    vadd.f64 d18, d18, d19
.l552_4:
    movw r1, #0
    mov r2, #0
    movt r1, #17328
    vmov d19, r2, r1
    vmul.f64 d19, d17, d19
    vcmp.f64 d16, d19
    vmrs APSR_nzcv, fpscr
    ble .l552_5
    movw r0, #8699
    movw r1, #11544
    movt r0, #16377
    movt r1, #21572
    vmov d0, r1, r0
    b .l552_6
.l552_5:
    vdiv.f64 d19, d16, d17
    mov r1, #33554432
    vmov d20, r1, r0
    vmul.f64 d24, d17, d19
    vmul.f64 d21, d17, d20
    vmul.f64 d20, d19, d20
    vsub.f64 d22, d21, d17
    vsub.f64 d23, d20, d19
    vsub.f64 d21, d21, d22
    vsub.f64 d20, d20, d23
    vmov.f64 d22, d24
    vnmls.f64 d22, d21, d20
    vsub.f64 d23, d17, d21
    vmla.f64 d22, d20, d23
    vsub.f64 d20, d19, d20
    vmla.f64 d22, d21, d20
    vmla.f64 d22, d23, d20
    vsub.f64 d16, d16, d24
    vsub.f64 d16, d16, d22
    vmls.f64 d16, d19, d18
    vdiv.f64 d16, d16, d17
    vadd.f64 d0, d19, d16
    vsub.f64 d17, d19, d0
    vadd.f64 d1, d16, d17
    bl __lasm_atan
.l552_6:
    vmov r0, r1, d8
    vmov r0, r2, d0
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d0, r0, r2
.l552_3:
    vpop {d8}
    pop {r11, pc}

asin.soft:
    push {r4, lr}
    sub sp, sp, #24
    vmov.f64 d18, #1.000000e+00
    mov r4, r1
    vmov d17, r0, r1
    bfc r1, #31, #1
    vmov d16, r0, r1
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bls .l553_0
    vcmp.f64 d17, d17
    movw r0, #0
    movt r0, #32760
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov d16, r1, r0
    vselvs.f64 d17, d17, d16
    b .l553_1
.l553_0:
    mov r0, #1044381696
    mov r1, #0
    vmov d19, r1, r0
    vcmp.f64 d16, d19
    vmrs APSR_nzcv, fpscr
    bpl .l553_2
.l553_1:
    vmov r0, r1, d17
    b .l553_3
.l553_2:
    movw r0, #0
    mov r2, #33554432
    movt r0, #16800
    vmov.f64 d24, #-1.000000e+00
    vmov d19, r2, r0
    vmul.f64 d20, d16, d19
    vsub.f64 d21, d20, d16
    vsub.f64 d20, d20, d21
    vmul.f64 d21, d17, d17
    vmov.f64 d23, d21
    vsub.f64 d22, d16, d20
    vnmls.f64 d23, d20, d20
    vmul.f64 d20, d20, d22
    vadd.f64 d23, d23, d20
    vsub.f64 d21, d18, d21
    vadd.f64 d20, d20, d23
    vadd.f64 d24, d21, d24
    vnmul.f64 d17, d17, d17
    vmla.f64 d20, d22, d22
    vsub.f64 d23, d24, d21
    vsub.f64 d17, d17, d24
    vadd.f64 d18, d23, d18
    vmov d22, r1, r1
    vadd.f64 d17, d17, d18
    vsub.f64 d18, d22, d20
    vadd.f64 d18, d17, d18
    vadd.f64 d17, d21, d18
    vsub.f64 d20, d21, d17
    vadd.f64 d18, d18, d20
    vcmp.f64 d17, #0
    vmrs APSR_nzcv, fpscr
    beq .l553_4
    vsqrt.f64 d20, d17
    vmul.f64 d19, d20, d19
    vsub.f64 d21, d19, d20
    vsub.f64 d19, d19, d21
    vmul.f64 d21, d20, d20
    vmov.f64 d23, d21
    vsub.f64 d22, d20, d19
    vnmls.f64 d23, d19, d19
    vmul.f64 d19, d19, d22
    vadd.f64 d23, d23, d19
    vadd.f64 d19, d19, d23
    vmla.f64 d19, d22, d22
    vsub.f64 d17, d17, d21
    vsub.f64 d17, d17, d19
    vadd.f64 d19, d20, d20
    vadd.f64 d17, d18, d17
    vdiv.f64 d18, d17, d19
    vadd.f64 d17, d20, d18
    vsub.f64 d19, d20, d17
    vadd.f64 d18, d18, d19
.l553_4:
    movw r1, #0
    mov r2, #0
    movt r1, #17328
    vmov d19, r2, r1
    vmul.f64 d19, d17, d19
    vcmp.f64 d19, d16
    vmrs APSR_nzcv, fpscr
    bpl .l553_5
    movw r0, #8699
    movw r1, #11544
    movt r0, #16377
    movt r1, #21572
    vmov d16, r1, r0
    b .l553_6
.l553_5:
    vdiv.f64 d19, d16, d17
    mov r1, #33554432
    vmov d20, r1, r0
    vmul.f64 d24, d17, d19
    vmul.f64 d21, d17, d20
    vmul.f64 d20, d19, d20
    vsub.f64 d22, d21, d17
    vsub.f64 d23, d20, d19
    vsub.f64 d21, d21, d22
    vsub.f64 d20, d20, d23
    vmov.f64 d22, d24
    vnmls.f64 d22, d21, d20
    vsub.f64 d23, d17, d21
    vmla.f64 d22, d20, d23
    vsub.f64 d20, d19, d20
    vmla.f64 d22, d21, d20
    vmla.f64 d22, d23, d20
    vsub.f64 d16, d16, d24
    vsub.f64 d16, d16, d22
    vmls.f64 d16, d18, d19
    vdiv.f64 d16, d16, d17
    vadd.f64 d17, d19, d16
    vsub.f64 d18, d19, d17
    vadd.f64 d16, d16, d18
    vmov r0, r1, d16
    vmov r2, r3, d17
    strd r0, r1, [sp]
    add r0, sp, #8
    bl __lasm_atan
    vldr d16, [sp, #8]
.l553_6:
    vmov r0, r1, d16
    lsr r2, r4, #31
    bfi r1, r2, #31, #1
.l553_3:
    add sp, sp, #24
    pop {r4, pc}

acos:
    push {r4, r5, r11, lr}
    vpush {d8}
    vmov.f64 d17, #1.000000e+00
    vabs.f64 d16, d0
    vcmp.f64 d16, d17
    vmov.f64 d8, d0
    vmrs APSR_nzcv, fpscr
    bls .l554_0
    vcmp.f64 d8, d8
    movw r0, #0
    movt r0, #32760
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov d16, r1, r0
    vselvs.f64 d0, d8, d16
    b .l554_1
.l554_0:
    movw r1, #0
    mov r2, #0
    movt r1, #15408
    movw r0, #8699
    vmov d18, r2, r1
    movw r4, #11544
    movt r0, #16377
    movt r4, #21572
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bpl .l554_2
    vmov d0, r4, r0
    b .l554_1
.l554_2:
    vmov.f64 d18, #5.000000e-01
    movw r1, #0
    movt r1, #16800
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    ble .l554_3
    vadd.f64 d18, d16, d17
    mov r2, #33554432
    vsub.f64 d20, d17, d16
    vmov d19, r2, r1
    vmov.f64 d21, #-1.000000e+00
    vmul.f64 d22, d18, d19
    vmul.f64 d19, d20, d19
    vsub.f64 d24, d22, d18
    vsub.f64 d25, d19, d20
    vmul.f64 d28, d20, d18
    vadd.f64 d23, d20, d21
    vsub.f64 d22, d22, d24
    vsub.f64 d19, d19, d25
    vneg.f64 d26, d16
    vsub.f64 d27, d23, d20
    vsub.f64 d23, d26, d23
    vmov.f64 d26, d28
    vnmls.f64 d26, d19, d22
    vadd.f64 d24, d27, d17
    vsub.f64 d27, d18, d22
    vadd.f64 d21, d18, d21
    vmla.f64 d26, d19, d27
    vsub.f64 d25, d21, d18
    vsub.f64 d19, d20, d19
    vadd.f64 d23, d23, d24
    vmla.f64 d26, d22, d19
    vsub.f64 d21, d16, d21
    vadd.f64 d17, d25, d17
    vmul.f64 d18, d18, d23
    vadd.f64 d17, d21, d17
    vmla.f64 d18, d20, d17
    vmla.f64 d26, d19, d27
    vadd.f64 d18, d18, d26
    vadd.f64 d17, d28, d18
    vsub.f64 d19, d28, d17
    b .l554_4
.l554_3:
    mov r2, #33554432
    vmov.f64 d22, #-1.000000e+00
    vmov d18, r2, r1
    mov r2, #0
    vmul.f64 d18, d16, d18
    vsub.f64 d19, d18, d16
    vsub.f64 d18, d18, d19
    vmul.f64 d19, d8, d8
    vmov.f64 d21, d19
    vsub.f64 d20, d16, d18
    vnmls.f64 d21, d18, d18
    vmul.f64 d18, d18, d20
    vadd.f64 d21, d21, d18
    vsub.f64 d19, d17, d19
    vadd.f64 d18, d18, d21
    vadd.f64 d22, d19, d22
    vnmul.f64 d21, d8, d8
    vmla.f64 d18, d20, d20
    vsub.f64 d23, d22, d19
    vsub.f64 d20, d21, d22
    vadd.f64 d17, d23, d17
    vmov d21, r2, r2
    vadd.f64 d17, d20, d17
    vsub.f64 d18, d21, d18
    vadd.f64 d18, d17, d18
    vadd.f64 d17, d19, d18
    vsub.f64 d19, d19, d17
.l554_4:
    vadd.f64 d18, d18, d19
    vcmp.f64 d17, #0
    vmrs APSR_nzcv, fpscr
    beq .l554_5
    vsqrt.f64 d19, d17
    mov r2, #33554432
    vmov d20, r2, r1
    vmul.f64 d20, d19, d20
    vsub.f64 d21, d20, d19
    vsub.f64 d20, d20, d21
    vmul.f64 d21, d19, d19
    vmov.f64 d23, d21
    vsub.f64 d22, d19, d20
    vnmls.f64 d23, d20, d20
    vmul.f64 d20, d20, d22
    vadd.f64 d23, d23, d20
    vadd.f64 d20, d20, d23
    vmla.f64 d20, d22, d22
    vsub.f64 d17, d17, d21
    vsub.f64 d17, d17, d20
    vadd.f64 d20, d19, d19
    vadd.f64 d17, d18, d17
    vdiv.f64 d18, d17, d20
    vadd.f64 d17, d19, d18
    vsub.f64 d19, d19, d17
    vadd.f64 d18, d18, d19
.l554_5:
    movw r3, #0
    mov r2, #0
    movt r3, #17328
    movw r5, #23559
    vmov d19, r2, r3
    movt r5, #13076
    vmul.f64 d19, d16, d19
    vcmp.f64 d17, d19
    vmrs APSR_nzcv, fpscr
    ble .l554_6
    movw r1, #42534
    vmov d0, r4, r0
    movt r1, #15505
    vmov d1, r5, r1
    b .l554_7
.l554_6:
    vdiv.f64 d19, d17, d16
    mov r0, #33554432
    vmov d20, r0, r1
    mov r0, #-2147483648
    vmul.f64 d24, d16, d19
    vmul.f64 d21, d16, d20
    vmul.f64 d20, d19, d20
    vsub.f64 d22, d21, d16
    vsub.f64 d23, d20, d19
    vsub.f64 d21, d21, d22
    vsub.f64 d20, d20, d23
    vmov.f64 d22, d24
    vnmls.f64 d22, d21, d20
    vsub.f64 d23, d16, d21
    vmla.f64 d22, d23, d20
    vsub.f64 d20, d19, d20
    vmla.f64 d22, d21, d20
    vmla.f64 d22, d23, d20
    vsub.f64 d17, d17, d24
    vsub.f64 d17, d17, d22
    vadd.f64 d17, d18, d17
    vmov d18, r2, r0
    vmla.f64 d17, d19, d18
    vdiv.f64 d16, d17, d16
    vadd.f64 d0, d19, d16
    vsub.f64 d17, d19, d0
    vadd.f64 d1, d16, d17
    bl __lasm_atan
.l554_7:
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    bpl .l554_1
    movw r0, #8699
    vneg.f64 d19, d0
    movt r0, #16393
    vmov d16, r4, r0
    movw r0, #8699
    movt r0, #49161
    vsub.f64 d17, d16, d0
    vmov d18, r4, r0
    movw r0, #42534
    movt r0, #15521
    vadd.f64 d18, d17, d18
    vsub.f64 d20, d18, d17
    vsub.f64 d18, d19, d18
    vadd.f64 d16, d20, d16
    vmov d21, r5, r0
    vadd.f64 d16, d18, d16
    vsub.f64 d19, d21, d1
    vadd.f64 d16, d19, d16
    vadd.f64 d0, d17, d16
.l554_1:
    vpop {d8}
    pop {r4, r5, r11, pc}

acos.soft:
    push {r4, r5, r11, lr}
    vpush {d8}
    sub sp, sp, #24
    vmov.f64 d17, #1.000000e+00
    vmov d8, r0, r1
    bfc r1, #31, #1
    vmov d16, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bls .l555_0
    vcmp.f64 d8, d8
    movw r0, #0
    movt r0, #32760
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov d16, r1, r0
    vselvs.f64 d16, d8, d16
    b .l555_1
.l555_0:
    movw r1, #0
    mov r2, #0
    movt r1, #15408
    movw r0, #8699
    vmov d18, r2, r1
    movw r4, #11544
    movt r0, #16377
    movt r4, #21572
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bpl .l555_2
    vmov d16, r4, r0
    b .l555_1
.l555_2:
    vmov.f64 d18, #5.000000e-01
    movw r1, #0
    movt r1, #16800
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    ble .l555_3
    vadd.f64 d18, d16, d17
    mov r2, #33554432
    vsub.f64 d20, d17, d16
    vmov d19, r2, r1
    vmov.f64 d21, #-1.000000e+00
    vmul.f64 d22, d18, d19
    vmul.f64 d19, d20, d19
    vsub.f64 d24, d22, d18
    vsub.f64 d25, d19, d20
    vmul.f64 d28, d20, d18
    vadd.f64 d23, d20, d21
    vsub.f64 d22, d22, d24
    vsub.f64 d19, d19, d25
    vneg.f64 d26, d16
    vsub.f64 d27, d23, d20
    vsub.f64 d23, d26, d23
    vmov.f64 d26, d28
    vnmls.f64 d26, d19, d22
    vadd.f64 d24, d27, d17
    vsub.f64 d27, d18, d22
    vadd.f64 d21, d18, d21
    vmla.f64 d26, d19, d27
    vsub.f64 d25, d21, d18
    vsub.f64 d19, d20, d19
    vadd.f64 d23, d23, d24
    vmla.f64 d26, d22, d19
    vsub.f64 d21, d16, d21
    vadd.f64 d17, d25, d17
    vmul.f64 d18, d18, d23
    vadd.f64 d17, d21, d17
    vmla.f64 d18, d20, d17
    vmla.f64 d26, d19, d27
    vadd.f64 d18, d18, d26
    vadd.f64 d17, d28, d18
    vsub.f64 d19, d28, d17
    b .l555_4
.l555_3:
    mov r2, #33554432
    vmov.f64 d22, #-1.000000e+00
    vmov d18, r2, r1
    mov r2, #0
    vmul.f64 d18, d16, d18
    vsub.f64 d19, d18, d16
    vsub.f64 d18, d18, d19
    vmul.f64 d19, d8, d8
    vmov.f64 d21, d19
    vsub.f64 d20, d16, d18
    vnmls.f64 d21, d18, d18
    vmul.f64 d18, d18, d20
    vadd.f64 d21, d21, d18
    vsub.f64 d19, d17, d19
    vadd.f64 d18, d18, d21
    vadd.f64 d22, d19, d22
    vnmul.f64 d21, d8, d8
    vmla.f64 d18, d20, d20
    vsub.f64 d23, d22, d19
    vsub.f64 d20, d21, d22
    vadd.f64 d17, d23, d17
    vmov d21, r2, r2
    vadd.f64 d17, d20, d17
    vsub.f64 d18, d21, d18
    vadd.f64 d18, d17, d18
    vadd.f64 d17, d19, d18
    vsub.f64 d19, d19, d17
.l555_4:
    vadd.f64 d18, d18, d19
    vcmp.f64 d17, #0
    vmrs APSR_nzcv, fpscr
    beq .l555_5
    vsqrt.f64 d19, d17
    mov r2, #33554432
    vmov d20, r2, r1
    vmul.f64 d20, d19, d20
    vsub.f64 d21, d20, d19
    vsub.f64 d20, d20, d21
    vmul.f64 d21, d19, d19
    vmov.f64 d23, d21
    vsub.f64 d22, d19, d20
    vnmls.f64 d23, d20, d20
    vmul.f64 d20, d20, d22
    vadd.f64 d23, d23, d20
    vadd.f64 d20, d20, d23
    vmla.f64 d20, d22, d22
    vsub.f64 d17, d17, d21
    vsub.f64 d17, d17, d20
    vadd.f64 d20, d19, d19
    vadd.f64 d17, d18, d17
    vdiv.f64 d18, d17, d20
    vadd.f64 d17, d19, d18
    vsub.f64 d19, d19, d17
    vadd.f64 d18, d18, d19
.l555_5:
    movw r3, #0
    mov r2, #0
    movt r3, #17328
    movw r5, #23559
    vmov d19, r2, r3
    movt r5, #13076
    vmul.f64 d19, d16, d19
    vcmp.f64 d19, d17
    vmrs APSR_nzcv, fpscr
    bpl .l555_6
    movw r1, #42534
    vmov d16, r4, r0
    movt r1, #15505
    str r5, [sp, #16]
    str r1, [sp, #20]
    b .l555_7
.l555_6:
    vdiv.f64 d19, d17, d16
    mov r0, #33554432
    vmov d20, r0, r1
    mov r0, #-2147483648
    vmul.f64 d24, d16, d19
    vmul.f64 d21, d16, d20
    vmul.f64 d20, d19, d20
    vsub.f64 d22, d21, d16
    vsub.f64 d23, d20, d19
    vsub.f64 d21, d21, d22
    vsub.f64 d20, d20, d23
    vmov.f64 d22, d24
    vnmls.f64 d22, d21, d20
    vsub.f64 d23, d16, d21
    vmla.f64 d22, d23, d20
    vsub.f64 d20, d19, d20
    vmla.f64 d22, d21, d20
    vmla.f64 d22, d23, d20
    vsub.f64 d17, d17, d24
    vsub.f64 d17, d17, d22
    vadd.f64 d17, d18, d17
    vmov d18, r2, r0
    vmla.f64 d17, d19, d18
    vdiv.f64 d16, d17, d16
    vadd.f64 d17, d19, d16
    vsub.f64 d18, d19, d17
    vadd.f64 d16, d16, d18
    vmov r0, r1, d16
    vmov r2, r3, d17
    strd r0, r1, [sp]
    add r0, sp, #8
    bl __lasm_atan
    vldr d16, [sp, #8]
.l555_7:
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    bpl .l555_1
    movw r0, #8699
    vldr d21, [sp, #16]
    movt r0, #16393
    vmov d17, r4, r0
    movw r0, #8699
    movt r0, #49161
    vsub.f64 d18, d17, d16
    vmov d19, r4, r0
    movw r0, #42534
    vneg.f64 d16, d16
    movt r0, #15521
    vadd.f64 d19, d18, d19
    vsub.f64 d20, d19, d18
    vsub.f64 d16, d16, d19
    vadd.f64 d17, d20, d17
    vmov d22, r5, r0
    vadd.f64 d16, d16, d17
    vsub.f64 d19, d22, d21
    vadd.f64 d16, d19, d16
    vadd.f64 d16, d18, d16
.l555_1:
    vmov r0, r1, d16
    add sp, sp, #24
    vpop {d8}
    pop {r4, r5, r11, pc}

hypot:
    movw r0, #0
    mov r1, #0
    movt r0, #32752
    vmov.f64 d16, d0
    vabs.f64 d19, d0
    vmov d0, r1, r0
    vcmp.f64 d19, d0
    vmrs APSR_nzcv, fpscr
    beq .l556_0
    vmov d17, r1, r0
    vabs.f64 d20, d1
    vcmp.f64 d20, d17
    vmrs APSR_nzcv, fpscr
    bxeq lr
.l556_1:
    vcmp.f64 d16, d1
    vmrs APSR_nzcv, fpscr
    bvs .l556_2
    vcmp.f64 d20, d19
    movw r1, #0
    movt r1, #15408
    mov r0, #0
    vmrs APSR_nzcv, fpscr
    vmov d16, r0, r1
    vcmp.f64 d20, d19
    vselgt.f64 d17, d20, d19
    vmrs APSR_nzcv, fpscr
    vmul.f64 d16, d17, d16
    vselgt.f64 d18, d19, d20
    vcmp.f64 d18, d16
    vmrs APSR_nzcv, fpscr
    bls .l556_2
    movw r1, #0
    movt r1, #24368
    vmov d16, r0, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    ble .l556_3
    movw r0, #0
    mov r1, #0
    movt r0, #6768
    vmov d16, r1, r0
    movw r0, #0
    movt r0, #25968
    vmul.f64 d18, d18, d16
    vmul.f64 d17, d17, d16
    vmov d16, r1, r0
    b .l556_4
.l556_2:
    vadd.f64 d0, d19, d20
    bx lr
.l556_3:
    movw r1, #0
    movt r1, #9968
    vmov d16, r0, r1
    vcmp.f64 d18, d16
    vmrs APSR_nzcv, fpscr
    bpl .l556_5
    movw r1, #0
    movt r1, #25968
    vmov d16, r0, r1
    movw r1, #0
    movt r1, #6768
    vmul.f64 d18, d18, d16
    vmul.f64 d17, d17, d16
    vmov d16, r0, r1
    b .l556_4
.l556_5:
    vmov.f64 d16, #1.000000e+00
.l556_4:
    movw r0, #0
    mov r1, #33554432
    movt r0, #16800
    vmul.f64 d24, d18, d18
    vmov d19, r1, r0
    vmov.f64 d26, d24
    vmul.f64 d20, d17, d19
    vmul.f64 d21, d18, d19
    vsub.f64 d22, d20, d17
    vsub.f64 d23, d21, d18
    vsub.f64 d20, d20, d22
    vmul.f64 d22, d17, d17
    vsub.f64 d21, d21, d23
    vmov.f64 d25, d22
    vsub.f64 d23, d17, d20
    vsub.f64 d18, d18, d21
    vnmls.f64 d25, d20, d20
    vnmls.f64 d26, d21, d21
    vmul.f64 d20, d20, d23
    vmul.f64 d21, d21, d18
    vadd.f64 d25, d25, d20
    vadd.f64 d26, d26, d21
    vadd.f64 d17, d24, d22
    vadd.f64 d20, d20, d25
    vadd.f64 d21, d21, d26
    vsub.f64 d27, d17, d22
    vmla.f64 d21, d18, d18
    vmla.f64 d20, d23, d23
    vsub.f64 d25, d27, d17
    vsub.f64 d18, d24, d27
    vadd.f64 d22, d22, d25
    vadd.f64 d18, d18, d22
    vadd.f64 d20, d21, d20
    vadd.f64 d20, d18, d20
    vadd.f64 d18, d17, d20
    vcmp.f64 d18, #0
    vmrs APSR_nzcv, fpscr
    beq .l556_6
    vsqrt.f64 d21, d18
    vmul.f64 d19, d21, d19
    vsub.f64 d22, d19, d21
    vsub.f64 d19, d19, d22
    vmul.f64 d22, d21, d21
    vmov.f64 d24, d22
    vsub.f64 d23, d21, d19
    vnmls.f64 d24, d19, d19
    vmul.f64 d19, d19, d23
    vadd.f64 d24, d24, d19
    vadd.f64 d19, d19, d24
    vmla.f64 d19, d23, d23
    vsub.f64 d17, d17, d18
    vsub.f64 d18, d18, d22
    vsub.f64 d18, d18, d19
    vadd.f64 d17, d20, d17
    vadd.f64 d19, d21, d21
    vadd.f64 d17, d17, d18
    vdiv.f64 d17, d17, d19
    vadd.f64 d18, d21, d17
.l556_6:
    vmul.f64 d0, d16, d18
.l556_0:
    bx lr

hypot.soft:
    push {r4, lr}
    movw r12, #0
    mov r4, r1
    bfc r4, #31, #1
    movt r12, #32752
    mov lr, #0
    vmov d17, lr, r12
    vmov d16, r0, r4
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    beq .l557_0
    mov r4, r3
    vmov d18, lr, r12
    bfc r4, #31, #1
    vmov d19, r2, r4
    vcmp.f64 d19, d18
    vmrs APSR_nzcv, fpscr
    beq .l557_0
    vmov d17, r2, r3
    vmov d18, r0, r1
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    bvs .l557_1
    vcmp.f64 d19, d16
    movw r1, #0
    movt r1, #15408
    mov r0, #0
    vmrs APSR_nzcv, fpscr
    vmov d18, r0, r1
    vcmp.f64 d19, d16
    vselgt.f64 d17, d19, d16
    vmrs APSR_nzcv, fpscr
    vmul.f64 d20, d17, d18
    vselgt.f64 d18, d16, d19
    vcmp.f64 d18, d20
    vmrs APSR_nzcv, fpscr
    bls .l557_1
    movw r1, #0
    movt r1, #24368
    vmov d16, r0, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    ble .l557_2
    movw r0, #0
    mov r1, #0
    movt r0, #6768
    vmov d16, r1, r0
    movw r0, #0
    movt r0, #25968
    vmul.f64 d18, d18, d16
    vmul.f64 d17, d17, d16
    vmov d16, r1, r0
    b .l557_3
.l557_1:
    vadd.f64 d17, d16, d19
    b .l557_0
.l557_2:
    movw r1, #0
    movt r1, #9968
    vmov d16, r0, r1
    vcmp.f64 d18, d16
    vmrs APSR_nzcv, fpscr
    bpl .l557_4
    movw r1, #0
    movt r1, #25968
    vmov d16, r0, r1
    movw r1, #0
    movt r1, #6768
    vmul.f64 d18, d18, d16
    vmul.f64 d17, d17, d16
    vmov d16, r0, r1
    b .l557_3
.l557_4:
    vmov.f64 d16, #1.000000e+00
.l557_3:
    movw r0, #0
    mov r1, #33554432
    movt r0, #16800
    vmov d19, r1, r0
    vmul.f64 d20, d18, d19
    vmul.f64 d21, d17, d19
    vsub.f64 d22, d20, d18
    vsub.f64 d23, d21, d17
    vsub.f64 d21, d21, d23
    vsub.f64 d20, d20, d22
    vmul.f64 d22, d18, d18
    vmul.f64 d23, d17, d17
    vmov.f64 d25, d22
    vmov.f64 d26, d23
    vsub.f64 d24, d17, d21
    vsub.f64 d18, d18, d20
    vnmls.f64 d25, d20, d20
    vnmls.f64 d26, d21, d21
    vmul.f64 d20, d20, d18
    vmul.f64 d21, d21, d24
    vadd.f64 d25, d25, d20
    vadd.f64 d26, d26, d21
    vadd.f64 d17, d23, d22
    vadd.f64 d20, d20, d25
    vadd.f64 d21, d21, d26
    vsub.f64 d27, d17, d23
    vmla.f64 d20, d18, d18
    vmla.f64 d21, d24, d24
    vsub.f64 d25, d27, d17
    vsub.f64 d18, d22, d27
    vadd.f64 d22, d23, d25
    vadd.f64 d18, d18, d22
    vadd.f64 d20, d21, d20
    vadd.f64 d20, d18, d20
    vadd.f64 d18, d17, d20
    vcmp.f64 d18, #0
    vmrs APSR_nzcv, fpscr
    beq .l557_5
    vsqrt.f64 d21, d18
    vmul.f64 d19, d21, d19
    vsub.f64 d22, d19, d21
    vsub.f64 d19, d19, d22
    vmul.f64 d22, d21, d21
    vmov.f64 d24, d22
    vsub.f64 d23, d21, d19
    vnmls.f64 d24, d19, d19
    vmul.f64 d19, d19, d23
    vadd.f64 d24, d24, d19
    vadd.f64 d19, d19, d24
    vmla.f64 d19, d23, d23
    vsub.f64 d17, d17, d18
    vsub.f64 d18, d18, d22
    vsub.f64 d18, d18, d19
    vadd.f64 d17, d20, d17
    vadd.f64 d19, d21, d21
    vadd.f64 d17, d17, d18
    vdiv.f64 d17, d17, d19
    vadd.f64 d18, d21, d17
.l557_5:
    vmul.f64 d17, d16, d18
.l557_0:
    vmov r0, r1, d17
    pop {r4, pc}

hypotf:
    vcvt.f64.f32 d16, s0
    movw r0, #0
    movt r0, #32752
    mov r1, #0
    vmov d17, r1, r0
    movw r0, #0
    vabs.f64 d18, d16
    movt r0, #32640
    vcmp.f64 d18, d17
    vmov s0, r0
    vmrs APSR_nzcv, fpscr
    bne .l558_0
    bx lr
.l558_0:
    vcvt.f64.f32 d18, s1
    vabs.f64 d19, d18
    vcmp.f64 d19, d17
    vmrs APSR_nzcv, fpscr
    bxeq lr
.l558_1:
    vmul.f64 d17, d18, d18
    vmla.f64 d17, d16, d16
    vsqrt.f64 d16, d17
    vcvt.f32.f64 s0, d16
    bx lr

hypotf.soft:
    vmov s0, r0
    movw r0, #0
    movt r0, #32752
    mov r2, #0
    vcvt.f64.f32 d16, s0
    vmov d17, r2, r0
    movw r0, #0
    vabs.f64 d18, d16
    movt r0, #32640
    vcmp.f64 d18, d17
    vmov s0, r0
    vmrs APSR_nzcv, fpscr
    beq .l559_0
    vmov s2, r1
    vcvt.f64.f32 d18, s2
    vabs.f64 d19, d18
    vcmp.f64 d19, d17
    vmrs APSR_nzcv, fpscr
    beq .l559_0
    vmul.f64 d17, d18, d18
    vmla.f64 d17, d16, d16
    vsqrt.f64 d16, d17
    vcvt.f32.f64 s0, d16
.l559_0:
    vmov r0, s0
    bx lr

fmod:
    vcmp.f64 d0, d1
    vmrs APSR_nzcv, fpscr
    bvs .l560_0
    movw r0, #0
    mov r1, #0
    movt r0, #32760
    vabs.f64 d17, d0
    vmov d16, r1, r0
    movw r0, #0
    movt r0, #32752
    vmov d18, r1, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    vcmpne.f64 d1, #0
    vmrsne APSR_nzcv, fpscr
    bne .l560_1
.l560_2:
    vmov.f64 d0, d16
    bx lr
.l560_1:
    vmov d18, r1, r0
    vabs.f64 d16, d1
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bpl .l560_3
    vmov r0, r3, d17
    vmov r2, r1, d16
    subs r0, r0, r2
    sbcs r0, r3, r1
    blo .l560_3
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #4
    lsr r12, r1, #20
    cmp r12, #1
    mov r11, #1
    mov r0, #1
    lsrhi r11, r1, #20
    lsr r7, r3, #20
    cmp r7, #1
    mvn r6, #1
    lsrhi r0, r3, #20
    vmov r3, r8, d0
    cmp r7, #0
    movw r10, #65535
    movt r10, #15
    mov r4, r8
    bfc r4, #20, #12
    orrne r4, r4, #1048576
    subs r9, r3, #1
    sbc lr, r4, #0
    subs r6, r6, r9
    sbcs r6, r10, lr
    blo .l560_4
    mvn lr, #0
.l560_5:
    lsl r4, r4, #1
    adds r7, lr, r3, lsl #1
    orr r4, r4, r3, lsr #31
    sub r0, r0, #1
    sbc r6, r4, #0
    subs r7, r7, lr
    lsl r3, r3, #1
    sbcs r6, r6, r10
    blo .l560_5
.l560_4:
    bfc r1, #20, #12
    cmp r12, #0
    beq .l560_6
    orr r6, r1, #1048576
    b .l560_7
.l560_6:
    lsl r7, r1, #1
    orr r6, r7, r2, lsr #31
    sub r11, r11, #1
    cmp r1, #524288
    lsl r2, r2, #1
    mov r1, r6
    blo .l560_6
.l560_7:
    vmov.f64 d16, d0
    cmp r11, r0
    bgt .l560_8
    subs r7, r3, r2
    mov r12, #0
    sbcs r1, r4, r6
    movwlo r12, #1
    cmp r12, #0
    movne r7, r3
    movne r1, r4
    cmp r11, r0
    bne .l560_9
    mov r0, r7
    b .l560_10
.l560_3:
    vmov.f64 d16, d0
    b .l560_2
.l560_9:
    sub r3, r11, r0
.l560_11:
    lsl r0, r1, #1
    orr r4, r0, r7, lsr #31
    rsbs r0, r2, r7, lsl #1
    mov r5, #0
    sbcs r1, r4, r6
    movwlo r5, #1
    cmp r5, #0
    lslne r0, r7, #1
    movne r1, r4
    adds r3, r3, #1
    mov r7, r0
    blo .l560_11
.l560_10:
    bl __aeabi_ul2d
    movw r2, #1075
    vmov d0, r0, r1
    sub r2, r11, r2
    mov r0, r2
    bl scalbn
    vmov.f64 d16, #1.000000e+00
    lsr r2, r8, #31
    vmov r0, r1, d16
    bfi r1, r2, #31, #1
    vmov d16, r0, r1
    vmul.f64 d16, d16, d0
.l560_8:
    add sp, sp, #4
    pop {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    b .l560_2
.l560_0:
    vadd.f64 d16, d0, d1
    b .l560_2

fmod.soft:
    vmov d18, r2, r3
    vmov d16, r0, r1
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bvs .l561_0
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #4
    mov r8, r1
    movw r1, #0
    movt r1, #32760
    mov r2, #0
    vmov d17, r2, r1
    movw r1, #0
    movt r1, #32752
    vabs.f64 d19, d16
    vmov d20, r2, r1
    vcmp.f64 d19, d20
    vmrs APSR_nzcv, fpscr
    vcmpne.f64 d18, #0
    vmrsne APSR_nzcv, fpscr
    bne .l561_1
.l561_2:
    add sp, sp, #4
    pop {r4, r5, r6, r7, r8, r9, r10, r11, lr}
.l561_3:
    vmov r0, r1, d17
    bx lr
.l561_1:
    vabs.f64 d17, d18
    vmov d18, r2, r1
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l561_4
    vmov r3, r7, d19
    vmov r2, r1, d17
    subs r3, r3, r2
    sbcs r3, r7, r1
    blo .l561_4
    lsr r12, r1, #20
    cmp r12, #1
    mov r11, #1
    mov r4, r8
    mov r3, #1
    lsrhi r11, r1, #20
    lsr r6, r7, #20
    cmp r6, #1
    lsrhi r3, r7, #20
    cmp r6, #0
    bfc r4, #20, #12
    mvn r6, #1
    orrne r4, r4, #1048576
    subs r9, r0, #1
    movw r10, #65535
    sbc lr, r4, #0
    subs r6, r6, r9
    movt r10, #15
    sbcs r6, r10, lr
    blo .l561_5
    mvn lr, #0
.l561_6:
    lsl r4, r4, #1
    adds r7, lr, r0, lsl #1
    orr r4, r4, r0, lsr #31
    sub r3, r3, #1
    sbc r6, r4, #0
    subs r7, r7, lr
    lsl r0, r0, #1
    sbcs r6, r6, r10
    blo .l561_6
.l561_5:
    bfc r1, #20, #12
    cmp r12, #0
    beq .l561_7
    orr r6, r1, #1048576
    b .l561_8
.l561_7:
    lsl r7, r1, #1
    orr r6, r7, r2, lsr #31
    sub r11, r11, #1
    cmp r1, #524288
    lsl r2, r2, #1
    mov r1, r6
    blo .l561_7
.l561_8:
    vmov.f64 d17, d16
    cmp r11, r3
    bgt .l561_2
    subs r7, r0, r2
    mov r12, #0
    sbcs r1, r4, r6
    movwlo r12, #1
    cmp r12, #0
    movne r7, r0
    movne r1, r4
    cmp r11, r3
    bne .l561_9
    mov r0, r7
    b .l561_10
.l561_4:
    vmov.f64 d17, d16
    b .l561_2
.l561_9:
    sub r3, r11, r3
.l561_11:
    lsl r0, r1, #1
    orr r4, r0, r7, lsr #31
    rsbs r0, r2, r7, lsl #1
    mov r5, #0
    sbcs r1, r4, r6
    movwlo r5, #1
    cmp r5, #0
    lslne r0, r7, #1
    movne r1, r4
    adds r3, r3, #1
    mov r7, r0
    blo .l561_11
.l561_10:
    bl __aeabi_ul2d
    movw r2, #1075
    sub r2, r11, r2
    bl scalbn
    vmov.f64 d16, #1.000000e+00
    vmov r2, r3, d16
    vmov d16, r0, r1
    lsr r0, r8, #31
    bfi r3, r0, #31, #1
    vmov d17, r2, r3
    vmul.f64 d17, d17, d16
    b .l561_2
.l561_0:
    vadd.f64 d17, d16, d18
    b .l561_3

remquo:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #4
    vpush {d8, d9}
    sub sp, sp, #8
    vcmp.f64 d0, d1
    vmov.f64 d8, d1
    vmov.f64 d9, d0
    vmrs APSR_nzcv, fpscr
    bvs .l562_0
    movw r1, #0
    mov r8, #0
    movt r1, #32760
    vabs.f64 d16, d9
    vmov d0, r8, r1
    movw r1, #0
    movt r1, #32752
    vmov d17, r8, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    vcmpne.f64 d8, #0
    vmrsne APSR_nzcv, fpscr
    bne .l562_1
.l562_2:
    vmov r2, r1, d9
    vmov r3, r2, d8
    lsr r1, r1, #31
    cmp r1, r2, lsr #31
    rsbne r8, r8, #0
    str r8, [r0]
    add sp, sp, #8
    vpop {d8, d9}
    add sp, sp, #4
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l562_1:
    vmov d18, r8, r1
    vabs.f64 d17, d8
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l562_3
    str r0, [sp, #4]
    vmov r0, r3, d17
    vmov r2, r7, d16
    mov r10, #1
    mov r2, #1
    mvn r4, #1
    movw r9, #65535
    movt r9, #15
    lsr r12, r3, #20
    cmp r12, #1
    lsrhi r10, r3, #20
    lsr r6, r7, #20
    cmp r6, #1
    lsrhi r2, r7, #20
    vmov r5, r7, d9
    cmp r6, #0
    str r7, [sp]
    bfc r7, #20, #12
    orrne r7, r7, #1048576
    subs r11, r5, #1
    sbc lr, r7, #0
    subs r4, r4, r11
    sbcs r4, r9, lr
    blo .l562_4
    mvn r4, #0
.l562_5:
    lsl r7, r7, #1
    adds r1, r4, r5, lsl #1
    orr r7, r7, r5, lsr #31
    sub r2, r2, #1
    sbc r6, r7, #0
    subs r1, r1, r4
    lsl r5, r5, #1
    sbcs r1, r6, r9
    blo .l562_5
.l562_4:
    bfc r3, #20, #12
    cmp r12, #0
    beq .l562_6
    orr lr, r3, #1048576
    b .l562_7
.l562_6:
    lsl r1, r3, #1
    orr lr, r1, r0, lsr #31
    sub r10, r10, #1
    cmp r3, #524288
    lsl r0, r0, #1
    mov r3, lr
    blo .l562_6
.l562_7:
    cmp r10, r2
    ble .l562_8
    vadd.f64 d18, d16, d16
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    ble .l562_9
    add r0, r2, #1
    vmov.f64 d0, d9
    cmp r0, r10
    ldr r0, [sp, #4]
    blt .l562_2
    vmov.f64 d18, #1.000000e+00
    ldr r2, [sp]
    mov r8, #1
    lsr r2, r2, #31
    vmov r3, r1, d18
    vsub.f64 d16, d16, d17
    bfi r1, r2, #31, #1
    vmov d17, r3, r1
    vmul.f64 d0, d17, d16
    b .l562_2
.l562_3:
    vmov.f64 d0, d9
    b .l562_2
.l562_8:
    subs r6, r5, r0
    mov r1, #0
    sbcs r3, r7, lr
    mov r12, #0
    movwhs r1, #1
    cmp r1, #0
    moveq r3, r7
    moveq r6, r5
    cmp r10, r2
    bne .l562_10
    mov r5, r1
    mov r2, r6
    b .l562_11
.l562_10:
    subs r1, r5, r0
    sub r4, r10, r2
    sbcs r1, r7, lr
    mov r7, #0
    movwhs r7, #1
.l562_12:
    lsl r1, r3, #1
    orr r5, r1, r6, lsr #31
    rsbs r2, r0, r6, lsl #1
    mov r1, #0
    sbcs r3, r5, lr
    movwhs r1, #1
    cmp r1, #0
    moveq r3, r5
    orr r5, r1, r7, lsl #1
    lsleq r2, r6, #1
    lsl r6, r12, #1
    orr r12, r6, r7, lsr #31
    adds r4, r4, #1
    mov r6, r2
    mov r7, r5
    blo .l562_12
.l562_11:
    lsl r7, r3, #1
    subs r4, r0, r2, lsl #1
    orr r7, r7, r2, lsr #31
    mov r6, #0
    sbcs r4, lr, r7
    eor r7, r7, lr
    eor r4, r0, r2, lsl #1
    movwlo r6, #1
    orr r7, r4, r7
    subs r0, r0, r2
    clz r7, r7
    lsr r7, r7, #5
    and r1, r7, r1
    orr r4, r6, r1
    sbc r1, lr, r3
    cmp r4, #0
    moveq r0, r2
    moveq r1, r3
    bl __aeabi_ul2d
    movw r2, #1075
    vmov d0, r0, r1
    sub r2, r10, r2
    mov r0, r2
    bl scalbn
    vmov.f64 d16, #1.000000e+00
    ldr r2, [sp]
    cmp r4, #0
    lsr r2, r2, #31
    vmov r0, r1, d16
    vneg.f64 d16, d0
    vseleq.f64 d16, d0, d16
    bfi r1, r2, #31, #1
    vmov d17, r0, r1
    add r0, r5, r4
    and r8, r0, #7
    vmul.f64 d0, d17, d16
.l562_13:
    ldr r0, [sp, #4]
    b .l562_2
.l562_9:
    vmov.f64 d0, d9
    b .l562_13
.l562_0:
    vadd.f64 d0, d9, d8
    mov r8, #0
    b .l562_2

remquo.soft:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #12
    vmov d18, r2, r3
    ldr r7, [sp, #48]
    vmov d16, r0, r1
    mov r10, r1
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bvs .l563_0
    movw r1, #0
    mov r12, #0
    movt r1, #32760
    vabs.f64 d17, d16
    vmov d19, r12, r1
    movw r1, #0
    movt r1, #32752
    vmov d20, r12, r1
    vcmp.f64 d17, d20
    vmrs APSR_nzcv, fpscr
    vcmpne.f64 d18, #0
    vmrsne APSR_nzcv, fpscr
    bne .l563_1
.l563_2:
    lsr r2, r10, #31
    cmp r2, r3, lsr #31
    rsbne r12, r12, #0
    vmov r0, r1, d19
    str r12, [r7]
    add sp, sp, #12
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l563_1:
    vmov d19, r12, r1
    vabs.f64 d18, d18
    vcmp.f64 d18, d19
    vmrs APSR_nzcv, fpscr
    bpl .l563_3
    vmov r1, r6, d18
    str r3, [sp, #8]
    vmov r3, r7, d17
    mov r11, #1
    mov r3, #1
    movw r9, #65535
    mvn r8, #1
    movt r9, #15
    lsr r2, r6, #20
    cmp r2, #1
    lsrhi r11, r6, #20
    lsr r5, r7, #20
    cmp r5, #1
    str r2, [sp, #4]
    lsrhi r3, r7, #20
    mov r7, r10
    bfc r7, #20, #12
    cmp r5, #0
    orrne r7, r7, #1048576
    subs r4, r0, #1
    sbc lr, r7, #0
    subs r4, r8, r4
    sbcs r4, r9, lr
    blo .l563_4
    mvn r4, #0
.l563_5:
    lsl r7, r7, #1
    adds r2, r4, r0, lsl #1
    orr r7, r7, r0, lsr #31
    sub r3, r3, #1
    sbc r5, r7, #0
    subs r2, r2, r4
    lsl r0, r0, #1
    sbcs r2, r5, r9
    blo .l563_5
.l563_4:
    ldr r2, [sp, #4]
    bfc r6, #20, #12
    cmp r2, #0
    beq .l563_6
    orr lr, r6, #1048576
    b .l563_7
.l563_6:
    lsl r2, r6, #1
    orr lr, r2, r1, lsr #31
    sub r11, r11, #1
    cmp r6, #524288
    lsl r1, r1, #1
    mov r6, lr
    blo .l563_6
.l563_7:
    cmp r11, r3
    ble .l563_8
    vadd.f64 d19, d17, d17
    vcmp.f64 d19, d18
    vmrs APSR_nzcv, fpscr
    ble .l563_9
    vmov.f64 d19, d16
    add r0, r3, #1
    ldr r3, [sp, #8]
    cmp r0, r11
    ldr r7, [sp, #48]
    blt .l563_2
    vmov.f64 d16, #1.000000e+00
    lsr r2, r10, #31
    mov r12, #1
    vmov r0, r1, d16
    vsub.f64 d16, d17, d18
    bfi r1, r2, #31, #1
    vmov d17, r0, r1
    vmul.f64 d19, d17, d16
    b .l563_2
.l563_3:
    vmov.f64 d19, d16
    b .l563_2
.l563_8:
    subs r6, r0, r1
    mov r5, #0
    sbcs r2, r7, lr
    mov r12, #0
    movwhs r5, #1
    cmp r5, #0
    moveq r2, r7
    moveq r6, r0
    cmp r11, r3
    bne .l563_10
    mov r7, r5
    mov r3, r6
    b .l563_11
.l563_10:
    subs r0, r0, r1
    sub r4, r11, r3
    sbcs r0, r7, lr
    mov r0, #0
    movwhs r0, #1
.l563_12:
    lsl r2, r2, #1
    orr r7, r2, r6, lsr #31
    rsbs r3, r1, r6, lsl #1
    mov r5, #0
    sbcs r2, r7, lr
    movwhs r5, #1
    cmp r5, #0
    moveq r2, r7
    orr r7, r5, r0, lsl #1
    lsleq r3, r6, #1
    lsl r6, r12, #1
    orr r12, r6, r0, lsr #31
    adds r4, r4, #1
    mov r6, r3
    mov r0, r7
    blo .l563_12
.l563_11:
    lsl r0, r2, #1
    subs r4, r1, r3, lsl #1
    orr r0, r0, r3, lsr #31
    mov r6, #0
    sbcs r4, lr, r0
    eor r0, r0, lr
    eor r4, r1, r3, lsl #1
    movwlo r6, #1
    orr r0, r4, r0
    clz r0, r0
    lsr r0, r0, #5
    and r0, r0, r5
    orr r4, r6, r0
    subs r0, r1, r3
    sbc r1, lr, r2
    cmp r4, #0
    moveq r0, r3
    moveq r1, r2
    bl __aeabi_ul2d
    movw r2, #1075
    sub r2, r11, r2
    bl scalbn
    vmov.f64 d16, #1.000000e+00
    cmp r4, #0
    vmov r2, r3, d16
    vmov d16, r0, r1
    eor r1, r1, #-2147483648
    vmov d17, r0, r1
    lsr r0, r10, #31
    vseleq.f64 d16, d16, d17
    bfi r3, r0, #31, #1
    add r0, r7, r4
    and r12, r0, #7
    vmov d18, r2, r3
    vmul.f64 d19, d18, d16
.l563_13:
    ldr r3, [sp, #8]
    ldr r7, [sp, #48]
    b .l563_2
.l563_9:
    vmov.f64 d19, d16
    b .l563_13
.l563_0:
    vadd.f64 d19, d16, d18
    mov r12, #0
    b .l563_2

remainder:
    push {r11, lr}
    sub sp, sp, #8
    add r0, sp, #4
    bl remquo
    add sp, sp, #8
    pop {r11, pc}

remainder.soft:
    push {r11, lr}
    sub sp, sp, #8
    add r12, sp, #4
    str r12, [sp]
    bl remquo
    add sp, sp, #8
    pop {r11, pc}

drem:
    push {r11, lr}
    sub sp, sp, #8
    add r0, sp, #4
    bl remquo
    add sp, sp, #8
    pop {r11, pc}

drem.soft:
    push {r11, lr}
    sub sp, sp, #8
    add r12, sp, #4
    str r12, [sp]
    bl remquo
    add sp, sp, #8
    pop {r11, pc}

frexp:
    vcmp.f64 d0, #0
    mov r1, #0
    str r1, [r0]
    vmrs APSR_nzcv, fpscr
    bne .l568_0
    bx lr
.l568_0:
    movw r2, #0
    vabs.f64 d16, d0
    movt r2, #32752
    vmov d17, r1, r2
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l568_1:
    movw r1, #0
    mov r2, #0
    movt r1, #17232
    movw r3, #64460
    vmov d17, r2, r1
    mov r1, #1048576
    vmov d18, r2, r1
    movt r3, #65535
    vcmp.f64 d18, d16
    add r3, r3, #54
    vmrs APSR_nzcv, fpscr
    vmul.f64 d17, d0, d17
    vcmp.f64 d16, d18
    vselgt.f64 d17, d17, d0
    vmrs APSR_nzcv, fpscr
    vmov r12, r2, d17
    movwmi r3, #64460
    movtmi r3, #65535
    ubfx r1, r2, #20, #11
    add r1, r3, r1
    movw r3, #1022
    bfi r2, r3, #20, #11
    str r1, [r0]
    vmov d0, r12, r2
    bx lr

frexp.soft:
    vmov d16, r0, r1
    mov r3, #0
    vcmp.f64 d16, #0
    str r3, [r2]
    vmrs APSR_nzcv, fpscr
    beq .l569_0
    movw r0, #0
    vabs.f64 d17, d16
    movt r0, #32752
    vmov d18, r3, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l569_0
    movw r0, #0
    mov r1, #0
    movt r0, #17232
    movw r3, #64460
    vmov d18, r1, r0
    mov r0, #1048576
    vmov d19, r1, r0
    movt r3, #65535
    vcmp.f64 d19, d17
    add r3, r3, #54
    vmrs APSR_nzcv, fpscr
    vmul.f64 d18, d16, d18
    vcmp.f64 d17, d19
    vselgt.f64 d16, d18, d16
    vmrs APSR_nzcv, fpscr
    vmov r12, r1, d16
    movwmi r3, #64460
    movtmi r3, #65535
    ubfx r0, r1, #20, #11
    add r0, r3, r0
    movw r3, #1022
    bfi r1, r3, #20, #11
    str r0, [r2]
    vmov d16, r12, r1
.l569_0:
    vmov r0, r1, d16
    bx lr

frexpf:
    vcmp.f32 s0, #0
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    str r1, [r0]
    bne .l570_0
    bx lr
.l570_0:
    vcvt.f64.f32 d17, s0
    movw r2, #0
    movt r2, #32752
    vmov d18, r1, r2
    vabs.f64 d16, d17
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l570_1:
    movw r1, #0
    mov r2, #0
    movt r1, #17232
    movw r12, #1022
    vmov d18, r2, r1
    mov r1, #1048576
    vmov d19, r2, r1
    vcmp.f64 d19, d16
    vmrs APSR_nzcv, fpscr
    vmul.f64 d18, d17, d18
    vcmp.f64 d16, d19
    vselgt.f64 d17, d18, d17
    vmrs APSR_nzcv, fpscr
    vmov r1, r3, d17
    mov r2, r3
    bfi r2, r12, #20, #11
    vmov d17, r1, r2
    movw r1, #64460
    movt r1, #65535
    ubfx r2, r3, #20, #11
    vcvt.f32.f64 s0, d17
    add r1, r1, #54
    movwmi r1, #64460
    movtmi r1, #65535
    add r1, r2, r1
    str r1, [r0]
    bx lr

frexpf.soft:
    vmov s0, r0
    mov r0, #0
    str r0, [r1]
    vcmp.f32 s0, #0
    vmrs APSR_nzcv, fpscr
    beq .l571_0
    vcvt.f64.f32 d17, s0
    movw r2, #0
    movt r2, #32752
    vmov d18, r0, r2
    vabs.f64 d16, d17
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bpl .l571_0
    movw r0, #0
    mov r2, #0
    movt r0, #17232
    movw r12, #1022
    vmov d18, r2, r0
    mov r0, #1048576
    vmov d19, r2, r0
    vcmp.f64 d19, d16
    vmrs APSR_nzcv, fpscr
    vmul.f64 d18, d17, d18
    vcmp.f64 d16, d19
    vselgt.f64 d17, d18, d17
    vmrs APSR_nzcv, fpscr
    vmov r0, r3, d17
    mov r2, r3
    bfi r2, r12, #20, #11
    vmov d17, r0, r2
    movw r0, #64460
    movt r0, #65535
    ubfx r2, r3, #20, #11
    vcvt.f32.f64 s0, d17
    add r0, r0, #54
    movwmi r0, #64460
    movtmi r0, #65535
    add r0, r2, r0
    str r0, [r1]
.l571_0:
    vmov r0, s0
    bx lr

ilogb:
    vcmp.f64 d0, #0
    mov r0, #-2147483647
    vmrs APSR_nzcv, fpscr
    bne .l572_0
    bx lr
.l572_0:
    movw r0, #0
    mov r1, #0
    movt r0, #32752
    vabs.f64 d16, d0
    vmov d17, r1, r0
    mvn r0, #-2147483648
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l572_1:
    movw r0, #0
    movt r0, #17232
    vmov d17, r1, r0
    mov r0, #1048576
    vmov d18, r1, r0
    vcmp.f64 d18, d16
    vmrs APSR_nzcv, fpscr
    vmul.f64 d17, d0, d17
    vcmp.f64 d16, d18
    vselgt.f64 d17, d17, d0
    vmrs APSR_nzcv, fpscr
    vmov r0, r1, d17
    movw r0, #64459
    movt r0, #65535
    add r0, r0, #54
    movwmi r0, #64459
    movtmi r0, #65535
    ubfx r1, r1, #20, #11
    add r0, r0, r1
    bx lr

ilogb.soft:
    vmov d16, r0, r1
    mov r0, #-2147483647
    vcmp.f64 d16, #0
    vmrs APSR_nzcv, fpscr
    bne .l573_0
    bx lr
.l573_0:
    movw r0, #0
    mov r1, #0
    movt r0, #32752
    vabs.f64 d17, d16
    vmov d18, r1, r0
    mvn r0, #-2147483648
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l573_1:
    movw r0, #0
    movt r0, #17232
    vmov d18, r1, r0
    mov r0, #1048576
    vmov d19, r1, r0
    vcmp.f64 d19, d17
    vmrs APSR_nzcv, fpscr
    vmul.f64 d18, d16, d18
    vcmp.f64 d17, d19
    vselgt.f64 d16, d18, d16
    vmrs APSR_nzcv, fpscr
    vmov r0, r1, d16
    movw r0, #64459
    movt r0, #65535
    add r0, r0, #54
    movwmi r0, #64459
    movtmi r0, #65535
    ubfx r1, r1, #20, #11
    add r0, r0, r1
    bx lr

ilogbf:
    vcmp.f32 s0, #0
    mov r0, #-2147483647
    vmrs APSR_nzcv, fpscr
    bne .l574_0
    bx lr
.l574_0:
    vcvt.f64.f32 d17, s0
    movw r0, #0
    movt r0, #32752
    mov r1, #0
    vmov d18, r1, r0
    mvn r0, #-2147483648
    vabs.f64 d16, d17
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l574_1:
    movw r0, #0
    movt r0, #17232
    vmov d18, r1, r0
    mov r0, #1048576
    vmov d19, r1, r0
    vcmp.f64 d19, d16
    vmrs APSR_nzcv, fpscr
    vmul.f64 d18, d17, d18
    vcmp.f64 d16, d19
    vselgt.f64 d17, d18, d17
    vmrs APSR_nzcv, fpscr
    vmov r0, r1, d17
    movw r0, #64459
    movt r0, #65535
    add r0, r0, #54
    movwmi r0, #64459
    movtmi r0, #65535
    ubfx r1, r1, #20, #11
    add r0, r1, r0
    bx lr

ilogbf.soft:
    vmov s0, r0
    mov r0, #-2147483647
    vcmp.f32 s0, #0
    vmrs APSR_nzcv, fpscr
    bne .l575_0
    bx lr
.l575_0:
    vcvt.f64.f32 d17, s0
    movw r0, #0
    movt r0, #32752
    mov r1, #0
    vmov d18, r1, r0
    mvn r0, #-2147483648
    vabs.f64 d16, d17
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l575_1:
    movw r0, #0
    movt r0, #17232
    vmov d18, r1, r0
    mov r0, #1048576
    vmov d19, r1, r0
    vcmp.f64 d19, d16
    vmrs APSR_nzcv, fpscr
    vmul.f64 d18, d17, d18
    vcmp.f64 d16, d19
    vselgt.f64 d17, d18, d17
    vmrs APSR_nzcv, fpscr
    vmov r0, r1, d17
    movw r0, #64459
    movt r0, #65535
    add r0, r0, #54
    movwmi r0, #64459
    movtmi r0, #65535
    ubfx r1, r1, #20, #11
    add r0, r1, r0
    bx lr

logb:
    vcmp.f64 d0, #0
    mov r0, #0
    vmrs APSR_nzcv, fpscr
    movweq r1, #0
    movteq r1, #65520
    vmoveq d0, r0, r1
    bxeq lr
.l576_0:
    movw r1, #0
    vabs.f64 d16, d0
    movt r1, #32752
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l576_1
    movw r0, #0
    mov r1, #0
    movt r0, #17232
    vmov d17, r1, r0
    mov r0, #1048576
    vmov d18, r1, r0
    vcmp.f64 d18, d16
    vmrs APSR_nzcv, fpscr
    vmul.f64 d17, d0, d17
    vcmp.f64 d16, d18
    vselgt.f64 d17, d17, d0
    vmrs APSR_nzcv, fpscr
    vmov r0, r1, d17
    movw r0, #64459
    movt r0, #65535
    add r0, r0, #54
    movwmi r0, #64459
    movtmi r0, #65535
    ubfx r1, r1, #20, #11
    add r0, r1, r0
    vmov s0, r0
    vcvt.f64.s32 d0, s0
    bx lr
.l576_1:
    vmul.f64 d0, d0, d0
    bx lr

logb.soft:
    vmov d16, r0, r1
    mov r0, #0
    vcmp.f64 d16, #0
    vmrs APSR_nzcv, fpscr
    bne .l577_0
    movw r1, #0
    movt r1, #65520
    vmov d16, r0, r1
    b .l577_1
.l577_0:
    movw r1, #0
    vabs.f64 d17, d16
    movt r1, #32752
    vmov d18, r0, r1
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l577_2
    movw r0, #0
    mov r1, #0
    movt r0, #17232
    vmov d18, r1, r0
    mov r0, #1048576
    vmov d19, r1, r0
    vcmp.f64 d19, d17
    vmrs APSR_nzcv, fpscr
    vmul.f64 d18, d16, d18
    vcmp.f64 d17, d19
    vselgt.f64 d16, d18, d16
    vmrs APSR_nzcv, fpscr
    vmov r0, r1, d16
    movw r0, #64459
    movt r0, #65535
    add r0, r0, #54
    movwmi r0, #64459
    movtmi r0, #65535
    ubfx r1, r1, #20, #11
    add r0, r1, r0
    vmov s0, r0
    vcvt.f64.s32 d16, s0
    b .l577_1
.l577_2:
    vmul.f64 d16, d16, d16
.l577_1:
    vmov r0, r1, d16
    bx lr

logbf:
    vcmp.f32 s0, #0
    mov r0, #0
    vmrs APSR_nzcv, fpscr
    bne .l578_0
    movw r1, #0
    movt r1, #65520
    vmov d16, r0, r1
    b .l578_1
.l578_0:
    vcvt.f64.f32 d17, s0
    movw r1, #0
    movt r1, #32752
    vmov d18, r0, r1
    vabs.f64 d16, d17
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bpl .l578_2
    movw r0, #0
    mov r1, #0
    movt r0, #17232
    vmov d18, r1, r0
    mov r0, #1048576
    vmov d19, r1, r0
    vcmp.f64 d19, d16
    vmrs APSR_nzcv, fpscr
    vmul.f64 d18, d17, d18
    vcmp.f64 d16, d19
    vselgt.f64 d17, d18, d17
    vmrs APSR_nzcv, fpscr
    vmov r0, r1, d17
    movw r0, #64459
    movt r0, #65535
    add r0, r0, #54
    movwmi r0, #64459
    movtmi r0, #65535
    ubfx r1, r1, #20, #11
    add r0, r1, r0
    vmov s0, r0
    vcvt.f64.s32 d16, s0
    b .l578_1
.l578_2:
    vmul.f64 d16, d17, d17
.l578_1:
    vcvt.f32.f64 s0, d16
    bx lr

logbf.soft:
    vmov s0, r0
    mov r0, #0
    vcmp.f32 s0, #0
    vmrs APSR_nzcv, fpscr
    bne .l579_0
    movw r1, #0
    movt r1, #65520
    vmov d16, r0, r1
    b .l579_1
.l579_0:
    vcvt.f64.f32 d17, s0
    movw r1, #0
    movt r1, #32752
    vmov d18, r0, r1
    vabs.f64 d16, d17
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bpl .l579_2
    movw r0, #0
    mov r1, #0
    movt r0, #17232
    vmov d18, r1, r0
    mov r0, #1048576
    vmov d19, r1, r0
    vcmp.f64 d19, d16
    vmrs APSR_nzcv, fpscr
    vmul.f64 d18, d17, d18
    vcmp.f64 d16, d19
    vselgt.f64 d17, d18, d17
    vmrs APSR_nzcv, fpscr
    vmov r0, r1, d17
    movw r0, #64459
    movt r0, #65535
    add r0, r0, #54
    movwmi r0, #64459
    movtmi r0, #65535
    ubfx r1, r1, #20, #11
    add r0, r1, r0
    vmov s0, r0
    vcvt.f64.s32 d16, s0
    b .l579_1
.l579_2:
    vmul.f64 d16, d17, d17
.l579_1:
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    bx lr

modf:
    vabs.f64 d16, d0
    movw r2, #0
    movt r2, #17200
    mov r1, #0
    vrintz.f64 d18, d0
    vmov d17, r1, r2
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d0, d0
    vselgt.f64 d17, d18, d0
    vmrs APSR_nzcv, fpscr
    vstr d17, [r0]
    bxvs lr
.l580_0:
    movw r0, #0
    movt r0, #32752
    vmov d18, r1, r0
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bne .l580_1
    vmov r0, r1, d0
    mov r2, #0
    lsr r0, r1, #31
    mov r1, #0
    bfi r2, r0, #31, #1
    vmov d0, r1, r2
    bx lr
.l580_1:
    vsub.f64 d16, d0, d17
    vmov r0, r1, d0
    vmov r0, r2, d16
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d0, r0, r2
    bx lr

modf.soft:
    mov r3, r1
    movw r12, #0
    bfc r3, #31, #1
    movt r12, #17200
    vmov d16, r0, r1
    vmov d17, r0, r3
    mov r3, #0
    vmov d18, r3, r12
    vrintz.f64 d19, d16
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d16, d16
    vselgt.f64 d18, d19, d16
    vmrs APSR_nzcv, fpscr
    vstr d18, [r2]
    bxvs lr
.l581_0:
    movw r0, #0
    movt r0, #32752
    vmov d19, r3, r0
    vcmp.f64 d17, d19
    vmrs APSR_nzcv, fpscr
    lsreq r0, r1, #31
    moveq r1, #0
    bfieq r1, r0, #31, #1
    moveq r0, #0
    bxeq lr
.l581_1:
    vsub.f64 d16, d16, d18
    lsr r1, r1, #31
    vmov r0, r2, d16
    bfi r2, r1, #31, #1
    mov r1, r2
    bx lr

modff:
    vcvt.f64.f32 d17, s0
    movw r2, #0
    movt r2, #17200
    mov r1, #0
    vabs.f64 d18, d17
    vrintz.f64 d19, d17
    vmov d16, r1, r2
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    vcmp.f32 s0, s0
    vselgt.f64 d16, d19, d17
    vmrs APSR_nzcv, fpscr
    bvs .l582_0
    movw r2, #0
    movt r2, #32752
    vmov d19, r1, r2
    vcmp.f64 d18, d19
    vmrs APSR_nzcv, fpscr
    bne .l582_1
    vmov r1, r2, d17
    mov r3, #0
    lsr r1, r2, #31
    mov r2, #0
    bfi r3, r1, #31, #1
    vmov d17, r2, r3
    b .l582_0
.l582_1:
    vsub.f64 d18, d17, d16
    vmov r1, r2, d17
    vmov r1, r3, d18
    lsr r2, r2, #31
    bfi r3, r2, #31, #1
    vmov d17, r1, r3
.l582_0:
    vcvt.f32.f64 s2, d16
    vcvt.f32.f64 s0, d17
    vstr s2, [r0]
    bx lr

modff.soft:
    vmov s0, r0
    movw r2, #0
    movt r2, #17200
    mov r0, #0
    vcvt.f64.f32 d17, s0
    vabs.f64 d18, d17
    vrintz.f64 d19, d17
    vmov d16, r0, r2
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    vcmp.f32 s0, s0
    vselgt.f64 d16, d19, d17
    vmrs APSR_nzcv, fpscr
    bvs .l583_0
    movw r2, #0
    movt r2, #32752
    vmov d19, r0, r2
    vcmp.f64 d18, d19
    vmrs APSR_nzcv, fpscr
    bne .l583_1
    vmov r0, r2, d17
    mov r3, #0
    lsr r0, r2, #31
    mov r2, #0
    bfi r3, r0, #31, #1
    vmov d17, r2, r3
    b .l583_0
.l583_1:
    vsub.f64 d18, d17, d16
    vmov r0, r2, d17
    vmov r0, r3, d18
    lsr r2, r2, #31
    bfi r3, r2, #31, #1
    vmov d17, r0, r3
.l583_0:
    vcvt.f32.f64 s0, d17
    vmov r0, s0
    vcvt.f32.f64 s0, d16
    vstr s0, [r1]
    bx lr

copysign:
    vmov r0, r1, d1
    vmov r0, r2, d0
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d0, r0, r2
    bx lr

copysign.soft:
    lsr r2, r3, #31
    bfi r1, r2, #31, #1
    bx lr

copysignf:
    vmov r0, s1
    vmov r1, s0
    lsr r0, r0, #31
    bfi r1, r0, #31, #1
    vmov s0, r1
    bx lr

copysignf.soft:
    lsr r1, r1, #31
    bfi r0, r1, #31, #1
    bx lr

fdim:
    vcmp.f64 d0, d1
    mov r0, #0
    vmrs APSR_nzcv, fpscr
    vmov d18, r0, r0
    vsub.f64 d16, d0, d1
    vadd.f64 d17, d0, d1
    vselgt.f64 d16, d16, d18
    vselvs.f64 d0, d17, d16
    bx lr

fdim.soft:
    vmov d16, r2, r3
    vmov d17, r0, r1
    mov r0, #0
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    vmov d20, r0, r0
    vsub.f64 d18, d17, d16
    vadd.f64 d19, d17, d16
    vselgt.f64 d16, d18, d20
    vselvs.f64 d16, d19, d16
    vmov r0, r1, d16
    bx lr

fdimf:
    vcmp.f32 s0, s1
    mov r0, #0
    vmrs APSR_nzcv, fpscr
    vsub.f32 s2, s0, s1
    vmov s4, r0
    vadd.f32 s0, s0, s1
    vselgt.f32 s2, s2, s4
    vselvs.f32 s0, s0, s2
    bx lr

fdimf.soft:
    vmov s2, r0
    mov r0, #0
    vmov s0, r1
    vmov s4, r0
    vcmp.f32 s2, s0
    vmrs APSR_nzcv, fpscr
    vsub.f32 s6, s2, s0
    vadd.f32 s0, s2, s0
    vselgt.f32 s4, s6, s4
    vselvs.f32 s0, s0, s4
    vmov r0, s0
    bx lr

nextafter:
    vcmp.f64 d0, d1
    vmrs APSR_nzcv, fpscr
    bvs .l592_0
    vcmp.f64 d0, d1
    vmrs APSR_nzcv, fpscr
    bne .l592_1
.l592_2:
    vmov.f64 d0, d1
    bx lr
.l592_1:
    vcmp.f64 d0, #0
    vmrs APSR_nzcv, fpscr
    bne .l592_3
    vmov r0, r1, d1
    lsr r0, r1, #31
    mov r1, #0
    bfi r1, r0, #31, #1
    mov r0, #1
    vmov d0, r0, r1
    bx lr
.l592_3:
    vcmp.f64 d0, d1
    mov r2, #0
    mov r3, #0
    vmrs APSR_nzcv, fpscr
    vmov d16, r2, r2
    vmov r0, r1, d0
    vcmp.f64 d0, d16
    movwmi r3, #1
    vmrs APSR_nzcv, fpscr
    movwle r2, #1
    eors r2, r2, r3
    mvn r3, #0
    mvn r2, #0
    movwne r3, #0
    movwne r2, #1
    adds r0, r2, r0
    adc r1, r3, r1
    vmov d1, r0, r1
    b .l592_2
.l592_0:
    vadd.f64 d1, d0, d1
    b .l592_2

nextafter.soft:
    vmov d16, r2, r3
    vmov d17, r0, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bvs .l593_0
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    beq .l593_1
    vcmp.f64 d17, #0
    vmrs APSR_nzcv, fpscr
    lsreq r0, r3, #31
    moveq r1, #0
    bfieq r1, r0, #31, #1
    moveq r0, #1
    bxeq lr
.l593_2:
    vcmp.f64 d17, d16
    mov r2, #0
    mov r3, #0
    vmrs APSR_nzcv, fpscr
    vmov d18, r2, r2
    vcmp.f64 d17, d18
    movwmi r3, #1
    vmrs APSR_nzcv, fpscr
    movwle r2, #1
    eors r2, r2, r3
    mvn r3, #0
    mvn r2, #0
    movwne r3, #0
    movwne r2, #1
    adds r0, r2, r0
    adc r1, r3, r1
    vmov d16, r0, r1
.l593_1:
    vmov r0, r1, d16
    bx lr
.l593_0:
    vadd.f64 d16, d17, d16
    b .l593_1

nextafterf:
    vcmp.f32 s0, s1
    vmrs APSR_nzcv, fpscr
    bvs .l594_0
    vcmp.f32 s0, s1
    vmrs APSR_nzcv, fpscr
    beq .l594_1
    vcmp.f32 s0, #0
    vmrs APSR_nzcv, fpscr
    vmoveq r0, s1
    moveq r1, #1
    bfieq r0, r1, #0, #31
    vmoveq s0, r0
    bxeq lr
.l594_2:
    vcmp.f32 s0, s1
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov s2, r1
    mov r2, #0
    vmov r0, s0
    vcmp.f32 s0, s2
    mvn r3, #0
    movwmi r2, #1
    vmrs APSR_nzcv, fpscr
    movwle r1, #1
    teq r1, r2
    movwne r3, #1
    add r0, r3, r0
    vmov s1, r0
.l594_1:
    vmov.f32 s0, s1
    bx lr
.l594_0:
    vadd.f32 s1, s0, s1
    b .l594_1

nextafterf.soft:
    vmov s0, r1
    vmov s2, r0
    vcmp.f32 s2, s0
    vmrs APSR_nzcv, fpscr
    bvs .l595_0
    vcmp.f32 s2, s0
    vmrs APSR_nzcv, fpscr
    beq .l595_1
    vcmp.f32 s2, #0
    vmrs APSR_nzcv, fpscr
    moveq r0, #1
    bfieq r1, r0, #0, #31
    moveq r0, r1
    bxeq lr
.l595_2:
    vcmp.f32 s2, s0
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov s4, r1
    mov r2, #0
    mvn r3, #0
    vcmp.f32 s2, s4
    movwmi r2, #1
    vmrs APSR_nzcv, fpscr
    movwle r1, #1
    teq r1, r2
    movwne r3, #1
    add r0, r3, r0
    vmov s0, r0
.l595_1:
    vmov r0, s0
    bx lr
.l595_0:
    vadd.f32 s0, s2, s0
    b .l595_1

roundeven:
    movw r0, #0
    mov r1, #0
    movt r0, #17200
    vabs.f64 d17, d0
    vmov d16, r1, r0
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l600_0:
    vrintz.f64 d16, d0
    vmov.f64 d17, #5.000000e-01
    vsub.f64 d18, d0, d16
    vabs.f64 d18, d18
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    bgt .l600_1
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    bne .l600_2
    vmul.f64 d17, d16, d17
    vrintz.f64 d18, d17
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    beq .l600_2
.l600_1:
    vmov.f64 d17, #1.000000e+00
    vmov r0, r1, d0
    vmov r0, r2, d17
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d17, r0, r2
    vadd.f64 d16, d16, d17
.l600_2:
    vmov r0, r1, d0
    vmov r0, r2, d16
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d0, r0, r2
    bx lr

roundeven.soft:
    movw r2, #0
    mov r3, #0
    movt r2, #17200
    vmov d17, r0, r1
    vmov d16, r3, r2
    mov r2, r1
    bfc r2, #31, #1
    vmov d18, r0, r2
    vcmp.f64 d18, d16
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l601_0:
    vrintz.f64 d16, d17
    vsub.f64 d18, d17, d16
    vmov.f64 d17, #5.000000e-01
    vabs.f64 d18, d18
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    bgt .l601_1
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    bne .l601_2
    vmul.f64 d17, d16, d17
    vrintz.f64 d18, d17
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    beq .l601_2
.l601_1:
    vmov.f64 d17, #1.000000e+00
    lsr r3, r1, #31
    vmov r0, r2, d17
    bfi r2, r3, #31, #1
    vmov d17, r0, r2
    vadd.f64 d16, d16, d17
.l601_2:
    vmov r0, r2, d16
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    mov r1, r2
    bx lr

roundevenf:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl roundeven
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

roundevenf.soft:
    push {r11, lr}
    vmov s0, r0
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl roundeven
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

__powidf2:
    vmov.f64 d16, #1.000000e+00
    cmp r0, #0
    mov r1, r0
    rsbmi r1, r0, #0
    tst r1, #1
    vseleq.f64 d17, d16, d0
    cmp r1, #2
    blo .l631_0
.l631_1:
    vmul.f64 d0, d0, d0
    tst r1, #2
    lsr r2, r1, #1
    vseleq.f64 d18, d16, d0
    cmp r1, #3
    vmul.f64 d17, d17, d18
    mov r1, r2
    bhi .l631_1
.l631_0:
    vdiv.f64 d16, d16, d17
    cmp r0, #0
    vselge.f64 d0, d17, d16
    bx lr

__powidf2.soft:
    vmov.f64 d16, #1.000000e+00
    cmp r2, #0
    vmov d17, r0, r1
    mov r0, r2
    rsbmi r0, r2, #0
    tst r0, #1
    vseleq.f64 d18, d16, d17
    cmp r0, #2
    blo .l632_0
.l632_1:
    vmul.f64 d17, d17, d17
    tst r0, #2
    lsr r1, r0, #1
    vseleq.f64 d19, d16, d17
    cmp r0, #3
    vmul.f64 d18, d18, d19
    mov r0, r1
    bhi .l632_1
.l632_0:
    vdiv.f64 d16, d16, d18
    cmp r2, #0
    vselge.f64 d16, d18, d16
    vmov r0, r1, d16
    bx lr

__powisf2:
    vmov.f32 s2, #1.000000e+00
    cmp r0, #0
    mov r1, r0
    rsbmi r1, r0, #0
    tst r1, #1
    vseleq.f32 s4, s2, s0
    cmp r1, #2
    blo .l633_0
.l633_1:
    vmul.f32 s0, s0, s0
    tst r1, #2
    vseleq.f32 s6, s2, s0
    lsr r2, r1, #1
    vmul.f32 s4, s4, s6
    cmp r1, #3
    mov r1, r2
    bhi .l633_1
.l633_0:
    vdiv.f32 s0, s2, s4
    cmp r0, #0
    vselge.f32 s0, s4, s0
    bx lr

__powisf2.soft:
    vmov.f32 s0, #1.000000e+00
    cmp r1, #0
    vmov s2, r0
    mov r0, r1
    rsbmi r0, r1, #0
    tst r0, #1
    vseleq.f32 s4, s0, s2
    cmp r0, #2
    blo .l634_0
.l634_1:
    vmul.f32 s2, s2, s2
    tst r0, #2
    vseleq.f32 s6, s0, s2
    lsr r2, r0, #1
    vmul.f32 s4, s4, s6
    cmp r0, #3
    mov r0, r2
    bhi .l634_1
.l634_0:
    vdiv.f32 s0, s0, s4
    cmp r1, #0
    vselge.f32 s0, s4, s0
    vmov r0, s0
    bx lr

__lasm_erfc:
    push {r4, r5, r11, lr}
    vpush {d8, d9, d10}
    movw r0, #0
    mov r1, #33554432
    movt r0, #16800
    vmul.f64 d20, d0, d0
    mov r2, #0
    vmov d16, r1, r0
    movw r1, :lower16:__lasm_erfc_steps
    vmov.f64 d18, d20
    movt r1, :upper16:__lasm_erfc_steps
    add r1, r1, #88
    vmul.f64 d16, d0, d16
    vsub.f64 d17, d16, d0
    vsub.f64 d16, d16, d17
    vsub.f64 d17, d0, d16
    vnmls.f64 d18, d16, d16
    vmul.f64 d25, d16, d17
    vmul.f64 d24, d17, d17
    vadd.f64 d27, d18, d25
    vmov.f64 d16, #2.500000e-01
    vmov d21, r2, r2
    mov r2, #12
.l635_0:
    mul r3, r2, r2
    vmov.f64 d18, d20
    subs r2, r2, #1
    vmov s2, r3
    vcvt.f64.s32 d17, s2
    vmla.f64 d18, d17, d16
    vldr d17, [r1]
    sub r1, r1, #8
    vdiv.f64 d17, d17, d18
    vadd.f64 d21, d21, d17
    bne .l635_0
    vmov.f64 d28, #1.000000e+00
    mov r1, #33554432
    movw r2, #5447
    movw r3, #33534
    movt r2, #49223
    movt r3, #25899
    movw r5, #0
    mov r4, #1476395008
    vdiv.f64 d22, d28, d20
    movt r5, #65248
    vmov d16, r1, r0
    movw r1, #8699
    vmov.f64 d18, #5.000000e-01
    movw r0, #11544
    movt r1, #16393
    movt r0, #21572
    vmul.f64 d17, d20, d16
    vmul.f64 d19, d22, d16
    vsub.f64 d29, d17, d20
    vsub.f64 d30, d19, d22
    vmul.f64 d31, d20, d22
    vmul.f64 d26, d0, d18
    vsub.f64 d19, d19, d30
    vsub.f64 d29, d17, d29
    vmov.f64 d30, d31
    vmov d23, r0, r1
    vnmls.f64 d30, d29, d19
    vdiv.f64 d17, d26, d23
    vsub.f64 d1, d20, d29
    vmla.f64 d30, d19, d1
    vsub.f64 d3, d22, d19
    vmul.f64 d2, d17, d16
    vmov.f64 d19, d18
    vmov d4, r3, r2
    movw r3, #11842
    vmla.f64 d30, d29, d3
    movt r3, #49046
    movw r2, #14831
    movt r2, #48538
    vmla.f64 d19, d20, d4
    vsub.f64 d5, d2, d17
    vrintm.f64 d4, d19
    vmul.f64 d29, d17, d23
    vsub.f64 d2, d2, d5
    vmov.f64 d5, d20
    vmla.f64 d30, d1, d3
    vmov d1, r5, r3
    movw r3, #40986
    vadd.f64 d25, d25, d27
    movt r3, #6657
    mov r5, #0
    vnmls.f64 d5, d4, d1
    vmov.f64 d1, d29
    vmov d27, r4, r1
    movw r1, #0
    movt r1, #13664
    vsub.f64 d28, d28, d31
    vnmls.f64 d1, d2, d27
    vmov d3, r1, r2
    movw r1, #56983
    movt r1, #15965
    mov r2, #1073741824
    vmul.f64 d31, d4, d3
    vmov d3, r2, r1
    movw r1, #15478
    vadd.f64 d25, d24, d25
    movw r2, #32351
    movt r1, #48025
    movt r2, #29440
    vadd.f64 d24, d31, d5
    vmls.f64 d1, d2, d3
    vsub.f64 d28, d28, d30
    vsub.f64 d30, d17, d2
    vsub.f64 d2, d24, d5
    vmls.f64 d28, d22, d25
    vmla.f64 d1, d30, d27
    vsub.f64 d27, d24, d2
    vsub.f64 d31, d31, d2
    vmov d2, r2, r1
    movw r2, #416
    vsub.f64 d27, d5, d27
    movt r2, #16170
    movw r1, #49516
    movt r1, #16214
    vnmls.f64 d25, d4, d2
    vdiv.f64 d28, d28, d20
    vadd.f64 d20, d31, d27
    vadd.f64 d25, d25, d20
    vadd.f64 d20, d24, d25
    vmls.f64 d1, d30, d3
    vmov d30, r3, r2
    movw r2, #27671
    movt r2, #5825
    vsub.f64 d26, d26, d29
    movw r3, #23559
    movt r3, #13076
    vmov d31, r2, r1
    movw r2, #42534
    vmla.f64 d31, d20, d30
    movt r2, #48289
    movw r1, #4369
    movt r1, #16257
    vadd.f64 d29, d22, d28
    vadd.f64 d27, d21, d21
    vsub.f64 d26, d26, d1
    vadd.f64 d21, d29, d27
    vmov d30, r3, r2
    movw r2, #4369
    vmov d1, r5, r5
    movt r2, #4369
    vmov d3, r2, r1
    movw r1, #21845
    vadd.f64 d26, d26, d1
    movw r2, #21845
    movt r1, #16293
    movt r2, #21845
    movw r3, :lower16:__lasm_exp_table
    movt r3, :upper16:__lasm_exp_table
    vsub.f64 d2, d21, d29
    vmla.f64 d3, d20, d31
    vmla.f64 d26, d17, d30
    vsub.f64 d30, d2, d21
    vsub.f64 d22, d22, d29
    vadd.f64 d29, d29, d30
    vmov d30, r2, r1
    movw r1, #21845
    vdiv.f64 d23, d26, d23
    movt r1, #16325
    vmla.f64 d30, d20, d3
    vsub.f64 d27, d27, d2
    vcvtm.s32.f64 s4, d19
    vadd.f64 d26, d27, d29
    vmov d27, r2, r1
    vadd.f64 d22, d28, d22
    vmla.f64 d27, d20, d30
    vadd.f64 d22, d22, d26
    vadd.f64 d26, d17, d23
    vsub.f64 d24, d24, d20
    vadd.f64 d28, d21, d22
    vmla.f64 d18, d20, d27
    vmul.f64 d29, d26, d16
    vadd.f64 d24, d25, d24
    vmul.f64 d27, d20, d20
    vmul.f64 d25, d28, d16
    vsub.f64 d30, d29, d26
    vmla.f64 d24, d27, d18
    vsub.f64 d27, d25, d28
    vmul.f64 d18, d26, d28
    vsub.f64 d29, d29, d30
    vsub.f64 d25, d25, d27
    vmov r1, s4
    vmov.f64 d31, d18
    vnmls.f64 d31, d29, d25
    and r2, r1, #31
    asr r4, r1, #5
    add r2, r3, r2, lsl #4
    vsub.f64 d2, d26, d29
    vadd.f64 d30, d20, d24
    vsub.f64 d21, d21, d28
    vldr d19, [r2]
    vmla.f64 d31, d2, d25
    vmul.f64 d4, d30, d16
    vmul.f64 d3, d19, d16
    vsub.f64 d17, d17, d26
    vadd.f64 d21, d22, d21
    vsub.f64 d22, d28, d25
    vsub.f64 d25, d3, d19
    vsub.f64 d5, d4, d30
    vadd.f64 d17, d23, d17
    vmul.f64 d23, d30, d19
    vmul.f64 d21, d26, d21
    vmla.f64 d31, d29, d22
    vsub.f64 d25, d3, d25
    vsub.f64 d26, d4, d5
    vmla.f64 d21, d17, d28
    vmov.f64 d17, d23
    vnmls.f64 d17, d26, d25
    vmla.f64 d31, d2, d22
    vsub.f64 d22, d30, d26
    vmla.f64 d17, d22, d25
    vadd.f64 d21, d21, d31
    vsub.f64 d25, d19, d25
    vadd.f64 d29, d18, d21
    vadd.f64 d28, d19, d23
    vmla.f64 d17, d26, d25
    vmul.f64 d26, d28, d16
    vmul.f64 d16, d29, d16
    vsub.f64 d20, d20, d30
    vldr d27, [r2, #8]
    vmla.f64 d17, d22, d25
    vmul.f64 d30, d30, d27
    vadd.f64 d20, d24, d20
    vsub.f64 d24, d16, d29
    vsub.f64 d22, d26, d28
    vmul.f64 d9, d29, d28
    vmla.f64 d30, d20, d19
    vsub.f64 d20, d26, d22
    vsub.f64 d16, d16, d24
    vmov.f64 d22, d9
    vsub.f64 d19, d19, d28
    vnmls.f64 d22, d16, d20
    vadd.f64 d19, d23, d19
    vsub.f64 d23, d28, d20
    vadd.f64 d17, d27, d17
    vmla.f64 d22, d16, d23
    vadd.f64 d17, d30, d17
    vsub.f64 d16, d29, d16
    vadd.f64 d17, d19, d17
    vsub.f64 d18, d18, d29
    vmla.f64 d22, d16, d20
    vmul.f64 d17, d29, d17
    vadd.f64 d18, d21, d18
    vmla.f64 d22, d16, d23
    vmla.f64 d17, d18, d28
    vmov.f64 d16, #6.000000e+00
    vadd.f64 d10, d22, d17
    vadd.f64 d8, d9, d10
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l635_1
    vmov.f64 d0, d8
    mov r0, r4
    vpop {d8, d9, d10}
    pop {r4, r5, r11, lr}
    b scalbn
.l635_1:
    movw r1, #8699
    movt r1, #16425
    vmov d16, r0, r1
    vmul.f64 d0, d0, d16
    bl __lasm_exp
    vmov.f64 d16, #-1.000000e+00
    movw r0, #1023
    add r0, r4, r0
    lsl r0, r0, #20
    vadd.f64 d16, d0, d16
    vmov.f64 d17, #-2.000000e+00
    vdiv.f64 d0, d17, d16
    vmov d16, r5, r0
    vsub.f64 d17, d9, d8
    vmla.f64 d0, d8, d16
    vadd.f64 d17, d10, d17
    vmla.f64 d0, d17, d16
    vpop {d8, d9, d10}
    pop {r4, r5, r11, pc}

__lasm_erfc.soft:
    push {r4, r5, r11, lr}
    vpush {d8, d9, d10}
    movw r2, #0
    vmov d16, r0, r1
    movt r2, #16800
    mov r0, #33554432
    vmov d17, r0, r2
    movw r0, :lower16:__lasm_erfc_steps
    vmul.f64 d21, d16, d16
    movt r0, :upper16:__lasm_erfc_steps
    mov r1, #0
    add r0, r0, #88
    vmul.f64 d17, d16, d17
    vsub.f64 d18, d17, d16
    vsub.f64 d17, d17, d18
    vmov.f64 d19, d21
    vsub.f64 d18, d16, d17
    vnmls.f64 d19, d17, d17
    vmul.f64 d26, d17, d18
    vmul.f64 d25, d18, d18
    vadd.f64 d28, d19, d26
    vmov.f64 d17, #2.500000e-01
    vmov d22, r1, r1
    mov r1, #12
.l636_0:
    mul r3, r1, r1
    vmov.f64 d19, d21
    subs r1, r1, #1
    vmov s0, r3
    vcvt.f64.s32 d18, s0
    vmla.f64 d19, d18, d17
    vldr d18, [r0]
    sub r0, r0, #8
    vdiv.f64 d18, d18, d19
    vadd.f64 d22, d22, d18
    bne .l636_0
    vmov.f64 d29, #1.000000e+00
    mov r0, #33554432
    movw r1, #8699
    movw r3, #33534
    movt r1, #16393
    movt r3, #25899
    movw r5, #0
    mov r4, #1476395008
    vdiv.f64 d23, d29, d21
    movt r5, #65248
    vmov d17, r0, r2
    movw r0, #11544
    vmov.f64 d19, #5.000000e-01
    movt r0, #21572
    movw r2, #5447
    movt r2, #49223
    vmul.f64 d18, d21, d17
    vmul.f64 d20, d23, d17
    vsub.f64 d30, d18, d21
    vsub.f64 d31, d20, d23
    vmul.f64 d0, d21, d23
    vmul.f64 d27, d16, d19
    vsub.f64 d20, d20, d31
    vsub.f64 d30, d18, d30
    vmov.f64 d31, d0
    vmov d24, r0, r1
    vnmls.f64 d31, d30, d20
    vdiv.f64 d18, d27, d24
    vsub.f64 d1, d21, d30
    vmla.f64 d31, d20, d1
    vsub.f64 d3, d23, d20
    vmul.f64 d2, d18, d17
    vmov.f64 d20, d19
    vmov d4, r3, r2
    movw r3, #11842
    vmla.f64 d31, d30, d3
    movt r3, #49046
    movw r2, #14831
    movt r2, #48538
    vmla.f64 d20, d21, d4
    vsub.f64 d5, d2, d18
    vrintm.f64 d4, d20
    vmul.f64 d30, d18, d24
    vsub.f64 d2, d2, d5
    vmov.f64 d5, d21
    vmla.f64 d31, d1, d3
    vmov d1, r5, r3
    movw r3, #40986
    vadd.f64 d26, d26, d28
    movt r3, #6657
    mov r5, #0
    vnmls.f64 d5, d4, d1
    vmov.f64 d1, d30
    vmov d28, r4, r1
    movw r1, #0
    movt r1, #13664
    vsub.f64 d29, d29, d0
    vnmls.f64 d1, d2, d28
    vmov d3, r1, r2
    movw r1, #56983
    movt r1, #15965
    mov r2, #1073741824
    vmul.f64 d0, d4, d3
    vmov d3, r2, r1
    movw r1, #15478
    vadd.f64 d26, d25, d26
    movw r2, #32351
    movt r1, #48025
    movt r2, #29440
    vadd.f64 d25, d0, d5
    vmls.f64 d1, d2, d3
    vsub.f64 d29, d29, d31
    vsub.f64 d31, d18, d2
    vsub.f64 d2, d25, d5
    vmls.f64 d29, d23, d26
    vmla.f64 d1, d31, d28
    vsub.f64 d28, d25, d2
    vsub.f64 d0, d0, d2
    vmov d2, r2, r1
    movw r2, #416
    vsub.f64 d28, d5, d28
    movt r2, #16170
    movw r1, #49516
    movt r1, #16214
    vnmls.f64 d26, d4, d2
    vdiv.f64 d29, d29, d21
    vadd.f64 d21, d0, d28
    vmls.f64 d1, d31, d3
    vadd.f64 d26, d26, d21
    vsub.f64 d27, d27, d30
    vadd.f64 d21, d25, d26
    vmov d0, r3, r2
    movw r2, #27671
    movt r2, #5825
    vsub.f64 d27, d27, d1
    movw r3, #23559
    movt r3, #13076
    vmov d1, r2, r1
    movw r2, #42534
    vmla.f64 d1, d21, d0
    movt r2, #48289
    movw r1, #4369
    movt r1, #16257
    vadd.f64 d30, d23, d29
    vadd.f64 d28, d22, d22
    vmov d0, r3, r2
    movw r2, #4369
    vmov d31, r5, r5
    movt r2, #4369
    vmov d2, r2, r1
    movw r1, #21845
    vadd.f64 d27, d27, d31
    movw r2, #21845
    movt r1, #16293
    movt r2, #21845
    movw r3, :lower16:__lasm_exp_table
    movt r3, :upper16:__lasm_exp_table
    vadd.f64 d22, d30, d28
    vmla.f64 d2, d21, d1
    vmla.f64 d27, d18, d0
    vsub.f64 d31, d22, d30
    vsub.f64 d0, d31, d22
    vsub.f64 d28, d28, d31
    vmov d31, r2, r1
    movw r1, #21845
    vdiv.f64 d24, d27, d24
    movt r1, #16325
    vmla.f64 d31, d21, d2
    vsub.f64 d23, d23, d30
    vadd.f64 d30, d30, d0
    vcvtm.s32.f64 s0, d20
    vadd.f64 d27, d28, d30
    vmov d28, r2, r1
    vadd.f64 d23, d29, d23
    vmla.f64 d28, d21, d31
    vadd.f64 d23, d23, d27
    vadd.f64 d27, d18, d24
    vsub.f64 d25, d25, d21
    vadd.f64 d29, d22, d23
    vmla.f64 d19, d21, d28
    vmul.f64 d30, d27, d17
    vadd.f64 d25, d26, d25
    vmul.f64 d28, d21, d21
    vmul.f64 d26, d29, d17
    vsub.f64 d31, d30, d27
    vmla.f64 d25, d28, d19
    vsub.f64 d28, d26, d29
    vmul.f64 d19, d27, d29
    vsub.f64 d30, d30, d31
    vsub.f64 d26, d26, d28
    vmov r1, s0
    vmov.f64 d0, d19
    vnmls.f64 d0, d30, d26
    and r2, r1, #31
    asr r4, r1, #5
    add r2, r3, r2, lsl #4
    vsub.f64 d1, d27, d30
    vadd.f64 d31, d21, d25
    vsub.f64 d22, d22, d29
    vldr d20, [r2]
    vmla.f64 d0, d1, d26
    vmul.f64 d3, d31, d17
    vmul.f64 d2, d20, d17
    vsub.f64 d18, d18, d27
    vadd.f64 d22, d23, d22
    vsub.f64 d23, d29, d26
    vsub.f64 d26, d2, d20
    vsub.f64 d4, d3, d31
    vadd.f64 d18, d24, d18
    vmul.f64 d24, d31, d20
    vmul.f64 d22, d27, d22
    vmla.f64 d0, d30, d23
    vsub.f64 d26, d2, d26
    vsub.f64 d27, d3, d4
    vmla.f64 d22, d18, d29
    vmov.f64 d18, d24
    vnmls.f64 d18, d27, d26
    vmla.f64 d0, d1, d23
    vsub.f64 d23, d31, d27
    vmla.f64 d18, d23, d26
    vadd.f64 d22, d22, d0
    vsub.f64 d26, d20, d26
    vadd.f64 d30, d19, d22
    vadd.f64 d29, d20, d24
    vmla.f64 d18, d27, d26
    vmul.f64 d27, d29, d17
    vmul.f64 d17, d30, d17
    vsub.f64 d21, d21, d31
    vldr d28, [r2, #8]
    vmla.f64 d18, d23, d26
    vmul.f64 d31, d31, d28
    vadd.f64 d21, d25, d21
    vsub.f64 d25, d17, d30
    vsub.f64 d23, d27, d29
    vmul.f64 d8, d30, d29
    vmla.f64 d31, d21, d20
    vsub.f64 d21, d27, d23
    vsub.f64 d17, d17, d25
    vmov.f64 d23, d8
    vsub.f64 d20, d20, d29
    vnmls.f64 d23, d17, d21
    vadd.f64 d20, d24, d20
    vsub.f64 d24, d29, d21
    vadd.f64 d18, d28, d18
    vmla.f64 d23, d17, d24
    vadd.f64 d18, d31, d18
    vsub.f64 d17, d30, d17
    vadd.f64 d18, d20, d18
    vsub.f64 d19, d19, d30
    vmla.f64 d23, d17, d21
    vmul.f64 d18, d30, d18
    vadd.f64 d19, d22, d19
    vmla.f64 d23, d17, d24
    vmla.f64 d18, d19, d29
    vmov.f64 d17, #6.000000e+00
    vadd.f64 d9, d23, d18
    vadd.f64 d10, d8, d9
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    ble .l636_1
    vmov r0, r1, d10
    mov r2, r4
    vpop {d8, d9, d10}
    pop {r4, r5, r11, lr}
    b scalbn
.l636_1:
    movw r1, #8699
    mov r2, #0
    movt r1, #16425
    mov r3, #0
    vmov d17, r0, r1
    vmul.f64 d16, d16, d17
    vmov r0, r1, d16
    bl __lasm_exp
    vmov.f64 d16, #-1.000000e+00
    vmov d17, r0, r1
    movw r0, #1023
    add r0, r4, r0
    vsub.f64 d18, d8, d10
    lsl r0, r0, #20
    vadd.f64 d16, d17, d16
    vmov.f64 d17, #-2.000000e+00
    vdiv.f64 d16, d17, d16
    vmov d17, r5, r0
    vadd.f64 d18, d9, d18
    vmla.f64 d16, d10, d17
    vmla.f64 d16, d18, d17
    vmov r0, r1, d16
    vpop {d8, d9, d10}
    pop {r4, r5, r11, pc}

__lasm_erf:
    sub sp, sp, #152
    vnmul.f64 d16, d0, d0
    mov r0, sp
    add r1, r0, #8
    mov r2, #3
    vmov.f64 d17, #1.000000e+00
    vmov.f64 d18, d17
    vmov.f64 d19, d17
.l637_0:
    vdiv.f64 d20, d16, d19
    vmul.f64 d18, d18, d20
    vmov s2, r2
    add r2, r2, #2
    vadd.f64 d19, d19, d17
    cmp r2, #39
    vcvt.f64.s32 d20, s2
    vdiv.f64 d20, d18, d20
    vstmia r1!, {d20}
    bne .l637_0
    mov r1, #0
    vmov d16, r1, r1
    mov r1, #144
.l637_1:
    add r2, r0, r1
    subs r1, r1, #8
    vldr d17, [r2]
    vadd.f64 d16, d16, d17
    bne .l637_1
    vadd.f64 d17, d0, d0
    movw r0, #23544
    movw r1, #61291
    movt r0, #16380
    movt r1, #37300
    mov r2, #33554432
    vmov d18, r1, r0
    movw r1, #0
    movt r1, #16800
    vdiv.f64 d19, d17, d18
    vmov d20, r2, r1
    mov r1, #-1879048192
    vmul.f64 d23, d19, d18
    vmul.f64 d21, d19, d20
    vsub.f64 d22, d21, d19
    vsub.f64 d21, d21, d22
    vmov.f64 d24, d23
    vmov d22, r1, r0
    movw r0, #20214
    movt r0, #15931
    mov r1, #-1342177280
    vnmls.f64 d24, d21, d22
    vmov d25, r1, r0
    mov r0, #0
    vsub.f64 d17, d17, d23
    movw r1, #51849
    movt r1, #16055
    vmla.f64 d24, d21, d25
    vsub.f64 d21, d19, d21
    vmla.f64 d24, d21, d22
    vmla.f64 d24, d21, d25
    vmov d21, r0, r0
    movw r0, #6385
    vsub.f64 d17, d17, d24
    movt r0, #15510
    vadd.f64 d17, d17, d21
    vmov d21, r1, r0
    vmla.f64 d17, d19, d21
    vdiv.f64 d17, d17, d18
    vadd.f64 d18, d19, d17
    vmul.f64 d21, d16, d20
    vmul.f64 d20, d18, d20
    vsub.f64 d22, d21, d16
    vsub.f64 d23, d20, d18
    vmul.f64 d24, d18, d16
    vsub.f64 d21, d21, d22
    vsub.f64 d20, d20, d23
    vmov.f64 d22, d24
    vnmls.f64 d22, d20, d21
    vsub.f64 d16, d16, d21
    vmla.f64 d22, d20, d16
    vsub.f64 d20, d18, d20
    vmla.f64 d22, d20, d21
    vadd.f64 d23, d18, d24
    vsub.f64 d25, d23, d18
    vmla.f64 d22, d20, d16
    vsub.f64 d19, d19, d18
    vsub.f64 d21, d23, d25
    vadd.f64 d17, d17, d19
    vsub.f64 d16, d24, d25
    vsub.f64 d18, d18, d21
    vadd.f64 d16, d16, d18
    vadd.f64 d17, d17, d22
    vadd.f64 d16, d16, d17
    vadd.f64 d0, d23, d16
    vsub.f64 d17, d23, d0
    vadd.f64 d1, d16, d17
    add sp, sp, #152
    bx lr

__lasm_erf.soft:
    sub sp, sp, #152
    vmov d17, r2, r3
    mov r1, sp
    vmov.f64 d18, #1.000000e+00
    add r2, r1, #8
    mov r3, #3
    vnmul.f64 d16, d17, d17
    vmov.f64 d19, d18
    vmov.f64 d20, d18
.l638_0:
    vdiv.f64 d21, d16, d20
    vmul.f64 d19, d19, d21
    vmov s0, r3
    add r3, r3, #2
    vadd.f64 d20, d20, d18
    cmp r3, #39
    vcvt.f64.s32 d21, s0
    vdiv.f64 d21, d19, d21
    vstmia r2!, {d21}
    bne .l638_0
    mov r2, #0
    vmov d16, r2, r2
    mov r2, #144
.l638_1:
    add r3, r1, r2
    subs r2, r2, #8
    vldr d18, [r3]
    vadd.f64 d16, d16, d18
    bne .l638_1
    vadd.f64 d17, d17, d17
    movw r1, #23544
    movw r2, #61291
    movt r1, #16380
    movt r2, #37300
    mov r3, #33554432
    vmov d18, r2, r1
    movw r2, #0
    movt r2, #16800
    vdiv.f64 d19, d17, d18
    vmov d20, r3, r2
    mov r2, #-1879048192
    vmul.f64 d23, d19, d18
    vmul.f64 d21, d19, d20
    vsub.f64 d22, d21, d19
    vsub.f64 d21, d21, d22
    vmov.f64 d24, d23
    vmov d22, r2, r1
    movw r1, #20214
    movt r1, #15931
    mov r2, #-1342177280
    vnmls.f64 d24, d21, d22
    vmov d25, r2, r1
    mov r1, #0
    vsub.f64 d17, d17, d23
    movw r2, #51849
    movt r2, #16055
    vmla.f64 d24, d21, d25
    vsub.f64 d21, d19, d21
    vmla.f64 d24, d21, d22
    vmla.f64 d24, d21, d25
    vmov d21, r1, r1
    movw r1, #6385
    vsub.f64 d17, d17, d24
    movt r1, #15510
    vadd.f64 d17, d17, d21
    vmov d21, r2, r1
    vmla.f64 d17, d19, d21
    vdiv.f64 d17, d17, d18
    vadd.f64 d18, d19, d17
    vmul.f64 d21, d16, d20
    vmul.f64 d20, d18, d20
    vsub.f64 d22, d21, d16
    vsub.f64 d23, d20, d18
    vmul.f64 d24, d18, d16
    vsub.f64 d21, d21, d22
    vsub.f64 d20, d20, d23
    vmov.f64 d22, d24
    vnmls.f64 d22, d20, d21
    vsub.f64 d16, d16, d21
    vmla.f64 d22, d20, d16
    vsub.f64 d20, d18, d20
    vmla.f64 d22, d20, d21
    vadd.f64 d23, d18, d24
    vsub.f64 d25, d23, d18
    vmla.f64 d22, d20, d16
    vsub.f64 d19, d19, d18
    vsub.f64 d21, d23, d25
    vadd.f64 d17, d17, d19
    vsub.f64 d16, d24, d25
    vsub.f64 d18, d18, d21
    vadd.f64 d16, d16, d18
    vadd.f64 d17, d17, d22
    vadd.f64 d16, d16, d17
    vadd.f64 d17, d23, d16
    vsub.f64 d18, d23, d17
    vadd.f64 d16, d16, d18
    vstr d17, [r0]
    vstr d16, [r0, #8]
    add sp, sp, #152
    bx lr

erf:
    push {r11, lr}
    vpush {d8}
    vcmp.f64 d0, d0
    vmov.f64 d8, d0
    vmrs APSR_nzcv, fpscr
    bvs .l639_0
    vmov.f64 d16, #5.000000e-01
    vabs.f64 d0, d8
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bpl .l639_1
    mov r0, #24117248
    mov r1, #0
    vmov d16, r1, r0
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bpl .l639_2
    movw r0, #3543
    movw r1, #39789
    movt r0, #16370
    movt r1, #20546
    vmov d16, r1, r0
    vmul.f64 d8, d8, d16
    b .l639_0
.l639_1:
    vmov.f64 d16, #6.000000e+00
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l639_3
    vmov.f64 d16, #1.000000e+00
    b .l639_4
.l639_2:
    vmov.f64 d0, d8
    bl __lasm_erf
    vmov.f64 d8, d0
.l639_0:
    vmov.f64 d0, d8
    b .l639_5
.l639_3:
    bl __lasm_erfc
    vmov.f64 d16, #1.000000e+00
    vsub.f64 d16, d16, d0
.l639_4:
    vmov r0, r1, d8
    vmov r0, r2, d16
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d0, r0, r2
.l639_5:
    vpop {d8}
    pop {r11, pc}

erf.soft:
    push {r4, lr}
    sub sp, sp, #16
    vmov d16, r0, r1
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    bvs .l640_0
    vmov.f64 d18, #5.000000e-01
    mov r4, r1
    bfc r1, #31, #1
    mov r2, r0
    vmov d17, r0, r1
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l640_1
    mov r0, #24117248
    mov r1, #0
    vmov d18, r1, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l640_2
    movw r0, #3543
    movw r1, #39789
    movt r0, #16370
    movt r1, #20546
    vmov d17, r1, r0
    vmul.f64 d16, d16, d17
    b .l640_0
.l640_1:
    vmov.f64 d16, #6.000000e+00
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    ble .l640_3
    vmov.f64 d16, #1.000000e+00
    b .l640_4
.l640_2:
    mov r0, sp
    mov r3, r4
    bl __lasm_erf
    vldr d16, [sp]
.l640_0:
    vmov r0, r1, d16
    b .l640_5
.l640_3:
    mov r0, r2
    bl __lasm_erfc
    vmov.f64 d16, #1.000000e+00
    vmov d17, r0, r1
    vsub.f64 d16, d16, d17
.l640_4:
    vmov r0, r1, d16
    lsr r2, r4, #31
    bfi r1, r2, #31, #1
.l640_5:
    add sp, sp, #16
    pop {r4, pc}

erfc:
    push {r11, lr}
    vcmp.f64 d0, d0
    vmrs APSR_nzcv, fpscr
    bvs .l641_0
    vmov.f64 d16, #5.000000e-01
    vabs.f64 d17, d0
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bpl .l641_1
    vneg.f64 d0, d0
    bl __lasm_erf
    vmov.f64 d16, #1.000000e+00
    mov r0, #0
    vadd.f64 d17, d0, d16
    vmov.f64 d18, #-1.000000e+00
    vadd.f64 d18, d17, d18
    vsub.f64 d19, d18, d17
    vsub.f64 d18, d0, d18
    vadd.f64 d16, d19, d16
    vmov d20, r0, r0
    vadd.f64 d16, d18, d16
    vadd.f64 d19, d1, d20
    vadd.f64 d16, d19, d16
    vadd.f64 d0, d17, d16
    pop {r11, pc}
.l641_1:
    movw r0, #19660
    movw r1, #52429
    movt r0, #16443
    movt r1, #52428
    vmov d16, r1, r0
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l641_2
    mov r0, #0
    vmov d0, r0, r0
    pop {r11, pc}
.l641_2:
    vcmp.f64 d0, #0
    vmrs APSR_nzcv, fpscr
    ble .l641_3
    pop {r11, lr}
    b __lasm_erfc
.l641_3:
    vmov.f64 d16, #-6.000000e+00
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bpl .l641_4
    vmov.f64 d0, #2.000000e+00
    pop {r11, pc}
.l641_4:
    vneg.f64 d0, d0
    bl __lasm_erfc
    vmov.f64 d16, #2.000000e+00
    vsub.f64 d0, d16, d0
.l641_0:
    pop {r11, pc}

erfc.soft:
    push {r11, lr}
    sub sp, sp, #16
    vmov d16, r0, r1
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    bvs .l642_0
    vmov.f64 d17, #5.000000e-01
    vabs.f64 d18, d16
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    bpl .l642_1
    vneg.f64 d16, d16
    mov r0, sp
    vmov r2, r3, d16
    bl __lasm_erf
    vmov.f64 d16, #1.000000e+00
    mov r0, #0
    vldmia sp, {d17, d18}
    vmov d22, r0, r0
    vmov.f64 d20, #-1.000000e+00
    vadd.f64 d19, d17, d16
    vadd.f64 d20, d19, d20
    vsub.f64 d21, d20, d19
    vsub.f64 d17, d17, d20
    vadd.f64 d16, d21, d16
    vadd.f64 d18, d18, d22
    vadd.f64 d16, d17, d16
    vadd.f64 d16, d18, d16
    vadd.f64 d16, d19, d16
    b .l642_0
.l642_1:
    movw r2, #19660
    movw r3, #52429
    movt r2, #16443
    movt r3, #52428
    vmov d17, r3, r2
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    ble .l642_2
    mov r0, #0
    vmov d16, r0, r0
.l642_0:
    vmov r0, r1, d16
    add sp, sp, #16
    pop {r11, pc}
.l642_2:
    vcmp.f64 d16, #0
    vmrs APSR_nzcv, fpscr
    ble .l642_3
    add sp, sp, #16
    pop {r11, lr}
    b __lasm_erfc
.l642_3:
    vmov.f64 d17, #-6.000000e+00
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l642_4
    vmov.f64 d16, #2.000000e+00
    b .l642_0
.l642_4:
    vneg.f64 d16, d16
    vmov r0, r1, d16
    bl __lasm_erfc
    vmov.f64 d16, #2.000000e+00
    vmov d17, r0, r1
    vsub.f64 d16, d16, d17
    b .l642_0

__lasm_stirling:
    push {r11, lr}
    vpush {d8, d9, d10, d11, d12, d13, d14, d15}
    sub sp, sp, #24
    movw r0, #0
    mov r1, #33554432
    movt r0, #16800
    vmov.f64 d16, #-5.000000e-01
    vmov d12, r1, r0
    mov r0, #0
    vadd.f64 d13, d0, d16
    vmul.f64 d17, d0, d12
    vsub.f64 d20, d17, d0
    vmov.f64 d19, #1.200000e+01
    vmul.f64 d14, d0, d19
    vsub.f64 d18, d13, d0
    vsub.f64 d17, d17, d20
    vstr d14, [sp]
    vmov d15, r0, r0
    vnmls.f64 d14, d17, d19
    vsub.f64 d21, d13, d18
    vsub.f64 d16, d16, d18
    vsub.f64 d18, d0, d21
    vadd.f64 d20, d1, d15
    vadd.f64 d16, d16, d18
    vmla.f64 d14, d17, d15
    vadd.f64 d16, d20, d16
    vsub.f64 d8, d0, d17
    vmov.f64 d9, d0
    vstr d16, [sp, #8]
    vadd.f64 d11, d13, d16
    vstr d1, [sp, #16]
    vmul.f64 d10, d1, d19
    vmla.f64 d14, d8, d19
    bl __lasm_log
    vmul.f64 d16, d0, d12
    movw r1, #17030
    movw r2, #21400
    movt r1, #49054
    movt r2, #51983
    movw r0, #16804
    movt r0, #16250
    vmul.f64 d17, d11, d12
    vmla.f64 d10, d9, d15
    vmla.f64 d14, d8, d15
    vsub.f64 d19, d16, d0
    vsub.f64 d21, d17, d11
    vmul.f64 d20, d11, d0
    vsub.f64 d19, d16, d19
    vsub.f64 d21, d17, d21
    vmov.f64 d23, d20
    vadd.f64 d18, d10, d14
    vnmls.f64 d23, d21, d19
    vldr d3, [sp]
    vsub.f64 d24, d11, d21
    vadd.f64 d17, d3, d18
    vmov.f64 d22, #1.000000e+00
    vdiv.f64 d16, d22, d17
    vmla.f64 d23, d24, d19
    vsub.f64 d26, d0, d19
    vmla.f64 d23, d21, d26
    vsub.f64 d25, d13, d11
    vldr d19, [sp, #8]
    vmul.f64 d29, d11, d1
    vadd.f64 d25, d19, d25
    vmul.f64 d27, d17, d12
    vmul.f64 d28, d16, d12
    vdiv.f64 d19, d22, d9
    vmla.f64 d23, d24, d26
    vmla.f64 d29, d25, d0
    vsub.f64 d21, d27, d17
    vsub.f64 d30, d28, d16
    vmul.f64 d24, d17, d16
    vsub.f64 d21, d27, d21
    vsub.f64 d25, d28, d30
    vadd.f64 d23, d29, d23
    vmov.f64 d29, d24
    vnmls.f64 d29, d21, d25
    vmul.f64 d26, d19, d19
    vsub.f64 d30, d17, d21
    vmov d27, r2, r1
    movw r1, #42010
    movt r1, #6721
    vmla.f64 d29, d25, d30
    vmov d28, r1, r0
    movw r0, #27312
    movw r1, #15485
    vmla.f64 d28, d26, d27
    movt r0, #48991
    movt r1, #55705
    vsub.f64 d25, d16, d25
    vmov d27, r1, r0
    movw r0, #38174
    vmla.f64 d29, d21, d25
    movw r1, #65315
    movt r0, #16203
    movt r1, #11032
    vmla.f64 d27, d26, d28
    vmov d28, r1, r0
    movw r0, #33080
    vmla.f64 d29, d30, d25
    movw r1, #14356
    movt r0, #48963
    movt r1, #4993
    vmla.f64 d28, d26, d27
    vsub.f64 d25, d3, d17
    vsub.f64 d22, d22, d24
    vadd.f64 d31, d20, d23
    vmov d21, r1, r0
    movw r0, #416
    vmla.f64 d21, d26, d28
    movw r1, #40986
    movt r0, #16202
    movt r1, #6657
    vadd.f64 d18, d18, d25
    vsub.f64 d22, d22, d29
    vsub.f64 d0, d31, d9
    vmls.f64 d22, d16, d18
    vsub.f64 d27, d0, d31
    vmov d24, r1, r0
    movw r0, #49516
    vmla.f64 d24, d26, d21
    movw r1, #27671
    movt r0, #48998
    movt r1, #5825
    vsub.f64 d20, d20, d31
    vsub.f64 d30, d0, d27
    vneg.f64 d28, d9
    vdiv.f64 d17, d22, d17
    vadd.f64 d20, d23, d20
    vsub.f64 d21, d28, d27
    vsub.f64 d23, d31, d30
    vmov d25, r1, r0
    vldr d18, [sp, #16]
    vmla.f64 d25, d26, d24
    movw r0, #26609
    movw r1, #48821
    movt r0, #16365
    movt r1, #51300
    vsub.f64 d18, d20, d18
    vadd.f64 d20, d21, d23
    vmul.f64 d19, d19, d26
    vadd.f64 d18, d18, d20
    vmul.f64 d19, d19, d25
    vadd.f64 d22, d16, d17
    vadd.f64 d20, d0, d18
    vmov d21, r1, r0
    movw r0, #23386
    vadd.f64 d24, d19, d22
    movw r1, #62943
    movt r0, #48262
    movt r1, #7039
    vadd.f64 d23, d20, d21
    vsub.f64 d25, d23, d20
    vsub.f64 d26, d24, d22
    vsub.f64 d16, d16, d22
    vsub.f64 d27, d0, d20
    vsub.f64 d28, d23, d25
    vsub.f64 d29, d24, d26
    vadd.f64 d16, d17, d16
    vadd.f64 d18, d18, d27
    vsub.f64 d17, d19, d26
    vsub.f64 d19, d22, d29
    vsub.f64 d21, d21, d25
    vsub.f64 d20, d20, d28
    vmov d27, r1, r0
    vadd.f64 d20, d21, d20
    vadd.f64 d18, d18, d27
    vadd.f64 d16, d16, d15
    vadd.f64 d17, d17, d19
    vadd.f64 d16, d16, d17
    vadd.f64 d18, d18, d20
    vadd.f64 d17, d23, d18
    vadd.f64 d19, d24, d16
    vadd.f64 d20, d19, d17
    vsub.f64 d21, d20, d17
    vsub.f64 d22, d23, d17
    vsub.f64 d23, d24, d19
    vsub.f64 d24, d21, d20
    vadd.f64 d18, d18, d22
    vadd.f64 d16, d16, d23
    vsub.f64 d19, d19, d21
    vadd.f64 d17, d17, d24
    vadd.f64 d16, d16, d18
    vadd.f64 d17, d19, d17
    vadd.f64 d16, d16, d17
    vadd.f64 d0, d20, d16
    vsub.f64 d17, d20, d0
    vadd.f64 d1, d16, d17
    add sp, sp, #24
    vpop {d8, d9, d10, d11, d12, d13, d14, d15}
    pop {r11, pc}

__lasm_stirling.soft:
    push {r4, r5, r6, r8, r9, lr}
    sub sp, sp, #24
    ldr r9, [sp, #52]
    mov r4, r0
    add r0, sp, #8
    ldr r8, [sp, #48]
    mov r6, r3
    mov r5, r2
    strd r8, r9, [sp]
    bl __lasm_log
    vmov.f64 d18, #-5.000000e-01
    movw r0, #0
    movt r0, #16800
    mov r1, #33554432
    movw r2, #21400
    movt r2, #51983
    vmov d19, r5, r6
    vldr d28, [sp, #8]
    vmov d23, r1, r0
    mov r0, #0
    vadd.f64 d25, d19, d18
    movw r1, #17030
    movt r1, #49054
    vmul.f64 d21, d19, d23
    vsub.f64 d22, d25, d19
    vsub.f64 d26, d21, d19
    vmov.f64 d24, #1.200000e+01
    vmul.f64 d20, d19, d24
    vsub.f64 d27, d25, d22
    vsub.f64 d21, d21, d26
    vsub.f64 d18, d18, d22
    vsub.f64 d22, d19, d27
    vmov.f64 d27, d20
    vnmls.f64 d27, d21, d24
    vmov d16, r0, r0
    vldr d29, [sp, #16]
    vmov d17, r8, r9
    movw r0, #16804
    vadd.f64 d18, d18, d22
    movt r0, #16250
    vadd.f64 d26, d17, d16
    vmla.f64 d27, d21, d16
    vadd.f64 d26, d26, d18
    vsub.f64 d18, d19, d21
    vmla.f64 d27, d18, d24
    vadd.f64 d30, d25, d26
    vmul.f64 d21, d17, d24
    vmul.f64 d0, d30, d23
    vmul.f64 d31, d28, d23
    vmla.f64 d27, d18, d16
    vmla.f64 d21, d19, d16
    vsub.f64 d18, d31, d28
    vsub.f64 d1, d0, d30
    vmul.f64 d24, d30, d28
    vadd.f64 d22, d21, d27
    vsub.f64 d27, d31, d18
    vsub.f64 d31, d0, d1
    vmov.f64 d1, d24
    vnmls.f64 d1, d31, d27
    vadd.f64 d21, d20, d22
    vmov.f64 d0, #1.000000e+00
    vsub.f64 d2, d30, d31
    vdiv.f64 d18, d0, d21
    vmla.f64 d1, d2, d27
    vsub.f64 d27, d28, d27
    vsub.f64 d25, d25, d30
    vmla.f64 d1, d31, d27
    vmul.f64 d3, d21, d23
    vmul.f64 d4, d18, d23
    vdiv.f64 d23, d0, d19
    vmul.f64 d29, d30, d29
    vadd.f64 d25, d26, d25
    vmla.f64 d29, d25, d28
    vmla.f64 d1, d2, d27
    vsub.f64 d26, d3, d21
    vsub.f64 d30, d4, d18
    vmul.f64 d27, d21, d18
    vsub.f64 d26, d3, d26
    vsub.f64 d28, d4, d30
    vmul.f64 d25, d23, d23
    vadd.f64 d29, d29, d1
    vmov.f64 d1, d27
    vnmls.f64 d1, d26, d28
    vmov d30, r2, r1
    movw r1, #42010
    movt r1, #6721
    vsub.f64 d2, d21, d26
    vmov d31, r1, r0
    movw r0, #27312
    vmla.f64 d1, d28, d2
    movw r1, #15485
    movt r0, #48991
    movt r1, #55705
    vmla.f64 d31, d25, d30
    vmov d30, r1, r0
    movw r0, #38174
    movw r1, #65315
    vmla.f64 d30, d25, d31
    movt r0, #16203
    movt r1, #11032
    vsub.f64 d28, d18, d28
    vmla.f64 d1, d26, d28
    vmov d31, r1, r0
    movw r0, #33080
    vmla.f64 d1, d2, d28
    movw r1, #14356
    movt r0, #48963
    movt r1, #4993
    vmla.f64 d31, d25, d30
    vadd.f64 d3, d24, d29
    vsub.f64 d19, d3, d19
    vmov d26, r1, r0
    movw r0, #416
    vsub.f64 d20, d20, d21
    movw r1, #40986
    movt r0, #16202
    movt r1, #6657
    vmla.f64 d26, d25, d31
    vsub.f64 d30, d19, d3
    vsub.f64 d27, d0, d27
    vadd.f64 d20, d22, d20
    vsub.f64 d24, d24, d3
    vsub.f64 d22, d27, d1
    vsub.f64 d0, d19, d30
    vmov d28, r1, r0
    eor r0, r6, #-2147483648
    vmls.f64 d22, d18, d20
    movw r1, #27671
    movt r1, #5825
    vmov d31, r5, r0
    movw r0, #49516
    vadd.f64 d24, d29, d24
    movt r0, #48998
    vmla.f64 d28, d25, d26
    vsub.f64 d26, d31, d30
    vsub.f64 d27, d3, d0
    vsub.f64 d17, d24, d17
    vadd.f64 d20, d26, d27
    vadd.f64 d17, d17, d20
    vdiv.f64 d20, d22, d21
    vmov d29, r1, r0
    movw r0, #26609
    vmla.f64 d29, d25, d28
    movw r1, #48821
    movt r0, #16365
    movt r1, #51300
    vmul.f64 d21, d23, d25
    vmul.f64 d21, d21, d29
    vadd.f64 d24, d18, d20
    vadd.f64 d22, d19, d17
    vmov d23, r1, r0
    movw r0, #23386
    vadd.f64 d26, d21, d24
    movw r1, #62943
    movt r0, #48262
    movt r1, #7039
    vadd.f64 d25, d22, d23
    vsub.f64 d27, d25, d22
    vsub.f64 d28, d26, d24
    vsub.f64 d18, d18, d24
    vsub.f64 d19, d19, d22
    vsub.f64 d29, d25, d27
    vsub.f64 d30, d26, d28
    vadd.f64 d18, d20, d18
    vadd.f64 d17, d17, d19
    vsub.f64 d20, d21, d28
    vsub.f64 d23, d23, d27
    vsub.f64 d22, d22, d29
    vsub.f64 d21, d24, d30
    vmov d19, r1, r0
    vadd.f64 d16, d18, d16
    vadd.f64 d17, d17, d19
    vadd.f64 d19, d23, d22
    vadd.f64 d18, d20, d21
    vadd.f64 d17, d17, d19
    vadd.f64 d16, d16, d18
    vadd.f64 d18, d25, d17
    vadd.f64 d19, d26, d16
    vadd.f64 d20, d19, d18
    vsub.f64 d21, d20, d18
    vsub.f64 d23, d26, d19
    vsub.f64 d22, d25, d18
    vsub.f64 d24, d21, d20
    vadd.f64 d17, d17, d22
    vadd.f64 d16, d16, d23
    vsub.f64 d19, d19, d21
    vadd.f64 d18, d18, d24
    vadd.f64 d16, d16, d17
    vadd.f64 d17, d19, d18
    vadd.f64 d16, d16, d17
    vadd.f64 d17, d20, d16
    vsub.f64 d18, d20, d17
    vadd.f64 d16, d16, d18
    vstr d17, [r4]
    vstr d16, [r4, #8]
    add sp, sp, #24
    pop {r4, r5, r6, r8, r9, pc}

tgamma:
    push {r4, r5, r6, r7, r8, r9, r11, lr}
    vpush {d8, d9, d10, d11, d12}
    movw r0, #0
    mov r1, #0
    movt r0, #32752
    vmov d16, r1, r0
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    beq .l645_0
    bvs .l645_0
    b .l645_1
.l645_1:
    movw r2, #0
    vabs.f64 d17, d0
    movt r2, #15504
    vmov d16, r1, r2
    vmov.f64 d8, d0
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bpl .l645_2
    vmov.f64 d16, #1.000000e+00
    vdiv.f64 d0, d16, d8
    b .l645_0
.l645_2:
    vmov.f64 d16, #2.500000e+01
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    bpl .l645_3
    vrintm.f64 d16, d8
    vcmp.f64 d16, d8
    vmrs APSR_nzcv, fpscr
    bne .l645_3
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    bpl .l645_4
    movw r0, #0
    movt r0, #32760
    b .l645_5
.l645_3:
    movw r2, #32768
    movt r2, #16485
    vmov d16, r1, r2
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    ble .l645_6
.l645_5:
    vmov d0, r1, r0
.l645_0:
    vpop {d8, d9, d10, d11, d12}
    pop {r4, r5, r6, r7, r8, r9, r11, pc}
.l645_6:
    movw r0, #0
    movt r0, #49255
    vmov d16, r1, r0
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    bpl .l645_7
    vmov.f64 d0, d8
    bl rint
    vsub.f64 d8, d8, d0
    vmov.f64 d17, #2.500000e-01
    vabs.f64 d16, d8
    vcmp.f64 d16, d17
    vmov.f64 d9, d0
    vmrs APSR_nzcv, fpscr
    ble .l645_8
    vmov.f64 d17, #5.000000e-01
    movw r0, #0
    movt r0, #16800
    mov r1, #33554432
    movw r2, #42534
    movw r3, #23559
    movt r2, #15521
    movt r3, #13076
    vsub.f64 d16, d17, d16
    vmov d17, r1, r0
    movw r0, #8699
    movw r1, #11544
    movt r0, #16393
    vmul.f64 d17, d16, d17
    movt r1, #21572
    vsub.f64 d19, d17, d16
    vmov d18, r1, r0
    mov r1, #1476395008
    vsub.f64 d17, d17, d19
    vmul.f64 d18, d16, d18
    vmov.f64 d20, d18
    vmov d19, r1, r0
    movw r0, #56983
    movt r0, #15965
    vsub.f64 d21, d16, d17
    mov r1, #1073741824
    vnmls.f64 d20, d17, d19
    vmov d22, r1, r0
    mov r0, #0
    vmla.f64 d20, d21, d19
    vmov d19, r3, r2
    vmls.f64 d20, d17, d22
    vmov d23, r0, r0
    vmla.f64 d23, d16, d19
    vmls.f64 d20, d21, d22
    vadd.f64 d16, d23, d20
    vadd.f64 d0, d18, d16
    vsub.f64 d17, d18, d0
    vadd.f64 d1, d16, d17
    bl __lasm_cos
    b .l645_9
.l645_4:
    vmov.f64 d18, #2.000000e+00
    vcmp.f64 d8, d18
    vmov.f64 d0, #1.000000e+00
    vmrs APSR_nzcv, fpscr
    ble .l645_0
    mov r0, #0
    movw r1, #0
    vmov d16, r0, r0
    movt r1, #16800
    mov r2, #33554432
    mov r0, #3
    vmov.f64 d19, d16
    vmov d17, r2, r1
.l645_10:
    vmul.f64 d20, d18, d17
    vmul.f64 d21, d0, d17
    vsub.f64 d22, d20, d18
    vsub.f64 d23, d21, d0
    vmul.f64 d24, d0, d18
    vsub.f64 d20, d20, d22
    vsub.f64 d21, d21, d23
    vmov.f64 d22, d24
    vnmls.f64 d22, d21, d20
    vsub.f64 d23, d18, d20
    vmla.f64 d22, d21, d23
    vsub.f64 d21, d0, d21
    vmla.f64 d22, d20, d21
    vmul.f64 d18, d18, d19
    vmla.f64 d18, d0, d16
    vmla.f64 d22, d21, d23
    vmov s2, r0
    add r0, r0, #1
    vadd.f64 d18, d18, d22
    vadd.f64 d0, d24, d18
    vsub.f64 d19, d24, d0
    vadd.f64 d19, d18, d19
    vcvt.f64.s32 d18, s2
    vcmp.f64 d18, d8
    vmrs APSR_nzcv, fpscr
    bmi .l645_10
    b .l645_0
.l645_7:
    mov r0, #0
    vcmp.f64 d8, #0
    vmov d9, r0, r0
    vmrs APSR_nzcv, fpscr
    vmov.f64 d0, d8
    vmov.f64 d1, d9
    bpl .l645_11
    vmov.f64 d16, #1.000000e+00
    vsub.f64 d0, d16, d8
    vmov.f64 d17, #-1.000000e+00
    vadd.f64 d17, d0, d17
    vsub.f64 d19, d17, d0
    vneg.f64 d18, d8
    vsub.f64 d17, d18, d17
    vadd.f64 d16, d19, d16
    vadd.f64 d1, d17, d16
.l645_11:
    vmov.f64 d16, #1.500000e+01
    movw r5, #0
    movt r5, #16800
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bpl .l645_12
    vmov.f64 d17, #1.000000e+00
    vmov d18, r0, r0
    mov r0, #33554432
    vmov.f64 d10, d17
    vmov.f64 d9, d18
    vmov d19, r0, r5
.l645_13:
    vmul.f64 d20, d10, d19
    vmul.f64 d21, d0, d19
    vsub.f64 d22, d20, d10
    vsub.f64 d23, d21, d0
    vmul.f64 d24, d0, d10
    vsub.f64 d21, d21, d23
    vsub.f64 d20, d20, d22
    vmov.f64 d23, d24
    vnmls.f64 d23, d21, d20
    vsub.f64 d25, d0, d21
    vmla.f64 d23, d25, d20
    vsub.f64 d20, d10, d20
    vadd.f64 d22, d0, d17
    vmla.f64 d23, d21, d20
    vsub.f64 d26, d22, d0
    vmul.f64 d28, d0, d9
    vsub.f64 d27, d22, d26
    vmla.f64 d23, d25, d20
    vmla.f64 d28, d1, d10
    vsub.f64 d21, d17, d26
    vsub.f64 d26, d0, d27
    vadd.f64 d20, d1, d18
    vadd.f64 d21, d21, d26
    vadd.f64 d20, d20, d21
    vadd.f64 d21, d28, d23
    vadd.f64 d0, d22, d20
    vadd.f64 d10, d24, d21
    vsub.f64 d22, d22, d0
    vsub.f64 d23, d24, d10
    vadd.f64 d1, d20, d22
    vadd.f64 d9, d21, d23
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bmi .l645_13
    b .l645_14
.l645_8:
    movw r0, #0
    mov r1, #33554432
    movt r0, #16800
    movw r2, #42534
    vmov d17, r1, r0
    movw r0, #8699
    movw r1, #11544
    movt r0, #16393
    vmul.f64 d17, d16, d17
    movt r1, #21572
    movw r3, #23559
    movt r2, #15521
    movt r3, #13076
    vsub.f64 d19, d17, d16
    vmov d18, r1, r0
    mov r1, #1476395008
    vsub.f64 d17, d17, d19
    vmul.f64 d18, d16, d18
    vmov.f64 d20, d18
    vmov d19, r1, r0
    movw r0, #56983
    movt r0, #15965
    vsub.f64 d21, d16, d17
    mov r1, #1073741824
    vnmls.f64 d20, d17, d19
    vmov d22, r1, r0
    mov r0, #0
    vmla.f64 d20, d21, d19
    vmov d19, r3, r2
    vmls.f64 d20, d17, d22
    vmov d23, r0, r0
    vmla.f64 d23, d16, d19
    vmls.f64 d20, d21, d22
    vadd.f64 d16, d23, d20
    vadd.f64 d0, d18, d16
    vsub.f64 d17, d18, d0
    vadd.f64 d1, d16, d17
    bl __lasm_sin
.l645_9:
    mov r0, #0
    vmov.f64 d16, #5.000000e-01
    mov r1, #0
    movw r2, :lower16:.l645_15
    movt r2, :upper16:.l645_15
    vmov d18, r0, r0
    vmul.f64 d16, d9, d16
    vcmp.f64 d8, d18
    vrintm.f64 d18, d16
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d16, d18
    vneg.f64 d17, d0
    movwmi r1, #1
    vmrs APSR_nzcv, fpscr
    movweq r0, #1
    teq r1, r0
    vseleq.f64 d16, d17, d0
    vcmp.f64 d16, #0
    vmrs APSR_nzcv, fpscr
    addmi r2, r2, #8
    vldr d0, [r2]
    b .l645_0
.l645_12:
    vmov.f64 d10, #1.000000e+00
.l645_14:
    bl __lasm_stirling
    vmov.f64 d11, #5.000000e-01
    movw r0, #5447
    movw r1, #33534
    movt r0, #16455
    movt r1, #25899
    movw r2, #40986
    movt r2, #6657
    vmov.f64 d17, d11
    vmov d16, r1, r0
    movw r0, #11842
    movw r1, #0
    movt r0, #49046
    vmla.f64 d17, d0, d16
    movt r1, #65248
    vmov d16, r1, r0
    vrintm.f64 d18, d17
    movw r0, #14831
    movw r1, #0
    vmla.f64 d0, d18, d16
    movt r0, #48538
    movt r1, #13664
    vmov d16, r1, r0
    movw r0, #15478
    movw r1, #32351
    movt r0, #48025
    vmul.f64 d16, d18, d16
    movt r1, #29440
    vadd.f64 d19, d16, d0
    vsub.f64 d20, d19, d0
    vsub.f64 d22, d19, d20
    vmov d21, r1, r0
    movw r1, #416
    vsub.f64 d16, d16, d20
    movt r1, #16170
    movw r0, #49516
    movt r0, #16214
    vmla.f64 d1, d18, d21
    vsub.f64 d18, d0, d22
    vcvtm.s32.f64 s0, d17
    vadd.f64 d16, d16, d18
    vadd.f64 d16, d1, d16
    vadd.f64 d18, d19, d16
    vmov d20, r2, r1
    movw r1, #27671
    movt r1, #5825
    vsub.f64 d19, d19, d18
    movw r2, :lower16:__lasm_exp_table
    movt r2, :upper16:__lasm_exp_table
    vmov d21, r1, r0
    movw r0, #4369
    movw r1, #4369
    vmla.f64 d21, d18, d20
    movt r0, #16257
    movt r1, #4369
    vmov d20, r1, r0
    movw r0, #21845
    movw r1, #21845
    vmla.f64 d20, d18, d21
    movt r0, #16293
    movt r1, #21845
    vmov d21, r1, r0
    movw r0, #21845
    movt r0, #16325
    vmla.f64 d21, d18, d20
    vmov d20, r1, r0
    vmla.f64 d20, d18, d21
    vmov.f64 d21, d11
    vmla.f64 d21, d18, d20
    vmul.f64 d20, d18, d18
    vadd.f64 d19, d16, d19
    vmla.f64 d19, d20, d21
    vmov r0, s0
    vadd.f64 d20, d18, d19
    vsub.f64 d18, d18, d20
    and r1, r0, #31
    vadd.f64 d18, d19, d18
    asr r4, r0, #5
    add r1, r2, r1, lsl #4
    vldr d17, [r1]
    vldr d21, [r1, #8]
    mov r1, #33554432
    vmul.f64 d22, d17, d20
    vadd.f64 d24, d17, d22
    vdiv.f64 d16, d24, d10
    vmov d23, r1, r5
    vmov.f64 d30, d22
    vmul.f64 d25, d17, d23
    vmul.f64 d26, d20, d23
    vsub.f64 d27, d25, d17
    vsub.f64 d28, d26, d20
    vmul.f64 d29, d10, d23
    vmul.f64 d23, d16, d23
    vsub.f64 d26, d26, d28
    vsub.f64 d25, d25, d27
    vsub.f64 d27, d29, d10
    vsub.f64 d28, d23, d16
    vnmls.f64 d30, d25, d26
    vmul.f64 d0, d10, d16
    vsub.f64 d27, d29, d27
    vsub.f64 d23, d23, d28
    vsub.f64 d31, d20, d26
    vmov.f64 d28, d0
    vmla.f64 d30, d25, d31
    vnmls.f64 d28, d27, d23
    vsub.f64 d25, d17, d25
    vsub.f64 d29, d10, d27
    vmla.f64 d30, d25, d26
    vmla.f64 d28, d29, d23
    vsub.f64 d19, d16, d23
    vmul.f64 d18, d17, d18
    vmla.f64 d28, d27, d19
    vmla.f64 d30, d25, d31
    vmla.f64 d18, d21, d20
    vmla.f64 d28, d29, d19
    vsub.f64 d17, d17, d24
    vadd.f64 d20, d21, d30
    vadd.f64 d17, d22, d17
    vadd.f64 d18, d18, d20
    vsub.f64 d19, d24, d0
    vadd.f64 d17, d17, d18
    vsub.f64 d18, d19, d28
    vadd.f64 d17, d17, d18
    vmls.f64 d17, d9, d16
    vcmp.f64 d8, #0
    vdiv.f64 d17, d17, d10
    vadd.f64 d9, d16, d17
    vmrs APSR_nzcv, fpscr
    ble .l645_16
    vmov.f64 d0, d9
    mov r0, r4
    b .l645_17
.l645_16:
    vsub.f64 d16, d16, d9
    vmov.f64 d0, d8
    vadd.f64 d12, d17, d16
    bl rint
    vsub.f64 d8, d8, d0
    movw r6, #8699
    movw r7, #11544
    movw r8, #42534
    movw r9, #23559
    movt r6, #16393
    movt r7, #21572
    movt r8, #15521
    movt r9, #13076
    vmov.f64 d17, #2.500000e-01
    vabs.f64 d16, d8
    vcmp.f64 d16, d17
    vmov.f64 d10, d0
    vmrs APSR_nzcv, fpscr
    ble .l645_18
    vsub.f64 d16, d11, d16
    mov r0, #33554432
    mov r1, #1073741824
    vmov d17, r0, r5
    mov r0, #1476395008
    vmov d18, r7, r6
    vmul.f64 d17, d16, d17
    vsub.f64 d19, d17, d16
    vmul.f64 d18, d16, d18
    vsub.f64 d17, d17, d19
    vmov.f64 d20, d18
    vmov d19, r0, r6
    movw r0, #56983
    movt r0, #15965
    vsub.f64 d21, d16, d17
    vnmls.f64 d20, d17, d19
    vmov d22, r1, r0
    mov r0, #0
    vmla.f64 d20, d21, d19
    vmov d19, r9, r8
    vmls.f64 d20, d17, d22
    vmov d23, r0, r0
    vmla.f64 d23, d16, d19
    vmls.f64 d20, d21, d22
    vadd.f64 d16, d23, d20
    vadd.f64 d0, d18, d16
    vsub.f64 d17, d18, d0
    vadd.f64 d1, d16, d17
    bl __lasm_cos
    b .l645_19
.l645_18:
    mov r0, #33554432
    vmov d18, r7, r6
    vmov d17, r0, r5
    mov r0, #1476395008
    vmul.f64 d18, d16, d18
    mov r1, #1073741824
    vmul.f64 d17, d16, d17
    vsub.f64 d19, d17, d16
    vsub.f64 d17, d17, d19
    vmov.f64 d20, d18
    vmov d19, r0, r6
    movw r0, #56983
    movt r0, #15965
    vsub.f64 d21, d16, d17
    vnmls.f64 d20, d17, d19
    vmov d22, r1, r0
    mov r0, #0
    vmla.f64 d20, d21, d19
    vmov d19, r9, r8
    vmls.f64 d20, d17, d22
    vmov d23, r0, r0
    vmla.f64 d23, d16, d19
    vmls.f64 d20, d21, d22
    vadd.f64 d16, d23, d20
    vadd.f64 d0, d18, d16
    vsub.f64 d17, d18, d0
    vadd.f64 d1, d16, d17
    bl __lasm_sin
.l645_19:
    mov r0, #0
    vmul.f64 d16, d10, d11
    mov r1, #33554432
    vmov d18, r0, r0
    vrintm.f64 d20, d16
    vmov d19, r1, r5
    mov r1, #0
    vcmp.f64 d8, d18
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d16, d20
    vneg.f64 d17, d0
    movwmi r1, #1
    vmrs APSR_nzcv, fpscr
    movweq r0, #1
    teq r1, r0
    vseleq.f64 d16, d17, d0
    vmul.f64 d17, d9, d19
    rsb r0, r4, #0
    vmul.f64 d20, d16, d19
    vsub.f64 d21, d17, d9
    vsub.f64 d22, d20, d16
    vmul.f64 d23, d9, d16
    vsub.f64 d20, d20, d22
    vsub.f64 d17, d17, d21
    vmov.f64 d21, d23
    vnmls.f64 d21, d17, d20
    vsub.f64 d22, d16, d20
    vmla.f64 d21, d17, d22
    vsub.f64 d17, d9, d17
    vmla.f64 d21, d17, d20
    vmul.f64 d16, d12, d16
    vmla.f64 d16, d9, d18
    vmla.f64 d21, d17, d22
    vmov d18, r7, r6
    vadd.f64 d16, d16, d21
    vadd.f64 d17, d23, d16
    vdiv.f64 d20, d18, d17
    vmul.f64 d21, d17, d19
    vmul.f64 d19, d20, d19
    vsub.f64 d22, d21, d17
    vsub.f64 d24, d19, d20
    vmul.f64 d25, d17, d20
    vsub.f64 d21, d21, d22
    vsub.f64 d19, d19, d24
    vmov.f64 d22, d25
    vnmls.f64 d22, d21, d19
    vsub.f64 d24, d17, d21
    vmla.f64 d22, d19, d24
    vsub.f64 d19, d20, d19
    vmla.f64 d22, d21, d19
    vmla.f64 d22, d24, d19
    vsub.f64 d18, d18, d25
    vsub.f64 d19, d23, d17
    vsub.f64 d18, d18, d22
    vmov d21, r9, r8
    vadd.f64 d16, d16, d19
    vadd.f64 d18, d18, d21
    vmls.f64 d18, d20, d16
    vdiv.f64 d16, d18, d17
    vadd.f64 d0, d20, d16
.l645_17:
    vpop {d8, d9, d10, d11, d12}
    pop {r4, r5, r6, r7, r8, r9, r11, lr}
    b scalbn
    .section .rodata
    .balign 8
.l645_15:
    .long 0, 0, 0, 2147483648
    .balign 4

tgamma.soft:
    push {r4, r5, r6, r7, r8, r9, r11, lr}
    vpush {d8, d9, d10, d11, d12}
    sub sp, sp, #24
    mov r5, r0
    movw r0, #0
    mov r4, r1
    vmov d8, r5, r1
    movt r0, #32752
    mov r1, #0
    vmov d16, r1, r0
    vcmp.f64 d8, d16
    vmov.f64 d16, d8
    vmrs APSR_nzcv, fpscr
    beq .l646_0
    bvs .l646_0
    b .l646_1
.l646_1:
    movw r2, #0
    vabs.f64 d17, d8
    movt r2, #15504
    vmov d16, r1, r2
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bpl .l646_2
    vmov.f64 d16, #1.000000e+00
    vdiv.f64 d16, d16, d8
    b .l646_0
.l646_2:
    vmov.f64 d16, #2.500000e+01
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    bpl .l646_3
    vrintm.f64 d16, d8
    vcmp.f64 d16, d8
    vmrs APSR_nzcv, fpscr
    bne .l646_3
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    bpl .l646_4
    movw r0, #0
    movt r0, #32760
    b .l646_5
.l646_3:
    movw r2, #32768
    movt r2, #16485
    vmov d16, r1, r2
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    ble .l646_6
.l646_5:
    vmov d16, r1, r0
.l646_0:
    vmov r0, r1, d16
    add sp, sp, #24
    vpop {d8, d9, d10, d11, d12}
    pop {r4, r5, r6, r7, r8, r9, r11, pc}
.l646_6:
    movw r0, #0
    movt r0, #49255
    vmov d16, r1, r0
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    bpl .l646_7
    mov r0, r5
    mov r1, r4
    bl rint
    vmov d9, r0, r1
    vmov.f64 d17, #2.500000e-01
    vsub.f64 d8, d8, d9
    vabs.f64 d16, d8
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    ble .l646_8
    vmov.f64 d17, #5.000000e-01
    movw r0, #0
    movt r0, #16800
    mov r1, #33554432
    movw r2, #42534
    movw r3, #23559
    movt r2, #15521
    movt r3, #13076
    vsub.f64 d16, d17, d16
    vmov d17, r1, r0
    movw r0, #8699
    movw r1, #11544
    movt r0, #16393
    vmul.f64 d17, d16, d17
    movt r1, #21572
    vsub.f64 d19, d17, d16
    vmov d18, r1, r0
    mov r1, #1476395008
    vsub.f64 d17, d17, d19
    vmul.f64 d18, d16, d18
    vmov.f64 d20, d18
    vmov d19, r1, r0
    movw r0, #56983
    movt r0, #15965
    vsub.f64 d21, d16, d17
    mov r1, #1073741824
    vnmls.f64 d20, d17, d19
    vmov d22, r1, r0
    mov r0, #0
    vmla.f64 d20, d21, d19
    vmov d19, r3, r2
    vmls.f64 d20, d17, d22
    vmov d23, r0, r0
    vmla.f64 d23, d16, d19
    vmls.f64 d20, d21, d22
    vadd.f64 d16, d23, d20
    vadd.f64 d17, d18, d16
    vsub.f64 d18, d18, d17
    vadd.f64 d16, d16, d18
    vmov r0, r1, d17
    vmov r2, r3, d16
    bl __lasm_cos
    b .l646_9
.l646_4:
    vmov.f64 d19, #2.000000e+00
    vcmp.f64 d8, d19
    vmov.f64 d16, #1.000000e+00
    vmrs APSR_nzcv, fpscr
    ble .l646_0
    mov r0, #0
    movw r1, #0
    vmov d17, r0, r0
    movt r1, #16800
    mov r2, #33554432
    mov r0, #3
    vmov.f64 d20, d17
    vmov d18, r2, r1
.l646_10:
    vmul.f64 d21, d19, d18
    vmul.f64 d22, d16, d18
    vsub.f64 d23, d21, d19
    vsub.f64 d24, d22, d16
    vmul.f64 d25, d16, d19
    vsub.f64 d21, d21, d23
    vsub.f64 d22, d22, d24
    vmov.f64 d23, d25
    vnmls.f64 d23, d22, d21
    vsub.f64 d24, d19, d21
    vmla.f64 d23, d22, d24
    vsub.f64 d22, d16, d22
    vmla.f64 d23, d21, d22
    vmul.f64 d19, d19, d20
    vmla.f64 d19, d16, d17
    vmla.f64 d23, d22, d24
    vmov s0, r0
    add r0, r0, #1
    vadd.f64 d19, d19, d23
    vadd.f64 d16, d25, d19
    vsub.f64 d20, d25, d16
    vadd.f64 d20, d19, d20
    vcvt.f64.s32 d19, s0
    vcmp.f64 d19, d8
    vmrs APSR_nzcv, fpscr
    bmi .l646_10
    b .l646_0
.l646_7:
    mov r0, #0
    vcmp.f64 d8, #0
    vmov d10, r0, r0
    vmrs APSR_nzcv, fpscr
    vmov.f64 d16, d8
    vmov.f64 d17, d10
    bpl .l646_11
    vmov.f64 d17, #1.000000e+00
    vsub.f64 d16, d17, d8
    vmov.f64 d18, #-1.000000e+00
    vadd.f64 d18, d16, d18
    vsub.f64 d20, d18, d16
    vneg.f64 d19, d8
    vsub.f64 d18, d19, d18
    vadd.f64 d17, d20, d17
    vadd.f64 d17, d18, d17
.l646_11:
    vmov.f64 d18, #1.500000e+01
    movw r7, #0
    movt r7, #16800
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bpl .l646_12
    vmov.f64 d19, #1.000000e+00
    vmov d20, r0, r0
    mov r0, #33554432
    vmov.f64 d11, d19
    vmov.f64 d10, d20
    vmov d21, r0, r7
.l646_13:
    vmul.f64 d22, d16, d21
    vmul.f64 d23, d11, d21
    vsub.f64 d24, d22, d16
    vsub.f64 d25, d23, d11
    vmul.f64 d26, d11, d16
    vsub.f64 d22, d22, d24
    vsub.f64 d23, d23, d25
    vmov.f64 d25, d26
    vnmls.f64 d25, d23, d22
    vsub.f64 d27, d16, d22
    vmla.f64 d25, d23, d27
    vsub.f64 d23, d11, d23
    vadd.f64 d24, d16, d19
    vmla.f64 d25, d23, d22
    vsub.f64 d28, d24, d16
    vmul.f64 d30, d11, d17
    vsub.f64 d29, d24, d28
    vmla.f64 d30, d10, d16
    vmla.f64 d25, d23, d27
    vsub.f64 d22, d19, d28
    vsub.f64 d28, d16, d29
    vadd.f64 d16, d17, d20
    vadd.f64 d17, d22, d28
    vadd.f64 d17, d16, d17
    vadd.f64 d22, d30, d25
    vadd.f64 d16, d24, d17
    vadd.f64 d11, d26, d22
    vsub.f64 d23, d24, d16
    vsub.f64 d24, d26, d11
    vadd.f64 d17, d17, d23
    vadd.f64 d10, d22, d24
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bmi .l646_13
    b .l646_14
.l646_8:
    movw r0, #0
    mov r1, #33554432
    movt r0, #16800
    movw r2, #42534
    vmov d17, r1, r0
    movw r0, #8699
    movw r1, #11544
    movt r0, #16393
    vmul.f64 d17, d16, d17
    movt r1, #21572
    movw r3, #23559
    movt r2, #15521
    movt r3, #13076
    vsub.f64 d19, d17, d16
    vmov d18, r1, r0
    mov r1, #1476395008
    vsub.f64 d17, d17, d19
    vmul.f64 d18, d16, d18
    vmov.f64 d20, d18
    vmov d19, r1, r0
    movw r0, #56983
    movt r0, #15965
    vsub.f64 d21, d16, d17
    mov r1, #1073741824
    vnmls.f64 d20, d17, d19
    vmov d22, r1, r0
    mov r0, #0
    vmla.f64 d20, d21, d19
    vmov d19, r3, r2
    vmls.f64 d20, d17, d22
    vmov d23, r0, r0
    vmla.f64 d23, d16, d19
    vmls.f64 d20, d21, d22
    vadd.f64 d16, d23, d20
    vadd.f64 d17, d18, d16
    vsub.f64 d18, d18, d17
    vadd.f64 d16, d16, d18
    vmov r0, r1, d17
    vmov r2, r3, d16
    bl __lasm_sin
.l646_9:
    vmov d16, r0, r1
    mov r0, #0
    vmov d19, r0, r0
    mov r1, #0
    vmov.f64 d17, #5.000000e-01
    movw r2, :lower16:.l646_15
    movt r2, :upper16:.l646_15
    vcmp.f64 d8, d19
    vmrs APSR_nzcv, fpscr
    vmul.f64 d17, d9, d17
    vrintm.f64 d19, d17
    vneg.f64 d18, d16
    vcmp.f64 d17, d19
    movwmi r1, #1
    vmrs APSR_nzcv, fpscr
    movweq r0, #1
    teq r1, r0
    vseleq.f64 d16, d18, d16
    vcmp.f64 d16, #0
    vmrs APSR_nzcv, fpscr
    addmi r2, r2, #8
    vldr d16, [r2]
    b .l646_0
.l646_12:
    vmov.f64 d11, #1.000000e+00
.l646_14:
    vmov r0, r1, d17
    vmov r2, r3, d16
    strd r0, r1, [sp]
    add r0, sp, #8
    bl __lasm_stirling
    vmov.f64 d9, #5.000000e-01
    movw r0, #5447
    movw r1, #33534
    movt r0, #16455
    movt r1, #25899
    movw r2, #40986
    movt r2, #6657
    vmov.f64 d19, d9
    vmov d16, r1, r0
    vldr d17, [sp, #8]
    movw r0, #11842
    movw r1, #0
    vmla.f64 d19, d17, d16
    movt r0, #49046
    movt r1, #65248
    vmov d16, r1, r0
    vrintm.f64 d20, d19
    movw r0, #14831
    movw r1, #0
    vmla.f64 d17, d20, d16
    movt r0, #48538
    movt r1, #13664
    vcvtm.s32.f64 s0, d19
    vmov d16, r1, r0
    movw r0, #15478
    movw r1, #32351
    movt r0, #48025
    vmul.f64 d16, d20, d16
    movt r1, #29440
    vadd.f64 d21, d16, d17
    vsub.f64 d22, d21, d17
    vsub.f64 d24, d21, d22
    vmov d23, r1, r0
    vldr d18, [sp, #16]
    vsub.f64 d16, d16, d22
    movw r1, #416
    movt r1, #16170
    movw r0, #49516
    movt r0, #16214
    vmla.f64 d18, d20, d23
    vsub.f64 d17, d17, d24
    vadd.f64 d16, d16, d17
    vadd.f64 d16, d18, d16
    vadd.f64 d17, d21, d16
    vmov d18, r2, r1
    movw r1, #27671
    movt r1, #5825
    movw r2, :lower16:__lasm_exp_table
    vmov d20, r1, r0
    movw r0, #4369
    movw r1, #4369
    vmla.f64 d20, d17, d18
    movt r0, #16257
    movt r1, #4369
    movt r2, :upper16:__lasm_exp_table
    vmov d18, r1, r0
    movw r0, #21845
    movw r1, #21845
    vmla.f64 d18, d17, d20
    movt r0, #16293
    movt r1, #21845
    vmov d20, r1, r0
    movw r0, #21845
    movt r0, #16325
    vmla.f64 d20, d17, d18
    vmov d18, r1, r0
    vmla.f64 d18, d17, d20
    vmov.f64 d20, d9
    vmla.f64 d20, d17, d18
    vsub.f64 d18, d21, d17
    vmul.f64 d21, d17, d17
    vadd.f64 d18, d16, d18
    vmla.f64 d18, d21, d20
    vmov r0, s0
    vadd.f64 d20, d17, d18
    vsub.f64 d17, d17, d20
    and r1, r0, #31
    vadd.f64 d17, d18, d17
    asr r6, r0, #5
    add r1, r2, r1, lsl #4
    vldr d19, [r1]
    vldr d21, [r1, #8]
    mov r1, #33554432
    vmul.f64 d22, d19, d20
    vadd.f64 d24, d19, d22
    vdiv.f64 d16, d24, d11
    vmov d23, r1, r7
    vmov.f64 d30, d22
    vmul.f64 d25, d19, d23
    vmul.f64 d26, d20, d23
    vsub.f64 d27, d25, d19
    vsub.f64 d28, d26, d20
    vmul.f64 d29, d11, d23
    vmul.f64 d23, d16, d23
    vsub.f64 d26, d26, d28
    vsub.f64 d25, d25, d27
    vsub.f64 d27, d29, d11
    vsub.f64 d28, d23, d16
    vnmls.f64 d30, d25, d26
    vmul.f64 d0, d11, d16
    vsub.f64 d27, d29, d27
    vsub.f64 d23, d23, d28
    vsub.f64 d31, d20, d26
    vmov.f64 d28, d0
    vmla.f64 d30, d25, d31
    vnmls.f64 d28, d27, d23
    vsub.f64 d25, d19, d25
    vsub.f64 d29, d11, d27
    vmla.f64 d30, d25, d26
    vmla.f64 d28, d29, d23
    vsub.f64 d18, d16, d23
    vmul.f64 d17, d19, d17
    vmla.f64 d28, d27, d18
    vmla.f64 d30, d25, d31
    vmla.f64 d17, d21, d20
    vmla.f64 d28, d29, d18
    vsub.f64 d19, d19, d24
    vadd.f64 d20, d21, d30
    vadd.f64 d18, d22, d19
    vadd.f64 d17, d17, d20
    vsub.f64 d19, d24, d0
    vadd.f64 d17, d18, d17
    vsub.f64 d18, d19, d28
    vadd.f64 d17, d17, d18
    vmls.f64 d17, d10, d16
    vcmp.f64 d8, #0
    vdiv.f64 d17, d17, d11
    vadd.f64 d10, d16, d17
    vmrs APSR_nzcv, fpscr
    ble .l646_16
    vmov r0, r1, d10
    mov r2, r6
    b .l646_17
.l646_16:
    vsub.f64 d16, d16, d10
    mov r0, r5
    mov r1, r4
    vadd.f64 d11, d17, d16
    bl rint
    vmov d12, r0, r1
    movw r4, #8699
    vmov.f64 d17, #2.500000e-01
    movw r5, #11544
    movw r8, #42534
    movw r9, #23559
    movt r4, #16393
    movt r5, #21572
    movt r8, #15521
    movt r9, #13076
    vsub.f64 d8, d8, d12
    vabs.f64 d16, d8
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    ble .l646_18
    vsub.f64 d16, d9, d16
    mov r0, #33554432
    mov r1, #1073741824
    vmov d17, r0, r7
    mov r0, #1476395008
    vmov d18, r5, r4
    vmul.f64 d17, d16, d17
    vsub.f64 d19, d17, d16
    vmul.f64 d18, d16, d18
    vsub.f64 d17, d17, d19
    vmov.f64 d20, d18
    vmov d19, r0, r4
    movw r0, #56983
    movt r0, #15965
    vsub.f64 d21, d16, d17
    vnmls.f64 d20, d17, d19
    vmov d22, r1, r0
    mov r0, #0
    vmla.f64 d20, d21, d19
    vmov d19, r9, r8
    vmls.f64 d20, d17, d22
    vmov d23, r0, r0
    vmla.f64 d23, d16, d19
    vmls.f64 d20, d21, d22
    vadd.f64 d16, d23, d20
    vadd.f64 d17, d18, d16
    vsub.f64 d18, d18, d17
    vadd.f64 d16, d16, d18
    vmov r0, r1, d17
    vmov r2, r3, d16
    bl __lasm_cos
    b .l646_19
.l646_18:
    mov r0, #33554432
    vmov d18, r5, r4
    vmov d17, r0, r7
    mov r0, #1476395008
    vmul.f64 d18, d16, d18
    mov r1, #1073741824
    vmul.f64 d17, d16, d17
    vsub.f64 d19, d17, d16
    vsub.f64 d17, d17, d19
    vmov.f64 d20, d18
    vmov d19, r0, r4
    movw r0, #56983
    movt r0, #15965
    vsub.f64 d21, d16, d17
    vnmls.f64 d20, d17, d19
    vmov d22, r1, r0
    mov r0, #0
    vmla.f64 d20, d21, d19
    vmov d19, r9, r8
    vmls.f64 d20, d17, d22
    vmov d23, r0, r0
    vmla.f64 d23, d16, d19
    vmls.f64 d20, d21, d22
    vadd.f64 d16, d23, d20
    vadd.f64 d17, d18, d16
    vsub.f64 d18, d18, d17
    vadd.f64 d16, d16, d18
    vmov r0, r1, d17
    vmov r2, r3, d16
    bl __lasm_sin
.l646_19:
    vmov d16, r0, r1
    mov r0, #0
    vmov d19, r0, r0
    mov r1, #33554432
    vmul.f64 d17, d12, d9
    rsb r2, r6, #0
    vcmp.f64 d8, d19
    vrintm.f64 d21, d17
    vmrs APSR_nzcv, fpscr
    vmov d20, r1, r7
    vcmp.f64 d17, d21
    mov r1, #0
    vneg.f64 d18, d16
    vmul.f64 d17, d10, d20
    movwmi r1, #1
    vmrs APSR_nzcv, fpscr
    vsub.f64 d21, d17, d10
    vsub.f64 d17, d17, d21
    movweq r0, #1
    teq r1, r0
    vseleq.f64 d16, d18, d16
    vmul.f64 d18, d16, d20
    vsub.f64 d22, d18, d16
    vmul.f64 d23, d10, d16
    vsub.f64 d18, d18, d22
    vmov.f64 d21, d23
    vnmls.f64 d21, d17, d18
    vsub.f64 d22, d16, d18
    vmla.f64 d21, d17, d22
    vsub.f64 d17, d10, d17
    vmla.f64 d21, d17, d18
    vmul.f64 d16, d11, d16
    vmla.f64 d16, d10, d19
    vmla.f64 d21, d17, d22
    vmov d18, r5, r4
    vadd.f64 d16, d16, d21
    vadd.f64 d17, d23, d16
    vdiv.f64 d19, d18, d17
    vmul.f64 d21, d17, d20
    vmul.f64 d20, d19, d20
    vsub.f64 d22, d21, d17
    vsub.f64 d24, d20, d19
    vmul.f64 d25, d17, d19
    vsub.f64 d21, d21, d22
    vsub.f64 d20, d20, d24
    vmov.f64 d22, d25
    vnmls.f64 d22, d21, d20
    vsub.f64 d24, d17, d21
    vmla.f64 d22, d20, d24
    vsub.f64 d20, d19, d20
    vmla.f64 d22, d21, d20
    vmla.f64 d22, d24, d20
    vsub.f64 d18, d18, d25
    vsub.f64 d20, d23, d17
    vsub.f64 d18, d18, d22
    vmov d21, r9, r8
    vadd.f64 d16, d16, d20
    vadd.f64 d18, d18, d21
    vmls.f64 d18, d19, d16
    vdiv.f64 d16, d18, d17
    vadd.f64 d16, d19, d16
    vmov r0, r1, d16
.l646_17:
    bl scalbn
    vmov d16, r0, r1
    b .l646_0
    .section .rodata
    .balign 8
.l646_15:
    .long 0, 0, 0, 2147483648
    .balign 4

lgamma_r:
    push {r4, r5, r6, r7, r8, r9, r11, lr}
    vpush {d8, d9, d10, d11, d12, d13}
    vmov.f64 d8, d0
    mov r4, r0
    mvn r1, #0
    vcmp.f64 d8, #0
    vabs.f64 d0, d0
    vmrs APSR_nzcv, fpscr
    bmi .l647_0
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    bne .l647_1
    vmov r0, r2, d8
    mov r1, #1
    cmp r2, #0
    mvnmi r1, #0
    b .l647_0
.l647_1:
    mov r1, #1
.l647_0:
    movw r0, #0
    mov r2, #0
    movt r0, #32752
    str r1, [r4]
    vmov d16, r2, r0
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bmi .l647_2
    bgt .l647_2
    b .l647_3
.l647_2:
    movw r1, #0
    movt r1, #15504
    vmov d16, r2, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bpl .l647_4
    vcmp.f64 d8, #0
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    bne .l647_5
    vmov d9, r1, r0
    b .l647_6
.l647_3:
    vmul.f64 d9, d8, d8
    b .l647_6
.l647_4:
    movw r2, #0
    mov r1, #0
    movt r2, #17328
    vmov d16, r1, r2
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    ble .l647_7
    vmov r0, r2, d8
    movw r7, #0
    movt r7, #32736
    mvn r6, #0
    bic r3, r2, #-2147483648
    sub r3, r3, #1048576
    cmp r3, r7
    mov r3, #0
    movwlo r3, #1
    cmn r2, #1
    mov r7, #0
    movwgt r7, #1
    subs r0, r0, #1
    and r3, r3, r7
    movw r7, #65535
    sbc r2, r2, #0
    subs r0, r0, r6
    movt r7, #15
    sbcs r0, r2, r7
    movwlo r1, #1
    orrs r0, r1, r3
    beq .l647_8
    vmov.f64 d0, d8
    mov r0, #0
    vmov d1, r0, r0
    bl __lasm_log
    b .l647_9
.l647_7:
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    bpl .l647_10
    vrintm.f64 d16, d8
    vcmp.f64 d16, d8
    vmrs APSR_nzcv, fpscr
    bne .l647_11
    mov r1, #1
    mov r2, #0
    vmov d9, r2, r0
    str r1, [r4]
    b .l647_6
.l647_5:
    vmov r0, r2, d8
    movw r7, #65535
    movt r7, #32735
    mvn r6, #1
    bic r2, r2, #-2147483648
    sub r3, r2, #1048576
    cmp r3, r7
    mov r3, #0
    movwhi r3, #1
    subs r0, r0, #1
    movw r7, #65535
    sbc r2, r2, #0
    subs r0, r6, r0
    movt r7, #15
    sbcs r0, r7, r2
    movwlo r1, #1
    tst r1, r3
    bne .l647_12
    mov r0, #0
    vmov d1, r0, r0
    bl __lasm_log
.l647_12:
    vneg.f64 d9, d0
    b .l647_6
.l647_8:
    vcmp.f64 d8, #0
    movw r0, #0
    movt r0, #32760
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov d16, r1, r0
    vmov.f64 d17, d8
    movw r0, #0
    movt r0, #65520
    vmovmi.f64 d17, d16
    vmov d16, r1, r0
    vseleq.f64 d0, d16, d17
.l647_9:
    vmov.f64 d16, #-1.000000e+00
    vadd.f64 d16, d0, d16
    vmul.f64 d9, d16, d8
    b .l647_6
.l647_10:
    vmov.f64 d18, #1.500000e+00
    movw r1, #0
    movt r1, #16224
    mov r0, #0
    vcmp.f64 d18, d8
    vmrs APSR_nzcv, fpscr
    vmov d19, r0, r1
    vmov.f64 d17, #-2.000000e+00
    vmov.f64 d16, #-1.000000e+00
    vselgt.f64 d17, d16, d17
    vadd.f64 d17, d17, d8
    vabs.f64 d20, d17
    vcmp.f64 d20, d19
    vmrs APSR_nzcv, fpscr
    bpl .l647_13
    movw r1, #0
    mov r2, #33554432
    movt r1, #16800
    movw r3, #46092
    vmov d19, r2, r1
    movw r1, #30860
    movw r2, #46617
    movt r1, #16354
    vmul.f64 d20, d17, d19
    movt r2, #64623
    movw r7, #49926
    movt r3, #16325
    movt r7, #45312
    vsub.f64 d21, d20, d17
    vmov d19, r2, r1
    movw r2, #30861
    vsub.f64 d21, d20, d21
    movt r2, #16354
    movw r1, #35740
    movt r1, #49098
    vmul.f64 d22, d17, d19
    vmov.f64 d20, d22
    vmov d24, r0, r2
    movw r0, #24905
    movt r0, #6058
    vmov d23, r7, r3
    vnmls.f64 d20, d21, d24
    mov r2, #939524096
    vmov d25, r0, r1
    movw r1, #33359
    vmla.f64 d25, d17, d23
    movt r1, #15932
    movw r0, #20786
    movt r0, #16337
    vmov d23, r2, r1
    movw r1, #55368
    movt r1, #10951
    movw r2, #2003
    vmls.f64 d20, d21, d23
    movt r2, #25171
    vsub.f64 d21, d17, d21
    vmov d26, r1, r0
    movw r0, #42197
    vmla.f64 d20, d21, d24
    movw r1, #45783
    movt r0, #49113
    movt r1, #23530
    vmla.f64 d26, d17, d25
    vmov d25, r1, r0
    movw r1, #20902
    vmla.f64 d25, d17, d26
    movt r1, #16362
    movw r0, #52112
    movt r0, #48214
    vmls.f64 d20, d21, d23
    vmov d21, r2, r1
    movw r1, #49067
    movt r1, #28703
    vmla.f64 d21, d17, d25
    vmov d23, r1, r0
    vcmp.f64 d8, d18
    vmla.f64 d20, d17, d23
    vmul.f64 d23, d17, d17
    vnmls.f64 d20, d23, d21
    vmrs APSR_nzcv, fpscr
    vsub.f64 d9, d20, d22
    bmi .l647_6
    vcmp.f64 d17, #0
    vmrs APSR_nzcv, fpscr
    bne .l647_14
    mov r0, #0
    vmov d9, r0, r0
    b .l647_6
.l647_13:
    vmov.f64 d13, #1.500000e+01
    vcmp.f64 d8, d13
    vmrs APSR_nzcv, fpscr
    bpl .l647_15
    vmov.f64 d16, #1.000000e+00
    mov r1, #33554432
    vmov d17, r0, r0
    movw r0, #0
    vmov.f64 d10, d16
    movt r0, #16800
    vmov.f64 d11, d17
    vmov.f64 d0, d8
    vmov.f64 d1, d17
    vmov d18, r1, r0
.l647_16:
    vmul.f64 d19, d10, d18
    vmul.f64 d20, d0, d18
    vsub.f64 d21, d19, d10
    vsub.f64 d22, d20, d0
    vmul.f64 d23, d0, d10
    vsub.f64 d20, d20, d22
    vsub.f64 d19, d19, d21
    vmov.f64 d22, d23
    vnmls.f64 d22, d20, d19
    vsub.f64 d24, d0, d20
    vmla.f64 d22, d19, d24
    vsub.f64 d19, d10, d19
    vadd.f64 d21, d0, d16
    vmla.f64 d22, d20, d19
    vsub.f64 d25, d21, d0
    vmul.f64 d27, d0, d11
    vsub.f64 d26, d21, d25
    vmla.f64 d22, d24, d19
    vmla.f64 d27, d1, d10
    vsub.f64 d20, d16, d25
    vsub.f64 d25, d0, d26
    vadd.f64 d19, d1, d17
    vadd.f64 d20, d20, d25
    vadd.f64 d19, d19, d20
    vadd.f64 d20, d27, d22
    vadd.f64 d0, d21, d19
    vadd.f64 d10, d23, d20
    vsub.f64 d21, d21, d0
    vsub.f64 d22, d23, d10
    vadd.f64 d1, d19, d21
    vadd.f64 d11, d20, d22
    vcmp.f64 d0, d13
    vmrs APSR_nzcv, fpscr
    bmi .l647_16
    b .l647_17
.l647_11:
    vmov.f64 d0, d8
    bl rint
    vsub.f64 d10, d8, d0
    movw r5, #8699
    movw r6, #11544
    movw r8, #42534
    movw r9, #56983
    movw r7, #23559
    movt r5, #16393
    movt r6, #21572
    movt r8, #15521
    movt r9, #15965
    movt r7, #13076
    vmov.f64 d17, #2.500000e-01
    vabs.f64 d16, d10
    vcmp.f64 d16, d17
    vmov.f64 d9, d0
    vmov.f64 d11, #5.000000e-01
    vmrs APSR_nzcv, fpscr
    ble .l647_18
    vsub.f64 d16, d11, d16
    movw r0, #0
    movt r0, #16800
    mov r1, #33554432
    vmov d17, r1, r0
    mov r0, #1476395008
    vmov d18, r6, r5
    vmul.f64 d17, d16, d17
    vsub.f64 d19, d17, d16
    vmul.f64 d18, d16, d18
    vsub.f64 d17, d17, d19
    vmov.f64 d20, d18
    vmov d19, r0, r5
    mov r0, #1073741824
    vmov d22, r0, r9
    mov r0, #0
    vnmls.f64 d20, d17, d19
    vsub.f64 d21, d16, d17
    vmla.f64 d20, d21, d19
    vmov d19, r7, r8
    vmls.f64 d20, d17, d22
    vmov d23, r0, r0
    vmla.f64 d23, d16, d19
    vmls.f64 d20, d21, d22
    vadd.f64 d16, d23, d20
    vadd.f64 d0, d18, d16
    vsub.f64 d17, d18, d0
    vadd.f64 d1, d16, d17
    bl __lasm_cos
    b .l647_19
.l647_15:
    vmov d1, r0, r0
    vmov.f64 d10, #1.000000e+00
    vmov.f64 d0, d8
    vmov.f64 d11, d1
.l647_17:
    bl __lasm_stirling
    vcmp.f64 d8, d13
    vmov.f64 d9, d0
    vmrs APSR_nzcv, fpscr
    bge .l647_6
    vmov.f64 d12, d1
    vmov.f64 d0, d10
    vmov.f64 d1, d11
    bl __lasm_log
    vsub.f64 d16, d9, d0
    vsub.f64 d17, d16, d9
    vsub.f64 d19, d16, d17
    vneg.f64 d18, d0
    vsub.f64 d17, d18, d17
    vsub.f64 d18, d9, d19
    vsub.f64 d19, d12, d1
    b .l647_20
.l647_18:
    movw r0, #0
    mov r1, #33554432
    movt r0, #16800
    vmov d18, r6, r5
    vmov d17, r1, r0
    mov r0, #1476395008
    vmul.f64 d18, d16, d18
    vmul.f64 d17, d16, d17
    vsub.f64 d19, d17, d16
    vsub.f64 d17, d17, d19
    vmov.f64 d20, d18
    vmov d19, r0, r5
    mov r0, #1073741824
    vmov d22, r0, r9
    mov r0, #0
    vnmls.f64 d20, d17, d19
    vsub.f64 d21, d16, d17
    vmla.f64 d20, d21, d19
    vmov d19, r7, r8
    vmls.f64 d20, d17, d22
    vmov d23, r0, r0
    vmla.f64 d23, d16, d19
    vmls.f64 d20, d21, d22
    vadd.f64 d16, d23, d20
    vadd.f64 d0, d18, d16
    vsub.f64 d17, d18, d0
    vadd.f64 d1, d16, d17
    bl __lasm_sin
.l647_19:
    vmov.f64 d17, #1.000000e+00
    mov r0, #0
    mov r1, #0
    mov r2, #0
    vmov.f64 d16, d0
    vsub.f64 d0, d17, d8
    vmov.f64 d18, #-1.000000e+00
    vadd.f64 d18, d0, d18
    vneg.f64 d19, d8
    vsub.f64 d20, d18, d0
    vsub.f64 d18, d19, d18
    vmov d19, r0, r0
    vmul.f64 d21, d9, d11
    vcmp.f64 d10, d19
    vmrs APSR_nzcv, fpscr
    vadd.f64 d20, d20, d17
    vadd.f64 d1, d18, d20
    vrintm.f64 d20, d21
    vcmp.f64 d21, d20
    movwmi r1, #1
    vmrs APSR_nzcv, fpscr
    vneg.f64 d22, d16
    vmov.f64 d18, #1.500000e+01
    movweq r2, #1
    teq r1, r2
    vseleq.f64 d20, d22, d16
    mov r1, #1
    vcmp.f64 d20, #0
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d0, d18
    mvnmi r1, #0
    vmrs APSR_nzcv, fpscr
    str r1, [r4]
    bpl .l647_21
    vmov.f64 d19, #1.000000e+00
    movw r1, #0
    movt r1, #16800
    mov r2, #33554432
    vmov d20, r0, r0
    vmov.f64 d17, d19
    vmov.f64 d22, d20
    vmov d21, r2, r1
.l647_22:
    vmul.f64 d23, d17, d21
    vmul.f64 d24, d0, d21
    vsub.f64 d25, d23, d17
    vsub.f64 d26, d24, d0
    vmul.f64 d27, d0, d17
    vsub.f64 d24, d24, d26
    vsub.f64 d23, d23, d25
    vmov.f64 d26, d27
    vnmls.f64 d26, d24, d23
    vsub.f64 d28, d0, d24
    vmla.f64 d26, d23, d28
    vsub.f64 d23, d17, d23
    vadd.f64 d25, d0, d19
    vmla.f64 d26, d24, d23
    vsub.f64 d29, d25, d0
    vmul.f64 d22, d0, d22
    vsub.f64 d30, d29, d25
    vmla.f64 d22, d1, d17
    vmla.f64 d26, d28, d23
    vsub.f64 d24, d19, d29
    vadd.f64 d29, d0, d30
    vadd.f64 d17, d1, d20
    vadd.f64 d23, d24, d29
    vadd.f64 d23, d17, d23
    vadd.f64 d22, d22, d26
    vadd.f64 d0, d25, d23
    vadd.f64 d17, d27, d22
    vsub.f64 d24, d25, d0
    vsub.f64 d25, d27, d17
    vadd.f64 d1, d23, d24
    vadd.f64 d22, d22, d25
    vcmp.f64 d0, d18
    vmrs APSR_nzcv, fpscr
    bmi .l647_22
    vmov d18, r6, r5
    vmul.f64 d19, d22, d18
.l647_21:
    movw r1, #0
    mov r2, #33554432
    movt r1, #16800
    vmov d21, r6, r5
    vmov d18, r2, r1
    mov r1, #1476395008
    vmul.f64 d21, d17, d21
    vmul.f64 d20, d17, d18
    vsub.f64 d22, d20, d17
    vsub.f64 d20, d20, d22
    vmov.f64 d23, d21
    vmov d22, r1, r5
    mov r1, #1073741824
    vmov d25, r7, r8
    vnmls.f64 d23, d20, d22
    vsub.f64 d24, d17, d20
    vmla.f64 d23, d24, d22
    vmov d22, r1, r9
    mov r1, #-2147483648
    vmla.f64 d19, d17, d25
    vmls.f64 d23, d20, d22
    vabs.f64 d16, d16
    vmls.f64 d23, d24, d22
    vadd.f64 d17, d19, d23
    vadd.f64 d19, d21, d17
    vdiv.f64 d20, d19, d16
    vmul.f64 d22, d16, d18
    vmul.f64 d18, d20, d18
    vsub.f64 d23, d22, d16
    vsub.f64 d24, d18, d20
    vmul.f64 d25, d16, d20
    vsub.f64 d22, d22, d23
    vsub.f64 d18, d18, d24
    vmov.f64 d23, d25
    vnmls.f64 d23, d22, d18
    vsub.f64 d24, d16, d22
    vmla.f64 d23, d24, d18
    vsub.f64 d18, d20, d18
    vmla.f64 d23, d22, d18
    vmla.f64 d23, d24, d18
    vsub.f64 d18, d21, d19
    vsub.f64 d19, d19, d25
    vadd.f64 d17, d17, d18
    vsub.f64 d18, d19, d23
    vadd.f64 d17, d17, d18
    vmov d18, r0, r1
    vmla.f64 d17, d20, d18
    vdiv.f64 d16, d17, d16
    vadd.f64 d8, d20, d16
    vsub.f64 d17, d20, d8
    vadd.f64 d9, d16, d17
    bl __lasm_stirling
    vmov.f64 d10, d0
    vmov.f64 d11, d1
    vmov.f64 d0, d8
    vmov.f64 d1, d9
    bl __lasm_log
    vsub.f64 d16, d0, d10
    vsub.f64 d17, d16, d0
    vsub.f64 d19, d16, d17
    vneg.f64 d18, d10
    vsub.f64 d17, d18, d17
    vsub.f64 d18, d0, d19
    vsub.f64 d19, d1, d11
.l647_20:
    vadd.f64 d17, d17, d18
    vadd.f64 d17, d19, d17
    vadd.f64 d9, d16, d17
.l647_6:
    vmov.f64 d0, d9
    vpop {d8, d9, d10, d11, d12, d13}
    pop {r4, r5, r6, r7, r8, r9, r11, pc}
.l647_14:
    vnmul.f64 d18, d17, d19
    vsub.f64 d18, d18, d9
    vadd.f64 d8, d20, d18
    vmov.f64 d18, #1.000000e+00
    vadd.f64 d0, d17, d18
    vadd.f64 d16, d0, d16
    vsub.f64 d19, d16, d0
    vsub.f64 d16, d17, d16
    vadd.f64 d17, d19, d18
    vadd.f64 d1, d16, d17
    bl __lasm_log
    vadd.f64 d16, d9, d0
    vsub.f64 d17, d16, d9
    vsub.f64 d18, d16, d17
    vsub.f64 d17, d0, d17
    vsub.f64 d18, d9, d18
    vadd.f64 d19, d8, d1
    b .l647_20

lgamma_r.soft:
    push {r4, r5, r6, r7, r8, r9, r10, lr}
    vpush {d8, d9, d10, d11, d12, d13}
    sub sp, sp, #72
    vmov d8, r0, r1
    mov r4, r2
    mov r2, r1
    vcmp.f64 d8, #0
    bfc r2, #31, #1
    mvn r7, #0
    vmov d16, r0, r2
    vmrs APSR_nzcv, fpscr
    bmi .l648_0
    vcmp.f64 d8, #0
    mov r7, #1
    vmrs APSR_nzcv, fpscr
    bne .l648_0
    cmp r1, #0
    mvnmi r7, #0
.l648_0:
    movw r3, #0
    mov r6, #0
    movt r3, #32752
    str r7, [r4]
    vmov d17, r6, r3
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bmi .l648_1
    bgt .l648_1
    b .l648_2
.l648_1:
    movw r7, #0
    movt r7, #15504
    vmov d17, r6, r7
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l648_3
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    bne .l648_4
    mov r0, #0
    vmov d10, r0, r3
    b .l648_5
.l648_2:
    vmul.f64 d10, d8, d8
    b .l648_5
.l648_3:
    movw r2, #0
    mov r7, #0
    movt r2, #17328
    vmov d16, r7, r2
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    ble .l648_6
    bl log
    vmov.f64 d16, #-1.000000e+00
    vmov d17, r0, r1
    vadd.f64 d16, d17, d16
    vmul.f64 d10, d16, d8
    b .l648_5
.l648_6:
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    bpl .l648_7
    vrintm.f64 d16, d8
    vcmp.f64 d16, d8
    vmrs APSR_nzcv, fpscr
    bne .l648_8
    mov r0, #1
    mov r1, #0
    vmov d10, r1, r3
    str r0, [r4]
    b .l648_5
.l648_4:
    mov r1, r2
    bl log
    eor r1, r1, #-2147483648
    vmov d10, r0, r1
.l648_5:
    vmov r0, r1, d10
    add sp, sp, #72
    vpop {d8, d9, d10, d11, d12, d13}
    pop {r4, r5, r6, r7, r8, r9, r10, pc}
.l648_7:
    vmov.f64 d18, #1.500000e+00
    movw r1, #0
    movt r1, #16224
    mov r0, #0
    vcmp.f64 d18, d8
    vmrs APSR_nzcv, fpscr
    vmov d19, r0, r1
    vmov.f64 d17, #-2.000000e+00
    vmov.f64 d16, #-1.000000e+00
    vselgt.f64 d17, d16, d17
    vadd.f64 d17, d17, d8
    vabs.f64 d20, d17
    vcmp.f64 d20, d19
    vmrs APSR_nzcv, fpscr
    bpl .l648_9
    movw r0, #0
    mov r1, #33554432
    movt r0, #16800
    movw r2, #30861
    vmov d19, r1, r0
    movw r0, #30860
    movw r1, #46617
    movt r0, #16354
    vmul.f64 d20, d17, d19
    movt r1, #64623
    movt r2, #16354
    movw r3, #46092
    movw r7, #49926
    movt r3, #16325
    movt r7, #45312
    vsub.f64 d21, d20, d17
    vmov d19, r1, r0
    mov r0, #0
    vsub.f64 d21, d20, d21
    movw r1, #35740
    movt r1, #49098
    vmul.f64 d22, d17, d19
    vmov.f64 d20, d22
    vmov d24, r0, r2
    movw r2, #24905
    vmov d23, r7, r3
    movt r2, #6058
    vnmls.f64 d20, d21, d24
    mov r3, #939524096
    vmov d25, r2, r1
    movw r2, #33359
    vmla.f64 d25, d17, d23
    movt r2, #15932
    movw r1, #20786
    movt r1, #16337
    vmov d23, r3, r2
    movw r2, #55368
    movt r2, #10951
    movw r3, #2003
    vmls.f64 d20, d21, d23
    movt r3, #25171
    vsub.f64 d21, d17, d21
    vmov d26, r2, r1
    movw r1, #42197
    vmla.f64 d20, d21, d24
    movw r2, #45783
    movt r1, #49113
    movt r2, #23530
    vmla.f64 d26, d17, d25
    vmov d25, r2, r1
    movw r2, #20902
    vmla.f64 d25, d17, d26
    movt r2, #16362
    movw r1, #52112
    movt r1, #48214
    vmls.f64 d20, d21, d23
    vmov d21, r3, r2
    movw r2, #49067
    movt r2, #28703
    vmla.f64 d21, d17, d25
    vmov d23, r2, r1
    vcmp.f64 d8, d18
    vmla.f64 d20, d17, d23
    vmul.f64 d23, d17, d17
    vnmls.f64 d20, d23, d21
    vmrs APSR_nzcv, fpscr
    vsub.f64 d10, d20, d22
    bmi .l648_5
    vcmp.f64 d17, #0
    vmrs APSR_nzcv, fpscr
    bne .l648_10
    vmov d10, r0, r0
    b .l648_5
.l648_9:
    vmov.f64 d9, #1.500000e+01
    vcmp.f64 d8, d9
    vmrs APSR_nzcv, fpscr
    bpl .l648_11
    vmov.f64 d17, #1.000000e+00
    mov r1, #33554432
    vmov d18, r0, r0
    movw r0, #0
    vmov.f64 d12, d17
    movt r0, #16800
    vmov.f64 d11, d18
    vmov.f64 d16, d8
    vmov.f64 d20, d18
    vmov d19, r1, r0
.l648_12:
    vmul.f64 d21, d12, d19
    vmul.f64 d22, d16, d19
    vsub.f64 d23, d21, d12
    vsub.f64 d24, d22, d16
    vmul.f64 d25, d16, d12
    vsub.f64 d22, d22, d24
    vsub.f64 d21, d21, d23
    vmov.f64 d24, d25
    vnmls.f64 d24, d22, d21
    vsub.f64 d26, d16, d22
    vmla.f64 d24, d26, d21
    vsub.f64 d21, d12, d21
    vadd.f64 d23, d16, d17
    vmla.f64 d24, d22, d21
    vsub.f64 d27, d23, d16
    vmul.f64 d29, d20, d12
    vsub.f64 d28, d23, d27
    vmla.f64 d29, d16, d11
    vmla.f64 d24, d26, d21
    vsub.f64 d22, d17, d27
    vsub.f64 d27, d16, d28
    vadd.f64 d16, d20, d18
    vadd.f64 d20, d22, d27
    vadd.f64 d20, d16, d20
    vadd.f64 d21, d29, d24
    vadd.f64 d16, d23, d20
    vadd.f64 d12, d25, d21
    vsub.f64 d22, d23, d16
    vsub.f64 d23, d25, d12
    vadd.f64 d20, d20, d22
    vadd.f64 d11, d21, d23
    vcmp.f64 d16, d9
    vmrs APSR_nzcv, fpscr
    bmi .l648_12
    vmov r0, r1, d20
    b .l648_13
.l648_8:
    bl rint
    vmov d12, r0, r1
    movw r5, #8699
    vmov.f64 d17, #2.500000e-01
    movw r6, #11544
    movw r8, #42534
    movw r9, #56983
    movw r10, #23559
    movt r5, #16393
    movt r6, #21572
    movt r8, #15521
    vsub.f64 d10, d8, d12
    movt r9, #15965
    movt r10, #13076
    vabs.f64 d16, d10
    vcmp.f64 d16, d17
    vmov.f64 d13, #5.000000e-01
    vmrs APSR_nzcv, fpscr
    ble .l648_14
    vsub.f64 d16, d13, d16
    movw r0, #0
    movt r0, #16800
    mov r1, #33554432
    vmov d17, r1, r0
    mov r0, #1476395008
    vmov d18, r6, r5
    vmul.f64 d17, d16, d17
    vsub.f64 d19, d17, d16
    vmul.f64 d18, d16, d18
    vsub.f64 d17, d17, d19
    vmov.f64 d20, d18
    vmov d19, r0, r5
    mov r0, #1073741824
    vmov d22, r0, r9
    mov r0, #0
    vnmls.f64 d20, d17, d19
    vsub.f64 d21, d16, d17
    vmla.f64 d20, d21, d19
    vmov d19, r10, r8
    vmls.f64 d20, d17, d22
    vmov d23, r0, r0
    vmla.f64 d23, d16, d19
    vmls.f64 d20, d21, d22
    vadd.f64 d16, d23, d20
    vadd.f64 d17, d18, d16
    vsub.f64 d18, d18, d17
    vadd.f64 d16, d16, d18
    vmov r0, r1, d17
    vmov r2, r3, d16
    bl __lasm_cos
    b .l648_15
.l648_11:
    vmov.f64 d12, #1.000000e+00
    mov r1, #0
    vmov d11, r0, r0
    vmov.f64 d16, d8
.l648_13:
    vmov r2, r3, d16
    strd r0, r1, [sp]
    add r0, sp, #56
    bl __lasm_stirling
    vcmp.f64 d8, d9
    vldr d10, [sp, #56]
    vmrs APSR_nzcv, fpscr
    bge .l648_5
    vmov r2, r3, d12
    add r0, sp, #8
    vstr d11, [sp]
    bl __lasm_log
    vldr d16, [sp, #8]
    vldr d17, [sp, #16]
    vsub.f64 d18, d10, d16
    vsub.f64 d19, d18, d10
    vsub.f64 d20, d18, d19
    vneg.f64 d16, d16
    vldr d21, [sp, #64]
    vsub.f64 d16, d16, d19
    vsub.f64 d19, d10, d20
    vsub.f64 d17, d21, d17
    b .l648_16
.l648_14:
    movw r0, #0
    mov r1, #33554432
    movt r0, #16800
    vmov d18, r6, r5
    vmov d17, r1, r0
    mov r0, #1476395008
    vmul.f64 d18, d16, d18
    vmul.f64 d17, d16, d17
    vsub.f64 d19, d17, d16
    vsub.f64 d17, d17, d19
    vmov.f64 d20, d18
    vmov d19, r0, r5
    mov r0, #1073741824
    vmov d22, r0, r9
    mov r0, #0
    vnmls.f64 d20, d17, d19
    vsub.f64 d21, d16, d17
    vmla.f64 d20, d21, d19
    vmov d19, r10, r8
    vmls.f64 d20, d17, d22
    vmov d23, r0, r0
    vmla.f64 d23, d16, d19
    vmls.f64 d20, d21, d22
    vadd.f64 d16, d23, d20
    vadd.f64 d17, d18, d16
    vsub.f64 d18, d18, d17
    vadd.f64 d16, d16, d18
    vmov r0, r1, d17
    vmov r2, r3, d16
    bl __lasm_sin
.l648_15:
    vmov.f64 d11, #1.000000e+00
    mov r7, #0
    vsub.f64 d16, d11, d8
    vmov.f64 d17, #-1.000000e+00
    vadd.f64 d17, d16, d17
    vneg.f64 d18, d8
    vmov d8, r7, r7
    vsub.f64 d19, d17, d16
    vcmp.f64 d10, d8
    vmrs APSR_nzcv, fpscr
    vmov d9, r0, r1
    vsub.f64 d17, d18, d17
    mov r0, #0
    mov r1, #0
    vadd.f64 d18, d19, d11
    vmul.f64 d19, d12, d13
    movwmi r0, #1
    vrintm.f64 d21, d19
    vneg.f64 d20, d9
    vcmp.f64 d19, d21
    vmrs APSR_nzcv, fpscr
    vadd.f64 d17, d17, d18
    vmov.f64 d18, #1.500000e+01
    movweq r1, #1
    teq r0, r1
    vseleq.f64 d19, d20, d9
    mov r0, #1
    vcmp.f64 d19, #0
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d16, d18
    mvnmi r0, #0
    vmrs APSR_nzcv, fpscr
    str r0, [r4]
    bpl .l648_17
    vmov.f64 d19, #1.000000e+00
    movw r0, #0
    movt r0, #16800
    mov r1, #33554432
    vmov d20, r7, r7
    vmov.f64 d11, d19
    vmov.f64 d22, d20
    vmov d21, r1, r0
.l648_18:
    vmul.f64 d23, d16, d21
    vmul.f64 d24, d11, d21
    vsub.f64 d25, d23, d16
    vsub.f64 d26, d24, d11
    vmul.f64 d27, d11, d16
    vsub.f64 d23, d23, d25
    vsub.f64 d24, d24, d26
    vmov.f64 d26, d27
    vnmls.f64 d26, d24, d23
    vsub.f64 d28, d16, d23
    vmla.f64 d26, d24, d28
    vsub.f64 d24, d11, d24
    vadd.f64 d25, d16, d19
    vmla.f64 d26, d24, d23
    vsub.f64 d29, d25, d16
    vmul.f64 d31, d11, d17
    vsub.f64 d30, d29, d25
    vmla.f64 d31, d22, d16
    vmla.f64 d26, d24, d28
    vsub.f64 d23, d19, d29
    vadd.f64 d29, d16, d30
    vadd.f64 d16, d17, d20
    vadd.f64 d17, d23, d29
    vadd.f64 d17, d16, d17
    vadd.f64 d22, d31, d26
    vadd.f64 d16, d25, d17
    vadd.f64 d11, d27, d22
    vsub.f64 d23, d25, d16
    vsub.f64 d24, d27, d11
    vadd.f64 d17, d17, d23
    vadd.f64 d22, d22, d24
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bmi .l648_18
    vmov d18, r6, r5
    vmul.f64 d8, d22, d18
.l648_17:
    vmov r0, r1, d17
    vmov r2, r3, d16
    strd r0, r1, [sp]
    add r0, sp, #56
    bl __lasm_stirling
    movw r0, #0
    mov r1, #33554432
    movt r0, #16800
    vmov d18, r6, r5
    vmov d16, r1, r0
    mov r0, #1476395008
    vmul.f64 d18, d11, d18
    vmul.f64 d17, d11, d16
    vsub.f64 d19, d17, d11
    vsub.f64 d17, d17, d19
    vmov.f64 d20, d18
    vmov d19, r0, r5
    mov r0, #1073741824
    vmov d22, r10, r8
    vnmls.f64 d20, d17, d19
    vsub.f64 d21, d11, d17
    vmla.f64 d20, d21, d19
    vmov d19, r0, r9
    mov r0, #-2147483648
    vmla.f64 d8, d11, d22
    vmls.f64 d20, d17, d19
    vmls.f64 d20, d21, d19
    vadd.f64 d17, d8, d20
    vadd.f64 d19, d18, d17
    vabs.f64 d20, d9
    vdiv.f64 d21, d19, d20
    vmul.f64 d22, d20, d16
    vmul.f64 d16, d21, d16
    vsub.f64 d23, d22, d20
    vsub.f64 d24, d16, d21
    vmul.f64 d25, d20, d21
    vsub.f64 d22, d22, d23
    vsub.f64 d16, d16, d24
    vmov.f64 d23, d25
    vnmls.f64 d23, d22, d16
    vsub.f64 d24, d20, d22
    vmla.f64 d23, d24, d16
    vsub.f64 d16, d21, d16
    vmla.f64 d23, d22, d16
    vmla.f64 d23, d24, d16
    vsub.f64 d16, d18, d19
    vsub.f64 d18, d19, d25
    vadd.f64 d16, d17, d16
    vsub.f64 d17, d18, d23
    vadd.f64 d16, d16, d17
    vmov d17, r7, r0
    add r0, sp, #40
    vmla.f64 d16, d21, d17
    vdiv.f64 d16, d16, d20
    vadd.f64 d17, d21, d16
    vmov r2, r3, d17
    vsub.f64 d18, d21, d17
    vadd.f64 d16, d16, d18
    vstr d16, [sp]
    bl __lasm_log
    vldr d16, [sp, #56]
    vldr d18, [sp, #40]
    vldr d17, [sp, #64]
    vsub.f64 d20, d18, d16
    vsub.f64 d21, d20, d18
    vsub.f64 d22, d20, d21
    vneg.f64 d16, d16
    vsub.f64 d16, d16, d21
    vsub.f64 d18, d18, d22
    vldr d19, [sp, #48]
    vadd.f64 d16, d16, d18
    vsub.f64 d17, d19, d17
    vadd.f64 d16, d17, d16
    vadd.f64 d10, d20, d16
    b .l648_5
.l648_10:
    vnmul.f64 d18, d17, d19
    add r0, sp, #24
    vsub.f64 d18, d18, d10
    vadd.f64 d8, d20, d18
    vmov.f64 d18, #1.000000e+00
    vadd.f64 d19, d17, d18
    vadd.f64 d16, d19, d16
    vsub.f64 d20, d16, d19
    vmov r2, r3, d19
    vsub.f64 d16, d17, d16
    vadd.f64 d17, d20, d18
    vadd.f64 d16, d16, d17
    vstr d16, [sp]
    bl __lasm_log
    vldr d16, [sp, #24]
    vldr d17, [sp, #32]
    vadd.f64 d18, d10, d16
    vsub.f64 d19, d18, d10
    vsub.f64 d20, d18, d19
    vsub.f64 d16, d16, d19
    vsub.f64 d19, d10, d20
    vadd.f64 d17, d8, d17
.l648_16:
    vadd.f64 d16, d16, d19
    vadd.f64 d16, d17, d16
    vadd.f64 d10, d18, d16
    b .l648_5

lgamma:
    movw r0, :lower16:signgam
    movt r0, :upper16:signgam
    b lgamma_r

lgamma.soft:
    movw r2, :lower16:signgam
    movt r2, :upper16:signgam
    b lgamma_r

__lasm_bessel:
    push {r4, r5, r6, r7, r8, lr}
    vpush {d8, d9, d10, d11, d12, d13, d14, d15}
    sub sp, sp, #16
    vmov.f64 d16, #2.500000e+01
    mov r5, r1
    mov r4, r0
    vcmp.f64 d0, d16
    vmov.f64 d8, d0
    vmrs APSR_nzcv, fpscr
    bpl .l651_0
    vmov.f64 d11, #5.000000e-01
    movw r8, #0
    movt r8, #16800
    mov r0, #33554432
    cmp r4, #0
    movw r1, #0
    mov r7, #2
    movt r1, #14608
    vmul.f64 d0, d8, d11
    mov r3, #-2147483648
    vmov d16, r0, r8
    mov r0, #0
    vmov.f64 d13, #1.000000e+00
    vmul.f64 d17, d0, d16
    vseleq.f64 d24, d13, d0
    vsub.f64 d18, d17, d0
    vsub.f64 d18, d17, d18
    vmul.f64 d17, d0, d0
    vmov.f64 d19, d17
    vsub.f64 d20, d0, d18
    vnmls.f64 d19, d18, d18
    vmul.f64 d18, d18, d20
    vmul.f64 d21, d17, d16
    vadd.f64 d19, d19, d18
    vadd.f64 d18, d18, d19
    vsub.f64 d22, d21, d17
    vmla.f64 d18, d20, d20
    vsub.f64 d19, d21, d22
    vsub.f64 d20, d17, d19
    vmov d21, r0, r0
    vmov.f64 d9, d24
    vseleq.f64 d12, d21, d0
    vmov.f64 d25, d21
    vmov.f64 d15, d21
    vmov.f64 d14, d21
    vmov.f64 d22, d21
    vmov.f64 d23, d21
.l651_1:
    sub r6, r7, #1
    cmp r4, #0
    vmov s2, r6
    vcvt.f64.s32 d26, s2
    vdiv.f64 d27, d13, d26
    vmul.f64 d28, d26, d16
    vmul.f64 d29, d27, d16
    vsub.f64 d30, d28, d26
    vsub.f64 d31, d29, d27
    vmul.f64 d1, d27, d26
    vsub.f64 d28, d28, d30
    vsub.f64 d29, d29, d31
    vmov.f64 d30, d1
    vnmls.f64 d30, d28, d29
    vsub.f64 d31, d26, d28
    vmla.f64 d30, d29, d31
    vsub.f64 d29, d27, d29
    vmla.f64 d30, d28, d29
    vmla.f64 d30, d31, d29
    vsub.f64 d28, d13, d1
    vsub.f64 d28, d28, d30
    vmls.f64 d28, d27, d21
    vdiv.f64 d28, d28, d26
    vadd.f64 d29, d27, d28
    vadd.f64 d30, d22, d29
    vsub.f64 d31, d30, d22
    vsub.f64 d27, d27, d29
    vsub.f64 d1, d30, d31
    vadd.f64 d27, d28, d27
    vsub.f64 d28, d29, d31
    vsub.f64 d22, d22, d1
    vadd.f64 d23, d23, d27
    vadd.f64 d22, d28, d22
    vadd.f64 d23, d23, d22
    vadd.f64 d22, d30, d23
    vsub.f64 d27, d30, d22
    vadd.f64 d23, d23, d27
    vmov.f64 d27, d22
    vmov.f64 d28, d23
    beq .l651_2
    vmov s2, r7
    vcvt.f64.s32 d27, s2
    vdiv.f64 d28, d13, d27
    vmul.f64 d29, d27, d16
    vmul.f64 d30, d28, d16
    vsub.f64 d31, d29, d27
    vsub.f64 d1, d30, d28
    vmul.f64 d2, d28, d27
    vsub.f64 d29, d29, d31
    vsub.f64 d30, d30, d1
    vmov.f64 d31, d2
    vnmls.f64 d31, d29, d30
    vsub.f64 d1, d27, d29
    vmla.f64 d31, d30, d1
    vsub.f64 d30, d28, d30
    vmla.f64 d31, d29, d30
    vmla.f64 d31, d1, d30
    vsub.f64 d29, d13, d2
    vsub.f64 d29, d29, d31
    vadd.f64 d30, d22, d22
    vmov d31, r0, r3
    vsub.f64 d1, d30, d22
    vmla.f64 d29, d28, d31
    vsub.f64 d31, d30, d1
    vdiv.f64 d27, d29, d27
    vsub.f64 d1, d22, d1
    vsub.f64 d31, d22, d31
    vadd.f64 d31, d1, d31
    vadd.f64 d29, d23, d23
    vadd.f64 d29, d29, d31
    vadd.f64 d31, d30, d29
    vadd.f64 d1, d28, d27
    vadd.f64 d2, d1, d31
    vsub.f64 d3, d2, d31
    vsub.f64 d30, d30, d31
    vsub.f64 d28, d28, d1
    vsub.f64 d4, d2, d3
    vadd.f64 d29, d29, d30
    vadd.f64 d27, d27, d28
    vsub.f64 d28, d1, d3
    vsub.f64 d30, d31, d4
    vadd.f64 d27, d27, d29
    vadd.f64 d28, d28, d30
    vadd.f64 d28, d27, d28
    vadd.f64 d27, d2, d28
    vsub.f64 d29, d2, d27
    vadd.f64 d28, d28, d29
.l651_2:
    vmul.f64 d29, d24, d16
    add r6, r6, r4
    cmp r5, #0
    vsub.f64 d30, d29, d24
    vmul.f64 d31, d17, d24
    vsub.f64 d29, d29, d30
    vmov.f64 d30, d31
    vnmls.f64 d30, d19, d29
    vmla.f64 d30, d20, d29
    vsub.f64 d29, d24, d29
    vmla.f64 d30, d19, d29
    vmul.f64 d25, d17, d25
    vmla.f64 d25, d18, d24
    vmla.f64 d30, d20, d29
    vmov s2, r6
    vadd.f64 d25, d25, d30
    vcvt.f64.s32 d24, s2
    vnmul.f64 d24, d26, d24
    vadd.f64 d26, d31, d25
    vdiv.f64 d29, d26, d24
    vmul.f64 d30, d24, d16
    vmul.f64 d1, d29, d16
    vsub.f64 d2, d30, d24
    vsub.f64 d3, d1, d29
    vmul.f64 d4, d24, d29
    vsub.f64 d30, d30, d2
    vsub.f64 d1, d1, d3
    vmov.f64 d2, d4
    vnmls.f64 d2, d30, d1
    vsub.f64 d3, d24, d30
    vmla.f64 d2, d3, d1
    vsub.f64 d1, d29, d1
    vmla.f64 d2, d30, d1
    vmla.f64 d2, d3, d1
    vsub.f64 d30, d31, d26
    vsub.f64 d26, d26, d4
    vadd.f64 d25, d25, d30
    vsub.f64 d26, d26, d2
    vadd.f64 d25, d25, d26
    vmls.f64 d25, d29, d21
    vdiv.f64 d25, d25, d24
    vadd.f64 d24, d29, d25
    vsub.f64 d26, d29, d24
    vadd.f64 d25, d25, d26
    beq .l651_3
    vmul.f64 d26, d27, d16
    vmul.f64 d29, d24, d16
    vsub.f64 d30, d26, d27
    vsub.f64 d31, d29, d24
    vmul.f64 d1, d24, d27
    vsub.f64 d26, d26, d30
    vsub.f64 d29, d29, d31
    vmov.f64 d30, d1
    vnmls.f64 d30, d29, d26
    vsub.f64 d31, d27, d26
    vmla.f64 d30, d29, d31
    vsub.f64 d29, d24, d29
    vmla.f64 d30, d29, d26
    vmul.f64 d28, d24, d28
    vmla.f64 d28, d25, d27
    vmla.f64 d30, d29, d31
    vadd.f64 d26, d28, d30
    vadd.f64 d27, d1, d26
    vadd.f64 d28, d12, d27
    vsub.f64 d29, d28, d12
    vsub.f64 d30, d1, d27
    vsub.f64 d31, d28, d29
    vadd.f64 d26, d26, d30
    vsub.f64 d27, d27, d29
    vsub.f64 d29, d12, d31
    vadd.f64 d26, d14, d26
    vadd.f64 d27, d27, d29
    vadd.f64 d26, d26, d27
    vadd.f64 d12, d28, d26
    vsub.f64 d27, d28, d12
    vadd.f64 d14, d26, d27
.l651_3:
    vadd.f64 d26, d9, d24
    vsub.f64 d27, d26, d9
    vsub.f64 d28, d26, d27
    vsub.f64 d27, d24, d27
    vsub.f64 d28, d9, d28
    vadd.f64 d29, d15, d25
    vadd.f64 d27, d27, d28
    vadd.f64 d27, d29, d27
    vadd.f64 d9, d26, d27
    vsub.f64 d26, d26, d9
    vadd.f64 d15, d27, d26
    vmov d27, r0, r1
    vabs.f64 d26, d24
    vcmp.f64 d26, d27
    vmrs APSR_nzcv, fpscr
    bmi .l651_4
    add r2, r7, #1
    cmp r7, #90
    mov r7, r2
    bne .l651_1
.l651_4:
    cmp r5, #0
    beq .l651_5
    mov r0, #0
    vmov d10, r0, r0
    vmov.f64 d1, d10
    bl __lasm_log
    movw r0, #30860
    movw r1, #46617
    movt r0, #16354
    movt r1, #64623
    vmov d16, r1, r0
    movw r0, #52112
    movw r1, #49067
    movt r0, #48214
    vadd.f64 d17, d0, d16
    movt r1, #28703
    cmp r4, #0
    vsub.f64 d18, d17, d0
    vsub.f64 d19, d17, d18
    vsub.f64 d16, d16, d18
    vsub.f64 d18, d0, d19
    vmov d20, r1, r0
    mov r0, #33554432
    vadd.f64 d16, d16, d18
    vadd.f64 d19, d1, d20
    vadd.f64 d18, d19, d16
    vadd.f64 d19, d17, d18
    vmov d16, r0, r8
    vmul.f64 d24, d9, d19
    vmul.f64 d20, d9, d16
    vmul.f64 d21, d19, d16
    vsub.f64 d22, d20, d9
    vsub.f64 d23, d21, d19
    vsub.f64 d21, d21, d23
    vsub.f64 d20, d20, d22
    vmov.f64 d22, d24
    vnmls.f64 d22, d20, d21
    vsub.f64 d23, d19, d21
    vsub.f64 d17, d17, d19
    vmla.f64 d22, d20, d23
    vadd.f64 d17, d18, d17
    vsub.f64 d18, d9, d20
    vmla.f64 d22, d18, d21
    vmul.f64 d17, d9, d17
    vmla.f64 d17, d15, d19
    vmla.f64 d22, d18, d23
    vadd.f64 d18, d17, d22
    vadd.f64 d17, d24, d18
    vsub.f64 d19, d24, d17
    vadd.f64 d18, d18, d19
    beq .l651_6
    vdiv.f64 d21, d13, d8
    vmul.f64 d19, d12, d11
    vmul.f64 d20, d19, d16
    vsub.f64 d22, d20, d19
    vmul.f64 d24, d21, d16
    vmul.f64 d23, d8, d16
    vsub.f64 d20, d20, d22
    vsub.f64 d22, d23, d8
    vsub.f64 d25, d24, d21
    vmul.f64 d28, d21, d8
    vadd.f64 d26, d19, d19
    vadd.f64 d27, d20, d20
    vsub.f64 d22, d23, d22
    vsub.f64 d23, d24, d25
    vsub.f64 d24, d27, d26
    vmov.f64 d27, d28
    vnmls.f64 d27, d22, d23
    vsub.f64 d29, d8, d22
    vmla.f64 d27, d23, d29
    vsub.f64 d23, d21, d23
    vmla.f64 d24, d20, d10
    vsub.f64 d25, d19, d20
    vmla.f64 d27, d22, d23
    vadd.f64 d20, d25, d25
    vadd.f64 d20, d20, d24
    vmla.f64 d27, d29, d23
    vmla.f64 d20, d25, d10
    vsub.f64 d22, d12, d26
    vsub.f64 d23, d13, d28
    vsub.f64 d20, d22, d20
    vsub.f64 d22, d23, d27
    vmls.f64 d22, d21, d10
    vadd.f64 d20, d14, d20
    vmls.f64 d20, d19, d10
    vdiv.f64 d22, d22, d8
    vmul.f64 d20, d20, d11
    vadd.f64 d23, d19, d20
    vadd.f64 d24, d21, d22
    vadd.f64 d25, d24, d23
    vsub.f64 d26, d25, d23
    vsub.f64 d19, d19, d23
    vsub.f64 d21, d21, d24
    vsub.f64 d27, d25, d26
    vadd.f64 d19, d20, d19
    vadd.f64 d20, d22, d21
    vsub.f64 d21, d24, d26
    vsub.f64 d22, d23, d27
    vadd.f64 d19, d20, d19
    vadd.f64 d20, d21, d22
    vadd.f64 d19, d19, d20
    vadd.f64 d12, d25, d19
    vsub.f64 d20, d25, d12
    vadd.f64 d14, d19, d20
.l651_6:
    vsub.f64 d19, d17, d12
    movw r0, #8699
    movw r1, #11544
    movt r0, #16377
    movt r1, #21572
    vsub.f64 d20, d19, d17
    vsub.f64 d22, d19, d20
    vneg.f64 d21, d12
    vsub.f64 d20, d21, d20
    vsub.f64 d17, d17, d22
    vadd.f64 d17, d20, d17
    vsub.f64 d18, d18, d14
    vadd.f64 d17, d18, d17
    vadd.f64 d18, d19, d17
    vmov d20, r1, r0
    mov r1, #1476395008
    vdiv.f64 d21, d18, d20
    vmul.f64 d16, d21, d16
    vsub.f64 d22, d16, d21
    vmul.f64 d23, d21, d20
    vsub.f64 d16, d16, d22
    vmov.f64 d24, d23
    vmov d22, r1, r0
    movw r0, #56983
    movt r0, #15949
    mov r1, #1073741824
    vnmls.f64 d24, d16, d22
    vmov d25, r1, r0
    movw r0, #42534
    movw r1, #23559
    movt r0, #48273
    vmls.f64 d24, d16, d25
    movt r1, #13076
    vsub.f64 d16, d21, d16
    vmla.f64 d24, d16, d22
    vmls.f64 d24, d16, d25
    vsub.f64 d16, d19, d18
    vsub.f64 d18, d18, d23
    vadd.f64 d16, d17, d16
    vsub.f64 d17, d18, d24
    vadd.f64 d16, d16, d17
    vmov d17, r1, r0
    vmla.f64 d16, d21, d17
    vdiv.f64 d16, d16, d20
    vadd.f64 d9, d21, d16
    b .l651_5
.l651_0:
    movw r0, #0
    mov r2, #0
    movt r0, #17328
    vmov d16, r2, r0
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    bpl .l651_7
    lsl r0, r4, #2
    vmov.f64 d19, #1.000000e+00
    movw r3, #0
    mov r1, #8
    movt r3, #15408
    vmov s0, r0
    mov r0, #1
    vmov.f64 d10, d19
    vcvt.f64.s32 d16, s0
    vmov d17, r2, r3
    mov r3, #-2147483648
    vmov d9, r2, r2
    vmov d18, r2, r3
    mov r2, #1
.l651_8:
    vmov s0, r0
    vmov.f64 d22, d16
    vcvt.f64.s32 d20, s0
    vmls.f64 d22, d20, d20
    vmov s0, r1
    vcvt.f64.s32 d21, s0
    vmul.f64 d20, d21, d8
    vmul.f64 d21, d19, d22
    vdiv.f64 d20, d21, d20
    vabs.f64 d21, d19
    vabs.f64 d19, d20
    vcmp.f64 d19, d21
    vmrs APSR_nzcv, fpscr
    bgt .l651_9
    vcmp.f64 d19, d17
    vmrs APSR_nzcv, fpscr
    bmi .l651_9
    vneg.f64 d19, d20
    tst r2, #2
    add r1, r1, #8
    add r0, r0, #2
    vseleq.f64 d19, d20, d19
    ands r3, r2, #1
    vseleq.f64 d21, d18, d19
    vseleq.f64 d19, d19, d18
    vadd.f64 d10, d10, d19
    add r2, r2, #1
    cmp r2, #60
    vadd.f64 d9, d9, d21
    vmov.f64 d19, d20
    bne .l651_8
    b .l651_9
.l651_7:
    vmov.f64 d10, #1.000000e+00
    vmov d9, r2, r2
.l651_9:
    vmov.f64 d0, d8
    add r0, sp, #8
    mov r1, sp
    bl sincos
    cmp r4, #0
    beq .l651_10
    vldmia sp, {d16, d17}
    vadd.f64 d18, d17, d16
    vsub.f64 d16, d17, d16
    vneg.f64 d17, d18
    b .l651_11
.l651_10:
    vldr d16, [sp]
    vldr d18, [sp, #8]
    vsub.f64 d17, d18, d16
    vadd.f64 d16, d16, d18
.l651_11:
    cmp r5, #0
    beq .l651_12
    vmul.f64 d18, d10, d17
    vmla.f64 d18, d9, d16
    b .l651_13
.l651_12:
    vmul.f64 d18, d10, d16
    vmls.f64 d18, d9, d17
.l651_13:
    movw r0, #3543
    movw r1, #39789
    vmov.f64 d0, d8
    movt r0, #16354
    movt r1, #20546
    vmov d16, r1, r0
    vmul.f64 d9, d18, d16
    bl sqrt
    vdiv.f64 d9, d9, d0
.l651_5:
    vmov.f64 d0, d9
    add sp, sp, #16
    vpop {d8, d9, d10, d11, d12, d13, d14, d15}
    pop {r4, r5, r6, r7, r8, pc}

__lasm_bessel.soft:
    push {r4, r5, r6, r7, r8, lr}
    vpush {d8, d9, d10, d11, d12, d13, d14}
    sub sp, sp, #40
    vmov.f64 d16, #2.500000e+01
    mov r5, r3
    mov r4, r2
    vmov d8, r0, r1
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    bpl .l652_0
    vmov.f64 d9, #5.000000e-01
    movw r8, #0
    movt r8, #16800
    mov r0, #33554432
    cmp r4, #0
    movw r1, #0
    mov r6, #2
    movt r1, #14608
    vmul.f64 d16, d8, d9
    mov r3, #-2147483648
    vmov d17, r0, r8
    mov r0, #0
    vmov.f64 d11, #1.000000e+00
    vmul.f64 d18, d16, d17
    vseleq.f64 d25, d11, d16
    vsub.f64 d19, d18, d16
    vsub.f64 d19, d18, d19
    vmul.f64 d18, d16, d16
    vmov.f64 d20, d18
    vsub.f64 d21, d16, d19
    vnmls.f64 d20, d19, d19
    vmul.f64 d19, d19, d21
    vmul.f64 d22, d18, d17
    vadd.f64 d20, d20, d19
    vadd.f64 d19, d19, d20
    vsub.f64 d23, d22, d18
    vmla.f64 d19, d21, d21
    vsub.f64 d20, d22, d23
    vsub.f64 d21, d18, d20
    vmov d22, r0, r0
    vmov.f64 d13, d25
    vseleq.f64 d10, d22, d16
    vmov.f64 d26, d22
    vmov.f64 d14, d22
    vmov.f64 d12, d22
    vmov.f64 d23, d22
    vmov.f64 d24, d22
.l652_1:
    sub r7, r6, #1
    cmp r4, #0
    vmov s0, r7
    vcvt.f64.s32 d27, s0
    vdiv.f64 d28, d11, d27
    vmul.f64 d29, d27, d17
    vmul.f64 d30, d28, d17
    vsub.f64 d31, d29, d27
    vsub.f64 d0, d30, d28
    vmul.f64 d1, d28, d27
    vsub.f64 d29, d29, d31
    vsub.f64 d30, d30, d0
    vmov.f64 d31, d1
    vnmls.f64 d31, d29, d30
    vsub.f64 d0, d27, d29
    vmla.f64 d31, d30, d0
    vsub.f64 d30, d28, d30
    vmla.f64 d31, d29, d30
    vmla.f64 d31, d0, d30
    vsub.f64 d29, d11, d1
    vsub.f64 d29, d29, d31
    vmls.f64 d29, d28, d22
    vdiv.f64 d29, d29, d27
    vadd.f64 d30, d28, d29
    vadd.f64 d31, d23, d30
    vsub.f64 d0, d31, d23
    vsub.f64 d28, d28, d30
    vsub.f64 d1, d31, d0
    vadd.f64 d28, d29, d28
    vsub.f64 d29, d30, d0
    vsub.f64 d23, d23, d1
    vadd.f64 d24, d24, d28
    vadd.f64 d23, d29, d23
    vadd.f64 d24, d24, d23
    vadd.f64 d23, d31, d24
    vsub.f64 d28, d31, d23
    vadd.f64 d24, d24, d28
    vmov.f64 d28, d23
    vmov.f64 d29, d24
    beq .l652_2
    vmov s0, r6
    vcvt.f64.s32 d28, s0
    vdiv.f64 d29, d11, d28
    vmul.f64 d30, d28, d17
    vmul.f64 d31, d29, d17
    vsub.f64 d0, d30, d28
    vsub.f64 d1, d31, d29
    vmul.f64 d2, d29, d28
    vsub.f64 d30, d30, d0
    vsub.f64 d31, d31, d1
    vmov.f64 d0, d2
    vnmls.f64 d0, d30, d31
    vsub.f64 d1, d28, d30
    vmla.f64 d0, d31, d1
    vsub.f64 d31, d29, d31
    vmla.f64 d0, d30, d31
    vmla.f64 d0, d1, d31
    vsub.f64 d30, d11, d2
    vsub.f64 d30, d30, d0
    vadd.f64 d31, d23, d23
    vmov d0, r0, r3
    vsub.f64 d1, d31, d23
    vmla.f64 d30, d29, d0
    vsub.f64 d0, d31, d1
    vdiv.f64 d28, d30, d28
    vsub.f64 d1, d23, d1
    vsub.f64 d0, d23, d0
    vadd.f64 d0, d1, d0
    vadd.f64 d30, d24, d24
    vadd.f64 d30, d30, d0
    vadd.f64 d0, d31, d30
    vadd.f64 d1, d29, d28
    vadd.f64 d2, d1, d0
    vsub.f64 d3, d2, d0
    vsub.f64 d31, d31, d0
    vsub.f64 d29, d29, d1
    vsub.f64 d4, d2, d3
    vadd.f64 d30, d30, d31
    vadd.f64 d28, d28, d29
    vsub.f64 d29, d1, d3
    vsub.f64 d31, d0, d4
    vadd.f64 d28, d28, d30
    vadd.f64 d29, d29, d31
    vadd.f64 d29, d28, d29
    vadd.f64 d28, d2, d29
    vsub.f64 d30, d2, d28
    vadd.f64 d29, d29, d30
.l652_2:
    vmul.f64 d30, d25, d17
    add r7, r7, r4
    cmp r5, #0
    vsub.f64 d31, d30, d25
    vmul.f64 d0, d18, d25
    vsub.f64 d30, d30, d31
    vmov.f64 d31, d0
    vnmls.f64 d31, d20, d30
    vmla.f64 d31, d21, d30
    vsub.f64 d30, d25, d30
    vmla.f64 d31, d20, d30
    vmul.f64 d26, d18, d26
    vmla.f64 d26, d19, d25
    vmla.f64 d31, d21, d30
    vmov s2, r7
    vadd.f64 d26, d26, d31
    vcvt.f64.s32 d25, s2
    vnmul.f64 d25, d27, d25
    vadd.f64 d27, d0, d26
    vdiv.f64 d30, d27, d25
    vmul.f64 d31, d25, d17
    vmul.f64 d1, d30, d17
    vsub.f64 d2, d31, d25
    vsub.f64 d3, d1, d30
    vmul.f64 d4, d25, d30
    vsub.f64 d31, d31, d2
    vsub.f64 d1, d1, d3
    vmov.f64 d2, d4
    vnmls.f64 d2, d31, d1
    vsub.f64 d3, d25, d31
    vmla.f64 d2, d3, d1
    vsub.f64 d1, d30, d1
    vmla.f64 d2, d31, d1
    vmla.f64 d2, d3, d1
    vsub.f64 d31, d0, d27
    vsub.f64 d27, d27, d4
    vadd.f64 d26, d26, d31
    vsub.f64 d27, d27, d2
    vadd.f64 d26, d26, d27
    vmls.f64 d26, d30, d22
    vdiv.f64 d26, d26, d25
    vadd.f64 d25, d30, d26
    vsub.f64 d27, d30, d25
    vadd.f64 d26, d26, d27
    beq .l652_3
    vmul.f64 d27, d28, d17
    vmul.f64 d30, d25, d17
    vsub.f64 d31, d27, d28
    vsub.f64 d0, d30, d25
    vmul.f64 d1, d25, d28
    vsub.f64 d27, d27, d31
    vsub.f64 d30, d30, d0
    vmov.f64 d31, d1
    vnmls.f64 d31, d30, d27
    vsub.f64 d0, d28, d27
    vmla.f64 d31, d30, d0
    vsub.f64 d30, d25, d30
    vmla.f64 d31, d30, d27
    vmul.f64 d29, d25, d29
    vmla.f64 d29, d26, d28
    vmla.f64 d31, d30, d0
    vadd.f64 d27, d29, d31
    vadd.f64 d28, d1, d27
    vadd.f64 d29, d10, d28
    vsub.f64 d30, d29, d10
    vsub.f64 d31, d1, d28
    vsub.f64 d0, d29, d30
    vadd.f64 d27, d27, d31
    vsub.f64 d28, d28, d30
    vsub.f64 d30, d10, d0
    vadd.f64 d27, d12, d27
    vadd.f64 d28, d28, d30
    vadd.f64 d27, d27, d28
    vadd.f64 d10, d29, d27
    vsub.f64 d28, d29, d10
    vadd.f64 d12, d27, d28
.l652_3:
    vadd.f64 d27, d13, d25
    vsub.f64 d28, d27, d13
    vsub.f64 d29, d27, d28
    vsub.f64 d28, d25, d28
    vsub.f64 d29, d13, d29
    vadd.f64 d30, d14, d26
    vadd.f64 d28, d28, d29
    vadd.f64 d28, d30, d28
    vadd.f64 d13, d27, d28
    vsub.f64 d27, d27, d13
    vadd.f64 d14, d28, d27
    vmov d28, r0, r1
    vabs.f64 d27, d25
    vcmp.f64 d27, d28
    vmrs APSR_nzcv, fpscr
    bmi .l652_4
    add r2, r6, #1
    cmp r6, #90
    mov r6, r2
    bne .l652_1
.l652_4:
    cmp r5, #0
    beq .l652_5
    vmov r2, r3, d16
    add r0, sp, #24
    mov r5, #0
    str r5, [sp]
    str r5, [sp, #4]
    bl __lasm_log
    movw r0, #30860
    movw r1, #46617
    movt r0, #16354
    movt r1, #64623
    vmov d16, r1, r0
    vldr d17, [sp, #24]
    movw r0, #52112
    movw r1, #49067
    vadd.f64 d19, d17, d16
    movt r0, #48214
    movt r1, #28703
    cmp r4, #0
    vsub.f64 d20, d19, d17
    vsub.f64 d21, d19, d20
    vsub.f64 d16, d16, d20
    vsub.f64 d17, d17, d21
    vmov d22, r1, r0
    vldr d18, [sp, #32]
    vadd.f64 d16, d16, d17
    mov r0, #33554432
    vadd.f64 d18, d18, d22
    vadd.f64 d17, d18, d16
    vadd.f64 d18, d19, d17
    vmov d16, r0, r8
    vmul.f64 d24, d13, d18
    vmul.f64 d20, d13, d16
    vmul.f64 d21, d18, d16
    vsub.f64 d22, d20, d13
    vsub.f64 d23, d21, d18
    vsub.f64 d21, d21, d23
    vsub.f64 d20, d20, d22
    vmov.f64 d22, d24
    vnmls.f64 d22, d20, d21
    vsub.f64 d23, d18, d21
    vsub.f64 d19, d19, d18
    vmla.f64 d22, d20, d23
    vadd.f64 d17, d17, d19
    vsub.f64 d19, d13, d20
    vmla.f64 d22, d19, d21
    vmul.f64 d17, d13, d17
    vmla.f64 d17, d14, d18
    vmla.f64 d22, d19, d23
    vadd.f64 d18, d17, d22
    vadd.f64 d17, d24, d18
    vsub.f64 d19, d24, d17
    vadd.f64 d18, d18, d19
    beq .l652_6
    vdiv.f64 d21, d11, d8
    vmul.f64 d19, d10, d9
    vmul.f64 d20, d19, d16
    vmul.f64 d24, d21, d16
    vmul.f64 d23, d8, d16
    vsub.f64 d22, d20, d19
    vsub.f64 d20, d20, d22
    vsub.f64 d22, d23, d8
    vsub.f64 d25, d24, d21
    vmul.f64 d28, d21, d8
    vsub.f64 d22, d23, d22
    vsub.f64 d23, d24, d25
    vmov.f64 d29, d28
    vnmls.f64 d29, d22, d23
    vsub.f64 d30, d8, d22
    vadd.f64 d26, d19, d19
    vadd.f64 d27, d20, d20
    vmla.f64 d29, d23, d30
    vsub.f64 d24, d27, d26
    vmov d25, r5, r5
    vsub.f64 d23, d21, d23
    vmla.f64 d24, d20, d25
    vsub.f64 d27, d19, d20
    vmla.f64 d29, d22, d23
    vadd.f64 d20, d27, d27
    vadd.f64 d20, d20, d24
    vmla.f64 d29, d30, d23
    vmla.f64 d20, d27, d25
    vsub.f64 d22, d10, d26
    vsub.f64 d23, d11, d28
    vsub.f64 d20, d22, d20
    vsub.f64 d22, d23, d29
    vmls.f64 d22, d21, d25
    vadd.f64 d20, d12, d20
    vmls.f64 d20, d19, d25
    vdiv.f64 d22, d22, d8
    vmul.f64 d20, d20, d9
    vadd.f64 d23, d19, d20
    vadd.f64 d24, d21, d22
    vadd.f64 d25, d24, d23
    vsub.f64 d26, d25, d23
    vsub.f64 d19, d19, d23
    vsub.f64 d21, d21, d24
    vsub.f64 d27, d25, d26
    vadd.f64 d19, d20, d19
    vadd.f64 d20, d22, d21
    vsub.f64 d21, d24, d26
    vsub.f64 d22, d23, d27
    vadd.f64 d19, d20, d19
    vadd.f64 d20, d21, d22
    vadd.f64 d19, d19, d20
    vadd.f64 d10, d25, d19
    vsub.f64 d20, d25, d10
    vadd.f64 d12, d19, d20
.l652_6:
    vsub.f64 d19, d17, d10
    movw r0, #8699
    movw r1, #11544
    movt r0, #16377
    movt r1, #21572
    vsub.f64 d20, d19, d17
    vsub.f64 d22, d19, d20
    vneg.f64 d21, d10
    vsub.f64 d20, d21, d20
    vsub.f64 d17, d17, d22
    vadd.f64 d17, d20, d17
    vsub.f64 d18, d18, d12
    vadd.f64 d17, d18, d17
    vadd.f64 d18, d19, d17
    vmov d20, r1, r0
    mov r1, #1476395008
    vdiv.f64 d21, d18, d20
    vmul.f64 d16, d21, d16
    vsub.f64 d22, d16, d21
    vmul.f64 d23, d21, d20
    vsub.f64 d16, d16, d22
    vmov.f64 d24, d23
    vmov d22, r1, r0
    movw r0, #56983
    movt r0, #15949
    mov r1, #1073741824
    vnmls.f64 d24, d16, d22
    vmov d25, r1, r0
    movw r0, #42534
    movw r1, #23559
    movt r0, #48273
    vmls.f64 d24, d16, d25
    movt r1, #13076
    vsub.f64 d16, d21, d16
    vmla.f64 d24, d16, d22
    vmls.f64 d24, d16, d25
    vsub.f64 d16, d19, d18
    vsub.f64 d18, d18, d23
    vadd.f64 d16, d17, d16
    vsub.f64 d17, d18, d24
    vadd.f64 d16, d16, d17
    vmov d17, r1, r0
    vmla.f64 d16, d21, d17
    vdiv.f64 d16, d16, d20
    vadd.f64 d13, d21, d16
    b .l652_5
.l652_0:
    mov r7, r0
    movw r0, #0
    mov r2, #0
    movt r0, #17328
    vmov d16, r2, r0
    mov r6, r1
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    bpl .l652_7
    lsl r0, r4, #2
    vmov.f64 d19, #1.000000e+00
    movw r3, #0
    mov r1, #8
    movt r3, #15408
    vmov s0, r0
    mov r0, #1
    vmov.f64 d10, d19
    vcvt.f64.s32 d16, s0
    vmov d17, r2, r3
    mov r3, #-2147483648
    vmov d9, r2, r2
    vmov d18, r2, r3
    mov r2, #1
.l652_8:
    vmov s0, r0
    vmov.f64 d22, d16
    vcvt.f64.s32 d20, s0
    vmls.f64 d22, d20, d20
    vmov s0, r1
    vcvt.f64.s32 d21, s0
    vmul.f64 d20, d21, d8
    vmul.f64 d21, d19, d22
    vdiv.f64 d20, d21, d20
    vabs.f64 d21, d19
    vabs.f64 d19, d20
    vcmp.f64 d19, d21
    vmrs APSR_nzcv, fpscr
    bgt .l652_9
    vcmp.f64 d19, d17
    vmrs APSR_nzcv, fpscr
    bmi .l652_9
    vneg.f64 d19, d20
    tst r2, #2
    add r1, r1, #8
    add r0, r0, #2
    vseleq.f64 d19, d20, d19
    ands r3, r2, #1
    vseleq.f64 d21, d18, d19
    vseleq.f64 d19, d19, d18
    vadd.f64 d10, d10, d19
    add r2, r2, #1
    cmp r2, #60
    vadd.f64 d9, d9, d21
    vmov.f64 d19, d20
    bne .l652_8
    b .l652_9
.l652_7:
    vmov.f64 d10, #1.000000e+00
    vmov d9, r2, r2
.l652_9:
    add r2, sp, #16
    add r3, sp, #8
    mov r0, r7
    mov r1, r6
    bl sincos
    cmp r4, #0
    beq .l652_10
    vldr d16, [sp, #8]
    vldr d17, [sp, #16]
    vadd.f64 d18, d17, d16
    vsub.f64 d16, d17, d16
    vneg.f64 d17, d18
    b .l652_11
.l652_10:
    vldr d16, [sp, #8]
    vldr d18, [sp, #16]
    vsub.f64 d17, d18, d16
    vadd.f64 d16, d16, d18
.l652_11:
    cmp r5, #0
    beq .l652_12
    vmul.f64 d18, d10, d17
    vmla.f64 d18, d9, d16
    b .l652_13
.l652_12:
    vmul.f64 d18, d10, d16
    vmls.f64 d18, d9, d17
.l652_13:
    movw r0, #3543
    movw r1, #39789
    movt r0, #16354
    movt r1, #20546
    vmov d16, r1, r0
    mov r0, r7
    mov r1, r6
    vmul.f64 d8, d18, d16
    bl sqrt
    vmov d16, r0, r1
    vdiv.f64 d13, d8, d16
.l652_5:
    vmov r0, r1, d13
    add sp, sp, #40
    vpop {d8, d9, d10, d11, d12, d13, d14}
    pop {r4, r5, r6, r7, r8, pc}

j0:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    vabs.f64 d16, d0
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l653_0
    vmov.f64 d0, d16
    mov r1, #0
    b __lasm_bessel
.l653_0:
    vcmp.f64 d0, d0
    vmrs APSR_nzcv, fpscr
    vmov d16, r0, r0
    vselvs.f64 d0, d0, d16
    bx lr

j0.soft:
    movw r2, #0
    mov r3, #0
    movt r2, #32752
    vmov d16, r3, r2
    mov r2, r1
    bfc r2, #31, #1
    vmov d17, r0, r2
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bpl .l654_0
    mov r1, r2
    mov r2, #0
    b __lasm_bessel
.l654_0:
    vmov d16, r0, r1
    vmov d17, r3, r3
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    vselvs.f64 d16, d16, d17
    vmov r0, r1, d16
    bx lr

j1:
    push {r11, lr}
    vpush {d8}
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    vmov.f64 d8, d0
    vmov d16, r0, r1
    vabs.f64 d0, d0
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bpl .l655_0
    mov r1, #1044381696
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bpl .l655_1
    vmov.f64 d16, #5.000000e-01
    vmul.f64 d0, d8, d16
    b .l655_2
.l655_0:
    vcmp.f64 d8, d8
    vmrs APSR_nzcv, fpscr
    bvs .l655_3
    vmov r0, r1, d8
    mov r2, #0
    lsr r0, r1, #31
    mov r1, #0
    bfi r2, r0, #31, #1
    vmov d0, r1, r2
    b .l655_2
.l655_1:
    mov r0, #1
    mov r1, #0
    bl __lasm_bessel
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    vneg.f64 d16, d0
    vmovmi.f64 d0, d16
.l655_2:
    vpop {d8}
    pop {r11, pc}
.l655_3:
    vmov.f64 d0, d8
    b .l655_2

j1.soft:
    push {r11, lr}
    vpush {d8}
    mov r2, r1
    movw r1, #0
    movt r1, #32752
    mov r3, #0
    vmov d17, r3, r1
    mov r1, r2
    bfc r1, #31, #1
    vmov d8, r0, r2
    vmov d16, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l656_0
    mov r2, #1044381696
    vmov d17, r3, r2
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l656_1
    vmov.f64 d16, #5.000000e-01
    vmul.f64 d8, d8, d16
    b .l656_2
.l656_0:
    vcmp.f64 d8, d8
    vmrs APSR_nzcv, fpscr
    lsrvc r0, r2, #31
    movvc r1, #0
    bfivc r1, r0, #31, #1
    movvc r0, #0
    vpopvc {d8}
    popvc {r11, pc}
    b .l656_2
.l656_1:
    mov r2, #1
    bl __lasm_bessel
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    vmov d16, r0, r1
    eor r1, r1, #-2147483648
    vmov d17, r0, r1
    vmovmi.f64 d16, d17
    vmov.f64 d8, d16
.l656_2:
    vmov r0, r1, d8
    vpop {d8}
    pop {r11, pc}

y0:
    push {r11, lr}
    vmov r1, r2, d0
    movw lr, #65535
    movt lr, #15
    mov r12, #0
    bic r0, r2, #-2147483648
    sub r3, r0, #1048576
    movw r0, #0
    movt r0, #32736
    cmp r3, r0
    mov r0, #0
    mov r3, #0
    movwlo r0, #1
    cmn r2, #1
    movwgt r3, #1
    subs r1, r1, #1
    and r0, r0, r3
    sbc r2, r2, #0
    mvn r3, #0
    subs r1, r1, r3
    sbcs r1, r2, lr
    mov r1, #0
    movwlo r1, #1
    orrs r0, r1, r0
    beq .l657_0
    mov r0, #0
    mov r1, #1
    pop {r11, lr}
    b __lasm_bessel
.l657_0:
    vcmp.f64 d0, #0
    vmrs APSR_nzcv, fpscr
    movweq r0, #0
    movteq r0, #65520
    vmoveq d0, r12, r0
    popeq {r11, pc}
.l657_1:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    vmoveq d0, r0, r0
    popeq {r11, pc}
.l657_2:
    vcmp.f64 d0, #0
    movw r1, #0
    movt r1, #32760
    vmrs APSR_nzcv, fpscr
    vmov d16, r0, r1
    vmovmi.f64 d0, d16
    pop {r11, pc}

y0.soft:
    push {r4, r5, r11, lr}
    bic r3, r1, #-2147483648
    movw r2, #0
    sub r3, r3, #1048576
    movt r2, #32736
    cmp r3, r2
    mov r2, #0
    movwlo r2, #1
    cmn r1, #1
    mov r3, #0
    movw r4, #65535
    movwgt r3, #1
    and lr, r2, r3
    subs r3, r0, #1
    mvn r5, #0
    sbc r2, r1, #0
    subs r3, r3, r5
    movt r4, #15
    sbcs r2, r2, r4
    mov r2, #0
    vmov d16, r0, r1
    movwlo r2, #1
    mov r12, #0
    orrs r2, r2, lr
    beq .l658_0
    mov r2, #0
    mov r3, #1
    pop {r4, r5, r11, lr}
    b __lasm_bessel
.l658_0:
    vcmp.f64 d16, #0
    vmrs APSR_nzcv, fpscr
    bne .l658_1
    movw r0, #0
    movt r0, #65520
    vmov d16, r12, r0
    b .l658_2
.l658_1:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bne .l658_3
    vmov d16, r0, r0
    b .l658_2
.l658_3:
    vcmp.f64 d16, #0
    movw r1, #0
    movt r1, #32760
    vmrs APSR_nzcv, fpscr
    vmov d17, r0, r1
    vmovmi.f64 d16, d17
.l658_2:
    vmov r0, r1, d16
    pop {r4, r5, r11, pc}

y1:
    push {r11, lr}
    vmov r1, r2, d0
    movw lr, #65535
    movt lr, #15
    mov r12, #0
    bic r0, r2, #-2147483648
    sub r3, r0, #1048576
    movw r0, #0
    movt r0, #32736
    cmp r3, r0
    mov r0, #0
    mov r3, #0
    movwlo r0, #1
    cmn r2, #1
    movwgt r3, #1
    subs r1, r1, #1
    and r0, r0, r3
    sbc r2, r2, #0
    mvn r3, #0
    subs r1, r1, r3
    sbcs r1, r2, lr
    mov r1, #0
    movwlo r1, #1
    orrs r0, r1, r0
    beq .l659_0
    movw r0, #0
    movt r0, #15504
    vmov d16, r12, r0
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bpl .l659_1
    movw r0, #8699
    movw r1, #11544
    movt r0, #16377
    movt r1, #21572
    vmov d16, r1, r0
    vmov.f64 d17, #-1.000000e+00
    vmul.f64 d16, d0, d16
    vdiv.f64 d0, d17, d16
    pop {r11, pc}
.l659_0:
    vcmp.f64 d0, #0
    vmrs APSR_nzcv, fpscr
    movweq r0, #0
    movteq r0, #65520
    vmoveq d0, r12, r0
    popeq {r11, pc}
.l659_2:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    vmoveq d0, r0, r0
    popeq {r11, pc}
.l659_3:
    vcmp.f64 d0, #0
    movw r1, #0
    movt r1, #32760
    vmrs APSR_nzcv, fpscr
    vmov d16, r0, r1
    vmovmi.f64 d0, d16
    pop {r11, pc}
.l659_1:
    mov r0, #1
    mov r1, #1
    pop {r11, lr}
    b __lasm_bessel

y1.soft:
    push {r4, r5, r11, lr}
    bic r3, r1, #-2147483648
    movw r2, #0
    sub r3, r3, #1048576
    movt r2, #32736
    cmp r3, r2
    mov r2, #0
    movwlo r2, #1
    cmn r1, #1
    mov r3, #0
    movw r4, #65535
    movwgt r3, #1
    and lr, r2, r3
    subs r3, r0, #1
    mvn r5, #0
    sbc r2, r1, #0
    subs r3, r3, r5
    movt r4, #15
    sbcs r2, r2, r4
    mov r2, #0
    vmov d16, r0, r1
    movwlo r2, #1
    mov r12, #0
    orrs r2, r2, lr
    beq .l660_0
    movw r2, #0
    movt r2, #15504
    vmov d17, r12, r2
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l660_1
    movw r0, #8699
    movw r1, #11544
    movt r0, #16377
    movt r1, #21572
    vmov d17, r1, r0
    vmul.f64 d16, d16, d17
    vmov.f64 d17, #-1.000000e+00
    vdiv.f64 d16, d17, d16
    b .l660_2
.l660_0:
    vcmp.f64 d16, #0
    vmrs APSR_nzcv, fpscr
    bne .l660_3
    movw r0, #0
    movt r0, #65520
    vmov d16, r12, r0
    b .l660_2
.l660_1:
    mov r2, #1
    mov r3, #1
    pop {r4, r5, r11, lr}
    b __lasm_bessel
.l660_3:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bne .l660_4
    vmov d16, r0, r0
    b .l660_2
.l660_4:
    vcmp.f64 d16, #0
    movw r1, #0
    movt r1, #32760
    vmrs APSR_nzcv, fpscr
    vmov d17, r0, r1
    vmovmi.f64 d16, d17
.l660_2:
    vmov r0, r1, d16
    pop {r4, r5, r11, pc}

jn:
    push {r4, r5, r6, lr}
    vpush {d8, d9, d10, d11, d12, d13, d14}
    vcmp.f64 d0, d0
    vmov.f64 d16, d0
    vmrs APSR_nzcv, fpscr
    bvs .l661_0
    vneg.f64 d17, d16
    cmp r0, #0
    mov r4, r0
    rsbmi r4, r0, #0
    vselge.f64 d8, d16, d17
    cmp r4, #1
    bhi .l661_1
    cmp r0, #0
    beq .l661_2
    vmov.f64 d0, d8
    vpop {d8, d9, d10, d11, d12, d13, d14}
    pop {r4, r5, r6, lr}
    b j1
.l661_1:
    vmov r0, r1, d16
    bic r1, r1, #-2147483648
    orrs r2, r0, r1
    eor r1, r1, #267386880
    eor r1, r1, #1879048192
    movwne r2, #1
    orrs r0, r0, r1
    movwne r0, #1
    tst r2, r0
    bne .l661_3
    vmov r0, r1, d8
    mov r2, #0
    mov r0, #0
    tst r4, #1
    vmov d16, r0, r0
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d17, r0, r2
    vseleq.f64 d16, d16, d17
    b .l661_0
.l661_3:
    vmov s0, r4
    vabs.f64 d9, d16
    vcvt.f64.s32 d16, s0
    vcmp.f64 d9, d16
    vmrs APSR_nzcv, fpscr
    bge .l661_4
    movw r0, #0
    mov r6, #0
    movt r0, #16452
    vmov.f64 d18, #2.000000e+00
    vmov d17, r6, r0
    vdiv.f64 d10, d18, d9
    vmul.f64 d0, d16, d17
    bl sqrt
    vadd.f64 d16, d0, d0
    vcvt.s32.f64 s0, d16
    vmov r0, s0
    vmov d11, r6, r6
    vmov.f64 d12, d11
    add r0, r4, r0
    add r1, r0, #60
    cmp r1, r4
    blt .l661_5
    vmov.f64 d16, #1.000000e+00
    add r0, r0, #61
    vmov d12, r6, r6
.l661_6:
    sub r0, r0, #1
    cmp r0, r4
    vmov s0, r0
    vcvt.f64.s32 d17, s0
    vnmls.f64 d12, d10, d17
    vdiv.f64 d12, d16, d12
    bgt .l661_6
.l661_5:
    vmov.f64 d16, #1.000000e+00
    movw r1, #0
    movt r1, #53936
    movw r5, #0
    movt r5, #11568
    add r0, r4, #1
    vmov d18, r6, r1
    movw r1, #0
    vmov.f64 d13, d16
    movt r1, #21168
    vmov.f64 d20, d12
    vmov d17, r6, r5
    vmov d19, r6, r1
.l661_7:
    sub r1, r0, #2
    vadd.f64 d23, d11, d16
    mov r2, #0
    sub r0, r0, #1
    vmov s0, r1
    mov r1, #0
    vcvt.f64.s32 d21, s0
    vmul.f64 d21, d10, d21
    vnmls.f64 d20, d13, d21
    vcmp.f64 d20, d18
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d20, d19
    vmul.f64 d21, d13, d17
    vmul.f64 d22, d20, d17
    movwmi r1, #1
    vmrs APSR_nzcv, fpscr
    movwgt r2, #1
    orrs r1, r2, r1
    vseleq.f64 d14, d13, d21
    vseleq.f64 d13, d20, d22
    vmov.f64 d20, d14
    vseleq.f64 d11, d11, d23
    cmp r0, #2
    bgt .l661_7
    vmov.f64 d0, d9
    mov r0, #0
    mov r1, #0
    mov r6, #0
    bl __lasm_bessel
    mov r0, #1044381696
    vmov.f64 d10, d0
    vmov d16, r6, r0
    vcmp.f64 d9, d16
    vmrs APSR_nzcv, fpscr
    bpl .l661_8
    vmov.f64 d16, #5.000000e-01
    vmul.f64 d0, d9, d16
    b .l661_9
.l661_2:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    vabs.f64 d0, d16
    vmov d17, r0, r1
    vcmp.f64 d0, d17
    vmrs APSR_nzcv, fpscr
    bpl .l661_10
    mov r1, #0
    vpop {d8, d9, d10, d11, d12, d13, d14}
    pop {r4, r5, r6, lr}
    b __lasm_bessel
.l661_4:
    vmov.f64 d0, d9
    mov r0, #0
    mov r1, #0
    bl __lasm_bessel
    vmov.f64 d10, d0
    mov r0, #1
    mov r1, #0
    vmov.f64 d0, d9
    bl __lasm_bessel
    sub r0, r4, #1
    mov r1, #2
.l661_11:
    vmov.f64 d16, d0
    subs r0, r0, #1
    vmov s0, r1
    add r1, r1, #2
    vcvt.f64.s32 d17, s0
    vdiv.f64 d17, d17, d9
    vmov.f64 d0, d10
    vnmls.f64 d0, d16, d17
    vmov.f64 d10, d16
    bne .l661_11
.l661_12:
    vneg.f64 d16, d0
    tst r4, #1
    vcmp.f64 d8, #0
    vseleq.f64 d16, d0, d16
    vmrs APSR_nzcv, fpscr
    vmovpl.f64 d16, d0
    b .l661_0
.l661_10:
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    vmov d17, r0, r0
    vselvs.f64 d16, d16, d17
.l661_0:
    vmov.f64 d0, d16
    vpop {d8, d9, d10, d11, d12, d13, d14}
    pop {r4, r5, r6, pc}
.l661_8:
    vmov.f64 d0, d9
    mov r0, #1
    mov r1, #0
    bl __lasm_bessel
.l661_9:
    vdiv.f64 d16, d0, d14
    vdiv.f64 d17, d10, d13
    vabs.f64 d18, d0
    vabs.f64 d19, d10
    vcmp.f64 d19, d18
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d11, #0
    vselge.f64 d16, d17, d16
    vmrs APSR_nzcv, fpscr
    vmul.f64 d0, d12, d16
    ble .l661_12
    vcmp.f64 d0, #0
    vmrs APSR_nzcv, fpscr
    beq .l661_12
    vmov.f64 d17, #-1.000000e+00
    mov r0, #0
    vmov d16, r0, r5
.l661_13:
    vadd.f64 d11, d11, d17
    vmul.f64 d0, d0, d16
    vcmp.f64 d11, #0
    vmrs APSR_nzcv, fpscr
    ble .l661_12
    vcmp.f64 d0, #0
    vmrs APSR_nzcv, fpscr
    bne .l661_13
    b .l661_12

jn.soft:
    push {r4, r5, r6, r7, r8, lr}
    vpush {d8, d9, d10, d11, d12, d13, d14}
    vmov d16, r2, r3
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    bvs .l662_0
    vneg.f64 d17, d16
    cmp r0, #0
    mov r6, r0
    rsbmi r6, r0, #0
    vselge.f64 d8, d16, d17
    cmp r6, #1
    bhi .l662_1
    cmp r0, #0
    beq .l662_2
    vmov r0, r1, d8
    vpop {d8, d9, d10, d11, d12, d13, d14}
    pop {r4, r5, r6, r7, r8, lr}
    b j1
.l662_1:
    bic r0, r3, #-2147483648
    orrs r1, r2, r0
    eor r0, r0, #267386880
    eor r0, r0, #1879048192
    movwne r1, #1
    orrs r0, r2, r0
    movwne r0, #1
    tst r1, r0
    bne .l662_3
    vmov r0, r1, d8
    mov r2, #0
    mov r0, #0
    tst r6, #1
    vmov d16, r0, r0
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d17, r0, r2
    vseleq.f64 d16, d16, d17
    b .l662_0
.l662_3:
    vmov s0, r6
    vabs.f64 d9, d16
    vcvt.f64.s32 d16, s0
    vcmp.f64 d9, d16
    vmrs APSR_nzcv, fpscr
    bge .l662_4
    movw r0, #0
    mov r4, #0
    movt r0, #16452
    vmov d17, r4, r0
    vmul.f64 d16, d16, d17
    vmov r0, r1, d16
    vmov.f64 d17, #2.000000e+00
    vdiv.f64 d12, d17, d9
    bl sqrt
    vmov d16, r0, r1
    vmov d10, r4, r4
    vadd.f64 d16, d16, d16
    vcvt.s32.f64 s0, d16
    vmov r0, s0
    vmov.f64 d11, d10
    add r0, r6, r0
    add r1, r0, #60
    cmp r1, r6
    blt .l662_5
    vmov.f64 d16, #1.000000e+00
    add r0, r0, #61
    vmov d11, r4, r4
.l662_6:
    sub r0, r0, #1
    cmp r0, r6
    vmov s0, r0
    vcvt.f64.s32 d17, s0
    vnmls.f64 d11, d12, d17
    vdiv.f64 d11, d16, d11
    bgt .l662_6
.l662_5:
    vmov.f64 d16, #1.000000e+00
    movw r1, #0
    movt r1, #53936
    movw r8, #0
    movt r8, #11568
    add r0, r6, #1
    vmov d18, r4, r1
    movw r1, #0
    vmov.f64 d13, d16
    movt r1, #21168
    vmov.f64 d20, d11
    vmov d17, r4, r8
    vmov d19, r4, r1
.l662_7:
    sub r1, r0, #2
    vadd.f64 d23, d10, d16
    mov r2, #0
    sub r0, r0, #1
    vmov s0, r1
    mov r1, #0
    vcvt.f64.s32 d21, s0
    vmul.f64 d21, d12, d21
    vnmls.f64 d20, d13, d21
    vcmp.f64 d20, d18
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d20, d19
    vmul.f64 d21, d13, d17
    vmul.f64 d22, d20, d17
    movwmi r1, #1
    vmrs APSR_nzcv, fpscr
    movwgt r2, #1
    orrs r1, r2, r1
    vseleq.f64 d14, d13, d21
    vseleq.f64 d13, d20, d22
    vmov.f64 d20, d14
    vseleq.f64 d10, d10, d23
    cmp r0, #2
    bgt .l662_7
    vmov r5, r4, d9
    mov r2, #0
    mov r3, #0
    mov r7, #0
    mov r0, r5
    mov r1, r4
    bl __lasm_bessel
    mov r2, #1044381696
    vmov d12, r0, r1
    vmov d16, r7, r2
    vcmp.f64 d9, d16
    vmrs APSR_nzcv, fpscr
    bpl .l662_8
    vmov.f64 d16, #5.000000e-01
    vmul.f64 d16, d9, d16
    b .l662_9
.l662_2:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    vabs.f64 d17, d16
    vmov d18, r0, r1
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l662_10
    vmov r0, r1, d17
    mov r2, #0
    mov r3, #0
    vpop {d8, d9, d10, d11, d12, d13, d14}
    pop {r4, r5, r6, r7, r8, lr}
    b __lasm_bessel
.l662_4:
    vmov r4, r5, d9
    mov r2, #0
    mov r3, #0
    mov r0, r4
    mov r1, r5
    bl __lasm_bessel
    mov r8, r0
    mov r7, r1
    mov r0, r4
    mov r1, r5
    mov r2, #1
    mov r3, #0
    bl __lasm_bessel
    vmov d17, r0, r1
    sub r2, r6, #1
    vmov d16, r8, r7
    mov r0, #2
.l662_11:
    vmov s0, r0
    add r0, r0, #2
    subs r2, r2, #1
    vmov.f64 d18, d17
    vcvt.f64.s32 d17, s0
    vdiv.f64 d19, d17, d9
    vmov.f64 d17, d16
    vnmls.f64 d17, d18, d19
    vmov.f64 d16, d18
    bne .l662_11
.l662_12:
    vneg.f64 d16, d17
    tst r6, #1
    vcmp.f64 d8, #0
    vseleq.f64 d16, d17, d16
    vmrs APSR_nzcv, fpscr
    vmovpl.f64 d16, d17
    b .l662_0
.l662_10:
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    vmov d17, r0, r0
    vselvs.f64 d16, d16, d17
.l662_0:
    vmov r0, r1, d16
    vpop {d8, d9, d10, d11, d12, d13, d14}
    pop {r4, r5, r6, r7, r8, pc}
.l662_8:
    mov r0, r5
    mov r1, r4
    mov r2, #1
    mov r3, #0
    bl __lasm_bessel
    vmov d16, r0, r1
.l662_9:
    vdiv.f64 d17, d16, d14
    vdiv.f64 d18, d12, d13
    vabs.f64 d16, d16
    vabs.f64 d19, d12
    vcmp.f64 d19, d16
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d10, #0
    vselge.f64 d16, d18, d17
    vmrs APSR_nzcv, fpscr
    vmul.f64 d17, d11, d16
    ble .l662_12
    vcmp.f64 d17, #0
    vmrs APSR_nzcv, fpscr
    beq .l662_12
    vmov.f64 d18, #-1.000000e+00
    mov r0, #0
    vmov d16, r0, r8
.l662_13:
    vadd.f64 d10, d10, d18
    vmul.f64 d17, d17, d16
    vcmp.f64 d10, #0
    vmrs APSR_nzcv, fpscr
    ble .l662_12
    vcmp.f64 d17, #0
    vmrs APSR_nzcv, fpscr
    bne .l662_13
    b .l662_12

yn:
    push {r4, r5, r6, lr}
    vpush {d8, d9}
    mov r4, r0
    vmov r0, r1, d0
    movw r3, #0
    mvn r5, #0
    movt r3, #32736
    mov r6, #0
    vmov.f64 d8, d0
    bic r2, r1, #-2147483648
    sub r2, r2, #1048576
    cmp r2, r3
    mov r2, #0
    movwlo r2, #1
    cmn r1, #1
    mov r3, #0
    movwgt r3, #1
    subs r0, r0, #1
    and r2, r2, r3
    movw r3, #65535
    sbc r1, r1, #0
    subs r0, r0, r5
    movt r3, #15
    sbcs r0, r1, r3
    movwlo r6, #1
    orr r0, r6, r2
    cmp r4, #0
    mov r6, r4
    rsbmi r6, r4, #0
    and r5, r4, #-2147483647
    cmp r0, #0
    beq .l663_0
    vmov.f64 d0, d8
    bl y0
    vmov.f64 d9, d0
    vmov.f64 d0, d8
    bl y1
    cmp r4, #0
    beq .l663_1
    cmp r6, #2
    blo .l663_2
    movw r0, #0
    mov r1, #0
    movt r0, #65520
    vmov d16, r1, r0
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l663_2
    mov r0, #2
    mov r1, #2
.l663_3:
    vmov.f64 d17, d0
    cmp r1, r6
    vmov s0, r0
    vcvt.f64.s32 d18, s0
    vdiv.f64 d18, d18, d8
    vnmls.f64 d9, d17, d18
    bhs .l663_4
    vcmp.f64 d9, d16
    add r0, r0, #2
    add r1, r1, #1
    vmov.f64 d0, d9
    vmov.f64 d9, d17
    vmrs APSR_nzcv, fpscr
    bgt .l663_3
    b .l663_2
.l663_0:
    vcmp.f64 d8, #0
    mov r0, #0
    vmrs APSR_nzcv, fpscr
    bne .l663_5
    movw r1, #0
    movt r1, #65520
    vmov d16, r0, r1
    b .l663_6
.l663_5:
    movw r1, #0
    movt r1, #32752
    vmov d16, r0, r1
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    bne .l663_7
    vmov d16, r0, r0
    b .l663_6
.l663_4:
    vmov.f64 d0, d9
.l663_2:
    vneg.f64 d16, d0
    cmp r5, #-2147483647
    vseleq.f64 d9, d16, d0
    b .l663_1
.l663_7:
    vcmp.f64 d8, #0
    movw r0, #0
    movt r0, #32760
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov d17, r1, r0
    vmov.f64 d16, d8
    vmovmi.f64 d16, d17
.l663_6:
    vneg.f64 d17, d16
    cmp r5, #-2147483647
    vcmp.f64 d8, #0
    vseleq.f64 d17, d17, d16
    vmrs APSR_nzcv, fpscr
    vseleq.f64 d9, d17, d16
.l663_1:
    vmov.f64 d0, d9
    vpop {d8, d9}
    pop {r4, r5, r6, pc}

yn.soft:
    push {r4, r5, r6, r7, r8, lr}
    vpush {d8, d9}
    bic r1, r3, #-2147483648
    mov r6, r2
    movw r2, #0
    sub r1, r1, #1048576
    movt r2, #32736
    cmp r1, r2
    mov r1, #0
    mov r2, #0
    movwlo r1, #1
    cmn r3, #1
    movwgt r2, #1
    and r1, r1, r2
    subs r2, r6, #1
    mov r5, r3
    movw r12, #65535
    sbc r3, r3, #0
    mvn r4, #0
    subs r2, r2, r4
    mov r7, r0
    movt r12, #15
    mov r0, #0
    sbcs r2, r3, r12
    movwlo r0, #1
    cmp r7, #0
    mov r4, r7
    orr r0, r0, r1
    rsbmi r4, r7, #0
    vmov d8, r6, r5
    and r8, r7, #-2147483647
    cmp r0, #0
    beq .l664_0
    mov r0, r6
    mov r1, r5
    bl y0
    vmov d9, r0, r1
    mov r0, r6
    mov r1, r5
    bl y1
    cmp r7, #0
    beq .l664_1
    vmov d16, r0, r1
    cmp r4, #2
    blo .l664_2
    movw r0, #0
    mov r1, #0
    movt r0, #65520
    vmov d17, r1, r0
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    ble .l664_2
    mov r0, #2
    mov r1, #2
.l664_3:
    vmov s0, r0
    cmp r1, r4
    vmov.f64 d18, d16
    vcvt.f64.s32 d16, s0
    vdiv.f64 d16, d16, d8
    vnmls.f64 d9, d18, d16
    bhs .l664_4
    vcmp.f64 d9, d17
    add r0, r0, #2
    add r1, r1, #1
    vmov.f64 d16, d9
    vmov.f64 d9, d18
    vmrs APSR_nzcv, fpscr
    bgt .l664_3
    b .l664_2
.l664_0:
    vcmp.f64 d8, #0
    mov r0, #0
    vmrs APSR_nzcv, fpscr
    bne .l664_5
    movw r1, #0
    movt r1, #65520
    vmov d16, r0, r1
    b .l664_6
.l664_5:
    movw r1, #0
    movt r1, #32752
    vmov d16, r0, r1
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    bne .l664_7
    vmov d16, r0, r0
    b .l664_6
.l664_4:
    vmov.f64 d16, d9
.l664_2:
    vneg.f64 d17, d16
    cmp r8, #-2147483647
    b .l664_8
.l664_7:
    vcmp.f64 d8, #0
    movw r0, #0
    movt r0, #32760
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov d17, r1, r0
    vmov.f64 d16, d8
    vmovmi.f64 d16, d17
.l664_6:
    vneg.f64 d17, d16
    cmp r8, #-2147483647
    vcmp.f64 d8, #0
    vseleq.f64 d17, d17, d16
    vmrs APSR_nzcv, fpscr
.l664_8:
    vseleq.f64 d9, d17, d16
.l664_1:
    vmov r0, r1, d9
    vpop {d8, d9}
    pop {r4, r5, r6, r7, r8, pc}

jnf:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl jn
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

jnf.soft:
    push {r11, lr}
    vmov s0, r1
    vcvt.f64.f32 d16, s0
    vmov r2, r3, d16
    bl jn
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

ynf:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl yn
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

ynf.soft:
    push {r11, lr}
    vmov s0, r1
    vcvt.f64.f32 d16, s0
    vmov r2, r3, d16
    bl yn
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

expf:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    mov r0, #0
    vmov d1, r0, r0
    bl __lasm_exp
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

expf.soft:
    push {r11, lr}
    vmov s0, r0
    mov r2, #0
    mov r3, #0
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl __lasm_exp
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

exp2f:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl exp2
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

exp2f.soft:
    push {r11, lr}
    vmov s0, r0
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl exp2
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

exp10f:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl exp10
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

exp10f.soft:
    push {r11, lr}
    vmov s0, r0
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl exp10
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

expm1f:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl expm1
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

expm1f.soft:
    push {r11, lr}
    vmov s0, r0
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl expm1
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

logf:
    vmov.f32 s2, s0
    movw r3, #0
    vcvt.f64.f32 d0, s0
    movt r3, #32736
    vmov r0, r1, d0
    bic r0, r1, #-2147483648
    sub r2, r0, #1048576
    mov r0, #0
    cmp r2, r3
    mov r2, #0
    movwlo r2, #1
    cmn r1, #1
    mov r1, #0
    movwgt r1, #1
    tst r2, r1
    beq .l677_0
    push {r11, lr}
    vmov d1, r0, r0
    bl __lasm_log
    pop {r11, lr}
    b .l677_1
.l677_0:
    vcmp.f32 s2, #0
    movw r1, #0
    vmrs APSR_nzcv, fpscr
    movt r1, #32760
    vmov d16, r0, r1
    movw r1, #0
    movt r1, #65520
    vmovmi.f64 d0, d16
    vmov d16, r0, r1
    vseleq.f64 d0, d16, d0
.l677_1:
    vcvt.f32.f64 s0, d0
    bx lr

logf.soft:
    push {r11, lr}
    vmov s0, r0
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl log
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

log2f:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl log2
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

log2f.soft:
    push {r11, lr}
    vmov s0, r0
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl log2
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

log10f:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl log10
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

log10f.soft:
    push {r11, lr}
    vmov s0, r0
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl log10
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

log1pf:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl log1p
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

log1pf.soft:
    push {r11, lr}
    vmov s0, r0
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl log1p
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

cbrtf:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl cbrt
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

cbrtf.soft:
    push {r11, lr}
    vmov s0, r0
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl cbrt
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

sinhf:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl sinh
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

sinhf.soft:
    push {r11, lr}
    vmov s0, r0
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl sinh
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

coshf:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl cosh
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

coshf.soft:
    push {r11, lr}
    vmov s0, r0
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl cosh
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

tanhf:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl tanh
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

tanhf.soft:
    push {r11, lr}
    vmov s0, r0
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl tanh
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

asinhf:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl asinh
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

asinhf.soft:
    push {r11, lr}
    vmov s0, r0
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl asinh
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

acoshf:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl acosh
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

acoshf.soft:
    push {r11, lr}
    vmov s0, r0
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl acosh
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

atanhf:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl atanh
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

atanhf.soft:
    push {r11, lr}
    vmov s0, r0
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl atanh
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

sinf:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl sin
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

sinf.soft:
    push {r11, lr}
    vmov s0, r0
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl sin
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

cosf:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl cos
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

cosf.soft:
    push {r11, lr}
    vmov s0, r0
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl cos
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

tanf:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl tan
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

tanf.soft:
    push {r11, lr}
    vmov s0, r0
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl tan
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

asinf:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl asin
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

asinf.soft:
    push {r11, lr}
    vmov s0, r0
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl asin
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

acosf:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl acos
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

acosf.soft:
    push {r11, lr}
    vmov s0, r0
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl acos
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

atanf:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl atan
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

atanf.soft:
    push {r11, lr}
    vmov s0, r0
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl atan
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

erff:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl erf
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

erff.soft:
    push {r11, lr}
    vmov s0, r0
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl erf
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

erfcf:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl erfc
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

erfcf.soft:
    push {r11, lr}
    vmov s0, r0
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl erfc
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

tgammaf:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl tgamma
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

tgammaf.soft:
    push {r11, lr}
    vmov s0, r0
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl tgamma
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

lgammaf:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    movw r0, :lower16:signgam
    movt r0, :upper16:signgam
    bl lgamma_r
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

lgammaf.soft:
    push {r11, lr}
    vmov s0, r0
    movw r2, :lower16:signgam
    movt r2, :upper16:signgam
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl lgamma_r
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

j0f:
    vcvt.f64.f32 d17, s0
    movw r1, #0
    movt r1, #32752
    mov r0, #0
    vmov d18, r0, r1
    vabs.f64 d16, d17
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bpl .l719_0
    push {r11, lr}
    vmov.f64 d0, d16
    mov r0, #0
    mov r1, #0
    bl __lasm_bessel
    pop {r11, lr}
    b .l719_1
.l719_0:
    vcmp.f32 s0, s0
    vmrs APSR_nzcv, fpscr
    vmov d16, r0, r0
    vselvs.f64 d0, d17, d16
.l719_1:
    vcvt.f32.f64 s0, d0
    bx lr

j0f.soft:
    vmov s0, r0
    movw r1, #0
    movt r1, #32752
    mov r0, #0
    vcvt.f64.f32 d16, s0
    vmov d18, r0, r1
    vabs.f64 d17, d16
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l720_0
    push {r11, lr}
    vmov r0, r1, d17
    mov r2, #0
    mov r3, #0
    bl __lasm_bessel
    vmov d16, r0, r1
    pop {r11, lr}
    b .l720_1
.l720_0:
    vcmp.f32 s0, s0
    vmrs APSR_nzcv, fpscr
    vmov d17, r0, r0
    vselvs.f64 d16, d16, d17
.l720_1:
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    bx lr

j1f:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl j1
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

j1f.soft:
    push {r11, lr}
    vmov s0, r0
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl j1
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

y0f:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl y0
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

y0f.soft:
    push {r11, lr}
    vmov s0, r0
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl y0
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

y1f:
    push {r11, lr}
    vcvt.f64.f32 d0, s0
    bl y1
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

y1f.soft:
    push {r11, lr}
    vmov s0, r0
    vcvt.f64.f32 d16, s0
    vmov r0, r1, d16
    bl y1
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

atan2f:
    push {r11, lr}
    vcvt.f64.f32 d16, s0
    vcvt.f64.f32 d1, s1
    vmov.f64 d0, d16
    bl atan2
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

atan2f.soft:
    push {r11, lr}
    vmov s0, r0
    vmov s2, r1
    vcvt.f64.f32 d16, s0
    vcvt.f64.f32 d17, s2
    vmov r0, r1, d16
    vmov r2, r3, d17
    bl atan2
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

powf:
    push {r11, lr}
    vcvt.f64.f32 d16, s0
    vcvt.f64.f32 d1, s1
    vmov.f64 d0, d16
    bl pow
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

powf.soft:
    push {r11, lr}
    vmov s0, r0
    vmov s2, r1
    vcvt.f64.f32 d16, s0
    vcvt.f64.f32 d17, s2
    vmov r0, r1, d16
    vmov r2, r3, d17
    bl pow
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

fmodf:
    push {r11, lr}
    vcvt.f64.f32 d16, s0
    vcvt.f64.f32 d1, s1
    vmov.f64 d0, d16
    bl fmod
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

fmodf.soft:
    push {r11, lr}
    vmov s0, r0
    vmov s2, r1
    vcvt.f64.f32 d16, s0
    vcvt.f64.f32 d17, s2
    vmov r0, r1, d16
    vmov r2, r3, d17
    bl fmod
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

remainderf:
    push {r11, lr}
    sub sp, sp, #8
    vcvt.f64.f32 d16, s0
    add r0, sp, #4
    vcvt.f64.f32 d1, s1
    vmov.f64 d0, d16
    bl remquo
    vcvt.f32.f64 s0, d0
    add sp, sp, #8
    pop {r11, pc}

remainderf.soft:
    push {r11, lr}
    sub sp, sp, #8
    vmov s0, r0
    add r12, sp, #4
    vmov s2, r1
    str r12, [sp]
    vcvt.f64.f32 d16, s0
    vcvt.f64.f32 d17, s2
    vmov r0, r1, d16
    vmov r2, r3, d17
    bl remquo
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    add sp, sp, #8
    pop {r11, pc}

remquof:
    push {r11, lr}
    vcvt.f64.f32 d16, s0
    vcvt.f64.f32 d1, s1
    vmov.f64 d0, d16
    bl remquo
    vcvt.f32.f64 s0, d0
    pop {r11, pc}

remquof.soft:
    push {r11, lr}
    sub sp, sp, #8
    vmov s2, r1
    str r2, [sp]
    vmov s0, r0
    vcvt.f64.f32 d17, s2
    vcvt.f64.f32 d16, s0
    vmov r12, r3, d17
    vmov r0, r1, d16
    mov r2, r12
    bl remquo
    vmov d16, r0, r1
    vcvt.f32.f64 s0, d16
    vmov r0, s0
    add sp, sp, #8
    pop {r11, pc}

sincosf:
    push {r4, r5, r11, lr}
    sub sp, sp, #16
    vcvt.f64.f32 d0, s0
    mov r5, r0
    add r0, sp, #8
    mov r4, r1
    mov r1, sp
    bl sincos
    vldr d16, [sp, #8]
    vldr d17, [sp]
    vcvt.f32.f64 s0, d16
    vcvt.f32.f64 s2, d17
    vstr s0, [r5]
    vstr s2, [r4]
    add sp, sp, #16
    pop {r4, r5, r11, pc}

sincosf.soft:
    push {r4, r5, r11, lr}
    sub sp, sp, #16
    vmov s0, r0
    mov r5, r1
    mov r4, r2
    add r2, sp, #8
    vcvt.f64.f32 d16, s0
    mov r3, sp
    vmov r0, r1, d16
    bl sincos
    vldr d16, [sp, #8]
    vldr d17, [sp]
    vcvt.f32.f64 s0, d16
    vcvt.f32.f64 s2, d17
    vstr s0, [r5]
    vstr s2, [r4]
    add sp, sp, #16
    pop {r4, r5, r11, pc}

acosl:
    b acos

acoshl:
    b acosh

asinl:
    b asin

asinhl:
    b asinh

atanl:
    b atan

atanhl:
    b atanh

cbrtl:
    b cbrt

ceill:
    b ceil

cosl:
    b cos

coshl:
    b cosh

erfl:
    b erf

erfcl:
    b erfc

expl:
    mov r0, #0
    vmov d1, r0, r0
    b __lasm_exp

expl.soft:
    mov r2, #0
    mov r3, #0
    b __lasm_exp

exp10l:
    b exp10

exp2l:
    b exp2

expm1l:
    b expm1

fabsl:
    b fabs

floorl:
    b floor

logl:
    push {r11, lr}
    vmov r1, r2, d0
    movw lr, #65535
    movt lr, #15
    mov r12, #0
    bic r0, r2, #-2147483648
    sub r3, r0, #1048576
    movw r0, #0
    movt r0, #32736
    cmp r3, r0
    mov r0, #0
    mov r3, #0
    movwlo r0, #1
    cmn r2, #1
    movwgt r3, #1
    subs r1, r1, #1
    and r0, r0, r3
    sbc r2, r2, #0
    mvn r3, #0
    subs r1, r1, r3
    sbcs r1, r2, lr
    mov r1, #0
    movwlo r1, #1
    orrs r0, r1, r0
    beq .l762_0
    vmov d1, r12, r12
    bl __lasm_log
    pop {r11, pc}
.l762_0:
    vcmp.f64 d0, #0
    movw r0, #0
    movt r0, #32760
    vmrs APSR_nzcv, fpscr
    vmov d16, r12, r0
    movw r0, #0
    movt r0, #65520
    vmovmi.f64 d0, d16
    vmov d16, r12, r0
    vseleq.f64 d0, d16, d0
    pop {r11, pc}

logl.soft:
    b log

log10l:
    b log10

lgammal:
    movw r0, :lower16:signgam
    movt r0, :upper16:signgam
    b lgamma_r

lgammal.soft:
    movw r2, :lower16:signgam
    movt r2, :upper16:signgam
    b lgamma_r

log1pl:
    b log1p

log2l:
    b log2

logbl:
    vcmp.f64 d0, #0
    mov r0, #0
    vmrs APSR_nzcv, fpscr
    movweq r1, #0
    movteq r1, #65520
    vmoveq d0, r0, r1
    bxeq lr
.l769_0:
    movw r1, #0
    vabs.f64 d16, d0
    movt r1, #32752
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l769_1
    movw r0, #0
    mov r1, #0
    movt r0, #17232
    vmov d17, r1, r0
    mov r0, #1048576
    vmov d18, r1, r0
    vcmp.f64 d18, d16
    vmrs APSR_nzcv, fpscr
    vmul.f64 d17, d0, d17
    vcmp.f64 d16, d18
    vselgt.f64 d17, d17, d0
    vmrs APSR_nzcv, fpscr
    vmov r0, r1, d17
    movw r0, #64459
    movt r0, #65535
    add r0, r0, #54
    movwmi r0, #64459
    movtmi r0, #65535
    ubfx r1, r1, #20, #11
    add r0, r1, r0
    vmov s0, r0
    vcvt.f64.s32 d0, s0
    bx lr
.l769_1:
    vmul.f64 d0, d0, d0
    bx lr

logbl.soft:
    vmov d16, r0, r1
    mov r0, #0
    vcmp.f64 d16, #0
    vmrs APSR_nzcv, fpscr
    bne .l770_0
    movw r1, #0
    movt r1, #65520
    vmov d16, r0, r1
    b .l770_1
.l770_0:
    movw r1, #0
    vabs.f64 d17, d16
    movt r1, #32752
    vmov d18, r0, r1
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l770_2
    movw r0, #0
    mov r1, #0
    movt r0, #17232
    vmov d18, r1, r0
    mov r0, #1048576
    vmov d19, r1, r0
    vcmp.f64 d19, d17
    vmrs APSR_nzcv, fpscr
    vmul.f64 d18, d16, d18
    vcmp.f64 d17, d19
    vselgt.f64 d16, d18, d16
    vmrs APSR_nzcv, fpscr
    vmov r0, r1, d16
    movw r0, #64459
    movt r0, #65535
    add r0, r0, #54
    movwmi r0, #64459
    movtmi r0, #65535
    ubfx r1, r1, #20, #11
    add r0, r1, r0
    vmov s0, r0
    vcvt.f64.s32 d16, s0
    b .l770_1
.l770_2:
    vmul.f64 d16, d16, d16
.l770_1:
    vmov r0, r1, d16
    bx lr

nearbyintl:
    b rint

rintl:
    b rint

roundl:
    movw r1, #0
    mov r0, #0
    movt r1, #17200
    vabs.f64 d17, d0
    vmov d16, r0, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l773_0:
    vmov.f64 d16, #1.000000e+00
    vmov r12, r3, d16
    vrintz.f64 d16, d0
    vsub.f64 d17, d0, d16
    vmov.f64 d18, #5.000000e-01
    vabs.f64 d17, d17
    vmov r1, r2, d0
    vcmp.f64 d17, d18
    mov r1, #-2147483648
    vmrs APSR_nzcv, fpscr
    vmov d19, r0, r1
    lsr r0, r2, #31
    bfi r3, r0, #31, #1
    vmov d20, r12, r3
    vselge.f64 d17, d20, d19
    vadd.f64 d16, d16, d17
    vmov r1, r2, d16
    bfi r2, r0, #31, #1
    vmov d0, r1, r2
    bx lr

roundl.soft:
    movw r3, #0
    mov r12, #0
    movt r3, #17200
    vmov d16, r0, r1
    vmov d17, r12, r3
    mov r3, r1
    bfc r3, #31, #1
    vmov d18, r0, r3
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l774_0:
    vmov.f64 d17, #1.000000e+00
    mov r2, #-2147483648
    vmov r0, r3, d17
    vrintz.f64 d17, d16
    vsub.f64 d16, d16, d17
    vmov.f64 d18, #5.000000e-01
    vabs.f64 d16, d16
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    vmov d19, r12, r2
    lsr r2, r1, #31
    bfi r3, r2, #31, #1
    vmov d20, r0, r3
    vselge.f64 d16, d20, d19
    vadd.f64 d16, d17, d16
    vmov r0, r1, d16
    bfi r1, r2, #31, #1
    bx lr

roundevenl:
    b roundeven

sinl:
    b sin

sinhl:
    b sinh

sqrtl:
    b sqrt

tanl:
    b tan

tanhl:
    b tanh

tgammal:
    b tgamma

truncl:
    b trunc

atan2l:
    b atan2

copysignl:
    vmov r0, r1, d1
    vmov r0, r2, d0
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d0, r0, r2
    bx lr

copysignl.soft:
    lsr r2, r3, #31
    bfi r1, r2, #31, #1
    bx lr

fdiml:
    vcmp.f64 d0, d1
    mov r0, #0
    vmrs APSR_nzcv, fpscr
    vmov d18, r0, r0
    vsub.f64 d16, d0, d1
    vadd.f64 d17, d0, d1
    vselgt.f64 d16, d16, d18
    vselvs.f64 d0, d17, d16
    bx lr

fdiml.soft:
    vmov d16, r2, r3
    vmov d17, r0, r1
    mov r0, #0
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    vmov d20, r0, r0
    vsub.f64 d18, d17, d16
    vadd.f64 d19, d17, d16
    vselgt.f64 d16, d18, d20
    vselvs.f64 d16, d19, d16
    vmov r0, r1, d16
    bx lr

fmaxl:
    b fmax

fminl:
    b fmin

fmodl:
    b fmod

hypotl:
    b hypot

nextafterl:
    vcmp.f64 d0, d1
    vmrs APSR_nzcv, fpscr
    bvs .l792_0
    vcmp.f64 d0, d1
    vmrs APSR_nzcv, fpscr
    bne .l792_1
.l792_2:
    vmov.f64 d0, d1
    bx lr
.l792_1:
    vcmp.f64 d0, #0
    vmrs APSR_nzcv, fpscr
    bne .l792_3
    vmov r0, r1, d1
    lsr r0, r1, #31
    mov r1, #0
    bfi r1, r0, #31, #1
    mov r0, #1
    vmov d0, r0, r1
    bx lr
.l792_3:
    vcmp.f64 d0, d1
    mov r2, #0
    mov r3, #0
    vmrs APSR_nzcv, fpscr
    vmov d16, r2, r2
    vmov r0, r1, d0
    vcmp.f64 d0, d16
    movwmi r3, #1
    vmrs APSR_nzcv, fpscr
    movwle r2, #1
    eors r2, r2, r3
    mvn r3, #0
    mvn r2, #0
    movwne r3, #0
    movwne r2, #1
    adds r0, r2, r0
    adc r1, r3, r1
    vmov d1, r0, r1
    b .l792_2
.l792_0:
    vadd.f64 d1, d0, d1
    b .l792_2

nextafterl.soft:
    vmov d16, r2, r3
    vmov d17, r0, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bvs .l793_0
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    beq .l793_1
    vcmp.f64 d17, #0
    vmrs APSR_nzcv, fpscr
    lsreq r0, r3, #31
    moveq r1, #0
    bfieq r1, r0, #31, #1
    moveq r0, #1
    bxeq lr
.l793_2:
    vcmp.f64 d17, d16
    mov r2, #0
    mov r3, #0
    vmrs APSR_nzcv, fpscr
    vmov d18, r2, r2
    vcmp.f64 d17, d18
    movwmi r3, #1
    vmrs APSR_nzcv, fpscr
    movwle r2, #1
    eors r2, r2, r3
    mvn r3, #0
    mvn r2, #0
    movwne r3, #0
    movwne r2, #1
    adds r0, r2, r0
    adc r1, r3, r1
    vmov d16, r0, r1
.l793_1:
    vmov r0, r1, d16
    bx lr
.l793_0:
    vadd.f64 d16, d17, d16
    b .l793_1

powl:
    b pow

remainderl:
    push {r11, lr}
    sub sp, sp, #8
    add r0, sp, #4
    bl remquo
    add sp, sp, #8
    pop {r11, pc}

remainderl.soft:
    push {r11, lr}
    sub sp, sp, #8
    add r12, sp, #4
    str r12, [sp]
    bl remquo
    add sp, sp, #8
    pop {r11, pc}

ilogbl:
    vcmp.f64 d0, #0
    mov r0, #-2147483647
    vmrs APSR_nzcv, fpscr
    bne .l797_0
    bx lr
.l797_0:
    movw r0, #0
    mov r1, #0
    movt r0, #32752
    vabs.f64 d16, d0
    vmov d17, r1, r0
    mvn r0, #-2147483648
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l797_1:
    movw r0, #0
    movt r0, #17232
    vmov d17, r1, r0
    mov r0, #1048576
    vmov d18, r1, r0
    vcmp.f64 d18, d16
    vmrs APSR_nzcv, fpscr
    vmul.f64 d17, d0, d17
    vcmp.f64 d16, d18
    vselgt.f64 d17, d17, d0
    vmrs APSR_nzcv, fpscr
    vmov r0, r1, d17
    movw r0, #64459
    movt r0, #65535
    add r0, r0, #54
    movwmi r0, #64459
    movtmi r0, #65535
    ubfx r1, r1, #20, #11
    add r0, r1, r0
    bx lr

ilogbl.soft:
    vmov d16, r0, r1
    mov r0, #-2147483647
    vcmp.f64 d16, #0
    vmrs APSR_nzcv, fpscr
    bne .l798_0
    bx lr
.l798_0:
    movw r0, #0
    mov r1, #0
    movt r0, #32752
    vabs.f64 d17, d16
    vmov d18, r1, r0
    mvn r0, #-2147483648
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l798_1:
    movw r0, #0
    movt r0, #17232
    vmov d18, r1, r0
    mov r0, #1048576
    vmov d19, r1, r0
    vcmp.f64 d19, d17
    vmrs APSR_nzcv, fpscr
    vmul.f64 d18, d16, d18
    vcmp.f64 d17, d19
    vselgt.f64 d16, d18, d16
    vmrs APSR_nzcv, fpscr
    vmov r0, r1, d16
    movw r0, #64459
    movt r0, #65535
    add r0, r0, #54
    movwmi r0, #64459
    movtmi r0, #65535
    ubfx r1, r1, #20, #11
    add r0, r1, r0
    bx lr

lrintl:
    push {r11, lr}
    bl rint
    vcvt.s32.f64 s0, d0
    vmov r0, s0
    pop {r11, pc}

lrintl.soft:
    push {r11, lr}
    bl rint
    vmov d16, r0, r1
    vcvt.s32.f64 s0, d16
    vmov r0, s0
    pop {r11, pc}

lroundl:
    movw r1, #0
    mov r0, #0
    movt r1, #17200
    vabs.f64 d17, d0
    vmov d16, r0, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bpl .l801_0
    vmov.f64 d16, #1.000000e+00
    vmov r12, r3, d16
    vrintz.f64 d16, d0
    vsub.f64 d17, d0, d16
    vmov.f64 d18, #5.000000e-01
    vabs.f64 d17, d17
    vmov r1, r2, d0
    vcmp.f64 d17, d18
    mov r1, #-2147483648
    vmrs APSR_nzcv, fpscr
    vmov d19, r0, r1
    lsr r0, r2, #31
    bfi r3, r0, #31, #1
    vmov d20, r12, r3
    vselge.f64 d17, d20, d19
    vadd.f64 d16, d16, d17
    vmov r1, r2, d16
    bfi r2, r0, #31, #1
    vmov d0, r1, r2
.l801_0:
    vcvt.s32.f64 s0, d0
    vmov r0, s0
    bx lr

lroundl.soft:
    movw r3, #0
    mov r2, #0
    movt r3, #17200
    vmov d16, r0, r1
    vmov d17, r2, r3
    mov r3, r1
    bfc r3, #31, #1
    vmov d18, r0, r3
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    bpl .l802_0
    vmov.f64 d17, #1.000000e+00
    mov r0, #-2147483648
    vmov r12, r3, d17
    vrintz.f64 d17, d16
    vsub.f64 d16, d16, d17
    vmov.f64 d18, #5.000000e-01
    vabs.f64 d16, d16
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    vmov d19, r2, r0
    lsr r0, r1, #31
    bfi r3, r0, #31, #1
    vmov d20, r12, r3
    vselge.f64 d16, d20, d19
    vadd.f64 d16, d17, d16
    vmov r1, r2, d16
    bfi r2, r0, #31, #1
    vmov d16, r1, r2
.l802_0:
    vcvt.s32.f64 s0, d16
    vmov r0, s0
    bx lr

llrintl:
    push {r11, lr}
    bl rint
    vmov r0, r1, d0
    bl __aeabi_d2lz
    pop {r11, pc}

llrintl.soft:
    push {r11, lr}
    bl rint
    bl __aeabi_d2lz
    pop {r11, pc}

llroundl:
    b llround

ldexpl:
    b scalbn

scalbnl:
    b scalbn

scalblnl:
    movw r2, #55537
    movw r1, #9999
    movt r2, #65535
    cmp r0, r2
    movle r0, r2
    cmp r0, r1
    movge r0, r1
    b scalbn

scalblnl.soft:
    movw r3, #55537
    movt r3, #65535
    cmp r2, r3
    movle r2, r3
    movw r3, #9999
    cmp r2, r3
    movge r2, r3
    b scalbn

frexpl:
    vcmp.f64 d0, #0
    mov r1, #0
    str r1, [r0]
    vmrs APSR_nzcv, fpscr
    bne .l810_0
    bx lr
.l810_0:
    movw r2, #0
    vabs.f64 d16, d0
    movt r2, #32752
    vmov d17, r1, r2
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l810_1:
    movw r1, #0
    mov r2, #0
    movt r1, #17232
    movw r3, #64460
    vmov d17, r2, r1
    mov r1, #1048576
    vmov d18, r2, r1
    movt r3, #65535
    vcmp.f64 d18, d16
    add r3, r3, #54
    vmrs APSR_nzcv, fpscr
    vmul.f64 d17, d0, d17
    vcmp.f64 d16, d18
    vselgt.f64 d17, d17, d0
    vmrs APSR_nzcv, fpscr
    vmov r12, r2, d17
    movwmi r3, #64460
    movtmi r3, #65535
    ubfx r1, r2, #20, #11
    add r1, r1, r3
    movw r3, #1022
    bfi r2, r3, #20, #11
    str r1, [r0]
    vmov d0, r12, r2
    bx lr

frexpl.soft:
    vmov d16, r0, r1
    mov r3, #0
    vcmp.f64 d16, #0
    str r3, [r2]
    vmrs APSR_nzcv, fpscr
    beq .l811_0
    movw r0, #0
    vabs.f64 d17, d16
    movt r0, #32752
    vmov d18, r3, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l811_0
    movw r0, #0
    mov r1, #0
    movt r0, #17232
    movw r3, #64460
    vmov d18, r1, r0
    mov r0, #1048576
    vmov d19, r1, r0
    movt r3, #65535
    vcmp.f64 d19, d17
    add r3, r3, #54
    vmrs APSR_nzcv, fpscr
    vmul.f64 d18, d16, d18
    vcmp.f64 d17, d19
    vselgt.f64 d16, d18, d16
    vmrs APSR_nzcv, fpscr
    vmov r12, r1, d16
    movwmi r3, #64460
    movtmi r3, #65535
    ubfx r0, r1, #20, #11
    add r0, r0, r3
    movw r3, #1022
    bfi r1, r3, #20, #11
    str r0, [r2]
    vmov d16, r12, r1
.l811_0:
    vmov r0, r1, d16
    bx lr

modfl:
    vabs.f64 d16, d0
    movw r2, #0
    movt r2, #17200
    mov r1, #0
    vrintz.f64 d18, d0
    vmov d17, r1, r2
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d0, d0
    vselgt.f64 d17, d18, d0
    vmrs APSR_nzcv, fpscr
    vstr d17, [r0]
    bxvs lr
.l812_0:
    movw r0, #0
    movt r0, #32752
    vmov d18, r1, r0
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bne .l812_1
    vmov r0, r1, d0
    mov r2, #0
    lsr r0, r1, #31
    mov r1, #0
    bfi r2, r0, #31, #1
    vmov d0, r1, r2
    bx lr
.l812_1:
    vsub.f64 d16, d0, d17
    vmov r0, r1, d0
    vmov r0, r2, d16
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d0, r0, r2
    bx lr

modfl.soft:
    mov r3, r1
    movw r12, #0
    bfc r3, #31, #1
    movt r12, #17200
    vmov d16, r0, r1
    vmov d17, r0, r3
    mov r3, #0
    vmov d18, r3, r12
    vrintz.f64 d19, d16
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d16, d16
    vselgt.f64 d18, d19, d16
    vmrs APSR_nzcv, fpscr
    vstr d18, [r2]
    bxvs lr
.l813_0:
    movw r0, #0
    movt r0, #32752
    vmov d19, r3, r0
    vcmp.f64 d17, d19
    vmrs APSR_nzcv, fpscr
    lsreq r0, r1, #31
    moveq r1, #0
    bfieq r1, r0, #31, #1
    moveq r0, #0
    bxeq lr
.l813_1:
    vsub.f64 d16, d16, d18
    lsr r1, r1, #31
    vmov r0, r2, d16
    bfi r2, r1, #31, #1
    mov r1, r2
    bx lr

fmal:
    b fma

fmal.soft:
    vldr d16, [sp]
    vstr d16, [sp]
    b fma

__lasm_exp_table:
    .long 0, 1072693248, 0, 0, 3541402996, 1072716208, 2759177317, 1015903202
    .long 1828292879, 1072739672, 1255956747, 1016636974, 3490863953, 1072763649, 960797498, 3163997456
    .long 1014845819, 1072788152, 3117910646, 3162607681, 828946858, 1072813191, 10642492, 1016988014
    .long 1853186616, 1072838778, 3066496371, 1016705150, 4112506593, 1072864925, 2947355221, 1015419624
    .long 171030293, 1072891646, 3526460132, 1015477354, 926591435, 1072918951, 3208833762, 3163962090
    .long 1276261410, 1072946854, 300981948, 1015732745, 1617004845, 1072975368, 82804944, 1011391354
    .long 3577096743, 1073004506, 2951496418, 1014842263, 1453150082, 1073034283, 498154669, 3162536638
    .long 3712504873, 1073064711, 88491949, 1016476236, 2956612997, 1073095806, 2118169751, 3163784129
    .long 1719614413, 1073127582, 330458198, 3164331316, 3907805044, 1073160053, 2257091225, 3162598983
    .long 1944781191, 1073193236, 3993278767, 3162772855, 2571947539, 1073227145, 3558159064, 3164425245
    .long 1110089947, 1073261797, 1451641639, 1016523249, 2966275557, 1073297207, 2176155324, 3160891335
    .long 2191782032, 1073333393, 2960257726, 1014791238, 2990417245, 1073370371, 3683467745, 3164417902
    .long 2572866477, 1073408159, 878562433, 1016570317, 4076559943, 1073446774, 2119478331, 3161806927
    .long 3716502172, 1073486235, 2303740125, 1015091301, 3706687593, 1073526560, 3521726939, 1014301643
    .long 3707479175, 1073567768, 3613079303, 1015213314, 863738719, 1073609879, 1326992220, 3163661773
    .long 2728693978, 1073652911, 396109971, 3164511267, 1533953344, 1073696886, 769171851, 1016714209
    .balign 4

__lasm_log_table:
    .long 0, 1073131520, 1929634291, 3218495925, 1103368689, 1014991165, 0, 1073123328
    .long 1890030548, 3218472752, 4210847598, 1013696014, 0, 1073115136, 2968834018, 3218449450
    .long 2112789053, 1014557643, 0, 1073106944, 3282948707, 3218426018, 2117111259, 1013455311
    .long 0, 1073098752, 845152874, 3218402455, 3648511070, 1014246023, 0, 1073092608
    .long 1022163351, 3218384695, 3401280475, 3162288448, 0, 1073084416, 3026437244, 3218360897
    .long 815717628, 1014853832, 0, 1073076224, 1626300240, 3218336964, 159415039, 1012150590
    .long 0, 1073068032, 3012481825, 3218312893, 362478864, 1014229196, 0, 1073061888
    .long 2593684821, 3218294749, 1476991480, 1013243212, 0, 1073053696, 3135315249, 3218270434
    .long 3109993977, 1014559949, 0, 1073045504, 333350563, 3218245978, 3242132494, 3161959716
    .long 0, 1073039360, 2348618756, 3218227541, 1784448813, 1005173472, 0, 1073031168
    .long 3275167422, 3218202832, 445906529, 3161347382, 0, 1073025024, 768877423, 3218184205
    .long 2967785799, 3162100689, 0, 1073016832, 43231408, 3218159239, 2565722698, 3161962082
    .long 0, 1073010688, 1600486820, 3218140416, 717219882, 3162265277, 0, 1073004544
    .long 3799224547, 3218121508, 3892714499, 3161971965, 0, 1072996352, 2494877761, 3218096165
    .long 396689965, 1013092034, 0, 1072990208, 870713292, 3218074370, 1586262143, 3160859437
    .long 0, 1072984064, 1447787319, 3218035978, 4244737079, 3157024621, 0, 1072975872
    .long 1386895968, 3217984514, 968870043, 1011277882, 0, 1072969728, 208809263, 3217945708
    .long 4060553959, 3160430102, 0, 1072963584, 1800387473, 3217906721, 1501449536, 3160859715
    .long 0, 1072957440, 3222758658, 3217867552, 1400453765, 3160422822, 0, 1072951296
    .long 1435244737, 3217828200, 950270827, 1013399022, 0, 1072945152, 1883376699, 3217788662
    .long 249822856, 1013553597, 0, 1072939008, 1317060595, 3217748937, 4083423621, 1012111567
    .long 0, 1072932864, 673467853, 3217709023, 849497657, 1011587825, 0, 1072926720
    .long 780008323, 3217668918, 520109580, 3160765923, 0, 1072920576, 2352221150, 3217628620
    .long 3218174338, 3160059767, 0, 1072914432, 1696647441, 3217588128, 3214970266, 1013708797
    .long 0, 1072908288, 3593519732, 3217547439, 251446131, 1012416039, 0, 1072902144
    .long 4114626469, 3217506552, 1655196891, 1012606528, 0, 1072896000, 3505892050, 3217465465
    .long 2888466200, 1008659915, 0, 1072889856, 1890030548, 3217424176, 4210847598, 1012647438
    .long 0, 1072883712, 3559075183, 3217382682, 1845889081, 1012582550, 0, 1072879616
    .long 4104270002, 3217354905, 2712815508, 3156871682, 0, 1072873472, 1825275166, 3217313067
    .long 1413357448, 3161060598, 0, 1072867328, 758227830, 3217271019, 2884671732, 1009918120
    .long 0, 1072861184, 417628115, 3217228759, 3646984698, 1007073735, 0, 1072857088
    .long 4162843939, 3217200466, 473988543, 3160605047, 0, 1072850944, 237880003, 3217157849
    .long 1155237184, 1013245051, 0, 1072844800, 2221359788, 3217115013, 1044020999, 3161073793
    .long 0, 1072840704, 2094042713, 3217086334, 1586507948, 3161040348, 0, 1072834560
    .long 1119829323, 3217043131, 30118598, 1011829660, 0, 1072830464, 4274224607, 3216997241
    .long 2127566723, 1011383945, 0, 1072824320, 1848308454, 3216910087, 1966434, 1010177400
    .long 0, 1072820224, 3597448029, 3216851731, 2501742842, 3159855325, 0, 1072814080
    .long 403990373, 3216763816, 3352666416, 1012805047, 0, 1072809984, 2616083454, 3216704948
    .long 3260215960, 3159449799, 0, 1072803840, 1176515501, 3216616258, 471355022, 1010960798
    .long 0, 1072799744, 3593575201, 3216556869, 2872321193, 1009034903, 0, 1072793600
    .long 598130195, 3216467391, 4016724271, 3159424808, 0, 1072789504, 1919860988, 3216407472
    .long 558750700, 1012623660, 0, 1072785408, 4260371496, 3216347338, 2867492562, 3159610824
    .long 0, 1072779264, 3198568176, 3216256732, 2472122057, 3159219535, 0, 1072775168
    .long 2518405585, 3216196055, 578546875, 1012619679, 0, 1072771072, 789189655, 3216135158
    .long 1677479165, 1008472665, 0, 1072764928, 2606049022, 3216043395, 2828569192, 3156682094
    .long 0, 1072760832, 295408387, 3215981289, 1655292998, 3158024497, 0, 1072756736
    .long 203907094, 3215857927, 2812378561, 1010931992, 0, 1072752640, 3499237165, 3215734109
    .long 1044112295, 1010414240, 0, 1072746496, 248046571, 3215547523, 2152860658, 3159317006
    .long 0, 1072742400, 4130528508, 3215422552, 2826670742, 3158412604, 0, 1072738304
    .long 2949178581, 3215297115, 726543218, 1011672412, 0, 1072734208, 3120479584, 3215171207
    .long 938824123, 1011204009, 0, 1072730112, 2300828032, 3215044825, 2310718593, 1010735848
    .long 0, 1072723968, 1817459908, 3214774694, 147577515, 1008547046, 0, 1072719872
    .long 1427948820, 3214519527, 502797951, 3157475484, 0, 1072715776, 1371067273, 3214263386
    .long 3287032244, 1010503862, 0, 1072711680, 3953060839, 3214006263, 1674763257, 1009598974
    .long 0, 1072707584, 745814092, 3213610865, 1754220954, 1008691266, 0, 1072703488
    .long 1562748889, 3213092649, 289683974, 1005580954, 0, 1072699392, 3956813460, 3212307985
    .long 3808189840, 1008082582, 0, 1072693248, 0, 0, 0, 0
    .long 0, 1072693248, 0, 0, 0, 0, 0, 1072680960
    .long 341338964, 1064833554, 4181162525, 1005327545, 0, 1072672768, 4184355568, 1065621801
    .long 4132160035, 3157021975, 0, 1072664576, 2227658502, 1066152307, 2349122080, 1009255968
    .long 0, 1072656384, 535440936, 1066543355, 1845609069, 3157055414, 0, 1072648192
    .long 2020150230, 1066810721, 897358999, 3153653069, 0, 1072640000, 1220920383, 1067079157
    .long 4167909881, 1008648613, 0, 1072631808, 672386641, 1067348671, 1499245336, 1010260804
    .long 0, 1072627712, 2313634884, 1067467101, 494220834, 1011615183, 0, 1072619520
    .long 797775935, 1067602675, 2455853334, 3158919159, 0, 1072611328, 3559777258, 1067738798
    .long 2135561086, 3159154031, 0, 1072603136, 4074027864, 1067875476, 1694885379, 1010843966
    .long 0, 1072594944, 346010435, 1068012714, 1986044477, 1010469865, 0, 1072586752
    .long 3506114812, 1068150514, 3022916317, 1009399099, 0, 1072582656, 4234736672, 1068219627
    .long 2700439410, 1010719987, 0, 1072574464, 3697798734, 1068358282, 2264157269, 1011148489
    .long 0, 1072566272, 296456961, 1068497513, 4183568109, 3159153137, 0, 1072558080
    .long 3016419377, 1068568133, 2367235718, 3160033810, 0, 1072549888, 1551389854, 1068638331
    .long 3457175210, 3160195323, 0, 1072545792, 2756122533, 1068673540, 2368709623, 3160217043
    .long 0, 1072537600, 2815553124, 1068744181, 3551900767, 1011329398, 0, 1072529408
    .long 1562410668, 1068815121, 746078924, 1012361716, 0, 1072525312, 84804484, 1068850704
    .long 1640401947, 3159646109, 0, 1072517120, 2302040698, 1068922096, 3007287260, 3159993560
    .long 0, 1072508928, 641565395, 1068993794, 3036526720, 1012579493, 0, 1072504832
    .long 792781808, 1069029758, 4290702659, 1010540333, 0, 1072496640, 1566132617, 1069101918
    .long 1459932343, 3159652520, 0, 1072488448, 1085389880, 1069174390, 540951129, 3159733706
    .long 0, 1072484352, 3998935692, 1069210743, 968812121, 1012104591, 0, 1072476160
    .long 1990183441, 1069283688, 1868511431, 3159153823, 0, 1072467968, 2283901796, 1069356951
    .long 3749096746, 1011473143, 0, 1072463872, 1669613218, 1069393703, 1903374361, 1012138490
    .long 0, 1072455680, 2198475040, 1069467449, 2440564031, 3158977529, 0, 1072451584
    .long 2106590683, 1069504444, 1962616034, 3159963157, 0, 1072443392, 173141005, 1069563100
    .long 1066106128, 1013161517, 0, 1072439296, 3047045639, 1069581720, 2567094066, 3161315072
    .long 0, 1072431104, 2183652476, 1069619086, 1593951889, 3159418426, 0, 1072427008
    .long 38479793, 1069637832, 4129041403, 3160593775, 0, 1072418816, 636640577, 1069675449
    .long 4181306461, 1011231902, 0, 1072414720, 709476866, 1069694321, 1627725161, 3160859521
    .long 0, 1072406528, 210141498, 1069732193, 4066048351, 3159660963, 0, 1072402432
    .long 1295667077, 1069751193, 3187412169, 3160164118, 0, 1072394240, 1733817001, 1069789323
    .long 3741656684, 1010240876, 0, 1072390144, 2778278092, 1069808453, 2740244566, 3161294822
    .long 0, 1072381952, 2201204065, 1069846845, 1227944245, 3159414112, 0, 1072377856
    .long 2306589128, 1069866107, 2013513204, 3161008084, 0, 1072369664, 3372322013, 1069904764
    .long 285131662, 1013249239, 0, 1072365568, 1800682930, 1069924160, 1275983847, 3156342196
    .long 0, 1072357376, 3196851002, 1069963086, 4100070381, 3158127856, 0, 1072353280
    .long 3669742467, 1069982617, 3175822367, 1013539634, 0, 1072349184, 2339728060, 1070002194
    .long 3256751724, 3160989273, 0, 1072340992, 2235845747, 1070041485, 3956257281, 1012857078
    .long 0, 1072336896, 1018125008, 1070061200, 3228940359, 3159016944, 0, 1072328704
    .long 928049556, 1070100769, 904831648, 1013803103, 0, 1072324608, 3946380940, 1070120623
    .long 3063511616, 1012226728, 0, 1072320512, 3120348377, 1070140525, 960605593, 1012945991
    .long 0, 1072312320, 2381031992, 1070180471, 3631347839, 1013925855, 0, 1072308224
    .long 118003300, 1070200516, 1616799727, 1011046937, 0, 1072304128, 2196155141, 1070220608
    .long 3697030342, 1012789767, 0, 1072295936, 1869032404, 1070260938, 2661943434, 1013626314
    .long 0, 1072291840, 1465634365, 1070281176, 3011946829, 3160814906, 0, 1072287744
    .long 817374162, 1070301463, 903475436, 1010437863, 0, 1072283648, 943446189, 1070321799
    .long 4138014423, 1010684757, 0, 1072275456, 3337621361, 1070362619, 743941285, 3160991115
    .long 0, 1072271360, 3386588242, 1070383104, 1115699535, 1013267733, 0, 1072267264
    .long 4066729595, 1070403639, 606368162, 1013319209, 0, 1072259072, 2966718784, 1070444861
    .long 1241083065, 1012572445, 0, 1072254976, 3324205749, 1070465548, 3715858897, 1012918856
    .long 0, 1072250880, 4293333010, 1070486286, 1106522178, 1010968416, 0, 1072246784
    .long 2667883253, 1070507076, 2595831924, 3161273233, 0, 1072238592, 323875369, 1070548811
    .long 3738659501, 3159522423, 0, 1072234496, 1823716217, 1070569756, 1727627426, 1013933648
    .long 0, 1072230400, 870975437, 1070590754, 2475379776, 1009311232, 0, 1072226304
    .long 1445381777, 1070603950, 3173593826, 3158409872, 0, 1072222208, 215909304, 1070614502
    .long 872815804, 3161487254, 0, 1072214016, 1927726804, 1070635685, 1751666003, 1013201966
    .long 0, 1072209920, 1734435555, 1070646317, 2640122350, 1011966663, 0, 1072205824
    .long 1622638721, 1070656976, 4012387081, 3161008969, 0, 1072201728, 2183652476, 1070667662
    .long 1593951889, 3160467002, 0, 1072197632, 4013324163, 1070678375, 2882861678, 1008601398
    .long 0, 1072193536, 3417111411, 1070689116, 682887477, 1014394813, 0, 1072185344
    .long 1666870165, 1070710681, 2216989219, 3160484587, 0, 1072181248, 1737005556, 1070721505
    .long 1956257358, 1014305475, 0, 1072177152, 1829681364, 1070732357, 451651082, 1013938921
    .long 0, 1072173056, 2568927817, 1070743237, 450754672, 1010546525, 0, 1072168960
    .long 288676754, 1070754146, 3718098987, 1014894330, 0, 1072164864, 4212681596, 1070765082
    .long 475092800, 3160954598, 0, 1072160768, 2094830420, 1070776048, 2144886920, 3161992621
    .long 0, 1072152576, 3788725476, 1070798065, 166052828, 3161708185, 0, 1072148480
    .long 313445281, 1070809118, 2319926976, 3160200539, 0, 1072144384, 1992167703, 1070820199
    .long 3900933518, 3159565552, 0, 1072140288, 899399508, 1070831310, 456255664, 3160203955
    .long 0, 1072136192, 1999843716, 1070842450, 3842674374, 3161632039, 0, 1072132096
    .long 1673619518, 1070853620, 222040196, 1014513000, 0, 1072128000, 601221319, 1070864820
    .long 1132622738, 1012980658, 0, 1072123904, 3763576649, 1070876049, 612044709, 3161633061
    .long 0, 1072119808, 3262235675, 1070887309, 348483311, 1010367308, 0, 1072115712
    .long 4089234463, 1070898599, 378325706, 3161036362, 0, 1072111616, 2652318780, 1070909920
    .long 1528068701, 3159434081, 0, 1072107520, 3954874384, 1070921271, 306942533, 3161820339
    .long 0, 1072103424, 121152472, 1070932654, 3012192633, 3160995817, 0, 1072099328
    .long 461103529, 1070944067, 3151673620, 3162156285, 0, 1072095232, 1405669883, 1070955511
    .long 368610147, 3160445069, 0, 1072091136, 3686719393, 1070966986, 3753107511, 3160304683
    .balign 4

__lasm_atan_table:
    .zero 16
    .long 3073179114, 1068496219, 2261925661, 3158086477, 2594975598, 1069536698, 2255883287, 3159151478
    .long 1271814914, 1070053755, 3036185034, 1012090800, 4180443357, 1070553973, 1022865341, 1013492590
    .long 923265996, 1070817911, 1152807640, 3161023397, 1105518321, 1071052313, 3874941208, 3162268586
    .long 3284935677, 1071277294, 458274815, 3161607660, 90291023, 1071492199, 573531618, 1014639487
    .long 2497392848, 1071670654, 1600342502, 3162331977, 2883518132, 1071767563, 679110287, 3159959775
    .long 483276731, 1071859184, 935792898, 1015087633, 2737217249, 1071945615, 2280825944, 1014120858
    .long 2266405656, 1072027017, 1271261130, 1012925070, 3312993844, 1072103591, 631955190, 3162030925
    .long 3071642189, 1072175568, 701741335, 3162240866, 1413754136, 1072243195, 856972295, 1015129638
    .balign 4

__lasm_erfc_steps:
    .long 2662105611, 1072229359, 908914488, 1071090518, 2391037943, 1069218673, 3089186036, 1066582357
    .long 1483402183, 1063231721, 623268954, 1059073266, 228620051, 1054085627, 3136193995, 1048458587
    .long 505924155, 1041994718, 2757739310, 1034848823, 3490751515, 1026851675, 2950553700, 1018214083
    .balign 4

__lasm_two_over_pi:
    .long 2734261102, 1313084713, 4230436817, 4113882560, 3680671129, 1011060801, 4266746795, 3736847713
    .long 3072618042, 1112396512, 105459434, 164729372, 4263373596, 2972297022, 3900847605, 784024708
    .long 3919343654, 3026157121, 965858873, 2203269620, 2625920907, 3187222587, 536385535, 3724908559
    .long 4012839307, 1510632735, 1832287951, 667617719, 1330003814, 2657085997, 1965537991, 3957715323
    .long 1023883767, 2320667370, 1811636145, 529358088, 1443049542, 4235946923
    .balign 4

signgam:
    .long 0
    .balign 4

__muldc3:
    vmul.f64 d20, d1, d3
    vmul.f64 d21, d0, d2
    vsub.f64 d17, d21, d20
    vcmp.f64 d17, d17
    vmul.f64 d19, d0, d3
    vmul.f64 d18, d1, d2
    vmrs APSR_nzcv, fpscr
    vadd.f64 d16, d18, d19
    vcmpvs.f64 d16, d16
    vmrsvs APSR_nzcv, fpscr
    bvc .l822_0
    push {r4, r5, r6, r7, r11, lr}
    vcmp.f64 d0, d0
    mov r1, #0
    mov r0, #0
    vmrs APSR_nzcv, fpscr
    vsub.f64 d22, d0, d0
    vcmp.f64 d22, d22
    movwvc r1, #1
    vmrs APSR_nzcv, fpscr
    movwvs r0, #1
    and r1, r1, r0
    cmp r1, #1
    bne .l822_1
    vsub.f64 d22, d1, d1
    b .l822_2
.l822_1:
    vcmp.f64 d1, d1
    mov r7, #1
    vmrs APSR_nzcv, fpscr
    bvs .l822_3
    vsub.f64 d22, d1, d1
    vcmp.f64 d22, d22
    vmrs APSR_nzcv, fpscr
    bvc .l822_3
.l822_2:
    vcmp.f64 d22, d22
    mov r4, #0
    mov r7, #0
    vmrs APSR_nzcv, fpscr
    vmov r0, r3, d0
    vcmp.f64 d1, d1
    vmov s0, r1
    mov r1, #0
    vmov r0, r12, d3
    vcvt.f64.u32 d23, s0
    vmov r0, r2, d1
    vmov r0, lr, d2
    movwvs r1, #1
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d3, d3
    lsr r3, r3, #31
    and r0, r12, #-2147483648
    lsr r2, r2, #31
    movwvc r4, #1
    vmrs APSR_nzcv, fpscr
    and r1, r4, r1
    vcmp.f64 d2, d2
    vmov s0, r1
    vmov r1, r4, d23
    vcvt.f64.u32 d22, s0
    vmov r5, r6, d22
    vmov d23, r7, r0
    and r0, lr, #-2147483648
    vmov d22, r7, r0
    vselvs.f64 d3, d23, d3
    vmrs APSR_nzcv, fpscr
    bfi r4, r3, #31, #1
    vmov d0, r1, r4
    bfi r6, r2, #31, #1
    vmov d1, r5, r6
    vselvs.f64 d2, d22, d2
.l822_3:
    vsub.f64 d22, d2, d2
    vcmp.f64 d2, d2
    vmrs APSR_nzcv, fpscr
    bvs .l822_4
    vcmp.f64 d22, d22
    vmrs APSR_nzcv, fpscr
    bvc .l822_4
    vsub.f64 d23, d3, d3
    b .l822_5
.l822_4:
    vcmp.f64 d3, d3
    vmrs APSR_nzcv, fpscr
    bvs .l822_6
    vsub.f64 d23, d3, d3
    vcmp.f64 d23, d23
    vmrs APSR_nzcv, fpscr
    bvc .l822_6
.l822_5:
    vcmp.f64 d23, d23
    vmrs APSR_nzcv, fpscr
    vmov r0, r1, d2
    vmov.f64 d16, #1.000000e+00
    vcmp.f64 d22, d22
    vmov r0, r2, d3
    vmov r0, r3, d1
    vmov r0, r7, d0
    mov r0, #0
    vmov d17, r0, r0
    vselvs.f64 d18, d16, d17
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d3, d3
    lsr r1, r1, #31
    and r3, r3, #-2147483648
    lsr r2, r2, #31
    vselvs.f64 d16, d16, d17
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d2, d2
    vselvs.f64 d18, d17, d18
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d1, d1
    vmov r6, r5, d18
    vselvs.f64 d16, d17, d16
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d0, d0
    vmov d17, r0, r3
    and r3, r7, #-2147483648
    vmov r7, r4, d16
    bfi r5, r2, #31, #1
    vmov d16, r0, r3
    vmov d3, r6, r5
    vselvs.f64 d1, d17, d1
    vmrs APSR_nzcv, fpscr
    bfi r4, r1, #31, #1
    vmov d2, r7, r4
    vselvs.f64 d0, d16, d0
.l822_7:
    vmul.f64 d16, d3, d0
    movw r0, #0
    movt r0, #32752
    mov r1, #0
    vmul.f64 d17, d2, d0
    vmla.f64 d16, d2, d1
    vmls.f64 d17, d3, d1
    vmov d18, r1, r0
    vmul.f64 d16, d16, d18
    vmul.f64 d17, d17, d18
.l822_8:
    pop {r4, r5, r6, r7, r11, lr}
.l822_0:
    vmov.f64 d0, d17
    vmov.f64 d1, d16
    bx lr
.l822_6:
    cmp r7, #0
    beq .l822_7
    vcmp.f64 d21, d21
    vmrs APSR_nzcv, fpscr
    bvs .l822_9
    vsub.f64 d21, d21, d21
    vcmp.f64 d21, d21
    vmrs APSR_nzcv, fpscr
    bvs .l822_10
.l822_9:
    vcmp.f64 d20, d20
    vmrs APSR_nzcv, fpscr
    bvs .l822_11
    vsub.f64 d20, d20, d20
    vcmp.f64 d20, d20
    vmrs APSR_nzcv, fpscr
    bvs .l822_10
.l822_11:
    vcmp.f64 d19, d19
    vmrs APSR_nzcv, fpscr
    bvs .l822_12
    vsub.f64 d19, d19, d19
    vcmp.f64 d19, d19
    vmrs APSR_nzcv, fpscr
    bvs .l822_10
.l822_12:
    vcmp.f64 d18, d18
    vmrs APSR_nzcv, fpscr
    bvs .l822_8
    vsub.f64 d18, d18, d18
    vcmp.f64 d18, d18
    vmrs APSR_nzcv, fpscr
    bvc .l822_8
.l822_10:
    vcmp.f64 d3, d3
    vmov r0, r1, d3
    vmrs APSR_nzcv, fpscr
    vmov r0, r2, d1
    vmov r0, r3, d0
    vmov r0, r7, d2
    vcmp.f64 d2, d2
    and r0, r1, #-2147483648
    and r1, r2, #-2147483648
    mov r2, #0
    vmov d18, r2, r0
    vselvs.f64 d3, d18, d3
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d1, d1
    and r0, r7, #-2147483648
    vmov d19, r2, r0
    vmov d16, r2, r1
    and r1, r3, #-2147483648
    vmov d17, r2, r1
    vselvs.f64 d2, d19, d2
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d0, d0
    vselvs.f64 d1, d16, d1
    vmrs APSR_nzcv, fpscr
    vselvs.f64 d0, d17, d0
    b .l822_7

__muldc3.soft:
    push {r4, r5, r6, r7, r8, lr}
    vldr d16, [sp, #40]
    vmov d19, r2, r3
    vldr d17, [sp, #32]
    vldr d18, [sp, #24]
    vmul.f64 d25, d19, d17
    vmul.f64 d24, d18, d16
    vsub.f64 d21, d25, d24
    vcmp.f64 d21, d21
    vmul.f64 d22, d18, d17
    vmul.f64 d23, d19, d16
    vmrs APSR_nzcv, fpscr
    vadd.f64 d20, d22, d23
    vcmpvs.f64 d20, d20
    vmrsvs APSR_nzcv, fpscr
    bvc .l823_0
    vcmp.f64 d19, d19
    mov r2, #0
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vsub.f64 d26, d19, d19
    vcmp.f64 d26, d26
    movwvc r2, #1
    vmrs APSR_nzcv, fpscr
    movwvs r1, #1
    and r2, r2, r1
    cmp r2, #1
    bne .l823_1
    vsub.f64 d26, d18, d18
    b .l823_2
.l823_1:
    vcmp.f64 d18, d18
    mov r8, #1
    vmrs APSR_nzcv, fpscr
    bvs .l823_3
    vsub.f64 d26, d18, d18
    vcmp.f64 d26, d26
    vmrs APSR_nzcv, fpscr
    bvc .l823_3
.l823_2:
    vcmp.f64 d26, d26
    mov r5, #0
    mov r8, #0
    lsr r3, r3, #31
    vmrs APSR_nzcv, fpscr
    vmov s0, r2
    vcmp.f64 d18, d18
    mov r2, #0
    vmov r1, lr, d16
    vmov r1, r4, d17
    vcvt.f64.u32 d19, s0
    vmov r1, r12, d18
    movwvs r2, #1
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d16, d16
    and r6, lr, #-2147483648
    lsr r1, r12, #31
    movwvc r5, #1
    vmrs APSR_nzcv, fpscr
    and r2, r5, r2
    vcmp.f64 d17, d17
    vmov s0, r2
    vmov r2, r5, d19
    vcvt.f64.u32 d18, s0
    vmov d19, r8, r6
    and r6, r4, #-2147483648
    vmov r4, r7, d18
    vmov d18, r8, r6
    vselvs.f64 d16, d19, d16
    vmrs APSR_nzcv, fpscr
    bfi r5, r3, #31, #1
    vmov d19, r2, r5
    bfi r7, r1, #31, #1
    vselvs.f64 d17, d18, d17
    vmov d18, r4, r7
.l823_3:
    vsub.f64 d26, d17, d17
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    bvs .l823_4
    vcmp.f64 d26, d26
    vmrs APSR_nzcv, fpscr
    bvc .l823_4
    vsub.f64 d27, d16, d16
    b .l823_5
.l823_4:
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    bvs .l823_6
    vsub.f64 d27, d16, d16
    vcmp.f64 d27, d27
    vmrs APSR_nzcv, fpscr
    bvc .l823_6
.l823_5:
    vcmp.f64 d27, d27
    mov r12, #0
    vmrs APSR_nzcv, fpscr
    vmov d21, r12, r12
    vmov.f64 d20, #1.000000e+00
    vcmp.f64 d26, d26
    vmov r1, r3, d16
    vmov r1, r7, d18
    vmov r1, r6, d19
    vmov r1, r2, d17
    vselvs.f64 d22, d20, d21
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d16, d16
    and r7, r7, #-2147483648
    lsr r3, r3, #31
    lsr r2, r2, #31
    vselvs.f64 d20, d20, d21
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d17, d17
    vselvs.f64 d16, d21, d22
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d18, d18
    vmov r5, r4, d16
    vmov d16, r12, r7
    and r7, r6, #-2147483648
    vselvs.f64 d17, d21, d20
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d19, d19
    vmov r6, r1, d17
    bfi r4, r3, #31, #1
    vmov d17, r12, r7
    vselvs.f64 d18, d16, d18
    vmrs APSR_nzcv, fpscr
    vmov d16, r5, r4
    bfi r1, r2, #31, #1
    vselvs.f64 d19, d17, d19
    vmov d17, r6, r1
.l823_7:
    vmul.f64 d20, d16, d19
    movw r1, #0
    movt r1, #32752
    mov r2, #0
    vmul.f64 d19, d17, d19
    vmls.f64 d19, d16, d18
    vmla.f64 d20, d17, d18
    vmov d16, r2, r1
    vmul.f64 d20, d20, d16
    vmul.f64 d21, d19, d16
.l823_0:
    vstr d21, [r0]
    vstr d20, [r0, #8]
    pop {r4, r5, r6, r7, r8, pc}
.l823_6:
    cmp r8, #0
    beq .l823_7
    vcmp.f64 d25, d25
    vmrs APSR_nzcv, fpscr
    bvs .l823_8
    vsub.f64 d25, d25, d25
    vcmp.f64 d25, d25
    vmrs APSR_nzcv, fpscr
    bvs .l823_9
.l823_8:
    vcmp.f64 d24, d24
    vmrs APSR_nzcv, fpscr
    bvs .l823_10
    vsub.f64 d24, d24, d24
    vcmp.f64 d24, d24
    vmrs APSR_nzcv, fpscr
    bvs .l823_9
.l823_10:
    vcmp.f64 d23, d23
    vmrs APSR_nzcv, fpscr
    bvs .l823_11
    vsub.f64 d23, d23, d23
    vcmp.f64 d23, d23
    vmrs APSR_nzcv, fpscr
    bvs .l823_9
.l823_11:
    vcmp.f64 d22, d22
    vmrs APSR_nzcv, fpscr
    bvs .l823_0
    vsub.f64 d22, d22, d22
    vcmp.f64 d22, d22
    vmrs APSR_nzcv, fpscr
    bvc .l823_0
.l823_9:
    vcmp.f64 d16, d16
    vmov r1, r2, d16
    vmrs APSR_nzcv, fpscr
    vmov r1, r3, d18
    vmov r1, r7, d19
    vmov r1, r6, d17
    vcmp.f64 d17, d17
    and r1, r2, #-2147483648
    and r2, r3, #-2147483648
    mov r3, #0
    vmov d22, r3, r1
    vselvs.f64 d16, d22, d16
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d18, d18
    and r1, r6, #-2147483648
    vmov d23, r3, r1
    vmov d20, r3, r2
    and r2, r7, #-2147483648
    vmov d21, r3, r2
    vselvs.f64 d17, d23, d17
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d19, d19
    vselvs.f64 d18, d20, d18
    vmrs APSR_nzcv, fpscr
    vselvs.f64 d19, d21, d19
    b .l823_7

__divdc3:
    push {r4, lr}
    vpush {d8, d9, d10, d11, d12, d13, d14, d15}
    sub sp, sp, #8
    vcmp.f64 d3, #0
    mov r0, #0
    str r0, [sp, #4]
    str r0, [sp]
    vmrs APSR_nzcv, fpscr
    vneg.f64 d16, d3
    vcmp.f64 d2, #0
    vmov.f64 d18, d3
    vneg.f64 d17, d2
    vmov.f64 d9, d0
    vmovmi.f64 d18, d16
    vmrs APSR_nzcv, fpscr
    vmov.f64 d16, d2
    vmov.f64 d14, d1
    vmov.f64 d15, d9
    vmov.f64 d10, d3
    vmov.f64 d11, d2
    vmovmi.f64 d16, d17
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d1, #0
    vneg.f64 d17, d9
    vmov.f64 d8, d1
    vmov.f64 d12, d3
    vmov.f64 d13, d2
    vselgt.f64 d0, d16, d18
    vmrs APSR_nzcv, fpscr
    vneg.f64 d16, d1
    vcmp.f64 d9, #0
    vmovmi.f64 d14, d16
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d0, #0
    vmovmi.f64 d15, d17
    vmrs APSR_nzcv, fpscr
    beq .l824_0
    bvs .l824_0
    b .l824_1
.l824_1:
    vsub.f64 d16, d0, d0
    vcmp.f64 d16, d16
    vmov.f64 d12, d10
    vmov.f64 d13, d11
    vmrs APSR_nzcv, fpscr
    bvs .l824_0
    add r0, sp, #4
    bl frexp
    ldr r0, [sp, #4]
    vmov.f64 d0, d11
    rsb r0, r0, #0
    bl scalbn
    ldr r0, [sp, #4]
    vmov.f64 d13, d0
    rsb r0, r0, #0
    vmov.f64 d0, d10
    bl scalbn
    vmov.f64 d12, d0
.l824_0:
    vcmp.f64 d15, d14
    vmrs APSR_nzcv, fpscr
    vselgt.f64 d0, d15, d14
    vcmp.f64 d0, #0
    vmrs APSR_nzcv, fpscr
    beq .l824_2
    bvs .l824_2
    b .l824_3
.l824_3:
    vsub.f64 d16, d0, d0
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    bvs .l824_2
    mov r0, sp
    bl frexp
    ldr r0, [sp]
    vmov.f64 d0, d9
    rsb r0, r0, #0
    bl scalbn
    ldr r0, [sp]
    vmov.f64 d9, d0
    rsb r0, r0, #0
    vmov.f64 d0, d8
    bl scalbn
    vmov.f64 d8, d0
.l824_2:
    vmul.f64 d15, d13, d13
    vmla.f64 d15, d12, d12
    vcmp.f64 d15, #0
    vmrs APSR_nzcv, fpscr
    beq .l824_4
    vsub.f64 d17, d9, d9
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    vsub.f64 d16, d8, d8
    vcmpvc.f64 d16, d16
    vmrsvc APSR_nzcv, fpscr
    bvc .l824_4
    vmov r0, r1, d9
    mov r2, #0
    vcmp.f64 d17, d17
    mov r0, #0
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d16, d16
    vmov.f64 d12, d10
    vmov.f64 d13, d11
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d18, r0, r2
    vselvs.f64 d9, d9, d18
    vmrs APSR_nzcv, fpscr
    vmovvc r1, r2, d8
    lsrvc r1, r2, #31
    movvc r2, #0
    bfivc r2, r1, #31, #1
    vmovvc d8, r0, r2
.l824_4:
    vmul.f64 d16, d13, d9
    ldr r0, [sp, #4]
    ldr r1, [sp]
    sub r0, r1, r0
    vmla.f64 d16, d12, d8
    vdiv.f64 d0, d16, d15
    bl scalbn
    vmul.f64 d16, d13, d8
    ldr r0, [sp, #4]
    ldr r1, [sp]
    sub r0, r1, r0
    vmls.f64 d16, d12, d9
    vmov.f64 d14, d0
    vdiv.f64 d0, d16, d15
    bl scalbn
    vcmp.f64 d14, d14
    vmrs APSR_nzcv, fpscr
    vmov.f64 d1, d0
    vcmpvs.f64 d1, d1
    vmrsvs APSR_nzcv, fpscr
    bvs .l824_5
.l824_6:
    vmov.f64 d0, d14
    add sp, sp, #8
    vpop {d8, d9, d10, d11, d12, d13, d14, d15}
    pop {r4, pc}
.l824_5:
    vcmp.f64 d15, #0
    vmrs APSR_nzcv, fpscr
    bne .l824_7
    vcmp.f64 d8, d8
    vmrs APSR_nzcv, fpscr
    vcmpvs.f64 d9, d9
    vmrsvs APSR_nzcv, fpscr
    bvs .l824_7
    vmov r0, r1, d13
    lsr r0, r1, #31
    movw r1, #0
    movt r1, #32752
    bfi r1, r0, #31, #1
    mov r0, #0
    vmov d16, r0, r1
    vmul.f64 d1, d16, d8
    vmul.f64 d14, d16, d9
    b .l824_6
.l824_7:
    vsub.f64 d16, d9, d9
    vcmp.f64 d9, d9
    vmrs APSR_nzcv, fpscr
    bvs .l824_8
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    bvc .l824_8
    vsub.f64 d17, d13, d13
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    bvc .l824_9
    b .l824_10
.l824_8:
    vsub.f64 d17, d13, d13
    vcmp.f64 d17, d8
    vmrs APSR_nzcv, fpscr
    bvs .l824_10
    vsub.f64 d18, d8, d8
    vcmp.f64 d18, d18
    vmrs APSR_nzcv, fpscr
    bvc .l824_10
.l824_9:
    vsub.f64 d17, d12, d12
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    bvs .l824_11
    vcmp.f64 d16, d16
    mov r12, #0
    vmrs APSR_nzcv, fpscr
    vmov d19, r12, r12
    vsub.f64 d17, d8, d8
    vmov.f64 d18, #1.000000e+00
    vcmp.f64 d17, d17
    vmov r1, r2, d9
    vmov r0, r1, d8
    vselvs.f64 d16, d18, d19
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d9, d9
    lsr r2, r2, #31
    lsr r1, r1, #31
    vselvs.f64 d17, d18, d19
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d8, d8
    vselvs.f64 d16, d19, d16
    vmrs APSR_nzcv, fpscr
    vmov lr, r3, d16
    vselvs.f64 d17, d19, d17
    vmov r0, r4, d17
    bfi r3, r2, #31, #1
    vmov d16, lr, r3
    vmul.f64 d18, d16, d11
    bfi r4, r1, #31, #1
    vmov d17, r0, r4
    movw r0, #0
    movt r0, #32752
    vmul.f64 d19, d17, d11
    vmls.f64 d19, d16, d10
    vmla.f64 d18, d17, d10
    vmov d16, r12, r0
    vmul.f64 d14, d18, d16
    vmul.f64 d1, d19, d16
    b .l824_6
.l824_11:
    vsub.f64 d17, d13, d13
.l824_10:
    vcmp.f64 d13, d13
    vmrs APSR_nzcv, fpscr
    bvs .l824_12
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    bvc .l824_12
    vcmp.f64 d16, d16
    b .l824_13
.l824_12:
    vsub.f64 d18, d12, d12
    vcmp.f64 d18, d18
    vmrs APSR_nzcv, fpscr
    bvc .l824_6
    vcmp.f64 d16, d12
.l824_13:
    vmrs APSR_nzcv, fpscr
    bvs .l824_6
    vsub.f64 d16, d8, d8
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    bvs .l824_6
    vcmp.f64 d17, d17
    mov r0, #0
    vmrs APSR_nzcv, fpscr
    vmov d18, r0, r0
    vmov.f64 d16, #1.000000e+00
    vcmp.f64 d13, d13
    vsub.f64 d19, d12, d12
    vmov r0, r1, d13
    vmov r3, r4, d12
    vselvs.f64 d17, d16, d18
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d19, d19
    lsr r1, r1, #31
    vselvs.f64 d17, d18, d17
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d12, d12
    vmov r12, r2, d17
    vselvs.f64 d16, d16, d18
    vmrs APSR_nzcv, fpscr
    bfi r2, r1, #31, #1
    lsr r1, r4, #31
    vselvs.f64 d16, d18, d16
    vmov r3, r0, d16
    vmov d16, r12, r2
    vmul.f64 d17, d8, d16
    vmul.f64 d16, d9, d16
    bfi r0, r1, #31, #1
    vmov d19, r3, r0
    vmls.f64 d17, d9, d19
    vmla.f64 d16, d8, d19
    vmul.f64 d1, d17, d18
    vmul.f64 d14, d16, d18
    b .l824_6

__divdc3.soft:
    push {r4, r5, r6, r7, r11, lr}
    vpush {d8, d9, d10, d11, d12, d13, d14, d15}
    sub sp, sp, #8
    vldr d10, [sp, #112]
    vmov d9, r2, r3
    vldr d11, [sp, #104]
    mov r7, r0
    vcmp.f64 d10, #0
    eor r0, r3, #-2147483648
    mov r5, r3
    mov r6, r2
    vmrs APSR_nzcv, fpscr
    vneg.f64 d16, d10
    vcmp.f64 d11, #0
    vmov.f64 d18, d10
    vneg.f64 d17, d11
    vldr d8, [sp, #96]
    vmov.f64 d14, d9
    vmovmi.f64 d18, d16
    vmrs APSR_nzcv, fpscr
    vmov.f64 d16, d11
    vmov.f64 d15, d8
    vmov.f64 d12, d10
    vmov.f64 d13, d11
    vmovmi.f64 d16, d17
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    vmov d17, r2, r0
    vcmp.f64 d9, #0
    mov r0, #0
    str r0, [sp, #4]
    str r0, [sp]
    vselgt.f64 d16, d16, d18
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d8, #0
    vneg.f64 d18, d8
    vmovmi.f64 d14, d17
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d16, #0
    vmovmi.f64 d15, d18
    vmrs APSR_nzcv, fpscr
    beq .l825_0
    bvs .l825_0
    b .l825_1
.l825_1:
    vsub.f64 d17, d16, d16
    vcmp.f64 d17, d17
    vmov.f64 d12, d10
    vmov.f64 d13, d11
    vmrs APSR_nzcv, fpscr
    bvs .l825_0
    vmov r0, r1, d16
    add r2, sp, #4
    bl frexp
    vmov r0, r1, d11
    ldr r2, [sp, #4]
    rsb r2, r2, #0
    bl scalbn
    vmov r4, r3, d10
    ldr r2, [sp, #4]
    vmov d13, r0, r1
    rsb r2, r2, #0
    mov r0, r4
    mov r1, r3
    bl scalbn
    vmov d12, r0, r1
.l825_0:
    vcmp.f64 d14, d15
    vmrs APSR_nzcv, fpscr
    vselgt.f64 d16, d14, d15
    vcmp.f64 d16, #0
    vmrs APSR_nzcv, fpscr
    beq .l825_2
    bvs .l825_2
    b .l825_3
.l825_3:
    vsub.f64 d17, d16, d16
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    bvs .l825_2
    vmov r0, r1, d16
    mov r2, sp
    bl frexp
    ldr r0, [sp]
    mov r1, r5
    rsb r2, r0, #0
    mov r0, r6
    bl scalbn
    vmov r6, r3, d8
    ldr r2, [sp]
    vmov d9, r0, r1
    rsb r2, r2, #0
    mov r0, r6
    mov r1, r3
    bl scalbn
    vmov d8, r0, r1
.l825_2:
    vmul.f64 d15, d13, d13
    vmla.f64 d15, d12, d12
    vcmp.f64 d15, #0
    vmrs APSR_nzcv, fpscr
    beq .l825_4
    vsub.f64 d17, d9, d9
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    vsub.f64 d16, d8, d8
    vcmpvc.f64 d16, d16
    vmrsvc APSR_nzcv, fpscr
    bvc .l825_4
    vmov r0, r1, d9
    mov r2, #0
    vcmp.f64 d17, d17
    mov r0, #0
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d16, d16
    vmov.f64 d12, d10
    vmov.f64 d13, d11
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d18, r0, r2
    vselvs.f64 d9, d9, d18
    vmrs APSR_nzcv, fpscr
    vmovvc r1, r2, d8
    lsrvc r1, r2, #31
    movvc r2, #0
    bfivc r2, r1, #31, #1
    vmovvc d8, r0, r2
.l825_4:
    vmul.f64 d16, d13, d9
    ldr r2, [sp, #4]
    ldr r3, [sp]
    sub r2, r3, r2
    vmla.f64 d16, d12, d8
    vdiv.f64 d16, d16, d15
    vmov r0, r1, d16
    bl scalbn
    vmul.f64 d16, d13, d8
    ldr r2, [sp, #4]
    ldr r5, [sp]
    sub r2, r5, r2
    vmls.f64 d16, d12, d9
    vmov d14, r0, r1
    vdiv.f64 d16, d16, d15
    vmov r6, r3, d16
    mov r0, r6
    mov r1, r3
    bl scalbn
    vcmp.f64 d14, d14
    vmrs APSR_nzcv, fpscr
    vmov d16, r0, r1
    vcmpvs.f64 d16, d16
    vmrsvs APSR_nzcv, fpscr
    bvs .l825_5
.l825_6:
    vstr d14, [r7]
    vstr d16, [r7, #8]
    add sp, sp, #8
    vpop {d8, d9, d10, d11, d12, d13, d14, d15}
    pop {r4, r5, r6, r7, r11, pc}
.l825_5:
    vcmp.f64 d15, #0
    vmrs APSR_nzcv, fpscr
    bne .l825_7
    vcmp.f64 d8, d8
    vmrs APSR_nzcv, fpscr
    vcmpvs.f64 d9, d9
    vmrsvs APSR_nzcv, fpscr
    bvs .l825_7
    vmov r0, r1, d13
    lsr r0, r1, #31
    movw r1, #0
    movt r1, #32752
    bfi r1, r0, #31, #1
    mov r0, #0
    vmov d17, r0, r1
    vmul.f64 d16, d17, d8
    vmul.f64 d14, d17, d9
    b .l825_6
.l825_7:
    vsub.f64 d17, d9, d9
    vcmp.f64 d9, d9
    vmrs APSR_nzcv, fpscr
    bvs .l825_8
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    bvc .l825_8
    vsub.f64 d18, d13, d13
    vcmp.f64 d18, d18
    vmrs APSR_nzcv, fpscr
    bvc .l825_9
    b .l825_10
.l825_8:
    vsub.f64 d18, d13, d13
    vcmp.f64 d18, d8
    vmrs APSR_nzcv, fpscr
    bvs .l825_10
    vsub.f64 d19, d8, d8
    vcmp.f64 d19, d19
    vmrs APSR_nzcv, fpscr
    bvc .l825_10
.l825_9:
    vsub.f64 d18, d12, d12
    vcmp.f64 d18, d18
    vmrs APSR_nzcv, fpscr
    bvs .l825_11
    vcmp.f64 d17, d17
    mov r0, #0
    vmrs APSR_nzcv, fpscr
    vmov d19, r0, r0
    vsub.f64 d16, d8, d8
    vmov.f64 d18, #1.000000e+00
    vcmp.f64 d16, d16
    vmov r1, r2, d9
    vmov r6, r5, d8
    vselvs.f64 d17, d18, d19
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d9, d9
    lsr r2, r2, #31
    vselvs.f64 d16, d18, d19
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d8, d8
    vselvs.f64 d17, d19, d17
    vmrs APSR_nzcv, fpscr
    vmov r1, r3, d17
    vselvs.f64 d16, d19, d16
    vmov r6, r4, d16
    bfi r3, r2, #31, #1
    lsr r2, r5, #31
    vmov d16, r1, r3
    movw r1, #0
    movt r1, #32752
    vmul.f64 d18, d16, d11
    bfi r4, r2, #31, #1
    vmov d17, r6, r4
    vmul.f64 d19, d17, d11
    vmls.f64 d19, d16, d10
    vmla.f64 d18, d17, d10
    vmov d16, r0, r1
    vmul.f64 d14, d18, d16
    vmul.f64 d16, d19, d16
    b .l825_6
.l825_11:
    vsub.f64 d18, d13, d13
.l825_10:
    vcmp.f64 d13, d13
    vmrs APSR_nzcv, fpscr
    bvs .l825_12
    vcmp.f64 d18, d18
    vmrs APSR_nzcv, fpscr
    bvc .l825_12
    vcmp.f64 d17, d17
    b .l825_13
.l825_12:
    vsub.f64 d19, d12, d12
    vcmp.f64 d19, d19
    vmrs APSR_nzcv, fpscr
    bvc .l825_6
    vcmp.f64 d17, d12
.l825_13:
    vmrs APSR_nzcv, fpscr
    bvs .l825_6
    vsub.f64 d17, d8, d8
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    bvs .l825_6
    vcmp.f64 d18, d18
    mov r0, #0
    vmrs APSR_nzcv, fpscr
    vmov d17, r0, r0
    vmov.f64 d16, #1.000000e+00
    vcmp.f64 d13, d13
    vsub.f64 d19, d12, d12
    vmov r0, r1, d13
    vmov r3, r6, d12
    vselvs.f64 d18, d16, d17
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d19, d19
    lsr r1, r1, #31
    vselvs.f64 d18, d17, d18
    vmrs APSR_nzcv, fpscr
    vcmp.f64 d12, d12
    vmov r0, r2, d18
    vselvs.f64 d16, d16, d17
    vmrs APSR_nzcv, fpscr
    bfi r2, r1, #31, #1
    vselvs.f64 d16, d17, d16
    vmov r3, r5, d16
    vmov d16, r0, r2
    lsr r0, r6, #31
    vmul.f64 d18, d8, d16
    vmul.f64 d20, d9, d16
    bfi r5, r0, #31, #1
    vmov d19, r3, r5
    vmls.f64 d18, d9, d19
    vmla.f64 d20, d8, d19
    vmul.f64 d16, d18, d17
    vmul.f64 d14, d20, d17
    b .l825_6

__mulsc3:
    vmul.f32 s12, s1, s3
    vmul.f32 s14, s0, s2
    vmul.f32 s10, s0, s3
    vmul.f32 s8, s1, s2
    vsub.f32 s6, s14, s12
    vadd.f32 s4, s8, s10
    vcmp.f32 s6, s6
    vmrs APSR_nzcv, fpscr
    vcmpvs.f32 s4, s4
    vmrsvs APSR_nzcv, fpscr
    bvc .l826_0
    push {r4, lr}
    vcmp.f32 s0, s0
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vsub.f32 s5, s0, s0
    mov r0, #0
    vcmp.f32 s5, s5
    movwvc r1, #1
    vmrs APSR_nzcv, fpscr
    movwvs r0, #1
    and r1, r1, r0
    cmp r1, #1
    bne .l826_1
    vsub.f32 s5, s1, s1
    b .l826_2
.l826_1:
    vcmp.f32 s1, s1
    mov r12, #1
    vmrs APSR_nzcv, fpscr
    bvs .l826_3
    vsub.f32 s5, s1, s1
    vcmp.f32 s5, s5
    vmrs APSR_nzcv, fpscr
    bvc .l826_3
.l826_2:
    vcmp.f32 s5, s5
    mov r2, #0
    vmrs APSR_nzcv, fpscr
    vcmp.f32 s1, s1
    mov r3, #0
    vmov lr, s1
    vmov s1, r1
    mov r12, #0
    vmov r1, s0
    vcvt.f32.u32 s1, s1
    vmov r0, s1
    movwvs r2, #1
    vmrs APSR_nzcv, fpscr
    vcmp.f32 s3, s3
    lsr lr, lr, #31
    lsr r1, r1, #31
    bfi r0, r1, #31, #1
    movwvc r3, #1
    and r2, r3, r2
    vmov r3, s3
    vmrs APSR_nzcv, fpscr
    vmov s0, r2
    vmov r2, s2
    vcvt.f32.u32 s0, s0
    vcmp.f32 s2, s2
    vmov r4, s0
    and r3, r3, #-2147483648
    vmov s0, r3
    and r2, r2, #-2147483648
    vselvs.f32 s3, s0, s3
    vmrs APSR_nzcv, fpscr
    vmov s1, r2
    vmov s0, r0
    bfi r4, lr, #31, #1
    vselvs.f32 s2, s1, s2
    vmov s1, r4
.l826_3:
    vsub.f32 s5, s2, s2
    vcmp.f32 s2, s2
    vmrs APSR_nzcv, fpscr
    bvs .l826_4
    vcmp.f32 s5, s5
    vmrs APSR_nzcv, fpscr
    bvc .l826_4
    vsub.f32 s7, s3, s3
    b .l826_5
.l826_4:
    vcmp.f32 s3, s3
    vmrs APSR_nzcv, fpscr
    bvs .l826_6
    vsub.f32 s7, s3, s3
    vcmp.f32 s7, s7
    vmrs APSR_nzcv, fpscr
    bvc .l826_6
.l826_5:
    vcmp.f32 s7, s7
    mov r2, #0
    vmrs APSR_nzcv, fpscr
    vmov s6, r2
    vmov.f32 s4, #1.000000e+00
    vcmp.f32 s5, s5
    vmov r3, s1
    vmov r12, s2
    vmov lr, s3
    vmov r2, s0
    vselvs.f32 s8, s4, s6
    vmrs APSR_nzcv, fpscr
    vcmp.f32 s3, s3
    and r3, r3, #-2147483648
    lsr r12, r12, #31
    lsr r1, lr, #31
    and r2, r2, #-2147483648
    vselvs.f32 s4, s4, s6
    vmrs APSR_nzcv, fpscr
    vcmp.f32 s2, s2
    vselvs.f32 s8, s6, s8
    vmrs APSR_nzcv, fpscr
    vcmp.f32 s1, s1
    vmov r4, s8
    vselvs.f32 s2, s6, s4
    vmrs APSR_nzcv, fpscr
    vmov r0, s2
    vmov s2, r3
    bfi r4, r1, #31, #1
    vcmp.f32 s0, s0
    vmov s4, r2
    vmov s3, r4
    vselvs.f32 s1, s2, s1
    vmrs APSR_nzcv, fpscr
    bfi r0, r12, #31, #1
    vmov s2, r0
    vselvs.f32 s0, s4, s0
.l826_7:
    vmul.f32 s4, s3, s0
    movw r0, #0
    movt r0, #32640
    vmul.f32 s0, s2, s0
    vmla.f32 s4, s2, s1
    vmls.f32 s0, s3, s1
    vmov s2, r0
    vmul.f32 s4, s4, s2
    vmul.f32 s6, s0, s2
.l826_8:
    pop {r4, lr}
.l826_0:
    vmov.f32 s0, s6
    vmov.f32 s1, s4
    bx lr
.l826_6:
    cmp r12, #0
    beq .l826_7
    vcmp.f32 s14, s14
    vmrs APSR_nzcv, fpscr
    bvs .l826_9
    vsub.f32 s14, s14, s14
    vcmp.f32 s14, s14
    vmrs APSR_nzcv, fpscr
    bvs .l826_10
.l826_9:
    vcmp.f32 s12, s12
    vmrs APSR_nzcv, fpscr
    bvs .l826_11
    vsub.f32 s12, s12, s12
    vcmp.f32 s12, s12
    vmrs APSR_nzcv, fpscr
    bvs .l826_10
.l826_11:
    vcmp.f32 s10, s10
    vmrs APSR_nzcv, fpscr
    bvs .l826_12
    vsub.f32 s10, s10, s10
    vcmp.f32 s10, s10
    vmrs APSR_nzcv, fpscr
    bvs .l826_10
.l826_12:
    vcmp.f32 s8, s8
    vmrs APSR_nzcv, fpscr
    bvs .l826_8
    vsub.f32 s8, s8, s8
    vcmp.f32 s8, s8
    vmrs APSR_nzcv, fpscr
    bvc .l826_8
.l826_10:
    vmov r0, s3
    vcmp.f32 s3, s3
    vmrs APSR_nzcv, fpscr
    vmov r3, s2
    vcmp.f32 s2, s2
    vmov r1, s1
    vmov r2, s0
    and r0, r0, #-2147483648
    vmov s8, r0
    and r0, r3, #-2147483648
    vselvs.f32 s3, s8, s3
    vmrs APSR_nzcv, fpscr
    vmov s10, r0
    and r1, r1, #-2147483648
    vcmp.f32 s1, s1
    vmov s4, r1
    and r1, r2, #-2147483648
    vmov s6, r1
    vselvs.f32 s2, s10, s2
    vmrs APSR_nzcv, fpscr
    vcmp.f32 s0, s0
    vselvs.f32 s1, s4, s1
    vmrs APSR_nzcv, fpscr
    vselvs.f32 s0, s6, s0
    b .l826_7

__mulsc3.soft:
    push {r4, r5, r6, r7, r11, lr}
    vldr s0, [sp, #24]
    vmov s4, r2
    vmov s2, r3
    vmov s6, r1
    vmul.f32 s1, s4, s0
    vmul.f32 s3, s6, s2
    vmul.f32 s14, s6, s0
    vmul.f32 s12, s4, s2
    vsub.f32 s10, s3, s1
    vadd.f32 s8, s12, s14
    vcmp.f32 s10, s10
    vmrs APSR_nzcv, fpscr
    vcmpvs.f32 s8, s8
    vmrsvs APSR_nzcv, fpscr
    bvc .l827_0
    vcmp.f32 s6, s6
    mov r4, #0
    vmrs APSR_nzcv, fpscr
    vsub.f32 s5, s6, s6
    mov r5, #0
    vcmp.f32 s5, s5
    movwvc r4, #1
    vmrs APSR_nzcv, fpscr
    movwvs r5, #1
    and r4, r4, r5
    cmp r4, #1
    bne .l827_1
    vsub.f32 s5, s4, s4
    b .l827_2
.l827_1:
    vcmp.f32 s4, s4
    mov r7, #1
    vmrs APSR_nzcv, fpscr
    bvs .l827_3
    vsub.f32 s5, s4, s4
    vcmp.f32 s5, s5
    vmrs APSR_nzcv, fpscr
    bvc .l827_3
.l827_2:
    vcmp.f32 s5, s5
    mov r5, #0
    vmrs APSR_nzcv, fpscr
    vcmp.f32 s4, s4
    vmov s4, r4
    mov r6, #0
    vmov r4, s0
    lsr r2, r2, #31
    vcvt.f32.u32 s4, s4
    lsr r1, r1, #31
    and r3, r3, #-2147483648
    mov r7, #0
    vmov lr, s4
    movwvs r5, #1
    vmrs APSR_nzcv, fpscr
    vcmp.f32 s0, s0
    and r4, r4, #-2147483648
    vmov s4, r4
    bfi lr, r1, #31, #1
    movwvc r6, #1
    vmrs APSR_nzcv, fpscr
    and r6, r6, r5
    vcmp.f32 s2, s2
    vmov s6, r6
    vcvt.f32.u32 s6, s6
    vmov r12, s6
    vmov s6, r3
    vselvs.f32 s0, s4, s0
    vmrs APSR_nzcv, fpscr
    bfi r12, r2, #31, #1
    vmov s4, r12
    vselvs.f32 s2, s6, s2
    vmov s6, lr
    b .l827_4
.l827_3:
    mov r12, r2
    mov lr, r1
.l827_4:
    vsub.f32 s5, s2, s2
    vcmp.f32 s2, s2
    vmrs APSR_nzcv, fpscr
    bvs .l827_5
    vcmp.f32 s5, s5
    vmrs APSR_nzcv, fpscr
    bvc .l827_5
    vsub.f32 s7, s0, s0
    b .l827_6
.l827_5:
    vcmp.f32 s0, s0
    vmrs APSR_nzcv, fpscr
    bvs .l827_7
    vsub.f32 s7, s0, s0
    vcmp.f32 s7, s7
    vmrs APSR_nzcv, fpscr
    bvc .l827_7
.l827_6:
    vcmp.f32 s7, s7
    mov r3, #0
    vmrs APSR_nzcv, fpscr
    vmov.f32 s8, #1.000000e+00
    vmov s10, r3
    and r6, r12, #-2147483648
    vcmp.f32 s5, s5
    and r7, lr, #-2147483648
    vmov r2, s0
    vmov r1, s2
    vselvs.f32 s12, s8, s10
    vmrs APSR_nzcv, fpscr
    vcmp.f32 s0, s0
    lsr r2, r2, #31
    lsr r1, r1, #31
    vselvs.f32 s8, s8, s10
    vmrs APSR_nzcv, fpscr
    vcmp.f32 s2, s2
    vselvs.f32 s0, s10, s12
    vmrs APSR_nzcv, fpscr
    vcmp.f32 s4, s4
    vmov r3, s0
    vmov s0, r6
    vselvs.f32 s2, s10, s8
    vmrs APSR_nzcv, fpscr
    vmov r4, s2
    vcmp.f32 s6, s6
    bfi r3, r2, #31, #1
    vmov s2, r7
    vselvs.f32 s4, s0, s4
    vmrs APSR_nzcv, fpscr
    bfi r4, r1, #31, #1
    vmov s0, r3
    vselvs.f32 s6, s2, s6
    vmov s2, r4
.l827_8:
    vmul.f32 s8, s0, s6
    movw r1, #0
    movt r1, #32640
    vmul.f32 s6, s2, s6
    vmla.f32 s8, s2, s4
    vmls.f32 s6, s0, s4
    vmov s0, r1
    vmul.f32 s8, s8, s0
    vmul.f32 s10, s6, s0
.l827_0:
    vstr s10, [r0]
    vstr s8, [r0, #4]
    pop {r4, r5, r6, r7, r11, pc}
.l827_7:
    cmp r7, #0
    beq .l827_8
    vcmp.f32 s3, s3
    vmrs APSR_nzcv, fpscr
    bvs .l827_9
    vsub.f32 s3, s3, s3
    vcmp.f32 s3, s3
    vmrs APSR_nzcv, fpscr
    bvs .l827_10
.l827_9:
    vcmp.f32 s1, s1
    vmrs APSR_nzcv, fpscr
    bvs .l827_11
    vsub.f32 s1, s1, s1
    vcmp.f32 s1, s1
    vmrs APSR_nzcv, fpscr
    bvs .l827_10
.l827_11:
    vcmp.f32 s14, s14
    vmrs APSR_nzcv, fpscr
    bvs .l827_12
    vsub.f32 s14, s14, s14
    vcmp.f32 s14, s14
    vmrs APSR_nzcv, fpscr
    bvs .l827_10
.l827_12:
    vcmp.f32 s12, s12
    vmrs APSR_nzcv, fpscr
    bvs .l827_0
    vsub.f32 s12, s12, s12
    vcmp.f32 s12, s12
    vmrs APSR_nzcv, fpscr
    bvc .l827_0
.l827_10:
    vmov r1, s0
    and r3, r12, #-2147483648
    vcmp.f32 s0, s0
    vmrs APSR_nzcv, fpscr
    vmov r2, s2
    vcmp.f32 s2, s2
    vmov s8, r3
    and r3, lr, #-2147483648
    vmov s10, r3
    and r1, r1, #-2147483648
    vmov s12, r1
    and r1, r2, #-2147483648
    vselvs.f32 s0, s12, s0
    vmrs APSR_nzcv, fpscr
    vmov s14, r1
    vcmp.f32 s4, s4
    vselvs.f32 s2, s14, s2
    vmrs APSR_nzcv, fpscr
    vcmp.f32 s6, s6
    vselvs.f32 s4, s8, s4
    vmrs APSR_nzcv, fpscr
    vselvs.f32 s6, s10, s6
    b .l827_8

__lasm_divsc3:
    vmul.f32 s8, s3, s3
    vmla.f32 s8, s2, s2
    vcmp.f32 s8, #0
    vmrs APSR_nzcv, fpscr
    beq .l828_0
    vsub.f32 s4, s1, s1
    vsub.f32 s6, s0, s0
    vcmp.f32 s6, s4
    vmrs APSR_nzcv, fpscr
    bvs .l828_1
.l828_0:
    vmul.f32 s4, s0, s2
    vmul.f32 s10, s1, s2
    vmla.f32 s4, s1, s3
    vmls.f32 s10, s0, s3
    vdiv.f32 s6, s4, s8
    vcmp.f32 s6, s6
    vdiv.f32 s4, s10, s8
    vmrs APSR_nzcv, fpscr
    vcmpvs.f32 s4, s4
    vmrsvs APSR_nzcv, fpscr
    bvs .l828_2
.l828_3:
    vmov.f32 s0, s6
    vmov.f32 s1, s4
    bx lr
.l828_2:
    vcmp.f32 s8, #0
    vmrs APSR_nzcv, fpscr
    bne .l828_4
    vcmp.f32 s1, s1
    vmrs APSR_nzcv, fpscr
    vcmpvs.f32 s0, s0
    vmrsvs APSR_nzcv, fpscr
    bvs .l828_4
    vmov r0, s2
    movw r1, #0
    movt r1, #32640
    bfi r0, r1, #0, #31
    vmov s2, r0
    vmul.f32 s4, s2, s1
    vmul.f32 s6, s2, s0
    b .l828_3
.l828_4:
    vsub.f32 s8, s0, s0
    vcmp.f32 s0, s0
    vmrs APSR_nzcv, fpscr
    bvs .l828_5
    vcmp.f32 s8, s8
    vmrs APSR_nzcv, fpscr
    bvc .l828_5
    vsub.f32 s10, s2, s2
    vcmp.f32 s10, s10
    vmrs APSR_nzcv, fpscr
    bvc .l828_6
    b .l828_7
.l828_5:
    vsub.f32 s10, s2, s2
    vcmp.f32 s10, s1
    vmrs APSR_nzcv, fpscr
    bvs .l828_7
    vsub.f32 s12, s1, s1
    vcmp.f32 s12, s12
    vmrs APSR_nzcv, fpscr
    bvc .l828_7
.l828_6:
    vsub.f32 s10, s3, s3
    vcmp.f32 s10, s10
    vmrs APSR_nzcv, fpscr
    bvs .l828_8
    vcmp.f32 s8, s8
    mov r0, #0
    vmrs APSR_nzcv, fpscr
    vmov s10, r0
    vmov.f32 s6, #1.000000e+00
    vcmp.f32 s0, s0
    vsub.f32 s4, s1, s1
    vmov r0, s0
    vmov r2, s1
    vselvs.f32 s8, s6, s10
    vmrs APSR_nzcv, fpscr
    vcmp.f32 s4, s4
    lsr r0, r0, #31
    vselvs.f32 s8, s10, s8
    vmrs APSR_nzcv, fpscr
    vcmp.f32 s1, s1
    vmov r1, s8
    vselvs.f32 s4, s6, s10
    vmrs APSR_nzcv, fpscr
    bfi r1, r0, #31, #1
    lsr r0, r2, #31
    vselvs.f32 s0, s10, s4
    vmov r3, s0
    vmov s0, r1
    vmul.f32 s6, s0, s2
    bfi r3, r0, #31, #1
    movw r0, #0
    movt r0, #32640
    vmov s4, r3
    vmul.f32 s2, s4, s2
    vmla.f32 s6, s4, s3
    vmls.f32 s2, s0, s3
    vmov s0, r0
    vmul.f32 s6, s6, s0
    vmul.f32 s4, s2, s0
    b .l828_3
.l828_1:
    vmov r0, s0
    vcmp.f32 s6, s6
    vmrs APSR_nzcv, fpscr
    vcmp.f32 s4, s4
    and r0, r0, #-2147483648
    vmov s10, r0
    vselvs.f32 s0, s0, s10
    vmrs APSR_nzcv, fpscr
    vmovvc r0, s1
    andvc r0, r0, #-2147483648
    vmovvc s1, r0
    b .l828_0
.l828_8:
    vsub.f32 s10, s2, s2
.l828_7:
    vcmp.f32 s2, s2
    vmrs APSR_nzcv, fpscr
    bvs .l828_9
    vcmp.f32 s10, s10
    vmrs APSR_nzcv, fpscr
    bvc .l828_9
    vcmp.f32 s8, s8
    b .l828_10
.l828_9:
    vsub.f32 s12, s3, s3
    vcmp.f32 s12, s12
    vmrs APSR_nzcv, fpscr
    bvc .l828_3
    vcmp.f32 s8, s3
.l828_10:
    vmrs APSR_nzcv, fpscr
    vsubvc.f32 s8, s1, s1
    vcmpvc.f32 s8, s8
    vmrsvc APSR_nzcv, fpscr
    bvs .l828_3
    vcmp.f32 s10, s10
    mov r0, #0
    vmrs APSR_nzcv, fpscr
    vmov s8, r0
    vmov.f32 s4, #1.000000e+00
    vcmp.f32 s2, s2
    vsub.f32 s6, s3, s3
    vmov r0, s2
    vmov r2, s3
    vselvs.f32 s10, s4, s8
    vmrs APSR_nzcv, fpscr
    vcmp.f32 s6, s6
    lsr r0, r0, #31
    vselvs.f32 s10, s8, s10
    vmrs APSR_nzcv, fpscr
    vcmp.f32 s3, s3
    vmov r1, s10
    vselvs.f32 s2, s4, s8
    vmrs APSR_nzcv, fpscr
    bfi r1, r0, #31, #1
    lsr r0, r2, #31
    vselvs.f32 s2, s8, s2
    vmov r3, s2
    vmov s2, r1
    vmul.f32 s4, s2, s1
    vmul.f32 s2, s2, s0
    bfi r3, r0, #31, #1
    vmov s6, r3
    vmls.f32 s4, s6, s0
    vmla.f32 s2, s6, s1
    vmul.f32 s4, s4, s8
    vmul.f32 s6, s2, s8
    b .l828_3

__lasm_divsc3.soft:
    push {r11, lr}
    vldr s0, [sp, #8]
    vmov s6, r3
    vmov s2, r2
    vmul.f32 s12, s0, s0
    vmov s4, r1
    vmla.f32 s12, s6, s6
    vcmp.f32 s12, #0
    vmrs APSR_nzcv, fpscr
    beq .l829_0
    vsub.f32 s8, s2, s2
    vsub.f32 s10, s4, s4
    vcmp.f32 s10, s8
    vmrs APSR_nzcv, fpscr
    bvs .l829_1
.l829_0:
    vmul.f32 s8, s4, s6
    vmul.f32 s14, s2, s6
    vmla.f32 s8, s2, s0
    vmls.f32 s14, s4, s0
    vdiv.f32 s10, s8, s12
    vcmp.f32 s10, s10
    vdiv.f32 s8, s14, s12
    vmrs APSR_nzcv, fpscr
    vcmpvs.f32 s8, s8
    vmrsvs APSR_nzcv, fpscr
    bvs .l829_2
.l829_3:
    vstr s10, [r0]
    vstr s8, [r0, #4]
    pop {r11, pc}
.l829_2:
    vcmp.f32 s12, #0
    vmrs APSR_nzcv, fpscr
    bne .l829_4
    vcmp.f32 s2, s2
    vmrs APSR_nzcv, fpscr
    vcmpvs.f32 s4, s4
    vmrsvs APSR_nzcv, fpscr
    bvs .l829_4
    movw r1, #0
    movt r1, #32640
    bfi r3, r1, #0, #31
    vmov s0, r3
    vmul.f32 s8, s0, s2
    vmul.f32 s10, s0, s4
    b .l829_3
.l829_4:
    vsub.f32 s12, s4, s4
    vcmp.f32 s4, s4
    vmrs APSR_nzcv, fpscr
    bvs .l829_5
    vcmp.f32 s12, s12
    vmrs APSR_nzcv, fpscr
    bvc .l829_5
    vsub.f32 s14, s6, s6
    vcmp.f32 s14, s14
    vmrs APSR_nzcv, fpscr
    bvc .l829_6
    b .l829_7
.l829_5:
    vsub.f32 s14, s6, s6
    vcmp.f32 s14, s2
    vmrs APSR_nzcv, fpscr
    bvs .l829_7
    vsub.f32 s1, s2, s2
    vcmp.f32 s1, s1
    vmrs APSR_nzcv, fpscr
    bvc .l829_7
.l829_6:
    vsub.f32 s14, s0, s0
    vcmp.f32 s14, s14
    vmrs APSR_nzcv, fpscr
    bvs .l829_8
    vcmp.f32 s12, s12
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov.f32 s10, #1.000000e+00
    vmov s14, r1
    lsr r2, r2, #31
    vcmp.f32 s4, s4
    vsub.f32 s8, s2, s2
    vmov r12, s4
    vselvs.f32 s12, s10, s14
    vmrs APSR_nzcv, fpscr
    vcmp.f32 s8, s8
    lsr r3, r12, #31
    vselvs.f32 s12, s14, s12
    vmrs APSR_nzcv, fpscr
    vcmp.f32 s2, s2
    vmov lr, s12
    vselvs.f32 s8, s10, s14
    vmrs APSR_nzcv, fpscr
    bfi lr, r3, #31, #1
    vselvs.f32 s2, s14, s8
    vmov r1, s2
    vmov s2, lr
    vmul.f32 s8, s2, s6
    bfi r1, r2, #31, #1
    vmov s4, r1
    movw r1, #0
    movt r1, #32640
    vmul.f32 s6, s4, s6
    vmla.f32 s8, s4, s0
    vmls.f32 s6, s2, s0
    vmov s0, r1
    vmul.f32 s10, s8, s0
    vmul.f32 s8, s6, s0
    b .l829_3
.l829_1:
    vcmp.f32 s10, s10
    and r1, r1, #-2147483648
    vmrs APSR_nzcv, fpscr
    vcmp.f32 s8, s8
    vmov s14, r1
    vselvs.f32 s4, s4, s14
    vmrs APSR_nzcv, fpscr
    andvc r2, r2, #-2147483648
    vmovvc s2, r2
    b .l829_0
.l829_8:
    vsub.f32 s14, s6, s6
.l829_7:
    vcmp.f32 s6, s6
    vmrs APSR_nzcv, fpscr
    bvs .l829_9
    vcmp.f32 s14, s14
    vmrs APSR_nzcv, fpscr
    bvc .l829_9
    vcmp.f32 s12, s12
    b .l829_10
.l829_9:
    vsub.f32 s1, s0, s0
    vcmp.f32 s1, s1
    vmrs APSR_nzcv, fpscr
    bvc .l829_3
    vcmp.f32 s12, s0
.l829_10:
    vmrs APSR_nzcv, fpscr
    vsubvc.f32 s12, s2, s2
    vcmpvc.f32 s12, s12
    vmrsvc APSR_nzcv, fpscr
    bvs .l829_3
    vcmp.f32 s14, s14
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov.f32 s8, #1.000000e+00
    vmov s12, r1
    lsr r3, r3, #31
    vcmp.f32 s6, s6
    vsub.f32 s10, s0, s0
    vmov r12, s0
    vselvs.f32 s14, s8, s12
    vmrs APSR_nzcv, fpscr
    vcmp.f32 s10, s10
    vselvs.f32 s6, s12, s14
    vmrs APSR_nzcv, fpscr
    vcmp.f32 s0, s0
    vmov r1, s6
    vselvs.f32 s6, s8, s12
    vmrs APSR_nzcv, fpscr
    bfi r1, r3, #31, #1
    vmov s0, r1
    lsr r1, r12, #31
    vselvs.f32 s6, s12, s6
    vmov r2, s6
    vmul.f32 s6, s0, s2
    vmul.f32 s0, s0, s4
    bfi r2, r1, #31, #1
    vmov s8, r2
    vmla.f32 s0, s8, s2
    vmls.f32 s6, s8, s4
    vmul.f32 s8, s6, s12
    vmul.f32 s10, s0, s12
    b .l829_3

__divsc3:
    push {r11, lr}
    vcvt.f64.f32 d16, s0
    vcvt.f64.f32 d17, s1
    vcvt.f64.f32 d2, s2
    vcvt.f64.f32 d3, s3
    vmov.f64 d0, d16
    vmov.f64 d1, d17
    bl __divdc3
    vcvt.f32.f64 s0, d0
    vcvt.f32.f64 s1, d1
    pop {r11, pc}

__divsc3.soft:
    push {r4, lr}
    sub sp, sp, #40
    vmov s0, r1
    vldr s2, [sp, #48]
    vmov s4, r2
    mov r4, r0
    vcvt.f64.f32 d16, s0
    add r0, sp, #24
    vmov s0, r3
    vmov r1, r3, d16
    vcvt.f64.f32 d16, s2
    vcvt.f64.f32 d17, s0
    vcvt.f64.f32 d18, s4
    vstr d18, [sp]
    vstr d17, [sp, #8]
    vstr d16, [sp, #16]
    mov r2, r1
    bl __divdc3
    vldr d16, [sp, #24]
    vldr d17, [sp, #32]
    vcvt.f32.f64 s2, d16
    vcvt.f32.f64 s0, d17
    vstr s2, [r4]
    vstr s0, [r4, #4]
    add sp, sp, #40
    pop {r4, pc}

cabs:
    b hypot

carg:
    vmov.f64 d16, d0
    vmov.f64 d0, d1
    vmov.f64 d1, d16
    b atan2

carg.soft:
    push {r11, lr}
    mov lr, r3
    mov r12, r1
    mov r3, r0
    mov r0, r2
    mov r2, r3
    mov r1, lr
    mov r3, r12
    pop {r11, lr}
    b atan2

creal:
    bx lr

cimag:
    vmov.f64 d0, d1
    bx lr

cimag.soft:
    mov r1, r3
    mov r0, r2
    bx lr

conj:
    vneg.f64 d1, d1
    bx lr

conj.soft:
    ldr r1, [sp, #4]
    ldr r12, [sp]
    eor r1, r1, #-2147483648
    stm r0, {r2, r3, r12}
    str r1, [r0, #12]
    bx lr

__muldi3:
    mul r1, r1, r2
    umull r12, r2, r2, r0
    mla r0, r3, r0, r1
    add r1, r0, r2
    mov r0, r12
    bx lr

__ashldi3:
    tst r2, #32
    andne r1, r2, #31
    lslne r1, r0, r1
    movne r0, #0
    bxne lr
.l841_0:
    cmp r2, #0
    rsbne r3, r2, #32
    lslne r1, r1, r2
    orrne r1, r1, r0, lsr r3
    lslne r0, r0, r2
    bx lr

__lshrdi3:
    tst r2, #32
    andne r0, r2, #31
    lsrne r0, r1, r0
    movne r1, #0
    bxne lr
.l842_0:
    cmp r2, #0
    rsbne r3, r2, #32
    lslne r3, r1, r3
    orrne r0, r3, r0, lsr r2
    lsrne r1, r1, r2
    bx lr

__ashrdi3:
    tst r2, #32
    andne r0, r2, #31
    asrne r0, r1, r0
    asrne r1, r1, #31
    bxne lr
.l843_0:
    cmp r2, #0
    rsbne r3, r2, #32
    lslne r3, r1, r3
    orrne r0, r3, r0, lsr r2
    asrne r1, r1, r2
    bx lr

__cmpdi2:
    push {r11, lr}
    eor r12, r1, r3
    eor lr, r0, r2
    orrs r12, lr, r12
    mov r12, #2
    movweq r12, #1
    subs r0, r0, r2
    sbcs r0, r1, r3
    movwlt r12, #0
    mov r0, r12
    pop {r11, pc}

__ucmpdi2:
    push {r11, lr}
    eor r12, r1, r3
    eor lr, r0, r2
    orrs r12, lr, r12
    mov r12, #2
    movweq r12, #1
    subs r0, r0, r2
    sbcs r0, r1, r3
    movwlo r12, #0
    mov r0, r12
    pop {r11, pc}

__mulsi3:
    cmp r1, #0
    moveq r0, #0
    bxeq lr
.l846_0:
    mov r2, r0
    mov r0, #0
.l846_1:
    tst r1, #1
    addne r0, r0, r2
    lsl r2, r2, #1
    lsrs r1, r1, #1
    bne .l846_1
    bx lr

ffs:
    cmp r0, #0
    moveq r0, #0
    bxeq lr
.l853_0:
    rsb r1, r0, #0
    mov r2, #16
    and r1, r1, r0
    mov r0, #0
.l853_1:
    rsb r3, r2, #32
    lsrs r3, r1, r3
    mov r3, #0
    moveq r3, r2
    add r0, r3, r0
    lsl r1, r1, r3
    lsrs r2, r2, #1
    bne .l853_1
    rsb r0, r0, #32
    bx lr

ffsll:
    orrs r2, r0, r1
    moveq r0, #0
    bxeq lr
.l854_0:
    push {r11, lr}
    bl __ctzdi2
    add r0, r0, #1
    pop {r11, pc}

ffsl:
    cmp r0, #0
    moveq r0, #0
    bxeq lr
.l855_0:
    push {r11, lr}
    asr r1, r0, #31
    bl __ctzdi2
    add r0, r0, #1
    pop {r11, pc}

__ctype_b_loc:
    movw r0, :lower16:__lasm_class
    movt r0, :upper16:__lasm_class
    add r1, r0, #256
    movw r0, :lower16:__lasm_class_at
    movt r0, :upper16:__lasm_class_at
    str r1, [r0]
    bx lr

__ctype_tolower_loc:
    movw r0, :lower16:__lasm_lower
    movt r0, :upper16:__lasm_lower
    add r1, r0, #512
    movw r0, :lower16:__lasm_lower_at
    movt r0, :upper16:__lasm_lower_at
    str r1, [r0]
    bx lr

__ctype_toupper_loc:
    movw r0, :lower16:__lasm_upper
    movt r0, :upper16:__lasm_upper
    add r1, r0, #512
    movw r0, :lower16:__lasm_upper_at
    movt r0, :upper16:__lasm_upper_at
    str r1, [r0]
    bx lr

__lasm_class:
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 2, 2, 2, 2, 2, 2, 2, 2
    .short 2, 8195, 8194, 8194, 8194, 8194, 2, 2
    .short 2, 2, 2, 2, 2, 2, 2, 2
    .short 2, 2, 2, 2, 2, 2, 2, 2
    .short 24577, 49156, 49156, 49156, 49156, 49156, 49156, 49156
    .short 49156, 49156, 49156, 49156, 49156, 49156, 49156, 49156
    .short 55304, 55304, 55304, 55304, 55304, 55304, 55304, 55304
    .short 55304, 55304, 49156, 49156, 49156, 49156, 49156, 49156
    .short 49156, 54536, 54536, 54536, 54536, 54536, 54536, 50440
    .short 50440, 50440, 50440, 50440, 50440, 50440, 50440, 50440
    .short 50440, 50440, 50440, 50440, 50440, 50440, 50440, 50440
    .short 50440, 50440, 50440, 49156, 49156, 49156, 49156, 49156
    .short 49156, 54792, 54792, 54792, 54792, 54792, 54792, 50696
    .short 50696, 50696, 50696, 50696, 50696, 50696, 50696, 50696
    .short 50696, 50696, 50696, 50696, 50696, 50696, 50696, 50696
    .short 50696, 50696, 50696, 49156, 49156, 49156, 49156, 2
    .zero 256
    .balign 4

__lasm_lower:
    .long 4294967168, 4294967169, 4294967170, 4294967171, 4294967172, 4294967173, 4294967174, 4294967175
    .long 4294967176, 4294967177, 4294967178, 4294967179, 4294967180, 4294967181, 4294967182, 4294967183
    .long 4294967184, 4294967185, 4294967186, 4294967187, 4294967188, 4294967189, 4294967190, 4294967191
    .long 4294967192, 4294967193, 4294967194, 4294967195, 4294967196, 4294967197, 4294967198, 4294967199
    .long 4294967200, 4294967201, 4294967202, 4294967203, 4294967204, 4294967205, 4294967206, 4294967207
    .long 4294967208, 4294967209, 4294967210, 4294967211, 4294967212, 4294967213, 4294967214, 4294967215
    .long 4294967216, 4294967217, 4294967218, 4294967219, 4294967220, 4294967221, 4294967222, 4294967223
    .long 4294967224, 4294967225, 4294967226, 4294967227, 4294967228, 4294967229, 4294967230, 4294967231
    .long 4294967232, 4294967233, 4294967234, 4294967235, 4294967236, 4294967237, 4294967238, 4294967239
    .long 4294967240, 4294967241, 4294967242, 4294967243, 4294967244, 4294967245, 4294967246, 4294967247
    .long 4294967248, 4294967249, 4294967250, 4294967251, 4294967252, 4294967253, 4294967254, 4294967255
    .long 4294967256, 4294967257, 4294967258, 4294967259, 4294967260, 4294967261, 4294967262, 4294967263
    .long 4294967264, 4294967265, 4294967266, 4294967267, 4294967268, 4294967269, 4294967270, 4294967271
    .long 4294967272, 4294967273, 4294967274, 4294967275, 4294967276, 4294967277, 4294967278, 4294967279
    .long 4294967280, 4294967281, 4294967282, 4294967283, 4294967284, 4294967285, 4294967286, 4294967287
    .long 4294967288, 4294967289, 4294967290, 4294967291, 4294967292, 4294967293, 4294967294, 4294967295
    .long 0, 1, 2, 3, 4, 5, 6, 7
    .long 8, 9, 10, 11, 12, 13, 14, 15
    .long 16, 17, 18, 19, 20, 21, 22, 23
    .long 24, 25, 26, 27, 28, 29, 30, 31
    .long 32, 33, 34, 35, 36, 37, 38, 39
    .long 40, 41, 42, 43, 44, 45, 46, 47
    .long 48, 49, 50, 51, 52, 53, 54, 55
    .long 56, 57, 58, 59, 60, 61, 62, 63
    .long 64, 97, 98, 99, 100, 101, 102, 103
    .long 104, 105, 106, 107, 108, 109, 110, 111
    .long 112, 113, 114, 115, 116, 117, 118, 119
    .long 120, 121, 122, 91, 92, 93, 94, 95
    .long 96, 97, 98, 99, 100, 101, 102, 103
    .long 104, 105, 106, 107, 108, 109, 110, 111
    .long 112, 113, 114, 115, 116, 117, 118, 119
    .long 120, 121, 122, 123, 124, 125, 126, 127
    .long 128, 129, 130, 131, 132, 133, 134, 135
    .long 136, 137, 138, 139, 140, 141, 142, 143
    .long 144, 145, 146, 147, 148, 149, 150, 151
    .long 152, 153, 154, 155, 156, 157, 158, 159
    .long 160, 161, 162, 163, 164, 165, 166, 167
    .long 168, 169, 170, 171, 172, 173, 174, 175
    .long 176, 177, 178, 179, 180, 181, 182, 183
    .long 184, 185, 186, 187, 188, 189, 190, 191
    .long 192, 193, 194, 195, 196, 197, 198, 199
    .long 200, 201, 202, 203, 204, 205, 206, 207
    .long 208, 209, 210, 211, 212, 213, 214, 215
    .long 216, 217, 218, 219, 220, 221, 222, 223
    .long 224, 225, 226, 227, 228, 229, 230, 231
    .long 232, 233, 234, 235, 236, 237, 238, 239
    .long 240, 241, 242, 243, 244, 245, 246, 247
    .long 248, 249, 250, 251, 252, 253, 254, 255
    .balign 4

__lasm_upper:
    .long 4294967168, 4294967169, 4294967170, 4294967171, 4294967172, 4294967173, 4294967174, 4294967175
    .long 4294967176, 4294967177, 4294967178, 4294967179, 4294967180, 4294967181, 4294967182, 4294967183
    .long 4294967184, 4294967185, 4294967186, 4294967187, 4294967188, 4294967189, 4294967190, 4294967191
    .long 4294967192, 4294967193, 4294967194, 4294967195, 4294967196, 4294967197, 4294967198, 4294967199
    .long 4294967200, 4294967201, 4294967202, 4294967203, 4294967204, 4294967205, 4294967206, 4294967207
    .long 4294967208, 4294967209, 4294967210, 4294967211, 4294967212, 4294967213, 4294967214, 4294967215
    .long 4294967216, 4294967217, 4294967218, 4294967219, 4294967220, 4294967221, 4294967222, 4294967223
    .long 4294967224, 4294967225, 4294967226, 4294967227, 4294967228, 4294967229, 4294967230, 4294967231
    .long 4294967232, 4294967233, 4294967234, 4294967235, 4294967236, 4294967237, 4294967238, 4294967239
    .long 4294967240, 4294967241, 4294967242, 4294967243, 4294967244, 4294967245, 4294967246, 4294967247
    .long 4294967248, 4294967249, 4294967250, 4294967251, 4294967252, 4294967253, 4294967254, 4294967255
    .long 4294967256, 4294967257, 4294967258, 4294967259, 4294967260, 4294967261, 4294967262, 4294967263
    .long 4294967264, 4294967265, 4294967266, 4294967267, 4294967268, 4294967269, 4294967270, 4294967271
    .long 4294967272, 4294967273, 4294967274, 4294967275, 4294967276, 4294967277, 4294967278, 4294967279
    .long 4294967280, 4294967281, 4294967282, 4294967283, 4294967284, 4294967285, 4294967286, 4294967287
    .long 4294967288, 4294967289, 4294967290, 4294967291, 4294967292, 4294967293, 4294967294, 4294967295
    .long 0, 1, 2, 3, 4, 5, 6, 7
    .long 8, 9, 10, 11, 12, 13, 14, 15
    .long 16, 17, 18, 19, 20, 21, 22, 23
    .long 24, 25, 26, 27, 28, 29, 30, 31
    .long 32, 33, 34, 35, 36, 37, 38, 39
    .long 40, 41, 42, 43, 44, 45, 46, 47
    .long 48, 49, 50, 51, 52, 53, 54, 55
    .long 56, 57, 58, 59, 60, 61, 62, 63
    .long 64, 65, 66, 67, 68, 69, 70, 71
    .long 72, 73, 74, 75, 76, 77, 78, 79
    .long 80, 81, 82, 83, 84, 85, 86, 87
    .long 88, 89, 90, 91, 92, 93, 94, 95
    .long 96, 65, 66, 67, 68, 69, 70, 71
    .long 72, 73, 74, 75, 76, 77, 78, 79
    .long 80, 81, 82, 83, 84, 85, 86, 87
    .long 88, 89, 90, 123, 124, 125, 126, 127
    .long 128, 129, 130, 131, 132, 133, 134, 135
    .long 136, 137, 138, 139, 140, 141, 142, 143
    .long 144, 145, 146, 147, 148, 149, 150, 151
    .long 152, 153, 154, 155, 156, 157, 158, 159
    .long 160, 161, 162, 163, 164, 165, 166, 167
    .long 168, 169, 170, 171, 172, 173, 174, 175
    .long 176, 177, 178, 179, 180, 181, 182, 183
    .long 184, 185, 186, 187, 188, 189, 190, 191
    .long 192, 193, 194, 195, 196, 197, 198, 199
    .long 200, 201, 202, 203, 204, 205, 206, 207
    .long 208, 209, 210, 211, 212, 213, 214, 215
    .long 216, 217, 218, 219, 220, 221, 222, 223
    .long 224, 225, 226, 227, 228, 229, 230, 231
    .long 232, 233, 234, 235, 236, 237, 238, 239
    .long 240, 241, 242, 243, 244, 245, 246, 247
    .long 248, 249, 250, 251, 252, 253, 254, 255
    .balign 4

__lasm_class_at:
    .long 0
    .balign 4

__lasm_lower_at:
    .long 0
    .balign 4

__lasm_upper_at:
    .long 0
    .balign 4
