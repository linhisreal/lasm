# exit: 0
# vector-bits: 2048
// Changes both vector lengths with `prctl`, and prints what the same code gives at each.
.arch armv9.4-a+sve2p1+sme2p1
.text
.global _start
_start:
    ldr x10, =data
    mov w11, #0x2345
    mov w12, #0x660d
    movk w12, #0x19, lsl #16
    mov x13, #300
1:  madd w11, w11, w12, w12
    str w11, [x10], #4
    subs x13, x13, #1
    b.ne 1b
    ldr x19, =lengths
1:  ldp x20, x21, [x19], #16
    cbz x20, 2f
    mov x1, x20
    mov x0, #50
    bl set
    mov x1, x21
    mov x0, #63
    bl set
    bl normal
    bl streaming
    bl newline
    b 1b
2:  bl kept
    bl newline
    mov x0, #0
    mov x8, #93
    svc #0

set:
    mov x2, #0
    mov x3, #0
    mov x4, #0
    mov x8, #167
    svc #0
    b print

// The first 128 bits of a vector stay when the length changes, and the rest of one that NEON writes
// is zero.
kept:
    mov x28, x30
    index z0.b, #1, #1
    mov x1, #64
    mov x0, #50
    bl set
    umov x0, v0.d[1]
    bl print
    mov x1, #256
    mov x0, #50
    bl set
    umov x0, v0.d[0]
    bl print
    mov z1.b, #-1
    add v1.16b, v1.16b, v1.16b
    ptrue p0.b
    uaddv d2, p0, z1.b
    fmov x0, d2
    bl print
    mov z1.b, #1
    fmov s1, #1.0
    uaddv d2, p0, z1.b
    fmov x0, d2
    bl print
    // `za` is off after its length changes, and on after a call that changes nothing.
    smstart za
    mov x1, #64
    mov x0, #63
    bl set
    mrs x0, svcr
    bl print
    smstart
    mov x1, #64
    mov x0, #63
    bl set
    mrs x0, svcr
    bl print
    // The streaming vectors are now four quadwords long, as `zip` of four needs.
    smstart sm
    ptrue p0.b
    index z0.s, #0, #1
    index z1.s, #-3, #5
    index z2.s, #7, #11
    index z3.s, #9, #-13
    zip {z4.q-z7.q}, {z0.q-z3.q}
    uzp {z8.q-z11.q}, {z0.q-z3.q}
    ldr x11, =out
    st1w {z4.s}, p0, [x11]
    st1w {z7.s}, p0, [x11, #1, mul vl]
    st1w {z9.s}, p0, [x11, #2, mul vl]
    st1w {z10.s}, p0, [x11, #3, mul vl]
    bl sum
    smstop
    ret x28

normal:
    mov x28, x30
    cntb x0
    bl print
    rdvl x0, #-1
    bl print
    rdsvl x0, #1
    bl print
    ldr x10, =data
    ldr x11, =out
    // A loop that a predicate ends, over 300 words.
    mov x12, #0
    mov x13, #300
    whilelo p1.s, x12, x13
1:  ld1w {z1.s}, p1/z, [x10, x12, lsl #2]
    mul z2.s, p1/m, z2.s, z1.s
    movprfx z2, z1
    mla z2.s, p1/m, z1.s, z1.s
    st1w {z2.s}, p1, [x11, x12, lsl #2]
    incw x12
    whilelo p1.s, x12, x13
    b.mi 1b
    mov x0, x12
    bl print
    bl sum
    ptrue p0.b
    ptrue p2.h, vl32
    index z3.b, #3, #7
    rev z4.b, z3.b
    zip1 z5.b, z3.b, z4.b
    cmphi p3.b, p0/z, z5.b, z3.b
    cntp x0, p0, p3.b
    bl print
    cntp x0, p0, p2.h
    bl print
    brkb p4.b, p0/z, p3.b
    incp x0, p4.b
    bl print
    compact z6.s, p2, z5.s
    eorv b6, p0, z6.b
    umov w0, v6.b[0]
    bl print
    setffr
    ldnf1b {z7.b}, p0/z, [x10]
    rdffrs p5.b, p0/z
    cset x0, cs
    uqincp x0, p5.b
    bl print
    lastb w0, p3, z5.b
    bl print
    ret x28

streaming:
    mov x28, x30
    smstart
    cntb x0
    ldr x10, =data
    ldr x11, =out
    ptrue p0.b
    ld1w {z0.s}, p0/z, [x10]
    ld1w {z1.s}, p0/z, [x10, #1, mul vl]
    zero {za}
    smopa za1.s, p0/m, p0/m, z0.b, z1.b
    umopa za1.s, p0/m, p0/m, z1.b, z0.b
    mov w12, #0
    cntw x13
1:  st1w {za1v.s[w12, 0]}, p0, [x11]
    addvl x11, x11, #1
    add w12, w12, #1
    cmp w12, w13
    b.ne 1b
    // The call in `print` ends streaming mode and leaves `za` as it is.
    bl print
    mrs x0, svcr
    bl print
    cntb x0
    bl print
    bl sum
    smstart sm
    mov z2.s, #0
    mov w12, #1
    ptrue p0.b
    mova z2.s, p0/m, za1h.s[w12, 1]
    uaddv d2, p0, z2.s
    fmov x0, d2
    smstop
    bl print
    ret x28

// Prints a checksum of `out`, then clears it.
sum:
    mov x26, x30
    ldr x10, =out
    mov x11, #8192
    mov w0, #0
1:  ldr x12, [x10]
    str xzr, [x10], #8
    crc32x w0, w0, x12
    subs x11, x11, #1
    b.ne 1b
    mov x30, x26

print:
    ldr x1, =line
    mov x2, #0
    mov x4, #60
1:  lsr x3, x0, x4
    and x3, x3, #15
    cmp x3, #10
    add x5, x3, #48
    add x3, x3, #87
    csel x3, x5, x3, lt
    lsr x5, x0, x4
    orr x5, x5, x2
    cbnz x5, 2f
    cbnz x4, 3f
2:  strb w3, [x1, x2]
    add x2, x2, #1
3:  subs x4, x4, #4
    b.pl 1b
    mov w3, #32
    strb w3, [x1, x2]
    add x2, x2, #1
write:
    mov x0, #1
    mov x8, #64
    svc #0
    ret

newline:
    ldr x1, =line
    mov w3, #10
    strb w3, [x1]
    mov x2, #1
    b write

.data
.balign 16
lengths:
    .quad 256, 256, 16, 256, 64, 32, 128, 16, 32, 128, 256, 64, 32, 32, 16, 16, 256, 256, 0, 0
.bss
.balign 16
data: .zero 1200
line: .zero 32
out: .zero 65536
