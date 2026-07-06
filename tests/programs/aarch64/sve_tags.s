# exit: 0
.arch armv9-a+memtag+sve2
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
    mov x2, #7
    mov x3, #0x22
    mov x8, #222
    svc #0
    mov x20, x0
    adr x1, loads
    mov x2, #(end - loads)
1:  ldr w3, [x1], #4
    str w3, [x0], #4
    subs x2, x2, #4
    b.ne 1b
    ic ivau, x20
    dsb ish
    isb
    addg x19, x19, #0, #5
    stg x19, [x19]
    mov x21, x20
    adr x20, loads
    bl report
    mov x20, x21
    bl report
    mov x0, #0
    mov x8, #93
    svc #0

report:
    mov x22, x30
    mov x0, x19
    blr x20
    adrp x1, line
    add x1, x1, :lo12:line
    mov x2, #7
2:  and w3, w0, #15
    add w3, w3, #97
    strb w3, [x1, x2]
    lsr x0, x0, #4
    subs x2, x2, #1
    b.pl 2b
    mov x0, #1
    mov x2, #9
    mov x8, #64
    svc #0
    ret x22

// Only the first 16 bytes have the pointer's tag, so each load stops after them.
loads:
    ptrue p0.b
    add x1, x0, #8
    setffr
    ldff1b {z0.b}, p0/z, [x1]
    rdffr p1.b
    cntp x2, p0, p1.b
    addg x1, x0, #0, #1
    setffr
    ldnf1b {z0.b}, p0/z, [x1]
    rdffr p1.b
    cntp x3, p0, p1.b
    mov x1, #16
    index z1.d, x0, x1
    ptrue p0.d
    setffr
    ldff1d {z0.d}, p0/z, [z1.d]
    rdffr p1.b
    cntp x4, p0, p1.d
    index z1.d, x0, #8
    st1d {z1.d}, p0, [z1.d]
    ld1d {z0.d}, p0/z, [z1.d]
    cntp x5, p0, p0.d
    orr x0, x2, x3, lsl #8
    orr x0, x0, x4, lsl #16
    orr x0, x0, x5, lsl #24
    ret
end:
.data
line: .ascii "00000000\n"
