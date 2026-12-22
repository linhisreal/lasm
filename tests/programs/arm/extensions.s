# exit: 0
    .syntax unified
    .arch armv8.6-a
    .fpu crypto-neon-fp-armv8
    .arch_extension fp16
    .arch_extension dotprod
    .arch_extension i8mm
    .arm
    .data
    .p2align 3
ints:
    .word 0x80007fff, 0x1ff00fe, 0xffffffff, 0x0, 0x7fffffff, 0x80000000, 0x12345678, 0x9abcdef0
    .word 0x10203, 0x7f80ff01, 0x80000000, 0x80000000, 0x102fefd, 0x1, 0xdeadbeef, 0x7fff8000
    .word 0x5fb02fe, 0x11f0ff08, 0x3, 0xfffffffd, 0xfffffff0, 0x1f, 0x200021, 0xffdfffe0
    .word 0x80007fff, 0x1ff00fe, 0xffffffff, 0x0, 0x7fffffff, 0x80000000, 0x12345678, 0x9abcdef0
floats:
    .word 0x3fc00000, 0xc0200000, 0x7f800000, 0x80000000, 0x4f000000, 0xcf000001, 0x3f000000, 0x40490fdb
    .word 0x40200000, 0x3fc00000, 0xff800000, 0x0, 0x4b800001, 0x3dcccccd, 0xbf000000, 0x7fc00000
    .word 0xbfc00000, 0x40200000, 0x3f800000, 0xc2f60000, 0x5f000000, 0x4f800000, 0x7fc00000, 0x322bcc77
    .word 0x3fc00000, 0xc0200000, 0x7f800000, 0x80000000, 0x4f000000, 0xcf000001, 0x3f000000, 0x40490fdb
tiny:
    .word 0x1, 0x807fffff, 0x800000, 0x80800001, 0x7fc12345, 0xffa00001, 0x400000, 0x3f7fffff
    .word 0x80000001, 0x7fffff, 0x800001, 0x3f7fffff, 0x7e800000, 0x7f7fffff, 0x3f800000, 0x80800000
    .word 0x7f800000, 0x10, 0x3f000000, 0xffffff, 0x800000, 0xff800000, 0x807fffff, 0xd800000
    .word 0x1, 0x807fffff, 0x800000, 0x80800001, 0x7fc12345, 0xffa00001, 0x400000, 0x3f7fffff
shift:
    .word 0x80007fff, 0x1ff00fe, 0xffffffff, 0x0, 0x7fffffff, 0x80000000, 0x1, 0x0
    .word 0x1ff0708, 0xf9f8f7ff, 0x1f, 0x20, 0x40, 0x0, 0xffffffc0, 0xff
    .word 0xfff10, 0xfff0ffef, 0xffffffe0, 0xffffffdf, 0x3f, 0x7f, 0xffffffbf, 0x80
    .word 0x80007fff, 0x1ff00fe, 0xffffffff, 0x0, 0x7fffffff, 0x80000000, 0x1, 0x0
scratch: .space 96
hexbuf: .ascii "0000000000000000\n"
    .text
    .global main
main:
    push {r4-r11, lr}
    vpush {d8-d15}
    ldr r10, =ints
    ldr r11, =floats
    add r12, r10, #0
    bl load
    aese.8 q0, q1
    bl show
    add r12, r11, #256
    bl load
    aese.8 q0, q0
    bl show
    add r12, r10, #0
    bl load
    aesd.8 q0, q1
    bl show
    add r12, r11, #256
    bl load
    aesd.8 q0, q0
    bl show
    add r12, r10, #0
    bl load
    aesmc.8 q0, q1
    bl show
    add r12, r11, #256
    bl load
    aesmc.8 q0, q0
    bl show
    add r12, r10, #0
    bl load
    aesimc.8 q0, q1
    bl show
    add r12, r11, #256
    bl load
    aesimc.8 q0, q0
    bl show
    add r12, r10, #0
    bl load
    sha1c.32 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    sha1c.32 q1, q2, q0
    bl show
    add r12, r10, #0
    bl load
    sha1p.32 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    sha1p.32 q1, q2, q0
    bl show
    add r12, r10, #0
    bl load
    sha1m.32 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    sha1m.32 q1, q2, q0
    bl show
    add r12, r10, #0
    bl load
    sha1su0.32 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    sha1su0.32 q1, q2, q0
    bl show
    add r12, r10, #0
    bl load
    sha256h.32 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    sha256h.32 q1, q2, q0
    bl show
    add r12, r10, #0
    bl load
    sha256h2.32 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    sha256h2.32 q1, q2, q0
    bl show
    add r12, r10, #0
    bl load
    sha256su1.32 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    sha256su1.32 q1, q2, q0
    bl show
    add r12, r10, #0
    bl load
    sha1h.32 q0, q1
    bl show
    add r12, r10, #0
    bl load
    sha1su1.32 q0, q1
    bl show
    add r12, r10, #0
    bl load
    sha256su0.32 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vsdot.s8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vsdot.s8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vsdot.s8 q0, q1, d4[1]
    bl show
    add r12, r10, #0
    bl load
    vsdot.s8 d1, d3, d5[0]
    bl show
    add r12, r10, #0
    bl load
    vudot.u8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vudot.u8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vudot.u8 q0, q1, d4[1]
    bl show
    add r12, r10, #0
    bl load
    vudot.u8 d1, d3, d5[0]
    bl show
    add r12, r10, #0
    bl load
    vusdot.s8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vusdot.s8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vusdot.s8 q0, q1, d4[1]
    bl show
    add r12, r10, #0
    bl load
    vusdot.s8 d1, d3, d5[0]
    bl show
    add r12, r10, #0
    bl load
    vsudot.u8 q0, q1, d4[1]
    bl show
    add r12, r10, #0
    bl load
    vsudot.u8 d1, d3, d5[0]
    bl show
    add r12, r10, #0
    bl load
    vsmmla.s8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vummla.u8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vusmmla.s8 q0, q1, q2
    bl show
    add r12, r11, #0
    bl load
    vcmla.f32 q0, q1, q2, #0
    bl show
    add r12, r10, #0
    bl load
    vcmla.f16 q0, q1, q2, #0
    bl show
    add r12, r11, #0
    bl load
    vcmla.f32 d1, d3, d4, #0
    bl show
    add r12, r10, #0
    bl load
    vcmla.f16 d1, d3, d4, #0
    bl show
    add r12, r11, #0
    bl load
    vcmla.f32 q0, q1, d4[0], #0
    bl show
    add r12, r10, #0
    bl load
    vcmla.f16 q0, q1, d4[0], #0
    bl show
    add r12, r11, #0
    bl load
    vcmla.f32 d1, d3, d5[0], #0
    vmov d2, d0
    bl show
    add r12, r10, #0
    bl load
    vcmla.f16 d1, d3, d5[0], #0
    vmov d2, d0
    bl show
    add r12, r10, #0
    bl load
    vcmla.f16 q0, q1, d5[1], #0
    bl show
    add r12, r11, #0
    bl load
    vcmla.f32 q0, q1, q2, #90
    bl show
    add r12, r10, #0
    bl load
    vcmla.f16 q0, q1, q2, #90
    bl show
    add r12, r11, #0
    bl load
    vcmla.f32 d1, d3, d4, #90
    bl show
    add r12, r10, #0
    bl load
    vcmla.f16 d1, d3, d4, #90
    bl show
    add r12, r11, #0
    bl load
    vcmla.f32 q0, q1, d4[0], #90
    bl show
    add r12, r10, #0
    bl load
    vcmla.f16 q0, q1, d4[0], #90
    bl show
    add r12, r11, #0
    bl load
    vcmla.f32 d1, d3, d5[0], #90
    vmov d2, d0
    bl show
    add r12, r10, #0
    bl load
    vcmla.f16 d1, d3, d5[0], #90
    vmov d2, d0
    bl show
    add r12, r10, #0
    bl load
    vcmla.f16 q0, q1, d5[1], #90
    bl show
    b 2f
    .ltorg
2:
    add r12, r11, #0
    bl load
    vcadd.f32 q0, q1, q2, #90
    bl show
    add r12, r10, #0
    bl load
    vcadd.f16 q0, q1, q2, #90
    bl show
    add r12, r11, #0
    bl load
    vcadd.f32 d1, d3, d4, #90
    bl show
    add r12, r10, #0
    bl load
    vcadd.f16 d1, d3, d4, #90
    bl show
    add r12, r11, #0
    bl load
    vcmla.f32 q0, q1, q2, #180
    bl show
    add r12, r10, #0
    bl load
    vcmla.f16 q0, q1, q2, #180
    bl show
    add r12, r11, #0
    bl load
    vcmla.f32 d1, d3, d4, #180
    bl show
    add r12, r10, #0
    bl load
    vcmla.f16 d1, d3, d4, #180
    bl show
    add r12, r11, #0
    bl load
    vcmla.f32 q0, q1, d4[0], #180
    bl show
    add r12, r10, #0
    bl load
    vcmla.f16 q0, q1, d4[0], #180
    bl show
    add r12, r11, #0
    bl load
    vcmla.f32 d1, d3, d5[0], #180
    vmov d2, d0
    bl show
    add r12, r10, #0
    bl load
    vcmla.f16 d1, d3, d5[0], #180
    vmov d2, d0
    bl show
    add r12, r10, #0
    bl load
    vcmla.f16 q0, q1, d5[1], #180
    bl show
    add r12, r11, #0
    bl load
    vcmla.f32 q0, q1, q2, #270
    bl show
    add r12, r10, #0
    bl load
    vcmla.f16 q0, q1, q2, #270
    bl show
    add r12, r11, #0
    bl load
    vcmla.f32 d1, d3, d4, #270
    bl show
    add r12, r10, #0
    bl load
    vcmla.f16 d1, d3, d4, #270
    bl show
    add r12, r11, #0
    bl load
    vcmla.f32 q0, q1, d4[0], #270
    bl show
    add r12, r10, #0
    bl load
    vcmla.f16 q0, q1, d4[0], #270
    bl show
    add r12, r11, #0
    bl load
    vcmla.f32 d1, d3, d5[0], #270
    vmov d2, d0
    bl show
    add r12, r10, #0
    bl load
    vcmla.f16 d1, d3, d5[0], #270
    vmov d2, d0
    bl show
    add r12, r10, #0
    bl load
    vcmla.f16 q0, q1, d5[1], #270
    bl show
    add r12, r11, #0
    bl load
    vcadd.f32 q0, q1, q2, #270
    bl show
    add r12, r10, #0
    bl load
    vcadd.f16 q0, q1, q2, #270
    bl show
    add r12, r11, #0
    bl load
    vcadd.f32 d1, d3, d4, #270
    bl show
    add r12, r10, #0
    bl load
    vcadd.f16 d1, d3, d4, #270
    bl show
    add r12, r10, #0
    bl load
    vjcvt.s32.f64 s1, d0
    vmrs r4, fpscr
    and r4, r4, #0xf0000000
    bl show
    add r12, r11, #0
    bl load
    vjcvt.s32.f64 s1, d0
    vmrs APSR_nzcv, fpscr
    moveq r4, #7
    movne r4, #9
    bl show
    add r12, r10, #0
    bl load
    vjcvt.s32.f64 s1, d1
    vmrs r4, fpscr
    and r4, r4, #0xf0000000
    bl show
    add r12, r11, #0
    bl load
    vjcvt.s32.f64 s1, d1
    vmrs APSR_nzcv, fpscr
    moveq r4, #7
    movne r4, #9
    bl show
    add r12, r10, #0
    bl load
    vjcvt.s32.f64 s1, d2
    vmrs r4, fpscr
    and r4, r4, #0xf0000000
    bl show
    add r12, r11, #0
    bl load
    vjcvt.s32.f64 s1, d2
    vmrs APSR_nzcv, fpscr
    moveq r4, #7
    movne r4, #9
    bl show
    add r12, r10, #0
    bl load
    vjcvt.s32.f64 s1, d3
    vmrs r4, fpscr
    and r4, r4, #0xf0000000
    bl show
    add r12, r11, #0
    bl load
    vjcvt.s32.f64 s1, d3
    vmrs APSR_nzcv, fpscr
    moveq r4, #7
    movne r4, #9
    bl show
    add r12, r10, #0
    bl load
    vjcvt.s32.f64 s1, d4
    vmrs r4, fpscr
    and r4, r4, #0xf0000000
    bl show
    add r12, r11, #0
    bl load
    vjcvt.s32.f64 s1, d4
    vmrs APSR_nzcv, fpscr
    moveq r4, #7
    movne r4, #9
    bl show
    add r12, r10, #0
    bl load
    vjcvt.s32.f64 s1, d5
    vmrs r4, fpscr
    and r4, r4, #0xf0000000
    bl show
    add r12, r11, #0
    bl load
    vjcvt.s32.f64 s1, d5
    vmrs APSR_nzcv, fpscr
    moveq r4, #7
    movne r4, #9
    bl show
    add r12, r10, #0
    bl load
    ldr r4, =0x41e00000
    ldr r6, =0x0
    vmov d3, r6, r4
    vjcvt.s32.f64 s1, d3
    vmrs r4, fpscr
    and r4, r4, #0xf0000000
    bl show
    add r12, r10, #0
    bl load
    ldr r4, =0xc1e00000
    ldr r6, =0x200000
    vmov d3, r6, r4
    vjcvt.s32.f64 s1, d3
    vmrs r4, fpscr
    and r4, r4, #0xf0000000
    bl show
    add r12, r10, #0
    bl load
    ldr r4, =0x40700000
    ldr r6, =0x0
    vmov d3, r6, r4
    vjcvt.s32.f64 s1, d3
    vmrs r4, fpscr
    and r4, r4, #0xf0000000
    bl show
    add r12, r10, #0
    bl load
    ldr r4, =0x43300000
    ldr r6, =0x1
    vmov d3, r6, r4
    vjcvt.s32.f64 s1, d3
    vmrs r4, fpscr
    and r4, r4, #0xf0000000
    bl show
    add r12, r10, #0
    bl load
    ldr r4, =0xc3700000
    ldr r6, =0x12345678
    vmov d3, r6, r4
    vjcvt.s32.f64 s1, d3
    vmrs r4, fpscr
    and r4, r4, #0xf0000000
    bl show
    add r12, r10, #0
    bl load
    ldr r4, =0x80000000
    ldr r6, =0x0
    vmov d3, r6, r4
    vjcvt.s32.f64 s1, d3
    vmrs r4, fpscr
    and r4, r4, #0xf0000000
    bl show
    add r12, r10, #0
    bl load
    ldr r4, =0x3ff80000
    ldr r6, =0x0
    vmov d3, r6, r4
    vjcvt.s32.f64 s1, d3
    vmrs r4, fpscr
    and r4, r4, #0xf0000000
    bl show
    add r12, r10, #0
    bl load
    vmov r4, r6, d2
    crc32b r4, r4, r6
    bl show
    add r12, r10, #0
    bl load
    vmov r4, r6, d2
    crc32h r4, r4, r6
    bl show
    add r12, r10, #0
    bl load
    vmov r4, r6, d2
    crc32w r4, r4, r6
    bl show
    add r12, r10, #0
    bl load
    vmov r4, r6, d2
    crc32cb r4, r4, r6
    bl show
    add r12, r10, #0
    bl load
    vmov r4, r6, d2
    crc32ch r4, r4, r6
    bl show
    add r12, r10, #0
    bl load
    vmov r4, r6, d2
    crc32cw r4, r4, r6
    bl show
    mov r0, #0
    vpop {d8-d15}
    pop {r4-r11, pc}
@ Fills d0-d7 from r12, with d6 and d7 repeating d0 and d1.
load:
    vldm r12, {d0-d3}
    vldr d4, [r12, #32]
    vldr d5, [r12, #40]
    vmov d6, d0
    vmov d7, d1
    mov r4, #0x81
    ldr r5, =ints + 4
    mov r7, r5
    mov r9, #12
    ldr r8, =scratch + 24
    vstm r8, {d2-d5}
    bx lr
@ Prints d0-d5 and r4 folded into 64 bits.
show:
    vpush {d0-d5}
    mov r0, r4
    mov r1, #0
    mov r2, #6
1:
    pop {r3, r6}
    eor r0, r3, r0, ror #7
    eor r1, r6, r1, ror #11
    subs r2, r2, #1
    bne 1b
    ldr r2, =hexbuf + 16
    mov r3, #16
2:
    and r6, r0, #15
    cmp r6, #10
    addlo r6, r6, #48
    addhs r6, r6, #87
    strb r6, [r2, #-1]!
    lsr r0, r0, #4
    subs r3, r3, #1
    cmp r3, #8
    moveq r0, r1
    cmp r3, #0
    bne 2b
    mov r0, #1
    ldr r1, =hexbuf
    mov r2, #17
    mov r7, #4
    svc #0
    bx lr
