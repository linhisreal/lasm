# exit: 0
.arch armv8.5-a+pauth
.text
.global _start
_start:
    mov x21, sp
    adr x20, pointers
1:  ldr x19, [x20], #8
    cbz x19, 2f
    mov x0, x19
    mov x1, #1234
    pacia x0, x1
    mov x22, x0
    xpaci x0
    bl show
    mov x0, x22
    mov x1, #1234
    autia x0, x1
    bl show
    mov x0, x19
    pacia x0, sp
    mov w1, w0
    eor x1, x1, x0
    bfxil x1, x0, #0, #48
    ubfx x1, x1, #0, #48
    mov x22, x0
    mov x0, x1
    bl show
    mov x0, x22
    autia x0, sp
    bl show
    mov x0, x19
    paciza x0
    autiza x0
    bl show
    mov x0, x19
    pacia x0, x20
    mov x1, x19
    pacia x1, x20
    eor x0, x0, x1
    bl show
    mov x0, x19
    mov x1, #0
    pacia x0, x1
    autiza x0
    bl show
    mov x0, x19
    mov x1, #1234
    pacib x0, x1
    mov x22, x0
    xpaci x0
    bl show
    mov x0, x22
    mov x1, #1234
    autib x0, x1
    bl show
    mov x0, x19
    pacib x0, sp
    mov w1, w0
    eor x1, x1, x0
    bfxil x1, x0, #0, #48
    ubfx x1, x1, #0, #48
    mov x22, x0
    mov x0, x1
    bl show
    mov x0, x22
    autib x0, sp
    bl show
    mov x0, x19
    pacizb x0
    autizb x0
    bl show
    mov x0, x19
    pacib x0, x20
    mov x1, x19
    pacib x1, x20
    eor x0, x0, x1
    bl show
    mov x0, x19
    mov x1, #0
    pacib x0, x1
    autizb x0
    bl show
    mov x0, x19
    mov x1, #1234
    pacda x0, x1
    mov x22, x0
    xpacd x0
    bl show
    mov x0, x22
    mov x1, #1234
    autda x0, x1
    bl show
    mov x0, x19
    pacda x0, sp
    mov w1, w0
    eor x1, x1, x0
    bfxil x1, x0, #0, #48
    ubfx x1, x1, #0, #48
    mov x22, x0
    mov x0, x1
    bl show
    mov x0, x22
    autda x0, sp
    bl show
    mov x0, x19
    pacdza x0
    autdza x0
    bl show
    mov x0, x19
    pacda x0, x20
    mov x1, x19
    pacda x1, x20
    eor x0, x0, x1
    bl show
    mov x0, x19
    mov x1, #0
    pacda x0, x1
    autdza x0
    bl show
    mov x0, x19
    mov x1, #1234
    pacdb x0, x1
    mov x22, x0
    xpacd x0
    bl show
    mov x0, x22
    mov x1, #1234
    autdb x0, x1
    bl show
    mov x0, x19
    pacdb x0, sp
    mov w1, w0
    eor x1, x1, x0
    bfxil x1, x0, #0, #48
    ubfx x1, x1, #0, #48
    mov x22, x0
    mov x0, x1
    bl show
    mov x0, x22
    autdb x0, sp
    bl show
    mov x0, x19
    pacdzb x0
    autdzb x0
    bl show
    mov x0, x19
    pacdb x0, x20
    mov x1, x19
    pacdb x1, x20
    eor x0, x0, x1
    bl show
    mov x0, x19
    mov x1, #0
    pacdb x0, x1
    autdzb x0
    bl show
    mov x30, x19
    paciasp
    autiasp
    mov x0, x30
    bl show
    mov x30, x19
    pacibsp
    autibsp
    mov x0, x30
    bl show
    mov x30, x19
    paciaz
    autiaz
    mov x0, x30
    bl show
    mov x30, x19
    pacibz
    autibz
    mov x0, x30
    bl show
    mov x30, x19
    hint #25
    hint #29
    mov x0, x30
    bl show
    mov x30, x19
    paciasp
    xpaclri
    mov x0, x30
    bl show
    mov x30, x19
    hint #27
    hint #7
    mov x0, x30
    bl show
    mov x17, x19
    mov x16, #77
    pacia1716
    mov x0, x17
    mov x22, x17
    autia x0, x16
    bl show
    mov x17, x22
    mov x16, #77
    autia1716
    mov x0, x17
    bl show
    mov x17, x19
    mov x16, #77
    pacib1716
    mov x0, x17
    mov x22, x17
    autib x0, x16
    bl show
    mov x17, x22
    mov x16, #77
    autib1716
    mov x0, x17
    bl show
    pacga x0, x19, x20
    pacga x1, x19, x20
    pacga x2, x20, x19
    cmp x0, x1
    cset w3, eq
    cmp x0, x2
    cset w4, ne
    mov w5, w0
    orr x0, x3, x4, lsl #1
    orr x0, x0, x5, lsl #2
    bl show
    b 1b
2:
    adr x9, leaf
    mov x0, #1
    paciza x9
    blraaz x9
    bl show
    adr x9, leaf
    pacizb x9
    blrabz x9
    bl show
    adr x9, leaf
    mov x10, #5
    pacia x9, x10
    blraa x9, x10
    bl show
    adr x9, leaf
    pacib x9, sp
    blrab x9, sp
    bl show
    adr x9, 3f
    paciza x9
    braaz x9
    mov x0, #0
3:  bl show
    adr x9, 4f
    pacib x9, x10
    brab x9, x10
    mov x0, #0
4:  bl show
    adr x11, words
    pacdza x11
    ldraa x0, [x11]
    bl show
    adr x11, words
    pacdza x11
    ldraa x0, [x11, #8]!
    bl show
    mov x0, x11
    adr x1, words
    sub x0, x0, x1
    bl show
    adr x11, words+16
    pacdzb x11
    ldrab x0, [x11, #-8]
    bl show
    mov x0, sp
    sub x0, x0, x21
    bl show
    mov x0, #0
    mov x8, #93
    svc #0
leaf:
    paciasp
    stp x29, x30, [sp, #-16]!
    add x0, x0, #3
    bl other
    ldp x29, x30, [sp], #16
    retaa
other:
    pacibsp
    add x0, x0, #4
    retab
show:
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
    ret
.balign 8
pointers: .xword 0x1234, 0x7fffffff1000, 0xffff800000001000, -1, 0x40, 0
words: .xword 11, 22, 33
.data
line: .ascii "0000000000000000\n"
