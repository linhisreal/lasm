# exit: 53
.text
.globl main
main:
    push {r4, lr}
    ldr r0, =0x40a00000
    bl single
    mov r4, r0
    mov r0, #0
    movw r1, #0
    movt r1, #0x4008
    bl double
    add r0, r4, r0
    pop {r4, pc}
single:
    vmov s0, r0
    vadd.f32 s0, s0, s0
    vmov s2, r0
    vsub.f32 s0, s0, s2
    vcvt.s32.f32 s0, s0
    vmov r0, s0
    add r0, r0, r0, lsl #3
    add r0, r0, #5
    bx lr
double:
    vmov d0, r0, r1
    vadd.f64 d0, d0, d0
    vmov d1, r0, r1
    vsub.f64 d0, d0, d1
    vcvt.s32.f64 s0, d0
    vmov r0, s0
    bx lr
