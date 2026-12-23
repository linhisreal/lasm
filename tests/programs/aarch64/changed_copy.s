// Copied functions that change themselves while they run, or are changed by what they call.
    .text
    .globl main
// x0 = where this runs, w1 = what to put at `slot`; returns the sum of three turns
work:
    stp x29, x30, [sp, #-48]!
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    mov x19, x0
    mov w20, w1
    mov w21, #0
    mov w22, #3
again:
    bl part
    add w21, w21, w0
    str w20, [x19, #(slot - work)]
    add x2, x19, #(slot - work)
    dc cvau, x2
    dsb ish
    ic ivau, x2
    dsb ish
    isb
    subs w22, w22, #1
    b.ne again
    mov w0, w21
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #48
    ret
part:
slot:
    mov w0, #1
    ret
// Another function changes what follows the call.
other:
    stp x29, x30, [sp, #-16]!
    add x0, x0, #(after - work)
    blr x2
after:
    mov w0, #1
    ldp x29, x30, [sp], #16
    ret
work_end:

poke:
    str w1, [x0]
    dc cvau, x0
    dsb ish
    ic ivau, x0
    dsb ish
    isb
    ret

main:
    stp x29, x30, [sp, #-32]!
    str x19, [sp, #16]
    mov x8, #222
    mov x0, #0
    mov x1, #4096
    mov x2, #7
    mov x3, #0x22
    mov x4, #-1
    mov x5, #0
    svc #0
    mov x19, x0
    ldr x1, =work
    ldr x2, =work_end
    sub x2, x2, x1
    bl memcpy
    add x1, x19, #4096
    mov x0, x19
    bl __clear_cache
    ldr w1, ten
    mov x0, x19
    blr x19
    bl show
    ldr w1, ten
    mov x0, x19
    blr x19
    bl show
    mov x0, x19
    ldr w1, ten
    add x9, x19, #0
    bl original
    bl show
    mov x0, x19
    ldr w1, ten
    adr x2, poke
    add x9, x19, #(other - work)
    blr x9
    bl show
    mov x0, x19
    ldr x9, =other_at
    ldr x9, [x9]
    adr x2, nothing
    blr x9
    bl show
    mov w0, #0
    ldr x19, [sp, #16]
    ldp x29, x30, [sp], #32
    ret
nothing:
    ret
original:
    b part
show:
    mov w1, w0
    ldr x0, =text
    b printf
ten:
    mov w0, #10
    .data
text: .asciz "%d\n"
    .balign 8
work_at: .xword work
other_at: .xword other
