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

__clear_cache:
    bx lr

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

@ Thumb-1 switches: the table after the call holds distances, and only `lr` may change.
__gnu_thumb1_case_sqi:
    bic lr, lr, #1
    push {r1}
    ldrsb r1, [lr, r0]
    add lr, lr, r1, lsl #1
    pop {r1}
    bx lr

__gnu_thumb1_case_uqi:
    bic lr, lr, #1
    push {r1}
    ldrb r1, [lr, r0]
    add lr, lr, r1, lsl #1
    pop {r1}
    bx lr

__gnu_thumb1_case_shi:
    bic lr, lr, #1
    push {r0, r1}
    add r1, lr, r0, lsl #1
    ldrsh r1, [r1]
    add lr, lr, r1, lsl #1
    pop {r0, r1}
    bx lr

__gnu_thumb1_case_uhi:
    bic lr, lr, #1
    push {r0, r1}
    add r1, lr, r0, lsl #1
    ldrh r1, [r1]
    add lr, lr, r1, lsl #1
    pop {r0, r1}
    bx lr

__gnu_thumb1_case_si:
    bic lr, lr, #1
    push {r0, r1}
    add r1, lr, #3
    bic r1, r1, #3
    ldr r0, [r1, r0, lsl #2]
    add lr, r1, r0
    pop {r0, r1}
    bx lr

__clzsi2:
    clz r0, r0
    bx lr

__clzdi2:
    cmp r1, #0
    clzne r0, r1
    clzeq r0, r0
    addeq r0, r0, #32
    bx lr

__ctzsi2:
    rbit r0, r0
    clz r0, r0
    bx lr

__ctzdi2:
    cmp r0, #0
    rbitne r0, r0
    clzne r0, r0
    rbiteq r0, r1
    clzeq r0, r0
    addeq r0, r0, #32
    bx lr

__ffssi2:
    rbit r1, r0
    cmp r0, #0
    clzne r0, r1
    addne r0, r0, #1
    bx lr

__ffsdi2:
    orrs r2, r0, r1
    bxeq lr
    cmp r0, #0
    rbitne r0, r0
    rbiteq r0, r1
    clz r0, r0
    addne r0, r0, #1
    addeq r0, r0, #33
    bx lr

__bswapsi2:
    rev r0, r0
    bx lr

__bswapdi2:
    rev r2, r1
    rev r1, r0
    mov r0, r2
    bx lr

__popcountdi2:
    push {r4, lr}
    mov r4, r1
    bl __popcountsi2
    mov r3, r0
    mov r0, r4
    mov r4, r3
    bl __popcountsi2
    add r0, r0, r4
    pop {r4, pc}

__popcountsi2:
    ldr r2, =0x55555555
    and r1, r2, r0, lsr #1
    sub r0, r0, r1
    ldr r2, =0x33333333
    and r1, r2, r0, lsr #2
    and r0, r0, r2
    add r0, r0, r1
    add r0, r0, r0, lsr #4
    ldr r2, =0x0f0f0f0f
    and r0, r0, r2
    ldr r2, =0x01010101
    mul r0, r0, r2
    lsr r0, r0, #24
    bx lr

__paritydi2:
    eor r0, r0, r1
    b __paritysi2

__paritysi2:
    eor r0, r0, r0, lsr #16
    eor r0, r0, r0, lsr #8
    eor r0, r0, r0, lsr #4
    eor r0, r0, r0, lsr #2
    eor r0, r0, r0, lsr #1
    and r0, r0, #1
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

@ Floats for programs built without a float unit: values in r0-r3, as the run-time ABI says.

__aeabi_fadd:
    vmov s0, r0
    vmov s1, r1
    vadd.f32 s0, s0, s1
    vmov r0, s0
    bx lr

__aeabi_fsub:
    vmov s0, r0
    vmov s1, r1
    vsub.f32 s0, s0, s1
    vmov r0, s0
    bx lr

__aeabi_frsub:
    vmov s0, r0
    vmov s1, r1
    vsub.f32 s0, s1, s0
    vmov r0, s0
    bx lr

__aeabi_fmul:
    vmov s0, r0
    vmov s1, r1
    vmul.f32 s0, s0, s1
    vmov r0, s0
    bx lr

__aeabi_fdiv:
    vmov s0, r0
    vmov s1, r1
    vdiv.f32 s0, s0, s1
    vmov r0, s0
    bx lr

__aeabi_fcmpeq:
    vmov s0, r0
    vmov s1, r1
    vcmp.f32 s0, s1
    vmrs APSR_nzcv, fpscr
    mov r0, #0
    moveq r0, #1
    bx lr

__aeabi_fcmplt:
    vmov s0, r0
    vmov s1, r1
    vcmp.f32 s0, s1
    vmrs APSR_nzcv, fpscr
    mov r0, #0
    movmi r0, #1
    bx lr

__aeabi_fcmple:
    vmov s0, r0
    vmov s1, r1
    vcmp.f32 s0, s1
    vmrs APSR_nzcv, fpscr
    mov r0, #0
    movls r0, #1
    bx lr

__aeabi_fcmpge:
    vmov s0, r0
    vmov s1, r1
    vcmp.f32 s0, s1
    vmrs APSR_nzcv, fpscr
    mov r0, #0
    movge r0, #1
    bx lr

__aeabi_fcmpgt:
    vmov s0, r0
    vmov s1, r1
    vcmp.f32 s0, s1
    vmrs APSR_nzcv, fpscr
    mov r0, #0
    movgt r0, #1
    bx lr

__aeabi_fcmpun:
    vmov s0, r0
    vmov s1, r1
    vcmp.f32 s0, s1
    vmrs APSR_nzcv, fpscr
    mov r0, #0
    movvs r0, #1
    bx lr

__aeabi_cfcmpeq:
    vmov s0, r0
    vmov s1, r1
    vcmp.f32 s0, s1
    vmrs APSR_nzcv, fpscr
    bx lr

__aeabi_cfcmple:
    vmov s0, r0
    vmov s1, r1
    vcmp.f32 s0, s1
    vmrs APSR_nzcv, fpscr
    bx lr

__aeabi_cfrcmple:
    vmov s0, r0
    vmov s1, r1
    vcmp.f32 s1, s0
    vmrs APSR_nzcv, fpscr
    bx lr

__aeabi_f2iz:
    vmov s0, r0
    vcvt.s32.f32 s0, s0
    vmov r0, s0
    bx lr

__aeabi_f2uiz:
    vmov s0, r0
    vcvt.u32.f32 s0, s0
    vmov r0, s0
    bx lr

__aeabi_i2f:
    vmov s0, r0
    vcvt.f32.s32 s0, s0
    vmov r0, s0
    bx lr

__aeabi_ui2f:
    vmov s0, r0
    vcvt.f32.u32 s0, s0
    vmov r0, s0
    bx lr

__aeabi_l2f:
    __lasm_l2f
    bx lr

__aeabi_ul2f:
    __lasm_ul2f
    bx lr

__aeabi_f2lz:
    __lasm_f2lz
    bx lr

__aeabi_f2ulz:
    __lasm_f2ulz
    bx lr

__aeabi_dadd:
    vmov d0, r0, r1
    vmov d1, r2, r3
    vadd.f64 d0, d0, d1
    vmov r0, r1, d0
    bx lr

__aeabi_dsub:
    vmov d0, r0, r1
    vmov d1, r2, r3
    vsub.f64 d0, d0, d1
    vmov r0, r1, d0
    bx lr

__aeabi_drsub:
    vmov d0, r0, r1
    vmov d1, r2, r3
    vsub.f64 d0, d1, d0
    vmov r0, r1, d0
    bx lr

__aeabi_dmul:
    vmov d0, r0, r1
    vmov d1, r2, r3
    vmul.f64 d0, d0, d1
    vmov r0, r1, d0
    bx lr

__aeabi_ddiv:
    vmov d0, r0, r1
    vmov d1, r2, r3
    vdiv.f64 d0, d0, d1
    vmov r0, r1, d0
    bx lr

__aeabi_dcmpeq:
    vmov d0, r0, r1
    vmov d1, r2, r3
    vcmp.f64 d0, d1
    vmrs APSR_nzcv, fpscr
    mov r0, #0
    moveq r0, #1
    bx lr

__aeabi_dcmplt:
    vmov d0, r0, r1
    vmov d1, r2, r3
    vcmp.f64 d0, d1
    vmrs APSR_nzcv, fpscr
    mov r0, #0
    movmi r0, #1
    bx lr

__aeabi_dcmple:
    vmov d0, r0, r1
    vmov d1, r2, r3
    vcmp.f64 d0, d1
    vmrs APSR_nzcv, fpscr
    mov r0, #0
    movls r0, #1
    bx lr

__aeabi_dcmpge:
    vmov d0, r0, r1
    vmov d1, r2, r3
    vcmp.f64 d0, d1
    vmrs APSR_nzcv, fpscr
    mov r0, #0
    movge r0, #1
    bx lr

__aeabi_dcmpgt:
    vmov d0, r0, r1
    vmov d1, r2, r3
    vcmp.f64 d0, d1
    vmrs APSR_nzcv, fpscr
    mov r0, #0
    movgt r0, #1
    bx lr

__aeabi_dcmpun:
    vmov d0, r0, r1
    vmov d1, r2, r3
    vcmp.f64 d0, d1
    vmrs APSR_nzcv, fpscr
    mov r0, #0
    movvs r0, #1
    bx lr

__aeabi_cdcmpeq:
    vmov d0, r0, r1
    vmov d1, r2, r3
    vcmp.f64 d0, d1
    vmrs APSR_nzcv, fpscr
    bx lr

__aeabi_cdcmple:
    vmov d0, r0, r1
    vmov d1, r2, r3
    vcmp.f64 d0, d1
    vmrs APSR_nzcv, fpscr
    bx lr

__aeabi_cdrcmple:
    vmov d0, r0, r1
    vmov d1, r2, r3
    vcmp.f64 d1, d0
    vmrs APSR_nzcv, fpscr
    bx lr

__aeabi_d2iz:
    vmov d0, r0, r1
    vcvt.s32.f64 s0, d0
    vmov r0, s0
    bx lr

__aeabi_d2uiz:
    vmov d0, r0, r1
    vcvt.u32.f64 s0, d0
    vmov r0, s0
    bx lr

__aeabi_i2d:
    vmov s0, r0
    vcvt.f64.s32 d0, s0
    vmov r0, r1, d0
    bx lr

__aeabi_ui2d:
    vmov s0, r0
    vcvt.f64.u32 d0, s0
    vmov r0, r1, d0
    bx lr

__aeabi_l2d:
    __lasm_l2d
    bx lr

__aeabi_ul2d:
    __lasm_ul2d
    bx lr

__aeabi_d2lz:
    __lasm_d2lz
    bx lr

__aeabi_d2ulz:
    __lasm_d2ulz
    bx lr

__aeabi_f2d:
    vmov s0, r0
    vcvt.f64.f32 d0, s0
    vmov r0, r1, d0
    bx lr

__aeabi_d2f:
    vmov d0, r0, r1
    vcvt.f32.f64 s0, d0
    vmov r0, s0
    bx lr

__gnu_h2f_ieee:
    vmov s0, r0
    vcvtb.f32.f16 s0, s0
    vmov r0, s0
    bx lr

__aeabi_h2f:
    vmov s0, r0
    vcvtb.f32.f16 s0, s0
    vmov r0, s0
    bx lr

__gnu_f2h_ieee:
    vmov s0, r0
    vcvtb.f16.f32 s0, s0
    vmov.f16 r0, s0
    bx lr

__aeabi_f2h:
    vmov s0, r0
    vcvtb.f16.f32 s0, s0
    vmov.f16 r0, s0
    bx lr

__gnu_d2h_ieee:
    vmov d0, r0, r1
    vcvtb.f16.f64 s0, d0
    vmov.f16 r0, s0
    bx lr

__aeabi_d2h:
    vmov d0, r0, r1
    vcvtb.f16.f64 s0, d0
    vmov.f16 r0, s0
    bx lr

@ The alternative format has numbers up to 131008 where IEEE has infinities and NaNs.
__gnu_h2f_alternative:
    and r1, r0, #0x7C00
    cmp r1, #0x7C00
    bne __gnu_h2f_ieee
    and r1, r0, #0x8000
    bic r0, r0, #0x8000
    add r0, r0, #0x1C000
    lsl r0, r0, #13
    orr r0, r0, r1, lsl #16
    bx lr

__gnu_f2h_alternative:
    bic r1, r0, #0x80000000
    ldr r2, =0x47800000
    cmp r1, r2
    blo __gnu_f2h_ieee
    ldr r2, =0x7F800000
    cmp r1, r2
    bhs __half_none
    lsr r2, r1, #13
    lsl r3, r1, #19
    and r1, r2, #1
    orr r3, r3, r1
    b __half_alternative

__gnu_d2h_alternative:
    bic r2, r1, #0x80000000
    ldr r3, =0x40F00000
    cmp r2, r3
    blo __gnu_d2h_ieee
    ldr r3, =0x7FF00000
    cmp r2, r3
    movhs r0, r1
    bhs __half_none
    lsl r3, r2, #22
    lsr r2, r2, #10
    cmp r0, #0
    orrne r3, r3, #1
    and r0, r2, #1
    orr r3, r3, r0
    sub r2, r2, #0xE0000
    mov r0, r1
    b __half_alternative

@ libgcc gives a zero for infinities and NaNs.
__half_none:
    lsr r0, r0, #31
    lsl r0, r0, #15
    bx lr

@ r2 is the size with the f32 bias and 10 bits kept, r3 the bits dropped, r0 has the sign.
__half_alternative:
    cmp r3, #0x80000000
    addhi r2, r2, #1
    sub r2, r2, #0x1C000
    cmp r2, #0x8000
    movhs r2, #0x8000
    subhs r2, r2, #1
    lsr r0, r0, #31
    orr r0, r2, r0, lsl #15
    bx lr

@ The math functions, in s0/d0 and up; a `.soft` one takes and returns core registers.

sqrt:
    vsqrt.f64 d0, d0
    bx lr

sqrt.soft:
    vmov d0, r0, r1
    vsqrt.f64 d0, d0
    vmov r0, r1, d0
    bx lr

sqrtf:
    vsqrt.f32 s0, s0
    bx lr

sqrtf.soft:
    vmov s0, r0
    vsqrt.f32 s0, s0
    vmov r0, s0
    bx lr

fabs:
    vabs.f64 d0, d0
    bx lr

fabs.soft:
    vmov d0, r0, r1
    vabs.f64 d0, d0
    vmov r0, r1, d0
    bx lr

fabsf:
    vabs.f32 s0, s0
    bx lr

fabsf.soft:
    vmov s0, r0
    vabs.f32 s0, s0
    vmov r0, s0
    bx lr

floor:
    vrintm.f64 d0, d0
    bx lr

floor.soft:
    vmov d0, r0, r1
    vrintm.f64 d0, d0
    vmov r0, r1, d0
    bx lr

floorf:
    vrintm.f32 s0, s0
    bx lr

floorf.soft:
    vmov s0, r0
    vrintm.f32 s0, s0
    vmov r0, s0
    bx lr

ceil:
    vrintp.f64 d0, d0
    bx lr

ceil.soft:
    vmov d0, r0, r1
    vrintp.f64 d0, d0
    vmov r0, r1, d0
    bx lr

ceilf:
    vrintp.f32 s0, s0
    bx lr

ceilf.soft:
    vmov s0, r0
    vrintp.f32 s0, s0
    vmov r0, s0
    bx lr

trunc:
    vrintz.f64 d0, d0
    bx lr

trunc.soft:
    vmov d0, r0, r1
    vrintz.f64 d0, d0
    vmov r0, r1, d0
    bx lr

truncf:
    vrintz.f32 s0, s0
    bx lr

truncf.soft:
    vmov s0, r0
    vrintz.f32 s0, s0
    vmov r0, s0
    bx lr

round:
    vrinta.f64 d0, d0
    bx lr

round.soft:
    vmov d0, r0, r1
    vrinta.f64 d0, d0
    vmov r0, r1, d0
    bx lr

roundf:
    vrinta.f32 s0, s0
    bx lr

roundf.soft:
    vmov s0, r0
    vrinta.f32 s0, s0
    vmov r0, s0
    bx lr

rint:
    vrintx.f64 d0, d0
    bx lr

rint.soft:
    vmov d0, r0, r1
    vrintx.f64 d0, d0
    vmov r0, r1, d0
    bx lr

rintf:
    vrintx.f32 s0, s0
    bx lr

rintf.soft:
    vmov s0, r0
    vrintx.f32 s0, s0
    vmov r0, s0
    bx lr

nearbyint:
    vrintr.f64 d0, d0
    bx lr

nearbyint.soft:
    vmov d0, r0, r1
    vrintr.f64 d0, d0
    vmov r0, r1, d0
    bx lr

nearbyintf:
    vrintr.f32 s0, s0
    bx lr

nearbyintf.soft:
    vmov s0, r0
    vrintr.f32 s0, s0
    vmov r0, s0
    bx lr

fmin:
    vminnm.f64 d0, d0, d1
    bx lr

fmin.soft:
    vmov d0, r0, r1
    vmov d1, r2, r3
    vminnm.f64 d0, d0, d1
    vmov r0, r1, d0
    bx lr

fminf:
    vminnm.f32 s0, s0, s1
    bx lr

fminf.soft:
    vmov s0, r0
    vmov s1, r1
    vminnm.f32 s0, s0, s1
    vmov r0, s0
    bx lr

fmax:
    vmaxnm.f64 d0, d0, d1
    bx lr

fmax.soft:
    vmov d0, r0, r1
    vmov d1, r2, r3
    vmaxnm.f64 d0, d0, d1
    vmov r0, r1, d0
    bx lr

fmaxf:
    vmaxnm.f32 s0, s0, s1
    bx lr

fmaxf.soft:
    vmov s0, r0
    vmov s1, r1
    vmaxnm.f32 s0, s0, s1
    vmov r0, s0
    bx lr

fma:
    vfma.f64 d2, d0, d1
    vmov.f64 d0, d2
    bx lr

fma.soft:
    vmov d0, r0, r1
    vmov d1, r2, r3
    vldr d2, [sp]
    vfma.f64 d2, d0, d1
    vmov r0, r1, d2
    bx lr

fmaf:
    vfma.f32 s2, s0, s1
    vmov.f32 s0, s2
    bx lr

fmaf.soft:
    vmov s0, r0
    vmov s1, r1
    vmov s2, r2
    vfma.f32 s2, s0, s1
    vmov r0, s2
    bx lr

lround:
    vcvta.s32.f64 s0, d0
    vmov r0, s0
    bx lr

lround.soft:
    vmov d0, r0, r1
    vcvta.s32.f64 s0, d0
    vmov r0, s0
    bx lr

llround:
    vrinta.f64 d0, d0
    vmov r0, r1, d0
    __lasm_d2lz
    bx lr

llround.soft:
    vmov d0, r0, r1
    vrinta.f64 d0, d0
    vmov r0, r1, d0
    __lasm_d2lz
    bx lr

lroundf:
    vcvta.s32.f32 s0, s0
    vmov r0, s0
    bx lr

lroundf.soft:
    vmov s0, r0
    vcvta.s32.f32 s0, s0
    vmov r0, s0
    bx lr

llroundf:
    vrinta.f32 s0, s0
    vmov r0, s0
    __lasm_f2lz
    bx lr

llroundf.soft:
    vmov s0, r0
    vrinta.f32 s0, s0
    vmov r0, s0
    __lasm_f2lz
    bx lr

lrint:
    vcvtr.s32.f64 s0, d0
    vmov r0, s0
    bx lr

lrint.soft:
    vmov d0, r0, r1
    vcvtr.s32.f64 s0, d0
    vmov r0, s0
    bx lr

llrint:
    vrintx.f64 d0, d0
    vmov r0, r1, d0
    __lasm_d2lz
    bx lr

llrint.soft:
    vmov d0, r0, r1
    vrintx.f64 d0, d0
    vmov r0, r1, d0
    __lasm_d2lz
    bx lr

lrintf:
    vcvtr.s32.f32 s0, s0
    vmov r0, s0
    bx lr

lrintf.soft:
    vmov s0, r0
    vcvtr.s32.f32 s0, s0
    vmov r0, s0
    bx lr

llrintf:
    vrintx.f32 s0, s0
    vmov r0, s0
    __lasm_f2lz
    bx lr

llrintf.soft:
    vmov s0, r0
    vrintx.f32 s0, s0
    vmov r0, s0
    __lasm_f2lz
    bx lr

__tls_get_addr:
    mrc p15, 0, r1, c13, c0, 3
    add r0, r0, r1
    bx lr

__aeabi_read_tp:
    mrc p15, 0, r0, c13, c0, 3
    bx lr

setjmp:
    mov ip, r0
    stm ip!, {r4-r11}
    str sp, [ip], #4
    str lr, [ip], #4
    vstm ip, {d8-d15}
    mov r0, #0
    bx lr

@ glibc's macro calls this, and its buffer says whether it holds a signal mask.
_setjmp:
    mov r1, #0
    str r1, [r0, #256]
    b setjmp

__sigsetjmp:
    mov r2, lr
    mov r3, r0
    bl setjmp
    mov lr, r2
    str lr, [r3, #36]
    add r0, r3, #256
    b __lasm_keep_mask

sigsetjmp:
    b __sigsetjmp

longjmp:
    mov ip, r0
    ldm ip!, {r4-r11}
    ldr sp, [ip], #4
    ldr lr, [ip], #4
    vldm ip, {d8-d15}
    movs r0, r1
    moveq r0, #1
    bx lr

_longjmp:
    b longjmp

__longjmp_chk:
    b siglongjmp

@ These keep the registers of the function that throws, for `throw.c` to look through the stack from there.
_Unwind_RaiseException_throws:
    ldr ip, =__lasm_unwind_from
    b __lasm_enter

_Unwind_Resume_or_Rethrow_throws:
    ldr ip, =__lasm_unwind_from
    b __lasm_enter

_Unwind_Resume_throws:
    ldr ip, =__lasm_resume
    b __lasm_enter

__lasm_unwind_all_throws:
    ldr ip, =__lasm_unwind_all_from
    b __lasm_enter

_Unwind_Backtrace_throws:
    ldr ip, =__lasm_trace
    b __lasm_enter

__cxa_throw_throws:
    ldr ip, =__lasm_throw
    b __lasm_enter

__cxa_rethrow_throws:
    ldr ip, =__lasm_rethrow
    b __lasm_enter

_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE_throws:
    ldr ip, =__lasm_rethrow_exception
    b __lasm_enter

__cxa_end_cleanup_throws:
    ldr ip, =__lasm_end_cleanup
    b __lasm_enter

__lasm_enter:
    sub sp, sp, #328
    str lr, [sp, #320]
    add r3, sp, #16
    stm r3, {r4-r11}
    add r3, sp, #328
    str r3, [sp, #52]
    str lr, [sp, #56]
    add r3, sp, #128
    vstm r3, {d8-d15}
    mov r3, sp
    blx ip
    ldr lr, [sp, #320]
    add sp, sp, #328
    bx lr

__lasm_land:
    mov ip, r0
    add r3, ip, #128
    vldm r3, {d8-d15}
    ldr lr, [ip, #56]
    ldr r3, [ip, #52]
    mov sp, r3
    ldm ip!, {r0-r1}
    add ip, ip, #8
    ldm ip, {r4-r11}
    bx lr
