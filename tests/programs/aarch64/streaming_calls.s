# exit: 0
    .arch armv9-a+sme
    .data
from:
    .ascii "The quick brown fox jumps\n"
    .bss
to:
    .skip 40
    .text
    .global main
main:
    str x30, [sp, #-16]!
    smstart sm
    ldr x0, =to
    ldr x1, =from
    mov x2, #26
    bl __arm_sc_memcpy
    add x0, x0, #4
    ldr x1, =to
    mov x2, #21
    bl __arm_sc_memmove
    ldr x0, =to
    mov w1, #0x12d
    mov x2, #3
    bl __arm_sc_memset
    mov w1, #'q'
    mov x2, #25
    bl __arm_sc_memchr
    mov w1, #'Q'
    strb w1, [x0]
    ldr x0, =to
    mov w1, #'z'
    mov x2, #25
    bl __arm_sc_memchr
    mov x19, x0
    bl __arm_sme_state
    ldr x2, =0xc000000000000001
    sub x20, x0, x2
    bl __arm_get_current_vg
    sub x21, x0, #2
    smstop sm
    mov x0, #1
    ldr x1, =to
    mov x2, #26
    mov x8, #64
    svc #0
    orr x0, x19, x20
    orr x0, x0, x21
    orr x0, x0, x1, lsr #32
    ldr x30, [sp], #16
    ret
