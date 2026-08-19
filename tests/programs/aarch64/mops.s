# exit: 0
    .arch armv9-a+mops
    .data
    .p2align 4
line: .ascii "0000000000000000\n"
area: .zero 512
    .text
    .global _start
_start:
    ldr x4, =area
    mov x5, #0
1:  eor w6, w5, w5, lsl #3
    strb w6, [x4, x5]
    add x5, x5, #1
    cmp x5, #256
    b.ne 1b
    ldr x9, =area
    add x20, x9, #0
    add x21, x9, #128
    mov x22, #0
    cpyp [x20]!, [x21]!, x22!
    cpym [x20]!, [x21]!, x22!
    cpye [x20]!, [x21]!, x22!
    ldr x9, =area
    sub x20, x20, x9
    sub x21, x21, x9
    orr x0, x20, x21, lsl #16
    orr x0, x0, x22, lsl #32
    bl show
    ldr x4, =area
    mov x5, #128
    mov x0, #0
2:  ldrb w6, [x4], #1
    ror x0, x0, #57
    add x0, x0, x6
    subs x5, x5, #1
    b.ne 2b
    bl show
    ldr x4, =area
    mov x5, #0
1:  eor w6, w5, w5, lsl #3
    strb w6, [x4, x5]
    add x5, x5, #1
    cmp x5, #256
    b.ne 1b
    ldr x9, =area
    add x20, x9, #0
    add x21, x9, #128
    mov x22, #0
    cpyfp [x20]!, [x21]!, x22!
    cpyfm [x20]!, [x21]!, x22!
    cpyfe [x20]!, [x21]!, x22!
    ldr x9, =area
    sub x20, x20, x9
    sub x21, x21, x9
    orr x0, x20, x21, lsl #16
    orr x0, x0, x22, lsl #32
    bl show
    ldr x4, =area
    mov x5, #128
    mov x0, #0
2:  ldrb w6, [x4], #1
    ror x0, x0, #57
    add x0, x0, x6
    subs x5, x5, #1
    b.ne 2b
    bl show
    ldr x4, =area
    mov x5, #0
1:  eor w6, w5, w5, lsl #3
    strb w6, [x4, x5]
    add x5, x5, #1
    cmp x5, #256
    b.ne 1b
    ldr x9, =area
    add x20, x9, #3
    add x21, x9, #130
    mov x22, #1
    cpyp [x20]!, [x21]!, x22!
    cpym [x20]!, [x21]!, x22!
    cpye [x20]!, [x21]!, x22!
    ldr x9, =area
    sub x20, x20, x9
    sub x21, x21, x9
    orr x0, x20, x21, lsl #16
    orr x0, x0, x22, lsl #32
    bl show
    ldr x4, =area
    mov x5, #128
    mov x0, #0
2:  ldrb w6, [x4], #1
    ror x0, x0, #57
    add x0, x0, x6
    subs x5, x5, #1
    b.ne 2b
    bl show
    ldr x4, =area
    mov x5, #0
1:  eor w6, w5, w5, lsl #3
    strb w6, [x4, x5]
    add x5, x5, #1
    cmp x5, #256
    b.ne 1b
    ldr x9, =area
    add x20, x9, #3
    add x21, x9, #130
    mov x22, #1
    cpyp [x20]!, [x21]!, x22!
    cpym [x20]!, [x21]!, x22!
    cpye [x20]!, [x21]!, x22!
    ldr x9, =area
    sub x20, x20, x9
    sub x21, x21, x9
    orr x0, x20, x21, lsl #16
    orr x0, x0, x22, lsl #32
    bl show
    ldr x4, =area
    mov x5, #128
    mov x0, #0
2:  ldrb w6, [x4], #1
    ror x0, x0, #57
    add x0, x0, x6
    subs x5, x5, #1
    b.ne 2b
    bl show
    ldr x4, =area
    mov x5, #0
1:  eor w6, w5, w5, lsl #3
    strb w6, [x4, x5]
    add x5, x5, #1
    cmp x5, #256
    b.ne 1b
    ldr x9, =area
    add x20, x9, #0
    add x21, x9, #64
    mov x22, #64
    cpyp [x20]!, [x21]!, x22!
    cpym [x20]!, [x21]!, x22!
    cpye [x20]!, [x21]!, x22!
    ldr x9, =area
    sub x20, x20, x9
    sub x21, x21, x9
    orr x0, x20, x21, lsl #16
    orr x0, x0, x22, lsl #32
    bl show
    ldr x4, =area
    mov x5, #128
    mov x0, #0
2:  ldrb w6, [x4], #1
    ror x0, x0, #57
    add x0, x0, x6
    subs x5, x5, #1
    b.ne 2b
    bl show
    ldr x4, =area
    mov x5, #0
1:  eor w6, w5, w5, lsl #3
    strb w6, [x4, x5]
    add x5, x5, #1
    cmp x5, #256
    b.ne 1b
    ldr x9, =area
    add x20, x9, #0
    add x21, x9, #64
    mov x22, #64
    cpyfpwt [x20]!, [x21]!, x22!
    cpyfmwt [x20]!, [x21]!, x22!
    cpyfewt [x20]!, [x21]!, x22!
    b 9f
    .ltorg
9:
    ldr x9, =area
    sub x20, x20, x9
    sub x21, x21, x9
    orr x0, x20, x21, lsl #16
    orr x0, x0, x22, lsl #32
    bl show
    ldr x4, =area
    mov x5, #128
    mov x0, #0
2:  ldrb w6, [x4], #1
    ror x0, x0, #57
    add x0, x0, x6
    subs x5, x5, #1
    b.ne 2b
    bl show
    ldr x4, =area
    mov x5, #0
1:  eor w6, w5, w5, lsl #3
    strb w6, [x4, x5]
    add x5, x5, #1
    cmp x5, #256
    b.ne 1b
    ldr x9, =area
    add x20, x9, #5
    add x21, x9, #70
    mov x22, #61
    cpyp [x20]!, [x21]!, x22!
    cpym [x20]!, [x21]!, x22!
    cpye [x20]!, [x21]!, x22!
    ldr x9, =area
    sub x20, x20, x9
    sub x21, x21, x9
    orr x0, x20, x21, lsl #16
    orr x0, x0, x22, lsl #32
    bl show
    ldr x4, =area
    mov x5, #128
    mov x0, #0
2:  ldrb w6, [x4], #1
    ror x0, x0, #57
    add x0, x0, x6
    subs x5, x5, #1
    b.ne 2b
    bl show
    ldr x4, =area
    mov x5, #0
1:  eor w6, w5, w5, lsl #3
    strb w6, [x4, x5]
    add x5, x5, #1
    cmp x5, #256
    b.ne 1b
    ldr x9, =area
    add x20, x9, #5
    add x21, x9, #70
    mov x22, #61
    cpypwn [x20]!, [x21]!, x22!
    cpymwn [x20]!, [x21]!, x22!
    cpyewn [x20]!, [x21]!, x22!
    ldr x9, =area
    sub x20, x20, x9
    sub x21, x21, x9
    orr x0, x20, x21, lsl #16
    orr x0, x0, x22, lsl #32
    bl show
    ldr x4, =area
    mov x5, #128
    mov x0, #0
2:  ldrb w6, [x4], #1
    ror x0, x0, #57
    add x0, x0, x6
    subs x5, x5, #1
    b.ne 2b
    bl show
    ldr x4, =area
    mov x5, #0
1:  eor w6, w5, w5, lsl #3
    strb w6, [x4, x5]
    add x5, x5, #1
    cmp x5, #256
    b.ne 1b
    ldr x9, =area
    add x20, x9, #8
    add x21, x9, #0
    mov x22, #40
    cpyp [x20]!, [x21]!, x22!
    cpym [x20]!, [x21]!, x22!
    cpye [x20]!, [x21]!, x22!
    ldr x9, =area
    sub x20, x20, x9
    sub x21, x21, x9
    orr x0, x20, x21, lsl #16
    orr x0, x0, x22, lsl #32
    bl show
    ldr x4, =area
    mov x5, #128
    mov x0, #0
2:  ldrb w6, [x4], #1
    ror x0, x0, #57
    add x0, x0, x6
    subs x5, x5, #1
    b.ne 2b
    bl show
    ldr x4, =area
    mov x5, #0
1:  eor w6, w5, w5, lsl #3
    strb w6, [x4, x5]
    add x5, x5, #1
    cmp x5, #256
    b.ne 1b
    ldr x9, =area
    add x20, x9, #8
    add x21, x9, #0
    mov x22, #40
    cpyprtn [x20]!, [x21]!, x22!
    cpymrtn [x20]!, [x21]!, x22!
    cpyertn [x20]!, [x21]!, x22!
    ldr x9, =area
    sub x20, x20, x9
    sub x21, x21, x9
    orr x0, x20, x21, lsl #16
    orr x0, x0, x22, lsl #32
    bl show
    ldr x4, =area
    mov x5, #128
    mov x0, #0
2:  ldrb w6, [x4], #1
    ror x0, x0, #57
    add x0, x0, x6
    subs x5, x5, #1
    b.ne 2b
    bl show
    ldr x4, =area
    mov x5, #0
1:  eor w6, w5, w5, lsl #3
    strb w6, [x4, x5]
    add x5, x5, #1
    cmp x5, #256
    b.ne 1b
    ldr x9, =area
    add x20, x9, #16
    add x21, x9, #3
    mov x22, #77
    cpyp [x20]!, [x21]!, x22!
    cpym [x20]!, [x21]!, x22!
    cpye [x20]!, [x21]!, x22!
    ldr x9, =area
    sub x20, x20, x9
    sub x21, x21, x9
    orr x0, x20, x21, lsl #16
    orr x0, x0, x22, lsl #32
    bl show
    ldr x4, =area
    mov x5, #128
    mov x0, #0
2:  ldrb w6, [x4], #1
    ror x0, x0, #57
    add x0, x0, x6
    subs x5, x5, #1
    b.ne 2b
    bl show
    ldr x4, =area
    mov x5, #0
1:  eor w6, w5, w5, lsl #3
    strb w6, [x4, x5]
    add x5, x5, #1
    cmp x5, #256
    b.ne 1b
    ldr x9, =area
    add x20, x9, #16
    add x21, x9, #3
    mov x22, #77
    cpyp [x20]!, [x21]!, x22!
    cpym [x20]!, [x21]!, x22!
    cpye [x20]!, [x21]!, x22!
    b 9f
    .ltorg
9:
    ldr x9, =area
    sub x20, x20, x9
    sub x21, x21, x9
    orr x0, x20, x21, lsl #16
    orr x0, x0, x22, lsl #32
    bl show
    ldr x4, =area
    mov x5, #128
    mov x0, #0
2:  ldrb w6, [x4], #1
    ror x0, x0, #57
    add x0, x0, x6
    subs x5, x5, #1
    b.ne 2b
    bl show
    ldr x4, =area
    mov x5, #0
1:  eor w6, w5, w5, lsl #3
    strb w6, [x4, x5]
    add x5, x5, #1
    cmp x5, #256
    b.ne 1b
    ldr x9, =area
    add x20, x9, #0
    add x21, x9, #9
    mov x22, #100
    cpyp [x20]!, [x21]!, x22!
    cpym [x20]!, [x21]!, x22!
    cpye [x20]!, [x21]!, x22!
    ldr x9, =area
    sub x20, x20, x9
    sub x21, x21, x9
    orr x0, x20, x21, lsl #16
    orr x0, x0, x22, lsl #32
    bl show
    ldr x4, =area
    mov x5, #128
    mov x0, #0
2:  ldrb w6, [x4], #1
    ror x0, x0, #57
    add x0, x0, x6
    subs x5, x5, #1
    b.ne 2b
    bl show
    ldr x4, =area
    mov x5, #0
1:  eor w6, w5, w5, lsl #3
    strb w6, [x4, x5]
    add x5, x5, #1
    cmp x5, #256
    b.ne 1b
    ldr x9, =area
    add x20, x9, #0
    add x21, x9, #9
    mov x22, #100
    cpyfp [x20]!, [x21]!, x22!
    cpyfm [x20]!, [x21]!, x22!
    cpyfe [x20]!, [x21]!, x22!
    ldr x9, =area
    sub x20, x20, x9
    sub x21, x21, x9
    orr x0, x20, x21, lsl #16
    orr x0, x0, x22, lsl #32
    bl show
    ldr x4, =area
    mov x5, #128
    mov x0, #0
2:  ldrb w6, [x4], #1
    ror x0, x0, #57
    add x0, x0, x6
    subs x5, x5, #1
    b.ne 2b
    bl show
    ldr x4, =area
    mov x5, #0
1:  eor w6, w5, w5, lsl #3
    strb w6, [x4, x5]
    add x5, x5, #1
    cmp x5, #256
    b.ne 1b
    ldr x9, =area
    add x20, x9, #1
    add x21, x9, #0
    mov x22, #17
    cpyp [x20]!, [x21]!, x22!
    cpym [x20]!, [x21]!, x22!
    cpye [x20]!, [x21]!, x22!
    ldr x9, =area
    sub x20, x20, x9
    sub x21, x21, x9
    orr x0, x20, x21, lsl #16
    orr x0, x0, x22, lsl #32
    bl show
    ldr x4, =area
    mov x5, #128
    mov x0, #0
2:  ldrb w6, [x4], #1
    ror x0, x0, #57
    add x0, x0, x6
    subs x5, x5, #1
    b.ne 2b
    bl show
    ldr x4, =area
    mov x5, #0
1:  eor w6, w5, w5, lsl #3
    strb w6, [x4, x5]
    add x5, x5, #1
    cmp x5, #256
    b.ne 1b
    ldr x9, =area
    add x20, x9, #1
    add x21, x9, #0
    mov x22, #17
    cpyp [x20]!, [x21]!, x22!
    cpym [x20]!, [x21]!, x22!
    cpye [x20]!, [x21]!, x22!
    ldr x9, =area
    sub x20, x20, x9
    sub x21, x21, x9
    orr x0, x20, x21, lsl #16
    orr x0, x0, x22, lsl #32
    bl show
    ldr x4, =area
    mov x5, #128
    mov x0, #0
2:  ldrb w6, [x4], #1
    ror x0, x0, #57
    add x0, x0, x6
    subs x5, x5, #1
    b.ne 2b
    bl show
    ldr x4, =area
    mov x5, #0
1:  eor w6, w5, w5, lsl #3
    strb w6, [x4, x5]
    add x5, x5, #1
    cmp x5, #256
    b.ne 1b
    ldr x9, =area
    add x20, x9, #64
    add x21, x9, #64
    mov x22, #33
    cpyp [x20]!, [x21]!, x22!
    cpym [x20]!, [x21]!, x22!
    cpye [x20]!, [x21]!, x22!
    ldr x9, =area
    sub x20, x20, x9
    sub x21, x21, x9
    orr x0, x20, x21, lsl #16
    orr x0, x0, x22, lsl #32
    bl show
    ldr x4, =area
    mov x5, #128
    mov x0, #0
2:  ldrb w6, [x4], #1
    ror x0, x0, #57
    add x0, x0, x6
    subs x5, x5, #1
    b.ne 2b
    bl show
    ldr x4, =area
    mov x5, #0
1:  eor w6, w5, w5, lsl #3
    strb w6, [x4, x5]
    add x5, x5, #1
    cmp x5, #256
    b.ne 1b
    ldr x9, =area
    add x20, x9, #64
    add x21, x9, #64
    mov x22, #33
    cpyfpwt [x20]!, [x21]!, x22!
    cpyfmwt [x20]!, [x21]!, x22!
    cpyfewt [x20]!, [x21]!, x22!
    b 9f
    .ltorg
9:
    ldr x9, =area
    sub x20, x20, x9
    sub x21, x21, x9
    orr x0, x20, x21, lsl #16
    orr x0, x0, x22, lsl #32
    bl show
    ldr x4, =area
    mov x5, #128
    mov x0, #0
2:  ldrb w6, [x4], #1
    ror x0, x0, #57
    add x0, x0, x6
    subs x5, x5, #1
    b.ne 2b
    bl show
    ldr x4, =area
    mov x5, #0
1:  eor w6, w5, w5, lsl #3
    strb w6, [x4, x5]
    add x5, x5, #1
    cmp x5, #256
    b.ne 1b
    ldr x9, =area
    add x20, x9, #0
    mov x21, x9
    mov x22, #0
    mov x23, #0x1a5
    setp [x20]!, x22!, x23
    setm [x20]!, x22!, x23
    sete [x20]!, x22!, x23
    ldr x9, =area
    sub x20, x20, x9
    sub x21, x21, x9
    orr x0, x20, x21, lsl #16
    orr x0, x0, x22, lsl #32
    bl show
    ldr x4, =area
    mov x5, #128
    mov x0, #0
2:  ldrb w6, [x4], #1
    ror x0, x0, #57
    add x0, x0, x6
    subs x5, x5, #1
    b.ne 2b
    bl show
    ldr x4, =area
    mov x5, #0
1:  eor w6, w5, w5, lsl #3
    strb w6, [x4, x5]
    add x5, x5, #1
    cmp x5, #256
    b.ne 1b
    ldr x9, =area
    add x20, x9, #1
    mov x21, x9
    mov x22, #1
    mov x23, #0x1a5
    setpt [x20]!, x22!, x23
    setmt [x20]!, x22!, x23
    setet [x20]!, x22!, x23
    ldr x9, =area
    sub x20, x20, x9
    sub x21, x21, x9
    orr x0, x20, x21, lsl #16
    orr x0, x0, x22, lsl #32
    bl show
    ldr x4, =area
    mov x5, #128
    mov x0, #0
2:  ldrb w6, [x4], #1
    ror x0, x0, #57
    add x0, x0, x6
    subs x5, x5, #1
    b.ne 2b
    bl show
    ldr x4, =area
    mov x5, #0
1:  eor w6, w5, w5, lsl #3
    strb w6, [x4, x5]
    add x5, x5, #1
    cmp x5, #256
    b.ne 1b
    ldr x9, =area
    add x20, x9, #3
    mov x21, x9
    mov x22, #30
    mov x23, #0x1a5
    setpn [x20]!, x22!, x23
    setmn [x20]!, x22!, x23
    seten [x20]!, x22!, x23
    ldr x9, =area
    sub x20, x20, x9
    sub x21, x21, x9
    orr x0, x20, x21, lsl #16
    orr x0, x0, x22, lsl #32
    bl show
    ldr x4, =area
    mov x5, #128
    mov x0, #0
2:  ldrb w6, [x4], #1
    ror x0, x0, #57
    add x0, x0, x6
    subs x5, x5, #1
    b.ne 2b
    bl show
    ldr x4, =area
    mov x5, #0
1:  eor w6, w5, w5, lsl #3
    strb w6, [x4, x5]
    add x5, x5, #1
    cmp x5, #256
    b.ne 1b
    ldr x9, =area
    add x20, x9, #0
    mov x21, x9
    mov x22, #64
    mov x23, #0x1a5
    setptn [x20]!, x22!, x23
    setmtn [x20]!, x22!, x23
    setetn [x20]!, x22!, x23
    ldr x9, =area
    sub x20, x20, x9
    sub x21, x21, x9
    orr x0, x20, x21, lsl #16
    orr x0, x0, x22, lsl #32
    bl show
    ldr x4, =area
    mov x5, #128
    mov x0, #0
2:  ldrb w6, [x4], #1
    ror x0, x0, #57
    add x0, x0, x6
    subs x5, x5, #1
    b.ne 2b
    bl show
    ldr x4, =area
    mov x5, #0
1:  eor w6, w5, w5, lsl #3
    strb w6, [x4, x5]
    add x5, x5, #1
    cmp x5, #256
    b.ne 1b
    ldr x9, =area
    add x20, x9, #7
    mov x21, x9
    mov x22, #100
    mov x23, #0x1a5
    setp [x20]!, x22!, xzr
    setm [x20]!, x22!, xzr
    sete [x20]!, x22!, xzr
    ldr x9, =area
    sub x20, x20, x9
    sub x21, x21, x9
    orr x0, x20, x21, lsl #16
    orr x0, x0, x22, lsl #32
    bl show
    ldr x4, =area
    mov x5, #128
    mov x0, #0
2:  ldrb w6, [x4], #1
    ror x0, x0, #57
    add x0, x0, x6
    subs x5, x5, #1
    b.ne 2b
    bl show
    mov x0, #0
    mov x8, #93
    svc #0

show:
    mov x10, #16
    ldr x11, =line
1:  sub x10, x10, #1
    and x12, x0, #15
    cmp x12, #10
    add x13, x12, #48
    add x14, x12, #87
    csel x12, x13, x14, lo
    strb w12, [x11, x10]
    lsr x0, x0, #4
    cbnz x10, 1b
    mov x0, #1
    mov x1, x11
    mov x2, #17
    mov x8, #64
    svc #0
    ret
