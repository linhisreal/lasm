// lasm's AArch64 prelude: what a program calls and doesn't define is linked from here.
// Copies and fills move 8 bytes a turn, then finish byte by byte.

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
    ret
