# exit: 0
// Copies functions into memory and calls the copies.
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
    mov x19, x0

    mov x0, x19
    ldr x1, =work
    adr x2, work_end
    sub x2, x2, x1
    bl copy
    mov x0, #10
    blr x19
    bl show

    add x0, x19, #1024
    adr x1, twice
    mov x2, #8
    bl copy
    mov x0, #21
    add x9, x19, #1024
    blr x9
    bl show

    // The same place again, with other code.
    mov x0, x19
    adr x1, thrice
    mov x2, #8
    bl copy
    mov x0, #21
    blr x19
    bl show

    mov x0, #0
    mov x8, #93
    svc #0

copy:
    add x3, x0, x2
    mov x4, x0
1:  ldrb w5, [x1], #1
    strb w5, [x4], #1
    cmp x4, x3
    b.ne 1b
    ic ivau, x0
    isb
    ret

// Sums table[i] * scale for the first x0 numbers.
work:
    stp x29, x30, [sp, #-16]!
    mov x2, #0
    mov x5, x0
1:  sub x5, x5, #1
    and x0, x5, #3
    bl pick
    add x2, x2, x0
    cbnz x5, 1b
    mov x0, x2
    ldp x29, x30, [sp], #16
    ret
pick:
    adr x3, numbers
    ldrsw x0, [x3, x0, lsl #2]
    ldr x4, scale
    mul x0, x0, x4
    ret
    .balign 8
scale: .quad 100000000003
numbers: .word 3, -1, 40, 1000
work_end:

twice:
    add x0, x0, x0
    ret
thrice:
    add x0, x0, x0, lsl #1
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
