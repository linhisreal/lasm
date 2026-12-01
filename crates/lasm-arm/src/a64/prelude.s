memcpy:
    mov x3, x0
    cmp x2, #8
    b.lo 2f
1:
    ldr x4, [x1], #8
    str x4, [x3], #8
    sub x2, x2, #8
    cmp x2, #8
    b.hs 1b
2:
    cbz x2, 4f
3:
    ldrb w4, [x1], #1
    strb w4, [x3], #1
    subs x2, x2, #1
    b.ne 3b
4:
    ret

memmove:
    cmp x0, x1
    b.ls memcpy
    add x3, x0, x2
    add x1, x1, x2
    cmp x2, #8
    b.lo 2f
1:
    ldr x4, [x1, #-8]!
    str x4, [x3, #-8]!
    sub x2, x2, #8
    cmp x2, #8
    b.hs 1b
2:
    cbz x2, 4f
3:
    ldrb w4, [x1, #-1]!
    strb w4, [x3, #-1]!
    subs x2, x2, #1
    b.ne 3b
4:
    ret

memset:
    mov x3, x0
    and x1, x1, #255
    orr x1, x1, x1, lsl #8
    orr x1, x1, x1, lsl #16
    orr x1, x1, x1, lsl #32
    cmp x2, #8
    b.lo 2f
1:
    str x1, [x3], #8
    sub x2, x2, #8
    cmp x2, #8
    b.hs 1b
2:
    cbz x2, 4f
3:
    strb w1, [x3], #1
    subs x2, x2, #1
    b.ne 3b
4:
    ret

memcmp:
    cbz x2, 2f
1:
    ldrb w3, [x0], #1
    ldrb w4, [x1], #1
    subs w3, w3, w4
    b.ne 3f
    subs x2, x2, #1
    b.ne 1b
2:
    mov w0, #0
    ret
3:
    mov w0, w3
    ret

strlen:
    mov x1, x0
1:
    ldrb w2, [x1], #1
    cbnz w2, 1b
    sub x0, x1, x0
    sub x0, x0, #1
    ret

sqrt:
    fsqrt d0, d0
    ret

fabs:
    fabs d0, d0
    ret

fmin:
    fminnm d0, d0, d1
    ret

fmax:
    fmaxnm d0, d0, d1
    ret

floor:
    frintm d0, d0
    ret

ceil:
    frintp d0, d0
    ret

trunc:
    frintz d0, d0
    ret

rint:
    frintx d0, d0
    ret

lrint:
    frintx d0, d0
    fcvtzs x0, d0
    ret

fma:
    fmadd d0, d0, d1, d2
    ret

__stack_chk_fail:
    mov x0, #2
    adrp x1, .Llasm_smashed
    add x1, x1, :lo12:.Llasm_smashed
    mov x2, #24
    mov x8, #64
    svc #0
    mov x0, #134
    mov x8, #93
    svc #0
    .section .rodata
.Llasm_smashed:
    .ascii "stack smashing detected\n"
    .text

__clear_cache:
    ret

__stack_chk_guard:
    .xword 0x5c1e2f8e4b712d93


__tls_get_addr:
    mrs x1, tpidr_el0
    add x0, x0, x1
    ret

__arm_sme_state:
    mov x0, #3 << 62
    mrs x1, svcr
    bfi x0, x1, #0, #2
    mrs x1, tpidr2_el0
    ret

__arm_get_current_vg:
    cntd x0
    ret

__arm_tpidr2_save:
    mrs x14, tpidr2_el0
    cbz x14, 2f
    ldrh w15, [x14, #10]
    ldr w16, [x14, #12]
    orr w15, w15, w16
    cbnz w15, abort
    ldr x16, [x14]
    cbz x16, 2f
    ldrh w17, [x14, #8]
    cbz w17, 2f
    mov w15, wzr
1:
    str za[w15, 0], [x16]
    addsvl x16, x16, #1
    add w15, w15, #1
    cmp w15, w17
    b.lo 1b
2:
    ret

__arm_tpidr2_restore:
    mrs x14, tpidr2_el0
    cbnz x14, abort
    ldrh w15, [x0, #10]
    ldr w16, [x0, #12]
    orr w15, w15, w16
    cbnz w15, abort
    ldr x16, [x0]
    cbz x16, 2f
    ldrh w17, [x0, #8]
    cbz w17, 2f
    mov w15, wzr
1:
    ldr za[w15, 0], [x16]
    addsvl x16, x16, #1
    add w15, w15, #1
    cmp w15, w17
    b.lo 1b
2:
    ret

__arm_za_disable:
    str x30, [sp, #-16]!
    bl __arm_tpidr2_save
    msr tpidr2_el0, xzr
    smstop za
    ldr x30, [sp], #16
    ret

setjmp:
    stp x19, x20, [x0]
    stp x21, x22, [x0, #16]
    stp x23, x24, [x0, #32]
    stp x25, x26, [x0, #48]
    stp x27, x28, [x0, #64]
    stp x29, x30, [x0, #80]
    mov x2, sp
    str x2, [x0, #96]
    stp d8, d9, [x0, #112]
    stp d10, d11, [x0, #128]
    stp d12, d13, [x0, #144]
    stp d14, d15, [x0, #160]
    mov w0, wzr
    ret

// glibc's macro calls this, and its buffer says whether it holds a signal mask.
_setjmp:
    str wzr, [x0, #176]
    b setjmp

__sigsetjmp:
    mov x9, x30
    mov x10, x0
    bl setjmp
    mov x30, x9
    str x30, [x10, #88]
    add x0, x10, #176
    b __lasm_keep_mask

sigsetjmp:
    b __sigsetjmp

longjmp:
    ldp x19, x20, [x0]
    ldp x21, x22, [x0, #16]
    ldp x23, x24, [x0, #32]
    ldp x25, x26, [x0, #48]
    ldp x27, x28, [x0, #64]
    ldp x29, x30, [x0, #80]
    ldr x2, [x0, #96]
    mov sp, x2
    ldp d8, d9, [x0, #112]
    ldp d10, d11, [x0, #128]
    ldp d12, d13, [x0, #144]
    ldp d14, d15, [x0, #160]
    cmp w1, #0
    csinc w0, w1, wzr, ne
    ret

_longjmp:
    b longjmp

__longjmp_chk:
    b siglongjmp

// These keep the registers of the function that throws, for `throw.c` to look through the stack from there.
_Unwind_RaiseException_throws:
    adrp x9, __lasm_unwind_from
    add x9, x9, :lo12:__lasm_unwind_from
    b __lasm_enter

_Unwind_Resume_or_Rethrow_throws:
    adrp x9, __lasm_unwind_from
    add x9, x9, :lo12:__lasm_unwind_from
    b __lasm_enter

_Unwind_Resume_throws:
    adrp x9, __lasm_resume
    add x9, x9, :lo12:__lasm_resume
    b __lasm_enter

__lasm_unwind_all_throws:
    adrp x9, __lasm_unwind_all_from
    add x9, x9, :lo12:__lasm_unwind_all_from
    b __lasm_enter

_Unwind_Backtrace_throws:
    adrp x9, __lasm_trace
    add x9, x9, :lo12:__lasm_trace
    b __lasm_enter

__cxa_throw_throws:
    adrp x9, __lasm_throw
    add x9, x9, :lo12:__lasm_throw
    b __lasm_enter

__cxa_rethrow_throws:
    adrp x9, __lasm_rethrow
    add x9, x9, :lo12:__lasm_rethrow
    b __lasm_enter

_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE_throws:
    adrp x9, __lasm_rethrow_exception
    add x9, x9, :lo12:__lasm_rethrow_exception
    b __lasm_enter

__lasm_enter:
    sub sp, sp, #528
    stp x19, x20, [sp, #152]
    stp x21, x22, [sp, #168]
    stp x23, x24, [sp, #184]
    stp x25, x26, [sp, #200]
    stp x27, x28, [sp, #216]
    stp x29, x30, [sp, #232]
    stp d8, d9, [sp, #320]
    stp d10, d11, [sp, #336]
    stp d12, d13, [sp, #352]
    stp d14, d15, [sp, #368]
    add x3, sp, #528
    str x3, [sp, #248]
    str x30, [sp, #512]
    mov x3, sp
    blr x9
    ldr x30, [sp, #512]
    add sp, sp, #528
    ret

__lasm_land:
    mov x9, x0
    ldp x19, x20, [x9, #152]
    ldp x21, x22, [x9, #168]
    ldp x23, x24, [x9, #184]
    ldp x25, x26, [x9, #200]
    ldp x27, x28, [x9, #216]
    ldp x29, x30, [x9, #232]
    ldp d8, d9, [x9, #320]
    ldp d10, d11, [x9, #336]
    ldp d12, d13, [x9, #352]
    ldp d14, d15, [x9, #368]
    ldp x0, x1, [x9]
    ldr x10, [x9, #248]
    mov sp, x10
    br x30
