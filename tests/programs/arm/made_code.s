# exit: 5
@ A32 and Thumb code a program writes, calls and changes, and its own code changed.
.syntax unified
.arch armv7-a
.fpu vfpv3
.text
.global _start
.arm
.type _start, %function
_start:
    mov r0, #0
    mov r1, #8192
    mov r2, #7
    mov r3, #0x22
    mvn r4, #0
    mov r5, #0
    mov r7, #192
    svc #0
    mov r8, r0

    @ mla r0, r0, r1, r0; bx lr
    ldr r1, =0xe0200190
    ldr r2, =0xe12fff1e
    stm r8, {r1, r2}
    bl flush
    mov r0, #7
    mov r1, #6
    blx r8
    bl show                     @ 49

    @ The same place as Thumb: muls r0, r1; adds r0, #3; bx lr; nop.
    ldr r1, =0x30034348
    ldr r2, =0xbf004770
    stm r8, {r1, r2}
    bl flush
    mov r0, #7
    mov r1, #6
    orr r2, r8, #1
    blx r2
    bl show                     @ 45

    @ nop; adr r0, 1f; ldr r0, [r0]; bx lr; 1: .word 77, where adr isn't on a word.
    ldr r1, =0xa001bf00
    ldr r2, =0x47706800
    mov r3, #77
    stm r8, {r1, r2, r3}
    bl flush
    orr r2, r8, #1
    blx r2
    bl show                     @ 77

    @ A copy of a Thumb loop that calls back into the program, with its last instruction changed.
    ldr r0, =loop
    bic r0, r0, #1
    add r1, r8, #256
    mov r2, #(loop_end - loop)
1:  ldrh r3, [r0], #2
    strh r3, [r1], #2
    subs r2, r2, #2
    bne 1b
    movw r3, #0x1c60            @ adds r0, r4, #1
    add r1, r8, #256
    strh r3, [r1, #(loop_last - loop)]
    bl flush
    mov r0, #10
    ldr r1, =double
    orr r1, r1, #1
    add r9, r8, #256
    orr r9, r9, #1
    vmov.f64 d8, #2.5
    cmp r0, #9
    blx r9
    bne 2f                      @ the flags come from the generated code
    bl show                     @ 1024 + 1
2:  vcvt.s32.f64 s0, d8
    vmov r0, s0
    bl show                     @ 2.5 * 3 = 7

    @ The program's own code, writable from here on.
    ldr r0, =_start
    lsr r0, r0, #12
    lsl r0, r0, #12
    mov r1, #8192
    mov r2, #7
    mov r7, #125
    svc #0
    cmp r0, #0
    bne fail
    mov r6, #0
3:  blx answer
    bl show                     @ 41, 42, 41, 42
    ldr r0, =answer
    bic r0, r0, #1
    ldrh r1, [r0]
    eor r1, r1, #3              @ movs r0, #41 or #42
    strh r1, [r0]
    bl flush
    add r6, r6, #1
    cmp r6, #4
    bne 3b

    @ An instruction in the middle of a loop, changed while it runs.
    mov r4, #0
    mov r5, #6
    adr r9, 5f
    ldr r10, =0xe284400a        @ add r4, r4, #10
4:  add r4, r4, #0
5:  add r4, r4, #1
    cmp r5, #4
    bne 6f
    str r10, [r9]
    dsb
    mov r0, r9
    add r1, r9, #4
    mov r2, #0
    ldr r7, =0xf0002
    svc #0
    isb
6:  subs r5, r5, #1
    bne 4b
    mov r0, r4
    bl show                     @ 3 * 1 + 3 * 10

    @ Thumb code that patches the instruction after it and runs on into it.
    blx patches
    bl show                     @ 9
    mov r0, #5
    mov r7, #1
    svc #0
fail:
    mov r0, #1
    mov r7, #1
    svc #0

flush:
    push {r0, r1, r2, r7}
    mov r0, r8
    add r1, r8, #8192
    mov r2, #0
    ldr r7, =0xf0002
    svc #0
    ldr r0, =_start
    add r1, r0, #4096
    ldr r7, =0xf0002
    svc #0
    pop {r0, r1, r2, r7}
    isb
    bx lr

@ Writes r0 in decimal.
show:
    push {r4, r7, lr}
    ldr r1, =text_end
    mov r2, #1
    mov r3, #10
    strb r3, [r1, #-1]!
    movw r4, #0xcccd
    movt r4, #0xcccc
1:  umull r12, r3, r0, r4
    lsr r3, r3, #3
    add r12, r3, r3, lsl #2
    sub r12, r0, r12, lsl #1
    add r12, r12, #'0'
    strb r12, [r1, #-1]!
    add r2, r2, #1
    movs r0, r3
    bne 1b
    mov r0, #1
    mov r7, #4
    svc #0
    pop {r4, r7, pc}
.ltorg

.thumb
.balign 4
.thumb_func
loop:
    push {r4, r5, r6, lr}
    mov r5, r0
    mov r6, r1
    movs r4, #1
1:  mov r0, r4
    blx r6
    mov r4, r0
    subs r5, #1
    bne 1b
    vmov.f64 d1, #3.0
    vmul.f64 d8, d8, d1
    cmp r4, #1024
    it ne
    addne r4, #100
loop_last:
    movs r0, r4
    cmp r5, #0
    pop {r4, r5, r6, pc}
loop_end:

.thumb_func
double:
    lsls r0, r0, #1
    bx lr

.thumb_func
answer:
    movs r0, #41
    bx lr

.balign 4
.thumb_func
patches:
    push {r7, lr}
    adr r0, 1f
    movw r1, #0x2009            @ movs r0, #9
    strh r1, [r0]
    dsb
    movs r2, #0
    adds r1, r0, #4
    ldr r7, =0xf0002
    svc #0
    isb
    b 1f
    .balign 4
1:  movs r0, #1
    pop {r7, pc}

.bss
text: .skip 32
text_end:
