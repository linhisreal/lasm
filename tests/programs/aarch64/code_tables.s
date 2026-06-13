# exit: 0
// Reads machine code through addresses kept in tables, lists and structures.
.text
.global _start
_start:
    adrp x19, table
    add x19, x19, :lo12:table
    mov x20, #0
1:  add x9, x19, x20, lsl #4
    ldp x0, x1, [x9]
    bl sum
    bl show
    add x20, x20, #1
    cmp x20, #3
    b.ne 1b

    ldr x21, =head
    ldr x21, [x21]
2:  ldr x9, [x21, #8]
    ldr w0, [x9]
    bl show
    ldr x21, [x21]
    cbnz x21, 2b

    sub sp, sp, #32
    ldr q0, [x19, #16]
    str q0, [sp, #16]
    mov x0, sp
    adr x1, twice
    bl install
    ldr x9, [sp]
    ldr w0, [x9]
    bl show
    add x9, sp, #16
    ldr x9, [x9]
    ldr w0, [x9, #4]
    bl show
    add sp, sp, #32
    mov x0, #0
    mov x8, #93
    svc #0

install:
    str x1, [x0]
    ret

sum:
    mov w2, #0
1:  ldr w3, [x0], #4
    ror w2, w2, #27
    eor w2, w2, w3
    subs w1, w1, #1
    b.ne 1b
    mov w0, w2
    ret

twice:
    add w0, w0, w0
    ret
half:
    fmov s1, #0.5
    fmul s0, s0, s1
    ret
swap:
    rev64 v0.4s, v0.4s
    ret

// Writes x0 as hex.
show:
    ldr x1, =text
    mov x2, #17
    mov w3, #10
    strb w3, [x1, #16]
    mov x4, #15
2:  and w3, w0, #15
    lsr x0, x0, #4
    add w7, w3, #48
    add w9, w3, #87
    cmp w3, #10
    csel w3, w7, w9, lo
    strb w3, [x1, x4]
    subs x4, x4, #1
    b.pl 2b
    mov x0, #1
    mov x8, #64
    svc #0
    ret

.data
.p2align 4
text: .skip 17

.data
.balign 8
table:
    .quad twice, 2
    .quad half, 3
    .quad swap, 2
first:
    .quad second, half
second:
    .quad 0, swap
head:
    .quad first
