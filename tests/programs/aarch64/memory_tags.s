# exit: 0
.arch armv8.8-a+memtag+mops
.text
.global _start
_start:
    mov x0, #0
    mov x1, #4096
    mov x2, #0x23
    mov x3, #0x22
    mov x4, #-1
    mov x5, #0
    mov x8, #222
    svc #0
    mov x19, x0
    irg x1, x19
    ubfx x0, x1, #56, #4
    bl show
    addg x1, x19, #32, #5
    ubfx x0, x1, #56, #4
    bl show
    mov x0, #55
    ldr x1, =0x7fff3
    mov x2, #0
    mov x3, #0
    mov x4, #0
    mov x5, #0
    mov x8, #167
    svc #0
    bl show
    mov x0, #56
    mov x1, #0
    svc #0
    bl show
    addg x1, x19, #0, #1
    ubfx x0, x1, #56, #4
    bl show
    ubfx x0, x1, #0, #56
    sub x0, x0, x19
    bl show
    subg x2, x1, #0, #1
    ubfx x0, x2, #56, #4
    bl show
    ubfx x0, x2, #0, #56
    sub x0, x0, x19
    bl show
    addg x1, x19, #16, #15
    ubfx x0, x1, #56, #4
    bl show
    ubfx x0, x1, #0, #56
    sub x0, x0, x19
    bl show
    subg x2, x1, #16, #15
    ubfx x0, x2, #56, #4
    bl show
    ubfx x0, x2, #0, #56
    sub x0, x0, x19
    bl show
    addg x1, x19, #1008, #0
    ubfx x0, x1, #56, #4
    bl show
    ubfx x0, x1, #0, #56
    sub x0, x0, x19
    bl show
    subg x2, x1, #1008, #0
    ubfx x0, x2, #56, #4
    bl show
    ubfx x0, x2, #0, #56
    sub x0, x0, x19
    bl show
    addg x1, x19, #32, #7
    ubfx x0, x1, #56, #4
    bl show
    ubfx x0, x1, #0, #56
    sub x0, x0, x19
    bl show
    subg x2, x1, #32, #7
    ubfx x0, x2, #56, #4
    bl show
    ubfx x0, x2, #0, #56
    sub x0, x0, x19
    bl show
    mov x20, #200
1:  mov x2, #0x7ffe
    irg x1, x19, x2
    gmi x3, x1, xzr
    mov x4, #0x8001
    bics x4, x3, x4
    b.ne bad
    subs x20, x20, #1
    b.ne 1b
    irg x1, x19
    gmi x2, x1, x4
    irg x3, x19, x2
    ubfx x1, x1, #56, #4
    ubfx x3, x3, #56, #4
    cmp x1, x3
    b.eq bad
    mov x0, #0xabcd
    gmi x0, x0, x0
    bl show
    addg x21, x19, #0, #3
    addg x22, x19, #0, #9
    addg x23, x19, #64, #12
    gmi x0, x22, x21
    bic x0, x0, #0xfff000
    bic x0, x0, #0xffffff000000
    bl show
    ldr x0, =0x123456789abcdef0
    stg x21, [x19]
    ldg x0, [x19, #0]
    bl show
    mov x24, x23
    stg x24, [x24], #16
    st2g x22, [x24, #16]!
    stg x21, [x23, #-16]
    ubfx x0, x24, #0, #56
    sub x0, x0, x19
    bl show
    ubfx x0, x24, #56, #4
    bl show
    mov x0, #0x7777
    ldg x0, [x19, #0]
    ubfx x0, x0, #56, #4
    bl show
    mov x0, #0x7777
    ldg x0, [x19, #16]
    ubfx x0, x0, #56, #4
    bl show
    mov x0, #0x7777
    ldg x0, [x19, #32]
    ubfx x0, x0, #56, #4
    bl show
    mov x0, #0x7777
    ldg x0, [x19, #48]
    ubfx x0, x0, #56, #4
    bl show
    mov x0, #0x7777
    ldg x0, [x19, #64]
    ubfx x0, x0, #56, #4
    bl show
    mov x0, #0x7777
    ldg x0, [x19, #80]
    ubfx x0, x0, #56, #4
    bl show
    mov x0, #0x7777
    ldg x0, [x19, #96]
    ubfx x0, x0, #56, #4
    bl show
    mov x0, #0x7777
    ldg x0, [x19, #112]
    ubfx x0, x0, #56, #4
    bl show
    mov x0, #0x7777
    ldg x0, [x19, #128]
    ubfx x0, x0, #56, #4
    bl show
    mov x0, #0x7777
    ldg x0, [x19, #144]
    ubfx x0, x0, #56, #4
    bl show
    mov x0, #0x7777
    ldg x0, [x19, #160]
    ubfx x0, x0, #56, #4
    bl show
    mov x1, #-1
    stp x1, x1, [x21]
    ldp x0, x2, [x21]
    and x0, x0, x2
    bl show
    stzg x22, [x19]
    ldr x0, [x22]
    bl show
    ldrb w0, [x22, #15]
    bl show
    addg x1, x19, #256, #1
    st2g x1, [x1]
    mov x2, #0x5555
    stp x2, x2, [x1, #16]
    stz2g x23, [x1], #32
    addg x2, x19, #256, #12
    ldp x3, x4, [x2, #16]
    orr x0, x3, x4
    bl show
    ubfx x0, x1, #0, #56
    sub x0, x0, x19
    bl show
    addg x1, x19, #512, #6
    mov x2, #41
    mov x3, #42
    stgp x2, x3, [x1, #16]!
    ldp x4, x5, [x1]
    add x0, x4, x5, lsl #8
    bl show
    ubfx x0, x1, #0, #56
    sub x0, x0, x19
    bl show
    mov x0, #0x7777
    ldg x0, [x19, #528]
    ubfx x0, x0, #56, #4
    bl show
    mov x0, #0x7777
    ldg x0, [x19, #512]
    ubfx x0, x0, #56, #4
    bl show
    stgp x3, x2, [x1], #-32
    ubfx x0, x1, #0, #56
    sub x0, x0, x19
    bl show
    stgp x2, x2, [x1, #64]
    mov x0, #0x7777
    ldg x0, [x19, #560]
    ubfx x0, x0, #56, #4
    bl show
    subp x0, x21, x23
    bl show
    subp x0, x23, x21
    bl show
    subp x0, x21, x22
    bl show
    subp x0, x1, x19
    bl show
    subps x0, x21, x23
    mrs x25, nzcv
    bl show
    mov x0, x25
    bl show
    subps x0, x23, x21
    mrs x25, nzcv
    bl show
    mov x0, x25
    bl show
    subps x0, x21, x22
    mrs x25, nzcv
    bl show
    mov x0, x25
    bl show
    subps x0, x1, x19
    mrs x25, nzcv
    bl show
    mov x0, x25
    bl show
    cmpp x21, x22
    cset w0, eq
    bl show
    addg x1, x19, #1008, #7
    mov x2, x1
    mov x3, #8
2:  stg x2, [x2], #16
    subs x3, x3, #1
    b.ne 2b
    mov x4, #0x1234
    str x4, [x1]
    strb w4, [x1, #9]
    movi v0.16b, #3
    str q0, [x1, #24]
    ldr q1, [x1, #24]
    st1 {v0.16b, v1.16b}, [x1]
    ldadd x4, x5, [x1]
    ldxr x6, [x1]
    stxr w7, x6, [x1]
    mov x3, #40
    ldr x0, [x1, x3]
    bl show
    ldr x0, [x1]
    bl show
    mov x5, x1
    addg x6, x19, #1008, #7
    add x6, x6, #64
    mov x7, #30
    cpyfp [x6]!, [x5]!, x7!
    cpyfm [x6]!, [x5]!, x7!
    cpyfe [x6]!, [x5]!, x7!
    ldr x0, [x1, #72]
    bl show
    add x6, x19, #2048
    addg x6, x6, #0, #11
    mov x5, x6
    mov x7, #64
    mov x8, #0xab
    setgp [x6]!, x7!, x8
    setgm [x6]!, x7!, x8
    setge [x6]!, x7!, x8
    ldr x0, [x5, #56]
    bl show
    ubfx x0, x6, #0, #56
    sub x0, x0, x19
    bl show
    mov x0, #0x7777
    ldg x0, [x19, #2048]
    ubfx x0, x0, #56, #4
    bl show
    mov x0, #0x7777
    ldg x0, [x19, #2096]
    ubfx x0, x0, #56, #4
    bl show
    mov x0, #0x7777
    ldg x0, [x19, #2112]
    ubfx x0, x0, #56, #4
    bl show
    add x6, x19, #3072
    addg x6, x6, #0, #5
    add x5, x6, #70
    dc gzva, x5
    ldr x0, [x6, #120]
    bl show
    mov x0, #0x7777
    ldg x0, [x19, #3136]
    ubfx x0, x0, #56, #4
    bl show
    mov x0, #0x7777
    ldg x0, [x19, #3184]
    ubfx x0, x0, #56, #4
    bl show
    add x6, x19, #3584
    addg x5, x6, #128, #9
    dc gva, x5
    mov x0, #0x7777
    ldg x0, [x19, #3712]
    ubfx x0, x0, #56, #4
    bl show
    mov x0, #0x7777
    ldg x0, [x19, #3760]
    ubfx x0, x0, #56, #4
    bl show
    add x5, x19, #2688
    mov x0, #-1
    str x0, [x5, #40]
    dc zva, x5
    ldr x0, [x5, #40]
    bl show
    msr tco, #1
    mrs x0, tco
    bl show
    ldr x0, [x19, #2048]
    bl show
    msr tco, #0
    mrs x0, tco
    bl show
    mov x0, #0x2000000
    msr tco, x0
    ldrb w0, [x19, #2050]
    bl show
    msr tco, xzr
    adrp x1, plain
    add x1, x1, :lo12:plain
    addg x1, x1, #0, #4
    stg x1, [x1]
    ldg x0, [x1]
    ubfx x0, x0, #56, #4
    bl show
    ldr x0, [x1]
    bl show
    mov x0, #0
    mov x8, #93
    svc #0
bad:
    mov x0, #1
    mov x8, #93
    svc #0
show:
    stp x1, x2, [sp, #-48]!
    stp x4, x8, [sp, #16]
    mrs x9, tco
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
    ldp x4, x8, [sp, #16]
    ldp x1, x2, [sp], #48
    ret
.data
.balign 16
line: .ascii "0000000000000000\n"
.balign 16
plain: .xword 0x4242, 0
