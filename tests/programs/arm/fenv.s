# exit: 0
    .syntax unified
    .fpu neon-vfpv4
    .text
    .globl main
main:
    push {r4, lr}
    mov r0, #0x1f
    bl fetestexcept
    bl digit
    vmov.f64 d1, #1.0
    vmov.f64 d2, #3.0
    vdiv.f64 d3, d1, d2
    vmov r0, r1, d3
    bl digit
    mov r0, #0x1f
    bl fetestexcept
    bl digit
    mov r0, #0x1f
    bl feclearexcept
    vmov.f64 d1, #1.0
    vsub.f64 d2, d1, d1
    vdiv.f64 d3, d1, d2
    vdiv.f64 d3, d2, d2
    mov r0, #0x1f
    bl fetestexcept
    bl digit
    mov r0, #2
    bl feclearexcept
    mov r0, #0x1f
    bl fetestexcept
    bl digit
    mov r0, #0x400000
    bl fesetround
    bl digit
    bl fegetround
    lsr r0, r0, #22
    bl digit
    vmov.f64 d1, #1.0
    vmov.f64 d2, #3.0
    vdiv.f64 d3, d1, d2
    vmov r0, r1, d3
    bl digit
    vmov.f64 d0, #2.5
    bl lrint
    bl digit
    mov r0, #0x800000
    bl fesetround
    vmov.f64 d0, #2.5
    bl lrint
    bl digit
    mov r0, #0x400
    bl fesetround
    bl digit
    bl fegetround
    lsr r0, r0, #22
    bl digit
    @ a skipped instruction raises nothing, and vmsr sets the flags a condition reads
    mov r0, #0
    vmsr fpscr, r0
    cmp r0, #1
    vdiveq.f64 d3, d1, d2
    vmrs r0, fpscr
    bl digit
    mov r0, #0x90000000
    vmsr fpscr, r0
    vmrs r0, fpscr
    lsr r0, r0, #28
    bl digit
    vmrs apsr_nzcv, fpscr
    movvs r0, #1
    movvc r0, #0
    bl digit
    movmi r0, #7
    movge r0, #3
    bl digit
    vmov.f64 d1, #1.0
    vcmp.f64 d1, #0
    vmrs r0, fpscr
    lsr r0, r0, #28
    bl digit
    mov r0, #0
    vmsr fpscr, r0
    vmov.i32 q0, #0x7fffffff
    vqadd.s32 q1, q0, q0
    vmrs r0, fpscr
    lsr r0, r0, #27
    bl digit
    mvn r0, #0
    vmsr fpscr, r0
    vmrs r0, fpscr
    ldr r1, =0xf000009f
    and r0, r0, r1
    lsr r0, r0, #28
    bl digit
    mov r0, #0
    vmsr fpscr, r0
    pop {r4, pc}
digit:
    push {r0-r3, r7, lr}
    and r0, r0, #15
    add r0, r0, #65
    ldr r1, =char
    strb r0, [r1]
    mov r2, #10
    strb r2, [r1, #1]
    mov r0, #1
    mov r2, #2
    mov r7, #4
    svc #0
    pop {r0-r3, r7, pc}
    .ltorg
    .bss
char:
    .space 4
