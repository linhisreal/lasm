# exit: 0
# Reads its own instructions; code.out comes from qemu-aarch64.
    .text
    .global main
main:
    stp x29, x30, [sp, #-16]!
    adr x0, sample
    adr x1, sample_end
    bl sum
    bl show
    adrp x1, sample
    add x1, x1, :lo12:sample
    ldr w0, [x1]
    bl show
    ldr x2, =sample
    ldrb w0, [x2, #7]
    bl show
    ldr w0, sample+8
    bl show
    adrp x1, sample
    ldr w0, [x1, :lo12:sample]
    bl show
    ldr x0, =copy
    adr x1, sample
    mov x2, #16
    bl memcpy
    ldr x0, =copy
    add x1, x0, #16
    bl sum
    bl show
    str x30, [sp, #-32]!
    adr x3, sample
    str x3, [sp, #16]
    mov x4, #0
1:
    ldr x3, [sp, #16]
    ldr w0, [x3, x4, lsl #2]
    bl show
    add x4, x4, #1
    cmp x4, #6
    b.lt 1b
    add sp, sp, #32
    mov w0, #0
    ldp x29, x30, [sp], #16
    ret

// Mixes the words from x0 up to x1 into w0.
sum:
    mov w2, #0
1:
    cmp x0, x1
    b.hs 2f
    ldr w3, [x0], #4
    ror w2, w2, #27
    eor w2, w2, w3
    b 1b
2:
    mov w0, w2
    ret

sample:
    add x0, x1, x2, lsl #3
    ldr x5, [x6, #24]
    cbz w1, sample
    mov w4, #0x12340000
    and x1, x2, #0xff00ff00ff00ff00
    bl sample
    ldr x9, =0x1122334455667788
    b.ne sample_end
    ret
    .balign 16
sample_end:
    ret

// Prints w0 as eight hex digits and keeps x4.
show:
    adrp x9, line
    add x9, x9, :lo12:line
    mov x10, #0
1:
    ror w0, w0, #28
    and w11, w0, #15
    add w12, w11, #'0'
    cmp w11, #9
    add w13, w11, #'a' - 10
    csel w12, w13, w12, hi
    strb w12, [x9, x10]
    add x10, x10, #1
    cmp x10, #8
    b.ne 1b
    mov x0, #1
    mov x1, x9
    mov x2, #9
    mov x8, #64
    svc #0
    ret

    .data
line: .ascii "00000000\n"
    .bss
    .balign 8
copy: .skip 16
