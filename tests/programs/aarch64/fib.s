// fib(90) needs all 64 bits, and printing it divides by 10 with umulh.
    .bss
buf: .zero 24

    .text
main:
    stp x29, x30, [sp, #-16]!
    mov x29, sp
    mov w0, #90
    bl fib
    bl print_u64
    mov w0, #0
    ldp x29, x30, [sp], #16
    ret

fib:
    mov x1, #0
    mov x2, #1
1:
    cbz w0, 2f
    add x3, x1, x2
    mov x1, x2
    mov x2, x3
    sub w0, w0, #1
    b 1b
2:
    mov x0, x1
    ret

// Digits are written backwards from the end of buf, newline last.
print_u64:
    adrp x1, buf
    add x1, x1, :lo12:buf
    add x1, x1, #23
    mov w2, #10
    strb w2, [x1]
    mov x3, #1
    ldr x4, =0xCCCCCCCCCCCCCCCD
1:
    umulh x5, x0, x4
    lsr x5, x5, #3
    msub x6, x5, x2, x0
    add w6, w6, #'0'
    strb w6, [x1, #-1]!
    add x3, x3, #1
    mov x0, x5
    cbnz x0, 1b
    mov x2, x3
    mov x0, #1
    mov x8, #64
    svc #0
    ret
