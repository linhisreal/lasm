# exit: 0
.text
.global _start
.type _start, %function
_start:
    mov x0, #0
    mov x1, #4096
    mov x2, #3
    mov x3, #0x22
    mov x4, #-1
    mov x5, #0
    mov x8, #222
    svc #0
    mov x19, x0
    mov x5, #7
    adrp x20, secret
    add x20, x20, :lo12:secret
    mul x2, x19, x5
    udiv x2, x2, x5
    str x20, [x2, #8]
    ldr x3, [x19, #8]
    ldr w0, [x3]
    bl show
    mul x3, x20, x5
    udiv x3, x3, x5
    ldr w0, [x3, #4]
    bl show
    str x20, [x19, #24]
    str xzr, [x19, #16]
    mul x2, x19, x5
    udiv x2, x2, x5
    ldr x3, [x2, #24]
    ldr w0, [x3]
    bl show
    add x9, x19, #64
    clz x10, x9
    mov x11, #64
    sub x11, x11, x10
    mov x2, #0
1:  lsl x2, x2, #1
    sub x11, x11, #1
    lsr x12, x9, x11
    tst x12, #1
    cinc x2, x2, ne
    cbnz x11, 1b
    str x20, [x19, #128]
    add x13, x19, #128
    str x13, [x2]
    ldr x3, [x19, #64]
    ldr x3, [x3]
    ldr w0, [x3]
    bl show
    mov x0, #0
    mov x8, #93
    svc #0
.type show, %function
show:
    adrp x1, line
    add x1, x1, :lo12:line
    mov x2, #7
5:  and w4, w0, #15
    add w4, w4, #97
    strb w4, [x1, x2]
    lsr w0, w0, #4
    subs x2, x2, #1
    b.pl 5b
    mov x0, #1
    mov x2, #9
    mov x8, #64
    svc #0
    ret
.type secret, %function
secret:
    eor w0, w1, w2
    ret
.data
line: .ascii "00000000\n"
