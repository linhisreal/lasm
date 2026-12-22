# exit: 0
@ A program that checksums its own VFP and NEON code, in A32 and Thumb, then runs it.
.syntax unified
.arch armv8-a
.fpu neon-fp-armv8
.text
.global _start
_start:
    ldr r0, =a32
    ldr r1, =a32_end
    bl sum
    ldr r0, =a32
    bl a32
    bl print
    ldr r0, =t32
    bic r0, r0, #1
    ldr r1, =t32_end
    bl sum
    ldr r0, =a32
    bl t32
    bl print
    mov r0, #0
    mov r7, #1
    svc #0

sum:
    mov r2, #0
1:  ldrh r3, [r0], #2
    eor r2, r3, r2, ror #27
    cmp r0, r1
    blo 1b
    mov r0, r2
    b show

print:
    push {r4, lr}
    vmov r0, r4, d0
    bl show
    mov r0, r4
    bl show
    vmov r0, r4, d1
    bl show
    mov r0, r4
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

.arm
.p2align 4
a32:
    cmp r0, #0
    ite eq
    moveq r3, #1
    movne r3, #2
    vld1.32 {d0-d3}, [r0:64]!
    vld1.16 {d4[2]}, [r0]
    vcvt.f32.s32 q8, q0, #12
    vmov.f32 q6, #1.5
    vmla.f32 q8, q6, d12[1]
    vmov.i32 q10, #0xff00
    vbsl q10, q1, q0
    vmull.s16 q11, d2, d3
    vqshrn.s32 d24, q11, #7
    vuzp.8 d24, d1
    vcvt.s32.f32 q8, q8
    veor q0, q10, q8
    vadd.i64 d0, d0, d24
    vmov.f64 d5, #-0.5
    vcvt.f64.s32 d6, s3
    vfma.f64 d5, d6, d5
    vcmp.f64 d5, #0
    vmrs APSR_nzcv, fpscr
    vext.8 q0, q0, q11, #5
    vcvt.f32.f64 s2, d5
    vtbl.8 d1, {d0, d1}, d4
    bx lr
a32_end:

.p2align 4
.thumb
.thumb_func
.type t32, %function
t32:
    vld1.32 {d0-d3}, [r0:64]!
    vld1.16 {d4[2]}, [r0]
    vcvt.f32.s32 q8, q0, #12
    vmov.f32 q6, #1.5
    vmla.f32 q8, q6, d12[1]
    vmov.i32 q10, #0xff00
    vbsl q10, q1, q0
    vmull.s16 q11, d2, d3
    vqshrn.s32 d24, q11, #7
    vuzp.8 d24, d1
    vcvt.s32.f32 q8, q8
    veor q0, q10, q8
    vadd.i64 d0, d0, d24
    vmov.f64 d5, #-0.5
    vcvt.f64.s32 d6, s3
    vfma.f64 d5, d6, d5
    vcmp.f64 d5, #0
    vmrs APSR_nzcv, fpscr
    vext.8 q0, q0, q11, #5
    vcvt.f32.f64 s2, d5
    vtbl.8 d1, {d0, d1}, d4
    bx lr
t32_end:

.data
text: .skip 9
