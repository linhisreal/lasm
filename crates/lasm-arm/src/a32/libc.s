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

fwrite:
    push {r4, r5, r7, lr}
    mul r4, r2, r1
    mov lr, r3
    mov r12, r1
    mov r3, r0
    mov r1, #0
    mov r7, #4
.l101_0:
    mov r5, r1
    cmp r4, r1
    bls .l101_1
    add r1, r3, r5
    mov r0, lr
    sub r2, r4, r5
    svc #0
    add r1, r0, r5
    cmp r0, #0
    bgt .l101_0
.l101_1:
    cmp r12, #0
    udivne r0, r5, r12
    moveq r0, #0
    pop {r4, r5, r7, pc}

fputc:
    push {r7, lr}
    sub sp, sp, #4
    mov r12, r1
    add r1, sp, #3
    mov r2, #1
    mov r7, #4
    strb r0, [sp, #3]
.l102_0:
    mov r3, r2
    tst r2, #1
    beq .l102_1
    mov r2, #1
    mov r0, r12
    svc #0
    mov r2, #0
    cmp r0, #0
    bgt .l102_0
.l102_1:
    ldrb r0, [sp, #3]
    tst r3, #1
    mvnne r0, #0
    add sp, sp, #4
    pop {r7, pc}

putc:
    push {r7, lr}
    sub sp, sp, #4
    mov r12, r1
    add r1, sp, #3
    mov r2, #1
    mov r7, #4
    strb r0, [sp, #3]
.l103_0:
    mov r3, r2
    tst r2, #1
    beq .l103_1
    mov r2, #1
    mov r0, r12
    svc #0
    mov r2, #0
    cmp r0, #0
    bgt .l103_0
.l103_1:
    ldrb r0, [sp, #3]
    tst r3, #1
    mvnne r0, #0
    add sp, sp, #4
    pop {r7, pc}

putchar:
    push {r7, lr}
    sub sp, sp, #4
    add r1, sp, #3
    mov r2, #1
    mov r7, #4
    strb r0, [sp, #3]
.l104_0:
    mov r3, r2
    tst r2, #1
    beq .l104_1
    mov r2, #1
    mov r0, #1
    svc #0
    mov r2, #0
    cmp r0, #0
    bgt .l104_0
.l104_1:
    ldrb r0, [sp, #3]
    tst r3, #1
    mvnne r0, #0
    add sp, sp, #4
    pop {r7, pc}

fputs:
    push {r4, r5, r6, r7, r11, lr}
    mov r6, r1
    mov r5, r0
    bl strlen
    mov r3, r0
    mov r1, #0
    mov r7, #4
.l105_0:
    mov r4, r1
    cmp r3, r1
    bls .l105_1
    add r1, r5, r4
    mov r0, r6
    sub r2, r3, r4
    svc #0
    add r1, r0, r4
    cmp r0, #0
    bgt .l105_0
.l105_1:
    mvn r0, #0
    cmp r3, r4
    movweq r0, #1
    pop {r4, r5, r6, r7, r11, pc}

fflush:
    mov r0, #0
    bx lr

__lasm_put:
    push {r4, r5, r6, r7, r8, lr}
    mov r5, r0
    ldr r0, [r0, #4]
    mov r12, r1
    ldr r1, [r5, #12]
    mov r4, r2
    cmp r0, #0
    add r1, r1, r2
    str r1, [r5, #12]
    beq .l107_0
    ldr r1, [r5, #8]
    cmp r1, r4
    movlo r4, r1
    mov r1, r12
    mov r2, r4
    bl memcpy
    ldrd r0, r1, [r5, #4]
    sub r1, r1, r4
    add r0, r0, r4
    strd r0, r1, [r5, #4]
    pop {r4, r5, r6, r7, r8, pc}
.l107_0:
    ldr r3, [r5, #16]
    add r0, r3, r4
    cmp r0, #256
    bls .l107_1
    mov r8, r5
    mov r6, #0
    ldr lr, [r8], #20
    mov r7, #4
.l107_2:
    cmp r3, r6
    bls .l107_3
    mov r0, lr
    add r1, r8, r6
    sub r2, r3, r6
    svc #0
    add r6, r0, r6
    cmp r0, #0
    bgt .l107_2
.l107_3:
    mov r3, #0
    str r3, [r5, #16]
.l107_1:
    cmp r4, #256
    bls .l107_4
    ldr r3, [r5]
    mov r6, #0
    mov r7, #4
.l107_5:
    cmp r4, r6
    bls .l107_6
    mov r0, r3
    add r1, r12, r6
    sub r2, r4, r6
    svc #0
    add r6, r0, r6
    cmp r0, #1
    bge .l107_5
.l107_6:
    pop {r4, r5, r6, r7, r8, pc}
.l107_4:
    add r0, r5, r3
    mov r1, r12
    add r0, r0, #20
    mov r2, r4
    bl memcpy
    ldr r0, [r5, #16]
    add r0, r0, r4
    str r0, [r5, #16]
    pop {r4, r5, r6, r7, r8, pc}

__lasm_repeat:
    push {r4, r5, r6, lr}
    sub sp, sp, #8
    cmp r2, #1
    strb r1, [sp, #7]
    blt .l108_0
    add r6, r2, #1
    add r5, sp, #7
    mov r4, r0
.l108_1:
    mov r0, r4
    mov r1, r5
    mov r2, #1
    bl __lasm_put
    sub r6, r6, #1
    cmp r6, #1
    bhi .l108_1
.l108_0:
    add sp, sp, #8
    pop {r4, r5, r6, pc}

puts:
    push {r4, r5, r6, r7, r11, lr}
    sub sp, sp, #280
    add r4, sp, #4
    mov r5, r0
    add r0, r4, #4
    mov r1, #0
    mov r2, #272
    mov r6, #0
    bl memset
    mov r0, #1
    str r0, [sp, #4]
    mov r0, r5
    bl strlen
    mov r2, r0
    mov r0, r4
    mov r1, r5
    bl __lasm_put
    movw r1, :lower16:.l109_0
    mov r0, r4
    movt r1, :upper16:.l109_0
    mov r2, #1
    bl __lasm_put
    ldr r3, [sp, #4]
    add r4, r4, #20
    ldr r5, [sp, #20]
    mov r7, #4
.l109_1:
    cmp r5, r6
    bls .l109_2
    mov r0, r3
    add r1, r4, r6
    sub r2, r5, r6
    svc #0
    add r6, r0, r6
    cmp r0, #0
    bgt .l109_1
.l109_2:
    ldr r0, [sp, #16]
    add sp, sp, #280
    pop {r4, r5, r6, r7, r11, pc}
    .section .rodata
.l109_0:
    .asciz "\n"
    .balign 4

__lasm_field:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #4
    mov r4, r0
    ldr r10, [sp, #48]
    ldr r11, [sp, #40]
    mov r9, r3
    ldr r0, [sp, #44]
    mov r7, r2
    str r0, [sp]
    mov r0, r3
    mov r8, r1
    add r6, r11, r10
    bl strlen
    mov r5, r0
    add r0, r6, r0
    sub r6, r7, r0
    mov r0, r4
    tst r8, #1
    bne .l110_0
    mov r1, #32
    mov r2, r6
    bl __lasm_repeat
    mov r0, r4
    mov r1, r9
    mov r2, r5
    bl __lasm_put
    mov r0, r4
    mov r1, #48
    mov r2, r11
    bl __lasm_repeat
    mov r0, r4
    ldr r1, [sp]
    mov r2, r10
    add sp, sp, #4
    pop {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    b __lasm_put
.l110_0:
    mov r1, r9
    mov r2, r5
    bl __lasm_put
    mov r0, r4
    mov r1, #48
    mov r2, r11
    bl __lasm_repeat
    ldr r1, [sp]
    mov r0, r4
    mov r2, r10
    bl __lasm_put
    mov r0, r4
    mov r1, #32
    mov r2, r6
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
    beq .l111_0
    ldr r0, [r0, #16]
    cmn r0, #1
    lsr r7, r0, #31
    bgt .l111_1
    ands r2, r5, #1
    bne .l111_1
    add r2, sp, #36
.l111_2:
    mov r3, #0
.l111_3:
    sub r7, r2, r3, lsl #2
    ldr r6, [r7, #4]
    lsl r7, r6, #31
    orr r7, r7, r5, lsr #1
    str r7, [r2, -r3, lsl #2]
    sub r3, r3, #1
    cmn r3, #3
    mov r5, r6
    bne .l111_3
    ldr r3, [sp, #48]
    cmn r0, #1
    ldr r5, [sp, #36]
    mov r7, #0
    movwlt r7, #1
    cmn r0, #2
    lsr r3, r3, #1
    str r3, [sp, #48]
    add r3, r0, #1
    bgt .l111_4
    ands r0, r5, #1
    mov r0, r3
    beq .l111_2
    b .l111_4
.l111_0:
    mov r0, #48
    strb r0, [r1]
    mov r1, #1
    mov r0, #1
    b .l111_5
.l111_1:
    mov r3, r0
.l111_4:
    movw r6, #51712
    str r8, [sp, #12]
    mov r11, #0
    movt r6, #15258
    mov r8, #3
    str r7, [sp, #16]
    str r3, [sp, #20]
    str r1, [sp, #8]
.l111_6:
    add r0, sp, #36
    mov r1, #0
    cmp r11, #1
    ldr r9, [r0, r8, lsl #2]
    lsr r0, r9, #16
    blt .l111_7
    add r5, sp, #52
    mov r10, r11
.l111_8:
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
    bne .l111_8
.l111_7:
    orrs r2, r0, r1
    beq .l111_9
    mov r2, r6
    mov r3, #0
    bl __aeabi_uldivmod
    add r10, sp, #52
    str r2, [r10, r11, lsl #2]
    add r11, r11, #1
    b .l111_10
.l111_9:
    add r10, sp, #52
.l111_10:
    uxth r0, r9
    mov r1, #0
    cmp r11, #1
    blt .l111_11
    mov r5, r11
    mov r7, r10
.l111_12:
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
    bne .l111_12
.l111_11:
    orrs r2, r0, r1
    beq .l111_13
    mov r2, r6
    mov r3, #0
    bl __aeabi_uldivmod
    str r2, [r10, r11, lsl #2]
    add r11, r11, #1
.l111_13:
    sub r0, r8, #1
    cmp r8, #0
    mov r8, r0
    bne .l111_6
    ldr r0, [sp, #16]
    cmp r0, #0
    beq .l111_14
    ldr r1, [sp, #20]
    rsb r0, r1, #0
    cmn r1, #12
    bgt .l111_15
    movw r9, #19025
    movw r8, #51712
    movt r9, #3725
    movt r8, #15258
.l111_16:
    mov r1, r0
    cmp r11, #1
    blt .l111_17
    str r1, [sp, #16]
    mov r7, #0
    mov r0, #0
    mov r1, #0
.l111_18:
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
    bne .l111_18
    subs r2, r4, r6
    sbcs r2, r5, #0
    blo .l111_19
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
    bhs .l111_20
    movw r2, #0
    movw r3, #46771
    mov r0, r4
    mov r1, r5
    movt r2, #42852
    movt r3, #3552
    bl __aeabi_uldivmod
    add r11, r11, #2
    str r0, [r10, r7, lsl #2]
    b .l111_19
.l111_20:
    mov r11, r7
.l111_19:
    ldr r1, [sp, #16]
.l111_17:
    sub r0, r1, #12
    cmp r1, #23
    bgt .l111_16
.l111_15:
    mov r8, #1
    cmp r0, #0
    beq .l111_21
.l111_22:
    add r8, r8, r8, lsl #2
    subs r0, r0, #1
    bne .l111_22
.l111_21:
    cmp r11, #1
    blt .l111_23
    mov r7, #0
    mov r10, #0
    mov r1, #0
.l111_24:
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
    bne .l111_24
    subs r0, r5, r6
    sbcs r0, r4, #0
    blo .l111_25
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
    b .l111_26
.l111_14:
    ldr r0, [sp, #20]
    cmp r0, #29
    blt .l111_27
    ldr r0, [sp, #20]
    movw r8, #51712
    movt r8, #15258
.l111_28:
    mov r9, r0
    cmp r11, #1
    blt .l111_29
    mov r7, #0
    mov r0, #0
    mov r1, #0
.l111_30:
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
    bne .l111_30
    subs r2, r5, r6
    sbcs r2, r4, #0
    blo .l111_29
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
    bhs .l111_31
    movw r2, #0
    movw r3, #46771
    mov r0, r5
    mov r1, r4
    movt r2, #42852
    movt r3, #3552
    bl __aeabi_uldivmod
    add r11, r11, #2
    str r0, [r10, r7, lsl #2]
    b .l111_29
.l111_31:
    mov r11, r7
.l111_29:
    sub r0, r9, #29
    cmp r9, #57
    bgt .l111_28
    b .l111_32
.l111_27:
    ldr r0, [sp, #20]
.l111_32:
    cmp r11, #1
    blt .l111_33
    mov r5, #0
    mov r10, #0
    mov r1, #0
    str r0, [sp, #20]
.l111_34:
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
    bne .l111_34
    mov r0, #0
    str r0, [sp, #20]
    subs r0, r4, r6
    sbcs r0, r8, #0
    bhs .l111_35
.l111_25:
    mov r6, r11
    ldr r8, [sp, #12]
    b .l111_36
.l111_23:
    mov r0, #0
    ldr r8, [sp, #12]
.l111_37:
    ldr r1, [sp, #20]
.l111_38:
    add r1, r0, r1
.l111_5:
    str r1, [r8]
    add sp, sp, #412
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l111_33:
    ldr r8, [sp, #12]
    mov r1, #0
    mov r0, #0
    b .l111_38
.l111_35:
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
.l111_26:
    ldr r8, [sp, #12]
    bhs .l111_36
    movw r2, #51712
    mov r0, r10
    movt r2, #15258
    mov r1, r7
    mov r3, #0
    bl __aeabi_uldivmod
    add r1, sp, #52
    str r0, [r1, r6, lsl #2]
    add r6, r11, #2
.l111_36:
    ldr r3, [sp, #8]
    movw r1, #52429
    add r2, sp, #27
    add lr, sp, #52
    mov r0, #0
    movt r1, #52428
    mov r9, r6
.l111_39:
    mov r12, r9
    sub r9, r9, #1
    mov r7, #8
    ldr r5, [lr, r9, lsl #2]
.l111_40:
    umull r4, r6, r5, r1
    lsr r6, r6, #3
    add r4, r6, r6, lsl #2
    sub r5, r5, r4, lsl #1
    orr r5, r5, #48
    strb r5, [r2, r7]
    sub r7, r7, #1
    cmn r7, #1
    mov r5, r6
    bne .l111_40
    mov r7, #0
    cmp r0, #0
    beq .l111_41
.l111_42:
    ldrb r6, [r2, r7]
    add r7, r7, #1
    cmp r7, #9
    strb r6, [r3, r0]
    add r0, r0, #1
    bne .l111_42
.l111_43:
    cmp r12, #1
    bgt .l111_39
    b .l111_37
.l111_41:
    ldrb r6, [r2, r7]
    cmp r6, #48
    bne .l111_42
    add r6, r7, #1
    cmp r7, #8
    mov r7, r6
    blo .l111_41
    b .l111_43

__lasm_float:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #860
    mov r4, r0
    ldr r0, [r1, #20]
    mov r5, r3
    mov r6, r2
    cmp r0, #0
    beq .l112_0
    movw r11, :lower16:.l112_1
    movt r11, :upper16:.l112_1
    b .l112_2
.l112_0:
    tst r5, #2
    bne .l112_3
    movw r0, :lower16:.l112_4
    movw r11, :lower16:.l112_5
    movt r0, :upper16:.l112_4
    movt r11, :upper16:.l112_5
    tst r5, #4
    moveq r11, r0
    b .l112_2
.l112_3:
    movw r11, :lower16:.l112_6
    movt r11, :upper16:.l112_6
.l112_2:
    ldr r0, [r1, #24]
    ldr r10, [sp, #896]
    cmp r0, #0
    beq .l112_7
    movw r3, :lower16:.l112_8
    movw r7, :lower16:.l112_9
    cmp r0, #1
    movt r3, :upper16:.l112_8
    movt r7, :upper16:.l112_9
    movw r0, :lower16:.l112_10
    moveq r7, r3
    movw r3, :lower16:.l112_11
    movt r0, :upper16:.l112_10
    movt r3, :upper16:.l112_11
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
    b .l112_12
.l112_7:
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
    bne .l112_13
    cmp r7, #1
    movls r7, #1
    cmp r7, r0
    bge .l112_14
    ldrb r1, [r8, r7]
    mov r2, #0
    cmp r1, #53
    movwhi r2, #1
    bne .l112_15
    add r1, r8, r7
    ldrb r1, [r1, #-1]
    and r2, r1, #1
    add r1, r7, #1
    cmp r1, r0
    bhs .l112_15
    cmp r2, #0
    bne .l112_15
    add r2, r8, #1
    mov r3, r7
.l112_16:
    ldrb r1, [r2, r3]
    add r6, r3, #2
    cmp r6, r0
    bge .l112_17
    add r3, r3, #1
    cmp r1, #48
    beq .l112_16
.l112_17:
    subs r2, r1, #48
    movwne r2, #1
.l112_15:
    cmp r2, #0
    mov r0, r7
    beq .l112_14
    rsb r0, r7, #1
    mov r2, #48
.l112_18:
    ldrb r1, [r8, -r0]
    cmp r1, #57
    bne .l112_19
    strb r2, [r8, -r0]
    add r0, r0, #1
    cmp r0, #1
    bne .l112_18
    mov r0, #49
    cmp r7, #1
    strb r0, [sp, #50]
    blt .l112_20
    add r0, r8, #1
    mov r1, #48
    mov r2, r7
.l112_21:
    strb r1, [r0], #1
    subs r2, r2, #1
    bne .l112_21
.l112_20:
    ldr r0, [sp, #36]
    add r0, r0, #1
    str r0, [sp, #36]
    add r0, r7, #1
    b .l112_14
.l112_13:
    ldr r9, [sp, #36]
    mov r1, #0
    cmp r6, #101
    beq .l112_22
    cmp lr, #48
    bne .l112_22
    mov r8, r7
    str r0, [sp, #24]
    b .l112_23
.l112_22:
    add r2, r7, #1
    cmp r6, #101
    mov r10, r2
    addne r10, r9, r7
    cmp r10, r0
    movge r10, r0
    bge .l112_24
    cmn r10, #1
    ble .l112_25
    ldrb r1, [r8, r10]
    mov r3, #0
    mov r12, #0
    cmp r1, #53
    movwhi r3, #1
    bne .l112_26
    cmp r10, #0
    addne r1, r8, r10
    ldrbne r1, [r1, #-1]
    andne r12, r1, #1
    add r1, r10, #1
    cmp r1, r0
    bge .l112_27
    cmp r12, #0
    mov r3, r12
    bne .l112_26
    add r12, r8, #1
    str r2, [sp, #24]
    mov r2, r10
.l112_28:
    ldrb r1, [r12, r2]
    add r3, r2, #2
    cmp r3, r0
    bge .l112_29
    add r2, r2, #1
    cmp r1, #48
    beq .l112_28
.l112_29:
    ldr r2, [sp, #24]
    subs r3, r1, #48
    movwne r3, #1
    b .l112_26
.l112_24:
    mov r10, r0
    b .l112_30
.l112_19:
    add r1, r1, #1
    strb r1, [r8, -r0]
    mov r0, r7
.l112_14:
    cmp r0, r7
    movge r0, r7
    tst r5, #8
    bne .l112_31
    cmp r0, #2
    blt .l112_31
    sub r1, r8, #1
.l112_32:
    ldrb r2, [r1, r0]
    cmp r2, #48
    bne .l112_31
    sub r0, r0, #1
    add r2, r0, #1
    cmp r2, #2
    bhi .l112_32
    mov r1, #1
    b .l112_33
.l112_31:
    mov r1, r0
.l112_33:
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
    blt .l112_34
    cmp r9, r7
    ble .l112_23
    b .l112_34
.l112_25:
    mov r0, #48
    mov r10, #0
    strb r0, [sp, #50]
    b .l112_30
.l112_27:
    mov r3, r12
.l112_26:
    cmp r3, #0
    beq .l112_35
    cmp r10, #0
    beq .l112_36
    rsb r0, r10, #1
    mov r3, #48
.l112_37:
    ldrb r1, [r8, -r0]
    cmp r1, #57
    bne .l112_38
    strb r3, [r8, -r0]
    add r0, r0, #1
    cmp r0, #1
    bne .l112_37
    mov r0, #49
    mov r1, r2
    cmp r10, #0
    strb r0, [sp, #50]
    beq .l112_39
    cmp r10, #1
    mov r0, r10
    add r2, r8, #1
    movle r0, #1
    mov r3, #48
.l112_40:
    strb r3, [r2], #1
    subs r0, r0, #1
    bne .l112_40
    b .l112_39
.l112_36:
    mov r0, #49
    mov r1, r2
    strb r0, [sp, #50]
.l112_39:
    add r10, r10, #1
    add r9, r9, #1
    mov r2, r1
    b .l112_35
.l112_38:
    add r1, r1, #1
    strb r1, [r8, -r0]
.l112_35:
    mov r1, #0
.l112_30:
    cmp r6, #101
    bne .l112_41
    cmp r10, r2
    mov r12, r7
    movlt r2, r10
    ldr r10, [sp, #896]
    str r2, [sp, #24]
.l112_34:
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
.l112_42:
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
    beq .l112_42
    sub r1, r1, #10
    mov r2, r6
    cmn r1, #19
    blo .l112_42
    add r0, r3, r6
    add r1, sp, #42
    add r2, r1, #2
    sub r0, r0, #1
    mov r1, #0
.l112_43:
    ldrb r3, [r0, -r1]
    strb r3, [r2, r1]
    add r1, r1, #1
    cmp r6, r1
    bne .l112_43
    add r1, r1, #2
    mov r9, #1
    mov r8, r12
    b .l112_23
.l112_41:
    str r10, [sp, #24]
    mov r8, r7
    ldr r10, [sp, #896]
.l112_23:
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
    bne .l112_44
    mov r0, r4
    mov r1, #32
    mov r2, r10
    bl __lasm_repeat
.l112_44:
    mov r0, r11
    bl strlen
    mov r2, r0
    mov r0, r4
    mov r1, r11
    bl __lasm_put
    cmp r7, #16
    bne .l112_45
    mov r0, r4
    mov r1, #48
    mov r2, r10
    bl __lasm_repeat
.l112_45:
    cmp r9, #1
    blt .l112_46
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
    b .l112_47
.l112_46:
    movw r1, :lower16:.l112_48
    mov r0, r4
    movt r1, :upper16:.l112_48
    mov r2, #1
    bl __lasm_put
.l112_47:
    cmp r6, #0
    beq .l112_49
    movw r1, :lower16:.l112_50
    mov r0, r4
    movt r1, :upper16:.l112_50
    mov r2, #1
    bl __lasm_put
.l112_49:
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
    beq .l112_12
    mov r0, r4
    mov r1, #32
    mov r2, r10
    bl __lasm_repeat
.l112_12:
    add sp, sp, #860
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
    .section .rodata
.l112_1:
    .asciz "-"
.l112_4:
    .zero 1
.l112_5:
    .asciz " "
.l112_6:
    .asciz "+"
.l112_8:
    .asciz "inf"
.l112_9:
    .asciz "nan"
.l112_10:
    .asciz "INF"
.l112_11:
    .asciz "NAN"
.l112_48:
    .asciz "0"
.l112_50:
    .asciz "."
    .balign 4

__lasm_hexfloat:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #100
    movw lr, :lower16:.l113_0
    str r3, [sp, #4]
    movw r3, :lower16:.l113_1
    mov r10, r2
    ands r6, r2, #32
    movt r3, :upper16:.l113_1
    movt lr, :upper16:.l113_0
    ldr r2, [r1, #20]
    moveq lr, r3
    and r3, r10, #6
    orrs r3, r2, r3
    mov r7, #0
    mov r3, #0
    str r7, [sp, #56]
    beq .l113_2
    mov r3, #43
    tst r10, #2
    movweq r3, #32
    cmp r2, #0
    movne r3, #45
    strb r3, [sp, #56]
    mov r3, #1
.l113_2:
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
.l113_3:
    ldr r3, [r1, r0, lsl #2]
    add r0, r0, #1
    cmp r3, #0
    orrne r7, r7, #1
    cmp r0, #4
    bne .l113_3
    sub r3, r8, #4
    add r6, sp, #27
    lsr r9, r8, #2
    mov r4, #0
    mov r0, #15
.l113_4:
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
    bne .l113_4
    ldr r12, [sp, #136]
    cmn r12, #1
    ble .l113_5
    cmp r9, r12
    ble .l113_6
    cmp r12, #0
    ldrb r3, [r6, r12]
    addne r0, r12, r6
    andeq r2, r5, #1
    ldrbne r0, [r0, #-1]
    andne r2, r0, #1
    add r0, r12, #1
    mov r12, #0
    cmp r0, r9
    bhs .l113_7
    ldr r5, [sp, #136]
    add r0, r6, r0
    mvn r4, r5
    add r4, r4, r9
.l113_8:
    ldrb r5, [r0], #1
    subs r4, r4, #1
    orr r12, r12, r5
    bne .l113_8
    cmp r12, #0
    movwne r12, #1
.l113_7:
    cmp r3, #8
    bhi .l113_9
    cmp r2, #0
    movwne r2, #1
    cmp r3, #8
    bne .l113_10
    orrs r0, r12, r2
    beq .l113_10
.l113_9:
    ldr r12, [sp, #136]
    cmp r12, #0
    beq .l113_11
    sub r0, r6, #1
    mov r3, #0
    mov r5, r12
.l113_12:
    ldrb r4, [r0, r5]
    cmp r4, #15
    bne .l113_13
    subs r2, r5, #1
    strb r3, [r0, r5]
    mov r5, r2
    bne .l113_12
.l113_11:
    add r11, r11, #1
    b .l113_14
.l113_5:
    add r0, sp, #27
    sub r0, r0, #1
.l113_15:
    cmp r9, #0
    beq .l113_16
    ldrb r2, [r0, r9]
    sub r9, r9, #1
    cmp r2, #0
    beq .l113_15
    add r9, r9, #1
    b .l113_6
.l113_16:
    mov r9, #0
    b .l113_6
.l113_10:
    ldr r12, [sp, #136]
.l113_14:
    mov r9, r12
    b .l113_6
.l113_13:
    add r0, r6, r5
    add r2, r4, #1
    mov r9, r12
    strb r2, [r0, #-1]
.l113_6:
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
    bgt .l113_17
    and r1, r10, #8
    mov r7, #1
    orrs r1, r9, r1
    beq .l113_18
.l113_17:
    mov r1, #46
    mov r7, #2
    strb r1, [sp, #61]
.l113_18:
    cmp r9, #1
    blt .l113_19
    add r1, sp, #60
    mov r3, r9
.l113_20:
    ldrb r2, [r6], #1
    subs r3, r3, #1
    ldrb r2, [lr, r2]
    strb r2, [r1, r7]
    add r7, r7, #1
    bne .l113_20
.l113_19:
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
.l113_21:
    umull r6, r4, r5, r3
    add r2, r2, #1
    cmp r5, #9
    lsr r0, r4, #3
    add r6, r0, r0, lsl #2
    sub r6, r5, r6, lsl #1
    mov r5, r0
    orr r6, r6, #48
    strb r6, [r1, #1]!
    bhi .l113_21
    add r0, sp, #19
    mov r6, #0
    add r0, r0, #2
.l113_22:
    ldrb r3, [r1, -r6]
    strb r3, [r0, r6]
    add r6, r6, #1
    cmp r2, r6
    bne .l113_22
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
    bne .l113_23
    mov r0, r5
    mov r1, #32
    mov r2, r11
    bl __lasm_repeat
.l113_23:
    add r8, r6, #2
    add r6, sp, #56
    mov r0, r6
    bl strlen
    mov r2, r0
    mov r0, r5
    mov r1, r6
    bl __lasm_put
    cmp r9, #16
    bne .l113_24
    mov r0, r5
    mov r1, #48
    mov r2, r11
    bl __lasm_repeat
.l113_24:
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
    beq .l113_25
    mov r0, r5
    mov r1, #32
    mov r2, r11
    bl __lasm_repeat
.l113_25:
    add sp, sp, #100
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
    .section .rodata
.l113_0:
    .asciz "0123456789ABCDEF"
.l113_1:
    .asciz "0123456789abcdef"
    .balign 4

__lasm_print:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #124
    mov r4, r0
    add r0, sp, #32
    mov r11, r1
    sub r0, r0, #1
    str r2, [sp, #28]
    str r0, [sp, #12]
    str r4, [sp, #24]
.l114_0:
    add r6, r11, #1
    mov r8, #0
    b .l114_1
.l114_2:
    add r6, r6, #1
    add r8, r8, #1
.l114_1:
    ldrb r0, [r11, r8]
    cmp r0, #0
    cmpne r0, #37
    bne .l114_2
    mov r0, r4
    mov r1, r11
    mov r2, r8
    bl __lasm_put
    mov r1, r11
    ldrb r0, [r1, r8]!
    cmp r0, #0
    beq .l114_3
    ldr lr, [sp, #28]
    mov r7, #0
.l114_4:
    ldrb r0, [r6]
    cmp r0, #42
    ble .l114_5
    cmp r0, #48
    beq .l114_6
    mov r2, #1
    cmp r0, #45
    beq .l114_7
    cmp r0, #43
    bne .l114_8
    mov r2, #2
    b .l114_7
.l114_5:
    cmp r0, #32
    beq .l114_9
    cmp r0, #35
    bne .l114_10
    mov r2, #8
    b .l114_7
.l114_9:
    mov r2, #4
    b .l114_7
.l114_6:
    mov r2, #16
.l114_7:
    orr r7, r2, r7
    add r6, r6, #1
    b .l114_4
.l114_10:
    cmp r0, #42
    bne .l114_8
    ldr r0, [lr]
    add r2, r0, #4
    str r2, [lr]
    ldr r2, [r0]
    ldrb r0, [r6, #1]!
    cmp r2, #0
    mov r10, r2
    orr r7, r7, r2, lsr #31
    rsbmi r10, r2, #0
    b .l114_11
.l114_8:
    mov r10, #0
.l114_11:
    sub r2, r0, #48
    cmp r2, #9
    bhi .l114_12
.l114_13:
    add r3, r10, r10, lsl #2
    ldrb r2, [r6, #1]!
    add r0, r0, r3, lsl #1
    sub r10, r0, #48
    sub r0, r2, #48
    cmp r0, #10
    mov r0, r2
    blo .l114_13
    b .l114_14
.l114_12:
    mov r2, r0
.l114_14:
    mvn r9, #0
    cmp r2, #46
    bne .l114_15
    mov r3, r6
    mov r9, #0
    ldrb r0, [r3, #1]!
    cmp r0, #42
    bne .l114_16
    ldr r2, [lr]
    add r0, r2, #4
    str r0, [lr]
    ldrb r0, [r6, #2]!
    ldr r9, [r2]
    mov r3, r6
.l114_16:
    sub r2, r0, #48
    cmp r2, #9
    bhi .l114_17
.l114_18:
    add r6, r9, r9, lsl #2
    ldrb r2, [r3, #1]!
    add r0, r0, r6, lsl #1
    sub r9, r0, #48
    sub r0, r2, #48
    cmp r0, #10
    mov r0, r2
    blo .l114_18
    b .l114_19
.l114_15:
    mov r3, r6
    b .l114_19
.l114_17:
    mov r2, r0
.l114_19:
    mov r0, #4
.l114_20:
    cmp r2, #107
    ble .l114_21
    cmp r2, #115
    bgt .l114_22
    cmp r2, #108
    beq .l114_23
    cmp r2, #113
    beq .l114_24
    b .l114_25
.l114_21:
    cmp r2, #76
    beq .l114_26
    cmp r2, #104
    beq .l114_27
    cmp r2, #106
    bne .l114_25
.l114_24:
    mov r0, #8
    b .l114_28
.l114_22:
    cmp r2, #116
    cmpne r2, #122
    bne .l114_25
    mov r0, #4
    b .l114_28
.l114_23:
    mov r2, r3
    ldrb r6, [r2, #1]!
    cmp r6, #108
    moveq r3, r2
    cmp r0, #4
    movwne r0, #8
    cmp r6, #108
    movweq r0, #8
    b .l114_28
.l114_27:
    add r0, r0, r0, lsr #31
    asr r0, r0, #1
    b .l114_28
.l114_26:
    mov r0, #16
.l114_28:
    ldrb r2, [r3, #1]!
    b .l114_20
.l114_25:
    mov r6, #0
    strb r6, [sp, #98]
    strh r6, [sp, #96]
    sub r6, r2, #65
    cmp r6, #6
    bhi .l114_29
    mov r4, #1
    mov r5, #113
    tst r5, r4, lsl r6
    addne r2, r2, #32
    orrne r7, r7, #32
.l114_29:
    add r5, r3, #1
    cmp r2, #104
    bgt .l114_30
    cmp r2, #98
    ble .l114_31
    sub r6, r2, #101
    cmp r6, #3
    blo .l114_32
    cmp r2, #99
    beq .l114_33
    cmp r2, #100
    beq .l114_34
    b .l114_35
.l114_30:
    sub r12, r2, #105
    cmp r12, #15
    bhi .l114_35
    mov r4, #1
    movw r6, #37057
    tst r6, r4, lsl r12
    beq .l114_36
.l114_34:
    cmp r2, #112
    bne .l114_37
    ldr r1, [lr]
    add r3, r1, #4
    str r3, [lr]
    ldr r8, [r1]
    cmp r8, #0
    beq .l114_38
    orr r7, r7, #8
    add r11, sp, #32
    mov r1, #0
    b .l114_39
.l114_31:
    cmp r2, #96
    bgt .l114_40
    cmp r2, #37
    beq .l114_41
    cmp r2, #88
    beq .l114_34
    cmp r2, #0
    bne .l114_35
    b .l114_3
.l114_37:
    ldr r1, [lr]
    cmp r0, #8
    blt .l114_42
    add r1, r1, #7
    bic r1, r1, #7
    add r3, r1, #8
    str r3, [lr]
    ldr r8, [r1]
    ldr r1, [r1, #4]
    b .l114_43
.l114_36:
    cmp r12, #5
    beq .l114_44
    cmp r12, #10
    bne .l114_35
    ldr r0, [lr]
    mov r11, r5
    movw r5, :lower16:.l114_45
    cmp r9, #5
    add r1, r0, #4
    str r1, [lr]
    movw r1, :lower16:.l114_46
    ldr r0, [r0]
    movt r5, :upper16:.l114_45
    movt r1, :upper16:.l114_46
    movhi r5, r1
    cmp r0, #0
    movne r5, r0
    cmn r9, #1
    mov r0, r5
    ble .l114_47
    mov r1, r9
    bl strnlen
    b .l114_48
.l114_40:
    cmp r2, #97
    beq .l114_32
    cmp r2, #98
    beq .l114_34
.l114_35:
    ldr r4, [sp, #24]
    add r0, r11, r8
    sub r0, r3, r0
    add r2, r0, #1
    b .l114_49
.l114_32:
    ldr r0, [lr]
    mov r11, r5
    mov r5, #0
    movw r4, #1075
    add r0, r0, #7
    bic r0, r0, #7
    add r1, r0, #8
    str r1, [lr]
    ldr r1, [r0, #4]
    ldr r6, [r0]
    str r5, [sp, #44]
    lsr r0, r1, #31
    str r5, [sp, #40]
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
    movne r1, r5
    cmp r2, #97
    str r1, [sp, #56]
    bne .l114_50
    cmp r0, r3
    beq .l114_50
    ldr r4, [sp, #24]
    add r1, sp, #32
    mov r2, r7
    mov r3, r10
    str r9, [sp]
    mov r0, r4
    bl __lasm_hexfloat
    b .l114_0
.l114_42:
    add r3, r1, #4
    str r3, [lr]
    ldr r8, [r1]
    mov r1, #0
.l114_43:
    ldr r6, [sp, #12]
    cmp r2, #105
    add r11, sp, #32
    cmpne r2, #100
    bne .l114_39
    cmp r0, #7
    str r5, [sp, #20]
    bgt .l114_51
    cmp r0, #4
    beq .l114_52
    sxtb r1, r8
    cmp r0, #2
    sxtheq r1, r8
    mov r8, r1
.l114_52:
    asr r1, r8, #31
.l114_51:
    eor r0, r8, r1, asr #31
    eor r3, r1, r1, asr #31
    subs r8, r0, r1, asr #31
    sbc r5, r3, r1, asr #31
    cmp r1, #0
    bmi .l114_53
    ands r0, r7, #6
    beq .l114_54
.l114_53:
    tst r7, #2
    mov r0, #43
    movweq r0, #32
    cmn r1, #1
    movle r0, #45
    strb r0, [sp, #96]
    b .l114_54
.l114_39:
    cmp r0, #3
    str r5, [sp, #20]
    bgt .l114_55
    cmp r0, #2
    mov r0, #255
    movweq r0, #65535
    and r8, r8, r0
    mov r5, #0
    b .l114_56
.l114_50:
    ldr r4, [sp, #24]
    add r1, sp, #32
    mov r3, r7
    str r10, [sp]
    str r9, [sp, #4]
    mov r0, r4
    bl __lasm_float
    b .l114_0
.l114_55:
    mov r5, r1
.l114_56:
    ldr r6, [sp, #12]
    cmp r2, #98
    beq .l114_57
    cmp r2, #111
    bne .l114_54
    mov r0, #3
    mov r1, #1
    b .l114_58
.l114_54:
    and r0, r2, #223
    cmp r2, #112
    sub r0, r0, #88
    clz r0, r0
    lsr r0, r0, #5
    lsl r0, r0, #2
    movweq r0, #4
    b .l114_59
.l114_38:
    mov r0, #0
    str r0, [sp]
    movw r0, :lower16:.l114_60
    movt r0, :upper16:.l114_60
    str r0, [sp, #4]
    mov r0, #5
    b .l114_61
.l114_57:
    mov r0, #1
.l114_59:
    mov r1, #0
.l114_58:
    orrs r3, r8, r5
    str r1, [sp, #16]
    andsne r1, r7, #8
    bne .l114_62
    cmp r0, #0
    beq .l114_63
.l114_64:
    movw r12, :lower16:.l114_65
    movw r1, :lower16:.l114_66
    cmp r2, #88
    movt r12, :upper16:.l114_65
    movt r1, :upper16:.l114_66
    moveq r12, r1
    cmp r3, #0
    bne .l114_67
    mov r5, #64
    b .l114_68
.l114_62:
    cmp r0, #0
    beq .l114_63
    cmp r0, #4
    cmpne r0, #1
    bne .l114_64
    mov r1, #48
    cmp r2, #112
    strb r1, [sp, #96]
    mov r1, r2
    movweq r1, #120
    movw r12, :lower16:.l114_65
    strb r1, [sp, #97]
    movw r1, :lower16:.l114_66
    cmp r2, #88
    movt r12, :upper16:.l114_65
    movt r1, :upper16:.l114_66
    moveq r12, r1
.l114_67:
    mvn r1, #0
    mov r2, #63
    mvn r3, r1, lsl r0
.l114_69:
    and r6, r8, r3
    eor r4, r0, #31
    lsl r1, r5, #1
    ldrb r6, [r12, r6]
    strb r6, [r11, r2]
    lsr r6, r8, r0
    orr r8, r6, r1, lsl r4
    sub r2, r2, #1
    orrs r1, r8, r5, lsr r0
    lsr r5, r5, r0
    bne .l114_69
    add r5, r2, #1
.l114_68:
    add r3, sp, #96
    b .l114_70
.l114_63:
    cmp r5, #0
    bne .l114_71
    mov r5, #64
    b .l114_72
.l114_71:
    mov r6, #63
.l114_73:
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
    strb r2, [r11, r6]
    sub r6, r6, #1
    bhi .l114_73
    add r5, r6, #1
    ldr r6, [sp, #12]
    mov r8, r0
.l114_72:
    movw r2, #52429
    add r3, sp, #96
    cmp r8, #0
    movt r2, #52428
    beq .l114_70
.l114_74:
    umull r0, r1, r8, r2
    cmp r8, #10
    lsr r0, r1, #3
    add r1, r0, r0, lsl #2
    sub r1, r8, r1, lsl #1
    mov r8, r0
    orr r1, r1, #48
    strb r1, [r6, r5]
    sub r5, r5, #1
    bhs .l114_74
.l114_70:
    rsb r8, r5, #64
    cmp r9, #0
    mov r0, r9
    movwmi r0, #1
    sub r6, r0, r8
    cmn r9, #1
    bgt .l114_75
    ldr r4, [sp, #24]
    and r0, r7, #17
    cmp r0, #16
    bne .l114_76
    mov r0, r3
    add r9, r5, r10
    bl strlen
    sub r0, r9, r0
    add r3, sp, #96
    sub r0, r0, #64
    cmp r0, r6
    movgt r6, r0
    b .l114_76
.l114_75:
    ldr r4, [sp, #24]
.l114_76:
    cmp r6, #1
    mov r1, #1
    ldr r2, [sp, #16]
    movgt r1, r6
    tst r7, #8
    add r0, r11, r5
    moveq r1, r6
    cmp r2, #0
    moveq r1, r6
    stmib sp, {r0, r8}
    bic r1, r1, r1, asr #31
    str r1, [sp]
    mov r0, r4
    mov r1, r7
    mov r2, r10
    bl __lasm_field
    ldr r11, [sp, #20]
    b .l114_0
.l114_33:
    ldr r0, [lr]
    add r1, r0, #4
    str r1, [lr]
    ldr r0, [r0]
    strb r0, [sp, #100]
    mov r0, #0
    str r0, [sp]
    add r0, sp, #100
    str r0, [sp, #4]
    mov r0, #1
.l114_61:
    ldr r4, [sp, #24]
    movw r3, :lower16:.l114_45
    str r0, [sp, #8]
    mov r1, r7
    mov r2, r10
    movt r3, :upper16:.l114_45
    mov r0, r4
    bl __lasm_field
    mov r11, r5
    b .l114_0
.l114_41:
    ldr r4, [sp, #24]
    movw r1, :lower16:.l114_77
    movt r1, :upper16:.l114_77
    mov r2, #1
.l114_49:
    mov r0, r4
    bl __lasm_put
    mov r11, r5
    b .l114_0
.l114_44:
    ldr r1, [lr]
    cmp r0, #2
    ldr r4, [sp, #24]
    add r2, r1, #4
    str r2, [lr]
    ldr r1, [r1]
    ldr r2, [r4, #12]
    beq .l114_78
    cmp r0, #4
    beq .l114_79
    cmp r0, #8
    bne .l114_80
    mov r0, #0
    str r2, [r1]
    str r0, [r1, #4]
    mov r11, r5
    b .l114_0
.l114_47:
    bl strlen
.l114_48:
    ldr r4, [sp, #24]
    movw r3, :lower16:.l114_45
    mov r1, #0
    str r0, [sp, #8]
    stm sp, {r1, r5}
    mov r1, r7
    mov r0, r4
    mov r2, r10
    movt r3, :upper16:.l114_45
    bl __lasm_field
    b .l114_0
.l114_79:
    str r2, [r1]
    mov r11, r5
    b .l114_0
.l114_78:
    strh r2, [r1]
    mov r11, r5
    b .l114_0
.l114_80:
    strb r2, [r1]
    mov r11, r5
    b .l114_0
.l114_3:
    add sp, sp, #124
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
    .section .rodata
.l114_45:
    .zero 1
.l114_46:
    .asciz "(null)"
.l114_60:
    .asciz "(nil)"
.l114_65:
    .asciz "0123456789abcdef"
.l114_66:
    .asciz "0123456789ABCDEF"
.l114_77:
    .asciz "%"
    .balign 4

vfprintf:
    push {r4, r5, r6, r7, r11, lr}
    sub sp, sp, #288
    add r5, sp, #8
    str r2, [sp, #284]
    str r2, [sp, #4]
    add r2, sp, #4
    mov r6, #0
    mov r4, r0
    str r0, [sp, #8]
    mov r0, r5
    str r6, [sp, #24]
    str r6, [sp, #12]
    str r6, [sp, #20]
    bl __lasm_print
    ldr r3, [sp, #24]
    add r5, r5, #20
    mov r7, #4
.l115_0:
    cmp r3, r6
    bls .l115_1
    mov r0, r4
    add r1, r5, r6
    sub r2, r3, r6
    svc #0
    add r6, r0, r6
    cmp r0, #0
    bgt .l115_0
.l115_1:
    ldr r0, [sp, #20]
    add sp, sp, #288
    pop {r4, r5, r6, r7, r11, pc}

vsnprintf:
    push {r4, r5, r6, lr}
    sub sp, sp, #288
    mov r4, #0
    mov r12, r2
    subs r2, r1, #1
    str r3, [sp, #284]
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
    str r4, [sp, #20]
    str r3, [sp]
    bl __lasm_print
    ldr r0, [sp, #12]
    strb r4, [r0]
    ldr r0, [sp, #20]
    add sp, sp, #288
    pop {r4, r5, r6, pc}

vsprintf:
    push {r4, r5, r6, lr}
    sub sp, sp, #288
    add r12, sp, #12
    mov r4, #0
    mvn r3, #-2147483647
    stm r12, {r0, r3, r4}
    add r0, sp, #8
    str r2, [sp, #284]
    str r2, [sp, #4]
    add r2, sp, #4
    str r4, [sp, #24]
    bl __lasm_print
    ldr r0, [sp, #12]
    strb r4, [r0]
    ldr r0, [sp, #20]
    add sp, sp, #288
    pop {r4, r5, r6, pc}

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
    push {r4, r5, r6, lr}
    sub sp, sp, #288
    str r2, [sp, #304]
    add r2, sp, #304
    add r12, sp, #12
    str r3, [sp, #308]
    mov r4, #0
    mvn r3, #-2147483647
    stm r12, {r0, r3, r4}
    add r0, sp, #8
    str r2, [sp]
    str r2, [sp, #284]
    str r2, [sp, #4]
    add r2, sp, #4
    str r4, [sp, #24]
    bl __lasm_print
    ldr r0, [sp, #12]
    strb r4, [r0]
    ldr r0, [sp, #20]
    add sp, sp, #288
    pop {r4, r5, r6, lr}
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
    blo .l125_0
    ldr r3, [sp, #12]
    ldr r2, [sp, #8]
    pop {r11, lr}
    b vsnprintf
.l125_0:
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
.l126_0:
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
    blo .l129_0
    ldr r2, [sp, #16]
    ldr r3, [sp, #4]
    bl vsnprintf
    add sp, sp, #8
    pop {r11, pc}
.l129_0:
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
.l130_0:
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

__lasm_fives:
    push {r4, r5, r6, r7, r11, lr}
    cmp r1, #13
    blt .l134_0
    movw lr, #29589
    movt lr, #18626
.l134_1:
    mov r12, r1
    ldr r1, [r0]
    cmp r1, #1
    blt .l134_2
    mov r3, #0
    mov r2, #0
    mov r5, #0
.l134_3:
    add r6, r0, r2, lsl #2
    mov r4, r3
    add r2, r2, #1
    ldr r7, [r6, #4]
    cmp r1, r2
    umlal r5, r4, r7, lr
    str r5, [r6, #4]
    mov r5, r4
    bne .l134_3
    cmp r4, #0
    movne r3, r0
    addne r2, r1, #1
    strne r2, [r3], r1, lsl #2
    strne r4, [r3, #4]
.l134_2:
    sub r1, r12, #13
    cmp r12, #25
    bgt .l134_1
.l134_0:
    mov r2, #1
    cmp r1, #0
    beq .l134_4
.l134_5:
    add r2, r2, r2, lsl #2
    subs r1, r1, #1
    bne .l134_5
.l134_4:
    ldr r12, [r0]
    cmp r12, #1
    blt .l134_6
    mov lr, #0
    mov r1, #0
    mov r4, #0
.l134_7:
    add r5, r0, r1, lsl #2
    mov r3, lr
    add r1, r1, #1
    ldr r6, [r5, #4]
    cmp r12, r1
    umlal r4, r3, r6, r2
    str r4, [r5, #4]
    mov r4, r3
    bne .l134_7
    cmp r3, #0
    addne r1, r12, #1
    strne r1, [r0], r12, lsl #2
    strne r3, [r0, #4]
.l134_6:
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
    bmi .l135_0
    bic r2, r2, #31
    add r4, r0, r12, lsl #2
    sub lr, r1, r2
    add r2, r0, r3, lsl #2
    add r2, r2, #4
    add r9, r4, #4
    rsb r8, lr, #32
.l135_1:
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
    bgt .l135_1
.l135_0:
    cmp r1, #32
    blt .l135_2
    add r1, r0, #4
    mov r2, #0
    mov r3, r12
.l135_3:
    str r2, [r1], #4
    subs r3, r3, #1
    bne .l135_3
.l135_2:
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
    ble .l136_0
    mov r0, r9
    mov r1, r4
    b .l136_1
.l136_0:
    rsb r1, r4, #0
    mov r0, r10
.l136_1:
    bl __lasm_raise
    ldr lr, [r9]
    add r3, r4, r7
    ldr r0, [r10]
    mov r1, #0
    cmp r0, lr
    movgt lr, r0
.l136_2:
    add r2, r0, #1
    add r0, r10, r0, lsl #2
    str r2, [r10]
    str r1, [r0, #4]
    ldr r0, [r10]
    cmp r0, lr
    ble .l136_2
    ldr r0, [r9]
    cmp r0, lr
    bgt .l136_3
    mov r1, #0
.l136_4:
    add r2, r0, #1
    add r0, r9, r0, lsl #2
    str r2, [r9]
    str r1, [r0, #4]
    ldr r0, [r9]
    cmp r0, lr
    ble .l136_4
.l136_3:
    add r1, lr, #1
    str r1, [sp, #32]
    cmp r1, #1
    mov r0, r1
    movge r0, #1
    sub r8, r0, #1
    mov r0, r1
.l136_5:
    cmp r0, #1
    ble .l136_6
    ldr r7, [r9, r0, lsl #2]
    ldr r4, [r10, r0, lsl #2]
    sub r0, r0, #1
    cmp r4, r7
    beq .l136_5
    b .l136_7
.l136_6:
    add r0, r9, r8, lsl #2
    ldr r7, [r0, #4]
    add r0, r10, r8, lsl #2
    ldr r4, [r0, #4]
.l136_7:
    cmp lr, #0
    str r3, [sp, #8]
    bmi .l136_8
    ldr r1, [sp, #32]
    add r0, r9, #4
    add r3, r10, #4
    mov r12, #0
    mov r2, #0
    mov r11, #0
.l136_9:
    ldr r6, [r3]
    cmp r4, r7
    blo .l136_10
    ldr r5, [r0]
    adds r5, r11, r5
    adc r11, r12, #0
    subs r6, r6, r5
    rsc r5, r11, #0
    lsr r11, r5, #31
.l136_10:
    orr r2, r2, r6, lsl #1
    str r2, [r3], #4
    add r0, r0, #4
    subs r1, r1, #1
    lsr r2, r6, #31
    bne .l136_9
.l136_8:
    cmp r4, r7
    bhs .l136_11
    ldr r1, [sp, #32]
.l136_12:
    cmp r1, #1
    ble .l136_13
    ldr r7, [r9, r1, lsl #2]
    ldr r0, [r10, r1, lsl #2]
    sub r1, r1, #1
    cmp r0, r7
    beq .l136_12
    b .l136_14
.l136_11:
    ldr r1, [sp, #8]
    b .l136_15
.l136_13:
    add r0, r9, r8, lsl #2
    ldr r7, [r0, #4]
    add r0, r10, r8, lsl #2
    ldr r0, [r0, #4]
.l136_14:
    cmp lr, #0
    bmi .l136_16
    ldr r1, [sp, #32]
    add r4, r9, #4
    add r3, r10, #4
    mov r12, #0
    mov r2, #0
    mov r11, #0
.l136_17:
    ldr r6, [r3]
    cmp r0, r7
    blo .l136_18
    ldr r5, [r4]
    adds r5, r11, r5
    adc r11, r12, #0
    subs r6, r6, r5
    rsc r5, r11, #0
    lsr r11, r5, #31
.l136_18:
    orr r2, r2, r6, lsl #1
    str r2, [r3], #4
    add r4, r4, #4
    subs r1, r1, #1
    lsr r2, r6, #31
    bne .l136_17
.l136_16:
    ldr r1, [sp, #8]
    sub r1, r1, #1
.l136_15:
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
    bmi .l136_19
    str r2, [sp]
    str r1, [sp, #8]
    beq .l136_20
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
.l136_21:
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
.l136_22:
    cmp r1, #1
    ble .l136_23
    ldr r4, [r9, r1, lsl #2]
    ldr r0, [r10, r1, lsl #2]
    sub r1, r1, #1
    cmp r0, r4
    beq .l136_22
    b .l136_24
.l136_23:
    ldr r0, [sp, #16]
    ldr r4, [r0]
    ldr r0, [sp, #12]
    ldr r0, [r0]
.l136_24:
    cmp lr, #0
    bmi .l136_25
    ldr r3, [sp, #24]
    mov r7, #0
    ldr r1, [sp, #20]
    mov r11, #0
    ldr r2, [sp, #32]
.l136_26:
    ldr r5, [r1]
    cmp r0, r4
    blo .l136_27
    ldr r6, [r3]
    adds r6, r11, r6
    adc r11, r12, #0
    subs r5, r5, r6
    rsc r6, r11, #0
    lsr r11, r6, #31
.l136_27:
    orr r6, r7, r5, lsl #1
    str r6, [r1], #4
    add r3, r3, #4
    subs r2, r2, #1
    lsr r7, r5, #31
    bne .l136_26
.l136_25:
    cmp r0, r4
    ldr r0, [sp, #28]
    mov r11, #0
    add r8, r8, #1
    movwhs r11, #1
    cmp r8, r0
    blt .l136_21
    b .l136_28
.l136_19:
    movw r0, :lower16:__lasm_errno
    mov r1, #34
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mov r0, r2
    b .l136_29
.l136_20:
    mov r11, #1
.l136_28:
    ldr r0, [sp, #8]
    cmp lr, #0
    bmi .l136_30
    ldr r6, [sp]
    add r1, r10, #4
    add r2, lr, #1
    mov r7, #0
.l136_31:
    ldr r3, [r1], #4
    subs r2, r2, #1
    orr r7, r3, r7
    bne .l136_31
    b .l136_32
.l136_30:
    mov r7, #0
    ldr r6, [sp]
.l136_32:
    cmp r0, r6
    bge .l136_33
    orrs r1, r11, r7
    beq .l136_34
    movw r1, :lower16:__lasm_errno
    mov r2, #34
    movt r1, :upper16:__lasm_errno
    str r2, [r1]
.l136_33:
    cmp r11, #0
    beq .l136_34
    cmp r7, #0
    bne .l136_35
    ldr r1, [sp, #72]
    ldrb r1, [r1]
    tst r1, #1
    beq .l136_34
.l136_35:
    mov r2, #0
.l136_36:
    ldr r3, [sp, #72]
    ldr r1, [r3, -r2, lsl #2]
    adds r1, r1, #1
    str r1, [r3, -r2, lsl #2]
    bne .l136_34
    sub r1, r2, #1
    cmn r2, #3
    mov r2, r1
    bne .l136_36
.l136_34:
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
    ble .l136_37
    movw r0, :lower16:__lasm_errno
    mov r1, #34
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    mvn r0, #-2147483648
    b .l136_29
.l136_37:
    cmp r0, r6
    ldrlt r0, [sp, #4]
    ldrlt r0, [r0, #4]
.l136_29:
    add sp, sp, #36
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}

__lasm_read:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #844
    mov r12, r3
    mov r3, #0
    cmp r0, r1
    str r3, [r12, #36]
    str r0, [r12, #28]
    str r3, [r12]
    bhs .l137_0
    ldrb r3, [r0]
    sub r3, r3, #45
    clz r3, r3
    lsr r3, r3, #5
    str r3, [r12, #4]
    ldrb r3, [r0]
    cmp r3, #43
    cmpne r3, #45
    addeq r0, r0, #1
    b .l137_1
.l137_0:
    str r3, [r12, #4]
.l137_1:
    movw r7, :lower16:.l137_2
    subs r4, r1, r0
    mov r3, #0
    mov r6, #105
    movlo r4, r3
    movt r7, :upper16:.l137_2
    str r1, [sp, #28]
.l137_3:
    cmp r4, r3
    beq .l137_4
    ldrb r1, [r0, r3]
    sub r5, r1, #65
    cmp r5, #26
    addlo r1, r1, #32
    cmp r1, r6
    bne .l137_5
    add r1, r7, r3
    add r3, r3, #1
    cmp r3, #8
    ldrb r6, [r1, #1]
    bne .l137_3
    mov r3, #8
    b .l137_6
.l137_4:
    mov r3, r4
.l137_5:
    cmp r3, #2
    bls .l137_7
.l137_6:
    mov r1, #2
    cmp r3, #8
    str r1, [r12]
    mov r1, r3
    movwne r1, #3
    add r0, r0, r1
    mov r1, #0
    cmp r3, #8
    movwlo r1, #1
    subs r2, r3, #3
    movwne r2, #1
    and r1, r2, r1
    str r0, [r12, #28]
    str r0, [r12, #32]
    str r1, [r12, #36]
.l137_8:
    add sp, sp, #844
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l137_7:
    movw r7, :lower16:.l137_9
    mov r3, #0
    mov r6, #110
    movt r7, :upper16:.l137_9
.l137_10:
    cmp r4, r3
    beq .l137_11
    ldrb r1, [r0, r3]
    sub r5, r1, #65
    cmp r5, #26
    addlo r1, r1, #32
    cmp r1, r6
    bne .l137_12
    add r1, r7, r3
    add r3, r3, #1
    cmp r3, #3
    ldrb r6, [r1, #1]
    bne .l137_10
    b .l137_13
.l137_12:
    mov r4, r3
.l137_11:
    cmp r4, #3
    bne .l137_14
.l137_13:
    ldr r3, [sp, #28]
    add r1, r0, #3
    mov r2, #3
    str r1, [r12, #28]
    cmp r1, r3
    str r2, [r12]
    str r1, [r12, #32]
    bhs .l137_8
    ldrb r1, [r0, #3]
    cmp r1, #40
    bne .l137_8
    add r2, r0, #4
    cmp r2, r3
    bhs .l137_8
    sub r0, r3, r0
    sub r0, r0, #4
.l137_15:
    ldrb r1, [r2]
    cmp r1, #95
    beq .l137_16
    sub r3, r1, #48
    cmp r3, #10
    blo .l137_16
    sub r3, r1, #65
    cmp r3, #26
    mov r3, r1
    addlo r3, r3, #32
    sub r3, r3, #97
    cmp r3, #25
    bhi .l137_17
.l137_16:
    subs r0, r0, #1
    add r2, r2, #1
    bne .l137_15
    b .l137_8
.l137_14:
    ldr r7, [sp, #28]
    mov r10, #0
    str r2, [sp, #12]
    cmp r0, r7
    str r12, [sp, #8]
    bhs .l137_18
    ldrb r1, [r0]
    cmp r1, #48
    bne .l137_18
    add r1, r0, #1
    mov r3, #0
    cmp r1, r7
    ldrblo r3, [r1]
    sub r1, r3, #65
    cmp r1, #26
    addlo r3, r3, #32
    cmp r3, #120
    bne .l137_18
    add r1, r0, #2
    mov r6, r7
    mov r7, #0
    cmp r1, r6
    bhs .l137_19
    ldrb r1, [r0, #2]
    mov r3, #2
    uxtb r1, r1
    cmp r1, #46
    movweq r3, #3
    add r1, r0, r3
    cmp r1, r6
    bhs .l137_19
    ldrb r7, [r1]
    sub r3, r7, #48
    cmp r3, #10
    blo .l137_20
.l137_19:
    sub r1, r7, #65
    mvn r3, #0
    cmp r1, #26
    addlo r7, r7, #32
    sub r1, r7, #97
    cmp r1, #6
    sublo r3, r7, #87
.l137_20:
    lsr r1, r3, #31
    ldr r7, [sp, #28]
    str r1, [r12, #36]
    mov r1, #2
    bic r1, r1, r3, lsr #30
    add r0, r0, r1
    mvn r1, r3
    lsr r1, r1, #31
    b .l137_21
.l137_18:
    mov r1, #0
.l137_21:
    cmp r1, #0
    mov r2, #16
    movweq r2, #10
    mov r9, #268435456
    str r2, [sp, #24]
    add r2, sp, #440
    movweq r9, #51712
    add r2, r2, #4
    str r2, [sp, #16]
    mov r2, #0
    movteq r9, #15258
    mov r6, #1
    mov r11, #0
    mov lr, #0
    mov r8, #0
    str r10, [sp, #440]
    str r2, [sp, #32]
    str r1, [sp, #20]
.l137_22:
    cmp r0, r7
    bhs .l137_23
    ldrb r3, [r0]
    cmp lr, #0
    mov r12, lr
    movwne r12, #1
    cmp r3, #46
    cmpeq lr, #0
    beq .l137_24
    sub r5, r3, #48
    cmp r5, #10
    bhs .l137_25
    b .l137_26
.l137_23:
    cmp lr, #0
    mov r12, lr
    movwne r12, #1
    mov r3, #0
.l137_25:
    cmp r1, #0
    beq .l137_27
    sub r4, r3, #65
    cmp r4, #26
    addlo r3, r3, #32
    sub r4, r3, #97
    cmp r4, #5
    bhi .l137_27
    sub r5, r3, #87
.l137_26:
    orrs r3, r5, r10
    add r10, r10, #1
    movne r3, r10
    cmp r3, #780
    ble .l137_28
    ldr r3, [sp, #32]
    mov r8, #1
    orr r3, r5, r3
    str r3, [sp, #32]
    eor r3, r12, #1
    add r11, r11, r3
    b .l137_29
.l137_28:
    ldr r4, [sp, #24]
    sub r11, r11, lr
    mul r6, r6, r4
    mla r2, r2, r4, r5
    cmp r6, r9
    bne .l137_30
    ldr r12, [sp, #440]
    mov r7, #0
    cmp r12, #1
    blt .l137_31
    ldr r4, [sp, #16]
    mov r5, r12
.l137_32:
    ldr r1, [r4]
    mov r6, r7
    subs r5, r5, #1
    umlal r2, r6, r1, r9
    str r2, [r4], #4
    mov r2, r6
    bne .l137_32
    mov r2, r6
    ldr r1, [sp, #20]
.l137_31:
    orrs r4, r2, r7
    mov r6, #1
    addne r1, r12, #1
    strne r1, [sp, #440]
    addne r1, sp, #440
    mov r10, r3
    addne r1, r1, r12, lsl #2
    mov r8, #1
    ldr r7, [sp, #28]
    strne r2, [r1, #4]
    mov r2, #0
    ldrne r1, [sp, #20]
    b .l137_29
.l137_30:
    mov r8, #1
    mov r10, r3
    b .l137_29
.l137_24:
    mov lr, #1
.l137_29:
    add r0, r0, #1
    b .l137_22
.l137_27:
    cmp r8, #0
    ldr r8, [sp, #12]
    ldr r9, [sp, #8]
    beq .l137_8
    mov lr, r11
    ldr r11, [sp, #24]
    cmp r6, #1
    beq .l137_33
    ldr r12, [sp, #440]
    cmp r12, #1
    blt .l137_34
    add r1, sp, #440
    mov r4, #0
    add r5, r1, #4
    mov r3, r12
.l137_35:
    ldr r1, [r5]
    mov r7, r4
    subs r3, r3, #1
    umlal r2, r7, r1, r6
    str r2, [r5], #4
    mov r2, r7
    bne .l137_35
    mov r2, r7
    ldr r7, [sp, #28]
    b .l137_36
.l137_34:
    mov r4, #0
.l137_36:
    orrs r1, r2, r4
    addne r1, r12, #1
    strne r1, [sp, #440]
    addne r1, sp, #440
    addne r1, r1, r12, lsl #2
    strne r2, [r1, #4]
.l137_33:
    ldr r1, [sp, #32]
    cmp r1, #0
    beq .l137_37
    ldr r5, [sp, #440]
    cmp r5, #1
    blt .l137_38
    add r1, sp, #440
    mov r4, #0
    add r3, r1, #4
    mov r7, #1
    mov r2, r5
.l137_39:
    ldr r1, [r3]
    mov r6, r4
    subs r2, r2, #1
    umlal r7, r6, r1, r11
    str r7, [r3], #4
    mov r7, r6
    bne .l137_39
    ldr r7, [sp, #28]
    cmp r6, #0
    bne .l137_40
    b .l137_41
.l137_38:
    mov r6, #1
.l137_40:
    add r1, r5, #1
    str r1, [sp, #440]
    add r1, sp, #440
    add r1, r1, r5, lsl #2
    str r6, [r1, #4]
.l137_41:
    sub lr, lr, #1
.l137_37:
    str r0, [r9, #28]
    cmp r0, r7
    mov r3, #0
    ldr r6, [sp, #20]
    ldrblo r3, [r0]
    mov r2, #0
    sub r1, r3, #65
    cmp r1, #26
    mov r1, #112
    addlo r3, r3, #32
    cmp r6, #0
    movweq r1, #101
    cmp r3, r1
    bne .l137_42
    mov r1, r7
    add r7, r0, #1
    cmp r7, r1
    bhs .l137_43
    ldrb r3, [r7]
    cmp r3, #45
    beq .l137_44
    cmp r3, #43
    mov r6, #0
    bne .l137_45
.l137_44:
    add r7, r0, #2
    sub r0, r3, #45
    clz r0, r0
    lsr r6, r0, #5
    b .l137_45
.l137_42:
    mov r7, r0
    b .l137_46
.l137_43:
    mov r6, #0
.l137_45:
    ldr r0, [sp, #28]
    cmp r7, r0
    bhs .l137_47
    ldrb r3, [r7]
    sub r12, r3, #58
    cmn r12, #10
    blo .l137_48
    ldr r1, [sp, #28]
    mvn r0, r7
    add r5, r0, r1
    movw r0, #57600
    movt r0, #1525
.l137_49:
    add r1, r2, r2, lsl #2
    cmp r2, r0
    add r1, r3, r1, lsl #1
    sublt r2, r1, #48
    cmp r5, #0
    beq .l137_50
    add r7, r7, #1
    sub r5, r5, #1
    ldrb r3, [r7]
    sub r1, r3, #48
    cmp r1, #9
    bls .l137_49
.l137_48:
    cmn r12, #10
    strhs r7, [r9, #28]
    b .l137_47
.l137_17:
    cmp r1, #41
    addeq r0, r2, #1
    streq r0, [r12, #28]
    streq r0, [r12, #32]
    b .l137_8
.l137_50:
    ldr r7, [sp, #28]
    str r7, [r9, #28]
.l137_47:
    cmp r6, #0
    rsbne r2, r2, #0
.l137_46:
    ldr r1, [sp, #440]
    mov r5, r9
    str r7, [r9, #32]
    mov r7, #0
    cmp r1, #0
    ldr r1, [sp, #20]
    ldr r3, [r8, #4]
    mov r0, #1
    str r7, [r5, #12]!
    str r0, [r9]
    str r7, [r9, #16]
    str r7, [r9, #20]
    str r7, [r9, #24]
    str r3, [r9, #8]
    beq .l137_8
    mov r3, r1
    ldr r1, [r8, #8]
    str r0, [sp, #36]
    cmp r3, #0
    str r0, [sp, #40]
    movw r0, #21846
    movt r0, #21845
    lslne lr, lr, #2
    add r6, r2, lr
    smmul r2, r1, r0
    cmp r3, #0
    asr r1, r6, #31
    mov r3, r6
    add r1, r6, r1, lsr #30
    asrne r3, r1, #2
    add r1, r3, r10
    add r2, r2, r2, lsr #31
    cmp r1, r2
    ble .l137_51
    mvn r0, #-2147483648
    str r0, [r9, #8]
    b .l137_52
.l137_51:
    ldr r2, [r8, #4]
    smmul r0, r2, r0
    add r0, r0, r0, lsr #31
    sub r0, r0, #20
    cmp r1, r0
    bge .l137_53
.l137_52:
    movw r0, :lower16:__lasm_errno
    mov r1, #34
    movt r0, :upper16:__lasm_errno
    str r1, [r0]
    b .l137_8
.l137_53:
    ldr r0, [sp, #20]
    cmp r0, #0
    bne .l137_54
    cmp r6, #0
    beq .l137_54
    add r1, sp, #440
    add r0, sp, #36
    movgt r0, r1
    cmp r6, #0
    mov r1, r6
    rsbmi r1, r6, #0
    bl __lasm_fives
.l137_54:
    add r0, sp, #440
    add r1, sp, #36
    mov r2, r6
    mov r3, r8
    str r5, [sp]
    bl __lasm_round
    str r0, [r9, #8]
    b .l137_8
    .section .rodata
.l137_2:
    .asciz "infinity"
.l137_9:
    .asciz "nan"
    .balign 4

strtof:
    push {r4, r5, r6, lr}
    sub sp, sp, #40
    sub r6, r0, #1
    mov r4, r1
    mov r5, r0
.l138_0:
    ldrb r0, [r6, #1]!
    bl isspace
    cmp r0, #0
    bne .l138_0
    movw r2, :lower16:__lasm_formats
    mov r3, sp
    movt r2, :upper16:__lasm_formats
    mov r0, r6
    mvn r1, #0
    bl __lasm_read
    ldr r1, [sp]
    cmp r4, #0
    beq .l138_1
    ldr r0, [sp, #28]
    cmp r1, #0
    moveq r0, r5
    str r0, [r4]
.l138_1:
    movw r0, #0
    cmp r1, #1
    movt r0, #32640
    bgt .l138_2
    cmp r1, #0
    beq .l138_3
    cmp r1, #1
    bne .l138_4
    ldr r1, [sp, #8]
    cmn r1, #-2147483647
    ldrne r0, [sp, #12]
    addne r0, r0, r1, lsl #23
    addne r0, r0, #1056964608
    b .l138_5
.l138_2:
    cmp r1, #2
    beq .l138_5
    cmp r1, #3
    bne .l138_4
    add r0, r0, #4194304
    b .l138_5
.l138_4:
    mov r0, #0
.l138_5:
    ldr r1, [sp, #4]
    orr r0, r0, r1, lsl #31
.l138_6:
    vmov s0, r0
    add sp, sp, #40
    pop {r4, r5, r6, pc}
.l138_3:
    mov r0, #0
    b .l138_6

strtof.soft:
    push {r4, r5, r6, lr}
    sub sp, sp, #40
    sub r6, r0, #1
    mov r4, r1
    mov r5, r0
.l139_0:
    ldrb r0, [r6, #1]!
    bl isspace
    cmp r0, #0
    bne .l139_0
    movw r2, :lower16:__lasm_formats
    mov r3, sp
    movt r2, :upper16:__lasm_formats
    mov r0, r6
    mvn r1, #0
    bl __lasm_read
    ldr r1, [sp]
    cmp r4, #0
    beq .l139_1
    ldr r0, [sp, #28]
    cmp r1, #0
    moveq r0, r5
    str r0, [r4]
.l139_1:
    movw r0, #0
    cmp r1, #1
    movt r0, #32640
    bgt .l139_2
    cmp r1, #0
    beq .l139_3
    cmp r1, #1
    bne .l139_4
    ldr r1, [sp, #8]
    cmn r1, #-2147483647
    ldrne r0, [sp, #12]
    addne r0, r0, r1, lsl #23
    addne r0, r0, #1056964608
    b .l139_5
.l139_2:
    cmp r1, #2
    beq .l139_5
    cmp r1, #3
    bne .l139_4
    add r0, r0, #4194304
    b .l139_5
.l139_4:
    mov r0, #0
.l139_5:
    ldr r1, [sp, #4]
    orr r0, r0, r1, lsl #31
.l139_6:
    add sp, sp, #40
    pop {r4, r5, r6, pc}
.l139_3:
    mov r0, #0
    b .l139_6

strtod:
    push {r4, r5, r6, lr}
    sub sp, sp, #40
    sub r6, r0, #1
    mov r4, r1
    mov r5, r0
.l140_0:
    ldrb r0, [r6, #1]!
    bl isspace
    cmp r0, #0
    bne .l140_0
    movw r0, :lower16:__lasm_formats
    mov r3, sp
    movt r0, :upper16:__lasm_formats
    add r2, r0, #12
    mov r0, r6
    mvn r1, #0
    bl __lasm_read
    ldr r2, [sp]
    cmp r4, #0
    beq .l140_1
    ldr r0, [sp, #28]
    cmp r2, #0
    moveq r0, r5
    str r0, [r4]
.l140_1:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    cmp r2, #1
    bgt .l140_2
    cmp r2, #0
    beq .l140_3
    cmp r2, #1
    bne .l140_4
    ldr r2, [sp, #8]
    cmn r2, #-2147483647
    beq .l140_5
    movw r3, #1022
    ldr r1, [sp, #16]
    add r2, r2, r3
    ldr r0, [sp, #12]
    add r1, r1, r2, lsl #20
    b .l140_5
.l140_2:
    cmp r2, #2
    beq .l140_5
    cmp r2, #3
    bne .l140_4
    movw r1, #0
    movt r1, #32760
    b .l140_5
.l140_4:
    mov r1, #0
.l140_5:
    ldr r2, [sp, #4]
    orr r1, r1, r2, lsl #31
    vmov d0, r0, r1
.l140_6:
    add sp, sp, #40
    pop {r4, r5, r6, pc}
.l140_3:
    vmov d0, r0, r0
    b .l140_6

strtod.soft:
    push {r4, r5, r6, lr}
    sub sp, sp, #40
    sub r6, r0, #1
    mov r4, r1
    mov r5, r0
.l141_0:
    ldrb r0, [r6, #1]!
    bl isspace
    cmp r0, #0
    bne .l141_0
    movw r0, :lower16:__lasm_formats
    mov r3, sp
    movt r0, :upper16:__lasm_formats
    add r2, r0, #12
    mov r0, r6
    mvn r1, #0
    bl __lasm_read
    ldr r2, [sp]
    cmp r4, #0
    beq .l141_1
    ldr r0, [sp, #28]
    cmp r2, #0
    moveq r0, r5
    str r0, [r4]
.l141_1:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    cmp r2, #1
    bgt .l141_2
    cmp r2, #0
    beq .l141_3
    cmp r2, #1
    bne .l141_4
    ldr r2, [sp, #8]
    cmn r2, #-2147483647
    beq .l141_5
    movw r3, #1022
    ldr r1, [sp, #16]
    add r2, r2, r3
    ldr r0, [sp, #12]
    add r1, r1, r2, lsl #20
    b .l141_5
.l141_2:
    cmp r2, #2
    beq .l141_5
    cmp r2, #3
    bne .l141_4
    movw r1, #0
    movt r1, #32760
    b .l141_5
.l141_4:
    mov r1, #0
.l141_5:
    ldr r2, [sp, #4]
    orr r1, r1, r2, lsl #31
    vmov d16, r0, r1
.l141_6:
    vmov r0, r1, d16
    add sp, sp, #40
    pop {r4, r5, r6, pc}
.l141_3:
    vmov d16, r0, r0
    b .l141_6

strtold:
    push {r4, r5, r6, lr}
    sub sp, sp, #40
    sub r6, r0, #1
    mov r4, r1
    mov r5, r0
.l142_0:
    ldrb r0, [r6, #1]!
    bl isspace
    cmp r0, #0
    bne .l142_0
    movw r0, :lower16:__lasm_formats
    mov r3, sp
    movt r0, :upper16:__lasm_formats
    add r2, r0, #24
    mov r0, r6
    mvn r1, #0
    bl __lasm_read
    ldr r2, [sp]
    cmp r4, #0
    beq .l142_1
    ldr r0, [sp, #28]
    cmp r2, #0
    moveq r0, r5
    str r0, [r4]
.l142_1:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    cmp r2, #1
    bgt .l142_2
    cmp r2, #0
    beq .l142_3
    cmp r2, #1
    bne .l142_4
    ldr r2, [sp, #8]
    cmn r2, #-2147483647
    beq .l142_5
    movw r3, #1022
    ldr r1, [sp, #16]
    add r2, r2, r3
    ldr r0, [sp, #12]
    add r1, r1, r2, lsl #20
    b .l142_5
.l142_2:
    cmp r2, #2
    beq .l142_5
    cmp r2, #3
    bne .l142_4
    movw r1, #0
    movt r1, #32760
    b .l142_5
.l142_4:
    mov r1, #0
.l142_5:
    ldr r2, [sp, #4]
    orr r1, r1, r2, lsl #31
    vmov d0, r0, r1
.l142_6:
    add sp, sp, #40
    pop {r4, r5, r6, pc}
.l142_3:
    vmov d0, r0, r0
    b .l142_6

strtold.soft:
    push {r4, r5, r6, lr}
    sub sp, sp, #40
    sub r6, r0, #1
    mov r4, r1
    mov r5, r0
.l143_0:
    ldrb r0, [r6, #1]!
    bl isspace
    cmp r0, #0
    bne .l143_0
    movw r0, :lower16:__lasm_formats
    mov r3, sp
    movt r0, :upper16:__lasm_formats
    add r2, r0, #24
    mov r0, r6
    mvn r1, #0
    bl __lasm_read
    ldr r2, [sp]
    cmp r4, #0
    beq .l143_1
    ldr r0, [sp, #28]
    cmp r2, #0
    moveq r0, r5
    str r0, [r4]
.l143_1:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    cmp r2, #1
    bgt .l143_2
    cmp r2, #0
    beq .l143_3
    cmp r2, #1
    bne .l143_4
    ldr r2, [sp, #8]
    cmn r2, #-2147483647
    beq .l143_5
    movw r3, #1022
    ldr r1, [sp, #16]
    add r2, r2, r3
    ldr r0, [sp, #12]
    add r1, r1, r2, lsl #20
    b .l143_5
.l143_2:
    cmp r2, #2
    beq .l143_5
    cmp r2, #3
    bne .l143_4
    movw r1, #0
    movt r1, #32760
    b .l143_5
.l143_4:
    mov r1, #0
.l143_5:
    ldr r2, [sp, #4]
    orr r1, r1, r2, lsl #31
    vmov d16, r0, r1
.l143_6:
    vmov r0, r1, d16
    add sp, sp, #40
    pop {r4, r5, r6, pc}
.l143_3:
    vmov d16, r0, r0
    b .l143_6

atof:
    mov r1, #0
    b strtod

__lasm_scan:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #76
    mov r6, r0
    ldrb r0, [r1]
    str r2, [sp, #20]
    cmp r0, #0
    beq .l145_0
    mov lr, r1
    mov r9, #0
    str r3, [sp, #12]
    str r6, [sp, #16]
.l145_1:
    mov r4, lr
    bl isspace
    cmp r0, #0
    beq .l145_2
    sub r6, r6, #1
.l145_3:
    ldrb r0, [r6, #1]!
    bl isspace
    cmp r0, #0
    bne .l145_3
.l145_4:
    mov lr, r4
    b .l145_5
.l145_2:
    ldrb r0, [r4]
    mov lr, r4
    cmp r0, #37
    bne .l145_6
    mov r1, lr
    mov r7, #0
    ldrb r0, [r1, #1]!
    str r0, [sp, #32]
    sub r0, r0, #42
    clz r0, r0
    lsr r2, r0, #5
    ldrb r0, [r1, r2]!
    sub r3, r0, #48
    cmp r3, #9
    bhi .l145_7
    add r1, lr, r2
    mov r5, #0
    add r1, r1, #2
.l145_8:
    add r2, r5, r5, lsl #2
    ldrb r11, [r1], #1
    add r0, r0, r2, lsl #1
    sub r5, r0, #48
    sub r0, r11, #48
    cmp r0, #10
    mov r0, r11
    blo .l145_8
    sub r1, r1, #1
    b .l145_9
.l145_6:
    ldrb r1, [r6]
    cmp r1, r0
    bne .l145_10
    add r6, r6, #1
    b .l145_5
.l145_7:
    mov r5, #0
    mov r11, r0
.l145_9:
    add r8, r1, #2
    add r4, r1, #1
    mov r10, #4
.l145_11:
    cmp r11, #109
    bgt .l145_12
    cmp r11, #105
    bgt .l145_13
    cmp r11, #76
    beq .l145_14
    cmp r11, #104
    bne .l145_15
    add r0, r10, r10, lsr #31
    asr r10, r0, #1
    b .l145_16
.l145_12:
    cmp r11, #115
    ble .l145_17
    cmp r11, #116
    cmpne r11, #122
    bne .l145_15
    mov r10, #4
    b .l145_16
.l145_13:
    cmp r11, #106
    beq .l145_18
    cmp r11, #108
    bne .l145_15
    cmp r7, #0
    mov r10, #8
    movweq r10, #4
    add r7, r7, #1
    b .l145_16
.l145_17:
    cmp r11, #113
    bne .l145_19
.l145_18:
    mov r10, #8
    b .l145_16
.l145_14:
    mov r10, #16
.l145_16:
    ldrb r11, [r4], #1
    add r8, r8, #1
    b .l145_11
.l145_19:
    cmp r11, #110
    bne .l145_15
    ldr r0, [sp, #32]
    sub lr, r4, #1
    cmp r0, #42
    beq .l145_5
    ldr r2, [sp, #20]
    cmp r10, #8
    ldr r0, [r2]
    add r1, r0, #4
    str r1, [r2]
    mov r1, #8
    ldr r0, [r0]
    movge r10, r1
    ldr r1, [sp, #16]
    cmp r10, #2
    sub r2, r6, r1
    beq .l145_20
    cmp r10, #4
    beq .l145_21
    cmp r10, #8
    bne .l145_22
    asr r3, r2, #31
    strd r2, r3, [r0]
    b .l145_5
.l145_15:
    cmp r11, #91
    str r9, [sp, #24]
    cmpne r11, #99
    bne .l145_23
    mov r9, r6
    b .l145_24
.l145_23:
    sub r9, r6, #1
.l145_25:
    ldrb r0, [r9, #1]!
    bl isspace
    cmp r0, #0
    bne .l145_25
.l145_24:
    ldrb r3, [r9]
    cmp r3, #0
    beq .l145_26
    sub lr, r4, #1
    cmp r11, #37
    bne .l145_27
    cmp r3, #37
    bne .l145_28
    add r6, r9, #1
    ldr r9, [sp, #24]
    b .l145_5
.l145_27:
    cmp r11, #99
    mvn r0, #-2147483648
    movweq r0, #1
    cmp r5, #0
    movne r0, r5
    add r1, r9, r0
    cmp r0, #0
    sub r0, r11, #91
    mvnmi r1, #0
    cmp r0, #24
    str r1, [sp, #28]
    bhi .l145_29
    movw r2, #257
    mov r1, #1
    movt r2, #256
    tst r2, r1, lsl r0
    beq .l145_29
    ldr r0, [sp, #32]
    mov r10, #0
    cmp r0, #42
    beq .l145_30
    ldr r2, [sp, #20]
    ldr r0, [r2]
    add r1, r0, #4
    str r1, [r2]
    ldr r10, [r0]
.l145_30:
    ldr r7, [sp, #28]
    cmp r11, #91
    bne .l145_31
    ldrb r0, [r4]
    mov r1, r8
    sub r0, r0, #94
    clz r0, r0
    lsr r0, r0, #5
    ldrb r2, [r4, r0]
.l145_32:
    cmp r2, #0
    beq .l145_28
    ldrb r2, [r1, r0]
    add r1, r1, #1
    cmp r2, #93
    bne .l145_32
    add r0, r1, r0
    sub lr, r0, #1
.l145_31:
    cmp r9, r7
    bhs .l145_28
    mov r6, r9
.l145_33:
    ldrb r0, [r6]
    cmp r0, #0
    beq .l145_34
    cmp r11, #99
    beq .l145_35
    cmp r11, #115
    bne .l145_36
    mov r5, lr
    bl isspace
    clz r0, r0
    mov lr, r5
    lsr r5, r0, #5
    b .l145_37
.l145_36:
    ldrb r12, [r4]
    sub r1, r12, #94
    clz r1, r1
    lsr r5, r1, #5
    add r3, r4, r5
    cmp r3, lr
    bhs .l145_37
    mov r1, r5
.l145_38:
    mov r7, r4
    ldrb r2, [r7, r1]!
    cmp r2, #45
    bne .l145_39
    cmp r7, r3
    bls .l145_39
    add r7, r8, r1
    cmp r7, lr
    bhs .l145_39
    add r2, r4, r1
    ldrb r2, [r2, #-1]
    cmp r2, r0
    bhi .l145_40
    ldrb r2, [r7]
    cmp r2, r0
    blo .l145_40
    b .l145_41
.l145_39:
    cmp r2, r0
    beq .l145_41
.l145_40:
    add r1, r1, #1
    add r2, r4, r1
    cmp r2, lr
    blo .l145_38
    b .l145_42
.l145_41:
    subs r5, r12, #94
    movwne r5, #1
.l145_42:
    ldr r7, [sp, #28]
.l145_37:
    cmp r5, #0
    beq .l145_34
.l145_35:
    cmp r10, #0
    ldrbne r0, [r6]
    add r6, r6, #1
    strbne r0, [r10], #1
    moveq r10, #0
    cmp r6, r7
    bne .l145_33
    mov r6, r7
.l145_34:
    cmp r6, r9
    mov r0, #0
    beq .l145_28
    cmp r11, #99
    ldr r9, [sp, #24]
    cmpne r10, #0
    strbne r0, [r10]
    ldr r0, [sp, #32]
    subs r0, r0, #42
    movwne r0, #1
    add r9, r9, r0
    b .l145_5
.l145_21:
    str r2, [r0]
    b .l145_5
.l145_20:
    strh r2, [r0]
    b .l145_5
.l145_22:
    strb r2, [r0]
    b .l145_5
.l145_29:
    sub r0, r11, #65
    cmp r0, #26
    mvn r0, #96
    orrlo r11, r11, #32
    uxtab r0, r0, r11
    cmp r0, #23
    bhi .l145_28
    movw r1, #49418
    mov r2, #1
    movt r1, #144
    tst r1, r2, lsl r0
    beq .l145_43
    ldr r0, [sp, #28]
    mov r2, #0
    mov r12, #0
    cmp r9, r0
    movwlo r2, #1
    cmp r11, #112
    movweq r10, #4
    subs r1, r11, #105
    movne r12, #8
    cmpne r11, #111
    bne .l145_44
.l145_45:
    sub r7, r3, #45
    sub r3, r3, #43
    bic r3, r3, #2
    ldr r0, [sp, #28]
    clz r3, r3
    mov r6, #0
    cmp r9, r0
    clz r7, r7
    lsr r3, r3, #5
    movwlo r6, #1
    and r3, r6, r3
    lsr r7, r7, #5
    add r5, r9, r3
    str lr, [sp, #8]
    cmp r5, r0
    bhs .l145_46
    ldrb r3, [r5]
    cmp r3, #48
    bne .l145_46
    ldr r0, [sp, #28]
    add r6, r5, #1
    mov r3, #0
    cmp r6, r0
    ldrblo r3, [r6]
    sub r4, r3, #65
    cmp r4, #26
    addlo r3, r3, #32
    tst r12, #10
    cmpeq r3, #120
    beq .l145_47
    cmp r12, #7
    bhi .l145_48
    ldr r0, [sp, #12]
    cmp r0, #0
    beq .l145_48
    cmp r3, #98
    bne .l145_48
    add r6, r5, #2
    mov r12, #2
    b .l145_49
.l145_46:
    cmp r12, #0
    mov r3, #0
    movweq r12, #10
    mov r6, r5
.l145_50:
    cmp r10, #8
    mov r9, #0
    and lr, r7, r2
    mvneq r9, #0
    uxtb r2, r11
    cmp r2, #105
    mvn r8, #0
    cmpne r2, #100
    bne .l145_51
    lsrs r2, r9, #1
    rrx r7, r8
    adds r8, r7, lr
    adc r9, r2, #0
.l145_51:
    sub r2, r11, #100
    clz r1, r1
    clz r2, r2
    mov r5, #0
    lsr r1, r1, #5
    mov r7, #0
    lsr r2, r2, #5
    orr r0, r2, r1
    mov r1, #0
    str r0, [sp, #4]
.l145_52:
    ldr r0, [sp, #28]
    mov r2, #0
    cmp r6, r0
    bhs .l145_53
    ldrb r2, [r6]
    sub r4, r2, #48
    cmp r4, #10
    blo .l145_54
.l145_53:
    sub r4, r2, #65
    cmp r4, #26
    addlo r2, r2, #32
    sub r4, r2, #97
    cmp r4, #5
    bhi .l145_55
    sub r4, r2, #87
.l145_54:
    cmp r4, r12
    bhs .l145_55
    umull r5, r2, r5, r12
    mov r11, #0
    umull r3, r0, r7, r12
    adds r7, r2, r3
    mov r3, #1
    adc r2, r11, #0
    cmp r0, #0
    movwne r0, #1
    orrs r0, r0, r2
    beq .l145_56
    mov r1, #1
    b .l145_57
.l145_56:
    adds r5, r5, r4
    adcs r7, r7, #0
    adc r0, r11, #0
    subs r2, r8, r5
    sbcs r2, r9, r7
    movwlo r1, #1
    cmp r0, #0
    movwne r1, #1
.l145_57:
    add r6, r6, #1
    b .l145_52
.l145_55:
    cmp r3, #0
    beq .l145_28
    cmp r1, #0
    clz r1, r1
    movwne r0, :lower16:__lasm_errno
    movne r2, #34
    movtne r0, :upper16:__lasm_errno
    lsr r1, r1, #5
    strne r2, [r0]
    movne r5, r8
    ldr r2, [sp, #4]
    movne r7, r9
    rsbs r0, r5, #0
    orr r1, r2, r1
    rsc r3, r7, #0
    ands r1, lr, r1
    ldr r1, [sp, #32]
    moveq r3, r7
    moveq r0, r5
    cmp r1, #42
    bne .l145_58
    ldr r9, [sp, #24]
    ldr lr, [sp, #8]
    b .l145_5
.l145_43:
    mov r1, #113
    tst r1, r2, lsl r0
    beq .l145_28
    cmp r7, #0
    mov r0, r7
    movwne r0, #1
    cmp r10, #16
    movweq r0, #2
    movw r1, :lower16:__lasm_formats
    add r0, r0, r0, lsl #1
    movt r1, :upper16:__lasm_formats
    add r3, sp, #36
    mov r4, lr
    add r2, r1, r0, lsl #2
    ldr r1, [sp, #28]
    mov r0, r9
    bl __lasm_read
    ldr r1, [sp, #36]
    cmp r1, #0
    beq .l145_28
    ldr r0, [sp, #72]
    cmp r0, #0
    bne .l145_28
    ldr r0, [sp, #32]
    ldr r6, [sp, #68]
    ldr r9, [sp, #24]
    cmp r0, #42
    beq .l145_4
    ldr r3, [sp, #20]
    cmp r10, #16
    mov lr, r4
    ldr r0, [r3]
    add r2, r0, #4
    str r2, [r3]
    ldr r0, [r0]
    beq .l145_59
    cmp r7, #0
    beq .l145_60
.l145_59:
    mov r2, #0
    cmp r1, #3
    beq .l145_61
    movw r3, #0
    cmp r1, #2
    movt r3, #32752
    beq .l145_62
    cmp r1, #1
    bne .l145_63
    ldr r1, [sp, #44]
    cmn r1, #-2147483647
    beq .l145_62
    movw r7, #1022
    ldr r3, [sp, #52]
    add r1, r1, r7
    ldr r2, [sp, #48]
    add r3, r3, r1, lsl #20
    b .l145_62
.l145_58:
    ldr r7, [sp, #20]
    cmp r10, #8
    ldr r9, [sp, #24]
    ldr lr, [sp, #8]
    ldr r1, [r7]
    add r2, r1, #4
    str r2, [r7]
    ldr r1, [r1]
    mov r2, #8
    movge r10, r2
    cmp r10, #2
    beq .l145_64
    cmp r10, #4
    beq .l145_65
    cmp r10, #8
    bne .l145_66
    stm r1, {r0, r3}
    b .l145_67
.l145_44:
    and r7, r11, #247
    mov r12, #16
    cmp r7, #112
    beq .l145_45
    cmp r11, #98
    mov r12, #10
    movweq r12, #2
    b .l145_45
.l145_65:
    str r0, [r1]
    b .l145_67
.l145_64:
    strh r0, [r1]
    b .l145_67
.l145_66:
    strb r0, [r1]
    b .l145_67
.l145_47:
    add r6, r5, #2
    mov r12, #16
.l145_49:
    mov r3, #1
    b .l145_50
.l145_48:
    cmp r12, #0
    mov r3, #1
    movweq r12, #8
    b .l145_50
.l145_61:
    movw r3, #0
    movt r3, #32760
    b .l145_62
.l145_63:
    mov r3, #0
.l145_62:
    ldr r1, [sp, #40]
    orr r3, r3, r1, lsl #31
    strd r2, r3, [r0]
.l145_67:
    add r9, r9, #1
.l145_5:
    ldrb r0, [lr, #1]!
    cmp r0, #0
    bne .l145_1
    b .l145_68
.l145_60:
    movw r2, #0
    cmp r1, #3
    movt r2, #32640
    beq .l145_69
    cmp r1, #2
    beq .l145_70
    cmp r1, #1
    bne .l145_71
    ldr r1, [sp, #44]
    cmn r1, #-2147483647
    ldrne r2, [sp, #48]
    addne r1, r2, r1, lsl #23
    addne r2, r1, #1056964608
    b .l145_70
.l145_69:
    add r2, r2, #4194304
    b .l145_70
.l145_71:
    mov r2, #0
.l145_70:
    ldr r1, [sp, #40]
    orr r1, r2, r1, lsl #31
    str r1, [r0]
    b .l145_67
.l145_0:
    mov r9, #0
    b .l145_68
.l145_28:
    ldr r9, [sp, #24]
    b .l145_68
.l145_10:
    orrs r0, r1, r9
    b .l145_72
.l145_26:
    ldr r9, [sp, #24]
    cmp r9, #0
.l145_72:
    mvneq r9, #0
.l145_68:
    mov r0, r9
    add sp, sp, #76
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}

vsscanf:
    push {r11, lr}
    sub sp, sp, #8
    str r2, [sp, #4]
    mov r3, #0
    str r2, [sp]
    mov r2, sp
    bl __lasm_scan
    add sp, sp, #8
    pop {r11, pc}

sscanf:
    sub sp, sp, #8
    push {r11, lr}
    sub sp, sp, #8
    str r2, [sp, #16]
    add r2, sp, #16
    str r2, [sp, #4]
    add r2, sp, #4
    str r3, [sp, #20]
    mov r3, #0
    bl __lasm_scan
    add sp, sp, #8
    pop {r11, lr}
    add sp, sp, #8
    bx lr

__isoc99_vsscanf:
    push {r11, lr}
    sub sp, sp, #8
    str r2, [sp, #4]
    mov r3, #0
    str r2, [sp]
    mov r2, sp
    bl __lasm_scan
    add sp, sp, #8
    pop {r11, pc}

__isoc99_sscanf:
    sub sp, sp, #8
    push {r11, lr}
    sub sp, sp, #8
    str r2, [sp, #16]
    add r2, sp, #16
    str r2, [sp, #4]
    add r2, sp, #4
    str r3, [sp, #20]
    mov r3, #0
    bl __lasm_scan
    add sp, sp, #8
    pop {r11, lr}
    add sp, sp, #8
    bx lr

__isoc23_vsscanf:
    push {r11, lr}
    sub sp, sp, #8
    str r2, [sp, #4]
    mov r3, #1
    str r2, [sp]
    mov r2, sp
    bl __lasm_scan
    add sp, sp, #8
    pop {r11, pc}

__isoc23_sscanf:
    sub sp, sp, #8
    push {r11, lr}
    sub sp, sp, #8
    str r2, [sp, #16]
    add r2, sp, #16
    str r2, [sp, #4]
    add r2, sp, #4
    str r3, [sp, #20]
    mov r3, #1
    bl __lasm_scan
    add sp, sp, #8
    pop {r11, lr}
    add sp, sp, #8
    bx lr

__lasm_formats:
    .long 24, 4294967170, 127, 53, 4294966274, 1023, 53, 4294966274
    .long 1023
    .balign 4

clock_gettime:
    push {r7, lr}
    movw r7, #263
    mov r2, #0
    svc #0
    cmn r0, #1
    bgt .l153_0
    movw r2, :lower16:__lasm_errno
    rsb r1, r0, #0
    movt r2, :upper16:__lasm_errno
    str r1, [r2]
.l153_0:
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
    bgt .l154_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
.l154_0:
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
    bgt .l155_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
.l155_0:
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
    bgt .l156_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
.l156_0:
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
    bne .l157_0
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
.l157_1:
    movw r2, :lower16:__lasm_errno
    rsb r1, r1, #0
    movt r2, :upper16:__lasm_errno
    str r1, [r2]
.l157_0:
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
    bgt .l160_0
    movw r2, :lower16:__lasm_errno
    rsb r1, r0, #0
    movt r2, :upper16:__lasm_errno
    str r1, [r2]
.l160_0:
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
    bgt .l161_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
.l161_0:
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
    bgt .l162_0
    movw r1, :lower16:__lasm_errno
    rsb r0, r0, #0
    movt r1, :upper16:__lasm_errno
    str r0, [r1]
.l162_0:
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

scalbn:
    cmp r0, #1024
    blt .l165_0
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
    b .l165_1
.l165_0:
    movw r1, #64514
    movt r1, #65535
    cmp r0, r1
    bge .l165_2
    mov r2, #56623104
    mov r3, #0
    vmov d16, r3, r2
    movw r2, #63544
    movt r2, #65535
    cmp r0, r2
    vmul.f64 d0, d0, d16
    bhi .l165_3
    vmul.f64 d0, d0, d16
    cmn r0, #2960
    movw r2, #1938
    addhs r1, r0, r2
    b .l165_1
.l165_2:
    mov r1, r0
    b .l165_1
.l165_3:
    movw r1, #969
    add r1, r0, r1
.l165_1:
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
    blt .l166_0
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
    b .l166_1
.l166_0:
    movw r0, #64514
    movt r0, #65535
    cmp r2, r0
    bge .l166_2
    mov r1, #56623104
    mov r3, #0
    vmov d17, r3, r1
    movw r1, #63544
    movt r1, #65535
    cmp r2, r1
    vmul.f64 d16, d16, d17
    bhi .l166_3
    vmul.f64 d16, d16, d17
    cmn r2, #2960
    movw r1, #1938
    addhs r0, r2, r1
    b .l166_1
.l166_2:
    mov r0, r2
    b .l166_1
.l166_3:
    movw r0, #969
    add r0, r2, r0
.l166_1:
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
.l174_0:
    movw r1, #12288
    mov r0, #0
    movt r1, #16518
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l174_1
    movw r1, #0
    movt r1, #32752
    vmov d0, r0, r1
    bx lr
.l174_1:
    movw r1, #20480
    movt r1, #49287
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    vmovmi d0, r0, r0
    bxmi lr
.l174_2:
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
    bgt .l174_3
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
    ble .l174_4
    vadd.f64 d0, d18, d17
    b scalbn
.l174_4:
    vmov.f64 d19, #-5.000000e-01
    vmul.f64 d19, d18, d19
    vcmp.f64 d16, d19
    vmrs APSR_nzcv, fpscr
    bpl .l174_5
    vsub.f64 d0, d17, d18
.l174_3:
    b scalbn
.l174_5:
    vmov.f64 d0, d17
    b scalbn

__lasm_exp.soft:
    vmov d17, r0, r1
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    bvs .l175_0
    movw r1, #12288
    mov r0, #0
    movt r1, #16518
    vmov d16, r0, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    ble .l175_1
    movw r1, #0
    movt r1, #32752
    vmov d17, r0, r1
    b .l175_0
.l175_1:
    movw r1, #20480
    movt r1, #49287
    vmov d16, r0, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bpl .l175_2
    vmov d17, r0, r0
.l175_0:
    vmov r0, r1, d17
    bx lr
.l175_2:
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
    bgt .l175_3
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
    ble .l175_4
    vadd.f64 d17, d19, d18
    b .l175_3
.l175_4:
    vmov.f64 d17, #-5.000000e-01
    vmul.f64 d17, d19, d17
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l175_5
    vsub.f64 d17, d18, d19
    b .l175_3
.l175_5:
    vmov.f64 d17, d18
.l175_3:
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
    ble .l178_0
    vmov d1, r0, r0
.l178_1:
    vpop {d8}
    pop {r11, lr}
    b __lasm_exp
.l178_0:
    vrintm.f64 d16, d0
    vcmp.f64 d16, d0
    vmrs APSR_nzcv, fpscr
    bne .l178_2
    vcvt.s32.f64 s2, d0
    vmov.f64 d0, #1.000000e+00
    b .l178_3
.l178_2:
    vmov.f64 d16, #5.000000e-01
    movw r1, #57344
    movt r1, #49295
    vadd.f64 d16, d0, d16
    vmov d17, r0, r1
    vrintm.f64 d8, d16
    vcmp.f64 d8, d17
    vmrs APSR_nzcv, fpscr
    ble .l178_4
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
.l178_3:
    vmov r0, s2
    vpop {d8}
    pop {r11, lr}
    b scalbn
.l178_4:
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
    b .l178_1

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
    ble .l179_0
    mov r2, #0
.l179_1:
    vpop {d8}
    pop {r11, lr}
    b __lasm_exp
.l179_0:
    vrintm.f64 d17, d16
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bne .l179_2
    vmov.f64 d17, #1.000000e+00
    vmov r0, r1, d17
    vcvt.s32.f64 s0, d16
    b .l179_3
.l179_2:
    vmov.f64 d17, #5.000000e-01
    movw r1, #57344
    movt r1, #49295
    mov r0, #0
    vadd.f64 d17, d16, d17
    vmov d18, r0, r1
    vrintm.f64 d8, d17
    vcmp.f64 d8, d18
    vmrs APSR_nzcv, fpscr
    ble .l179_4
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
.l179_3:
    vmov r2, s0
    vpop {d8}
    pop {r11, lr}
    b scalbn
.l179_4:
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
    b .l179_1

exp10:
    movw r1, #0
    mov r0, #0
    movt r1, #16505
    vabs.f64 d17, d0
    vmov d16, r0, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    ble .l180_0
    vmov.f64 d16, #3.000000e+00
    vmul.f64 d0, d0, d16
    vmov d1, r0, r0
    b __lasm_exp
.l180_0:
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
    ble .l181_0
    vmov.f64 d17, #3.000000e+00
    mov r3, #0
    vmul.f64 d16, d16, d17
    vmov r0, r1, d16
    b __lasm_exp
.l181_0:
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
    beq .l184_0
    bvs .l184_0
    b .l184_1
.l184_1:
    movw r1, #0
    mov r0, #0
    movt r1, #15504
    vabs.f64 d16, d0
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bxmi lr
.l184_2:
    movw r1, #10240
    movt r1, #16518
    vmov d17, r0, r1
    vcmp.f64 d0, d17
    vmrs APSR_nzcv, fpscr
    ble .l184_3
    vmov d1, r0, r0
    b __lasm_exp
.l184_3:
    movw r0, #0
    mov r1, #0
    movt r0, #49220
    vmov d17, r1, r0
    vcmp.f64 d0, d17
    vmrs APSR_nzcv, fpscr
    bpl .l184_4
    vmov.f64 d0, #-1.000000e+00
    bx lr
.l184_4:
    movw r0, #7759
    movw r1, #55470
    movt r0, #16246
    movt r1, #30303
    vmov d17, r1, r0
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l184_5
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
.l184_5:
    push {r11, lr}
    bl __lasm_expm1
    pop {r11, lr}
.l184_0:
    bx lr

expm1.soft:
    vmov d16, r0, r1
    vcmp.f64 d16, #0
    vmrs APSR_nzcv, fpscr
    beq .l185_0
    bvs .l185_0
    b .l185_1
.l185_1:
    movw r3, #0
    mov r2, r0
    movt r3, #15504
    mov r0, #0
    vmov d18, r0, r3
    vabs.f64 d17, d16
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l185_2
.l185_0:
    vmov r0, r1, d16
    bx lr
.l185_2:
    movw r3, #10240
    movt r3, #16518
    vmov d18, r0, r3
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    ble .l185_3
    mov r0, r2
    mov r2, #0
    mov r3, #0
    b __lasm_exp
.l185_3:
    movw r0, #0
    mov r3, #0
    movt r0, #49220
    vmov d18, r3, r0
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bpl .l185_4
    vmov.f64 d16, #-1.000000e+00
    b .l185_0
.l185_4:
    movw r0, #7759
    movw r3, #55470
    movt r0, #16246
    movt r3, #30303
    vmov d18, r3, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l185_5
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
    b .l185_0
.l185_5:
    push {r11, lr}
    sub sp, sp, #16
    mov r0, sp
    mov r3, r1
    bl __lasm_expm1
    vldr d16, [sp]
    add sp, sp, #16
    pop {r11, lr}
    b .l185_0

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
    beq .l188_0
    vmov d1, r12, r12
    bl __lasm_log
    pop {r11, pc}
.l188_0:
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
    beq .l189_0
    add r0, sp, #8
    mov r3, r1
    str r12, [sp]
    str r12, [sp, #4]
    bl __lasm_log
    vldr d16, [sp, #8]
    b .l189_1
.l189_0:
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
.l189_1:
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
    beq .l190_0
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
.l190_0:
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
    beq .l191_0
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
    b .l191_1
.l191_0:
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
.l191_1:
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
    beq .l192_0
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
.l192_0:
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
    beq .l193_0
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
    b .l193_1
.l193_0:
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
.l193_1:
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
    beq .l194_0
    bvs .l194_0
    b .l194_1
.l194_1:
    movw r1, #0
    vabs.f64 d16, d0
    movt r1, #15504
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bxmi lr
.l194_2:
    vmov.f64 d17, #-1.000000e+00
    vcmp.f64 d0, d17
    vmrs APSR_nzcv, fpscr
    bls .l194_3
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
.l194_0:
    bx lr
.l194_3:
    vcmp.f64 d0, d17
    movw r0, :lower16:.l194_4
    movt r0, :upper16:.l194_4
    vmrs APSR_nzcv, fpscr
    addeq r0, r0, #8
    vldr d0, [r0]
    bx lr
    .section .rodata
    .balign 8
.l194_4:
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
    beq .l195_0
    bvs .l195_0
    b .l195_1
.l195_1:
    bfc r1, #31, #1
    vmov d17, r0, r1
    movw r0, #0
    movt r0, #15504
    vmov d18, r2, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bmi .l195_0
    vmov.f64 d17, #-1.000000e+00
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bls .l195_2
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
    b .l195_0
.l195_2:
    vcmp.f64 d16, d17
    movw r0, :lower16:.l195_3
    movt r0, :upper16:.l195_3
    vmrs APSR_nzcv, fpscr
    addeq r0, r0, #8
    vldr d16, [r0]
.l195_0:
    vmov r0, r1, d16
    bx lr
    .section .rodata
    .balign 8
.l195_3:
    .long 0, 2146959360, 0, 4293918720
    .balign 4

pow:
    vmov.f64 d16, #1.000000e+00
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    beq .l196_0
    push {r4, r5, r6, lr}
    vpush {d8, d9, d10}
    vcmp.f64 d1, #0
    vmov.f64 d9, d1
    vmrs APSR_nzcv, fpscr
    beq .l196_1
    vcmp.f64 d0, d9
    vmov.f64 d8, d0
    vmrs APSR_nzcv, fpscr
    bvs .l196_2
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
    bpl .l196_3
    cmp r5, #0
    beq .l196_3
    vmov r0, r1, d9
    bl __aeabi_d2lz
    and r4, r0, #1
.l196_3:
    movw r0, #0
    vabs.f64 d0, d8
    movt r0, #32752
    vmov d16, r6, r0
    vcmp.f64 d10, d16
    vmrs APSR_nzcv, fpscr
    bne .l196_4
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
    b .l196_5
.l196_4:
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    beq .l196_6
    mov r1, #0
    vmov d16, r1, r0
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    beq .l196_6
    vmov d16, r1, r1
    mov r2, #0
    eor r3, r5, #1
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    movwmi r2, #1
    tst r2, r3
    bne .l196_7
    vmov.f64 d16, #1.000000e+00
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    beq .l196_8
    mov r2, #1140850688
    vmov d16, r1, r2
    vcmp.f64 d10, d16
    vmrs APSR_nzcv, fpscr
    ble .l196_9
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
    b .l196_8
.l196_6:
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
.l196_5:
    vseleq.f64 d16, d16, d17
.l196_1:
    vpop {d8, d9, d10}
    pop {r4, r5, r6, lr}
.l196_0:
    vmov.f64 d0, d16
    bx lr
.l196_7:
    movw r0, #0
    movt r0, #32760
    vmov d16, r1, r0
    b .l196_1
.l196_9:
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
.l196_8:
    vneg.f64 d17, d16
    cmp r4, #0
    vcmp.f64 d8, #0
    vseleq.f64 d17, d16, d17
    vmrs APSR_nzcv, fpscr
    vmovmi.f64 d16, d17
    b .l196_1
.l196_2:
    vadd.f64 d16, d8, d9
    b .l196_1

pow.soft:
    push {r4, r5, r6, r7, r11, lr}
    vpush {d8, d9, d10}
    sub sp, sp, #24
    vmov.f64 d17, #1.000000e+00
    vmov d8, r0, r1
    vcmp.f64 d8, d17
    vmrs APSR_nzcv, fpscr
    beq .l197_0
    vmov d9, r2, r3
    vcmp.f64 d9, #0
    vmrs APSR_nzcv, fpscr
    beq .l197_0
    vcmp.f64 d8, d9
    vmrs APSR_nzcv, fpscr
    bvs .l197_1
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
    bpl .l197_2
    cmp r6, #0
    beq .l197_2
    mov r0, r2
    mov r1, r3
    bl __aeabi_d2lz
    and r5, r0, #1
.l197_2:
    movw r0, #0
    vabs.f64 d16, d8
    movt r0, #32752
    vmov d17, r7, r0
    vcmp.f64 d10, d17
    vmrs APSR_nzcv, fpscr
    bne .l197_3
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
    b .l197_0
.l197_3:
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    beq .l197_4
    mov r1, #0
    vmov d17, r1, r0
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    beq .l197_4
    vmov d17, r1, r1
    mov r2, #0
    eor r3, r6, #1
    vcmp.f64 d8, d17
    vmrs APSR_nzcv, fpscr
    movwmi r2, #1
    tst r2, r3
    bne .l197_5
    vmov.f64 d17, #1.000000e+00
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    beq .l197_6
    mov r1, #1140850688
    mov r4, #0
    vmov d17, r4, r1
    vcmp.f64 d10, d17
    vmrs APSR_nzcv, fpscr
    ble .l197_7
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
    b .l197_6
.l197_4:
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
    b .l197_0
.l197_5:
    movw r0, #0
    movt r0, #32760
    vmov d17, r1, r0
    b .l197_0
.l197_7:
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
.l197_6:
    vneg.f64 d16, d17
    cmp r5, #0
    vcmp.f64 d8, #0
    vseleq.f64 d16, d17, d16
    vmrs APSR_nzcv, fpscr
    vmovmi.f64 d17, d16
.l197_0:
    vmov r0, r1, d17
    add sp, sp, #24
    vpop {d8, d9, d10}
    pop {r4, r5, r6, r7, r11, pc}
.l197_1:
    vadd.f64 d17, d8, d9
    b .l197_0

cbrt:
    push {r11, lr}
    vpush {d8}
    vcmp.f64 d0, #0
    vmov.f64 d8, d0
    vmrs APSR_nzcv, fpscr
    beq .l198_0
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    vabs.f64 d0, d8
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bpl .l198_0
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
    b .l198_1
.l198_0:
    vmov.f64 d0, d8
.l198_1:
    vpop {d8}
    pop {r11, pc}

cbrt.soft:
    push {r4, lr}
    sub sp, sp, #24
    vmov d16, r0, r1
    mov r4, r1
    vcmp.f64 d16, #0
    vmrs APSR_nzcv, fpscr
    beq .l199_0
    movw r2, #0
    mov r1, #0
    movt r2, #32752
    vabs.f64 d16, d16
    vmov d17, r1, r2
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l199_0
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
    b .l199_1
.l199_0:
    mov r1, r4
.l199_1:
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
    bpl .l202_0
    movw r2, #0
    movt r2, #15920
    vmov d16, r1, r2
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bmi .l202_0
    movw r1, #31457
    movw r2, #5243
    movt r1, #16276
    movt r2, #18350
    vmov d16, r2, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bpl .l202_1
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
.l202_0:
    vmov.f64 d0, d8
    b .l202_2
.l202_1:
    movw r1, #0
    mov r4, #0
    movt r1, #16452
    vmov d16, r4, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l202_3
    movw r1, #14336
    movt r1, #16518
    vmov d16, r4, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l202_4
    vmov d0, r4, r0
    b .l202_5
.l202_3:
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
    b .l202_6
.l202_4:
    bl __lasm_half_exp
.l202_5:
    vmov r0, r1, d8
    vmov r0, r2, d0
.l202_6:
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d0, r0, r2
.l202_2:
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
    bpl .l203_0
    movw r5, #0
    movt r5, #15920
    vmov d18, r1, r5
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bmi .l203_0
    movw r1, #31457
    movw r5, #5243
    movt r1, #16276
    movt r5, #18350
    vmov d18, r5, r1
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l203_1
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
.l203_0:
    vmov r0, r1, d16
    b .l203_2
.l203_1:
    movw r1, #0
    mov r5, #0
    movt r1, #16452
    vmov d16, r5, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    ble .l203_3
    movw r1, #14336
    movt r1, #16518
    vmov d16, r5, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    ble .l203_4
    vmov d16, r5, r0
    b .l203_5
.l203_3:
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
    b .l203_5
.l203_4:
    mov r0, r2
    mov r1, r3
    bl __lasm_half_exp
    vmov d16, r0, r1
.l203_5:
    vmov r0, r1, d16
    lsr r2, r4, #31
    bfi r1, r2, #31, #1
.l203_2:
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
.l204_0:
    movw r2, #0
    movt r2, #16452
    vmov d16, r1, r2
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l204_1
    movw r2, #14336
    movt r2, #16518
    vmov d16, r1, r2
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    vmovgt d0, r1, r0
    bxgt lr
.l204_2:
    b __lasm_half_exp
.l204_1:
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
    bpl .l205_0
    movw r2, #0
    movt r2, #16452
    vmov d16, r3, r2
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    ble .l205_1
    movw r2, #14336
    movt r2, #16518
    vmov d16, r3, r2
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    ble .l205_2
    vmov d17, r3, r12
    b .l205_0
.l205_1:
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
.l205_0:
    vmov r0, r1, d17
    bx lr
.l205_2:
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
    bpl .l206_0
    movw r1, #0
    movt r1, #15920
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l206_1
.l206_2:
    vmov.f64 d0, d8
    b .l206_3
.l206_0:
    vcmp.f64 d8, d8
    vmrs APSR_nzcv, fpscr
    bvc .l206_4
    b .l206_2
.l206_1:
    vmov.f64 d17, #2.200000e+01
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    ble .l206_5
.l206_4:
    vmov.f64 d16, #1.000000e+00
.l206_6:
    vmov r0, r1, d8
    vmov r0, r2, d16
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d0, r0, r2
.l206_3:
    vpop {d8}
    pop {r11, pc}
.l206_5:
    movw r0, #31457
    movw r1, #5243
    movt r0, #16260
    movt r1, #18350
    vmov d17, r1, r0
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l206_7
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
    b .l206_2
.l206_7:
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
    b .l206_6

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
    bpl .l207_0
    movw r0, #0
    movt r0, #15920
    vmov d18, r1, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l207_1
.l207_2:
    vmov r0, r1, d16
    b .l207_3
.l207_0:
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    bvc .l207_4
    b .l207_2
.l207_1:
    vmov.f64 d18, #2.200000e+01
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    ble .l207_5
.l207_4:
    vmov.f64 d16, #1.000000e+00
.l207_6:
    vmov r0, r1, d16
    lsr r2, r4, #31
    bfi r1, r2, #31, #1
.l207_3:
    add sp, sp, #16
    pop {r4, pc}
.l207_5:
    movw r0, #31457
    movw r1, #5243
    movt r0, #16260
    movt r1, #18350
    vmov d18, r1, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l207_7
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
    b .l207_2
.l207_7:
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
    b .l207_6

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
    bpl .l208_0
    movw r1, #0
    movt r1, #15920
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bmi .l208_0
    movw r1, #0
    movt r1, #16816
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l208_1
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
    b .l208_2
.l208_1:
    vmul.f64 d16, d8, d8
    movw r0, #31457
    movw r1, #5243
    movt r0, #16260
    movt r1, #18350
    vmov d17, r1, r0
    vcmp.f64 d0, d17
    vmrs APSR_nzcv, fpscr
    bpl .l208_3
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
.l208_0:
    vmov.f64 d0, d8
    b .l208_4
.l208_3:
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
    beq .l208_5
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
.l208_5:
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
.l208_2:
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d0, r0, r2
.l208_4:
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
    bpl .l209_0
    movw r1, #0
    movt r1, #15920
    vmov d18, r0, r1
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bmi .l209_0
    movw r1, #0
    movt r1, #16816
    vmov d18, r0, r1
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    ble .l209_1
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
    b .l209_2
.l209_1:
    vmul.f64 d18, d17, d17
    movw r0, #31457
    movw r1, #5243
    movt r0, #16260
    movt r1, #18350
    vmov d19, r1, r0
    vcmp.f64 d16, d19
    vmrs APSR_nzcv, fpscr
    bpl .l209_3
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
.l209_0:
    vmov r0, r1, d17
    b .l209_4
.l209_3:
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
    beq .l209_5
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
.l209_5:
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
.l209_2:
    lsr r2, r4, #31
    bfi r1, r2, #31, #1
.l209_4:
    add sp, sp, #40
    pop {r4, pc}

acosh:
    vmov.f64 d17, #1.000000e+00
    vcmp.f64 d0, d17
    vmrs APSR_nzcv, fpscr
    bge .l210_0
    vcmp.f64 d0, d0
    movw r0, #0
    movt r0, #32760
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov d16, r1, r0
    vselvs.f64 d16, d0, d16
    b .l210_1
.l210_0:
    movw r1, #0
    mov r0, #0
    movt r1, #32752
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    beq .l210_1
    push {r11, lr}
    movw r1, #0
    movt r1, #16816
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l210_2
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
    b .l210_3
.l210_2:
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
    beq .l210_4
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
.l210_4:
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
.l210_3:
    pop {r11, lr}
.l210_1:
    vmov.f64 d0, d16
    bx lr

acosh.soft:
    vmov.f64 d16, #1.000000e+00
    vmov d18, r0, r1
    vcmp.f64 d18, d16
    vmrs APSR_nzcv, fpscr
    bge .l211_0
    vcmp.f64 d18, d18
    movw r0, #0
    movt r0, #32760
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov d16, r1, r0
    vselvs.f64 d17, d18, d16
    b .l211_1
.l211_0:
    movw r3, #0
    mov r2, r0
    movt r3, #32752
    mov r0, #0
    vmov d17, r0, r3
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    beq .l211_1
    push {r11, lr}
    sub sp, sp, #40
    movw r3, #0
    movt r3, #16816
    vmov d17, r0, r3
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    ble .l211_2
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
    b .l211_3
.l211_2:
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
    beq .l211_4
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
.l211_4:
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
.l211_3:
    add sp, sp, #40
    pop {r11, lr}
.l211_1:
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
    bpl .l212_0
    movw r0, #0
    mov r1, #0
    movt r0, #15920
    vmov d18, r1, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bmi .l212_1
    movw r0, #31457
    movw r1, #5243
    movt r0, #16260
    movt r1, #18350
    vmov d18, r1, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l212_2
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
    b .l212_1
.l212_0:
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bne .l212_3
    vmov r0, r1, d8
    lsr r0, r1, #31
    movw r1, #0
    movt r1, #32752
    bfi r1, r0, #31, #1
    mov r0, #0
    vmov d0, r0, r1
    b .l212_4
.l212_3:
    vcmp.f64 d8, d8
    movw r0, #0
    movt r0, #32760
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov d16, r1, r0
    vselvs.f64 d8, d8, d16
.l212_1:
    vmov.f64 d0, d8
.l212_4:
    vpop {d8}
    pop {r11, pc}
.l212_2:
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
    b .l212_4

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
    bpl .l213_0
    movw r0, #0
    mov r1, #0
    movt r0, #15920
    vmov d19, r1, r0
    vcmp.f64 d18, d19
    vmrs APSR_nzcv, fpscr
    bmi .l213_1
    movw r0, #31457
    movw r1, #5243
    movt r0, #16260
    movt r1, #18350
    vmov d19, r1, r0
    vcmp.f64 d18, d19
    vmrs APSR_nzcv, fpscr
    bpl .l213_2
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
    b .l213_1
.l213_0:
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    bne .l213_3
    movw r1, #0
    lsr r0, r4, #31
    movt r1, #32752
    bfi r1, r0, #31, #1
    mov r0, #0
    b .l213_4
.l213_3:
    vcmp.f64 d16, d16
    movw r0, #0
    movt r0, #32760
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov d17, r1, r0
    vselvs.f64 d16, d16, d17
.l213_1:
    vmov r0, r1, d16
.l213_4:
    add sp, sp, #24
    pop {r4, pc}
.l213_2:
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
    b .l213_4

__lasm_quarters:
    movw r1, #8699
    movw r12, #11544
    movt r1, #16361
    movt r12, #21572
    vmov d17, r12, r1
    vabs.f64 d16, d0
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bls .l214_0
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #84
    movw r1, #0
    mov r4, #0
    movt r1, #16688
    vmov d17, r4, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l214_1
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
    b .l214_2
.l214_0:
    mov r1, #0
    vstr d0, [r0]
    str r1, [r0, #8]
    str r1, [r0, #12]
    b .l214_3
.l214_1:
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
.l214_4:
    add r3, r9, r4
    mov r2, #0
    cmp r3, #37
    ldrls r2, [r6, r4, lsl #2]
    str r2, [r11, r4, lsl #2]
    add r4, r4, #1
    cmp r4, #7
    bne .l214_4
    add r10, sp, #20
    mov r2, #0
    mov r7, #0
    mov r3, #0
.l214_5:
    sub r6, r11, r7, lsl #2
    ldr r4, [r6, #24]
    mov r6, r2
    umlal r3, r6, r5, r4
    sub r4, r10, r7, lsl #2
    add r7, r7, #1
    cmp r7, #7
    str r3, [r4, #32]
    mov r3, r6
    bne .l214_5
    orr r3, r8, #1048576
    str r6, [sp, #24]
    mov r5, #0
    mov r6, #0
    mov r7, #0
.l214_6:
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
    bne .l214_6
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
.l214_7:
    cmp r3, #8
    bgt .l214_8
    add r1, r5, r4
    mov r7, #0
    cmp r3, #8
    ldr r6, [r1, #-4]
    beq .l214_9
    ldr r1, [r5, r4]
    b .l214_10
.l214_8:
    mov r7, #0
    mov r6, #0
.l214_9:
    mov r1, #0
.l214_10:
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
    bne .l214_7
    ldm sp, {r2, r3}
    cmn r3, #1
    ble .l214_11
    mov r1, r3
    b .l214_12
.l214_11:
    add r1, lr, #4
    mov r7, #0
.l214_13:
    ldr r6, [r1, r7, lsl #2]
    mvn r6, r6
    str r6, [r1, r7, lsl #2]
    add r7, r7, #1
    cmp r7, #4
    bne .l214_13
    ldr r1, [sp, #4]
    add r2, r2, #1
.l214_12:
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
.l214_2:
    add sp, sp, #84
    pop {r4, r5, r6, r7, r8, r9, r10, r11, lr}
.l214_3:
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
    bls .l215_0
    push {r4, r5, r6, r7, r8, r9, r10, lr}
    sub sp, sp, #84
    movw r3, #0
    mov r5, #0
    movt r3, #16688
    vmov d18, r5, r3
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l215_1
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
    b .l215_2
.l215_0:
    mov r0, #0
    vstr d16, [r2]
    str r0, [r2, #8]
    str r0, [r2, #12]
    bx lr
.l215_1:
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
.l215_3:
    add r7, r8, r5
    mov r3, #0
    cmp r7, #37
    ldrls r3, [r6, r5, lsl #2]
    str r3, [r10, r5, lsl #2]
    add r5, r5, #1
    cmp r5, #7
    bne .l215_3
    add r9, sp, #20
    mov r5, #0
    mov r7, #0
    mov r3, #0
.l215_4:
    sub r6, r10, r7, lsl #2
    ldr r4, [r6, #24]
    mov r6, r5
    umlal r3, r6, r0, r4
    sub r4, r9, r7, lsl #2
    add r7, r7, #1
    cmp r7, #7
    str r3, [r4, #32]
    mov r3, r6
    bne .l215_4
    orr r0, r1, #1048576
    str r6, [sp, #24]
    mov r1, #0
    mov r6, #0
    mov r7, #0
.l215_5:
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
    bne .l215_5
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
.l215_6:
    cmp r1, #8
    bgt .l215_7
    add r3, r5, r4
    mov r7, #0
    cmp r1, #8
    ldr r6, [r3, #-4]
    beq .l215_8
    ldr r3, [r5, r4]
    b .l215_9
.l215_7:
    mov r7, #0
    mov r6, #0
.l215_8:
    mov r3, #0
.l215_9:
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
    bne .l215_6
    ldm sp, {r0, r1}
    cmn r1, #1
    ble .l215_10
    mov r3, r1
    b .l215_11
.l215_10:
    add r3, lr, #4
    mov r7, #0
.l215_12:
    ldr r6, [r3, r7, lsl #2]
    mvn r6, r6
    str r6, [r3, r7, lsl #2]
    add r7, r7, #1
    cmp r7, #4
    bne .l215_12
    ldr r3, [sp, #4]
    add r0, r0, #1
.l215_11:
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
.l215_2:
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
    bpl .l220_0
    mov r1, #1044381696
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bxmi lr
.l220_1:
    push {r4, lr}
    sub sp, sp, #16
    mov r0, sp
    bl __lasm_quarters
    vldmia sp, {d0, d1}
    mov r4, r0
    tst r0, #1
    bne .l220_2
    bl __lasm_sin
    b .l220_3
.l220_0:
    vcmp.f64 d0, d0
    movw r1, #0
    movt r1, #32760
    vmrs APSR_nzcv, fpscr
    vmov d16, r0, r1
    vselvs.f64 d0, d0, d16
    bx lr
.l220_2:
    bl __lasm_cos
.l220_3:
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
    bpl .l221_0
    mov r3, #1044381696
    vmov d18, r2, r3
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bmi .l221_1
    push {r4, lr}
    sub sp, sp, #16
    mov r2, sp
    bl __lasm_quarters
    mov r4, r0
    ldm sp, {r0, r1, r2, r3}
    tst r4, #1
    bne .l221_2
    bl __lasm_sin
    b .l221_3
.l221_0:
    vcmp.f64 d16, d16
    movw r0, #0
    movt r0, #32760
    vmrs APSR_nzcv, fpscr
    vmov d17, r2, r0
    vselvs.f64 d16, d16, d17
    b .l221_1
.l221_2:
    bl __lasm_cos
.l221_3:
    vmov d17, r0, r1
    cmp r4, #2
    vneg.f64 d16, d17
    vmovlo.f64 d16, d17
    add sp, sp, #16
    pop {r4, lr}
.l221_1:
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
    bpl .l222_0
    push {r4, lr}
    sub sp, sp, #16
    mov r0, sp
    bl __lasm_quarters
    vldmia sp, {d0, d1}
    add r4, r0, #1
    tst r0, #1
    bne .l222_1
    bl __lasm_cos
    b .l222_2
.l222_0:
    vcmp.f64 d0, d0
    movw r1, #0
    movt r1, #32760
    vmrs APSR_nzcv, fpscr
    vmov d16, r0, r1
    vselvs.f64 d0, d0, d16
    bx lr
.l222_1:
    bl __lasm_sin
.l222_2:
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
    bpl .l223_0
    push {r4, lr}
    sub sp, sp, #16
    mov r2, sp
    bl __lasm_quarters
    mov r12, r0
    ldm sp, {r0, r1, r2, r3}
    add r4, r12, #1
    tst r12, #1
    bne .l223_1
    bl __lasm_cos
    b .l223_2
.l223_0:
    vcmp.f64 d16, d16
    movw r0, #0
    movt r0, #32760
    vmrs APSR_nzcv, fpscr
    vmov d17, r2, r0
    vselvs.f64 d16, d16, d17
    b .l223_3
.l223_1:
    bl __lasm_sin
.l223_2:
    vmov d16, r0, r1
    tst r4, #2
    vneg.f64 d17, d16
    vseleq.f64 d16, d16, d17
    add sp, sp, #16
    pop {r4, lr}
.l223_3:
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
    bpl .l224_0
    vmov.f64 d0, d8
    mov r0, sp
    bl __lasm_quarters
    mov r6, r0
    mov r0, #1044381696
    vmov d16, r7, r0
    vldr d9, [sp]
    vcmp.f64 d10, d16
    vmrs APSR_nzcv, fpscr
    bpl .l224_1
    vldr d10, [sp, #8]
    b .l224_2
.l224_0:
    vcmp.f64 d8, d8
    movw r0, #0
    movt r0, #32760
    vmrs APSR_nzcv, fpscr
    vmov d16, r7, r0
    vselvs.f64 d16, d8, d16
    vstr d16, [r4]
    vstr d16, [r5]
    b .l224_3
.l224_1:
    vldr d10, [sp, #8]
    vmov.f64 d0, d9
    vmov.f64 d1, d10
    bl __lasm_sin
    vmov.f64 d8, d0
.l224_2:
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
.l224_3:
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
    bpl .l225_0
    mov r2, sp
    bl __lasm_quarters
    mov r6, r0
    mov r0, #1044381696
    vmov d16, r4, r0
    ldm sp, {r7, r10}
    vcmp.f64 d9, d16
    vmrs APSR_nzcv, fpscr
    bpl .l225_1
    ldr r5, [sp, #8]
    ldr r4, [sp, #12]
    b .l225_2
.l225_0:
    vcmp.f64 d8, d8
    movw r0, #0
    movt r0, #32760
    vmrs APSR_nzcv, fpscr
    vmov d16, r4, r0
    vselvs.f64 d16, d8, d16
    vstr d16, [r8]
    vstr d16, [r9]
    b .l225_3
.l225_1:
    ldr r5, [sp, #8]
    mov r0, r7
    ldr r4, [sp, #12]
    mov r1, r10
    mov r2, r5
    mov r3, r4
    bl __lasm_sin
    vmov d8, r0, r1
.l225_2:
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
.l225_3:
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
    bpl .l226_0
    mov r1, #1044381696
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bxmi lr
.l226_1:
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
    bne .l226_2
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
.l226_0:
    vcmp.f64 d0, d0
    movw r1, #0
    movt r1, #32760
    vmrs APSR_nzcv, fpscr
    vmov d16, r0, r1
    vselvs.f64 d0, d0, d16
    bx lr
.l226_2:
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
    bpl .l227_0
    mov r3, #1044381696
    vmov d18, r2, r3
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bmi .l227_1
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
    bne .l227_2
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
    b .l227_1
.l227_0:
    vcmp.f64 d16, d16
    movw r0, #0
    movt r0, #32760
    vmrs APSR_nzcv, fpscr
    vmov d17, r2, r0
    vselvs.f64 d16, d16, d17
.l227_1:
    vmov r0, r1, d16
    bx lr
.l227_2:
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
    b .l227_1

__lasm_atan:
    vmov.f64 d17, #1.000000e+00
    movw r1, #0
    movt r1, #16800
    vcmp.f64 d0, d17
    vmrs APSR_nzcv, fpscr
    ble .l228_0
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
    b .l228_1
.l228_0:
    vmov.f64 d16, d0
.l228_1:
    vmov.f64 d18, #1.600000e+01
    vmov.f64 d19, #5.000000e-01
    vmla.f64 d19, d16, d18
    vcvt.s32.f64 s4, d19
    vmov r0, s4
    cmp r0, #0
    beq .l228_2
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
.l228_2:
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
    ble .l228_3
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
.l228_3:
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
    ble .l229_0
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
    b .l229_1
.l229_0:
    vmov.f64 d19, d17
.l229_1:
    vmov.f64 d20, #1.600000e+01
    vmov.f64 d21, #5.000000e-01
    vmla.f64 d21, d19, d20
    vcvt.s32.f64 s0, d21
    vmov lr, s0
    cmp lr, #0
    beq .l229_2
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
.l229_2:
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
.l229_3:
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
    bvs .l230_0
    mov r1, #1044381696
    mov r0, #0
    vmov d16, r0, r1
    vabs.f64 d0, d8
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bmi .l230_0
    movw r1, #0
    movt r1, #17328
    vmov d16, r0, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l230_1
    vmov r0, r1, d8
    lsr r0, r1, #31
    movw r1, #8699
    movt r1, #16377
    bfi r1, r0, #31, #1
    movw r0, #11544
    movt r0, #21572
    vmov d0, r0, r1
    b .l230_2
.l230_0:
    vmov.f64 d0, d8
    b .l230_2
.l230_1:
    vmov d1, r0, r0
    bl __lasm_atan
    vmov r0, r1, d8
    vmov r0, r2, d0
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d0, r0, r2
.l230_2:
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
    bvs .l231_0
    mov r3, r4
    mov r1, #1044381696
    bfc r3, #31, #1
    mov r0, #0
    vmov d17, r0, r1
    vmov d16, r2, r3
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bmi .l231_0
    movw r1, #0
    movt r1, #17328
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    ble .l231_1
    movw r1, #8699
    lsr r0, r4, #31
    movt r1, #16377
    bfi r1, r0, #31, #1
    movw r0, #11544
    movt r0, #21572
    b .l231_2
.l231_0:
    mov r0, r2
    mov r1, r4
    b .l231_2
.l231_1:
    str r0, [sp]
    str r0, [sp, #4]
    add r0, sp, #8
    bl __lasm_atan
    ldr r1, [sp, #12]
    lsr r2, r4, #31
    ldr r0, [sp, #8]
    bfi r1, r2, #31, #1
.l231_2:
    add sp, sp, #24
    pop {r4, pc}

atan2:
    push {r4, r5, r6, lr}
    vpush {d8}
    vcmp.f64 d1, d0
    vmov.f64 d8, d0
    vmrs APSR_nzcv, fpscr
    bvs .l232_0
    vmov r0, r4, d1
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    bne .l232_1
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
    b .l232_2
.l232_1:
    vcmp.f64 d1, #0
    vmrs APSR_nzcv, fpscr
    bne .l232_3
    vmov r0, r1, d8
    lsr r0, r1, #31
    movw r1, #8699
    movt r1, #16377
.l232_4:
    bfi r1, r0, #31, #1
    movw r0, #11544
    movt r0, #21572
    vmov d0, r0, r1
    b .l232_2
.l232_3:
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
    bne .l232_5
    vcmp.f64 d16, d18
    movw r1, :lower16:.l232_6
    movt r1, :upper16:.l232_6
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
    b .l232_7
.l232_5:
    movw r0, #0
    mov r1, #0
    movt r0, #24368
    vmov d18, r1, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    vcmple.f64 d16, d18
    vmrsle APSR_nzcv, fpscr
    ble .l232_8
    movw r0, #0
    movt r0, #6768
    b .l232_9
.l232_8:
    movw r2, #0
    movt r2, #9968
    vmov d18, r1, r2
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    vcmppl.f64 d16, d18
    vmrspl APSR_nzcv, fpscr
    bpl .l232_10
.l232_9:
    vmov d18, r1, r0
    vmul.f64 d16, d16, d18
    vmul.f64 d17, d17, d18
.l232_10:
    movw r1, #0
    mov r0, #0
    movt r1, #15408
    vmov d18, r0, r1
    vmul.f64 d18, d16, d18
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l232_11
    cmn r4, #1
    ble .l232_12
    vdiv.f64 d0, d8, d1
    b .l232_2
.l232_11:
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
    ble .l232_13
    movw r0, #8699
    movw r1, #42534
    movt r0, #16377
    movt r1, #15505
    vmov d1, r5, r1
    vmov d0, r6, r0
    b .l232_14
.l232_13:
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
.l232_14:
    cmn r4, #1
    bgt .l232_15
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
.l232_15:
    vmov r0, r1, d8
    vmov r0, r2, d0
.l232_7:
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d0, r0, r2
.l232_2:
    vpop {d8}
    pop {r4, r5, r6, pc}
.l232_12:
    vmov r0, r1, d8
    lsr r0, r1, #31
    movw r1, #8699
    movt r1, #16393
    b .l232_4
.l232_0:
    vadd.f64 d0, d8, d1
    b .l232_2
    .section .rodata
    .balign 8
.l232_6:
    .long 1413754136, 1072243195, 1413754136, 1073291771
    .balign 4

atan2.soft:
    push {r4, r5, r11, lr}
    sub sp, sp, #24
    vmov d18, r0, r1
    vmov d19, r2, r3
    vcmp.f64 d19, d18
    vmrs APSR_nzcv, fpscr
    bvs .l233_0
    vcmp.f64 d18, #0
    mov r5, r3
    mov r4, r1
    vmrs APSR_nzcv, fpscr
    bne .l233_1
    movw r1, #8699
    lsr r0, r4, #31
    movt r1, #16393
    cmp r5, #0
    bfi r1, r0, #31, #1
    movw r0, #11544
    movt r0, #21572
    vmov d16, r0, r1
    vselge.f64 d16, d18, d16
.l233_2:
    vmov r0, r1, d16
    b .l233_3
.l233_1:
    vcmp.f64 d19, #0
    vmrs APSR_nzcv, fpscr
    bne .l233_4
    movw r1, #8699
    lsr r0, r4, #31
    movt r1, #16377
.l233_5:
    bfi r1, r0, #31, #1
    movw r0, #11544
    movt r0, #21572
    b .l233_3
.l233_4:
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
    bne .l233_6
    vcmp.f64 d16, d20
    movw r1, :lower16:.l233_7
    movt r1, :upper16:.l233_7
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
    b .l233_8
.l233_6:
    movw r0, #0
    mov r1, #0
    movt r0, #24368
    vmov d20, r1, r0
    vcmp.f64 d17, d20
    vmrs APSR_nzcv, fpscr
    vcmple.f64 d16, d20
    vmrsle APSR_nzcv, fpscr
    ble .l233_9
    movw r0, #0
    movt r0, #6768
    b .l233_10
.l233_9:
    movw r2, #0
    movt r2, #9968
    vmov d20, r1, r2
    vcmp.f64 d17, d20
    vmrs APSR_nzcv, fpscr
    vcmppl.f64 d16, d20
    vmrspl APSR_nzcv, fpscr
    bpl .l233_11
.l233_10:
    vmov d20, r1, r0
    vmul.f64 d16, d16, d20
    vmul.f64 d17, d17, d20
.l233_11:
    movw r1, #0
    mov r0, #0
    movt r1, #15408
    vmov d20, r0, r1
    vmul.f64 d20, d16, d20
    vcmp.f64 d17, d20
    vmrs APSR_nzcv, fpscr
    bpl .l233_12
    cmn r5, #1
    ble .l233_13
    vdiv.f64 d16, d18, d19
    b .l233_2
.l233_12:
    movw r1, #0
    movt r1, #17328
    vmov d18, r0, r1
    vmul.f64 d18, d16, d18
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    bpl .l233_14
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
    b .l233_15
.l233_14:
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
.l233_15:
    cmn r5, #1
    bgt .l233_8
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
.l233_8:
    vmov r0, r1, d16
    lsr r2, r4, #31
    bfi r1, r2, #31, #1
.l233_3:
    add sp, sp, #24
    pop {r4, r5, r11, pc}
.l233_13:
    movw r1, #8699
    lsr r0, r4, #31
    movt r1, #16393
    b .l233_5
.l233_0:
    vadd.f64 d16, d18, d19
    b .l233_2
    .section .rodata
    .balign 8
.l233_7:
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
    bls .l234_0
    vcmp.f64 d8, d8
    movw r0, #0
    movt r0, #32760
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov d16, r1, r0
    vselvs.f64 d8, d8, d16
    b .l234_1
.l234_0:
    mov r0, #1044381696
    mov r1, #0
    vmov d18, r1, r0
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bpl .l234_2
.l234_1:
    vmov.f64 d0, d8
    b .l234_3
.l234_2:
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
    beq .l234_4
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
.l234_4:
    movw r1, #0
    mov r2, #0
    movt r1, #17328
    vmov d19, r2, r1
    vmul.f64 d19, d17, d19
    vcmp.f64 d16, d19
    vmrs APSR_nzcv, fpscr
    ble .l234_5
    movw r0, #8699
    movw r1, #11544
    movt r0, #16377
    movt r1, #21572
    vmov d0, r1, r0
    b .l234_6
.l234_5:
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
.l234_6:
    vmov r0, r1, d8
    vmov r0, r2, d0
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d0, r0, r2
.l234_3:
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
    bls .l235_0
    vcmp.f64 d17, d17
    movw r0, #0
    movt r0, #32760
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov d16, r1, r0
    vselvs.f64 d17, d17, d16
    b .l235_1
.l235_0:
    mov r0, #1044381696
    mov r1, #0
    vmov d19, r1, r0
    vcmp.f64 d16, d19
    vmrs APSR_nzcv, fpscr
    bpl .l235_2
.l235_1:
    vmov r0, r1, d17
    b .l235_3
.l235_2:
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
    beq .l235_4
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
.l235_4:
    movw r1, #0
    mov r2, #0
    movt r1, #17328
    vmov d19, r2, r1
    vmul.f64 d19, d17, d19
    vcmp.f64 d19, d16
    vmrs APSR_nzcv, fpscr
    bpl .l235_5
    movw r0, #8699
    movw r1, #11544
    movt r0, #16377
    movt r1, #21572
    vmov d16, r1, r0
    b .l235_6
.l235_5:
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
.l235_6:
    vmov r0, r1, d16
    lsr r2, r4, #31
    bfi r1, r2, #31, #1
.l235_3:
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
    bls .l236_0
    vcmp.f64 d8, d8
    movw r0, #0
    movt r0, #32760
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov d16, r1, r0
    vselvs.f64 d0, d8, d16
    b .l236_1
.l236_0:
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
    bpl .l236_2
    vmov d0, r4, r0
    b .l236_1
.l236_2:
    vmov.f64 d18, #5.000000e-01
    movw r1, #0
    movt r1, #16800
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    ble .l236_3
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
    b .l236_4
.l236_3:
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
.l236_4:
    vadd.f64 d18, d18, d19
    vcmp.f64 d17, #0
    vmrs APSR_nzcv, fpscr
    beq .l236_5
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
.l236_5:
    movw r3, #0
    mov r2, #0
    movt r3, #17328
    movw r5, #23559
    vmov d19, r2, r3
    movt r5, #13076
    vmul.f64 d19, d16, d19
    vcmp.f64 d17, d19
    vmrs APSR_nzcv, fpscr
    ble .l236_6
    movw r1, #42534
    vmov d0, r4, r0
    movt r1, #15505
    vmov d1, r5, r1
    b .l236_7
.l236_6:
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
.l236_7:
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    bpl .l236_1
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
.l236_1:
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
    bls .l237_0
    vcmp.f64 d8, d8
    movw r0, #0
    movt r0, #32760
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    vmov d16, r1, r0
    vselvs.f64 d16, d8, d16
    b .l237_1
.l237_0:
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
    bpl .l237_2
    vmov d16, r4, r0
    b .l237_1
.l237_2:
    vmov.f64 d18, #5.000000e-01
    movw r1, #0
    movt r1, #16800
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    ble .l237_3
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
    b .l237_4
.l237_3:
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
.l237_4:
    vadd.f64 d18, d18, d19
    vcmp.f64 d17, #0
    vmrs APSR_nzcv, fpscr
    beq .l237_5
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
.l237_5:
    movw r3, #0
    mov r2, #0
    movt r3, #17328
    movw r5, #23559
    vmov d19, r2, r3
    movt r5, #13076
    vmul.f64 d19, d16, d19
    vcmp.f64 d19, d17
    vmrs APSR_nzcv, fpscr
    bpl .l237_6
    movw r1, #42534
    vmov d16, r4, r0
    movt r1, #15505
    str r5, [sp, #16]
    str r1, [sp, #20]
    b .l237_7
.l237_6:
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
.l237_7:
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    bpl .l237_1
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
.l237_1:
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
    beq .l238_0
    vmov d17, r1, r0
    vabs.f64 d20, d1
    vcmp.f64 d20, d17
    vmrs APSR_nzcv, fpscr
    bxeq lr
.l238_1:
    vcmp.f64 d16, d1
    vmrs APSR_nzcv, fpscr
    bvs .l238_2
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
    bls .l238_2
    movw r1, #0
    movt r1, #24368
    vmov d16, r0, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    ble .l238_3
    movw r0, #0
    mov r1, #0
    movt r0, #6768
    vmov d16, r1, r0
    movw r0, #0
    movt r0, #25968
    vmul.f64 d18, d18, d16
    vmul.f64 d17, d17, d16
    vmov d16, r1, r0
    b .l238_4
.l238_2:
    vadd.f64 d0, d19, d20
    bx lr
.l238_3:
    movw r1, #0
    movt r1, #9968
    vmov d16, r0, r1
    vcmp.f64 d18, d16
    vmrs APSR_nzcv, fpscr
    bpl .l238_5
    movw r1, #0
    movt r1, #25968
    vmov d16, r0, r1
    movw r1, #0
    movt r1, #6768
    vmul.f64 d18, d18, d16
    vmul.f64 d17, d17, d16
    vmov d16, r0, r1
    b .l238_4
.l238_5:
    vmov.f64 d16, #1.000000e+00
.l238_4:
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
    beq .l238_6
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
.l238_6:
    vmul.f64 d0, d16, d18
.l238_0:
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
    beq .l239_0
    mov r4, r3
    vmov d18, lr, r12
    bfc r4, #31, #1
    vmov d19, r2, r4
    vcmp.f64 d19, d18
    vmrs APSR_nzcv, fpscr
    beq .l239_0
    vmov d17, r2, r3
    vmov d18, r0, r1
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    bvs .l239_1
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
    bls .l239_1
    movw r1, #0
    movt r1, #24368
    vmov d16, r0, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    ble .l239_2
    movw r0, #0
    mov r1, #0
    movt r0, #6768
    vmov d16, r1, r0
    movw r0, #0
    movt r0, #25968
    vmul.f64 d18, d18, d16
    vmul.f64 d17, d17, d16
    vmov d16, r1, r0
    b .l239_3
.l239_1:
    vadd.f64 d17, d16, d19
    b .l239_0
.l239_2:
    movw r1, #0
    movt r1, #9968
    vmov d16, r0, r1
    vcmp.f64 d18, d16
    vmrs APSR_nzcv, fpscr
    bpl .l239_4
    movw r1, #0
    movt r1, #25968
    vmov d16, r0, r1
    movw r1, #0
    movt r1, #6768
    vmul.f64 d18, d18, d16
    vmul.f64 d17, d17, d16
    vmov d16, r0, r1
    b .l239_3
.l239_4:
    vmov.f64 d16, #1.000000e+00
.l239_3:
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
    beq .l239_5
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
.l239_5:
    vmul.f64 d17, d16, d18
.l239_0:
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
    bne .l240_0
    bx lr
.l240_0:
    vcvt.f64.f32 d18, s1
    vabs.f64 d19, d18
    vcmp.f64 d19, d17
    vmrs APSR_nzcv, fpscr
    bxeq lr
.l240_1:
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
    beq .l241_0
    vmov s2, r1
    vcvt.f64.f32 d18, s2
    vabs.f64 d19, d18
    vcmp.f64 d19, d17
    vmrs APSR_nzcv, fpscr
    beq .l241_0
    vmul.f64 d17, d18, d18
    vmla.f64 d17, d16, d16
    vsqrt.f64 d16, d17
    vcvt.f32.f64 s0, d16
.l241_0:
    vmov r0, s0
    bx lr

fmod:
    vcmp.f64 d0, d1
    vmrs APSR_nzcv, fpscr
    bvs .l242_0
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
    bne .l242_1
.l242_2:
    vmov.f64 d0, d16
    bx lr
.l242_1:
    vmov d18, r1, r0
    vabs.f64 d16, d1
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bpl .l242_3
    vmov r0, r3, d17
    vmov r2, r1, d16
    subs r0, r0, r2
    sbcs r0, r3, r1
    blo .l242_3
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
    blo .l242_4
    mvn lr, #0
.l242_5:
    lsl r4, r4, #1
    adds r7, lr, r3, lsl #1
    orr r4, r4, r3, lsr #31
    sub r0, r0, #1
    sbc r6, r4, #0
    subs r7, r7, lr
    lsl r3, r3, #1
    sbcs r6, r6, r10
    blo .l242_5
.l242_4:
    bfc r1, #20, #12
    cmp r12, #0
    beq .l242_6
    orr r6, r1, #1048576
    b .l242_7
.l242_6:
    lsl r7, r1, #1
    orr r6, r7, r2, lsr #31
    sub r11, r11, #1
    cmp r1, #524288
    lsl r2, r2, #1
    mov r1, r6
    blo .l242_6
.l242_7:
    vmov.f64 d16, d0
    cmp r11, r0
    bgt .l242_8
    subs r7, r3, r2
    mov r12, #0
    sbcs r1, r4, r6
    movwlo r12, #1
    cmp r12, #0
    movne r7, r3
    movne r1, r4
    cmp r11, r0
    bne .l242_9
    mov r0, r7
    b .l242_10
.l242_3:
    vmov.f64 d16, d0
    b .l242_2
.l242_9:
    sub r3, r11, r0
.l242_11:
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
    blo .l242_11
.l242_10:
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
.l242_8:
    add sp, sp, #4
    pop {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    b .l242_2
.l242_0:
    vadd.f64 d16, d0, d1
    b .l242_2

fmod.soft:
    vmov d18, r2, r3
    vmov d16, r0, r1
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bvs .l243_0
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
    bne .l243_1
.l243_2:
    add sp, sp, #4
    pop {r4, r5, r6, r7, r8, r9, r10, r11, lr}
.l243_3:
    vmov r0, r1, d17
    bx lr
.l243_1:
    vabs.f64 d17, d18
    vmov d18, r2, r1
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l243_4
    vmov r3, r7, d19
    vmov r2, r1, d17
    subs r3, r3, r2
    sbcs r3, r7, r1
    blo .l243_4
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
    blo .l243_5
    mvn lr, #0
.l243_6:
    lsl r4, r4, #1
    adds r7, lr, r0, lsl #1
    orr r4, r4, r0, lsr #31
    sub r3, r3, #1
    sbc r6, r4, #0
    subs r7, r7, lr
    lsl r0, r0, #1
    sbcs r6, r6, r10
    blo .l243_6
.l243_5:
    bfc r1, #20, #12
    cmp r12, #0
    beq .l243_7
    orr r6, r1, #1048576
    b .l243_8
.l243_7:
    lsl r7, r1, #1
    orr r6, r7, r2, lsr #31
    sub r11, r11, #1
    cmp r1, #524288
    lsl r2, r2, #1
    mov r1, r6
    blo .l243_7
.l243_8:
    vmov.f64 d17, d16
    cmp r11, r3
    bgt .l243_2
    subs r7, r0, r2
    mov r12, #0
    sbcs r1, r4, r6
    movwlo r12, #1
    cmp r12, #0
    movne r7, r0
    movne r1, r4
    cmp r11, r3
    bne .l243_9
    mov r0, r7
    b .l243_10
.l243_4:
    vmov.f64 d17, d16
    b .l243_2
.l243_9:
    sub r3, r11, r3
.l243_11:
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
    blo .l243_11
.l243_10:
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
    b .l243_2
.l243_0:
    vadd.f64 d17, d16, d18
    b .l243_3

remquo:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #4
    vpush {d8, d9}
    sub sp, sp, #8
    vcmp.f64 d0, d1
    vmov.f64 d8, d1
    vmov.f64 d9, d0
    vmrs APSR_nzcv, fpscr
    bvs .l244_0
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
    bne .l244_1
.l244_2:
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
.l244_1:
    vmov d18, r8, r1
    vabs.f64 d17, d8
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l244_3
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
    blo .l244_4
    mvn r4, #0
.l244_5:
    lsl r7, r7, #1
    adds r1, r4, r5, lsl #1
    orr r7, r7, r5, lsr #31
    sub r2, r2, #1
    sbc r6, r7, #0
    subs r1, r1, r4
    lsl r5, r5, #1
    sbcs r1, r6, r9
    blo .l244_5
.l244_4:
    bfc r3, #20, #12
    cmp r12, #0
    beq .l244_6
    orr lr, r3, #1048576
    b .l244_7
.l244_6:
    lsl r1, r3, #1
    orr lr, r1, r0, lsr #31
    sub r10, r10, #1
    cmp r3, #524288
    lsl r0, r0, #1
    mov r3, lr
    blo .l244_6
.l244_7:
    cmp r10, r2
    ble .l244_8
    vadd.f64 d18, d16, d16
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    ble .l244_9
    add r0, r2, #1
    vmov.f64 d0, d9
    cmp r0, r10
    ldr r0, [sp, #4]
    blt .l244_2
    vmov.f64 d18, #1.000000e+00
    ldr r2, [sp]
    mov r8, #1
    lsr r2, r2, #31
    vmov r3, r1, d18
    vsub.f64 d16, d16, d17
    bfi r1, r2, #31, #1
    vmov d17, r3, r1
    vmul.f64 d0, d17, d16
    b .l244_2
.l244_3:
    vmov.f64 d0, d9
    b .l244_2
.l244_8:
    subs r6, r5, r0
    mov r1, #0
    sbcs r3, r7, lr
    mov r12, #0
    movwhs r1, #1
    cmp r1, #0
    moveq r3, r7
    moveq r6, r5
    cmp r10, r2
    bne .l244_10
    mov r5, r1
    mov r2, r6
    b .l244_11
.l244_10:
    subs r1, r5, r0
    sub r4, r10, r2
    sbcs r1, r7, lr
    mov r7, #0
    movwhs r7, #1
.l244_12:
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
    blo .l244_12
.l244_11:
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
.l244_13:
    ldr r0, [sp, #4]
    b .l244_2
.l244_9:
    vmov.f64 d0, d9
    b .l244_13
.l244_0:
    vadd.f64 d0, d9, d8
    mov r8, #0
    b .l244_2

remquo.soft:
    push {r4, r5, r6, r7, r8, r9, r10, r11, lr}
    sub sp, sp, #12
    vmov d18, r2, r3
    ldr r7, [sp, #48]
    vmov d16, r0, r1
    mov r10, r1
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bvs .l245_0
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
    bne .l245_1
.l245_2:
    lsr r2, r10, #31
    cmp r2, r3, lsr #31
    rsbne r12, r12, #0
    vmov r0, r1, d19
    str r12, [r7]
    add sp, sp, #12
    pop {r4, r5, r6, r7, r8, r9, r10, r11, pc}
.l245_1:
    vmov d19, r12, r1
    vabs.f64 d18, d18
    vcmp.f64 d18, d19
    vmrs APSR_nzcv, fpscr
    bpl .l245_3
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
    blo .l245_4
    mvn r4, #0
.l245_5:
    lsl r7, r7, #1
    adds r2, r4, r0, lsl #1
    orr r7, r7, r0, lsr #31
    sub r3, r3, #1
    sbc r5, r7, #0
    subs r2, r2, r4
    lsl r0, r0, #1
    sbcs r2, r5, r9
    blo .l245_5
.l245_4:
    ldr r2, [sp, #4]
    bfc r6, #20, #12
    cmp r2, #0
    beq .l245_6
    orr lr, r6, #1048576
    b .l245_7
.l245_6:
    lsl r2, r6, #1
    orr lr, r2, r1, lsr #31
    sub r11, r11, #1
    cmp r6, #524288
    lsl r1, r1, #1
    mov r6, lr
    blo .l245_6
.l245_7:
    cmp r11, r3
    ble .l245_8
    vadd.f64 d19, d17, d17
    vcmp.f64 d19, d18
    vmrs APSR_nzcv, fpscr
    ble .l245_9
    vmov.f64 d19, d16
    add r0, r3, #1
    ldr r3, [sp, #8]
    cmp r0, r11
    ldr r7, [sp, #48]
    blt .l245_2
    vmov.f64 d16, #1.000000e+00
    lsr r2, r10, #31
    mov r12, #1
    vmov r0, r1, d16
    vsub.f64 d16, d17, d18
    bfi r1, r2, #31, #1
    vmov d17, r0, r1
    vmul.f64 d19, d17, d16
    b .l245_2
.l245_3:
    vmov.f64 d19, d16
    b .l245_2
.l245_8:
    subs r6, r0, r1
    mov r5, #0
    sbcs r2, r7, lr
    mov r12, #0
    movwhs r5, #1
    cmp r5, #0
    moveq r2, r7
    moveq r6, r0
    cmp r11, r3
    bne .l245_10
    mov r7, r5
    mov r3, r6
    b .l245_11
.l245_10:
    subs r0, r0, r1
    sub r4, r11, r3
    sbcs r0, r7, lr
    mov r0, #0
    movwhs r0, #1
.l245_12:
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
    blo .l245_12
.l245_11:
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
.l245_13:
    ldr r3, [sp, #8]
    ldr r7, [sp, #48]
    b .l245_2
.l245_9:
    vmov.f64 d19, d16
    b .l245_13
.l245_0:
    vadd.f64 d19, d16, d18
    mov r12, #0
    b .l245_2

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
    bne .l250_0
    bx lr
.l250_0:
    movw r2, #0
    vabs.f64 d16, d0
    movt r2, #32752
    vmov d17, r1, r2
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l250_1:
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
    beq .l251_0
    movw r0, #0
    vabs.f64 d17, d16
    movt r0, #32752
    vmov d18, r3, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l251_0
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
.l251_0:
    vmov r0, r1, d16
    bx lr

frexpf:
    vcmp.f32 s0, #0
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    str r1, [r0]
    bne .l252_0
    bx lr
.l252_0:
    vcvt.f64.f32 d17, s0
    movw r2, #0
    movt r2, #32752
    vmov d18, r1, r2
    vabs.f64 d16, d17
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l252_1:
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
    beq .l253_0
    vcvt.f64.f32 d17, s0
    movw r2, #0
    movt r2, #32752
    vmov d18, r0, r2
    vabs.f64 d16, d17
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bpl .l253_0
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
.l253_0:
    vmov r0, s0
    bx lr

ilogb:
    vcmp.f64 d0, #0
    mov r0, #-2147483647
    vmrs APSR_nzcv, fpscr
    bne .l254_0
    bx lr
.l254_0:
    movw r0, #0
    mov r1, #0
    movt r0, #32752
    vabs.f64 d16, d0
    vmov d17, r1, r0
    mvn r0, #-2147483648
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l254_1:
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
    bne .l255_0
    bx lr
.l255_0:
    movw r0, #0
    mov r1, #0
    movt r0, #32752
    vabs.f64 d17, d16
    vmov d18, r1, r0
    mvn r0, #-2147483648
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l255_1:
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
    bne .l256_0
    bx lr
.l256_0:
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
.l256_1:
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
    bne .l257_0
    bx lr
.l257_0:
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
.l257_1:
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
.l258_0:
    movw r1, #0
    vabs.f64 d16, d0
    movt r1, #32752
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l258_1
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
.l258_1:
    vmul.f64 d0, d0, d0
    bx lr

logb.soft:
    vmov d16, r0, r1
    mov r0, #0
    vcmp.f64 d16, #0
    vmrs APSR_nzcv, fpscr
    bne .l259_0
    movw r1, #0
    movt r1, #65520
    vmov d16, r0, r1
    b .l259_1
.l259_0:
    movw r1, #0
    vabs.f64 d17, d16
    movt r1, #32752
    vmov d18, r0, r1
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l259_2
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
    b .l259_1
.l259_2:
    vmul.f64 d16, d16, d16
.l259_1:
    vmov r0, r1, d16
    bx lr

logbf:
    vcmp.f32 s0, #0
    mov r0, #0
    vmrs APSR_nzcv, fpscr
    bne .l260_0
    movw r1, #0
    movt r1, #65520
    vmov d16, r0, r1
    b .l260_1
.l260_0:
    vcvt.f64.f32 d17, s0
    movw r1, #0
    movt r1, #32752
    vmov d18, r0, r1
    vabs.f64 d16, d17
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bpl .l260_2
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
    b .l260_1
.l260_2:
    vmul.f64 d16, d17, d17
.l260_1:
    vcvt.f32.f64 s0, d16
    bx lr

logbf.soft:
    vmov s0, r0
    mov r0, #0
    vcmp.f32 s0, #0
    vmrs APSR_nzcv, fpscr
    bne .l261_0
    movw r1, #0
    movt r1, #65520
    vmov d16, r0, r1
    b .l261_1
.l261_0:
    vcvt.f64.f32 d17, s0
    movw r1, #0
    movt r1, #32752
    vmov d18, r0, r1
    vabs.f64 d16, d17
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bpl .l261_2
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
    b .l261_1
.l261_2:
    vmul.f64 d16, d17, d17
.l261_1:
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
.l262_0:
    movw r0, #0
    movt r0, #32752
    vmov d18, r1, r0
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bne .l262_1
    vmov r0, r1, d0
    mov r2, #0
    lsr r0, r1, #31
    mov r1, #0
    bfi r2, r0, #31, #1
    vmov d0, r1, r2
    bx lr
.l262_1:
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
.l263_0:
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
.l263_1:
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
    bvs .l264_0
    movw r2, #0
    movt r2, #32752
    vmov d19, r1, r2
    vcmp.f64 d18, d19
    vmrs APSR_nzcv, fpscr
    bne .l264_1
    vmov r1, r2, d17
    mov r3, #0
    lsr r1, r2, #31
    mov r2, #0
    bfi r3, r1, #31, #1
    vmov d17, r2, r3
    b .l264_0
.l264_1:
    vsub.f64 d18, d17, d16
    vmov r1, r2, d17
    vmov r1, r3, d18
    lsr r2, r2, #31
    bfi r3, r2, #31, #1
    vmov d17, r1, r3
.l264_0:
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
    bvs .l265_0
    movw r2, #0
    movt r2, #32752
    vmov d19, r0, r2
    vcmp.f64 d18, d19
    vmrs APSR_nzcv, fpscr
    bne .l265_1
    vmov r0, r2, d17
    mov r3, #0
    lsr r0, r2, #31
    mov r2, #0
    bfi r3, r0, #31, #1
    vmov d17, r2, r3
    b .l265_0
.l265_1:
    vsub.f64 d18, d17, d16
    vmov r0, r2, d17
    vmov r0, r3, d18
    lsr r2, r2, #31
    bfi r3, r2, #31, #1
    vmov d17, r0, r3
.l265_0:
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
    bvs .l274_0
    vcmp.f64 d0, d1
    vmrs APSR_nzcv, fpscr
    bne .l274_1
.l274_2:
    vmov.f64 d0, d1
    bx lr
.l274_1:
    vcmp.f64 d0, #0
    vmrs APSR_nzcv, fpscr
    bne .l274_3
    vmov r0, r1, d1
    lsr r0, r1, #31
    mov r1, #0
    bfi r1, r0, #31, #1
    mov r0, #1
    vmov d0, r0, r1
    bx lr
.l274_3:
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
    b .l274_2
.l274_0:
    vadd.f64 d1, d0, d1
    b .l274_2

nextafter.soft:
    vmov d16, r2, r3
    vmov d17, r0, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bvs .l275_0
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    beq .l275_1
    vcmp.f64 d17, #0
    vmrs APSR_nzcv, fpscr
    lsreq r0, r3, #31
    moveq r1, #0
    bfieq r1, r0, #31, #1
    moveq r0, #1
    bxeq lr
.l275_2:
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
.l275_1:
    vmov r0, r1, d16
    bx lr
.l275_0:
    vadd.f64 d16, d17, d16
    b .l275_1

nextafterf:
    vcmp.f32 s0, s1
    vmrs APSR_nzcv, fpscr
    bvs .l276_0
    vcmp.f32 s0, s1
    vmrs APSR_nzcv, fpscr
    beq .l276_1
    vcmp.f32 s0, #0
    vmrs APSR_nzcv, fpscr
    vmoveq r0, s1
    moveq r1, #1
    bfieq r0, r1, #0, #31
    vmoveq s0, r0
    bxeq lr
.l276_2:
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
.l276_1:
    vmov.f32 s0, s1
    bx lr
.l276_0:
    vadd.f32 s1, s0, s1
    b .l276_1

nextafterf.soft:
    vmov s0, r1
    vmov s2, r0
    vcmp.f32 s2, s0
    vmrs APSR_nzcv, fpscr
    bvs .l277_0
    vcmp.f32 s2, s0
    vmrs APSR_nzcv, fpscr
    beq .l277_1
    vcmp.f32 s2, #0
    vmrs APSR_nzcv, fpscr
    moveq r0, #1
    bfieq r1, r0, #0, #31
    moveq r0, r1
    bxeq lr
.l277_2:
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
.l277_1:
    vmov r0, s0
    bx lr
.l277_0:
    vadd.f32 s0, s2, s0
    b .l277_1

roundeven:
    movw r0, #0
    mov r1, #0
    movt r0, #17200
    vabs.f64 d17, d0
    vmov d16, r1, r0
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l282_0:
    vrintz.f64 d16, d0
    vmov.f64 d17, #5.000000e-01
    vsub.f64 d18, d0, d16
    vabs.f64 d18, d18
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    bgt .l282_1
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    bne .l282_2
    vmul.f64 d17, d16, d17
    vrintz.f64 d18, d17
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    beq .l282_2
.l282_1:
    vmov.f64 d17, #1.000000e+00
    vmov r0, r1, d0
    vmov r0, r2, d17
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d17, r0, r2
    vadd.f64 d16, d16, d17
.l282_2:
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
.l283_0:
    vrintz.f64 d16, d17
    vsub.f64 d18, d17, d16
    vmov.f64 d17, #5.000000e-01
    vabs.f64 d18, d18
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    bgt .l283_1
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    bne .l283_2
    vmul.f64 d17, d16, d17
    vrintz.f64 d18, d17
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    beq .l283_2
.l283_1:
    vmov.f64 d17, #1.000000e+00
    lsr r3, r1, #31
    vmov r0, r2, d17
    bfi r2, r3, #31, #1
    vmov d17, r0, r2
    vadd.f64 d16, d16, d17
.l283_2:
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
    blo .l313_0
.l313_1:
    vmul.f64 d0, d0, d0
    tst r1, #2
    lsr r2, r1, #1
    vseleq.f64 d18, d16, d0
    cmp r1, #3
    vmul.f64 d17, d17, d18
    mov r1, r2
    bhi .l313_1
.l313_0:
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
    blo .l314_0
.l314_1:
    vmul.f64 d17, d17, d17
    tst r0, #2
    lsr r1, r0, #1
    vseleq.f64 d19, d16, d17
    cmp r0, #3
    vmul.f64 d18, d18, d19
    mov r0, r1
    bhi .l314_1
.l314_0:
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
    blo .l315_0
.l315_1:
    vmul.f32 s0, s0, s0
    tst r1, #2
    vseleq.f32 s6, s2, s0
    lsr r2, r1, #1
    vmul.f32 s4, s4, s6
    cmp r1, #3
    mov r1, r2
    bhi .l315_1
.l315_0:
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
    blo .l316_0
.l316_1:
    vmul.f32 s2, s2, s2
    tst r0, #2
    vseleq.f32 s6, s0, s2
    lsr r2, r0, #1
    vmul.f32 s4, s4, s6
    cmp r0, #3
    mov r0, r2
    bhi .l316_1
.l316_0:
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
.l317_0:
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
    bne .l317_0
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
    ble .l317_1
    vmov.f64 d0, d8
    mov r0, r4
    vpop {d8, d9, d10}
    pop {r4, r5, r11, lr}
    b scalbn
.l317_1:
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
.l318_0:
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
    bne .l318_0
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
    ble .l318_1
    vmov r0, r1, d10
    mov r2, r4
    vpop {d8, d9, d10}
    pop {r4, r5, r11, lr}
    b scalbn
.l318_1:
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
.l319_0:
    vdiv.f64 d20, d16, d19
    vmul.f64 d18, d18, d20
    vmov s2, r2
    add r2, r2, #2
    vadd.f64 d19, d19, d17
    cmp r2, #39
    vcvt.f64.s32 d20, s2
    vdiv.f64 d20, d18, d20
    vstmia r1!, {d20}
    bne .l319_0
    mov r1, #0
    vmov d16, r1, r1
    mov r1, #144
.l319_1:
    add r2, r0, r1
    subs r1, r1, #8
    vldr d17, [r2]
    vadd.f64 d16, d16, d17
    bne .l319_1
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
.l320_0:
    vdiv.f64 d21, d16, d20
    vmul.f64 d19, d19, d21
    vmov s0, r3
    add r3, r3, #2
    vadd.f64 d20, d20, d18
    cmp r3, #39
    vcvt.f64.s32 d21, s0
    vdiv.f64 d21, d19, d21
    vstmia r2!, {d21}
    bne .l320_0
    mov r2, #0
    vmov d16, r2, r2
    mov r2, #144
.l320_1:
    add r3, r1, r2
    subs r2, r2, #8
    vldr d18, [r3]
    vadd.f64 d16, d16, d18
    bne .l320_1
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
    bvs .l321_0
    vmov.f64 d16, #5.000000e-01
    vabs.f64 d0, d8
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bpl .l321_1
    mov r0, #24117248
    mov r1, #0
    vmov d16, r1, r0
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bpl .l321_2
    movw r0, #3543
    movw r1, #39789
    movt r0, #16370
    movt r1, #20546
    vmov d16, r1, r0
    vmul.f64 d8, d8, d16
    b .l321_0
.l321_1:
    vmov.f64 d16, #6.000000e+00
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l321_3
    vmov.f64 d16, #1.000000e+00
    b .l321_4
.l321_2:
    vmov.f64 d0, d8
    bl __lasm_erf
    vmov.f64 d8, d0
.l321_0:
    vmov.f64 d0, d8
    b .l321_5
.l321_3:
    bl __lasm_erfc
    vmov.f64 d16, #1.000000e+00
    vsub.f64 d16, d16, d0
.l321_4:
    vmov r0, r1, d8
    vmov r0, r2, d16
    lsr r1, r1, #31
    bfi r2, r1, #31, #1
    vmov d0, r0, r2
.l321_5:
    vpop {d8}
    pop {r11, pc}

erf.soft:
    push {r4, lr}
    sub sp, sp, #16
    vmov d16, r0, r1
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    bvs .l322_0
    vmov.f64 d18, #5.000000e-01
    mov r4, r1
    bfc r1, #31, #1
    mov r2, r0
    vmov d17, r0, r1
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l322_1
    mov r0, #24117248
    mov r1, #0
    vmov d18, r1, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l322_2
    movw r0, #3543
    movw r1, #39789
    movt r0, #16370
    movt r1, #20546
    vmov d17, r1, r0
    vmul.f64 d16, d16, d17
    b .l322_0
.l322_1:
    vmov.f64 d16, #6.000000e+00
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    ble .l322_3
    vmov.f64 d16, #1.000000e+00
    b .l322_4
.l322_2:
    mov r0, sp
    mov r3, r4
    bl __lasm_erf
    vldr d16, [sp]
.l322_0:
    vmov r0, r1, d16
    b .l322_5
.l322_3:
    mov r0, r2
    bl __lasm_erfc
    vmov.f64 d16, #1.000000e+00
    vmov d17, r0, r1
    vsub.f64 d16, d16, d17
.l322_4:
    vmov r0, r1, d16
    lsr r2, r4, #31
    bfi r1, r2, #31, #1
.l322_5:
    add sp, sp, #16
    pop {r4, pc}

erfc:
    push {r11, lr}
    vcmp.f64 d0, d0
    vmrs APSR_nzcv, fpscr
    bvs .l323_0
    vmov.f64 d16, #5.000000e-01
    vabs.f64 d17, d0
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bpl .l323_1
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
.l323_1:
    movw r0, #19660
    movw r1, #52429
    movt r0, #16443
    movt r1, #52428
    vmov d16, r1, r0
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    ble .l323_2
    mov r0, #0
    vmov d0, r0, r0
    pop {r11, pc}
.l323_2:
    vcmp.f64 d0, #0
    vmrs APSR_nzcv, fpscr
    ble .l323_3
    pop {r11, lr}
    b __lasm_erfc
.l323_3:
    vmov.f64 d16, #-6.000000e+00
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bpl .l323_4
    vmov.f64 d0, #2.000000e+00
    pop {r11, pc}
.l323_4:
    vneg.f64 d0, d0
    bl __lasm_erfc
    vmov.f64 d16, #2.000000e+00
    vsub.f64 d0, d16, d0
.l323_0:
    pop {r11, pc}

erfc.soft:
    push {r11, lr}
    sub sp, sp, #16
    vmov d16, r0, r1
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    bvs .l324_0
    vmov.f64 d17, #5.000000e-01
    vabs.f64 d18, d16
    vcmp.f64 d18, d17
    vmrs APSR_nzcv, fpscr
    bpl .l324_1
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
    b .l324_0
.l324_1:
    movw r2, #19660
    movw r3, #52429
    movt r2, #16443
    movt r3, #52428
    vmov d17, r3, r2
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    ble .l324_2
    mov r0, #0
    vmov d16, r0, r0
.l324_0:
    vmov r0, r1, d16
    add sp, sp, #16
    pop {r11, pc}
.l324_2:
    vcmp.f64 d16, #0
    vmrs APSR_nzcv, fpscr
    ble .l324_3
    add sp, sp, #16
    pop {r11, lr}
    b __lasm_erfc
.l324_3:
    vmov.f64 d17, #-6.000000e+00
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l324_4
    vmov.f64 d16, #2.000000e+00
    b .l324_0
.l324_4:
    vneg.f64 d16, d16
    vmov r0, r1, d16
    bl __lasm_erfc
    vmov.f64 d16, #2.000000e+00
    vmov d17, r0, r1
    vsub.f64 d16, d16, d17
    b .l324_0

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
    beq .l327_0
    bvs .l327_0
    b .l327_1
.l327_1:
    movw r2, #0
    vabs.f64 d17, d0
    movt r2, #15504
    vmov d16, r1, r2
    vmov.f64 d8, d0
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bpl .l327_2
    vmov.f64 d16, #1.000000e+00
    vdiv.f64 d0, d16, d8
    b .l327_0
.l327_2:
    vmov.f64 d16, #2.500000e+01
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    bpl .l327_3
    vrintm.f64 d16, d8
    vcmp.f64 d16, d8
    vmrs APSR_nzcv, fpscr
    bne .l327_3
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    bpl .l327_4
    movw r0, #0
    movt r0, #32760
    b .l327_5
.l327_3:
    movw r2, #32768
    movt r2, #16485
    vmov d16, r1, r2
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    ble .l327_6
.l327_5:
    vmov d0, r1, r0
.l327_0:
    vpop {d8, d9, d10, d11, d12}
    pop {r4, r5, r6, r7, r8, r9, r11, pc}
.l327_6:
    movw r0, #0
    movt r0, #49255
    vmov d16, r1, r0
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    bpl .l327_7
    vmov.f64 d0, d8
    bl rint
    vsub.f64 d8, d8, d0
    vmov.f64 d17, #2.500000e-01
    vabs.f64 d16, d8
    vcmp.f64 d16, d17
    vmov.f64 d9, d0
    vmrs APSR_nzcv, fpscr
    ble .l327_8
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
    b .l327_9
.l327_4:
    vmov.f64 d18, #2.000000e+00
    vcmp.f64 d8, d18
    vmov.f64 d0, #1.000000e+00
    vmrs APSR_nzcv, fpscr
    ble .l327_0
    mov r0, #0
    movw r1, #0
    vmov d16, r0, r0
    movt r1, #16800
    mov r2, #33554432
    mov r0, #3
    vmov.f64 d19, d16
    vmov d17, r2, r1
.l327_10:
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
    bmi .l327_10
    b .l327_0
.l327_7:
    mov r0, #0
    vcmp.f64 d8, #0
    vmov d9, r0, r0
    vmrs APSR_nzcv, fpscr
    vmov.f64 d0, d8
    vmov.f64 d1, d9
    bpl .l327_11
    vmov.f64 d16, #1.000000e+00
    vsub.f64 d0, d16, d8
    vmov.f64 d17, #-1.000000e+00
    vadd.f64 d17, d0, d17
    vsub.f64 d19, d17, d0
    vneg.f64 d18, d8
    vsub.f64 d17, d18, d17
    vadd.f64 d16, d19, d16
    vadd.f64 d1, d17, d16
.l327_11:
    vmov.f64 d16, #1.500000e+01
    movw r5, #0
    movt r5, #16800
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bpl .l327_12
    vmov.f64 d17, #1.000000e+00
    vmov d18, r0, r0
    mov r0, #33554432
    vmov.f64 d10, d17
    vmov.f64 d9, d18
    vmov d19, r0, r5
.l327_13:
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
    bmi .l327_13
    b .l327_14
.l327_8:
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
.l327_9:
    mov r0, #0
    vmov.f64 d16, #5.000000e-01
    mov r1, #0
    movw r2, :lower16:.l327_15
    movt r2, :upper16:.l327_15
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
    b .l327_0
.l327_12:
    vmov.f64 d10, #1.000000e+00
.l327_14:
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
    ble .l327_16
    vmov.f64 d0, d9
    mov r0, r4
    b .l327_17
.l327_16:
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
    ble .l327_18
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
    b .l327_19
.l327_18:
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
.l327_19:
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
.l327_17:
    vpop {d8, d9, d10, d11, d12}
    pop {r4, r5, r6, r7, r8, r9, r11, lr}
    b scalbn
    .section .rodata
    .balign 8
.l327_15:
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
    beq .l328_0
    bvs .l328_0
    b .l328_1
.l328_1:
    movw r2, #0
    vabs.f64 d17, d8
    movt r2, #15504
    vmov d16, r1, r2
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bpl .l328_2
    vmov.f64 d16, #1.000000e+00
    vdiv.f64 d16, d16, d8
    b .l328_0
.l328_2:
    vmov.f64 d16, #2.500000e+01
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    bpl .l328_3
    vrintm.f64 d16, d8
    vcmp.f64 d16, d8
    vmrs APSR_nzcv, fpscr
    bne .l328_3
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    bpl .l328_4
    movw r0, #0
    movt r0, #32760
    b .l328_5
.l328_3:
    movw r2, #32768
    movt r2, #16485
    vmov d16, r1, r2
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    ble .l328_6
.l328_5:
    vmov d16, r1, r0
.l328_0:
    vmov r0, r1, d16
    add sp, sp, #24
    vpop {d8, d9, d10, d11, d12}
    pop {r4, r5, r6, r7, r8, r9, r11, pc}
.l328_6:
    movw r0, #0
    movt r0, #49255
    vmov d16, r1, r0
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    bpl .l328_7
    mov r0, r5
    mov r1, r4
    bl rint
    vmov d9, r0, r1
    vmov.f64 d17, #2.500000e-01
    vsub.f64 d8, d8, d9
    vabs.f64 d16, d8
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    ble .l328_8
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
    b .l328_9
.l328_4:
    vmov.f64 d19, #2.000000e+00
    vcmp.f64 d8, d19
    vmov.f64 d16, #1.000000e+00
    vmrs APSR_nzcv, fpscr
    ble .l328_0
    mov r0, #0
    movw r1, #0
    vmov d17, r0, r0
    movt r1, #16800
    mov r2, #33554432
    mov r0, #3
    vmov.f64 d20, d17
    vmov d18, r2, r1
.l328_10:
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
    bmi .l328_10
    b .l328_0
.l328_7:
    mov r0, #0
    vcmp.f64 d8, #0
    vmov d10, r0, r0
    vmrs APSR_nzcv, fpscr
    vmov.f64 d16, d8
    vmov.f64 d17, d10
    bpl .l328_11
    vmov.f64 d17, #1.000000e+00
    vsub.f64 d16, d17, d8
    vmov.f64 d18, #-1.000000e+00
    vadd.f64 d18, d16, d18
    vsub.f64 d20, d18, d16
    vneg.f64 d19, d8
    vsub.f64 d18, d19, d18
    vadd.f64 d17, d20, d17
    vadd.f64 d17, d18, d17
.l328_11:
    vmov.f64 d18, #1.500000e+01
    movw r7, #0
    movt r7, #16800
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bpl .l328_12
    vmov.f64 d19, #1.000000e+00
    vmov d20, r0, r0
    mov r0, #33554432
    vmov.f64 d11, d19
    vmov.f64 d10, d20
    vmov d21, r0, r7
.l328_13:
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
    bmi .l328_13
    b .l328_14
.l328_8:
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
.l328_9:
    vmov d16, r0, r1
    mov r0, #0
    vmov d19, r0, r0
    mov r1, #0
    vmov.f64 d17, #5.000000e-01
    movw r2, :lower16:.l328_15
    movt r2, :upper16:.l328_15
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
    b .l328_0
.l328_12:
    vmov.f64 d11, #1.000000e+00
.l328_14:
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
    ble .l328_16
    vmov r0, r1, d10
    mov r2, r6
    b .l328_17
.l328_16:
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
    ble .l328_18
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
    b .l328_19
.l328_18:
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
.l328_19:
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
.l328_17:
    bl scalbn
    vmov d16, r0, r1
    b .l328_0
    .section .rodata
    .balign 8
.l328_15:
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
    bmi .l329_0
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    bne .l329_1
    vmov r0, r2, d8
    mov r1, #1
    cmp r2, #0
    mvnmi r1, #0
    b .l329_0
.l329_1:
    mov r1, #1
.l329_0:
    movw r0, #0
    mov r2, #0
    movt r0, #32752
    str r1, [r4]
    vmov d16, r2, r0
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bmi .l329_2
    bgt .l329_2
    b .l329_3
.l329_2:
    movw r1, #0
    movt r1, #15504
    vmov d16, r2, r1
    vcmp.f64 d0, d16
    vmrs APSR_nzcv, fpscr
    bpl .l329_4
    vcmp.f64 d8, #0
    mov r1, #0
    vmrs APSR_nzcv, fpscr
    bne .l329_5
    vmov d9, r1, r0
    b .l329_6
.l329_3:
    vmul.f64 d9, d8, d8
    b .l329_6
.l329_4:
    movw r2, #0
    mov r1, #0
    movt r2, #17328
    vmov d16, r1, r2
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    ble .l329_7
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
    beq .l329_8
    vmov.f64 d0, d8
    mov r0, #0
    vmov d1, r0, r0
    bl __lasm_log
    b .l329_9
.l329_7:
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    bpl .l329_10
    vrintm.f64 d16, d8
    vcmp.f64 d16, d8
    vmrs APSR_nzcv, fpscr
    bne .l329_11
    mov r1, #1
    mov r2, #0
    vmov d9, r2, r0
    str r1, [r4]
    b .l329_6
.l329_5:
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
    bne .l329_12
    mov r0, #0
    vmov d1, r0, r0
    bl __lasm_log
.l329_12:
    vneg.f64 d9, d0
    b .l329_6
.l329_8:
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
.l329_9:
    vmov.f64 d16, #-1.000000e+00
    vadd.f64 d16, d0, d16
    vmul.f64 d9, d16, d8
    b .l329_6
.l329_10:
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
    bpl .l329_13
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
    bmi .l329_6
    vcmp.f64 d17, #0
    vmrs APSR_nzcv, fpscr
    bne .l329_14
    mov r0, #0
    vmov d9, r0, r0
    b .l329_6
.l329_13:
    vmov.f64 d13, #1.500000e+01
    vcmp.f64 d8, d13
    vmrs APSR_nzcv, fpscr
    bpl .l329_15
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
.l329_16:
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
    bmi .l329_16
    b .l329_17
.l329_11:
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
    ble .l329_18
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
    b .l329_19
.l329_15:
    vmov d1, r0, r0
    vmov.f64 d10, #1.000000e+00
    vmov.f64 d0, d8
    vmov.f64 d11, d1
.l329_17:
    bl __lasm_stirling
    vcmp.f64 d8, d13
    vmov.f64 d9, d0
    vmrs APSR_nzcv, fpscr
    bge .l329_6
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
    b .l329_20
.l329_18:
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
.l329_19:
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
    bpl .l329_21
    vmov.f64 d19, #1.000000e+00
    movw r1, #0
    movt r1, #16800
    mov r2, #33554432
    vmov d20, r0, r0
    vmov.f64 d17, d19
    vmov.f64 d22, d20
    vmov d21, r2, r1
.l329_22:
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
    bmi .l329_22
    vmov d18, r6, r5
    vmul.f64 d19, d22, d18
.l329_21:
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
.l329_20:
    vadd.f64 d17, d17, d18
    vadd.f64 d17, d19, d17
    vadd.f64 d9, d16, d17
.l329_6:
    vmov.f64 d0, d9
    vpop {d8, d9, d10, d11, d12, d13}
    pop {r4, r5, r6, r7, r8, r9, r11, pc}
.l329_14:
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
    b .l329_20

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
    bmi .l330_0
    vcmp.f64 d8, #0
    mov r7, #1
    vmrs APSR_nzcv, fpscr
    bne .l330_0
    cmp r1, #0
    mvnmi r7, #0
.l330_0:
    movw r3, #0
    mov r6, #0
    movt r3, #32752
    str r7, [r4]
    vmov d17, r6, r3
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bmi .l330_1
    bgt .l330_1
    b .l330_2
.l330_1:
    movw r7, #0
    movt r7, #15504
    vmov d17, r6, r7
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l330_3
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    bne .l330_4
    mov r0, #0
    vmov d10, r0, r3
    b .l330_5
.l330_2:
    vmul.f64 d10, d8, d8
    b .l330_5
.l330_3:
    movw r2, #0
    mov r7, #0
    movt r2, #17328
    vmov d16, r7, r2
    vcmp.f64 d8, d16
    vmrs APSR_nzcv, fpscr
    ble .l330_6
    bl log
    vmov.f64 d16, #-1.000000e+00
    vmov d17, r0, r1
    vadd.f64 d16, d17, d16
    vmul.f64 d10, d16, d8
    b .l330_5
.l330_6:
    vcmp.f64 d8, #0
    vmrs APSR_nzcv, fpscr
    bpl .l330_7
    vrintm.f64 d16, d8
    vcmp.f64 d16, d8
    vmrs APSR_nzcv, fpscr
    bne .l330_8
    mov r0, #1
    mov r1, #0
    vmov d10, r1, r3
    str r0, [r4]
    b .l330_5
.l330_4:
    mov r1, r2
    bl log
    eor r1, r1, #-2147483648
    vmov d10, r0, r1
.l330_5:
    vmov r0, r1, d10
    add sp, sp, #72
    vpop {d8, d9, d10, d11, d12, d13}
    pop {r4, r5, r6, r7, r8, r9, r10, pc}
.l330_7:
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
    bpl .l330_9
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
    bmi .l330_5
    vcmp.f64 d17, #0
    vmrs APSR_nzcv, fpscr
    bne .l330_10
    vmov d10, r0, r0
    b .l330_5
.l330_9:
    vmov.f64 d9, #1.500000e+01
    vcmp.f64 d8, d9
    vmrs APSR_nzcv, fpscr
    bpl .l330_11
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
.l330_12:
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
    bmi .l330_12
    vmov r0, r1, d20
    b .l330_13
.l330_8:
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
    ble .l330_14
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
    b .l330_15
.l330_11:
    vmov.f64 d12, #1.000000e+00
    mov r1, #0
    vmov d11, r0, r0
    vmov.f64 d16, d8
.l330_13:
    vmov r2, r3, d16
    strd r0, r1, [sp]
    add r0, sp, #56
    bl __lasm_stirling
    vcmp.f64 d8, d9
    vldr d10, [sp, #56]
    vmrs APSR_nzcv, fpscr
    bge .l330_5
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
    b .l330_16
.l330_14:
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
.l330_15:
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
    bpl .l330_17
    vmov.f64 d19, #1.000000e+00
    movw r0, #0
    movt r0, #16800
    mov r1, #33554432
    vmov d20, r7, r7
    vmov.f64 d11, d19
    vmov.f64 d22, d20
    vmov d21, r1, r0
.l330_18:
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
    bmi .l330_18
    vmov d18, r6, r5
    vmul.f64 d8, d22, d18
.l330_17:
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
    b .l330_5
.l330_10:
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
.l330_16:
    vadd.f64 d16, d16, d19
    vadd.f64 d16, d17, d16
    vadd.f64 d10, d18, d16
    b .l330_5

lgamma:
    movw r0, :lower16:signgam
    movt r0, :upper16:signgam
    b lgamma_r

lgamma.soft:
    movw r2, :lower16:signgam
    movt r2, :upper16:signgam
    b lgamma_r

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
    beq .l341_0
    push {r11, lr}
    vmov d1, r0, r0
    bl __lasm_log
    pop {r11, lr}
    b .l341_1
.l341_0:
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
.l341_1:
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
    beq .l418_0
    vmov d1, r12, r12
    bl __lasm_log
    pop {r11, pc}
.l418_0:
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
.l425_0:
    movw r1, #0
    vabs.f64 d16, d0
    movt r1, #32752
    vmov d17, r0, r1
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bpl .l425_1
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
.l425_1:
    vmul.f64 d0, d0, d0
    bx lr

logbl.soft:
    vmov d16, r0, r1
    mov r0, #0
    vcmp.f64 d16, #0
    vmrs APSR_nzcv, fpscr
    bne .l426_0
    movw r1, #0
    movt r1, #65520
    vmov d16, r0, r1
    b .l426_1
.l426_0:
    movw r1, #0
    vabs.f64 d17, d16
    movt r1, #32752
    vmov d18, r0, r1
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l426_2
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
    b .l426_1
.l426_2:
    vmul.f64 d16, d16, d16
.l426_1:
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
.l429_0:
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
.l430_0:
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
    bvs .l448_0
    vcmp.f64 d0, d1
    vmrs APSR_nzcv, fpscr
    bne .l448_1
.l448_2:
    vmov.f64 d0, d1
    bx lr
.l448_1:
    vcmp.f64 d0, #0
    vmrs APSR_nzcv, fpscr
    bne .l448_3
    vmov r0, r1, d1
    lsr r0, r1, #31
    mov r1, #0
    bfi r1, r0, #31, #1
    mov r0, #1
    vmov d0, r0, r1
    bx lr
.l448_3:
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
    b .l448_2
.l448_0:
    vadd.f64 d1, d0, d1
    b .l448_2

nextafterl.soft:
    vmov d16, r2, r3
    vmov d17, r0, r1
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    bvs .l449_0
    vcmp.f64 d17, d16
    vmrs APSR_nzcv, fpscr
    beq .l449_1
    vcmp.f64 d17, #0
    vmrs APSR_nzcv, fpscr
    lsreq r0, r3, #31
    moveq r1, #0
    bfieq r1, r0, #31, #1
    moveq r0, #1
    bxeq lr
.l449_2:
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
.l449_1:
    vmov r0, r1, d16
    bx lr
.l449_0:
    vadd.f64 d16, d17, d16
    b .l449_1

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
    bne .l453_0
    bx lr
.l453_0:
    movw r0, #0
    mov r1, #0
    movt r0, #32752
    vabs.f64 d16, d0
    vmov d17, r1, r0
    mvn r0, #-2147483648
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l453_1:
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
    bne .l454_0
    bx lr
.l454_0:
    movw r0, #0
    mov r1, #0
    movt r0, #32752
    vabs.f64 d17, d16
    vmov d18, r1, r0
    mvn r0, #-2147483648
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l454_1:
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
    bpl .l457_0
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
.l457_0:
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
    bpl .l458_0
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
.l458_0:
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
    bne .l466_0
    bx lr
.l466_0:
    movw r2, #0
    vabs.f64 d16, d0
    movt r2, #32752
    vmov d17, r1, r2
    vcmp.f64 d16, d17
    vmrs APSR_nzcv, fpscr
    bxpl lr
.l466_1:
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
    beq .l467_0
    movw r0, #0
    vabs.f64 d17, d16
    movt r0, #32752
    vmov d18, r3, r0
    vcmp.f64 d17, d18
    vmrs APSR_nzcv, fpscr
    bpl .l467_0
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
.l467_0:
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
.l468_0:
    movw r0, #0
    movt r0, #32752
    vmov d18, r1, r0
    vcmp.f64 d16, d18
    vmrs APSR_nzcv, fpscr
    bne .l468_1
    vmov r0, r1, d0
    mov r2, #0
    lsr r0, r1, #31
    mov r1, #0
    bfi r2, r0, #31, #1
    vmov d0, r1, r2
    bx lr
.l468_1:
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
.l469_0:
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
.l469_1:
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
    bvc .l478_0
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
    bne .l478_1
    vsub.f64 d22, d1, d1
    b .l478_2
.l478_1:
    vcmp.f64 d1, d1
    mov r7, #1
    vmrs APSR_nzcv, fpscr
    bvs .l478_3
    vsub.f64 d22, d1, d1
    vcmp.f64 d22, d22
    vmrs APSR_nzcv, fpscr
    bvc .l478_3
.l478_2:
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
.l478_3:
    vsub.f64 d22, d2, d2
    vcmp.f64 d2, d2
    vmrs APSR_nzcv, fpscr
    bvs .l478_4
    vcmp.f64 d22, d22
    vmrs APSR_nzcv, fpscr
    bvc .l478_4
    vsub.f64 d23, d3, d3
    b .l478_5
.l478_4:
    vcmp.f64 d3, d3
    vmrs APSR_nzcv, fpscr
    bvs .l478_6
    vsub.f64 d23, d3, d3
    vcmp.f64 d23, d23
    vmrs APSR_nzcv, fpscr
    bvc .l478_6
.l478_5:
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
.l478_7:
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
.l478_8:
    pop {r4, r5, r6, r7, r11, lr}
.l478_0:
    vmov.f64 d0, d17
    vmov.f64 d1, d16
    bx lr
.l478_6:
    cmp r7, #0
    beq .l478_7
    vcmp.f64 d21, d21
    vmrs APSR_nzcv, fpscr
    bvs .l478_9
    vsub.f64 d21, d21, d21
    vcmp.f64 d21, d21
    vmrs APSR_nzcv, fpscr
    bvs .l478_10
.l478_9:
    vcmp.f64 d20, d20
    vmrs APSR_nzcv, fpscr
    bvs .l478_11
    vsub.f64 d20, d20, d20
    vcmp.f64 d20, d20
    vmrs APSR_nzcv, fpscr
    bvs .l478_10
.l478_11:
    vcmp.f64 d19, d19
    vmrs APSR_nzcv, fpscr
    bvs .l478_12
    vsub.f64 d19, d19, d19
    vcmp.f64 d19, d19
    vmrs APSR_nzcv, fpscr
    bvs .l478_10
.l478_12:
    vcmp.f64 d18, d18
    vmrs APSR_nzcv, fpscr
    bvs .l478_8
    vsub.f64 d18, d18, d18
    vcmp.f64 d18, d18
    vmrs APSR_nzcv, fpscr
    bvc .l478_8
.l478_10:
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
    b .l478_7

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
    bvc .l479_0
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
    bne .l479_1
    vsub.f64 d26, d18, d18
    b .l479_2
.l479_1:
    vcmp.f64 d18, d18
    mov r8, #1
    vmrs APSR_nzcv, fpscr
    bvs .l479_3
    vsub.f64 d26, d18, d18
    vcmp.f64 d26, d26
    vmrs APSR_nzcv, fpscr
    bvc .l479_3
.l479_2:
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
.l479_3:
    vsub.f64 d26, d17, d17
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    bvs .l479_4
    vcmp.f64 d26, d26
    vmrs APSR_nzcv, fpscr
    bvc .l479_4
    vsub.f64 d27, d16, d16
    b .l479_5
.l479_4:
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    bvs .l479_6
    vsub.f64 d27, d16, d16
    vcmp.f64 d27, d27
    vmrs APSR_nzcv, fpscr
    bvc .l479_6
.l479_5:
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
.l479_7:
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
.l479_0:
    vstr d21, [r0]
    vstr d20, [r0, #8]
    pop {r4, r5, r6, r7, r8, pc}
.l479_6:
    cmp r8, #0
    beq .l479_7
    vcmp.f64 d25, d25
    vmrs APSR_nzcv, fpscr
    bvs .l479_8
    vsub.f64 d25, d25, d25
    vcmp.f64 d25, d25
    vmrs APSR_nzcv, fpscr
    bvs .l479_9
.l479_8:
    vcmp.f64 d24, d24
    vmrs APSR_nzcv, fpscr
    bvs .l479_10
    vsub.f64 d24, d24, d24
    vcmp.f64 d24, d24
    vmrs APSR_nzcv, fpscr
    bvs .l479_9
.l479_10:
    vcmp.f64 d23, d23
    vmrs APSR_nzcv, fpscr
    bvs .l479_11
    vsub.f64 d23, d23, d23
    vcmp.f64 d23, d23
    vmrs APSR_nzcv, fpscr
    bvs .l479_9
.l479_11:
    vcmp.f64 d22, d22
    vmrs APSR_nzcv, fpscr
    bvs .l479_0
    vsub.f64 d22, d22, d22
    vcmp.f64 d22, d22
    vmrs APSR_nzcv, fpscr
    bvc .l479_0
.l479_9:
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
    b .l479_7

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
    beq .l480_0
    bvs .l480_0
    b .l480_1
.l480_1:
    vsub.f64 d16, d0, d0
    vcmp.f64 d16, d16
    vmov.f64 d12, d10
    vmov.f64 d13, d11
    vmrs APSR_nzcv, fpscr
    bvs .l480_0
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
.l480_0:
    vcmp.f64 d15, d14
    vmrs APSR_nzcv, fpscr
    vselgt.f64 d0, d15, d14
    vcmp.f64 d0, #0
    vmrs APSR_nzcv, fpscr
    beq .l480_2
    bvs .l480_2
    b .l480_3
.l480_3:
    vsub.f64 d16, d0, d0
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    bvs .l480_2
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
.l480_2:
    vmul.f64 d15, d13, d13
    vmla.f64 d15, d12, d12
    vcmp.f64 d15, #0
    vmrs APSR_nzcv, fpscr
    beq .l480_4
    vsub.f64 d17, d9, d9
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    vsub.f64 d16, d8, d8
    vcmpvc.f64 d16, d16
    vmrsvc APSR_nzcv, fpscr
    bvc .l480_4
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
.l480_4:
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
    bvs .l480_5
.l480_6:
    vmov.f64 d0, d14
    add sp, sp, #8
    vpop {d8, d9, d10, d11, d12, d13, d14, d15}
    pop {r4, pc}
.l480_5:
    vcmp.f64 d15, #0
    vmrs APSR_nzcv, fpscr
    bne .l480_7
    vcmp.f64 d8, d8
    vmrs APSR_nzcv, fpscr
    vcmpvs.f64 d9, d9
    vmrsvs APSR_nzcv, fpscr
    bvs .l480_7
    vmov r0, r1, d13
    lsr r0, r1, #31
    movw r1, #0
    movt r1, #32752
    bfi r1, r0, #31, #1
    mov r0, #0
    vmov d16, r0, r1
    vmul.f64 d1, d16, d8
    vmul.f64 d14, d16, d9
    b .l480_6
.l480_7:
    vsub.f64 d16, d9, d9
    vcmp.f64 d9, d9
    vmrs APSR_nzcv, fpscr
    bvs .l480_8
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    bvc .l480_8
    vsub.f64 d17, d13, d13
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    bvc .l480_9
    b .l480_10
.l480_8:
    vsub.f64 d17, d13, d13
    vcmp.f64 d17, d8
    vmrs APSR_nzcv, fpscr
    bvs .l480_10
    vsub.f64 d18, d8, d8
    vcmp.f64 d18, d18
    vmrs APSR_nzcv, fpscr
    bvc .l480_10
.l480_9:
    vsub.f64 d17, d12, d12
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    bvs .l480_11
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
    b .l480_6
.l480_11:
    vsub.f64 d17, d13, d13
.l480_10:
    vcmp.f64 d13, d13
    vmrs APSR_nzcv, fpscr
    bvs .l480_12
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    bvc .l480_12
    vcmp.f64 d16, d16
    b .l480_13
.l480_12:
    vsub.f64 d18, d12, d12
    vcmp.f64 d18, d18
    vmrs APSR_nzcv, fpscr
    bvc .l480_6
    vcmp.f64 d16, d12
.l480_13:
    vmrs APSR_nzcv, fpscr
    bvs .l480_6
    vsub.f64 d16, d8, d8
    vcmp.f64 d16, d16
    vmrs APSR_nzcv, fpscr
    bvs .l480_6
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
    b .l480_6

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
    beq .l481_0
    bvs .l481_0
    b .l481_1
.l481_1:
    vsub.f64 d17, d16, d16
    vcmp.f64 d17, d17
    vmov.f64 d12, d10
    vmov.f64 d13, d11
    vmrs APSR_nzcv, fpscr
    bvs .l481_0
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
.l481_0:
    vcmp.f64 d14, d15
    vmrs APSR_nzcv, fpscr
    vselgt.f64 d16, d14, d15
    vcmp.f64 d16, #0
    vmrs APSR_nzcv, fpscr
    beq .l481_2
    bvs .l481_2
    b .l481_3
.l481_3:
    vsub.f64 d17, d16, d16
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    bvs .l481_2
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
.l481_2:
    vmul.f64 d15, d13, d13
    vmla.f64 d15, d12, d12
    vcmp.f64 d15, #0
    vmrs APSR_nzcv, fpscr
    beq .l481_4
    vsub.f64 d17, d9, d9
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    vsub.f64 d16, d8, d8
    vcmpvc.f64 d16, d16
    vmrsvc APSR_nzcv, fpscr
    bvc .l481_4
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
.l481_4:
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
    bvs .l481_5
.l481_6:
    vstr d14, [r7]
    vstr d16, [r7, #8]
    add sp, sp, #8
    vpop {d8, d9, d10, d11, d12, d13, d14, d15}
    pop {r4, r5, r6, r7, r11, pc}
.l481_5:
    vcmp.f64 d15, #0
    vmrs APSR_nzcv, fpscr
    bne .l481_7
    vcmp.f64 d8, d8
    vmrs APSR_nzcv, fpscr
    vcmpvs.f64 d9, d9
    vmrsvs APSR_nzcv, fpscr
    bvs .l481_7
    vmov r0, r1, d13
    lsr r0, r1, #31
    movw r1, #0
    movt r1, #32752
    bfi r1, r0, #31, #1
    mov r0, #0
    vmov d17, r0, r1
    vmul.f64 d16, d17, d8
    vmul.f64 d14, d17, d9
    b .l481_6
.l481_7:
    vsub.f64 d17, d9, d9
    vcmp.f64 d9, d9
    vmrs APSR_nzcv, fpscr
    bvs .l481_8
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    bvc .l481_8
    vsub.f64 d18, d13, d13
    vcmp.f64 d18, d18
    vmrs APSR_nzcv, fpscr
    bvc .l481_9
    b .l481_10
.l481_8:
    vsub.f64 d18, d13, d13
    vcmp.f64 d18, d8
    vmrs APSR_nzcv, fpscr
    bvs .l481_10
    vsub.f64 d19, d8, d8
    vcmp.f64 d19, d19
    vmrs APSR_nzcv, fpscr
    bvc .l481_10
.l481_9:
    vsub.f64 d18, d12, d12
    vcmp.f64 d18, d18
    vmrs APSR_nzcv, fpscr
    bvs .l481_11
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
    b .l481_6
.l481_11:
    vsub.f64 d18, d13, d13
.l481_10:
    vcmp.f64 d13, d13
    vmrs APSR_nzcv, fpscr
    bvs .l481_12
    vcmp.f64 d18, d18
    vmrs APSR_nzcv, fpscr
    bvc .l481_12
    vcmp.f64 d17, d17
    b .l481_13
.l481_12:
    vsub.f64 d19, d12, d12
    vcmp.f64 d19, d19
    vmrs APSR_nzcv, fpscr
    bvc .l481_6
    vcmp.f64 d17, d12
.l481_13:
    vmrs APSR_nzcv, fpscr
    bvs .l481_6
    vsub.f64 d17, d8, d8
    vcmp.f64 d17, d17
    vmrs APSR_nzcv, fpscr
    bvs .l481_6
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
    b .l481_6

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
    bvc .l482_0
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
    bne .l482_1
    vsub.f32 s5, s1, s1
    b .l482_2
.l482_1:
    vcmp.f32 s1, s1
    mov r12, #1
    vmrs APSR_nzcv, fpscr
    bvs .l482_3
    vsub.f32 s5, s1, s1
    vcmp.f32 s5, s5
    vmrs APSR_nzcv, fpscr
    bvc .l482_3
.l482_2:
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
.l482_3:
    vsub.f32 s5, s2, s2
    vcmp.f32 s2, s2
    vmrs APSR_nzcv, fpscr
    bvs .l482_4
    vcmp.f32 s5, s5
    vmrs APSR_nzcv, fpscr
    bvc .l482_4
    vsub.f32 s7, s3, s3
    b .l482_5
.l482_4:
    vcmp.f32 s3, s3
    vmrs APSR_nzcv, fpscr
    bvs .l482_6
    vsub.f32 s7, s3, s3
    vcmp.f32 s7, s7
    vmrs APSR_nzcv, fpscr
    bvc .l482_6
.l482_5:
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
.l482_7:
    vmul.f32 s4, s3, s0
    movw r0, #0
    movt r0, #32640
    vmul.f32 s0, s2, s0
    vmla.f32 s4, s2, s1
    vmls.f32 s0, s3, s1
    vmov s2, r0
    vmul.f32 s4, s4, s2
    vmul.f32 s6, s0, s2
.l482_8:
    pop {r4, lr}
.l482_0:
    vmov.f32 s0, s6
    vmov.f32 s1, s4
    bx lr
.l482_6:
    cmp r12, #0
    beq .l482_7
    vcmp.f32 s14, s14
    vmrs APSR_nzcv, fpscr
    bvs .l482_9
    vsub.f32 s14, s14, s14
    vcmp.f32 s14, s14
    vmrs APSR_nzcv, fpscr
    bvs .l482_10
.l482_9:
    vcmp.f32 s12, s12
    vmrs APSR_nzcv, fpscr
    bvs .l482_11
    vsub.f32 s12, s12, s12
    vcmp.f32 s12, s12
    vmrs APSR_nzcv, fpscr
    bvs .l482_10
.l482_11:
    vcmp.f32 s10, s10
    vmrs APSR_nzcv, fpscr
    bvs .l482_12
    vsub.f32 s10, s10, s10
    vcmp.f32 s10, s10
    vmrs APSR_nzcv, fpscr
    bvs .l482_10
.l482_12:
    vcmp.f32 s8, s8
    vmrs APSR_nzcv, fpscr
    bvs .l482_8
    vsub.f32 s8, s8, s8
    vcmp.f32 s8, s8
    vmrs APSR_nzcv, fpscr
    bvc .l482_8
.l482_10:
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
    b .l482_7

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
    bvc .l483_0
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
    bne .l483_1
    vsub.f32 s5, s4, s4
    b .l483_2
.l483_1:
    vcmp.f32 s4, s4
    mov r7, #1
    vmrs APSR_nzcv, fpscr
    bvs .l483_3
    vsub.f32 s5, s4, s4
    vcmp.f32 s5, s5
    vmrs APSR_nzcv, fpscr
    bvc .l483_3
.l483_2:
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
    b .l483_4
.l483_3:
    mov r12, r2
    mov lr, r1
.l483_4:
    vsub.f32 s5, s2, s2
    vcmp.f32 s2, s2
    vmrs APSR_nzcv, fpscr
    bvs .l483_5
    vcmp.f32 s5, s5
    vmrs APSR_nzcv, fpscr
    bvc .l483_5
    vsub.f32 s7, s0, s0
    b .l483_6
.l483_5:
    vcmp.f32 s0, s0
    vmrs APSR_nzcv, fpscr
    bvs .l483_7
    vsub.f32 s7, s0, s0
    vcmp.f32 s7, s7
    vmrs APSR_nzcv, fpscr
    bvc .l483_7
.l483_6:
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
.l483_8:
    vmul.f32 s8, s0, s6
    movw r1, #0
    movt r1, #32640
    vmul.f32 s6, s2, s6
    vmla.f32 s8, s2, s4
    vmls.f32 s6, s0, s4
    vmov s0, r1
    vmul.f32 s8, s8, s0
    vmul.f32 s10, s6, s0
.l483_0:
    vstr s10, [r0]
    vstr s8, [r0, #4]
    pop {r4, r5, r6, r7, r11, pc}
.l483_7:
    cmp r7, #0
    beq .l483_8
    vcmp.f32 s3, s3
    vmrs APSR_nzcv, fpscr
    bvs .l483_9
    vsub.f32 s3, s3, s3
    vcmp.f32 s3, s3
    vmrs APSR_nzcv, fpscr
    bvs .l483_10
.l483_9:
    vcmp.f32 s1, s1
    vmrs APSR_nzcv, fpscr
    bvs .l483_11
    vsub.f32 s1, s1, s1
    vcmp.f32 s1, s1
    vmrs APSR_nzcv, fpscr
    bvs .l483_10
.l483_11:
    vcmp.f32 s14, s14
    vmrs APSR_nzcv, fpscr
    bvs .l483_12
    vsub.f32 s14, s14, s14
    vcmp.f32 s14, s14
    vmrs APSR_nzcv, fpscr
    bvs .l483_10
.l483_12:
    vcmp.f32 s12, s12
    vmrs APSR_nzcv, fpscr
    bvs .l483_0
    vsub.f32 s12, s12, s12
    vcmp.f32 s12, s12
    vmrs APSR_nzcv, fpscr
    bvc .l483_0
.l483_10:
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
    b .l483_8

__lasm_divsc3:
    vmul.f32 s8, s3, s3
    vmla.f32 s8, s2, s2
    vcmp.f32 s8, #0
    vmrs APSR_nzcv, fpscr
    beq .l484_0
    vsub.f32 s4, s1, s1
    vsub.f32 s6, s0, s0
    vcmp.f32 s6, s4
    vmrs APSR_nzcv, fpscr
    bvs .l484_1
.l484_0:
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
    bvs .l484_2
.l484_3:
    vmov.f32 s0, s6
    vmov.f32 s1, s4
    bx lr
.l484_2:
    vcmp.f32 s8, #0
    vmrs APSR_nzcv, fpscr
    bne .l484_4
    vcmp.f32 s1, s1
    vmrs APSR_nzcv, fpscr
    vcmpvs.f32 s0, s0
    vmrsvs APSR_nzcv, fpscr
    bvs .l484_4
    vmov r0, s2
    movw r1, #0
    movt r1, #32640
    bfi r0, r1, #0, #31
    vmov s2, r0
    vmul.f32 s4, s2, s1
    vmul.f32 s6, s2, s0
    b .l484_3
.l484_4:
    vsub.f32 s8, s0, s0
    vcmp.f32 s0, s0
    vmrs APSR_nzcv, fpscr
    bvs .l484_5
    vcmp.f32 s8, s8
    vmrs APSR_nzcv, fpscr
    bvc .l484_5
    vsub.f32 s10, s2, s2
    vcmp.f32 s10, s10
    vmrs APSR_nzcv, fpscr
    bvc .l484_6
    b .l484_7
.l484_5:
    vsub.f32 s10, s2, s2
    vcmp.f32 s10, s1
    vmrs APSR_nzcv, fpscr
    bvs .l484_7
    vsub.f32 s12, s1, s1
    vcmp.f32 s12, s12
    vmrs APSR_nzcv, fpscr
    bvc .l484_7
.l484_6:
    vsub.f32 s10, s3, s3
    vcmp.f32 s10, s10
    vmrs APSR_nzcv, fpscr
    bvs .l484_8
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
    b .l484_3
.l484_1:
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
    b .l484_0
.l484_8:
    vsub.f32 s10, s2, s2
.l484_7:
    vcmp.f32 s2, s2
    vmrs APSR_nzcv, fpscr
    bvs .l484_9
    vcmp.f32 s10, s10
    vmrs APSR_nzcv, fpscr
    bvc .l484_9
    vcmp.f32 s8, s8
    b .l484_10
.l484_9:
    vsub.f32 s12, s3, s3
    vcmp.f32 s12, s12
    vmrs APSR_nzcv, fpscr
    bvc .l484_3
    vcmp.f32 s8, s3
.l484_10:
    vmrs APSR_nzcv, fpscr
    vsubvc.f32 s8, s1, s1
    vcmpvc.f32 s8, s8
    vmrsvc APSR_nzcv, fpscr
    bvs .l484_3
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
    b .l484_3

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
    beq .l485_0
    vsub.f32 s8, s2, s2
    vsub.f32 s10, s4, s4
    vcmp.f32 s10, s8
    vmrs APSR_nzcv, fpscr
    bvs .l485_1
.l485_0:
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
    bvs .l485_2
.l485_3:
    vstr s10, [r0]
    vstr s8, [r0, #4]
    pop {r11, pc}
.l485_2:
    vcmp.f32 s12, #0
    vmrs APSR_nzcv, fpscr
    bne .l485_4
    vcmp.f32 s2, s2
    vmrs APSR_nzcv, fpscr
    vcmpvs.f32 s4, s4
    vmrsvs APSR_nzcv, fpscr
    bvs .l485_4
    movw r1, #0
    movt r1, #32640
    bfi r3, r1, #0, #31
    vmov s0, r3
    vmul.f32 s8, s0, s2
    vmul.f32 s10, s0, s4
    b .l485_3
.l485_4:
    vsub.f32 s12, s4, s4
    vcmp.f32 s4, s4
    vmrs APSR_nzcv, fpscr
    bvs .l485_5
    vcmp.f32 s12, s12
    vmrs APSR_nzcv, fpscr
    bvc .l485_5
    vsub.f32 s14, s6, s6
    vcmp.f32 s14, s14
    vmrs APSR_nzcv, fpscr
    bvc .l485_6
    b .l485_7
.l485_5:
    vsub.f32 s14, s6, s6
    vcmp.f32 s14, s2
    vmrs APSR_nzcv, fpscr
    bvs .l485_7
    vsub.f32 s1, s2, s2
    vcmp.f32 s1, s1
    vmrs APSR_nzcv, fpscr
    bvc .l485_7
.l485_6:
    vsub.f32 s14, s0, s0
    vcmp.f32 s14, s14
    vmrs APSR_nzcv, fpscr
    bvs .l485_8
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
    b .l485_3
.l485_1:
    vcmp.f32 s10, s10
    and r1, r1, #-2147483648
    vmrs APSR_nzcv, fpscr
    vcmp.f32 s8, s8
    vmov s14, r1
    vselvs.f32 s4, s4, s14
    vmrs APSR_nzcv, fpscr
    andvc r2, r2, #-2147483648
    vmovvc s2, r2
    b .l485_0
.l485_8:
    vsub.f32 s14, s6, s6
.l485_7:
    vcmp.f32 s6, s6
    vmrs APSR_nzcv, fpscr
    bvs .l485_9
    vcmp.f32 s14, s14
    vmrs APSR_nzcv, fpscr
    bvc .l485_9
    vcmp.f32 s12, s12
    b .l485_10
.l485_9:
    vsub.f32 s1, s0, s0
    vcmp.f32 s1, s1
    vmrs APSR_nzcv, fpscr
    bvc .l485_3
    vcmp.f32 s12, s0
.l485_10:
    vmrs APSR_nzcv, fpscr
    vsubvc.f32 s12, s2, s2
    vcmpvc.f32 s12, s12
    vmrsvc APSR_nzcv, fpscr
    bvs .l485_3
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
    b .l485_3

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
.l497_0:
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
.l498_0:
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
.l499_0:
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
.l502_0:
    mov r2, r0
    mov r0, #0
.l502_1:
    tst r1, #1
    addne r0, r0, r2
    lsl r2, r2, #1
    lsrs r1, r1, #1
    bne .l502_1
    bx lr

ffs:
    cmp r0, #0
    moveq r0, #0
    bxeq lr
.l509_0:
    rsb r1, r0, #0
    mov r2, #16
    and r1, r1, r0
    mov r0, #0
.l509_1:
    rsb r3, r2, #32
    lsrs r3, r1, r3
    mov r3, #0
    moveq r3, r2
    add r0, r3, r0
    lsl r1, r1, r3
    lsrs r2, r2, #1
    bne .l509_1
    rsb r0, r0, #32
    bx lr

ffsll:
    orrs r2, r0, r1
    moveq r0, #0
    bxeq lr
.l510_0:
    push {r11, lr}
    bl __ctzdi2
    add r0, r0, #1
    pop {r11, pc}

ffsl:
    cmp r0, #0
    moveq r0, #0
    bxeq lr
.l511_0:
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
