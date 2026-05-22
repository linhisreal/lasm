    .data
digits: .zero 24
    .text
main:
    stp x29, x30, [sp, #-16]!
    mov w0, #10
    bl fib
    bl print_u32
    ldp x29, x30, [sp], #16
    ret
fib:
    cmp w0, #2
    b.lt 1f
    stp x29, x30, [sp, #-32]!
    str x19, [sp, #16]
    mov w19, w0
    sub w0, w0, #1
    bl fib
    mov w1, w0
    sub w0, w19, #2
    str w1, [sp, #24]
    bl fib
    ldr w1, [sp, #24]
    add w0, w0, w1
    ldr x19, [sp, #16]
    ldp x29, x30, [sp], #32
1:
    ret
print_u32:
    adrp x1, digits
    add x1, x1, :lo12:digits
    mov x2, #0x200000
    add x1, x1, x2
    strb w0, [x1, #23]
    ret
