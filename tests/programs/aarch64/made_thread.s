// The thread pointer in the program's own code and in code it writes.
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
    mrs x0, tpidr_el0
    bl show                     // 0

    // mrs x0, tpidr_el0; msr tpidr_el0, x1; ret
    ldr w1, =0xd53bd040
    ldr w2, =0xd51bd041
    ldr w3, =0xd65f03c0
    stp w1, w2, [x19]
    str w3, [x19, #8]
    dc cvau, x19
    dsb ish
    ic ivau, x19
    dsb ish
    isb

    ldr x1, =0x1234500000000
    msr tpidr_el0, x1
    mov x1, #77
    blr x19
    lsr x0, x0, #32
    bl show                     // 0x12345
    mrs x0, tpidr_el0
    bl show                     // 77
    mov x0, #0
    mov x8, #93
    svc #0

// Prints x0 in decimal.
show:
    sub sp, sp, #32
    add x1, sp, #32
    mov w3, #10
    strb w3, [x1, #-1]!
    mov x4, #1
1:  udiv x2, x0, x3
    msub x5, x2, x3, x0
    add w5, w5, #48
    strb w5, [x1, #-1]!
    add x4, x4, #1
    mov x0, x2
    cbnz x0, 1b
    mov x0, #1
    mov x2, x4
    mov x8, #64
    svc #0
    add sp, sp, #32
    ret
