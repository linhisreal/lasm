# exit: 1
// Code the compiler never saw turns streaming mode on around code it did.
.arch armv8.1-a
.text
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
    mov x19, x0
    ldr w1, =0xd503437f     // smstart sm
    ldr w2, =0xd65f03c0     // ret
    ldr w3, =0xd503427f     // smstop sm
    stp w1, w2, [x19]
    stp w3, w2, [x19, #8]
    ic ivau, x19
    dsb ish
    isb
    movi v0.4s, #1
    bl allowed
    blr x19
    mov x20, #5
    bl allowed
    ldr x1, =buffer
    str x20, [x1]
    add x9, x19, #8
    blr x9
    movi v0.4s, #1
    blr x19
    mov x0, #0
    mov x2, #0
    mov x8, #64
    svc #0                  // ends streaming mode
    movi v0.4s, #1
    blr x19
    bl allowed
    blr x9
    mov w0, w20
    sub w0, w0, #6
    movi v0.4s, #1
    mov x8, #93
    svc #0
allowed:
    add x20, x20, #1
    fadd d0, d0, d0
    ret
.bss
buffer: .zero 8
