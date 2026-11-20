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

strncasecmp:
    push {r4, r5, r6, lr}
    mov lr, r0
    mov r0, #0
    cmp r2, #0
    beq .l2_0
    movw r3, :lower16:__lasm_alphabet
    movt r3, :upper16:__lasm_alphabet
    ldr r12, [r3]
.l2_1:
    ldrb r4, [r1]
    cmp r12, #1
    ldrb r5, [lr]
    orr r6, r4, #32
    mov r3, r6
    movweq r3, #73
    cmp r4, #73
    movne r3, r6
    sub r6, r4, #65
    cmp r6, #26
    orr r6, r5, #32
    movhs r3, r4
    cmp r12, #1
    mov r4, r6
    movweq r4, #73
    cmp r5, #73
    movne r4, r6
    sub r6, r5, #65
    cmp r6, #26
    movhs r4, r5
    cmp r4, #0
    beq .l2_2
    cmp r4, r3
    bne .l2_2
    add r1, r1, #1
    add lr, lr, #1
    subs r2, r2, #1
    bne .l2_1
.l2_0:
    pop {r4, r5, r6, pc}
.l2_2:
    sub r0, r4, r3
    pop {r4, r5, r6, pc}

strcasecmp:
    mvn r2, #0
    b strncasecmp

stpcpy:
    ldrb r2, [r1]
    strb r2, [r0]
    cmp r2, #0
    bxeq lr
.l4_0:
    add r1, r1, #1
.l4_1:
    ldrb r2, [r1], #1
    strb r2, [r0, #1]!
    cmp r2, #0
    bne .l4_1
    bx lr

strcpy:
    ldrb r2, [r1]
    strb r2, [r0]
    cmp r2, #0
    bxeq lr
.l5_0:
    add r2, r0, #1
    add r1, r1, #1
.l5_1:
    ldrb r3, [r1], #1
    strb r3, [r2], #1
    cmp r3, #0
    bne .l5_1
    bx lr

stpncpy:
    push {r4, r5, r6, lr}
    mov r4, r2
    mov r5, r0
    mov r6, #0
    cmp r2, #0
    beq .l6_0
.l6_1:
    ldrb r0, [r1, r6]
    cmp r0, #0
    beq .l6_0
    add r6, r6, #1
    cmp r4, r6
    bne .l6_1
    mov r6, r4
.l6_0:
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
.l7_0:
    mov r2, r0
    mov r0, #0
.l7_1:
    ldrb r3, [r2, r0]
    cmp r3, #0
    bxeq lr
.l7_2:
    add r0, r0, #1
    cmp r1, r0
    bne .l7_1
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
    beq .l9_0
    add r0, r0, r4
    add r1, r5, #1
    add r0, r0, #1
.l9_1:
    ldrb r2, [r1], #1
    strb r2, [r0], #1
    cmp r2, #0
    bne .l9_1
.l9_0:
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
    beq .l10_0
.l10_1:
    ldrb r1, [r5, r6]
    cmp r1, #0
    beq .l10_0
    add r6, r6, #1
    cmp r7, r6
    bne .l10_1
    mov r6, r7
.l10_0:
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
.l11_0:
    uxtb r12, r1
.l11_1:
    ldrb r1, [r3]
    cmp r1, r12
    moveq r0, r3
    bxeq lr
.l11_2:
    add r3, r3, #1
    subs r2, r2, #1
    bne .l11_1
    bx lr

memrchr:
    uxtb r1, r1
.l12_0:
    cmp r2, #0
    moveq r0, #0
    bxeq lr
.l12_1:
    add r3, r0, r2
    sub r2, r2, #1
    ldrb r3, [r3, #-1]
    cmp r3, r1
    addeq r0, r0, r2
    bxeq lr
    b .l12_0

rawmemchr:
    sub r0, r0, #1
    uxtb r1, r1
.l13_0:
    ldrb r2, [r0, #1]!
    cmp r2, r1
    bne .l13_0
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
.l15_0:
    ldrb r12, [r1]
    ldrb r3, [lr]
    cmp r3, r12
    bne .l15_1
    subs r2, r2, #1
    add lr, lr, #1
    add r1, r1, #1
    bne .l15_0
    pop {r11, pc}
.l15_1:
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
.l18_0:
    ldrb r2, [r0, #1]!
    cmp r2, #0
    cmpne r2, r1
    bne .l18_0
    bx lr

strchr:
    sub r0, r0, #1
    uxtb r1, r1
.l19_0:
    ldrb r2, [r0, #1]!
    cmp r2, #0
    cmpne r2, r1
    bne .l19_0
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
.l20_0:
    cmp r0, #1
    beq .l20_1
    ldrb r2, [r4, -r0]
    add r0, r0, #1
    cmp r2, r1
    bne .l20_0
    sub r0, r4, r0
    add r0, r0, #1
    pop {r4, r5, r11, pc}
.l20_1:
    mov r0, #0
    pop {r4, r5, r11, pc}

memmem:
    cmp r3, #0
    beq .l21_0
    mov r12, #0
    cmp r1, r3
    blo .l21_1
    push {r4, lr}
.l21_2:
    mov r12, #0
.l21_3:
    ldrb lr, [r2, r12]
    ldrb r4, [r0, r12]
    cmp r4, lr
    bne .l21_4
    add r12, r12, #1
    cmp r3, r12
    bne .l21_3
    b .l21_5
.l21_4:
    sub r1, r1, #1
    add r0, r0, #1
    mov r12, #0
    cmp r1, r3
    bhs .l21_2
    b .l21_6
.l21_0:
    mov r12, r0
    b .l21_1
.l21_5:
    mov r12, r0
.l21_6:
    pop {r4, lr}
.l21_1:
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
    beq .l22_0
.l22_1:
    mov r1, #0
    cmp r6, r0
    blo .l22_2
    mov r1, #0
.l22_3:
    ldrb r2, [r5, r1]
    ldrb r3, [r4, r1]
    cmp r3, r2
    bne .l22_4
    add r1, r1, #1
    cmp r0, r1
    bne .l22_3
    b .l22_0
.l22_4:
    add r4, r4, #1
    sub r6, r6, #1
    b .l22_1
.l22_0:
    mov r1, r4
.l22_2:
    mov r0, r1
    pop {r4, r5, r6, pc}

strspn:
    push {r11, lr}
    ldrb lr, [r0]
    cmp lr, #0
    beq .l23_0
    mov r12, r0
    mov r0, #0
.l23_1:
    mov r2, r1
.l23_2:
    ldrb r3, [r2], #1
    cmp r3, #0
    cmpne r3, lr
    bne .l23_2
    cmp r3, lr
    bne .l23_3
    add r0, r0, #1
    ldrb lr, [r12, r0]
    cmp lr, #0
    bne .l23_1
.l23_3:
    pop {r11, pc}
.l23_0:
    mov r0, #0
    pop {r11, pc}

strcspn:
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
    addne r0, r0, #1
    ldrbne lr, [r12, r0]
    cmpne lr, #0
    bne .l24_1
    pop {r11, pc}
.l24_0:
    mov r0, #0
    pop {r11, pc}

strpbrk:
    push {r11, lr}
    ldrb lr, [r0]
    cmp lr, #0
    beq .l25_0
    mov r12, #0
.l25_1:
    mov r2, r1
.l25_2:
    ldrb r3, [r2], #1
    cmp r3, #0
    cmpne r3, lr
    bne .l25_2
    cmp r3, lr
    beq .l25_3
    add r12, r12, #1
    ldrb lr, [r0, r12]
    cmp lr, #0
    bne .l25_1
.l25_0:
    mov r0, #0
    pop {r11, pc}
.l25_3:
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
    beq .l26_0
.l26_1:
    mov r4, r1
.l26_2:
    ldrb r5, [r4], #1
    cmp r5, #0
    cmpne r5, r3
    bne .l26_2
    cmp r5, r3
    bne .l26_3
    add lr, lr, #1
    ldrb r3, [r0, lr]
    cmp r3, #0
    bne .l26_1
.l26_0:
    add r1, r0, lr
    str r1, [r2]
    strb r12, [r0, lr]
    mov r0, #0
    pop {r4, r5, r11, pc}
.l26_3:
    add r0, r0, lr
    mov r12, #0
.l26_4:
    mov r4, r1
.l26_5:
    ldrb r5, [r4], #1
    cmp r5, #0
    cmpne r5, r3
    bne .l26_5
    cmp r5, r3
    addne r12, r12, #1
    ldrbne r3, [r0, r12]
    cmpne r3, #0
    bne .l26_4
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
    beq .l28_0
    ldrb r3, [r0]
    mov r12, #0
    mov r2, r0
    mov r4, #0
    cmp r3, #0
    beq .l28_1
    mov r2, #0
.l28_2:
    mov r4, r1
.l28_3:
    ldrb r5, [r4], #1
    cmp r5, #0
    cmpne r5, r3
    bne .l28_3
    cmp r5, r3
    beq .l28_4
    add r2, r2, #1
    ldrb r3, [r0, r2]
    cmp r3, #0
    bne .l28_2
    add r2, r0, r2
    mov r4, #0
    b .l28_1
.l28_4:
    add r2, r0, r2
    add r4, r2, #1
.l28_1:
    str r4, [lr]
    strb r12, [r2]
.l28_0:
    pop {r4, r5, r11, pc}

strndup:
    push {r4, r5, r6, lr}
    mov r4, r0
    mov r5, #0
    cmp r1, #0
    beq .l29_0
.l29_1:
    ldrb r0, [r4, r5]
    cmp r0, #0
    beq .l29_0
    add r5, r5, #1
    cmp r1, r5
    bne .l29_1
    mov r5, r1
.l29_0:
    add r0, r5, #1
    bl malloc
    mov r6, r0
    cmp r0, #0
    beq .l29_2
    mov r0, r6
    mov r1, r4
    mov r2, r5
    bl memcpy
    mov r0, #0
    strb r0, [r6, r5]
.l29_2:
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
    bhi .l31_0
    ldrb r0, [r5]
    strb r0, [r4]
    cmp r0, #0
    beq .l31_1
    add r0, r5, #1
.l31_2:
    ldrb r1, [r0], #1
    strb r1, [r4, #1]!
    cmp r1, #0
    bne .l31_2
.l31_1:
    mov r0, r4
    pop {r4, r5, r6, pc}
.l31_0:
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
    bhi .l32_0
    ldrb r0, [r5]
    strb r0, [r4]
    cmp r0, #0
    beq .l32_1
    add r0, r4, #1
    add r1, r5, #1
.l32_2:
    ldrb r2, [r1], #1
    strb r2, [r0], #1
    cmp r2, #0
    bne .l32_2
.l32_1:
    mov r0, r4
    pop {r4, r5, r6, pc}
.l32_0:
    bl __chk_fail

__strncpy_chk:
    push {r4, lr}
    cmp r2, r3
    bhi .l33_0
    mov r4, r0
    bl stpncpy
    mov r0, r4
    pop {r4, pc}
.l33_0:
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
    bhi .l34_0
    mov r0, r4
    bl strlen
    ldrb r1, [r5]
    strb r1, [r4, r0]
    cmp r1, #0
    beq .l34_1
    add r0, r0, r4
    add r1, r5, #1
    add r0, r0, #1
.l34_2:
    ldrb r2, [r1], #1
    strb r2, [r0], #1
    cmp r2, #0
    bne .l34_2
.l34_1:
    mov r0, r4
    pop {r4, r5, r6, r7, r11, pc}
.l34_0:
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
    beq .l35_0
.l35_1:
    ldrb r2, [r5, r1]
    cmp r2, #0
    beq .l35_0
    add r1, r1, #1
    cmp r4, r1
    bne .l35_1
    mov r1, r4
.l35_0:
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
    blo .l47_0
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
.l47_0:
    mov r0, r1
    bx lr

tolower:
    sub r1, r0, #91
    cmn r1, #26
    bxlo lr
.l48_0:
    movw r1, :lower16:__lasm_alphabet
    eor r2, r0, #73
    movt r1, :upper16:__lasm_alphabet
    orr r0, r0, #32
    ldr r1, [r1]
    eor r1, r1, #1
    orrs r1, r2, r1
    movweq r0, #73
    bx lr

toupper:
    sub r1, r0, #123
    cmn r1, #26
    bxlo lr
.l49_0:
    movw r1, :lower16:__lasm_alphabet
    eor r2, r0, #105
    movt r1, :upper16:__lasm_alphabet
    sub r0, r0, #32
    ldr r1, [r1]
    eor r1, r1, #1
    orrs r1, r2, r1
    movweq r0, #105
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
.l55_0:
    mov r0, r3
    svc #0
    b .l55_0

_Exit:
    mov r3, r0
    mov r7, #1
    mov r1, #0
    mov r2, #0
.l56_0:
    mov r0, r3
    svc #0
    b .l56_0

atexit:
    mov r1, #0
    mov r2, #0
    b __cxa_atexit

exit:
    movw r5, :lower16:__lasm_last_hooks
    mov r4, r0
    movt r5, :upper16:__lasm_last_hooks
.l58_0:
    ldr r0, [r5]
.l58_1:
    ldr r1, [r0, #4]
    cmp r1, #0
    bne .l58_2
    ldr r0, [r0]
    cmp r0, #0
    beq .l58_3
    str r0, [r5]
    b .l58_1
.l58_2:
    sub r1, r1, #1
    str r1, [r0, #4]
    add r2, r0, r1, lsl #3
    ldrd r2, r3, [r2, #8]
    mov r0, r3
    blx r2
    b .l58_0
.l58_3:
    mov r7, #1
    mov r1, #0
    mov r2, #0
.l58_4:
    mov r0, r4
    svc #0
    b .l58_4

abort:
    movw r0, :lower16:__lasm_on_abort
    movt r0, :upper16:__lasm_on_abort
    ldr r0, [r0]
    cmp r0, #0
    beq .l59_0
    blx r0
.l59_0:
    mov r7, #1
    mov r1, #0
    mov r2, #0
.l59_1:
    mov r0, #134
    svc #0
    b .l59_1

__assert_fail:
    sub sp, sp, #8
    str r0, [sp]
    movw r0, :lower16:.l60_0
    movt r0, :upper16:.l60_0
    bl printf
    bl abort
    .section .rodata
.l60_0:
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
.l63_0:
    mov r2, r1
    ldr r1, [r3]
    cmp r1, #0
    beq .l63_1
    add r3, r1, #4
    cmp r1, r0
    blo .l63_0
.l63_1:
    cmp r1, #0
    str r1, [r0, #4]
    beq .l63_2
    ldr r12, [r0]
    add r3, r0, r12
    add r3, r3, #16
    cmp r3, r1
    bne .l63_3
    ldr r4, [r1]
    ldr r1, [r1, #4]
    add r3, r12, r4
    add r4, r3, #16
    str r4, [r0]
    str r1, [r0, #4]
    b .l63_3
.l63_2:
    mov r1, #0
.l63_3:
    cmp r2, #0
    beq .l63_4
    ldr r3, [r2]
    add r4, r2, r3
    add r4, r4, #16
    cmp r4, r0
    strne r0, [r2, #4]
    popne {r4, pc}
.l63_5:
    ldr r0, [r0]
    add r0, r3, r0
    add r0, r0, #16
    strd r0, r1, [r2]
    pop {r4, pc}
.l63_4:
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
    bne .l64_0
    mov r0, #0
    mov r7, #45
    mov r1, #0
    mov r2, #0
    svc #0
    add r0, r0, #15
    bic r0, r0, #15
    str r0, [r4]
.l64_0:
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
    beq .l64_1
    ldr r0, [r4]
    add r5, r12, #16
    add r3, r0, r5
    mov r0, r3
    svc #0
    cmp r3, r0
    bne .l64_2
.l64_1:
    ldr r0, [r4]
    sub r1, r5, #16
    str r3, [r4]
    str r1, [r0]
    bl __lasm_release
    mov lr, #1
.l64_2:
    mov r0, lr
    pop {r4, r5, r7, pc}

malloc:
    cmn r0, #-2147483633
    blo .l65_0
    movw r0, :lower16:__lasm_errno
    mov r1, #12
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mov r0, #0
    bx lr
.l65_0:
    push {r4, r5, r6, lr}
    add r1, r0, #15
    movw r6, :lower16:__lasm_free
    bic r4, r1, #-2147483633
    cmp r0, #0
    movweq r4, #16
    movt r6, :upper16:__lasm_free
.l65_1:
    ldr r5, [r6]
    cmp r5, #0
    beq .l65_2
    ldr r0, [r5]
    cmp r0, r4
    bhs .l65_3
.l65_4:
    mov r1, r5
    ldr r5, [r5, #4]
    cmp r5, #0
    beq .l65_2
    ldr r0, [r5]
    cmp r0, r4
    blo .l65_4
    b .l65_5
.l65_2:
    mov r0, r4
    bl __lasm_grow
    cmp r0, #0
    bne .l65_1
    movw r0, :lower16:__lasm_errno
    mov r1, #12
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mov r0, #0
    pop {r4, r5, r6, pc}
.l65_5:
    add r6, r1, #4
.l65_3:
    ldr r1, [r5, #4]
    str r1, [r6]
    sub r1, r0, r4
    cmp r1, #32
    blo .l65_6
    mov r0, r5
    sub r1, r1, #16
    str r4, [r0], r4
    str r1, [r0, #16]!
    bl __lasm_release
.l65_6:
    add r0, r5, #16
    pop {r4, r5, r6, pc}

free:
    cmp r0, #0
    bxeq lr
.l66_0:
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
    beq .l67_0
    mov r1, #0
    mov r2, r4
    pop {r4, lr}
    b memset
.l67_0:
    mov r0, #0
    pop {r4, pc}

realloc:
    cmp r0, #0
    beq .l68_0
    push {r4, r5, r6, lr}
    sub r5, r0, #16
    mov r4, r0
    cmp r1, #0
    beq .l68_1
    ldr r0, [r5]
    cmp r0, r1
    bhs .l68_2
    mov r0, r1
    bl malloc
    cmp r0, #0
    beq .l68_3
    ldr r2, [r4, #-16]
    mov r1, r4
    mov r6, r0
    bl memcpy
    mov r0, r5
    bl __lasm_release
    mov r4, r6
    b .l68_4
.l68_0:
    mov r0, r1
    b malloc
.l68_1:
    mov r0, r5
    bl __lasm_release
.l68_3:
    mov r4, #0
    b .l68_4
.l68_2:
    add r1, r1, #15
    bic r1, r1, #15
    sub r0, r0, r1
    cmp r0, #32
    blo .l68_4
    sub r2, r0, #16
    mov r0, r4
    str r2, [r0, r1]!
    str r1, [r4, #-16]
    bl __lasm_release
.l68_4:
    mov r0, r4
    pop {r4, r5, r6, pc}

aligned_alloc:
    push {r4, r5, r11, lr}
    mov r4, r1
    cmp r0, #16
    bhi .l69_0
    mov r0, r4
    pop {r4, r5, r11, lr}
    b malloc
.l69_0:
    mov r5, r0
    add r0, r0, r4
    add r0, r0, #32
    bl malloc
    cmp r0, #0
    beq .l69_1
    udiv r1, r0, r5
    mls r1, r1, r5, r0
    cmp r1, #0
    beq .l69_2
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
    b .l69_3
.l69_1:
    mov r5, #0
    b .l69_4
.l69_2:
    mov r5, r0
.l69_3:
    add r1, r4, #15
    ldr r0, [r5, #-16]
    bic r1, r1, #15
    sub r0, r0, r1
    cmp r0, #32
    blo .l69_4
    sub r2, r0, #16
    mov r0, r5
    str r2, [r0, r1]!
    str r1, [r5, #-16]
    bl __lasm_release
.l69_4:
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
.l75_0:
    ldrb r0, [r7, #-1]
    bl isspace
    add r7, r7, #1
    cmp r0, #0
    bne .l75_0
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
    beq .l75_1
.l75_2:
    mvn r0, #2
    tst r6, r0
    bne .l75_3
    ldr r0, [sp, #56]
    ands r0, r0, #2
    beq .l75_3
    ldrb r0, [r3, #-2]
    cmp r0, #48
    bne .l75_3
    ldrb r0, [r3, #-1]
    and r0, r0, #223
    cmp r0, #66
    bne .l75_3
    ldrb r0, [r7, r4]!
    mov r1, #2
    and r0, r0, #254
    cmp r0, #48
    mov r0, r7
    beq .l75_4
.l75_3:
    sub r0, r3, #2
    cmp r6, #0
    beq .l75_5
    mov r1, r6
    b .l75_4
.l75_5:
    ldrb r2, [r3, #-2]
    mov r1, #10
    cmp r2, #48
    movweq r1, #8
.l75_4:
    mov r6, #0
    mov r12, #0
    mov lr, #0
.l75_6:
    ldrb r4, [r0]
    sub r2, r4, #48
    cmp r2, #10
    blo .l75_7
    orr r4, r4, #32
    sub r2, r4, #97
    cmp r2, #26
    mov r2, #99
    sublo r2, r4, #87
.l75_7:
    cmp r2, r1
    bhs .l75_8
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
    b .l75_6
.l75_8:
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
    bne .l75_9
    subs r0, r2, r12
    sbcs r0, r5, lr
    blo .l75_9
    rsbs r0, r12, #0
    rsc r1, lr, #0
    cmp r3, #45
    movne r0, r12
    movne r1, lr
    b .l75_10
.l75_9:
    movw r0, :lower16:__lasm_errno
    mov r1, #34
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    rsbs r0, r2, #0
    rsc r1, r5, #0
    cmp r4, #0
    moveq r1, r5
    moveq r0, r2
.l75_10:
    add sp, sp, #12
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l75_1:
    ldrb r0, [r3, #-1]
    and r0, r0, #223
    cmp r0, #88
    bne .l75_2
    mov r0, r7
    mov r1, #16
    ldrb r2, [r0, r4]!
    sub lr, r2, #48
    cmp lr, #10
    blo .l75_4
    orr r2, r2, #32
    sub r2, r2, #97
    cmp r2, #6
    bhs .l75_2
    b .l75_4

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
    blo .l87_0
    cmp r5, #0
    cmpne r4, #0
    bne .l87_1
.l87_0:
    cmp r4, #0
    bne .l87_2
    add sp, sp, #60
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l87_1:
    mov r2, #1
    lsl r0, r5, #1
    str r6, [sp, #4]
    str r0, [sp, #16]
    str r8, [sp, #8]
    str r4, [sp, #12]
    str r4, [sp, #56]
    str r7, [sp, #20]
.l87_3:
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
.l87_4:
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
    bhs .l87_5
    ldr r11, [sp, #40]
    mov r7, r10
    ldr r8, [sp, #48]
.l87_6:
    mov r9, r7
    cmp r8, r4
    bne .l87_7
    ldr r0, [sp, #52]
    add r7, r9, #1
    mla r0, r10, r5, r0
    mov r8, r4
    b .l87_8
.l87_7:
    ldr r0, [sp, #48]
    mov r6, r8
    cmp r9, r0
    bhs .l87_9
    ldr r1, [sp, #56]
    mla r0, r9, r5, r1
    ldr r2, [sp, #44]
    mla r1, r6, r5, r1
    blx r2
    cmp r0, #1
    blt .l87_10
    add r8, r6, #1
    mov r0, r11
    b .l87_11
.l87_9:
    ldr r0, [sp, #52]
    add r8, r6, #1
    mla r0, r10, r5, r0
.l87_11:
    mov r7, r9
    mov r9, r6
.l87_8:
    ldr r1, [sp, #56]
    mov r2, r5
    mla r1, r9, r5, r1
    bl memcpy
    add r10, r10, #1
    add r11, r11, r5
    cmp r10, r4
    blo .l87_6
    b .l87_5
.l87_10:
    add r7, r9, #1
    mov r8, r6
    mov r0, r11
    b .l87_8
.l87_5:
    ldr r0, [sp, #24]
    ldr r1, [sp, #40]
    add r1, r1, r0
    str r1, [sp, #40]
    ldr r7, [sp, #20]
    ldr r10, [sp, #36]
    ldr r2, [sp, #28]
    cmp r10, r7
    blo .l87_4
    ldr r1, [sp, #52]
    ldr r2, [sp, #32]
    cmp r2, r7
    mov r8, r1
    blo .l87_3
    ldr r0, [sp, #8]
    ldr r4, [sp, #12]
    cmp r1, r0
    beq .l87_2
    ldr r2, [sp, #4]
    bl memcpy
.l87_2:
    sub r0, r4, #16
    add sp, sp, #60
    pop {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    b __lasm_release

bsearch:
    push {r4, r5, r6, r7, r8, r9, r11, lr}
    cmp r2, #0
    beq .l88_0
    ldr r9, [sp, #32]
    mov r4, r3
    mov r5, r2
    mov r6, r1
    mov r8, r0
.l88_1:
    lsr r0, r5, #1
    mla r7, r0, r4, r6
    mov r0, r8
    mov r1, r7
    blx r9
    cmp r0, #0
    beq .l88_2
    subgt r5, r5, #1
    cmp r0, #0
    addgt r6, r7, r4
    lsr r5, r5, #1
    cmp r5, #0
    bne .l88_1
.l88_0:
    mov r7, #0
.l88_2:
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
.l89_0:
    smull r0, r1, r2, r6
    str r2, [r5, -r4, lsl #2]
    mvn r2, #-2147483648
    mov r3, #0
    bl __aeabi_ldivmod
    cmp r2, #0
    sub r4, r4, #1
    submi r2, r2, #-2147483647
    cmn r4, #31
    bne .l89_0
    movw r0, :lower16:__lasm_random_at
    movw r4, #310
    movt r0, :upper16:__lasm_random_at
    mov r1, #3
    str r1, [r0]
.l89_1:
    bl rand
    subs r4, r4, #1
    bne .l89_1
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

__lasm_hooks:
    .zero 264
    .balign 4

__lasm_last_hooks:
    .long __lasm_hooks
    .balign 4

__lasm_on_abort:
    .long 0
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

__lasm_grouped:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #4
    mov r9, r0
    ldr r0, [sp, #40]
    mov r10, r3
    mov r6, r2
    mov r7, r1
    bl strlen
    cmp r6, #0
    mov r4, r9
    beq .l120_0
    ldr r5, [sp, #44]
    movw r11, :lower16:__lasm_rules
    movw r12, :lower16:.l120_1
    mov r8, r0
    movt r11, :upper16:__lasm_rules
    movt r12, :upper16:.l120_1
    mov r4, r9
.l120_2:
    ldrb r0, [r7]
    cmp r5, #0
    beq .l120_3
    ldr r1, [r11]
    cmp r1, #0
    beq .l120_4
    add r0, r1, r0, lsl #2
    ldr r0, [r0, #-20]
    add r1, r1, r0
    b .l120_5
.l120_3:
    strb r0, [r4], #1
    b .l120_6
.l120_4:
    add r0, r12, r0, lsl #1
    sub r1, r0, #96
.l120_5:
    ldrb r0, [r1]
    cmp r0, #0
    beq .l120_6
    add r1, r1, #1
.l120_7:
    strb r0, [r4], #1
    ldrb r0, [r1], #1
    cmp r0, #0
    bne .l120_7
.l120_6:
    subs r6, r6, #1
    cmpne r8, #0
    bne .l120_8
.l120_9:
    add r7, r7, #1
    cmp r6, #0
    bne .l120_2
    b .l120_0
.l120_8:
    ldrb r2, [r10]
    sub r0, r2, #127
    cmn r0, #126
    blo .l120_9
    mov r0, r6
    mov r1, r10
.l120_10:
    sub r0, r0, r2
    cmp r0, #1
    blt .l120_11
    mov r2, r1
    ldrb r3, [r2, #1]!
    cmp r3, #0
    movne r1, r2
    ldrb r2, [r1]
    sub r3, r2, #127
    cmn r3, #126
    bhs .l120_10
    b .l120_9
.l120_11:
    cmp r0, #0
    bne .l120_9
    ldr r1, [sp, #40]
    mov r0, r4
    mov r2, r8
    mov r5, r9
    mov r9, r12
    bl memcpy
    mov r12, r9
    mov r9, r5
    ldr r5, [sp, #44]
    add r4, r4, r8
    b .l120_9
.l120_0:
    sub r0, r4, r9
    add sp, sp, #4
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
    .section .rodata
.l120_1:
    .asciz "0\0001\0002\0003\0004\0005\0006\0007\0008\0009"
    .balign 4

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
    beq .l121_0
    ldr r0, [r0, #16]
    cmn r0, #1
    lsr r7, r0, #31
    bgt .l121_1
    ands r2, r5, #1
    bne .l121_1
    add r2, sp, #36
.l121_2:
    mov r3, #0
.l121_3:
    sub r7, r2, r3, lsl #2
    ldr r6, [r7, #4]
    lsl r7, r6, #31
    orr r7, r7, r5, lsr #1
    str r7, [r2, -r3, lsl #2]
    sub r3, r3, #1
    cmn r3, #3
    mov r5, r6
    bne .l121_3
    ldr r3, [sp, #48]
    cmn r0, #1
    ldr r5, [sp, #36]
    mov r7, #0
    movwlt r7, #1
    cmn r0, #2
    lsr r3, r3, #1
    str r3, [sp, #48]
    add r3, r0, #1
    bgt .l121_4
    ands r0, r5, #1
    mov r0, r3
    beq .l121_2
    b .l121_4
.l121_0:
    mov r0, #48
    strb r0, [r1]
    mov r1, #1
    mov r0, #1
    b .l121_5
.l121_1:
    mov r3, r0
.l121_4:
    movw r6, #51712
    str r8, [sp, #12]
    mov r11, #0
    movt r6, #15258
    mov r8, #3
    str r7, [sp, #16]
    str r3, [sp, #20]
    str r1, [sp, #8]
.l121_6:
    add r0, sp, #36
    mov r1, #0
    cmp r11, #1
    ldr r9, [r0, r8, lsl #2]
    lsr r0, r9, #16
    blt .l121_7
    add r5, sp, #52
    mov r10, r11
.l121_8:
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
    bne .l121_8
.l121_7:
    orrs r2, r0, r1
    beq .l121_9
    mov r2, r6
    mov r3, #0
    bl __aeabi_uldivmod
    add r10, sp, #52
    str r2, [r10, r11, lsl #2]
    add r11, r11, #1
    b .l121_10
.l121_9:
    add r10, sp, #52
.l121_10:
    uxth r0, r9
    mov r1, #0
    cmp r11, #1
    blt .l121_11
    mov r5, r11
    mov r7, r10
.l121_12:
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
    bne .l121_12
.l121_11:
    orrs r2, r0, r1
    beq .l121_13
    mov r2, r6
    mov r3, #0
    bl __aeabi_uldivmod
    str r2, [r10, r11, lsl #2]
    add r11, r11, #1
.l121_13:
    sub r0, r8, #1
    cmp r8, #0
    mov r8, r0
    bne .l121_6
    ldr r0, [sp, #16]
    cmp r0, #0
    beq .l121_14
    ldr r1, [sp, #20]
    rsb r0, r1, #0
    cmn r1, #12
    bgt .l121_15
    movw r9, #19025
    movw r8, #51712
    movt r9, #3725
    movt r8, #15258
.l121_16:
    mov r1, r0
    cmp r11, #1
    blt .l121_17
    str r1, [sp, #16]
    mov r7, #0
    mov r0, #0
    mov r1, #0
.l121_18:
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
    bne .l121_18
    subs r2, r4, r6
    sbcs r2, r5, #0
    blo .l121_19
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
    bhs .l121_20
    movw r2, #0
    movw r3, #46771
    mov r0, r4
    mov r1, r5
    movt r2, #42852
    movt r3, #3552
    bl __aeabi_uldivmod
    add r11, r11, #2
    str r0, [r10, r7, lsl #2]
    b .l121_19
.l121_20:
    mov r11, r7
.l121_19:
    ldr r1, [sp, #16]
.l121_17:
    sub r0, r1, #12
    cmp r1, #23
    bgt .l121_16
.l121_15:
    mov r8, #1
    cmp r0, #0
    beq .l121_21
.l121_22:
    add r8, r8, r8, lsl #2
    subs r0, r0, #1
    bne .l121_22
.l121_21:
    cmp r11, #1
    blt .l121_23
    mov r7, #0
    mov r10, #0
    mov r1, #0
.l121_24:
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
    bne .l121_24
    subs r0, r5, r6
    sbcs r0, r4, #0
    blo .l121_25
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
    b .l121_26
.l121_14:
    ldr r0, [sp, #20]
    cmp r0, #29
    blt .l121_27
    ldr r0, [sp, #20]
    movw r8, #51712
    movt r8, #15258
.l121_28:
    mov r9, r0
    cmp r11, #1
    blt .l121_29
    mov r7, #0
    mov r0, #0
    mov r1, #0
.l121_30:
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
    bne .l121_30
    subs r2, r5, r6
    sbcs r2, r4, #0
    blo .l121_29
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
    bhs .l121_31
    movw r2, #0
    movw r3, #46771
    mov r0, r5
    mov r1, r4
    movt r2, #42852
    movt r3, #3552
    bl __aeabi_uldivmod
    add r11, r11, #2
    str r0, [r10, r7, lsl #2]
    b .l121_29
.l121_31:
    mov r11, r7
.l121_29:
    sub r0, r9, #29
    cmp r9, #57
    bgt .l121_28
    b .l121_32
.l121_27:
    ldr r0, [sp, #20]
.l121_32:
    cmp r11, #1
    blt .l121_33
    mov r5, #0
    mov r10, #0
    mov r1, #0
    str r0, [sp, #20]
.l121_34:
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
    bne .l121_34
    mov r0, #0
    str r0, [sp, #20]
    subs r0, r4, r6
    sbcs r0, r8, #0
    bhs .l121_35
.l121_25:
    mov r6, r11
    ldr r8, [sp, #12]
    b .l121_36
.l121_23:
    mov r0, #0
    ldr r8, [sp, #12]
.l121_37:
    ldr r1, [sp, #20]
.l121_38:
    add r1, r0, r1
.l121_5:
    str r1, [r8]
    add sp, sp, #412
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l121_33:
    ldr r8, [sp, #12]
    mov r1, #0
    mov r0, #0
    b .l121_38
.l121_35:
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
.l121_26:
    ldr r8, [sp, #12]
    bhs .l121_36
    movw r2, #51712
    mov r0, r10
    movt r2, #15258
    mov r1, r7
    mov r3, #0
    bl __aeabi_uldivmod
    add r1, sp, #52
    str r0, [r1, r6, lsl #2]
    add r6, r11, #2
.l121_36:
    ldr r3, [sp, #8]
    movw r1, #52429
    add r2, sp, #27
    add lr, sp, #52
    mov r0, #0
    movt r1, #52428
    mov r9, r6
.l121_39:
    mov r12, r9
    sub r9, r9, #1
    mov r7, #8
    ldr r5, [lr, r9, lsl #2]
.l121_40:
    umull r4, r6, r5, r1
    lsr r6, r6, #3
    add r4, r6, r6, lsl #2
    sub r5, r5, r4, lsl #1
    orr r5, r5, #48
    strb r5, [r2, r7]
    sub r7, r7, #1
    cmn r7, #1
    mov r5, r6
    bne .l121_40
    mov r7, #0
    cmp r0, #0
    beq .l121_41
.l121_42:
    ldrb r6, [r2, r7]
    add r7, r7, #1
    cmp r7, #9
    strb r6, [r3, r0]
    add r0, r0, #1
    bne .l121_42
.l121_43:
    cmp r12, #1
    bgt .l121_39
    b .l121_37
.l121_41:
    ldrb r6, [r2, r7]
    cmp r6, #48
    bne .l121_42
    add r6, r7, #1
    cmp r7, #8
    mov r7, r6
    blo .l121_41
    b .l121_43

__lasm_gaps:
    mov r2, #0
    cmp r1, #2
    blt .l122_0
    push {r4, r5, r6, r7, r8, lr}
    ldrb r12, [r0]
    mov r2, #0
    sub lr, r12, #1
.l122_1:
    mov r8, r1
    sub r1, r1, #1
    cmp lr, #125
    mov r5, #0
    mov r4, r1
    bhi .l122_2
    mov r7, r12
    mov r4, r1
    mov r6, r0
.l122_3:
    sub r4, r4, r7
    mov r5, #0
    cmp r4, #1
    movwlt r5, #1
    blt .l122_2
    mov r7, r6
    ldrb r3, [r7, #1]!
    cmp r3, #0
    movne r6, r7
    ldrb r7, [r6]
    sub r3, r7, #1
    cmp r3, #126
    blo .l122_3
    mov r4, #1
.l122_2:
    clz r3, r4
    cmp r8, #2
    lsr r3, r3, #5
    and r3, r5, r3
    add r2, r2, r3
    bgt .l122_1
    pop {r4, r5, r6, r7, r8, lr}
.l122_0:
    mov r0, r2
    bx lr

__lasm_put_apart:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #4
    mov r7, r0
    movw r0, :lower16:__lasm_rules
    movt r0, :upper16:__lasm_rules
    mov r4, r3
    ldr r0, [r0, #4]
    mov r10, r2
    mov r6, r1
    cmp r0, #0
    beq .l123_0
    ldr r1, [r0, #12]
    add r8, r0, r1
    b .l123_1
.l123_0:
    movw r8, :lower16:.l123_2
    movt r8, :upper16:.l123_2
.l123_1:
    cmp r4, #1
    blt .l123_3
    ldr r9, [sp, #40]
    movw r11, :lower16:.l123_4
    mov r5, #0
    movt r11, :upper16:.l123_4
.l123_5:
    cmp r5, r10
    mov r1, r11
    addlt r1, r6, r5
    mov r0, r7
    mov r2, #1
    bl __lasm_put
    add r5, r5, #1
    cmp r4, r5
    ble .l123_6
    ldrb r1, [r9]
    sub r0, r1, #127
    cmn r0, #126
    blo .l123_6
    sub r0, r4, r5
    mov r2, r9
.l123_7:
    sub r0, r0, r1
    cmp r0, #1
    blt .l123_8
    mov r1, r2
    ldrb r3, [r1, #1]!
    cmp r3, #0
    movne r2, r1
    ldrb r1, [r2]
    sub r3, r1, #127
    cmn r3, #126
    bhs .l123_7
    b .l123_6
.l123_8:
    cmp r0, #0
    bne .l123_6
    mov r0, r8
    bl strlen
    mov r2, r0
    mov r0, r7
    mov r1, r8
    bl __lasm_put
.l123_6:
    cmp r4, r5
    bne .l123_5
.l123_3:
    add sp, sp, #4
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
    .section .rodata
.l123_2:
    .zero 1
.l123_4:
    .asciz "0"
    .balign 4

__lasm_float:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #876
    ldr r6, [r1, #20]
    mov r8, r2
    cmp r6, #0
    beq .l124_0
    movw r10, :lower16:.l124_1
    movt r10, :upper16:.l124_1
    b .l124_2
.l124_0:
    tst r3, #2
    bne .l124_3
    movw r2, :lower16:.l124_4
    movw r10, :lower16:.l124_5
    movt r2, :upper16:.l124_4
    movt r10, :upper16:.l124_5
    tst r3, #4
    moveq r10, r2
    b .l124_2
.l124_3:
    movw r10, :lower16:.l124_6
    movt r10, :upper16:.l124_6
.l124_2:
    ldr r5, [r1, #24]
    ldr r2, [sp, #912]
    cmp r5, #0
    beq .l124_7
    movw r6, :lower16:.l124_8
    movw r7, :lower16:.l124_9
    cmp r5, #1
    movt r6, :upper16:.l124_8
    movt r7, :upper16:.l124_9
    movw r5, :lower16:.l124_10
    moveq r7, r6
    movw r6, :lower16:.l124_11
    mov r1, #3
    movt r6, :upper16:.l124_11
    movt r5, :upper16:.l124_10
    str r1, [sp, #8]
    moveq r5, r6
    tst r3, #32
    mov r1, r3
    mov r3, r10
    mov r4, #0
    moveq r5, r7
    stm sp, {r4, r5}
    bl __lasm_field
    b .l124_12
.l124_7:
    add r5, sp, #66
    add r2, sp, #52
    str r0, [sp, #32]
    mov r0, r1
    mov r1, r5
    str r3, [sp, #40]
    ldr r11, [sp, #916]
    bl __lasm_digits
    cmp r11, #0
    mov r9, r0
    ldrb r7, [sp, #66]
    movwmi r11, #6
    bl __lasm_rounding
    cmp r0, #0
    beq .l124_13
    cmp r0, #3
    bne .l124_14
    mvn r0, #0
    b .l124_13
.l124_14:
    sub r0, r0, #1
    cmp r6, #0
    clz r0, r0
    movwne r6, #1
    lsr r1, r0, #5
    mov r0, #1
    teq r6, r1
    mvnne r0, #0
.l124_13:
    cmp r8, #103
    bne .l124_15
    cmp r11, #1
    mov r6, r9
    movls r11, #1
    cmp r11, r9
    bge .l124_16
    cmp r0, #0
    beq .l124_17
    cmp r0, #1
    mov r6, r11
    blt .l124_16
    mov r1, r11
.l124_18:
    ldrb r2, [r5, r1]
    add r1, r1, #1
    cmp r1, r9
    bge .l124_19
    cmp r2, #48
    beq .l124_18
.l124_19:
    subs r1, r2, #48
    movwne r1, #1
    cmp r0, #0
    bne .l124_20
    b .l124_21
.l124_15:
    ldr r1, [sp, #52]
    cmp r8, #101
    beq .l124_22
    cmp r7, #48
    bne .l124_22
    mov r8, r11
    mov r6, r9
    ldr lr, [sp, #40]
    mov r5, #0
    b .l124_23
.l124_22:
    add r6, r11, #1
    cmp r8, #101
    mov r4, r6
    addne r4, r1, r11
    cmp r4, r9
    movge r4, r9
    bge .l124_24
    cmn r4, #1
    ble .l124_25
    cmp r0, #0
    beq .l124_26
    cmp r0, #1
    blt .l124_27
    mov r2, r4
.l124_28:
    ldrb r3, [r5, r2]
    add r2, r2, #1
    cmp r2, r9
    bge .l124_29
    cmp r3, #48
    beq .l124_28
.l124_29:
    subs r2, r3, #48
    movwne r2, #1
    cmp r0, #0
    bne .l124_30
    b .l124_31
.l124_24:
    mov r4, r9
    b .l124_27
.l124_17:
    ldrb r0, [r5, r11]
    mov r1, #0
    cmp r0, #53
    movwhi r1, #1
.l124_21:
    ldrb r0, [r5, r11]
    cmp r0, #53
    bne .l124_20
    add r0, r5, r11
    ldrb r0, [r0, #-1]
    and r1, r0, #1
    add r0, r11, #1
    cmp r0, r9
    bge .l124_20
    cmp r1, #0
    bne .l124_20
    add r0, r5, #1
    mov r1, r11
.l124_32:
    ldrb r2, [r0, r1]
    add r3, r1, #2
    cmp r3, r9
    bge .l124_33
    add r1, r1, #1
    cmp r2, #48
    beq .l124_32
.l124_33:
    subs r1, r2, #48
    movwne r1, #1
.l124_20:
    cmp r1, #0
    mov r6, r11
    beq .l124_16
    rsb r0, r11, #1
    mov r1, #48
.l124_34:
    ldrb r2, [r5, -r0]
    cmp r2, #57
    bne .l124_35
    strb r1, [r5, -r0]
    add r0, r0, #1
    cmp r0, #1
    bne .l124_34
    mov r0, #49
    cmp r11, #1
    strb r0, [sp, #66]
    blt .l124_36
    add r0, r5, #1
    mov r1, #48
    mov r2, r11
.l124_37:
    strb r1, [r0], #1
    subs r2, r2, #1
    bne .l124_37
.l124_36:
    ldr r0, [sp, #52]
    add r6, r11, #1
    add r0, r0, #1
    str r0, [sp, #52]
    b .l124_16
.l124_35:
    add r1, r2, #1
    strb r1, [r5, -r0]
    mov r6, r11
.l124_16:
    ldr lr, [sp, #40]
    cmp r6, r11
    movge r6, r11
    tst lr, #8
    bne .l124_38
    cmp r6, #2
    blt .l124_38
    sub r0, r5, #1
.l124_39:
    ldrb r1, [r0, r6]
    cmp r1, #48
    bne .l124_38
    sub r6, r6, #1
    add r1, r6, #1
    cmp r1, #2
    bhi .l124_39
    mov r6, #1
.l124_38:
    ldr r1, [sp, #52]
    tst lr, #8
    mov r0, r11
    mov r5, #0
    moveq r0, r6
    subs r8, r0, r1
    sub r12, r0, #1
    movle r8, r5
    cmn r1, #3
    blt .l124_40
    cmp r1, r11
    ble .l124_23
    b .l124_40
.l124_25:
    mov r2, #48
    cmp r0, #0
    movwgt r2, #49
    strb r2, [sp, #66]
    sub r2, r1, r4
    addgt r1, r2, #1
    mov r4, #0
    cmp r0, #0
    movwgt r4, #1
    b .l124_27
.l124_26:
    ldrb r0, [r5, r4]
    mov r2, #0
    cmp r0, #53
    movwhi r2, #1
.l124_31:
    ldrb r0, [r5, r4]
    cmp r0, #53
    bne .l124_30
    cmp r4, #0
    beq .l124_41
    add r0, r5, r4
    ldrb r0, [r0, #-1]
    and r2, r0, #1
    b .l124_42
.l124_41:
    mov r2, #0
.l124_42:
    add r0, r4, #1
    cmp r0, r9
    bge .l124_30
    cmp r2, #0
    bne .l124_30
    add r0, r5, #1
    mov r12, r7
    mov r2, r4
.l124_43:
    ldrb r3, [r0, r2]
    add r7, r2, #2
    cmp r7, r9
    bge .l124_44
    add r2, r2, #1
    cmp r3, #48
    beq .l124_43
.l124_44:
    subs r2, r3, #48
    mov r7, r12
    movwne r2, #1
.l124_30:
    cmp r2, #0
    beq .l124_27
    ldr lr, [sp, #40]
    cmp r4, #0
    beq .l124_45
    rsb r0, r4, #1
    mov r2, #48
.l124_46:
    ldrb r3, [r5, -r0]
    cmp r3, #57
    bne .l124_47
    strb r2, [r5, -r0]
    add r0, r0, #1
    cmp r0, #1
    bne .l124_46
    mov r0, #49
    cmp r4, #0
    strb r0, [sp, #66]
    beq .l124_48
    cmp r4, #1
    mov r0, r4
    add r2, r5, #1
    movle r0, #1
    mov r3, #48
.l124_49:
    strb r3, [r2], #1
    subs r0, r0, #1
    bne .l124_49
    b .l124_48
.l124_27:
    ldr lr, [sp, #40]
.l124_50:
    cmp r8, #101
    mov r5, #0
    bne .l124_51
    cmp r4, r6
    mov r12, r11
    movlt r6, r4
.l124_40:
    and r0, lr, #32
    movw r5, #52429
    eor r0, r0, #101
    strb r0, [sp, #58]
    subs r0, r7, #48
    add r3, sp, #46
    subne r0, r1, #1
    mov r1, #43
    cmp r0, #0
    mov r7, #0
    rsbmi r0, r0, #0
    movwmi r1, #45
    movt r5, #52428
    strb r1, [sp, #59]
.l124_52:
    mov r2, r7
    umull r1, r7, r0, r5
    lsr r1, r7, #3
    add r7, r1, r1, lsl #2
    sub r7, r0, r7, lsl #1
    sub r0, r0, #10
    orr r7, r7, #48
    strb r7, [r3, r2]
    add r7, r2, #1
    cmn r0, #19
    mov r0, r1
    blo .l124_52
    cmp r2, #0
    mov r0, r1
    beq .l124_52
    add r0, r3, r7
    add r1, sp, #58
    add r2, r1, #2
    sub r0, r0, #1
    mov r1, #0
.l124_53:
    ldrb r3, [r0, -r1]
    strb r3, [r2, r1]
    add r1, r1, #1
    cmp r7, r1
    bne .l124_53
    add r5, r1, #2
    mov r1, #1
    mov r8, r12
    b .l124_23
.l124_51:
    mov r8, r11
    mov r6, r4
.l124_23:
    movw r0, :lower16:__lasm_rules
    mov r4, r10
    movt r0, :upper16:__lasm_rules
    ldr r0, [r0, #4]
    cmp r0, #0
    beq .l124_54
    ldr r2, [r0, #8]
    add r2, r0, r2
    b .l124_55
.l124_54:
    movw r2, :lower16:.l124_56
    movt r2, :upper16:.l124_56
.l124_55:
    str r2, [sp, #16]
    cmp r1, #1
    mov r10, r1
    and r2, lr, #8
    movle r10, #1
    orrs r9, r8, r2
    movw r11, :lower16:.l124_4
    str r9, [sp, #20]
    movwne r9, #1
    cmp r0, #0
    movt r11, :upper16:.l124_4
    andsne r2, lr, #64
    beq .l124_57
    cmp r1, #2
    blt .l124_57
    ldr r2, [r0, #12]
    ldrb r2, [r0, r2]
    cmp r2, #0
    ldrne r2, [r0, #16]
    addne r11, r0, r2
.l124_57:
    ldrb r0, [r11]
    str r1, [sp, #28]
    cmp r0, #0
    beq .l124_58
    mov r0, r11
    bl __lasm_gaps
    add r10, r0, r10
.l124_58:
    add r0, r5, r8
    str r5, [sp, #24]
    add r0, r0, r9
    add r7, r0, r10
    mov r0, r4
    bl strlen
    ldr r9, [sp, #40]
    add r0, r7, r0
    ldr r5, [sp, #32]
    ands r7, r9, #17
    ldr r1, [sp, #912]
    sub r0, r1, r0
    str r0, [sp, #36]
    bne .l124_59
    ldr r2, [sp, #36]
    mov r0, r5
    mov r1, #32
    bl __lasm_repeat
.l124_59:
    mov r0, r4
    bl strlen
    mov r2, r0
    mov r0, r5
    mov r1, r4
    bl __lasm_put
    add r10, sp, #66
    cmp r7, #16
    bne .l124_60
    ldr r2, [sp, #36]
    mov r0, r5
    mov r1, #48
    bl __lasm_repeat
.l124_60:
    ldrb r0, [r11]
    ldr r4, [sp, #28]
    cmp r0, #0
    beq .l124_61
    add r1, sp, #66
    mov r0, r5
    mov r2, r6
    mov r3, r4
    str r11, [sp]
    bl __lasm_put_apart
    b .l124_62
.l124_61:
    cmp r4, #1
    blt .l124_63
    cmp r6, r4
    mov r7, r4
    movlt r7, r6
    add r1, sp, #66
    mov r0, r5
    mov r2, r7
    bl __lasm_put
    sub r2, r4, r7
    mov r0, r5
    mov r1, #48
    bl __lasm_repeat
    b .l124_62
.l124_63:
    movw r1, :lower16:.l124_64
    mov r0, r5
    movt r1, :upper16:.l124_64
    mov r2, #1
    bl __lasm_put
.l124_62:
    ldr r0, [sp, #20]
    cmp r0, #0
    beq .l124_65
    ldr r7, [sp, #16]
    mov r0, r7
    bl strlen
    mov r2, r0
    mov r0, r5
    mov r1, r7
    bl __lasm_put
.l124_65:
    rsb r0, r4, #0
    mov r1, #48
    and r7, r0, r4, asr #31
    mov r0, r5
    cmp r7, r8
    movge r7, r8
    mov r2, r7
    bl __lasm_repeat
    bic r0, r4, r4, asr #31
    sub r4, r8, r7
    subs r6, r6, r0
    add r1, r10, r0
    movle r6, #0
    cmp r6, r4
    movge r6, r4
    mov r0, r5
    mov r2, r6
    bl __lasm_put
    sub r2, r4, r6
    mov r0, r5
    mov r1, #48
    bl __lasm_repeat
    ldr r2, [sp, #24]
    add r1, sp, #58
    mov r0, r5
    bl __lasm_put
    tst r9, #1
    beq .l124_12
    ldr r2, [sp, #36]
    mov r0, r5
    mov r1, #32
    bl __lasm_repeat
.l124_12:
    add sp, sp, #876
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l124_45:
    mov r0, #49
    strb r0, [sp, #66]
.l124_48:
    add r4, r4, #1
    add r1, r1, #1
    b .l124_50
.l124_47:
    add r2, r3, #1
    strb r2, [r5, -r0]
    b .l124_50
    .section .rodata
.l124_1:
    .asciz "-"
.l124_4:
    .zero 1
.l124_5:
    .asciz " "
.l124_6:
    .asciz "+"
.l124_8:
    .asciz "inf"
.l124_9:
    .asciz "nan"
.l124_10:
    .asciz "NAN"
.l124_11:
    .asciz "INF"
.l124_56:
    .asciz "."
.l124_64:
    .asciz "0"
    .balign 4

__lasm_hexfloat:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #116
    movw r10, :lower16:.l125_0
    mov r6, r1
    movw r1, :lower16:.l125_1
    mov lr, r3
    ands r4, r2, #32
    movt r1, :upper16:.l125_1
    movt r10, :upper16:.l125_0
    ldr r3, [r6, #20]
    moveq r10, r1
    and r1, r2, #6
    mov r5, #0
    orrs r1, r3, r1
    mov r7, #0
    str r5, [sp, #72]
    beq .l125_2
    mov r1, #43
    tst r2, #2
    movweq r1, #32
    cmp r3, #0
    movne r1, #45
    mov r7, #1
    strb r1, [sp, #72]
.l125_2:
    str r3, [sp, #8]
    add r1, sp, #72
    str r2, [sp, #24]
    mov r8, #112
    ldrd r2, r3, [r6, #8]
    str r0, [sp, #20]
    orr r0, r7, r1
    orrs r1, r3, r2
    eor r2, r4, #120
    movweq r8, #52
    ldr r12, [sp, #152]
    ubfx r1, r8, #5, #2
    strb r2, [r0, #1]
    mov r2, #48
    str r4, [sp, #16]
    ldr r1, [r6, r1, lsl #2]
    strb r2, [r0]
    and r0, r8, #20
    mov r2, #15
    and r4, r2, r1, lsr r0
    lsr r0, r1, r0
    str r0, [sp, #12]
    mov r0, #0
.l125_3:
    ldr r1, [r6, r0, lsl #2]
    add r0, r0, #1
    cmp r1, #0
    orrne r5, r5, #1
    cmp r0, #4
    bne .l125_3
    sub r0, r8, #4
    add r11, sp, #43
    lsr r9, r8, #2
    mov r1, #0
    mov r2, #15
.l125_4:
    asr r3, r0, #31
    and r7, r0, #28
    add r3, r0, r3, lsr #27
    sub r0, r0, #4
    asr r3, r3, #5
    ldr r3, [r6, r3, lsl #2]
    and r3, r2, r3, lsr r7
    strb r3, [r11, r1]
    add r1, r1, #1
    cmp r9, r1
    bne .l125_4
    cmn r12, #1
    ble .l125_5
    cmp r9, r12
    ble .l125_6
    ldrb r0, [r11, r12]
    mov r7, lr
    str r0, [sp]
    bl __lasm_rounding
    cmp r0, #0
    beq .l125_7
    cmp r0, #3
    bne .l125_8
    mvn r0, #0
    b .l125_7
.l125_5:
    add r0, sp, #43
    sub r0, r0, #1
.l125_9:
    cmp r9, #0
    beq .l125_10
    ldrb r1, [r0, r9]
    sub r9, r9, #1
    cmp r1, #0
    beq .l125_9
    add r9, r9, #1
    b .l125_6
.l125_10:
    mov r9, #0
    b .l125_6
.l125_8:
    sub r0, r0, #1
    ldr r2, [sp, #8]
    clz r0, r0
    cmp r2, #0
    lsr r1, r0, #5
    movwne r2, #1
    mov r0, #1
    teq r2, r1
    mvnne r0, #0
.l125_7:
    ldr r12, [sp, #152]
    mov lr, r4
    mov r2, #0
    str r7, [sp, #4]
    cmp r12, #0
    add r3, r12, #1
    ldreq r1, [sp, #12]
    addne r1, r12, r11
    ldrbne r1, [r1, #-1]
    cmp r3, r9
    and r1, r1, #1
    bhs .l125_11
    mvn r2, r12
    add r7, r2, r9
    add r3, r11, r3
    mov r2, #0
.l125_12:
    ldrb r4, [r3], #1
    subs r7, r7, #1
    orr r2, r2, r4
    bne .l125_12
.l125_11:
    cmp r0, #0
    beq .l125_13
    cmp r0, #1
    mov r4, lr
    blt .l125_14
    ldr r0, [sp]
    ldr lr, [sp, #4]
    orrs r0, r0, r2
    bne .l125_15
    b .l125_16
.l125_13:
    ldr r0, [sp]
    mov r4, lr
    ldr lr, [sp, #4]
    cmp r0, #8
    bls .l125_17
.l125_15:
    cmp r12, #0
    beq .l125_18
    sub r0, r11, #1
    mov r1, #0
    mov r2, r12
.l125_19:
    ldrb r3, [r0, r2]
    cmp r3, #15
    bne .l125_20
    subs r3, r2, #1
    strb r1, [r0, r2]
    mov r2, r3
    bne .l125_19
.l125_18:
    add r4, r4, #1
    b .l125_16
.l125_14:
    mov r9, r12
    ldr lr, [sp, #4]
    b .l125_6
.l125_17:
    bne .l125_16
    orrs r0, r2, r1
    bne .l125_15
    b .l125_16
.l125_20:
    add r0, r11, r2
    add r1, r3, #1
    strb r1, [r0, #-1]
.l125_16:
    mov r9, r12
.l125_6:
    cmp r5, #0
    mov r0, #0
    ldrne r1, [r6, #16]
    and r2, r4, #15
    mov r12, #0
    addne r0, r1, r8
    cmp r4, #16
    movweq r2, #1
    ldr r1, [sp, #152]
    ldr r8, [sp, #24]
    addeq r0, r0, #4
    ldrb r2, [r10, r2]
    cmp r1, #0
    strb r2, [sp, #76]
    bgt .l125_21
    and r2, r8, #8
    mov r6, #1
    orrs r2, r9, r2
    beq .l125_22
.l125_21:
    movw r2, :lower16:__lasm_rules
    movt r2, :upper16:__lasm_rules
    ldr r2, [r2, #4]
    cmp r2, #0
    beq .l125_23
    ldr r3, [r2, #8]
    add r2, r2, r3
    b .l125_24
.l125_23:
    movw r2, :lower16:.l125_25
    movt r2, :upper16:.l125_25
.l125_24:
    ldrb r3, [r2]
    strb r3, [sp, #77]
    ldrb r3, [r2, #1]
    cmp r3, #0
    beq .l125_26
    ldr r1, [sp, #20]
    add r7, sp, #76
    mov r6, #2
    ldr r5, [r1, #20]
    cmp r5, #0
    movwne r5, #1
.l125_27:
    strb r3, [r7, r6]
    add r12, r12, r5
    ldrb r3, [r2, r6]
    add r6, r6, #1
    cmp r3, #0
    bne .l125_27
    b .l125_22
.l125_26:
    mov r6, #2
.l125_22:
    cmp r9, #1
    blt .l125_28
    add r2, sp, #76
    mov r3, r9
.l125_29:
    ldrb r7, [r11], #1
    subs r3, r3, #1
    ldrb r7, [r10, r7]
    strb r7, [r2, r6]
    add r6, r6, #1
    bne .l125_29
.l125_28:
    ldr r1, [sp, #16]
    cmp r0, #0
    movw r7, #52429
    add r10, sp, #35
    eor r2, r1, #112
    strb r2, [sp, #35]
    mov r2, #43
    mov r3, #0
    movwmi r2, #45
    cmp r0, #0
    strb r2, [sp, #36]
    add r2, sp, #29
    rsbmi r0, r0, #0
    sub r2, r2, #1
    movt r7, #52428
.l125_30:
    umull r5, r4, r0, r7
    add r3, r3, #1
    cmp r0, #9
    lsr r1, r4, #3
    add r5, r1, r1, lsl #2
    sub r5, r0, r5, lsl #1
    mov r0, r1
    orr r5, r5, #48
    strb r5, [r2, #1]!
    bhi .l125_30
    add r1, r10, #2
    mov r7, #0
.l125_31:
    ldrb r0, [r2, -r7]
    strb r0, [r1, r7]
    add r7, r7, #1
    cmp r3, r7
    bne .l125_31
    ldr r5, [sp, #152]
    add r1, r9, r12
    add r1, r1, lr
    cmp r9, r5
    sub r1, r1, r6
    mov r0, r5
    movgt r0, r9
    sub r4, r1, r0
    add r0, sp, #72
    bl strlen
    sub r0, r4, r0
    subs r5, r5, r9
    sub r0, r0, r7
    ldr r4, [sp, #20]
    movle r5, #0
    sub r11, r0, #2
    ands r9, r8, #17
    bne .l125_32
    mov r0, r4
    mov r1, #32
    mov r2, r11
    bl __lasm_repeat
.l125_32:
    add r8, r7, #2
    add r7, sp, #72
    mov r0, r7
    bl strlen
    mov r2, r0
    mov r0, r4
    mov r1, r7
    bl __lasm_put
    cmp r9, #16
    bne .l125_33
    mov r0, r4
    mov r1, #48
    mov r2, r11
    bl __lasm_repeat
.l125_33:
    add r1, sp, #76
    mov r0, r4
    mov r2, r6
    bl __lasm_put
    mov r0, r4
    mov r1, #48
    mov r2, r5
    bl __lasm_repeat
    mov r0, r4
    mov r1, r10
    mov r2, r8
    bl __lasm_put
    ldr r0, [sp, #24]
    tst r0, #1
    beq .l125_34
    mov r0, r4
    mov r1, #32
    mov r2, r11
    bl __lasm_repeat
.l125_34:
    add sp, sp, #116
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
    .section .rodata
.l125_0:
    .asciz "0123456789ABCDEF"
.l125_1:
    .asciz "0123456789abcdef"
.l125_25:
    .asciz "."
    .balign 4

__lasm_wide_text:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #12
    ldr r6, [sp, #48]
    mov r9, r1
    mov r10, r0
    cmp r3, #0
    str r2, [sp, #4]
    beq .l126_0
    add r5, sp, #8
    mov r7, r3
    mov r4, #0
    mov r11, #0
.l126_1:
    ldr r1, [r6, r4, lsl #2]
    cmp r1, #0
    beq .l126_2
    mov r0, r5
    mov r2, #0
    bl wcrtomb
    cmn r0, #1
    ble .l126_3
    ldr r1, [r10, #20]
    cmp r1, #0
    movne r0, #1
    add r8, r0, r11
    cmp r7, #0
    bmi .l126_4
    cmp r8, r7
    bgt .l126_2
.l126_4:
    add r4, r4, #1
    cmp r7, #0
    mov r11, r8
    bmi .l126_1
    cmp r8, r7
    mov r11, r8
    blt .l126_1
    b .l126_5
.l126_0:
    mov r8, #0
    mov r4, #0
    b .l126_5
.l126_2:
    mov r8, r11
.l126_5:
    tst r9, #1
    bne .l126_6
    ldr r0, [sp, #4]
    mov r1, #32
    sub r2, r0, r8
    mov r0, r10
    bl __lasm_repeat
.l126_6:
    cmp r4, #0
    beq .l126_7
    add r5, sp, #8
.l126_8:
    ldr r1, [r6], #4
    mov r0, r5
    mov r2, #0
    bl wcrtomb
    mov r2, r0
    mov r0, r10
    mov r1, r5
    bl __lasm_put
    subs r4, r4, #1
    bne .l126_8
.l126_7:
    tst r9, #1
    beq .l126_9
    ldr r0, [sp, #4]
    mov r1, #32
    sub r2, r0, r8
    mov r0, r10
    bl __lasm_repeat
    b .l126_9
.l126_3:
    mov r0, #1
    str r0, [r10, #24]
.l126_9:
    add sp, sp, #12
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}

__lasm_print_apart:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #284
    mov r11, r3
    cmp r3, #0
    mov r7, r3
    movw r3, :lower16:__lasm_rules
    movt r3, :upper16:__lasm_rules
    add r12, sp, #324
    ldr r10, [sp, #320]
    mov r6, r2
    ldr r4, [r3, #4]
    mov r5, r1
    ldm r12, {r1, r2, r12}
    movwmi r7, #1
    tst r5, #64
    str r6, [sp, #24]
    str r0, [sp, #20]
    bne .l127_0
    movw r3, :lower16:.l127_1
    cmp r4, #0
    movt r3, :upper16:.l127_1
    mov r6, r3
    bne .l127_2
    b .l127_3
.l127_0:
    cmp r4, #0
    beq .l127_4
    ldr r3, [r4, #16]
    add r3, r4, r3
.l127_2:
    ldr r6, [r4, #12]
    add r6, r4, r6
    b .l127_3
.l127_4:
    movw r3, :lower16:.l127_1
    movt r3, :upper16:.l127_1
    mov r6, r3
.l127_3:
    clz r0, r12
    sub r8, r7, r2
    mov r7, r12
    lsr r0, r0, #5
    and r9, r0, r5, lsr #7
    add r0, sp, #28
    stm sp, {r6, r9}
    mov r4, r0
    bl __lasm_grouped
    mov r9, r0
    mov r0, r10
    bl strlen
    add r3, r9, r0
    ldr r0, [sp, #20]
    ldr r2, [sp, #24]
    ldr r1, [r0, #20]
    sub r6, r2, r3
    cmp r1, #0
    beq .l127_5
    cmp r9, #1
    blt .l127_5
    mov r12, r4
    mov r1, r4
    mov r4, r9
.l127_6:
    ldrb r3, [r1], #1
    and r3, r3, #192
    cmp r3, #128
    addeq r6, r6, #1
    subs r4, r4, #1
    bne .l127_6
    b .l127_7
.l127_5:
    mov r12, r4
.l127_7:
    cmp r6, r8
    and r1, r5, #17
    movle r6, r8
    cmp r11, #0
    movpl r6, r8
    cmp r1, #16
    movne r6, r8
    cmp r7, #3
    bne .l127_8
    cmp r6, #1
    mov r1, r6
    movle r1, #1
    tst r5, #8
    moveq r1, r6
    b .l127_9
.l127_8:
    mov r1, r6
.l127_9:
    bic r1, r1, r1, asr #31
    mov r3, r10
    stm sp, {r1, r12}
    mov r1, r5
    str r9, [sp, #8]
    bl __lasm_field
    add sp, sp, #284
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
    .section .rodata
.l127_1:
    .zero 1
    .balign 4

__lasm_own_float:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    add r11, sp, #28
    sub sp, sp, #300
    mov r4, r0
    mov r0, #0
    mov r5, r2
    mov r7, r1
    sub r1, r11, #33
    mov r10, r3
    ldr r2, [r11, #8]
    ldr r9, [r11, #12]
    str r0, [r11, #-308]
    str r1, [r11, #-316]
    str r0, [r11, #-300]
    str r0, [r11, #-312]
    sub sp, sp, #8
    sub r8, r11, #320
    stm sp, {r2, r9}
    mov r1, r7
    mov r0, r8
    mov r2, r5
    bl __lasm_float
    add sp, sp, #8
    ldr r0, [r11, #-308]
    str sp, [r11, #-324]
    add r0, r0, #8
    bic r0, r0, #7
    sub r6, sp, r0
    mov sp, r6
    ldr r0, [r11, #-308]
    str r0, [r11, #-312]
    str r6, [r11, #-316]
    sub sp, sp, #8
    ldr r0, [r11, #8]
    mov r1, r7
    mov r2, r5
    mov r3, r10
    stm sp, {r0, r9}
    mov r0, r8
    bl __lasm_float
    add sp, sp, #8
    ldr r0, [r11, #-316]
    cmp r6, r0
    bhs .l128_0
    movw r7, :lower16:__lasm_rules
    movw r8, :lower16:.l128_1
    movt r7, :upper16:__lasm_rules
    movt r8, :upper16:.l128_1
.l128_2:
    ldrb r0, [r6]
    mov r2, #1
    sub r1, r0, #48
    cmp r1, #9
    bhi .l128_3
    ldr r3, [r7]
    cmp r3, #0
    addne r0, r3, r0, lsl #2
    addeq r5, r8, r1, lsl #1
    mov r1, r6
    ldrne r0, [r0, #-20]
    addne r5, r3, r0
    cmp r6, r5
    beq .l128_4
    mov r0, r5
    bl strlen
    mov r2, r0
    mov r1, r5
    b .l128_4
.l128_3:
    mov r1, r6
.l128_4:
    mov r0, r4
    bl __lasm_put
    ldr r0, [r11, #-316]
    add r6, r6, #1
    cmp r6, r0
    blo .l128_2
.l128_0:
    ldr sp, [r11, #-324]
    sub sp, r11, #28
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
    .section .rodata
.l128_1:
    .asciz "0\0001\0002\0003\0004\0005\0006\0007\0008\0009"
    .balign 4

__lasm_print:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #132
    str r0, [sp, #36]
    add r0, sp, #40
    mov r4, r2
    mov r10, r1
    sub r3, r0, #1
    str r2, [sp, #32]
    str r3, [sp, #24]
.l129_0:
    add r6, r10, #1
    mov r8, #0
    b .l129_1
.l129_2:
    add r6, r6, #1
    add r8, r8, #1
.l129_1:
    ldrb r0, [r10, r8]
    cmp r0, #0
    cmpne r0, #37
    bne .l129_2
    ldr r0, [sp, #36]
    mov r1, r10
    mov r2, r8
    bl __lasm_put
    mov r1, r10
    ldrb r0, [r1, r8]!
    cmp r0, #0
    beq .l129_3
    mov r7, #0
    mov r12, #0
.l129_4:
    ldrb r0, [r6]
    cmp r0, #42
    ble .l129_5
    cmp r0, #47
    bgt .l129_6
    cmp r0, #43
    beq .l129_7
    mov r2, #1
    cmp r0, #45
    beq .l129_8
    b .l129_9
.l129_5:
    cmp r0, #38
    bgt .l129_10
    cmp r0, #32
    beq .l129_11
    cmp r0, #35
    bne .l129_9
    mov r2, #8
    b .l129_8
.l129_6:
    cmp r0, #48
    beq .l129_12
    cmp r0, #73
    bne .l129_9
    mov r2, #128
    b .l129_8
.l129_10:
    cmp r0, #39
    bne .l129_13
    mov r2, #64
    b .l129_8
.l129_11:
    mov r2, #4
    b .l129_8
.l129_7:
    mov r2, #2
    b .l129_8
.l129_12:
    mov r2, #16
.l129_8:
    orr r7, r2, r7
    add r6, r6, #1
    b .l129_4
.l129_13:
    cmp r0, #42
    bne .l129_9
    ldr r0, [r4]
    add r2, r0, #4
    str r2, [r4]
    ldr r2, [r0]
    ldrb r0, [r6, #1]!
    cmp r2, #0
    mov r11, r2
    orr r7, r7, r2, lsr #31
    rsbmi r11, r2, #0
    b .l129_14
.l129_9:
    mov r11, #0
.l129_14:
    sub r2, r0, #48
    cmp r2, #9
    bhi .l129_15
.l129_16:
    add r3, r11, r11, lsl #2
    ldrb r2, [r6, #1]!
    add r0, r0, r3, lsl #1
    sub r11, r0, #48
    sub r0, r2, #48
    cmp r0, #10
    mov r0, r2
    blo .l129_16
    b .l129_17
.l129_15:
    mov r2, r0
.l129_17:
    mvn r9, #0
    cmp r2, #46
    bne .l129_18
    mov r3, r6
    mov r9, #0
    ldrb r0, [r3, #1]!
    cmp r0, #42
    bne .l129_19
    ldr r2, [r4]
    add r0, r2, #4
    str r0, [r4]
    ldrb r0, [r6, #2]!
    ldr r9, [r2]
    mov r3, r6
.l129_19:
    sub r2, r0, #48
    cmp r2, #9
    bhi .l129_20
.l129_21:
    add r6, r9, r9, lsl #2
    ldrb r2, [r3, #1]!
    add r0, r0, r6, lsl #1
    sub r9, r0, #48
    sub r0, r2, #48
    cmp r0, #10
    mov r0, r2
    blo .l129_21
    b .l129_22
.l129_18:
    mov r3, r6
    b .l129_22
.l129_20:
    mov r2, r0
.l129_22:
    mov r6, #0
    mov r0, #4
.l129_23:
    cmp r2, #107
    ble .l129_24
    cmp r2, #115
    bgt .l129_25
    cmp r2, #108
    beq .l129_26
    cmp r2, #113
    beq .l129_27
    b .l129_28
.l129_24:
    cmp r2, #76
    beq .l129_29
    cmp r2, #104
    beq .l129_30
    cmp r2, #106
    bne .l129_28
.l129_27:
    cmp r2, #108
    mov r0, #8
    orreq r6, r6, #1
    beq .l129_31
    b .l129_32
.l129_25:
    cmp r2, #116
    cmpne r2, #122
    bne .l129_28
    mov r0, #4
    b .l129_32
.l129_26:
    cmp r0, #4
    mov r6, #1
    movwne r0, #8
.l129_31:
    mov r2, r3
    ldrb r5, [r2, #1]!
    cmp r5, #108
    moveq r3, r2
    movweq r0, #8
    b .l129_32
.l129_30:
    add r0, r0, r0, lsr #31
    asr r0, r0, #1
    b .l129_32
.l129_29:
    mov r0, #16
.l129_32:
    ldrb r2, [r3, #1]!
    b .l129_23
.l129_28:
    sub lr, r2, #65
    strb r12, [sp, #106]
    cmp lr, #6
    strh r12, [sp, #104]
    bhi .l129_33
    mov r4, #1
    mov r5, #113
    tst r5, r4, lsl lr
    addne r2, r2, #32
    orrne r7, r7, #32
.l129_33:
    and r5, r2, #239
    add r4, r3, #1
    cmp r5, #67
    mov r12, #0
    orreq r2, r2, #32
    movweq r6, #1
    cmp r2, #104
    bgt .l129_34
    cmp r2, #98
    ble .l129_35
    sub r5, r2, #101
    cmp r5, #3
    blo .l129_36
    cmp r2, #99
    beq .l129_37
    str r4, [sp, #28]
    cmp r2, #100
    b .l129_38
.l129_34:
    str r4, [sp, #28]
    sub lr, r2, #105
    ldr r4, [sp, #32]
    cmp lr, #15
    bhi .l129_39
    mov r12, r4
    mov r4, #1
    movw r5, #37057
    tst r5, r4, lsl lr
    mov r4, r12
    bne .l129_40
    cmp lr, #5
    beq .l129_41
    cmp lr, #10
    bne .l129_39
    ldr r0, [r4]
    cmp r6, #0
    add r1, r0, #4
    str r1, [r4]
    ldr r0, [r0]
    cmpne r0, #0
    bne .l129_42
    movw r5, :lower16:.l129_43
    movw r1, :lower16:.l129_44
    cmp r9, #5
    movt r5, :upper16:.l129_43
    movt r1, :upper16:.l129_44
    movhi r5, r1
    cmp r0, #0
    movne r5, r0
    cmn r9, #1
    ble .l129_45
    ldr r0, [sp, #36]
    mov r3, #0
    ldr r0, [r0, #20]
    cmp r0, #0
    beq .l129_46
    ldrb r2, [r5]
    cmp r2, #0
    beq .l129_47
    add r1, r5, #1
    mov r0, #0
.l129_48:
    and r2, r2, #192
    cmp r2, #128
    beq .l129_49
    cmp r9, #0
    beq .l129_50
    sub r9, r9, #1
.l129_49:
    ldrb r2, [r1, r0]
    add r0, r0, #1
    cmp r2, #0
    bne .l129_48
    b .l129_50
.l129_35:
    cmp r2, #96
    bgt .l129_51
    cmp r2, #37
    str r4, [sp, #28]
    beq .l129_52
    ldr r4, [sp, #32]
    cmp r2, #88
    beq .l129_40
    cmp r2, #0
    bne .l129_39
    b .l129_3
.l129_51:
    cmp r2, #97
    beq .l129_36
    cmp r2, #98
    str r4, [sp, #28]
.l129_38:
    ldr r4, [sp, #32]
    bne .l129_39
.l129_40:
    cmp r2, #112
    bne .l129_53
    ldr r1, [r4]
    add r3, r1, #4
    str r3, [r4]
    ldr r8, [r1]
    cmp r8, #0
    beq .l129_54
    orr r7, r7, #8
    add r10, sp, #40
    mov r1, #0
    b .l129_55
.l129_53:
    ldr r1, [r4]
    cmp r0, #8
    blt .l129_56
    add r1, r1, #7
    bic r1, r1, #7
    add r3, r1, #8
    str r3, [r4]
    ldr r8, [r1]
    ldr r1, [r1, #4]
    b .l129_57
.l129_36:
    ldr r3, [sp, #32]
    movw r5, #1075
    ldr r0, [r3]
    add r0, r0, #7
    bic r0, r0, #7
    add r1, r0, #8
    str r1, [r3]
    ldr r1, [r0, #4]
    ldr r6, [r0]
    str r12, [sp, #52]
    lsr r0, r1, #31
    str r12, [sp, #48]
    str r6, [sp, #40]
    mov r3, r1
    str r0, [sp, #60]
    ubfx r0, r1, #20, #11
    cmp r0, #0
    bfc r3, #20, #12
    mov r1, r0
    movwne r1, #1
    cmp r0, #1
    orr r1, r3, r1, lsl #20
    str r1, [sp, #44]
    mov r1, #1
    movhi r1, r0
    sub r1, r1, r5
    str r1, [sp, #56]
    orrs r1, r6, r3
    movw r3, #2047
    mov r1, #2
    movweq r1, #1
    cmp r0, r3
    movne r1, r12
    cmp r2, #97
    str r1, [sp, #64]
    bne .l129_58
    cmp r0, r3
    beq .l129_58
    ldr r0, [sp, #36]
    add r1, sp, #40
    mov r2, r7
    mov r3, r11
    str r9, [sp]
    mov r10, r4
    bl __lasm_hexfloat
    ldr r4, [sp, #32]
    b .l129_0
.l129_56:
    add r3, r1, #4
    str r3, [r4]
    ldr r8, [r1]
    mov r1, #0
.l129_57:
    cmp r2, #105
    add r10, sp, #40
    cmpne r2, #100
    bne .l129_55
    cmp r0, #7
    bgt .l129_59
    cmp r0, #4
    beq .l129_60
    sxtb r1, r8
    cmp r0, #2
    sxtheq r1, r8
    mov r8, r1
.l129_60:
    asr r1, r8, #31
.l129_59:
    eor r0, r8, r1, asr #31
    eor r3, r1, r1, asr #31
    subs r8, r0, r1, asr #31
    sbc r5, r3, r1, asr #31
    cmp r1, #0
    bmi .l129_61
    ands r0, r7, #6
    beq .l129_62
.l129_61:
    tst r7, #2
    mov r0, #43
    movweq r0, #32
    cmn r1, #1
    movle r0, #45
    strb r0, [sp, #104]
    b .l129_62
.l129_55:
    cmp r0, #3
    bgt .l129_63
    cmp r0, #2
    mov r0, #255
    movweq r0, #65535
    and r8, r8, r0
    mov r5, #0
    b .l129_64
.l129_58:
    add r1, sp, #40
    mov r10, r4
    tst r7, #128
    bne .l129_65
    ldr r0, [sp, #36]
    mov r3, r7
    str r11, [sp]
    str r9, [sp, #4]
    bl __lasm_float
    ldr r4, [sp, #32]
    b .l129_0
.l129_63:
    mov r5, r1
.l129_64:
    cmp r2, #98
    beq .l129_66
    cmp r2, #111
    bne .l129_62
    mov r6, #3
    mov lr, #1
    b .l129_67
.l129_62:
    and r0, r2, #223
    cmp r2, #112
    sub r0, r0, #88
    clz r0, r0
    lsr r0, r0, #5
    lsl r6, r0, #2
    movweq r6, #4
    b .l129_68
.l129_54:
    mov r0, #0
    str r0, [sp]
    movw r0, :lower16:.l129_69
    movt r0, :upper16:.l129_69
    str r0, [sp, #4]
    mov r0, #5
    b .l129_70
.l129_66:
    mov r6, #1
.l129_68:
    mov lr, #0
.l129_67:
    orrs r1, r8, r5
    andsne r0, r7, #8
    bne .l129_71
    cmp r6, #0
    beq .l129_72
.l129_73:
    movw r12, :lower16:.l129_74
    movw r0, :lower16:.l129_75
    cmp r2, #88
    movt r12, :upper16:.l129_74
    movt r0, :upper16:.l129_75
    moveq r12, r0
    cmp r1, #0
    bne .l129_76
    mov r5, #64
    b .l129_77
.l129_71:
    cmp r6, #0
    beq .l129_72
    cmp r6, #4
    cmpne r6, #1
    bne .l129_73
    mov r0, #48
    cmp r2, #112
    strb r0, [sp, #104]
    mov r0, r2
    movweq r0, #120
    movw r12, :lower16:.l129_74
    strb r0, [sp, #105]
    movw r0, :lower16:.l129_75
    cmp r2, #88
    movt r12, :upper16:.l129_74
    movt r0, :upper16:.l129_75
    moveq r12, r0
.l129_76:
    mvn r0, #0
    mov r1, #63
    mvn r2, r0, lsl r6
.l129_78:
    and r3, r8, r2
    eor r4, r6, #31
    lsl r0, r5, #1
    ldrb r3, [r12, r3]
    strb r3, [r10, r1]
    lsr r3, r8, r6
    orr r8, r3, r0, lsl r4
    sub r1, r1, #1
    orrs r0, r8, r5, lsr r6
    lsr r5, r5, r6
    bne .l129_78
    add r5, r1, #1
    ldr r4, [sp, #32]
    b .l129_77
.l129_72:
    ldr r12, [sp, #24]
    cmp r5, #0
    bne .l129_79
    mov r5, #64
    b .l129_80
.l129_79:
    mov r4, r10
    mov r10, #63
    str lr, [sp, #20]
.l129_81:
    mov r0, r8
    mov r1, r5
    mov r2, #10
    mov r3, #0
    bl __aeabi_uldivmod
    add r2, r0, r0, lsl #2
    cmp r5, #9
    mov r5, r1
    sub r2, r8, r2, lsl #1
    mov r8, r0
    orr r2, r2, #48
    strb r2, [r4, r10]
    sub r10, r10, #1
    bhi .l129_81
    add r5, r10, #1
    mov r10, r4
    ldr r12, [sp, #24]
    mov r8, r0
    ldr r4, [sp, #32]
    ldr lr, [sp, #20]
.l129_80:
    movw r2, #52429
    cmp r8, #0
    movt r2, #52428
    beq .l129_77
.l129_82:
    umull r0, r1, r8, r2
    cmp r8, #10
    lsr r0, r1, #3
    add r1, r0, r0, lsl #2
    sub r1, r8, r1, lsl #1
    mov r8, r0
    orr r1, r1, #48
    strb r1, [r12, r5]
    sub r5, r5, #1
    bhs .l129_82
.l129_77:
    rsb r8, r5, #64
    tst r7, #192
    beq .l129_83
    add r0, r10, r5
    add r1, sp, #104
    stmib sp, {r0, r8}
    mov r2, r11
    mov r3, r9
    ldr r0, [sp, #36]
    str r1, [sp]
    mov r1, r7
    str r6, [sp, #12]
    bl __lasm_print_apart
    ldr r10, [sp, #28]
    b .l129_0
.l129_83:
    cmp r9, #0
    mov r0, r9
    movwmi r0, #1
    sub r6, r0, r8
    cmn r9, #1
    bgt .l129_84
    and r0, r7, #17
    add r4, sp, #104
    cmp r0, #16
    bne .l129_85
    add r0, r5, r11
    str r0, [sp, #20]
    mov r0, r4
    mov r9, lr
    bl strlen
    ldr r1, [sp, #20]
    mov lr, r9
    sub r0, r1, r0
    sub r0, r0, #64
    cmp r0, r6
    movgt r6, r0
    b .l129_85
.l129_37:
    add r2, sp, #40
    cmp r6, #0
    beq .l129_86
    mov r10, r4
    ldr r4, [sp, #32]
    ldr r0, [r4]
    add r1, r0, #4
    str r1, [r4]
    ldr r0, [r0]
    str r12, [sp, #44]
    cmp r0, #0
    str r0, [sp, #40]
    beq .l129_87
    ldr r0, [sp, #36]
    mov r1, r7
    str r2, [sp]
    mov r2, r11
    mvn r3, #0
    bl __lasm_wide_text
    b .l129_0
.l129_52:
    ldr r0, [sp, #36]
    movw r1, :lower16:.l129_88
    movt r1, :upper16:.l129_88
    mov r2, #1
    bl __lasm_put
    b .l129_89
.l129_65:
    ldr r0, [sp, #36]
    mov r3, r7
    str r11, [sp]
    str r9, [sp, #4]
    bl __lasm_own_float
    ldr r4, [sp, #32]
    b .l129_0
.l129_41:
    ldr r1, [r4]
    cmp r0, #2
    add r2, r1, #4
    str r2, [r4]
    ldr r2, [sp, #36]
    ldr r1, [r1]
    ldr r2, [r2, #12]
    beq .l129_90
    ldr r10, [sp, #28]
    cmp r0, #4
    beq .l129_91
    cmp r0, #8
    bne .l129_92
    mov r0, #0
    str r2, [r1]
    str r0, [r1, #4]
    b .l129_0
.l129_39:
    add r0, r10, r8
    sub r0, r3, r0
    add r2, r0, #1
    ldr r0, [sp, #36]
    bl __lasm_put
    ldr r10, [sp, #28]
    b .l129_0
.l129_84:
    add r4, sp, #104
.l129_85:
    cmp r6, #1
    mov r1, #1
    movgt r1, r6
    tst r7, #8
    add r0, r10, r5
    moveq r1, r6
    cmp lr, #0
    stmib sp, {r0, r8}
    moveq r1, r6
    ldr r0, [sp, #36]
    bic r1, r1, r1, asr #31
    str r1, [sp]
    mov r1, r7
    mov r2, r11
    mov r3, r4
    bl __lasm_field
.l129_89:
    ldr r10, [sp, #28]
    ldr r4, [sp, #32]
    b .l129_0
.l129_86:
    ldr r6, [sp, #32]
    movw r3, :lower16:.l129_43
    mov r2, r11
    movt r3, :upper16:.l129_43
    mov r10, r4
    ldr r0, [r6]
    mov r4, r6
    add r1, r0, #4
    str r1, [r6]
    ldr r0, [r0]
    mov r1, r7
    strb r0, [sp, #108]
    add r0, sp, #108
    str r0, [sp, #4]
    mov r0, #1
    str r0, [sp, #8]
    ldr r0, [sp, #36]
    str r12, [sp]
    bl __lasm_field
    b .l129_0
.l129_42:
    str r0, [sp]
    mov r1, r7
    ldr r0, [sp, #36]
    mov r2, r11
    mov r3, r9
    bl __lasm_wide_text
    ldr r10, [sp, #28]
    b .l129_0
.l129_91:
    str r2, [r1]
    b .l129_0
.l129_90:
    strh r2, [r1]
    ldr r10, [sp, #28]
    b .l129_0
.l129_92:
    strb r2, [r1]
    b .l129_0
.l129_45:
    mov r0, r5
    bl strlen
    b .l129_93
.l129_87:
    add r0, sp, #108
    str r0, [sp, #4]
    mov r0, #1
    movw r3, :lower16:.l129_43
    str r0, [sp, #8]
    mov r1, r7
    ldr r0, [sp, #36]
    mov r2, r11
    movt r3, :upper16:.l129_43
    strb r12, [sp, #108]
    str r12, [sp]
    bl __lasm_field
    b .l129_0
.l129_46:
    mov r0, r5
    mov r1, r9
    bl strnlen
.l129_93:
    mov r3, #0
.l129_50:
    stm sp, {r3, r5}
.l129_70:
    str r0, [sp, #8]
    movw r3, :lower16:.l129_43
    ldr r0, [sp, #36]
    mov r1, r7
    mov r2, r11
    movt r3, :upper16:.l129_43
    bl __lasm_field
    ldr r10, [sp, #28]
    b .l129_0
.l129_47:
    mov r0, #0
    b .l129_50
.l129_3:
    add sp, sp, #132
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
    .section .rodata
.l129_43:
    .zero 1
.l129_44:
    .asciz "(null)"
.l129_69:
    .asciz "(nil)"
.l129_74:
    .asciz "0123456789abcdef"
.l129_75:
    .asciz "0123456789ABCDEF"
.l129_88:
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
    blo .l140_0
    ldr r3, [sp, #12]
    ldr r2, [sp, #8]
    pop {r11, lr}
    b vsnprintf
.l140_0:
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
.l141_0:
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
    blo .l144_0
    ldr r2, [sp, #16]
    ldr r3, [sp, #4]
    bl vsnprintf
    add sp, sp, #8
    pop {r11, pc}
.l144_0:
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
.l145_0:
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
    beq .l146_0
.l146_1:
    ldrb r0, [r6], #1
    and r0, r0, #192
    cmp r0, #128
    addne r7, r7, #1
    subs r5, r5, #1
    bne .l146_1
.l146_0:
    str r7, [r4, #12]
    pop {r4, r5, r6, r7, r11, pc}

__lasm_wide_memory:
    cmp r2, #0
    bxeq lr
.l147_0:
    push {r4, r5, r6, r7, r8, r9, r11, lr}
    sub sp, sp, #8
    add r9, sp, #4
    mov r4, r2
    mov r5, r1
    mov r6, r0
    mov r8, #0
    mov r7, #0
.l147_1:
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
    blo .l147_1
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
    bmi .l148_0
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
.l148_0:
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
    bne .l149_0
    ldr r2, [sp, #24]
    add r0, r5, #28
    mov r1, #1
    mov r3, r4
    bl fwrite
    ldr r0, [sp, #20]
.l149_0:
    add sp, sp, #296
    pop {r4, r5, r11, pc}

vswprintf:
    push {r4, r5, r6, lr}
    sub sp, sp, #296
    cmp r1, #0
    str r3, [sp, #292]
    beq .l150_0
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
    b .l150_1
.l150_0:
    mvn r0, #0
.l150_1:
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
    blo .l157_0
    ldr r2, [sp, #16]
    add r3, sp, #20
    str r3, [sp, #4]
    bl vswprintf
    add sp, sp, #8
    pop {r11, pc}
.l157_0:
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
.l162_0:
    add r5, r1, r2
    add r5, r5, #4
    str r5, [sp, #24]
    ldr r5, [r1, r2]
    str r5, [r3, r2]
    add r2, r2, #4
    cmp r2, #24
    bne .l162_0
    ldr r12, [sp]
    mov r7, r0
    ldmib sp, {r1, r2, r3, r4, r5}
    mov r0, r12
    svc #0
    cmn r0, #4096
    bls .l162_1
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l162_1:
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
.l163_0:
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
.l164_0:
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
.l165_0:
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
    bls .l166_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l166_0:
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
    bls .l167_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l167_0:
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
    bls .l168_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l168_0:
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
    bls .l169_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l169_0:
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
    bls .l170_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l170_0:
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
    bls .l171_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l171_0:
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
    bls .l172_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l172_0:
    pop {r4, r5, r7, pc}

lseek:
    push {r7, lr}
    mov r7, #19
    svc #0
    cmn r0, #4096
    popls {r7, pc}
.l173_0:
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
.l174_0:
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
    bls .l175_0
    rsb r2, r0, #0
    movw r0, :lower16:__lasm_errno
    movt r0, :upper16:__lasm_errno
    str r2, [r0]
    mvn r0, #0
    b .l175_1
.l175_0:
    movw r2, :lower16:__lasm_errno
    movt r2, :upper16:__lasm_errno
    ldr r2, [r2]
.l175_1:
    cmn r0, #1
    popgt {r7, pc}
.l175_2:
    cmp r2, #21
    bne .l175_3
    mov r0, r1
    pop {r7, lr}
    b rmdir
.l175_3:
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
    bls .l176_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l176_0:
    pop {r4, r5, r7, pc}

fdopen:
    cmp r0, #63
    bls .l177_0
.l177_1:
    movw r0, :lower16:__lasm_errno
    mov r1, #22
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mov r0, #0
    bx lr
.l177_0:
    ldrb r1, [r1]
    sub r2, r1, #97
    cmp r2, #22
    bhi .l177_1
    movw r3, #1
    mov r1, #1
    movt r3, #66
    tst r3, r1, lsl r2
    beq .l177_1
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
    bhi .l178_0
    movw r3, #1
    mov r4, #1
    movt r3, #66
    tst r3, r4, lsl r2
    beq .l178_0
    add r2, r1, #1
    mov r3, #0
    mov r4, #0
    b .l178_1
.l178_2:
    cmp r1, #120
    orreq r4, r4, #128
    cmp r1, #43
    orreq r3, r3, #1
.l178_1:
    ldrb r1, [r2], #1
    cmp r1, #0
    cmpne r1, #44
    bne .l178_2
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
    bls .l178_3
    movw r1, :lower16:__lasm_errno
    rsb r0, r3, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    b .l178_4
.l178_3:
    cmp r3, #0
    bmi .l178_4
    mov r12, r3
    cmp r3, #64
    blo .l178_5
    mov r0, r12
    mov r7, #6
    mov r1, #0
    mov r2, #0
    svc #0
    mov r1, #24
    movw r0, :lower16:__lasm_errno
    b .l178_6
.l178_0:
    movw r0, :lower16:__lasm_errno
    mov r1, #22
.l178_6:
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mov r12, #0
    b .l178_4
.l178_5:
    tst r2, #1024
    beq .l178_7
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
.l178_7:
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
.l178_4:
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
.l180_0:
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
    beq .l182_0
    add r0, r5, #8
    mov r3, #0
.l182_1:
    ldrh r1, [r0]
    cmp r1, #0
    beq .l182_2
    sub r1, r1, #1
    strh r1, [r0]
    sxth r1, r1
    ldrb r1, [r5, r1]
    strb r1, [r4, r3]
    add r3, r3, #1
    cmp r12, r3
    bne .l182_1
    mov r3, r12
    b .l182_3
.l182_0:
    mov r3, #0
.l182_2:
    cmp r3, r12
    bhs .l182_3
    mov r7, #3
.l182_4:
    mov r0, lr
    add r1, r4, r3
    sub r2, r12, r3
    svc #0
    cmn r0, #4096
    bhi .l182_5
    cmp r0, #0
    ble .l182_6
    add r3, r0, r3
    cmp r3, r12
    blo .l182_4
    b .l182_3
.l182_5:
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mov r0, #2
    b .l182_7
.l182_6:
    mov r0, #2
    movweq r0, #1
.l182_7:
    ldrh r1, [r5, #10]
    orr r0, r1, r0
    strh r0, [r5, #10]
.l182_3:
    mov r0, r3
    pop {r4, r5, r7, pc}

fread:
    mov r12, r0
    mov r0, #0
    cmp r1, #0
    bxeq lr
.l183_0:
    push {r4, lr}
    mov r4, r1
    umull r1, r2, r1, r2
    cmp r2, #0
    bne .l183_1
    mov r0, r12
    mov r2, r3
    bl __lasm_take
    udiv r0, r0, r4
.l183_1:
    pop {r4, lr}
    bx lr

__fread_chk:
    push {r4, lr}
    mov r4, r2
    mov r2, r1
    umull r1, r3, r4, r3
    cmp r3, #0
    bne .l184_0
    cmp r1, r2
    bhi .l184_0
    cmp r4, #0
    beq .l184_1
    ldr r2, [sp, #8]
    bl __lasm_take
    udiv r0, r0, r4
    pop {r4, pc}
.l184_1:
    mov r0, #0
    pop {r4, pc}
.l184_0:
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
    beq .l189_0
    add r1, r1, r1, lsl #1
    movw r2, :lower16:__lasm_streams
    movt r2, :upper16:__lasm_streams
    add r1, r2, r1, lsl #2
    mov r3, r1
    ldrsh r12, [r3, #8]!
    uxth r2, r12
    cmp r2, #8
    beq .l189_0
    add r2, r2, #1
    strh r2, [r3]
    strb r0, [r1, r12]
    uxtb lr, r0
    ldrh r2, [r1, #10]
    bic r2, r2, #1
    strh r2, [r1, #10]
.l189_0:
    mov r0, lr
    pop {r11, pc}

fgets:
    cmp r1, #1
    movlt r0, #0
    bxlt lr
.l190_0:
    push {r4, r5, r6, r7, r8, r9, r11, lr}
    sub sp, sp, #8
    sub r7, r1, #1
    add r9, sp, #7
    mov r6, r2
    mov r8, r1
    mov r4, r0
    mov r5, #0
.l190_1:
    cmp r7, r5
    beq .l190_2
    mov r0, r9
    mov r1, #1
    mov r2, r6
    bl __lasm_take
    cmp r0, #0
    beq .l190_3
    ldrb r0, [sp, #7]
    strb r0, [r4, r5]
    add r5, r5, #1
    cmp r0, #10
    bne .l190_1
    b .l190_4
.l190_2:
    mov r5, r7
.l190_3:
    cmp r8, #1
    beq .l190_4
    mov r0, #0
    cmp r5, #0
    beq .l190_5
.l190_4:
    mov r0, #0
    strb r0, [r4, r5]
    mov r0, r4
.l190_5:
    add sp, sp, #8
    pop {r4, r5, r6, r7, r8, r9, r11, pc}

__fgets_chk:
    cmp r2, #1
    blt .l191_0
    cmp r2, r1
    bhi .l191_1
.l191_0:
    mov r1, r2
    mov r2, r3
    b fgets
.l191_1:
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
.l192_0:
    add r0, sp, #11
    mov r1, #1
    mov r2, r10
    bl __lasm_take
    mov r6, r0
    orrs r0, r0, r5
    beq .l192_1
    ldr r0, [r4]
    ldrb r9, [sp, #11]
    cmp r0, #0
    beq .l192_2
    ldr r1, [r11]
    add r2, r5, #2
    cmp r2, r1
    bls .l192_3
    cmp r1, #59
    mov r7, #120
    lslhi r7, r1, #1
    b .l192_4
.l192_2:
    mov r7, #120
.l192_4:
    mov r1, r7
    bl realloc
    cmp r0, #0
    beq .l192_1
    str r7, [r11]
    str r0, [r4]
.l192_3:
    cmp r6, #0
    strbne r9, [r0, r5]
    addne r5, r5, #1
    beq .l192_5
    ldr r0, [sp, #4]
    cmp r9, r0
    bne .l192_0
.l192_5:
    ldr r0, [r4]
    mov r1, #0
    mov r8, r5
    strb r1, [r0, r5]
.l192_1:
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
    bne .l194_0
    movw r0, :lower16:__lasm_streams
    add r12, r3, r3, lsl #1
    movt r0, :upper16:__lasm_streams
    add r0, r0, r12, lsl #2
    ldrsh r0, [r0, #8]
    sub r1, r1, r0
.l194_0:
    push {r7, lr}
    mov r7, #19
    mov r0, r3
    svc #0
    cmn r0, #4096
    pop {r7, lr}
    bls .l194_1
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    b .l194_2
.l194_1:
    cmp r0, #0
    bmi .l194_2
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
.l194_2:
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
    bls .l195_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    pop {r7, pc}
.l195_0:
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
    bls .l197_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    pop {r7, pc}
.l197_0:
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
    bls .l198_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    b .l198_1
.l198_0:
    cmp r0, #0
    addpl r1, r3, r3, lsl #1
    movwpl r2, :lower16:__lasm_streams
    movtpl r2, :upper16:__lasm_streams
    addpl r1, r2, r1, lsl #2
    ldrshpl r1, [r1, #8]
    subpl r0, r0, r1
.l198_1:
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
    bls .l199_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    b .l199_1
.l199_0:
    cmp r0, #0
    bmi .l199_1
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
.l199_1:
    mvn r0, #0
    pop {r7, pc}

lseek64:
    teq r3, r2, asr #31
    bne .l200_0
    push {r7, lr}
    ldr r3, [sp, #8]
    mov r7, #19
    mov r1, r2
    mov r2, r3
    svc #0
    cmn r0, #4096
    pop {r7, lr}
    bls .l200_1
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l200_1:
    asr r1, r0, #31
    bx lr
.l200_0:
    movw r0, :lower16:__lasm_errno
    mov r1, #22
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mvn r0, #0
    mvn r1, #0
    bx lr

fseeko64:
    teq r3, r2, asr #31
    bne .l201_0
    ldr r3, [sp]
    mov r1, r2
    mov r2, r3
    b fseek
.l201_0:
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
    bls .l202_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    b .l202_1
.l202_0:
    cmp r0, #0
    addpl r1, r3, r3, lsl #1
    movwpl r2, :lower16:__lasm_streams
    movtpl r2, :upper16:__lasm_streams
    addpl r1, r2, r1, lsl #2
    ldrshpl r1, [r1, #8]
    subpl r0, r0, r1
.l202_1:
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
    bne .l204_0
    movw r1, :lower16:__lasm_unwritten
    movt r1, :upper16:__lasm_unwritten
    ldrd r2, r3, [r1]
    lsr r1, r2, r0
    rsb r2, r0, #32
    subs r0, r0, #32
    orr r1, r1, r3, lsl r2
    lsrpl r1, r3, r0
    and r1, r1, #1
.l204_0:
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
    bls .l206_0
    movw r2, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r2, :upper16:__lasm_errno
    str r0, [r2]
    b .l206_1
.l206_0:
    cmp r0, #0
    addpl r0, r3, r3, lsl #1
    addpl r0, r12, r0, lsl #2
    strhpl r2, [r0, #8]
.l206_1:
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
    push {r4, r5, r6, lr}
    mov r4, r0
    cmp r0, #133
    bhi .l210_0
    movw r5, :lower16:__lasm_errors
    cmp r4, #0
    movt r5, :upper16:__lasm_errors
    beq .l210_1
    mov r6, r4
.l210_2:
    mov r0, r5
    bl strlen
    add r0, r0, r5
    subs r6, r6, #1
    add r5, r0, #1
    bne .l210_2
.l210_1:
    ldrb r0, [r5]
    cmp r0, #0
    bne .l210_3
.l210_0:
    movw r5, :lower16:__lasm_error_text
    movw r1, :lower16:.l210_4
    movt r5, :upper16:__lasm_error_text
    movt r1, :upper16:.l210_4
    mov r0, r5
    mov r2, r4
    bl sprintf
.l210_3:
    mov r0, r5
    pop {r4, r5, r6, pc}
    .section .rodata
.l210_4:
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
    bne .l211_0
    movw r1, :lower16:.l211_1
    mov r0, #2
    movt r1, :upper16:.l211_1
    mov r2, r3
    pop {r4, lr}
    b fprintf
.l211_0:
    movw r1, :lower16:.l211_2
    mov r0, #2
    movt r1, :upper16:.l211_2
    mov r2, r4
    pop {r4, lr}
    b fprintf
    .section .rodata
.l211_1:
    .asciz "%s\n"
.l211_2:
    .asciz "%s: %s\n"
    .balign 4

__lasm_streams:
    .zero 768
    .balign 4

__lasm_errors:
    .asciz "Success\000Operation not permitted\000No such file or directory\000No such process\000Interrupted system call\000Input/output error\000No such device or address\000Argument list too long\000Exec format error\000Bad file descriptor\000No child processes\000Resource temporarily unavailable\000Cannot allocate memory\000Permission denied\000Bad address\000Block device required\000Device or resource busy\000File exists\000Invalid cross-device link\000No such device\000Not a directory\000Is a directory\000Invalid argument\000Too many open files in system\000Too many open files\000Inappropriate ioctl for device\000Text file busy\000File too large\000No space left on device\000Illegal seek\000Read-only file system\000Too many links\000Broken pipe\000Numerical argument out of domain\000Numerical result out of range\000Resource deadlock avoided\000File name too long\000No locks available\000Function not implemented\000Directory not empty\000Too many levels of symbolic links\000\000No message of desired type\000Identifier removed\000Channel number out of range\000Level 2 not synchronized\000Level 3 halted\000Level 3 reset\000Link number out of range\000Protocol driver not attached\000No CSI structure available\000Level 2 halted\000Invalid exchange\000Invalid request descriptor\000Exchange full\000No anode\000Invalid request code\000Invalid slot\000\000Bad font file format\000Device not a stream\000No data available\000Timer expired\000Out of streams resources\000Machine is not on the network\000Package not installed\000Object is remote\000Link has been severed\000Advertise error\000Srmount error\000Communication error on send\000Protocol error\000Multihop attempted\000RFS specific error\000Bad message\000Value too large for defined data type\000Name not unique on network\000File descriptor in bad state\000Remote address changed\000Can not access a needed shared library\000Accessing a corrupted shared library\000.lib section in a.out corrupted\000Attempting to link in too many shared libraries\000Cannot exec a shared library directly\000Invalid or incomplete multibyte or wide character\000Interrupted system call should be restarted\000Streams pipe error\000Too many users\000Socket operation on non-socket\000Destination address required\000Message too long\000Protocol wrong type for socket\000Protocol not available\000Protocol not supported\000Socket type not supported\000Operation not supported\000Protocol family not supported\000Address family not supported by protocol\000Address already in use\000Cannot assign requested address\000Network is down\000Network is unreachable\000Network dropped connection on reset\000Software caused connection abort\000Connection reset by peer\000No buffer space available\000Transport endpoint is already connected\000Transport endpoint is not connected\000Cannot send after transport endpoint shutdown\000Too many references: cannot splice\000Connection timed out\000Connection refused\000Host is down\000No route to host\000Operation already in progress\000Operation now in progress\000Stale file handle\000Structure needs cleaning\000Not a XENIX named type file\000No XENIX semaphores available\000Is a named type file\000Remote I/O error\000Disk quota exceeded\000No medium found\000Wrong medium type\000Operation canceled\000Required key not available\000Key has expired\000Key has been revoked\000Key was rejected by service\000Owner died\000State not recoverable\000Operation not possible due to RF-kill\000Memory page has hardware error\000"
    .balign 4

__lasm_error_text:
    .zero 32
    .balign 4

__lasm_checked:
    cmn r0, #4096
    bxls lr
.l215_0:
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
.l216_0:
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
.l217_0:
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
.l218_0:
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
.l219_0:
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
    bls .l220_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l220_0:
    pop {r4, r5, r7, pc}

chdir:
    push {r7, lr}
    mov r7, #12
    mov r1, #0
    mov r2, #0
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

fchdir:
    push {r7, lr}
    mov r7, #133
    mov r1, #0
    mov r2, #0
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

getcwd:
    push {r4, r5, r7, lr}
    mov r5, r1
    cmp r0, #0
    beq .l223_0
    mov r3, r0
    mov r4, #0
    cmp r5, #0
    bne .l223_1
    movw r0, :lower16:__lasm_errno
    mov r1, #22
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    b .l223_2
.l223_0:
    cmp r5, #0
    movweq r5, #4096
    mov r0, r5
    bl malloc
    mov r3, r0
    cmp r0, #0
    mov r4, r0
    beq .l223_2
.l223_1:
    mov r0, r3
    mov r7, #183
    mov r1, r5
    mov r2, #0
    svc #0
    cmn r0, #4096
    bls .l223_3
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    b .l223_4
.l223_3:
    cmn r0, #1
    ble .l223_4
    cmp r4, #0
    beq .l223_5
    mov r0, r4
    bl strlen
    add r1, r0, #1
    mov r0, r4
    pop {r4, r5, r7, lr}
    b realloc
.l223_4:
    mov r0, r4
    bl free
.l223_2:
    mov r3, #0
.l223_5:
    mov r0, r3
    pop {r4, r5, r7, pc}

faccessat:
    push {r7, lr}
    movw r7, #334
    svc #0
    cmn r0, #4096
    popls {r7, pc}
.l224_0:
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
.l225_0:
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
    pop {r7, pc}

linkat:
    push {r4, r5, r7, lr}
    ldr r4, [sp, #16]
    movw r7, #330
    mov r5, #0
    svc #0
    cmn r0, #4096
    bls .l226_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l226_0:
    pop {r4, r5, r7, pc}

link:
    push {r4, r5, r7, lr}
    mov r3, r1
    mov r1, r0
    mvn r0, #99
    movw r7, #330
    mvn r2, #99
    mov r4, #0
    mov r5, #0
    svc #0
    cmn r0, #4096
    bls .l227_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l227_0:
    pop {r4, r5, r7, pc}

symlinkat:
    push {r7, lr}
    movw r7, #331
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

symlink:
    push {r7, lr}
    mov r2, r1
    movw r7, #331
    mvn r1, #99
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

readlinkat:
    push {r4, r5, r7, lr}
    mov r7, #332
    mov r4, #0
    mov r5, #0
    svc #0
    cmn r0, #4096
    bls .l230_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l230_0:
    pop {r4, r5, r7, pc}

readlink:
    push {r4, r5, r7, lr}
    mov r3, r2
    mov r2, r1
    mov r1, r0
    mvn r0, #99
    mov r7, #332
    mov r4, #0
    mov r5, #0
    svc #0
    cmn r0, #4096
    bls .l231_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l231_0:
    pop {r4, r5, r7, pc}

__readlink_chk:
    push {r4, r5, r7, lr}
    mov r12, r2
    cmp r2, r3
    bhi .l232_0
    mov r2, r1
    mov r1, r0
    mvn r0, #99
    mov r7, #332
    mov r3, r12
    mov r4, #0
    mov r5, #0
    svc #0
    cmn r0, #4096
    bls .l232_1
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l232_1:
    pop {r4, r5, r7, pc}
.l232_0:
    bl __chk_fail

__readlinkat_chk:
    push {r4, r5, r7, lr}
    ldr r12, [sp, #16]
    cmp r3, r12
    bhi .l233_0
    mov r7, #332
    mov r4, #0
    mov r5, #0
    svc #0
    cmn r0, #4096
    bls .l233_1
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l233_1:
    pop {r4, r5, r7, pc}
.l233_0:
    bl __chk_fail

realpath:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #28
    sub sp, sp, #12288
    cmp r0, #0
    beq .l234_0
    mov r5, r0
    ldrb r0, [r0]
    cmp r0, #0
    beq .l234_1
    mov r0, r5
    str r1, [sp, #8]
    bl strlen
    lsrs r1, r0, #12
    beq .l234_2
.l234_3:
    movw r0, :lower16:__lasm_errno
    mov r1, #36
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    b .l234_4
.l234_0:
    mov r0, #22
    b .l234_5
.l234_1:
    mov r0, #2
.l234_5:
    movw r1, :lower16:__lasm_errno
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
.l234_4:
    mov r4, #0
.l234_6:
    mov r0, r4
    add sp, sp, #28
    add sp, sp, #12288
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l234_2:
    movw r1, #4095
    add lr, sp, #4096
    eor r1, r0, r1
    add r10, lr, #28
    add r4, r10, r1
    add r2, r0, #1
    mov r6, r1
    mov r1, r5
    mov r0, r4
    bl memcpy
    ldrb r0, [r5]
    mov r9, #0
    cmp r0, #47
    beq .l234_7
    add lr, sp, #8192
    mov r1, #4096
    add r0, lr, #28
    bl getcwd
    cmp r0, #0
    beq .l234_4
    add lr, sp, #8192
    add r0, lr, #28
    bl strlen
    subs r9, r0, #1
    movne r9, r0
.l234_7:
    ldrb r0, [r4]
    cmp r0, #0
    beq .l234_8
    add lr, sp, #8192
    mov r3, r6
    add r0, lr, #28
    sub r5, r0, #1
    sub r0, r10, #1
    str r0, [sp, #24]
    mov r0, #0
    str r0, [sp, #12]
    str r5, [sp, #16]
.l234_9:
    ldr r0, [sp, #24]
    sub r8, r3, #1
    add r6, r0, r3
.l234_10:
    ldrb r1, [r6, #1]!
    add r8, r8, #1
    cmp r1, #47
    beq .l234_10
    mov r11, #0
    b .l234_11
.l234_12:
    add r11, r11, #1
.l234_11:
    ldrb r0, [r6, r11]
    cmp r0, #0
    cmpne r0, #47
    bne .l234_12
    add r3, r8, r11
    cmp r11, #0
    beq .l234_13
    cmp r11, #1
    beq .l234_14
    cmp r11, #2
    bne .l234_15
    cmp r1, #46
    ldrbeq r1, [r6, #1]
    cmpeq r1, #46
    bne .l234_15
    cmp r9, #0
    beq .l234_16
.l234_17:
    ldrb r2, [r5, r9]
    sub r1, r9, #1
    cmp r2, #47
    beq .l234_18
    cmp r9, #1
    mov r9, r1
    bne .l234_17
.l234_18:
    mov r9, r1
    b .l234_13
.l234_14:
    cmp r1, #46
    beq .l234_13
.l234_15:
    add r0, r9, r11
    movw r1, #4095
    sub r0, r0, r1
    mvn r1, #4096
    cmp r0, r1
    blo .l234_3
    add lr, sp, #8192
    add r10, r9, #1
    add r5, lr, #28
    mov r0, #47
    add r4, r5, r10
    mov r1, r6
    strb r0, [r5, r9]
    mov r2, r11
    mov r0, r4
    str r3, [sp, #20]
    bl memcpy
    mov r0, #0
    mov r1, r5
    strb r0, [r4, r11]
    mvn r0, #99
    mov r7, #332
    add r2, sp, #28
    mov r3, #4096
    mov r4, #0
    mov r5, #0
    svc #0
    mov r4, r0
    movw r0, #61440
    movt r0, #65535
    cmp r4, r0
    bls .l234_19
    movw r1, :lower16:__lasm_errno
    rsb r0, r4, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    b .l234_20
.l234_19:
    cmp r4, #0
    bmi .l234_21
    ldr r0, [sp, #12]
    ldr r5, [sp, #16]
    cmp r0, #40
    bge .l234_22
    ldr r0, [sp, #20]
    add lr, sp, #4096
    add r10, lr, #28
    cmp r4, r0
    bhi .l234_3
    ldr r0, [sp, #12]
    add r1, sp, #28
    mov r2, r4
    add r0, r0, #1
    str r0, [sp, #12]
    sub r0, r6, r4
    add r0, r0, r11
    bl memcpy
    ldrb r0, [sp, #28]
    subs r0, r0, #47
    moveq r9, r0
    sub r0, r8, r4
    add r3, r0, r11
    b .l234_23
.l234_21:
    movw r0, :lower16:__lasm_errno
    movt r0, :upper16:__lasm_errno
    ldr r0, [r0]
.l234_20:
    ldr r5, [sp, #16]
    cmp r0, #22
    ldr r3, [sp, #20]
    bne .l234_4
    ldrb r0, [r6, r11]
    add lr, sp, #4096
    add r9, r10, r11
    add r10, lr, #28
.l234_13:
    cmp r0, #47
    bne .l234_23
    cmp r9, #0
    beq .l234_23
    movw r0, #4094
    mvn r1, #4096
    sub r0, r9, r0
    cmp r0, r1
    blo .l234_3
    add lr, sp, #8192
    mov r2, #0
    add r1, lr, #28
    movw r7, #334
    add r0, r1, r9
    strb r2, [r0, #2]
    movw r2, #11823
    strh r2, [r0]
    mvn r0, #99
    mov r2, #0
    svc #0
    movw r1, #61440
    movt r1, #65535
    cmp r0, r1
    bhi .l234_24
    cmp r0, #0
    bmi .l234_4
.l234_23:
    ldrb r0, [r10, r3]
    cmp r0, #0
    bne .l234_9
    b .l234_8
.l234_16:
    mov r9, #0
    b .l234_23
.l234_8:
    cmp r9, #0
    bne .l234_25
    add lr, sp, #8192
    mov r0, #47
    mov r9, #1
    strb r0, [lr, #28]
.l234_25:
    add lr, sp, #8192
    mov r4, #0
    add r0, lr, #28
    add r5, r9, #1
    strb r4, [r0, r9]
    ldr r0, [sp, #8]
    cmp r0, #0
    bne .l234_26
    mov r0, r5
    bl malloc
    cmp r0, #0
    beq .l234_6
.l234_26:
    add lr, sp, #8192
    mov r2, r5
    add r1, lr, #28
    bl memcpy
    mov r4, r0
    b .l234_6
.l234_24:
    rsb r0, r0, #0
    b .l234_5
.l234_22:
    mov r0, #40
    b .l234_5

canonicalize_file_name:
    mov r1, #0
    b realpath

__realpath_chk:
    lsrs r2, r2, #12
    beq .l236_0
    b realpath
.l236_0:
    push {r11, lr}
    bl __chk_fail

fchmodat:
    push {r7, lr}
    movw r7, #333
    svc #0
    cmn r0, #4096
    popls {r7, pc}
.l237_0:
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
.l238_0:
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
.l239_0:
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
.l241_0:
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
.l242_0:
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
.l243_0:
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
.l244_0:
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
.l245_0:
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
.l246_0:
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
    bne .l247_0
    mov r0, r4
    mov r7, #41
    mov r1, #0
    mov r2, #0
    svc #0
    cmp r0, r3
    bls .l247_1
    rsb r0, r0, #0
    b .l247_2
.l247_0:
    mov r0, r4
    movw r7, #358
    mov r2, #0
    svc #0
    mov r4, r0
    cmp r0, r3
    bls .l247_3
    rsb r0, r4, #0
.l247_2:
    movw r1, :lower16:__lasm_errno
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
.l247_4:
    mvn r4, #0
    b .l247_3
.l247_1:
    cmp r0, #0
    bmi .l247_4
    bl close
.l247_3:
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
    bls .l248_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    mvn r0, #0
.l248_0:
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
    bmi .l249_0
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
    b .l249_1
.l249_0:
    mvn r0, #0
.l249_1:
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
    mov r3, #256
    b fstatat

__fstat64_time64:
    mov r2, r1
    movw r1, :lower16:.l253_0
    movt r1, :upper16:.l253_0
    mov r3, #4096
    b fstatat
    .section .rodata
.l253_0:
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
    bmi .l254_0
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
    b .l254_1
.l254_0:
    mvn r0, #0
.l254_1:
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
    bmi .l255_0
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
    b .l255_1
.l255_0:
    mvn r3, #0
.l255_1:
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
    mov r3, #256
    b __lasm_stat32

fstat:
    mov r2, r1
    movw r1, :lower16:.l258_0
    movt r1, :upper16:.l258_0
    mov r3, #4096
    b __lasm_stat32
    .section .rodata
.l258_0:
    .zero 1
    .balign 4

__xstat:
    mvn r0, #99
    mov r3, #0
    b __lasm_stat32

__lxstat:
    mvn r0, #99
    mov r3, #256
    b __lasm_stat32

__fxstat:
    mov r0, r1
    movw r1, :lower16:.l261_0
    movt r1, :upper16:.l261_0
    mov r3, #4096
    b __lasm_stat32
    .section .rodata
.l261_0:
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
    mov r3, #256
    b fstatat64

fstat64:
    mov r2, r1
    movw r1, :lower16:.l264_0
    movt r1, :upper16:.l264_0
    mov r3, #4096
    b fstatat64
    .section .rodata
.l264_0:
    .zero 1
    .balign 4

isatty:
    push {r11, lr}
    sub sp, sp, #256
    movw r1, :lower16:.l265_0
    mov r3, sp
    movt r1, :upper16:.l265_0
    mov r2, #4096
    bl __lasm_statx
    mov r1, r0
    mov r0, #0
    cmp r1, #0
    bmi .l265_1
    ldrh r0, [sp, #28]
    and r1, r0, #61440
    mov r0, #1
    cmp r1, #8192
    beq .l265_1
    movw r0, :lower16:__lasm_errno
    mov r1, #25
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mov r0, #0
.l265_1:
    add sp, sp, #256
    pop {r11, pc}
    .section .rodata
.l265_0:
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
    bmi .l267_0
    mov r5, r0
    mov r0, #2336
    bl malloc
    cmp r0, #0
    beq .l267_1
    mov r4, r0
    mov r0, #0
    str r5, [r4]
    str r0, [r4, #4]
    str r0, [r4, #8]
    str r0, [r4, #12]
    b .l267_0
.l267_1:
    mov r0, r5
    bl close
    mov r4, #0
.l267_0:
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
    blt .l270_0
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
    bls .l270_1
    mvn r1, #0
    rsb r0, r0, #0
    str r1, [r3, #8]
    movw r1, :lower16:__lasm_errno
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
    b .l270_2
.l270_1:
    cmp r0, #1
    str r0, [r3, #8]
    blt .l270_2
    ldr r0, [r3, #4]
.l270_0:
    add r1, r3, r0
    ldrh r12, [r1, #32]
    ldr r2, [r1, #24]
    add r0, r0, r12
    add r12, r1, #16
    str r2, [r3, #12]
    str r0, [r3, #4]
.l270_2:
    mov r0, r12
    bx lr

readdir:
    push {r4, r5, r6, lr}
    mov r4, r0
    bl readdir64
    cmp r0, #0
    beq .l271_0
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
    b .l271_1
.l271_0:
    mov r4, #0
.l271_1:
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
    beq .l276_0
    mov r5, r0
    mov r10, #0
    mov r6, #0
    mov r11, #0
.l276_1:
    mov r0, r5
    bl readdir64
    cmp r0, #0
    beq .l276_2
    mov r7, r0
    cmp r4, #0
    beq .l276_3
    mov r0, r7
    blx r4
    cmp r0, #0
    beq .l276_1
.l276_3:
    cmp r6, r11
    bne .l276_4
    lsl r11, r6, #1
    cmp r6, #0
    movweq r11, #16
    mov r0, r10
    lsl r1, r11, #2
    bl realloc
    mov r10, r0
.l276_4:
    ldrh r0, [r7, #16]
    bl malloc
    ldrh r2, [r7, #16]
    mov r1, r7
    str r0, [r10, r6, lsl #2]
    bl memcpy
    add r6, r6, #1
    b .l276_1
.l276_2:
    mov r0, r5
    ldr r4, [r5]
    bl free
    mov r0, r4
    bl close
    cmp r9, #0
    beq .l276_5
    mov r0, r10
    mov r1, r6
    mov r2, #4
    mov r3, r9
    bl qsort
.l276_5:
    str r10, [r8]
    b .l276_6
.l276_0:
    mvn r6, #0
.l276_6:
    mov r0, r6
    add sp, sp, #4
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}

alphasort:
    ldr r0, [r0]
    ldr r1, [r1]
    add r0, r0, #11
    add r1, r1, #11
    b strcmp

scandir:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #4
    mov r9, r3
    mov r4, r2
    mov r8, r1
    bl opendir
    cmp r0, #0
    beq .l278_0
    mov r5, r0
    mov r10, #0
    mov r6, #0
    mov r11, #0
.l278_1:
    mov r0, r5
    bl readdir
    cmp r0, #0
    beq .l278_2
    mov r7, r0
    cmp r4, #0
    beq .l278_3
    mov r0, r7
    blx r4
    cmp r0, #0
    beq .l278_1
.l278_3:
    cmp r6, r11
    bne .l278_4
    lsl r11, r6, #1
    cmp r6, #0
    movweq r11, #16
    mov r0, r10
    lsl r1, r11, #2
    bl realloc
    mov r10, r0
.l278_4:
    mov r0, #268
    bl malloc
    mov r1, r7
    mov r2, #268
    str r0, [r10, r6, lsl #2]
    bl memcpy
    add r6, r6, #1
    b .l278_1
.l278_2:
    mov r0, r5
    ldr r4, [r5]
    bl free
    mov r0, r4
    bl close
    cmp r9, #0
    beq .l278_5
    mov r0, r10
    mov r1, r6
    mov r2, #4
    mov r3, r9
    bl qsort
.l278_5:
    str r10, [r8]
    b .l278_6
.l278_0:
    mvn r6, #0
.l278_6:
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
    bmi .l279_0
    sub r1, r1, r5
    cmp r1, #6
    blt .l279_0
    add r2, r4, r1
    mov r3, #6
    sub r1, r2, #6
.l279_1:
    ldrb r5, [r2, -r3]
    cmp r5, #88
    bne .l279_0
    subs r3, r3, #1
    bne .l279_1
    mov r0, r1
.l279_0:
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
.l280_0:
    umull r3, r4, r2, r12
    lsr r3, r4, #3
    mls r2, r3, lr, r2
    add r2, r2, #97
    strb r2, [r0, -r1]
    sub r1, r1, #1
    cmn r1, #6
    mov r2, r3
    bne .l280_0
    pop {r4, pc}

mkostemps:
    push {r4, r5, r6, r7, r11, lr}
    mov r6, r2
    mov r4, r0
    bl __lasm_unique
    cmp r0, #0
    beq .l281_0
    movw r7, :lower16:__lasm_errno
    orr r6, r6, #194
    mov r5, r0
    movt r7, :upper16:__lasm_errno
.l281_1:
    mov r0, r5
    bl __lasm_letters
    mvn r0, #99
    mov r1, r4
    mov r2, r6
    mov r3, #384
    bl __lasm_openat
    cmn r0, #1
    bgt .l281_2
    ldr r1, [r7]
    cmp r1, #17
    beq .l281_1
.l281_2:
    pop {r4, r5, r6, r7, r11, pc}
.l281_0:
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
    beq .l286_0
    movw r6, :lower16:__lasm_errno
    mov r5, r0
    movt r6, :upper16:__lasm_errno
    movw r7, #323
.l286_1:
    mov r0, r5
    bl __lasm_letters
    mvn r0, #99
    mov r1, r4
    mov r2, #448
    svc #0
    cmn r0, #4096
    bls .l286_2
    rsb r0, r0, #0
    str r0, [r6]
    b .l286_3
.l286_2:
    cmp r0, #0
    beq .l286_4
    ldr r0, [r6]
.l286_3:
    cmp r0, #17
    beq .l286_1
    mov r6, #0
    b .l286_5
.l286_0:
    movw r0, :lower16:__lasm_errno
    mov r1, #22
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    b .l286_5
.l286_4:
    mov r6, r4
.l286_5:
    mov r0, r6
    pop {r4, r5, r6, r7, r11, pc}

tmpnam:
    push {r4, r5, r6, r7, r11, lr}
    movw r4, :lower16:__lasm_temporary
    cmp r0, #0
    movt r4, :upper16:__lasm_temporary
    movw r6, :lower16:.l287_0
    movne r4, r0
    add r5, r4, #9
    movt r6, :upper16:.l287_0
    movw r7, #334
.l287_1:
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
    bhi .l287_2
    cmp r0, #0
    beq .l287_1
    b .l287_3
.l287_2:
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
.l287_3:
    mov r0, r4
    pop {r4, r5, r6, r7, r11, pc}
    .section .rodata
    .balign 8
.l287_0:
    .asciz "/tmp/fileXXXXXX"
    .balign 4

tmpfile:
    push {r4, r5, r11, lr}
    sub sp, sp, #16
    movw r12, :lower16:.l288_0
    mov r0, sp
    movt r12, :upper16:.l288_0
    mov r2, r0
    ldm r12, {r1, r3, r4, r5}
    stm r2, {r1, r3, r4, r5}
    mov r1, #0
    mov r2, #0
    mov r4, #0
    bl mkostemps
    cmp r0, #0
    bmi .l288_1
    mov r5, r0
    mov r0, sp
    bl unlink
    movw r1, :lower16:.l288_2
    mov r0, r5
    movt r1, :upper16:.l288_2
    bl fdopen
    mov r4, r0
.l288_1:
    mov r0, r4
    add sp, sp, #16
    pop {r4, r5, r11, pc}
    .section .rodata
    .balign 8
.l288_0:
    .asciz "/tmp/fileXXXXXX"
.l288_2:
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

popen:
    mov r3, #0
    mov r12, #0
.l292_0:
    ldrb r0, [r1]
    mov r2, r3
    cmp r0, #113
    ble .l292_1
    mov r3, #1
    cmp r0, #114
    beq .l292_2
    cmp r0, #119
    bne .l292_3
    mov r12, #1
    b .l292_4
.l292_1:
    cmp r0, #101
    bne .l292_5
.l292_4:
    mov r3, r2
    b .l292_2
.l292_5:
    cmp r0, #0
    beq .l292_6
.l292_3:
    mov r3, #1
    mov r12, #1
.l292_2:
    add r1, r1, #1
    b .l292_0
.l292_6:
    movw r1, :lower16:__lasm_errno
    mov r0, #2
    cmp r2, r12
    movt r1, :upper16:__lasm_errno
    movweq r0, #22
    str r0, [r1]
    mov r0, #0
    bx lr

pclose:
    b fclose

system:
    movw r1, :lower16:__lasm_errno
    cmp r0, #0
    movwne r0, #32512
    movt r1, :upper16:__lasm_errno
    mov r2, #2
    str r2, [r1]
    bx lr

fork:
    movw r0, :lower16:__lasm_errno
    mov r1, #38
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mvn r0, #0
    bx lr

vfork:
    movw r0, :lower16:__lasm_errno
    mov r1, #38
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mvn r0, #0
    bx lr

wait:
    movw r0, :lower16:__lasm_errno
    mov r1, #10
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mvn r0, #0
    bx lr

waitpid:
    movw r0, :lower16:__lasm_errno
    mov r1, #10
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mvn r0, #0
    bx lr

execve:
    push {r4, lr}
    mov r1, #1
    mov r4, r0
    bl access
    cmp r0, #0
    bmi .l299_0
    mov r0, r4
    bl opendir
    cmp r0, #0
    beq .l299_1
    bl closedir
    mov r0, #13
    b .l299_2
.l299_1:
    mov r0, #8
.l299_2:
    movw r1, :lower16:__lasm_errno
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
.l299_0:
    mvn r0, #0
    pop {r4, pc}

execv:
    push {r11, lr}
    bl execve
    mvn r0, #0
    pop {r11, pc}

__lasm_search:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #12
    sub sp, sp, #4096
    mov r4, r1
    mov r11, r0
    bl strlen
    cmp r0, #0
    beq .l301_0
    mov r6, r0
    ldrb r0, [r11]
    str r4, [sp, #8]
    cmp r0, #0
    beq .l301_1
    add r2, r11, #1
    mov r1, #0
.l301_2:
    ldrb r3, [r2], #1
    cmp r0, #47
    orreq r1, r1, #1
    cmp r3, #0
    mov r0, r3
    bne .l301_2
    cmp r1, #0
    beq .l301_1
    movw r0, :lower16:.l301_3
    mov r10, #0
    movt r0, :upper16:.l301_3
    b .l301_4
.l301_1:
    movw r0, :lower16:.l301_5
    movt r0, :upper16:.l301_5
    bl getenv
    mov r10, #1
.l301_4:
    movw r5, :lower16:.l301_6
    movw r1, #4095
    sub r4, r6, r1
    movt r5, :upper16:.l301_6
    cmp r0, #0
    add r6, r6, #1
    add r7, sp, #12
    movne r5, r0
    mov r8, #0
    mvn r9, #4096
.l301_7:
    add r5, r5, #1
    mov r0, #0
    b .l301_8
.l301_9:
    lsrs r2, r0, #12
    add r5, r5, #1
    strbeq r1, [r7, r0]
    addeq r0, r0, #1
.l301_8:
    ldrb r1, [r5, #-1]
    cmp r1, #0
    cmpne r1, #58
    bne .l301_9
    add r1, r4, r0
    cmp r1, r9
    blo .l301_10
    cmp r0, #0
    beq .l301_11
    mov r1, #47
    strb r1, [r7, r0]
    add r0, r0, #1
    b .l301_12
.l301_11:
    mov r0, #0
.l301_12:
    add r0, r7, r0
    mov r1, r11
    mov r2, r6
    bl memcpy
    mov r0, r7
    bl execve
    movw r0, :lower16:__lasm_errno
    movt r0, :upper16:__lasm_errno
    ldr r0, [r0]
    cmp r0, #8
    beq .l301_13
    cmp r10, #0
    beq .l301_14
    cmp r0, #13
    ldrb r1, [r5, #-1]
    orreq r8, r8, #1
    cmp r1, #0
    bne .l301_7
    mov r0, #13
    cmp r8, #0
    movweq r0, #2
    b .l301_15
.l301_0:
    mov r0, #2
    b .l301_15
.l301_10:
    mov r0, #36
    b .l301_15
.l301_13:
    ldr r1, [sp, #8]
    mov r0, #2
    cmp r1, #0
    movweq r0, #8
.l301_15:
    movw r1, :lower16:__lasm_errno
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
.l301_14:
    mvn r0, #0
    add sp, sp, #12
    add sp, sp, #4096
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
    .section .rodata
.l301_3:
    .zero 1
.l301_5:
    .asciz "PATH"
.l301_6:
    .asciz "/bin:/usr/bin"
    .balign 4

execvpe:
    push {r11, lr}
    mov r1, #1
    bl __lasm_search
    mvn r0, #0
    pop {r11, pc}

execvp:
    push {r11, lr}
    mov r1, #1
    bl __lasm_search
    mvn r0, #0
    pop {r11, pc}

execl:
    push {r11, lr}
    bl execve
    mvn r0, #0
    pop {r11, pc}

execlp:
    push {r11, lr}
    mov r1, #1
    bl __lasm_search
    mvn r0, #0
    pop {r11, pc}

execle:
    push {r11, lr}
    bl execve
    mvn r0, #0
    pop {r11, pc}

posix_spawn:
    push {r11, lr}
    mov r0, r1
    bl execve
    movw r0, :lower16:__lasm_errno
    movt r0, :upper16:__lasm_errno
    ldr r0, [r0]
    pop {r11, pc}

posix_spawnp:
    push {r11, lr}
    mov r0, r1
    mov r1, #0
    bl __lasm_search
    movw r0, :lower16:__lasm_errno
    movt r0, :upper16:__lasm_errno
    ldr r0, [r0]
    pop {r11, pc}

__lasm_fives:
    push {r4, r5, r6, r7, r11, lr}
    cmp r1, #13
    blt .l309_0
    movw lr, #29589
    movt lr, #18626
.l309_1:
    mov r12, r1
    ldr r1, [r0]
    cmp r1, #1
    blt .l309_2
    mov r3, #0
    mov r2, #0
    mov r5, #0
.l309_3:
    add r6, r0, r2, lsl #2
    mov r4, r3
    add r2, r2, #1
    ldr r7, [r6, #4]
    cmp r1, r2
    umlal r5, r4, r7, lr
    str r5, [r6, #4]
    mov r5, r4
    bne .l309_3
    cmp r4, #0
    movne r3, r0
    addne r2, r1, #1
    strne r2, [r3], r1, lsl #2
    strne r4, [r3, #4]
.l309_2:
    sub r1, r12, #13
    cmp r12, #25
    bgt .l309_1
.l309_0:
    mov r2, #1
    cmp r1, #0
    beq .l309_4
.l309_5:
    add r2, r2, r2, lsl #2
    subs r1, r1, #1
    bne .l309_5
.l309_4:
    ldr r12, [r0]
    cmp r12, #1
    blt .l309_6
    mov lr, #0
    mov r1, #0
    mov r4, #0
.l309_7:
    add r5, r0, r1, lsl #2
    mov r3, lr
    add r1, r1, #1
    ldr r6, [r5, #4]
    cmp r12, r1
    umlal r4, r3, r6, r2
    str r4, [r5, #4]
    mov r4, r3
    bne .l309_7
    cmp r3, #0
    addne r1, r12, #1
    strne r1, [r0], r12, lsl #2
    strne r3, [r0, #4]
.l309_6:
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
    bmi .l310_0
    bic r2, r2, #31
    add r4, r0, r12, lsl #2
    sub lr, r1, r2
    add r2, r0, r3, lsl #2
    add r2, r2, #4
    add r9, r4, #4
    rsb r8, lr, #32
.l310_1:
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
    bgt .l310_1
.l310_0:
    cmp r1, #32
    blt .l310_2
    add r1, r0, #4
    mov r2, #0
    mov r3, r12
.l310_3:
    str r2, [r1], #4
    subs r3, r3, #1
    bne .l310_3
.l310_2:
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
    sub sp, sp, #60
    mov r8, r0
    ldr r0, [r0]
    mov r9, r1
    ldr r1, [r1]
    mov r7, r2
    mov r10, r3
    lsl r2, r0, #2
    ldr r2, [r2, r8]
    lsl r3, r1, #2
    ldr r3, [r3, r9]
    clz r2, r2
    rsb r0, r2, r0, lsl #5
    clz r2, r3
    sub r1, r2, r1, lsl #5
    add r4, r1, r0
    cmn r4, #1
    ble .l311_0
    mov r0, r9
    mov r1, r4
    b .l311_1
.l311_0:
    rsb r1, r4, #0
    mov r0, r8
.l311_1:
    bl __lasm_raise
    ldr r6, [r9]
    add r3, r4, r7
    ldr r0, [r8]
    mov r1, #0
    ldr r11, [sp, #96]
    cmp r0, r6
    movgt r6, r0
.l311_2:
    add r2, r0, #1
    add r0, r8, r0, lsl #2
    str r2, [r8]
    str r1, [r0, #4]
    ldr r0, [r8]
    cmp r0, r6
    ble .l311_2
    ldr r0, [r9]
    str r3, [sp, #16]
    cmp r0, r6
    bgt .l311_3
    mov r1, #0
.l311_4:
    add r2, r0, #1
    add r0, r9, r0, lsl #2
    str r2, [r9]
    str r1, [r0, #4]
    ldr r0, [r9]
    cmp r0, r6
    ble .l311_4
.l311_3:
    add r1, r6, #1
    str r1, [sp, #48]
    cmp r1, #1
    mov r0, r1
    movge r0, #1
    sub r0, r0, #1
    str r0, [sp, #12]
.l311_5:
    cmp r1, #1
    ble .l311_6
    ldr r0, [r9, r1, lsl #2]
    ldr r3, [r8, r1, lsl #2]
    sub r1, r1, #1
    cmp r3, r0
    beq .l311_5
    b .l311_7
.l311_6:
    ldr r1, [sp, #12]
    add r0, r9, r1, lsl #2
    add r1, r8, r1, lsl #2
    ldr r0, [r0, #4]
    ldr r3, [r1, #4]
.l311_7:
    cmp r6, #0
    str r6, [sp, #44]
    bmi .l311_8
    ldr r2, [sp, #48]
    add r7, r9, #4
    add r4, r8, #4
    mov r12, #0
    mov r1, #0
    mov lr, #0
.l311_9:
    ldr r6, [r4]
    cmp r3, r0
    blo .l311_10
    ldr r5, [r7]
    adds r5, lr, r5
    adc lr, r12, #0
    subs r6, r6, r5
    rsc r5, lr, #0
    lsr lr, r5, #31
.l311_10:
    orr r1, r1, r6, lsl #1
    str r1, [r4], #4
    add r7, r7, #4
    subs r2, r2, #1
    lsr r1, r6, #31
    bne .l311_9
.l311_8:
    cmp r3, r0
    bhs .l311_11
    ldr r1, [sp, #48]
    ldr r2, [sp, #44]
.l311_12:
    cmp r1, #1
    ble .l311_13
    ldr r0, [r9, r1, lsl #2]
    ldr r3, [r8, r1, lsl #2]
    sub r1, r1, #1
    cmp r3, r0
    beq .l311_12
    b .l311_14
.l311_11:
    ldr r2, [sp, #16]
    b .l311_15
.l311_13:
    ldr r1, [sp, #12]
    add r0, r9, r1, lsl #2
    add r1, r8, r1, lsl #2
    ldr r0, [r0, #4]
    ldr r3, [r1, #4]
.l311_14:
    cmp r2, #0
    bmi .l311_16
    ldr r2, [sp, #48]
    add r7, r9, #4
    add r4, r8, #4
    mov r12, #0
    mov r1, #0
    mov lr, #0
.l311_17:
    ldr r6, [r4]
    cmp r3, r0
    blo .l311_18
    ldr r5, [r7]
    adds r5, lr, r5
    adc lr, r12, #0
    subs r6, r6, r5
    rsc r5, lr, #0
    lsr lr, r5, #31
.l311_18:
    orr r1, r1, r6, lsl #1
    str r1, [r4], #4
    add r7, r7, #4
    subs r2, r2, #1
    lsr r1, r6, #31
    bne .l311_17
.l311_16:
    ldr r2, [sp, #16]
    sub r2, r2, #1
.l311_15:
    mov r0, #0
    mov r4, r10
    str r0, [r11]
    str r0, [r11, #4]
    str r0, [r11, #8]
    str r0, [r11, #12]
    ldr r3, [r4, #4]!
    ldr r7, [r10]
    subs r1, r2, r3
    addlt r7, r7, r1
    str r7, [sp, #40]
    cmp r7, #0
    bmi .l311_19
    str r4, [sp]
    str r2, [sp, #16]
    stmib sp, {r3, r10}
    beq .l311_20
    ldr r0, [sp, #12]
    add r1, r9, #4
    str r1, [sp, #32]
    mov r10, #0
    ldr lr, [sp, #44]
    add r1, r1, r0, lsl #2
    str r1, [sp, #24]
    add r1, r8, #4
    str r1, [sp, #28]
    add r0, r1, r0, lsl #2
    str r0, [sp, #20]
    mov r1, #1
    mov r0, #0
.l311_21:
    ldm r11, {r2, r3, r7}
    lsl r5, r3, #1
    ldr r6, [r11, #12]
    orr r1, r1, r2, lsl #1
    orr r5, r5, r2, lsr #31
    stm r11, {r1, r5}
    lsl r6, r6, #1
    ldr r1, [sp, #48]
    orr r6, r6, r7, lsr #31
    lsl r7, r7, #1
    orr r3, r7, r3, lsr #31
    str r3, [r11, #8]
    str r6, [r11, #12]
.l311_22:
    cmp r1, #1
    ble .l311_23
    ldr r3, [r9, r1, lsl #2]
    ldr r12, [r8, r1, lsl #2]
    sub r1, r1, #1
    cmp r12, r3
    beq .l311_22
    b .l311_24
.l311_23:
    ldr r1, [sp, #24]
    ldr r3, [r1]
    ldr r1, [sp, #20]
    ldr r12, [r1]
.l311_24:
    cmp r12, r3
    mov r1, #0
    movwhs r1, #1
    mov r4, r11
    cmp lr, #0
    str r1, [sp, #36]
    bmi .l311_25
    ldr r11, [sp, #32]
    mov r7, #0
    ldr lr, [sp, #28]
    mov r1, #0
    ldr r2, [sp, #48]
.l311_26:
    ldr r6, [lr]
    cmp r12, r3
    blo .l311_27
    ldr r5, [r11]
    adds r1, r1, r5
    adc r5, r10, #0
    subs r6, r6, r1
    rsc r1, r5, #0
    lsr r1, r1, #31
.l311_27:
    orr r5, r7, r6, lsl #1
    str r5, [lr], #4
    add r11, r11, #4
    subs r2, r2, #1
    lsr r7, r6, #31
    bne .l311_26
.l311_25:
    ldr r2, [sp, #40]
    cmp r12, r3
    ldr lr, [sp, #44]
    mov r1, #0
    add r0, r0, #1
    movwhs r1, #1
    cmp r0, r2
    mov r11, r4
    blt .l311_21
    b .l311_28
.l311_19:
    movw r1, :lower16:__lasm_errno
    mov r2, #34
    movt r1, :upper16:__lasm_errno
    str r2, [r1]
    mov r1, #8388608
    str r1, [sp, #56]
    str r1, [sp, #52]
    vldr s0, [sp, #56]
    vldr s2, [sp, #52]
    ldr r1, [sp, #100]
    vmul.f32 s0, s0, s2
    cmp r1, #0
    movwgt r0, #1
    vstr s0, [sp, #56]
    str r0, [r11]
    b .l311_29
.l311_20:
    ldr lr, [sp, #44]
    mov r0, #1
    str r0, [sp, #36]
.l311_28:
    ldr r0, [sp, #48]
.l311_30:
    cmp r0, #1
    ble .l311_31
    ldr r4, [r9, r0, lsl #2]
    ldr r3, [r8, r0, lsl #2]
    sub r0, r0, #1
    cmp r3, r4
    beq .l311_30
    b .l311_32
.l311_31:
    ldr r1, [sp, #12]
    add r0, r9, r1, lsl #2
    ldr r4, [r0, #4]
    add r0, r8, r1, lsl #2
    ldr r3, [r0, #4]
.l311_32:
    cmp r3, r4
    mov r10, #0
    movwhs r10, #1
    mov r12, #0
    cmp lr, #0
    bmi .l311_33
    add r7, lr, #1
    add r6, r9, #4
    add r2, r8, #4
    mov r1, #0
    mov lr, #0
.l311_34:
    ldr r0, [r2]
    cmp r3, r4
    blo .l311_35
    ldr r5, [r6]
    adds r5, lr, r5
    adc lr, r12, #0
    subs r0, r0, r5
    rsc r5, lr, #0
    lsr lr, r5, #31
.l311_35:
    orr r1, r1, r0, lsl #1
    str r1, [r2], #4
    add r6, r6, #4
    subs r7, r7, #1
    lsr r1, r0, #31
    bne .l311_34
    ldr r1, [sp, #44]
    ldr lr, [sp, #4]
    cmp r1, #0
    bmi .l311_36
    mov r10, #0
    cmp r3, r4
    add r0, r8, #4
    add r1, r1, #1
    movwhs r10, #1
.l311_37:
    ldr r2, [r0], #4
    subs r1, r1, #1
    orr r10, r2, r10
    bne .l311_37
    cmp r10, #0
    movwne r10, #1
    b .l311_36
.l311_33:
    ldr lr, [sp, #4]
.l311_36:
    ldr r1, [sp, #36]
    orrs r2, r1, r10
    beq .l311_38
    movw r0, #8
    movt r0, #16256
    str r0, [sp, #56]
    str r0, [sp, #52]
    vldr s0, [sp, #56]
    vldr s2, [sp, #52]
    vmul.f32 s0, s0, s2
    vstr s0, [sp, #56]
.l311_38:
    ldr r12, [sp, #100]
    ldr r3, [sp, #16]
    cmp r12, #0
    beq .l311_39
    mov r0, #0
    movwgt r0, #1
    tst r0, r2
    bne .l311_40
    b .l311_41
.l311_39:
    cmp r1, #0
    beq .l311_41
    cmp r10, #0
    ldrbeq r0, [r11]
    tsteq r0, #1
    beq .l311_41
.l311_40:
    mov r0, #0
.l311_42:
    ldr r1, [r11, -r0, lsl #2]
    adds r1, r1, #1
    str r1, [r11, -r0, lsl #2]
    bne .l311_41
    sub r1, r0, #1
    cmn r0, #3
    mov r0, r1
    bne .l311_42
.l311_41:
    mov r0, #0
    cmp r3, lr
    movwge r0, #1
    eor r1, r2, #1
    orrs r0, r0, r1
    movw r1, :lower16:__lasm_errno
    movt r1, :upper16:__lasm_errno
    bne .l311_43
    mov r0, #34
    str r0, [r1]
    mov r0, #8388608
    str r0, [sp, #56]
    str r0, [sp, #52]
    vldr s0, [sp, #56]
    vldr s2, [sp, #52]
    vmul.f32 s0, s0, s2
    vstr s0, [sp, #56]
.l311_43:
    ldr r5, [sp, #8]
    mov r7, #1
    ldr r2, [r5]
    mov r4, r5
    ldr r6, [r4, #8]!
    asr r0, r2, #31
    add r0, r2, r0, lsr #27
    and r2, r2, #31
    asr r0, r0, #5
    ldr r3, [r11, r0, lsl #2]
    ldr r0, [sp, #16]
    and r2, r7, r3, lsr r2
    add r2, r2, r0
    cmp r2, r6
    ble .l311_44
    mov r2, #34
    mvn r0, #-2147483648
    str r2, [r1]
    mov r1, #2130706432
    str r1, [sp, #56]
    cmn r12, #1
    str r1, [sp, #52]
    vldr s0, [sp, #56]
    vldr s2, [sp, #52]
    vmul.f32 s0, s0, s2
    vstr s0, [sp, #56]
    bgt .l311_45
    mov r1, #0
    mvn r2, #0
    mov r3, #0
.l311_46:
    ldr r7, [r5]
    add r7, r3, r7
    sub r3, r3, #32
    cmp r7, #31
    mvn r6, r2, lsl r7
    mvngt r6, #0
    cmp r7, #0
    movle r6, r1
    cmn r3, #128
    str r6, [r11], #4
    bne .l311_46
.l311_29:
    ldr r0, [r4]
    b .l311_45
.l311_44:
    ldr r4, [sp]
    cmp r0, lr
    ldrlt r0, [r4]
.l311_45:
    add sp, sp, #60
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}

__lasm_next_is:
    ldrb r3, [r2]
    cmp r3, #0
    moveq r0, #0
    bxeq lr
.l312_0:
    push {r4, lr}
    add lr, r2, #1
    mov r12, r0
    mov r0, #0
.l312_1:
    add r4, r12, r0
    mov r2, #0
    cmp r4, r1
    ldrblo r2, [r4]
    cmp r2, r3
    bne .l312_2
    ldrb r3, [lr, r0]
    add r0, r0, #1
    cmp r3, #0
    bne .l312_1
    pop {r4, pc}
.l312_2:
    mov r0, #0
    pop {r4, pc}

__lasm_read:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #876
    mov r10, r0
    movw r0, :lower16:__lasm_rules
    movt r0, :upper16:__lasm_rules
    mov lr, r1
    ldr r0, [r0, #4]
    cmp r0, #0
    beq .l313_0
    ldr r1, [r0, #8]
    add r0, r0, r1
    b .l313_1
.l313_0:
    movw r0, :lower16:.l313_2
    movt r0, :upper16:.l313_2
.l313_1:
    mov r8, #0
    cmp r10, lr
    str r0, [sp, #56]
    str r10, [r3, #28]
    str r8, [r3]
    bhs .l313_3
    ldrb r0, [r10]
    sub r0, r0, #45
    clz r0, r0
    lsr r8, r0, #5
    str r8, [r3, #4]
    ldrb r0, [r10]
    cmp r0, #43
    cmpne r0, #45
    addeq r10, r10, #1
    b .l313_4
.l313_3:
    str r8, [r3, #4]
.l313_4:
    movw r7, :lower16:.l313_5
    subs r0, lr, r10
    mov r1, #0
    mov r4, #105
    movlo r0, r1
    movt r7, :upper16:.l313_5
.l313_6:
    cmp r0, r1
    beq .l313_7
    ldrb r6, [r10, r1]
    sub r5, r6, #65
    cmp r5, #26
    addlo r6, r6, #32
    cmp r6, r4
    bne .l313_8
    add r6, r7, r1
    add r1, r1, #1
    cmp r1, #8
    ldrb r4, [r6, #1]
    bne .l313_6
    mov r0, #2
    str r0, [r3]
    mov r0, #8
    b .l313_9
.l313_7:
    mov r1, r0
.l313_8:
    cmp r1, #2
    bls .l313_10
    mov r0, #2
    cmp r1, #8
    str r0, [r3]
    mov r0, #3
    moveq r0, #8
.l313_9:
    add r0, r10, r0
    str r0, [r3, #28]
.l313_11:
    add sp, sp, #876
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l313_10:
    movw r12, :lower16:.l313_12
    mov r1, #0
    mov r4, #110
    movt r12, :upper16:.l313_12
.l313_13:
    cmp r0, r1
    beq .l313_14
    ldrb r6, [r10, r1]
    sub r5, r6, #65
    cmp r5, #26
    addlo r6, r6, #32
    cmp r6, r4
    bne .l313_15
    add r6, r12, r1
    add r1, r1, #1
    cmp r1, #3
    ldrb r4, [r6, #1]
    bne .l313_13
    b .l313_16
.l313_15:
    mov r0, r1
.l313_14:
    cmp r0, #3
    bne .l313_17
.l313_16:
    mov r0, #3
    mov r1, #0
    str r0, [r3]
    add r0, r10, #3
    cmp r0, lr
    str r0, [r3, #28]
    str r1, [r3, #12]
    str r1, [r3, #16]
    bhs .l313_11
    ldrb r0, [r0]
    cmp r0, #40
    bne .l313_11
    add r8, r10, #4
    cmp r8, lr
    bhs .l313_11
    sub r1, r10, lr
    mov r2, #1
    mov r0, #3
.l313_18:
    add r9, r10, r0
    ldrb r5, [r9, #1]
    cmp r5, #95
    beq .l313_19
    sub r6, r5, #48
    cmp r6, #10
    blo .l313_19
    sub r6, r5, #65
    mov r4, r5
    cmp r6, #26
    addlo r4, r4, #32
    sub r6, r4, #97
    cmp r6, #25
    bhi .l313_20
.l313_19:
    add r2, r9, #2
    add r0, r0, #1
    cmp r2, lr
    mov r2, #0
    add r6, r1, r0
    movwlo r2, #1
    cmn r6, #1
    bne .l313_18
    b .l313_11
.l313_17:
    cmp r10, lr
    str r2, [sp, #20]
    str lr, [sp, #40]
    str r3, [sp, #24]
    str r8, [sp, #16]
    bhs .l313_21
    ldrb r0, [r10]
    cmp r0, #48
    bne .l313_21
    add r1, r10, #1
    mov r0, #0
    cmp r1, lr
    mov r2, #0
    ldrblo r0, [r1]
    mov r3, #0
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
    cmp r0, #120
    bne .l313_22
    ldr r2, [sp, #56]
    add r9, r10, #2
    cmp r9, lr
    mov r1, #0
    ldrblo r1, [r9]
    mov r0, #0
    ldrb r4, [r2]
    cmp r1, r4
    bne .l313_23
    ldr r2, [sp, #56]
    mov r0, r9
    mov r1, lr
    bl __lasm_next_is
    ldr lr, [sp, #40]
    mov r3, #0
.l313_23:
    add r1, r9, r0
    mov r0, #0
    cmp r1, lr
    bhs .l313_24
    cmp r9, lr
    mov r1, #0
    ldrblo r1, [r9]
    cmp r1, r4
    bne .l313_25
    ldr r2, [sp, #56]
    mov r0, r9
    mov r1, lr
    bl __lasm_next_is
    ldr lr, [sp, #40]
    mov r3, #0
.l313_25:
    ldrb r0, [r9, r0]
    sub r1, r0, #48
    cmp r1, #10
    blo .l313_26
.l313_24:
    sub r1, r0, #65
    cmp r1, #26
    mvn r1, #0
    addlo r0, r0, #32
    sub r2, r0, #97
    cmp r2, #6
    sublo r1, r0, #87
.l313_26:
    mov r0, #2
    bic r0, r0, r1, lsr #30
    add r10, r10, r0
    mvn r0, r1
    lsr r2, r0, #31
    b .l313_22
.l313_21:
    mov r2, #0
    mov r3, #0
.l313_22:
    mov r0, #268435456
    cmp r2, #0
    movweq r0, #51712
    str r2, [sp, #44]
    movteq r0, #15258
    mov r8, #1
    str r0, [sp, #32]
    mov r0, #16
    movweq r0, #10
    mov r11, #0
    str r0, [sp, #36]
    add r0, sp, #464
    add r0, r0, #4
    str r0, [sp, #28]
    ldr r0, [sp, #56]
    mov r9, #0
    mov r7, #0
    mov r2, #0
    str r3, [sp, #464]
    ldrb r6, [r0]
    mov r0, #0
    str r0, [sp, #52]
    str r6, [sp, #48]
.l313_27:
    mov r5, #0
    cmp r10, lr
    ldrblo r5, [r10]
    cmp r5, r6
    cmpeq r7, #0
    beq .l313_28
.l313_29:
    sub r1, r5, #48
    cmp r1, #10
    blo .l313_30
    ldr r0, [sp, #44]
    cmp r0, #0
    beq .l313_31
    sub r0, r5, #65
    cmp r0, #26
    addlo r5, r5, #32
    sub r0, r5, #97
    cmp r0, #5
    bhi .l313_31
    sub r1, r5, #87
.l313_30:
    orrs r0, r1, r9
    add r9, r9, #1
    movne r0, r9
    cmp r0, #780
    ble .l313_32
    ldr r0, [sp, #52]
    orr r0, r1, r0
    str r0, [sp, #52]
    clz r0, r7
    lsr r0, r0, #5
    add r3, r3, r0
    b .l313_33
.l313_32:
    ldr r2, [sp, #36]
    sub r3, r3, r7
    ldr r4, [sp, #32]
    mul r8, r8, r2
    mla r11, r11, r2, r1
    cmp r8, r4
    bne .l313_34
    ldr r12, [sp, #464]
    cmp r12, #1
    blt .l313_35
    ldr r6, [sp, #28]
    mov r8, r3
    mov r5, #0
    mov r3, r12
.l313_36:
    ldr r1, [r6]
    mov r2, r5
    subs r3, r3, #1
    umlal r11, r2, r1, r4
    str r11, [r6], #4
    mov r11, r2
    bne .l313_36
    mov r11, r2
    mov r3, r8
    ldr r6, [sp, #48]
    b .l313_37
.l313_28:
    ldr r0, [sp, #56]
    ldrb r0, [r0, #1]
    cmp r0, #0
    mov r0, #1
    beq .l313_38
    mov r0, r10
    mov r4, r10
    mov r10, r7
    mov r7, r2
    ldr r2, [sp, #56]
    mov r1, lr
    mov r6, r3
    bl __lasm_next_is
    mov r3, r6
    ldr r6, [sp, #48]
    ldr lr, [sp, #40]
    mov r2, r7
    mov r7, r10
    mov r10, r4
    cmp r0, #0
    beq .l313_29
.l313_38:
    add r0, r0, r10
    mov r7, #1
    sub r10, r0, #1
    b .l313_39
.l313_34:
    mov r2, #1
    mov r9, r0
    b .l313_39
.l313_35:
    mov r5, #0
.l313_37:
    orrs r2, r11, r5
    mov r8, #1
    addne r1, r12, #1
    strne r1, [sp, #464]
    addne r1, sp, #464
    mov r9, r0
    addne r1, r1, r12, lsl #2
    strne r11, [r1, #4]
    mov r11, #0
.l313_33:
    mov r2, #1
.l313_39:
    add r10, r10, #1
    b .l313_27
.l313_31:
    ldr r5, [sp, #24]
    cmp r2, #0
    beq .l313_11
    cmp r8, #1
    beq .l313_40
    ldr r0, [sp, #464]
    cmp r0, #1
    blt .l313_41
    add r1, sp, #464
    mov r4, r3
    add r2, r1, #4
    mov r7, r5
    mov r6, #0
    mov r3, r0
.l313_42:
    ldr r5, [r2]
    mov r1, r6
    subs r3, r3, #1
    umlal r11, r1, r5, r8
    str r11, [r2], #4
    mov r11, r1
    bne .l313_42
    mov r11, r1
    mov r3, r4
    mov r5, r7
    b .l313_43
.l313_41:
    mov r6, #0
.l313_43:
    orrs r1, r11, r6
    addne r1, r0, #1
    strne r1, [sp, #464]
    addne r1, sp, #464
    addne r0, r1, r0, lsl #2
    strne r11, [r0, #4]
.l313_40:
    ldr r0, [sp, #52]
    cmp r0, #0
    beq .l313_44
    ldr r6, [sp, #464]
    ldr r12, [sp, #20]
    cmp r6, #1
    blt .l313_45
    add r0, sp, #464
    ldr r7, [sp, #36]
    add r1, r0, #4
    mov r8, r5
    mov r11, r3
    mov r5, #0
    mov r3, #1
    mov r0, r6
.l313_46:
    ldr r4, [r1]
    mov r2, r5
    subs r0, r0, #1
    umlal r3, r2, r4, r7
    str r3, [r1], #4
    mov r3, r2
    bne .l313_46
    cmp r2, #0
    mov r3, r11
    mov r5, r8
    bne .l313_47
    b .l313_48
.l313_44:
    ldr r12, [sp, #20]
    b .l313_49
.l313_45:
    mov r2, #1
.l313_47:
    add r0, r6, #1
    str r0, [sp, #464]
    add r0, sp, #464
    add r0, r0, r6, lsl #2
    str r2, [r0, #4]
.l313_48:
    sub r3, r3, #1
.l313_49:
    str r10, [r5, #28]
    cmp r10, lr
    mov r1, #0
    mov r11, r3
    ldrblo r1, [r10]
    mov r0, #0
    ldr r3, [sp, #44]
    sub r2, r1, #65
    cmp r2, #26
    mov r2, #112
    addlo r1, r1, #32
    cmp r3, #0
    movweq r2, #101
    cmp r1, r2
    bne .l313_50
    add r1, r10, #1
    cmp r1, lr
    bhs .l313_51
    ldrb r3, [r1]
    cmp r3, #45
    beq .l313_52
    cmp r3, #43
    mov r2, #0
    bne .l313_53
.l313_52:
    sub r2, r3, #45
    add r1, r10, #2
    clz r2, r2
    lsr r2, r2, #5
    b .l313_53
.l313_51:
    mov r2, #0
.l313_53:
    cmp r1, lr
    bhs .l313_54
    ldrb r7, [r1]
    mov r8, r5
    sub r3, r7, #58
    cmn r3, #10
    blo .l313_55
    movw r5, #57600
    mvn r0, r1
    add r6, r0, lr
    mov r0, #0
    movt r5, #1525
.l313_56:
    add r4, r0, r0, lsl #2
    cmp r0, r5
    add r7, r7, r4, lsl #1
    sublt r0, r7, #48
    cmp r6, #0
    beq .l313_57
    add r1, r1, #1
    sub r6, r6, #1
    ldrb r7, [r1]
    sub r4, r7, #48
    cmp r4, #9
    bls .l313_56
.l313_55:
    cmn r3, #10
    mov r5, r8
    strhs r1, [r5, #28]
    b .l313_54
.l313_20:
    subs r1, r5, #41
    mvn r2, r2
    movwne r1, #1
    orr r1, r2, r1
    tst r1, #1
    bne .l313_11
    mov r5, #10
    cmp r0, #4
    str r3, [sp, #24]
    blo .l313_58
    ldrb r1, [r8]
    cmp r1, #48
    bne .l313_58
    mov r1, #0
    cmp r0, #4
    ldrbne r1, [r10, #5]
    mov r5, #8
    sub r2, r1, #65
    cmp r2, #26
    mov r2, #1
    addlo r1, r1, #32
    cmp r1, #120
    movweq r2, #2
    movweq r5, #16
    cmp r1, #120
    add r8, r8, r2
    subeq r0, r0, r2
    cmpeq r0, #3
    beq .l313_59
.l313_58:
    add r4, r9, #1
    mov r10, #0
    cmp r8, r4
    mov r3, #0
    bhs .l313_60
    mov r11, #0
    mov r6, #0
    mov r7, #0
.l313_61:
    ldrb r0, [r8]
    sub r10, r0, #48
    cmp r10, #10
    blo .l313_62
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
    sub r1, r0, #97
    cmp r1, #5
    bhi .l313_59
    sub r10, r0, #87
.l313_62:
    cmp r10, r5
    bhs .l313_59
    mvn r0, r10
    mvn r1, #0
    mov r2, r5
    mov r3, #0
    bl __aeabi_uldivmod
    mul r3, r7, r5
    subs r0, r0, r6
    sbcs r0, r1, r7
    umlal r10, r3, r6, r5
    orrlo r11, r11, #1
    add r8, r8, #1
    cmp r8, r4
    mov r6, r10
    mov r7, r3
    blo .l313_61
    cmp r11, #0
    movwne r0, :lower16:__lasm_errno
    movne r1, #34
    movtne r0, :upper16:__lasm_errno
    mvnne r10, #0
    mvnne r3, #0
    strne r1, [r0]
.l313_60:
    ldr r0, [sp, #24]
    str r10, [r0, #12]
    str r3, [r0, #16]
.l313_59:
    ldr r1, [sp, #24]
    add r0, r9, #2
    str r0, [r1, #28]
    b .l313_11
.l313_57:
    mov r5, r8
    mov r1, lr
    str r1, [r5, #28]
.l313_54:
    cmp r2, #0
    rsbne r0, r0, #0
.l313_50:
    mov r1, #1
    ldr r2, [sp, #464]
    str r1, [r5]
    mov r7, #0
    mov r4, r5
    ldr r3, [r12, #4]
    str r7, [r4, #12]!
    cmp r2, #0
    str r7, [r5, #16]
    str r7, [r5, #20]
    str r7, [r5, #24]
    str r3, [r5, #8]
    beq .l313_11
    ldr r10, [sp, #44]
    str r1, [sp, #60]
    cmp r10, #0
    str r1, [sp, #64]
    lslne r11, r11, #2
    add r5, r0, r11
    cmp r10, #0
    asr r0, r5, #31
    mov r1, r5
    add r0, r5, r0, lsr #30
    asrne r1, r0, #2
    add r8, r1, r9
    bl __lasm_rounding
    mov r7, r0
    cmp r0, #0
    beq .l313_63
    cmp r7, #3
    bne .l313_64
    mvn r7, #0
    b .l313_63
.l313_64:
    sub r0, r7, #1
    ldr r1, [sp, #16]
    clz r0, r0
    mov r7, #1
    lsr r0, r0, #5
    teq r1, r0
    mvnne r7, #0
.l313_63:
    ldr r6, [sp, #20]
    movw r0, #21846
    movt r0, #21845
    ldr r1, [r6, #8]
    smmul r1, r1, r0
    add r1, r1, r1, lsr #31
    cmp r8, r1
    ble .l313_65
    movw r0, :lower16:__lasm_errno
    mov r1, #34
    movt r0, :upper16:__lasm_errno
    cmn r7, #1
    str r1, [r0]
    mov r0, #2130706432
    str r0, [sp, #872]
    str r0, [sp, #868]
    mvn r0, #-2147483648
    vldr s0, [sp, #872]
    vldr s2, [sp, #868]
    vmul.f32 s0, s0, s2
    vstr s0, [sp, #872]
    ldr r5, [sp, #24]
    bgt .l313_66
    mov r0, #0
    mvn r1, #0
    mov r2, #0
.l313_67:
    ldr r3, [r6]
    add r3, r2, r3
    sub r2, r2, #32
    cmp r3, #31
    mvn r7, r1, lsl r3
    mvngt r7, #0
    cmp r3, #0
    movle r7, r0
    cmn r2, #128
    str r7, [r4], #4
    bne .l313_67
    ldr r0, [r6, #8]
    b .l313_66
.l313_65:
    ldr r1, [r6, #4]
    smmul r0, r1, r0
    add r0, r0, r0, lsr #31
    sub r0, r0, #20
    cmp r8, r0
    bge .l313_68
    movw r0, :lower16:__lasm_errno
    mov r1, #34
    movt r0, :upper16:__lasm_errno
    cmp r7, #0
    str r1, [r0]
    mov r0, #8388608
    str r0, [sp, #872]
    str r0, [sp, #868]
    mov r0, #0
    vldr s0, [sp, #872]
    movwgt r0, #1
    vldr s2, [sp, #868]
    vmul.f32 s0, s0, s2
    vstr s0, [sp, #872]
    str r0, [r4]
    ldr r0, [r6, #4]
    b .l313_69
.l313_68:
    cmp r10, #0
    bne .l313_70
    cmp r5, #0
    beq .l313_70
    add r1, sp, #464
    add r0, sp, #60
    movgt r0, r1
    cmp r5, #0
    mov r1, r5
    rsbmi r1, r5, #0
    bl __lasm_fives
.l313_70:
    add r0, sp, #464
    add r1, sp, #60
    mov r2, r5
    mov r3, r6
    stm sp, {r4, r7}
    bl __lasm_round
.l313_69:
    ldr r5, [sp, #24]
.l313_66:
    str r0, [r5, #8]
    b .l313_11
    .section .rodata
.l313_2:
    .asciz "."
.l313_5:
    .asciz "infinity"
.l313_12:
    .asciz "nan"
    .balign 4

strtof:
    push {r4, r5, r6, lr}
    sub sp, sp, #32
    sub r6, r0, #1
    mov r4, r1
    mov r5, r0
.l314_0:
    ldrb r0, [r6, #1]!
    bl isspace
    cmp r0, #0
    bne .l314_0
    movw r2, :lower16:__lasm_formats
    mov r3, sp
    movt r2, :upper16:__lasm_formats
    mov r0, r6
    mvn r1, #0
    bl __lasm_read
    ldr r1, [sp]
    cmp r4, #0
    beq .l314_1
    ldr r0, [sp, #28]
    cmp r1, #0
    moveq r0, r5
    str r0, [r4]
.l314_1:
    movw r0, #0
    cmp r1, #1
    movt r0, #32640
    bgt .l314_2
    cmp r1, #0
    beq .l314_3
    cmp r1, #1
    bne .l314_4
    ldr r1, [sp, #8]
    cmn r1, #-2147483647
    ldrne r0, [sp, #12]
    addne r0, r0, r1, lsl #23
    addne r0, r0, #1056964608
    b .l314_5
.l314_2:
    cmp r1, #2
    beq .l314_5
    cmp r1, #3
    bne .l314_4
    ldr r1, [sp, #12]
    bfc r1, #22, #10
    add r0, r0, r1
    add r0, r0, #4194304
    b .l314_5
.l314_4:
    mov r0, #0
.l314_5:
    ldr r1, [sp, #4]
    orr r0, r0, r1, lsl #31
.l314_6:
    vmov s0, r0
    add sp, sp, #32
    pop {r4, r5, r6, pc}
.l314_3:
    mov r0, #0
    b .l314_6

strtof.soft:
    push {r4, r5, r6, lr}
    sub sp, sp, #32
    sub r6, r0, #1
    mov r4, r1
    mov r5, r0
.l315_0:
    ldrb r0, [r6, #1]!
    bl isspace
    cmp r0, #0
    bne .l315_0
    movw r2, :lower16:__lasm_formats
    mov r3, sp
    movt r2, :upper16:__lasm_formats
    mov r0, r6
    mvn r1, #0
    bl __lasm_read
    ldr r1, [sp]
    cmp r4, #0
    beq .l315_1
    ldr r0, [sp, #28]
    cmp r1, #0
    moveq r0, r5
    str r0, [r4]
.l315_1:
    movw r0, #0
    cmp r1, #1
    movt r0, #32640
    bgt .l315_2
    cmp r1, #0
    beq .l315_3
    cmp r1, #1
    bne .l315_4
    ldr r1, [sp, #8]
    cmn r1, #-2147483647
    ldrne r0, [sp, #12]
    addne r0, r0, r1, lsl #23
    addne r0, r0, #1056964608
    b .l315_5
.l315_2:
    cmp r1, #2
    beq .l315_5
    cmp r1, #3
    bne .l315_4
    ldr r1, [sp, #12]
    bfc r1, #22, #10
    add r0, r0, r1
    add r0, r0, #4194304
    b .l315_5
.l315_4:
    mov r0, #0
.l315_5:
    ldr r1, [sp, #4]
    orr r0, r0, r1, lsl #31
.l315_6:
    add sp, sp, #32
    pop {r4, r5, r6, pc}
.l315_3:
    mov r0, #0
    b .l315_6

strtod:
    push {r4, r5, r6, lr}
    sub sp, sp, #32
    sub r6, r0, #1
    mov r4, r1
    mov r5, r0
.l316_0:
    ldrb r0, [r6, #1]!
    bl isspace
    cmp r0, #0
    bne .l316_0
    movw r0, :lower16:__lasm_formats
    mov r3, sp
    movt r0, :upper16:__lasm_formats
    add r2, r0, #12
    mov r0, r6
    mvn r1, #0
    bl __lasm_read
    ldr r2, [sp]
    cmp r4, #0
    beq .l316_1
    ldr r0, [sp, #28]
    cmp r2, #0
    moveq r0, r5
    str r0, [r4]
.l316_1:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    cmp r2, #1
    bgt .l316_2
    cmp r2, #0
    beq .l316_3
    cmp r2, #1
    bne .l316_4
    ldr r2, [sp, #8]
    cmn r2, #-2147483647
    beq .l316_5
    movw r3, #1022
    ldr r1, [sp, #16]
    add r2, r2, r3
    ldr r0, [sp, #12]
    add r1, r1, r2, lsl #20
    b .l316_5
.l316_2:
    cmp r2, #2
    beq .l316_5
    cmp r2, #3
    bne .l316_4
    ldr r1, [sp, #16]
    movw r2, #4095
    ldr r0, [sp, #12]
    bfi r1, r2, #19, #13
    b .l316_5
.l316_4:
    mov r1, #0
.l316_5:
    ldr r2, [sp, #4]
    orr r1, r1, r2, lsl #31
    vmov d0, r0, r1
.l316_6:
    add sp, sp, #32
    pop {r4, r5, r6, pc}
.l316_3:
    vmov d0, r0, r0
    b .l316_6

strtod.soft:
    push {r4, r5, r6, lr}
    sub sp, sp, #32
    sub r6, r0, #1
    mov r4, r1
    mov r5, r0
.l317_0:
    ldrb r0, [r6, #1]!
    bl isspace
    cmp r0, #0
    bne .l317_0
    movw r0, :lower16:__lasm_formats
    mov r3, sp
    movt r0, :upper16:__lasm_formats
    add r2, r0, #12
    mov r0, r6
    mvn r1, #0
    bl __lasm_read
    ldr r2, [sp]
    cmp r4, #0
    beq .l317_1
    ldr r0, [sp, #28]
    cmp r2, #0
    moveq r0, r5
    str r0, [r4]
.l317_1:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    cmp r2, #1
    bgt .l317_2
    cmp r2, #0
    beq .l317_3
    cmp r2, #1
    bne .l317_4
    ldr r2, [sp, #8]
    cmn r2, #-2147483647
    beq .l317_5
    movw r3, #1022
    ldr r1, [sp, #16]
    add r2, r2, r3
    ldr r0, [sp, #12]
    add r1, r1, r2, lsl #20
    b .l317_5
.l317_2:
    cmp r2, #2
    beq .l317_5
    cmp r2, #3
    bne .l317_4
    ldr r1, [sp, #16]
    movw r2, #4095
    ldr r0, [sp, #12]
    bfi r1, r2, #19, #13
    b .l317_5
.l317_4:
    mov r1, #0
.l317_5:
    ldr r2, [sp, #4]
    orr r1, r1, r2, lsl #31
    vmov d16, r0, r1
.l317_6:
    vmov r0, r1, d16
    add sp, sp, #32
    pop {r4, r5, r6, pc}
.l317_3:
    vmov d16, r0, r0
    b .l317_6

strtold:
    push {r4, r5, r6, lr}
    sub sp, sp, #32
    sub r6, r0, #1
    mov r4, r1
    mov r5, r0
.l318_0:
    ldrb r0, [r6, #1]!
    bl isspace
    cmp r0, #0
    bne .l318_0
    movw r0, :lower16:__lasm_formats
    mov r3, sp
    movt r0, :upper16:__lasm_formats
    add r2, r0, #24
    mov r0, r6
    mvn r1, #0
    bl __lasm_read
    ldr r2, [sp]
    cmp r4, #0
    beq .l318_1
    ldr r0, [sp, #28]
    cmp r2, #0
    moveq r0, r5
    str r0, [r4]
.l318_1:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    cmp r2, #1
    bgt .l318_2
    cmp r2, #0
    beq .l318_3
    cmp r2, #1
    bne .l318_4
    ldr r2, [sp, #8]
    cmn r2, #-2147483647
    beq .l318_5
    movw r3, #1022
    ldr r1, [sp, #16]
    add r2, r2, r3
    ldr r0, [sp, #12]
    add r1, r1, r2, lsl #20
    b .l318_5
.l318_2:
    cmp r2, #2
    beq .l318_5
    cmp r2, #3
    bne .l318_4
    ldr r1, [sp, #16]
    movw r2, #4095
    ldr r0, [sp, #12]
    bfi r1, r2, #19, #13
    b .l318_5
.l318_4:
    mov r1, #0
.l318_5:
    ldr r2, [sp, #4]
    orr r1, r1, r2, lsl #31
    vmov d0, r0, r1
.l318_6:
    add sp, sp, #32
    pop {r4, r5, r6, pc}
.l318_3:
    vmov d0, r0, r0
    b .l318_6

strtold.soft:
    push {r4, r5, r6, lr}
    sub sp, sp, #32
    sub r6, r0, #1
    mov r4, r1
    mov r5, r0
.l319_0:
    ldrb r0, [r6, #1]!
    bl isspace
    cmp r0, #0
    bne .l319_0
    movw r0, :lower16:__lasm_formats
    mov r3, sp
    movt r0, :upper16:__lasm_formats
    add r2, r0, #24
    mov r0, r6
    mvn r1, #0
    bl __lasm_read
    ldr r2, [sp]
    cmp r4, #0
    beq .l319_1
    ldr r0, [sp, #28]
    cmp r2, #0
    moveq r0, r5
    str r0, [r4]
.l319_1:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    cmp r2, #1
    bgt .l319_2
    cmp r2, #0
    beq .l319_3
    cmp r2, #1
    bne .l319_4
    ldr r2, [sp, #8]
    cmn r2, #-2147483647
    beq .l319_5
    movw r3, #1022
    ldr r1, [sp, #16]
    add r2, r2, r3
    ldr r0, [sp, #12]
    add r1, r1, r2, lsl #20
    b .l319_5
.l319_2:
    cmp r2, #2
    beq .l319_5
    cmp r2, #3
    bne .l319_4
    ldr r1, [sp, #16]
    movw r2, #4095
    ldr r0, [sp, #12]
    bfi r1, r2, #19, #13
    b .l319_5
.l319_4:
    mov r1, #0
.l319_5:
    ldr r2, [sp, #4]
    orr r1, r1, r2, lsl #31
    vmov d16, r0, r1
.l319_6:
    vmov r0, r1, d16
    add sp, sp, #32
    pop {r4, r5, r6, pc}
.l319_3:
    vmov d16, r0, r0
    b .l319_6

nanf:
    mov r1, #0
.l320_0:
    ldrb r2, [r0, -r1]
    sub r1, r1, #1
    cmp r2, #0
    bne .l320_0
    push {r4, r5, r6, r7, r8, r9, r10, lr}
    mov r9, #10
    cmn r1, #1
    beq .l320_1
    ldrb r2, [r0]
    mov r6, r0
    cmp r2, #48
    bne .l320_2
    cmn r1, #2
    mov r2, #0
    ldrbne r2, [r0, #1]
    mov r9, #8
    mov r5, #0
    sub r3, r2, #65
    cmp r3, #26
    mov r3, #1
    addlo r2, r2, #32
    cmp r2, #120
    movweq r3, #2
    movweq r9, #16
    cmp r2, #120
    add r6, r0, r3
    mvneq r2, r3
    cmpeq r2, r1
    bne .l320_2
    b .l320_3
.l320_1:
    mov r6, r0
.l320_2:
    mvn r1, r1
    add r8, r1, r0
    mov r5, #0
    cmp r6, r8
    bhs .l320_3
    mov r10, #0
    mov r4, #0
    mov r7, #0
.l320_4:
    ldrb r0, [r6]
    sub r5, r0, #48
    cmp r5, #10
    blo .l320_5
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
    sub r1, r0, #97
    cmp r1, #5
    bhi .l320_6
    sub r5, r0, #87
.l320_5:
    cmp r5, r9
    bhs .l320_6
    mvn r0, r5
    mvn r1, #0
    mov r2, r9
    mov r3, #0
    bl __aeabi_uldivmod
    mul r2, r7, r9
    subs r0, r0, r4
    sbcs r0, r1, r7
    umlal r5, r2, r4, r9
    orrlo r10, r10, #1
    add r6, r6, #1
    cmp r6, r8
    mov r4, r5
    mov r7, r2
    blo .l320_4
    cmp r10, #0
    movwne r0, :lower16:__lasm_errno
    mvnne r5, #0
    movtne r0, :upper16:__lasm_errno
    movne r1, #34
    strne r1, [r0]
    b .l320_3
.l320_6:
    mov r5, #0
.l320_3:
    movw r0, #511
    bfi r5, r0, #22, #10
    vmov s0, r5
    pop {r4, r5, r6, r7, r8, r9, r10, pc}

nanf.soft:
    mov r1, #0
.l321_0:
    ldrb r2, [r0, -r1]
    sub r1, r1, #1
    cmp r2, #0
    bne .l321_0
    push {r4, r5, r6, r7, r8, r9, r10, lr}
    mov r9, #10
    cmn r1, #1
    beq .l321_1
    ldrb r2, [r0]
    mov r6, r0
    cmp r2, #48
    bne .l321_2
    cmn r1, #2
    mov r2, #0
    ldrbne r2, [r0, #1]
    mov r9, #8
    mov r5, #0
    sub r3, r2, #65
    cmp r3, #26
    mov r3, #1
    addlo r2, r2, #32
    cmp r2, #120
    movweq r3, #2
    movweq r9, #16
    cmp r2, #120
    add r6, r0, r3
    mvneq r2, r3
    cmpeq r2, r1
    bne .l321_2
    b .l321_3
.l321_1:
    mov r6, r0
.l321_2:
    mvn r1, r1
    add r8, r1, r0
    mov r5, #0
    cmp r6, r8
    bhs .l321_3
    mov r10, #0
    mov r4, #0
    mov r7, #0
.l321_4:
    ldrb r0, [r6]
    sub r5, r0, #48
    cmp r5, #10
    blo .l321_5
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
    sub r1, r0, #97
    cmp r1, #5
    bhi .l321_6
    sub r5, r0, #87
.l321_5:
    cmp r5, r9
    bhs .l321_6
    mvn r0, r5
    mvn r1, #0
    mov r2, r9
    mov r3, #0
    bl __aeabi_uldivmod
    mul r2, r7, r9
    subs r0, r0, r4
    sbcs r0, r1, r7
    umlal r5, r2, r4, r9
    orrlo r10, r10, #1
    add r6, r6, #1
    cmp r6, r8
    mov r4, r5
    mov r7, r2
    blo .l321_4
    cmp r10, #0
    movwne r0, :lower16:__lasm_errno
    mvnne r5, #0
    movtne r0, :upper16:__lasm_errno
    movne r1, #34
    strne r1, [r0]
    b .l321_3
.l321_6:
    mov r5, #0
.l321_3:
    movw r0, #511
    bfi r5, r0, #22, #10
    mov r0, r5
    pop {r4, r5, r6, r7, r8, r9, r10, pc}

nan:
    mov r1, #0
.l322_0:
    ldrb r2, [r0, -r1]
    sub r1, r1, #1
    cmp r2, #0
    bne .l322_0
    push {r4, r5, r6, r7, r8, r9, r10, lr}
    mov r9, #10
    cmn r1, #1
    beq .l322_1
    ldrb r2, [r0]
    mov r6, r0
    cmp r2, #48
    bne .l322_2
    cmn r1, #2
    mov r2, #0
    ldrbne r2, [r0, #1]
    mov r9, #8
    mov r5, #0
    sub r3, r2, #65
    cmp r3, #26
    mov r3, #1
    addlo r2, r2, #32
    cmp r2, #120
    movweq r3, #2
    add r6, r0, r3
    movweq r9, #16
    cmp r2, #120
    bne .l322_2
    mvn r2, r3
    cmp r2, r1
    mov r2, #0
    beq .l322_3
    b .l322_2
.l322_1:
    mov r6, r0
.l322_2:
    mvn r1, r1
    add r8, r1, r0
    mov r5, #0
    cmp r6, r8
    mov r2, #0
    bhs .l322_3
    mov r10, #0
    mov r4, #0
    mov r7, #0
.l322_4:
    ldrb r0, [r6]
    sub r5, r0, #48
    cmp r5, #10
    blo .l322_5
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
    sub r1, r0, #97
    cmp r1, #5
    bhi .l322_6
    sub r5, r0, #87
.l322_5:
    cmp r5, r9
    bhs .l322_6
    mvn r0, r5
    mvn r1, #0
    mov r2, r9
    mov r3, #0
    bl __aeabi_uldivmod
    mul r2, r7, r9
    subs r0, r0, r4
    sbcs r0, r1, r7
    umlal r5, r2, r4, r9
    orrlo r10, r10, #1
    add r6, r6, #1
    cmp r6, r8
    mov r4, r5
    mov r7, r2
    blo .l322_4
    cmp r10, #0
    movwne r0, :lower16:__lasm_errno
    movne r1, #34
    movtne r0, :upper16:__lasm_errno
    mvnne r5, #0
    mvnne r2, #0
    strne r1, [r0]
    b .l322_3
.l322_6:
    mov r5, #0
    mov r2, #0
.l322_3:
    movw r0, #4095
    bfi r2, r0, #19, #13
    vmov d0, r5, r2
    pop {r4, r5, r6, r7, r8, r9, r10, pc}

nan.soft:
    mov r2, #0
.l323_0:
    ldrb r1, [r0, -r2]
    sub r2, r2, #1
    cmp r1, #0
    bne .l323_0
    push {r4, r5, r6, r7, r8, r9, r10, lr}
    mov r9, #10
    cmn r2, #1
    beq .l323_1
    ldrb r1, [r0]
    mov r6, r0
    cmp r1, #48
    bne .l323_2
    cmn r2, #2
    mov r1, #0
    ldrbne r1, [r0, #1]
    mov r9, #8
    mov r5, #0
    sub r3, r1, #65
    cmp r3, #26
    mov r3, #1
    addlo r1, r1, #32
    cmp r1, #120
    movweq r3, #2
    add r6, r0, r3
    movweq r9, #16
    cmp r1, #120
    bne .l323_2
    mvn r1, r3
    cmp r1, r2
    mov r1, #0
    beq .l323_3
    b .l323_2
.l323_1:
    mov r6, r0
.l323_2:
    mvn r1, r2
    add r8, r1, r0
    mov r5, #0
    cmp r6, r8
    mov r1, #0
    bhs .l323_3
    mov r10, #0
    mov r4, #0
    mov r7, #0
.l323_4:
    ldrb r0, [r6]
    sub r5, r0, #48
    cmp r5, #10
    blo .l323_5
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
    sub r1, r0, #97
    cmp r1, #5
    bhi .l323_6
    sub r5, r0, #87
.l323_5:
    cmp r5, r9
    bhs .l323_6
    mvn r0, r5
    mvn r1, #0
    mov r2, r9
    mov r3, #0
    bl __aeabi_uldivmod
    mov r2, r1
    mul r1, r7, r9
    subs r0, r0, r4
    umlal r5, r1, r4, r9
    sbcs r0, r2, r7
    orrlo r10, r10, #1
    add r6, r6, #1
    cmp r6, r8
    mov r4, r5
    mov r7, r1
    blo .l323_4
    cmp r10, #0
    movwne r0, :lower16:__lasm_errno
    movne r1, #34
    movtne r0, :upper16:__lasm_errno
    mvnne r5, #0
    strne r1, [r0]
    mvnne r1, #0
    b .l323_3
.l323_6:
    mov r5, #0
    mov r1, #0
.l323_3:
    movw r0, #4095
    bfi r1, r0, #19, #13
    mov r0, r5
    pop {r4, r5, r6, r7, r8, r9, r10, pc}

nanl:
    mov r1, #0
.l324_0:
    ldrb r2, [r0, -r1]
    sub r1, r1, #1
    cmp r2, #0
    bne .l324_0
    push {r4, r5, r6, r7, r8, r9, r10, lr}
    mov r9, #10
    cmn r1, #1
    beq .l324_1
    ldrb r2, [r0]
    mov r6, r0
    cmp r2, #48
    bne .l324_2
    cmn r1, #2
    mov r2, #0
    ldrbne r2, [r0, #1]
    mov r9, #8
    mov r5, #0
    sub r3, r2, #65
    cmp r3, #26
    mov r3, #1
    addlo r2, r2, #32
    cmp r2, #120
    movweq r3, #2
    add r6, r0, r3
    movweq r9, #16
    cmp r2, #120
    bne .l324_2
    mvn r2, r3
    cmp r2, r1
    mov r2, #0
    beq .l324_3
    b .l324_2
.l324_1:
    mov r6, r0
.l324_2:
    mvn r1, r1
    add r8, r1, r0
    mov r5, #0
    cmp r6, r8
    mov r2, #0
    bhs .l324_3
    mov r10, #0
    mov r4, #0
    mov r7, #0
.l324_4:
    ldrb r0, [r6]
    sub r5, r0, #48
    cmp r5, #10
    blo .l324_5
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
    sub r1, r0, #97
    cmp r1, #5
    bhi .l324_6
    sub r5, r0, #87
.l324_5:
    cmp r5, r9
    bhs .l324_6
    mvn r0, r5
    mvn r1, #0
    mov r2, r9
    mov r3, #0
    bl __aeabi_uldivmod
    mul r2, r7, r9
    subs r0, r0, r4
    sbcs r0, r1, r7
    umlal r5, r2, r4, r9
    orrlo r10, r10, #1
    add r6, r6, #1
    cmp r6, r8
    mov r4, r5
    mov r7, r2
    blo .l324_4
    cmp r10, #0
    movwne r0, :lower16:__lasm_errno
    movne r1, #34
    movtne r0, :upper16:__lasm_errno
    mvnne r5, #0
    mvnne r2, #0
    strne r1, [r0]
    b .l324_3
.l324_6:
    mov r5, #0
    mov r2, #0
.l324_3:
    movw r0, #4095
    bfi r2, r0, #19, #13
    vmov d0, r5, r2
    pop {r4, r5, r6, r7, r8, r9, r10, pc}

nanl.soft:
    mov r2, #0
.l325_0:
    ldrb r1, [r0, -r2]
    sub r2, r2, #1
    cmp r1, #0
    bne .l325_0
    push {r4, r5, r6, r7, r8, r9, r10, lr}
    mov r9, #10
    cmn r2, #1
    beq .l325_1
    ldrb r1, [r0]
    mov r6, r0
    cmp r1, #48
    bne .l325_2
    cmn r2, #2
    mov r1, #0
    ldrbne r1, [r0, #1]
    mov r9, #8
    mov r5, #0
    sub r3, r1, #65
    cmp r3, #26
    mov r3, #1
    addlo r1, r1, #32
    cmp r1, #120
    movweq r3, #2
    add r6, r0, r3
    movweq r9, #16
    cmp r1, #120
    bne .l325_2
    mvn r1, r3
    cmp r1, r2
    mov r1, #0
    beq .l325_3
    b .l325_2
.l325_1:
    mov r6, r0
.l325_2:
    mvn r1, r2
    add r8, r1, r0
    mov r5, #0
    cmp r6, r8
    mov r1, #0
    bhs .l325_3
    mov r10, #0
    mov r4, #0
    mov r7, #0
.l325_4:
    ldrb r0, [r6]
    sub r5, r0, #48
    cmp r5, #10
    blo .l325_5
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
    sub r1, r0, #97
    cmp r1, #5
    bhi .l325_6
    sub r5, r0, #87
.l325_5:
    cmp r5, r9
    bhs .l325_6
    mvn r0, r5
    mvn r1, #0
    mov r2, r9
    mov r3, #0
    bl __aeabi_uldivmod
    mov r2, r1
    mul r1, r7, r9
    subs r0, r0, r4
    umlal r5, r1, r4, r9
    sbcs r0, r2, r7
    orrlo r10, r10, #1
    add r6, r6, #1
    cmp r6, r8
    mov r4, r5
    mov r7, r1
    blo .l325_4
    cmp r10, #0
    movwne r0, :lower16:__lasm_errno
    movne r1, #34
    movtne r0, :upper16:__lasm_errno
    mvnne r5, #0
    strne r1, [r0]
    mvnne r1, #0
    b .l325_3
.l325_6:
    mov r5, #0
    mov r1, #0
.l325_3:
    movw r0, #4095
    bfi r1, r0, #19, #13
    mov r0, r5
    pop {r4, r5, r6, r7, r8, r9, r10, pc}

atof:
    mov r1, #0
    b strtod

__lasm_gap:
    push {r4, r5, r6, r7, r8, lr}
    mov r4, r0
    ldrb r0, [r2]
    cmp r0, #0
    beq .l327_0
    ldr r0, [r1]
    mov r7, r2
    ldr r8, [r4, #4]
    mov r5, r1
    cmp r0, #0
    beq .l327_1
    ldr r1, [r4, #20]
    cmp r1, #0
    beq .l327_2
    ldr r0, [r4, #8]
    cmp r8, r0
    bhs .l327_3
    ldr r0, [r4]
    ldrb r0, [r0, r8]
    b .l327_4
.l327_0:
    mov r6, #0
    b .l327_5
.l327_1:
    mov r0, #0
    b .l327_4
.l327_2:
    ldr r0, [r4]
    ldrb r0, [r0, r8]
    cmp r0, #0
    beq .l327_6
.l327_4:
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
.l327_7:
    ldrb r1, [r7]
    mov r6, #0
    cmp r0, r1
    bne .l327_5
    mov r6, #1
    cmp r1, #0
    beq .l327_5
    ldr r0, [r5]
    add r7, r7, #1
.l327_8:
    cmp r0, #0
    beq .l327_9
    ldr r1, [r4, #20]
    cmp r1, #0
    beq .l327_10
    ldr r0, [r4, #4]
    ldr r3, [r4, #8]
    cmp r0, r3
    bhs .l327_11
    ldr r1, [r4]
    ldrb r0, [r1, r0]
    b .l327_12
.l327_9:
    mov r0, #0
    b .l327_12
.l327_10:
    ldrd r0, r1, [r4]
    ldrb r0, [r0, r1]
    cmp r0, #0
    beq .l327_13
.l327_12:
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
.l327_14:
    ldrb r1, [r7, #-1]
    cmp r0, r1
    bne .l327_15
    ldr r0, [r4, #4]
    add r0, r0, #1
    str r0, [r4, #4]
    ldr r0, [r5]
    sub r0, r0, #1
    str r0, [r5]
    ldrb r1, [r7], #1
    cmp r1, #0
    bne .l327_8
    b .l327_5
.l327_11:
    mov r0, r4
    blx r1
    cmp r0, #0
    bpl .l327_12
.l327_13:
    mov r0, #0
    b .l327_14
.l327_3:
    mov r0, r4
    blx r1
    cmp r0, #0
    bpl .l327_4
.l327_6:
    mov r0, #0
    b .l327_7
.l327_15:
    cmp r1, #0
    beq .l327_5
    ldr r0, [r4, #4]
    ldr r1, [r5]
    sub r0, r0, r8
    add r0, r0, r1
    str r0, [r5]
    str r8, [r4, #4]
    ldrb r0, [r7, #-1]
    clz r0, r0
    lsr r6, r0, #5
.l327_5:
    mov r0, r6
    pop {r4, r5, r6, r7, r8, pc}

__lasm_own_digit:
    push {r4, r5, r6, r7, r8, r9, r11, lr}
    movw r4, :lower16:.l328_0
    movw r9, :lower16:__lasm_rules
    mov r8, r1
    mov r5, r0
    mov r6, #0
    mov r7, #1
    movt r4, :upper16:.l328_0
    movt r9, :upper16:__lasm_rules
.l328_1:
    ldr r0, [r9]
    mov r2, r4
    cmp r0, #0
    addne r1, r0, r6, lsl #2
    ldrne r1, [r1, #172]
    addne r2, r0, r1
    mov r0, r5
    mov r1, r8
    bl __lasm_gap
    cmp r0, #0
    bne .l328_2
    cmp r6, #9
    mov r7, #0
    add r4, r4, #2
    add r6, r6, #1
    movwlo r7, #1
    cmp r6, #10
    bne .l328_1
.l328_2:
    and r0, r7, #1
    pop {r4, r5, r6, r7, r8, r9, r11, pc}
    .section .rodata
.l328_0:
    .asciz "0\0001\0002\0003\0004\0005\0006\0007\0008\0009"
    .balign 4

__lasm_plain:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #4
    mov r9, r0
    cmp r1, r2
    bhs .l329_0
    movw r8, :lower16:__lasm_rules
    mov r10, r2
    mov r6, r1
    movt r8, :upper16:__lasm_rules
.l329_1:
    ldr r4, [r8]
    movw r5, :lower16:.l329_2
    mov r7, #0
    movt r5, :upper16:.l329_2
    add r11, r4, #172
.l329_3:
    cmp r4, #0
    mov r2, r5
    ldrne r0, [r11, r7, lsl #2]
    mov r1, r10
    addne r2, r4, r0
    mov r0, r6
    bl __lasm_next_is
    cmp r0, #0
    bne .l329_4
    add r7, r7, #1
    add r5, r5, #2
    cmp r7, #10
    bne .l329_3
    ldrb r1, [r6]
    mov r0, #1
    b .l329_5
.l329_4:
    add r1, r7, #48
.l329_5:
    add r6, r6, r0
    strb r1, [r9], #1
    cmp r6, r10
    blo .l329_1
.l329_0:
    mov r0, r9
    add sp, sp, #4
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
    .section .rodata
.l329_2:
    .asciz "0\0001\0002\0003\0004\0005\0006\0007\0008\0009"
    .balign 4

__lasm_ungroup:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #44
    mov r8, r0
    movw r0, :lower16:__lasm_rules
    movt r0, :upper16:__lasm_rules
    mov r9, r2
    ldr r0, [r0, #4]
    mov r11, r1
    str r3, [sp, #16]
    cmp r0, #0
    beq .l330_0
    ldrd r2, r3, [r0, #12]
    add r1, r0, r3
    str r1, [sp, #8]
    add r4, r0, r2
    b .l330_1
.l330_0:
    movw r4, :lower16:.l330_2
    movt r4, :upper16:.l330_2
    str r4, [sp, #8]
.l330_1:
    mvn r5, #1
    mvn r6, #0
.l330_3:
    add r0, r4, r6
    add r6, r6, #1
    add r5, r5, #2
    ldrb r0, [r0, #1]
    cmp r0, #0
    bne .l330_3
    ldr r0, [sp, #8]
    str r8, [sp, #4]
    ldrb r0, [r0]
    str r0, [sp, #12]
    sub r0, r0, #127
    cmn r0, #127
    bhi .l330_4
    mov r0, #0
    mov r7, r11
    cmp r11, r9
    str r0, [sp, #16]
    bhs .l330_5
.l330_6:
    mov r0, r7
    mov r1, r9
    mov r2, r4
    bl __lasm_next_is
    cmp r0, #0
    bne .l330_5
    add r7, r7, #1
    cmp r7, r9
    bne .l330_6
.l330_4:
    mov r7, r9
.l330_5:
    ldr r0, [sp, #16]
    str r4, [sp, #36]
    cmp r0, #0
    beq .l330_7
    mov r1, r7
    cmp r7, r11
    bls .l330_8
    rsb r0, r6, #0
    str r0, [sp, #28]
    add r0, r11, r6
    rsb r0, r0, #0
    str r0, [sp, #24]
    rsb r0, r5, #0
    str r0, [sp, #20]
.l330_9:
    ldr r0, [sp, #28]
    sub r8, r1, r11
    mov r5, #0
    mov r9, r1
    add r7, r1, r0
    mov r4, r8
    str r1, [sp, #40]
.l330_10:
    cmp r4, r6
    blt .l330_11
    ldr r1, [sp, #40]
    mov r0, r7
    ldr r2, [sp, #36]
    bl __lasm_next_is
    cmp r0, #0
    bne .l330_12
.l330_11:
    sub r7, r7, #1
    subs r4, r4, #1
    add r5, r5, #1
    sub r9, r9, #1
    bne .l330_10
    mov r5, r8
.l330_12:
    cmp r9, r11
    beq .l330_13
    ldr r1, [sp, #12]
    cmp r5, r1
    bne .l330_14
    cmp r9, r11
    bls .l330_13
    ldr r2, [sp, #8]
    mov r5, r9
.l330_15:
    mov r0, r2
    ldrb r1, [r0, #1]!
    cmp r1, #0
    movne r2, r0
    ldr r0, [sp, #28]
    ldrb r4, [r2]
    add r0, r5, r0
    str r2, [sp, #32]
    cmp r0, r11
    bls .l330_16
    ldr r1, [sp, #24]
    mov r8, #0
    add r10, r1, r5
    ldr r1, [sp, #20]
    add r7, r5, r1
    mov r5, r0
.l330_17:
    cmp r10, r6
    blt .l330_18
    ldr r1, [sp, #40]
    mov r0, r7
    ldr r2, [sp, #36]
    bl __lasm_next_is
    cmp r0, #0
    bne .l330_19
.l330_18:
    sub r5, r5, #1
    sub r10, r10, #1
    sub r7, r7, #1
    add r8, r8, #1
    cmp r5, r11
    bhi .l330_17
    b .l330_19
.l330_16:
    mov r8, #0
    mov r5, r0
.l330_19:
    sub r0, r4, #127
    cmp r5, r11
    beq .l330_20
    sub r1, r8, r4
    cmn r0, #127
    mov r0, #0
    clz r1, r1
    movwhi r0, #1
    lsr r1, r1, #5
    and r0, r0, r1
    b .l330_21
.l330_20:
    cmp r8, r4
    mov r1, #0
    movwls r1, #1
    cmn r0, #126
    mov r0, #0
    movwlo r0, #1
    orr r0, r0, r1
.l330_21:
    ldr r2, [sp, #32]
    cmp r5, r11
    bls .l330_22
    tst r0, #1
    bne .l330_15
.l330_22:
    tst r0, #1
    ldr r0, [sp, #28]
    ldr r1, [sp, #40]
    beq .l330_23
    b .l330_8
.l330_14:
    ldr r0, [sp, #28]
    movhi r0, r1
.l330_23:
    add r1, r9, r0
    ldr r0, [sp, #16]
    cmp r0, #0
    cmpne r1, r11
    bhi .l330_9
    b .l330_8
.l330_13:
    ldr r1, [sp, #40]
    b .l330_8
.l330_7:
    mov r1, r7
.l330_8:
    ldr r4, [sp, #4]
    mov r7, #0
    ldr r5, [sp, #36]
    cmp r1, r11
    bls .l330_24
    mov r6, r1
.l330_25:
    mov r0, r11
    mov r1, r6
    mov r2, r5
    bl __lasm_next_is
    cmp r0, #0
    beq .l330_26
    add r11, r11, r0
    b .l330_27
.l330_26:
    ldrb r0, [r11], #1
    strb r0, [r4, r7]
    add r7, r7, #1
.l330_27:
    cmp r11, r6
    blo .l330_25
.l330_24:
    mov r0, r7
    add sp, sp, #44
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
    .section .rodata
.l330_2:
    .zero 1
    .balign 4

__lasm_apart:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    add r11, sp, #28
    sub sp, sp, #12
    ldr r8, [r0, #4]
    mov r4, r2
    mov r6, r1
    mov r5, r0
    mov r9, #0
    cmp r3, #0
    str r1, [r11, #-36]
    beq .l331_0
    cmp r6, #0
    mov r0, #0
    beq .l331_1
    ldr r1, [r5, #20]
    cmp r1, #0
    beq .l331_2
    ldr r0, [r5, #8]
    cmp r8, r0
    bhs .l331_3
    ldr r0, [r5]
    ldrb r0, [r0, r8]
    b .l331_1
.l331_2:
    ldr r0, [r5]
    ldrb r0, [r0, r8]
    cmp r0, #0
    beq .l331_4
.l331_1:
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
    sub r0, r0, #48
    cmp r0, #10
    movhs r9, #1
.l331_0:
    ldr r10, [r11, #8]
    sub r7, r11, #36
.l331_5:
    cmp r6, #0
    beq .l331_6
    ldr r1, [r5, #20]
    cmp r1, #0
    beq .l331_7
    ldr r0, [r5, #4]
    ldr r3, [r5, #8]
    cmp r0, r3
    bhs .l331_8
    ldr r1, [r5]
    ldrb r0, [r1, r0]
    b .l331_9
.l331_6:
    mov r0, #0
    b .l331_9
.l331_7:
    ldrd r0, r1, [r5]
    ldrb r0, [r0, r1]
    cmp r0, #0
    bne .l331_9
    b .l331_10
.l331_8:
    mov r0, r5
    blx r1
    cmp r0, #0
    bmi .l331_10
.l331_9:
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
    sub r0, r0, #48
    cmp r0, #9
    bhi .l331_10
    ldr r0, [r5, #4]
    add r0, r0, #1
    str r0, [r5, #4]
    sub r0, r6, #1
    str r0, [r11, #-36]
    b .l331_11
.l331_10:
    mov r0, r5
    mov r1, r7
    mov r2, r4
    bl __lasm_gap
    cmp r0, #0
    bne .l331_11
    cmp r9, #0
    beq .l331_12
    mov r0, r5
    mov r1, r7
    bl __lasm_own_digit
    cmp r0, #0
    beq .l331_12
.l331_11:
    ldr r6, [r11, #-36]
    b .l331_5
.l331_12:
    ldr r0, [r5, #4]
    sub r1, r0, r8
    add r1, r1, #8
    bic r1, r1, #7
    sub r7, sp, r1
    mov sp, r7
    sub r6, sp, r1
    mov sp, r6
    ldr r2, [r5]
    add r1, r2, r8
    add r2, r2, r0
    mov r0, r7
    bl __lasm_plain
    mov r2, r0
    ldrb r0, [r4]
    cmp r0, #0
    beq .l331_13
    ldrb r0, [r4, #1]
    clz r0, r0
    lsr r3, r0, #5
    b .l331_14
.l331_13:
    mov r3, #1
.l331_14:
    mov r0, r6
    mov r1, r7
    ldr r8, [r11, #12]
    bl __lasm_ungroup
    mov r1, r0
    mov r0, #4
    cmp r1, #0
    movwne r0, #5
    beq .l331_15
    mov r12, #0
    mov r7, #10
    mov r2, #0
    mov r5, #0
.l331_16:
    umull r2, r4, r2, r7
    umull r5, r3, r5, r7
    adds r5, r4, r5
    adc r4, r12, #0
    cmp r3, #0
    movwne r3, #1
    orrs r3, r3, r4
    beq .l331_17
.l331_18:
    orr r0, r0, #2
    b .l331_19
.l331_17:
    ldrb r3, [r6]
    sub r3, r3, #48
    adds r2, r2, r3
    adcs r5, r5, r3, asr #31
    adcs r3, r12, #0
    bne .l331_18
    subs r3, r10, r2
    sbcs r3, r8, r5
    orrlo r0, r0, #2
.l331_19:
    subs r1, r1, #1
    add r6, r6, #1
    bne .l331_16
    b .l331_20
.l331_15:
    mov r2, #0
    mov r5, #0
.l331_20:
    ldr r1, [r11, #16]
    stm r1, {r2, r5}
    sub sp, r11, #28
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l331_3:
    mov r0, r5
    blx r1
    cmp r0, #0
    bpl .l331_1
.l331_4:
    mov r9, #1
    b .l331_0

__lasm_among:
    push {r4, r5, r6, lr}
    mov r6, r3
    mov r4, r1
    mov r5, r0
    bl __lasm_gap
    mov r1, r0
    mov r0, #1
    cmp r1, #0
    popne {r4, r5, r6, pc}
.l332_0:
    cmp r6, #0
    beq .l332_1
    mov r0, r5
    mov r1, r4
    bl __lasm_own_digit
    cmp r0, #0
    movwne r0, #1
    lsl r0, r0, #1
    pop {r4, r5, r6, pc}
.l332_1:
    mov r0, #0
    pop {r4, r5, r6, pc}

__lasm_float_text:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #28
    ldr r5, [sp, #64]
    mov r4, r0
    cmp r1, #0
    str r3, [sp, #12]
    str r2, [sp, #8]
    str r1, [sp, #24]
    beq .l333_0
    mov r11, r1
    ldr r1, [r4, #20]
    cmp r1, #0
    beq .l333_1
    ldrd r2, r3, [r4, #4]
    cmp r2, r3
    bhs .l333_2
    ldr r0, [r4]
    ldrb r0, [r0, r2]
    b .l333_3
.l333_0:
    mov r1, r4
    ldr r0, [r1, #4]!
    str r1, [sp, #20]
    str r0, [r5]
    b .l333_4
.l333_1:
    ldm r4, {r0, r2}
    ldrb r0, [r0, r2]
    cmp r0, #0
    beq .l333_5
.l333_3:
    sub r1, r0, #65
    str r2, [r5]
    cmp r1, #26
    add r1, r4, #4
    addlo r0, r0, #32
    str r1, [sp, #20]
    cmp r0, #43
    cmpne r0, #45
    bne .l333_6
    ldr r1, [sp, #20]
    subs r11, r11, #1
    mov r10, #1
    str r11, [sp, #24]
    ldr r0, [r1]
    add r0, r0, #1
    str r0, [r1]
    beq .l333_7
    ldr r1, [r4, #20]
    cmp r1, #0
    beq .l333_8
    ldr r2, [r4, #8]
    cmp r0, r2
    bhs .l333_9
    ldr r1, [r4]
    ldrb r0, [r1, r0]
    b .l333_10
.l333_2:
    mov r0, r4
    blx r1
    ldr r5, [sp, #64]
    cmp r0, #0
    ldr r2, [r4, #4]
    bpl .l333_3
.l333_5:
    add r0, r4, #4
    str r2, [r5]
    str r0, [sp, #20]
    b .l333_4
.l333_8:
    ldr r1, [r4]
    ldrb r0, [r1, r0]
    cmp r0, #0
    beq .l333_7
.l333_10:
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
.l333_6:
    cmp r0, #48
    beq .l333_11
    cmp r0, #105
    beq .l333_12
    cmp r0, #110
    bne .l333_4
    movw r10, :lower16:.l333_13
    sub r8, r11, #3
    mov r5, #110
    mov r6, #0
    movt r10, :upper16:.l333_13
    mov r7, #0
.l333_14:
    adds r9, r11, r6
    mov r0, #0
    beq .l333_15
    ldr r1, [r4, #20]
    cmp r1, #0
    beq .l333_16
    ldr r0, [r4, #4]
    ldr r3, [r4, #8]
    cmp r0, r3
    bhs .l333_17
    ldr r1, [r4]
    ldrb r0, [r1, r0]
    b .l333_15
.l333_16:
    ldrd r0, r1, [r4]
    ldrb r0, [r0, r1]
    cmp r0, #0
    beq .l333_18
.l333_15:
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
.l333_19:
    cmp r0, r5
    bne .l333_20
    ldr r2, [sp, #20]
    sub r1, r10, r6
    sub r6, r6, #1
    ldrb r5, [r1, #1]
    cmn r6, #3
    ldr r0, [r2]
    add r0, r0, #1
    str r0, [r2]
    clz r0, r5
    lsr r7, r0, #5
    bne .l333_14
    b .l333_21
.l333_17:
    mov r0, r4
    blx r1
    cmp r0, #0
    bpl .l333_15
.l333_18:
    mov r0, #0
    b .l333_19
.l333_4:
    mov r7, #0
    mov r10, #1
    b .l333_22
.l333_12:
    movw r5, :lower16:.l333_23
    sub r9, r11, #3
    mov r7, #0
    mov r6, #105
    movt r5, :upper16:.l333_23
    mov r8, #0
.l333_24:
    cmp r11, r7
    mov r0, #0
    beq .l333_25
    ldr r1, [r4, #20]
    cmp r1, #0
    beq .l333_26
    ldr r0, [r4, #4]
    ldr r3, [r4, #8]
    cmp r0, r3
    bhs .l333_27
    ldr r1, [r4]
    ldrb r0, [r1, r0]
    b .l333_25
.l333_26:
    ldrd r0, r1, [r4]
    ldrb r0, [r0, r1]
    cmp r0, #0
    beq .l333_28
.l333_25:
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
.l333_29:
    cmp r0, r6
    bne .l333_30
    ldr r1, [sp, #20]
    ldr r0, [r1]
    add r0, r0, #1
    str r0, [r1]
    add r1, r5, r7
    add r7, r7, #1
    cmp r7, #3
    ldrb r6, [r1, #1]
    bne .l333_24
    b .l333_31
.l333_27:
    mov r0, r4
    blx r1
    cmp r0, #0
    bpl .l333_25
.l333_28:
    mov r0, #0
    b .l333_29
.l333_11:
    ldr r2, [sp, #20]
    mov r7, #0
    ldr r0, [r2]
    add r1, r0, #1
    subs r0, r11, #1
    str r0, [sp, #24]
    mov r0, #0
    str r1, [r2]
    beq .l333_32
    ldr r2, [r4, #20]
    cmp r2, #0
    beq .l333_33
    ldr r0, [r4, #8]
    cmp r1, r0
    bhs .l333_34
    ldr r0, [r4]
    ldrb r0, [r0, r1]
    b .l333_32
.l333_9:
    mov r0, r4
    blx r1
    ldr r5, [sp, #64]
    cmp r0, #0
    bpl .l333_10
.l333_7:
    mov r7, #0
.l333_22:
    mov r0, #0
.l333_35:
    str r0, [sp, #16]
    movw r0, :lower16:__lasm_rules
    movt r0, :upper16:__lasm_rules
    ldr r0, [r0, #4]
    cmp r0, #0
    beq .l333_36
    ldr r1, [r0, #8]
    add r6, r0, r1
    b .l333_37
.l333_36:
    movw r6, :lower16:.l333_38
    movt r6, :upper16:.l333_38
.l333_37:
    ldr r0, [sp, #8]
    mov r8, #0
    ldr r1, [sp, #12]
    str r7, [sp]
    ldrb r0, [r0]
    orr r0, r1, r0
    clz r0, r0
    lsr r0, r0, #5
    orr r0, r7, r0
    str r0, [sp, #4]
.l333_39:
    ldr r9, [sp, #24]
    cmp r9, #0
    beq .l333_40
    ldr r1, [r4, #20]
    cmp r1, #0
    beq .l333_41
    ldr r0, [r4, #4]
    ldr r3, [r4, #8]
    cmp r0, r3
    bhs .l333_42
    ldr r1, [r4]
    ldrb r7, [r1, r0]
    b .l333_43
.l333_40:
    mov r7, #0
    b .l333_43
.l333_41:
    ldrd r0, r1, [r4]
    ldrb r7, [r0, r1]
    cmp r7, #0
    beq .l333_44
.l333_43:
    sub r0, r7, #65
    cmp r0, #26
    addlo r7, r7, #32
    sub r0, r7, #48
    cmp r0, #10
    blo .l333_45
.l333_46:
    cmp r10, #0
    bne .l333_47
    sub r0, r7, #65
    cmp r0, #26
    mov r0, r7
    addlo r0, r0, #32
    sub r0, r0, #97
    cmp r0, #5
    bls .l333_45
.l333_47:
    ldrb r0, [r6]
    cmp r8, #0
    mov r11, r8
    movwne r11, #1
    cmp r7, r0
    cmpeq r8, #0
    beq .l333_48
.l333_49:
    ldr r0, [sp, #4]
    cmp r0, #0
    bne .l333_50
    movw r0, :lower16:.l333_51
    ldr r3, [sp, #12]
    cmp r11, #0
    ldr r2, [sp, #8]
    movt r0, :upper16:.l333_51
    add r1, sp, #24
    movne r2, r0
    mov r0, r4
    bl __lasm_among
    ldr r5, [sp, #64]
    cmp r0, #0
    beq .l333_50
    cmp r0, #1
    ldr r0, [sp, #16]
    orrne r0, r0, #1
    str r0, [sp, #16]
    b .l333_39
.l333_48:
    ldrb r0, [r6, #1]
    cmp r0, #0
    beq .l333_52
    add r1, sp, #24
    mov r0, r4
    mov r2, r6
    bl __lasm_gap
    cmp r0, #0
    beq .l333_53
    ldr r0, [sp, #20]
    ldr r5, [sp, #64]
    ldr r0, [r0]
    b .l333_54
.l333_42:
    mov r0, r4
    blx r1
    ldr r5, [sp, #64]
    mov r7, r0
    cmp r0, #0
    bpl .l333_43
.l333_44:
    mov r7, #0
    b .l333_46
.l333_52:
    ldr r1, [sp, #20]
    ldr r0, [r1]
    adds r0, r0, #1
    str r0, [r1]
    sub r1, r9, #1
    str r1, [sp, #24]
    bhs .l333_55
.l333_54:
    str r0, [r5]
    mov r8, #1
    b .l333_39
.l333_45:
    ldr r1, [sp, #20]
    ldr r0, [r1]
    add r0, r0, #1
    str r0, [r1]
    sub r0, r9, #1
    str r0, [sp, #24]
    mov r0, #1
    str r0, [sp, #16]
    b .l333_39
.l333_53:
    mov r11, #0
    mov r8, #0
    ldr r5, [sp, #64]
    b .l333_49
.l333_55:
    mov r11, #0
    mov r8, #0
    b .l333_49
.l333_50:
    cmp r11, #0
    ldr r1, [sp]
    ldreq r0, [sp, #20]
    ldr r8, [sp, #16]
    ldreq r0, [r0]
    streq r0, [r5]
    mov r0, #101
    cmp r1, #0
    movwne r0, #112
    cmp r8, #0
    beq .l333_30
    cmp r7, r0
    bne .l333_30
    ldr r1, [sp, #20]
    ldr r5, [sp, #24]
    ldr r0, [r1]
    subs r6, r5, #1
    str r6, [sp, #24]
    add r0, r0, #1
    str r0, [r1]
    beq .l333_56
    ldr r1, [r4, #20]
    cmp r1, #0
    beq .l333_57
    ldr r2, [r4, #8]
    cmp r0, r2
    bhs .l333_58
    ldr r1, [r4]
    ldrb r0, [r1, r0]
    b .l333_59
.l333_56:
    mov r6, #0
    b .l333_60
.l333_57:
    ldr r1, [r4]
    ldrb r0, [r1, r0]
    cmp r0, #0
    beq .l333_60
.l333_59:
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
    cmp r0, #45
    cmpne r0, #43
    ldreq r1, [sp, #20]
    subeq r6, r5, #2
    streq r6, [sp, #24]
    ldreq r0, [r1]
    addeq r0, r0, #1
    streq r0, [r1]
.l333_60:
    add r5, sp, #24
.l333_61:
    cmp r6, #0
    beq .l333_62
    ldr r1, [r4, #20]
    cmp r1, #0
    beq .l333_63
    ldr r0, [r4, #4]
    ldr r3, [r4, #8]
    cmp r0, r3
    bhs .l333_64
    ldr r1, [r4]
    ldrb r0, [r1, r0]
    b .l333_65
.l333_62:
    mov r0, #0
    b .l333_65
.l333_63:
    ldrd r0, r1, [r4]
    ldrb r0, [r0, r1]
    cmp r0, #0
    bne .l333_65
    b .l333_66
.l333_64:
    mov r0, r4
    blx r1
    cmp r0, #0
    bmi .l333_66
.l333_65:
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
    sub r0, r0, #48
    cmp r0, #9
    bhi .l333_66
    ldr r1, [sp, #20]
    sub r6, r6, #1
    str r6, [sp, #24]
    ldr r0, [r1]
    add r0, r0, #1
    str r0, [r1]
    b .l333_61
.l333_66:
    ldr r0, [sp, #12]
    cmp r0, #0
    beq .l333_30
    mov r0, r4
    mov r1, r5
    bl __lasm_own_digit
    cmp r0, #0
    beq .l333_30
    ldr r6, [sp, #24]
    b .l333_61
.l333_58:
    mov r0, r4
    blx r1
    cmp r0, #0
    bpl .l333_59
    b .l333_60
.l333_31:
    cmp r11, #2
    beq .l333_30
    cmp r9, #0
    beq .l333_67
    ldr r1, [r4, #20]
    cmp r1, #0
    beq .l333_68
    ldr r2, [r4, #8]
    cmp r0, r2
    bhs .l333_69
    ldr r1, [r4]
    ldrb r0, [r1, r0]
    b .l333_70
.l333_21:
    mov r9, r8
.l333_20:
    mvn r0, #0
    subs r0, r9, r0
.l333_71:
    movwne r0, #1
    and r8, r7, r0
.l333_30:
    mov r0, r8
    add sp, sp, #28
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l333_33:
    ldr r0, [r4]
    ldrb r0, [r0, r1]
    cmp r0, #0
    bne .l333_32
    mov r10, #1
    b .l333_72
.l333_34:
    mov r0, r4
    blx r2
    ldr r5, [sp, #64]
    cmp r0, #0
    bmi .l333_73
.l333_32:
    sub r1, r0, #65
    mov r10, #1
    cmp r1, #26
    addlo r0, r0, #32
    cmp r0, #120
    bne .l333_72
    ldr r1, [sp, #20]
    mov r10, #0
    mov r7, #1
    ldr r0, [r1]
    add r0, r0, #1
    str r0, [r1]
    sub r0, r11, #2
    str r0, [sp, #24]
    b .l333_22
.l333_67:
    mov r0, #0
    b .l333_70
.l333_73:
    mov r10, #1
    mov r7, #0
.l333_72:
    mov r0, #1
    b .l333_35
.l333_68:
    ldr r1, [r4]
    ldrb r0, [r1, r0]
    cmp r0, #0
    beq .l333_74
.l333_70:
    sub r1, r0, #65
    mov r8, #1
    cmp r1, #26
    addlo r0, r0, #32
    cmp r0, #105
    bne .l333_30
    movw r10, :lower16:.l333_75
    sub r8, r11, #8
    mov r6, #105
    mov r5, #0
    movt r10, :upper16:.l333_75
    mov r7, #0
.l333_76:
    adds r11, r9, r5
    mov r0, #0
    beq .l333_77
    ldr r1, [r4, #20]
    cmp r1, #0
    beq .l333_78
    ldr r0, [r4, #4]
    ldr r3, [r4, #8]
    cmp r0, r3
    bhs .l333_79
    ldr r1, [r4]
    ldrb r0, [r1, r0]
    b .l333_77
.l333_78:
    ldrd r0, r1, [r4]
    ldrb r0, [r0, r1]
    cmp r0, #0
    beq .l333_80
.l333_77:
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
.l333_81:
    cmp r0, r6
    bne .l333_82
    ldr r2, [sp, #20]
    sub r1, r10, r5
    sub r5, r5, #1
    ldrb r6, [r1, #1]
    cmn r5, #5
    ldr r0, [r2]
    add r0, r0, #1
    str r0, [r2]
    clz r0, r6
    lsr r7, r0, #5
    bne .l333_76
    b .l333_83
.l333_79:
    mov r0, r4
    blx r1
    cmp r0, #0
    bpl .l333_77
.l333_80:
    mov r0, #0
    b .l333_81
.l333_83:
    mov r11, r8
.l333_82:
    mvn r0, #0
    subs r0, r11, r0
    b .l333_71
.l333_69:
    mov r0, r4
    blx r1
    cmp r0, #0
    bpl .l333_70
.l333_74:
    mov r8, #1
    b .l333_30
    .section .rodata
.l333_13:
    .asciz "nan"
.l333_23:
    .asciz "inf"
.l333_38:
    .asciz "."
.l333_51:
    .zero 1
.l333_75:
    .asciz "inity"
    .balign 4

__lasm_ungrouped:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    add r11, sp, #28
    sub sp, sp, #12
    mov r4, r1
    mov r1, r0
    sub r0, r2, r0
    mov r10, r3
    add r0, r0, #8
    mov r7, r2
    bic r0, r0, #7
    sub r5, sp, r0
    mov sp, r5
    sub r6, sp, r0
    mov sp, r6
    mov r0, r6
    mov r2, r4
    bl __lasm_plain
    mov r1, r4
    mov r2, r7
    mov r8, r0
    bl __lasm_plain
    mov lr, r0
    mov r0, #0
    cmp r6, lr
    bhs .l334_0
    ldrb r2, [r6]
    sub r1, r2, #48
    cmp r1, #10
    bhs .l334_1
    mov r1, #1
    mov r9, #0
    b .l334_2
.l334_0:
    mov r9, #0
    mov r1, #0
    b .l334_2
.l334_1:
    mvn r3, r6
    sub r12, lr, r6
    add r3, r3, lr
    add r7, r6, #1
    mov r9, #0
.l334_3:
    mov r4, r9
    cmp r3, r9
    strb r2, [r5, r9]
    beq .l334_4
    ldrb r2, [r7, r4]
    add r9, r4, #1
    sub r1, r2, #48
    cmp r1, #10
    bhs .l334_3
    b .l334_5
.l334_4:
    mov r9, r12
.l334_5:
    add r1, r6, r4
    add r6, r1, #1
    mov r1, #0
    cmp r6, lr
    movwlo r1, #1
.l334_2:
    movw r2, :lower16:__lasm_rules
    ldr r3, [r11, #8]
    movt r2, :upper16:__lasm_rules
    ldr r2, [r2, #4]
.l334_6:
    cmp r2, #0
    beq .l334_7
    ldr r7, [r2, #8]
    add r7, r2, r7
    b .l334_8
.l334_7:
    movw r7, :lower16:.l334_9
    movt r7, :upper16:.l334_9
.l334_8:
    ldrb r7, [r7, r0]
    add r0, r0, #1
    cmp r7, #0
    bne .l334_6
    mov r7, #0
    cmp r8, r6
    eor r1, r1, #1
    movwls r7, #1
    orrs r1, r1, r7
    bne .l334_10
    sub r1, r0, #1
    sub r3, r8, r6
    cmp r3, r1
    str r10, [r11, #-36]
    str lr, [r11, #-40]
    bhs .l334_11
    mov r10, r8
    mov r7, r8
    b .l334_12
.l334_10:
    mov r7, r6
    b .l334_13
.l334_11:
    sub r0, r8, r0
    cmp r2, #0
    add r10, r0, #1
    beq .l334_14
    ldr r0, [r2, #8]
    add r2, r2, r0
    b .l334_15
.l334_14:
    movw r2, :lower16:.l334_9
    movt r2, :upper16:.l334_9
.l334_15:
    mov r0, r10
    mov r1, r8
    bl __lasm_next_is
    cmp r0, #0
    mov r7, r10
    moveq r7, r8
    moveq r10, r8
.l334_12:
    mov r4, #0
    cmp r6, r7
    bhs .l334_16
    sub r0, r10, r6
    mov r1, r6
.l334_17:
    ldrb r2, [r1], #1
    sub r2, r2, #48
    cmp r2, #10
    addlo r4, r4, #1
    subs r0, r0, #1
    bne .l334_17
.l334_16:
    add r0, r5, r9
    mov r1, r6
    mov r2, r7
    mov r3, #1
    bl __lasm_ungroup
    ldr lr, [r11, #-40]
    cmp r0, r4
    ldr r10, [r11, #-36]
    add r9, r0, r9
    ldr r3, [r11, #8]
    movne r7, lr
.l334_13:
    cmp r7, lr
    bhs .l334_18
    sub r0, lr, r7
.l334_19:
    ldrb r1, [r7], #1
    subs r0, r0, #1
    strb r1, [r5, r9]
    add r9, r9, #1
    bne .l334_19
.l334_18:
    add r1, r5, r9
    mov r0, r5
    mov r2, r10
    bl __lasm_read
    sub sp, r11, #28
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
    .section .rodata
.l334_9:
    .asciz "."
    .balign 4

__lasm_scan:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #92
    mov r6, r0
    ldrb r0, [r1]
    str r3, [sp, #24]
    cmp r0, #0
    str r2, [sp, #32]
    beq .l335_0
    mov r7, r1
    mov r9, #0
.l335_1:
    bl isspace
    cmp r0, #0
    beq .l335_2
.l335_3:
    ldr r1, [r6, #20]
    cmp r1, #0
    beq .l335_4
    ldr r0, [r6, #4]
    ldr r3, [r6, #8]
    cmp r0, r3
    bhs .l335_5
    ldr r1, [r6]
    ldrb r0, [r1, r0]
    b .l335_6
.l335_4:
    ldrd r0, r1, [r6]
    ldrb r0, [r0, r1]
    cmp r0, #0
    mvneq r0, #0
    b .l335_6
.l335_5:
    mov r0, r6
    blx r1
.l335_6:
    bl isspace
    cmp r0, #0
    beq .l335_7
    ldr r0, [r6, #4]
    add r0, r0, #1
    str r0, [r6, #4]
    b .l335_3
.l335_2:
    ldrb r1, [r7]
    cmp r1, #37
    bne .l335_8
    movw r1, :lower16:__lasm_rules
    movw r0, :lower16:.l335_9
    movt r1, :upper16:__lasm_rules
    movt r0, :upper16:.l335_9
    ldr r1, [r1, #4]
    mov r5, #0
    mov r4, r0
    mov r3, #0
    str r9, [sp, #40]
.l335_10:
    ldrb r2, [r7, #1]!
    mov r11, r3
    mov r3, #1
    cmp r2, #42
    beq .l335_10
    cmp r2, #39
    beq .l335_11
    cmp r2, #73
    bne .l335_12
    mov r5, #1
    mov r3, r11
    b .l335_10
.l335_11:
    cmp r1, #0
    mov r3, r11
    ldrne r2, [r1, #12]
    mov r4, r0
    movne r3, r11
    addne r4, r1, r2
    b .l335_10
.l335_8:
    ldr r2, [r6, #20]
    cmp r2, #0
    beq .l335_13
    ldr r0, [r6, #4]
    ldr r3, [r6, #8]
    cmp r0, r3
    bhs .l335_14
    ldr r2, [r6]
    ldrb r0, [r2, r0]
    b .l335_15
.l335_12:
    sub r0, r2, #48
    cmp r0, #9
    bhi .l335_16
    str r5, [sp, #52]
    mov r5, #0
    str r4, [sp, #48]
.l335_17:
    add r0, r5, r5, lsl #2
    ldrb r10, [r7, #1]!
    add r0, r2, r0, lsl #1
    sub r5, r0, #48
    sub r0, r10, #48
    cmp r0, #10
    mov r2, r10
    blo .l335_17
    b .l335_18
.l335_16:
    str r5, [sp, #52]
    mov r5, #0
    str r4, [sp, #48]
    mov r10, r2
.l335_18:
    add r8, r7, #2
    add r9, r7, #1
    mov r4, #4
    mov r7, #0
.l335_19:
    cmp r10, #109
    bgt .l335_20
    cmp r10, #105
    bgt .l335_21
    cmp r10, #76
    beq .l335_22
    cmp r10, #104
    bne .l335_23
    add r0, r4, r4, lsr #31
    asr r4, r0, #1
    b .l335_24
.l335_20:
    cmp r10, #115
    ble .l335_25
    cmp r10, #116
    cmpne r10, #122
    bne .l335_23
    mov r4, #4
    b .l335_24
.l335_21:
    cmp r10, #106
    beq .l335_26
    cmp r10, #108
    bne .l335_23
    cmp r7, #0
    mov r4, #8
    movweq r4, #4
    add r7, r7, #1
    b .l335_24
.l335_25:
    cmp r10, #113
    bne .l335_27
.l335_26:
    mov r4, #8
    b .l335_24
.l335_22:
    mov r4, #16
.l335_24:
    ldrb r10, [r9], #1
    add r8, r8, #1
    b .l335_19
.l335_27:
    cmp r10, #110
    bne .l335_23
    sub r7, r9, #1
    cmp r11, #0
    bne .l335_28
    ldr r2, [sp, #32]
    mov r12, #0
    ldr r9, [sp, #40]
    ldr r0, [r2]
    add r1, r0, #4
    str r1, [r2]
    ldr r2, [r6, #24]
    ldr r1, [r6, #4]
    ldr r0, [r0]
    cmp r2, #0
    cmpne r1, #0
    bne .l335_29
    mov r2, r1
    b .l335_30
.l335_23:
    and r0, r10, #239
    orr r1, r10, #32
    cmp r0, #67
    str r1, [sp, #28]
    moveq r10, r1
    movweq r7, #1
    uxtb r0, r10
    cmp r0, #91
    cmpne r0, #99
    bne .l335_31
.l335_32:
    ldr r1, [r6, #20]
    cmp r1, #0
    beq .l335_33
    ldr r0, [r6, #4]
    ldr r3, [r6, #8]
    cmp r0, r3
    bhs .l335_34
    ldr r1, [r6]
    ldrb r0, [r1, r0]
    b .l335_35
.l335_36:
    ldr r0, [r6, #4]
    add r0, r0, #1
    str r0, [r6, #4]
.l335_31:
    ldr r1, [r6, #20]
    cmp r1, #0
    beq .l335_37
    ldr r0, [r6, #4]
    ldr r3, [r6, #8]
    cmp r0, r3
    bhs .l335_38
    ldr r1, [r6]
    ldrb r0, [r1, r0]
    b .l335_39
.l335_37:
    ldrd r0, r1, [r6]
    ldrb r0, [r0, r1]
    cmp r0, #0
    mvneq r0, #0
    b .l335_39
.l335_38:
    mov r0, r6
    blx r1
.l335_39:
    bl isspace
    cmp r0, #0
    bne .l335_36
    b .l335_32
.l335_13:
    ldm r6, {r0, r3}
    ldrb r0, [r0, r3]
    cmp r0, #0
    mvneq r0, #0
    b .l335_15
.l335_14:
    mov r0, r6
    blx r2
    ldrb r1, [r7]
.l335_15:
    cmp r0, r1
    bne .l335_40
    ldr r0, [r6, #4]
    add r0, r0, #1
    str r0, [r6, #4]
    b .l335_7
.l335_33:
    ldrd r0, r1, [r6]
    ldrb r0, [r0, r1]
    cmp r0, #0
    bne .l335_35
    b .l335_41
.l335_34:
    mov r0, r6
    blx r1
    cmn r0, #1
    ble .l335_41
.l335_35:
    str r7, [sp, #44]
    sub r7, r9, #1
    cmp r10, #37
    bne .l335_42
    cmp r0, #37
    bne .l335_43
    ldr r0, [r6, #4]
    add r0, r0, #1
    str r0, [r6, #4]
.l335_28:
    ldr r9, [sp, #40]
    b .l335_7
.l335_42:
    mvn r0, #90
    cmp r10, #99
    mvn r12, #-2147483648
    uxtab r0, r0, r10
    movweq r12, #1
    cmp r5, #0
    movne r12, r5
    cmp r0, #24
    bhi .l335_44
    movw r2, #257
    mov r1, #1
    movt r2, #256
    tst r2, r1, lsl r0
    beq .l335_44
    mov lr, #0
    cmp r11, #0
    bne .l335_45
    ldr r2, [sp, #32]
    ldr r0, [r2]
    add r1, r0, #4
    str r1, [r2]
    ldr lr, [r0]
.l335_45:
    cmp r10, #91
    bne .l335_46
    ldrb r0, [r9]
    mov r1, r8
    sub r0, r0, #94
    clz r0, r0
    lsr r0, r0, #5
    ldrb r2, [r9, r0]
.l335_47:
    cmp r2, #0
    beq .l335_43
    ldrb r2, [r1, r0]
    add r1, r1, #1
    cmp r2, #93
    bne .l335_47
    add r0, r1, r0
    sub r7, r0, #1
.l335_46:
    mov r0, #0
    str r11, [sp, #36]
    str r0, [sp, #60]
    str r0, [sp, #56]
    mov r0, #1
    str r0, [sp, #48]
.l335_48:
    ldr r1, [r6, #20]
    cmp r1, #0
    beq .l335_49
    ldr r0, [r6, #4]
    ldr r3, [r6, #8]
    cmp r0, r3
    bhs .l335_50
    ldr r1, [r6]
    ldrb r5, [r1, r0]
    b .l335_51
.l335_49:
    ldrd r0, r1, [r6]
    ldrb r5, [r0, r1]
    cmp r5, #0
    mvneq r5, #0
    b .l335_51
.l335_50:
    mov r0, r6
    mov r4, r12
    mov r5, lr
    blx r1
    mov lr, r5
    mov r12, r4
    mov r5, r0
.l335_51:
    ldr r0, [r6, #24]
    cmp r0, #0
    beq .l335_52
    cmn r5, #1
    ble .l335_52
    and r0, r5, #192
    mov r1, #0
    cmp r0, #128
    bne .l335_53
    b .l335_54
.l335_52:
    cmp r5, #0
    bmi .l335_55
.l335_53:
    cmp r12, #0
    beq .l335_55
    cmp r10, #115
    bne .l335_56
    mov r0, r5
    str r12, [sp, #52]
    mov r4, lr
    bl isspace
    ldr r12, [sp, #52]
    mov lr, r4
    mvn r1, #0
    cmp r0, #0
    beq .l335_54
    b .l335_55
.l335_56:
    mvn r1, #0
    cmp r10, #91
    bne .l335_54
    str r12, [sp, #52]
    mov r4, lr
    ldrb r12, [r9]
    sub r0, r12, #94
    clz r0, r0
    lsr lr, r0, #5
    add r2, r9, lr
    cmp r2, r7
    bhs .l335_57
    mov r3, lr
.l335_58:
    mov r0, r9
    ldrb r1, [r0, r3]!
    cmp r1, #45
    bne .l335_59
    cmp r0, r2
    bls .l335_59
    add r0, r8, r3
    cmp r0, r7
    bhs .l335_59
    add r1, r9, r3
    ldrb r1, [r1, #-1]
    cmp r5, r1
    blt .l335_60
    ldrb r0, [r0]
    cmp r5, r0
    bhi .l335_60
    b .l335_61
.l335_59:
    cmp r5, r1
    beq .l335_61
.l335_60:
    add r3, r3, #1
    add r0, r9, r3
    cmp r0, r7
    blo .l335_58
    b .l335_62
.l335_61:
    subs lr, r12, #94
    movwne lr, #1
.l335_62:
    mvn r1, #0
.l335_57:
    ldr r12, [sp, #52]
    cmp lr, #0
    mov lr, r4
    beq .l335_55
.l335_54:
    mov r0, #0
    cmp lr, #0
    str r0, [sp, #48]
    beq .l335_63
    ldr r0, [sp, #44]
    cmp r0, #0
    beq .l335_64
    mov r11, r1
    add r1, sp, #88
    add r3, sp, #56
    mov r0, lr
    mov r2, #1
    strb r5, [sp, #88]
    mov r4, r12
    mov r5, lr
    bl mbrtowc
    cmn r0, #1
    beq .l335_65
    mov r1, #4
    bic r0, r1, r0, lsr #29
    mov r1, r11
    ldr r11, [sp, #36]
    add r0, r5, r0
    mov r12, r4
    b .l335_63
.l335_64:
    strb r5, [lr], #1
    mov r0, lr
.l335_63:
    add r12, r1, r12
    ldr r1, [r6, #4]
    mov lr, r0
    add r1, r1, #1
    str r1, [r6, #4]
    b .l335_48
.l335_55:
    ldr r0, [sp, #48]
    mov r8, #1
    tst r0, #1
    beq .l335_66
.l335_67:
    ldr r9, [sp, #40]
    mov r1, r9
    b .l335_68
.l335_29:
    ldr r3, [r6]
    mov r2, r1
.l335_69:
    ldrb r5, [r3], #1
    and r5, r5, #192
    cmp r5, #128
    subeq r2, r2, #1
    subs r1, r1, #1
    bne .l335_69
.l335_30:
    cmp r4, #8
    mov r1, #8
    movge r4, r1
    cmp r4, #2
    beq .l335_70
    cmp r4, #4
    beq .l335_71
    cmp r4, #8
    bne .l335_72
    stm r0, {r2, r12}
    b .l335_7
.l335_44:
    sub r0, r10, #65
    ldr r5, [sp, #28]
    cmp r0, #26
    mvn r0, #96
    movhs r5, r10
    uxtab r0, r0, r5
    cmp r0, #23
    bhi .l335_43
    movw r1, #49418
    mov r2, #1
    movt r1, #144
    tst r1, r2, lsl r0
    beq .l335_73
    ldr r1, [r6, #20]
    cmp r5, #112
    movweq r4, #4
    mov r9, #0
    cmp r1, #0
    beq .l335_74
    ldr r0, [r6, #4]
    ldr r3, [r6, #8]
    cmp r0, r3
    bhs .l335_75
    ldr r1, [r6]
    ldrb r8, [r1, r0]
    b .l335_76
.l335_66:
    cmp r10, #99
    mov r0, #0
    cmpne lr, #0
    beq .l335_77
    ldr r1, [sp, #44]
    cmp r1, #0
    strbeq r0, [lr]
    strne r0, [lr]
.l335_77:
    ldr r9, [sp, #40]
    eor r0, r11, #1
    mov r8, #4
    add r9, r9, r0
.l335_78:
    ldr r1, [sp, #16]
    b .l335_68
.l335_71:
    str r2, [r0]
    b .l335_7
.l335_70:
    strh r2, [r0]
    b .l335_7
.l335_72:
    strb r2, [r0]
    b .l335_7
.l335_65:
    ldr r9, [sp, #40]
    mov r8, #1
    cmp r9, #0
    mov r1, r9
    mvneq r1, #0
.l335_68:
    cmp r8, #4
    str r1, [sp, #16]
    bne .l335_79
.l335_7:
    ldrb r0, [r7, #1]!
    mov r1, r9
    cmp r0, #0
    bne .l335_1
    b .l335_79
.l335_73:
    ldr r10, [sp, #52]
    mov r1, #113
    tst r1, r2, lsl r0
    beq .l335_43
    ldr r5, [sp, #48]
    add r0, sp, #88
    ldr r9, [r6, #4]
    mov r1, r12
    str r0, [sp]
    mov r0, r6
    mov r2, r5
    mov r3, r10
    bl __lasm_float_text
    cmp r0, #0
    beq .l335_80
    mov r8, #4
    cmp r11, #0
    beq .l335_81
    ldr r9, [sp, #40]
    b .l335_78
.l335_74:
    ldrd r0, r1, [r6]
    ldrb r8, [r0, r1]
    cmp r8, #0
    beq .l335_82
.l335_76:
    sub r0, r8, #65
    cmp r0, #26
    addlo r8, r8, #32
    b .l335_83
.l335_75:
    mov r0, r6
    mov r10, r12
    blx r1
    mov r12, r10
    mov r9, #0
    mov r8, r0
    cmp r0, #0
    bpl .l335_76
.l335_82:
    mov r8, #0
.l335_83:
    mov lr, #0
    cmp r5, #105
    movne lr, #8
    cmpne r5, #111
    bne .l335_84
.l335_85:
    cmp r8, #45
    str r8, [sp, #12]
    beq .l335_86
    ldr r1, [r6, #20]
    cmp r1, #0
    beq .l335_87
    ldr r0, [r6, #4]
    ldr r3, [r6, #8]
    cmp r0, r3
    bhs .l335_88
    ldr r1, [r6]
    ldrb r0, [r1, r0]
    b .l335_89
.l335_80:
    mov r8, #1
    b .l335_67
.l335_84:
    and r0, r5, #247
    mov lr, #16
    cmp r0, #112
    beq .l335_85
    cmp r5, #98
    mov lr, #10
    movweq lr, #2
    b .l335_85
.l335_87:
    ldrd r0, r1, [r6]
    ldrb r0, [r0, r1]
    cmp r0, #0
    bne .l335_89
    b .l335_90
.l335_88:
    mov r0, r6
    mov r10, r12
    mov r9, lr
    blx r1
    mov lr, r9
    mov r12, r10
    mov r9, #0
    cmp r0, #0
    bmi .l335_90
.l335_89:
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
    cmp r0, #43
    bne .l335_90
.l335_86:
    ldr r0, [r6, #4]
    subs r12, r12, #1
    add r0, r0, #1
    str r0, [r6, #4]
    beq .l335_91
.l335_90:
    ldr r1, [r6, #20]
    cmp r1, #0
    beq .l335_92
    ldr r0, [r6, #4]
    ldr r3, [r6, #8]
    cmp r0, r3
    bhs .l335_93
    ldr r1, [r6]
    ldrb r0, [r1, r0]
    b .l335_94
.l335_92:
    ldrd r0, r1, [r6]
    ldrb r0, [r0, r1]
    mov r1, r12
    cmp r0, #0
    bne .l335_94
    b .l335_95
.l335_91:
    mov r0, #0
    mov r12, #0
    b .l335_94
.l335_93:
    mov r0, r6
    mov r10, r12
    mov r9, lr
    blx r1
    mov lr, r9
    mov r12, r10
    mov r9, #0
    cmp r0, #0
    mov r1, r10
    bmi .l335_95
.l335_94:
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
    cmp r0, #48
    bne .l335_96
    ldr r0, [r6, #4]
    subs r1, r12, #1
    str r1, [sp, #44]
    add r0, r0, #1
    str r0, [r6, #4]
    beq .l335_97
    ldr r1, [r6, #20]
    cmp r1, #0
    beq .l335_98
    ldr r2, [r6, #8]
    cmp r0, r2
    bhs .l335_99
    ldr r1, [r6]
    ldrb r0, [r1, r0]
    b .l335_100
.l335_96:
    mov r1, r12
.l335_95:
    cmp lr, #0
    mov r10, #0
    movweq lr, #10
    mov r12, r1
    b .l335_101
.l335_97:
    mov r0, #0
    b .l335_100
.l335_81:
    ldrb r1, [r5]
    eor r5, r10, #1
    ldr r3, [sp, #44]
    ldr r2, [r6]
    clz r1, r1
    cmp r3, #0
    movwne r3, #1
    cmp r4, #16
    add r0, r2, r9
    movweq r3, #2
    lsr r1, r1, #5
    tst r1, r5
    bne .l335_102
    ldr r12, [sp, #88]
    add r1, sp, #56
    ldr r5, [r6, #4]
    add r3, r3, r3, lsl #1
    str r1, [sp]
    add r1, r2, r12
    add r2, r2, r5
    movw r5, :lower16:__lasm_formats
    movt r5, :upper16:__lasm_formats
    add r3, r5, r3, lsl #2
    bl __lasm_ungrouped
    b .l335_103
.l335_98:
    ldr r1, [r6]
    ldrb r0, [r1, r0]
    cmp r0, #0
    bne .l335_100
    b .l335_104
.l335_99:
    mov r0, r6
    mov r8, r12
    mov r10, lr
    blx r1
    mov r12, r8
    ldr r8, [sp, #12]
    mov lr, r10
    mov r9, #0
    cmp r0, #0
    bmi .l335_104
.l335_100:
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
    tst lr, #10
    cmpeq r0, #120
    beq .l335_105
    cmp lr, #7
    bhi .l335_104
    ldr r1, [sp, #24]
    cmp r1, #0
    beq .l335_104
    cmp r0, #98
    bne .l335_104
    ldr r0, [r6, #4]
    sub r12, r12, #2
    mov lr, #2
    b .l335_106
.l335_104:
    cmp lr, #0
    mov r10, #1
    movweq lr, #8
    ldr r12, [sp, #44]
    b .l335_101
.l335_105:
    ldr r0, [r6, #4]
    sub r12, r12, #2
    mov lr, #16
.l335_106:
    mov r10, #1
    add r0, r0, #1
    str r0, [r6, #4]
.l335_101:
    cmp r4, #8
    mov r0, #0
    mvneq r0, #0
    mvn r1, #0
    str r0, [sp, #44]
    uxtb r0, r5
    cmp r0, #105
    str r9, [sp, #60]
    cmpne r0, #100
    str r9, [sp, #56]
    str r1, [sp, #20]
    bne .l335_107
    ldr r0, [sp, #44]
    lsrs r0, r0, #1
    rrx r1, r1
    adds r3, r1, #1
    adc r2, r0, #0
    cmp r8, #45
    movne r3, r1
    movne r2, r0
    str r3, [sp, #20]
    str r2, [sp, #44]
.l335_107:
    ldr r2, [sp, #48]
    str r5, [sp, #28]
    ldrb r0, [r2]
    cmp r0, #0
    movwne r0, #1
    cmp lr, #10
    bne .l335_108
    ldr r1, [sp, #52]
    orr r0, r1, r0
    tst r0, #1
    beq .l335_108
    ldr r0, [sp, #20]
    mov r1, r12
    str r0, [sp]
    ldr r0, [sp, #44]
    ldr r3, [sp, #52]
    str r0, [sp, #4]
    add r0, sp, #56
    str r0, [sp, #8]
    mov r0, r6
    bl __lasm_apart
    ldr r9, [sp, #56]
    and r1, r0, #1
    mov r8, r10
    ldr r5, [sp, #60]
    orr r8, r1, r10
    ubfx r10, r0, #1, #1
.l335_109:
    cmp r10, #0
    clz r3, r10
    movwne r0, :lower16:__lasm_errno
    movne r1, #34
    movtne r0, :upper16:__lasm_errno
    lsr r3, r3, #5
    strne r1, [r0]
    ldr r1, [sp, #28]
    ldrne r9, [sp, #20]
    sub r0, r1, #100
    sub r1, r1, #105
    clz r0, r0
    clz r1, r1
    ldrne r5, [sp, #44]
    lsr r1, r1, #5
    lsr r0, r0, #5
    orr r2, r0, r1
    rsbs r0, r9, #0
    orr r2, r2, r3
    ldr r3, [sp, #12]
    rsc r1, r5, #0
    sub r3, r3, #45
    clz r3, r3
    lsr r3, r3, #5
    ands r2, r3, r2
    moveq r1, r5
    moveq r0, r9
    cmp r8, #0
    beq .l335_43
    cmp r11, #0
    bne .l335_28
    ldr r5, [sp, #32]
    cmp r4, #8
    ldr r2, [r5]
    add r3, r2, #4
    str r3, [r5]
    ldr r2, [r2]
    mov r3, #8
    movge r4, r3
    cmp r4, #2
    beq .l335_110
    ldr r9, [sp, #40]
    cmp r4, #4
    beq .l335_111
    cmp r4, #8
    strbne r0, [r2]
    strdeq r0, r1, [r2]
    b .l335_112
.l335_108:
    mov r8, r10
    mov r5, #0
    mov r10, #0
.l335_113:
    cmp r12, #0
    mov r0, #0
    beq .l335_114
    ldr r1, [r6, #20]
    cmp r1, #0
    beq .l335_115
    ldr r0, [r6, #4]
    ldr r3, [r6, #8]
    cmp r0, r3
    bhs .l335_116
    ldr r1, [r6]
    ldrb r0, [r1, r0]
    b .l335_114
.l335_115:
    ldrd r0, r1, [r6]
    ldrb r0, [r0, r1]
    cmp r0, #0
    beq .l335_117
.l335_114:
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
    sub r1, r0, #48
    cmp r1, #10
    bhs .l335_118
    b .l335_119
.l335_116:
    mov r0, r6
    str r10, [sp, #48]
    str r8, [sp, #52]
    mov r10, lr
    mov r8, r12
    blx r1
    mov r12, r8
    mov lr, r10
    ldr r8, [sp, #52]
    cmp r0, #0
    ldr r10, [sp, #48]
    bpl .l335_114
.l335_117:
    mov r0, #0
.l335_118:
    sub r1, r0, #65
    cmp r1, #26
    addlo r0, r0, #32
    sub r1, r0, #97
    cmp r1, #5
    bhi .l335_109
    sub r1, r0, #87
.l335_119:
    cmp r1, lr
    bhs .l335_109
    umull r9, r0, r9, lr
    mov r8, #1
    umull r2, r3, r5, lr
    adds r5, r0, r2
    mov r2, #0
    adc r0, r2, #0
    cmp r3, #0
    movwne r3, #1
    orrs r0, r3, r0
    beq .l335_120
    mov r10, #1
    b .l335_121
.l335_120:
    adds r9, r9, r1
    ldr r1, [sp, #20]
    adcs r5, r5, #0
    adc r0, r2, #0
    subs r1, r1, r9
    ldr r1, [sp, #44]
    sbcs r1, r1, r5
    movwlo r10, #1
    cmp r0, #0
    movwne r10, #1
.l335_121:
    ldr r0, [r6, #4]
    sub r12, r12, #1
    add r0, r0, #1
    str r0, [r6, #4]
    b .l335_113
.l335_111:
    str r0, [r2]
    b .l335_112
.l335_110:
    ldr r9, [sp, #40]
    strh r0, [r2]
.l335_112:
    add r9, r9, #1
    b .l335_7
.l335_102:
    ldr r1, [r6, #4]
    add r1, r2, r1
    add r2, r3, r3, lsl #1
    movw r3, :lower16:__lasm_formats
    movt r3, :upper16:__lasm_formats
    add r2, r3, r2, lsl #2
    add r3, sp, #56
    bl __lasm_read
.l335_103:
    ldr r3, [sp, #32]
    cmp r4, #16
    ldr r9, [sp, #40]
    ldr r1, [sp, #56]
    ldr r0, [r3]
    add r2, r0, #4
    str r2, [r3]
    ldr r0, [r0]
    beq .l335_122
    ldr r2, [sp, #44]
    cmp r2, #0
    beq .l335_123
.l335_122:
    cmp r1, #3
    beq .l335_124
    movw r3, #0
    mov r2, #0
    movt r3, #32752
    cmp r1, #2
    beq .l335_125
    cmp r1, #1
    bne .l335_126
    ldr r1, [sp, #64]
    cmn r1, #-2147483647
    beq .l335_125
    movw r5, #1022
    ldr r3, [sp, #72]
    add r1, r1, r5
    ldr r2, [sp, #68]
    add r3, r3, r1, lsl #20
    b .l335_125
.l335_124:
    ldr r3, [sp, #72]
    movw r1, #4095
    ldr r2, [sp, #68]
    bfi r3, r1, #19, #13
    b .l335_125
.l335_126:
    mov r3, #0
.l335_125:
    ldr r1, [sp, #60]
    orr r3, r3, r1, lsl #31
    strd r2, r3, [r0]
.l335_127:
    add r9, r9, #1
    b .l335_78
.l335_123:
    movw r2, #0
    cmp r1, #3
    movt r2, #32640
    beq .l335_128
    cmp r1, #2
    beq .l335_129
    cmp r1, #1
    bne .l335_130
    ldr r1, [sp, #64]
    cmn r1, #-2147483647
    ldrne r2, [sp, #68]
    addne r1, r2, r1, lsl #23
    addne r2, r1, #1056964608
    b .l335_129
.l335_128:
    ldr r1, [sp, #68]
    bfc r1, #22, #10
    add r1, r2, r1
    add r2, r1, #4194304
    b .l335_129
.l335_130:
    mov r2, #0
.l335_129:
    ldr r1, [sp, #60]
    orr r1, r2, r1, lsl #31
    str r1, [r0]
    b .l335_127
.l335_0:
    mov r1, #0
    b .l335_79
.l335_43:
    ldr r1, [sp, #40]
    b .l335_79
.l335_40:
    cmp r9, #0
    mov r1, r9
    mvneq r1, #0
    cmn r0, #1
    movgt r1, r9
    b .l335_79
.l335_41:
    ldr r1, [sp, #40]
    cmp r1, #0
    mvneq r1, #0
.l335_79:
    mov r0, r1
    add sp, sp, #92
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
    .section .rodata
.l335_9:
    .zero 1
    .balign 4

__lasm_more:
    push {r4, r5, r6, lr}
    mov r5, r0
    ldr r0, [r0, #16]
    bl fgetc
    mov r4, r0
    cmp r0, #0
    bmi .l336_0
    ldrd r2, r3, [r5, #8]
    ldr r0, [r5]
    cmp r2, r3
    bne .l336_1
    lsl r6, r2, #1
    cmp r2, #0
    movweq r6, #256
    mov r1, r6
    bl realloc
    cmp r0, #0
    beq .l336_2
    ldr r2, [r5, #8]
    str r6, [r5, #12]
    str r0, [r5]
.l336_1:
    add r1, r2, #1
    str r1, [r5, #8]
    strb r4, [r0, r2]
.l336_0:
    mov r0, r4
    pop {r4, r5, r6, pc}
.l336_2:
    ldr r1, [r5, #16]
    mov r0, r4
    bl ungetc
    mvn r4, #0
    b .l336_0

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
    bhs .l337_0
    ldr r1, [sp, #4]
    ldrb r0, [r1, r0]
    mov r1, r4
    bl ungetc
.l337_0:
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
    beq .l356_0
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
.l356_0:
    cmp r8, #0
    cmppl r6, #0
    bmi .l356_1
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
    beq .l356_2
    add r7, r6, #1
    mov r0, #0
    ldr r10, [r11, #8]
    mov r8, #0
    mov r1, r7
    bl realloc
    cmp r0, #0
    beq .l356_3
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
    b .l356_3
.l356_2:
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
.l356_3:
    ldr sp, [r11, #-72]
.l356_1:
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
    movw r4, :lower16:.l376_0
    cmp r1, #0
    movt r4, :upper16:.l376_0
    movw lr, :lower16:__lasm_wide_state
    moveq r0, r1
    movweq r2, #1
    movne r4, r1
    movt lr, :upper16:__lasm_wide_state
    cmp r3, #0
    mvn r12, #1
    movne lr, r3
    cmp r2, #0
    beq .l376_1
    ldr r3, [lr, #4]
    cmp r3, #0
    beq .l376_2
    ldr r6, [lr]
    mov r5, #0
.l376_3:
    add r12, r3, r5
    add r1, r4, r5
    sub r4, r2, r5
    sub r9, r12, r2
    add r2, r3, r3, lsl #1
    mvn r5, #5
    mvn r10, #-1073741761
    add r2, r5, r2, lsl #1
.l376_4:
    mov r8, r6
    cmp r4, #0
    beq .l376_5
    ldrb r5, [r1]
    and r6, r5, #192
    cmp r6, #128
    bne .l376_6
    and r6, r10, r8, lsl #6
    and r7, r8, #-16777216
    orr r6, r6, r7
    and r5, r5, #63
    orr r6, r6, r5
    cmp r3, r8, lsr #24
    bic r11, r6, #-16777216
    bne .l376_7
    uxtb r5, r3
    lsl r7, r11, r2
    cmp r5, #3
    beq .l376_8
    cmp r5, #2
    bne .l376_7
    cmp r7, #2048
    blo .l376_6
    bfc r7, #0, #11
    cmp r7, #55296
    bne .l376_7
    b .l376_6
.l376_8:
    sub r5, r7, #1114112
    cmn r5, #1048576
    blo .l376_6
.l376_7:
    subs r3, r3, #1
    add r1, r1, #1
    sub r4, r4, #1
    sub r2, r2, #6
    bne .l376_4
    mov r1, #0
    cmp r0, #0
    str r1, [lr]
    str r1, [lr, #4]
    strne r11, [r0]
    b .l376_1
.l376_2:
    ldrsb r1, [r4]
    cmp r1, #0
    uxtb r12, r1
    bmi .l376_9
    cmp r0, #0
    strne r12, [r0]
    cmp r12, #0
    movwne r12, #1
    b .l376_1
.l376_5:
    strd r8, r9, [lr]
    mvn r12, #1
    b .l376_1
.l376_9:
    cmp r12, #194
    bhs .l376_10
.l376_6:
    mov r0, #0
    mov r1, #84
    str r0, [lr]
    mvn r12, #0
    str r0, [lr, #4]
    movw r0, :lower16:__lasm_errno
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
.l376_1:
    mov r0, r12
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l376_10:
    cmp r12, #224
    mov r3, #1
    movhs r3, #2
    mov r5, #1
    cmphs r12, #240
    bhs .l376_11
.l376_12:
    mov r1, #63
    and r1, r12, r1, lsr r3
    orr r6, r1, r3, lsl #24
    b .l376_3
.l376_11:
    mov r3, #3
    cmp r12, #244
    bhi .l376_6
    b .l376_12
    .section .rodata
.l376_0:
    .zero 1
    .balign 4

wcrtomb:
    mov r12, #1
    cmp r0, #0
    beq .l377_0
    cmp r1, #127
    bhi .l377_1
    strb r1, [r0]
    b .l377_0
.l377_1:
    lsr r2, r1, #16
    cmp r2, #16
    bhi .l377_2
    mov r2, r1
    bfc r2, #0, #11
    cmp r2, #55296
    beq .l377_2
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
.l377_3:
    lsr r4, r1, r2
    sub r2, r2, #6
    bfi r4, lr, #6, #26
    strb r4, [r0], #1
    subs r3, r3, #1
    bne .l377_3
    pop {r4, lr}
    b .l377_0
.l377_2:
    movw r0, :lower16:__lasm_errno
    mov r1, #84
    movt r0, :upper16:__lasm_errno
    mvn r12, #0
    str r1, [r0]
.l377_0:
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
    beq .l381_0
    mov r3, sp
    bl mbrtowc
    orr r3, r0, r0, asr #31
.l381_0:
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
    beq .l382_0
    mov r3, sp
    bl mbrtowc
    orr r0, r0, r0, asr #31
.l382_0:
    add sp, sp, #8
    pop {r11, pc}

wctomb:
    cmp r0, #0
    moveq r0, #0
    bxeq lr
.l383_0:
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
    bne .l384_0
    cmp r6, r5
    bhs .l384_0
    ldr r9, [sp, #40]
    mov r11, r3
    mov r10, sp
.l384_1:
    sub r2, r5, r6
    mov r0, r10
    mov r1, r6
    mov r3, r9
    bl mbrtowc
    cmn r0, #2
    beq .l384_2
    cmn r0, #1
    ble .l384_3
    cmp r7, #0
    beq .l384_4
    ldr r1, [sp]
    cmp r0, #0
    str r1, [r7, r4, lsl #2]
    bne .l384_5
    b .l384_6
.l384_4:
    cmp r0, #0
    beq .l384_7
.l384_5:
    add r4, r4, #1
    clz r2, r7
    cmp r4, r11
    mov r1, #0
    movwlo r1, #1
    lsr r2, r2, #5
    orr r1, r2, r1
    add r6, r6, r0
    cmp r1, #1
    bne .l384_0
    cmp r6, r5
    blo .l384_1
    b .l384_0
.l384_2:
    mov r6, r5
    b .l384_0
.l384_3:
    mvn r4, #0
.l384_0:
    cmp r7, #0
    strne r6, [r8]
.l384_7:
    mov r0, r4
    add sp, sp, #4
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l384_6:
    mov r6, #0
    str r6, [r8]
    b .l384_7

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
    beq .l387_0
    mov r9, r3
    mov r7, r2
    mov r11, #0
    mov r4, sp
.l387_1:
    ldr r1, [r6]
    mov r0, r4
    bl wcrtomb
    cmn r0, #1
    ble .l387_2
    mov r1, r0
    add r0, r0, r11
    cmp r10, #0
    cmpne r0, r9
    bhi .l387_3
    cmp r10, #0
    cmpne r1, #0
    beq .l387_4
    add r2, r10, r11
    mov r3, #0
.l387_5:
    ldrb r5, [r4, r3]
    strb r5, [r2, r3]
    add r3, r3, #1
    cmp r3, r1
    blt .l387_5
.l387_4:
    ldr r1, [r6]
    cmp r1, #0
    beq .l387_6
    subs r7, r7, #1
    add r6, r6, #4
    mov r11, r0
    bne .l387_1
    b .l387_7
.l387_0:
    mov r0, #0
    b .l387_7
.l387_2:
    mvn r0, #0
.l387_7:
    cmp r10, #0
    bne .l387_8
    b .l387_9
.l387_6:
    mov r6, #0
    cmp r10, #0
    mov r0, r11
    strne r6, [r8]
    b .l387_9
.l387_3:
    mov r0, r11
.l387_8:
    str r6, [r8]
.l387_9:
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
.l394_0:
    ldr r2, [r0, r1, lsl #2]
    add r1, r1, #1
    cmp r2, #0
    bne .l394_0
    sub r0, r1, #1
    bx lr

wcsnlen:
    cmp r1, #0
    moveq r0, #0
    bxeq lr
.l395_0:
    mov r2, r0
    mov r0, #0
.l395_1:
    ldr r3, [r2, r0, lsl #2]
    cmp r3, #0
    bxeq lr
.l395_2:
    add r0, r0, #1
    cmp r1, r0
    bne .l395_1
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
.l398_0:
    mov r3, r0
.l398_1:
    str r1, [r3], #4
    subs r2, r2, #1
    bne .l398_1
    bx lr

wmemchr:
    mov r12, r0
    mov r0, #0
    cmp r2, #0
    bxeq lr
.l399_0:
    ldr r3, [r12]
    cmp r3, r1
    moveq r0, r12
    bxeq lr
.l399_1:
    add r12, r12, #4
    subs r2, r2, #1
    bne .l399_0
    bx lr

wmemcmp:
    push {r11, lr}
    mov lr, r0
    mov r0, #0
    cmp r2, #0
    popeq {r11, pc}
.l400_0:
    ldr r12, [r1]
    ldr r3, [lr]
    cmp r3, r12
    bne .l400_1
    add r1, r1, #4
    add lr, lr, #4
    subs r2, r2, #1
    bne .l400_0
    pop {r11, pc}
.l400_1:
    mov r0, #1
    mvnlo r0, #0
    pop {r11, pc}

wcpcpy:
    ldr r2, [r1]
    str r2, [r0]
    cmp r2, #0
    bxeq lr
.l401_0:
    add r1, r1, #4
.l401_1:
    ldr r2, [r1], #4
    str r2, [r0, #4]!
    cmp r2, #0
    bne .l401_1
    bx lr

wcscpy:
    ldr r2, [r1]
    str r2, [r0]
    cmp r2, #0
    bxeq lr
.l402_0:
    add r2, r0, #4
    add r1, r1, #4
.l402_1:
    ldr r3, [r1], #4
    str r3, [r2], #4
    cmp r3, #0
    bne .l402_1
    bx lr

wcsncpy:
    mov r3, #0
    cmp r2, #0
    beq .l403_0
.l403_1:
    ldr r12, [r1, r3, lsl #2]
    cmp r12, #0
    beq .l403_0
    str r12, [r0, r3, lsl #2]
    add r3, r3, #1
    cmp r2, r3
    bne .l403_1
    b .l403_2
.l403_0:
    cmp r2, r3
    bxls lr
.l403_3:
    add r1, r0, r3, lsl #2
    sub r2, r2, r3
    mov r3, #0
.l403_4:
    str r3, [r1], #4
    subs r2, r2, #1
    bne .l403_4
.l403_2:
    bx lr

wcscat:
    mov r2, r0
.l404_0:
    ldr r3, [r2], #4
    cmp r3, #0
    bne .l404_0
    ldr r3, [r1]
    str r3, [r2, #-4]
    cmp r3, #0
    bxeq lr
.l404_1:
    add r1, r1, #4
.l404_2:
    ldr r3, [r1], #4
    str r3, [r2], #4
    cmp r3, #0
    bne .l404_2
    bx lr

wcsncat:
    push {r4, r5, r6, r7, r11, lr}
    sub r5, r0, #4
    mov r4, r0
.l405_0:
    ldr r0, [r5, #4]!
    cmp r0, #0
    bne .l405_0
    mov r6, #0
    cmp r2, #0
    mov r7, #0
    beq .l405_1
.l405_2:
    ldr r0, [r1, r7, lsl #2]
    cmp r0, #0
    beq .l405_1
    add r7, r7, #1
    cmp r2, r7
    bne .l405_2
    mov r7, r2
.l405_1:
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
.l406_0:
    push {r11, lr}
    sub r12, r2, #1
.l406_1:
    ldr lr, [r1]
    ldr r2, [r3]
    cmp r2, lr
    bne .l406_2
    cmp r2, #0
    beq .l406_3
    sub r2, r12, #1
    add r1, r1, #4
    add r3, r3, #4
    cmp r12, #0
    mov r12, r2
    bne .l406_1
    b .l406_3
.l406_2:
    mov r0, #1
    mvnlo r0, #0
.l406_3:
    pop {r11, lr}
    bx lr

wcscmp:
    mov r3, #0
.l407_0:
    ldr r12, [r1, -r3, lsl #2]
    ldr r2, [r0, -r3, lsl #2]
    cmp r2, r12
    bne .l407_1
    mov r12, #0
    cmp r2, #0
    beq .l407_2
    sub r2, r3, #1
    cmp r3, #2
    mov r3, r2
    bne .l407_0
    b .l407_2
.l407_1:
    mov r12, #1
    mvnlo r12, #0
.l407_2:
    mov r0, r12
    bx lr

wcschr:
    ldr r2, [r0]
.l408_0:
    cmp r2, r1
    bxeq lr
.l408_1:
    cmp r2, #0
    beq .l408_2
    ldr r2, [r0, #4]!
    b .l408_0
.l408_2:
    mov r0, #0
    bx lr

wcsrchr:
    mov r12, r0
    mov r0, #0
    mov r3, r12
.l409_0:
    ldr r2, [r3], #4
    cmp r2, r1
    moveq r0, r12
    cmp r2, #0
    mov r12, r3
    bne .l409_0
    bx lr

wcsspn:
    ldr r3, [r0]
    cmp r3, #0
    moveq r0, #0
    bxeq lr
.l410_0:
    push {r4, lr}
    ldr lr, [r1], #4
    mov r12, r0
    mov r0, #0
.l410_1:
    cmp lr, r3
    beq .l410_2
    mov r2, r1
    mov r4, lr
.l410_3:
    cmp r4, #0
    beq .l410_4
    ldr r4, [r2], #4
    cmp r4, r3
    bne .l410_3
.l410_2:
    add r0, r0, #1
    ldr r3, [r12, r0, lsl #2]
    cmp r3, #0
    bne .l410_1
.l410_4:
    pop {r4, pc}

wcscspn:
    ldr r3, [r0]
    cmp r3, #0
    moveq r0, #0
    bxeq lr
.l411_0:
    push {r4, lr}
    ldr lr, [r1], #4
    mov r12, r0
    mov r0, #0
.l411_1:
    cmp lr, r3
    beq .l411_2
    mov r2, r1
    mov r4, lr
.l411_3:
    cmp r4, #0
    beq .l411_4
    ldr r4, [r2], #4
    cmp r4, r3
    bne .l411_3
    b .l411_2
.l411_4:
    add r0, r0, #1
    ldr r3, [r12, r0, lsl #2]
    cmp r3, #0
    bne .l411_1
.l411_2:
    pop {r4, pc}

wcspbrk:
    push {r4, lr}
    ldr r3, [r0]
    cmp r3, #0
    beq .l412_0
    ldr r12, [r1], #4
    mov lr, #0
.l412_1:
    cmp r12, r3
    beq .l412_2
    mov r2, r1
    mov r4, r12
.l412_3:
    cmp r4, #0
    beq .l412_4
    ldr r4, [r2], #4
    cmp r4, r3
    bne .l412_3
    b .l412_2
.l412_4:
    add lr, lr, #1
    ldr r3, [r0, lr, lsl #2]
    cmp r3, #0
    bne .l412_1
    b .l412_2
.l412_0:
    mov lr, #0
.l412_2:
    ldr r1, [r0, lr, lsl #2]!
    cmp r1, #0
    moveq r0, r1
    pop {r4, pc}

wcsstr:
    push {r11, lr}
    mov r2, #2
    mov r3, r1
.l413_0:
    ldr r12, [r3], #4
    sub r2, r2, #1
    cmp r12, #0
    bne .l413_0
    cmp r2, #1
    popeq {r11, pc}
.l413_1:
    rsb r12, r2, #0
.l413_2:
    mov r3, #0
.l413_3:
    ldr lr, [r0, r3, lsl #2]
    ldr r2, [r1, r3, lsl #2]
    cmp lr, r2
    bne .l413_4
    cmp lr, #0
    beq .l413_5
    add r2, r3, #1
    cmp r12, r3
    mov r3, r2
    bne .l413_3
    b .l413_5
.l413_4:
    ldr r2, [r0]
    cmp r2, #0
    beq .l413_6
    add r0, r0, #4
    b .l413_2
.l413_6:
    mov r0, #0
.l413_5:
    pop {r11, pc}

wcstok:
    cmp r0, #0
    ldreq r0, [r2]
    cmpeq r0, #0
    moveq r0, #0
    bxeq lr
.l414_0:
    push {r4, r5, r11, lr}
    ldr r3, [r0]
    cmp r3, #0
    beq .l414_1
    ldr lr, [r1]
    mov r12, #0
.l414_2:
    cmp lr, r3
    beq .l414_3
    mov r4, #4
    mov r5, lr
.l414_4:
    cmp r5, #0
    beq .l414_5
    ldr r5, [r1, r4]
    add r4, r4, #4
    cmp r5, r3
    bne .l414_4
.l414_3:
    add r12, r12, #1
    ldr r3, [r0, r12, lsl #2]
    cmp r3, #0
    bne .l414_2
.l414_1:
    mov r0, #0
    str r0, [r2]
    pop {r4, r5, r11, pc}
.l414_5:
    ldr lr, [r1], #4
    add r0, r0, r12, lsl #2
    mov r12, #0
.l414_6:
    cmp lr, r3
    beq .l414_7
    mov r4, r1
    mov r5, lr
.l414_8:
    cmp r5, #0
    beq .l414_9
    ldr r5, [r4], #4
    cmp r5, r3
    bne .l414_8
    b .l414_7
.l414_9:
    add r12, r12, #1
    ldr r3, [r0, r12, lsl #2]
    cmp r3, #0
    bne .l414_6
.l414_7:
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
.l415_0:
    ldr r0, [r4, r5]
    add r5, r5, #4
    cmp r0, #0
    bne .l415_0
    mov r0, r5
    bl malloc
    cmp r0, #0
    beq .l415_1
    mov r1, r4
    mov r2, r5
    pop {r4, r5, r11, lr}
    b memcpy
.l415_1:
    mov r0, #0
    pop {r4, r5, r11, pc}

__lasm_in_class:
    movw r3, :lower16:__lasm_utf8
    mov r12, #0
    movt r3, :upper16:__lasm_utf8
    ldr r3, [r3]
    cmp r3, #0
    beq .l416_0
    cmp r2, #1
    blt .l416_0
    push {r4, lr}
    mov lr, #0
    mov r12, #1
.l416_1:
    add r3, lr, r2
    add r3, r3, r3, lsr #31
    asr r4, r3, #1
    ldr r4, [r1, r4, lsl #2]
    cmp r4, r0
    addls lr, r12, r3, asr #1
    asrhi r2, r3, #1
    cmp lr, r2
    blt .l416_1
    and r12, lr, #1
    pop {r4, lr}
.l416_0:
    mov r0, r12
    bx lr

__lasm_other_case:
    movw r3, :lower16:__lasm_utf8
    movt r3, :upper16:__lasm_utf8
    ldr r3, [r3]
    cmp r3, #0
    bxeq lr
.l417_0:
    push {r4, r5, r6, lr}
    mov lr, #0
    cmp r2, #1
    blt .l417_1
    mov r12, #1
    mov r3, r2
.l417_2:
    add r4, r3, lr
    add r4, r4, r4, lsr #31
    asr r5, r4, #1
    add r6, r1, r5, lsl #4
    ldr r6, [r6, #4]
    cmp r6, r0
    addlo lr, r12, r4, asr #1
    movhs r3, r5
    cmp lr, r3
    blt .l417_2
.l417_1:
    cmp lr, r2
    bge .l417_3
    add r1, r1, lr, lsl #4
    ldr r2, [r1]
    cmp r0, r2
    blo .l417_3
    ldr r3, [r1, #8]
    sub r2, r0, r2
    udiv r6, r2, r3
    mls r2, r6, r3, r2
    cmp r2, #0
    ldreq r1, [r1, #12]
    addeq r0, r1, r0
.l417_3:
    pop {r4, r5, r6, lr}
    bx lr

towlower:
    cmp r0, #128
    blo .l418_0
    movw r1, :lower16:__lasm_to_lower
    mov r2, #182
    movt r1, :upper16:__lasm_to_lower
    b __lasm_other_case
.l418_0:
    sub r1, r0, #91
    cmn r1, #26
    bxlo lr
.l418_1:
    movw r1, :lower16:__lasm_alphabet
    eor r2, r0, #73
    movt r1, :upper16:__lasm_alphabet
    orr r0, r0, #32
    ldr r1, [r1]
    eor r1, r1, #1
    orrs r1, r2, r1
    movweq r0, #305
    bx lr

towupper:
    cmp r0, #128
    blo .l419_0
    movw r1, :lower16:__lasm_to_upper
    mov r2, #200
    movt r1, :upper16:__lasm_to_upper
    b __lasm_other_case
.l419_0:
    sub r1, r0, #123
    cmn r1, #26
    bxlo lr
.l419_1:
    movw r1, :lower16:__lasm_alphabet
    eor r2, r0, #105
    movt r1, :upper16:__lasm_alphabet
    sub r0, r0, #32
    ldr r1, [r1]
    eor r1, r1, #1
    orrs r1, r2, r1
    movweq r0, #304
    bx lr

iswupper:
    cmp r0, #127
    bhi .l420_0
    sub r1, r0, #65
    mov r0, #0
    cmp r1, #26
    movwlo r0, #1
    bx lr
.l420_0:
    movw r1, :lower16:__lasm_wide_upper
    movw r2, #1308
    movt r1, :upper16:__lasm_wide_upper
    b __lasm_in_class

iswlower:
    cmp r0, #127
    bhi .l421_0
    sub r1, r0, #97
    mov r0, #0
    cmp r1, #26
    movwlo r0, #1
    bx lr
.l421_0:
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
    bhi .l423_0
    orr r0, r0, #32
    sub r1, r0, #97
    mov r0, #0
    cmp r1, #26
    movwlo r0, #1
    bx lr
.l423_0:
    movw r1, :lower16:__lasm_wide_alpha
    movw r2, #1544
    movt r1, :upper16:__lasm_wide_alpha
    b __lasm_in_class

iswalnum:
    sub r2, r0, #58
    mov r1, #1
    cmn r2, #11
    bhi .l424_0
    cmp r0, #127
    bhi .l424_1
    orr r0, r0, #32
    mov r1, #0
    sub r0, r0, #97
    cmp r0, #26
    movwlo r1, #1
.l424_0:
    mov r0, r1
    bx lr
.l424_1:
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
    cmp r0, #128
    blo .l426_0
    movw r1, :lower16:__lasm_utf8
    movt r1, :upper16:__lasm_utf8
    ldr r1, [r1]
    cmp r1, #0
    beq .l426_0
    mov r1, #1
    cmp r0, #5760
    beq .l426_1
    movw r2, #8199
    cmp r0, r2
    beq .l426_2
    sub r2, r0, #8192
    cmp r2, #11
    blo .l426_1
.l426_2:
    movw r2, #8232
    sub r2, r0, r2
    cmp r2, #2
    blo .l426_1
    movw r2, #8287
    cmp r0, r2
    cmpne r0, #12288
    beq .l426_1
    movw r1, :lower16:__lasm_alphabet
    movw r2, #4961
    movt r1, :upper16:__lasm_alphabet
    eor r0, r0, r2
    ldr r1, [r1]
    eor r1, r1, #2
    orr r0, r0, r1
    clz r0, r0
    lsr r1, r0, #5
    b .l426_1
.l426_0:
    sub r1, r0, #9
    sub r0, r0, #32
    clz r0, r0
    mov r2, #0
    cmp r1, #5
    movwlo r2, #1
    lsr r0, r0, #5
    orr r1, r0, r2
.l426_1:
    mov r0, r1
    bx lr

iswblank:
    cmp r0, #127
    bhi .l427_0
    sub r1, r0, #32
    sub r0, r0, #9
    clz r0, r0
    clz r1, r1
    lsr r0, r0, #5
    lsr r1, r1, #5
    orr r0, r1, r0
    bx lr
.l427_0:
    push {r4, lr}
    lsr r1, r0, #1
    movw r2, #4116
    subs r1, r1, r2
    movw r2, #4961
    movwne r1, #1
    subs r2, r0, r2
    movwne r2, #1
    and r4, r2, r1
    bl iswspace
    cmp r0, #0
    movwne r0, #1
    and r0, r4, r0
    pop {r4, pc}

iswcntrl:
    mov r1, #1
    cmp r0, #32
    blo .l428_0
    cmp r0, #127
    beq .l428_0
    movw r1, :lower16:__lasm_utf8
    movt r1, :upper16:__lasm_utf8
    ldr r1, [r1]
    cmp r1, #0
    beq .l428_1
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
    b .l428_0
.l428_1:
    mov r1, #0
.l428_0:
    mov r0, r1
    bx lr

iswgraph:
    cmp r0, #127
    bhi .l429_0
    sub r1, r0, #33
    mov r0, #0
    cmp r1, #94
    movwlo r0, #1
    bx lr
.l429_0:
    movw r1, :lower16:__lasm_wide_graph
    movw r2, #1426
    movt r1, :upper16:__lasm_wide_graph
    b __lasm_in_class

iswprint:
    push {r4, lr}
    mov r4, r0
    cmp r0, #127
    bhi .l430_0
    sub r1, r4, #32
    mov r0, #0
    cmp r1, #95
    movwlo r0, #1
    pop {r4, pc}
.l430_0:
    movw r1, :lower16:__lasm_wide_graph
    mov r0, r4
    movt r1, :upper16:__lasm_wide_graph
    movw r2, #1426
    bl __lasm_in_class
    mov r1, r0
    mov r0, #1
    cmp r1, #0
    popne {r4, pc}
.l430_1:
    mov r0, r4
    pop {r4, lr}
    b iswblank

iswpunct:
    push {r4, lr}
    mov r4, r0
    cmp r0, #127
    bhi .l431_0
    sub r1, r4, #33
    mov r0, #0
    cmp r1, #94
    movwlo r0, #1
    b .l431_1
.l431_0:
    movw r1, :lower16:__lasm_wide_graph
    mov r0, r4
    movt r1, :upper16:__lasm_wide_graph
    movw r2, #1426
    bl __lasm_in_class
.l431_1:
    cmp r0, #0
    beq .l431_2
    mov r0, r4
    bl iswalnum
    eor r0, r0, #1
    pop {r4, pc}
.l431_2:
    mov r0, #0
    pop {r4, pc}

wcwidth:
    push {r4, lr}
    mov r4, r0
    cmp r0, #127
    bhi .l432_0
    cmp r4, #0
    sub r0, r4, #32
    mvnne r4, #0
    cmp r0, #95
    movwlo r4, #1
    mov r0, r4
    pop {r4, pc}
.l432_0:
    movw r1, :lower16:__lasm_wide_none
    mov r0, r4
    movt r1, :upper16:__lasm_wide_none
    mov r2, #712
    bl __lasm_in_class
    mov r1, r0
    mov r0, #0
    cmp r1, #0
    beq .l432_1
    pop {r4, pc}
.l432_1:
    movw r1, :lower16:__lasm_wide_double
    mov r0, r4
    movt r1, :upper16:__lasm_wide_double
    mov r2, #254
    bl __lasm_in_class
    mov r1, r0
    mov r0, #2
    cmp r1, #0
    popne {r4, pc}
.l432_2:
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
    beq .l433_0
    mov r5, r1
    mov r6, r0
    mov r4, #0
.l433_1:
    ldr r0, [r6]
    cmp r0, #0
    beq .l433_2
    bl wcwidth
    cmp r0, #0
    bmi .l433_3
    subs r5, r5, #1
    add r4, r0, r4
    add r6, r6, #4
    bne .l433_1
    b .l433_2
.l433_0:
    mov r4, #0
    b .l433_2
.l433_3:
    mvn r4, #0
.l433_2:
    mov r0, r4
    pop {r4, r5, r6, pc}

wctype:
    push {r4, r5, r6, lr}
    movw r6, :lower16:__lasm_class_names
    mov r5, r0
    mov r4, #1
    movt r6, :upper16:__lasm_class_names
.l434_0:
    mov r0, r5
    mov r1, r6
    bl strcmp
    cmp r0, #0
    beq .l434_1
    add r4, r4, #1
    add r6, r6, #8
    cmp r4, #13
    bne .l434_0
    mov r4, #0
.l434_1:
    mov r0, r4
    pop {r4, r5, r6, pc}

iswctype:
    cmp r1, #6
    bgt .l435_0
    cmp r1, #3
    bgt .l435_1
    cmp r1, #1
    beq .l435_2
    cmp r1, #2
    beq .l435_3
    cmp r1, #3
    mov r1, #0
    bne .l435_4
    b iswblank
.l435_0:
    cmp r1, #9
    bgt .l435_5
    cmp r1, #7
    beq .l435_6
    cmp r1, #8
    beq .l435_7
    cmp r1, #9
    mov r1, #0
    bne .l435_4
    b iswpunct
.l435_1:
    cmp r1, #4
    beq .l435_8
    cmp r1, #5
    beq .l435_9
    cmp r1, #6
    mov r1, #0
    bne .l435_4
    cmp r0, #127
    bhi .l435_10
    sub r0, r0, #33
    cmp r0, #94
    b .l435_11
.l435_5:
    cmp r1, #10
    beq .l435_12
    cmp r1, #11
    beq .l435_13
    cmp r1, #12
    mov r1, #0
    bne .l435_4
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
    b .l435_4
.l435_2:
    b iswalnum
.l435_6:
    cmp r0, #127
    bls .l435_14
    movw r1, :lower16:__lasm_wide_lower
    movw r2, #1342
    movt r1, :upper16:__lasm_wide_lower
    b __lasm_in_class
.l435_8:
    mov r1, #1
    cmp r0, #32
    blo .l435_4
    cmp r0, #127
    beq .l435_4
    movw r1, :lower16:__lasm_utf8
    movt r1, :upper16:__lasm_utf8
    ldr r1, [r1]
    cmp r1, #0
    mov r1, #0
    beq .l435_4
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
    b .l435_4
.l435_12:
    b iswspace
.l435_3:
    cmp r0, #127
    bhi .l435_15
    orr r0, r0, #32
.l435_14:
    sub r0, r0, #97
    b .l435_16
.l435_7:
    b iswprint
.l435_9:
    sub r0, r0, #48
    mov r1, #0
    cmp r0, #10
    b .l435_11
.l435_13:
    cmp r0, #127
    bhi .l435_17
    sub r0, r0, #65
.l435_16:
    mov r1, #0
    cmp r0, #26
.l435_11:
    movwlo r1, #1
.l435_4:
    mov r0, r1
    bx lr
.l435_10:
    movw r1, :lower16:__lasm_wide_graph
    movw r2, #1426
    movt r1, :upper16:__lasm_wide_graph
    b __lasm_in_class
.l435_15:
    movw r1, :lower16:__lasm_wide_alpha
    movw r2, #1544
    movt r1, :upper16:__lasm_wide_alpha
    b __lasm_in_class
.l435_17:
    movw r1, :lower16:__lasm_wide_upper
    movw r2, #1308
    movt r1, :upper16:__lasm_wide_upper
    b __lasm_in_class

wctrans:
    push {r4, lr}
    movw r1, :lower16:.l436_0
    mov r4, r0
    movt r1, :upper16:.l436_0
    bl strcmp
    cmp r0, #0
    beq .l436_1
    movw r1, :lower16:.l436_2
    mov r0, r4
    movt r1, :upper16:.l436_2
    bl strcmp
    clz r0, r0
    lsr r0, r0, #5
    lsl r0, r0, #1
    pop {r4, pc}
.l436_1:
    mov r0, #1
    pop {r4, pc}
    .section .rodata
.l436_0:
    .asciz "tolower"
.l436_2:
    .asciz "toupper"
    .balign 4

towctrans:
    cmp r1, #2
    beq .l437_0
    cmp r1, #1
    bxne lr
.l437_1:
    b towlower
.l437_0:
    b towupper

wcscasecmp:
    push {r4, r5, r6, lr}
    mov r5, r0
    ldr r0, [r0]
    mov r6, r1
    bl towlower
    mov r4, r0
    ldr r0, [r6]
    bl towlower
    cmp r4, r0
    bne .l438_0
    add r6, r6, #4
    add r5, r5, #4
.l438_1:
    cmp r4, #0
    beq .l438_2
    ldr r0, [r5], #4
    bl towlower
    mov r4, r0
    ldr r0, [r6], #4
    bl towlower
    cmp r4, r0
    beq .l438_1
.l438_0:
    mov r1, #1
    cmp r4, r0
    mvnlo r1, #0
    b .l438_3
.l438_2:
    mov r1, #0
.l438_3:
    mov r0, r1
    pop {r4, r5, r6, pc}

wcstol:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    add r11, sp, #28
    sub sp, sp, #20
    mov r5, r0
    mov r6, #1
    mov r9, #107
    mov r10, #0
    mov r7, #0
    mov r8, #0
    str r2, [r11, #-48]
    str r1, [r11, #-44]
.l439_0:
    ldr r4, [r5, r8, lsl #2]
    cmp r4, #127
    bhi .l439_1
    sub r0, r4, #58
    cmn r0, #11
    bhi .l439_2
    orr r0, r4, #32
    sub r0, r0, #123
    cmn r0, #27
    bhi .l439_2
.l439_1:
    mov r0, r4
    bl iswspace
    cmp r0, #0
    bne .l439_2
    sub r0, r4, #40
    cmp r0, #6
    bhi .l439_3
    tst r9, r6, lsl r0
    beq .l439_3
.l439_2:
    add r8, r8, #1
    b .l439_0
.l439_3:
    cmp r4, #95
    beq .l439_2
    cmp r10, #0
    bne .l439_4
    movw r0, :lower16:__lasm_rules
    cmp r4, #0
    movt r0, :upper16:__lasm_rules
    mov r1, #0
    ldr r0, [r0, #4]
    str r1, [r11, #-36]
    cmpne r0, #0
    beq .l439_4
    ldr r1, [r0, #8]
    mov r2, #8
    mov r3, #0
    add r1, r0, r1
    sub r0, r11, #36
    bl mbrtowc
    ldr r1, [r11, #-36]
    cmp r1, r4
    bne .l439_4
    cmp r0, #0
    beq .l439_4
    adds r7, r8, #1
    bhs .l439_5
    mov r10, r0
    b .l439_2
.l439_4:
    add r0, r10, r8
    add r0, r0, #8
    bic r0, r0, #7
    sub r4, sp, r0
    mov sp, r4
    ldr r9, [r11, #-44]
    cmp r8, #0
    beq .l439_6
.l439_7:
    sub r0, r10, #1
    sub r1, r7, #1
    mov r2, #0
.l439_8:
    cmp r1, r2
    mov r6, r4
    ldr r3, [r5, r2, lsl #2]
    addlo r6, r6, r0
    strb r3, [r6, r2]
    add r2, r2, #1
    cmp r8, r2
    bne .l439_8
.l439_6:
    cmp r7, #0
    beq .l439_9
    movw r1, :lower16:__lasm_rules
    add r0, r4, r7
    movt r1, :upper16:__lasm_rules
    sub r0, r0, #1
    ldr r1, [r1, #4]
    cmp r1, #0
    beq .l439_10
    ldr r2, [r1, #8]
    add r1, r1, r2
    b .l439_11
.l439_10:
    movw r1, :lower16:.l439_12
    movt r1, :upper16:.l439_12
.l439_11:
    mov r2, r10
    bl memcpy
    add r0, r10, r8
    sub r8, r0, #1
.l439_9:
    ldr r2, [r11, #-48]
    sub r1, r11, #40
    mov r6, #0
    mov r0, r4
    strb r6, [r4, r8]
    bl strtol
    cmp r9, #0
    beq .l439_13
    ldr r1, [r11, #-40]
    sub r2, r7, #1
    sub r1, r1, r4
    cmp r2, r1
    rsblo r6, r10, #1
    add r1, r5, r1, lsl #2
    add r1, r1, r6, lsl #2
    str r1, [r9]
.l439_13:
    sub sp, r11, #28
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l439_5:
    add r1, r0, r8
    add r1, r1, #8
    bic r1, r1, #7
    sub r4, sp, r1
    mov sp, r4
    mov r7, #0
    mov r10, r0
    ldr r9, [r11, #-44]
    b .l439_7
    .section .rodata
.l439_12:
    .asciz "."
    .balign 4

__isoc23_wcstol:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    add r11, sp, #28
    sub sp, sp, #20
    mov r5, r0
    mov r6, #1
    mov r9, #107
    mov r10, #0
    mov r7, #0
    mov r8, #0
    str r2, [r11, #-48]
    str r1, [r11, #-44]
.l440_0:
    ldr r4, [r5, r8, lsl #2]
    cmp r4, #127
    bhi .l440_1
    sub r0, r4, #58
    cmn r0, #11
    bhi .l440_2
    orr r0, r4, #32
    sub r0, r0, #123
    cmn r0, #27
    bhi .l440_2
.l440_1:
    mov r0, r4
    bl iswspace
    cmp r0, #0
    bne .l440_2
    sub r0, r4, #40
    cmp r0, #6
    bhi .l440_3
    tst r9, r6, lsl r0
    beq .l440_3
.l440_2:
    add r8, r8, #1
    b .l440_0
.l440_3:
    cmp r4, #95
    beq .l440_2
    cmp r10, #0
    bne .l440_4
    movw r0, :lower16:__lasm_rules
    cmp r4, #0
    movt r0, :upper16:__lasm_rules
    mov r1, #0
    ldr r0, [r0, #4]
    str r1, [r11, #-36]
    cmpne r0, #0
    beq .l440_4
    ldr r1, [r0, #8]
    mov r2, #8
    mov r3, #0
    add r1, r0, r1
    sub r0, r11, #36
    bl mbrtowc
    ldr r1, [r11, #-36]
    cmp r1, r4
    bne .l440_4
    cmp r0, #0
    beq .l440_4
    adds r7, r8, #1
    bhs .l440_5
    mov r10, r0
    b .l440_2
.l440_4:
    add r0, r10, r8
    add r0, r0, #8
    bic r0, r0, #7
    sub r4, sp, r0
    mov sp, r4
    ldr r9, [r11, #-44]
    cmp r8, #0
    beq .l440_6
.l440_7:
    sub r0, r10, #1
    sub r1, r7, #1
    mov r2, #0
.l440_8:
    cmp r1, r2
    mov r6, r4
    ldr r3, [r5, r2, lsl #2]
    addlo r6, r6, r0
    strb r3, [r6, r2]
    add r2, r2, #1
    cmp r8, r2
    bne .l440_8
.l440_6:
    cmp r7, #0
    beq .l440_9
    movw r1, :lower16:__lasm_rules
    add r0, r4, r7
    movt r1, :upper16:__lasm_rules
    sub r0, r0, #1
    ldr r1, [r1, #4]
    cmp r1, #0
    beq .l440_10
    ldr r2, [r1, #8]
    add r1, r1, r2
    b .l440_11
.l440_10:
    movw r1, :lower16:.l440_12
    movt r1, :upper16:.l440_12
.l440_11:
    mov r2, r10
    bl memcpy
    add r0, r10, r8
    sub r8, r0, #1
.l440_9:
    ldr r2, [r11, #-48]
    sub r1, r11, #40
    mov r6, #0
    mov r0, r4
    strb r6, [r4, r8]
    bl __isoc23_strtol
    cmp r9, #0
    beq .l440_13
    ldr r1, [r11, #-40]
    sub r2, r7, #1
    sub r1, r1, r4
    cmp r2, r1
    rsblo r6, r10, #1
    add r1, r5, r1, lsl #2
    add r1, r1, r6, lsl #2
    str r1, [r9]
.l440_13:
    sub sp, r11, #28
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l440_5:
    add r1, r0, r8
    add r1, r1, #8
    bic r1, r1, #7
    sub r4, sp, r1
    mov sp, r4
    mov r7, #0
    mov r10, r0
    ldr r9, [r11, #-44]
    b .l440_7
    .section .rodata
.l440_12:
    .asciz "."
    .balign 4

wcstoul:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    add r11, sp, #28
    sub sp, sp, #20
    mov r5, r0
    mov r6, #1
    mov r9, #107
    mov r10, #0
    mov r7, #0
    mov r8, #0
    str r2, [r11, #-48]
    str r1, [r11, #-44]
.l441_0:
    ldr r4, [r5, r8, lsl #2]
    cmp r4, #127
    bhi .l441_1
    sub r0, r4, #58
    cmn r0, #11
    bhi .l441_2
    orr r0, r4, #32
    sub r0, r0, #123
    cmn r0, #27
    bhi .l441_2
.l441_1:
    mov r0, r4
    bl iswspace
    cmp r0, #0
    bne .l441_2
    sub r0, r4, #40
    cmp r0, #6
    bhi .l441_3
    tst r9, r6, lsl r0
    beq .l441_3
.l441_2:
    add r8, r8, #1
    b .l441_0
.l441_3:
    cmp r4, #95
    beq .l441_2
    cmp r10, #0
    bne .l441_4
    movw r0, :lower16:__lasm_rules
    cmp r4, #0
    movt r0, :upper16:__lasm_rules
    mov r1, #0
    ldr r0, [r0, #4]
    str r1, [r11, #-36]
    cmpne r0, #0
    beq .l441_4
    ldr r1, [r0, #8]
    mov r2, #8
    mov r3, #0
    add r1, r0, r1
    sub r0, r11, #36
    bl mbrtowc
    ldr r1, [r11, #-36]
    cmp r1, r4
    bne .l441_4
    cmp r0, #0
    beq .l441_4
    adds r7, r8, #1
    bhs .l441_5
    mov r10, r0
    b .l441_2
.l441_4:
    add r0, r10, r8
    add r0, r0, #8
    bic r0, r0, #7
    sub r4, sp, r0
    mov sp, r4
    ldr r9, [r11, #-44]
    cmp r8, #0
    beq .l441_6
.l441_7:
    sub r0, r10, #1
    sub r1, r7, #1
    mov r2, #0
.l441_8:
    cmp r1, r2
    mov r6, r4
    ldr r3, [r5, r2, lsl #2]
    addlo r6, r6, r0
    strb r3, [r6, r2]
    add r2, r2, #1
    cmp r8, r2
    bne .l441_8
.l441_6:
    cmp r7, #0
    beq .l441_9
    movw r1, :lower16:__lasm_rules
    add r0, r4, r7
    movt r1, :upper16:__lasm_rules
    sub r0, r0, #1
    ldr r1, [r1, #4]
    cmp r1, #0
    beq .l441_10
    ldr r2, [r1, #8]
    add r1, r1, r2
    b .l441_11
.l441_10:
    movw r1, :lower16:.l441_12
    movt r1, :upper16:.l441_12
.l441_11:
    mov r2, r10
    bl memcpy
    add r0, r10, r8
    sub r8, r0, #1
.l441_9:
    ldr r2, [r11, #-48]
    sub r1, r11, #40
    mov r6, #0
    mov r0, r4
    strb r6, [r4, r8]
    bl strtoul
    cmp r9, #0
    beq .l441_13
    ldr r1, [r11, #-40]
    sub r2, r7, #1
    sub r1, r1, r4
    cmp r2, r1
    rsblo r6, r10, #1
    add r1, r5, r1, lsl #2
    add r1, r1, r6, lsl #2
    str r1, [r9]
.l441_13:
    sub sp, r11, #28
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l441_5:
    add r1, r0, r8
    add r1, r1, #8
    bic r1, r1, #7
    sub r4, sp, r1
    mov sp, r4
    mov r7, #0
    mov r10, r0
    ldr r9, [r11, #-44]
    b .l441_7
    .section .rodata
.l441_12:
    .asciz "."
    .balign 4

__isoc23_wcstoul:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    add r11, sp, #28
    sub sp, sp, #20
    mov r5, r0
    mov r6, #1
    mov r9, #107
    mov r10, #0
    mov r7, #0
    mov r8, #0
    str r2, [r11, #-48]
    str r1, [r11, #-44]
.l442_0:
    ldr r4, [r5, r8, lsl #2]
    cmp r4, #127
    bhi .l442_1
    sub r0, r4, #58
    cmn r0, #11
    bhi .l442_2
    orr r0, r4, #32
    sub r0, r0, #123
    cmn r0, #27
    bhi .l442_2
.l442_1:
    mov r0, r4
    bl iswspace
    cmp r0, #0
    bne .l442_2
    sub r0, r4, #40
    cmp r0, #6
    bhi .l442_3
    tst r9, r6, lsl r0
    beq .l442_3
.l442_2:
    add r8, r8, #1
    b .l442_0
.l442_3:
    cmp r4, #95
    beq .l442_2
    cmp r10, #0
    bne .l442_4
    movw r0, :lower16:__lasm_rules
    cmp r4, #0
    movt r0, :upper16:__lasm_rules
    mov r1, #0
    ldr r0, [r0, #4]
    str r1, [r11, #-36]
    cmpne r0, #0
    beq .l442_4
    ldr r1, [r0, #8]
    mov r2, #8
    mov r3, #0
    add r1, r0, r1
    sub r0, r11, #36
    bl mbrtowc
    ldr r1, [r11, #-36]
    cmp r1, r4
    bne .l442_4
    cmp r0, #0
    beq .l442_4
    adds r7, r8, #1
    bhs .l442_5
    mov r10, r0
    b .l442_2
.l442_4:
    add r0, r10, r8
    add r0, r0, #8
    bic r0, r0, #7
    sub r4, sp, r0
    mov sp, r4
    ldr r9, [r11, #-44]
    cmp r8, #0
    beq .l442_6
.l442_7:
    sub r0, r10, #1
    sub r1, r7, #1
    mov r2, #0
.l442_8:
    cmp r1, r2
    mov r6, r4
    ldr r3, [r5, r2, lsl #2]
    addlo r6, r6, r0
    strb r3, [r6, r2]
    add r2, r2, #1
    cmp r8, r2
    bne .l442_8
.l442_6:
    cmp r7, #0
    beq .l442_9
    movw r1, :lower16:__lasm_rules
    add r0, r4, r7
    movt r1, :upper16:__lasm_rules
    sub r0, r0, #1
    ldr r1, [r1, #4]
    cmp r1, #0
    beq .l442_10
    ldr r2, [r1, #8]
    add r1, r1, r2
    b .l442_11
.l442_10:
    movw r1, :lower16:.l442_12
    movt r1, :upper16:.l442_12
.l442_11:
    mov r2, r10
    bl memcpy
    add r0, r10, r8
    sub r8, r0, #1
.l442_9:
    ldr r2, [r11, #-48]
    sub r1, r11, #40
    mov r6, #0
    mov r0, r4
    strb r6, [r4, r8]
    bl __isoc23_strtoul
    cmp r9, #0
    beq .l442_13
    ldr r1, [r11, #-40]
    sub r2, r7, #1
    sub r1, r1, r4
    cmp r2, r1
    rsblo r6, r10, #1
    add r1, r5, r1, lsl #2
    add r1, r1, r6, lsl #2
    str r1, [r9]
.l442_13:
    sub sp, r11, #28
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l442_5:
    add r1, r0, r8
    add r1, r1, #8
    bic r1, r1, #7
    sub r4, sp, r1
    mov sp, r4
    mov r7, #0
    mov r10, r0
    ldr r9, [r11, #-44]
    b .l442_7
    .section .rodata
.l442_12:
    .asciz "."
    .balign 4

wcstoll:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    add r11, sp, #28
    sub sp, sp, #20
    mov r5, r0
    mov r6, #1
    mov r9, #107
    mov r10, #0
    mov r7, #0
    mov r8, #0
    str r2, [r11, #-48]
    str r1, [r11, #-44]
.l443_0:
    ldr r4, [r5, r8, lsl #2]
    cmp r4, #127
    bhi .l443_1
    sub r0, r4, #58
    cmn r0, #11
    bhi .l443_2
    orr r0, r4, #32
    sub r0, r0, #123
    cmn r0, #27
    bhi .l443_2
.l443_1:
    mov r0, r4
    bl iswspace
    cmp r0, #0
    bne .l443_2
    sub r0, r4, #40
    cmp r0, #6
    bhi .l443_3
    tst r9, r6, lsl r0
    beq .l443_3
.l443_2:
    add r8, r8, #1
    b .l443_0
.l443_3:
    cmp r4, #95
    beq .l443_2
    cmp r10, #0
    bne .l443_4
    movw r0, :lower16:__lasm_rules
    cmp r4, #0
    movt r0, :upper16:__lasm_rules
    mov r1, #0
    ldr r0, [r0, #4]
    str r1, [r11, #-36]
    cmpne r0, #0
    beq .l443_4
    ldr r1, [r0, #8]
    mov r2, #8
    mov r3, #0
    add r1, r0, r1
    sub r0, r11, #36
    bl mbrtowc
    ldr r1, [r11, #-36]
    cmp r1, r4
    bne .l443_4
    cmp r0, #0
    beq .l443_4
    adds r7, r8, #1
    bhs .l443_5
    mov r10, r0
    b .l443_2
.l443_4:
    add r0, r10, r8
    add r0, r0, #8
    bic r0, r0, #7
    sub r4, sp, r0
    mov sp, r4
    ldr r9, [r11, #-44]
    cmp r8, #0
    beq .l443_6
.l443_7:
    sub r0, r10, #1
    sub r1, r7, #1
    mov r2, #0
.l443_8:
    cmp r1, r2
    mov r6, r4
    ldr r3, [r5, r2, lsl #2]
    addlo r6, r6, r0
    strb r3, [r6, r2]
    add r2, r2, #1
    cmp r8, r2
    bne .l443_8
.l443_6:
    cmp r7, #0
    beq .l443_9
    movw r1, :lower16:__lasm_rules
    add r0, r4, r7
    movt r1, :upper16:__lasm_rules
    sub r0, r0, #1
    ldr r1, [r1, #4]
    cmp r1, #0
    beq .l443_10
    ldr r2, [r1, #8]
    add r1, r1, r2
    b .l443_11
.l443_10:
    movw r1, :lower16:.l443_12
    movt r1, :upper16:.l443_12
.l443_11:
    mov r2, r10
    bl memcpy
    add r0, r10, r8
    sub r8, r0, #1
.l443_9:
    ldr r2, [r11, #-48]
    sub r1, r11, #40
    mov r6, #0
    mov r0, r4
    strb r6, [r4, r8]
    bl strtoll
    cmp r9, #0
    beq .l443_13
    ldr r2, [r11, #-40]
    sub r3, r7, #1
    sub r2, r2, r4
    cmp r3, r2
    rsblo r6, r10, #1
    add r2, r5, r2, lsl #2
    add r2, r2, r6, lsl #2
    str r2, [r9]
.l443_13:
    sub sp, r11, #28
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l443_5:
    add r1, r0, r8
    add r1, r1, #8
    bic r1, r1, #7
    sub r4, sp, r1
    mov sp, r4
    mov r7, #0
    mov r10, r0
    ldr r9, [r11, #-44]
    b .l443_7
    .section .rodata
.l443_12:
    .asciz "."
    .balign 4

__isoc23_wcstoll:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    add r11, sp, #28
    sub sp, sp, #20
    mov r5, r0
    mov r6, #1
    mov r9, #107
    mov r10, #0
    mov r7, #0
    mov r8, #0
    str r2, [r11, #-48]
    str r1, [r11, #-44]
.l444_0:
    ldr r4, [r5, r8, lsl #2]
    cmp r4, #127
    bhi .l444_1
    sub r0, r4, #58
    cmn r0, #11
    bhi .l444_2
    orr r0, r4, #32
    sub r0, r0, #123
    cmn r0, #27
    bhi .l444_2
.l444_1:
    mov r0, r4
    bl iswspace
    cmp r0, #0
    bne .l444_2
    sub r0, r4, #40
    cmp r0, #6
    bhi .l444_3
    tst r9, r6, lsl r0
    beq .l444_3
.l444_2:
    add r8, r8, #1
    b .l444_0
.l444_3:
    cmp r4, #95
    beq .l444_2
    cmp r10, #0
    bne .l444_4
    movw r0, :lower16:__lasm_rules
    cmp r4, #0
    movt r0, :upper16:__lasm_rules
    mov r1, #0
    ldr r0, [r0, #4]
    str r1, [r11, #-36]
    cmpne r0, #0
    beq .l444_4
    ldr r1, [r0, #8]
    mov r2, #8
    mov r3, #0
    add r1, r0, r1
    sub r0, r11, #36
    bl mbrtowc
    ldr r1, [r11, #-36]
    cmp r1, r4
    bne .l444_4
    cmp r0, #0
    beq .l444_4
    adds r7, r8, #1
    bhs .l444_5
    mov r10, r0
    b .l444_2
.l444_4:
    add r0, r10, r8
    add r0, r0, #8
    bic r0, r0, #7
    sub r4, sp, r0
    mov sp, r4
    ldr r9, [r11, #-44]
    cmp r8, #0
    beq .l444_6
.l444_7:
    sub r0, r10, #1
    sub r1, r7, #1
    mov r2, #0
.l444_8:
    cmp r1, r2
    mov r6, r4
    ldr r3, [r5, r2, lsl #2]
    addlo r6, r6, r0
    strb r3, [r6, r2]
    add r2, r2, #1
    cmp r8, r2
    bne .l444_8
.l444_6:
    cmp r7, #0
    beq .l444_9
    movw r1, :lower16:__lasm_rules
    add r0, r4, r7
    movt r1, :upper16:__lasm_rules
    sub r0, r0, #1
    ldr r1, [r1, #4]
    cmp r1, #0
    beq .l444_10
    ldr r2, [r1, #8]
    add r1, r1, r2
    b .l444_11
.l444_10:
    movw r1, :lower16:.l444_12
    movt r1, :upper16:.l444_12
.l444_11:
    mov r2, r10
    bl memcpy
    add r0, r10, r8
    sub r8, r0, #1
.l444_9:
    ldr r2, [r11, #-48]
    sub r1, r11, #40
    mov r6, #0
    mov r0, r4
    strb r6, [r4, r8]
    bl __isoc23_strtoll
    cmp r9, #0
    beq .l444_13
    ldr r2, [r11, #-40]
    sub r3, r7, #1
    sub r2, r2, r4
    cmp r3, r2
    rsblo r6, r10, #1
    add r2, r5, r2, lsl #2
    add r2, r2, r6, lsl #2
    str r2, [r9]
.l444_13:
    sub sp, r11, #28
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l444_5:
    add r1, r0, r8
    add r1, r1, #8
    bic r1, r1, #7
    sub r4, sp, r1
    mov sp, r4
    mov r7, #0
    mov r10, r0
    ldr r9, [r11, #-44]
    b .l444_7
    .section .rodata
.l444_12:
    .asciz "."
    .balign 4

wcstoull:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    add r11, sp, #28
    sub sp, sp, #20
    mov r5, r0
    mov r6, #1
    mov r9, #107
    mov r10, #0
    mov r7, #0
    mov r8, #0
    str r2, [r11, #-48]
    str r1, [r11, #-44]
.l445_0:
    ldr r4, [r5, r8, lsl #2]
    cmp r4, #127
    bhi .l445_1
    sub r0, r4, #58
    cmn r0, #11
    bhi .l445_2
    orr r0, r4, #32
    sub r0, r0, #123
    cmn r0, #27
    bhi .l445_2
.l445_1:
    mov r0, r4
    bl iswspace
    cmp r0, #0
    bne .l445_2
    sub r0, r4, #40
    cmp r0, #6
    bhi .l445_3
    tst r9, r6, lsl r0
    beq .l445_3
.l445_2:
    add r8, r8, #1
    b .l445_0
.l445_3:
    cmp r4, #95
    beq .l445_2
    cmp r10, #0
    bne .l445_4
    movw r0, :lower16:__lasm_rules
    cmp r4, #0
    movt r0, :upper16:__lasm_rules
    mov r1, #0
    ldr r0, [r0, #4]
    str r1, [r11, #-36]
    cmpne r0, #0
    beq .l445_4
    ldr r1, [r0, #8]
    mov r2, #8
    mov r3, #0
    add r1, r0, r1
    sub r0, r11, #36
    bl mbrtowc
    ldr r1, [r11, #-36]
    cmp r1, r4
    bne .l445_4
    cmp r0, #0
    beq .l445_4
    adds r7, r8, #1
    bhs .l445_5
    mov r10, r0
    b .l445_2
.l445_4:
    add r0, r10, r8
    add r0, r0, #8
    bic r0, r0, #7
    sub r4, sp, r0
    mov sp, r4
    ldr r9, [r11, #-44]
    cmp r8, #0
    beq .l445_6
.l445_7:
    sub r0, r10, #1
    sub r1, r7, #1
    mov r2, #0
.l445_8:
    cmp r1, r2
    mov r6, r4
    ldr r3, [r5, r2, lsl #2]
    addlo r6, r6, r0
    strb r3, [r6, r2]
    add r2, r2, #1
    cmp r8, r2
    bne .l445_8
.l445_6:
    cmp r7, #0
    beq .l445_9
    movw r1, :lower16:__lasm_rules
    add r0, r4, r7
    movt r1, :upper16:__lasm_rules
    sub r0, r0, #1
    ldr r1, [r1, #4]
    cmp r1, #0
    beq .l445_10
    ldr r2, [r1, #8]
    add r1, r1, r2
    b .l445_11
.l445_10:
    movw r1, :lower16:.l445_12
    movt r1, :upper16:.l445_12
.l445_11:
    mov r2, r10
    bl memcpy
    add r0, r10, r8
    sub r8, r0, #1
.l445_9:
    ldr r2, [r11, #-48]
    sub r1, r11, #40
    mov r6, #0
    mov r0, r4
    strb r6, [r4, r8]
    bl strtoull
    cmp r9, #0
    beq .l445_13
    ldr r2, [r11, #-40]
    sub r3, r7, #1
    sub r2, r2, r4
    cmp r3, r2
    rsblo r6, r10, #1
    add r2, r5, r2, lsl #2
    add r2, r2, r6, lsl #2
    str r2, [r9]
.l445_13:
    sub sp, r11, #28
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l445_5:
    add r1, r0, r8
    add r1, r1, #8
    bic r1, r1, #7
    sub r4, sp, r1
    mov sp, r4
    mov r7, #0
    mov r10, r0
    ldr r9, [r11, #-44]
    b .l445_7
    .section .rodata
.l445_12:
    .asciz "."
    .balign 4

__isoc23_wcstoull:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    add r11, sp, #28
    sub sp, sp, #20
    mov r5, r0
    mov r6, #1
    mov r9, #107
    mov r10, #0
    mov r7, #0
    mov r8, #0
    str r2, [r11, #-48]
    str r1, [r11, #-44]
.l446_0:
    ldr r4, [r5, r8, lsl #2]
    cmp r4, #127
    bhi .l446_1
    sub r0, r4, #58
    cmn r0, #11
    bhi .l446_2
    orr r0, r4, #32
    sub r0, r0, #123
    cmn r0, #27
    bhi .l446_2
.l446_1:
    mov r0, r4
    bl iswspace
    cmp r0, #0
    bne .l446_2
    sub r0, r4, #40
    cmp r0, #6
    bhi .l446_3
    tst r9, r6, lsl r0
    beq .l446_3
.l446_2:
    add r8, r8, #1
    b .l446_0
.l446_3:
    cmp r4, #95
    beq .l446_2
    cmp r10, #0
    bne .l446_4
    movw r0, :lower16:__lasm_rules
    cmp r4, #0
    movt r0, :upper16:__lasm_rules
    mov r1, #0
    ldr r0, [r0, #4]
    str r1, [r11, #-36]
    cmpne r0, #0
    beq .l446_4
    ldr r1, [r0, #8]
    mov r2, #8
    mov r3, #0
    add r1, r0, r1
    sub r0, r11, #36
    bl mbrtowc
    ldr r1, [r11, #-36]
    cmp r1, r4
    bne .l446_4
    cmp r0, #0
    beq .l446_4
    adds r7, r8, #1
    bhs .l446_5
    mov r10, r0
    b .l446_2
.l446_4:
    add r0, r10, r8
    add r0, r0, #8
    bic r0, r0, #7
    sub r4, sp, r0
    mov sp, r4
    ldr r9, [r11, #-44]
    cmp r8, #0
    beq .l446_6
.l446_7:
    sub r0, r10, #1
    sub r1, r7, #1
    mov r2, #0
.l446_8:
    cmp r1, r2
    mov r6, r4
    ldr r3, [r5, r2, lsl #2]
    addlo r6, r6, r0
    strb r3, [r6, r2]
    add r2, r2, #1
    cmp r8, r2
    bne .l446_8
.l446_6:
    cmp r7, #0
    beq .l446_9
    movw r1, :lower16:__lasm_rules
    add r0, r4, r7
    movt r1, :upper16:__lasm_rules
    sub r0, r0, #1
    ldr r1, [r1, #4]
    cmp r1, #0
    beq .l446_10
    ldr r2, [r1, #8]
    add r1, r1, r2
    b .l446_11
.l446_10:
    movw r1, :lower16:.l446_12
    movt r1, :upper16:.l446_12
.l446_11:
    mov r2, r10
    bl memcpy
    add r0, r10, r8
    sub r8, r0, #1
.l446_9:
    ldr r2, [r11, #-48]
    sub r1, r11, #40
    mov r6, #0
    mov r0, r4
    strb r6, [r4, r8]
    bl __isoc23_strtoull
    cmp r9, #0
    beq .l446_13
    ldr r2, [r11, #-40]
    sub r3, r7, #1
    sub r2, r2, r4
    cmp r3, r2
    rsblo r6, r10, #1
    add r2, r5, r2, lsl #2
    add r2, r2, r6, lsl #2
    str r2, [r9]
.l446_13:
    sub sp, r11, #28
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l446_5:
    add r1, r0, r8
    add r1, r1, #8
    bic r1, r1, #7
    sub r4, sp, r1
    mov sp, r4
    mov r7, #0
    mov r10, r0
    ldr r9, [r11, #-44]
    b .l446_7
    .section .rodata
.l446_12:
    .asciz "."
    .balign 4

wcstof:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    add r11, sp, #28
    sub sp, sp, #20
    mov r5, r0
    mov r7, #1
    mov r8, #107
    mov r9, #0
    mov r10, #0
    mov r6, #0
    str r1, [r11, #-44]
.l447_0:
    ldr r4, [r5, r6, lsl #2]
    cmp r4, #127
    bhi .l447_1
    sub r0, r4, #58
    cmn r0, #11
    bhi .l447_2
    orr r0, r4, #32
    sub r0, r0, #123
    cmn r0, #27
    bhi .l447_2
.l447_1:
    mov r0, r4
    bl iswspace
    cmp r0, #0
    bne .l447_2
    sub r0, r4, #40
    cmp r0, #6
    bhi .l447_3
    tst r8, r7, lsl r0
    beq .l447_3
.l447_2:
    add r6, r6, #1
    b .l447_0
.l447_3:
    cmp r4, #95
    beq .l447_2
    cmp r9, #0
    bne .l447_4
    movw r0, :lower16:__lasm_rules
    cmp r4, #0
    movt r0, :upper16:__lasm_rules
    mov r1, #0
    ldr r0, [r0, #4]
    str r1, [r11, #-36]
    cmpne r0, #0
    beq .l447_4
    ldr r1, [r0, #8]
    mov r2, #8
    mov r3, #0
    add r1, r0, r1
    sub r0, r11, #36
    bl mbrtowc
    ldr r1, [r11, #-36]
    cmp r1, r4
    bne .l447_4
    cmp r0, #0
    beq .l447_4
    adds r10, r6, #1
    bhs .l447_5
    mov r9, r0
    b .l447_2
.l447_4:
    add r0, r9, r6
    add r0, r0, #8
    bic r0, r0, #7
    sub r4, sp, r0
    mov sp, r4
    ldr r8, [r11, #-44]
    cmp r6, #0
    beq .l447_6
.l447_7:
    sub r0, r9, #1
    sub r1, r10, #1
    mov r2, #0
.l447_8:
    cmp r1, r2
    mov r7, r4
    ldr r3, [r5, r2, lsl #2]
    addlo r7, r7, r0
    strb r3, [r7, r2]
    add r2, r2, #1
    cmp r6, r2
    bne .l447_8
.l447_6:
    cmp r10, #0
    beq .l447_9
    movw r1, :lower16:__lasm_rules
    add r0, r4, r10
    movt r1, :upper16:__lasm_rules
    sub r0, r0, #1
    ldr r1, [r1, #4]
    cmp r1, #0
    beq .l447_10
    ldr r2, [r1, #8]
    add r1, r1, r2
    b .l447_11
.l447_10:
    movw r1, :lower16:.l447_12
    movt r1, :upper16:.l447_12
.l447_11:
    mov r2, r9
    bl memcpy
    add r0, r9, r6
    sub r6, r0, #1
.l447_9:
    sub r1, r11, #40
    mov r7, #0
    mov r0, r4
    strb r7, [r4, r6]
    bl strtof
    cmp r8, #0
    beq .l447_13
    ldr r0, [r11, #-40]
    sub r1, r10, #1
    sub r0, r0, r4
    cmp r1, r0
    rsblo r7, r9, #1
    add r0, r5, r0, lsl #2
    add r0, r0, r7, lsl #2
    str r0, [r8]
.l447_13:
    sub sp, r11, #28
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l447_5:
    add r1, r0, r6
    add r1, r1, #8
    bic r1, r1, #7
    sub r4, sp, r1
    mov sp, r4
    mov r10, #0
    mov r9, r0
    ldr r8, [r11, #-44]
    b .l447_7
    .section .rodata
.l447_12:
    .asciz "."
    .balign 4

wcstof.soft:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    add r11, sp, #28
    sub sp, sp, #20
    mov r5, r0
    mov r7, #1
    mov r8, #107
    mov r9, #0
    mov r10, #0
    mov r6, #0
    str r1, [r11, #-44]
.l448_0:
    ldr r4, [r5, r6, lsl #2]
    cmp r4, #127
    bhi .l448_1
    sub r0, r4, #58
    cmn r0, #11
    bhi .l448_2
    orr r0, r4, #32
    sub r0, r0, #123
    cmn r0, #27
    bhi .l448_2
.l448_1:
    mov r0, r4
    bl iswspace
    cmp r0, #0
    bne .l448_2
    sub r0, r4, #40
    cmp r0, #6
    bhi .l448_3
    tst r8, r7, lsl r0
    beq .l448_3
.l448_2:
    add r6, r6, #1
    b .l448_0
.l448_3:
    cmp r4, #95
    beq .l448_2
    cmp r9, #0
    bne .l448_4
    movw r0, :lower16:__lasm_rules
    cmp r4, #0
    movt r0, :upper16:__lasm_rules
    mov r1, #0
    ldr r0, [r0, #4]
    str r1, [r11, #-36]
    cmpne r0, #0
    beq .l448_4
    ldr r1, [r0, #8]
    mov r2, #8
    mov r3, #0
    add r1, r0, r1
    sub r0, r11, #36
    bl mbrtowc
    ldr r1, [r11, #-36]
    cmp r1, r4
    bne .l448_4
    cmp r0, #0
    beq .l448_4
    adds r10, r6, #1
    bhs .l448_5
    mov r9, r0
    b .l448_2
.l448_4:
    add r0, r9, r6
    add r0, r0, #8
    bic r0, r0, #7
    sub r4, sp, r0
    mov sp, r4
    ldr r8, [r11, #-44]
    cmp r6, #0
    beq .l448_6
.l448_7:
    sub r0, r9, #1
    sub r1, r10, #1
    mov r2, #0
.l448_8:
    cmp r1, r2
    mov r7, r4
    ldr r3, [r5, r2, lsl #2]
    addlo r7, r7, r0
    strb r3, [r7, r2]
    add r2, r2, #1
    cmp r6, r2
    bne .l448_8
.l448_6:
    cmp r10, #0
    beq .l448_9
    movw r1, :lower16:__lasm_rules
    add r0, r4, r10
    movt r1, :upper16:__lasm_rules
    sub r0, r0, #1
    ldr r1, [r1, #4]
    cmp r1, #0
    beq .l448_10
    ldr r2, [r1, #8]
    add r1, r1, r2
    b .l448_11
.l448_10:
    movw r1, :lower16:.l448_12
    movt r1, :upper16:.l448_12
.l448_11:
    mov r2, r9
    bl memcpy
    add r0, r9, r6
    sub r6, r0, #1
.l448_9:
    sub r1, r11, #40
    mov r7, #0
    mov r0, r4
    strb r7, [r4, r6]
    bl strtof
    cmp r8, #0
    beq .l448_13
    ldr r1, [r11, #-40]
    sub r2, r10, #1
    sub r1, r1, r4
    cmp r2, r1
    rsblo r7, r9, #1
    add r1, r5, r1, lsl #2
    add r1, r1, r7, lsl #2
    str r1, [r8]
.l448_13:
    sub sp, r11, #28
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l448_5:
    add r1, r0, r6
    add r1, r1, #8
    bic r1, r1, #7
    sub r4, sp, r1
    mov sp, r4
    mov r10, #0
    mov r9, r0
    ldr r8, [r11, #-44]
    b .l448_7
    .section .rodata
.l448_12:
    .asciz "."
    .balign 4

wcstod:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    add r11, sp, #28
    sub sp, sp, #20
    mov r5, r0
    mov r7, #1
    mov r8, #107
    mov r9, #0
    mov r10, #0
    mov r6, #0
    str r1, [r11, #-44]
.l449_0:
    ldr r4, [r5, r6, lsl #2]
    cmp r4, #127
    bhi .l449_1
    sub r0, r4, #58
    cmn r0, #11
    bhi .l449_2
    orr r0, r4, #32
    sub r0, r0, #123
    cmn r0, #27
    bhi .l449_2
.l449_1:
    mov r0, r4
    bl iswspace
    cmp r0, #0
    bne .l449_2
    sub r0, r4, #40
    cmp r0, #6
    bhi .l449_3
    tst r8, r7, lsl r0
    beq .l449_3
.l449_2:
    add r6, r6, #1
    b .l449_0
.l449_3:
    cmp r4, #95
    beq .l449_2
    cmp r9, #0
    bne .l449_4
    movw r0, :lower16:__lasm_rules
    cmp r4, #0
    movt r0, :upper16:__lasm_rules
    mov r1, #0
    ldr r0, [r0, #4]
    str r1, [r11, #-36]
    cmpne r0, #0
    beq .l449_4
    ldr r1, [r0, #8]
    mov r2, #8
    mov r3, #0
    add r1, r0, r1
    sub r0, r11, #36
    bl mbrtowc
    ldr r1, [r11, #-36]
    cmp r1, r4
    bne .l449_4
    cmp r0, #0
    beq .l449_4
    adds r10, r6, #1
    bhs .l449_5
    mov r9, r0
    b .l449_2
.l449_4:
    add r0, r9, r6
    add r0, r0, #8
    bic r0, r0, #7
    sub r4, sp, r0
    mov sp, r4
    ldr r8, [r11, #-44]
    cmp r6, #0
    beq .l449_6
.l449_7:
    sub r0, r9, #1
    sub r1, r10, #1
    mov r2, #0
.l449_8:
    cmp r1, r2
    mov r7, r4
    ldr r3, [r5, r2, lsl #2]
    addlo r7, r7, r0
    strb r3, [r7, r2]
    add r2, r2, #1
    cmp r6, r2
    bne .l449_8
.l449_6:
    cmp r10, #0
    beq .l449_9
    movw r1, :lower16:__lasm_rules
    add r0, r4, r10
    movt r1, :upper16:__lasm_rules
    sub r0, r0, #1
    ldr r1, [r1, #4]
    cmp r1, #0
    beq .l449_10
    ldr r2, [r1, #8]
    add r1, r1, r2
    b .l449_11
.l449_10:
    movw r1, :lower16:.l449_12
    movt r1, :upper16:.l449_12
.l449_11:
    mov r2, r9
    bl memcpy
    add r0, r9, r6
    sub r6, r0, #1
.l449_9:
    sub r1, r11, #40
    mov r7, #0
    mov r0, r4
    strb r7, [r4, r6]
    bl strtod
    cmp r8, #0
    beq .l449_13
    ldr r0, [r11, #-40]
    sub r1, r10, #1
    sub r0, r0, r4
    cmp r1, r0
    rsblo r7, r9, #1
    add r0, r5, r0, lsl #2
    add r0, r0, r7, lsl #2
    str r0, [r8]
.l449_13:
    sub sp, r11, #28
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l449_5:
    add r1, r0, r6
    add r1, r1, #8
    bic r1, r1, #7
    sub r4, sp, r1
    mov sp, r4
    mov r10, #0
    mov r9, r0
    ldr r8, [r11, #-44]
    b .l449_7
    .section .rodata
.l449_12:
    .asciz "."
    .balign 4

wcstod.soft:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    add r11, sp, #28
    sub sp, sp, #20
    mov r5, r0
    mov r7, #1
    mov r8, #107
    mov r9, #0
    mov r10, #0
    mov r6, #0
    str r1, [r11, #-44]
.l450_0:
    ldr r4, [r5, r6, lsl #2]
    cmp r4, #127
    bhi .l450_1
    sub r0, r4, #58
    cmn r0, #11
    bhi .l450_2
    orr r0, r4, #32
    sub r0, r0, #123
    cmn r0, #27
    bhi .l450_2
.l450_1:
    mov r0, r4
    bl iswspace
    cmp r0, #0
    bne .l450_2
    sub r0, r4, #40
    cmp r0, #6
    bhi .l450_3
    tst r8, r7, lsl r0
    beq .l450_3
.l450_2:
    add r6, r6, #1
    b .l450_0
.l450_3:
    cmp r4, #95
    beq .l450_2
    cmp r9, #0
    bne .l450_4
    movw r0, :lower16:__lasm_rules
    cmp r4, #0
    movt r0, :upper16:__lasm_rules
    mov r1, #0
    ldr r0, [r0, #4]
    str r1, [r11, #-36]
    cmpne r0, #0
    beq .l450_4
    ldr r1, [r0, #8]
    mov r2, #8
    mov r3, #0
    add r1, r0, r1
    sub r0, r11, #36
    bl mbrtowc
    ldr r1, [r11, #-36]
    cmp r1, r4
    bne .l450_4
    cmp r0, #0
    beq .l450_4
    adds r10, r6, #1
    bhs .l450_5
    mov r9, r0
    b .l450_2
.l450_4:
    add r0, r9, r6
    add r0, r0, #8
    bic r0, r0, #7
    sub r4, sp, r0
    mov sp, r4
    ldr r8, [r11, #-44]
    cmp r6, #0
    beq .l450_6
.l450_7:
    sub r0, r9, #1
    sub r1, r10, #1
    mov r2, #0
.l450_8:
    cmp r1, r2
    mov r7, r4
    ldr r3, [r5, r2, lsl #2]
    addlo r7, r7, r0
    strb r3, [r7, r2]
    add r2, r2, #1
    cmp r6, r2
    bne .l450_8
.l450_6:
    cmp r10, #0
    beq .l450_9
    movw r1, :lower16:__lasm_rules
    add r0, r4, r10
    movt r1, :upper16:__lasm_rules
    sub r0, r0, #1
    ldr r1, [r1, #4]
    cmp r1, #0
    beq .l450_10
    ldr r2, [r1, #8]
    add r1, r1, r2
    b .l450_11
.l450_10:
    movw r1, :lower16:.l450_12
    movt r1, :upper16:.l450_12
.l450_11:
    mov r2, r9
    bl memcpy
    add r0, r9, r6
    sub r6, r0, #1
.l450_9:
    sub r1, r11, #40
    mov r7, #0
    mov r0, r4
    strb r7, [r4, r6]
    bl strtod
    cmp r8, #0
    beq .l450_13
    ldr r2, [r11, #-40]
    sub r3, r10, #1
    sub r2, r2, r4
    cmp r3, r2
    rsblo r7, r9, #1
    add r2, r5, r2, lsl #2
    add r2, r2, r7, lsl #2
    str r2, [r8]
.l450_13:
    sub sp, r11, #28
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l450_5:
    add r1, r0, r6
    add r1, r1, #8
    bic r1, r1, #7
    sub r4, sp, r1
    mov sp, r4
    mov r10, #0
    mov r9, r0
    ldr r8, [r11, #-44]
    b .l450_7
    .section .rodata
.l450_12:
    .asciz "."
    .balign 4

wcstold:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    add r11, sp, #28
    sub sp, sp, #20
    mov r5, r0
    mov r7, #1
    mov r8, #107
    mov r9, #0
    mov r10, #0
    mov r6, #0
    str r1, [r11, #-44]
.l451_0:
    ldr r4, [r5, r6, lsl #2]
    cmp r4, #127
    bhi .l451_1
    sub r0, r4, #58
    cmn r0, #11
    bhi .l451_2
    orr r0, r4, #32
    sub r0, r0, #123
    cmn r0, #27
    bhi .l451_2
.l451_1:
    mov r0, r4
    bl iswspace
    cmp r0, #0
    bne .l451_2
    sub r0, r4, #40
    cmp r0, #6
    bhi .l451_3
    tst r8, r7, lsl r0
    beq .l451_3
.l451_2:
    add r6, r6, #1
    b .l451_0
.l451_3:
    cmp r4, #95
    beq .l451_2
    cmp r9, #0
    bne .l451_4
    movw r0, :lower16:__lasm_rules
    cmp r4, #0
    movt r0, :upper16:__lasm_rules
    mov r1, #0
    ldr r0, [r0, #4]
    str r1, [r11, #-36]
    cmpne r0, #0
    beq .l451_4
    ldr r1, [r0, #8]
    mov r2, #8
    mov r3, #0
    add r1, r0, r1
    sub r0, r11, #36
    bl mbrtowc
    ldr r1, [r11, #-36]
    cmp r1, r4
    bne .l451_4
    cmp r0, #0
    beq .l451_4
    adds r10, r6, #1
    bhs .l451_5
    mov r9, r0
    b .l451_2
.l451_4:
    add r0, r9, r6
    add r0, r0, #8
    bic r0, r0, #7
    sub r4, sp, r0
    mov sp, r4
    ldr r8, [r11, #-44]
    cmp r6, #0
    beq .l451_6
.l451_7:
    sub r0, r9, #1
    sub r1, r10, #1
    mov r2, #0
.l451_8:
    cmp r1, r2
    mov r7, r4
    ldr r3, [r5, r2, lsl #2]
    addlo r7, r7, r0
    strb r3, [r7, r2]
    add r2, r2, #1
    cmp r6, r2
    bne .l451_8
.l451_6:
    cmp r10, #0
    beq .l451_9
    movw r1, :lower16:__lasm_rules
    add r0, r4, r10
    movt r1, :upper16:__lasm_rules
    sub r0, r0, #1
    ldr r1, [r1, #4]
    cmp r1, #0
    beq .l451_10
    ldr r2, [r1, #8]
    add r1, r1, r2
    b .l451_11
.l451_10:
    movw r1, :lower16:.l451_12
    movt r1, :upper16:.l451_12
.l451_11:
    mov r2, r9
    bl memcpy
    add r0, r9, r6
    sub r6, r0, #1
.l451_9:
    sub r1, r11, #40
    mov r7, #0
    mov r0, r4
    strb r7, [r4, r6]
    bl strtold
    cmp r8, #0
    beq .l451_13
    ldr r0, [r11, #-40]
    sub r1, r10, #1
    sub r0, r0, r4
    cmp r1, r0
    rsblo r7, r9, #1
    add r0, r5, r0, lsl #2
    add r0, r0, r7, lsl #2
    str r0, [r8]
.l451_13:
    sub sp, r11, #28
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l451_5:
    add r1, r0, r6
    add r1, r1, #8
    bic r1, r1, #7
    sub r4, sp, r1
    mov sp, r4
    mov r10, #0
    mov r9, r0
    ldr r8, [r11, #-44]
    b .l451_7
    .section .rodata
.l451_12:
    .asciz "."
    .balign 4

wcstold.soft:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    add r11, sp, #28
    sub sp, sp, #20
    mov r5, r0
    mov r7, #1
    mov r8, #107
    mov r9, #0
    mov r10, #0
    mov r6, #0
    str r1, [r11, #-44]
.l452_0:
    ldr r4, [r5, r6, lsl #2]
    cmp r4, #127
    bhi .l452_1
    sub r0, r4, #58
    cmn r0, #11
    bhi .l452_2
    orr r0, r4, #32
    sub r0, r0, #123
    cmn r0, #27
    bhi .l452_2
.l452_1:
    mov r0, r4
    bl iswspace
    cmp r0, #0
    bne .l452_2
    sub r0, r4, #40
    cmp r0, #6
    bhi .l452_3
    tst r8, r7, lsl r0
    beq .l452_3
.l452_2:
    add r6, r6, #1
    b .l452_0
.l452_3:
    cmp r4, #95
    beq .l452_2
    cmp r9, #0
    bne .l452_4
    movw r0, :lower16:__lasm_rules
    cmp r4, #0
    movt r0, :upper16:__lasm_rules
    mov r1, #0
    ldr r0, [r0, #4]
    str r1, [r11, #-36]
    cmpne r0, #0
    beq .l452_4
    ldr r1, [r0, #8]
    mov r2, #8
    mov r3, #0
    add r1, r0, r1
    sub r0, r11, #36
    bl mbrtowc
    ldr r1, [r11, #-36]
    cmp r1, r4
    bne .l452_4
    cmp r0, #0
    beq .l452_4
    adds r10, r6, #1
    bhs .l452_5
    mov r9, r0
    b .l452_2
.l452_4:
    add r0, r9, r6
    add r0, r0, #8
    bic r0, r0, #7
    sub r4, sp, r0
    mov sp, r4
    ldr r8, [r11, #-44]
    cmp r6, #0
    beq .l452_6
.l452_7:
    sub r0, r9, #1
    sub r1, r10, #1
    mov r2, #0
.l452_8:
    cmp r1, r2
    mov r7, r4
    ldr r3, [r5, r2, lsl #2]
    addlo r7, r7, r0
    strb r3, [r7, r2]
    add r2, r2, #1
    cmp r6, r2
    bne .l452_8
.l452_6:
    cmp r10, #0
    beq .l452_9
    movw r1, :lower16:__lasm_rules
    add r0, r4, r10
    movt r1, :upper16:__lasm_rules
    sub r0, r0, #1
    ldr r1, [r1, #4]
    cmp r1, #0
    beq .l452_10
    ldr r2, [r1, #8]
    add r1, r1, r2
    b .l452_11
.l452_10:
    movw r1, :lower16:.l452_12
    movt r1, :upper16:.l452_12
.l452_11:
    mov r2, r9
    bl memcpy
    add r0, r9, r6
    sub r6, r0, #1
.l452_9:
    sub r1, r11, #40
    mov r7, #0
    mov r0, r4
    strb r7, [r4, r6]
    bl strtold
    cmp r8, #0
    beq .l452_13
    ldr r2, [r11, #-40]
    sub r3, r10, #1
    sub r2, r2, r4
    cmp r3, r2
    rsblo r7, r9, #1
    add r2, r5, r2, lsl #2
    add r2, r2, r7, lsl #2
    str r2, [r8]
.l452_13:
    sub sp, r11, #28
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l452_5:
    add r1, r0, r6
    add r1, r1, #8
    bic r1, r1, #7
    sub r4, sp, r1
    mov sp, r4
    mov r10, #0
    mov r9, r0
    ldr r8, [r11, #-44]
    b .l452_7
    .section .rodata
.l452_12:
    .asciz "."
    .balign 4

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
.l453_0:
    mov r0, r4
    bl fgetc
    cmn r0, #1
    ble .l453_1
    strb r0, [sp, #3]
    mov r0, r5
    mov r1, r6
    mov r2, #1
    mov r3, r7
    bl mbrtowc
    cmn r0, #1
    bgt .l453_2
    bne .l453_0
    mvn r0, #0
    b .l453_3
.l453_1:
    ldr r1, [sp, #12]
    mvn r0, #0
    cmp r1, #0
    movwne r1, :lower16:__lasm_errno
    movne r2, #84
    movtne r1, :upper16:__lasm_errno
    strne r2, [r1]
    b .l453_3
.l453_2:
    ldr r0, [sp, #4]
.l453_3:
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
.l456_0:
    cmp r7, r6
    beq .l456_1
    mov r0, r5
    bl fgetwc
    cmn r0, #1
    beq .l456_2
    str r0, [r4, r6, lsl #2]
    add r6, r6, #1
    cmp r0, #10
    bne .l456_0
    b .l456_3
.l456_1:
    mov r6, r7
.l456_2:
    cmp r6, #0
    beq .l456_4
.l456_3:
    mov r0, #0
    str r0, [r4, r6, lsl #2]
    b .l456_5
.l456_4:
    mov r4, #0
.l456_5:
    mov r0, r4
    pop {r4, r5, r6, r7, r11, pc}

ungetwc:
    push {r4, lr}
    mov r4, r0
    mvn r0, #0
    cmp r4, #127
    pophi {r4, pc}
.l457_0:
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
    blt .l458_0
    mov r6, r0
    add r0, sp, #4
    mov r1, #1
    mov r2, r6
    mov r3, r5
    bl fwrite
    cmp r0, r6
    mvnne r4, #0
    b .l458_1
.l458_0:
    mvn r4, #0
.l458_1:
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
    beq .l461_0
    add r5, sp, #4
    add r8, sp, #260
    mov r4, r1
    mvn r6, #0
.l461_1:
    mov r0, r5
    mov r1, r8
    mvn r2, #0
    mov r3, #256
    bl wcsnrtombs
    cmp r0, #0
    bmi .l461_2
    mov r7, r0
    mov r0, r5
    mov r1, #1
    mov r2, r7
    mov r3, r4
    bl fwrite
    cmp r0, r7
    bne .l461_2
    ldr r0, [sp, #260]
    cmp r0, #0
    bne .l461_1
.l461_0:
    mov r6, #1
.l461_2:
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

__lasm_locale_folder:
    push {r4, r5, r11, lr}
    mov r4, r1
    movw r1, :lower16:.l474_0
    movt r1, :upper16:.l474_0
    bl stpcpy
    mov r5, r0
.l474_1:
    ldrb r0, [r4]
    cmp r0, #46
    bgt .l474_2
    cmp r0, #0
    beq .l474_3
    cmp r0, #46
    bne .l474_4
    b .l474_5
.l474_2:
    cmp r0, #47
    beq .l474_6
    cmp r0, #64
    beq .l474_3
.l474_4:
    strb r0, [r5], #1
    add r4, r4, #1
    b .l474_1
.l474_5:
    movw r12, :lower16:.l474_7
    movt r12, :upper16:.l474_7
.l474_8:
    add r4, r4, #1
.l474_9:
    ldrb r2, [r4]
    orr r0, r2, #64
    cmp r0, #64
    beq .l474_10
    orr r0, r2, #32
    add r4, r4, #1
    sub r3, r0, #97
    cmp r3, #26
    subhs r1, r2, #48
    cmphs r1, #9
    bhi .l474_9
    ldrb r1, [r12], #1
    cmp r3, #26
    sub r4, r4, #1
    movlo r2, r0
    mov r0, #0
    cmp r2, r1
    beq .l474_8
    b .l474_11
.l474_6:
    mov r0, #0
    pop {r4, r5, r11, pc}
.l474_10:
    ldrb r1, [r12]
    mov r0, #0
    cmp r1, #0
    beq .l474_12
.l474_11:
    pop {r4, r5, r11, pc}
.l474_12:
    movw r1, :lower16:.l474_13
    mov r0, r5
    movt r1, :upper16:.l474_13
    bl stpcpy
    mov r5, r0
.l474_3:
    mov r0, r4
    mov r1, #47
    bl strchr
    mov r1, r0
    mov r0, #0
    cmp r1, #0
    popne {r4, r5, r11, pc}
.l474_14:
    mov r0, r5
    mov r1, r4
    bl strcpy
    mov r0, #1
    pop {r4, r5, r11, pc}
    .section .rodata
.l474_0:
    .asciz "/usr/lib/locale/"
.l474_7:
    .asciz "utf8"
.l474_13:
    .asciz ".utf8"
    .balign 4

setlocale:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #588
    mov r6, #0
    cmp r0, #12
    bhi .l475_0
    mov r7, r1
    mov r4, r0
    cmp r1, #0
    beq .l475_1
    subs r8, r4, #6
    add r6, r4, #1
    movne r8, r4
    cmp r4, #6
    movweq r6, #13
    cmp r8, r6
    bhs .l475_2
    add r5, sp, #12
    mov r10, #0
    mov r9, r8
    stmib sp, {r6, r7}
.l475_3:
    cmp r9, #6
    str r10, [r5, r9, lsl #2]
    beq .l475_4
    ldrb r0, [r7]
    mov r5, r7
    cmp r0, #0
    bne .l475_5
    movw r0, :lower16:.l475_6
    movt r0, :upper16:.l475_6
    bl getenv
    cmp r0, #0
    ldrbne r1, [r0]
    movne r5, r0
    cmpne r1, #0
    bne .l475_7
    add r0, r9, r9, lsl #3
    movw r1, :lower16:__lasm_kinds
    movt r1, :upper16:__lasm_kinds
    add r0, r1, r0, lsl #1
    bl getenv
    cmp r0, #0
    ldrbne r1, [r0]
    movne r5, r0
    cmpne r1, #0
    bne .l475_7
    movw r0, :lower16:.l475_8
    movt r0, :upper16:.l475_8
    bl getenv
    movw r5, :lower16:.l475_9
    cmp r0, #0
    movt r5, :upper16:.l475_9
    beq .l475_5
    ldrb r1, [r0]
    mov r5, r0
.l475_7:
    movw r0, :lower16:.l475_9
    cmp r1, #0
    movt r0, :upper16:.l475_9
    moveq r5, r0
.l475_5:
    mov r0, r5
    bl strlen
    mov r10, r0
    mov r0, r5
    mov r1, #59
    bl strchr
    cmp r0, #0
    beq .l475_10
    add r0, r9, r9, lsl #3
    movw r1, :lower16:__lasm_kinds
    movt r1, :upper16:__lasm_kinds
    add r6, r1, r0, lsl #1
    mov r0, r6
    bl strlen
    mov r7, r0
.l475_11:
    mov r0, r5
    mov r1, r6
    mov r2, r7
    bl strncmp
    cmp r0, #0
    bne .l475_12
    ldrb r0, [r5, r7]
    cmp r0, #61
    beq .l475_13
.l475_12:
    mov r0, r5
    mov r1, #59
    bl strchr
    cmp r0, #0
    movne r5, r0
    ldrbne r0, [r5, #1]!
    cmpne r0, #0
    bne .l475_11
    b .l475_14
.l475_13:
    add r0, r7, r5
    mov r10, #0
    add r5, r0, #1
    b .l475_15
.l475_16:
    add r10, r10, #1
.l475_15:
    ldrb r0, [r5, r10]
    cmp r0, #0
    cmpne r0, #59
    bne .l475_16
.l475_10:
    cmp r10, #31
    bhi .l475_14
    add r0, sp, #64
    mov r1, r5
    add r11, r0, r9, lsl #5
    mov r2, r10
    mov r0, r11
    bl memcpy
    movw r1, :lower16:.l475_17
    mov r0, #0
    strb r0, [r11, r10]
    mov r0, r11
    movt r1, :upper16:.l475_17
    mov r10, #0
    bl strcmp
    ldr r7, [sp, #8]
    cmp r0, #0
    beq .l475_18
    movw r1, :lower16:.l475_19
    mov r0, r11
    movt r1, :upper16:.l475_19
    bl strcmp
    cmp r0, #0
    beq .l475_18
    ldrb r0, [r11]
    add r5, sp, #12
    ldr r6, [sp, #4]
    cmp r0, #0
    beq .l475_4
    movw r1, :lower16:.l475_9
    mov r0, r11
    movt r1, :upper16:.l475_9
    bl strcmp
    cmp r0, #0
    beq .l475_4
    movw r1, :lower16:.l475_20
    mov r0, r11
    movt r1, :upper16:.l475_20
    bl strcmp
    cmp r0, #0
    beq .l475_4
    add r0, sp, #484
    mov r1, r11
    bl __lasm_locale_folder
    cmp r0, #0
    beq .l475_21
    add r11, sp, #484
    mov r0, r11
    bl strlen
    add r0, r11, r0
    mov r1, #47
    movw r2, :lower16:__lasm_kinds
    strb r1, [r0], #1
    add r1, r9, r9, lsl #3
    movt r2, :upper16:__lasm_kinds
    add r1, r2, r1, lsl #1
    bl stpcpy
    cmp r9, #5
    bne .l475_22
    movw r1, :lower16:.l475_23
    movt r1, :upper16:.l475_23
    bl strcpy
.l475_22:
    add r1, sp, #480
    mov r0, r11
    bl __lasm_whole_file
    cmp r0, #0
    beq .l475_21
    ldr r1, [sp, #480]
    cmp r1, #8
    ldrge r2, [r0, #4]
    addge r2, r2, #2
    cmpge r1, r2, lsl #2
    blt .l475_24
    str r0, [r5, r9, lsl #2]
    b .l475_4
.l475_18:
    strb r10, [r11]
    add r5, sp, #12
    ldr r6, [sp, #4]
.l475_4:
    add r9, r9, #1
    cmp r9, r6
    bne .l475_3
    cmp r8, r6
    bhs .l475_2
    movw r0, :lower16:__lasm_rules
    add r1, sp, #64
    movt r0, :upper16:__lasm_rules
    add r10, r0, r8, lsl #2
    movw r0, :lower16:__lasm_locale_names
    add r9, r5, r8, lsl #2
    movt r0, :upper16:__lasm_locale_names
    add r5, r0, r8, lsl #5
    mov r0, r6
    add r6, r1, r8, lsl #5
    sub r11, r8, r0
    sub r8, r8, #6
    mov r7, #0
.l475_25:
    cmp r8, r7
    beq .l475_26
    ldr r0, [r10, -r7, lsl #2]
    bl free
    ldr r0, [r9, -r7, lsl #2]
    mov r1, r6
    str r0, [r10, -r7, lsl #2]
    mov r0, r5
    bl strcpy
.l475_26:
    sub r7, r7, #1
    add r5, r5, #32
    add r6, r6, #32
    cmp r11, r7
    bne .l475_25
.l475_2:
    movw r5, :lower16:__lasm_locale_names
    movw r1, :lower16:__lasm_utf8
    movt r5, :upper16:__lasm_locale_names
    movt r1, :upper16:__lasm_utf8
    ldrb r0, [r5]
    mov r6, #0
    cmp r0, #0
    movwne r0, #1
    str r0, [r1]
    beq .l475_27
    movw r0, :lower16:__lasm_locale_names
    movw r1, :lower16:.l475_9
    movt r0, :upper16:__lasm_locale_names
    movt r1, :upper16:.l475_9
    bl strcmp
    cmp r0, #0
    beq .l475_27
    movw r0, :lower16:__lasm_locale_names
    movw r1, :lower16:.l475_20
    movt r0, :upper16:__lasm_locale_names
    movt r1, :upper16:.l475_20
    bl strcmp
    cmp r0, #0
    beq .l475_27
    movw r0, :lower16:__lasm_locale_names
    movw r1, :lower16:.l475_28
    movt r0, :upper16:__lasm_locale_names
    movt r1, :upper16:.l475_28
    mov r2, #3
    bl strncmp
    mov r6, #1
    cmp r0, #0
    beq .l475_27
    movw r0, :lower16:__lasm_locale_names
    movw r1, :lower16:.l475_29
    movt r0, :upper16:__lasm_locale_names
    movt r1, :upper16:.l475_29
    mov r2, #5
    bl strncmp
    cmp r0, #0
    beq .l475_27
    movw r0, :lower16:__lasm_locale_names
    movw r1, :lower16:.l475_30
    movt r0, :upper16:__lasm_locale_names
    movt r1, :upper16:.l475_30
    mov r2, #6
    bl strncmp
    cmp r0, #0
    beq .l475_27
    movw r0, :lower16:__lasm_locale_names
    movw r1, :lower16:.l475_31
    movt r0, :upper16:__lasm_locale_names
    movt r1, :upper16:.l475_31
    mov r2, #5
    bl strncmp
    cmp r0, #0
    beq .l475_27
    movw r0, :lower16:__lasm_locale_names
    movw r1, :lower16:.l475_32
    movt r0, :upper16:__lasm_locale_names
    movt r1, :upper16:.l475_32
    mov r2, #5
    bl strncmp
    cmp r0, #0
    beq .l475_33
.l475_34:
    movw r0, :lower16:__lasm_locale_names
    movw r1, :lower16:.l475_35
    movt r0, :upper16:__lasm_locale_names
    movt r1, :upper16:.l475_35
    bl strstr
    mov r6, #2
    cmp r0, #0
    bne .l475_27
    movw r0, :lower16:__lasm_locale_names
    movw r1, :lower16:.l475_36
    movt r0, :upper16:__lasm_locale_names
    movt r1, :upper16:.l475_36
    bl strstr
    cmp r0, #0
    movwne r0, #1
    lsl r6, r0, #1
    b .l475_27
.l475_1:
    cmp r4, #6
    bne .l475_37
    movw r5, :lower16:__lasm_locale_names
    movw r6, :lower16:.l475_17
    mov r4, #1
    mov r7, #32
    movt r5, :upper16:__lasm_locale_names
    movt r6, :upper16:.l475_17
.l475_38:
    and r4, r4, #1
    cmp r7, #192
    beq .l475_39
    mov r0, r5
    ldrb r1, [r5]
    ldrb r2, [r0, r7]!
    cmp r1, #0
    mov r1, r5
    moveq r1, r6
    cmp r2, #0
    moveq r0, r6
    bl strcmp
    cmp r0, #0
    movne r4, #0
.l475_39:
    add r7, r7, #32
    cmp r7, #416
    bne .l475_38
    cmp r4, #0
    bne .l475_40
    movw r0, :lower16:__lasm_locale_name
    movw r4, :lower16:__lasm_kinds
    movt r0, :upper16:__lasm_locale_name
    mov r7, #0
    movt r4, :upper16:__lasm_kinds
    mov r8, #61
    mov r9, #59
.l475_41:
    cmp r7, #0
    beq .l475_42
    cmp r7, #6
    beq .l475_43
    strb r9, [r0], #1
.l475_42:
    mov r1, r4
    bl stpcpy
    strb r8, [r0], #1
    ldrb r1, [r5]
    cmp r1, #0
    mov r1, r5
    moveq r1, r6
    bl stpcpy
.l475_43:
    add r7, r7, #1
    add r5, r5, #32
    add r4, r4, #18
    cmp r7, #13
    bne .l475_41
    b .l475_44
.l475_37:
    movw r0, :lower16:__lasm_locale_names
    movw r6, :lower16:.l475_17
    movt r0, :upper16:__lasm_locale_names
    movt r6, :upper16:.l475_17
    ldrb r1, [r0, r4, lsl #5]!
    cmp r1, #0
    movne r6, r0
    b .l475_0
.l475_33:
    movw r0, :lower16:__lasm_locale_names
    movw r1, :lower16:.l475_45
    movt r0, :upper16:__lasm_locale_names
    movt r1, :upper16:.l475_45
    bl strstr
    cmp r0, #0
    beq .l475_34
.l475_27:
    movw r0, :lower16:__lasm_alphabet
    cmp r4, #6
    movt r0, :upper16:__lasm_alphabet
    str r6, [r0]
    bne .l475_46
    movw r6, :lower16:.l475_17
    mov r4, #1
    mov r7, #32
    movt r6, :upper16:.l475_17
.l475_47:
    and r4, r4, #1
    cmp r7, #192
    beq .l475_48
    mov r0, r5
    ldrb r1, [r5]
    ldrb r2, [r0, r7]!
    cmp r1, #0
    mov r1, r5
    moveq r1, r6
    cmp r2, #0
    moveq r0, r6
    bl strcmp
    cmp r0, #0
    movne r4, #0
.l475_48:
    add r7, r7, #32
    cmp r7, #416
    bne .l475_47
    cmp r4, #0
    beq .l475_49
.l475_40:
    ldrb r0, [r5]
    b .l475_50
.l475_46:
    movw r6, :lower16:.l475_17
    ldrb r0, [r5, r4, lsl #5]!
    movt r6, :upper16:.l475_17
.l475_50:
    cmp r0, #0
    movne r6, r5
    b .l475_0
.l475_49:
    movw r0, :lower16:__lasm_locale_name
    movw r4, :lower16:__lasm_kinds
    movt r0, :upper16:__lasm_locale_name
    mov r7, #0
    movt r4, :upper16:__lasm_kinds
    mov r8, #61
    mov r9, #59
.l475_51:
    cmp r7, #0
    beq .l475_52
    cmp r7, #6
    beq .l475_53
    strb r9, [r0], #1
.l475_52:
    mov r1, r4
    bl stpcpy
    strb r8, [r0], #1
    ldrb r1, [r5]
    cmp r1, #0
    mov r1, r5
    moveq r1, r6
    bl stpcpy
.l475_53:
    add r7, r7, #1
    add r5, r5, #32
    add r4, r4, #18
    cmp r7, #13
    bne .l475_51
.l475_44:
    movw r6, :lower16:__lasm_locale_name
    movt r6, :upper16:__lasm_locale_name
    b .l475_0
.l475_24:
    bl free
.l475_21:
    mov r0, #0
    str r0, [r5, r9, lsl #2]
.l475_14:
    mov r6, #0
    cmp r9, r8
    ble .l475_0
    add r0, sp, #12
    sub r4, r0, #4
.l475_54:
    ldr r0, [r4, r9, lsl #2]
    bl free
    sub r9, r9, #1
    cmp r9, r8
    bgt .l475_54
.l475_0:
    mov r0, r6
    add sp, sp, #588
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
    .section .rodata
.l475_6:
    .asciz "LC_ALL"
.l475_8:
    .asciz "LANG"
.l475_9:
    .asciz "C.UTF-8"
.l475_17:
    .asciz "C"
.l475_19:
    .asciz "POSIX"
.l475_20:
    .asciz "C.utf8"
.l475_23:
    .asciz "/SYS_LC_MESSAGES"
.l475_28:
    .asciz "tr_"
.l475_29:
    .asciz "az_AZ"
.l475_30:
    .asciz "crh_UA"
.l475_31:
    .asciz "ku_TR"
.l475_32:
    .asciz "tt_RU"
.l475_35:
    .asciz "_ET"
.l475_36:
    .asciz "_ER"
.l475_45:
    .asciz "@iqtelif"
    .balign 4

localeconv:
    movw r12, :lower16:__lasm_rules
    movt r12, :upper16:__lasm_rules
    ldr r2, [r12, #4]
    cmp r2, #0
    beq .l476_0
    ldr r0, [r2, #8]
    add r0, r2, r0
    b .l476_1
.l476_0:
    movw r0, :lower16:.l476_2
    movt r0, :upper16:.l476_2
.l476_1:
    push {r4, lr}
    movw lr, :lower16:__lasm_conventions
    add r3, r2, #12
    movt lr, :upper16:__lasm_conventions
    mov r1, #0
    str r0, [lr]
.l476_3:
    cmp r2, #0
    beq .l476_4
    ldr r0, [r3, r1, lsl #2]
    add r0, r2, r0
    b .l476_5
.l476_4:
    movw r0, :lower16:.l476_6
    movt r0, :upper16:.l476_6
.l476_5:
    add r4, lr, r1, lsl #2
    add r1, r1, #1
    cmp r1, #2
    str r0, [r4, #4]
    bne .l476_3
    ldr r1, [r12, #16]
    mov r3, #0
    add r2, r1, #8
.l476_7:
    cmp r1, #0
    beq .l476_8
    ldr r0, [r2, -r3, lsl #2]
    add r0, r1, r0
    b .l476_9
.l476_8:
    movw r0, :lower16:.l476_6
    movt r0, :upper16:.l476_6
.l476_9:
    sub r4, lr, r3, lsl #2
    sub r3, r3, #1
    cmn r3, #7
    str r0, [r4, #12]
    bne .l476_7
    ldr r0, [lr, #8]
    movw r12, :lower16:.l476_6
    ldr r3, [lr, #28]
    movt r12, :upper16:.l476_6
    ldrb r4, [r0]
    and r4, r4, #127
    cmp r4, #127
    moveq r0, r12
    str r0, [lr, #8]
    ldrb r0, [r3]
    and r0, r0, #127
    cmp r0, #127
    moveq r3, r12
    str r3, [lr, #28]
    mov r3, #0
.l476_10:
    cmp r1, #0
    beq .l476_11
    cmp r3, #8
    mov r0, #32
    movwlo r0, #28
    add r0, r2, r0
    ldr r0, [r0, r3, lsl #2]
    ldrb r0, [r1, r0]
    uxtb r4, r0
    cmp r4, #255
    moveq r0, #127
    b .l476_12
.l476_11:
    mov r0, #127
.l476_12:
    add r4, lr, r3
    add r3, r3, #1
    cmp r3, #14
    strb r0, [r4, #40]
    bne .l476_10
    movw r0, :lower16:__lasm_conventions
    movt r0, :upper16:__lasm_conventions
    pop {r4, pc}
    .section .rodata
.l476_2:
    .asciz "."
.l476_6:
    .zero 1
    .balign 4

__lasm_c_time_text:
    cmp r0, #110
    mov r1, r0
    subgt r1, r1, #85
    cmp r0, #134
    subgt r1, r0, #121
    cmp r1, #39
    bgt .l477_0
    add r0, r1, r1, lsl #2
    movw r1, :lower16:__lasm_time_names
    movt r1, :upper16:__lasm_time_names
    add r0, r1, r0, lsl #1
    bx lr
.l477_0:
    cmp r1, #41
    ble .l477_1
    cmp r1, #42
    movweq r0, :lower16:.l477_2
    movteq r0, :upper16:.l477_2
    bxeq lr
.l477_3:
    cmp r1, #43
    movweq r0, :lower16:.l477_4
    movteq r0, :upper16:.l477_4
    bxeq lr
.l477_5:
    cmp r1, #108
    movweq r0, :lower16:.l477_6
    movteq r0, :upper16:.l477_6
    bxeq lr
    b .l477_7
.l477_1:
    cmp r1, #40
    movweq r0, :lower16:.l477_8
    movteq r0, :upper16:.l477_8
    bxeq lr
.l477_9:
    cmp r1, #41
    movweq r0, :lower16:.l477_10
    movteq r0, :upper16:.l477_10
    bxeq lr
.l477_7:
    movw r0, :lower16:.l477_11
    movt r0, :upper16:.l477_11
    bx lr
    .section .rodata
.l477_2:
    .asciz "%H:%M:%S"
.l477_4:
    .asciz "%I:%M:%S %p"
.l477_6:
    .asciz "%a %b %e %H:%M:%S %Z %Y"
.l477_8:
    .asciz "%a %b %e %H:%M:%S %Y"
.l477_10:
    .asciz "%m/%d/%y"
.l477_11:
    .zero 1
    .balign 4

__lasm_time_text:
    movw r1, :lower16:__lasm_rules
    movt r1, :upper16:__lasm_rules
    ldr r1, [r1, #8]
    cmp r1, #0
    beq .l478_0
    ldr r2, [r1, #4]
    cmp r2, r0
    movwls r0, :lower16:.l478_1
    movtls r0, :upper16:.l478_1
    bxls lr
.l478_2:
    add r0, r1, r0, lsl #2
    ldr r0, [r0, #8]
    add r0, r1, r0
    bx lr
.l478_0:
    b __lasm_c_time_text
    .section .rodata
.l478_1:
    .zero 1
    .balign 4

nl_langinfo:
    push {r11, lr}
    movw lr, :lower16:.l479_0
    lsr r2, r0, #16
    movt lr, :upper16:.l479_0
    cmp r2, #12
    bhi .l479_1
    cmp r2, #6
    beq .l479_1
    movw r1, :lower16:__lasm_utf8
    eor r3, r0, #14
    movt r1, :upper16:__lasm_utf8
    ldr r1, [r1]
    orrs r1, r3, r1
    movw r3, :lower16:.l479_2
    movw r1, :lower16:.l479_3
    movt r3, :upper16:.l479_2
    movt r1, :upper16:.l479_3
    moveq r1, r3
    cmp r0, #14
    beq .l479_4
    movw r1, :lower16:__lasm_rules
    uxth r0, r0
    movt r1, :upper16:__lasm_rules
    cmp r2, #2
    bne .l479_5
    ldr r2, [r1, #8]
    cmp r2, #0
    beq .l479_6
    ldr r1, [r2, #4]
    cmp r1, r0
    mov r1, lr
    addhi r0, r2, r0, lsl #2
    ldrhi r0, [r0, #8]
    addhi r1, r2, r0
    b .l479_4
.l479_1:
    mov r1, lr
.l479_4:
    mov r0, r1
    pop {r11, pc}
.l479_5:
    ldr r12, [r1, r2, lsl #2]
    cmp r12, #0
    beq .l479_7
    ldr r1, [r12, #4]
    cmp r0, r1
    mov r1, lr
    addlo r0, r12, r0, lsl #2
    ldrlo r0, [r0, #8]
    addlo r1, r12, r0
    b .l479_4
.l479_6:
    pop {r11, lr}
    b __lasm_c_time_text
.l479_7:
    cmp r2, #1
    cmpeq r0, #0
    beq .l479_8
    cmp r2, #5
    bne .l479_9
    cmp r0, #1
    bhi .l479_9
    movw r2, :lower16:.l479_10
    movw r1, :lower16:.l479_11
    movt r2, :upper16:.l479_10
    movt r1, :upper16:.l479_11
    cmp r0, #0
    movne r1, r2
    b .l479_4
.l479_8:
    movw r1, :lower16:.l479_12
    movt r1, :upper16:.l479_12
    b .l479_4
.l479_9:
    eor r0, r0, #15
    eor r1, r2, #4
    orrs r0, r1, r0
    movw r1, :lower16:.l479_0
    movw r0, :lower16:.l479_13
    movt r1, :upper16:.l479_0
    movt r0, :upper16:.l479_13
    moveq r1, r0
    b .l479_4
    .section .rodata
.l479_0:
    .zero 1
.l479_2:
    .asciz "ANSI_X3.4-1968"
.l479_3:
    .asciz "UTF-8"
.l479_10:
    .asciz "^[nN]"
.l479_11:
    .asciz "^[yY]"
.l479_12:
    .asciz "."
.l479_13:
    .asciz "-"
    .balign 4

strcoll:
    mov r2, r1
    movw r1, :lower16:__lasm_rules
    movt r1, :upper16:__lasm_rules
    ldr r1, [r1, #12]
    cmp r1, #0
    beq .l480_0
    push {r4, r5, r7, lr}
    movw r1, :lower16:__lasm_locale_names
    movw r7, #4093
    movt r1, :upper16:__lasm_locale_names
    add r12, r1, #96
    mov r1, r0
    mov r3, #1
    mov r0, r12
    mov r4, #0
    mov r5, #0
    svc #0
    pop {r4, r5, r7, pc}
.l480_0:
    mov r1, r2
    b strcmp

strxfrm:
    push {r4, r5, r6, r7, r11, lr}
    mov r6, r0
    movw r0, :lower16:__lasm_rules
    movt r0, :upper16:__lasm_rules
    mov r4, r2
    ldr r0, [r0, #12]
    mov r5, r1
    cmp r0, #0
    beq .l481_0
    movw r0, :lower16:__lasm_locale_names
    mov r1, r5
    movt r0, :upper16:__lasm_locale_names
    mov r3, r4
    add r0, r0, #96
    movw r7, #4092
    mov r2, r6
    mov r4, #1
    mov r5, #0
    svc #0
    pop {r4, r5, r6, r7, r11, pc}
.l481_0:
    mov r0, r5
    bl strlen
    mov r7, r0
    cmp r4, #0
    beq .l481_1
    cmp r7, r4
    mov r0, r6
    addlo r4, r7, #1
    mov r1, r5
    mov r2, r4
    bl memcpy
.l481_1:
    mov r0, r7
    pop {r4, r5, r6, r7, r11, pc}

wcscoll:
    mov r2, r1
    movw r1, :lower16:__lasm_rules
    movt r1, :upper16:__lasm_rules
    ldr r1, [r1, #12]
    cmp r1, #0
    beq .l482_0
    push {r4, r5, r7, lr}
    movw r1, :lower16:__lasm_locale_names
    movw r7, #4093
    movt r1, :upper16:__lasm_locale_names
    add r12, r1, #96
    mov r1, r0
    mov r3, #4
    mov r0, r12
    mov r4, #0
    mov r5, #0
    svc #0
    pop {r4, r5, r7, pc}
.l482_0:
    mov r1, r2
    b wcscmp

wcsxfrm:
    push {r4, r5, r6, r7, r11, lr}
    mov r6, r0
    movw r0, :lower16:__lasm_rules
    movt r0, :upper16:__lasm_rules
    mov r5, r2
    ldr r0, [r0, #12]
    mov r4, r1
    cmp r0, #0
    beq .l483_0
    movw r0, :lower16:__lasm_locale_names
    mov r1, r4
    movt r0, :upper16:__lasm_locale_names
    mov r3, r5
    add r0, r0, #96
    movw r7, #4092
    mov r2, r6
    mov r4, #4
    mov r5, #0
    svc #0
    pop {r4, r5, r6, r7, r11, pc}
.l483_0:
    mov r0, r4
    bl wcslen
    mov r7, r0
    cmp r5, #0
    beq .l483_1
    cmp r7, r5
    mov r0, r6
    addlo r5, r7, #1
    mov r1, r4
    lsl r2, r5, #2
    bl memcpy
.l483_1:
    mov r0, r7
    pop {r4, r5, r6, r7, r11, pc}

__lasm_money_put:
    ldrb r12, [r1]
    cmp r12, #0
    bxeq lr
.l484_0:
    ldr r2, [r0]
    add r1, r1, #1
.l484_1:
    ldr r3, [r0, #4]
    cmp r2, r3
    strblo r12, [r2]
    ldrlo r2, [r0]
    add r2, r2, #1
    str r2, [r0]
    ldrb r12, [r1], #1
    cmp r12, #0
    bne .l484_1
    bx lr

vstrfmon:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    add r11, sp, #28
    sub sp, sp, #4
    vpush {d8}
    sub sp, sp, #144
    ldrb r7, [r2]
    mov r10, r0
    add r0, r0, r1
    mov r9, r2
    cmp r7, #0
    str r3, [r11, #-48]
    str r0, [r11, #-52]
    mov r2, r10
    str r10, [r11, #-56]
    str r3, [r11, #-60]
    str r10, [r11, #-184]
    beq .l485_0
    sub r6, r11, #56
    sub r1, r11, #62
    mov r5, #0
.l485_1:
    strb r5, [r11, #-61]
    ldrb r0, [r9]
    strb r7, [r11, #-62]
    cmp r0, #37
    bne .l485_2
    ldrb r3, [r9, #1]!
    cmp r3, #37
    bne .l485_3
.l485_2:
    mov r0, r6
    bl __lasm_money_put
    b .l485_4
.l485_3:
    mov r4, #32
    mov r2, #1
    mov r5, #0
    mov r10, #0
    mov r7, #1
.l485_5:
    cmp r3, #44
    bgt .l485_6
    cmp r3, #33
    beq .l485_7
    cmp r3, #40
    beq .l485_8
    cmp r3, #43
    beq .l485_9
    b .l485_10
.l485_6:
    cmp r3, #45
    beq .l485_11
    cmp r3, #61
    beq .l485_12
    cmp r3, #94
    bne .l485_10
    mov r7, #0
    b .l485_9
.l485_7:
    mov r2, #0
    b .l485_9
.l485_11:
    mov r5, #1
    b .l485_9
.l485_8:
    mov r10, #1
    b .l485_9
.l485_12:
    mov r0, r9
    ldrb r1, [r0, #1]!
    cmp r1, #0
    beq .l485_13
    mov r4, r1
    mov r9, r0
.l485_9:
    ldrb r3, [r9, #1]!
    b .l485_5
.l485_10:
    sub r0, r3, #48
    str r2, [r11, #-100]
    mov r2, #0
    cmp r0, #9
    bhi .l485_14
.l485_15:
    add r2, r2, r2, lsl #2
    ldrb r0, [r9, #1]!
    add r1, r3, r2, lsl #1
    sub r2, r1, #48
    sub r1, r0, #48
    cmp r1, #10
    mov r3, r0
    blo .l485_15
    b .l485_16
.l485_13:
    mov r1, #0
    str r2, [r11, #-100]
    mov r0, #61
    str r1, [r11, #-128]
    mvn r8, #0
    mvn r3, #0
    b .l485_17
.l485_14:
    mov r0, r3
.l485_16:
    mvn r3, #0
    cmp r0, #35
    str r2, [r11, #-128]
    bne .l485_18
    mov r1, r9
    mov r8, #0
    ldrb r2, [r1, #1]!
    sub r0, r2, #48
    cmp r0, #9
    bhi .l485_19
    add r1, r9, #2
.l485_20:
    add r6, r8, r8, lsl #2
    ldrb r0, [r1], #1
    add r2, r2, r6, lsl #1
    sub r8, r2, #48
    sub r2, r0, #48
    cmp r2, #10
    mov r2, r0
    blo .l485_20
    sub r1, r1, #1
    b .l485_21
.l485_18:
    mvn r8, #0
    mov r1, r9
    b .l485_21
.l485_19:
    mov r0, r2
.l485_21:
    cmp r0, #46
    bne .l485_22
    mov r9, r1
    mov r3, #0
    ldrb r2, [r9, #1]!
    sub r0, r2, #48
    cmp r0, #9
    bhi .l485_23
    add r1, r1, #2
.l485_24:
    add r3, r3, r3, lsl #2
    ldrb r0, [r1], #1
    add r2, r2, r3, lsl #1
    sub r3, r2, #48
    sub r2, r0, #48
    cmp r2, #10
    mov r2, r0
    blo .l485_24
    sub r9, r1, #1
    b .l485_17
.l485_22:
    mov r9, r1
    b .l485_17
.l485_23:
    mov r0, r2
.l485_17:
    cmp r0, #76
    addeq r9, r9, #1
    ldrb r6, [r9]
    cmp r6, #105
    cmpne r6, #110
    bne .l485_25
    cmn r3, #1
    str r4, [r11, #-132]
    str r5, [r11, #-152]
    bgt .l485_26
    movw r1, :lower16:__lasm_rules
    movt r1, :upper16:__lasm_rules
    ldr r1, [r1, #16]
    cmp r1, #0
    beq .l485_27
    cmp r6, #105
    mov r2, #28
    movwne r2, #32
    add r2, r1, r2
    ldr r2, [r2, #8]
    ldrb r1, [r1, r2]
    uxtb r3, r1
    cmp r3, #255
    moveq r3, #2
    b .l485_26
.l485_27:
    mov r3, #2
.l485_26:
    ldr r1, [r11, #-60]
    add r1, r1, #7
    bic r1, r1, #7
    vldmia r1!, {d16}
    str r1, [r11, #-60]
    vmov r2, r5, d16
    vneg.f64 d17, d16
    sub sp, sp, #8
    cmp r5, #0
    movw r4, :lower16:.l485_28
    vselge.f64 d8, d16, d17
    cmp r0, #76
    movw r0, :lower16:.l485_29
    movt r4, :upper16:.l485_28
    movt r0, :upper16:.l485_29
    mov r1, #0
    moveq r4, r0
    mov r0, #0
    mov r2, r4
    str r5, [r11, #-96]
    vstr d8, [sp]
    mov r5, r3
    bl snprintf
    add sp, sp, #8
    add r2, r0, #8
    str sp, [r11, #-136]
    add r1, r2, r0, lsl #2
    bic r2, r2, #7
    sub r2, sp, r2
    bic r1, r1, #7
    mov sp, r2
    sub r1, sp, r1
    str r1, [r11, #-84]
    mov sp, r1
    vpush {d8}
    add r1, r0, #1
    str r0, [r11, #-108]
    str r2, [r11, #-112]
    mov r0, r2
    mov r2, r4
    mov r3, r5
    str r5, [r11, #-92]
    bl snprintf
    add sp, sp, #8
    movw r0, :lower16:__lasm_rules
    cmp r7, #0
    movt r0, :upper16:__lasm_rules
    ldr r0, [r0, #16]
    beq .l485_30
    movw r1, :lower16:.l485_31
    sub r7, r11, #56
    movt r1, :upper16:.l485_31
    cmp r0, #0
    mov r5, r1
    str r1, [r11, #-80]
    beq .l485_32
    ldr r1, [r0, #24]
    add r5, r0, r1
    b .l485_33
.l485_30:
    movw r5, :lower16:.l485_31
    sub r7, r11, #56
    movt r5, :upper16:.l485_31
    cmp r0, #0
    mov r1, r5
    str r5, [r11, #-80]
    beq .l485_32
.l485_33:
    ldrd r2, r3, [r0, #16]
    str r5, [r11, #-80]
    add r5, r0, r3
    add r1, r0, r2
.l485_32:
    ldr r4, [r11, #-108]
    ldr r0, [r11, #-92]
    str r1, [r11, #-160]
    cmp r0, #0
    mov r2, r4
    beq .l485_34
    movw r0, :lower16:__lasm_rules
    movt r0, :upper16:__lasm_rules
    ldr r0, [r0, #4]
    cmp r0, #0
    beq .l485_35
    ldr r1, [r0, #8]
    add r0, r0, r1
    b .l485_36
.l485_35:
    movw r0, :lower16:.l485_37
    movt r0, :upper16:.l485_37
.l485_36:
    bl strlen
    ldr r1, [r11, #-92]
    add r0, r1, r0
    sub r2, r4, r0
.l485_34:
    ldr r1, [r11, #-112]
    ldrb r0, [r1]
    sub r0, r0, #58
    str r0, [r11, #-148]
    cmn r0, #10
    bhs .l485_38
    ldr r5, [r11, #-84]
    mov r0, r5
    bl strcpy
    mov r0, r4
    mov r4, #0
    b .l485_39
.l485_38:
    sub sp, sp, #8
    str r5, [sp]
    mov r0, #0
    ldr r5, [r11, #-84]
    mov r4, #0
    ldr r3, [r11, #-80]
    str r0, [sp, #4]
    mov r0, r5
    bl __lasm_grouped
    add sp, sp, #8
.l485_39:
    strb r4, [r5, r0]
    movw r0, :lower16:__lasm_rules
    movt r0, :upper16:__lasm_rules
    ldr r0, [r0, #16]
    mov r1, #32
    str r4, [r11, #-68]
    cmp r0, #0
    str r4, [r11, #-72]
    strh r1, [r11, #-74]
    beq .l485_40
    subs r1, r6, #105
    movwne r1, #1
    add r1, r0, r1, lsl #2
    ldr r1, [r1, #8]
    add r1, r0, r1
    b .l485_41
.l485_40:
    movw r1, :lower16:.l485_31
    movt r1, :upper16:.l485_31
.l485_41:
    ldr r4, [r11, #-96]
    mov r5, #9
    cmp r6, #105
    str r6, [r11, #-140]
    bne .l485_42
    ldrb r0, [r1]
    mov r5, #16
    cmp r0, #0
    beq .l485_42
    sub r0, r11, #72
    mov r2, #3
    bl memcpy
    movw r0, :lower16:__lasm_rules
    movt r0, :upper16:__lasm_rules
    ldr r0, [r0, #16]
    cmp r0, #0
    beq .l485_43
    ldr r1, [r0, #8]
    add r0, r0, r1
    b .l485_44
.l485_43:
    movw r0, :lower16:.l485_31
    movt r0, :upper16:.l485_31
.l485_44:
    sub r1, r11, #72
    ldrb r0, [r0, #3]
    strb r0, [r11, #-74]
.l485_42:
    ldr r0, [r11, #-100]
    lsr r6, r4, #31
    str r1, [r11, #-168]
    cmp r0, #0
    movw r0, :lower16:.l485_31
    movt r0, :upper16:.l485_31
    movne r0, r1
    str r0, [r11, #-164]
    mov r0, r1
    bl strlen
    str r0, [r11, #-124]
    movw r0, :lower16:__lasm_rules
    movt r0, :upper16:__lasm_rules
    clz r2, r10
    ldr r3, [r0, #16]
    str r6, [r11, #-144]
    cmp r3, #0
    beq .l485_45
    add r0, r3, r6, lsl #2
    cmn r4, #1
    mov r1, r4
    ldr r0, [r0, #28]
    add r7, r3, r0
    bgt .l485_46
    ldrb r0, [r7]
    cmp r0, #0
    movw r0, :lower16:.l485_47
    movt r0, :upper16:.l485_47
    moveq r7, r0
.l485_46:
    lsl r0, r6, #1
    add r1, r3, r5, lsl #2
    add r0, r1, r0, lsl #2
    str r7, [r11, #-116]
    ldrd r0, r1, [r0, #8]
    ldrb r7, [r3, r1]
    ldrb r0, [r3, r0]
    uxtb r1, r7
    subs lr, r1, #255
    movne lr, r7
    uxtb r0, r0
    cmp r0, #0
    movwne r0, #1
    cmp r10, #0
    str r0, [r11, #-104]
    beq .l485_48
    ldr r4, [r11, #-96]
    mov r0, #20
    mov r12, #0
    cmn r4, #1
    movwgt r0, #24
    cmp r4, #0
    add r0, r3, r0
    ldr r0, [r0, #8]
    add r10, r3, r0
    mov r0, #2
    and r0, r0, r4, lsr #30
    orr r0, r0, r5
    eor r7, r0, #2
    bmi .l485_49
    mov r0, #0
    str r0, [r11, #-88]
    b .l485_50
.l485_45:
    lsr r2, r2, #5
    cmn r4, #1
    mov r1, #0
    str r2, [r11, #-88]
    ble .l485_51
    mov r0, #1
    movw r10, :lower16:.l485_47
    str r0, [r11, #-156]
    movw r0, :lower16:.l485_31
    movt r0, :upper16:.l485_31
    movt r10, :upper16:.l485_47
    str r0, [r11, #-116]
    mov r12, #1
    mov r4, #0
    b .l485_52
.l485_48:
    ldr r0, [r11, #-140]
    mov r7, #20
    ldr r4, [r11, #-96]
    cmp r0, #105
    mov r0, #80
    movwne r0, #52
    cmn r4, #1
    add r0, r3, r0
    movwgt r7, #24
    add r0, r0, r6, lsl #2
    add r7, r3, r7
    ldr r0, [r0, #8]
    ldr r7, [r7, #8]
    ldrb r0, [r3, r0]
    add r10, r3, r7
    uxtb r6, r0
    cmp r6, #255
    movweq r0, #1
    cmn r4, #1
    uxtb r0, r0
    str r0, [r11, #-88]
    mov r0, #2
    and r0, r0, r4, lsr #30
    orr r0, r0, r5
    eor r7, r0, #2
    ble .l485_53
.l485_50:
    ldrb r0, [r10]
    lsr r2, r2, #5
    mov r4, #0
    mov r12, #1
    cmp r0, #0
    movw r0, :lower16:.l485_47
    movt r0, :upper16:.l485_47
    moveq r10, r0
    b .l485_54
.l485_49:
    mov r0, #0
    mov r4, #1
    mov r2, #0
    str r0, [r11, #-88]
    b .l485_54
.l485_51:
    mov r0, #1
    movw r10, :lower16:.l485_31
    str r0, [r11, #-156]
    movw r0, :lower16:.l485_47
    movt r0, :upper16:.l485_47
    movt r10, :upper16:.l485_31
    mov r12, #0
    mov r4, #1
    str r0, [r11, #-116]
.l485_52:
    mov r0, #1
    mov lr, #0
    str r0, [r11, #-104]
    str r2, [r11, #-120]
    b .l485_55
.l485_53:
    mov r4, #1
    mov r12, #0
    mov r2, #1
.l485_54:
    add r0, r3, r7, lsl #2
    ldr r5, [r0, #12]
    ldr r0, [r0, #8]
    ldrb r7, [r3, r5]
    ldrb r6, [r3, r0]
    uxtb r0, r7
    subs r1, r0, #255
    movne r1, r7
    uxtb r0, r6
    cmp r0, #0
    movwne r0, #1
    cmp r2, #0
    str r0, [r11, #-156]
    mov r0, #0
    str r0, [r11, #-120]
    beq .l485_56
    ldr r0, [r11, #-140]
    mov r2, #80
    cmp r0, #105
    movwne r2, #52
    add r2, r3, r2
    add r2, r2, r12, lsl #2
    ldr r2, [r2, #8]
    ldrb r2, [r3, r2]
    uxtb r3, r2
    cmp r3, #255
    movweq r2, #1
    uxtb r0, r2
    str r0, [r11, #-120]
.l485_56:
    sub r7, r11, #56
.l485_55:
    ldr r5, [r11, #-84]
    cmp r8, #0
    ldr r0, [r11, #-56]
    str r0, [r11, #-140]
    uxtb r0, lr
    str r0, [r11, #-96]
    bmi .l485_57
    str r10, [r11, #-180]
    mov r10, r12
    cmp r8, #2
    str r1, [r11, #-176]
    str r4, [r11, #-172]
    blo .l485_58
    ldr r0, [r11, #-80]
    mov r7, #1
    mov r5, r8
    ldrb r3, [r0]
    sub lr, r3, #1
.l485_59:
    ldr r4, [r11, #-80]
    mov r6, #0
    cmp lr, #125
    mov r1, r3
    mov r2, r7
    mov r12, #1
    bhi .l485_60
.l485_61:
    sub r2, r2, r1
    mov r6, #0
    cmp r2, #1
    movwlt r6, #1
    blt .l485_62
    mov r1, r4
    ldrb r0, [r1, #1]!
    cmp r0, #0
    movne r4, r1
    ldrb r1, [r4]
    sub r0, r1, #1
    cmp r0, #126
    blo .l485_61
    mov r12, #1
    b .l485_60
.l485_62:
    mov r12, r2
.l485_60:
    clz r0, r12
    add r7, r7, #1
    cmp r7, r8
    lsr r0, r0, #5
    and r0, r6, r0
    add r5, r5, r0
    bne .l485_59
    b .l485_63
.l485_58:
    mov r5, r8
.l485_63:
    ldr r0, [r11, #-176]
    ldr r1, [r11, #-120]
    uxtb r4, r0
    cmp r1, #2
    bhs .l485_64
    mov lr, r10
    ldr r8, [r11, #-88]
    ldr r12, [r11, #-144]
    movw r6, :lower16:.l485_65
    ldr r10, [r11, #-156]
    sub r7, r11, #56
    cmp r1, #0
    movt r6, :upper16:.l485_65
    bne .l485_66
    b .l485_67
.l485_64:
    ldr r10, [r11, #-156]
    subs r0, r1, #2
    ldr r8, [r11, #-88]
    movw r6, :lower16:.l485_65
    ldr r12, [r11, #-144]
    sub r7, r11, #56
    movwne r0, #1
    mov lr, #0
    tst r10, r0
    movt r6, :upper16:.l485_65
    beq .l485_68
.l485_66:
    ldr r0, [r11, #-180]
    bl strlen
    ldr r1, [r11, #-120]
    mov lr, r0
    ldr r12, [r11, #-144]
.l485_68:
    cmp r1, #4
    beq .l485_69
.l485_67:
    cmp r4, #0
    beq .l485_70
    cmp r4, #1
    andne r4, r1, #1
    b .l485_69
.l485_70:
    mov r4, #0
.l485_69:
    cmp r4, #0
    ldr r4, [r11, #-124]
    addne r4, r4, #1
    cmp r10, #0
    moveq r4, r10
    cmp r8, #2
    bhs .l485_71
    cmp r8, #0
    bne .l485_72
    b .l485_73
.l485_71:
    ldr r1, [r11, #-104]
    mov r0, #0
    movwgt r0, #1
    mov r12, #0
    tst r1, r0
    beq .l485_74
.l485_72:
    ldr r0, [r11, #-116]
    mov r10, lr
    bl strlen
    mov lr, r10
    mov r12, r0
.l485_74:
    ldr r0, [r11, #-96]
    cmp r8, #4
    beq .l485_75
.l485_73:
    ldr r0, [r11, #-96]
    cmp r0, #0
    beq .l485_76
    cmp r0, #1
    andne r0, r8, #1
    b .l485_75
.l485_76:
    mov r0, #0
.l485_75:
    add r1, r4, lr
    cmp r0, #0
    sub r2, r1, r12
    ldr r1, [r11, #-104]
    ldr r3, [r11, #-124]
    mvnne r0, #0
    cmp r1, #0
    subne r1, r0, r3
    add r0, r2, r1
    cmp r0, #1
    blt .l485_77
    add r0, r1, r4
    add r0, r0, lr
    sub r0, r0, r12
    add r4, r0, #1
.l485_78:
    mov r0, r7
    mov r1, r6
    bl __lasm_money_put
    sub r4, r4, #1
    cmp r4, #1
    bhi .l485_78
.l485_77:
    mov r8, r5
    ldr r5, [r11, #-84]
    ldr r4, [r11, #-172]
.l485_57:
    ldr r0, [r11, #-88]
    clz r0, r0
    lsr r0, r0, #5
    ands r0, r4, r0
    str r0, [r11, #-80]
    beq .l485_79
    movw r1, :lower16:.l485_80
    mov r0, r7
    movt r1, :upper16:.l485_80
    bl __lasm_money_put
    ldr r0, [r11, #-104]
    mov r4, #1
    cmp r0, #0
    beq .l485_81
.l485_82:
    ldr r1, [r11, #-164]
    mov r0, r7
    bl __lasm_money_put
.l485_83:
    ldr r0, [r11, #-100]
    mov r4, #0
    cmp r0, #0
    beq .l485_81
    ldr r0, [r11, #-96]
    cmp r0, #1
    bne .l485_81
    mov r0, r7
    sub r1, r11, #74
    b .l485_84
.l485_79:
    ldr r0, [r11, #-104]
    cmp r0, #0
    beq .l485_85
    ldr r4, [r11, #-88]
    and r0, r4, #253
    cmp r0, #1
    bne .l485_86
    ldr r1, [r11, #-116]
    mov r0, r7
    bl __lasm_money_put
    ldr r0, [r11, #-96]
    cmp r0, #2
    bne .l485_82
    movw r1, :lower16:.l485_65
    mov r0, r7
    movt r1, :upper16:.l485_65
    bl __lasm_money_put
    b .l485_82
.l485_85:
    ldr r0, [r11, #-88]
    mov r4, #1
    cmp r0, #1
    bne .l485_81
    ldr r1, [r11, #-116]
    mov r0, r7
.l485_84:
    bl __lasm_money_put
.l485_81:
    ldrb r2, [r5]
    ldr r0, [r11, #-132]
    cmp r2, #0
    strb r0, [r11, #-62]
    beq .l485_87
    add r1, r5, #1
    mov r0, #0
.l485_88:
    and r2, r2, #192
    ldrb r3, [r1], #1
    cmp r2, #128
    addne r0, r0, #1
    cmp r3, #0
    mov r2, r3
    bne .l485_88
    b .l485_89
.l485_87:
    mov r0, #0
.l485_89:
    sub r0, r8, r0
    sub r6, r11, #62
    cmp r0, #1
    blt .l485_90
    add r5, r0, #1
.l485_91:
    mov r0, r7
    mov r1, r6
    bl __lasm_money_put
    sub r5, r5, #1
    cmp r5, #1
    bhi .l485_91
.l485_90:
    ldr r1, [r11, #-84]
    mov r0, r7
    bl __lasm_money_put
    ldr r2, [r11, #-92]
    movw r8, :lower16:.l485_65
    ldr r10, [r11, #-88]
    movt r8, :upper16:.l485_65
    cmp r2, #0
    beq .l485_92
    ldr r0, [r11, #-148]
    cmn r0, #10
    blo .l485_92
    ldr r1, [r11, #-160]
    ldrb r0, [r1]
    cmp r0, #0
    bne .l485_93
    movw r0, :lower16:__lasm_rules
    movt r0, :upper16:__lasm_rules
    ldr r0, [r0, #4]
    cmp r0, #0
    beq .l485_94
    ldr r1, [r0, #8]
    add r1, r0, r1
    b .l485_93
.l485_86:
    ldr r1, [r11, #-164]
    mov r0, r7
    bl __lasm_money_put
    cmp r4, #4
    bne .l485_83
    ldr r0, [r11, #-100]
    cmp r0, #0
    beq .l485_95
    ldr r0, [r11, #-96]
    cmp r0, #2
    bne .l485_95
    sub r1, r11, #74
    mov r0, r7
    bl __lasm_money_put
    ldr r1, [r11, #-116]
    mov r0, r7
    bl __lasm_money_put
    mov r4, #0
    b .l485_81
.l485_94:
    movw r1, :lower16:.l485_37
    movt r1, :upper16:.l485_37
.l485_93:
    sub r6, r11, #56
    rsb r5, r2, #0
    mov r0, r6
    bl __lasm_money_put
    ldr r0, [r11, #-108]
    ldr r1, [r11, #-112]
    add r0, r1, r0
    add r1, r0, r5
    mov r0, r6
    bl __lasm_money_put
.l485_92:
    cmp r4, #0
    beq .l485_96
    cmp r10, #3
    bne .l485_97
    ldr r0, [r11, #-96]
    cmp r0, #1
    bne .l485_98
    sub r0, r11, #56
    mov r1, r8
    bl __lasm_money_put
.l485_98:
    ldr r1, [r11, #-116]
    sub r0, r11, #56
    bl __lasm_money_put
.l485_97:
    ldr r0, [r11, #-100]
    cmp r0, #0
    beq .l485_99
    ldr r1, [r11, #-96]
    cmp r10, #3
    mov r0, #1
    movweq r0, #2
    cmp r0, r1
    bne .l485_100
    sub r0, r11, #56
    sub r1, r11, #74
    bl __lasm_money_put
.l485_100:
    ldr r1, [r11, #-168]
    sub r0, r11, #56
    bl __lasm_money_put
.l485_99:
    cmp r10, #2
    beq .l485_101
    cmp r10, #4
    beq .l485_101
    b .l485_102
.l485_96:
    cmp r10, #2
    bne .l485_102
.l485_101:
    ldr r0, [r11, #-96]
    cmp r0, #2
    bne .l485_103
    sub r0, r11, #56
    mov r1, r8
    bl __lasm_money_put
.l485_103:
    ldr r1, [r11, #-116]
    sub r0, r11, #56
    bl __lasm_money_put
.l485_102:
    ldr r0, [r11, #-80]
    cmp r0, #0
    beq .l485_104
    movw r1, :lower16:.l485_105
    sub r0, r11, #56
    movt r1, :upper16:.l485_105
    bl __lasm_money_put
.l485_104:
    ldr r10, [r11, #-56]
    sub r4, r11, #56
    ldr r7, [r11, #-140]
    ldr r1, [r11, #-128]
    sub r0, r7, r10
    add r5, r0, r1
    cmp r5, #1
    mov r6, r5
    blt .l485_106
.l485_107:
    mov r0, r4
    mov r1, r8
    bl __lasm_money_put
    subs r6, r6, #1
    bne .l485_107
    ldr r2, [r11, #-152]
    ldr r1, [r11, #-56]
    ldr r0, [r11, #-52]
    cmp r2, #0
    beq .l485_108
    mov r10, r1
    sub r6, r11, #56
    b .l485_109
.l485_106:
    ldr r0, [r11, #-52]
    mov r6, r4
    b .l485_109
.l485_108:
    sub r6, r11, #56
    cmp r1, r0
    bhi .l485_110
    cmp r10, r7
    bls .l485_110
    sub r2, r10, #1
    mov r4, #32
.l485_111:
    ldrb r3, [r2]
    cmp r2, r7
    strb r3, [r2, r5]
    sub r3, r2, #1
    strb r4, [r2]
    mov r2, r3
    bhi .l485_111
.l485_110:
    mov r10, r1
.l485_109:
    ldr sp, [r11, #-136]
    cmp r10, r0
    mov r5, #0
    bhs .l485_0
.l485_4:
    ldrb r7, [r9, #1]!
    sub r1, r11, #62
    cmp r7, #0
    bne .l485_1
    b .l485_112
.l485_95:
    ldr r1, [r11, #-116]
    mov r0, r7
    bl __lasm_money_put
    ldr r0, [r11, #-96]
    mov r4, #0
    cmp r0, #1
    bne .l485_81
    movw r1, :lower16:.l485_65
    mov r0, r7
    movt r1, :upper16:.l485_65
    b .l485_84
.l485_112:
    ldr r10, [r11, #-56]
    ldr r0, [r11, #-52]
.l485_0:
    cmp r10, r0
    bhs .l485_113
    ldr r1, [r11, #-184]
    mov r0, #0
    strb r0, [r10], -r1
    b .l485_114
.l485_113:
    movw r0, :lower16:__lasm_errno
    mov r1, #7
.l485_115:
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mvn r10, #0
.l485_114:
    mov r0, r10
    sub sp, r11, #40
    vpop {d8}
    add sp, sp, #4
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l485_25:
    movw r0, :lower16:__lasm_errno
    mov r1, #22
    b .l485_115
    .section .rodata
.l485_28:
    .asciz "%.*f"
.l485_29:
    .asciz "%.*Lf"
.l485_31:
    .zero 1
.l485_37:
    .asciz "."
.l485_47:
    .asciz "-"
.l485_65:
    .asciz " "
.l485_80:
    .asciz "("
.l485_105:
    .asciz ")"
    .balign 4

strfmon:
    sub sp, sp, #4
    push {r11, lr}
    sub sp, sp, #4
    str r3, [sp, #12]
    add r3, sp, #12
    str r3, [sp]
    bl vstrfmon
    add sp, sp, #4
    pop {r11, lr}
    add sp, sp, #4
    bx lr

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

__lasm_rules:
    .zero 52
    .balign 4

__lasm_locale_names:
    .zero 416
    .balign 4

__lasm_utf8:
    .long 0
    .balign 4

__lasm_alphabet:
    .long 0
    .balign 4

__lasm_conventions:
    .zero 56
    .balign 4

__lasm_time_names:
    .asciz "Sun\000\000\000\000\000\000"
    .asciz "Mon\000\000\000\000\000\000"
    .asciz "Tue\000\000\000\000\000\000"
    .asciz "Wed\000\000\000\000\000\000"
    .asciz "Thu\000\000\000\000\000\000"
    .asciz "Fri\000\000\000\000\000\000"
    .asciz "Sat\000\000\000\000\000\000"
    .asciz "Sunday\000\000\000"
    .asciz "Monday\000\000\000"
    .asciz "Tuesday\000\000"
    .asciz "Wednesday"
    .asciz "Thursday\000"
    .asciz "Friday\000\000\000"
    .asciz "Saturday\000"
    .asciz "Jan\000\000\000\000\000\000"
    .asciz "Feb\000\000\000\000\000\000"
    .asciz "Mar\000\000\000\000\000\000"
    .asciz "Apr\000\000\000\000\000\000"
    .asciz "May\000\000\000\000\000\000"
    .asciz "Jun\000\000\000\000\000\000"
    .asciz "Jul\000\000\000\000\000\000"
    .asciz "Aug\000\000\000\000\000\000"
    .asciz "Sep\000\000\000\000\000\000"
    .asciz "Oct\000\000\000\000\000\000"
    .asciz "Nov\000\000\000\000\000\000"
    .asciz "Dec\000\000\000\000\000\000"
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
    .asciz "AM\000\000\000\000\000\000\000"
    .asciz "PM\000\000\000\000\000\000\000"
    .zero 10
    .zero 10
    .zero 10
    .balign 4

__lasm_locale_name:
    .zero 676
    .balign 4

clock_gettime:
    push {r7, lr}
    movw r7, #263
    mov r2, #0
    svc #0
    cmn r0, #1
    bgt .l495_0
    movw r2, :lower16:__lasm_errno
    rsb r1, r0, #0
    movt r2, :upper16:__lasm_errno
    str r1, [r2]
.l495_0:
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
    bgt .l496_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
.l496_0:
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
    bgt .l497_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
.l497_0:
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
    bgt .l498_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
.l498_0:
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
    bne .l499_0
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
.l499_1:
    movw r2, :lower16:__lasm_errno
    rsb r1, r1, #0
    movt r2, :upper16:__lasm_errno
    str r1, [r2]
.l499_0:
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
    bgt .l502_0
    movw r2, :lower16:__lasm_errno
    rsb r1, r0, #0
    movt r2, :upper16:__lasm_errno
    str r1, [r2]
.l502_0:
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
    bgt .l503_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
.l503_0:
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
    bgt .l504_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
.l504_0:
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
    bne .l507_0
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
    bgt .l507_1
    add r0, r7, #59
    tst r10, #3
    bne .l507_2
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
.l507_2:
    add r0, r0, r11
    b .l507_3
.l507_0:
    movw r0, :lower16:__lasm_errno
    mov r1, #75
    movt r0, :upper16:__lasm_errno
    mov r9, #0
    str r1, [r0]
    b .l507_4
.l507_1:
    sub r0, r7, r2
.l507_3:
    mov r1, #0
    strd r0, r1, [r9, #28]
.l507_4:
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
.l508_0:
    ldrb r2, [r3]
    cmp r4, #3600
    mov r5, #59
    sub r6, r2, #58
    movweq r5, #167
    cmn r6, #10
    blo .l508_1
    add r3, r3, #1
    mov r6, #0
.l508_2:
    str r3, [r0]
    add r6, r6, r6, lsl #2
    ldrb r2, [r3, #-1]
    ldrb r7, [r3]
    add r3, r3, #1
    add r2, r2, r6, lsl #1
    sub r6, r2, #48
    sub r2, r7, #48
    cmp r2, #9
    bhi .l508_3
    cmp r6, r5
    ble .l508_2
.l508_3:
    cmp r6, r5
    bhi .l508_1
    mla r1, r6, r4, r1
    cmp r4, #1
    beq .l508_4
    cmp r7, #58
    bne .l508_4
    smmla r2, r4, lr, r4
    add r4, r4, #59
    cmp r4, #118
    str r3, [r0]
    asr r5, r2, #5
    add r2, r5, r2, lsr #31
    mov r4, r2
    bhi .l508_0
.l508_4:
    cmp r12, #45
    rsbeq r1, r1, #0
    mov r8, r1
.l508_1:
    mov r0, r8
    pop {r4, r5, r6, r7, r8, pc}

__lasm_zone_read:
    push {r4, r5, r6, r7, r11, lr}
    sub sp, sp, #16
    mov r7, r1
    mov r1, #0
    str r1, [r7, #32]
    movw r3, :lower16:.l509_0
    str r1, [r7, #36]
    movt r3, :upper16:.l509_0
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
.l509_1:
    ldrb r3, [r0]
    uxtb r6, r3
    orr r4, r6, #32
    sub r4, r4, #97
    cmp r4, #26
    blo .l509_2
    cmp r2, #60
    bne .l509_3
    sub r4, r6, #48
    cmp r4, #10
    blo .l509_2
    cmp r6, #45
    cmpne r6, #43
    bne .l509_4
.l509_2:
    cmp r1, #14
    add r0, r0, #1
    strble r3, [r7, r1]
    addle r1, r1, #1
    b .l509_1
.l509_3:
    cmp r1, #2
    bgt .l509_5
.l509_6:
    mov r0, #0
    strb r0, [r7]
    b .l509_7
.l509_4:
    cmp r1, #3
    blt .l509_6
    cmp r6, #62
    bne .l509_6
    add r0, r0, #1
.l509_5:
    str r0, [sp, #4]
    add r0, sp, #4
    mov r6, #0
    strb r6, [r7, r1]
    bl __lasm_zone_time
    cmp r0, #1073741824
    beq .l509_7
    ldr r2, [sp, #4]
    rsb r0, r0, #0
    str r0, [r7, #32]
    str r0, [r7, #36]
    mov r0, r2
    ldrb r1, [r0], #1
    cmp r1, #60
    movne r0, r2
.l509_8:
    ldrb r2, [r0]
    uxtb r3, r2
    orr r4, r3, #32
    sub r4, r4, #97
    cmp r4, #26
    blo .l509_9
    cmp r1, #60
    bne .l509_10
    sub r4, r3, #48
    cmp r4, #10
    blo .l509_9
    cmp r3, #45
    cmpne r3, #43
    bne .l509_11
.l509_9:
    cmp r6, #14
    add r0, r0, #1
    strble r2, [r5, r6]
    addle r6, r6, #1
    b .l509_8
.l509_10:
    cmp r6, #2
    bgt .l509_12
.l509_13:
    mov r0, #0
    strb r0, [r5]
.l509_14:
    mov r1, r7
    ldrb r2, [r1, r0]!
    add r0, r0, #1
    cmp r0, #16
    strb r2, [r1, #16]
    bne .l509_14
    b .l509_7
.l509_11:
    cmp r6, #3
    blt .l509_13
    cmp r3, #62
    bne .l509_13
    add r0, r0, #1
.l509_12:
    mov r1, #0
    str r0, [sp, #4]
    strb r1, [r5, r6]
    ldr r1, [r7, #32]
    add r1, r1, #3600
    str r1, [r7, #36]
    ldrb r0, [r0]
    cmp r0, #0
    cmpne r0, #44
    bne .l509_15
.l509_16:
    ldr r2, [sp, #4]
    mov r0, #1
    str r0, [r7, #40]
    ldrb r0, [r2]
    cmp r0, #0
    beq .l509_17
    cmp r0, #44
    bne .l509_17
    movw r0, #7200
    mov r12, #0
    str r0, [r7, #52]
    mov r1, r2
    strb r12, [r7, #44]
    ldrb r0, [r1, #1]!
    cmp r0, #74
    beq .l509_18
    cmp r0, #77
    bne .l509_19
    mov r0, #77
    mov r1, r2
    strb r0, [r7, #44]
    mvn r0, #0
    ldrb r3, [r1, #2]!
    sub r6, r3, #58
    cmn r6, #10
    blo .l509_20
    add r1, r2, #3
    mov r0, #0
.l509_21:
    add r0, r0, r0, lsl #2
    ldrb r2, [r1], #1
    add r0, r3, r0, lsl #1
    sub r3, r2, #48
    sub r0, r0, #48
    cmp r3, #9
    bhi .l509_22
    cmp r0, #13
    mov r3, r2
    blt .l509_21
.l509_22:
    cmp r0, #12
    sub r1, r1, #1
    mvngt r0, #0
.l509_20:
    strh r0, [r7, #46]
    mov r12, r1
    ldrb r2, [r12], #1
    str r12, [sp, #12]
    cmp r2, #46
    bne .l509_17
    ldrb r5, [r12]
    mvn r3, #0
    sub r2, r5, #58
    cmn r2, #10
    blo .l509_23
    add r1, r1, #2
    mov r3, #0
.l509_24:
    add r3, r3, r3, lsl #2
    ldrb r2, [r1], #1
    add r3, r5, r3, lsl #1
    sub r6, r2, #48
    sub r3, r3, #48
    cmp r6, #9
    bhi .l509_25
    cmp r3, #6
    mov r5, r2
    blt .l509_24
.l509_25:
    cmp r3, #5
    sub r12, r1, #1
    mvngt r3, #0
.l509_23:
    add r1, r12, #1
    strh r3, [r7, #48]
    str r1, [sp, #12]
    ldrb r2, [r12]
    cmp r2, #46
    bne .l509_17
    ldrb r6, [r1]
    mvn r2, #0
    sub r5, r6, #58
    cmn r5, #10
    blo .l509_26
    add r1, r12, #2
    mov r2, #0
.l509_27:
    add r2, r2, r2, lsl #2
    ldrb r5, [r1], #1
    add r2, r6, r2, lsl #1
    sub r6, r5, #48
    sub r2, r2, #48
    cmp r6, #9
    bhi .l509_28
    cmp r2, #7
    mov r6, r5
    blt .l509_27
.l509_28:
    cmp r2, #6
    sub r1, r1, #1
    mvngt r2, #0
    str r1, [sp, #12]
.l509_26:
    sxth r0, r0
    cmp r0, #1
    strh r2, [r7, #50]
    blt .l509_17
    sxth r0, r3
    cmp r0, #1
    bge .l509_29
    b .l509_17
.l509_15:
    add r0, sp, #4
    bl __lasm_zone_time
    cmp r0, #1073741824
    rsbne r0, r0, #0
    strne r0, [r7, #36]
    b .l509_16
.l509_18:
    mov r0, #74
    mov r12, #1
    strb r0, [r7, #44]
    ldrb r0, [r2, #2]!
    mov r1, r2
.l509_19:
    sub r3, r0, #58
    movw r2, #65535
    cmn r3, #10
    bhs .l509_30
    strh r2, [r7, #50]
    b .l509_17
.l509_30:
    mov r6, #0
    movw r5, #366
.l509_31:
    add r6, r6, r6, lsl #2
    ldrb r3, [r1, #1]!
    add r0, r0, r6, lsl #1
    sub r6, r0, #48
    sub r0, r3, #48
    cmp r0, #9
    bhi .l509_32
    cmp r6, r5
    mov r0, r3
    blt .l509_31
.l509_32:
    movw r0, #365
    cmp r6, r0
    movle r2, r6
    str r1, [sp, #12]
    uxth r0, r2
    strh r2, [r7, #50]
    clz r0, r0
    lsr r0, r0, #5
    tst r12, r0
    bne .l509_17
.l509_29:
    sxth r0, r2
    cmp r0, #0
    bmi .l509_17
    ldrb r0, [r1]
    cmp r0, #47
    bne .l509_33
    add r0, r1, #1
    str r0, [sp, #12]
    add r0, sp, #12
    bl __lasm_zone_time
    cmp r0, #1073741824
    str r0, [r7, #52]
    beq .l509_17
    ldr r1, [sp, #12]
.l509_33:
    add r3, r1, #1
    str r1, [sp, #4]
    str r3, [sp, #8]
    ldrb r0, [r1]
    cmp r0, #44
    bne .l509_17
    movw r0, #7200
    mov r2, #0
    str r0, [r7, #64]
    strb r2, [r7, #56]
    ldrb r5, [r3]
    cmp r5, #74
    beq .l509_34
    cmp r5, #77
    bne .l509_35
    mov r0, #77
    add r3, r1, #2
    strb r0, [r7, #56]
    movw r0, #65535
    str r3, [sp, #8]
    ldrb r6, [r1, #2]
    sub r2, r6, #58
    cmn r2, #10
    movw r2, #65535
    blo .l509_36
    add r1, r1, #3
    mov r2, #0
.l509_37:
    add r2, r2, r2, lsl #2
    ldrb r3, [r1], #1
    add r2, r6, r2, lsl #1
    sub r6, r3, #48
    sub r2, r2, #48
    cmp r6, #9
    bhi .l509_38
    cmp r2, #13
    mov r6, r3
    blt .l509_37
.l509_38:
    cmp r2, #12
    sub r3, r1, #1
    movgt r2, r0
.l509_36:
    add r12, r3, #1
    strh r2, [r7, #58]
    str r12, [sp, #8]
    ldrb r1, [r3]
    cmp r1, #46
    bne .l509_17
    ldrb r6, [r12]
    movw lr, #65535
    sub r1, r6, #58
    cmn r1, #10
    blo .l509_39
    add r3, r3, #2
    mov lr, #0
.l509_40:
    add r1, lr, lr, lsl #2
    ldrb r5, [r3], #1
    add r1, r6, r1, lsl #1
    sub lr, r1, #48
    sub r1, r5, #48
    cmp r1, #9
    bhi .l509_41
    cmp lr, #6
    mov r6, r5
    blt .l509_40
.l509_41:
    cmp lr, #5
    sub r12, r3, #1
    movgt lr, r0
.l509_39:
    add r3, r12, #1
    strh lr, [r7, #60]
    str r3, [sp, #8]
    ldrb r1, [r12]
    cmp r1, #46
    bne .l509_17
    ldrb r1, [r3]
    sub r4, r1, #58
    cmn r4, #10
    blo .l509_42
    add r3, r12, #2
    mov r6, #0
.l509_43:
    add r6, r6, r6, lsl #2
    ldrb r5, [r3], #1
    add r1, r1, r6, lsl #1
    sub r6, r1, #48
    sub r1, r5, #48
    cmp r1, #9
    bhi .l509_44
    cmp r6, #7
    mov r1, r5
    blt .l509_43
.l509_44:
    sub r3, r3, #1
    cmp r6, #6
    movle r0, r6
    str r3, [sp, #8]
.l509_42:
    sxth r1, r2
    cmp r1, #1
    strh r0, [r7, #62]
    blt .l509_17
    sxth r1, lr
    cmp r1, #1
    bge .l509_45
    b .l509_17
.l509_34:
    mov r0, #74
    add r3, r1, #2
    strb r0, [r7, #56]
    mov r2, #1
    str r3, [sp, #8]
    ldrb r5, [r1, #2]
.l509_35:
    sub r0, r5, #58
    cmn r0, #10
    bhs .l509_46
    mvn r0, #0
    strh r0, [r7, #62]
    b .l509_17
.l509_46:
    mov r0, #0
    movw r1, #366
.l509_47:
    add r0, r0, r0, lsl #2
    ldrb r6, [r3, #1]!
    add r0, r5, r0, lsl #1
    sub r5, r6, #48
    sub r0, r0, #48
    cmp r5, #9
    bhi .l509_48
    cmp r0, r1
    mov r5, r6
    blt .l509_47
.l509_48:
    movw r1, #365
    cmp r0, r1
    mvngt r0, #0
    str r3, [sp, #8]
    uxth r1, r0
    strh r0, [r7, #62]
    clz r1, r1
    lsr r1, r1, #5
    tst r2, r1
    bne .l509_17
.l509_45:
    sxth r0, r0
    cmp r0, #0
    bmi .l509_17
    ldrb r0, [r3]
    cmp r0, #47
    bne .l509_7
    add r0, r3, #1
    str r0, [sp, #8]
    add r0, sp, #8
    bl __lasm_zone_time
    cmp r0, #1073741824
    str r0, [r7, #64]
    bne .l509_7
.l509_17:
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
.l509_7:
    add sp, sp, #16
    pop {r4, r5, r6, r7, r11, pc}
    .section .rodata
.l509_0:
    .asciz "UTC0"
    .balign 4

__lasm_whole_file:
    push {r4, r5, r6, r7, r8, r9, r11, lr}
    movw r4, :lower16:__lasm_errno
    mov r8, r1
    mov r1, r0
    movt r4, :upper16:__lasm_errno
    mvn r0, #99
    mov r2, #0
    mov r3, #0
    ldr r5, [r4]
    mov r6, #0
    bl __lasm_openat
    cmp r0, #0
    str r5, [r4]
    bmi .l510_0
    mov r9, r0
    mov r0, #4096
    bl malloc
    cmp r0, #0
    beq .l510_1
    mov r6, r0
    mov r1, r0
    mov r0, r9
    mov r4, #4096
    mov r7, #3
    mov r2, #4096
    svc #0
    mov r5, #0
    cmp r0, #1
    blt .l510_2
    mov r7, r6
.l510_3:
    add r5, r0, r5
    cmp r5, r4
    bne .l510_4
    lsl r4, r4, #1
    mov r0, r7
    mov r1, r4
    bl realloc
    mov r6, r0
    cmp r0, #0
    bne .l510_5
    b .l510_6
.l510_4:
    mov r6, r7
.l510_5:
    mov r7, #3
    mov r0, r9
    add r1, r6, r5
    sub r2, r4, r5
    svc #0
    cmp r0, #0
    mov r7, r6
    bgt .l510_3
    b .l510_2
.l510_1:
    mov r5, #0
    b .l510_7
.l510_6:
    mov r0, r7
    bl free
.l510_7:
    mov r6, #0
.l510_2:
    mov r0, r9
    mov r7, #6
    mov r1, #0
    mov r2, #0
    svc #0
    str r5, [r8]
.l510_0:
    mov r0, r6
    pop {r4, r5, r6, r7, r8, r9, r11, pc}

__lasm_zone_parse:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #68
    mov r3, #4
    mov r10, r2
    cmp r1, #44
    str r3, [r2, #28]
    bge .l511_0
.l511_1:
    mov r0, #0
.l511_2:
    add sp, sp, #68
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l511_0:
    mov r2, r0
    movw lr, #26982
    add r0, r0, r1
    add r9, sp, #44
    str r0, [sp, #40]
    mov r0, #1
    movt lr, #21594
    mov r6, r2
    str r2, [sp, #20]
.l511_3:
    ldr r2, [r6]
    rev r2, r2
    cmp r2, lr
    bne .l511_1
    mov r2, #0
.l511_4:
    add r7, r6, r2
    ldr r7, [r7, #20]
    rev r7, r7
    str r7, [r9, r2]
    cmp r7, r1
    bhi .l511_1
    add r2, r2, #4
    cmp r2, #24
    bne .l511_4
    ldr r2, [sp, #44]
    add r7, r6, #44
    ldr r4, [sp, #56]
    str r2, [sp, #36]
    ldr r2, [sp, #48]
    str r2, [sp, #28]
    mla r8, r4, r3, r7
    ldr r2, [sp, #52]
    str r2, [sp, #32]
    ldrb r2, [r6, #4]
    str r2, [sp, #16]
    ldr r2, [sp, #60]
    add r12, r8, r4
    ldr r11, [sp, #64]
    stmib r10, {r7, r8, r12}
    add r5, r2, r2, lsl #1
    str r5, [sp, #8]
    cmp r11, #0
    add r5, r12, r5, lsl #1
    str r5, [r10, #16]
    str r4, [sp, #24]
    str r4, [r10, #20]
    str r2, [r10, #24]
    beq .l511_1
    ldr r7, [sp, #32]
    add r4, r3, #4
    add r5, r5, r11
    str r4, [sp]
    str r3, [sp, #4]
    mov r3, lr
    mla r4, r7, r4, r5
    ldr r7, [sp, #28]
    add r4, r4, r7
    ldr r7, [sp, #36]
    add lr, r4, r7
    ldr r4, [sp, #40]
    str lr, [sp, #12]
    cmp lr, r4
    bhi .l511_1
    cmp r2, #0
    beq .l511_1
    ldrb r5, [r5, #-1]
    cmp r5, #0
    bne .l511_1
    ldr r5, [sp, #24]
    mov lr, r3
    cmp r5, #1
    blt .l511_5
.l511_6:
    ldrb r4, [r8], #1
    cmp r2, r4
    bls .l511_1
    subs r5, r5, #1
    bne .l511_6
.l511_5:
    cmp r2, #1
    blt .l511_7
    add r5, r12, #5
.l511_8:
    ldrb r4, [r5], #6
    cmp r11, r4
    bls .l511_1
    subs r2, r2, #1
    bne .l511_8
.l511_7:
    ldr r2, [sp, #16]
    cmp r2, #0
    movwne r2, #1
    tst r0, r2
    beq .l511_9
    ldr r0, [sp, #40]
    mov r3, #8
    ldr r6, [sp, #12]
    str r3, [r10, #28]
    sub r2, r0, r6
    mov r0, #0
    cmp r2, #44
    bge .l511_3
    b .l511_2
.l511_9:
    mov r0, r11
    bl malloc
    cmp r0, #0
    beq .l511_1
    ldr r1, [r10, #16]
    mov r2, r11
    bl memcpy
    str r0, [r10, #16]
    mov r0, #0
    str r0, [r10, #40]
    ldr r0, [sp, #40]
    ldr r2, [sp, #12]
    sub r0, r0, r2
    cmp r0, #3
    blt .l511_10
    ldr r0, [r10, #28]
    cmp r0, #8
    ldrbeq r0, [r2]
    cmpeq r0, #10
    beq .l511_11
.l511_10:
    ldr r0, [sp, #20]
    str r0, [r10]
    mov r0, #1
    b .l511_2
.l511_11:
    ldrb r0, [r2, #1]!
    cmp r0, #10
    beq .l511_10
    ldr r0, [sp, #40]
    ldrb r0, [r0, #-1]
    cmp r0, #10
    bne .l511_10
    ldr r0, [sp, #28]
    ldr r1, [sp, #36]
    add r0, r0, r11
    ldr r3, [sp]
    add r0, r0, r1
    ldr r1, [sp, #32]
    mla r0, r1, r3, r0
    ldr r1, [sp, #4]
    ldr r3, [sp, #24]
    add r1, r1, #1
    mla r0, r3, r1, r0
    ldr r1, [sp, #8]
    add r0, r0, r1, lsl #1
    add r0, r6, r0
    add r0, r0, #44
.l511_12:
    ldrb r1, [r0, #1]!
    cmp r1, #10
    bne .l511_12
    mov r1, #0
    strb r1, [r0]
    movw r1, :lower16:__lasm_zone
    mov r0, #1
    movt r1, :upper16:__lasm_zone
    str r0, [r10, #40]
    mov r0, r2
    bl __lasm_zone_read
    b .l511_10

tzset:
    push {r4, r5, r6, r7, r8, r9, r10, lr}
    sub sp, sp, #520
    movw r0, :lower16:.l512_0
    movt r0, :upper16:.l512_0
    bl getenv
    movw r1, :lower16:.l512_1
    movw r2, :lower16:__lasm_zone_text
    movt r1, :upper16:.l512_1
    cmp r0, #0
    mov r3, #121
    movne r1, r0
    movweq r3, #110
    mov r6, #0
    movt r2, :upper16:__lasm_zone_text
.l512_2:
    add r4, r2, r6
    ldrb r5, [r1, r6]
    ldrb r4, [r4, #1]
    cmp r4, r5
    bne .l512_3
    cmp r5, #0
    beq .l512_3
    add r6, r6, #1
    cmp r6, #254
    bne .l512_2
    mov r6, #255
    b .l512_4
.l512_3:
    add r6, r6, #1
.l512_4:
    ldrb r5, [r2]
    cmp r5, r3
    bne .l512_5
    ldrb r5, [r2, r6]
    add r6, r1, r6
    ldrb r6, [r6, #-1]
    cmp r5, r6
    beq .l512_6
.l512_5:
    strb r3, [r2]
    mov r3, #0
.l512_7:
    ldrb r6, [r1, r3]
    cmp r6, #0
    beq .l512_8
    add r5, r2, r3
    add r3, r3, #1
    cmp r3, #254
    strb r6, [r5, #1]
    bne .l512_7
    mov r3, #255
    b .l512_9
.l512_8:
    add r3, r3, #1
.l512_9:
    mov r6, #0
    mov r4, r1
    strb r6, [r2, r3]
    mov r5, #0
    ldrb r2, [r4], #1
    cmp r2, #58
    movne r4, r1
    cmp r0, #0
    beq .l512_10
    ldrb r0, [r4]
    mov r5, r4
    cmp r0, #0
    beq .l512_11
.l512_10:
    movw r7, :lower16:__lasm_zone_file
    movt r7, :upper16:__lasm_zone_file
    ldr r0, [r7]
    bl free
    cmp r5, #0
    str r6, [r7]
    beq .l512_12
    ldrb r0, [r5]
    cmp r0, #47
    beq .l512_13
    movw r0, :lower16:.l512_14
    movt r0, :upper16:.l512_14
    bl getenv
    cmp r0, #0
    mov r3, #0
    ldrbne r1, [r0]
    cmpne r1, #0
    movweq r0, :lower16:.l512_15
    moveq r1, #47
    movteq r0, :upper16:.l512_15
    add r2, r0, #1
    add r0, sp, #8
.l512_16:
    add r6, r3, #1
    cmp r3, #253
    strb r1, [r0, r3]
    bhi .l512_17
    ldrb r1, [r2, r3]
    mov r3, r6
    cmp r1, #0
    bne .l512_16
.l512_17:
    mov r1, #47
    strb r1, [r0, r6]
    add r6, r6, #1
    b .l512_13
.l512_12:
    movw r5, :lower16:.l512_18
    movt r5, :upper16:.l512_18
.l512_13:
    ldrb r0, [r5]
    cmp r0, #0
    beq .l512_19
    add r1, r5, #1
    add r2, sp, #8
.l512_20:
    strb r0, [r2, r6]
    add r3, r6, #1
    ldrb r0, [r1], #1
    cmp r0, #0
    beq .l512_21
    lsr r7, r6, #1
    cmp r7, #255
    mov r6, r3
    blo .l512_20
    b .l512_21
.l512_19:
    mov r3, r6
.l512_21:
    add r0, sp, #8
    mov r1, #0
    strb r1, [r0, r3]
    add r1, sp, #4
    bl __lasm_whole_file
    cmp r0, #0
    beq .l512_11
    movw r8, :lower16:__lasm_zone_file
    ldr r1, [sp, #4]
    movt r8, :upper16:__lasm_zone_file
    mov r6, r0
    mov r2, r8
    bl __lasm_zone_parse
    cmp r0, #0
    beq .l512_22
    ldr r3, [r8, #20]
    mov r12, #0
    ldr r0, [r8, #12]
    mov r6, #0
    cmp r3, #0
    mov r2, #0
    beq .l512_23
    ldr r1, [r8, #8]
    sub r4, r1, #1
.l512_24:
    cmp r6, #0
    cmpne r2, #0
    bne .l512_23
    ldrb r7, [r4, r3]
    cmp r2, #0
    mov r1, r2
    add r7, r7, r7, lsl #1
    add r7, r0, r7, lsl #1
    ldrb r5, [r7, #4]
    moveq r1, r7
    cmp r5, #0
    movne r2, r1
    movne r7, r6
    cmp r6, #0
    moveq r6, r7
    subs r3, r3, #1
    bne .l512_24
.l512_23:
    orrs r3, r6, r2
    movne r0, r6
    cmp r0, #0
    ldrne r1, [r0]
    revne r12, r1
    cmp r2, #0
    str r12, [r8, #32]
    beq .l512_25
    ldr r1, [r2]
    rev r1, r1
    subs r3, r1, r12
    movwne r3, #1
    b .l512_26
.l512_22:
    mov r0, r6
    bl free
.l512_11:
    movw r6, :lower16:__lasm_zone
    mov r0, r4
    movt r6, :upper16:__lasm_zone
    mov r1, r6
    bl __lasm_zone_read
    movw r2, :lower16:tzname
    add r7, r6, #16
    ldrd r0, r1, [r6, #32]
    movt r2, :upper16:tzname
    movw r3, :lower16:timezone
    strd r6, r7, [r2]
    rsb r2, r0, #0
    subs r0, r0, r1
    movw r1, :lower16:daylight
    movt r3, :upper16:timezone
    movwne r0, #1
    movt r1, :upper16:daylight
    str r2, [r3]
    str r0, [r1]
    b .l512_6
.l512_25:
    mov r3, #0
.l512_26:
    movw r7, :lower16:timezone
    rsb r1, r12, #0
    movt r7, :upper16:timezone
    cmp r0, #0
    str r1, [r7]
    movw r1, :lower16:daylight
    movt r1, :upper16:daylight
    str r3, [r8, #36]
    str r3, [r1]
    mov r1, r0
    moveq r1, r2
    cmp r2, #0
    moveq r2, r0
    ldr r3, [r8, #16]
    ldrb r1, [r1, #5]
    ldrb r0, [r2, #5]
    add r2, r3, r1
    movw r1, :lower16:tzname
    add r3, r3, r0
    movt r1, :upper16:tzname
    strd r2, r3, [r1]
.l512_6:
    add sp, sp, #520
    pop {r4, r5, r6, r7, r8, r9, r10, pc}
    .section .rodata
.l512_0:
    .asciz "TZ"
.l512_1:
    .zero 1
.l512_14:
    .asciz "TZDIR"
.l512_15:
    .asciz "/usr/share/zoneinfo"
.l512_18:
    .asciz "/etc/localtime"
    .balign 4

__lasm_zone_kind:
    push {r4, r5, r6, r7, r8, r9, r10, lr}
    movw lr, :lower16:__lasm_zone_file
    movw r12, :lower16:tzname
    movt lr, :upper16:__lasm_zone_file
    movt r12, :upper16:tzname
    ldr r8, [lr, #20]
    cmp r8, #1
    blt .l513_0
    ldr r9, [lr, #4]
    mov r2, #0
    ldr r10, [lr, #28]
    mov r6, r8
.l513_1:
    add r3, r6, r2
    mov r4, r9
    cmp r10, #4
    add r3, r3, r3, lsr #31
    asr r7, r3, #1
    mul r3, r10, r7
    ldr r3, [r4, r3]!
    rev r3, r3
    bne .l513_2
    asr r4, r3, #31
    b .l513_3
.l513_2:
    ldr r4, [r4, #4]
    rev r5, r4
    mov r4, r3
    mov r3, r5
.l513_3:
    subs r3, r0, r3
    sbcs r3, r1, r4
    mov r3, #0
    movwlt r3, #1
    cmp r3, #0
    addeq r2, r7, #1
    movne r6, r7
    cmp r2, r6
    blt .l513_1
    cmp r2, #0
    beq .l513_0
    cmp r2, r8
    bne .l513_4
    ldr r1, [lr, #40]
    mov r0, #0
    cmp r1, #0
    beq .l513_4
    pop {r4, r5, r6, r7, r8, r9, r10, pc}
.l513_0:
    ldr r3, [lr, #24]
    mov r1, #0
    ldr r0, [lr, #12]
    cmp r3, #1
    blt .l513_5
    mov r4, r3
    mov r2, r0
.l513_6:
    ldrb r5, [r2, #4]
    cmp r5, #0
    beq .l513_7
    subs r4, r4, #1
    add r2, r2, #6
    bne .l513_6
    mov r2, #0
.l513_7:
    cmp r3, #1
    blt .l513_8
    mov r4, r0
.l513_9:
    ldrb r5, [r4, #4]
    cmp r5, #1
    beq .l513_10
    subs r3, r3, #1
    add r4, r4, #6
    bne .l513_9
    b .l513_8
.l513_5:
    mov r2, #0
    b .l513_8
.l513_4:
    ldr r6, [lr, #8]
    mov r1, #0
    ldr r5, [lr, #12]
    cmp r2, r8
    add r0, r6, r2
    ldrb r0, [r0, #-1]
    add r0, r0, r0, lsl #1
    add r0, r5, r0, lsl #1
    ldrb r4, [r0, #4]
    bge .l513_11
.l513_12:
    ldrb r1, [r6, r2]
    add r2, r2, #1
    add r1, r1, r1, lsl #1
    add r3, r5, r1, lsl #1
    ldrb r1, [r3, #4]
    subs r1, r1, r4
    movne r1, r3
    cmp r2, r8
    bge .l513_11
    cmp r1, #0
    beq .l513_12
.l513_11:
    cmp r4, #0
    mov r3, r0
    moveq r3, r1
    moveq r1, r0
    cmp r1, #0
    mov r4, r1
    moveq r4, r3
    ldr r2, [lr, #16]
    ldrb r4, [r4, #5]
    cmp r3, #0
    movne r1, r3
    add r4, r2, r4
    str r4, [r12]
    b .l513_13
.l513_10:
    mov r1, r4
.l513_8:
    cmp r2, #0
    movne r0, r2
    cmp r0, #0
    mov r3, r0
    ldr r2, [lr, #16]
    moveq r3, r1
    cmp r1, #0
    ldrb r3, [r3, #5]
    moveq r1, r0
    add r3, r2, r3
    str r3, [r12]
.l513_13:
    ldrb r1, [r1, #5]
    ldrd r4, r5, [lr, #32]
    add r1, r2, r1
    movw r2, :lower16:timezone
    str r1, [r12, #4]
    movw r1, :lower16:daylight
    movt r1, :upper16:daylight
    movt r2, :upper16:timezone
    str r5, [r1]
    rsb r1, r4, #0
    str r1, [r2]
    pop {r4, r5, r6, r7, r8, r9, r10, pc}

__lasm_local:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #20
    movw r6, :lower16:__lasm_zone_file
    mov r11, r0
    movt r6, :upper16:__lasm_zone_file
    mov r10, r2
    ldr r0, [r6]
    mov r9, r1
    cmp r0, #0
    beq .l514_0
    mov r0, r11
    mov r1, r9
    bl __lasm_zone_kind
    cmp r0, #0
    beq .l514_0
    mov r7, r0
    ldr r0, [r0]
    mov r2, r10
    rev r8, r0
    adds r0, r8, r11
    asr r1, r8, #31
    adc r1, r1, r9
    bl __lasm_split
    cmp r0, #0
    beq .l514_1
    ldrb r0, [r7, #4]
    movw r2, :lower16:__lasm_offset
    str r0, [r10, #32]
    movt r2, :upper16:__lasm_offset
    ldr r0, [r6, #16]
    ldrb r1, [r7, #5]
    str r8, [r2]
    add r9, r0, r1
    b .l514_2
.l514_0:
    mov r0, r11
    mov r1, r9
    mov r2, r10
    bl __lasm_split
    cmp r0, #0
    beq .l514_1
    movw r4, :lower16:__lasm_zone
    mov r8, #0
    movt r4, :upper16:__lasm_zone
    mov r7, #0
    ldr r0, [r4, #40]
    cmp r0, #0
    beq .l514_3
    ldr r0, [r10, #20]
    movw r1, #1899
    movw r12, #34079
    movw r6, #15025
    cmp r0, #70
    movt r12, #20971
    movle r0, #70
    add r1, r0, r1
    movt r6, #2
    movw r5, #1900
    umull r2, r3, r1, r12
    lsr r2, r3, #7
    movw r3, #65136
    movt r3, #65535
    mla r1, r2, r3, r1
    movw r3, #365
    mul r3, r1, r3
    asr r7, r3, #31
    umlal r3, r7, r2, r6
    add r6, r0, r5
    str r6, [sp, #16]
    asr r2, r1, #31
    umull r0, r5, r6, r12
    add r2, r1, r2, lsr #30
    lsr r0, r5, #7
    mov r5, #400
    mls r6, r0, r5, r6
    movw r0, #31457
    movt r0, #44564
    smmul r0, r1, r0
    adds r1, r3, r2, asr #2
    adc r2, r7, r2, asr #31
    asr r3, r0, #5
    add r0, r3, r0, lsr #31
    adds r1, r1, r0
    adc r0, r2, r0, asr #31
    movw r2, #1734
    movt r2, #65525
    adds lr, r1, r2
    sbc r12, r0, #0
    mov r0, #0
    tst r6, #3
    bne .l514_4
    movw r1, #23593
    uxth r0, r6
    movt r1, #49807
    mov r2, #0
    mul r0, r0, r1
    movw r1, #23592
    movt r1, #655
    ror r0, r0, #2
    cmp r0, r1
    and r0, r6, #12
    movwhi r2, #1
    clz r0, r0
    lsr r0, r0, #5
    orr r0, r0, r2
.l514_4:
    ldrb r1, [r4, #44]
    cmp r1, #77
    beq .l514_5
    cmp r1, #74
    bne .l514_6
    ldrsh r1, [r4, #50]
    mov r2, #0
    rsbs r3, r1, #59
    sbcs r3, r2, r1, asr #31
    movwlt r2, #1
    cmp r0, #0
    movwne r0, #1
    and r0, r0, r2
    adds r2, lr, r1
    adc r1, r12, r1, asr #31
    adds r0, r2, r0
    adc r1, r1, #0
    subs r0, r0, #1
    sbc r1, r1, #0
    b .l514_7
.l514_1:
    mov r8, #0
    b .l514_8
.l514_5:
    stmib sp, {r6, lr}
    movw r1, #34079
    movt r1, #20971
    ldrh lr, [r4, #46]
    movw r2, #65136
    ldr r3, [sp, #16]
    movt r2, #65535
    str r12, [sp, #12]
    movw r4, #15025
    sxth r12, lr
    cmp r12, #3
    sublt r3, r3, #1
    movt r4, #2
    umull r7, r5, r3, r1
    mov r1, #153
    mvn r7, #2
    movwlt r7, #9
    sxtah r7, r7, lr
    mul r1, r7, r1
    lsr r7, r5, #7
    movw r5, #26215
    mla r3, r7, r2, r3
    movt r5, #26214
    add r1, r1, #2
    smmul r1, r1, r5
    movw r5, #365
    mul r5, r3, r5
    asr r2, r1, #1
    add r1, r2, r1, lsr #31
    asr r2, r1, #31
    umlal r1, r2, r7, r4
    movw r4, #31457
    movt r4, #44564
    smmul r7, r3, r4
    adds r1, r1, r5
    adc r2, r2, r5, asr #31
    asr r5, r3, #31
    add r3, r3, r5, lsr #30
    adds r1, r1, r3, asr #2
    adc r2, r2, r3, asr #31
    asr r3, r7, #5
    add r3, r3, r7, lsr #31
    adds r1, r1, r3
    adc r2, r2, r3, asr #31
    movw r3, #1428
    movt r3, #65525
    adds r6, r1, r3
    sbc r7, r2, #0
    cmp lr, #2
    bne .l514_9
    orr r5, r0, #28
    b .l514_10
.l514_6:
    ldrsh r1, [r4, #50]
    adds r0, lr, r1
    adc r1, r12, r1, asr #31
    b .l514_7
.l514_9:
    mov r0, #0
    cmp r12, #7
    movwgt r0, #1
    mov r5, #30
    eor r0, r0, r12
    tst r0, #1
    movwne r5, #31
.l514_10:
    adds r0, r6, #4
    mov r2, #7
    adc r1, r7, #0
    mov r3, #0
    bl __aeabi_ldivmod
    movw r4, :lower16:__lasm_zone
    cmp r2, #0
    movt r4, :upper16:__lasm_zone
    addmi r2, r2, #7
    ldrsh r0, [r4, #50]
    movw r1, #9363
    movt r1, #37449
    ldr r12, [sp, #12]
    sub r0, r0, r2
    ldrsh r2, [r4, #48]
    add r0, r0, #7
    smmla r1, r0, r1, r0
    asr r3, r1, #2
    add r1, r3, r1, lsr #31
    sub r1, r1, r1, lsl #3
    add r0, r0, r1
    rsb r1, r2, r2, lsl #3
    add r0, r1, r0
    sub r1, r0, #7
    cmp r1, r5
    subge r1, r0, #14
    adds r0, r6, r1
    ldmib sp, {r6, lr}
    adc r1, r7, r1, asr #31
.l514_7:
    movw r3, #20864
    movt r3, #1
    umull r0, r2, r0, r3
    mla r1, r1, r3, r2
    ldr r3, [r4, #52]
    ldr r2, [r4, #32]
    adds r0, r0, r3
    adc r1, r1, r3, asr #31
    subs r5, r0, r2
    sbc r7, r1, r2, asr #31
    mov r0, #0
    tst r6, #3
    bne .l514_11
    movw r1, #23593
    uxth r0, r6
    movt r1, #49807
    mov r2, #0
    mul r0, r0, r1
    movw r1, #23592
    movt r1, #655
    ror r0, r0, #2
    cmp r0, r1
    and r0, r6, #12
    movwhi r2, #1
    clz r0, r0
    lsr r0, r0, #5
    orr r0, r0, r2
.l514_11:
    ldrb r1, [r4, #56]
    cmp r1, #77
    beq .l514_12
    cmp r1, #74
    bne .l514_13
    ldrsh r1, [r4, #62]
    mov r2, #0
    rsbs r3, r1, #59
    sbcs r3, r2, r1, asr #31
    movwlt r2, #1
    cmp r0, #0
    movwne r0, #1
    and r0, r0, r2
    adds r2, lr, r1
    adc r1, r12, r1, asr #31
    adds r0, r2, r0
    adc r1, r1, #0
    subs r0, r0, #1
    sbc r1, r1, #0
    b .l514_14
.l514_12:
    ldrh lr, [r4, #58]
    movw r1, #34079
    ldr r4, [sp, #16]
    movt r1, #20971
    str r5, [sp, #8]
    movw r2, #65136
    sxth r12, lr
    cmp r12, #3
    sublt r4, r4, #1
    str r7, [sp, #12]
    movw r7, #26215
    movt r2, #65535
    umull r3, r5, r4, r1
    mov r1, #153
    mvn r3, #2
    movwlt r3, #9
    sxtah r3, r3, lr
    movt r7, #26214
    mul r1, r3, r1
    lsr r3, r5, #7
    mla r5, r3, r2, r4
    movw r4, #15025
    movt r4, #2
    add r1, r1, #2
    smmul r1, r1, r7
    movw r7, #365
    mul r7, r5, r7
    asr r2, r1, #1
    add r1, r2, r1, lsr #31
    asr r2, r1, #31
    umlal r1, r2, r3, r4
    movw r3, #31457
    movt r3, #44564
    smmul r3, r5, r3
    adds r1, r1, r7
    adc r2, r2, r7, asr #31
    asr r7, r5, #31
    add r5, r5, r7, lsr #30
    adds r1, r1, r5, asr #2
    adc r2, r2, r5, asr #31
    asr r5, r3, #5
    add r3, r5, r3, lsr #31
    adds r1, r1, r3
    adc r2, r2, r3, asr #31
    movw r3, #1428
    movt r3, #65525
    adds r7, r1, r3
    sbc r6, r2, #0
    cmp lr, #2
    bne .l514_15
    orr r5, r0, #28
    b .l514_16
.l514_13:
    ldrsh r1, [r4, #62]
    adds r0, lr, r1
    adc r1, r12, r1, asr #31
    b .l514_14
.l514_15:
    mov r0, #0
    cmp r12, #7
    movwgt r0, #1
    mov r5, #30
    eor r0, r0, r12
    tst r0, #1
    movwne r5, #31
.l514_16:
    adds r0, r7, #4
    mov r2, #7
    adc r1, r6, #0
    mov r3, #0
    bl __aeabi_ldivmod
    movw r4, :lower16:__lasm_zone
    cmp r2, #0
    movt r4, :upper16:__lasm_zone
    addmi r2, r2, #7
    ldrsh r0, [r4, #62]
    movw r1, #9363
    movt r1, #37449
    sub r0, r0, r2
    ldrsh r2, [r4, #60]
    add r0, r0, #7
    smmla r1, r0, r1, r0
    asr r3, r1, #2
    add r1, r3, r1, lsr #31
    sub r1, r1, r1, lsl #3
    add r0, r0, r1
    rsb r1, r2, r2, lsl #3
    add r0, r1, r0
    sub r1, r0, #7
    cmp r1, r5
    ldr r5, [sp, #8]
    subge r1, r0, #14
    adds r0, r7, r1
    ldr r7, [sp, #12]
    adc r1, r6, r1, asr #31
.l514_14:
    movw r6, :lower16:__lasm_zone_file
    movt r6, :upper16:__lasm_zone_file
    movw r3, #20864
    movt r3, #1
    umull r0, r2, r0, r3
    mla r1, r1, r3, r2
    ldr r3, [r4, #64]
    ldr r2, [r4, #36]
    adds r0, r0, r3
    adc r3, r1, r3, asr #31
    subs r1, r0, r2
    sbc r0, r3, r2, asr #31
    subs r2, r1, r5
    sbcs r2, r0, r7
    bge .l514_17
    subs r3, r11, r5
    mov r2, #0
    sbcs r3, r9, r7
    mov r3, #0
    movwge r3, #1
    subs r1, r11, r1
    sbcs r0, r9, r0
    movwlt r2, #1
    orr r7, r2, r3
    b .l514_3
.l514_17:
    subs r1, r11, r1
    mov r2, #0
    sbcs r0, r9, r0
    mov r0, #0
    movwlt r0, #1
    subs r1, r11, r5
    sbcs r1, r9, r7
    movwge r2, #1
    and r7, r2, r0
.l514_3:
    add r5, r4, r7, lsl #2
    mov r2, r10
    ldr r0, [r5, #32]!
    asr r1, r0, #31
    adds r0, r0, r11
    adc r1, r1, r9
    bl __lasm_split
    cmp r0, #0
    beq .l514_8
    ldr r0, [r6]
    movw r6, :lower16:__lasm_zone
    movt r6, :upper16:__lasm_zone
    cmp r0, #0
    beq .l514_18
    movw r2, :lower16:tzname
    ldr r0, [r6, #32]
    movt r2, :upper16:tzname
    add r1, r6, #16
    str r6, [r2]
    str r1, [r2, #4]
    movw r2, :lower16:timezone
    ldr r3, [r6, #36]
    rsb r1, r0, #0
    movt r2, :upper16:timezone
    subs r0, r0, r3
    str r1, [r2]
    movw r1, :lower16:daylight
    movwne r0, #1
    movt r1, :upper16:daylight
    str r0, [r1]
.l514_18:
    str r7, [r10, #32]
    movw r0, :lower16:__lasm_offset
    ldr r8, [r5]
    add r9, r6, r7, lsl #4
    movt r0, :upper16:__lasm_offset
    str r8, [r0]
.l514_2:
    strd r8, r9, [r10, #36]
    mov r8, r10
.l514_8:
    mov r0, r8
    add sp, sp, #20
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}

gmtime_r:
    mov r2, r1
    mov r1, #0
    str r1, [r2, #36]
    movw r1, :lower16:.l515_0
    ldr r0, [r0]
    movt r1, :upper16:.l515_0
    str r1, [r2, #40]
    asr r1, r0, #31
    b __lasm_split
    .section .rodata
.l515_0:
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
    movw r1, :lower16:.l517_0
    ldr r0, [r0]
    movt r1, :upper16:.l517_0
    str r1, [r2, #40]
    asr r1, r0, #31
    b __lasm_split
    .section .rodata
.l517_0:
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
    sub sp, sp, #116
    mov r8, r0
    bl tzset
    mov r12, r8
    add r0, sp, #72
    ldm r12!, {r3, r4, r5, r6, r7}
    mov r2, r0
    stm r2!, {r3, r4, r5, r6, r7}
    ldm r12, {r1, r3, r4, r5, r6, r7}
    stm r2, {r1, r3, r4, r5, r6, r7}
    ldr r5, [r8]
    ldr r1, [r8, #32]
    str r1, [sp, #16]
    cmp r5, #59
    mov r1, r5
    movge r1, #59
    bic r6, r1, r1, asr #31
    str r6, [sp, #72]
    bl __lasm_join
    and r2, r0, r1
    cmn r2, #1
    bne .l520_0
    ldr r2, [sp, #72]
    cmp r2, #59
    bne .l520_1
.l520_0:
    movw r2, :lower16:__lasm_guess
    str r0, [sp, #12]
    movt r2, :upper16:__lasm_guess
    str r1, [sp, #8]
    ldrd r2, r3, [r2]
    adds r7, r2, r0
    add r2, sp, #28
    adc r11, r3, r1
    mov r0, r7
    mov r1, r11
    bl __lasm_local
    cmp r0, #0
    beq .l520_1
    sub r0, r5, r6
    ldr r4, [sp, #12]
    ldr r9, [sp, #8]
    mvn r10, #5
    str r0, [sp]
    mov r0, #0
    str r0, [sp, #20]
    mov r0, r7
    mov r1, r11
    mov r5, r7
    mov lr, r11
    str r8, [sp, #4]
.l520_2:
    movw r2, :lower16:__lasm_offset
    mov r8, r7
    movt r2, :upper16:__lasm_offset
    ldr r3, [r2]
    adds r2, r5, r3
    adc r3, lr, r3, asr #31
    eor r7, r4, r2
    eor r6, r9, r3
    orrs r7, r7, r6
    beq .l520_3
    eor r7, r5, r0
    eor r6, lr, r1
    orrs r7, r7, r6
    bne .l520_4
    eor r7, r5, r8
    eor r6, lr, r11
    orrs r7, r7, r6
    beq .l520_4
    ldr r6, [sp, #16]
    ldr r7, [sp, #60]
    cmn r6, #1
    ble .l520_5
    clz r6, r6
    cmp r7, #0
    movwne r7, #1
    lsr r6, r6, #5
    cmp r6, r7
    bne .l520_4
    b .l520_6
.l520_5:
    ldr r6, [sp, #20]
    cmp r6, r7
    ble .l520_6
.l520_4:
    adds r10, r10, #1
    bhs .l520_7
    ldr r0, [sp, #60]
    mov r7, r5
    str r0, [sp, #20]
    adds r0, r5, r4
    adc r1, lr, r9
    subs r5, r0, r2
    sbc r6, r1, r3
    add r2, sp, #28
    mov r0, r5
    str r10, [sp, #24]
    mov r1, r6
    mov r10, r11
    mov r11, lr
    bl __lasm_local
    mov r1, r10
    ldr r10, [sp, #24]
    cmp r0, #0
    mov r0, r8
    mov lr, r6
    bne .l520_2
    b .l520_1
.l520_3:
    ldr r1, [sp, #16]
    cmp r1, #0
    bmi .l520_8
    ldr r0, [sp, #60]
    clz r1, r1
    cmp r0, #0
    lsr r8, r1, #5
    movwne r0, #1
    teq r8, r0
    beq .l520_9
.l520_8:
    mov r0, r5
    mov r1, lr
.l520_6:
    subs r2, r0, r4
    movw r7, :lower16:__lasm_guess
    sbc r3, r1, r9
    movt r7, :upper16:__lasm_guess
    strd r2, r3, [r7]
    ldr r2, [sp]
    adds r4, r0, r2
    adc r5, r1, r2, asr #31
    ldr r2, [sp, #4]
    mov r0, r4
    mov r1, r5
    bl __lasm_local
    cmp r0, #0
    mvn r0, #0
    moveq r5, r0
    moveq r4, r0
    b .l520_10
.l520_7:
    movw r0, :lower16:__lasm_errno
    mov r1, #75
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
.l520_1:
    mvn r4, #0
    mvn r5, #0
.l520_10:
    mov r0, r4
    mov r1, r5
    add sp, sp, #116
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l520_9:
    movw r10, #11376
    add r11, sp, #28
    movt r10, #9
    mov r9, r5
    mov r6, #0
    mov r5, r10
.l520_11:
    mvn r7, #2
.l520_12:
    add r7, r7, #2
    mov r4, lr
    umull r0, r1, r5, r7
    asr r2, r7, #31
    mla r1, r5, r2, r1
    mov r2, r11
    adds r0, r0, r9
    mla r1, r6, r7, r1
    adc r1, r1, lr
    bl __lasm_local
    cmp r0, #0
    beq .l520_1
    ldr r0, [sp, #60]
    cmp r0, #0
    movwne r0, #1
    teq r8, r0
    bne .l520_13
    cmn r7, #1
    mov lr, r4
    ble .l520_12
    movw r2, #53688
    adds r0, r5, r10
    adc r1, r6, #0
    movt r2, #4092
    subs r2, r5, r2
    mov r5, r0
    sbcs r2, r6, #0
    mov r6, r1
    blo .l520_11
    ldr r1, [sp, #16]
    movw r0, #61936
    movt r0, #65535
    ldr r4, [sp, #12]
    cmp r1, #0
    movweq r0, #3600
    mvnne r1, #0
    adds r0, r9, r0
    ldr r9, [sp, #8]
    adc r1, lr, r1
    b .l520_6
.l520_13:
    movw r0, :lower16:__lasm_offset
    ldr r4, [sp, #12]
    movt r0, :upper16:__lasm_offset
    ldr r9, [sp, #8]
    ldr r1, [r0]
    subs r0, r4, r1
    sbc r1, r9, r1, asr #31
    b .l520_6

mktime:
    push {r11, lr}
    bl __lasm_join_local
    teq r1, r0, asr #31
    popeq {r11, pc}
.l521_0:
    movw r0, :lower16:__lasm_errno
    mov r1, #75
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mvn r0, #0
    pop {r11, pc}

timegm:
    push {r11, lr}
    movw r1, :lower16:.l522_0
    mov r2, #0
    movt r1, :upper16:.l522_0
    str r2, [r0, #36]
    str r1, [r0, #40]
    bl __lasm_join
    teq r1, r0, asr #31
    popeq {r11, pc}
.l522_1:
    movw r0, :lower16:__lasm_errno
    mov r1, #75
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mvn r0, #0
    pop {r11, pc}
    .section .rodata
.l522_0:
    .asciz "GMT"
    .balign 4

__lasm_era:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #60
    ldr r2, [r0, #12]
    movw r7, :lower16:__lasm_rules
    ldr r3, [r0, #16]
    movw r6, #1900
    ldr r0, [r0, #20]
    movt r7, :upper16:__lasm_rules
    ldr r5, [r7, #8]
    adds r6, r0, r6
    asr r7, r0, #31
    adc r12, r7, #0
    adds r7, r2, r6, lsl #9
    lsl r0, r12, #9
    orr r0, r0, r6, lsr #23
    adc r0, r0, r2, asr #31
    mov r2, #32
    add r2, r2, r3, lsl #5
    adds r10, r7, r2
    adc r4, r0, r2, asr #31
    mov r0, #0
    cmp r5, #0
    beq .l523_0
    ldr r2, [r5, #4]
    cmp r2, #51
    blo .l523_0
    ldr r2, [r5, #208]
    ldr r2, [r5, r2]
    cmp r2, #0
    beq .l523_0
    ldr r0, [r5, #184]
    mov r11, #10
    str r12, [sp]
    add r5, r5, r0
    str r6, [sp, #4]
    str r1, [sp, #8]
    str r10, [sp, #48]
    str r4, [sp, #44]
.l523_1:
    mov r3, r5
    str r2, [sp, #56]
    ldrb r0, [r3, #2]!
    mov r9, #0
    str r0, [sp, #40]
    mov r6, #0
    sub r0, r0, #43
    bic r0, r0, #2
    clz r0, r0
    lsr r2, r0, #5
    ldrb r1, [r3, r2]!
    sub r7, r1, #48
    cmp r7, #9
    bhi .l523_2
    add r0, r5, r2
    add r2, r0, #3
.l523_3:
    uxtb r3, r1
    add r1, r6, r6, lsl #2
    lsl r7, r1, #1
    ldrb r1, [r2], #1
    umlal r3, r7, r9, r11
    subs r9, r3, #48
    sub r3, r1, #48
    sbc r6, r7, #0
    cmp r3, #10
    blo .l523_3
    sub r3, r2, #1
.l523_2:
    mov lr, r3
    ldrb r8, [lr, #1]!
    ldrb r1, [lr, #1]
    cmp r1, #42
    bne .l523_4
    cmp r8, #45
    mov r7, #1073741824
    mov r0, #-1073741824
    add lr, r3, #3
    moveq r7, r0
    mov r2, #0
    b .l523_5
.l523_4:
    sub r1, r8, #43
    mov r2, #0
    bic r1, r1, #2
    mov r7, #0
    clz r1, r1
    lsr r12, r1, #5
    ldrb r1, [lr, r12]!
    sub r4, r1, #48
    cmp r4, #9
    mov r4, #0
    bhi .l523_6
    add r3, r3, r12
    add r3, r3, #2
.l523_7:
    uxtb r0, r1
    add r1, r7, r7, lsl #2
    lsl r7, r1, #1
    ldrb r1, [r3], #1
    umlal r0, r7, r4, r11
    subs r4, r0, #48
    sub r0, r1, #48
    sbc r7, r7, #0
    cmp r0, #10
    blo .l523_7
    sub lr, r3, #1
.l523_6:
    mov r10, lr
    rsbs r0, r4, #0
    ldrb r1, [r10, #1]!
    rsc r12, r7, #0
    str r1, [sp, #28]
    cmp r8, #45
    sub r1, r1, #43
    movne r0, r4
    bic r1, r1, #2
    movne r12, r7
    clz r1, r1
    mov r7, #0
    str r0, [sp, #52]
    lsr r1, r1, #5
    str r12, [sp, #36]
    ldrb r3, [r10, r1]!
    sub r4, r3, #48
    cmp r4, #9
    bhi .l523_8
    add r0, lr, r1
    mov r2, #0
    add r1, r0, #2
.l523_9:
    uxtb r0, r3
    add r3, r7, r7, lsl #2
    lsl r7, r3, #1
    ldrb r3, [r1], #1
    umlal r0, r7, r2, r11
    subs r2, r0, #48
    sub r0, r3, #48
    sbc r7, r7, #0
    cmp r0, #10
    blo .l523_9
    sub r10, r1, #1
.l523_8:
    mov lr, r10
    rsbs r12, r2, #0
    ldrb r0, [lr, #1]!
    rsc r4, r7, #0
    str r0, [sp, #32]
    sub r1, r0, #43
    ldr r0, [sp, #28]
    bic r1, r1, #2
    clz r1, r1
    cmp r0, #45
    movne r4, r7
    movne r12, r2
    lsr r3, r1, #5
    mov r7, r4
    ldrb r8, [lr, r3]!
    mov r2, #0
    sub r1, r8, #48
    cmp r1, #9
    mov r1, #0
    bhi .l523_10
    add r0, r10, r3
    add r3, r0, #2
.l523_11:
    add r1, r1, r1, lsl #2
    uxtb r0, r8
    ldrb r8, [r3], #1
    lsl r1, r1, #1
    umlal r0, r1, r2, r11
    subs r2, r0, #48
    sub r0, r8, #48
    sbc r1, r1, #0
    cmp r0, #10
    blo .l523_11
    sub lr, r3, #1
.l523_10:
    ldr r3, [sp, #36]
    ldr r0, [sp, #52]
    ldr r10, [sp, #48]
    adds r4, r0, r3, lsr #31
    str r4, [sp, #16]
    adc r0, r3, #0
    lsl r3, r7, #5
    lsl r7, r12, #5
    str r0, [sp, #12]
    lsl r0, r0, #9
    orr r3, r3, r12, lsr #27
    orr r0, r0, r4, lsr #23
    adds r7, r7, r4, lsl #9
    adc r12, r3, r0
    ldr r0, [sp, #32]
    rsbs r3, r2, #0
    rsc r4, r1, #0
    cmp r0, #45
    movne r3, r2
    movne r4, r1
    adds r2, r7, r3
    adc r7, r12, r4
    ldr r4, [sp, #44]
.l523_5:
    mov r1, lr
    ldrb r12, [r1, #1]!
    ldrb r0, [r1, #1]
    cmp r0, #42
    bne .l523_12
    cmp r12, #45
    mov r1, #1073741824
    mov r0, #-1073741824
    add r12, lr, #3
    moveq r1, r0
    mov lr, #0
    b .l523_13
.l523_12:
    sub r0, r12, #43
    str r2, [sp, #32]
    bic r0, r0, #2
    str r7, [sp, #36]
    clz r0, r0
    mov r2, #0
    mov r3, #0
    mov r7, #0
    lsr r8, r0, #5
    ldrb r4, [r1, r8]!
    sub r0, r4, #48
    cmp r0, #9
    bhi .l523_14
    add r0, lr, r8
    add r1, r0, #2
.l523_15:
    add r7, r7, r7, lsl #2
    uxtb r0, r4
    ldrb r4, [r1], #1
    lsl r7, r7, #1
    umlal r0, r7, r3, r11
    subs r3, r0, #48
    sub r0, r4, #48
    sbc r7, r7, #0
    cmp r0, #10
    blo .l523_15
    sub r1, r1, #1
.l523_14:
    mov r10, r1
    rsbs r0, r3, #0
    ldrb r4, [r10, #1]!
    rsc r8, r7, #0
    str r4, [sp, #20]
    cmp r12, #45
    sub r4, r4, #43
    movne r0, r3
    bic r4, r4, #2
    movne r8, r7
    clz r4, r4
    mov r7, #0
    str r0, [sp, #52]
    lsr lr, r4, #5
    str r8, [sp, #28]
    ldrb r4, [r10, lr]!
    sub r3, r4, #48
    cmp r3, #9
    bhi .l523_16
    add r1, r1, lr
    mov r2, #0
    add r1, r1, #2
.l523_17:
    add r7, r7, r7, lsl #2
    uxtb r3, r4
    ldrb r4, [r1], #1
    lsl r7, r7, #1
    umlal r3, r7, r2, r11
    subs r2, r3, #48
    sub r3, r4, #48
    sbc r7, r7, #0
    cmp r3, #10
    blo .l523_17
    sub r10, r1, #1
.l523_16:
    mov r12, r10
    rsbs lr, r2, #0
    ldrb r0, [r12, #1]!
    rsc r3, r7, #0
    str r0, [sp, #24]
    sub r1, r0, #43
    ldr r0, [sp, #20]
    bic r1, r1, #2
    clz r1, r1
    cmp r0, #45
    ldr r0, [sp, #52]
    movne lr, r2
    lsr r8, r1, #5
    movne r3, r7
    ldrb r4, [r12, r8]!
    mov r1, #0
    sub r2, r4, #48
    cmp r2, #9
    mov r2, #0
    bhi .l523_18
    add r1, r10, r8
    add r7, r1, #2
    mov r1, #0
.l523_19:
    add r2, r2, r2, lsl #2
    uxtb r0, r4
    ldrb r4, [r7], #1
    lsl r2, r2, #1
    umlal r0, r2, r1, r11
    subs r1, r0, #48
    sub r0, r4, #48
    sbc r2, r2, #0
    cmp r0, #10
    blo .l523_19
    ldr r0, [sp, #52]
    sub r12, r7, #1
.l523_18:
    ldr r4, [sp, #28]
    lsl r3, r3, #5
    orr r3, r3, lr, lsr #27
    lsl r7, lr, #5
    ldr r10, [sp, #48]
    adds r0, r0, r4, lsr #31
    adc r4, r4, #0
    adds lr, r7, r0, lsl #9
    lsl r4, r4, #9
    orr r4, r4, r0, lsr #23
    ldr r0, [sp, #24]
    adc r3, r3, r4
    rsbs r7, r1, #0
    rsc r4, r2, #0
    cmp r0, #45
    movne r4, r2
    movne r7, r1
    adds lr, lr, r7
    ldr r7, [sp, #36]
    adc r1, r3, r4
    ldr r4, [sp, #44]
    ldr r2, [sp, #32]
.l523_13:
    subs r0, r10, r2
    add r3, r12, #1
    sbcs r0, r4, r7
    blt .l523_20
    subs r0, lr, r10
    sbcs r0, r1, r4
    bge .l523_21
.l523_20:
    subs r0, r10, lr
    sbcs r0, r4, r1
    blt .l523_22
    subs r0, r2, r10
    sbcs r0, r7, r4
    bge .l523_21
.l523_22:
    mov r5, r3
.l523_23:
    ldrb r0, [r5], #1
    cmp r0, #0
    bne .l523_23
    ldr r2, [sp, #56]
    subs r2, r2, #1
    bne .l523_1
    mov r0, #0
    b .l523_0
.l523_21:
    ldrb r8, [r5]
    rsbs r0, r9, #0
    ldr r10, [sp, #8]
    mov r12, r7
    str r0, [sp, #56]
    rsc r0, r6, #0
    str r0, [sp, #52]
    str r3, [r10]
.l523_24:
    ldrb r0, [r3], #1
    cmp r0, #58
    bne .l523_24
    ldr r4, [sp, #4]
    ldr r7, [sp, #16]
    ldr r5, [sp]
    ldr r0, [sp, #12]
    subs r11, r7, r4
    str r3, [r10, #4]
    sbc r3, r0, r5
    subs r7, r4, r7
    sbc r5, r5, r0
    subs r2, lr, r2
    sbcs r1, r1, r12
    mov r4, #0
    sub r1, r8, #45
    ldr r0, [sp, #40]
    clz r1, r1
    movwlt r4, #1
    lsr r1, r1, #5
    eors r1, r1, r4
    movne r5, r3
    movne r7, r11
    cmp r0, #45
    ldr r0, [sp, #52]
    moveq r6, r0
    ldr r0, [sp, #56]
    moveq r9, r0
    adds r0, r7, r9
    str r0, [r10, #8]
    adc r0, r5, r6
    str r0, [r10, #12]
    mov r0, #1
.l523_0:
    add sp, sp, #60
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}

__lasm_date_text:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #108
    movw r12, #57600
    mov r6, r0
    add r0, sp, #88
    mov lr, r2
    mov r9, r1
    movt r12, #1525
    add r0, r0, #8
    str r3, [sp, #32]
    str r0, [sp, #4]
    str r2, [sp, #20]
.l524_0:
    ldrb r0, [r9]
    cmp r0, #37
    beq .l524_1
    cmp r0, #0
    beq .l524_2
    ldr r2, [r6, #4]
    ldr r1, [r6, #8]
    cmp r1, r2
    bhs .l524_3
    sub r3, r0, #97
    ldr r7, [sp, #32]
    cmp r3, #26
    mov r3, r0
    ldr r2, [r6]
    sublo r3, r3, #32
    cmp r7, #0
    moveq r3, r0
    strb r3, [r2, r1]
    ldr r1, [r6, #8]
.l524_3:
    add r0, r1, #1
    str r0, [r6, #8]
    mov r8, r9
    b .l524_4
.l524_1:
    mov r3, #0
    mov r2, #1
    ldr r4, [sp, #32]
    mov r0, #0
    mov r8, r9
.l524_5:
    add r1, r8, #2
.l524_6:
    add r8, r8, #1
    mov r10, r0
    ldrb r0, [r8]
    cmp r0, #47
    bgt .l524_7
    cmp r0, #43
    cmpne r0, #45
    beq .l524_8
    b .l524_9
.l524_7:
    cmp r0, #48
    cmpne r0, #95
    bne .l524_10
.l524_8:
    add r1, r1, #1
    b .l524_6
.l524_9:
    cmp r0, #35
    bne .l524_11
    mov r3, #1
    mov r2, #0
    b .l524_12
.l524_10:
    cmp r0, #94
    bne .l524_11
    mov r4, #1
.l524_12:
    mov r0, r10
    b .l524_5
.l524_11:
    str r2, [sp, #28]
    sub r2, r0, #48
    mov r11, #0
    cmp r2, #9
    bhi .l524_13
.l524_14:
    add r2, r11, r11, lsl #2
    ldrb r7, [r1], #1
    cmp r11, r12
    add r0, r0, r2, lsl #1
    sublt r11, r0, #48
    sub r0, r7, #48
    cmp r0, #10
    mov r0, r7
    blo .l524_14
    sub r8, r1, #1
    b .l524_15
.l524_13:
    mov r7, r0
.l524_15:
    cmp r7, #69
    str r3, [sp, #16]
    cmpne r7, #79
    bne .l524_16
    ldrb r0, [r8, #1]!
    cmp r7, #0
    ldr r5, [lr, #20]
    mov r1, r7
    movwne r1, #1
    cmpne r0, #0
    beq .l524_17
    movw r2, :lower16:.l524_18
    movw r3, :lower16:.l524_19
    cmp r7, #69
    movt r2, :upper16:.l524_18
    movt r3, :upper16:.l524_19
    moveq r2, r3
.l524_20:
    ldrb r3, [r2], #1
    cmp r3, #0
    cmpne r3, r0
    bne .l524_20
    cmp r3, #0
    beq .l524_21
.l524_17:
    mov r3, r7
    mov r7, r0
    b .l524_22
.l524_16:
    ldr r5, [lr, #20]
    mov r1, #0
    mov r3, #0
.l524_22:
    movw r0, #1900
    asr r2, r5, #31
    adds r0, r5, r0
    str r0, [sp, #24]
    adc r0, r2, #0
    str r2, [sp, #12]
    str r0, [sp, #36]
    mov r2, #1
    mvn r0, #-2147483648
    cmp r7, #96
    ble .l524_23
    cmp r7, #108
    ble .l524_24
    cmp r7, #115
    ble .l524_25
    cmp r7, #119
    bgt .l524_26
    cmp r7, #116
    beq .l524_27
    cmp r7, #117
    beq .l524_28
    cmp r7, #119
    bne .l524_29
    ldr r7, [lr, #24]
    mov r9, #0
    mov r1, #1
    b .l524_30
.l524_23:
    cmp r7, #79
    bgt .l524_31
    cmp r7, #69
    bgt .l524_32
    cmp r7, #65
    ble .l524_33
    cmp r7, #66
    beq .l524_34
    cmp r7, #67
    beq .l524_35
    cmp r7, #68
    bne .l524_29
    movw r2, :lower16:.l524_36
    movt r2, :upper16:.l524_36
    b .l524_37
.l524_24:
    cmp r7, #102
    bgt .l524_38
    cmp r7, #98
    ble .l524_39
    cmp r7, #99
    beq .l524_40
    cmp r7, #100
    beq .l524_41
    cmp r7, #101
    bne .l524_29
    ldr r7, [lr, #12]
    mov r1, #2
    str r1, [sp, #12]
    mov r9, #0
    mov r1, #32
    asr r0, r7, #31
    str r0, [sp, #36]
    mvn r0, #-2147483648
    b .l524_42
.l524_31:
    cmp r7, #85
    bgt .l524_43
    cmp r7, #82
    ble .l524_44
    cmp r7, #83
    beq .l524_45
    cmp r7, #84
    beq .l524_46
    cmp r7, #85
    bne .l524_29
    ldrd r0, r1, [lr, #24]
    sub r0, r1, r0
    movw r1, #9363
    add r0, r0, #7
    movt r1, #37449
    smmla r0, r0, r1, r0
    asr r1, r0, #2
    add r7, r1, r0, lsr #31
    b .l524_47
.l524_21:
    mov r0, #1
    mov r3, r7
.l524_48:
    cmp r0, #0
    ldr r0, [sp, #28]
    subeq r8, r8, #1
    mov r7, #0
    tst r0, #1
    mov r0, #0
    bne .l524_49
    ldrb r0, [r8]
    sub r1, r0, #98
    sub r0, r0, #104
    clz r0, r0
    clz r1, r1
    lsr r0, r0, #5
    lsr r1, r1, #5
    orr r0, r1, r0
.l524_49:
    orr r12, r4, r0
    sub r0, r8, r9
    add r0, r0, #1
    b .l524_50
.l524_38:
    cmp r7, #105
    ble .l524_51
    cmp r7, #106
    beq .l524_52
    cmp r7, #107
    beq .l524_53
    cmp r7, #108
    bne .l524_29
    mov r0, #32
    b .l524_54
.l524_25:
    cmp r7, #111
    ble .l524_55
    cmp r7, #112
    beq .l524_56
    cmp r7, #114
    beq .l524_57
    cmp r7, #115
    bne .l524_29
    mov r12, lr
    str r4, [sp, #8]
    add r0, sp, #40
    mov r9, r3
    ldm r12!, {r2, r3, r4, r5, r7}
    mov lr, r6
    mov r1, r0
    stm r1!, {r2, r3, r4, r5, r7}
    ldm r12, {r2, r3, r4, r5, r6, r7}
    stm r1, {r2, r3, r4, r5, r6, r7}
    mov r6, lr
    bl __lasm_join_local
    str r1, [sp, #36]
    mov r1, #1
    str r1, [sp, #12]
    mov r1, #32
    mov r3, r9
    mov r7, r0
    ldr lr, [sp, #20]
    mov r9, #0
    mvn r0, #-2147483648
    str r1, [sp, #16]
    ldr r12, [sp, #8]
    mov r2, #1
    b .l524_58
.l524_32:
    cmp r7, #71
    ble .l524_59
    mov r0, #48
    cmp r7, #72
    beq .l524_60
    cmp r7, #73
    beq .l524_54
    cmp r7, #77
    bne .l524_29
    ldr r7, [lr, #4]
    b .l524_47
.l524_43:
    cmp r7, #87
    ble .l524_61
    cmp r7, #88
    beq .l524_62
    cmp r7, #89
    beq .l524_63
    cmp r7, #90
    bne .l524_29
    ldr r9, [lr, #40]
    ldr r2, [sp, #28]
    cmp r9, #0
    ldrbne r0, [r9]
    cmpne r0, #0
    bne .l524_64
    ldr r0, [lr, #32]
    cmp r0, #0
    bmi .l524_65
    movw r1, :lower16:tzname
    movwne r0, #1
    movt r1, :upper16:tzname
    ldr r9, [r1, r0, lsl #2]
    b .l524_64
.l524_26:
    cmp r7, #120
    beq .l524_66
    cmp r7, #121
    beq .l524_67
    cmp r7, #122
    bne .l524_29
    ldr r0, [lr, #32]
    cmp r0, #0
    bmi .l524_4
    str r3, [sp, #28]
    movw r1, #34953
    ldr r3, [lr, #36]
    movt r1, #34952
    mov r12, r4
    cmp r3, #0
    mov r0, r3
    rsbmi r0, r3, #0
    cmp r11, #2
    umull r2, r1, r0, r1
    ldr r2, [r6, #8]
    blt .l524_68
    cmp r10, #43
    mov r7, #32
    movweq r7, #48
    cmp r10, #48
    sub r5, r11, #1
    moveq r7, r10
.l524_69:
    ldr r4, [r6, #4]
    cmp r2, r4
    ldrlo r4, [r6]
    strblo r7, [r4, r2]
    ldrlo r2, [r6, #8]
    subs r5, r5, #1
    add r2, r2, #1
    str r2, [r6, #8]
    bne .l524_69
.l524_68:
    ldr r7, [r6, #4]
    cmp r2, r7
    bhs .l524_70
    ldr r7, [r6]
    cmp r3, #0
    mov r3, #43
    movwmi r3, #45
    strb r3, [r7, r2]
    ldr r2, [r6, #8]
.l524_70:
    movw r3, #34953
    lsr r1, r1, #5
    movt r3, #2184
    mov r9, #0
    umull r3, r7, r1, r3
    movw r3, #46021
    movt r3, #37282
    umull r0, r3, r0, r3
    add r0, r2, #1
    str r0, [r6, #8]
    lsr r0, r7, #1
    lsl r0, r0, #4
    sub r0, r0, r7, lsr #1
    lsr r2, r3, #11
    mov r3, #100
    sub r1, r1, r0, lsl #2
    mov r0, #0
    mla r7, r2, r3, r1
    mov r1, #4
    str r1, [sp, #12]
    mov r1, #48
    str r0, [sp, #36]
    mvn r0, #-2147483648
    mov r2, #1
    str r1, [sp, #16]
    ldr r3, [sp, #28]
    b .l524_58
.l524_39:
    cmp r7, #97
    beq .l524_71
    cmp r7, #98
    beq .l524_34
    b .l524_29
.l524_51:
    cmp r7, #103
    beq .l524_72
    cmp r7, #104
    bne .l524_29
.l524_34:
    ldr r0, [lr, #16]
    cmp r0, #11
    bhi .l524_73
    mov r5, r3
    cmp r7, #66
    mov r2, #135
    mov r3, #14
    movweq r2, #111
    movweq r3, #26
    cmp r1, #0
    ldr r7, [r6, #12]
    movne r3, r2
    add r0, r0, r3
    cmp r7, #0
    beq .l524_74
    b .l524_75
.l524_55:
    cmp r7, #109
    beq .l524_76
    cmp r7, #110
    bne .l524_29
    movw r9, :lower16:.l524_77
    movt r9, :upper16:.l524_77
    b .l524_78
.l524_33:
    cmp r7, #37
    beq .l524_79
    cmp r7, #65
    bne .l524_29
.l524_71:
    ldr r0, [lr, #24]
    cmp r0, #6
    bhi .l524_73
    cmp r7, #65
    ldr r1, [r6, #12]
    addeq r0, r0, #7
    mov r5, r3
    cmp r1, #0
    bne .l524_75
.l524_74:
    movw r1, :lower16:__lasm_rules
    movt r1, :upper16:__lasm_rules
    ldr r1, [r1, #8]
    cmp r1, #0
    beq .l524_75
    bl __lasm_time_text
    b .l524_80
.l524_73:
    movw r9, :lower16:.l524_81
    movt r9, :upper16:.l524_81
    b .l524_82
.l524_44:
    cmp r7, #80
    beq .l524_56
    cmp r7, #82
    bne .l524_29
    movw r2, :lower16:.l524_83
    movt r2, :upper16:.l524_83
    b .l524_37
.l524_59:
    cmp r7, #70
    beq .l524_84
    cmp r7, #71
    beq .l524_72
    b .l524_29
.l524_61:
    cmp r7, #86
    beq .l524_72
    cmp r7, #87
    bne .l524_29
    ldrd r0, r1, [lr, #24]
    movw r7, #9363
    movt r7, #37449
    mov r5, r3
    add r0, r0, #6
    mov r9, #0
    smmla r2, r0, r7, r0
    asr r3, r2, #2
    add r2, r3, r2, lsr #31
    mov r3, r5
    rsb r2, r2, r2, lsl #3
    sub r0, r2, r0
    mov r2, #1
    add r0, r1, r0
    add r0, r0, #7
    smmla r0, r0, r7, r0
    asr r1, r0, #2
    add r7, r1, r0, lsr #31
    asr r0, r7, #31
    b .l524_85
.l524_72:
    ldrd r0, r1, [lr, #24]
    movw r2, #9363
    movt r2, #37449
    str r3, [sp, #28]
    add r0, r0, #6
    str r4, [sp, #8]
    smmla r2, r0, r2, r0
    asr r3, r2, #2
    add r2, r3, r2, lsr #31
    rsb r2, r2, r2, lsl #3
    sub r0, r2, r0
    add r9, r1, r0
    cmn r9, #4
    bgt .l524_86
    movw r0, #1899
    adds r4, r5, r0
    ldr r0, [sp, #12]
    mov r2, #400
    mov r3, #0
    mov r5, #0
    adc r1, r0, #0
    mov r0, r4
    str r1, [sp, #36]
    bl __aeabi_ldivmod
    tst r2, #3
    bne .l524_87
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
.l524_87:
    add r0, r9, r5
    ldr lr, [sp, #20]
    add r0, r0, #368
    ldr r3, [sp, #28]
    ldr r1, [sp, #36]
    b .l524_88
.l524_54:
    str r0, [sp, #16]
    movw r1, #43691
    ldr r0, [lr, #8]
    movt r1, #10922
    mov r9, #0
    smmul r1, r0, r1
    asr r2, r1, #1
    add r1, r2, r1, lsr #31
    mov r2, #1
    add r1, r1, r1, lsl #1
    sub r7, r0, r1, lsl #2
    cmp r7, #0
    movweq r7, #12
    b .l524_89
.l524_56:
    ldr r0, [lr, #8]
    mov r5, r3
    ldr r1, [r6, #12]
    cmp r0, #11
    mov r0, #38
    movwgt r0, #39
    cmp r1, #0
    bne .l524_90
    movw r1, :lower16:__lasm_rules
    movt r1, :upper16:__lasm_rules
    ldr r1, [r1, #8]
    cmp r1, #0
    beq .l524_90
    bl __lasm_time_text
    b .l524_91
.l524_86:
    ldr r0, [sp, #24]
    mov r2, #400
    ldr r1, [sp, #36]
    mov r3, #0
    str r9, [sp, #16]
    mov r9, #0
    bl __aeabi_ldivmod
    tst r2, #3
    bne .l524_92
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
    orr r9, r0, r1
.l524_92:
    movw r0, #1901
    adds r4, r5, r0
    ldr r0, [sp, #12]
    ldr r2, [sp, #16]
    adc r1, r0, #0
    movw r0, #362
    orr r0, r9, r0
    ldr lr, [sp, #20]
    cmp r2, r0
    ldr r0, [sp, #24]
    ldr r3, [sp, #28]
    movlt r4, r0
    ldr r0, [sp, #36]
    movlt r1, r0
    mov r0, #0
    addlt r0, r2, #3
.l524_88:
    cmp r7, #71
    beq .l524_93
    cmp r7, #86
    bne .l524_94
    movw r1, #9363
    movt r1, #37449
    smmla r0, r0, r1, r0
    asr r1, r0, #2
    add r0, r1, r0, lsr #31
    add r0, r0, #1
    mov r4, r0
    asr r0, r0, #31
    str r0, [sp, #36]
    b .l524_95
.l524_75:
    bl __lasm_c_time_text
.l524_80:
    ldr lr, [sp, #20]
    mov r9, r0
    mov r3, r5
.l524_82:
    ldr r0, [sp, #16]
    mov r7, #0
    orr r12, r4, r0
    mvn r0, #-2147483648
.l524_50:
    mov r2, #1
.l524_96:
    mov r1, #2
    str r1, [sp, #12]
    mov r1, #48
    str r1, [sp, #16]
    mov r1, #0
    str r1, [sp, #36]
    b .l524_58
.l524_41:
    ldr r7, [lr, #12]
    b .l524_47
.l524_53:
    mov r0, #32
.l524_60:
    ldr r7, [lr, #8]
    mov r9, #0
    str r0, [sp, #16]
.l524_89:
    asr r0, r7, #31
    str r0, [sp, #36]
    mvn r0, #-2147483648
    mov r1, #2
    mov r12, r4
    str r1, [sp, #12]
    b .l524_58
.l524_28:
    ldr r0, [lr, #24]
    movw r1, #9363
    movt r1, #37449
    mov r9, #0
    add r0, r0, #6
    mov r12, r4
    smmla r1, r0, r1, r0
    asr r2, r1, #2
    add r1, r2, r1, lsr #31
    mov r2, #1
    sub r1, r1, r1, lsl #3
    add r0, r0, r1
    mov r1, #1
    add r7, r0, #1
    str r1, [sp, #12]
    mov r1, #48
    asr r0, r7, #31
    str r1, [sp, #16]
    str r0, [sp, #36]
    mvn r0, #-2147483648
    b .l524_58
.l524_67:
    ldr r0, [sp, #24]
    mov r5, r3
    ldr r1, [sp, #36]
    mov r2, #100
    mov r3, #0
    mov r9, #0
    bl __aeabi_ldivmod
    adds r7, r2, #100
    mvn r0, #100
    adc r1, r3, #0
    subs r0, r0, r2
    mvn r0, #0
    sbcs r0, r0, r3
    mov r0, #0
    movwlo r0, #1
    cmp r0, #0
    moveq r1, r3
    moveq r7, r2
    cmp r5, #69
    str r1, [sp, #36]
    bne .l524_97
    ldr r0, [sp, #20]
    add r1, sp, #88
    bl __lasm_era
    cmp r0, #0
    beq .l524_98
    mov r0, #48
    cmp r10, #0
    str r0, [sp, #16]
    ldr r0, [sp, #4]
    ldrbeq r10, [r6, #16]
    ldr r7, [r0]
    ldr r2, [r0, #4]
    mov r0, #2
    str r0, [sp, #12]
    b .l524_99
.l524_76:
    ldr r0, [lr, #16]
    add r7, r0, #1
    b .l524_47
.l524_40:
    cmp r1, #0
    beq .l524_100
    ldr r0, [r6, #12]
    add r9, sp, #40
    mov r7, r3
    cmp r0, #0
    bne .l524_101
    movw r0, :lower16:__lasm_rules
    movt r0, :upper16:__lasm_rules
    ldr r0, [r0, #8]
    cmp r0, #0
    beq .l524_101
    mov r0, #48
    bl __lasm_time_text
    b .l524_102
.l524_52:
    ldr r0, [lr, #28]
    mov r9, #0
    mov r1, #3
    add r7, r0, #1
.l524_30:
    asr r0, r7, #31
    str r0, [sp, #36]
    mvn r0, #-2147483648
    b .l524_103
.l524_57:
    ldr r0, [r6, #12]
    mov r7, r3
    cmp r0, #0
    bne .l524_104
    movw r0, :lower16:__lasm_rules
    movt r0, :upper16:__lasm_rules
    ldr r0, [r0, #8]
    cmp r0, #0
    beq .l524_104
    mov r0, #43
    bl __lasm_time_text
    b .l524_105
.l524_27:
    movw r9, :lower16:.l524_106
    movt r9, :upper16:.l524_106
    b .l524_78
.l524_66:
    movw r2, :lower16:.l524_107
    add r5, sp, #40
    cmp r1, #0
    movt r2, :upper16:.l524_107
    beq .l524_108
    ldr r0, [r6, #12]
    mov r7, r3
    cmp r0, #0
    bne .l524_109
    movw r0, :lower16:__lasm_rules
    movt r0, :upper16:__lasm_rules
    ldr r0, [r0, #8]
    cmp r0, #0
    beq .l524_109
    mov r0, #46
    bl __lasm_time_text
    b .l524_110
.l524_90:
    bl __lasm_c_time_text
.l524_91:
    mov r9, r0
    ldrb r0, [r8]
    ldr r2, [sp, #28]
    mov r1, #2
    subs r0, r0, #80
    str r1, [sp, #12]
    movwne r0, #1
    ands r2, r0, r2
    mov r1, #48
    mov r7, #0
    moveq r4, r2
    str r1, [sp, #16]
    mov r1, #0
    mvn r0, #-2147483648
    mov r12, r4
    str r1, [sp, #36]
    ldr lr, [sp, #20]
    b .l524_111
.l524_79:
    movw r9, :lower16:.l524_112
    movt r9, :upper16:.l524_112
    b .l524_78
.l524_84:
    movw r2, :lower16:.l524_113
    movt r2, :upper16:.l524_113
    b .l524_37
.l524_35:
    mov r5, r3
    cmp r3, #69
    bne .l524_114
    add r1, sp, #88
    mov r0, lr
    bl __lasm_era
    ldr lr, [sp, #20]
    cmp r0, #0
    beq .l524_114
    ldr r9, [sp, #88]
    mov r3, r4
    ldr r0, [sp, #92]
    mov r7, #0
    mov r2, #1
    mvn r1, r9
    add r0, r0, r1
    mov r1, #48
    str r1, [sp, #16]
    mov r1, #2
    str r1, [sp, #12]
    mov r1, #0
    str r1, [sp, #36]
    b .l524_115
.l524_46:
    movw r2, :lower16:.l524_116
    movt r2, :upper16:.l524_116
.l524_37:
    add r5, sp, #40
    b .l524_117
.l524_63:
    cmp r1, #0
    beq .l524_118
    add r1, sp, #88
    mov r0, lr
    mov r7, r3
    bl __lasm_era
    cmp r0, #0
    beq .l524_119
    ldr r2, [sp, #92]
    add r5, sp, #40
    b .l524_120
.l524_45:
    ldr r7, [lr]
.l524_47:
    asr r0, r7, #31
    mov r9, #0
.l524_85:
    str r0, [sp, #36]
    mvn r0, #-2147483648
    mov r1, #2
.l524_103:
    str r1, [sp, #12]
    mov r1, #48
.l524_42:
    str r1, [sp, #16]
    mov r12, r4
    b .l524_58
.l524_62:
    cmp r1, #0
    beq .l524_121
    ldr r0, [r6, #12]
    add r5, sp, #40
    mov r7, r3
    cmp r0, #0
    bne .l524_122
    movw r0, :lower16:__lasm_rules
    movt r0, :upper16:__lasm_rules
    ldr r0, [r0, #8]
    cmp r0, #0
    beq .l524_122
    mov r0, #49
    bl __lasm_time_text
    b .l524_123
.l524_94:
    mov r0, r4
    mov r2, #100
    mov r3, #0
    bl __aeabi_ldivmod
    adds r4, r2, #100
    mvn r0, #100
    adc r1, r3, #0
    subs r0, r0, r2
    mvn r0, #0
    ldr lr, [sp, #20]
    sbcs r0, r0, r3
    mov r0, #0
    movwlo r0, #1
    cmp r0, #0
    moveq r1, r3
    ldr r3, [sp, #28]
    moveq r4, r2
.l524_93:
    str r1, [sp, #36]
.l524_95:
    cmp r7, #71
    mov r0, #2
    movweq r0, #1
    mov r1, #48
    str r0, [sp, #12]
    mov r9, #0
    mvn r0, #-2147483648
    mov r2, #1
    str r1, [sp, #16]
    mov r7, r4
    ldr r12, [sp, #8]
    b .l524_58
.l524_29:
    mov r0, r7
    b .l524_48
.l524_114:
    ldr r0, [sp, #24]
    mov r2, #100
    ldr r1, [sp, #36]
    mov r3, #0
    mov r9, #0
    bl __aeabi_ldivmod
    ldr lr, [sp, #20]
    adds r7, r0, r3, asr #31
    asr r2, r3, #31
    adc r0, r2, r1
    mov r1, #1
    str r0, [sp, #36]
    str r1, [sp, #12]
    mov r1, #48
    mvn r0, #-2147483648
    mov r12, r4
    mov r2, #1
    str r1, [sp, #16]
.l524_111:
    mov r3, r5
    b .l524_58
.l524_97:
    mov r1, #2
    mov r3, r5
    str r1, [sp, #12]
    mov r1, #48
    mvn r0, #-2147483648
    mov r2, #1
    str r1, [sp, #16]
    mov r12, r4
    ldr lr, [sp, #20]
    b .l524_58
.l524_104:
    mov r0, #43
    bl __lasm_c_time_text
.l524_105:
    mov r2, r0
    ldrb r0, [r0]
    add r5, sp, #40
    cmp r0, #0
    movw r0, :lower16:.l524_124
    movt r0, :upper16:.l524_124
    moveq r2, r0
    b .l524_120
.l524_100:
    movw r2, :lower16:.l524_107
    add r5, sp, #40
    movt r2, :upper16:.l524_107
    b .l524_125
.l524_118:
    mov r0, #48
    str r0, [sp, #16]
    mov r0, #1
    str r0, [sp, #12]
    b .l524_126
.l524_121:
    movw r2, :lower16:.l524_107
    add r5, sp, #40
    movt r2, :upper16:.l524_107
    b .l524_127
.l524_101:
    mov r0, #48
    bl __lasm_c_time_text
.l524_102:
    mov r2, r0
    mov r3, r7
    mov r5, r9
.l524_125:
    ldrb r0, [r2]
    cmp r0, #0
    bne .l524_117
    ldr r0, [r6, #12]
    mov r7, r3
    cmp r0, #0
    bne .l524_128
    movw r0, :lower16:__lasm_rules
    movt r0, :upper16:__lasm_rules
    ldr r0, [r0, #8]
    cmp r0, #0
    beq .l524_128
    mov r0, #40
    b .l524_129
.l524_109:
    mov r0, #46
    bl __lasm_c_time_text
.l524_110:
    mov r2, r0
    mov r3, r7
.l524_108:
    ldrb r0, [r2]
    cmp r0, #0
    bne .l524_117
    ldr r0, [r6, #12]
    mov r7, r3
    cmp r0, #0
    bne .l524_130
    movw r0, :lower16:__lasm_rules
    movt r0, :upper16:__lasm_rules
    ldr r0, [r0, #8]
    cmp r0, #0
    beq .l524_130
    mov r0, #41
    b .l524_129
.l524_122:
    mov r0, #49
    bl __lasm_c_time_text
.l524_123:
    mov r2, r0
    mov r3, r7
.l524_127:
    ldrb r0, [r2]
    cmp r0, #0
    bne .l524_117
    ldr r0, [r6, #12]
    mov r7, r3
    cmp r0, #0
    bne .l524_131
    movw r0, :lower16:__lasm_rules
    movt r0, :upper16:__lasm_rules
    ldr r0, [r0, #8]
    cmp r0, #0
    beq .l524_131
    mov r0, #42
.l524_129:
    bl __lasm_time_text
    b .l524_132
.l524_65:
    movw r9, :lower16:.l524_107
    movt r9, :upper16:.l524_107
.l524_64:
    ands r12, r2, #1
    mov r7, #0
    movne r12, r4
    mvn r0, #-2147483648
    b .l524_96
.l524_98:
    mov r0, #2
    str r0, [sp, #12]
    mov r0, #48
    str r0, [sp, #16]
    b .l524_133
.l524_128:
    mov r0, #40
    b .l524_134
.l524_130:
    mov r0, #41
    b .l524_134
.l524_119:
    mov r1, #1
    mov r3, r7
    str r1, [sp, #12]
    mov r1, #48
    mov r9, #0
    mvn r0, #-2147483648
    str r1, [sp, #16]
    mov r12, r4
    ldr lr, [sp, #20]
    mov r2, #1
    ldr r7, [sp, #24]
    b .l524_58
.l524_131:
    mov r0, #42
.l524_134:
    bl __lasm_c_time_text
.l524_132:
    mov r2, r0
.l524_120:
    ldr lr, [sp, #20]
    mov r3, r7
    cmp r2, #0
    beq .l524_135
.l524_117:
    str r4, [sp, #8]
    mov r9, r2
    ldrb r4, [r6, #16]
    ldrb r0, [r8]
    cmp r0, #89
    mov r7, r4
    bne .l524_136
    cmp r10, #0
    mov r7, r4
    movne r7, r10
    strbne r10, [r6, #16]
.l524_136:
    mov r0, r5
    mov r1, #0
    mov r2, #20
    bl memset
    ldr r2, [sp, #20]
    cmp r11, #0
    ldr r0, [r6, #12]
    strb r7, [sp, #56]
    str r0, [sp, #52]
    beq .l524_137
    ldr r3, [sp, #8]
    mov r0, r5
    mov r1, r9
    bl __lasm_date_text
    ldr r0, [sp, #48]
    ldr r2, [sp, #20]
    sub r3, r11, r0
    cmp r3, #1
    blt .l524_137
    cmp r10, #43
    mov r0, #32
    ldr r1, [r6, #8]
    movweq r0, #48
    cmp r10, #48
    add r7, r3, #1
    moveq r0, r10
.l524_138:
    ldr r3, [r6, #4]
    sub r7, r7, #1
    cmp r1, r3
    ldrlo r3, [r6]
    strblo r0, [r3, r1]
    ldrlo r1, [r6, #8]
    cmp r7, #1
    add r1, r1, #1
    str r1, [r6, #8]
    bgt .l524_138
.l524_137:
    ldr r3, [sp, #8]
    mov r0, r6
    mov r1, r9
    bl __lasm_date_text
    movw r12, #57600
    ldr lr, [sp, #20]
    strb r4, [r6, #16]
    movt r12, #1525
    b .l524_4
.l524_135:
    mov r1, #2
    mov r7, #0
    str r1, [sp, #12]
    mov r1, #48
    str r1, [sp, #16]
    mov r1, #0
    mvn r0, #-2147483648
    mov r2, #1
    mov r12, r4
    str r1, [sp, #36]
    mov r9, #0
.l524_58:
    cmp r3, #79
    cmpeq r9, #0
    beq .l524_139
    mov r3, r12
.l524_115:
    movw r12, #57600
    cmp r9, #0
    movt r12, #1525
    beq .l524_133
.l524_140:
    cmp r0, #1
    blt .l524_141
    mov r4, r3
.l524_78:
    mov r1, #0
.l524_142:
    ldrb r3, [r9, r1]
    cmp r3, #0
    beq .l524_143
    add r1, r1, #1
    cmp r0, r1
    bne .l524_142
    mov r5, r2
    mov r1, r0
    b .l524_144
.l524_139:
    cmp r7, #99
    bhi .l524_133
    movw r1, :lower16:__lasm_rules
    movt r1, :upper16:__lasm_rules
    ldr r3, [r1, #8]
    cmp r3, #0
    beq .l524_133
    ldrd r4, r5, [r3, #196]
    mov r1, r7
    str r2, [sp, #28]
    mov r2, #0
    cmp r4, r5
    add r9, r3, r4
    movwlt r2, #1
    cmp r7, #0
    movwne r7, #1
    str r1, [sp, #24]
    and r7, r7, r2
    cmp r7, #1
    bne .l524_145
    add r3, r3, r5
    mov r5, r9
    mov r4, r1
.l524_146:
    ldrb r1, [r5], #1
    cmp r1, #0
    bne .l524_146
    subs r4, r4, #1
    beq .l524_147
    cmp r5, r3
    blo .l524_146
.l524_147:
    movw r1, :lower16:.l524_107
    cmp r5, r3
    movt r1, :upper16:.l524_107
    movhs r5, r1
    ldrb r1, [r5]
    cmp r1, #0
    beq .l524_126
    cmp r7, #0
    beq .l524_148
    ldr r7, [sp, #24]
.l524_149:
    ldrb r1, [r9], #1
    cmp r1, #0
    bne .l524_149
    cmp r9, r3
    mov r2, #0
    movwlo r2, #1
    subs r7, r7, #1
    beq .l524_148
    cmp r9, r3
    blo .l524_149
    b .l524_148
.l524_133:
    ldr r2, [sp, #36]
.l524_99:
    eor r0, r7, r2, asr #31
    eor r1, r2, r2, asr #31
    subs r4, r0, r2, asr #31
    add r9, sp, #40
    sbc r5, r1, r2, asr #31
    asr r0, r2, #31
    str r2, [sp, #36]
    mov r2, #0
    str r0, [sp, #28]
.l524_150:
    mov r7, r2
    mov r0, r4
    mov r1, r5
    mov r2, #10
    mov r3, #0
    bl __aeabi_uldivmod
    add r2, r0, r0, lsl #2
    rsbs r3, r4, #9
    rscs r3, r5, #0
    mov r5, r1
    sub r2, r4, r2, lsl #1
    mov r4, r0
    orr r2, r2, #48
    strb r2, [r9, r7]
    add r2, r7, #1
    blo .l524_150
    ldr r1, [sp, #12]
    subs r3, r10, #45
    ldr r5, [sp, #16]
    ldr r0, [r6, #8]
    movne r3, r1
    cmp r11, r3
    movgt r3, r11
    cmp r10, #45
    mov r1, #48
    ldr r9, [sp, #36]
    movweq r1, #32
    cmp r10, #95
    movweq r1, #32
    cmp r10, #0
    moveq r1, r5
    cmn r9, #1
    bgt .l524_151
    movw r12, #57600
    cmp r1, #48
    movt r12, #1525
    bne .l524_152
    ldr r5, [r6, #4]
    ldr lr, [sp, #28]
    cmp r0, r5
    bhs .l524_153
    ldr r5, [r6]
    mov r4, #45
    strb r4, [r5, r0]
    ldr r0, [r6, #8]
.l524_153:
    add r0, r0, #1
    str r0, [r6, #8]
    b .l524_154
.l524_143:
    mov r5, r2
    b .l524_144
.l524_141:
    mov r5, r2
    mov r1, #0
    mov r4, r3
.l524_144:
    cmp r11, r1
    ble .l524_155
    cmp r10, #43
    mov r2, #32
    ldr r3, [r6, #8]
    movweq r2, #48
    cmp r10, #48
    sub r0, r11, r1
    moveq r2, r10
.l524_156:
    ldr r7, [r6, #4]
    cmp r3, r7
    ldrlo r7, [r6]
    strblo r2, [r7, r3]
    ldrlo r3, [r6, #8]
    subs r0, r0, #1
    add r3, r3, #1
    str r3, [r6, #8]
    bne .l524_156
.l524_155:
    cmp r1, #0
    beq .l524_4
.l524_157:
    cmp r4, #0
    beq .l524_158
    ldrb r0, [r9]
    sub r2, r0, #97
    cmp r2, #25
    bhi .l524_158
    sub r0, r0, #32
    b .l524_159
.l524_158:
    ldrb r2, [r9]
    sub r0, r2, #91
    cmn r0, #26
    mov r0, r2
    orrhs r0, r0, #32
    tst r5, #1
    movne r0, r2
.l524_159:
    ldrd r2, r3, [r6, #4]
    add r9, r9, #1
    cmp r3, r2
    ldrlo r2, [r6]
    strblo r0, [r2, r3]
    ldrlo r3, [r6, #8]
    subs r1, r1, #1
    add r0, r3, #1
    str r0, [r6, #8]
    bne .l524_157
    b .l524_4
.l524_151:
    movw r12, #57600
    movt r12, #1525
.l524_152:
    ldr lr, [sp, #28]
.l524_154:
    add r5, r3, lr
    sub r2, r5, r2
    cmp r2, #1
    blt .l524_160
    sub r2, lr, r7
    ldr lr, [sp, #20]
    add r2, r3, r2
    add r5, sp, #40
.l524_161:
    ldr r3, [r6, #4]
    sub r2, r2, #1
    cmp r0, r3
    ldrlo r3, [r6]
    strblo r1, [r3, r0]
    ldrlo r0, [r6, #8]
    cmp r2, #1
    add r0, r0, #1
    str r0, [r6, #8]
    bhi .l524_161
    b .l524_162
.l524_160:
    ldr lr, [sp, #20]
    add r5, sp, #40
.l524_162:
    cmn r9, #1
    bgt .l524_163
    cmp r1, #48
    beq .l524_163
    ldr r1, [r6, #4]
    cmp r0, r1
    bhs .l524_164
    ldr r1, [r6]
    mov r2, #45
    strb r2, [r1, r0]
    ldr r0, [r6, #8]
.l524_164:
    add r0, r0, #1
    str r0, [r6, #8]
.l524_163:
    rsb r1, r7, #0
.l524_165:
    ldr r2, [r6, #4]
    cmp r0, r2
    bhs .l524_166
    ldr r2, [r6]
    ldrb r3, [r5, -r1]
    strb r3, [r2, r0]
    ldr r0, [r6, #8]
.l524_166:
    add r0, r0, #1
    add r1, r1, #1
    cmp r1, #1
    str r0, [r6, #8]
    bne .l524_165
.l524_4:
    add r9, r8, #1
    b .l524_0
.l524_145:
    movw r1, :lower16:.l524_107
    cmp r4, r5
    movt r1, :upper16:.l524_107
    movlt r1, r9
    ldrb r1, [r1]
    cmp r1, #0
    beq .l524_126
.l524_148:
    cmp r2, #0
    beq .l524_167
    mov r3, r12
    ldr r2, [sp, #28]
    ldr lr, [sp, #20]
    ldr r7, [sp, #24]
    b .l524_115
.l524_126:
    ldr r2, [sp, #36]
    ldr r7, [sp, #24]
    b .l524_99
.l524_167:
    ldr r2, [sp, #28]
    movw r9, :lower16:.l524_107
    ldr lr, [sp, #20]
    mov r3, r12
    movw r12, #57600
    movt r9, :upper16:.l524_107
    movt r12, #1525
    b .l524_140
.l524_2:
    add sp, sp, #108
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
    .section .rodata
.l524_18:
    .asciz "bBCdegGhHIjklmMnpPrRsStTuUVwWyzZ%"
.l524_19:
    .asciz "cCpPrRtnTuxXyYzZ%"
.l524_36:
    .asciz "%m/%d/%y"
.l524_77:
    .asciz "\n"
.l524_81:
    .asciz "?"
.l524_83:
    .asciz "%H:%M"
.l524_106:
    .asciz "\t"
.l524_107:
    .zero 1
.l524_112:
    .asciz "%"
.l524_113:
    .asciz "%Y-%m-%d"
.l524_116:
    .asciz "%H:%M:%S"
.l524_124:
    .asciz "%I:%M:%S %p"
    .balign 4

strftime:
    push {r4, r5, r6, r7, r8, lr}
    sub sp, sp, #24
    mov r5, #0
    mov r8, r3
    mov r7, r2
    mov r6, r1
    mov r4, r0
    strb r5, [sp, #20]
    str r5, [sp, #16]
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
    add sp, sp, #24
    pop {r4, r5, r6, r7, r8, pc}

asctime_r:
    push {r4, r5, r11, lr}
    sub sp, sp, #24
    mov r2, r0
    mov r0, #1
    str r0, [sp, #16]
    mov r0, #25
    str r0, [sp, #8]
    mov r4, r1
    str r1, [sp, #4]
    movw r1, :lower16:.l526_0
    add r0, sp, #4
    mov r5, #0
    movt r1, :upper16:.l526_0
    mov r3, #0
    strb r5, [sp, #20]
    str r5, [sp, #12]
    bl __lasm_date_text
    ldr r0, [sp, #12]
    mov r1, r4
    cmp r0, #26
    addlo r1, r1, r0
    mov r0, r4
    strb r5, [r1]
    add sp, sp, #24
    pop {r4, r5, r11, pc}
    .section .rodata
.l526_0:
    .asciz "%a %b %e %H:%M:%S %Y\n"
    .balign 4

asctime:
    push {r4, r5, r11, lr}
    sub sp, sp, #24
    mov r2, r0
    mov r0, #1
    str r0, [sp, #16]
    mov r0, #25
    movw r4, :lower16:__lasm_date_line
    movw r1, :lower16:.l527_0
    str r0, [sp, #8]
    add r0, sp, #4
    mov r5, #0
    movt r4, :upper16:__lasm_date_line
    movt r1, :upper16:.l527_0
    mov r3, #0
    strb r5, [sp, #20]
    str r5, [sp, #12]
    str r4, [sp, #4]
    bl __lasm_date_text
    ldr r0, [sp, #12]
    mov r1, r4
    cmp r0, #26
    addlo r1, r1, r0
    mov r0, r4
    strb r5, [r1]
    add sp, sp, #24
    pop {r4, r5, r11, pc}
    .section .rodata
.l527_0:
    .asciz "%a %b %e %H:%M:%S %Y\n"
    .balign 4

ctime_r:
    push {r4, r5, r11, lr}
    sub sp, sp, #64
    mov r4, r1
    mov r5, r0
    bl tzset
    ldr r0, [r5]
    mov r2, sp
    asr r1, r0, #31
    bl __lasm_local
    cmp r0, #0
    beq .l528_0
    mov r0, #1
    movw r1, :lower16:.l528_1
    str r0, [sp, #56]
    mov r0, #25
    str r0, [sp, #48]
    add r0, sp, #44
    mov r5, #0
    movt r1, :upper16:.l528_1
    mov r2, sp
    mov r3, #0
    strb r5, [sp, #60]
    str r5, [sp, #52]
    str r4, [sp, #44]
    bl __lasm_date_text
    ldr r0, [sp, #52]
    mov r1, r4
    cmp r0, #26
    addlo r1, r1, r0
    strb r5, [r1]
    b .l528_2
.l528_0:
    mov r4, #0
.l528_2:
    mov r0, r4
    add sp, sp, #64
    pop {r4, r5, r11, pc}
    .section .rodata
.l528_1:
    .asciz "%a %b %e %H:%M:%S %Y\n"
    .balign 4

ctime:
    movw r1, :lower16:__lasm_date_line
    movt r1, :upper16:__lasm_date_line
    b ctime_r

__gmtime64_r:
    push {r4, lr}
    mov r2, r1
    movw r1, :lower16:.l530_0
    mov r4, #0
    movt r1, :upper16:.l530_0
    str r4, [r2, #36]
    ldm r0, {r0, r3}
    str r1, [r2, #40]
    mov r1, r3
    pop {r4, lr}
    b __lasm_split
    .section .rodata
.l530_0:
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
    movw r1, :lower16:.l532_0
    movt r2, :upper16:__lasm_date
    mov r4, #0
    movt r1, :upper16:.l532_0
    str r4, [r2, #36]
    ldm r0, {r0, r3}
    str r1, [r2, #40]
    mov r1, r3
    pop {r4, lr}
    b __lasm_split
    .section .rodata
.l532_0:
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
    movw r1, :lower16:.l535_0
    mov r2, #0
    movt r1, :upper16:.l535_0
    str r2, [r0, #36]
    str r1, [r0, #40]
    b __lasm_join
    .section .rodata
.l535_0:
    .asciz "GMT"
    .balign 4

__ctime64_r:
    push {r4, r5, r11, lr}
    sub sp, sp, #64
    mov r4, r1
    mov r5, r0
    bl tzset
    ldrd r0, r1, [r5]
    mov r2, sp
    bl __lasm_local
    cmp r0, #0
    beq .l536_0
    mov r0, #1
    movw r1, :lower16:.l536_1
    str r0, [sp, #56]
    mov r0, #25
    str r0, [sp, #48]
    add r0, sp, #44
    mov r5, #0
    movt r1, :upper16:.l536_1
    mov r2, sp
    mov r3, #0
    strb r5, [sp, #60]
    str r5, [sp, #52]
    str r4, [sp, #44]
    bl __lasm_date_text
    ldr r0, [sp, #52]
    mov r1, r4
    cmp r0, #26
    addlo r1, r1, r0
    strb r5, [r1]
    b .l536_2
.l536_0:
    mov r4, #0
.l536_2:
    mov r0, r4
    add sp, sp, #64
    pop {r4, r5, r11, pc}
    .section .rodata
.l536_1:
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
    .zero 256
    .balign 4

__lasm_zone_file:
    .zero 44
    .balign 4

timezone:
    .long 0
    .balign 4

daylight:
    .long 0
    .balign 4

__lasm_offset:
    .long 0
    .balign 4

__lasm_date:
    .zero 44
    .balign 4

__lasm_guess:
    .long 0, 0
    .balign 4

__lasm_date_line:
    .zero 32
    .balign 4

feclearexcept:
    mvn r0, r0
    mvn r1, #31
    orr r0, r0, r1
    vmrs r1, fpscr
    and r0, r1, r0
    vmsr fpscr, r0
    mov r0, #0
    bx lr

fesetexcept:
    and r0, r0, #31
    vmrs r1, fpscr
    orr r0, r1, r0
    vmsr fpscr, r0
    mov r0, #0
    bx lr

feraiseexcept:
    and r0, r0, #31
    vmrs r1, fpscr
    orr r0, r1, r0
    vmsr fpscr, r0
    mov r0, #0
    bx lr

fesetexceptflag:
    vmrs r2, fpscr
    ldr r0, [r0]
    and r1, r1, #31
    bic r2, r2, r1
    and r0, r0, r1
    orr r0, r0, r2
    vmsr fpscr, r0
    mov r0, #0
    bx lr

fegetround:
    vmrs r0, fpscr
    and r0, r0, #12582912
    bx lr

fesetround:
    mov r1, r0
    mov r0, #1
    cmp r1, #12582912
    bhi .l554_0
    bics r2, r1, #12582912
    bxne lr
.l554_1:
    vmrs r0, fpscr
    bic r0, r0, #12582912
    orr r0, r0, r1
    vmsr fpscr, r0
    mov r0, #0
.l554_0:
    bx lr

fegetenv:
    vmrs r1, fpscr
    str r1, [r0]
    mov r0, #0
    bx lr

feholdexcept:
    vmrs r1, fpscr
    str r1, [r0]
    vmrs r0, fpscr
    bic r0, r0, #31
    vmsr fpscr, r0
    mov r0, #0
    bx lr

fesetenv:
    cmn r0, #1
    ldrne r0, [r0]
    moveq r0, #0
    vmsr fpscr, r0
    mov r0, #0
    bx lr

fegetmode:
    vmrs r1, fpscr
    str r1, [r0]
    mov r0, #0
    bx lr

fesetmode:
    cmn r0, #1
    beq .l559_0
    ldr r0, [r0]
    movw r1, #65504
    movt r1, #2047
    and r0, r0, r1
    b .l559_1
.l559_0:
    mov r0, #0
.l559_1:
    vmrs r1, fpscr
    bfc r1, #5, #22
    orr r0, r1, r0
    vmsr fpscr, r0
    mov r0, #0
    bx lr

fegetexcept:
    mov r0, #0
    bx lr

feenableexcept:
    ands r0, r0, #31
    mvnne r0, #0
    bx lr

fedisableexcept:
    mov r0, #0
    bx lr

fetestexcept:
    vmrs r1, fpscr
    and r0, r0, r1
    and r0, r0, #31
    bx lr

fegetexceptflag:
    vmrs r2, fpscr
    and r1, r1, r2
    and r1, r1, #31
    str r1, [r0]
    mov r0, #0
    bx lr

fetestexceptflag:
    ldr r0, [r0]
    and r0, r1, r0
    and r0, r0, #31
    bx lr

feupdateenv:
    cmn r0, #1
    vmrs r1, fpscr
    ldrne r0, [r0]
    moveq r0, #0
    vmsr fpscr, r0
    and r0, r1, #31
    vmrs r1, fpscr
    orr r0, r1, r0
    vmsr fpscr, r0
    mov r0, #0
    bx lr

__lasm_rounding:
    mov r0, #0
    bx lr

__lasm_rounding.rounds:
    vmrs r0, fpscr
    mov r1, #12
    mov r2, #3
    and r0, r1, r0, lsr #20
    movw r1, #12576
    and r0, r2, r1, lsr r0
    bx lr

__lasm_flag:
    bx lr

__lasm_flag.rounds:
    vmrs r1, fpscr
    orr r0, r1, r0
    vmsr fpscr, r0
    bx lr

scalbn:
    cmp r0, #1024
    blt .l571_0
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
    b .l571_1
.l571_0:
    movw r1, #64514
    movt r1, #65535
    cmp r0, r1
    bge .l571_2
    mov r2, #56623104
    mov r3, #0
    vmov d16, r3, r2
    movw r2, #63544
    movt r2, #65535
    cmp r0, r2
    vmul.f64 d0, d0, d16
    bhi .l571_3
    vmul.f64 d0, d0, d16
    cmn r0, #2960
    movw r2, #1938
    addhs r1, r0, r2
    b .l571_1
.l571_2:
    mov r1, r0
    b .l571_1
.l571_3:
    movw r1, #969
    add r1, r0, r1
.l571_1:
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
    blt .l572_0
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
    b .l572_1
.l572_0:
    movw r0, #64514
    movt r0, #65535
    cmp r2, r0
    bge .l572_2
    mov r1, #56623104
    mov r3, #0
    vmov d17, r3, r1
    movw r1, #63544
    movt r1, #65535
    cmp r2, r1
    vmul.f64 d16, d16, d17
    bhi .l572_3
    vmul.f64 d16, d16, d17
    cmn r2, #2960
    movw r1, #1938
    addhs r0, r2, r1
    b .l572_1
.l572_2:
    mov r0, r2
    b .l572_1
.l572_3:
    movw r0, #969
    add r0, r2, r0
.l572_1:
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
.l580_0:
    movw r1, #12288
    mov r0, #0
    movt r1, #16518
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l580_1
    movw r1, #0
    movt r1, #32752
    vmov d0, r0, r1
    bx lr
.l580_1:
    movw r1, #20480
    movt r1, #49287
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    vmovmi d0, r0, r0
    bxmi lr
.l580_2:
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
    bgt .l580_3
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
    ble .l580_4
    vadd.f64 d0, d18, d17
    b scalbn
.l580_4:
    vmov.f64 d19, #-5.000000e-01
    vmul.f64 d19, d18, d19
    vcmp.f64 d16, d19
    vmrs APSR_nzcv, fpscr
    bpl .l580_5
    vsub.f64 d0, d17, d18
.l580_3:
    b scalbn
.l580_5:
    vmov.f64 d0, d17
    b scalbn

__lasm_exp.soft:
    vmov d17, r0, r1
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    bvs .l581_0
    movw r1, #12288
    mov r0, #0
    movt r1, #16518
    vmov d16, r0, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    ble .l581_1
    movw r1, #0
    movt r1, #32752
    vmov d17, r0, r1
    b .l581_0
.l581_1:
    movw r1, #20480
    movt r1, #49287
    vmov d16, r0, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bpl .l581_2
    vmov d17, r0, r0
.l581_0:
    vmov r0, r1, d17
    bx lr
.l581_2:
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
    bgt .l581_3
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
    ble .l581_4
    vadd.f64 d17, d19, d18
    b .l581_3
.l581_4:
    vmov.f64 d17, #-5.000000e-01
    vmul.f64 d17, d19, d17
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l581_5
    vsub.f64 d17, d18, d19
    b .l581_3
.l581_5:
    vmov.f64 d17, d18
.l581_3:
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
    ble .l584_0
    vmov d1, r0, r0
.l584_1:
    vpop {d8}
    pop {r11, lr}
    b __lasm_exp
.l584_0:
    vrintm.f64 d16, d0
    vcmp.f64 d16, d0
    vmrs APSR_nzcv, fpscr
    bne .l584_2
    vcvt.s32.f64 s2, d0
    vmov.f64 d0, #1.000000e+00
    b .l584_3
.l584_2:
    vmov.f64 d16, #5.000000e-01
    movw r1, #57344
    movt r1, #49295
    vadd.f64 d16, d0, d16
    vmov d17, r0, r1
    vrintm.f64 d8, d16
    vcmp.f64 d8, d17
    vmrs APSR_nzcv, fpscr
    ble .l584_4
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
.l584_3:
    vmov r0, s2
    vpop {d8}
    pop {r11, lr}
    b scalbn
.l584_4:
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
    b .l584_1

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
    ble .l585_0
    mov r2, #0
.l585_1:
    vpop {d8}
    pop {r11, lr}
    b __lasm_exp
.l585_0:
    vrintm.f64 d17, d16
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bne .l585_2
    vmov.f64 d17, #1.000000e+00
    vmov r0, r1, d17
    vcvt.s32.f64 s0, d16
    b .l585_3
.l585_2:
    vmov.f64 d17, #5.000000e-01
    movw r1, #57344
    movt r1, #49295
    mov r0, #0
    vadd.f64 d17, d16, d17
    vmov d18, r0, r1
    vrintm.f64 d8, d17
    vcmp.f64 d8, d18
    vmrs APSR_nzcv, fpscr
    ble .l585_4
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
.l585_3:
    vmov r2, s0
    vpop {d8}
    pop {r11, lr}
    b scalbn
.l585_4:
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
    b .l585_1

exp10:
    movw r1, #0
    mov r0, #0
    movt r1, #16505
    vabs.f64 d17, d0
    vmov d16, r0, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    ble .l586_0
    vmov.f64 d16, #3.000000e+00
    vmul.f64 d0, d0, d16
    vmov d1, r0, r0
    b __lasm_exp
.l586_0:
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
    ble .l587_0
    vmov.f64 d17, #3.000000e+00
    mov r3, #0
    vmul.f64 d16, d16, d17
    vmov r0, r1, d16
    b __lasm_exp
.l587_0:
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
    beq .l590_0
    bvs .l590_0
    b .l590_1
.l590_1:
    movw r1, #0
    mov r0, #0
    movt r1, #15504
    vabs.f64 d16, d0
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bxmi lr
.l590_2:
    movw r1, #10240
    movt r1, #16518
    vmov d17, r0, r1
    vcmp.f64 d0, d17
    vmrs APSR_nzcv, fpscr
    ble .l590_3
    vmov d1, r0, r0
    b __lasm_exp
.l590_3:
    movw r0, #0
    mov r1, #0
    movt r0, #49220
    vmov d17, r1, r0
    vcmp.f64 d0, d17
    vmrs APSR_nzcv, fpscr
    bpl .l590_4
    vmov.f64 d0, #-1.000000e+00
    bx lr
.l590_4:
    movw r0, #7759
    movw r1, #55470
    movt r0, #16246
    movt r1, #30303
    vmov d17, r1, r0
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l590_5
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
.l590_5:
    push {r11, lr}
    bl __lasm_expm1
    pop {r11, lr}
.l590_0:
    bx lr

expm1.soft:
    vmov d16, r0, r1
    vcmp.f64 d16, #0
    vmrs APSR_nzcv, fpscr
    beq .l591_0
    bvs .l591_0
    b .l591_1
.l591_1:
    movw r3, #0
    mov r2, r0
    movt r3, #15504
    mov r0, #0
    vmov d18, r0, r3
    vabs.f64 d17, d16
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l591_2
.l591_0:
    vmov r0, r1, d16
    bx lr
.l591_2:
    movw r3, #10240
    movt r3, #16518
    vmov d18, r0, r3
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    ble .l591_3
    mov r0, r2
    mov r2, #0
    mov r3, #0
    b __lasm_exp
.l591_3:
    movw r0, #0
    mov r3, #0
    movt r0, #49220
    vmov d18, r3, r0
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bpl .l591_4
    vmov.f64 d16, #-1.000000e+00
    b .l591_0
.l591_4:
    movw r0, #7759
    movw r3, #55470
    movt r0, #16246
    movt r3, #30303
    vmov d18, r3, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l591_5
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
    b .l591_0
.l591_5:
    push {r11, lr}
    sub sp, sp, #16
    mov r0, sp
    mov r3, r1
    bl __lasm_expm1
    vldr d16, [sp]
    add sp, sp, #16
    pop {r11, lr}
    b .l591_0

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
    beq .l594_0
    vmov d1, r12, r12
    bl __lasm_log
    pop {r11, pc}
.l594_0:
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
    beq .l595_0
    add r0, sp, #8
    mov r3, r1
    str r12, [sp]
    str r12, [sp, #4]
    bl __lasm_log
    vldr d16, [sp, #8]
    b .l595_1
.l595_0:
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
.l595_1:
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
    beq .l596_0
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
.l596_0:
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
    beq .l597_0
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
    b .l597_1
.l597_0:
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
.l597_1:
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
    beq .l598_0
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
.l598_0:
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
    beq .l599_0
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
    b .l599_1
.l599_0:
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
.l599_1:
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
    beq .l600_0
    bvs .l600_0
    b .l600_1
.l600_1:
    movw r1, #0
    vabs.f64 d16, d0
    movt r1, #15504
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bxmi lr
.l600_2:
    vmov.f64 d17, #-1.000000e+00
    vcmp.f64 d0, d17
    vmrs APSR_nzcv, fpscr
    bls .l600_3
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
.l600_0:
    bx lr
.l600_3:
    vcmp.f64 d0, d17
    movw r0, :lower16:.l600_4
    movt r0, :upper16:.l600_4
    vmrs APSR_nzcv, fpscr
    addeq r0, r0, #8
    vldr d0, [r0]
    bx lr
    .section .rodata
    .balign 8
.l600_4:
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
    beq .l601_0
    bvs .l601_0
    b .l601_1
.l601_1:
    bfc r1, #31, #1
    vmov d17, r0, r1
    movw r0, #0
    movt r0, #15504
    vmov d18, r2, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bmi .l601_0
    vmov.f64 d17, #-1.000000e+00
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bls .l601_2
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
    b .l601_0
.l601_2:
    vcmp.f64 d16, d17
    movw r0, :lower16:.l601_3
    movt r0, :upper16:.l601_3
    vmrs APSR_nzcv, fpscr
    addeq r0, r0, #8
    vldr d16, [r0]
.l601_0:
    vmov r0, r1, d16
    bx lr
    .section .rodata
    .balign 8
.l601_3:
    .long 0, 2146959360, 0, 4293918720
    .balign 4

pow:
    vmov.f64 d16, #1.000000e+00
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    beq .l602_0
    push {r4, r5, r6, lr}
    vpush {d8, d9, d10}
    vcmp.f64 d1, #0
    vmov.f64 d9, d1
    vmrs APSR_nzcv, fpscr
    beq .l602_1
    vcmp.f64 d0, d9
    vmov.f64 d8, d0
    vmrs APSR_nzcv, fpscr
    bvs .l602_2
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
    bpl .l602_3
    cmp r5, #0
    beq .l602_3
    vmov r0, r1, d9
    bl __aeabi_d2lz
    and r4, r0, #1
.l602_3:
    movw r0, #0
    vabs.f64 d0, d8
    movt r0, #32752
    vmov d16, r6, r0
    vcmp.f64 d10, d16
    vmrs APSR_nzcv, fpscr
    bne .l602_4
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
    b .l602_5
.l602_4:
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    beq .l602_6
    mov r1, #0
    vmov d16, r1, r0
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    beq .l602_6
    vmov d16, r1, r1
    mov r2, #0
    eor r3, r5, #1
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    movwmi r2, #1
    tst r2, r3
    bne .l602_7
    vmov.f64 d16, #1.000000e+00
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    beq .l602_8
    mov r2, #1140850688
    vmov d16, r1, r2
    vcmp.f64 d10, d16
    vmrs APSR_nzcv, fpscr
    ble .l602_9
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
    b .l602_8
.l602_6:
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
.l602_5:
    vseleq.f64 d16, d16, d17
.l602_1:
    vpop {d8, d9, d10}
    pop {r4, r5, r6, lr}
.l602_0:
    vmov.f64 d0, d16
    bx lr
.l602_7:
    movw r0, #0
    movt r0, #32760
    vmov d16, r1, r0
    b .l602_1
.l602_9:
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
.l602_8:
    vneg.f64 d17, d16
    cmp r4, #0
    vcmp.f64 d8, #0
    vseleq.f64 d17, d16, d17
    vmrs APSR_nzcv, fpscr
    vmovmi.f64 d16, d17
    b .l602_1
.l602_2:
    vadd.f64 d16, d8, d9
    b .l602_1

pow.soft:
    push {r4, r5, r6, r7, r11, lr}
    vpush {d8, d9, d10}
    sub sp, sp, #24
    vmov.f64 d17, #1.000000e+00
    vmov d8, r0, r1
    vcmp.f64 d8, d17
    vmrs APSR_nzcv, fpscr
    beq .l603_0
    vmov d9, r2, r3
    vcmp.f64 d9, #0
    vmrs APSR_nzcv, fpscr
    beq .l603_0
    vcmp.f64 d8, d9
    vmrs APSR_nzcv, fpscr
    bvs .l603_1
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
    bpl .l603_2
    cmp r6, #0
    beq .l603_2
    mov r0, r2
    mov r1, r3
    bl __aeabi_d2lz
    and r5, r0, #1
.l603_2:
    movw r0, #0
    vabs.f64 d16, d8
    movt r0, #32752
    vmov d17, r7, r0
    vcmp.f64 d10, d17
    vmrs APSR_nzcv, fpscr
    bne .l603_3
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
    b .l603_0
.l603_3:
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    beq .l603_4
    mov r1, #0
    vmov d17, r1, r0
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    beq .l603_4
    vmov d17, r1, r1
    mov r2, #0
    eor r3, r6, #1
    vcmp.f64 d8, d17
    vmrs APSR_nzcv, fpscr
    movwmi r2, #1
    tst r2, r3
    bne .l603_5
    vmov.f64 d17, #1.000000e+00
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    beq .l603_6
    mov r1, #1140850688
    mov r4, #0
    vmov d17, r4, r1
    vcmp.f64 d10, d17
    vmrs APSR_nzcv, fpscr
    ble .l603_7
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
    b .l603_6
.l603_4:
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
    b .l603_0
.l603_5:
    movw r0, #0
    movt r0, #32760
    vmov d17, r1, r0
    b .l603_0
.l603_7:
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
.l603_6:
    vneg.f64 d16, d17
    cmp r5, #0
    vcmp.f64 d8, #0
    vseleq.f64 d16, d17, d16
    vmrs APSR_nzcv, fpscr
    vmovmi.f64 d17, d16
.l603_0:
    vmov r0, r1, d17
    add sp, sp, #24
    vpop {d8, d9, d10}
    pop {r4, r5, r6, r7, r11, pc}
.l603_1:
    vadd.f64 d17, d8, d9
    b .l603_0

cbrt:
    push {r11, lr}
    vpush {d8}
    vcmp.f64 d0, #0
    vmov.f64 d8, d0
    vmrs APSR_nzcv, fpscr
    beq .l604_0
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    vabs.f64 d0, d8
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bpl .l604_0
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
    b .l604_1
.l604_0:
    vmov.f64 d0, d8
.l604_1:
    vpop {d8}
    pop {r11, pc}

cbrt.soft:
    push {r4, lr}
    sub sp, sp, #24
    vmov d16, r0, r1
    mov r4, r1
    vcmp.f64 d16, #0
    vmrs APSR_nzcv, fpscr
    beq .l605_0
    movw r2, #0
    mov r1, #0
    movt r2, #32752
    vabs.f64 d16, d16
    vmov d17, r1, r2
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l605_0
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
    b .l605_1
.l605_0:
    mov r1, r4
.l605_1:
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
    bpl .l608_0
    movw r2, #0
    movt r2, #15920
    vmov d16, r1, r2
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bmi .l608_0
    movw r1, #31457
    movw r2, #5243
    movt r1, #16276
    movt r2, #18350
    vmov d16, r2, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bpl .l608_1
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
.l608_0:
    vmov.f64 d0, d8
    b .l608_2
.l608_1:
    movw r1, #0
    mov r4, #0
    movt r1, #16452
    vmov d16, r4, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l608_3
    movw r1, #14336
    movt r1, #16518
    vmov d16, r4, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l608_4
    vmov d0, r4, r0
    b .l608_5
.l608_3:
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
    b .l608_6
.l608_4:
    bl __lasm_half_exp
.l608_5:
    vmov r0, r1, d8
    vmov r0, r2, d0
.l608_6:
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d0, r0, r2
.l608_2:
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
    bpl .l609_0
    movw r5, #0
    movt r5, #15920
    vmov d18, r1, r5
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bmi .l609_0
    movw r1, #31457
    movw r5, #5243
    movt r1, #16276
    movt r5, #18350
    vmov d18, r5, r1
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l609_1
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
.l609_0:
    vmov r0, r1, d16
    b .l609_2
.l609_1:
    movw r1, #0
    mov r5, #0
    movt r1, #16452
    vmov d16, r5, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    ble .l609_3
    movw r1, #14336
    movt r1, #16518
    vmov d16, r5, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    ble .l609_4
    vmov d16, r5, r0
    b .l609_5
.l609_3:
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
    b .l609_5
.l609_4:
    mov r0, r2
    mov r1, r3
    bl __lasm_half_exp
    vmov d16, r0, r1
.l609_5:
    vmov r0, r1, d16
    lsr r2, r4, #31
    bfi r1, r2, #31, #1
.l609_2:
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
.l610_0:
    movw r2, #0
    movt r2, #16452
    vmov d16, r1, r2
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l610_1
    movw r2, #14336
    movt r2, #16518
    vmov d16, r1, r2
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    vmovgt d0, r1, r0
    bxgt lr
.l610_2:
    b __lasm_half_exp
.l610_1:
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
    bpl .l611_0
    movw r2, #0
    movt r2, #16452
    vmov d16, r3, r2
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    ble .l611_1
    movw r2, #14336
    movt r2, #16518
    vmov d16, r3, r2
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    ble .l611_2
    vmov d17, r3, r12
    b .l611_0
.l611_1:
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
.l611_0:
    vmov r0, r1, d17
    bx lr
.l611_2:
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
    bpl .l612_0
    movw r1, #0
    movt r1, #15920
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l612_1
.l612_2:
    vmov.f64 d0, d8
    b .l612_3
.l612_0:
    vcmp.f64 d8, d8
    vmrs APSR_nzcv, fpscr
    bvc .l612_4
    b .l612_2
.l612_1:
    vmov.f64 d17, #2.200000e+01
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    ble .l612_5
.l612_4:
    vmov.f64 d16, #1.000000e+00
.l612_6:
    vmov r0, r1, d8
    vmov r0, r2, d16
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d0, r0, r2
.l612_3:
    vpop {d8}
    pop {r11, pc}
.l612_5:
    movw r0, #31457
    movw r1, #5243
    movt r0, #16260
    movt r1, #18350
    vmov d17, r1, r0
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l612_7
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
    b .l612_2
.l612_7:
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
    b .l612_6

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
    bpl .l613_0
    movw r0, #0
    movt r0, #15920
    vmov d18, r1, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l613_1
.l613_2:
    vmov r0, r1, d16
    b .l613_3
.l613_0:
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    bvc .l613_4
    b .l613_2
.l613_1:
    vmov.f64 d18, #2.200000e+01
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    ble .l613_5
.l613_4:
    vmov.f64 d16, #1.000000e+00
.l613_6:
    vmov r0, r1, d16
    lsr r2, r4, #31
    bfi r1, r2, #31, #1
.l613_3:
    add sp, sp, #16
    pop {r4, pc}
.l613_5:
    movw r0, #31457
    movw r1, #5243
    movt r0, #16260
    movt r1, #18350
    vmov d18, r1, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l613_7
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
    b .l613_2
.l613_7:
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
    b .l613_6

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
    bpl .l614_0
    movw r1, #0
    movt r1, #15920
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bmi .l614_0
    movw r1, #0
    movt r1, #16816
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l614_1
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
    b .l614_2
.l614_1:
    vmul.f64 d16, d8, d8
    movw r0, #31457
    movw r1, #5243
    movt r0, #16260
    movt r1, #18350
    vmov d17, r1, r0
    vcmp.f64 d0, d17
    vmrs APSR_nzcv, fpscr
    bpl .l614_3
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
.l614_0:
    vmov.f64 d0, d8
    b .l614_4
.l614_3:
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
    beq .l614_5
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
.l614_5:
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
.l614_2:
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d0, r0, r2
.l614_4:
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
    bpl .l615_0
    movw r1, #0
    movt r1, #15920
    vmov d18, r0, r1
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bmi .l615_0
    movw r1, #0
    movt r1, #16816
    vmov d18, r0, r1
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    ble .l615_1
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
    b .l615_2
.l615_1:
    vmul.f64 d18, d17, d17
    movw r0, #31457
    movw r1, #5243
    movt r0, #16260
    movt r1, #18350
    vmov d19, r1, r0
    vcmp.f64 d16, d19
    vmrs APSR_nzcv, fpscr
    bpl .l615_3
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
.l615_0:
    vmov r0, r1, d17
    b .l615_4
.l615_3:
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
    beq .l615_5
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
.l615_5:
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
.l615_2:
    lsr r2, r4, #31
    bfi r1, r2, #31, #1
.l615_4:
    add sp, sp, #40
    pop {r4, pc}

acosh:
    vmov.f64 d17, #1.000000e+00
    vcmp.f64 d0, d17
    vmrs APSR_nzcv, fpscr
    bge .l616_0
    vcmp.f64 d0, d0
    movw r0, #0
    movt r0, #32760
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov d16, r1, r0
    vselvs.f64 d16, d0, d16
    b .l616_1
.l616_0:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    beq .l616_1
    push {r11, lr}
    movw r1, #0
    movt r1, #16816
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l616_2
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
    b .l616_3
.l616_2:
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
    beq .l616_4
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
.l616_4:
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
.l616_3:
    pop {r11, lr}
.l616_1:
    vmov.f64 d0, d16
    bx lr

acosh.soft:
    vmov.f64 d16, #1.000000e+00
    vmov d18, r0, r1
    vcmp.f64 d18, d16
    vmrs APSR_nzcv, fpscr
    bge .l617_0
    vcmp.f64 d18, d18
    movw r0, #0
    movt r0, #32760
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov d16, r1, r0
    vselvs.f64 d17, d18, d16
    b .l617_1
.l617_0:
    movw r3, #0
    mov r2, r0
    movt r3, #32752
    mov r0, #0
    vmov d17, r0, r3
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    beq .l617_1
    push {r11, lr}
    sub sp, sp, #40
    movw r3, #0
    movt r3, #16816
    vmov d17, r0, r3
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    ble .l617_2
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
    b .l617_3
.l617_2:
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
    beq .l617_4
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
.l617_4:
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
.l617_3:
    add sp, sp, #40
    pop {r11, lr}
.l617_1:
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
    bpl .l618_0
    movw r0, #0
    mov r1, #0
    movt r0, #15920
    vmov d18, r1, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bmi .l618_1
    movw r0, #31457
    movw r1, #5243
    movt r0, #16260
    movt r1, #18350
    vmov d18, r1, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l618_2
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
    b .l618_1
.l618_0:
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bne .l618_3
    vmov r0, r1, d8
    lsr r0, r1, #31
    movw r1, #0
    movt r1, #32752
    bfi r1, r0, #31, #1
    mov r0, #0
    vmov d0, r0, r1
    b .l618_4
.l618_3:
    vcmp.f64 d8, d8
    movw r0, #0
    movt r0, #32760
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov d16, r1, r0
    vselvs.f64 d8, d8, d16
.l618_1:
    vmov.f64 d0, d8
.l618_4:
    vpop {d8}
    pop {r11, pc}
.l618_2:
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
    b .l618_4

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
    bpl .l619_0
    movw r0, #0
    mov r1, #0
    movt r0, #15920
    vmov d19, r1, r0
    vcmp.f64 d18, d19
    vmrs APSR_nzcv, fpscr
    bmi .l619_1
    movw r0, #31457
    movw r1, #5243
    movt r0, #16260
    movt r1, #18350
    vmov d19, r1, r0
    vcmp.f64 d18, d19
    vmrs APSR_nzcv, fpscr
    bpl .l619_2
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
    b .l619_1
.l619_0:
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    bne .l619_3
    movw r1, #0
    lsr r0, r4, #31
    movt r1, #32752
    bfi r1, r0, #31, #1
    mov r0, #0
    b .l619_4
.l619_3:
    vcmp.f64 d16, d16
    movw r0, #0
    movt r0, #32760
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov d17, r1, r0
    vselvs.f64 d16, d16, d17
.l619_1:
    vmov r0, r1, d16
.l619_4:
    add sp, sp, #24
    pop {r4, pc}
.l619_2:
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
    b .l619_4

__lasm_quarters:
    movw r1, #8699
    movw r12, #11544
    movt r1, #16361
    movt r12, #21572
    vmov d17, r12, r1
    vabs.f64 d16, d0
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bls .l620_0
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #84
    movw r1, #0
    mov r4, #0
    movt r1, #16688
    vmov d17, r4, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l620_1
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
    b .l620_2
.l620_0:
    mov r1, #0
    vstr d0, [r0]
    str r1, [r0, #8]
    str r1, [r0, #12]
    b .l620_3
.l620_1:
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
.l620_4:
    add r3, r9, r4
    mov r2, #0
    cmp r3, #37
    ldrls r2, [r6, r4, lsl #2]
    str r2, [r11, r4, lsl #2]
    add r4, r4, #1
    cmp r4, #7
    bne .l620_4
    add r10, sp, #20
    mov r2, #0
    mov r7, #0
    mov r3, #0
.l620_5:
    sub r6, r11, r7, lsl #2
    ldr r4, [r6, #24]
    mov r6, r2
    umlal r3, r6, r5, r4
    sub r4, r10, r7, lsl #2
    add r7, r7, #1
    cmp r7, #7
    str r3, [r4, #32]
    mov r3, r6
    bne .l620_5
    orr r3, r8, #1048576
    str r6, [sp, #24]
    mov r5, #0
    mov r6, #0
    mov r7, #0
.l620_6:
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
    bne .l620_6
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
.l620_7:
    cmp r3, #8
    bgt .l620_8
    add r1, r5, r4
    mov r7, #0
    cmp r3, #8
    ldr r6, [r1, #-4]
    beq .l620_9
    ldr r1, [r5, r4]
    b .l620_10
.l620_8:
    mov r7, #0
    mov r6, #0
.l620_9:
    mov r1, #0
.l620_10:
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
    bne .l620_7
    ldm sp, {r2, r3}
    cmn r3, #1
    ble .l620_11
    mov r1, r3
    b .l620_12
.l620_11:
    add r1, lr, #4
    mov r7, #0
.l620_13:
    ldr r6, [r1, r7, lsl #2]
    mvn r6, r6
    str r6, [r1, r7, lsl #2]
    add r7, r7, #1
    cmp r7, #4
    bne .l620_13
    ldr r1, [sp, #4]
    add r2, r2, #1
.l620_12:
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
.l620_2:
    add sp, sp, #84
    pop {r4, r5, r6, r7, r8, r9, r10, r11, lr}
.l620_3:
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
    bls .l621_0
    push {r4, r5, r6, r7, r8, r9, r10, lr}
    sub sp, sp, #84
    movw r3, #0
    mov r5, #0
    movt r3, #16688
    vmov d18, r5, r3
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l621_1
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
    b .l621_2
.l621_0:
    mov r0, #0
    vstr d16, [r2]
    str r0, [r2, #8]
    str r0, [r2, #12]
    bx lr
.l621_1:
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
.l621_3:
    add r7, r8, r5
    mov r3, #0
    cmp r7, #37
    ldrls r3, [r6, r5, lsl #2]
    str r3, [r10, r5, lsl #2]
    add r5, r5, #1
    cmp r5, #7
    bne .l621_3
    add r9, sp, #20
    mov r5, #0
    mov r7, #0
    mov r3, #0
.l621_4:
    sub r6, r10, r7, lsl #2
    ldr r4, [r6, #24]
    mov r6, r5
    umlal r3, r6, r0, r4
    sub r4, r9, r7, lsl #2
    add r7, r7, #1
    cmp r7, #7
    str r3, [r4, #32]
    mov r3, r6
    bne .l621_4
    orr r0, r1, #1048576
    str r6, [sp, #24]
    mov r1, #0
    mov r6, #0
    mov r7, #0
.l621_5:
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
    bne .l621_5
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
.l621_6:
    cmp r1, #8
    bgt .l621_7
    add r3, r5, r4
    mov r7, #0
    cmp r1, #8
    ldr r6, [r3, #-4]
    beq .l621_8
    ldr r3, [r5, r4]
    b .l621_9
.l621_7:
    mov r7, #0
    mov r6, #0
.l621_8:
    mov r3, #0
.l621_9:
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
    bne .l621_6
    ldm sp, {r0, r1}
    cmn r1, #1
    ble .l621_10
    mov r3, r1
    b .l621_11
.l621_10:
    add r3, lr, #4
    mov r7, #0
.l621_12:
    ldr r6, [r3, r7, lsl #2]
    mvn r6, r6
    str r6, [r3, r7, lsl #2]
    add r7, r7, #1
    cmp r7, #4
    bne .l621_12
    ldr r3, [sp, #4]
    add r0, r0, #1
.l621_11:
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
.l621_2:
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
    bpl .l626_0
    mov r1, #1044381696
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bxmi lr
.l626_1:
    push {r4, lr}
    sub sp, sp, #16
    mov r0, sp
    bl __lasm_quarters
    vldmia sp, {d0, d1}
    mov r4, r0
    tst r0, #1
    bne .l626_2
    bl __lasm_sin
    b .l626_3
.l626_0:
    vcmp.f64 d0, d0
    movw r1, #0
    movt r1, #32760
    vmrs APSR_nzcv, fpscr
    vmov d16, r0, r1
    vselvs.f64 d0, d0, d16
    bx lr
.l626_2:
    bl __lasm_cos
.l626_3:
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
    bpl .l627_0
    mov r3, #1044381696
    vmov d18, r2, r3
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bmi .l627_1
    push {r4, lr}
    sub sp, sp, #16
    mov r2, sp
    bl __lasm_quarters
    mov r4, r0
    ldm sp, {r0, r1, r2, r3}
    tst r4, #1
    bne .l627_2
    bl __lasm_sin
    b .l627_3
.l627_0:
    vcmp.f64 d16, d16
    movw r0, #0
    movt r0, #32760
    vmrs APSR_nzcv, fpscr
    vmov d17, r2, r0
    vselvs.f64 d16, d16, d17
    b .l627_1
.l627_2:
    bl __lasm_cos
.l627_3:
    vmov d17, r0, r1
    cmp r4, #2
    vneg.f64 d16, d17
    vmovlo.f64 d16, d17
    add sp, sp, #16
    pop {r4, lr}
.l627_1:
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
    bpl .l628_0
    push {r4, lr}
    sub sp, sp, #16
    mov r0, sp
    bl __lasm_quarters
    vldmia sp, {d0, d1}
    add r4, r0, #1
    tst r0, #1
    bne .l628_1
    bl __lasm_cos
    b .l628_2
.l628_0:
    vcmp.f64 d0, d0
    movw r1, #0
    movt r1, #32760
    vmrs APSR_nzcv, fpscr
    vmov d16, r0, r1
    vselvs.f64 d0, d0, d16
    bx lr
.l628_1:
    bl __lasm_sin
.l628_2:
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
    bpl .l629_0
    push {r4, lr}
    sub sp, sp, #16
    mov r2, sp
    bl __lasm_quarters
    mov r12, r0
    ldm sp, {r0, r1, r2, r3}
    add r4, r12, #1
    tst r12, #1
    bne .l629_1
    bl __lasm_cos
    b .l629_2
.l629_0:
    vcmp.f64 d16, d16
    movw r0, #0
    movt r0, #32760
    vmrs APSR_nzcv, fpscr
    vmov d17, r2, r0
    vselvs.f64 d16, d16, d17
    b .l629_3
.l629_1:
    bl __lasm_sin
.l629_2:
    vmov d16, r0, r1
    tst r4, #2
    vneg.f64 d17, d16
    vseleq.f64 d16, d16, d17
    add sp, sp, #16
    pop {r4, lr}
.l629_3:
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
    bpl .l630_0
    vmov.f64 d0, d8
    mov r0, sp
    bl __lasm_quarters
    mov r6, r0
    mov r0, #1044381696
    vmov d16, r7, r0
    vldr d9, [sp]
    vcmp.f64 d10, d16
    vmrs APSR_nzcv, fpscr
    bpl .l630_1
    vldr d10, [sp, #8]
    b .l630_2
.l630_0:
    vcmp.f64 d8, d8
    movw r0, #0
    movt r0, #32760
    vmrs APSR_nzcv, fpscr
    vmov d16, r7, r0
    vselvs.f64 d16, d8, d16
    vstr d16, [r4]
    vstr d16, [r5]
    b .l630_3
.l630_1:
    vldr d10, [sp, #8]
    vmov.f64 d0, d9
    vmov.f64 d1, d10
    bl __lasm_sin
    vmov.f64 d8, d0
.l630_2:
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
.l630_3:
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
    bpl .l631_0
    mov r2, sp
    bl __lasm_quarters
    mov r6, r0
    mov r0, #1044381696
    vmov d16, r4, r0
    ldm sp, {r7, r10}
    vcmp.f64 d9, d16
    vmrs APSR_nzcv, fpscr
    bpl .l631_1
    ldr r5, [sp, #8]
    ldr r4, [sp, #12]
    b .l631_2
.l631_0:
    vcmp.f64 d8, d8
    movw r0, #0
    movt r0, #32760
    vmrs APSR_nzcv, fpscr
    vmov d16, r4, r0
    vselvs.f64 d16, d8, d16
    vstr d16, [r8]
    vstr d16, [r9]
    b .l631_3
.l631_1:
    ldr r5, [sp, #8]
    mov r0, r7
    ldr r4, [sp, #12]
    mov r1, r10
    mov r2, r5
    mov r3, r4
    bl __lasm_sin
    vmov d8, r0, r1
.l631_2:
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
.l631_3:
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
    bpl .l632_0
    mov r1, #1044381696
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bxmi lr
.l632_1:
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
    bne .l632_2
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
.l632_0:
    vcmp.f64 d0, d0
    movw r1, #0
    movt r1, #32760
    vmrs APSR_nzcv, fpscr
    vmov d16, r0, r1
    vselvs.f64 d0, d0, d16
    bx lr
.l632_2:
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
    bpl .l633_0
    mov r3, #1044381696
    vmov d18, r2, r3
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bmi .l633_1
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
    bne .l633_2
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
    b .l633_1
.l633_0:
    vcmp.f64 d16, d16
    movw r0, #0
    movt r0, #32760
    vmrs APSR_nzcv, fpscr
    vmov d17, r2, r0
    vselvs.f64 d16, d16, d17
.l633_1:
    vmov r0, r1, d16
    bx lr
.l633_2:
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
    b .l633_1

__lasm_atan:
    vmov.f64 d17, #1.000000e+00
    movw r1, #0
    movt r1, #16800
    vcmp.f64 d0, d17
    vmrs APSR_nzcv, fpscr
    ble .l634_0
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
    b .l634_1
.l634_0:
    vmov.f64 d16, d0
.l634_1:
    vmov.f64 d18, #1.600000e+01
    vmov.f64 d19, #5.000000e-01
    vmla.f64 d19, d16, d18
    vcvt.s32.f64 s4, d19
    vmov r0, s4
    cmp r0, #0
    beq .l634_2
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
.l634_2:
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
    ble .l634_3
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
.l634_3:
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
    ble .l635_0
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
    b .l635_1
.l635_0:
    vmov.f64 d19, d17
.l635_1:
    vmov.f64 d20, #1.600000e+01
    vmov.f64 d21, #5.000000e-01
    vmla.f64 d21, d19, d20
    vcvt.s32.f64 s0, d21
    vmov lr, s0
    cmp lr, #0
    beq .l635_2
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
.l635_2:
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
.l635_3:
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
    bvs .l636_0
    mov r1, #1044381696
    mov r0, #0
    vmov d16, r0, r1
    vabs.f64 d0, d8
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bmi .l636_0
    movw r1, #0
    movt r1, #17328
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l636_1
    vmov r0, r1, d8
    lsr r0, r1, #31
    movw r1, #8699
    movt r1, #16377
    bfi r1, r0, #31, #1
    movw r0, #11544
    movt r0, #21572
    vmov d0, r0, r1
    b .l636_2
.l636_0:
    vmov.f64 d0, d8
    b .l636_2
.l636_1:
    vmov d1, r0, r0
    bl __lasm_atan
    vmov r0, r1, d8
    vmov r0, r2, d0
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d0, r0, r2
.l636_2:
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
    bvs .l637_0
    mov r3, r4
    mov r1, #1044381696
    bfc r3, #31, #1
    mov r0, #0
    vmov d17, r0, r1
    vmov d16, r2, r3
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bmi .l637_0
    movw r1, #0
    movt r1, #17328
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    ble .l637_1
    movw r1, #8699
    lsr r0, r4, #31
    movt r1, #16377
    bfi r1, r0, #31, #1
    movw r0, #11544
    movt r0, #21572
    b .l637_2
.l637_0:
    mov r0, r2
    mov r1, r4
    b .l637_2
.l637_1:
    str r0, [sp]
    str r0, [sp, #4]
    add r0, sp, #8
    bl __lasm_atan
    ldr r1, [sp, #12]
    lsr r2, r4, #31
    ldr r0, [sp, #8]
    bfi r1, r2, #31, #1
.l637_2:
    add sp, sp, #24
    pop {r4, pc}

atan2:
    push {r4, r5, r6, lr}
    vpush {d8}
    vcmp.f64 d1, d0
    vmov.f64 d8, d0
    vmrs APSR_nzcv, fpscr
    bvs .l638_0
    vmov r0, r4, d1
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    bne .l638_1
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
    b .l638_2
.l638_1:
    vcmp.f64 d1, #0
    vmrs APSR_nzcv, fpscr
    bne .l638_3
    vmov r0, r1, d8
    lsr r0, r1, #31
    movw r1, #8699
    movt r1, #16377
.l638_4:
    bfi r1, r0, #31, #1
    movw r0, #11544
    movt r0, #21572
    vmov d0, r0, r1
    b .l638_2
.l638_3:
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
    bne .l638_5
    vcmp.f64 d16, d18
    movw r1, :lower16:.l638_6
    movt r1, :upper16:.l638_6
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
    b .l638_7
.l638_5:
    movw r0, #0
    mov r1, #0
    movt r0, #24368
    vmov d18, r1, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    vcmple.f64 d16, d18
    vmrsle APSR_nzcv, fpscr
    ble .l638_8
    movw r0, #0
    movt r0, #6768
    b .l638_9
.l638_8:
    movw r2, #0
    movt r2, #9968
    vmov d18, r1, r2
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    vcmppl.f64 d16, d18
    vmrspl APSR_nzcv, fpscr
    bpl .l638_10
.l638_9:
    vmov d18, r1, r0
    vmul.f64 d16, d16, d18
    vmul.f64 d17, d17, d18
.l638_10:
    movw r1, #0
    mov r0, #0
    movt r1, #15408
    vmov d18, r0, r1
    vmul.f64 d18, d16, d18
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l638_11
    cmn r4, #1
    ble .l638_12
    vdiv.f64 d0, d8, d1
    b .l638_2
.l638_11:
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
    ble .l638_13
    movw r0, #8699
    movw r1, #42534
    movt r0, #16377
    movt r1, #15505
    vmov d1, r5, r1
    vmov d0, r6, r0
    b .l638_14
.l638_13:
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
.l638_14:
    cmn r4, #1
    bgt .l638_15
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
.l638_15:
    vmov r0, r1, d8
    vmov r0, r2, d0
.l638_7:
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d0, r0, r2
.l638_2:
    vpop {d8}
    pop {r4, r5, r6, pc}
.l638_12:
    vmov r0, r1, d8
    lsr r0, r1, #31
    movw r1, #8699
    movt r1, #16393
    b .l638_4
.l638_0:
    vadd.f64 d0, d8, d1
    b .l638_2
    .section .rodata
    .balign 8
.l638_6:
    .long 1413754136, 1072243195, 1413754136, 1073291771
    .balign 4

atan2.soft:
    push {r4, r5, r11, lr}
    sub sp, sp, #24
    vmov d18, r0, r1
    vmov d19, r2, r3
    vcmp.f64 d19, d18
    vmrs APSR_nzcv, fpscr
    bvs .l639_0
    vcmp.f64 d18, #0
    mov r5, r3
    mov r4, r1
    vmrs APSR_nzcv, fpscr
    bne .l639_1
    movw r1, #8699
    lsr r0, r4, #31
    movt r1, #16393
    cmp r5, #0
    bfi r1, r0, #31, #1
    movw r0, #11544
    movt r0, #21572
    vmov d16, r0, r1
    vselge.f64 d16, d18, d16
.l639_2:
    vmov r0, r1, d16
    b .l639_3
.l639_1:
    vcmp.f64 d19, #0
    vmrs APSR_nzcv, fpscr
    bne .l639_4
    movw r1, #8699
    lsr r0, r4, #31
    movt r1, #16377
.l639_5:
    bfi r1, r0, #31, #1
    movw r0, #11544
    movt r0, #21572
    b .l639_3
.l639_4:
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
    bne .l639_6
    vcmp.f64 d16, d20
    movw r1, :lower16:.l639_7
    movt r1, :upper16:.l639_7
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
    b .l639_8
.l639_6:
    movw r0, #0
    mov r1, #0
    movt r0, #24368
    vmov d20, r1, r0
    vcmp.f64 d17, d20
    vmrs APSR_nzcv, fpscr
    vcmple.f64 d16, d20
    vmrsle APSR_nzcv, fpscr
    ble .l639_9
    movw r0, #0
    movt r0, #6768
    b .l639_10
.l639_9:
    movw r2, #0
    movt r2, #9968
    vmov d20, r1, r2
    vcmp.f64 d17, d20
    vmrs APSR_nzcv, fpscr
    vcmppl.f64 d16, d20
    vmrspl APSR_nzcv, fpscr
    bpl .l639_11
.l639_10:
    vmov d20, r1, r0
    vmul.f64 d16, d16, d20
    vmul.f64 d17, d17, d20
.l639_11:
    movw r1, #0
    mov r0, #0
    movt r1, #15408
    vmov d20, r0, r1
    vmul.f64 d20, d16, d20
    vcmp.f64 d17, d20
    vmrs APSR_nzcv, fpscr
    bpl .l639_12
    cmn r5, #1
    ble .l639_13
    vdiv.f64 d16, d18, d19
    b .l639_2
.l639_12:
    movw r1, #0
    movt r1, #17328
    vmov d18, r0, r1
    vmul.f64 d18, d16, d18
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    bpl .l639_14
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
    b .l639_15
.l639_14:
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
.l639_15:
    cmn r5, #1
    bgt .l639_8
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
.l639_8:
    vmov r0, r1, d16
    lsr r2, r4, #31
    bfi r1, r2, #31, #1
.l639_3:
    add sp, sp, #24
    pop {r4, r5, r11, pc}
.l639_13:
    movw r1, #8699
    lsr r0, r4, #31
    movt r1, #16393
    b .l639_5
.l639_0:
    vadd.f64 d16, d18, d19
    b .l639_2
    .section .rodata
    .balign 8
.l639_7:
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
    bls .l640_0
    vcmp.f64 d8, d8
    movw r0, #0
    movt r0, #32760
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov d16, r1, r0
    vselvs.f64 d8, d8, d16
    b .l640_1
.l640_0:
    mov r0, #1044381696
    mov r1, #0
    vmov d18, r1, r0
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bpl .l640_2
.l640_1:
    vmov.f64 d0, d8
    b .l640_3
.l640_2:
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
    beq .l640_4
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
.l640_4:
    movw r1, #0
    mov r2, #0
    movt r1, #17328
    vmov d19, r2, r1
    vmul.f64 d19, d17, d19
    vcmp.f64 d16, d19
    vmrs APSR_nzcv, fpscr
    ble .l640_5
    movw r0, #8699
    movw r1, #11544
    movt r0, #16377
    movt r1, #21572
    vmov d0, r1, r0
    b .l640_6
.l640_5:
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
.l640_6:
    vmov r0, r1, d8
    vmov r0, r2, d0
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d0, r0, r2
.l640_3:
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
    bls .l641_0
    vcmp.f64 d17, d17
    movw r0, #0
    movt r0, #32760
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov d16, r1, r0
    vselvs.f64 d17, d17, d16
    b .l641_1
.l641_0:
    mov r0, #1044381696
    mov r1, #0
    vmov d19, r1, r0
    vcmp.f64 d16, d19
    vmrs APSR_nzcv, fpscr
    bpl .l641_2
.l641_1:
    vmov r0, r1, d17
    b .l641_3
.l641_2:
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
    beq .l641_4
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
.l641_4:
    movw r1, #0
    mov r2, #0
    movt r1, #17328
    vmov d19, r2, r1
    vmul.f64 d19, d17, d19
    vcmp.f64 d19, d16
    vmrs APSR_nzcv, fpscr
    bpl .l641_5
    movw r0, #8699
    movw r1, #11544
    movt r0, #16377
    movt r1, #21572
    vmov d16, r1, r0
    b .l641_6
.l641_5:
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
.l641_6:
    vmov r0, r1, d16
    lsr r2, r4, #31
    bfi r1, r2, #31, #1
.l641_3:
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
    bls .l642_0
    vcmp.f64 d8, d8
    movw r0, #0
    movt r0, #32760
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov d16, r1, r0
    vselvs.f64 d0, d8, d16
    b .l642_1
.l642_0:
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
    bpl .l642_2
    vmov d0, r4, r0
    b .l642_1
.l642_2:
    vmov.f64 d18, #5.000000e-01
    movw r1, #0
    movt r1, #16800
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    ble .l642_3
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
    b .l642_4
.l642_3:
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
.l642_4:
    vadd.f64 d18, d18, d19
    vcmp.f64 d17, #0
    vmrs APSR_nzcv, fpscr
    beq .l642_5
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
.l642_5:
    movw r3, #0
    mov r2, #0
    movt r3, #17328
    movw r5, #23559
    vmov d19, r2, r3
    movt r5, #13076
    vmul.f64 d19, d16, d19
    vcmp.f64 d17, d19
    vmrs APSR_nzcv, fpscr
    ble .l642_6
    movw r1, #42534
    vmov d0, r4, r0
    movt r1, #15505
    vmov d1, r5, r1
    b .l642_7
.l642_6:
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
.l642_7:
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    bpl .l642_1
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
.l642_1:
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
    bls .l643_0
    vcmp.f64 d8, d8
    movw r0, #0
    movt r0, #32760
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov d16, r1, r0
    vselvs.f64 d16, d8, d16
    b .l643_1
.l643_0:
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
    bpl .l643_2
    vmov d16, r4, r0
    b .l643_1
.l643_2:
    vmov.f64 d18, #5.000000e-01
    movw r1, #0
    movt r1, #16800
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    ble .l643_3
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
    b .l643_4
.l643_3:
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
.l643_4:
    vadd.f64 d18, d18, d19
    vcmp.f64 d17, #0
    vmrs APSR_nzcv, fpscr
    beq .l643_5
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
.l643_5:
    movw r3, #0
    mov r2, #0
    movt r3, #17328
    movw r5, #23559
    vmov d19, r2, r3
    movt r5, #13076
    vmul.f64 d19, d16, d19
    vcmp.f64 d19, d17
    vmrs APSR_nzcv, fpscr
    bpl .l643_6
    movw r1, #42534
    vmov d16, r4, r0
    movt r1, #15505
    str r5, [sp, #16]
    str r1, [sp, #20]
    b .l643_7
.l643_6:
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
.l643_7:
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    bpl .l643_1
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
.l643_1:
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
    beq .l644_0
    vmov d17, r1, r0
    vabs.f64 d20, d1
    vcmp.f64 d20, d17
    vmrs APSR_nzcv, fpscr
    bxeq lr
.l644_1:
    vcmp.f64 d16, d1
    vmrs APSR_nzcv, fpscr
    bvs .l644_2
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
    bls .l644_2
    movw r1, #0
    movt r1, #24368
    vmov d16, r0, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    ble .l644_3
    movw r0, #0
    mov r1, #0
    movt r0, #6768
    vmov d16, r1, r0
    movw r0, #0
    movt r0, #25968
    vmul.f64 d18, d18, d16
    vmul.f64 d17, d17, d16
    vmov d16, r1, r0
    b .l644_4
.l644_2:
    vadd.f64 d0, d19, d20
    bx lr
.l644_3:
    movw r1, #0
    movt r1, #9968
    vmov d16, r0, r1
    vcmp.f64 d18, d16
    vmrs APSR_nzcv, fpscr
    bpl .l644_5
    movw r1, #0
    movt r1, #25968
    vmov d16, r0, r1
    movw r1, #0
    movt r1, #6768
    vmul.f64 d18, d18, d16
    vmul.f64 d17, d17, d16
    vmov d16, r0, r1
    b .l644_4
.l644_5:
    vmov.f64 d16, #1.000000e+00
.l644_4:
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
    beq .l644_6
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
.l644_6:
    vmul.f64 d0, d16, d18
.l644_0:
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
    beq .l645_0
    mov r4, r3
    vmov d18, lr, r12
    bfc r4, #31, #1
    vmov d19, r2, r4
    vcmp.f64 d19, d18
    vmrs APSR_nzcv, fpscr
    beq .l645_0
    vmov d17, r2, r3
    vmov d18, r0, r1
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    bvs .l645_1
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
    bls .l645_1
    movw r1, #0
    movt r1, #24368
    vmov d16, r0, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    ble .l645_2
    movw r0, #0
    mov r1, #0
    movt r0, #6768
    vmov d16, r1, r0
    movw r0, #0
    movt r0, #25968
    vmul.f64 d18, d18, d16
    vmul.f64 d17, d17, d16
    vmov d16, r1, r0
    b .l645_3
.l645_1:
    vadd.f64 d17, d16, d19
    b .l645_0
.l645_2:
    movw r1, #0
    movt r1, #9968
    vmov d16, r0, r1
    vcmp.f64 d18, d16
    vmrs APSR_nzcv, fpscr
    bpl .l645_4
    movw r1, #0
    movt r1, #25968
    vmov d16, r0, r1
    movw r1, #0
    movt r1, #6768
    vmul.f64 d18, d18, d16
    vmul.f64 d17, d17, d16
    vmov d16, r0, r1
    b .l645_3
.l645_4:
    vmov.f64 d16, #1.000000e+00
.l645_3:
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
    beq .l645_5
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
.l645_5:
    vmul.f64 d17, d16, d18
.l645_0:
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
    bne .l646_0
    bx lr
.l646_0:
    vcvt.f64.f32 d18, s1
    vabs.f64 d19, d18
    vcmp.f64 d19, d17
    vmrs APSR_nzcv, fpscr
    bxeq lr
.l646_1:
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
    beq .l647_0
    vmov s2, r1
    vcvt.f64.f32 d18, s2
    vabs.f64 d19, d18
    vcmp.f64 d19, d17
    vmrs APSR_nzcv, fpscr
    beq .l647_0
    vmul.f64 d17, d18, d18
    vmla.f64 d17, d16, d16
    vsqrt.f64 d16, d17
    vcvt.f32.f64 s0, d16
.l647_0:
    vmov r0, s0
    bx lr

fmod:
    vcmp.f64 d0, d1
    vmrs APSR_nzcv, fpscr
    bvs .l648_0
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
    bne .l648_1
.l648_2:
    vmov.f64 d0, d16
    bx lr
.l648_1:
    vmov d18, r1, r0
    vabs.f64 d16, d1
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bpl .l648_3
    vmov r0, r3, d17
    vmov r2, r1, d16
    subs r0, r0, r2
    sbcs r0, r3, r1
    blo .l648_3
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
    blo .l648_4
    mvn lr, #0
.l648_5:
    lsl r4, r4, #1
    adds r7, lr, r3, lsl #1
    orr r4, r4, r3, lsr #31
    sub r0, r0, #1
    sbc r6, r4, #0
    subs r7, r7, lr
    lsl r3, r3, #1
    sbcs r6, r6, r10
    blo .l648_5
.l648_4:
    bfc r1, #20, #12
    cmp r12, #0
    beq .l648_6
    orr r6, r1, #1048576
    b .l648_7
.l648_6:
    lsl r7, r1, #1
    orr r6, r7, r2, lsr #31
    sub r11, r11, #1
    cmp r1, #524288
    lsl r2, r2, #1
    mov r1, r6
    blo .l648_6
.l648_7:
    vmov.f64 d16, d0
    cmp r11, r0
    bgt .l648_8
    subs r7, r3, r2
    mov r12, #0
    sbcs r1, r4, r6
    movwlo r12, #1
    cmp r12, #0
    movne r7, r3
    movne r1, r4
    cmp r11, r0
    bne .l648_9
    mov r0, r7
    b .l648_10
.l648_3:
    vmov.f64 d16, d0
    b .l648_2
.l648_9:
    sub r3, r11, r0
.l648_11:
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
    blo .l648_11
.l648_10:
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
.l648_8:
    add sp, sp, #4
    pop {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    b .l648_2
.l648_0:
    vadd.f64 d16, d0, d1
    b .l648_2

fmod.soft:
    vmov d18, r2, r3
    vmov d16, r0, r1
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bvs .l649_0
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
    bne .l649_1
.l649_2:
    add sp, sp, #4
    pop {r4, r5, r6, r7, r8, r9, r10, r11, lr}
.l649_3:
    vmov r0, r1, d17
    bx lr
.l649_1:
    vabs.f64 d17, d18
    vmov d18, r2, r1
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l649_4
    vmov r3, r7, d19
    vmov r2, r1, d17
    subs r3, r3, r2
    sbcs r3, r7, r1
    blo .l649_4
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
    blo .l649_5
    mvn lr, #0
.l649_6:
    lsl r4, r4, #1
    adds r7, lr, r0, lsl #1
    orr r4, r4, r0, lsr #31
    sub r3, r3, #1
    sbc r6, r4, #0
    subs r7, r7, lr
    lsl r0, r0, #1
    sbcs r6, r6, r10
    blo .l649_6
.l649_5:
    bfc r1, #20, #12
    cmp r12, #0
    beq .l649_7
    orr r6, r1, #1048576
    b .l649_8
.l649_7:
    lsl r7, r1, #1
    orr r6, r7, r2, lsr #31
    sub r11, r11, #1
    cmp r1, #524288
    lsl r2, r2, #1
    mov r1, r6
    blo .l649_7
.l649_8:
    vmov.f64 d17, d16
    cmp r11, r3
    bgt .l649_2
    subs r7, r0, r2
    mov r12, #0
    sbcs r1, r4, r6
    movwlo r12, #1
    cmp r12, #0
    movne r7, r0
    movne r1, r4
    cmp r11, r3
    bne .l649_9
    mov r0, r7
    b .l649_10
.l649_4:
    vmov.f64 d17, d16
    b .l649_2
.l649_9:
    sub r3, r11, r3
.l649_11:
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
    blo .l649_11
.l649_10:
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
    b .l649_2
.l649_0:
    vadd.f64 d17, d16, d18
    b .l649_3

remquo:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #4
    vpush {d8, d9}
    sub sp, sp, #8
    vcmp.f64 d0, d1
    vmov.f64 d8, d1
    vmov.f64 d9, d0
    vmrs APSR_nzcv, fpscr
    bvs .l650_0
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
    bne .l650_1
.l650_2:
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
.l650_1:
    vmov d18, r8, r1
    vabs.f64 d17, d8
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l650_3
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
    blo .l650_4
    mvn r4, #0
.l650_5:
    lsl r7, r7, #1
    adds r1, r4, r5, lsl #1
    orr r7, r7, r5, lsr #31
    sub r2, r2, #1
    sbc r6, r7, #0
    subs r1, r1, r4
    lsl r5, r5, #1
    sbcs r1, r6, r9
    blo .l650_5
.l650_4:
    bfc r3, #20, #12
    cmp r12, #0
    beq .l650_6
    orr lr, r3, #1048576
    b .l650_7
.l650_6:
    lsl r1, r3, #1
    orr lr, r1, r0, lsr #31
    sub r10, r10, #1
    cmp r3, #524288
    lsl r0, r0, #1
    mov r3, lr
    blo .l650_6
.l650_7:
    cmp r10, r2
    ble .l650_8
    vadd.f64 d18, d16, d16
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    ble .l650_9
    add r0, r2, #1
    vmov.f64 d0, d9
    cmp r0, r10
    ldr r0, [sp, #4]
    blt .l650_2
    vmov.f64 d18, #1.000000e+00
    ldr r2, [sp]
    mov r8, #1
    lsr r2, r2, #31
    vmov r3, r1, d18
    vsub.f64 d16, d16, d17
    bfi r1, r2, #31, #1
    vmov d17, r3, r1
    vmul.f64 d0, d17, d16
    b .l650_2
.l650_3:
    vmov.f64 d0, d9
    b .l650_2
.l650_8:
    subs r6, r5, r0
    mov r1, #0
    sbcs r3, r7, lr
    mov r12, #0
    movwhs r1, #1
    cmp r1, #0
    moveq r3, r7
    moveq r6, r5
    cmp r10, r2
    bne .l650_10
    mov r5, r1
    mov r2, r6
    b .l650_11
.l650_10:
    subs r1, r5, r0
    sub r4, r10, r2
    sbcs r1, r7, lr
    mov r7, #0
    movwhs r7, #1
.l650_12:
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
    blo .l650_12
.l650_11:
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
.l650_13:
    ldr r0, [sp, #4]
    b .l650_2
.l650_9:
    vmov.f64 d0, d9
    b .l650_13
.l650_0:
    vadd.f64 d0, d9, d8
    mov r8, #0
    b .l650_2

remquo.soft:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #12
    vmov d18, r2, r3
    ldr r7, [sp, #48]
    vmov d16, r0, r1
    mov r10, r1
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bvs .l651_0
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
    bne .l651_1
.l651_2:
    lsr r2, r10, #31
    cmp r2, r3, lsr #31
    rsbne r12, r12, #0
    vmov r0, r1, d19
    str r12, [r7]
    add sp, sp, #12
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l651_1:
    vmov d19, r12, r1
    vabs.f64 d18, d18
    vcmp.f64 d18, d19
    vmrs APSR_nzcv, fpscr
    bpl .l651_3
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
    blo .l651_4
    mvn r4, #0
.l651_5:
    lsl r7, r7, #1
    adds r2, r4, r0, lsl #1
    orr r7, r7, r0, lsr #31
    sub r3, r3, #1
    sbc r5, r7, #0
    subs r2, r2, r4
    lsl r0, r0, #1
    sbcs r2, r5, r9
    blo .l651_5
.l651_4:
    ldr r2, [sp, #4]
    bfc r6, #20, #12
    cmp r2, #0
    beq .l651_6
    orr lr, r6, #1048576
    b .l651_7
.l651_6:
    lsl r2, r6, #1
    orr lr, r2, r1, lsr #31
    sub r11, r11, #1
    cmp r6, #524288
    lsl r1, r1, #1
    mov r6, lr
    blo .l651_6
.l651_7:
    cmp r11, r3
    ble .l651_8
    vadd.f64 d19, d17, d17
    vcmp.f64 d19, d18
    vmrs APSR_nzcv, fpscr
    ble .l651_9
    vmov.f64 d19, d16
    add r0, r3, #1
    ldr r3, [sp, #8]
    cmp r0, r11
    ldr r7, [sp, #48]
    blt .l651_2
    vmov.f64 d16, #1.000000e+00
    lsr r2, r10, #31
    mov r12, #1
    vmov r0, r1, d16
    vsub.f64 d16, d17, d18
    bfi r1, r2, #31, #1
    vmov d17, r0, r1
    vmul.f64 d19, d17, d16
    b .l651_2
.l651_3:
    vmov.f64 d19, d16
    b .l651_2
.l651_8:
    subs r6, r0, r1
    mov r5, #0
    sbcs r2, r7, lr
    mov r12, #0
    movwhs r5, #1
    cmp r5, #0
    moveq r2, r7
    moveq r6, r0
    cmp r11, r3
    bne .l651_10
    mov r7, r5
    mov r3, r6
    b .l651_11
.l651_10:
    subs r0, r0, r1
    sub r4, r11, r3
    sbcs r0, r7, lr
    mov r0, #0
    movwhs r0, #1
.l651_12:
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
    blo .l651_12
.l651_11:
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
.l651_13:
    ldr r3, [sp, #8]
    ldr r7, [sp, #48]
    b .l651_2
.l651_9:
    vmov.f64 d19, d16
    b .l651_13
.l651_0:
    vadd.f64 d19, d16, d18
    mov r12, #0
    b .l651_2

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
    bne .l656_0
    bx lr
.l656_0:
    movw r2, #0
    vabs.f64 d16, d0
    movt r2, #32752
    vmov d17, r1, r2
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l656_1:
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
    beq .l657_0
    movw r0, #0
    vabs.f64 d17, d16
    movt r0, #32752
    vmov d18, r3, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l657_0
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
.l657_0:
    vmov r0, r1, d16
    bx lr

frexpf:
    vcmp.f32 s0, #0
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    str r1, [r0]
    bne .l658_0
    bx lr
.l658_0:
    vcvt.f64.f32 d17, s0
    movw r2, #0
    movt r2, #32752
    vmov d18, r1, r2
    vabs.f64 d16, d17
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l658_1:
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
    beq .l659_0
    vcvt.f64.f32 d17, s0
    movw r2, #0
    movt r2, #32752
    vmov d18, r0, r2
    vabs.f64 d16, d17
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bpl .l659_0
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
.l659_0:
    vmov r0, s0
    bx lr

ilogb:
    vcmp.f64 d0, #0
    mov r0, #-2147483647
    vmrs APSR_nzcv, fpscr
    bne .l660_0
    bx lr
.l660_0:
    movw r0, #0
    mov r1, #0
    movt r0, #32752
    vabs.f64 d16, d0
    vmov d17, r1, r0
    mvn r0, #-2147483648
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l660_1:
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
    bne .l661_0
    bx lr
.l661_0:
    movw r0, #0
    mov r1, #0
    movt r0, #32752
    vabs.f64 d17, d16
    vmov d18, r1, r0
    mvn r0, #-2147483648
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l661_1:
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
    bne .l662_0
    bx lr
.l662_0:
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
.l662_1:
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
    bne .l663_0
    bx lr
.l663_0:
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
.l663_1:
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
.l664_0:
    movw r1, #0
    vabs.f64 d16, d0
    movt r1, #32752
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l664_1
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
.l664_1:
    vmul.f64 d0, d0, d0
    bx lr

logb.soft:
    vmov d16, r0, r1
    mov r0, #0
    vcmp.f64 d16, #0
    vmrs APSR_nzcv, fpscr
    bne .l665_0
    movw r1, #0
    movt r1, #65520
    vmov d16, r0, r1
    b .l665_1
.l665_0:
    movw r1, #0
    vabs.f64 d17, d16
    movt r1, #32752
    vmov d18, r0, r1
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l665_2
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
    b .l665_1
.l665_2:
    vmul.f64 d16, d16, d16
.l665_1:
    vmov r0, r1, d16
    bx lr

logbf:
    vcmp.f32 s0, #0
    mov r0, #0
    vmrs APSR_nzcv, fpscr
    bne .l666_0
    movw r1, #0
    movt r1, #65520
    vmov d16, r0, r1
    b .l666_1
.l666_0:
    vcvt.f64.f32 d17, s0
    movw r1, #0
    movt r1, #32752
    vmov d18, r0, r1
    vabs.f64 d16, d17
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bpl .l666_2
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
    b .l666_1
.l666_2:
    vmul.f64 d16, d17, d17
.l666_1:
    vcvt.f32.f64 s0, d16
    bx lr

logbf.soft:
    vmov s0, r0
    mov r0, #0
    vcmp.f32 s0, #0
    vmrs APSR_nzcv, fpscr
    bne .l667_0
    movw r1, #0
    movt r1, #65520
    vmov d16, r0, r1
    b .l667_1
.l667_0:
    vcvt.f64.f32 d17, s0
    movw r1, #0
    movt r1, #32752
    vmov d18, r0, r1
    vabs.f64 d16, d17
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bpl .l667_2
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
    b .l667_1
.l667_2:
    vmul.f64 d16, d17, d17
.l667_1:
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
.l668_0:
    movw r0, #0
    movt r0, #32752
    vmov d18, r1, r0
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bne .l668_1
    vmov r0, r1, d0
    mov r2, #0
    lsr r0, r1, #31
    mov r1, #0
    bfi r2, r0, #31, #1
    vmov d0, r1, r2
    bx lr
.l668_1:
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
.l669_0:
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
.l669_1:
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
    bvs .l670_0
    movw r2, #0
    movt r2, #32752
    vmov d19, r1, r2
    vcmp.f64 d18, d19
    vmrs APSR_nzcv, fpscr
    bne .l670_1
    vmov r1, r2, d17
    mov r3, #0
    lsr r1, r2, #31
    mov r2, #0
    bfi r3, r1, #31, #1
    vmov d17, r2, r3
    b .l670_0
.l670_1:
    vsub.f64 d18, d17, d16
    vmov r1, r2, d17
    vmov r1, r3, d18
    lsr r2, r2, #31
    bfi r3, r2, #31, #1
    vmov d17, r1, r3
.l670_0:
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
    bvs .l671_0
    movw r2, #0
    movt r2, #32752
    vmov d19, r0, r2
    vcmp.f64 d18, d19
    vmrs APSR_nzcv, fpscr
    bne .l671_1
    vmov r0, r2, d17
    mov r3, #0
    lsr r0, r2, #31
    mov r2, #0
    bfi r3, r0, #31, #1
    vmov d17, r2, r3
    b .l671_0
.l671_1:
    vsub.f64 d18, d17, d16
    vmov r0, r2, d17
    vmov r0, r3, d18
    lsr r2, r2, #31
    bfi r3, r2, #31, #1
    vmov d17, r0, r3
.l671_0:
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
    bvs .l680_0
    vcmp.f64 d0, d1
    vmrs APSR_nzcv, fpscr
    bne .l680_1
.l680_2:
    vmov.f64 d0, d1
    bx lr
.l680_1:
    vcmp.f64 d0, #0
    vmrs APSR_nzcv, fpscr
    bne .l680_3
    vmov r0, r1, d1
    lsr r0, r1, #31
    mov r1, #0
    bfi r1, r0, #31, #1
    mov r0, #1
    vmov d0, r0, r1
    bx lr
.l680_3:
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
    b .l680_2
.l680_0:
    vadd.f64 d1, d0, d1
    b .l680_2

nextafter.soft:
    vmov d16, r2, r3
    vmov d17, r0, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bvs .l681_0
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    beq .l681_1
    vcmp.f64 d17, #0
    vmrs APSR_nzcv, fpscr
    lsreq r0, r3, #31
    moveq r1, #0
    bfieq r1, r0, #31, #1
    moveq r0, #1
    bxeq lr
.l681_2:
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
.l681_1:
    vmov r0, r1, d16
    bx lr
.l681_0:
    vadd.f64 d16, d17, d16
    b .l681_1

nextafterf:
    vcmp.f32 s0, s1
    vmrs APSR_nzcv, fpscr
    bvs .l682_0
    vcmp.f32 s0, s1
    vmrs APSR_nzcv, fpscr
    beq .l682_1
    vcmp.f32 s0, #0
    vmrs APSR_nzcv, fpscr
    vmoveq r0, s1
    moveq r1, #1
    bfieq r0, r1, #0, #31
    vmoveq s0, r0
    bxeq lr
.l682_2:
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
.l682_1:
    vmov.f32 s0, s1
    bx lr
.l682_0:
    vadd.f32 s1, s0, s1
    b .l682_1

nextafterf.soft:
    vmov s0, r1
    vmov s2, r0
    vcmp.f32 s2, s0
    vmrs APSR_nzcv, fpscr
    bvs .l683_0
    vcmp.f32 s2, s0
    vmrs APSR_nzcv, fpscr
    beq .l683_1
    vcmp.f32 s2, #0
    vmrs APSR_nzcv, fpscr
    moveq r0, #1
    bfieq r1, r0, #0, #31
    moveq r0, r1
    bxeq lr
.l683_2:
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
.l683_1:
    vmov r0, s0
    bx lr
.l683_0:
    vadd.f32 s0, s2, s0
    b .l683_1

roundeven:
    movw r0, #0
    mov r1, #0
    movt r0, #17200
    vabs.f64 d17, d0
    vmov d16, r1, r0
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l688_0:
    vrintz.f64 d16, d0
    vmov.f64 d17, #5.000000e-01
    vsub.f64 d18, d0, d16
    vabs.f64 d18, d18
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    bgt .l688_1
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    bne .l688_2
    vmul.f64 d17, d16, d17
    vrintz.f64 d18, d17
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    beq .l688_2
.l688_1:
    vmov.f64 d17, #1.000000e+00
    vmov r0, r1, d0
    vmov r0, r2, d17
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d17, r0, r2
    vadd.f64 d16, d16, d17
.l688_2:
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
.l689_0:
    vrintz.f64 d16, d17
    vsub.f64 d18, d17, d16
    vmov.f64 d17, #5.000000e-01
    vabs.f64 d18, d18
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    bgt .l689_1
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    bne .l689_2
    vmul.f64 d17, d16, d17
    vrintz.f64 d18, d17
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    beq .l689_2
.l689_1:
    vmov.f64 d17, #1.000000e+00
    lsr r3, r1, #31
    vmov r0, r2, d17
    bfi r2, r3, #31, #1
    vmov d17, r0, r2
    vadd.f64 d16, d16, d17
.l689_2:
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
    blo .l719_0
.l719_1:
    vmul.f64 d0, d0, d0
    tst r1, #2
    lsr r2, r1, #1
    vseleq.f64 d18, d16, d0
    cmp r1, #3
    vmul.f64 d17, d17, d18
    mov r1, r2
    bhi .l719_1
.l719_0:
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
    blo .l720_0
.l720_1:
    vmul.f64 d17, d17, d17
    tst r0, #2
    lsr r1, r0, #1
    vseleq.f64 d19, d16, d17
    cmp r0, #3
    vmul.f64 d18, d18, d19
    mov r0, r1
    bhi .l720_1
.l720_0:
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
    blo .l721_0
.l721_1:
    vmul.f32 s0, s0, s0
    tst r1, #2
    vseleq.f32 s6, s2, s0
    lsr r2, r1, #1
    vmul.f32 s4, s4, s6
    cmp r1, #3
    mov r1, r2
    bhi .l721_1
.l721_0:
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
    blo .l722_0
.l722_1:
    vmul.f32 s2, s2, s2
    tst r0, #2
    vseleq.f32 s6, s0, s2
    lsr r2, r0, #1
    vmul.f32 s4, s4, s6
    cmp r0, #3
    mov r0, r2
    bhi .l722_1
.l722_0:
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
.l723_0:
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
    bne .l723_0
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
    ble .l723_1
    vmov.f64 d0, d8
    mov r0, r4
    vpop {d8, d9, d10}
    pop {r4, r5, r11, lr}
    b scalbn
.l723_1:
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
.l724_0:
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
    bne .l724_0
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
    ble .l724_1
    vmov r0, r1, d10
    mov r2, r4
    vpop {d8, d9, d10}
    pop {r4, r5, r11, lr}
    b scalbn
.l724_1:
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
.l725_0:
    vdiv.f64 d20, d16, d19
    vmul.f64 d18, d18, d20
    vmov s2, r2
    add r2, r2, #2
    vadd.f64 d19, d19, d17
    cmp r2, #39
    vcvt.f64.s32 d20, s2
    vdiv.f64 d20, d18, d20
    vstmia r1!, {d20}
    bne .l725_0
    mov r1, #0
    vmov d16, r1, r1
    mov r1, #144
.l725_1:
    add r2, r0, r1
    subs r1, r1, #8
    vldr d17, [r2]
    vadd.f64 d16, d16, d17
    bne .l725_1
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
.l726_0:
    vdiv.f64 d21, d16, d20
    vmul.f64 d19, d19, d21
    vmov s0, r3
    add r3, r3, #2
    vadd.f64 d20, d20, d18
    cmp r3, #39
    vcvt.f64.s32 d21, s0
    vdiv.f64 d21, d19, d21
    vstmia r2!, {d21}
    bne .l726_0
    mov r2, #0
    vmov d16, r2, r2
    mov r2, #144
.l726_1:
    add r3, r1, r2
    subs r2, r2, #8
    vldr d18, [r3]
    vadd.f64 d16, d16, d18
    bne .l726_1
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
    bvs .l727_0
    vmov.f64 d16, #5.000000e-01
    vabs.f64 d0, d8
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bpl .l727_1
    mov r0, #24117248
    mov r1, #0
    vmov d16, r1, r0
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bpl .l727_2
    movw r0, #3543
    movw r1, #39789
    movt r0, #16370
    movt r1, #20546
    vmov d16, r1, r0
    vmul.f64 d8, d8, d16
    b .l727_0
.l727_1:
    vmov.f64 d16, #6.000000e+00
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l727_3
    vmov.f64 d16, #1.000000e+00
    b .l727_4
.l727_2:
    vmov.f64 d0, d8
    bl __lasm_erf
    vmov.f64 d8, d0
.l727_0:
    vmov.f64 d0, d8
    b .l727_5
.l727_3:
    bl __lasm_erfc
    vmov.f64 d16, #1.000000e+00
    vsub.f64 d16, d16, d0
.l727_4:
    vmov r0, r1, d8
    vmov r0, r2, d16
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d0, r0, r2
.l727_5:
    vpop {d8}
    pop {r11, pc}

erf.soft:
    push {r4, lr}
    sub sp, sp, #16
    vmov d16, r0, r1
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    bvs .l728_0
    vmov.f64 d18, #5.000000e-01
    mov r4, r1
    bfc r1, #31, #1
    mov r2, r0
    vmov d17, r0, r1
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l728_1
    mov r0, #24117248
    mov r1, #0
    vmov d18, r1, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l728_2
    movw r0, #3543
    movw r1, #39789
    movt r0, #16370
    movt r1, #20546
    vmov d17, r1, r0
    vmul.f64 d16, d16, d17
    b .l728_0
.l728_1:
    vmov.f64 d16, #6.000000e+00
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    ble .l728_3
    vmov.f64 d16, #1.000000e+00
    b .l728_4
.l728_2:
    mov r0, sp
    mov r3, r4
    bl __lasm_erf
    vldr d16, [sp]
.l728_0:
    vmov r0, r1, d16
    b .l728_5
.l728_3:
    mov r0, r2
    bl __lasm_erfc
    vmov.f64 d16, #1.000000e+00
    vmov d17, r0, r1
    vsub.f64 d16, d16, d17
.l728_4:
    vmov r0, r1, d16
    lsr r2, r4, #31
    bfi r1, r2, #31, #1
.l728_5:
    add sp, sp, #16
    pop {r4, pc}

erfc:
    push {r11, lr}
    vcmp.f64 d0, d0
    vmrs APSR_nzcv, fpscr
    bvs .l729_0
    vmov.f64 d16, #5.000000e-01
    vabs.f64 d17, d0
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bpl .l729_1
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
.l729_1:
    movw r0, #19660
    movw r1, #52429
    movt r0, #16443
    movt r1, #52428
    vmov d16, r1, r0
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l729_2
    mov r0, #0
    vmov d0, r0, r0
    pop {r11, pc}
.l729_2:
    vcmp.f64 d0, #0
    vmrs APSR_nzcv, fpscr
    ble .l729_3
    pop {r11, lr}
    b __lasm_erfc
.l729_3:
    vmov.f64 d16, #-6.000000e+00
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bpl .l729_4
    vmov.f64 d0, #2.000000e+00
    pop {r11, pc}
.l729_4:
    vneg.f64 d0, d0
    bl __lasm_erfc
    vmov.f64 d16, #2.000000e+00
    vsub.f64 d0, d16, d0
.l729_0:
    pop {r11, pc}

erfc.soft:
    push {r11, lr}
    sub sp, sp, #16
    vmov d16, r0, r1
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    bvs .l730_0
    vmov.f64 d17, #5.000000e-01
    vabs.f64 d18, d16
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    bpl .l730_1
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
    b .l730_0
.l730_1:
    movw r2, #19660
    movw r3, #52429
    movt r2, #16443
    movt r3, #52428
    vmov d17, r3, r2
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    ble .l730_2
    mov r0, #0
    vmov d16, r0, r0
.l730_0:
    vmov r0, r1, d16
    add sp, sp, #16
    pop {r11, pc}
.l730_2:
    vcmp.f64 d16, #0
    vmrs APSR_nzcv, fpscr
    ble .l730_3
    add sp, sp, #16
    pop {r11, lr}
    b __lasm_erfc
.l730_3:
    vmov.f64 d17, #-6.000000e+00
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l730_4
    vmov.f64 d16, #2.000000e+00
    b .l730_0
.l730_4:
    vneg.f64 d16, d16
    vmov r0, r1, d16
    bl __lasm_erfc
    vmov.f64 d16, #2.000000e+00
    vmov d17, r0, r1
    vsub.f64 d16, d16, d17
    b .l730_0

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
    beq .l733_0
    bvs .l733_0
    b .l733_1
.l733_1:
    movw r2, #0
    vabs.f64 d17, d0
    movt r2, #15504
    vmov d16, r1, r2
    vmov.f64 d8, d0
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bpl .l733_2
    vmov.f64 d16, #1.000000e+00
    vdiv.f64 d0, d16, d8
    b .l733_0
.l733_2:
    vmov.f64 d16, #2.500000e+01
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    bpl .l733_3
    vrintm.f64 d16, d8
    vcmp.f64 d16, d8
    vmrs APSR_nzcv, fpscr
    bne .l733_3
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    bpl .l733_4
    movw r0, #0
    movt r0, #32760
    b .l733_5
.l733_3:
    movw r2, #32768
    movt r2, #16485
    vmov d16, r1, r2
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    ble .l733_6
.l733_5:
    vmov d0, r1, r0
.l733_0:
    vpop {d8, d9, d10, d11, d12}
    pop {r4, r5, r6, r7, r8, r9, r11, pc}
.l733_6:
    movw r0, #0
    movt r0, #49255
    vmov d16, r1, r0
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    bpl .l733_7
    vmov.f64 d0, d8
    bl rint
    vsub.f64 d8, d8, d0
    vmov.f64 d17, #2.500000e-01
    vabs.f64 d16, d8
    vcmp.f64 d16, d17
    vmov.f64 d9, d0
    vmrs APSR_nzcv, fpscr
    ble .l733_8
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
    b .l733_9
.l733_4:
    vmov.f64 d18, #2.000000e+00
    vcmp.f64 d8, d18
    vmov.f64 d0, #1.000000e+00
    vmrs APSR_nzcv, fpscr
    ble .l733_0
    mov r0, #0
    movw r1, #0
    vmov d16, r0, r0
    movt r1, #16800
    mov r2, #33554432
    mov r0, #3
    vmov.f64 d19, d16
    vmov d17, r2, r1
.l733_10:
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
    bmi .l733_10
    b .l733_0
.l733_7:
    mov r0, #0
    vcmp.f64 d8, #0
    vmov d9, r0, r0
    vmrs APSR_nzcv, fpscr
    vmov.f64 d0, d8
    vmov.f64 d1, d9
    bpl .l733_11
    vmov.f64 d16, #1.000000e+00
    vsub.f64 d0, d16, d8
    vmov.f64 d17, #-1.000000e+00
    vadd.f64 d17, d0, d17
    vsub.f64 d19, d17, d0
    vneg.f64 d18, d8
    vsub.f64 d17, d18, d17
    vadd.f64 d16, d19, d16
    vadd.f64 d1, d17, d16
.l733_11:
    vmov.f64 d16, #1.500000e+01
    movw r5, #0
    movt r5, #16800
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bpl .l733_12
    vmov.f64 d17, #1.000000e+00
    vmov d18, r0, r0
    mov r0, #33554432
    vmov.f64 d10, d17
    vmov.f64 d9, d18
    vmov d19, r0, r5
.l733_13:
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
    bmi .l733_13
    b .l733_14
.l733_8:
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
.l733_9:
    mov r0, #0
    vmov.f64 d16, #5.000000e-01
    mov r1, #0
    movw r2, :lower16:.l733_15
    movt r2, :upper16:.l733_15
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
    b .l733_0
.l733_12:
    vmov.f64 d10, #1.000000e+00
.l733_14:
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
    ble .l733_16
    vmov.f64 d0, d9
    mov r0, r4
    b .l733_17
.l733_16:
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
    ble .l733_18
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
    b .l733_19
.l733_18:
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
.l733_19:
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
.l733_17:
    vpop {d8, d9, d10, d11, d12}
    pop {r4, r5, r6, r7, r8, r9, r11, lr}
    b scalbn
    .section .rodata
    .balign 8
.l733_15:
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
    beq .l734_0
    bvs .l734_0
    b .l734_1
.l734_1:
    movw r2, #0
    vabs.f64 d17, d8
    movt r2, #15504
    vmov d16, r1, r2
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bpl .l734_2
    vmov.f64 d16, #1.000000e+00
    vdiv.f64 d16, d16, d8
    b .l734_0
.l734_2:
    vmov.f64 d16, #2.500000e+01
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    bpl .l734_3
    vrintm.f64 d16, d8
    vcmp.f64 d16, d8
    vmrs APSR_nzcv, fpscr
    bne .l734_3
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    bpl .l734_4
    movw r0, #0
    movt r0, #32760
    b .l734_5
.l734_3:
    movw r2, #32768
    movt r2, #16485
    vmov d16, r1, r2
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    ble .l734_6
.l734_5:
    vmov d16, r1, r0
.l734_0:
    vmov r0, r1, d16
    add sp, sp, #24
    vpop {d8, d9, d10, d11, d12}
    pop {r4, r5, r6, r7, r8, r9, r11, pc}
.l734_6:
    movw r0, #0
    movt r0, #49255
    vmov d16, r1, r0
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    bpl .l734_7
    mov r0, r5
    mov r1, r4
    bl rint
    vmov d9, r0, r1
    vmov.f64 d17, #2.500000e-01
    vsub.f64 d8, d8, d9
    vabs.f64 d16, d8
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    ble .l734_8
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
    b .l734_9
.l734_4:
    vmov.f64 d19, #2.000000e+00
    vcmp.f64 d8, d19
    vmov.f64 d16, #1.000000e+00
    vmrs APSR_nzcv, fpscr
    ble .l734_0
    mov r0, #0
    movw r1, #0
    vmov d17, r0, r0
    movt r1, #16800
    mov r2, #33554432
    mov r0, #3
    vmov.f64 d20, d17
    vmov d18, r2, r1
.l734_10:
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
    bmi .l734_10
    b .l734_0
.l734_7:
    mov r0, #0
    vcmp.f64 d8, #0
    vmov d10, r0, r0
    vmrs APSR_nzcv, fpscr
    vmov.f64 d16, d8
    vmov.f64 d17, d10
    bpl .l734_11
    vmov.f64 d17, #1.000000e+00
    vsub.f64 d16, d17, d8
    vmov.f64 d18, #-1.000000e+00
    vadd.f64 d18, d16, d18
    vsub.f64 d20, d18, d16
    vneg.f64 d19, d8
    vsub.f64 d18, d19, d18
    vadd.f64 d17, d20, d17
    vadd.f64 d17, d18, d17
.l734_11:
    vmov.f64 d18, #1.500000e+01
    movw r7, #0
    movt r7, #16800
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bpl .l734_12
    vmov.f64 d19, #1.000000e+00
    vmov d20, r0, r0
    mov r0, #33554432
    vmov.f64 d11, d19
    vmov.f64 d10, d20
    vmov d21, r0, r7
.l734_13:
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
    bmi .l734_13
    b .l734_14
.l734_8:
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
.l734_9:
    vmov d16, r0, r1
    mov r0, #0
    vmov d19, r0, r0
    mov r1, #0
    vmov.f64 d17, #5.000000e-01
    movw r2, :lower16:.l734_15
    movt r2, :upper16:.l734_15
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
    b .l734_0
.l734_12:
    vmov.f64 d11, #1.000000e+00
.l734_14:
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
    ble .l734_16
    vmov r0, r1, d10
    mov r2, r6
    b .l734_17
.l734_16:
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
    ble .l734_18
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
    b .l734_19
.l734_18:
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
.l734_19:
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
.l734_17:
    bl scalbn
    vmov d16, r0, r1
    b .l734_0
    .section .rodata
    .balign 8
.l734_15:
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
    bmi .l735_0
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    bne .l735_1
    vmov r0, r2, d8
    mov r1, #1
    cmp r2, #0
    mvnmi r1, #0
    b .l735_0
.l735_1:
    mov r1, #1
.l735_0:
    movw r0, #0
    mov r2, #0
    movt r0, #32752
    str r1, [r4]
    vmov d16, r2, r0
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bmi .l735_2
    bgt .l735_2
    b .l735_3
.l735_2:
    movw r1, #0
    movt r1, #15504
    vmov d16, r2, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bpl .l735_4
    vcmp.f64 d8, #0
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    bne .l735_5
    vmov d9, r1, r0
    b .l735_6
.l735_3:
    vmul.f64 d9, d8, d8
    b .l735_6
.l735_4:
    movw r2, #0
    mov r1, #0
    movt r2, #17328
    vmov d16, r1, r2
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    ble .l735_7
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
    beq .l735_8
    vmov.f64 d0, d8
    mov r0, #0
    vmov d1, r0, r0
    bl __lasm_log
    b .l735_9
.l735_7:
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    bpl .l735_10
    vrintm.f64 d16, d8
    vcmp.f64 d16, d8
    vmrs APSR_nzcv, fpscr
    bne .l735_11
    mov r1, #1
    mov r2, #0
    vmov d9, r2, r0
    str r1, [r4]
    b .l735_6
.l735_5:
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
    bne .l735_12
    mov r0, #0
    vmov d1, r0, r0
    bl __lasm_log
.l735_12:
    vneg.f64 d9, d0
    b .l735_6
.l735_8:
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
.l735_9:
    vmov.f64 d16, #-1.000000e+00
    vadd.f64 d16, d0, d16
    vmul.f64 d9, d16, d8
    b .l735_6
.l735_10:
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
    bpl .l735_13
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
    bmi .l735_6
    vcmp.f64 d17, #0
    vmrs APSR_nzcv, fpscr
    bne .l735_14
    mov r0, #0
    vmov d9, r0, r0
    b .l735_6
.l735_13:
    vmov.f64 d13, #1.500000e+01
    vcmp.f64 d8, d13
    vmrs APSR_nzcv, fpscr
    bpl .l735_15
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
.l735_16:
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
    bmi .l735_16
    b .l735_17
.l735_11:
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
    ble .l735_18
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
    b .l735_19
.l735_15:
    vmov d1, r0, r0
    vmov.f64 d10, #1.000000e+00
    vmov.f64 d0, d8
    vmov.f64 d11, d1
.l735_17:
    bl __lasm_stirling
    vcmp.f64 d8, d13
    vmov.f64 d9, d0
    vmrs APSR_nzcv, fpscr
    bge .l735_6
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
    b .l735_20
.l735_18:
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
.l735_19:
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
    bpl .l735_21
    vmov.f64 d19, #1.000000e+00
    movw r1, #0
    movt r1, #16800
    mov r2, #33554432
    vmov d20, r0, r0
    vmov.f64 d17, d19
    vmov.f64 d22, d20
    vmov d21, r2, r1
.l735_22:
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
    bmi .l735_22
    vmov d18, r6, r5
    vmul.f64 d19, d22, d18
.l735_21:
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
.l735_20:
    vadd.f64 d17, d17, d18
    vadd.f64 d17, d19, d17
    vadd.f64 d9, d16, d17
.l735_6:
    vmov.f64 d0, d9
    vpop {d8, d9, d10, d11, d12, d13}
    pop {r4, r5, r6, r7, r8, r9, r11, pc}
.l735_14:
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
    b .l735_20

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
    bmi .l736_0
    vcmp.f64 d8, #0
    mov r7, #1
    vmrs APSR_nzcv, fpscr
    bne .l736_0
    cmp r1, #0
    mvnmi r7, #0
.l736_0:
    movw r3, #0
    mov r6, #0
    movt r3, #32752
    str r7, [r4]
    vmov d17, r6, r3
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bmi .l736_1
    bgt .l736_1
    b .l736_2
.l736_1:
    movw r7, #0
    movt r7, #15504
    vmov d17, r6, r7
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l736_3
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    bne .l736_4
    mov r0, #0
    vmov d10, r0, r3
    b .l736_5
.l736_2:
    vmul.f64 d10, d8, d8
    b .l736_5
.l736_3:
    movw r2, #0
    mov r7, #0
    movt r2, #17328
    vmov d16, r7, r2
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    ble .l736_6
    bl log
    vmov.f64 d16, #-1.000000e+00
    vmov d17, r0, r1
    vadd.f64 d16, d17, d16
    vmul.f64 d10, d16, d8
    b .l736_5
.l736_6:
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    bpl .l736_7
    vrintm.f64 d16, d8
    vcmp.f64 d16, d8
    vmrs APSR_nzcv, fpscr
    bne .l736_8
    mov r0, #1
    mov r1, #0
    vmov d10, r1, r3
    str r0, [r4]
    b .l736_5
.l736_4:
    mov r1, r2
    bl log
    eor r1, r1, #-2147483648
    vmov d10, r0, r1
.l736_5:
    vmov r0, r1, d10
    add sp, sp, #72
    vpop {d8, d9, d10, d11, d12, d13}
    pop {r4, r5, r6, r7, r8, r9, r10, pc}
.l736_7:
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
    bpl .l736_9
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
    bmi .l736_5
    vcmp.f64 d17, #0
    vmrs APSR_nzcv, fpscr
    bne .l736_10
    vmov d10, r0, r0
    b .l736_5
.l736_9:
    vmov.f64 d9, #1.500000e+01
    vcmp.f64 d8, d9
    vmrs APSR_nzcv, fpscr
    bpl .l736_11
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
.l736_12:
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
    bmi .l736_12
    vmov r0, r1, d20
    b .l736_13
.l736_8:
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
    ble .l736_14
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
    b .l736_15
.l736_11:
    vmov.f64 d12, #1.000000e+00
    mov r1, #0
    vmov d11, r0, r0
    vmov.f64 d16, d8
.l736_13:
    vmov r2, r3, d16
    strd r0, r1, [sp]
    add r0, sp, #56
    bl __lasm_stirling
    vcmp.f64 d8, d9
    vldr d10, [sp, #56]
    vmrs APSR_nzcv, fpscr
    bge .l736_5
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
    b .l736_16
.l736_14:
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
.l736_15:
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
    bpl .l736_17
    vmov.f64 d19, #1.000000e+00
    movw r0, #0
    movt r0, #16800
    mov r1, #33554432
    vmov d20, r7, r7
    vmov.f64 d11, d19
    vmov.f64 d22, d20
    vmov d21, r1, r0
.l736_18:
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
    bmi .l736_18
    vmov d18, r6, r5
    vmul.f64 d8, d22, d18
.l736_17:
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
    b .l736_5
.l736_10:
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
.l736_16:
    vadd.f64 d16, d16, d19
    vadd.f64 d16, d17, d16
    vadd.f64 d10, d18, d16
    b .l736_5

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
    bpl .l739_0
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
.l739_1:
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
    beq .l739_2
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
.l739_2:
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
    beq .l739_3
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
.l739_3:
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
    bmi .l739_4
    add r2, r7, #1
    cmp r7, #90
    mov r7, r2
    bne .l739_1
.l739_4:
    cmp r5, #0
    beq .l739_5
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
    beq .l739_6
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
.l739_6:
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
    b .l739_5
.l739_0:
    movw r0, #0
    mov r2, #0
    movt r0, #17328
    vmov d16, r2, r0
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    bpl .l739_7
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
.l739_8:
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
    bgt .l739_9
    vcmp.f64 d19, d17
    vmrs APSR_nzcv, fpscr
    bmi .l739_9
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
    bne .l739_8
    b .l739_9
.l739_7:
    vmov.f64 d10, #1.000000e+00
    vmov d9, r2, r2
.l739_9:
    vmov.f64 d0, d8
    add r0, sp, #8
    mov r1, sp
    bl sincos
    cmp r4, #0
    beq .l739_10
    vldmia sp, {d16, d17}
    vadd.f64 d18, d17, d16
    vsub.f64 d16, d17, d16
    vneg.f64 d17, d18
    b .l739_11
.l739_10:
    vldr d16, [sp]
    vldr d18, [sp, #8]
    vsub.f64 d17, d18, d16
    vadd.f64 d16, d16, d18
.l739_11:
    cmp r5, #0
    beq .l739_12
    vmul.f64 d18, d10, d17
    vmla.f64 d18, d9, d16
    b .l739_13
.l739_12:
    vmul.f64 d18, d10, d16
    vmls.f64 d18, d9, d17
.l739_13:
    movw r0, #3543
    movw r1, #39789
    vmov.f64 d0, d8
    movt r0, #16354
    movt r1, #20546
    vmov d16, r1, r0
    vmul.f64 d9, d18, d16
    bl sqrt
    vdiv.f64 d9, d9, d0
.l739_5:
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
    bpl .l740_0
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
.l740_1:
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
    beq .l740_2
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
.l740_2:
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
    beq .l740_3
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
.l740_3:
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
    bmi .l740_4
    add r2, r6, #1
    cmp r6, #90
    mov r6, r2
    bne .l740_1
.l740_4:
    cmp r5, #0
    beq .l740_5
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
    beq .l740_6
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
.l740_6:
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
    b .l740_5
.l740_0:
    mov r7, r0
    movw r0, #0
    mov r2, #0
    movt r0, #17328
    vmov d16, r2, r0
    mov r6, r1
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    bpl .l740_7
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
.l740_8:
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
    bgt .l740_9
    vcmp.f64 d19, d17
    vmrs APSR_nzcv, fpscr
    bmi .l740_9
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
    bne .l740_8
    b .l740_9
.l740_7:
    vmov.f64 d10, #1.000000e+00
    vmov d9, r2, r2
.l740_9:
    add r2, sp, #16
    add r3, sp, #8
    mov r0, r7
    mov r1, r6
    bl sincos
    cmp r4, #0
    beq .l740_10
    vldr d16, [sp, #8]
    vldr d17, [sp, #16]
    vadd.f64 d18, d17, d16
    vsub.f64 d16, d17, d16
    vneg.f64 d17, d18
    b .l740_11
.l740_10:
    vldr d16, [sp, #8]
    vldr d18, [sp, #16]
    vsub.f64 d17, d18, d16
    vadd.f64 d16, d16, d18
.l740_11:
    cmp r5, #0
    beq .l740_12
    vmul.f64 d18, d10, d17
    vmla.f64 d18, d9, d16
    b .l740_13
.l740_12:
    vmul.f64 d18, d10, d16
    vmls.f64 d18, d9, d17
.l740_13:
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
.l740_5:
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
    bpl .l741_0
    vmov.f64 d0, d16
    mov r1, #0
    b __lasm_bessel
.l741_0:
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
    bpl .l742_0
    mov r1, r2
    mov r2, #0
    b __lasm_bessel
.l742_0:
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
    bpl .l743_0
    mov r1, #1044381696
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bpl .l743_1
    vmov.f64 d16, #5.000000e-01
    vmul.f64 d0, d8, d16
    b .l743_2
.l743_0:
    vcmp.f64 d8, d8
    vmrs APSR_nzcv, fpscr
    bvs .l743_3
    vmov r0, r1, d8
    mov r2, #0
    lsr r0, r1, #31
    mov r1, #0
    bfi r2, r0, #31, #1
    vmov d0, r1, r2
    b .l743_2
.l743_1:
    mov r0, #1
    mov r1, #0
    bl __lasm_bessel
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    vneg.f64 d16, d0
    vmovmi.f64 d0, d16
.l743_2:
    vpop {d8}
    pop {r11, pc}
.l743_3:
    vmov.f64 d0, d8
    b .l743_2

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
    bpl .l744_0
    mov r2, #1044381696
    vmov d17, r3, r2
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l744_1
    vmov.f64 d16, #5.000000e-01
    vmul.f64 d8, d8, d16
    b .l744_2
.l744_0:
    vcmp.f64 d8, d8
    vmrs APSR_nzcv, fpscr
    lsrvc r0, r2, #31
    movvc r1, #0
    bfivc r1, r0, #31, #1
    movvc r0, #0
    vpopvc {d8}
    popvc {r11, pc}
    b .l744_2
.l744_1:
    mov r2, #1
    bl __lasm_bessel
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    vmov d16, r0, r1
    eor r1, r1, #-2147483648
    vmov d17, r0, r1
    vmovmi.f64 d16, d17
    vmov.f64 d8, d16
.l744_2:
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
    beq .l745_0
    mov r0, #0
    mov r1, #1
    pop {r11, lr}
    b __lasm_bessel
.l745_0:
    vcmp.f64 d0, #0
    vmrs APSR_nzcv, fpscr
    movweq r0, #0
    movteq r0, #65520
    vmoveq d0, r12, r0
    popeq {r11, pc}
.l745_1:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    vmoveq d0, r0, r0
    popeq {r11, pc}
.l745_2:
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
    beq .l746_0
    mov r2, #0
    mov r3, #1
    pop {r4, r5, r11, lr}
    b __lasm_bessel
.l746_0:
    vcmp.f64 d16, #0
    vmrs APSR_nzcv, fpscr
    bne .l746_1
    movw r0, #0
    movt r0, #65520
    vmov d16, r12, r0
    b .l746_2
.l746_1:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bne .l746_3
    vmov d16, r0, r0
    b .l746_2
.l746_3:
    vcmp.f64 d16, #0
    movw r1, #0
    movt r1, #32760
    vmrs APSR_nzcv, fpscr
    vmov d17, r0, r1
    vmovmi.f64 d16, d17
.l746_2:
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
    beq .l747_0
    movw r0, #0
    movt r0, #15504
    vmov d16, r12, r0
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bpl .l747_1
    movw r0, #8699
    movw r1, #11544
    movt r0, #16377
    movt r1, #21572
    vmov d16, r1, r0
    vmov.f64 d17, #-1.000000e+00
    vmul.f64 d16, d0, d16
    vdiv.f64 d0, d17, d16
    pop {r11, pc}
.l747_0:
    vcmp.f64 d0, #0
    vmrs APSR_nzcv, fpscr
    movweq r0, #0
    movteq r0, #65520
    vmoveq d0, r12, r0
    popeq {r11, pc}
.l747_2:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    vmoveq d0, r0, r0
    popeq {r11, pc}
.l747_3:
    vcmp.f64 d0, #0
    movw r1, #0
    movt r1, #32760
    vmrs APSR_nzcv, fpscr
    vmov d16, r0, r1
    vmovmi.f64 d0, d16
    pop {r11, pc}
.l747_1:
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
    beq .l748_0
    movw r2, #0
    movt r2, #15504
    vmov d17, r12, r2
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l748_1
    movw r0, #8699
    movw r1, #11544
    movt r0, #16377
    movt r1, #21572
    vmov d17, r1, r0
    vmul.f64 d16, d16, d17
    vmov.f64 d17, #-1.000000e+00
    vdiv.f64 d16, d17, d16
    b .l748_2
.l748_0:
    vcmp.f64 d16, #0
    vmrs APSR_nzcv, fpscr
    bne .l748_3
    movw r0, #0
    movt r0, #65520
    vmov d16, r12, r0
    b .l748_2
.l748_1:
    mov r2, #1
    mov r3, #1
    pop {r4, r5, r11, lr}
    b __lasm_bessel
.l748_3:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bne .l748_4
    vmov d16, r0, r0
    b .l748_2
.l748_4:
    vcmp.f64 d16, #0
    movw r1, #0
    movt r1, #32760
    vmrs APSR_nzcv, fpscr
    vmov d17, r0, r1
    vmovmi.f64 d16, d17
.l748_2:
    vmov r0, r1, d16
    pop {r4, r5, r11, pc}

jn:
    push {r4, r5, r6, lr}
    vpush {d8, d9, d10, d11, d12, d13, d14}
    vcmp.f64 d0, d0
    vmov.f64 d16, d0
    vmrs APSR_nzcv, fpscr
    bvs .l749_0
    vneg.f64 d17, d16
    cmp r0, #0
    mov r4, r0
    rsbmi r4, r0, #0
    vselge.f64 d8, d16, d17
    cmp r4, #1
    bhi .l749_1
    cmp r0, #0
    beq .l749_2
    vmov.f64 d0, d8
    vpop {d8, d9, d10, d11, d12, d13, d14}
    pop {r4, r5, r6, lr}
    b j1
.l749_1:
    vmov r0, r1, d16
    bic r1, r1, #-2147483648
    orrs r2, r0, r1
    eor r1, r1, #267386880
    eor r1, r1, #1879048192
    movwne r2, #1
    orrs r0, r0, r1
    movwne r0, #1
    tst r2, r0
    bne .l749_3
    vmov r0, r1, d8
    mov r2, #0
    mov r0, #0
    tst r4, #1
    vmov d16, r0, r0
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d17, r0, r2
    vseleq.f64 d16, d16, d17
    b .l749_0
.l749_3:
    vmov s0, r4
    vabs.f64 d9, d16
    vcvt.f64.s32 d16, s0
    vcmp.f64 d9, d16
    vmrs APSR_nzcv, fpscr
    bge .l749_4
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
    blt .l749_5
    vmov.f64 d16, #1.000000e+00
    add r0, r0, #61
    vmov d12, r6, r6
.l749_6:
    sub r0, r0, #1
    cmp r0, r4
    vmov s0, r0
    vcvt.f64.s32 d17, s0
    vnmls.f64 d12, d10, d17
    vdiv.f64 d12, d16, d12
    bgt .l749_6
.l749_5:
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
.l749_7:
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
    bgt .l749_7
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
    bpl .l749_8
    vmov.f64 d16, #5.000000e-01
    vmul.f64 d0, d9, d16
    b .l749_9
.l749_2:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    vabs.f64 d0, d16
    vmov d17, r0, r1
    vcmp.f64 d0, d17
    vmrs APSR_nzcv, fpscr
    bpl .l749_10
    mov r1, #0
    vpop {d8, d9, d10, d11, d12, d13, d14}
    pop {r4, r5, r6, lr}
    b __lasm_bessel
.l749_4:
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
.l749_11:
    vmov.f64 d16, d0
    subs r0, r0, #1
    vmov s0, r1
    add r1, r1, #2
    vcvt.f64.s32 d17, s0
    vdiv.f64 d17, d17, d9
    vmov.f64 d0, d10
    vnmls.f64 d0, d16, d17
    vmov.f64 d10, d16
    bne .l749_11
.l749_12:
    vneg.f64 d16, d0
    tst r4, #1
    vcmp.f64 d8, #0
    vseleq.f64 d16, d0, d16
    vmrs APSR_nzcv, fpscr
    vmovpl.f64 d16, d0
    b .l749_0
.l749_10:
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    vmov d17, r0, r0
    vselvs.f64 d16, d16, d17
.l749_0:
    vmov.f64 d0, d16
    vpop {d8, d9, d10, d11, d12, d13, d14}
    pop {r4, r5, r6, pc}
.l749_8:
    vmov.f64 d0, d9
    mov r0, #1
    mov r1, #0
    bl __lasm_bessel
.l749_9:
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
    ble .l749_12
    vcmp.f64 d0, #0
    vmrs APSR_nzcv, fpscr
    beq .l749_12
    vmov.f64 d17, #-1.000000e+00
    mov r0, #0
    vmov d16, r0, r5
.l749_13:
    vadd.f64 d11, d11, d17
    vmul.f64 d0, d0, d16
    vcmp.f64 d11, #0
    vmrs APSR_nzcv, fpscr
    ble .l749_12
    vcmp.f64 d0, #0
    vmrs APSR_nzcv, fpscr
    bne .l749_13
    b .l749_12

jn.soft:
    push {r4, r5, r6, r7, r8, lr}
    vpush {d8, d9, d10, d11, d12, d13, d14}
    vmov d16, r2, r3
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    bvs .l750_0
    vneg.f64 d17, d16
    cmp r0, #0
    mov r6, r0
    rsbmi r6, r0, #0
    vselge.f64 d8, d16, d17
    cmp r6, #1
    bhi .l750_1
    cmp r0, #0
    beq .l750_2
    vmov r0, r1, d8
    vpop {d8, d9, d10, d11, d12, d13, d14}
    pop {r4, r5, r6, r7, r8, lr}
    b j1
.l750_1:
    bic r0, r3, #-2147483648
    orrs r1, r2, r0
    eor r0, r0, #267386880
    eor r0, r0, #1879048192
    movwne r1, #1
    orrs r0, r2, r0
    movwne r0, #1
    tst r1, r0
    bne .l750_3
    vmov r0, r1, d8
    mov r2, #0
    mov r0, #0
    tst r6, #1
    vmov d16, r0, r0
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d17, r0, r2
    vseleq.f64 d16, d16, d17
    b .l750_0
.l750_3:
    vmov s0, r6
    vabs.f64 d9, d16
    vcvt.f64.s32 d16, s0
    vcmp.f64 d9, d16
    vmrs APSR_nzcv, fpscr
    bge .l750_4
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
    blt .l750_5
    vmov.f64 d16, #1.000000e+00
    add r0, r0, #61
    vmov d11, r4, r4
.l750_6:
    sub r0, r0, #1
    cmp r0, r6
    vmov s0, r0
    vcvt.f64.s32 d17, s0
    vnmls.f64 d11, d12, d17
    vdiv.f64 d11, d16, d11
    bgt .l750_6
.l750_5:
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
.l750_7:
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
    bgt .l750_7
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
    bpl .l750_8
    vmov.f64 d16, #5.000000e-01
    vmul.f64 d16, d9, d16
    b .l750_9
.l750_2:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    vabs.f64 d17, d16
    vmov d18, r0, r1
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l750_10
    vmov r0, r1, d17
    mov r2, #0
    mov r3, #0
    vpop {d8, d9, d10, d11, d12, d13, d14}
    pop {r4, r5, r6, r7, r8, lr}
    b __lasm_bessel
.l750_4:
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
.l750_11:
    vmov s0, r0
    add r0, r0, #2
    subs r2, r2, #1
    vmov.f64 d18, d17
    vcvt.f64.s32 d17, s0
    vdiv.f64 d19, d17, d9
    vmov.f64 d17, d16
    vnmls.f64 d17, d18, d19
    vmov.f64 d16, d18
    bne .l750_11
.l750_12:
    vneg.f64 d16, d17
    tst r6, #1
    vcmp.f64 d8, #0
    vseleq.f64 d16, d17, d16
    vmrs APSR_nzcv, fpscr
    vmovpl.f64 d16, d17
    b .l750_0
.l750_10:
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    vmov d17, r0, r0
    vselvs.f64 d16, d16, d17
.l750_0:
    vmov r0, r1, d16
    vpop {d8, d9, d10, d11, d12, d13, d14}
    pop {r4, r5, r6, r7, r8, pc}
.l750_8:
    mov r0, r5
    mov r1, r4
    mov r2, #1
    mov r3, #0
    bl __lasm_bessel
    vmov d16, r0, r1
.l750_9:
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
    ble .l750_12
    vcmp.f64 d17, #0
    vmrs APSR_nzcv, fpscr
    beq .l750_12
    vmov.f64 d18, #-1.000000e+00
    mov r0, #0
    vmov d16, r0, r8
.l750_13:
    vadd.f64 d10, d10, d18
    vmul.f64 d17, d17, d16
    vcmp.f64 d10, #0
    vmrs APSR_nzcv, fpscr
    ble .l750_12
    vcmp.f64 d17, #0
    vmrs APSR_nzcv, fpscr
    bne .l750_13
    b .l750_12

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
    beq .l751_0
    vmov.f64 d0, d8
    bl y0
    vmov.f64 d9, d0
    vmov.f64 d0, d8
    bl y1
    cmp r4, #0
    beq .l751_1
    cmp r6, #2
    blo .l751_2
    movw r0, #0
    mov r1, #0
    movt r0, #65520
    vmov d16, r1, r0
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l751_2
    mov r0, #2
    mov r1, #2
.l751_3:
    vmov.f64 d17, d0
    cmp r1, r6
    vmov s0, r0
    vcvt.f64.s32 d18, s0
    vdiv.f64 d18, d18, d8
    vnmls.f64 d9, d17, d18
    bhs .l751_4
    vcmp.f64 d9, d16
    add r0, r0, #2
    add r1, r1, #1
    vmov.f64 d0, d9
    vmov.f64 d9, d17
    vmrs APSR_nzcv, fpscr
    bgt .l751_3
    b .l751_2
.l751_0:
    vcmp.f64 d8, #0
    mov r0, #0
    vmrs APSR_nzcv, fpscr
    bne .l751_5
    movw r1, #0
    movt r1, #65520
    vmov d16, r0, r1
    b .l751_6
.l751_5:
    movw r1, #0
    movt r1, #32752
    vmov d16, r0, r1
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    bne .l751_7
    vmov d16, r0, r0
    b .l751_6
.l751_4:
    vmov.f64 d0, d9
.l751_2:
    vneg.f64 d16, d0
    cmp r5, #-2147483647
    vseleq.f64 d9, d16, d0
    b .l751_1
.l751_7:
    vcmp.f64 d8, #0
    movw r0, #0
    movt r0, #32760
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov d17, r1, r0
    vmov.f64 d16, d8
    vmovmi.f64 d16, d17
.l751_6:
    vneg.f64 d17, d16
    cmp r5, #-2147483647
    vcmp.f64 d8, #0
    vseleq.f64 d17, d17, d16
    vmrs APSR_nzcv, fpscr
    vseleq.f64 d9, d17, d16
.l751_1:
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
    beq .l752_0
    mov r0, r6
    mov r1, r5
    bl y0
    vmov d9, r0, r1
    mov r0, r6
    mov r1, r5
    bl y1
    cmp r7, #0
    beq .l752_1
    vmov d16, r0, r1
    cmp r4, #2
    blo .l752_2
    movw r0, #0
    mov r1, #0
    movt r0, #65520
    vmov d17, r1, r0
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    ble .l752_2
    mov r0, #2
    mov r1, #2
.l752_3:
    vmov s0, r0
    cmp r1, r4
    vmov.f64 d18, d16
    vcvt.f64.s32 d16, s0
    vdiv.f64 d16, d16, d8
    vnmls.f64 d9, d18, d16
    bhs .l752_4
    vcmp.f64 d9, d17
    add r0, r0, #2
    add r1, r1, #1
    vmov.f64 d16, d9
    vmov.f64 d9, d18
    vmrs APSR_nzcv, fpscr
    bgt .l752_3
    b .l752_2
.l752_0:
    vcmp.f64 d8, #0
    mov r0, #0
    vmrs APSR_nzcv, fpscr
    bne .l752_5
    movw r1, #0
    movt r1, #65520
    vmov d16, r0, r1
    b .l752_6
.l752_5:
    movw r1, #0
    movt r1, #32752
    vmov d16, r0, r1
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    bne .l752_7
    vmov d16, r0, r0
    b .l752_6
.l752_4:
    vmov.f64 d16, d9
.l752_2:
    vneg.f64 d17, d16
    cmp r8, #-2147483647
    b .l752_8
.l752_7:
    vcmp.f64 d8, #0
    movw r0, #0
    movt r0, #32760
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov d17, r1, r0
    vmov.f64 d16, d8
    vmovmi.f64 d16, d17
.l752_6:
    vneg.f64 d17, d16
    cmp r8, #-2147483647
    vcmp.f64 d8, #0
    vseleq.f64 d17, d17, d16
    vmrs APSR_nzcv, fpscr
.l752_8:
    vseleq.f64 d9, d17, d16
.l752_1:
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
    beq .l765_0
    push {r11, lr}
    vmov d1, r0, r0
    bl __lasm_log
    pop {r11, lr}
    b .l765_1
.l765_0:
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
.l765_1:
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
    bpl .l807_0
    push {r11, lr}
    vmov.f64 d0, d16
    mov r0, #0
    mov r1, #0
    bl __lasm_bessel
    pop {r11, lr}
    b .l807_1
.l807_0:
    vcmp.f32 s0, s0
    vmrs APSR_nzcv, fpscr
    vmov d16, r0, r0
    vselvs.f64 d0, d17, d16
.l807_1:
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
    bpl .l808_0
    push {r11, lr}
    vmov r0, r1, d17
    mov r2, #0
    mov r3, #0
    bl __lasm_bessel
    vmov d16, r0, r1
    pop {r11, lr}
    b .l808_1
.l808_0:
    vcmp.f32 s0, s0
    vmrs APSR_nzcv, fpscr
    vmov d17, r0, r0
    vselvs.f64 d16, d16, d17
.l808_1:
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
    beq .l850_0
    vmov d1, r12, r12
    bl __lasm_log
    pop {r11, pc}
.l850_0:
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
.l857_0:
    movw r1, #0
    vabs.f64 d16, d0
    movt r1, #32752
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l857_1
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
.l857_1:
    vmul.f64 d0, d0, d0
    bx lr

logbl.soft:
    vmov d16, r0, r1
    mov r0, #0
    vcmp.f64 d16, #0
    vmrs APSR_nzcv, fpscr
    bne .l858_0
    movw r1, #0
    movt r1, #65520
    vmov d16, r0, r1
    b .l858_1
.l858_0:
    movw r1, #0
    vabs.f64 d17, d16
    movt r1, #32752
    vmov d18, r0, r1
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l858_2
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
    b .l858_1
.l858_2:
    vmul.f64 d16, d16, d16
.l858_1:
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
.l861_0:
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
.l862_0:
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
    bvs .l880_0
    vcmp.f64 d0, d1
    vmrs APSR_nzcv, fpscr
    bne .l880_1
.l880_2:
    vmov.f64 d0, d1
    bx lr
.l880_1:
    vcmp.f64 d0, #0
    vmrs APSR_nzcv, fpscr
    bne .l880_3
    vmov r0, r1, d1
    lsr r0, r1, #31
    mov r1, #0
    bfi r1, r0, #31, #1
    mov r0, #1
    vmov d0, r0, r1
    bx lr
.l880_3:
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
    b .l880_2
.l880_0:
    vadd.f64 d1, d0, d1
    b .l880_2

nextafterl.soft:
    vmov d16, r2, r3
    vmov d17, r0, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bvs .l881_0
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    beq .l881_1
    vcmp.f64 d17, #0
    vmrs APSR_nzcv, fpscr
    lsreq r0, r3, #31
    moveq r1, #0
    bfieq r1, r0, #31, #1
    moveq r0, #1
    bxeq lr
.l881_2:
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
.l881_1:
    vmov r0, r1, d16
    bx lr
.l881_0:
    vadd.f64 d16, d17, d16
    b .l881_1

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
    bne .l885_0
    bx lr
.l885_0:
    movw r0, #0
    mov r1, #0
    movt r0, #32752
    vabs.f64 d16, d0
    vmov d17, r1, r0
    mvn r0, #-2147483648
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l885_1:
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
    bne .l886_0
    bx lr
.l886_0:
    movw r0, #0
    mov r1, #0
    movt r0, #32752
    vabs.f64 d17, d16
    vmov d18, r1, r0
    mvn r0, #-2147483648
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l886_1:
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
    bpl .l889_0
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
.l889_0:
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
    bpl .l890_0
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
.l890_0:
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
    bne .l898_0
    bx lr
.l898_0:
    movw r2, #0
    vabs.f64 d16, d0
    movt r2, #32752
    vmov d17, r1, r2
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l898_1:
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
    beq .l899_0
    movw r0, #0
    vabs.f64 d17, d16
    movt r0, #32752
    vmov d18, r3, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l899_0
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
.l899_0:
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
.l900_0:
    movw r0, #0
    movt r0, #32752
    vmov d18, r1, r0
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bne .l900_1
    vmov r0, r1, d0
    mov r2, #0
    lsr r0, r1, #31
    mov r1, #0
    bfi r2, r0, #31, #1
    vmov d0, r1, r2
    bx lr
.l900_1:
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
.l901_0:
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
.l901_1:
    vsub.f64 d16, d16, d18
    lsr r1, r1, #31
    vmov r0, r2, d16
    bfi r2, r1, #31, #1
    mov r1, r2
    bx lr

j0l:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    vabs.f64 d16, d0
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l902_0
    vmov.f64 d0, d16
    mov r1, #0
    b __lasm_bessel
.l902_0:
    vcmp.f64 d0, d0
    vmrs APSR_nzcv, fpscr
    vmov d16, r0, r0
    vselvs.f64 d0, d0, d16
    bx lr

j0l.soft:
    movw r2, #0
    mov r3, #0
    movt r2, #32752
    vmov d16, r3, r2
    mov r2, r1
    bfc r2, #31, #1
    vmov d17, r0, r2
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bpl .l903_0
    mov r1, r2
    mov r2, #0
    b __lasm_bessel
.l903_0:
    vmov d16, r0, r1
    vmov d17, r3, r3
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    vselvs.f64 d16, d16, d17
    vmov r0, r1, d16
    bx lr

j1l:
    b j1

y0l:
    b y0

y1l:
    b y1

jnl:
    b jn

ynl:
    b yn

nexttoward:
    vcmp.f64 d0, d1
    vmrs APSR_nzcv, fpscr
    bvs .l909_0
    vcmp.f64 d0, d1
    vmrs APSR_nzcv, fpscr
    bne .l909_1
.l909_2:
    vmov.f64 d0, d1
    bx lr
.l909_1:
    vcmp.f64 d0, #0
    vmrs APSR_nzcv, fpscr
    bne .l909_3
    vmov r0, r1, d1
    lsr r0, r1, #31
    mov r1, #0
    bfi r1, r0, #31, #1
    mov r0, #1
    vmov d0, r0, r1
    bx lr
.l909_3:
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
    b .l909_2
.l909_0:
    vadd.f64 d1, d0, d1
    b .l909_2

nexttoward.soft:
    vmov d16, r2, r3
    vmov d17, r0, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bvs .l910_0
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    beq .l910_1
    vcmp.f64 d17, #0
    vmrs APSR_nzcv, fpscr
    lsreq r0, r3, #31
    moveq r1, #0
    bfieq r1, r0, #31, #1
    moveq r0, #1
    bxeq lr
.l910_2:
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
.l910_1:
    vmov r0, r1, d16
    bx lr
.l910_0:
    vadd.f64 d16, d17, d16
    b .l910_1

nexttowardl:
    vcmp.f64 d0, d1
    vmrs APSR_nzcv, fpscr
    bvs .l911_0
    vcmp.f64 d0, d1
    vmrs APSR_nzcv, fpscr
    bne .l911_1
.l911_2:
    vmov.f64 d0, d1
    bx lr
.l911_1:
    vcmp.f64 d0, #0
    vmrs APSR_nzcv, fpscr
    bne .l911_3
    vmov r0, r1, d1
    lsr r0, r1, #31
    mov r1, #0
    bfi r1, r0, #31, #1
    mov r0, #1
    vmov d0, r0, r1
    bx lr
.l911_3:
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
    b .l911_2
.l911_0:
    vadd.f64 d1, d0, d1
    b .l911_2

nexttowardl.soft:
    vmov d16, r2, r3
    vmov d17, r0, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bvs .l912_0
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    beq .l912_1
    vcmp.f64 d17, #0
    vmrs APSR_nzcv, fpscr
    lsreq r0, r3, #31
    moveq r1, #0
    bfieq r1, r0, #31, #1
    moveq r0, #1
    bxeq lr
.l912_2:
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
.l912_1:
    vmov r0, r1, d16
    bx lr
.l912_0:
    vadd.f64 d16, d17, d16
    b .l912_1

nexttowardf:
    vcmp.f32 s0, s0
    vmrs APSR_nzcv, fpscr
    vcvt.f64.f32 d16, s0
    vcmpvc.f64 d1, d1
    vmrsvc APSR_nzcv, fpscr
    bvc .l913_0
    vadd.f64 d16, d16, d1
    vcvt.f32.f64 s2, d16
    b .l913_1
.l913_0:
    vcmp.f64 d16, d1
    vmrs APSR_nzcv, fpscr
    bne .l913_2
    vcvt.f32.f64 s2, d1
    b .l913_1
.l913_2:
    vcmp.f64 d16, d1
    movw r0, :lower16:.l913_3
    movt r0, :upper16:.l913_3
    vmrs APSR_nzcv, fpscr
    addmi r0, r0, #4
    vldr s2, [r0]
    vcmp.f32 s2, s0
    vmrs APSR_nzcv, fpscr
    beq .l913_1
    vcmp.f32 s0, #0
    vmrs APSR_nzcv, fpscr
    vmoveq r0, s2
    moveq r1, #1
    bfieq r0, r1, #0, #31
    vmoveq s0, r0
    bxeq lr
.l913_4:
    vcmp.f32 s2, s0
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov s4, r1
    mov r2, #0
    vmov r0, s0
    vcmp.f32 s0, s4
    mvn r3, #0
    movwgt r2, #1
    vmrs APSR_nzcv, fpscr
    movwle r1, #1
    teq r1, r2
    movwne r3, #1
    add r0, r3, r0
    vmov s2, r0
.l913_1:
    vmov.f32 s0, s2
    bx lr
    .section .rodata
    .balign 4
.l913_3:
    .long 0xff800000, 0x7f800000
    .balign 4

nexttowardf.soft:
    vmov s0, r0
    vmov d16, r2, r3
    vcmp.f32 s0, s0
    vmrs APSR_nzcv, fpscr
    vcvt.f64.f32 d17, s0
    vcmpvc.f64 d16, d16
    vmrsvc APSR_nzcv, fpscr
    bvc .l914_0
    vadd.f64 d16, d17, d16
    b .l914_1
.l914_0:
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bne .l914_2
.l914_1:
    vcvt.f32.f64 s2, d16
.l914_3:
    vmov r0, s2
    bx lr
.l914_2:
    vcmp.f64 d17, d16
    movw r1, :lower16:.l914_4
    movt r1, :upper16:.l914_4
    vmrs APSR_nzcv, fpscr
    addmi r1, r1, #4
    vldr s2, [r1]
    vcmp.f32 s2, s0
    vmrs APSR_nzcv, fpscr
    beq .l914_3
    vcmp.f32 s0, #0
    vmrs APSR_nzcv, fpscr
    vmoveq r0, s2
    moveq r1, #1
    bfieq r0, r1, #0, #31
    bxeq lr
.l914_5:
    vcmp.f32 s2, s0
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov s4, r1
    mov r2, #0
    mvn r3, #0
    vcmp.f32 s0, s4
    movwgt r2, #1
    vmrs APSR_nzcv, fpscr
    movwle r1, #1
    teq r1, r2
    movwne r3, #1
    add r0, r3, r0
    vmov s2, r0
    b .l914_3
    .section .rodata
    .balign 4
.l914_4:
    .long 0xff800000, 0x7f800000
    .balign 4

remquol:
    b remquo

remquol.soft:
    ldr r12, [sp]
    str r12, [sp]
    b remquo

sincosl:
    b sincos

lgammal_r:
    b lgamma_r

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
    bvc .l927_0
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
    bne .l927_1
    vsub.f64 d22, d1, d1
    b .l927_2
.l927_1:
    vcmp.f64 d1, d1
    mov r7, #1
    vmrs APSR_nzcv, fpscr
    bvs .l927_3
    vsub.f64 d22, d1, d1
    vcmp.f64 d22, d22
    vmrs APSR_nzcv, fpscr
    bvc .l927_3
.l927_2:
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
.l927_3:
    vsub.f64 d22, d2, d2
    vcmp.f64 d2, d2
    vmrs APSR_nzcv, fpscr
    bvs .l927_4
    vcmp.f64 d22, d22
    vmrs APSR_nzcv, fpscr
    bvc .l927_4
    vsub.f64 d23, d3, d3
    b .l927_5
.l927_4:
    vcmp.f64 d3, d3
    vmrs APSR_nzcv, fpscr
    bvs .l927_6
    vsub.f64 d23, d3, d3
    vcmp.f64 d23, d23
    vmrs APSR_nzcv, fpscr
    bvc .l927_6
.l927_5:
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
.l927_7:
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
.l927_8:
    pop {r4, r5, r6, r7, r11, lr}
.l927_0:
    vmov.f64 d0, d17
    vmov.f64 d1, d16
    bx lr
.l927_6:
    cmp r7, #0
    beq .l927_7
    vcmp.f64 d21, d21
    vmrs APSR_nzcv, fpscr
    bvs .l927_9
    vsub.f64 d21, d21, d21
    vcmp.f64 d21, d21
    vmrs APSR_nzcv, fpscr
    bvs .l927_10
.l927_9:
    vcmp.f64 d20, d20
    vmrs APSR_nzcv, fpscr
    bvs .l927_11
    vsub.f64 d20, d20, d20
    vcmp.f64 d20, d20
    vmrs APSR_nzcv, fpscr
    bvs .l927_10
.l927_11:
    vcmp.f64 d19, d19
    vmrs APSR_nzcv, fpscr
    bvs .l927_12
    vsub.f64 d19, d19, d19
    vcmp.f64 d19, d19
    vmrs APSR_nzcv, fpscr
    bvs .l927_10
.l927_12:
    vcmp.f64 d18, d18
    vmrs APSR_nzcv, fpscr
    bvs .l927_8
    vsub.f64 d18, d18, d18
    vcmp.f64 d18, d18
    vmrs APSR_nzcv, fpscr
    bvc .l927_8
.l927_10:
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
    b .l927_7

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
    bvc .l928_0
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
    bne .l928_1
    vsub.f64 d26, d18, d18
    b .l928_2
.l928_1:
    vcmp.f64 d18, d18
    mov r8, #1
    vmrs APSR_nzcv, fpscr
    bvs .l928_3
    vsub.f64 d26, d18, d18
    vcmp.f64 d26, d26
    vmrs APSR_nzcv, fpscr
    bvc .l928_3
.l928_2:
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
.l928_3:
    vsub.f64 d26, d17, d17
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    bvs .l928_4
    vcmp.f64 d26, d26
    vmrs APSR_nzcv, fpscr
    bvc .l928_4
    vsub.f64 d27, d16, d16
    b .l928_5
.l928_4:
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    bvs .l928_6
    vsub.f64 d27, d16, d16
    vcmp.f64 d27, d27
    vmrs APSR_nzcv, fpscr
    bvc .l928_6
.l928_5:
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
.l928_7:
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
.l928_0:
    vstr d21, [r0]
    vstr d20, [r0, #8]
    pop {r4, r5, r6, r7, r8, pc}
.l928_6:
    cmp r8, #0
    beq .l928_7
    vcmp.f64 d25, d25
    vmrs APSR_nzcv, fpscr
    bvs .l928_8
    vsub.f64 d25, d25, d25
    vcmp.f64 d25, d25
    vmrs APSR_nzcv, fpscr
    bvs .l928_9
.l928_8:
    vcmp.f64 d24, d24
    vmrs APSR_nzcv, fpscr
    bvs .l928_10
    vsub.f64 d24, d24, d24
    vcmp.f64 d24, d24
    vmrs APSR_nzcv, fpscr
    bvs .l928_9
.l928_10:
    vcmp.f64 d23, d23
    vmrs APSR_nzcv, fpscr
    bvs .l928_11
    vsub.f64 d23, d23, d23
    vcmp.f64 d23, d23
    vmrs APSR_nzcv, fpscr
    bvs .l928_9
.l928_11:
    vcmp.f64 d22, d22
    vmrs APSR_nzcv, fpscr
    bvs .l928_0
    vsub.f64 d22, d22, d22
    vcmp.f64 d22, d22
    vmrs APSR_nzcv, fpscr
    bvc .l928_0
.l928_9:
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
    b .l928_7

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
    beq .l929_0
    bvs .l929_0
    b .l929_1
.l929_1:
    vsub.f64 d16, d0, d0
    vcmp.f64 d16, d16
    vmov.f64 d12, d10
    vmov.f64 d13, d11
    vmrs APSR_nzcv, fpscr
    bvs .l929_0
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
.l929_0:
    vcmp.f64 d15, d14
    vmrs APSR_nzcv, fpscr
    vselgt.f64 d0, d15, d14
    vcmp.f64 d0, #0
    vmrs APSR_nzcv, fpscr
    beq .l929_2
    bvs .l929_2
    b .l929_3
.l929_3:
    vsub.f64 d16, d0, d0
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    bvs .l929_2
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
.l929_2:
    vmul.f64 d15, d13, d13
    vmla.f64 d15, d12, d12
    vcmp.f64 d15, #0
    vmrs APSR_nzcv, fpscr
    beq .l929_4
    vsub.f64 d17, d9, d9
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    vsub.f64 d16, d8, d8
    vcmpvc.f64 d16, d16
    vmrsvc APSR_nzcv, fpscr
    bvc .l929_4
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
.l929_4:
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
    bvs .l929_5
.l929_6:
    vmov.f64 d0, d14
    add sp, sp, #8
    vpop {d8, d9, d10, d11, d12, d13, d14, d15}
    pop {r4, pc}
.l929_5:
    vcmp.f64 d15, #0
    vmrs APSR_nzcv, fpscr
    bne .l929_7
    vcmp.f64 d8, d8
    vmrs APSR_nzcv, fpscr
    vcmpvs.f64 d9, d9
    vmrsvs APSR_nzcv, fpscr
    bvs .l929_7
    vmov r0, r1, d13
    lsr r0, r1, #31
    movw r1, #0
    movt r1, #32752
    bfi r1, r0, #31, #1
    mov r0, #0
    vmov d16, r0, r1
    vmul.f64 d1, d16, d8
    vmul.f64 d14, d16, d9
    b .l929_6
.l929_7:
    vsub.f64 d16, d9, d9
    vcmp.f64 d9, d9
    vmrs APSR_nzcv, fpscr
    bvs .l929_8
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    bvc .l929_8
    vsub.f64 d17, d13, d13
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    bvc .l929_9
    b .l929_10
.l929_8:
    vsub.f64 d17, d13, d13
    vcmp.f64 d17, d8
    vmrs APSR_nzcv, fpscr
    bvs .l929_10
    vsub.f64 d18, d8, d8
    vcmp.f64 d18, d18
    vmrs APSR_nzcv, fpscr
    bvc .l929_10
.l929_9:
    vsub.f64 d17, d12, d12
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    bvs .l929_11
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
    b .l929_6
.l929_11:
    vsub.f64 d17, d13, d13
.l929_10:
    vcmp.f64 d13, d13
    vmrs APSR_nzcv, fpscr
    bvs .l929_12
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    bvc .l929_12
    vcmp.f64 d16, d16
    b .l929_13
.l929_12:
    vsub.f64 d18, d12, d12
    vcmp.f64 d18, d18
    vmrs APSR_nzcv, fpscr
    bvc .l929_6
    vcmp.f64 d16, d12
.l929_13:
    vmrs APSR_nzcv, fpscr
    bvs .l929_6
    vsub.f64 d16, d8, d8
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    bvs .l929_6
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
    b .l929_6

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
    beq .l930_0
    bvs .l930_0
    b .l930_1
.l930_1:
    vsub.f64 d17, d16, d16
    vcmp.f64 d17, d17
    vmov.f64 d12, d10
    vmov.f64 d13, d11
    vmrs APSR_nzcv, fpscr
    bvs .l930_0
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
.l930_0:
    vcmp.f64 d14, d15
    vmrs APSR_nzcv, fpscr
    vselgt.f64 d16, d14, d15
    vcmp.f64 d16, #0
    vmrs APSR_nzcv, fpscr
    beq .l930_2
    bvs .l930_2
    b .l930_3
.l930_3:
    vsub.f64 d17, d16, d16
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    bvs .l930_2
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
.l930_2:
    vmul.f64 d15, d13, d13
    vmla.f64 d15, d12, d12
    vcmp.f64 d15, #0
    vmrs APSR_nzcv, fpscr
    beq .l930_4
    vsub.f64 d17, d9, d9
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    vsub.f64 d16, d8, d8
    vcmpvc.f64 d16, d16
    vmrsvc APSR_nzcv, fpscr
    bvc .l930_4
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
.l930_4:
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
    bvs .l930_5
.l930_6:
    vstr d14, [r7]
    vstr d16, [r7, #8]
    add sp, sp, #8
    vpop {d8, d9, d10, d11, d12, d13, d14, d15}
    pop {r4, r5, r6, r7, r11, pc}
.l930_5:
    vcmp.f64 d15, #0
    vmrs APSR_nzcv, fpscr
    bne .l930_7
    vcmp.f64 d8, d8
    vmrs APSR_nzcv, fpscr
    vcmpvs.f64 d9, d9
    vmrsvs APSR_nzcv, fpscr
    bvs .l930_7
    vmov r0, r1, d13
    lsr r0, r1, #31
    movw r1, #0
    movt r1, #32752
    bfi r1, r0, #31, #1
    mov r0, #0
    vmov d17, r0, r1
    vmul.f64 d16, d17, d8
    vmul.f64 d14, d17, d9
    b .l930_6
.l930_7:
    vsub.f64 d17, d9, d9
    vcmp.f64 d9, d9
    vmrs APSR_nzcv, fpscr
    bvs .l930_8
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    bvc .l930_8
    vsub.f64 d18, d13, d13
    vcmp.f64 d18, d18
    vmrs APSR_nzcv, fpscr
    bvc .l930_9
    b .l930_10
.l930_8:
    vsub.f64 d18, d13, d13
    vcmp.f64 d18, d8
    vmrs APSR_nzcv, fpscr
    bvs .l930_10
    vsub.f64 d19, d8, d8
    vcmp.f64 d19, d19
    vmrs APSR_nzcv, fpscr
    bvc .l930_10
.l930_9:
    vsub.f64 d18, d12, d12
    vcmp.f64 d18, d18
    vmrs APSR_nzcv, fpscr
    bvs .l930_11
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
    b .l930_6
.l930_11:
    vsub.f64 d18, d13, d13
.l930_10:
    vcmp.f64 d13, d13
    vmrs APSR_nzcv, fpscr
    bvs .l930_12
    vcmp.f64 d18, d18
    vmrs APSR_nzcv, fpscr
    bvc .l930_12
    vcmp.f64 d17, d17
    b .l930_13
.l930_12:
    vsub.f64 d19, d12, d12
    vcmp.f64 d19, d19
    vmrs APSR_nzcv, fpscr
    bvc .l930_6
    vcmp.f64 d17, d12
.l930_13:
    vmrs APSR_nzcv, fpscr
    bvs .l930_6
    vsub.f64 d17, d8, d8
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    bvs .l930_6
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
    b .l930_6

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
    bvc .l931_0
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
    bne .l931_1
    vsub.f32 s5, s1, s1
    b .l931_2
.l931_1:
    vcmp.f32 s1, s1
    mov r12, #1
    vmrs APSR_nzcv, fpscr
    bvs .l931_3
    vsub.f32 s5, s1, s1
    vcmp.f32 s5, s5
    vmrs APSR_nzcv, fpscr
    bvc .l931_3
.l931_2:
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
.l931_3:
    vsub.f32 s5, s2, s2
    vcmp.f32 s2, s2
    vmrs APSR_nzcv, fpscr
    bvs .l931_4
    vcmp.f32 s5, s5
    vmrs APSR_nzcv, fpscr
    bvc .l931_4
    vsub.f32 s7, s3, s3
    b .l931_5
.l931_4:
    vcmp.f32 s3, s3
    vmrs APSR_nzcv, fpscr
    bvs .l931_6
    vsub.f32 s7, s3, s3
    vcmp.f32 s7, s7
    vmrs APSR_nzcv, fpscr
    bvc .l931_6
.l931_5:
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
.l931_7:
    vmul.f32 s4, s3, s0
    movw r0, #0
    movt r0, #32640
    vmul.f32 s0, s2, s0
    vmla.f32 s4, s2, s1
    vmls.f32 s0, s3, s1
    vmov s2, r0
    vmul.f32 s4, s4, s2
    vmul.f32 s6, s0, s2
.l931_8:
    pop {r4, lr}
.l931_0:
    vmov.f32 s0, s6
    vmov.f32 s1, s4
    bx lr
.l931_6:
    cmp r12, #0
    beq .l931_7
    vcmp.f32 s14, s14
    vmrs APSR_nzcv, fpscr
    bvs .l931_9
    vsub.f32 s14, s14, s14
    vcmp.f32 s14, s14
    vmrs APSR_nzcv, fpscr
    bvs .l931_10
.l931_9:
    vcmp.f32 s12, s12
    vmrs APSR_nzcv, fpscr
    bvs .l931_11
    vsub.f32 s12, s12, s12
    vcmp.f32 s12, s12
    vmrs APSR_nzcv, fpscr
    bvs .l931_10
.l931_11:
    vcmp.f32 s10, s10
    vmrs APSR_nzcv, fpscr
    bvs .l931_12
    vsub.f32 s10, s10, s10
    vcmp.f32 s10, s10
    vmrs APSR_nzcv, fpscr
    bvs .l931_10
.l931_12:
    vcmp.f32 s8, s8
    vmrs APSR_nzcv, fpscr
    bvs .l931_8
    vsub.f32 s8, s8, s8
    vcmp.f32 s8, s8
    vmrs APSR_nzcv, fpscr
    bvc .l931_8
.l931_10:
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
    b .l931_7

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
    bvc .l932_0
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
    bne .l932_1
    vsub.f32 s5, s4, s4
    b .l932_2
.l932_1:
    vcmp.f32 s4, s4
    mov r7, #1
    vmrs APSR_nzcv, fpscr
    bvs .l932_3
    vsub.f32 s5, s4, s4
    vcmp.f32 s5, s5
    vmrs APSR_nzcv, fpscr
    bvc .l932_3
.l932_2:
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
    b .l932_4
.l932_3:
    mov r12, r2
    mov lr, r1
.l932_4:
    vsub.f32 s5, s2, s2
    vcmp.f32 s2, s2
    vmrs APSR_nzcv, fpscr
    bvs .l932_5
    vcmp.f32 s5, s5
    vmrs APSR_nzcv, fpscr
    bvc .l932_5
    vsub.f32 s7, s0, s0
    b .l932_6
.l932_5:
    vcmp.f32 s0, s0
    vmrs APSR_nzcv, fpscr
    bvs .l932_7
    vsub.f32 s7, s0, s0
    vcmp.f32 s7, s7
    vmrs APSR_nzcv, fpscr
    bvc .l932_7
.l932_6:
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
.l932_8:
    vmul.f32 s8, s0, s6
    movw r1, #0
    movt r1, #32640
    vmul.f32 s6, s2, s6
    vmla.f32 s8, s2, s4
    vmls.f32 s6, s0, s4
    vmov s0, r1
    vmul.f32 s8, s8, s0
    vmul.f32 s10, s6, s0
.l932_0:
    vstr s10, [r0]
    vstr s8, [r0, #4]
    pop {r4, r5, r6, r7, r11, pc}
.l932_7:
    cmp r7, #0
    beq .l932_8
    vcmp.f32 s3, s3
    vmrs APSR_nzcv, fpscr
    bvs .l932_9
    vsub.f32 s3, s3, s3
    vcmp.f32 s3, s3
    vmrs APSR_nzcv, fpscr
    bvs .l932_10
.l932_9:
    vcmp.f32 s1, s1
    vmrs APSR_nzcv, fpscr
    bvs .l932_11
    vsub.f32 s1, s1, s1
    vcmp.f32 s1, s1
    vmrs APSR_nzcv, fpscr
    bvs .l932_10
.l932_11:
    vcmp.f32 s14, s14
    vmrs APSR_nzcv, fpscr
    bvs .l932_12
    vsub.f32 s14, s14, s14
    vcmp.f32 s14, s14
    vmrs APSR_nzcv, fpscr
    bvs .l932_10
.l932_12:
    vcmp.f32 s12, s12
    vmrs APSR_nzcv, fpscr
    bvs .l932_0
    vsub.f32 s12, s12, s12
    vcmp.f32 s12, s12
    vmrs APSR_nzcv, fpscr
    bvc .l932_0
.l932_10:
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
    b .l932_8

__lasm_divsc3:
    vmul.f32 s8, s3, s3
    vmla.f32 s8, s2, s2
    vcmp.f32 s8, #0
    vmrs APSR_nzcv, fpscr
    beq .l933_0
    vsub.f32 s4, s1, s1
    vsub.f32 s6, s0, s0
    vcmp.f32 s6, s4
    vmrs APSR_nzcv, fpscr
    bvs .l933_1
.l933_0:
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
    bvs .l933_2
.l933_3:
    vmov.f32 s0, s6
    vmov.f32 s1, s4
    bx lr
.l933_2:
    vcmp.f32 s8, #0
    vmrs APSR_nzcv, fpscr
    bne .l933_4
    vcmp.f32 s1, s1
    vmrs APSR_nzcv, fpscr
    vcmpvs.f32 s0, s0
    vmrsvs APSR_nzcv, fpscr
    bvs .l933_4
    vmov r0, s2
    movw r1, #0
    movt r1, #32640
    bfi r0, r1, #0, #31
    vmov s2, r0
    vmul.f32 s4, s2, s1
    vmul.f32 s6, s2, s0
    b .l933_3
.l933_4:
    vsub.f32 s8, s0, s0
    vcmp.f32 s0, s0
    vmrs APSR_nzcv, fpscr
    bvs .l933_5
    vcmp.f32 s8, s8
    vmrs APSR_nzcv, fpscr
    bvc .l933_5
    vsub.f32 s10, s2, s2
    vcmp.f32 s10, s10
    vmrs APSR_nzcv, fpscr
    bvc .l933_6
    b .l933_7
.l933_5:
    vsub.f32 s10, s2, s2
    vcmp.f32 s10, s1
    vmrs APSR_nzcv, fpscr
    bvs .l933_7
    vsub.f32 s12, s1, s1
    vcmp.f32 s12, s12
    vmrs APSR_nzcv, fpscr
    bvc .l933_7
.l933_6:
    vsub.f32 s10, s3, s3
    vcmp.f32 s10, s10
    vmrs APSR_nzcv, fpscr
    bvs .l933_8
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
    b .l933_3
.l933_1:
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
    b .l933_0
.l933_8:
    vsub.f32 s10, s2, s2
.l933_7:
    vcmp.f32 s2, s2
    vmrs APSR_nzcv, fpscr
    bvs .l933_9
    vcmp.f32 s10, s10
    vmrs APSR_nzcv, fpscr
    bvc .l933_9
    vcmp.f32 s8, s8
    b .l933_10
.l933_9:
    vsub.f32 s12, s3, s3
    vcmp.f32 s12, s12
    vmrs APSR_nzcv, fpscr
    bvc .l933_3
    vcmp.f32 s8, s3
.l933_10:
    vmrs APSR_nzcv, fpscr
    vsubvc.f32 s8, s1, s1
    vcmpvc.f32 s8, s8
    vmrsvc APSR_nzcv, fpscr
    bvs .l933_3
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
    b .l933_3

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
    beq .l934_0
    vsub.f32 s8, s2, s2
    vsub.f32 s10, s4, s4
    vcmp.f32 s10, s8
    vmrs APSR_nzcv, fpscr
    bvs .l934_1
.l934_0:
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
    bvs .l934_2
.l934_3:
    vstr s10, [r0]
    vstr s8, [r0, #4]
    pop {r11, pc}
.l934_2:
    vcmp.f32 s12, #0
    vmrs APSR_nzcv, fpscr
    bne .l934_4
    vcmp.f32 s2, s2
    vmrs APSR_nzcv, fpscr
    vcmpvs.f32 s4, s4
    vmrsvs APSR_nzcv, fpscr
    bvs .l934_4
    movw r1, #0
    movt r1, #32640
    bfi r3, r1, #0, #31
    vmov s0, r3
    vmul.f32 s8, s0, s2
    vmul.f32 s10, s0, s4
    b .l934_3
.l934_4:
    vsub.f32 s12, s4, s4
    vcmp.f32 s4, s4
    vmrs APSR_nzcv, fpscr
    bvs .l934_5
    vcmp.f32 s12, s12
    vmrs APSR_nzcv, fpscr
    bvc .l934_5
    vsub.f32 s14, s6, s6
    vcmp.f32 s14, s14
    vmrs APSR_nzcv, fpscr
    bvc .l934_6
    b .l934_7
.l934_5:
    vsub.f32 s14, s6, s6
    vcmp.f32 s14, s2
    vmrs APSR_nzcv, fpscr
    bvs .l934_7
    vsub.f32 s1, s2, s2
    vcmp.f32 s1, s1
    vmrs APSR_nzcv, fpscr
    bvc .l934_7
.l934_6:
    vsub.f32 s14, s0, s0
    vcmp.f32 s14, s14
    vmrs APSR_nzcv, fpscr
    bvs .l934_8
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
    b .l934_3
.l934_1:
    vcmp.f32 s10, s10
    and r1, r1, #-2147483648
    vmrs APSR_nzcv, fpscr
    vcmp.f32 s8, s8
    vmov s14, r1
    vselvs.f32 s4, s4, s14
    vmrs APSR_nzcv, fpscr
    andvc r2, r2, #-2147483648
    vmovvc s2, r2
    b .l934_0
.l934_8:
    vsub.f32 s14, s6, s6
.l934_7:
    vcmp.f32 s6, s6
    vmrs APSR_nzcv, fpscr
    bvs .l934_9
    vcmp.f32 s14, s14
    vmrs APSR_nzcv, fpscr
    bvc .l934_9
    vcmp.f32 s12, s12
    b .l934_10
.l934_9:
    vsub.f32 s1, s0, s0
    vcmp.f32 s1, s1
    vmrs APSR_nzcv, fpscr
    bvc .l934_3
    vcmp.f32 s12, s0
.l934_10:
    vmrs APSR_nzcv, fpscr
    vsubvc.f32 s12, s2, s2
    vcmpvc.f32 s12, s12
    vmrsvc APSR_nzcv, fpscr
    bvs .l934_3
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
    b .l934_3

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
.l946_0:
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
.l947_0:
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
.l948_0:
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
.l951_0:
    mov r2, r0
    mov r0, #0
.l951_1:
    tst r1, #1
    addne r0, r0, r2
    lsl r2, r2, #1
    lsrs r1, r1, #1
    bne .l951_1
    bx lr

ffs:
    cmp r0, #0
    moveq r0, #0
    bxeq lr
.l958_0:
    rsb r1, r0, #0
    mov r2, #16
    and r1, r1, r0
    mov r0, #0
.l958_1:
    rsb r3, r2, #32
    lsrs r3, r1, r3
    mov r3, #0
    moveq r3, r2
    add r0, r3, r0
    lsl r1, r1, r3
    lsrs r2, r2, #1
    bne .l958_1
    rsb r0, r0, #32
    bx lr

ffsll:
    orrs r2, r0, r1
    moveq r0, #0
    bxeq lr
.l959_0:
    push {r11, lr}
    bl __ctzdi2
    add r0, r0, #1
    pop {r11, pc}

ffsl:
    cmp r0, #0
    moveq r0, #0
    bxeq lr
.l960_0:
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
    movw r0, :lower16:__lasm_alphabet
    movt r0, :upper16:__lasm_alphabet
    ldr r0, [r0]
    cmp r0, #1
    bne .l968_0
    movw r1, :lower16:__lasm_lower
    movw r2, :lower16:__lasm_own_case
    mov r0, #0
    movt r1, :upper16:__lasm_lower
    movt r2, :upper16:__lasm_own_case
.l968_1:
    mov r3, #73
    cmn r0, #201
    ldrne r3, [r1, -r0, lsl #2]
    str r3, [r2, -r0, lsl #2]
    sub r0, r0, #1
    cmn r0, #384
    bne .l968_1
    b .l968_2
.l968_0:
    movw r2, :lower16:__lasm_lower
    movt r2, :upper16:__lasm_lower
.l968_2:
    movw r0, :lower16:__lasm_lower_at
    add r1, r2, #512
    movt r0, :upper16:__lasm_lower_at
    str r1, [r0]
    bx lr

__ctype_toupper_loc:
    movw r0, :lower16:__lasm_alphabet
    movt r0, :upper16:__lasm_alphabet
    ldr r0, [r0]
    cmp r0, #1
    bne .l969_0
    movw r1, :lower16:__lasm_own_case
    movw r12, :lower16:__lasm_upper
    mov r0, #0
    movt r1, :upper16:__lasm_own_case
    movt r12, :upper16:__lasm_upper
.l969_1:
    mov r2, #105
    cmn r0, #233
    ldrne r2, [r12, -r0, lsl #2]
    add r3, r1, #1536
    str r2, [r3, -r0, lsl #2]
    sub r0, r0, #1
    cmn r0, #384
    bne .l969_1
    b .l969_2
.l969_0:
    movw r3, :lower16:__lasm_upper
    movt r3, :upper16:__lasm_upper
.l969_2:
    movw r0, :lower16:__lasm_upper_at
    add r1, r3, #512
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

__lasm_own_case:
    .zero 3072
    .balign 4

__lasm_deliver:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #132
    mov r4, r0
    mov r0, #140
    mov r5, r1
    mul r1, r4, r0
    movw r0, :lower16:__lasm_actions
    movt r0, :upper16:__lasm_actions
    ldr r7, [r0, r1]!
    cmp r7, #1
    beq .l977_0
    ldrd r2, r3, [r0, #4]
    cmp r4, #31
    ldr r1, [r0, #132]
    bgt .l977_1
    cmp r7, #0
    bne .l977_1
    movw r0, #0
    mov r1, #1
    movt r0, #4350
    tst r1, r0, lsr r4
    bne .l977_0
    b .l977_2
.l977_1:
    cmp r7, #0
    beq .l977_2
    movw r9, :lower16:__lasm_mask
    tst r1, #1073741824
    movt r9, :upper16:__lasm_mask
    ldrd r10, r11, [r9]
    orr r3, r3, r11
    orr r2, r2, r10
    bne .l977_3
    sub r6, r4, #1
    mov r12, #1
    subs lr, r4, #33
    lsl r6, r12, r6
    movwpl r6, #0
    orr r2, r2, r6
    rsb r6, r4, #33
    lsr r6, r12, r6
    lslpl r6, r12, lr
    orr r3, r3, r6
.l977_3:
    cmn r1, #1
    strd r2, r3, [r9]
    movle r2, #0
    strle r2, [r0]
    tst r1, #4
    bne .l977_4
    mov r0, r4
    blx r7
    b .l977_5
.l977_4:
    add r8, sp, #4
    mov r1, #0
    add r0, r8, #4
    mov r2, #124
    bl memset
    mov r0, #1
    mov r1, r8
    str r0, [sp, #20]
    mov r2, #0
    str r0, [sp, #16]
    mov r0, r4
    str r5, [sp, #12]
    str r4, [sp, #4]
    blx r7
.l977_5:
    strd r10, r11, [r9]
.l977_0:
    add sp, sp, #132
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l977_2:
    add r0, r4, #128
    bl _exit

__lasm_deliver_waiting:
    push {r4, r5, r6, r7, r11, lr}
    movw r7, :lower16:__lasm_mask
    movw r5, :lower16:__lasm_pending
    movt r5, :upper16:__lasm_pending
    movt r7, :upper16:__lasm_mask
    ldm r7, {r0, r3}
    ldr r1, [r5, #4]
    ldr r2, [r5]
    bic r4, r1, r3
    bic r3, r2, r0
    orrs r0, r3, r4
    beq .l978_0
    mov r6, #1
.l978_1:
    rbit r0, r3
    rbit r4, r4
    clz r0, r0
    clz r4, r4
    add r0, r0, #1
    cmp r3, #0
    addeq r0, r4, #33
    sub r3, r0, #1
    subs r4, r0, #33
    lsl r3, r6, r3
    movwpl r3, #0
    bic r2, r2, r3
    rsb r3, r0, #33
    cmp r4, #0
    lsr r3, r6, r3
    lslpl r3, r6, r4
    bic r3, r1, r3
    mvn r1, #5
    strd r2, r3, [r5]
    bl __lasm_deliver
    ldm r7, {r0, r3}
    ldr r1, [r5, #4]
    ldr r2, [r5]
    bic r4, r1, r3
    bic r3, r2, r0
    orrs r0, r3, r4
    bne .l978_1
.l978_0:
    pop {r4, r5, r6, r7, r11, pc}

__lasm_send:
    push {r4, r5, r6, r7, r11, lr}
    cmp r0, #65
    blo .l979_0
    movw r0, :lower16:__lasm_errno
    mov r1, #22
    movt r0, :upper16:__lasm_errno
    mvn r4, #0
    str r1, [r0]
    b .l979_1
.l979_0:
    mov r4, #0
    cmp r0, #0
    beq .l979_1
    movw r3, :lower16:__lasm_mask
    sub r2, r0, #1
    movt r3, :upper16:__lasm_mask
    mov r12, #1
    ldr r6, [r3]
    subs r7, r0, #33
    ldr r5, [r3, #4]
    rsb r3, r0, #33
    lsl r2, r12, r2
    lsr r3, r12, r3
    movwpl r2, #0
    lslpl r3, r12, r7
    and r6, r6, r2
    and r7, r5, r3
    orrs r7, r6, r7
    beq .l979_2
    mov r1, #140
    mul r0, r0, r1
    movw r1, :lower16:__lasm_actions
    movt r1, :upper16:__lasm_actions
    ldr r0, [r1, r0]
    cmp r0, #1
    beq .l979_1
    movw r0, :lower16:__lasm_pending
    movt r0, :upper16:__lasm_pending
    ldrd r6, r7, [r0]
    orr r3, r7, r3
    orr r2, r6, r2
    strd r2, r3, [r0]
    b .l979_1
.l979_2:
    bl __lasm_deliver
    bl __lasm_deliver_waiting
.l979_1:
    mov r0, r4
    pop {r4, r5, r6, r7, r11, pc}

raise:
    mvn r1, #5
    b __lasm_send

getpid:
    mov r0, #1
    bx lr

kill:
    add r0, r0, #1
    cmp r0, #2
    bhi .l982_0
    mov r0, r1
    mov r1, #0
    b __lasm_send
.l982_0:
    movw r0, :lower16:__lasm_errno
    mov r1, #3
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mvn r0, #0
    bx lr

__lasm_raise_abort:
    movw r0, :lower16:__lasm_mask
    movt r0, :upper16:__lasm_mask
    ldr r1, [r0]
    bic r1, r1, #32
    str r1, [r0]
    mov r0, #6
    mvn r1, #5
    b __lasm_send

sigaction:
    push {r4, r5, r6, r7, r8, r9, r11, lr}
    sub sp, sp, #144
    mov r5, r0
    sub r0, r0, #65
    cmn r0, #64
    blo .l984_0
    mov r4, r2
    mov r6, r1
    cmp r1, #0
    beq .l984_1
    cmp r5, #19
    cmpne r5, #9
    bne .l984_2
.l984_0:
    movw r0, :lower16:__lasm_errno
    mov r1, #22
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mvn r0, #0
    b .l984_3
.l984_1:
    movw r0, :lower16:__lasm_actions
    mov r1, #140
    movt r0, :upper16:__lasm_actions
    mov r2, #140
    mla r1, r5, r1, r0
    mov r0, sp
    bl memcpy
    b .l984_4
.l984_2:
    movw r8, :lower16:__lasm_actions
    mov r9, #140
    movt r8, :upper16:__lasm_actions
    mov r0, sp
    mla r7, r5, r9, r8
    mov r2, #140
    mov r1, r7
    bl memcpy
    mov r0, r7
    mov r1, r6
    mov r2, #140
    bl memcpy
    mul r0, r5, r9
    ldr r2, [r6, #4]
    movw r3, #65279
    ldr r1, [r6, #8]
    movt r3, #65531
    and r2, r2, r3
    str r2, [r7, #4]
    str r1, [r7, #8]
    ldr r0, [r8, r0]
    cmp r0, #1
    bne .l984_5
    movw r2, :lower16:__lasm_pending
    sub r0, r5, #1
    mov r1, #1
    movt r2, :upper16:__lasm_pending
    ldrd r6, r7, [r2]
    lsl r0, r1, r0
    subs r3, r5, #33
    movwpl r0, #0
    cmp r3, #0
    bic r0, r6, r0
    rsb r6, r5, #33
    lsr r6, r1, r6
    lslpl r6, r1, r3
    bic r1, r7, r6
    strd r0, r1, [r2]
.l984_5:
    movw r0, :lower16:__lasm_on_abort
    movw r1, :lower16:__lasm_raise_abort
    movt r0, :upper16:__lasm_on_abort
    movt r1, :upper16:__lasm_raise_abort
    str r1, [r0]
.l984_4:
    cmp r4, #0
    beq .l984_6
    mov r1, sp
    mov r0, r4
    mov r2, #140
    bl memcpy
.l984_6:
    mov r0, #0
.l984_3:
    add sp, sp, #144
    pop {r4, r5, r6, r7, r8, r9, r11, pc}

__lasm_signal:
    push {r4, r5, r6, r7, r8, lr}
    sub sp, sp, #280
    mov r4, r0
    add r0, sp, #140
    add r0, r0, #4
    mov r5, r2
    mov r6, r1
    mov r1, #0
    mov r2, #136
    bl memset
    cmn r6, #1
    str r5, [sp, #272]
    str r6, [sp, #140]
    beq .l985_0
    add r1, sp, #140
    mov r2, sp
    mov r0, r4
    bl sigaction
    mov r1, r0
    ldr r0, [sp]
    cmp r1, #0
    mvnne r0, #0
    b .l985_1
.l985_0:
    movw r0, :lower16:__lasm_errno
    mov r1, #22
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mvn r0, #0
.l985_1:
    add sp, sp, #280
    pop {r4, r5, r6, r7, r8, pc}

signal:
    mov r2, #268435456
    b __lasm_signal

bsd_signal:
    mov r2, #268435456
    b __lasm_signal

__sysv_signal:
    mov r2, #-1073741824
    b __lasm_signal

sysv_signal:
    mov r2, #-1073741824
    b __lasm_signal

sigemptyset:
    mov r1, #0
    mov r2, #0
.l990_0:
    str r1, [r0, r2, lsl #2]
    add r2, r2, #1
    cmp r2, #32
    bne .l990_0
    mov r0, #0
    bx lr

sigfillset:
    mov r1, #0
    mvn r2, #0
.l991_0:
    str r2, [r0, r1, lsl #2]
    add r1, r1, #1
    cmp r1, #32
    bne .l991_0
    mov r0, #0
    bx lr

sigaddset:
    sub r2, r1, #65
    cmn r2, #65
    bhi .l992_0
    movw r0, :lower16:__lasm_errno
    mov r1, #22
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mvn r0, #0
    bx lr
.l992_0:
    push {r4, r5, r11, lr}
    sub r3, r1, #1
    mov r12, #1
    subs r2, r1, #33
    rsb r1, r1, #33
    lsl r3, r12, r3
    ldrd r4, r5, [r0]
    movwpl r3, #0
    lsr r1, r12, r1
    cmp r2, #0
    orr r4, r4, r3
    lslpl r1, r12, r2
    orr r5, r1, r5
    strd r4, r5, [r0]
    mov r0, #0
    pop {r4, r5, r11, pc}

sigdelset:
    sub r2, r1, #65
    cmn r2, #65
    bhi .l993_0
    movw r0, :lower16:__lasm_errno
    mov r1, #22
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mvn r0, #0
    bx lr
.l993_0:
    push {r4, r5, r11, lr}
    sub r3, r1, #1
    mov r12, #1
    subs r2, r1, #33
    rsb r1, r1, #33
    lsl r3, r12, r3
    ldrd r4, r5, [r0]
    movwpl r3, #0
    lsr r1, r12, r1
    cmp r2, #0
    bic r4, r4, r3
    lslpl r1, r12, r2
    bic r5, r5, r1
    strd r4, r5, [r0]
    mov r0, #0
    pop {r4, r5, r11, pc}

sigismember:
    sub r2, r1, #65
    cmn r2, #65
    bhi .l994_0
    movw r0, :lower16:__lasm_errno
    mov r1, #22
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mvn r0, #0
    bx lr
.l994_0:
    ldm r0, {r0, r3}
    sub r2, r1, #1
    lsr r0, r0, r2
    rsb r2, r1, #33
    subs r1, r1, #33
    orr r0, r0, r3, lsl r2
    lsrpl r0, r3, r1
    and r0, r0, #1
    bx lr

sigpending:
    mov r1, #0
    mov r2, #0
.l995_0:
    str r1, [r0, r2, lsl #2]
    add r2, r2, #1
    cmp r2, #32
    bne .l995_0
    movw r1, :lower16:__lasm_pending
    movt r1, :upper16:__lasm_pending
    ldrd r2, r3, [r1]
    strd r2, r3, [r0]
    mov r0, #0
    bx lr

sigprocmask:
    push {r4, r5, r6, lr}
    movw r3, :lower16:__lasm_mask
    cmp r1, #0
    movt r3, :upper16:__lasm_mask
    ldrd r4, r5, [r3]
    beq .l996_0
    cmp r0, #2
    bhi .l996_1
    ldr r6, [r1]
    cmp r0, #1
    ldr r1, [r1, #4]
    beq .l996_2
    cmp r0, #0
    orreq r6, r6, r4
    orreq r1, r1, r5
    b .l996_3
.l996_1:
    movw r0, :lower16:__lasm_errno
    mov r1, #22
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mvn r0, #0
    pop {r4, r5, r6, pc}
.l996_2:
    bic r6, r4, r6
    bic r1, r5, r1
.l996_3:
    movw r0, #65279
    movt r0, #65531
    and r0, r6, r0
    strd r0, r1, [r3]
.l996_0:
    cmp r2, #0
    beq .l996_4
    mov r0, #0
    mov r1, #0
.l996_5:
    str r0, [r2, r1, lsl #2]
    add r1, r1, #1
    cmp r1, #32
    bne .l996_5
    strd r4, r5, [r2]
.l996_4:
    bl __lasm_deliver_waiting
    mov r0, #0
    pop {r4, r5, r6, pc}

pthread_sigmask:
    push {r11, lr}
    bl sigprocmask
    cmp r0, #0
    movwne r0, #22
    pop {r11, pc}

__lasm_keep_mask:
    cmp r1, #0
    movwne r1, #1
    str r1, [r0]
    movwne r1, :lower16:__lasm_mask
    movtne r1, :upper16:__lasm_mask
    ldrdne r2, r3, [r1]
    strdne r2, r3, [r0, #4]
    mov r0, #0
    bx lr

siglongjmp:
    mov r5, r0
    ldr r0, [r0, #256]
    mov r4, r1
    cmp r0, #0
    beq .l999_0
    ldr r1, [r5, #264]
    movw r2, :lower16:__lasm_mask
    ldr r0, [r5, #260]
    movt r2, :upper16:__lasm_mask
    strd r0, r1, [r2]
    bl __lasm_deliver_waiting
.l999_0:
    mov r0, r5
    mov r1, r4
    bl longjmp

__lasm_actions:
    .zero 9100
    .balign 4

__lasm_mask:
    .long 0, 0
    .balign 4

__lasm_pending:
    .long 0, 0
    .balign 4

_ZSt9terminatev:
    movw r0, :lower16:__lasm_terminate
    movt r0, :upper16:__lasm_terminate
    ldr r0, [r0]
    cmp r0, #0
    bne .l1003_0
    movw r0, :lower16:.l1003_1
    mov r1, #2
    movt r0, :upper16:.l1003_1
    bl fputs
    bl abort
.l1003_0:
    blx r0
    bl abort
    .section .rodata
.l1003_1:
    .asciz "terminate called without an active exception\n"
    .balign 4

_ZSt13set_terminatePFvvE:
    movw r1, :lower16:__lasm_terminate
    movt r1, :upper16:__lasm_terminate
    ldr r2, [r1]
    str r0, [r1]
    movw r0, :lower16:abort
    movt r0, :upper16:abort
    cmp r2, #0
    movne r0, r2
    bx lr

_ZSt13get_terminatev:
    movw r0, :lower16:__lasm_terminate
    movt r0, :upper16:__lasm_terminate
    ldr r1, [r0]
    movw r0, :lower16:abort
    movt r0, :upper16:abort
    cmp r1, #0
    movne r0, r1
    bx lr

_ZSt15set_new_handlerPFvvE:
    movw r2, :lower16:__lasm_no_memory
    movt r2, :upper16:__lasm_no_memory
    ldr r1, [r2]
    str r0, [r2]
    mov r0, r1
    bx lr

_ZSt15get_new_handlerv:
    movw r0, :lower16:__lasm_no_memory
    movt r0, :upper16:__lasm_no_memory
    ldr r0, [r0]
    bx lr

__lasm_threw:
    mov r5, r0
    movw r0, :lower16:__lasm_terminate
    movt r0, :upper16:__lasm_terminate
    ldr r0, [r0]
    cmp r0, #0
    blne _ZSt9terminatev
    movw r0, :lower16:.l1008_0
    mov r4, r1
    movt r0, :upper16:.l1008_0
    mov r1, #2
    bl fputs
    mov r0, r5
    mov r1, #2
    bl fputs
    movw r0, :lower16:.l1008_1
    mov r1, #2
    movt r0, :upper16:.l1008_1
    bl fputs
    mov r0, r4
    mov r1, #2
    bl fputs
    movw r0, :lower16:.l1008_2
    mov r1, #2
    movt r0, :upper16:.l1008_2
    bl fputs
    bl abort
    .section .rodata
.l1008_0:
    .asciz "terminate called after throwing an instance of 'std::"
.l1008_1:
    .asciz "'\n  what():  "
.l1008_2:
    .asciz "\n"
    .balign 4

__lasm_new:
    push {r4, r5, r6, r7, r11, lr}
    mov r6, r0
    cmp r0, #0
    movw r7, :lower16:__lasm_no_memory
    addeq r6, r6, #1
    mov r4, r2
    mov r5, r1
    movt r7, :upper16:__lasm_no_memory
.l1009_0:
    cmp r5, #17
    blo .l1009_1
    mov r0, r5
    mov r1, r6
    bl aligned_alloc
    b .l1009_2
.l1009_1:
    mov r0, r6
    bl malloc
.l1009_2:
    cmp r0, #0
    bne .l1009_3
    ldr r1, [r7]
    cmp r4, #0
    beq .l1009_4
    cmp r1, #0
    beq .l1009_3
.l1009_4:
    cmp r1, #0
    beq .l1009_5
    blx r1
    b .l1009_0
.l1009_3:
    pop {r4, r5, r6, r7, r11, pc}
.l1009_5:
    movw r0, :lower16:.l1009_6
    movw r1, :lower16:.l1009_7
    movt r0, :upper16:.l1009_6
    movt r1, :upper16:.l1009_7
    bl __lasm_threw
    .section .rodata
.l1009_6:
    .asciz "bad_alloc"
.l1009_7:
    .asciz "std::bad_alloc"
    .balign 4

_Znwj:
    mov r1, #0
    mov r2, #0
    b __lasm_new

_Znaj:
    mov r1, #0
    mov r2, #0
    b __lasm_new

_ZnwjRKSt9nothrow_t:
    mov r1, #0
    mov r2, #1
    b __lasm_new

_ZnajRKSt9nothrow_t:
    mov r1, #0
    mov r2, #1
    b __lasm_new

_ZnwjSt11align_val_t:
    mov r2, #0
    b __lasm_new

_ZnajSt11align_val_t:
    mov r2, #0
    b __lasm_new

_ZnwjSt11align_val_tRKSt9nothrow_t:
    mov r2, #1
    b __lasm_new

_ZnajSt11align_val_tRKSt9nothrow_t:
    mov r2, #1
    b __lasm_new

_ZdlPv:
    b free

_ZdaPv:
    b free

_ZdlPvj:
    b free

_ZdaPvj:
    b free

_ZdlPvRKSt9nothrow_t:
    b free

_ZdaPvRKSt9nothrow_t:
    b free

_ZdlPvSt11align_val_t:
    b free

_ZdaPvSt11align_val_t:
    b free

_ZdlPvjSt11align_val_t:
    b free

_ZdaPvjSt11align_val_t:
    b free

__cxa_pure_virtual:
    movw r0, :lower16:.l1028_0
    mov r1, #2
    movt r0, :upper16:.l1028_0
    bl fputs
    bl _ZSt9terminatev
    .section .rodata
.l1028_0:
    .asciz "pure virtual method called\n"
    .balign 4

__cxa_deleted_virtual:
    movw r0, :lower16:.l1029_0
    mov r1, #2
    movt r0, :upper16:.l1029_0
    bl fputs
    bl _ZSt9terminatev
    .section .rodata
.l1029_0:
    .asciz "deleted virtual method called\n"
    .balign 4

__cxa_bad_cast:
    movw r0, :lower16:.l1030_0
    movw r1, :lower16:.l1030_1
    movt r0, :upper16:.l1030_0
    movt r1, :upper16:.l1030_1
    bl __lasm_threw
    .section .rodata
.l1030_0:
    .asciz "bad_cast"
.l1030_1:
    .asciz "std::bad_cast"
    .balign 4

__cxa_bad_typeid:
    movw r0, :lower16:.l1031_0
    movw r1, :lower16:.l1031_1
    movt r0, :upper16:.l1031_0
    movt r1, :upper16:.l1031_1
    bl __lasm_threw
    .section .rodata
.l1031_0:
    .asciz "bad_typeid"
.l1031_1:
    .asciz "std::bad_typeid"
    .balign 4

__cxa_throw_bad_array_new_length:
    movw r0, :lower16:.l1032_0
    movw r1, :lower16:.l1032_1
    movt r0, :upper16:.l1032_0
    movt r1, :upper16:.l1032_1
    bl __lasm_threw
    .section .rodata
.l1032_0:
    .asciz "bad_array_new_length"
.l1032_1:
    .asciz "std::bad_array_new_length"
    .balign 4

_ZSt17__throw_bad_allocv:
    movw r0, :lower16:.l1033_0
    movw r1, :lower16:.l1033_1
    movt r0, :upper16:.l1033_0
    movt r1, :upper16:.l1033_1
    bl __lasm_threw
    .section .rodata
.l1033_0:
    .asciz "bad_alloc"
.l1033_1:
    .asciz "std::bad_alloc"
    .balign 4

_ZSt28__throw_bad_array_new_lengthv:
    bl __cxa_throw_bad_array_new_length

_ZSt25__throw_bad_function_callv:
    movw r0, :lower16:.l1035_0
    movt r0, :upper16:.l1035_0
    mov r1, r0
    bl __lasm_threw
    .section .rodata
.l1035_0:
    .asciz "bad_function_call"
    .balign 4

_ZSt20__throw_length_errorPKc:
    mov r1, r0
    movw r0, :lower16:.l1036_0
    movt r0, :upper16:.l1036_0
    bl __lasm_threw
    .section .rodata
.l1036_0:
    .asciz "length_error"
    .balign 4

_ZSt19__throw_logic_errorPKc:
    mov r1, r0
    movw r0, :lower16:.l1037_0
    movt r0, :upper16:.l1037_0
    bl __lasm_threw
    .section .rodata
.l1037_0:
    .asciz "logic_error"
    .balign 4

_ZSt20__throw_out_of_rangePKc:
    mov r1, r0
    movw r0, :lower16:.l1038_0
    movt r0, :upper16:.l1038_0
    bl __lasm_threw
    .section .rodata
.l1038_0:
    .asciz "out_of_range"
    .balign 4

_ZSt24__throw_out_of_range_fmtPKcz:
    sub sp, sp, #12
    push {r4, r5}
    sub sp, sp, #516
    mov r12, r0
    add r0, sp, #524
    add r4, sp, #4
    stm r0, {r1, r2, r3}
    add r3, sp, #524
    mov r0, r4
    mov r1, #512
    mov r2, r12
    str r3, [sp]
    bl vsnprintf
    movw r0, :lower16:.l1039_0
    mov r1, r4
    movt r0, :upper16:.l1039_0
    bl __lasm_threw
    .section .rodata
.l1039_0:
    .asciz "out_of_range"
    .balign 4

_Unwind_Resume:
    bl _ZSt9terminatev

__cxa_begin_catch:
    bl _ZSt9terminatev

__cxa_end_catch:
    bl _ZSt9terminatev

__cxa_rethrow:
    bl _ZSt9terminatev

__gxx_personality_v0:
    bl _ZSt9terminatev

__cxa_end_cleanup:
    bl _ZSt9terminatev

_ZNKSt9type_infoeqERKS_:
    ldr r1, [r1, #4]
    ldr r0, [r0, #4]
    cmp r0, r1
    beq .l1046_0
    ldrb r3, [r0]
    mov r2, #0
    cmp r3, #42
    beq .l1046_1
    push {r11, lr}
    bl strcmp
    clz r0, r0
    lsr r2, r0, #5
    pop {r11, lr}
    b .l1046_1
.l1046_0:
    mov r2, #1
.l1046_1:
    mov r0, r2
    bx lr

__lasm_bases:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #12
    mov r4, r0
    movw r0, :lower16:_ZTVN10__cxxabiv120__si_class_type_infoE
    ldr r8, [sp, #52]
    movt r0, :upper16:_ZTVN10__cxxabiv120__si_class_type_infoE
    ldr r10, [sp, #48]
    add r7, r0, #8
    mov r9, r3
    mov r11, r2
    mov r6, r1
.l1047_0:
    ldr r1, [r4, #8]
    ldr r0, [r6, #4]
    ldr r1, [r1, #4]
    cmp r0, r1
    beq .l1047_1
    ldrb r2, [r0]
    cmp r2, #42
    beq .l1047_2
    bl strcmp
    cmp r0, #0
    beq .l1047_1
.l1047_2:
    ldr r0, [r4]
    cmp r0, r11
    bne .l1047_3
    ldr r1, [r4, #4]
    ldr r0, [r6, #4]
    ldr r1, [r1, #4]
    cmp r0, r1
    beq .l1047_4
    ldrb r2, [r0]
    cmp r2, #42
    beq .l1047_3
    bl strcmp
    cmp r0, #0
    bne .l1047_3
    b .l1047_4
.l1047_1:
    ldr r0, [r4, #16]
    cmp r0, r11
    beq .l1047_5
    ldr r0, [r4, #24]
    str r11, [r4, #16]
    add r0, r0, #1
    str r0, [r4, #24]
    mov r0, #0
    b .l1047_6
.l1047_5:
    ldr r0, [r4, #28]
.l1047_6:
    mov r10, #1
    mov r9, r11
    orr r0, r0, r8
    str r0, [r4, #28]
.l1047_3:
    ldr r0, [r6]
    cmp r0, r7
    bne .l1047_7
    ldr r6, [r6, #8]
    b .l1047_0
.l1047_7:
    movw r1, :lower16:_ZTVN10__cxxabiv121__vmi_class_type_infoE
    movt r1, :upper16:_ZTVN10__cxxabiv121__vmi_class_type_infoE
    add r1, r1, #8
    cmp r0, r1
    bne .l1047_8
    ldr r0, [r6, #12]
    cmp r0, #0
    beq .l1047_8
    mov r7, #0
.l1047_9:
    add r1, r6, r7, lsl #3
    mov r5, r10
    ldr r2, [r1, #20]
    ldr r1, [r1, #16]
    tst r2, #1
    ldrne r3, [r11]
    asr r0, r2, #8
    ldrne r0, [r3, r0]
    cmp r8, #0
    mov r3, r8
    movwne r3, #1
    ubfx r2, r2, #1, #1
    cmp r10, #0
    and r3, r3, r2
    movwne r5, #1
    and r2, r5, r2
    strd r2, r3, [sp]
    add r2, r11, r0
    mov r0, r4
    mov r3, r9
    bl __lasm_bases
    ldr r0, [r6, #12]
    add r7, r7, #1
    cmp r7, r0
    blo .l1047_9
    b .l1047_8
.l1047_4:
    cmp r9, #0
    cmpne r10, #0
    beq .l1047_10
    ldr r0, [r4, #12]
    cmp r0, r9
    ldrne r0, [r4, #20]
    strne r9, [r4, #12]
    addne r0, r0, #1
    strne r0, [r4, #20]
.l1047_10:
    ldr r0, [r4, #32]
    orr r0, r0, r8
    str r0, [r4, #32]
.l1047_8:
    add sp, sp, #12
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}

__dynamic_cast:
    push {r4, r6, r7, lr}
    sub sp, sp, #48
    ldr r3, [r0]
    mov r4, #0
    str r4, [sp, #44]
    str r4, [sp, #40]
    ldrd r6, r7, [r3, #-8]
    add r3, sp, #12
    stm r3, {r0, r1, r2, r4}
    mov r1, #1
    add r2, r0, r6
    add r0, sp, #12
    str r1, [sp]
    str r1, [sp, #4]
    mov r1, r7
    mov r3, #0
    str r4, [sp, #36]
    str r4, [sp, #32]
    str r4, [sp, #28]
    bl __lasm_bases
    ldr r0, [sp, #32]
    cmp r0, #1
    bne .l1048_0
    ldr r4, [sp, #24]
    b .l1048_1
.l1048_0:
    add r7, sp, #36
    ldr r1, [sp, #28]
    ldm r7, {r2, r3, r7}
    cmp r7, #0
    moveq r1, r7
    cmp r3, #0
    eor r2, r2, #1
    moveq r1, r3
    orrs r0, r0, r2
    moveq r4, r1
.l1048_1:
    mov r0, r4
    add sp, sp, #48
    pop {r4, r6, r7, pc}

__libc_single_threaded:
    .byte 1
    .balign 4

__lasm_terminate:
    .long 0
    .balign 4

__lasm_no_memory:
    .long 0
    .balign 4

_ZTVN10__cxxabiv123__fundamental_type_infoE:
    .zero 44
    .balign 4

_ZTIv:
    .long _ZTVN10__cxxabiv123__fundamental_type_infoE+8, .l1053_0
    .section .rodata
.l1053_0:
    .asciz "v"
    .balign 4

_ZTVN10__cxxabiv119__pointer_type_infoE:
    .zero 44
    .balign 4

_ZTIPv:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1055_0, 0, _ZTIv
    .section .rodata
.l1055_0:
    .asciz "Pv"
    .balign 4

_ZTIPKv:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1056_0, 1, _ZTIv
    .section .rodata
.l1056_0:
    .asciz "PKv"
    .balign 4

_ZTIb:
    .long _ZTVN10__cxxabiv123__fundamental_type_infoE+8, .l1057_0
    .section .rodata
.l1057_0:
    .asciz "b"
    .balign 4

_ZTIPb:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1058_0, 0, _ZTIb
    .section .rodata
.l1058_0:
    .asciz "Pb"
    .balign 4

_ZTIPKb:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1059_0, 1, _ZTIb
    .section .rodata
.l1059_0:
    .asciz "PKb"
    .balign 4

_ZTIw:
    .long _ZTVN10__cxxabiv123__fundamental_type_infoE+8, .l1060_0
    .section .rodata
.l1060_0:
    .asciz "w"
    .balign 4

_ZTIPw:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1061_0, 0, _ZTIw
    .section .rodata
.l1061_0:
    .asciz "Pw"
    .balign 4

_ZTIPKw:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1062_0, 1, _ZTIw
    .section .rodata
.l1062_0:
    .asciz "PKw"
    .balign 4

_ZTIc:
    .long _ZTVN10__cxxabiv123__fundamental_type_infoE+8, .l1063_0
    .section .rodata
.l1063_0:
    .asciz "c"
    .balign 4

_ZTIPc:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1064_0, 0, _ZTIc
    .section .rodata
.l1064_0:
    .asciz "Pc"
    .balign 4

_ZTIPKc:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1065_0, 1, _ZTIc
    .section .rodata
.l1065_0:
    .asciz "PKc"
    .balign 4

_ZTIa:
    .long _ZTVN10__cxxabiv123__fundamental_type_infoE+8, .l1066_0
    .section .rodata
.l1066_0:
    .asciz "a"
    .balign 4

_ZTIPa:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1067_0, 0, _ZTIa
    .section .rodata
.l1067_0:
    .asciz "Pa"
    .balign 4

_ZTIPKa:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1068_0, 1, _ZTIa
    .section .rodata
.l1068_0:
    .asciz "PKa"
    .balign 4

_ZTIh:
    .long _ZTVN10__cxxabiv123__fundamental_type_infoE+8, .l1069_0
    .section .rodata
.l1069_0:
    .asciz "h"
    .balign 4

_ZTIPh:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1070_0, 0, _ZTIh
    .section .rodata
.l1070_0:
    .asciz "Ph"
    .balign 4

_ZTIPKh:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1071_0, 1, _ZTIh
    .section .rodata
.l1071_0:
    .asciz "PKh"
    .balign 4

_ZTIs:
    .long _ZTVN10__cxxabiv123__fundamental_type_infoE+8, .l1072_0
    .section .rodata
.l1072_0:
    .asciz "s"
    .balign 4

_ZTIPs:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1073_0, 0, _ZTIs
    .section .rodata
.l1073_0:
    .asciz "Ps"
    .balign 4

_ZTIPKs:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1074_0, 1, _ZTIs
    .section .rodata
.l1074_0:
    .asciz "PKs"
    .balign 4

_ZTIt:
    .long _ZTVN10__cxxabiv123__fundamental_type_infoE+8, .l1075_0
    .section .rodata
.l1075_0:
    .asciz "t"
    .balign 4

_ZTIPt:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1076_0, 0, _ZTIt
    .section .rodata
.l1076_0:
    .asciz "Pt"
    .balign 4

_ZTIPKt:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1077_0, 1, _ZTIt
    .section .rodata
.l1077_0:
    .asciz "PKt"
    .balign 4

_ZTIi:
    .long _ZTVN10__cxxabiv123__fundamental_type_infoE+8, .l1078_0
    .section .rodata
.l1078_0:
    .asciz "i"
    .balign 4

_ZTIPi:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1079_0, 0, _ZTIi
    .section .rodata
.l1079_0:
    .asciz "Pi"
    .balign 4

_ZTIPKi:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1080_0, 1, _ZTIi
    .section .rodata
.l1080_0:
    .asciz "PKi"
    .balign 4

_ZTIj:
    .long _ZTVN10__cxxabiv123__fundamental_type_infoE+8, .l1081_0
    .section .rodata
.l1081_0:
    .asciz "j"
    .balign 4

_ZTIPj:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1082_0, 0, _ZTIj
    .section .rodata
.l1082_0:
    .asciz "Pj"
    .balign 4

_ZTIPKj:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1083_0, 1, _ZTIj
    .section .rodata
.l1083_0:
    .asciz "PKj"
    .balign 4

_ZTIl:
    .long _ZTVN10__cxxabiv123__fundamental_type_infoE+8, .l1084_0
    .section .rodata
.l1084_0:
    .asciz "l"
    .balign 4

_ZTIPl:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1085_0, 0, _ZTIl
    .section .rodata
.l1085_0:
    .asciz "Pl"
    .balign 4

_ZTIPKl:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1086_0, 1, _ZTIl
    .section .rodata
.l1086_0:
    .asciz "PKl"
    .balign 4

_ZTIm:
    .long _ZTVN10__cxxabiv123__fundamental_type_infoE+8, .l1087_0
    .section .rodata
.l1087_0:
    .asciz "m"
    .balign 4

_ZTIPm:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1088_0, 0, _ZTIm
    .section .rodata
.l1088_0:
    .asciz "Pm"
    .balign 4

_ZTIPKm:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1089_0, 1, _ZTIm
    .section .rodata
.l1089_0:
    .asciz "PKm"
    .balign 4

_ZTIx:
    .long _ZTVN10__cxxabiv123__fundamental_type_infoE+8, .l1090_0
    .section .rodata
.l1090_0:
    .asciz "x"
    .balign 4

_ZTIPx:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1091_0, 0, _ZTIx
    .section .rodata
.l1091_0:
    .asciz "Px"
    .balign 4

_ZTIPKx:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1092_0, 1, _ZTIx
    .section .rodata
.l1092_0:
    .asciz "PKx"
    .balign 4

_ZTIy:
    .long _ZTVN10__cxxabiv123__fundamental_type_infoE+8, .l1093_0
    .section .rodata
.l1093_0:
    .asciz "y"
    .balign 4

_ZTIPy:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1094_0, 0, _ZTIy
    .section .rodata
.l1094_0:
    .asciz "Py"
    .balign 4

_ZTIPKy:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1095_0, 1, _ZTIy
    .section .rodata
.l1095_0:
    .asciz "PKy"
    .balign 4

_ZTIn:
    .long _ZTVN10__cxxabiv123__fundamental_type_infoE+8, .l1096_0
    .section .rodata
.l1096_0:
    .asciz "n"
    .balign 4

_ZTIPn:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1097_0, 0, _ZTIn
    .section .rodata
.l1097_0:
    .asciz "Pn"
    .balign 4

_ZTIPKn:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1098_0, 1, _ZTIn
    .section .rodata
.l1098_0:
    .asciz "PKn"
    .balign 4

_ZTIo:
    .long _ZTVN10__cxxabiv123__fundamental_type_infoE+8, .l1099_0
    .section .rodata
.l1099_0:
    .asciz "o"
    .balign 4

_ZTIPo:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1100_0, 0, _ZTIo
    .section .rodata
.l1100_0:
    .asciz "Po"
    .balign 4

_ZTIPKo:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1101_0, 1, _ZTIo
    .section .rodata
.l1101_0:
    .asciz "PKo"
    .balign 4

_ZTIf:
    .long _ZTVN10__cxxabiv123__fundamental_type_infoE+8, .l1102_0
    .section .rodata
.l1102_0:
    .asciz "f"
    .balign 4

_ZTIPf:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1103_0, 0, _ZTIf
    .section .rodata
.l1103_0:
    .asciz "Pf"
    .balign 4

_ZTIPKf:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1104_0, 1, _ZTIf
    .section .rodata
.l1104_0:
    .asciz "PKf"
    .balign 4

_ZTId:
    .long _ZTVN10__cxxabiv123__fundamental_type_infoE+8, .l1105_0
    .section .rodata
.l1105_0:
    .asciz "d"
    .balign 4

_ZTIPd:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1106_0, 0, _ZTId
    .section .rodata
.l1106_0:
    .asciz "Pd"
    .balign 4

_ZTIPKd:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1107_0, 1, _ZTId
    .section .rodata
.l1107_0:
    .asciz "PKd"
    .balign 4

_ZTIe:
    .long _ZTVN10__cxxabiv123__fundamental_type_infoE+8, .l1108_0
    .section .rodata
.l1108_0:
    .asciz "e"
    .balign 4

_ZTIPe:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1109_0, 0, _ZTIe
    .section .rodata
.l1109_0:
    .asciz "Pe"
    .balign 4

_ZTIPKe:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1110_0, 1, _ZTIe
    .section .rodata
.l1110_0:
    .asciz "PKe"
    .balign 4

_ZTIDn:
    .long _ZTVN10__cxxabiv123__fundamental_type_infoE+8, .l1111_0
    .section .rodata
.l1111_0:
    .asciz "Dn"
    .balign 4

_ZTIPDn:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1112_0, 0, _ZTIDn
    .section .rodata
.l1112_0:
    .asciz "PDn"
    .balign 4

_ZTIPKDn:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1113_0, 1, _ZTIDn
    .section .rodata
.l1113_0:
    .asciz "PKDn"
    .balign 4

_ZTIDu:
    .long _ZTVN10__cxxabiv123__fundamental_type_infoE+8, .l1114_0
    .section .rodata
.l1114_0:
    .asciz "Du"
    .balign 4

_ZTIPDu:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1115_0, 0, _ZTIDu
    .section .rodata
.l1115_0:
    .asciz "PDu"
    .balign 4

_ZTIPKDu:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1116_0, 1, _ZTIDu
    .section .rodata
.l1116_0:
    .asciz "PKDu"
    .balign 4

_ZTIDs:
    .long _ZTVN10__cxxabiv123__fundamental_type_infoE+8, .l1117_0
    .section .rodata
.l1117_0:
    .asciz "Ds"
    .balign 4

_ZTIPDs:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1118_0, 0, _ZTIDs
    .section .rodata
.l1118_0:
    .asciz "PDs"
    .balign 4

_ZTIPKDs:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1119_0, 1, _ZTIDs
    .section .rodata
.l1119_0:
    .asciz "PKDs"
    .balign 4

_ZTIDi:
    .long _ZTVN10__cxxabiv123__fundamental_type_infoE+8, .l1120_0
    .section .rodata
.l1120_0:
    .asciz "Di"
    .balign 4

_ZTIPDi:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1121_0, 0, _ZTIDi
    .section .rodata
.l1121_0:
    .asciz "PDi"
    .balign 4

_ZTIPKDi:
    .long _ZTVN10__cxxabiv119__pointer_type_infoE+8, .l1122_0, 1, _ZTIDi
    .section .rodata
.l1122_0:
    .asciz "PKDi"
    .balign 4

_ZTVN10__cxxabiv120__si_class_type_infoE:
    .zero 44
    .balign 4

_ZTVN10__cxxabiv121__vmi_class_type_infoE:
    .zero 44
    .balign 4

_ZSt7nothrow:
    .byte 0
    .balign 4

_ZTVN10__cxxabiv117__class_type_infoE:
    .zero 44
    .balign 4

_ZTVN10__cxxabiv117__array_type_infoE:
    .zero 44
    .balign 4

_ZTVN10__cxxabiv120__function_type_infoE:
    .zero 44
    .balign 4

_ZTVN10__cxxabiv116__enum_type_infoE:
    .zero 44
    .balign 4

_ZTVN10__cxxabiv129__pointer_to_member_type_infoE:
    .zero 44
    .balign 4

__lasm_finish:
    push {r4, r5, r11, lr}
    movw r4, :lower16:__fini_array_start
    movw r5, :lower16:__fini_array_end
    movt r4, :upper16:__fini_array_start
    movt r5, :upper16:__fini_array_end
.l1131_0:
    cmp r5, r4
    beq .l1131_1
    ldr r0, [r5, #-4]!
    blx r0
    b .l1131_0
.l1131_1:
    pop {r4, r5, r11, pc}

__lasm_start:
    mov r6, r0
    movw r0, :lower16:__lasm_finish
    movt r0, :upper16:__lasm_finish
    mov r4, r2
    mov r5, r1
    bl atexit
    movw r8, :lower16:__preinit_array_end
    movw r7, :lower16:__preinit_array_start
    movt r8, :upper16:__preinit_array_end
    movt r7, :upper16:__preinit_array_start
.l1132_0:
    cmp r7, r8
    beq .l1132_1
    ldr r3, [r7], #4
    mov r0, r6
    mov r1, r5
    mov r2, r4
    blx r3
    b .l1132_0
.l1132_1:
    movw r8, :lower16:__init_array_end
    movw r7, :lower16:__init_array_start
    movt r8, :upper16:__init_array_end
    movt r7, :upper16:__init_array_start
.l1132_2:
    cmp r7, r8
    beq .l1132_3
    ldr r3, [r7], #4
    mov r0, r6
    mov r1, r5
    mov r2, r4
    blx r3
    b .l1132_2
.l1132_3:
    mov r0, r6
    mov r1, r5
    mov r2, r4
    bl main
    bl exit

__cxa_atexit:
    push {r4, r5, r6, r7, r11, lr}
    movw r7, :lower16:__lasm_last_hooks
    mov r5, r1
    movt r7, :upper16:__lasm_last_hooks
    mov r4, r0
    ldr r6, [r7]
    ldr r1, [r6, #4]
    cmp r1, #32
    bne .l1133_0
    mov r0, #264
    bl malloc
    cmp r0, #0
    beq .l1133_1
    mov r1, #0
    str r6, [r0]
    str r1, [r0, #4]
    str r0, [r7]
    b .l1133_2
.l1133_0:
    mov r0, r6
.l1133_2:
    add r2, r1, #1
    str r2, [r0, #4]
    add r0, r0, r1, lsl #3
    strd r4, r5, [r0, #8]
    mov r0, #0
    pop {r4, r5, r6, r7, r11, pc}
.l1133_1:
    mvn r0, #0
    pop {r4, r5, r6, r7, r11, pc}

__aeabi_atexit:
    mov r2, r0
    mov r0, r1
    mov r1, r2
    b __cxa_atexit

__cxa_guard_acquire:
    ldrb r0, [r0]
    clz r0, r0
    lsr r0, r0, #5
    bx lr

__cxa_guard_release:
    mov r1, #1
    strb r1, [r0]
    bx lr

__cxa_guard_abort:
    bx lr

__dso_handle:
    .long 0
    .balign 4

__addvsi3:
    adds r0, r0, r1
    bxvc lr
.l1139_0:
    push {r11, lr}
    bl abort

__subvsi3:
    subs r0, r0, r1
    bxvc lr
.l1140_0:
    push {r11, lr}
    bl abort

__mulvsi3:
    smull r0, r1, r0, r1
    cmp r1, r0, asr #31
    bxeq lr
.l1141_0:
    push {r11, lr}
    bl abort

__negvsi2:
    mov r1, #0
    cmp r1, r0
    rsbvc r0, r0, #0
    bxvc lr
.l1142_0:
    push {r11, lr}
    bl abort

__absvsi2:
    cmn r0, #1
    bxgt lr
.l1143_0:
    mov r1, #0
    cmp r1, r0
    bvs .l1143_1
    rsb r0, r0, #0
    bx lr
.l1143_1:
    push {r11, lr}
    bl abort

__addvdi3:
    push {r11, lr}
    adds r0, r0, r2
    mov r12, r1
    eor lr, r1, r3
    adc r1, r1, r3
    eor r2, r12, r1
    bic r2, r2, lr
    cmn r2, #1
    popgt {r11, pc}
.l1144_0:
    bl abort

__subvdi3:
    push {r11, lr}
    subs r0, r0, r2
    mov r12, r1
    eor lr, r1, r3
    sbc r1, r1, r3
    eor r2, r12, r1
    and r2, lr, r2
    cmn r2, #1
    popgt {r11, pc}
.l1145_0:
    bl abort

__mulvdi3:
    push {r4, r5, r6, r7, r8, lr}
    mov lr, r0
    mov r12, r1
    umull r0, r1, r0, r2
    mov r5, #0
    mov r4, #0
    umlal r1, r5, r12, r2
    umull r6, r7, lr, r3
    adds r1, r6, r1
    asr r6, r3, #31
    adcs r5, r5, r7
    umull lr, r7, r6, lr
    adc r4, r4, #0
    mla r6, r6, r12, r7
    asr r7, r12, #31
    umlal r5, r4, r12, r3
    add r8, r6, lr
    umull r2, r6, r2, r7
    add r6, r6, r2
    adds r2, lr, r2
    mla r3, r3, r7, r6
    adc r3, r8, r3
    adds r2, r5, r2
    adc r3, r4, r3
    eor r2, r2, r1, asr #31
    eor r3, r3, r1, asr #31
    orrs r2, r2, r3
    popeq {r4, r5, r6, r7, r8, pc}
.l1146_0:
    bl abort

__negvdi2:
    rsbs r0, r0, #0
    mov r2, r1
    rsc r1, r1, #0
    and r2, r2, r1
    cmn r2, #1
    bxgt lr
.l1147_0:
    push {r11, lr}
    bl abort

__absvdi2:
    mov r2, r1
    cmn r1, #1
    ble .l1148_0
    mov r1, r2
    bx lr
.l1148_0:
    rsbs r0, r0, #0
    rsc r1, r2, #0
    and r2, r2, r1
    cmn r2, #1
    bxgt lr
.l1148_1:
    push {r11, lr}
    bl abort

__mulosi4:
    mul r3, r0, r1
    smmul r0, r0, r1
    subs r0, r0, r3, asr #31
    movwne r0, #1
    str r0, [r2]
    mov r0, r3
    bx lr

__mulodi4:
    push {r4, r5, r6, r7, r11, lr}
    mov r12, r0
    umull r0, lr, r0, r2
    mov r5, #0
    mov r4, #0
    umlal lr, r5, r1, r2
    umull r6, r7, r12, r3
    adds lr, r6, lr
    asr r6, r3, #31
    adcs r5, r5, r7
    umull r12, r7, r6, r12
    adc r4, r4, #0
    mla r6, r6, r1, r7
    umlal r5, r4, r1, r3
    asr r1, r1, #31
    umull r2, r7, r2, r1
    add r6, r6, r12
    add r7, r7, r2
    adds r2, r12, r2
    mla r1, r3, r1, r7
    ldr r3, [sp, #24]
    adc r1, r6, r1
    adds r2, r5, r2
    adc r1, r4, r1
    eor r2, r2, lr, asr #31
    eor r1, r1, lr, asr #31
    orrs r1, r2, r1
    movwne r1, #1
    str r1, [r3]
    mov r1, lr
    pop {r4, r5, r6, r7, r11, pc}

__negdi2:
    rsbs r0, r0, #0
    rsc r1, r1, #0
    bx lr

__clrsbsi2:
    eor r0, r0, r0, asr #31
    clz r0, r0
    sub r0, r0, #1
    bx lr

__clrsbdi2:
    eor r0, r0, r1, asr #31
    eors r1, r1, r1, asr #31
    clz r0, r0
    add r0, r0, #32
    clzne r0, r1
    sub r0, r0, #1
    bx lr
