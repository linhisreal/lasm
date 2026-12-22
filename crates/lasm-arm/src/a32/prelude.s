@ lasm's A32 prelude: what a program calls and doesn't define is linked from here.
@ Copies and fills move 4 bytes a turn, then finish byte by byte.

memcpy:
    mov r3, r0
    cmp r2, #4
    blo 2f
1:
    ldr r12, [r1], #4
    str r12, [r3], #4
    sub r2, r2, #4
    cmp r2, #4
    bhs 1b
2:
    cmp r2, #0
    bxeq lr
3:
    ldrb r12, [r1], #1
    strb r12, [r3], #1
    subs r2, r2, #1
    bne 3b
    bx lr

memmove:
    cmp r0, r1
    bls memcpy
    add r3, r0, r2
    add r1, r1, r2
    cmp r2, #0
    bxeq lr
1:
    ldrb r12, [r1, #-1]!
    strb r12, [r3, #-1]!
    subs r2, r2, #1
    bne 1b
    bx lr

memset:
    mov r3, r0
    and r1, r1, #255
    orr r1, r1, r1, lsl #8
    orr r1, r1, r1, lsl #16
    cmp r2, #4
    blo 2f
1:
    str r1, [r3], #4
    sub r2, r2, #4
    cmp r2, #4
    bhs 1b
2:
    cmp r2, #0
    bxeq lr
3:
    strb r1, [r3], #1
    subs r2, r2, #1
    bne 3b
    bx lr

memcmp:
    cmp r2, #0
    beq 2f
1:
    ldrb r3, [r0], #1
    ldrb r12, [r1], #1
    subs r3, r3, r12
    bne 3f
    subs r2, r2, #1
    bne 1b
2:
    mov r0, #0
    bx lr
3:
    mov r0, r3
    bx lr

strlen:
    mov r1, r0
1:
    ldrb r2, [r1], #1
    cmp r2, #0
    bne 1b
    sub r0, r1, r0
    sub r0, r0, #1
    bx lr

__stack_chk_fail:
    mov r0, #2
    ldr r1, =.Llasm_smashed
    mov r2, #24
    mov r7, #4
    svc #0
    mov r0, #134
    mov r7, #1
    svc #0
    .section .rodata
.Llasm_smashed:
    .ascii "stack smashing detected\n"
    .text

__stack_chk_guard:
    .word 0x4b712d93

@ The run-time ABI helpers compilers call. Division by zero gives 0, like `udiv`.
__aeabi_uidiv:
    udiv r0, r0, r1
    bx lr

__aeabi_idiv:
    sdiv r0, r0, r1
    bx lr

__aeabi_uidivmod:
    udiv r2, r0, r1
    mls r1, r2, r1, r0
    mov r0, r2
    bx lr

__aeabi_idivmod:
    sdiv r2, r0, r1
    mls r1, r2, r1, r0
    mov r0, r2
    bx lr

__aeabi_uldivmod:
    __lasm_divu64
    bx lr

__aeabi_ldivmod:
    __lasm_divs64
    bx lr

__aeabi_lmul:
    mul r1, r1, r2
    mla r1, r0, r3, r1
    umull r0, r12, r0, r2
    add r1, r1, r12
    bx lr

__aeabi_llsl:
    subs r3, r2, #32
    bpl 1f
    rsb r3, r2, #32
    lsl r1, r1, r2
    orr r1, r1, r0, lsr r3
    lsl r0, r0, r2
    bx lr
1:
    lsl r1, r0, r3
    mov r0, #0
    bx lr

__aeabi_llsr:
    subs r3, r2, #32
    bpl 1f
    rsb r3, r2, #32
    lsr r0, r0, r2
    orr r0, r0, r1, lsl r3
    lsr r1, r1, r2
    bx lr
1:
    lsr r0, r1, r3
    mov r1, #0
    bx lr

__aeabi_lasr:
    subs r3, r2, #32
    bpl 1f
    rsb r3, r2, #32
    lsr r0, r0, r2
    orr r0, r0, r1, lsl r3
    asr r1, r1, r2
    bx lr
1:
    asr r0, r1, r3
    asr r1, r1, #31
    bx lr

__aeabi_memcpy:
    b memcpy

__aeabi_memcpy4:
    b __aeabi_memcpy

__aeabi_memcpy8:
    b __aeabi_memcpy

__aeabi_memmove:
    b memmove

__aeabi_memmove4:
    b __aeabi_memmove

__aeabi_memmove8:
    b __aeabi_memmove

__aeabi_memset:
    mov r3, r1
    mov r1, r2
    mov r2, r3
    b memset

__aeabi_memset4:
    b __aeabi_memset

__aeabi_memset8:
    b __aeabi_memset

__aeabi_memclr:
    mov r2, r1
    mov r1, #0
    b memset

__aeabi_memclr4:
    b __aeabi_memclr

__aeabi_memclr8:
    b __aeabi_memclr
