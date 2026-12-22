# exit: 7
# Literal pools, returns that skip words and jumps through computed addresses; from qemu-aarch64.
    .text
    .global main
    .type main, %function
main:
    str x30, [sp, #-16]!
    mov w19, #0
1:  mov w1, w19
    adr x0, cases
    bl dispatch
    bl show
    add w19, w19, #1
    cmp w19, #4
    b.lo 1b
    bl skipper
    mov w0, #1111      // skipped
    bl show
    bl word_after
    .word 4321
    bl show
    bl var_skip
    .word 2
    .word 5, 6
    bl show
    // pools
    ldr x1, =0x1122334455667788
    ldr w2, =0x99aabbcc
    ldr d3, =0x4008000000000000
    ldr s4, =0x40400000
    ldrsw x5, =-3
    ldr q6, =77
    ldr x7, =cases
    b 2f
    .word 1
    .ltorg
pool_end:
2:  adr x9, pool_end
    ldr w0, [x9, #-16]
    bl show
    ldr w0, [x9, #-36]
    bl show
    ldr w0, [x9, #-60]
    bl show
    lsr x0, x1, #32
    bl show
    mov w0, w2
    bl show
    fcvtzs w0, d3
    bl show
    fcvtzs w0, s4
    bl show
    lsr x0, x5, #32
    bl show
    umov w0, v6.s[0]
    bl show
    adr x8, cases
    sub x0, x7, x8
    bl show
    ldr x3, far
    blr x3
    bl show
    adr x3, thumbs
    mov x4, #2
    ldr x5, [x3, x4, lsl #3]
    blr x5
    bl show
    ldr x5, [x3, #-8]!
    blr x5
    bl show
    adr x16, back
    b go
    .ascii "abc"
    .balign 4
back:
    bl show
    adr x3, 4f
    ldrh w4, [x3, #2]
    adr x5, 5f
    add x5, x5, w4, uxth #2
    br x5
4:  .hword (5f-5f)>>2, (6f-5f)>>2
5:  mov w0, #1
    bl show
6:  mov w0, #2
    bl show
    mov x0, #3
    mov x10, x0
7:  adr x11, 8f
    sub x11, x11, x10, lsl #3
    br x11
    add w0, w0, #1
    nop
    add w0, w0, #1
    nop
    add w0, w0, #1
    nop
8:  bl show
    ldr w0, tail
    bl show
    ldp w0, w1, [x9]
    ldr x30, [sp], #16
    mov w0, #7
    ret
go: mov w0, #55
    br x16
far: .xword cases + 8
    .xword cases + 24
thumbs: .xword cases, cases + 8, cases + 16

cases:
    mov w0, #10
    ret
    mov w0, #11
    ret
    mov w0, #12
    ret
    mov w0, #13
    ret
    .type dispatch, %function
dispatch:
    add x0, x0, x1, lsl #3
    br x0
skipper:
    mov w0, #2222
    add x30, x30, #4
    ret
word_after:
    ldr w0, [x30], #4
    ret
var_skip:
    ldr w1, [x30]
    ldr w0, [x30, #8]
    add x30, x30, w1, uxtw #2
    add x30, x30, #4
    ret
    .section .text.other, "ax"
show:
    stp x0, x1, [sp, #-48]!
    stp x2, x3, [sp, #16]
    stp x30, x4, [sp, #32]
    ldr x2, =line + 10
    mov w3, #10
    strb w3, [x2]
1:  udiv w1, w0, w3
    msub w4, w1, w3, w0
    add w4, w4, #48
    strb w4, [x2, #-1]!
    mov w0, w1
    cbnz w0, 1b
    mov x1, x2
    ldr x2, =line + 11
    sub x2, x2, x1
    mov x0, #1
    str x8, [sp, #-16]!
    mov x8, #64
    svc #0
    ldr x8, [sp], #16
    ldp x2, x3, [sp, #16]
    ldp x30, x4, [sp, #32]
    ldp x0, x1, [sp], #48
    ret
    .data
    .word 1
tail2: .word 5
    .text
tail: .word 31337
    .bss
line: .space 12
