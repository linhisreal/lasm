# exit: 0
.text
.global _start
_start:
    adrp x0, value
    add x0, x0, :lo12:value
    lsr x0, x0, #12
    lsl x0, x0, #12
    mov x1, #8192
    mov x2, #7
    mov x8, #226
    svc #0
    bl value
    bl show
    bl halves
    bl show
    adr x20, pool
    ldr x1, [x20, #8]
    add x1, x1, #0x110
    str x1, [x20, #8]
    bl value
    bl show
    mov w2, #0x4242
    str w2, [x20]
    ldr w0, =0x12345678
    bl show
    bl halves
    bl show
    mov x21, #3
2:  adr x20, pool
    ldr x0, =0x123456789abcdef0
    add x3, x0, x21
    str x3, [x20, #8]
    subs x21, x21, #1
    b.ne 2b
    bl show
    bl far
    bl show
    mov x0, #0
    mov x8, #93
    svc #0
value:
    ldr x0, =0x123456789abcdef0
    ret
halves:
    ldr w0, =0x12345678
    ldrsw x1, =0x87654321
    ldr d0, =0x123456789abcdef0
    ldr s1, =0x12345678
    fmov x2, d0
    fmov w3, s1
    add x0, x0, x1
    eor x0, x0, x2
    add x0, x0, x3, lsl #7
    ret
.balign 8
pool:
    .ltorg
show:
    stp x1, x30, [sp, #-16]!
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
    ldp x1, x30, [sp], #16
    ret
far:
    ldr x0, =line
    adrp x1, line
    add x1, x1, :lo12:line
    sub x0, x0, x1
    ret
.data
.balign 8
line: .ascii "0000000000000000\n"
