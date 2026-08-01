# exit: 1
// A copy of a function has its own address, and `n` in it is the copy's too.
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
    adr x20, where
    mov x21, #0
1:  ldr w1, [x20, x21, lsl #2]
    str w1, [x19, x21, lsl #2]
    add x21, x21, #1
    cmp x21, #(end - where) / 4
    b.ne 1b
    ic ivau, x19
    dsb ish
    isb
    blr x19
    sub x22, x0, x19        // 0
    blr x19
    add x22, x22, x1        // the copy's count, 2
    bl where
    sub x0, x0, x20
    add x22, x22, x0
    add x22, x22, x1        // 1 for the original's
    sub x0, x22, #2
    mov x8, #93
    svc #0
where:
    adr x0, where
    adr x2, n
    sub x3, x2, x0
    cmp x0, x19
    b.ne 2f
    ldr w1, [x2]
    add w1, w1, #1
    str w1, [x2]
    ret
2:  mov x1, #1
    ret
n:  .word 0
end:
