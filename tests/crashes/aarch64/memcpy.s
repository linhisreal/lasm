main:
    stp x29, x30, [sp, #-16]!
    mov x0, #0x200000
    adrp x1, src
    add x1, x1, :lo12:src
    mov x2, #8
    bl memcpy
    ldp x29, x30, [sp], #16
    mov w0, #0
    ret
    .data
src: .word 1, 2
