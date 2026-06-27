# exit: 0
.text
.global _start
_start:
    mov x0, #0
    mov x1, #4096
    mov x2, #7
    mov x3, #0x22
    mov x4, #-1
    mov x5, #0
    mov x8, #222
    svc #0
    mov x20, x0
    adrp x1, code
    add x1, x1, :lo12:code
    ldp x2, x3, [x1]
    stp x2, x3, [x0]
    ldr x2, [x1, #16]
    str x2, [x0, #16]
    ic ivau, x0
    dsb ish
    isb
    blr x20
    bl show
    fmov d0, #1.0
    fmov d1, #3.0
    fdiv d2, d0, d1
    blr x20
    bl show
    movi d3, #0
    fdiv d4, d0, d3
    blr x20
    bl show
    fsub d5, d4, d4
    blr x20
    bl show
    add x9, x20, #8
    mov x0, #0xc00000
    blr x9
    fdiv d2, d0, d1
    fmov x0, d2
    bl show
    mov x0, #0
    mov x8, #93
    svc #0
show:
    stp x20, x30, [sp, #-16]!
    adrp x1, line
    add x1, x1, :lo12:line
    mov x2, #15
5:  and w4, w0, #15
    add w4, w4, #97
    strb w4, [x1, x2]
    lsr x0, x0, #4
    subs x2, x2, #1
    b.pl 5b
    mov x0, #1
    mov x2, #17
    mov x8, #64
    svc #0
    ldp x20, x30, [sp], #16
    ret
.data
line: .ascii "0000000000000000\n"
.balign 8
code: .word 0xd53b4420, 0xd65f03c0, 0xd51b4400, 0xd65f03c0, 0, 0
