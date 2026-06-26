# exit: 0
.arch armv8.8-a+memtag+mops
.text
.global _start
_start:
    mov x0, #55
    ldr x1, =0x7fff3
    mov x2, #0
    mov x3, #0
    mov x4, #0
    mov x5, #0
    mov x8, #167
    svc #0
    mov x0, #0
    mov x1, #4096
    mov x2, #0x23
    mov x3, #0x22
    mov x4, #-1
    mov x8, #222
    svc #0
    mov x19, x0
    mov x0, #0
    mov x1, #4096
    mov x2, #3
    mov x3, #0x22
    mov x8, #222
    svc #0
    mov x20, x0
    adr x1, work
    mov x2, #(end - work)
1:  ldr w3, [x1], #4
    str w3, [x0], #4
    subs x2, x2, #4
    b.ne 1b
    mov x0, x20
    mov x1, #4096
    mov x2, #5
    mov x8, #226
    svc #0
    ic ivau, x20
    dsb ish
    isb
    mov x0, x19
    blr x20
    mov x4, x0
    adrp x1, line
    add x1, x1, :lo12:line
    mov x2, #15
2:  and w3, w4, #15
    add w3, w3, #97
    strb w3, [x1, x2]
    lsr x4, x4, #4
    subs x2, x2, #1
    b.pl 2b
    mov x0, #1
    mov x2, #17
    mov x8, #64
    svc #0
    mov x0, #0
    mov x8, #93
    svc #0
work:
    addg x1, x0, #0, #3
    addg x2, x0, #32, #9
    st2g x1, [x1]
    stzg x2, [x2], #16
    stgp x1, x2, [x2]
    sub x2, x2, #16
    prfm pldl1keep, [x1]
    mov x3, #0x1234
    str x3, [x1, #24]
    str x3, [x2, #8]!
    ldp x4, x5, [x2, #-8]
    ldg x6, [x0, #48]
    ubfx x6, x6, #56, #4
    gmi x7, x1, x6
    irg x8, x0, x7
    gmi x8, x8, x7
    cmp x8, x7
    cset x8, ne
    subps x9, x2, x1
    adc x9, x9, x6
    mov x10, x1
    mov x11, #32
    mov x12, #0x5a
    setgp [x10]!, x11!, x12
    setgm [x10]!, x11!, x12
    setge [x10]!, x11!, x12
    ldrb w10, [x1, #31]
    msr tco, #1
    ldrb w11, [x0]
    mrs x12, tco
    msr tco, #0
    ldr x13, [x1, #8]
    add x0, x4, x5
    add x0, x0, x7, lsl #20
    add x0, x0, x8, lsl #32
    add x0, x0, x9, lsl #36
    add x0, x0, x10, lsl #44
    eor x0, x0, x11
    eor x0, x0, x12, lsl #28
    add x0, x0, x13
    ret
end:
.data
line: .ascii "0000000000000000\n"
