# exit: 0
@ Instructions given as numbers, in A32 and Thumb.
.syntax unified
.arch armv7ve
.text
.global _start
_start:
    bl f
    bl show
    bl g
    bl show
    mov r0, #0
    mov r7, #1
    .inst 0xEF000000

f:
    .inst 0xe92d4030  @ push {r4, r5, lr}
    .inst 0xe3a04001  @ mov r4, #1
    .inst 0xe3a0500a  @ mov r5, #10
    .inst 0xe0040594  @ mul r4, r4, r5
    .inst 0xe2555001  @ subs r5, r5, #1
    .inst 0x1afffffc  @ bne
    .inst 0xe7eb5254  @ ubfx r5, r4, #4, #12
    .inst 0xe02503e4  @ eor r0, r5, r4, ror #7
    .inst 0xe3500064  @ cmp r0, #100
    .inst 0x82800001  @ addhi r0, r0, #1
    .inst 0xe7cc0414  @ bfi r0, r4, #8, #5
    .inst 0xe0805094  @ umull r5, r0, r4, r0
    .inst 0xe10045c0  @ smlabt r0, r0, r5, r4
    .inst 0xe52d0008  @ str r0, [sp, #-8]!
    .inst 0xe1dd50f2  @ ldrsh r5, [sp, #2]
    .inst 0xe49d0008  @ ldr r0, [sp], #8
    .inst 0xe08000c5  @ add r0, r0, r5, asr #1
    .inst 0xe16f5f10  @ clz r5, r0
    .inst 0xe0600510  @ rsb r0, r0, r0, lsl r5
    .inst 0xe8bd8030  @ pop {r4, r5, pc}

show:
    ldr r1, =text
    mov r2, #8
2:  lsr r3, r0, #28
    lsl r0, r0, #4
    cmp r3, #10
    addlo r3, r3, #48
    addhs r3, r3, #87
    strb r3, [r1], #1
    subs r2, r2, #1
    bne 2b
    mov r3, #10
    strb r3, [r1]
    mov r0, #1
    ldr r1, =text
    mov r2, #9
    mov r7, #4
    svc #0
    bx lr

.thumb
.type g, %function
.thumb_func
g:
    .inst.n 0xb530  @ push {r4, r5, lr}
    .inst.n 0x2401  @ movs r4, #1
    .inst.w 0xf04f050a  @ mov.w r5, #10
    .inst.n 0x436c  @ muls r4, r5
    .inst.n 0x3d01  @ subs r5, #1
    .inst.n 0xd1fc  @ bne.n
    .inst.w 0xf3c4150b  @ ubfx r5, r4, #4, #12
    .inst.w 0xea8510f4  @ eor.w r0, r5, r4, ror #7
    .inst.n 0x2864  @ cmp r0, #100
    .inst.w 0xf1000001  @ add.w r0, r0, #1
    .inst.w 0xf364200c  @ bfi r0, r4, #8, #5
    .inst.w 0xfba45000  @ umull r5, r0, r4, r0
    .inst.w 0xfb104015  @ smlabt r0, r0, r5, r4
    .inst.n 0xb082  @ sub sp, #8
    .inst.n 0x9000  @ str r0, [sp, #0]
    .inst.w 0xf9bd5002  @ ldrsh.w r5, [sp, #2]
    .inst.w 0xf85d0b08  @ ldr.w r0, [sp], #8
    .inst.w 0xeb000065  @ add.w r0, r0, r5, asr #1
    .inst.w 0xfab0f580  @ clz r5, r0
    .inst.w 0xfa00f005  @ lsl.w r0, r0, r5
    .inst.n 0xbd30  @ pop {r4, r5, pc}

.data
text: .skip 9
