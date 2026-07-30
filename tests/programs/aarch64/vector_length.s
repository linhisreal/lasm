# exit: 0
// `prctl` asks for vector lengths, and prints what it and `cntb` say after each.
.arch armv9-a+sve
.text
.global _start
_start:
    ldr x19, =values
    ldr x20, =out
    mov x0, #51
    bl call
    mov x0, #64
    bl call
1:  ldr x21, [x19], #8
    cmn x21, #2
    b.eq 2f
    mov x0, #50
    bl call
    mov x0, #51
    bl call
    mov x0, #63
    bl call
    mov x0, #64
    bl call
    b 1b
2:  ldr x19, =out
3:  cmp x19, x20
    b.eq 5f
    ldr x3, [x19], #8
    ldr x4, =line
    mov x5, #4
4:  sub x5, x5, #1
    lsl x6, x5, #2
    lsr x6, x3, x6
    and x6, x6, #15
    cmp x6, #10
    add x7, x6, #48
    add x8, x6, #87
    csel x7, x7, x8, lt
    strb w7, [x4], #1
    cbnz x5, 4b
    tst x19, #15
    mov w7, #32
    mov w8, #10
    csel w7, w7, w8, ne
    strb w7, [x4]
    mov x0, #1
    ldr x1, =line
    mov x2, #5
    mov x8, #64
    svc #0
    b 3b
5:  mov x0, #0
    mov x8, #93
    svc #0
call:
    mov x1, x21
    mov x2, #0
    mov x3, #0
    mov x4, #0
    mov x8, #167
    svc #0
    str x0, [x20], #8
    cntb x0
    str x0, [x20], #8
    ret
.data
values: .quad 16, 17, 32, 256, 8192, 8208, 8, -1, 0x80010, 0x100000010, 32, -2
.bss
out: .zero 4096
line: .zero 8
