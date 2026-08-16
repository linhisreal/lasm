# exit: 0
@ vfmal with fpscr's FZ16 and AHP set: FZ16 flushes its operands, AHP doesn't apply to it.
.syntax unified
.arch armv8.2-a
.fpu crypto-neon-fp-armv8
.arch_extension fp16fml
.text
.global _start
_start:
    ldr r8, =controls
    ldr r9, =rows
1:  ldr r0, [r8], #4
    vmsr fpscr, r0
    vldm r9, {q1, q2, q3}
    vmov q0, q3
    vfmal.f16 q0, d2, d4
    bl vector
    vmov q0, q3
    vfmsl.f16 q0, d3, d5
    bl vector
    vmrs r0, fpscr
    bl show
    ldr r0, =controls_end
    cmp r8, r0
    bne 1b
    mov r0, #0
    mov r7, #1
    svc #0

vector:
    push {r4, lr}
    vmov r0, s3
    bl show
    vmov r0, s2
    bl show
    vmov r0, s1
    bl show
    vmov r0, s0
    bl show
    pop {r4, pc}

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

.data
.p2align 4
rows:
    .hword 0x3C00, 0x83FF, 0x0104, 0x0000, 0x7C00, 0x7E00, 0x03FF, 0x7C01
    .hword 0x03FF, 0x7BFF, 0x3C00, 0x7BFF, 0x3C00, 0x7800, 0x7800, 0x3C00
    .word 0xBF800000, 0x00000001, 0x00000000, 0x3F800000
controls:
    .word 0, 1 << 19, 1 << 26, 1 << 19 | 1 << 26
controls_end:
text: .skip 12
