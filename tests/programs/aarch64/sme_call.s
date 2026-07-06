# exit: 41
.arch armv9-a+sve2+sme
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
    mov x28, x0
    adr x1, work
    mov x2, #(end - work)
1:  ldr w3, [x1], #4
    str w3, [x0], #4
    subs x2, x2, #4
    b.ne 1b
    ic ivau, x28
    dsb ish
    isb
    fmov d9, #1.0
    blr x28
    fmov d8, #2.0
    mov x0, #1
    adr x1, msg
    mov x2, #3
    mov x8, #64
    svc #0
    fmov x9, d8
    add x10, x28, #8
    blr x10
    fmov x11, d9
    orr x0, x0, x9
    orr x0, x0, x11
    cmp x0, #0
    cset x0, eq
    add x0, x0, #40
    mov x8, #93
    svc #0
work:
    smstart
    ret
    mrs x0, svcr
    sub x0, x0, #2
    ret
end:
msg: .ascii "hi\n"
