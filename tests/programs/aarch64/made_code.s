# exit: 5
// A program that writes code of its own, calls it, and changes the code it was built with.
.text
.global _start
_start:
    mov x0, #0
    mov x1, #8192
    mov x2, #7
    mov x3, #0x22
    mov x4, #-1
    mov x5, #0
    mov x8, #222
    svc #0
    mov x19, x0

    // mul x0, x0, x1; add x0, x0, #3; ret
    ldr w1, =0x9b017c00
    ldr w2, =0x91000c00
    ldr w3, =0xd65f03c0
    stp w1, w2, [x19]
    str w3, [x19, #8]
    bl sync
    mov x0, #7
    mov x1, #6
    blr x19
    bl show                     // 45

    // The same place again, as sub x0, x0, x1; add x0, x0, #3; ret.
    ldr w1, =0xcb010000
    str w1, [x19]
    bl sync
    mov x0, #7
    mov x1, #6
    blr x19
    bl show                     // 4

    // A generated loop that calls back into the program: x0 steps of double.
    adr x0, loop
    add x1, x19, #256
    mov x2, #(loop_end - loop)
1:  ldr w3, [x0], #4
    str w3, [x1], #4
    subs x2, x2, #4
    b.ne 1b
    // Its last instruction becomes add x0, x20, #1.
    ldr w3, =0x91000680
    str w3, [x19, #(256 + loop_last - loop)]
    bl sync
    mov x0, #10
    adr x1, double
    add x9, x19, #256
    fmov d8, #2.5
    cmp x0, #10
    blr x9
    b.eq 2f                     // the flags come from the generated code
    mov x0, #-1
2:  bl show                     // 1024 * 1 + 1
    fcvtzs x0, d8
    bl show                     // 2.5 * 3 = 7

    // The program's own code, writable from here on.
    adrp x0, _start
    mov x1, #8192
    mov x2, #7
    mov x8, #226
    svc #0
    cbnz x0, fail
    mov x21, #0
3:  bl answer
    bl show                     // 41, 42, 41, 42
    adr x0, answer
    ldr w1, [x0]
    eor w1, w1, #0x60           // mov x0, #41 or #42
    str w1, [x0]
    ic ivau, x0
    dsb ish
    isb
    add x21, x21, #1
    cmp x21, #4
    b.ne 3b

    // An instruction in the middle of a loop, changed while it runs.
    mov x20, #0
    mov x21, #6
    adr x9, 5f
    ldr w10, =0x91002a94        // add x20, x20, #10
4:  add x20, x20, #0
5:  add x20, x20, #1
    cmp x21, #4
    b.ne 6f
    str w10, [x9]
    dc cvau, x9
    ic ivau, x9
    dsb ish
    isb
6:  subs x21, x21, #1
    b.ne 4b
    mov x0, x20
    bl show                     // 3 * 1 + 3 * 10

    // A branch in place of the first instruction of a function.
    adr x0, before
    adr x1, after
    sub x1, x1, x0
    lsr x1, x1, #2
    mov w2, #0x14000000
    orr w1, w1, w2
    str w1, [x0]
    bl sync
    bl before
    bl show                     // 5
    mov x0, #5
    mov x8, #93
    svc #0
fail:
    mov x0, #1
    mov x8, #93
    svc #0

loop:
    stp x29, x30, [sp, #-32]!
    stp x20, x21, [sp, #16]
    mov x21, x0
    mov x20, #1
    mov x9, x1
1:  mov x0, x20
    blr x9
    mov x20, x0
    subs x21, x21, #1
    b.ne 1b
    fmov d1, #3.0
    fmul d8, d8, d1
    cmp x21, #0
loop_last:
    mov x0, x20
    ldp x20, x21, [sp, #16]
    ldp x29, x30, [sp], #32
    ret
loop_end:

double:
    add x0, x0, x0
    ret

answer:
    mov x0, #41
    ret

before:
    mov x0, #9
    ret
    nop
after:
    mov x0, #5
    ret

sync:
    dsb ish
    isb
    ret

// Writes x0 in decimal.
show:
    ldr x1, =text_end
    mov x2, #0
    mov w3, #10
    strb w3, [x1, #-1]!
    add x2, x2, #1
    mov x3, #10
1:  udiv x4, x0, x3
    msub x5, x4, x3, x0
    add w5, w5, #'0'
    strb w5, [x1, #-1]!
    add x2, x2, #1
    mov x0, x4
    cbnz x0, 1b
    mov x0, #1
    mov x8, #64
    svc #0
    ret

.bss
text: .skip 32
text_end:
