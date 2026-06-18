# exit: 0
.arch armv8.8-a+mops
.text
.global _start
_start:
    adr x1, work
    adrp x0, buf
    add x0, x0, :lo12:buf
    mov x19, x0
    mov x2, #12
    cpyfp [x0]!, [x1]!, x2!
    cpyfm [x0]!, [x1]!, x2!
    cpyfe [x0]!, [x1]!, x2!
    mov x0, x19
    mov x3, #0
1:  ldrb w4, [x0], #1
    ror w3, w3, #27
    eor w3, w3, w4
    sub x5, x0, x19
    cmp x5, #12
    b.lo 1b
    adrp x1, line
    add x1, x1, :lo12:line
    mov x2, #7
2:  and w4, w3, #15
    add w4, w4, #97
    strb w4, [x1, x2]
    lsr w3, w3, #4
    subs x2, x2, #1
    b.pl 2b
    mov x0, #1
    mov x2, #9
    mov x8, #64
    svc #0
    mov x0, #0
    mov x8, #93
    svc #0
work:
    add w0, w0, #7
    mul w0, w0, w0
    ret
.data
line: .ascii "00000000\n"
.bss
.balign 16
buf: .skip 16
