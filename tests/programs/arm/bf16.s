# exit: 0
    .syntax unified
    .arch armv8.6-a
    .fpu crypto-neon-fp-armv8
    .data
    .p2align 4
line: .ascii "00000000\n"
    .p2align 4
floats: .word 0x3f800000, 0xbf800000, 0x40490fdb, 0x7f800000, 0xff800000, 0x7fc00001, 0x7f800001, 0x1, 0x7fffff, 0x800000, 0x7f7fffff, 0xff7fffff, 0x3f808000, 0x3f818000, 0x3f808001, 0x33333333, 0xc3687a66, 0x40462ebf, 0x3efa7320, 0xc169c803, 0xbd4b044d, 0xbca78250, 0xbeb5ebaa, 0x42c2ea41, 0x3eb1e188, 0x3cd243a1, 0x3e1e6a46, 0x42237dbe, 0x40a8aa59, 0xbf96bcb8, 0xbd674518, 0xbf5bb5c1, 0xc07fbb3b, 0x3cb0ecf2, 0xbc1597ac, 0xbce06acd, 0x43de0d20, 0x3c602fe0, 0x42cbaccf, 0x3c0fded6
brains: .hword 0x3f80, 0xbf80, 0x4049, 0x7f80, 0xff80, 0x7fc0, 0x7f80, 0x0, 0x7f, 0x80, 0x7f7f, 0xff7f, 0x3f80, 0x3f81, 0x3f80, 0x3333, 0xc368, 0x4046, 0x3efa, 0xc169, 0xbd4b, 0xbca7, 0xbeb5, 0x42c2, 0x3eb1, 0x3cd2, 0x3e1e, 0x4223, 0x40a8, 0xbf96, 0xbd67, 0xbf5b, 0xc07f, 0x3cb0, 0xbc15, 0xbce0, 0x43de, 0x3c60, 0x42cb, 0x3c0f, 0x3c0f, 0x42cb, 0x3c60, 0x43de, 0xbce0, 0xbc15, 0x3cb0, 0xc07f, 0xbf5b, 0xbd67, 0xbf96, 0x40a8, 0x4223, 0x3e1e, 0x3cd2, 0x3eb1, 0x42c2, 0xbeb5, 0xbca7, 0xbd4b, 0xc169, 0x3efa, 0x4046, 0xc368, 0x3333, 0x3f80, 0x3f81, 0x3f80, 0xff7f, 0x7f7f, 0x80, 0x7f, 0x0, 0x7f80, 0x7fc0, 0xff80, 0x7f80, 0x4049, 0xbf80, 0x3f80
    .text
    .global _start
    .type show, %function
_start:
    ldr r0, =0
    vmsr fpscr, r0
    mov r4, #0
1:
    ldr r5, =brains
    add r5, r5, r4
    vld1.32 {q1, q2}, [r5]
    ldr r5, =floats
    add r5, r5, r4
    vld1.32 {q3}, [r5]
    vmov q0, q3
    vdot.bf16 q0, q1, q2
    bl show
    vmov q0, q3
    vdot.bf16 d0, d2, d4
    bl show
    vmov q0, q3
    vdot.bf16 q0, q1, d4[1]
    bl show
    vmov q0, q3
    vmmla.bf16 q0, q1, q2
    bl show
    vmov q0, q3
    vfmab.bf16 q0, q1, q2
    bl show
    vmov q0, q3
    vfmat.bf16 q0, q1, q2
    bl show
    vmov q0, q3
    vfmab.bf16 q0, q1, d4[3]
    bl show
    vmov q0, q3
    vfmat.bf16 q0, q1, d4[0]
    bl show
    vmov q2, q3
    vmov q0, q3
    vcvt.bf16.f32 d1, q2
    bl show
    vld1.32 {q1, q2}, [r5]
    vmov q2, q3
    vmov q0, q3
    vcvtb.bf16.f32 s2, s9
    bl show
    vld1.32 {q1, q2}, [r5]
    vmov q2, q3
    vmov q0, q3
    vcvtt.bf16.f32 s0, s8
    bl show
    vld1.32 {q1, q2}, [r5]
    vmrs r0, fpscr
    vmov s0, r0
    bl show
    add r4, r4, #16
    cmp r4, #128
    blo 1b
    b 2f
    .ltorg
2:
    ldr r0, =12582912
    vmsr fpscr, r0
    mov r4, #0
1:
    ldr r5, =brains
    add r5, r5, r4
    vld1.32 {q1, q2}, [r5]
    ldr r5, =floats
    add r5, r5, r4
    vld1.32 {q3}, [r5]
    vmov q0, q3
    vdot.bf16 q0, q1, q2
    bl show
    vmov q0, q3
    vdot.bf16 d0, d2, d4
    bl show
    vmov q0, q3
    vdot.bf16 q0, q1, d4[1]
    bl show
    vmov q0, q3
    vmmla.bf16 q0, q1, q2
    bl show
    vmov q0, q3
    vfmab.bf16 q0, q1, q2
    bl show
    vmov q0, q3
    vfmat.bf16 q0, q1, q2
    bl show
    vmov q0, q3
    vfmab.bf16 q0, q1, d4[3]
    bl show
    vmov q0, q3
    vfmat.bf16 q0, q1, d4[0]
    bl show
    vmov q2, q3
    vmov q0, q3
    vcvt.bf16.f32 d1, q2
    bl show
    vld1.32 {q1, q2}, [r5]
    vmov q2, q3
    vmov q0, q3
    vcvtb.bf16.f32 s2, s9
    bl show
    vld1.32 {q1, q2}, [r5]
    vmov q2, q3
    vmov q0, q3
    vcvtt.bf16.f32 s0, s8
    bl show
    vld1.32 {q1, q2}, [r5]
    vmrs r0, fpscr
    vmov s0, r0
    bl show
    add r4, r4, #16
    cmp r4, #128
    blo 1b
    b 2f
    .ltorg
2:
    ldr r0, =50331648
    vmsr fpscr, r0
    mov r4, #0
1:
    ldr r5, =brains
    add r5, r5, r4
    vld1.32 {q1, q2}, [r5]
    ldr r5, =floats
    add r5, r5, r4
    vld1.32 {q3}, [r5]
    vmov q0, q3
    vdot.bf16 q0, q1, q2
    bl show
    vmov q0, q3
    vdot.bf16 d0, d2, d4
    bl show
    vmov q0, q3
    vdot.bf16 q0, q1, d4[1]
    bl show
    vmov q0, q3
    vmmla.bf16 q0, q1, q2
    bl show
    vmov q0, q3
    vfmab.bf16 q0, q1, q2
    bl show
    vmov q0, q3
    vfmat.bf16 q0, q1, q2
    bl show
    vmov q0, q3
    vfmab.bf16 q0, q1, d4[3]
    bl show
    vmov q0, q3
    vfmat.bf16 q0, q1, d4[0]
    bl show
    vmov q2, q3
    vmov q0, q3
    vcvt.bf16.f32 d1, q2
    bl show
    vld1.32 {q1, q2}, [r5]
    vmov q2, q3
    vmov q0, q3
    vcvtb.bf16.f32 s2, s9
    bl show
    vld1.32 {q1, q2}, [r5]
    vmov q2, q3
    vmov q0, q3
    vcvtt.bf16.f32 s0, s8
    bl show
    vld1.32 {q1, q2}, [r5]
    vmrs r0, fpscr
    vmov s0, r0
    bl show
    add r4, r4, #16
    cmp r4, #128
    blo 1b
    b 2f
    .ltorg
2:
    mov r0, #0
    mov r7, #1
    svc #0
show:
    push {r4, lr}
    vmov r0, r1, d0
    vmov r2, r3, d1
    add r0, r0, r1, ror #7
    add r0, r0, r2, ror #13
    add r0, r0, r3, ror #21
    ldr r1, =line
    mov r2, #7
1:  and r3, r0, #15
    cmp r3, #10
    ite lt
    addlt r3, r3, #48
    addge r3, r3, #87
    strb r3, [r1, r2]
    lsrs r0, r0, #4
    subs r2, r2, #1
    bpl 1b
    mov r0, #1
    mov r2, #9
    mov r7, #4
    svc #0
    pop {r4, pc}
