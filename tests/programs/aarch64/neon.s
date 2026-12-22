// Each case loads v0-v2 from one of the input blocks, runs the instructions and prints v0
// as 32 hex digits, high half first. The expected output is from qemu-aarch64.
    .data
    .balign 16
ints:
    .quad 0x0123456789abcdef, 0x1032547698badcfe
    .quad 0x80ff7f0001fe8102, 0xfedcba9876543210
    .quad 0x7f80ff01fe027ffe, 0x00ff00ff80008000
floats:
    .quad 0x3f8000004048f5c3, 0x7fc00001c2f60000
    .float 1.5, -2.25, 3.0e9, 0.1
    .float -0.5, 4.0, -0.0, 0.1
doubles:
    .double 6.5, -2.0e10
    .double 2.5, -1.0e300
    .double 0.75, 3.0
tables:
    .quad 0x0f0e0d0c0b0a0908, 0x0706050403020100
    .quad 0x1011121314151617, 0x18191a1b1c1d1e1f
    .byte 0, 5, 15, 16, 31, 32, 47, 63, 64, 1, 200, 17, 33, 48, 3, 255
    .byte 30, 29, 18, 17, 2, 1, 0, 31, 16, 15, 14, 13, 12, 11, 10, 9
memory:
    .quad 0x706050403020100, 0x8f4e2d1c030e0b09
    .quad 0x1716151413121110, 0x9f5e3d0c131e1b19
    .quad 0x2726252423222120, 0xaf6e0d3c232e2b29
    .quad 0x3736353433323130, 0xbf7e1d2c333e3b39
hex: .zero 33
    .bss
    .balign 16
store: .zero 64

    .text
    .globl _start
_start:
    adrp x19, ints
    add x19, x19, :lo12:ints
    adrp x20, floats
    add x20, x20, :lo12:floats
    adrp x21, doubles
    add x21, x21, :lo12:doubles
    adrp x22, memory
    add x22, x22, :lo12:memory
    adrp x23, store
    add x23, x23, :lo12:store
    adrp x24, tables
    add x24, x24, :lo12:tables
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    add v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    add v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    add v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    add v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    add v0.8b, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    add v0.4h, v1.4h, v2.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    add v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sub v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sub v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sub v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sub v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sub v0.8b, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sub v0.4h, v1.4h, v2.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sub v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    mul v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    mul v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    mul v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    mul v0.4h, v1.4h, v2.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    mla v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    mla v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    mla v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    mls v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    mls v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    mls v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    and v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    and v0.8b, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    orr v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    orr v0.8b, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    eor v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    eor v0.8b, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    bic v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    bic v0.8b, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    orn v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    orn v0.8b, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    bsl v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    bsl v0.8b, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    bit v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    bit v0.8b, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    bif v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    bif v0.8b, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    mvn v0.16b, v1.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    not v0.8b, v1.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smax v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smax v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smax v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smax v0.8b, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smax v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smin v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smin v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smin v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smin v0.8b, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smin v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umax v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umax v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umax v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umax v0.8b, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umax v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umin v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umin v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umin v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umin v0.8b, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umin v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sabd v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sabd v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sabd v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sabd v0.8b, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sabd v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uabd v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uabd v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uabd v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uabd v0.8b, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uabd v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    saba v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    saba v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    saba v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    saba v0.8b, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    saba v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uaba v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uaba v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uaba v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uaba v0.8b, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uaba v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmeq v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmeq v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmeq v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmeq v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmgt v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmgt v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmgt v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmgt v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmge v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmge v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmge v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmge v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmhi v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmhi v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmhi v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmhi v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmhs v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmhs v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmhs v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmhs v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmtst v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmtst v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmtst v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmtst v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmeq v0.16b, v1.16b, #0
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmeq v0.8h, v1.8h, #0
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmeq v0.4s, v1.4s, #0
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmeq v0.2d, v1.2d, #0
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmge v0.16b, v1.16b, #0
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmge v0.8h, v1.8h, #0
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmge v0.4s, v1.4s, #0
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmge v0.2d, v1.2d, #0
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmgt v0.16b, v1.16b, #0
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmgt v0.8h, v1.8h, #0
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmgt v0.4s, v1.4s, #0
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmgt v0.2d, v1.2d, #0
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmle v0.16b, v1.16b, #0
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmle v0.8h, v1.8h, #0
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmle v0.4s, v1.4s, #0
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmle v0.2d, v1.2d, #0
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmlt v0.16b, v1.16b, #0
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmlt v0.8h, v1.8h, #0
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmlt v0.4s, v1.4s, #0
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmlt v0.2d, v1.2d, #0
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmeq d0, d1, d2
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cmgt d0, d1, #0
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    add d0, d1, d2
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sub d0, d1, d2
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    abs v0.16b, v1.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    abs v0.8h, v1.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    abs v0.4s, v1.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    abs v0.2d, v1.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    abs v0.8b, v1.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    neg v0.16b, v1.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    neg v0.8h, v1.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    neg v0.4s, v1.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    neg v0.2d, v1.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    neg v0.8b, v1.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cnt v0.16b, v1.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cnt v0.8b, v1.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    rev16 v0.16b, v1.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    rev32 v0.16b, v1.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    rev32 v0.8h, v1.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    rev64 v0.16b, v1.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    rev64 v0.8h, v1.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    rev64 v0.4s, v1.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    clz v0.16b, v1.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    clz v0.8h, v1.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    clz v0.4s, v1.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cls v0.16b, v1.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    cls v0.4s, v1.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    shl v0.16b, v1.16b, #3
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    shl v0.8h, v1.8h, #5
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    shl v0.4s, v1.4s, #7
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    shl v0.2d, v1.2d, #40
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ushr v0.16b, v1.16b, #3
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ushr v0.8h, v1.8h, #16
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ushr v0.4s, v1.4s, #7
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ushr v0.2d, v1.2d, #63
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ushr v0.2d, v1.2d, #9
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sshr v0.16b, v1.16b, #8
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sshr v0.8h, v1.8h, #5
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sshr v0.4s, v1.4s, #31
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sshr v0.2d, v1.2d, #40
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sshr v0.2d, v1.2d, #9
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    usra v0.4s, v1.4s, #4
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ssra v0.8h, v1.8h, #3
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ssra v0.2d, v1.2d, #40
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    usra v0.16b, v1.16b, #2
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    srshr v0.4s, v1.4s, #3
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    urshr v0.8h, v1.8h, #4
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sli v0.4s, v1.4s, #8
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sri v0.8h, v1.8h, #4
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ushr d0, d1, #12
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    shl d0, d1, #3
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sshr d0, d1, #7
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sqadd v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sqadd v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sqadd v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sqadd v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uqadd v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uqadd v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uqadd v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uqadd v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sqsub v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sqsub v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sqsub v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sqsub v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uqsub v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uqsub v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uqsub v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uqsub v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    shadd v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    shadd v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    shadd v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uhadd v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uhadd v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uhadd v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    urhadd v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    urhadd v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    urhadd v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    srhadd v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    srhadd v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    srhadd v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    shsub v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    shsub v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    shsub v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uhsub v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uhsub v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uhsub v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sshl v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sshl v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sshl v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sshl v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ushl v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ushl v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ushl v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ushl v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    addp v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    addp v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    addp v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    addp v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    addp v0.8b, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smaxp v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smaxp v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smaxp v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smaxp v0.8b, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umaxp v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umaxp v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umaxp v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umaxp v0.8b, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sminp v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sminp v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sminp v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sminp v0.8b, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uminp v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uminp v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uminp v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uminp v0.8b, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    saddl v0.8h, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    saddl v0.4s, v1.4h, v2.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    saddl v0.2d, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    saddl2 v0.8h, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    saddl2 v0.2d, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uaddl v0.8h, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uaddl v0.4s, v1.4h, v2.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uaddl v0.2d, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uaddl2 v0.8h, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uaddl2 v0.2d, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ssubl v0.8h, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ssubl v0.4s, v1.4h, v2.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ssubl v0.2d, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ssubl2 v0.8h, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ssubl2 v0.2d, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    usubl v0.8h, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    usubl v0.4s, v1.4h, v2.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    usubl v0.2d, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    usubl2 v0.8h, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    usubl2 v0.2d, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smull v0.8h, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smull v0.4s, v1.4h, v2.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smull v0.2d, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smull2 v0.8h, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smull2 v0.2d, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umull v0.8h, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umull v0.4s, v1.4h, v2.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umull v0.2d, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umull2 v0.8h, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umull2 v0.2d, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smlal v0.8h, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smlal v0.4s, v1.4h, v2.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smlal v0.2d, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smlal2 v0.8h, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smlal2 v0.2d, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umlal v0.8h, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umlal v0.4s, v1.4h, v2.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umlal v0.2d, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umlal2 v0.8h, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umlal2 v0.2d, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smlsl v0.8h, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smlsl v0.4s, v1.4h, v2.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smlsl v0.2d, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smlsl2 v0.8h, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smlsl2 v0.2d, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umlsl v0.8h, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umlsl v0.4s, v1.4h, v2.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umlsl v0.2d, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umlsl2 v0.8h, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umlsl2 v0.2d, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sabdl v0.8h, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sabdl v0.4s, v1.4h, v2.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sabdl v0.2d, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sabdl2 v0.8h, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sabdl2 v0.2d, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uabdl v0.8h, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uabdl v0.4s, v1.4h, v2.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uabdl v0.2d, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uabdl2 v0.8h, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uabdl2 v0.2d, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sabal v0.8h, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sabal v0.4s, v1.4h, v2.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sabal v0.2d, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sabal2 v0.8h, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sabal2 v0.2d, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uabal v0.8h, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uabal v0.4s, v1.4h, v2.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uabal v0.2d, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uabal2 v0.8h, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uabal2 v0.2d, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    saddw v0.8h, v1.8h, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    saddw v0.4s, v1.4s, v2.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    saddw v0.2d, v1.2d, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    saddw2 v0.4s, v1.4s, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uaddw v0.8h, v1.8h, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uaddw v0.4s, v1.4s, v2.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uaddw v0.2d, v1.2d, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uaddw2 v0.4s, v1.4s, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ssubw v0.8h, v1.8h, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ssubw v0.4s, v1.4s, v2.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ssubw v0.2d, v1.2d, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ssubw2 v0.4s, v1.4s, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    usubw v0.8h, v1.8h, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    usubw v0.4s, v1.4s, v2.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    usubw v0.2d, v1.2d, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    usubw2 v0.4s, v1.4s, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sshll v0.8h, v1.8b, #3
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sshll v0.2d, v1.2s, #0
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sshll2 v0.4s, v1.8h, #2
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ushll v0.8h, v1.8b, #3
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ushll v0.2d, v1.2s, #0
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ushll2 v0.4s, v1.8h, #2
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sxtl v0.4s, v1.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sxtl2 v0.8h, v1.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uxtl v0.4s, v1.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uxtl2 v0.8h, v1.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    saddlp v0.8h, v1.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    saddlp v0.4s, v1.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    saddlp v0.2d, v1.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    saddlp v0.4h, v1.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uaddlp v0.8h, v1.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uaddlp v0.4s, v1.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uaddlp v0.2d, v1.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uaddlp v0.4h, v1.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sadalp v0.8h, v1.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sadalp v0.4s, v1.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sadalp v0.2d, v1.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sadalp v0.4h, v1.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uadalp v0.8h, v1.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uadalp v0.4s, v1.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uadalp v0.2d, v1.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uadalp v0.4h, v1.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    xtn v0.8b, v1.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    xtn v0.4h, v1.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    xtn v0.2s, v1.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    xtn2 v0.16b, v1.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    xtn2 v0.4s, v1.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sqxtn v0.8b, v1.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sqxtn v0.4h, v1.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sqxtn v0.2s, v1.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sqxtn2 v0.16b, v1.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sqxtn2 v0.4s, v1.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uqxtn v0.8b, v1.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uqxtn v0.4h, v1.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uqxtn v0.2s, v1.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uqxtn2 v0.16b, v1.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uqxtn2 v0.4s, v1.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sqxtun v0.8b, v1.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sqxtun v0.4h, v1.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sqxtun v0.2s, v1.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sqxtun2 v0.16b, v1.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sqxtun2 v0.4s, v1.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    shrn v0.8b, v1.8h, #3
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    shrn v0.4h, v1.4s, #16
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    shrn2 v0.4s, v1.2d, #20
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    rshrn v0.8b, v1.8h, #3
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    rshrn v0.4h, v1.4s, #16
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    rshrn2 v0.4s, v1.2d, #20
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uzp1 v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uzp1 v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uzp1 v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uzp1 v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uzp1 v0.8b, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uzp1 v0.4h, v1.4h, v2.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uzp1 v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uzp2 v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uzp2 v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uzp2 v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uzp2 v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uzp2 v0.8b, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uzp2 v0.4h, v1.4h, v2.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uzp2 v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    zip1 v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    zip1 v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    zip1 v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    zip1 v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    zip1 v0.8b, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    zip1 v0.4h, v1.4h, v2.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    zip1 v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    zip2 v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    zip2 v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    zip2 v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    zip2 v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    zip2 v0.8b, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    zip2 v0.4h, v1.4h, v2.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    zip2 v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    trn1 v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    trn1 v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    trn1 v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    trn1 v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    trn1 v0.8b, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    trn1 v0.4h, v1.4h, v2.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    trn1 v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    trn2 v0.16b, v1.16b, v2.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    trn2 v0.8h, v1.8h, v2.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    trn2 v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    trn2 v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    trn2 v0.8b, v1.8b, v2.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    trn2 v0.4h, v1.4h, v2.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    trn2 v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ext v0.16b, v1.16b, v2.16b, #3
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ext v0.16b, v1.16b, v2.16b, #8
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ext v0.8b, v1.8b, v2.8b, #5
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ext v0.16b, v1.16b, v2.16b, #12
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    addv b0, v1.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    addv h0, v1.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    addv s0, v1.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    addv b0, v1.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    addv h0, v1.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smaxv b0, v1.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smaxv h0, v1.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smaxv s0, v1.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smaxv b0, v1.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smaxv h0, v1.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umaxv b0, v1.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umaxv h0, v1.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umaxv s0, v1.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umaxv b0, v1.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umaxv h0, v1.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sminv b0, v1.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sminv h0, v1.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sminv s0, v1.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sminv b0, v1.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    sminv h0, v1.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uminv b0, v1.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uminv h0, v1.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uminv s0, v1.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uminv b0, v1.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uminv h0, v1.4h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    saddlv h0, v1.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    saddlv s0, v1.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    saddlv d0, v1.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    saddlv h0, v1.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uaddlv h0, v1.16b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uaddlv s0, v1.8h
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uaddlv d0, v1.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    uaddlv h0, v1.8b
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    addp d0, v1.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    mul v0.8h, v1.8h, v2.h[3]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    mul v0.4s, v1.4s, v2.s[1]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    mla v0.4s, v1.4s, v2.s[2]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    mls v0.8h, v1.8h, v2.h[7]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smull v0.4s, v1.4h, v2.h[1]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umull2 v0.2d, v1.4s, v2.s[3]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umlal v0.4s, v1.4h, v2.h[5]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smlal2 v0.2d, v1.4s, v2.s[0]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    movi v0.4s, #0x20, lsl #8
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    movi v0.8h, #0x7f
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    movi v0.16b, #0xab
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    movi v0.4s, #0x12, msl #8
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    movi v0.4s, #0x34, msl #16
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    mvni v0.4s, #0x3
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    mvni v0.8h, #0x10, lsl #8
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    mvni v0.2s, #0x5, msl #8
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    orr v0.4s, #0x7, lsl #16
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    bic v0.8h, #0xff
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    orr v0.4h, #0x1, lsl #8
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    bic v0.2s, #0x80, lsl #24
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    movi v0.2d, #0xff00ff0000ffff00
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    movi d0, #0xff00ff
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    movi v0.8b, #0x5
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    movi v0.2s, #0x9, lsl #24
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    fmov v0.4s, #1.25
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    fmov v0.2d, #-3.0
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    fmov v0.2s, #0.5
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    dup v0.16b, v1.b[5]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    dup v0.8h, v1.h[7]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    dup v0.2d, v2.d[1]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    dup v0.2s, v2.s[3]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    mov x9, #-5
    dup v0.8h, w9
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    mov x9, #-5
    dup v0.2d, x9
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smov x9, v1.b[1]
    dup v0.2d, x9
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smov w9, v1.h[2]
    dup v0.2d, x9
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    smov x9, v1.s[1]
    dup v0.2d, x9
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umov w9, v1.b[1]
    dup v0.2d, x9
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    umov w9, v1.h[3]
    dup v0.2d, x9
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    mov x9, v1.d[1]
    dup v0.2d, x9
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    mov v0.s[1], v1.s[3]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    mov v0.b[15], v2.b[0]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    mov w9, #0x7788
    mov v0.h[6], w9
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ins v0.d[0], v2.d[1]
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld1 {v0.16b}, [x22]
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld1 {v0.8b}, [x22]
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld1 {v3.4s, v4.4s}, [x22]
    mov v0.16b, v4.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld1 {v3.2d, v4.2d, v5.2d}, [x22]
    mov v0.16b, v5.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld1 {v3.16b-v6.16b}, [x22]
    mov v0.16b, v6.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld2 {v3.16b, v4.16b}, [x22]
    mov v0.16b, v3.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld2 {v3.16b, v4.16b}, [x22]
    mov v0.16b, v4.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld2 {v3.8h, v4.8h}, [x22]
    mov v0.16b, v3.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld2 {v3.8h, v4.8h}, [x22]
    mov v0.16b, v4.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld2 {v3.4s, v4.4s}, [x22]
    mov v0.16b, v3.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld2 {v3.4s, v4.4s}, [x22]
    mov v0.16b, v4.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld2 {v3.2d, v4.2d}, [x22]
    mov v0.16b, v3.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld2 {v3.2d, v4.2d}, [x22]
    mov v0.16b, v4.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld2 {v3.8b, v4.8b}, [x22]
    mov v0.16b, v3.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld2 {v3.8b, v4.8b}, [x22]
    mov v0.16b, v4.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld3 {v3.16b, v4.16b, v5.16b}, [x22]
    mov v0.16b, v3.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld3 {v3.16b, v4.16b, v5.16b}, [x22]
    mov v0.16b, v4.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld3 {v3.16b, v4.16b, v5.16b}, [x22]
    mov v0.16b, v5.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld3 {v3.8h, v4.8h, v5.8h}, [x22]
    mov v0.16b, v3.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld3 {v3.8h, v4.8h, v5.8h}, [x22]
    mov v0.16b, v4.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld3 {v3.8h, v4.8h, v5.8h}, [x22]
    mov v0.16b, v5.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld3 {v3.4s, v4.4s, v5.4s}, [x22]
    mov v0.16b, v3.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld3 {v3.4s, v4.4s, v5.4s}, [x22]
    mov v0.16b, v4.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld3 {v3.4s, v4.4s, v5.4s}, [x22]
    mov v0.16b, v5.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld3 {v3.8b, v4.8b, v5.8b}, [x22]
    mov v0.16b, v3.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld3 {v3.8b, v4.8b, v5.8b}, [x22]
    mov v0.16b, v4.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld3 {v3.8b, v4.8b, v5.8b}, [x22]
    mov v0.16b, v5.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld4 {v3.16b, v4.16b, v5.16b, v6.16b}, [x22]
    mov v0.16b, v3.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld4 {v3.16b, v4.16b, v5.16b, v6.16b}, [x22]
    mov v0.16b, v4.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld4 {v3.16b, v4.16b, v5.16b, v6.16b}, [x22]
    mov v0.16b, v5.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld4 {v3.16b, v4.16b, v5.16b, v6.16b}, [x22]
    mov v0.16b, v6.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld4 {v3.8h, v4.8h, v5.8h, v6.8h}, [x22]
    mov v0.16b, v3.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld4 {v3.8h, v4.8h, v5.8h, v6.8h}, [x22]
    mov v0.16b, v4.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld4 {v3.8h, v4.8h, v5.8h, v6.8h}, [x22]
    mov v0.16b, v5.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld4 {v3.8h, v4.8h, v5.8h, v6.8h}, [x22]
    mov v0.16b, v6.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld4 {v3.4s, v4.4s, v5.4s, v6.4s}, [x22]
    mov v0.16b, v3.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld4 {v3.4s, v4.4s, v5.4s, v6.4s}, [x22]
    mov v0.16b, v4.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld4 {v3.4s, v4.4s, v5.4s, v6.4s}, [x22]
    mov v0.16b, v5.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld4 {v3.4s, v4.4s, v5.4s, v6.4s}, [x22]
    mov v0.16b, v6.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld4 {v3.8b, v4.8b, v5.8b, v6.8b}, [x22]
    mov v0.16b, v3.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld4 {v3.8b, v4.8b, v5.8b, v6.8b}, [x22]
    mov v0.16b, v4.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld4 {v3.8b, v4.8b, v5.8b, v6.8b}, [x22]
    mov v0.16b, v5.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld4 {v3.8b, v4.8b, v5.8b, v6.8b}, [x22]
    mov v0.16b, v6.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld1r {v0.8h}, [x22]
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld1r {v0.4s}, [x22]
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld1r {v0.16b}, [x22]
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld1r {v0.2d}, [x22]
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld2r {v3.4s, v4.4s}, [x22]
    mov v0.16b, v4.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld1 {v0.s}[2], [x22]
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld1 {v0.b}[9], [x22]
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld1 {v0.d}[1], [x22]
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld1 {v0.h}[3], [x22]
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    ld2 {v3.s, v4.s}[1], [x22]
    mov v0.16b, v4.16b
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    mov x9, x22
    ld1 {v3.16b}, [x9], #16
    mov v0.16b, v3.16b
    sub x9, x9, x22
    mov v0.d[1], x9
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    mov x9, x22
    mov x10, #24
    ld1 {v3.8b}, [x9], x10
    mov v0.16b, v3.16b
    sub x9, x9, x22
    mov v0.d[1], x9
    bl show
    ldr q0, [x22]
    ldr q1, [x22, #16]
    ldr q2, [x22, #32]
    mov x9, x22
    ld2 {v3.4s, v4.4s}, [x9], #32
    sub x9, x9, x22
    dup v0.2d, x9
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ldr q3, [x19, #32]
    st1 {v1.16b}, [x23]
    ldr q0, [x23]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ldr q3, [x19, #32]
    st1 {v1.4s}, [x23]
    ldr q0, [x23]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ldr q3, [x19, #32]
    st1 {v1.8b}, [x23]
    ldr q0, [x23]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ldr q3, [x19, #32]
    st2 {v1.16b, v2.16b}, [x23]
    ldr q0, [x23]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ldr q3, [x19, #32]
    st2 {v1.16b, v2.16b}, [x23]
    ldr q0, [x23, #16]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ldr q3, [x19, #32]
    st2 {v1.4s, v2.4s}, [x23]
    ldr q0, [x23]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ldr q3, [x19, #32]
    st2 {v1.4s, v2.4s}, [x23]
    ldr q0, [x23, #16]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ldr q3, [x19, #32]
    st2 {v1.8b, v2.8b}, [x23]
    ldr q0, [x23]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ldr q3, [x19, #32]
    st2 {v1.8b, v2.8b}, [x23]
    ldr q0, [x23, #8]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ldr q3, [x19, #32]
    st3 {v1.16b, v2.16b, v3.16b}, [x23]
    ldr q0, [x23]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ldr q3, [x19, #32]
    st3 {v1.16b, v2.16b, v3.16b}, [x23]
    ldr q0, [x23, #32]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ldr q3, [x19, #32]
    st3 {v1.4s, v2.4s, v3.4s}, [x23]
    ldr q0, [x23]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ldr q3, [x19, #32]
    st3 {v1.4s, v2.4s, v3.4s}, [x23]
    ldr q0, [x23, #32]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ldr q3, [x19, #32]
    st3 {v1.8b, v2.8b, v3.8b}, [x23]
    ldr q0, [x23]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ldr q3, [x19, #32]
    st3 {v1.8b, v2.8b, v3.8b}, [x23]
    ldr q0, [x23, #16]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ldr q3, [x19, #32]
    st4 {v1.16b, v2.16b, v3.16b, v4.16b}, [x23]
    ldr q0, [x23]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ldr q3, [x19, #32]
    st4 {v1.16b, v2.16b, v3.16b, v4.16b}, [x23]
    ldr q0, [x23, #48]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ldr q3, [x19, #32]
    st4 {v1.4s, v2.4s, v3.4s, v4.4s}, [x23]
    ldr q0, [x23]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ldr q3, [x19, #32]
    st4 {v1.4s, v2.4s, v3.4s, v4.4s}, [x23]
    ldr q0, [x23, #48]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ldr q3, [x19, #32]
    st4 {v1.8b, v2.8b, v3.8b, v4.8b}, [x23]
    ldr q0, [x23]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ldr q3, [x19, #32]
    st4 {v1.8b, v2.8b, v3.8b, v4.8b}, [x23]
    ldr q0, [x23, #24]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    st1 {v1.s}[3], [x23]
    ldr q0, [x23]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    st1 {v1.b}[6], [x23]
    ldr q0, [x23]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    st2 {v1.h, v2.h}[5], [x23]
    ldr q0, [x23]
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    mov x9, x23
    st1 {v1.4s}, [x9], #16
    sub x9, x9, x23
    dup v0.2d, x9
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fadd v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fadd v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fadd v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fsub v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fsub v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fsub v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fmul v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fmul v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fmul v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fdiv v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fdiv v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fdiv v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fmax v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fmax v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fmax v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fmin v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fmin v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fmin v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fmaxnm v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fmaxnm v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fmaxnm v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fminnm v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fminnm v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fminnm v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fabd v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fabd v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fabd v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fmla v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fmla v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fmla v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fmls v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fmls v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fmls v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcmeq v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcmeq v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fcmeq v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcmgt v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcmgt v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fcmgt v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcmge v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcmge v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fcmge v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    facge v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    facge v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    facge v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    facgt v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    facgt v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    facgt v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    faddp v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    faddp v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    faddp v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fmaxp v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fmaxp v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fmaxp v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fminp v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fminp v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fminp v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fmaxnmp v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fmaxnmp v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fmaxnmp v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fminnmp v0.4s, v1.4s, v2.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fminnmp v0.2s, v1.2s, v2.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fminnmp v0.2d, v1.2d, v2.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fneg v0.4s, v1.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fneg v0.2s, v1.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fneg v0.2d, v1.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fabs v0.4s, v1.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fabs v0.2s, v1.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fabs v0.2d, v1.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fsqrt v0.4s, v1.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fsqrt v0.2s, v1.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fsqrt v0.2d, v1.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    frintn v0.4s, v1.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    frintn v0.2s, v1.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    frintn v0.2d, v1.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    frinta v0.4s, v1.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    frinta v0.2s, v1.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    frinta v0.2d, v1.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    frintm v0.4s, v1.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    frintm v0.2s, v1.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    frintm v0.2d, v1.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    frintp v0.4s, v1.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    frintp v0.2s, v1.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    frintp v0.2d, v1.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    frintz v0.4s, v1.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    frintz v0.2s, v1.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    frintz v0.2d, v1.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    frintx v0.4s, v1.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    frintx v0.2s, v1.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    frintx v0.2d, v1.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    frinti v0.4s, v1.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    frinti v0.2s, v1.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    frinti v0.2d, v1.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcvtzs v0.4s, v1.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcvtzs v0.2s, v1.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fcvtzs v0.2d, v1.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcvtzu v0.4s, v1.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcvtzu v0.2s, v1.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fcvtzu v0.2d, v1.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcvtns v0.4s, v1.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcvtns v0.2s, v1.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fcvtns v0.2d, v1.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcvtnu v0.4s, v1.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcvtnu v0.2s, v1.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fcvtnu v0.2d, v1.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcvtas v0.4s, v1.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcvtas v0.2s, v1.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fcvtas v0.2d, v1.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcvtau v0.4s, v1.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcvtau v0.2s, v1.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fcvtau v0.2d, v1.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcvtms v0.4s, v1.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcvtms v0.2s, v1.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fcvtms v0.2d, v1.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcvtmu v0.4s, v1.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcvtmu v0.2s, v1.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fcvtmu v0.2d, v1.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcvtps v0.4s, v1.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcvtps v0.2s, v1.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fcvtps v0.2d, v1.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcvtpu v0.4s, v1.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcvtpu v0.2s, v1.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fcvtpu v0.2d, v1.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcmeq v0.4s, v1.4s, #0.0
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fcmeq v0.2d, v1.2d, #0.0
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcmge v0.4s, v1.4s, #0.0
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fcmge v0.2d, v1.2d, #0.0
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcmgt v0.4s, v1.4s, #0.0
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fcmgt v0.2d, v1.2d, #0.0
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcmle v0.4s, v1.4s, #0.0
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fcmle v0.2d, v1.2d, #0.0
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcmlt v0.4s, v1.4s, #0.0
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fcmlt v0.2d, v1.2d, #0.0
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    scvtf v0.4s, v1.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    scvtf v0.2s, v1.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    scvtf v0.2d, v1.2d
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ucvtf v0.4s, v1.4s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ucvtf v0.2s, v1.2s
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ucvtf v0.2d, v1.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcvtl v0.2d, v1.2s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcvtl2 v0.2d, v1.4s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fcvtn v0.2s, v1.2d
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fcvtn2 v0.4s, v1.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fmul v0.4s, v1.4s, v2.s[1]
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fmla v0.4s, v1.4s, v2.s[3]
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fmul v0.2d, v1.2d, v2.d[1]
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fmls v0.2d, v1.2d, v2.d[0]
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fmul s0, s1, v2.s[2]
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fmla s0, s1, v2.s[1]
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    faddp s0, v1.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    faddp d0, v1.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fmaxp s0, v1.2s
    bl show
    ldr q0, [x21]
    ldr q1, [x21, #16]
    ldr q2, [x21, #32]
    fminnmp d0, v1.2d
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fmaxv s0, v1.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fmaxv s0, v2.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fminv s0, v1.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fminv s0, v2.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fmaxnmv s0, v1.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fmaxnmv s0, v2.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fminnmv s0, v1.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fminnmv s0, v2.4s
    bl show
    ldr q0, [x20]
    ldr q1, [x20, #16]
    ldr q2, [x20, #32]
    fcvtzs v0.4s, v1.4s, #4
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    scvtf v0.4s, v1.4s, #8
    bl show
    ldr q0, [x19]
    ldr q1, [x19, #16]
    ldr q2, [x19, #32]
    ucvtf v0.2d, v1.2d, #3
    bl show
    ldr q0, [x24]
    ldr q1, [x24, #16]
    ldr q2, [x24, #32]
    ldr q3, [x19, #16]
    ldr q4, [x20, #16]
    ldr q5, [x24, #16]
    tbl v0.16b, {v1.16b}, v5.16b
    bl show
    ldr q0, [x24]
    ldr q1, [x24, #16]
    ldr q2, [x24, #32]
    ldr q3, [x19, #16]
    ldr q4, [x20, #16]
    ldr q5, [x24, #16]
    tbl v0.8b, {v1.16b}, v5.8b
    bl show
    ldr q0, [x24]
    ldr q1, [x24, #16]
    ldr q2, [x24, #32]
    ldr q3, [x19, #16]
    ldr q4, [x20, #16]
    ldr q5, [x24, #16]
    tbx v0.16b, {v1.16b}, v5.16b
    bl show
    ldr q0, [x24]
    ldr q1, [x24, #16]
    ldr q2, [x24, #32]
    ldr q3, [x19, #16]
    ldr q4, [x20, #16]
    ldr q5, [x24, #16]
    tbx v0.8b, {v1.16b}, v5.8b
    bl show
    ldr q0, [x24]
    ldr q1, [x24, #16]
    ldr q2, [x24, #32]
    ldr q3, [x19, #16]
    ldr q4, [x20, #16]
    ldr q5, [x24, #16]
    tbl v0.16b, {v1.16b, v2.16b}, v5.16b
    bl show
    ldr q0, [x24]
    ldr q1, [x24, #16]
    ldr q2, [x24, #32]
    ldr q3, [x19, #16]
    ldr q4, [x20, #16]
    ldr q5, [x24, #16]
    tbl v0.8b, {v1.16b, v2.16b}, v5.8b
    bl show
    ldr q0, [x24]
    ldr q1, [x24, #16]
    ldr q2, [x24, #32]
    ldr q3, [x19, #16]
    ldr q4, [x20, #16]
    ldr q5, [x24, #16]
    tbx v0.16b, {v1.16b, v2.16b}, v5.16b
    bl show
    ldr q0, [x24]
    ldr q1, [x24, #16]
    ldr q2, [x24, #32]
    ldr q3, [x19, #16]
    ldr q4, [x20, #16]
    ldr q5, [x24, #16]
    tbx v0.8b, {v1.16b, v2.16b}, v5.8b
    bl show
    ldr q0, [x24]
    ldr q1, [x24, #16]
    ldr q2, [x24, #32]
    ldr q3, [x19, #16]
    ldr q4, [x20, #16]
    ldr q5, [x24, #16]
    tbl v0.16b, {v1.16b, v2.16b, v3.16b}, v5.16b
    bl show
    ldr q0, [x24]
    ldr q1, [x24, #16]
    ldr q2, [x24, #32]
    ldr q3, [x19, #16]
    ldr q4, [x20, #16]
    ldr q5, [x24, #16]
    tbl v0.8b, {v1.16b, v2.16b, v3.16b}, v5.8b
    bl show
    ldr q0, [x24]
    ldr q1, [x24, #16]
    ldr q2, [x24, #32]
    ldr q3, [x19, #16]
    ldr q4, [x20, #16]
    ldr q5, [x24, #16]
    tbx v0.16b, {v1.16b, v2.16b, v3.16b}, v5.16b
    bl show
    ldr q0, [x24]
    ldr q1, [x24, #16]
    ldr q2, [x24, #32]
    ldr q3, [x19, #16]
    ldr q4, [x20, #16]
    ldr q5, [x24, #16]
    tbx v0.8b, {v1.16b, v2.16b, v3.16b}, v5.8b
    bl show
    ldr q0, [x24]
    ldr q1, [x24, #16]
    ldr q2, [x24, #32]
    ldr q3, [x19, #16]
    ldr q4, [x20, #16]
    ldr q5, [x24, #16]
    tbl v0.16b, {v1.16b, v2.16b, v3.16b, v4.16b}, v5.16b
    bl show
    ldr q0, [x24]
    ldr q1, [x24, #16]
    ldr q2, [x24, #32]
    ldr q3, [x19, #16]
    ldr q4, [x20, #16]
    ldr q5, [x24, #16]
    tbl v0.8b, {v1.16b, v2.16b, v3.16b, v4.16b}, v5.8b
    bl show
    ldr q0, [x24]
    ldr q1, [x24, #16]
    ldr q2, [x24, #32]
    ldr q3, [x19, #16]
    ldr q4, [x20, #16]
    ldr q5, [x24, #16]
    tbx v0.16b, {v1.16b, v2.16b, v3.16b, v4.16b}, v5.16b
    bl show
    ldr q0, [x24]
    ldr q1, [x24, #16]
    ldr q2, [x24, #32]
    ldr q3, [x19, #16]
    ldr q4, [x20, #16]
    ldr q5, [x24, #16]
    tbx v0.8b, {v1.16b, v2.16b, v3.16b, v4.16b}, v5.8b
    bl show
    ldr q0, [x24]
    ldr q1, [x24, #16]
    ldr q2, [x24, #32]
    ldr q5, [x24, #32]
    tbl v0.16b, {v1.16b, v2.16b}, v5.16b
    bl show
    ldr q0, [x24]
    ldr q1, [x24, #16]
    ldr q2, [x24, #32]
    ldr q5, [x24, #32]
    tbx v0.16b, {v1.16b}, v5.16b
    bl show
    mov x0, #0
    mov x8, #93
    svc #0

show:
    mov x9, v0.d[1]
    fmov x10, d0
    adrp x11, hex
    add x11, x11, :lo12:hex
    mov x12, #0
1:
    mov x13, #60
2:
    lsr x14, x9, x13
    and x14, x14, #15
    add x15, x14, #48
    add x16, x14, #87
    cmp x14, #10
    csel x14, x15, x16, lo
    strb w14, [x11, x12]
    add x12, x12, #1
    subs x13, x13, #4
    b.pl 2b
    mov x9, x10
    cmp x12, #32
    b.lo 1b
    mov w14, #10
    strb w14, [x11, x12]
    mov x0, #1
    mov x1, x11
    mov x2, #33
    mov x8, #64
    svc #0
    ret
