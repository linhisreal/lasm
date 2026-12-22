# exit: 0
# Code that counts bytes from pc past data in .text; pc.out comes from qemu-aarch64.
    .text
    .global main
main:
    stp x29, x30, [sp, #-32]!
    stp x19, x20, [sp, #16]
    bl loads
    mov w19, #0
1:
    mov w0, w19
    bl add_table
    bl show
    mov w0, w19
    bl word_table
    bl show
    mov w0, w19
    bl pairs
    bl show
    mov w0, w19
    bl branches
    bl show
    add w19, w19, #1
    cmp w19, #5
    b.lo 1b
    bl calls
    bl inline
    mov w0, #0
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #32
    ret

loads:
    str x30, [sp, #-16]!
    ldr w0, .+12
    ldr x1, .+12
    b .+20
    .word 0x11223344
    .xword 0x1122334455667788
    nop
    bl show
    lsr x0, x1, #32
    bl show
    adr x1, .
    ldr w0, [x1, #12]
    b 1f
    .word 1000
    .word 234, 5
1:
    bl show
    ldp w2, w3, [x1, #16]
    add w0, w2, w3
    bl show
    ldr d0, 2f
    fmov x0, d0
    lsr x0, x0, #32
    bl show
    ldr q1, 3f
    umov w0, v1.s[2]
    bl show
    ldrsw x0, 2f + 8
    lsr x0, x0, #32
    bl show
    adr x1, 4f
    ldrb w0, [x1, #2]
    bl show
    ldr x0, =0x123456789a
    b 1f
    .ltorg
    .balign 8
2:  .double 1.5
    .word -5
    .balign 16
3:  .word 1, 2, 3, 4
4:  .byte 9, 8, 7
    .balign 4
1:
    bl show
    ldr x30, [sp], #16
    ret

// Each case is one instruction long.
add_table:
    cmp w0, #3
    b.hi 9f
    adr x1, 1f
    add x1, x1, w0, uxtw #2
    br x1
    .word 0xffffffff
1:  b 5f
    b 6f
    b 7f
    mov w0, #40
    ret
5:  mov w0, #10
    ret
6:  mov w0, #20
    ret
7:  mov w0, #30
    ret
9:  mov w0, #99
    ret

word_table:
    cmp w0, #3
    b.hi 9f
    adr x1, 1f
    ldrsw x2, [x1, w0, uxtw #2]
    add x1, x1, x2
    br x1
1:  .word 2f - 1b, 3f - 1b, 4f - 1b, 5f - 1b
2:  mov w0, #11
    ret
3:  mov w0, #21
    ret
4:  mov w0, #31
    ret
5:  mov w0, #41
    ret
9:  mov w0, #98
    ret

pairs:
    and x0, x0, #3
    adr x1, . + 20
    add x1, x1, x0, lsl #3
    br x1
    .word 0
    .word 0
    mov w0, #100
    ret
    mov w0, #101
    ret
    mov w0, #102
    ret
    mov w0, #103
    ret

// Counts back from the end, as an unrolled loop does.
branches:
    and x0, x0, #3
    adr x1, 1f
    sub x1, x1, x0, lsl #2
    mov w0, #0
    br x1
    .xword 0
    add w0, w0, #100
    add w0, w0, #10
    add w0, w0, #1
1:  ret

calls:
    str x30, [sp, #-16]!
    adr x3, seven + 8
    blr x3
    bl show
    adr x30, . + 12
    b seven
    .word 0
    bl show
    adrp x3, seven
    add x3, x3, :lo12:seven
    add x3, x3, #8
    blr x3
    bl show
    ldr x30, [sp], #16
    ret
seven:
    mov w0, #7
    ret
    mov w0, #8
    ret

// The text after the call is the argument, and the callee returns past it.
inline:
    str x30, [sp, #-16]!
    bl say
    .asciz "inline text\n"
    .balign 4
    bl say
    .asciz "again\n"
    .balign 4
    ldr x30, [sp], #16
    ret
say:
    mov x1, x30
    mov x2, #0
1:  ldrb w3, [x1, x2]
    add x2, x2, #1
    cbnz w3, 1b
    add x4, x1, x2
    add x4, x4, #3
    and x4, x4, #-4
    sub x2, x2, #1
    mov x0, #1
    mov x8, #64
    svc #0
    br x4

show:
    stp x0, x1, [sp, #-48]!
    stp x2, x3, [sp, #16]
    str x30, [sp, #32]
    adrp x2, line + 10
    add x2, x2, :lo12:line + 10
    mov w3, #10
    strb w3, [x2]
1:  udiv w1, w0, w3
    msub w4, w1, w3, w0
    add w4, w4, #48
    strb w4, [x2, #-1]!
    mov w0, w1
    cbnz w0, 1b
    mov x1, x2
    adrp x2, line + 11
    add x2, x2, :lo12:line + 11
    sub x2, x2, x1
    mov x0, #1
    mov x8, #64
    svc #0
    ldp x2, x3, [sp, #16]
    ldr x30, [sp, #32]
    ldp x0, x1, [sp], #48
    ret

    .bss
line: .space 12
