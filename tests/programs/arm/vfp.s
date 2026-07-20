    .syntax unified
    .arch armv8-a
    .fpu neon-fp-armv8
    .arm
    .data
    .p2align 3
table: .word 1, 0x3ff80000, 0x40490fdb, 4, 5, 0xc0000000, 7, 8, 9, 10, 11, 12
scratch: .space 96
hexbuf: .ascii "00000000"
hexbuf2: .ascii "00000000\n"
    .text
    .global main
main:
    push {r4-r11, lr}
    ldr r0, =0x3fc00000
    vmov s5, r0
    ldr r0, =0x80000000
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    ldr r0, =0x80000000
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    ldr r0, =0x80000000
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    ldr r0, =0x80000000
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    ldr r0, =0x80000000
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    ldr r0, =0x80000000
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    ldr r0, =0x80000000
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s4, r0
    ldr r0, =0x3fc00000
    vmov s5, r0
    ldr r0, =0x80000000
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s4, r0
    ldr r0, =0x3fc00000
    vmov s5, r0
    ldr r0, =0x80000000
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s4, r0
    ldr r0, =0x3fc00000
    vmov s5, r0
    ldr r0, =0x80000000
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s4, r0
    ldr r0, =0x3fc00000
    vmov s5, r0
    ldr r0, =0x80000000
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s4, r0
    ldr r0, =0x3fc00000
    vmov s5, r0
    ldr r0, =0x80000000
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s4, r0
    ldr r0, =0x3fc00000
    vmov s5, r0
    ldr r0, =0x80000000
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s4, r0
    ldr r0, =0x3fc00000
    vmov s5, r0
    ldr r0, =0x80000000
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s4, r0
    ldr r0, =0x3fc00000
    vmov s5, r0
    ldr r0, =0x80000000
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    ldr r0, =0x80000000
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    ldr r0, =0x80000000
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    ldr r0, =0x4f000000
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    ldr r0, =0x4f000000
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    ldr r0, =0x4f000000
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    ldr r0, =0x4f000000
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    ldr r0, =0x4f000000
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    ldr r0, =0x4f000000
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    ldr r0, =0x4f000000
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s4, r0
    ldr r0, =0xc0100000
    vmov s5, r0
    ldr r0, =0x4f000000
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s4, r0
    ldr r0, =0xc0100000
    vmov s5, r0
    ldr r0, =0x4f000000
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s4, r0
    ldr r0, =0xc0100000
    vmov s5, r0
    ldr r0, =0x4f000000
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s4, r0
    ldr r0, =0xc0100000
    vmov s5, r0
    ldr r0, =0x4f000000
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s4, r0
    ldr r0, =0xc0100000
    vmov s5, r0
    ldr r0, =0x4f000000
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s4, r0
    ldr r0, =0xc0100000
    vmov s5, r0
    ldr r0, =0x4f000000
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s4, r0
    ldr r0, =0xc0100000
    vmov s5, r0
    ldr r0, =0x4f000000
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s4, r0
    ldr r0, =0xc0100000
    vmov s5, r0
    ldr r0, =0x4f000000
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    ldr r0, =0x4f000000
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    ldr r0, =0x4f000000
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    ldr r0, =0x7f7fffff
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    ldr r0, =0x7f7fffff
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    ldr r0, =0x7f7fffff
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    ldr r0, =0x7f7fffff
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    ldr r0, =0x7f7fffff
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    ldr r0, =0x7f7fffff
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    ldr r0, =0x7f7fffff
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0x3dcccccd
    vmov s5, r0
    ldr r0, =0x7f7fffff
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0x3dcccccd
    vmov s5, r0
    ldr r0, =0x7f7fffff
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0x3dcccccd
    vmov s5, r0
    ldr r0, =0x7f7fffff
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0x3dcccccd
    vmov s5, r0
    ldr r0, =0x7f7fffff
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0x3dcccccd
    vmov s5, r0
    ldr r0, =0x7f7fffff
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0x3dcccccd
    vmov s5, r0
    ldr r0, =0x7f7fffff
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0x3dcccccd
    vmov s5, r0
    ldr r0, =0x7f7fffff
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0x3dcccccd
    vmov s5, r0
    ldr r0, =0x7f7fffff
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    ldr r0, =0x7f7fffff
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    ldr r0, =0x7f7fffff
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    ldr r0, =0xc0100000
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    ldr r0, =0xc0100000
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    ldr r0, =0xc0100000
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    ldr r0, =0xc0100000
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    ldr r0, =0xc0100000
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    ldr r0, =0xc0100000
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    ldr r0, =0xc0100000
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s4, r0
    ldr r0, =0x80000000
    vmov s5, r0
    ldr r0, =0xc0100000
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s4, r0
    ldr r0, =0x80000000
    vmov s5, r0
    ldr r0, =0xc0100000
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x0
    vmov s4, r0
    ldr r0, =0x80000000
    vmov s5, r0
    ldr r0, =0xc0100000
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s4, r0
    ldr r0, =0x80000000
    vmov s5, r0
    ldr r0, =0xc0100000
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s4, r0
    ldr r0, =0x80000000
    vmov s5, r0
    ldr r0, =0xc0100000
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s4, r0
    ldr r0, =0x80000000
    vmov s5, r0
    ldr r0, =0xc0100000
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s4, r0
    ldr r0, =0x80000000
    vmov s5, r0
    ldr r0, =0xc0100000
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s4, r0
    ldr r0, =0x80000000
    vmov s5, r0
    ldr r0, =0xc0100000
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    ldr r0, =0xc0100000
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    ldr r0, =0xc0100000
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    vmov s5, r0
    ldr r0, =0x3f000000
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    ldr r0, =0x3f000000
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    ldr r0, =0x3f000000
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    ldr r0, =0x3f000000
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    ldr r0, =0x3f000000
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    ldr r0, =0x3f000000
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    ldr r0, =0x3f000000
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s4, r0
    ldr r0, =0x0
    vmov s5, r0
    ldr r0, =0x3f000000
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s4, r0
    ldr r0, =0x0
    vmov s5, r0
    ldr r0, =0x3f000000
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s4, r0
    ldr r0, =0x0
    vmov s5, r0
    ldr r0, =0x3f000000
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s4, r0
    ldr r0, =0x0
    vmov s5, r0
    ldr r0, =0x3f000000
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s4, r0
    ldr r0, =0x0
    vmov s5, r0
    ldr r0, =0x3f000000
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s4, r0
    ldr r0, =0x0
    vmov s5, r0
    ldr r0, =0x3f000000
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s4, r0
    ldr r0, =0x0
    vmov s5, r0
    ldr r0, =0x3f000000
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s4, r0
    ldr r0, =0x0
    vmov s5, r0
    ldr r0, =0x3f000000
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    ldr r0, =0x3f000000
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    vmov s5, r0
    ldr r0, =0x3f000000
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    ldr r0, =0x1
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    ldr r0, =0x1
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    ldr r0, =0x1
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    ldr r0, =0x1
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    ldr r0, =0x1
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    ldr r0, =0x1
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    ldr r0, =0x1
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s4, r0
    ldr r0, =0x40400000
    vmov s5, r0
    ldr r0, =0x1
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s4, r0
    ldr r0, =0x40400000
    vmov s5, r0
    ldr r0, =0x1
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s4, r0
    ldr r0, =0x40400000
    vmov s5, r0
    ldr r0, =0x1
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s4, r0
    ldr r0, =0x40400000
    vmov s5, r0
    ldr r0, =0x1
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s4, r0
    ldr r0, =0x40400000
    vmov s5, r0
    ldr r0, =0x1
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s4, r0
    ldr r0, =0x40400000
    vmov s5, r0
    ldr r0, =0x1
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s4, r0
    ldr r0, =0x40400000
    vmov s5, r0
    ldr r0, =0x1
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s4, r0
    ldr r0, =0x40400000
    vmov s5, r0
    ldr r0, =0x1
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    ldr r0, =0x1
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    ldr r0, =0x1
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s4, r0
    ldr r0, =0x40200000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s4, r0
    ldr r0, =0x40200000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s4, r0
    ldr r0, =0x40200000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s4, r0
    ldr r0, =0x40200000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s4, r0
    ldr r0, =0x40200000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s4, r0
    ldr r0, =0x40200000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s4, r0
    ldr r0, =0x40200000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s4, r0
    ldr r0, =0x40200000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    ldr r0, =0x40200000
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0xc0200000
    vmov s5, r0
    ldr r0, =0x40200000
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    ldr r0, =0x40200000
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    ldr r0, =0x40200000
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    ldr r0, =0x40200000
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    ldr r0, =0x40200000
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    ldr r0, =0x40200000
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s4, r0
    ldr r0, =0xc0200000
    vmov s5, r0
    ldr r0, =0x40200000
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s4, r0
    ldr r0, =0xc0200000
    vmov s5, r0
    ldr r0, =0x40200000
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s4, r0
    ldr r0, =0xc0200000
    vmov s5, r0
    ldr r0, =0x40200000
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s4, r0
    ldr r0, =0xc0200000
    vmov s5, r0
    ldr r0, =0x40200000
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s4, r0
    ldr r0, =0xc0200000
    vmov s5, r0
    ldr r0, =0x40200000
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s4, r0
    ldr r0, =0xc0200000
    vmov s5, r0
    ldr r0, =0x40200000
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s4, r0
    ldr r0, =0xc0200000
    vmov s5, r0
    ldr r0, =0x40200000
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s4, r0
    ldr r0, =0xc0200000
    vmov s5, r0
    ldr r0, =0x40200000
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    ldr r0, =0x40200000
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    ldr r0, =0x40200000
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    ldr r0, =0x7149f2ca
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    ldr r0, =0x7149f2ca
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    ldr r0, =0x7149f2ca
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    ldr r0, =0x7149f2ca
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    ldr r0, =0x7149f2ca
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    ldr r0, =0x7149f2ca
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    ldr r0, =0x7149f2ca
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s4, r0
    ldr r0, =0x3f000000
    vmov s5, r0
    ldr r0, =0x7149f2ca
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s4, r0
    ldr r0, =0x3f000000
    vmov s5, r0
    ldr r0, =0x7149f2ca
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s4, r0
    ldr r0, =0x3f000000
    vmov s5, r0
    ldr r0, =0x7149f2ca
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s4, r0
    ldr r0, =0x3f000000
    vmov s5, r0
    ldr r0, =0x7149f2ca
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s4, r0
    ldr r0, =0x3f000000
    vmov s5, r0
    ldr r0, =0x7149f2ca
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s4, r0
    ldr r0, =0x3f000000
    vmov s5, r0
    ldr r0, =0x7149f2ca
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s4, r0
    ldr r0, =0x3f000000
    vmov s5, r0
    ldr r0, =0x7149f2ca
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s4, r0
    ldr r0, =0x3f000000
    vmov s5, r0
    ldr r0, =0x7149f2ca
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    ldr r0, =0x7149f2ca
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    ldr r0, =0x7149f2ca
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s4, r0
    ldr r0, =0xc0f80000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s4, r0
    ldr r0, =0xc0f80000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s4, r0
    ldr r0, =0xc0f80000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s4, r0
    ldr r0, =0xc0f80000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s4, r0
    ldr r0, =0xc0f80000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s4, r0
    ldr r0, =0xc0f80000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s4, r0
    ldr r0, =0xc0f80000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s4, r0
    ldr r0, =0xc0f80000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    ldr r0, =0x0
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    ldr r0, =0x0
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    ldr r0, =0x0
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    ldr r0, =0x0
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    ldr r0, =0x0
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    ldr r0, =0x0
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    ldr r0, =0x0
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s4, r0
    ldr r0, =0x4f000000
    vmov s5, r0
    ldr r0, =0x0
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s4, r0
    ldr r0, =0x4f000000
    vmov s5, r0
    ldr r0, =0x0
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s4, r0
    ldr r0, =0x4f000000
    vmov s5, r0
    ldr r0, =0x0
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x4b800000
    vmov s4, r0
    ldr r0, =0x4f000000
    vmov s5, r0
    ldr r0, =0x0
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s4, r0
    ldr r0, =0x4f000000
    vmov s5, r0
    ldr r0, =0x0
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s4, r0
    ldr r0, =0x4f000000
    vmov s5, r0
    ldr r0, =0x0
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s4, r0
    ldr r0, =0x4f000000
    vmov s5, r0
    ldr r0, =0x0
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s4, r0
    ldr r0, =0x4f000000
    vmov s5, r0
    ldr r0, =0x0
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    ldr r0, =0x0
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    ldr r0, =0x0
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    ldr r0, =0xcf000000
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    ldr r0, =0xcf000000
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    ldr r0, =0xcf000000
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    ldr r0, =0xcf000000
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    ldr r0, =0xcf000000
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    ldr r0, =0xcf000000
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    ldr r0, =0xcf000000
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s4, r0
    ldr r0, =0xcf000000
    vmov s5, r0
    ldr r0, =0xcf000000
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s4, r0
    ldr r0, =0xcf000000
    vmov s5, r0
    ldr r0, =0xcf000000
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s4, r0
    ldr r0, =0xcf000000
    vmov s5, r0
    ldr r0, =0xcf000000
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s4, r0
    ldr r0, =0xcf000000
    vmov s5, r0
    ldr r0, =0xcf000000
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s4, r0
    ldr r0, =0xcf000000
    vmov s5, r0
    ldr r0, =0xcf000000
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s4, r0
    ldr r0, =0xcf000000
    vmov s5, r0
    ldr r0, =0xcf000000
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s4, r0
    ldr r0, =0xcf000000
    vmov s5, r0
    ldr r0, =0xcf000000
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s4, r0
    ldr r0, =0xcf000000
    vmov s5, r0
    ldr r0, =0xcf000000
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    ldr r0, =0xcf000000
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    ldr r0, =0xcf000000
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    ldr r0, =0x7f800000
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    ldr r0, =0x7f800000
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    ldr r0, =0x7f800000
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    ldr r0, =0x7f800000
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    ldr r0, =0x7f800000
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    ldr r0, =0x7f800000
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    ldr r0, =0x7f800000
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s4, r0
    ldr r0, =0x4f800000
    vmov s5, r0
    ldr r0, =0x7f800000
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s4, r0
    ldr r0, =0x4f800000
    vmov s5, r0
    ldr r0, =0x7f800000
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s4, r0
    ldr r0, =0x4f800000
    vmov s5, r0
    ldr r0, =0x7f800000
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s4, r0
    ldr r0, =0x4f800000
    vmov s5, r0
    ldr r0, =0x7f800000
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s4, r0
    ldr r0, =0x4f800000
    vmov s5, r0
    ldr r0, =0x7f800000
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s4, r0
    ldr r0, =0x4f800000
    vmov s5, r0
    ldr r0, =0x7f800000
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s4, r0
    ldr r0, =0x4f800000
    vmov s5, r0
    ldr r0, =0x7f800000
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s4, r0
    ldr r0, =0x4f800000
    vmov s5, r0
    ldr r0, =0x7f800000
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    ldr r0, =0x7f800000
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    ldr r0, =0x7f800000
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    ldr r0, =0x3dcccccd
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    ldr r0, =0x3dcccccd
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    ldr r0, =0x3dcccccd
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    ldr r0, =0x3dcccccd
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    ldr r0, =0x3dcccccd
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    ldr r0, =0x3dcccccd
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    ldr r0, =0x3dcccccd
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s4, r0
    ldr r0, =0x7149f2ca
    vmov s5, r0
    ldr r0, =0x3dcccccd
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s4, r0
    ldr r0, =0x7149f2ca
    vmov s5, r0
    ldr r0, =0x3dcccccd
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s4, r0
    ldr r0, =0x7149f2ca
    vmov s5, r0
    ldr r0, =0x3dcccccd
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s4, r0
    ldr r0, =0x7149f2ca
    vmov s5, r0
    ldr r0, =0x3dcccccd
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s4, r0
    ldr r0, =0x7149f2ca
    vmov s5, r0
    ldr r0, =0x3dcccccd
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s4, r0
    ldr r0, =0x7149f2ca
    vmov s5, r0
    ldr r0, =0x3dcccccd
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s4, r0
    ldr r0, =0x7149f2ca
    vmov s5, r0
    ldr r0, =0x3dcccccd
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s4, r0
    ldr r0, =0x7149f2ca
    vmov s5, r0
    ldr r0, =0x3dcccccd
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    ldr r0, =0x3dcccccd
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    ldr r0, =0x3dcccccd
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    ldr r0, =0xc0f80000
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    ldr r0, =0xc0f80000
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x4b800000
    vmov s5, r0
    ldr r0, =0xc0f80000
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    ldr r0, =0xc0f80000
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    ldr r0, =0xc0f80000
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    ldr r0, =0xc0f80000
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    ldr r0, =0xc0f80000
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s4, r0
    ldr r0, =0x4b800000
    vmov s5, r0
    ldr r0, =0xc0f80000
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s4, r0
    ldr r0, =0x4b800000
    vmov s5, r0
    ldr r0, =0xc0f80000
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s4, r0
    ldr r0, =0x4b800000
    vmov s5, r0
    ldr r0, =0xc0f80000
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s4, r0
    ldr r0, =0x4b800000
    vmov s5, r0
    ldr r0, =0xc0f80000
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s4, r0
    ldr r0, =0x4b800000
    vmov s5, r0
    ldr r0, =0xc0f80000
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s4, r0
    ldr r0, =0x4b800000
    vmov s5, r0
    ldr r0, =0xc0f80000
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s4, r0
    ldr r0, =0x4b800000
    vmov s5, r0
    ldr r0, =0xc0f80000
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s4, r0
    ldr r0, =0x4b800000
    vmov s5, r0
    ldr r0, =0xc0f80000
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    ldr r0, =0xc0f80000
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    ldr r0, =0xc0f80000
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x1
    vmov s5, r0
    ldr r0, =0x7fffff
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    ldr r0, =0x7fffff
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    ldr r0, =0x7fffff
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    ldr r0, =0x7fffff
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    ldr r0, =0x7fffff
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    ldr r0, =0x7fffff
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    ldr r0, =0x7fffff
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s4, r0
    ldr r0, =0x1
    vmov s5, r0
    ldr r0, =0x7fffff
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s4, r0
    ldr r0, =0x1
    vmov s5, r0
    ldr r0, =0x7fffff
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s4, r0
    ldr r0, =0x1
    vmov s5, r0
    ldr r0, =0x7fffff
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s4, r0
    ldr r0, =0x1
    vmov s5, r0
    ldr r0, =0x7fffff
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s4, r0
    ldr r0, =0x1
    vmov s5, r0
    ldr r0, =0x7fffff
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s4, r0
    ldr r0, =0x1
    vmov s5, r0
    ldr r0, =0x7fffff
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s4, r0
    ldr r0, =0x1
    vmov s5, r0
    ldr r0, =0x7fffff
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s4, r0
    ldr r0, =0x1
    vmov s5, r0
    ldr r0, =0x7fffff
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    ldr r0, =0x7fffff
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x1
    vmov s5, r0
    ldr r0, =0x7fffff
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    ldr r0, =0x3fc00000
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    ldr r0, =0x3fc00000
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    ldr r0, =0x3fc00000
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    ldr r0, =0x3fc00000
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    ldr r0, =0x3fc00000
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    ldr r0, =0x3fc00000
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    ldr r0, =0x3fc00000
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s4, r0
    ldr r0, =0x7fffff
    vmov s5, r0
    ldr r0, =0x3fc00000
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s4, r0
    ldr r0, =0x7fffff
    vmov s5, r0
    ldr r0, =0x3fc00000
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s4, r0
    ldr r0, =0x7fffff
    vmov s5, r0
    ldr r0, =0x3fc00000
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s4, r0
    ldr r0, =0x7fffff
    vmov s5, r0
    ldr r0, =0x3fc00000
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s4, r0
    ldr r0, =0x7fffff
    vmov s5, r0
    ldr r0, =0x3fc00000
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s4, r0
    ldr r0, =0x7fffff
    vmov s5, r0
    ldr r0, =0x3fc00000
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s4, r0
    ldr r0, =0x7fffff
    vmov s5, r0
    ldr r0, =0x3fc00000
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s4, r0
    ldr r0, =0x7fffff
    vmov s5, r0
    ldr r0, =0x3fc00000
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    ldr r0, =0x3fc00000
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    ldr r0, =0x3fc00000
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    ldr r0, =0xc0200000
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    ldr r0, =0xc0200000
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    ldr r0, =0xc0200000
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    ldr r0, =0xc0200000
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    ldr r0, =0xc0200000
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    ldr r0, =0xc0200000
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    ldr r0, =0xc0200000
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s4, r0
    ldr r0, =0x7f7fffff
    vmov s5, r0
    ldr r0, =0xc0200000
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s4, r0
    ldr r0, =0x7f7fffff
    vmov s5, r0
    ldr r0, =0xc0200000
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s4, r0
    ldr r0, =0x7f7fffff
    vmov s5, r0
    ldr r0, =0xc0200000
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s4, r0
    ldr r0, =0x7f7fffff
    vmov s5, r0
    ldr r0, =0xc0200000
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0xc0100000
    vmov s4, r0
    ldr r0, =0x7f7fffff
    vmov s5, r0
    ldr r0, =0xc0200000
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s4, r0
    ldr r0, =0x7f7fffff
    vmov s5, r0
    ldr r0, =0xc0200000
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s4, r0
    ldr r0, =0x7f7fffff
    vmov s5, r0
    ldr r0, =0xc0200000
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s4, r0
    ldr r0, =0x7f7fffff
    vmov s5, r0
    ldr r0, =0xc0200000
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    ldr r0, =0xc0200000
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    ldr r0, =0xc0200000
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    ldr r0, =0x4b800000
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    ldr r0, =0x4b800000
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    ldr r0, =0x4b800000
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    ldr r0, =0x4b800000
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    ldr r0, =0x4b800000
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    ldr r0, =0x4b800000
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    ldr r0, =0x4b800000
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s4, r0
    ldr r0, =0x7f800000
    vmov s5, r0
    ldr r0, =0x4b800000
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s4, r0
    ldr r0, =0x7f800000
    vmov s5, r0
    ldr r0, =0x4b800000
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s4, r0
    ldr r0, =0x7f800000
    vmov s5, r0
    ldr r0, =0x4b800000
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s4, r0
    ldr r0, =0x7f800000
    vmov s5, r0
    ldr r0, =0x4b800000
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s4, r0
    ldr r0, =0x7f800000
    vmov s5, r0
    ldr r0, =0x4b800000
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s4, r0
    ldr r0, =0x7f800000
    vmov s5, r0
    ldr r0, =0x4b800000
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s4, r0
    ldr r0, =0x7f800000
    vmov s5, r0
    ldr r0, =0x4b800000
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s4, r0
    ldr r0, =0x7f800000
    vmov s5, r0
    ldr r0, =0x4b800000
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    ldr r0, =0x4b800000
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    ldr r0, =0x4b800000
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x40400000
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x40400000
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x40400000
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x40400000
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x40400000
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x40400000
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x40400000
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x40400000
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x40400000
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x40400000
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x40400000
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x40400000
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x40400000
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x40400000
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x40400000
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x40400000
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x40400000
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x4f800000
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x4f800000
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x4f800000
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x4f800000
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x4f800000
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x4f800000
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x4f800000
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x4f800000
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x4f800000
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x4f800000
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x4f800000
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x4f800000
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x4f800000
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x4f800000
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x4f800000
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x4f800000
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x4f800000
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x7fffff
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s4, r0
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xff800000
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7fc01234
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0x7f805678
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vadd.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vsub.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vdiv.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vnmul.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vmaxnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vminnm.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vnmla.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vnmls.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vfma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vfms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vfnma.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x7f805678
    vmov s4, r0
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vfnms.f32 s4, s5, s6
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vcmp.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    ldr r0, =0xffc00009
    vmov s6, r0
    vcmpe.f32 s5, s6
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vabs.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vneg.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vsqrt.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vrinta.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vrintn.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vrintp.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vrintm.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vrintz.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vrintx.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vrintr.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vmov.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vcvt.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vcvtr.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vcvta.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vcvtn.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vcvtp.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vcvtm.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vcvt.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vcvtr.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vcvta.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vcvtn.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vcvtp.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vcvtm.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x3fc00000
    vmov s5, r0
    vcvt.f64.f32 d2, s5
    vmov r0, r1, d2
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vabs.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vneg.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vsqrt.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vrinta.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vrintn.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vrintp.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vrintm.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vrintz.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vrintx.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vrintr.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vmov.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vcvt.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vcvtr.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vcvta.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vcvtn.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vcvtp.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vcvtm.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vcvt.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vcvtr.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vcvta.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vcvtn.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vcvtp.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0xc0100000
    vmov s5, r0
    vcvtm.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0xc0100000
    vmov s5, r0
    vcvt.f64.f32 d2, s5
    vmov r0, r1, d2
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vabs.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vneg.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vsqrt.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vrinta.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vrintn.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vrintp.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vrintm.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vrintz.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vrintx.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vrintr.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vmov.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vcvt.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vcvtr.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vcvta.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vcvtn.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vcvtp.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vcvtm.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vcvt.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vcvtr.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vcvta.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vcvtn.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vcvtp.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vcvtm.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x3dcccccd
    vmov s5, r0
    vcvt.f64.f32 d2, s5
    vmov r0, r1, d2
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vabs.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vneg.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vsqrt.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vrinta.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vrintn.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vrintp.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vrintm.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vrintz.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vrintx.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vrintr.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vmov.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vcvt.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vcvtr.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vcvta.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vcvtn.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vcvtp.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vcvtm.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vcvt.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x80000000
    vmov s5, r0
    vcvtr.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vcvta.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vcvtn.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vcvtp.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vcvtm.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s5, r0
    vcvt.f64.f32 d2, s5
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vabs.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vneg.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vsqrt.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vrinta.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vrintn.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vrintp.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vrintm.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vrintz.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vrintx.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vrintr.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vmov.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vcvt.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vcvtr.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vcvta.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vcvtn.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vcvtp.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vcvtm.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vcvt.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vcvtr.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vcvta.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vcvtn.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vcvtp.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vcvtm.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s5, r0
    vcvt.f64.f32 d2, s5
    vmov r0, r1, d2
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vabs.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vneg.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vsqrt.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vrinta.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vrintn.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vrintp.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vrintm.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vrintz.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vrintx.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vrintr.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vmov.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vcvt.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vcvtr.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vcvta.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vcvtn.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vcvtp.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vcvtm.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x40400000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vcvt.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vcvtr.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vcvta.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vcvtn.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vcvtp.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vcvtm.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x40400000
    vmov s5, r0
    vcvt.f64.f32 d2, s5
    vmov r0, r1, d2
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vabs.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vneg.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vsqrt.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vrinta.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vrintn.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vrintp.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vrintm.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vrintz.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vrintx.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vrintr.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vmov.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vcvt.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vcvtr.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vcvta.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vcvtn.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vcvtp.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vcvtm.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vcvt.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vcvtr.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vcvta.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vcvtn.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vcvtp.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vcvtm.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x40200000
    vmov s5, r0
    vcvt.f64.f32 d2, s5
    vmov r0, r1, d2
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vabs.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vneg.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vsqrt.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vrinta.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vrintn.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vrintp.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vrintm.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vrintz.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vrintx.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vrintr.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vmov.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vcvt.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vcvtr.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0xc0200000
    vmov s5, r0
    vcvta.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vcvtn.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vcvtp.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vcvtm.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vcvt.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vcvtr.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vcvta.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vcvtn.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vcvtp.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vcvtm.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0xc0200000
    vmov s5, r0
    vcvt.f64.f32 d2, s5
    vmov r0, r1, d2
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vabs.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vneg.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vsqrt.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vrinta.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vrintn.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vrintp.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vrintm.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vrintz.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vrintx.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vrintr.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vmov.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vcvt.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vcvtr.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vcvta.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vcvtn.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vcvtp.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vcvtm.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vcvt.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vcvtr.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vcvta.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vcvtn.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vcvtp.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vcvtm.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x3f000000
    vmov s5, r0
    vcvt.f64.f32 d2, s5
    vmov r0, r1, d2
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vabs.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vneg.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vsqrt.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vrinta.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vrintn.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vrintp.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vrintm.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vrintz.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vrintx.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0xc0f80000
    vmov s5, r0
    vrintr.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vmov.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vcvt.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vcvtr.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vcvta.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vcvtn.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vcvtp.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vcvtm.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vcvt.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vcvtr.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vcvta.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vcvtn.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vcvtp.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vcvtm.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0xc0f80000
    vmov s5, r0
    vcvt.f64.f32 d2, s5
    vmov r0, r1, d2
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vabs.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vneg.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vsqrt.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vrinta.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vrintn.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vrintp.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vrintm.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vrintz.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vrintx.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vrintr.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vmov.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vcvt.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vcvtr.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vcvta.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vcvtn.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vcvtp.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vcvtm.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vcvt.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vcvtr.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vcvta.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vcvtn.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vcvtp.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vcvtm.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x4f000000
    vmov s5, r0
    vcvt.f64.f32 d2, s5
    vmov r0, r1, d2
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vabs.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vneg.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vsqrt.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vrinta.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vrintn.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0xcf000000
    vmov s5, r0
    vrintp.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vrintm.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vrintz.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vrintx.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vrintr.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vmov.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vcvt.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vcvtr.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vcvta.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vcvtn.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vcvtp.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vcvtm.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vcvt.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vcvtr.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vcvta.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vcvtn.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vcvtp.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vcvtm.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0xcf000000
    vmov s5, r0
    vcvt.f64.f32 d2, s5
    vmov r0, r1, d2
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vabs.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vneg.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vsqrt.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vrinta.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vrintn.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vrintp.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vrintm.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vrintz.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vrintx.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vrintr.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vmov.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vcvt.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vcvtr.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vcvta.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vcvtn.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vcvtp.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vcvtm.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vcvt.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vcvtr.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vcvta.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vcvtn.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vcvtp.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vcvtm.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x4f800000
    vmov s5, r0
    vcvt.f64.f32 d2, s5
    vmov r0, r1, d2
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vabs.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vneg.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vsqrt.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vrinta.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vrintn.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vrintp.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vrintm.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vrintz.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vrintx.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vrintr.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vmov.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vcvt.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vcvtr.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vcvta.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vcvtn.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vcvtp.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vcvtm.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vcvt.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vcvtr.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vcvta.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vcvtn.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vcvtp.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vcvtm.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x7149f2ca
    vmov s5, r0
    vcvt.f64.f32 d2, s5
    vmov r0, r1, d2
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vabs.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vneg.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vsqrt.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vrinta.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vrintn.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vrintp.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vrintm.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vrintz.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vrintx.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vrintr.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vmov.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vcvt.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vcvtr.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vcvta.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vcvtn.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vcvtp.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vcvtm.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vcvt.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vcvtr.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vcvta.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vcvtn.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vcvtp.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vcvtm.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x4b800000
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x4b800000
    vmov s5, r0
    vcvt.f64.f32 d2, s5
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vabs.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vneg.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vsqrt.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vrinta.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vrintn.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vrintp.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vrintm.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vrintz.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vrintx.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vrintr.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vmov.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vcvt.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vcvtr.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vcvta.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vcvtn.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vcvtp.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vcvtm.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vcvt.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vcvtr.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vcvta.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vcvtn.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vcvtp.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vcvtm.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s5, r0
    vcvt.f64.f32 d2, s5
    vmov r0, r1, d2
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vabs.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vneg.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vsqrt.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vrinta.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vrintn.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vrintp.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vrintm.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vrintz.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vrintx.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vrintr.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vmov.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vcvt.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vcvtr.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vcvta.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vcvtn.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vcvtp.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vcvtm.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vcvt.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vcvtr.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vcvta.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vcvtn.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vcvtp.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x7fffff
    vmov s5, r0
    vcvtm.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x7fffff
    vmov s5, r0
    vcvt.f64.f32 d2, s5
    vmov r0, r1, d2
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vabs.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vneg.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vsqrt.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vrinta.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vrintn.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vrintp.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vrintm.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vrintz.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vrintx.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vrintr.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vmov.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vcvt.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vcvtr.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vcvta.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vcvtn.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vcvtp.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vcvtm.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vcvt.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vcvtr.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vcvta.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vcvtn.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vcvtp.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vcvtm.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x7f7fffff
    vmov s5, r0
    vcvt.f64.f32 d2, s5
    vmov r0, r1, d2
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vabs.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vneg.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vsqrt.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vrinta.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vrintn.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vrintp.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vrintm.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vrintz.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vrintx.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vrintr.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vmov.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vcvt.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vcvtr.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vcvta.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vcvtn.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vcvtp.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vcvtm.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vcvt.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x7f800000
    vmov s5, r0
    vcvtr.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vcvta.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vcvtn.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vcvtp.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vcvtm.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x7f800000
    vmov s5, r0
    vcvt.f64.f32 d2, s5
    vmov r0, r1, d2
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vabs.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vneg.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vsqrt.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vrinta.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vrintn.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vrintp.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vrintm.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vrintz.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vrintx.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vrintr.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vmov.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vcvt.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vcvtr.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vcvta.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vcvtn.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vcvtp.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vcvtm.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vcvt.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vcvtr.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vcvta.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vcvtn.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vcvtp.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vcvtm.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0xff800000
    vmov s5, r0
    vcvt.f64.f32 d2, s5
    vmov r0, r1, d2
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vabs.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vneg.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vsqrt.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vrinta.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vrintn.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vrintp.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vrintm.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vrintz.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vrintx.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vrintr.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vmov.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vcvt.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vcvtr.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vcvta.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vcvtn.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vcvtp.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vcvtm.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x7fc01234
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vcvt.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vcvtr.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vcvta.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vcvtn.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vcvtp.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vcvtm.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x7fc01234
    vmov s5, r0
    vcvt.f64.f32 d2, s5
    vmov r0, r1, d2
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vabs.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vneg.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vsqrt.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vrinta.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vrintn.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vrintp.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vrintm.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vrintz.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vrintx.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vrintr.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vmov.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vcvt.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vcvtr.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vcvta.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vcvtn.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vcvtp.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vcvtm.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vcvt.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vcvtr.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vcvta.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vcvtn.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vcvtp.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vcvtm.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x7f805678
    vmov s5, r0
    vcvt.f64.f32 d2, s5
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vabs.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vneg.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vsqrt.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vrinta.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vrintn.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vrintp.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vrintm.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vrintz.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vrintx.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vrintr.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vmov.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vcvt.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vcvtr.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0xffc00009
    vmov s5, r0
    vcvta.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vcvtn.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vcvtp.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vcvtm.s32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.s32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vcvt.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vcvtr.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vcvta.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vcvtn.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vcvtp.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vcvtm.u32.f32 s4, s5
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vmov.f32 s4, s5
    vcvt.u32.f32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vcmp.f32 s5, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0xffc00009
    vmov s5, r0
    vcvt.f64.f32 d2, s5
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    vmov s7, r0
    vcvt.f32.s32 s4, s7
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.s32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.s32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.s32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s7, r0
    vcvt.f32.u32 s4, s7
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.u32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.u32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.u32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s7, r0
    vcvt.f32.s32 s4, s7
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.s32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.s32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.s32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s7, r0
    vcvt.f32.u32 s4, s7
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.u32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.u32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.u32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffffffff
    vmov s7, r0
    vcvt.f32.s32 s4, s7
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffffffff
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.s32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffffffff
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.s32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffffffff
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.s32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffffffff
    vmov s7, r0
    vcvt.f32.u32 s4, s7
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffffffff
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.u32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffffffff
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.u32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffffffff
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.u32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s7, r0
    vcvt.f32.s32 s4, s7
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.s32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.s32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.s32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s7, r0
    vcvt.f32.u32 s4, s7
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.u32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.u32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x80000000
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.u32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffffff
    vmov s7, r0
    vcvt.f32.s32 s4, s7
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffffff
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.s32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffffff
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.s32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffffff
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.s32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffffff
    vmov s7, r0
    vcvt.f32.u32 s4, s7
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffffff
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.u32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffffff
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.u32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x7fffffff
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.u32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1000001
    vmov s7, r0
    vcvt.f32.s32 s4, s7
    vmov r0, s4
    mov r1, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x1000001
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.s32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1000001
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.s32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1000001
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.s32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1000001
    vmov s7, r0
    vcvt.f32.u32 s4, s7
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1000001
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.u32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1000001
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.u32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1000001
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.u32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x75bcd15
    vmov s7, r0
    vcvt.f32.s32 s4, s7
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x75bcd15
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.s32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x75bcd15
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.s32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x75bcd15
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.s32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x75bcd15
    vmov s7, r0
    vcvt.f32.u32 s4, s7
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x75bcd15
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.u32 s4, s4, #1
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x75bcd15
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.u32 s4, s4, #16
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x75bcd15
    vmov s4, r0
    vmov s5, r0
    vcvt.f32.u32 s4, s4, #32
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d2, r0, r1
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d2, r0, r1
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d2, r0, r1
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d2, r0, r1
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d2, r0, r1
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d2, r0, r1
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d2, r0, r1
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d2, r0, r1
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d2, r0, r1
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d2, r0, r1
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d2, r0, r1
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d2, r0, r1
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d2, r0, r1
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d2, r0, r1
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d2, r0, r1
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d2, r0, r1
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d2, r0, r1
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d2, r0, r1
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d2, r0, r1
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d2, r0, r1
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d2, r0, r1
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d2, r0, r1
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d2, r0, r1
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d2, r0, r1
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d2, r0, r1
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d2, r0, r1
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d2, r0, r1
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d2, r0, r1
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d2, r0, r1
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d2, r0, r1
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d2, r0, r1
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d2, r0, r1
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d2, r0, r1
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d2, r0, r1
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d2, r0, r1
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d2, r0, r1
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d2, r0, r1
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d2, r0, r1
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d2, r0, r1
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d2, r0, r1
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d2, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vadd.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vsub.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vdiv.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vnmul.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vmaxnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vminnm.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vnmla.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vnmls.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vfma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vfms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vfnma.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d2, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vfnms.f64 d2, d3, d4
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vcmp.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d4, r0, r1
    vcmpe.f64 d3, d4
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    movgt r1, #1
    orrls r1, r1, #2
    orrmi r1, r1, #4
    orrvs r1, r1, #8
    orrge r1, r1, #16
    orreq r1, r1, #32
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vabs.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vneg.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vsqrt.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vrinta.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vrintn.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vrintp.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vrintm.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vrintz.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vrintx.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vrintr.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vcvt.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vcvtr.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vcvta.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vcvtn.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vcvtp.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vcvtm.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vcvt.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vcvtr.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vcvta.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vcvtn.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vcvtp.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vcvtm.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x3ff80000
    vmov d3, r0, r1
    vcvt.f32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vabs.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vneg.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vsqrt.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vrinta.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vrintn.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vrintp.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vrintm.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vrintz.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vrintx.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vrintr.f64 d2, d3
    vmov r0, r1, d2
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vcvt.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vcvtr.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vcvta.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vcvtn.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vcvtp.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vcvtm.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vcvt.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vcvtr.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vcvta.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vcvtn.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vcvtp.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vcvtm.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0020000
    vmov d3, r0, r1
    vcvt.f32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vabs.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vneg.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vsqrt.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vrinta.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vrintn.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vrintp.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vrintm.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vrintz.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vrintx.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vrintr.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vcvt.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vcvtr.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vcvta.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vcvtn.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vcvtp.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vcvtm.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vcvt.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vcvtr.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vcvta.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vcvtn.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vcvtp.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vcvtm.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x9999999a
    ldr r1, =0x3fb99999
    vmov d3, r0, r1
    vcvt.f32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vabs.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vneg.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vsqrt.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vrinta.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vrintn.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vrintp.f64 d2, d3
    vmov r0, r1, d2
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vrintm.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vrintz.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vrintx.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vrintr.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vcvt.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vcvtr.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vcvta.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vcvtn.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vcvtp.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vcvtm.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vcvt.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vcvtr.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vcvta.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vcvtn.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vcvtp.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vcvtm.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x80000000
    vmov d3, r0, r1
    vcvt.f32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vabs.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vneg.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vsqrt.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vrinta.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vrintn.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vrintp.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vrintm.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vrintz.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vrintx.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vrintr.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vcvt.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vcvtr.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vcvta.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vcvtn.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vcvtp.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vcvtm.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vcvt.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vcvtr.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vcvta.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vcvtn.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vcvtp.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vcvtm.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x0
    vmov d3, r0, r1
    vcvt.f32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vabs.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vneg.f64 d2, d3
    vmov r0, r1, d2
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vsqrt.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vrinta.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vrintn.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vrintp.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vrintm.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vrintz.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vrintx.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vrintr.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vcvt.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vcvtr.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vcvta.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vcvtn.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vcvtp.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vcvtm.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vcvt.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vcvtr.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vcvta.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vcvtn.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vcvtp.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vcvtm.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x40080000
    vmov d3, r0, r1
    vcvt.f32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vabs.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vneg.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vsqrt.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vrinta.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vrintn.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vrintp.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vrintm.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vrintz.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vrintx.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vrintr.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vcvt.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vcvtr.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vcvta.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vcvtn.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vcvtp.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vcvtm.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vcvt.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vcvtr.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vcvta.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vcvtn.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vcvtp.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vcvtm.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x40040000
    vmov d3, r0, r1
    vcvt.f32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vabs.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vneg.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vsqrt.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vrinta.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vrintn.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vrintp.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vrintm.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vrintz.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vrintx.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vrintr.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vcvt.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vcvtr.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vcvta.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vcvtn.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vcvtp.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vcvtm.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vcvt.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vcvtr.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vcvta.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vcvtn.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vcvtp.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vcvtm.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc0040000
    vmov d3, r0, r1
    vcvt.f32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vabs.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vneg.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vsqrt.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vrinta.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vrintn.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vrintp.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vrintm.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vrintz.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vrintx.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vrintr.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vcvt.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vcvtr.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vcvta.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vcvtn.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vcvtp.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vcvtm.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vcvt.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vcvtr.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vcvta.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vcvtn.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vcvtp.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vcvtm.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x3fe00000
    vmov d3, r0, r1
    vcvt.f32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vabs.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vneg.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vsqrt.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vrinta.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vrintn.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vrintp.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vrintm.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vrintz.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vrintx.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vrintr.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vcvt.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vcvtr.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vcvta.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vcvtn.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vcvtp.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vcvtm.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vcvt.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vcvtr.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vcvta.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vcvtn.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vcvtp.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vcvtm.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xc01f0000
    vmov d3, r0, r1
    vcvt.f32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vabs.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vneg.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vsqrt.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vrinta.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vrintn.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vrintp.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vrintm.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vrintz.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vrintx.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vrintr.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vcvt.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vcvtr.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vcvta.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vcvtn.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vcvtp.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vcvtm.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vcvt.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vcvtr.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vcvta.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vcvtn.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vcvtp.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vcvtm.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x41e00000
    vmov d3, r0, r1
    vcvt.f32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vabs.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vneg.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vsqrt.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vrinta.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vrintn.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vrintp.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vrintm.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vrintz.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vrintx.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vrintr.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vcvt.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vcvtr.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vcvta.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vcvtn.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vcvtp.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vcvtm.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vcvt.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vcvtr.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vcvta.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vcvtn.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vcvtp.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vcvtm.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x200000
    ldr r1, =0xc1e00000
    vmov d3, r0, r1
    vcvt.f32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vabs.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vneg.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vsqrt.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vrinta.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vrintn.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vrintp.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vrintm.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vrintz.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vrintx.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vrintr.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vcvt.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vcvtr.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vcvta.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vcvtn.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vcvtp.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vcvtm.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vcvt.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vcvtr.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vcvta.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vcvtn.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vcvtp.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vcvtm.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x41f00000
    vmov d3, r0, r1
    vcvt.f32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vabs.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vneg.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vsqrt.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vrinta.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vrintn.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vrintp.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vrintm.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vrintz.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vrintx.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vrintr.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vcvt.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vcvtr.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vcvta.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vcvtn.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vcvtp.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vcvtm.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vcvt.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vcvtr.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vcvta.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vcvtn.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vcvtp.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vcvtm.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x39a08cea
    ldr r1, =0x46293e59
    vmov d3, r0, r1
    vcvt.f32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vabs.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vneg.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vsqrt.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vrinta.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vrintn.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vrintp.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vrintm.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vrintz.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vrintx.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vrintr.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vcvt.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vcvtr.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vcvta.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vcvtn.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vcvtp.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vcvtm.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vcvt.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vcvtr.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vcvta.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vcvtn.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vcvtp.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vcvtm.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x10000000
    ldr r1, =0x41700000
    vmov d3, r0, r1
    vcvt.f32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vabs.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vneg.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vsqrt.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vrinta.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vrintn.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vrintp.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vrintm.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vrintz.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vrintx.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vrintr.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vcvt.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vcvtr.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vcvta.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vcvtn.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vcvtp.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vcvtm.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vcvt.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vcvtr.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vcvta.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vcvtn.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vcvtp.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vcvtm.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x8800759c
    ldr r1, =0x7e37e43c
    vmov d3, r0, r1
    vcvt.f32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vabs.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vneg.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vsqrt.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vrinta.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vrintn.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vrintp.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vrintm.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vrintz.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vrintx.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vrintr.f64 d2, d3
    vmov r0, r1, d2
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vcvt.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vcvtr.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vcvta.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vcvtn.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vcvtp.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vcvtm.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vcvt.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vcvtr.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vcvta.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vcvtn.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vcvtp.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vcvtm.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x1
    ldr r1, =0x0
    vmov d3, r0, r1
    vcvt.f32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vabs.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vneg.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vsqrt.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vrinta.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vrintn.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vrintp.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vrintm.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vrintz.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vrintx.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vrintr.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vcvt.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vcvtr.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vcvta.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vcvtn.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vcvtp.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vcvtm.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vcvt.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vcvtr.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vcvta.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vcvtn.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vcvtp.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vcvtm.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0xffffffff
    ldr r1, =0xfffff
    vmov d3, r0, r1
    vcvt.f32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vabs.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vneg.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vsqrt.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vrinta.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vrintn.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vrintp.f64 d2, d3
    vmov r0, r1, d2
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vrintm.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vrintz.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vrintx.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vrintr.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcvt.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcvtr.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcvta.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcvtn.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcvtp.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcvtm.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcvt.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcvtr.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcvta.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcvtn.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcvtp.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcvtm.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcvt.f32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vabs.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vneg.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vsqrt.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vrinta.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vrintn.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vrintp.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vrintm.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vrintz.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vrintx.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vrintr.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vcvt.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vcvtr.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vcvta.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vcvtn.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vcvtp.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vcvtm.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vcvt.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vcvtr.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vcvta.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vcvtn.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vcvtp.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vcvtm.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x0
    ldr r1, =0xfff00000
    vmov d3, r0, r1
    vcvt.f32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vabs.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vneg.f64 d2, d3
    vmov r0, r1, d2
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vsqrt.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vrinta.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vrintn.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vrintp.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vrintm.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vrintz.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vrintx.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vrintr.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vcvt.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vcvtr.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vcvta.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vcvtn.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vcvtp.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vcvtm.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vcvt.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vcvtr.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vcvta.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vcvtn.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vcvtp.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vcvtm.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x1234
    ldr r1, =0x7ff80000
    vmov d3, r0, r1
    vcvt.f32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vabs.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vneg.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vsqrt.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vrinta.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vrintn.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vrintp.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vrintm.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vrintz.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vrintx.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vrintr.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcvt.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcvtr.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcvta.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcvtn.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcvtp.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcvtm.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcvt.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcvtr.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcvta.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcvtn.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcvtp.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcvtm.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x5678
    ldr r1, =0x7ff00000
    vmov d3, r0, r1
    vcvt.f32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vabs.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vneg.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vsqrt.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vrinta.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vrintn.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vrintp.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vrintm.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vrintz.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vrintx.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vrintr.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vcvt.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vcvtr.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vcvta.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vcvtn.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vcvtp.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vcvtm.s32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.s32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vcvt.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vcvtr.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vcvta.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vcvtn.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vcvtp.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vcvtm.u32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vmov.f64 d2, d3
    vcvt.u32.f64 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs APSR_nzcv, fpscr
    mrs r0, apsr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vcmp.f64 d3, #0
    vmrs r0, fpscr
    and r0, r0, #0xf0000000
    mov r1, #0
    bl show
    ldr r0, =0x9
    ldr r1, =0xfff80000
    vmov d3, r0, r1
    vcvt.f32.f64 s4, d3
    vmov r0, s4
    mov r1, #0
    bl show
    ldr r0, =0x0
    vmov s7, r0
    vcvt.f64.s32 d2, s7
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.s32 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.s32 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.s32 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    vmov s7, r0
    vcvt.f64.u32 d2, s7
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.u32 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.u32 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x0
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.u32 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    vmov s7, r0
    vcvt.f64.s32 d2, s7
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.s32 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.s32 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.s32 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    vmov s7, r0
    vcvt.f64.u32 d2, s7
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.u32 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.u32 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.u32 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    vmov s7, r0
    vcvt.f64.s32 d2, s7
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.s32 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.s32 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.s32 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    vmov s7, r0
    vcvt.f64.u32 d2, s7
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.u32 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.u32 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0xffffffff
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.u32 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x80000000
    vmov s7, r0
    vcvt.f64.s32 d2, s7
    vmov r0, r1, d2
    bl show
    ldr r0, =0x80000000
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.s32 d2, d2, #1
    vmov r0, r1, d2
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x80000000
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.s32 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x80000000
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.s32 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x80000000
    vmov s7, r0
    vcvt.f64.u32 d2, s7
    vmov r0, r1, d2
    bl show
    ldr r0, =0x80000000
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.u32 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x80000000
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.u32 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x80000000
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.u32 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x7fffffff
    vmov s7, r0
    vcvt.f64.s32 d2, s7
    vmov r0, r1, d2
    bl show
    ldr r0, =0x7fffffff
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.s32 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x7fffffff
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.s32 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x7fffffff
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.s32 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x7fffffff
    vmov s7, r0
    vcvt.f64.u32 d2, s7
    vmov r0, r1, d2
    bl show
    ldr r0, =0x7fffffff
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.u32 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x7fffffff
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.u32 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x7fffffff
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.u32 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1000001
    vmov s7, r0
    vcvt.f64.s32 d2, s7
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1000001
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.s32 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1000001
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.s32 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1000001
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.s32 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1000001
    vmov s7, r0
    vcvt.f64.u32 d2, s7
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1000001
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.u32 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1000001
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.u32 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x1000001
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.u32 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x75bcd15
    vmov s7, r0
    vcvt.f64.s32 d2, s7
    vmov r0, r1, d2
    bl show
    ldr r0, =0x75bcd15
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.s32 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x75bcd15
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.s32 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x75bcd15
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.s32 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x75bcd15
    vmov s7, r0
    vcvt.f64.u32 d2, s7
    vmov r0, r1, d2
    bl show
    ldr r0, =0x75bcd15
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.u32 d2, d2, #1
    vmov r0, r1, d2
    bl show
    ldr r0, =0x75bcd15
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.u32 d2, d2, #16
    vmov r0, r1, d2
    bl show
    ldr r0, =0x75bcd15
    vmov s4, r0
    vmov s5, r0
    vcvt.f64.u32 d2, d2, #32
    vmov r0, r1, d2
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vmov.f32 s4, s7
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vmov s5, r1
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vmov r0, r1, s6, s7
    vmov s4, s5, r1, r0
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vmov.32 d3[1], r0
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vmov.16 d2[1], r1
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vmov.8 d2[7], r1
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vmov.32 r1, d3[1]
    vmov s4, r1
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vmov.u16 r1, d3[2]
    vmov s4, r1
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vmov.s16 r1, d3[2]
    vmov s4, r1
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vmov.s8 r1, d3[0]
    vmov s4, r1
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vmov.u8 r1, d3[5]
    vmov s4, r1
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vmov.f32 s6, #1.0
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vmov.f64 d3, #-0.5
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vmov.i32 d2, #0
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vmov.i32 d2, #0xff00
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vmov.i8 d2, #7
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vmov.i16 d2, #0x1200
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vmov.i64 d2, #0xff00ff00ff00ff00
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vmov.i32 q1, #3
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vmov q8, q1
    vmov.i32 q1, #0
    vorr q1, q8, q8
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vorr d2, d2, d3
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vand d2, d2, d3
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    veor q1, q1, q1
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vbic d2, d3, d2
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vorn d2, d2, d3
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vmvn d3, d2
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vmvn q1, q1
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vldr d2, [r4, #8]
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vldr s5, [r4, #-4]
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vldr d3, .Lpool
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    b 2f
    .ltorg
2:
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vldr s4, .Lpool+4
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    b 3f
    .p2align 3
.Lpool: .word 0xdeadbeef, 0x40091eb8, 77
3:
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vpush {d2, d3}
    vmov.i32 q1, #0
    vpop {d2, d3}
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vpush {d2-d3}
    vpop {s4-s7}
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vpush {s5}
    vpop {s4}
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vldmia r4!, {d2, d3}
    sub r0, r4, r5
    vmov s4, r0
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vldmdb r4!, {d2}
    sub r0, r4, r5
    vmov s7, r0
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vldm r4, {s4-s6}
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vstmia r6!, {d2, d3}
    vldr s4, [r6, #-4]
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vstmdb r6!, {d2}
    vldr s4, [r6]
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vstr d2, [r6, #8]
    vldr d3, [r6, #8]
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vstr s7, [r6]
    vldr s4, [r6]
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vld1.32 {d2, d3}, [r4]!
    sub r0, r4, r5
    vmov s4, r0
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vld1.64 {d2}, [r4:64]
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vld1.8 {d2, d3}, [r4], r7
    sub r0, r4, r5
    vmov s5, r0
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    vst1.32 {d2, d3}, [r6]!
    vldr d3, [r6, #-16]
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    cmp r4, r4
    vmoveq.f32 s4, s7
    vmovne.f32 s5, s7
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    ldr r0, =0x55667788
    ldr r1, =0x11223344
    vmov d2, r0, r1
    ldr r0, =0xddeeff00
    ldr r1, =0x99aabbcc
    vmov d3, r0, r1
    ldr r5, =table
    add r4, r5, #16
    ldr r6, =scratch + 32
    mov r7, #5
    cmp r4, r4
    vaddne.f64 d2, d2, d2
    vldrne d3, [r1]
    vldreq d2, [r4]
    vmov r0, r1, d2
    vmov r2, r3, d3
    eor r0, r0, r2, ror #3
    eor r1, r1, r3, ror #5
    bl show
    mov r0, #0
    pop {r4-r11, pc}
@ Prints r1:r0 in hex.
show:
    push {r4, lr}
    mov r4, r0
    mov r0, r1
    ldr r1, =hexbuf
    bl word
    mov r0, r4
    ldr r1, =hexbuf2
    bl word
    mov r0, #1
    ldr r1, =hexbuf
    mov r2, #17
    mov r7, #4
    svc #0
    pop {r4, pc}
word:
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
    bx lr
