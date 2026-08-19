# exit: 0
    .arch armv9-a+cssc
    .data
    .p2align 4
line: .ascii "0000000000000000\n"

    .text
    .global _start
_start:
    ldr x3, =0x0
    abs x0, x3
    bl show
    ldr x3, =0x0
    cnt x0, x3
    bl show
    ldr x3, =0x0
    ctz x0, x3
    bl show
    ldr x3, =0x0
    abs w0, w3
    bl show
    ldr x3, =0x0
    cnt w0, w3
    bl show
    ldr x3, =0x0
    ctz w0, w3
    bl show
    ldr x3, =0x1
    abs x0, x3
    bl show
    ldr x3, =0x1
    cnt x0, x3
    bl show
    ldr x3, =0x1
    ctz x0, x3
    bl show
    ldr x3, =0x1
    abs w0, w3
    bl show
    ldr x3, =0x1
    cnt w0, w3
    bl show
    ldr x3, =0x1
    ctz w0, w3
    bl show
    ldr x3, =0xffffffffffffffff
    abs x0, x3
    bl show
    ldr x3, =0xffffffffffffffff
    cnt x0, x3
    bl show
    ldr x3, =0xffffffffffffffff
    ctz x0, x3
    bl show
    ldr x3, =0xffffffffffffffff
    abs w0, w3
    bl show
    ldr x3, =0xffffffffffffffff
    cnt w0, w3
    bl show
    ldr x3, =0xffffffffffffffff
    ctz w0, w3
    bl show
    ldr x3, =0x8000000000000000
    abs x0, x3
    bl show
    ldr x3, =0x8000000000000000
    cnt x0, x3
    bl show
    ldr x3, =0x8000000000000000
    ctz x0, x3
    bl show
    ldr x3, =0x8000000000000000
    abs w0, w3
    bl show
    ldr x3, =0x8000000000000000
    cnt w0, w3
    bl show
    ldr x3, =0x8000000000000000
    ctz w0, w3
    bl show
    ldr x3, =0x7fffffffffffffff
    abs x0, x3
    bl show
    ldr x3, =0x7fffffffffffffff
    cnt x0, x3
    bl show
    ldr x3, =0x7fffffffffffffff
    ctz x0, x3
    bl show
    ldr x3, =0x7fffffffffffffff
    abs w0, w3
    bl show
    ldr x3, =0x7fffffffffffffff
    cnt w0, w3
    bl show
    ldr x3, =0x7fffffffffffffff
    ctz w0, w3
    bl show
    ldr x3, =0x80000000
    abs x0, x3
    bl show
    ldr x3, =0x80000000
    cnt x0, x3
    bl show
    ldr x3, =0x80000000
    ctz x0, x3
    bl show
    ldr x3, =0x80000000
    abs w0, w3
    bl show
    ldr x3, =0x80000000
    cnt w0, w3
    bl show
    ldr x3, =0x80000000
    ctz w0, w3
    bl show
    ldr x3, =0x7fffffff
    abs x0, x3
    bl show
    ldr x3, =0x7fffffff
    cnt x0, x3
    bl show
    ldr x3, =0x7fffffff
    ctz x0, x3
    bl show
    ldr x3, =0x7fffffff
    abs w0, w3
    bl show
    ldr x3, =0x7fffffff
    cnt w0, w3
    bl show
    ldr x3, =0x7fffffff
    ctz w0, w3
    bl show
    ldr x3, =0xffffffff
    abs x0, x3
    bl show
    ldr x3, =0xffffffff
    cnt x0, x3
    bl show
    ldr x3, =0xffffffff
    ctz x0, x3
    bl show
    ldr x3, =0xffffffff
    abs w0, w3
    bl show
    ldr x3, =0xffffffff
    cnt w0, w3
    bl show
    ldr x3, =0xffffffff
    ctz w0, w3
    bl show
    ldr x3, =0xffffffff80000000
    abs x0, x3
    bl show
    ldr x3, =0xffffffff80000000
    cnt x0, x3
    bl show
    ldr x3, =0xffffffff80000000
    ctz x0, x3
    bl show
    ldr x3, =0xffffffff80000000
    abs w0, w3
    bl show
    ldr x3, =0xffffffff80000000
    cnt w0, w3
    bl show
    ldr x3, =0xffffffff80000000
    ctz w0, w3
    bl show
    ldr x3, =0x123456789abcdef
    abs x0, x3
    bl show
    ldr x3, =0x123456789abcdef
    cnt x0, x3
    bl show
    ldr x3, =0x123456789abcdef
    ctz x0, x3
    bl show
    ldr x3, =0x123456789abcdef
    abs w0, w3
    bl show
    ldr x3, =0x123456789abcdef
    cnt w0, w3
    bl show
    ldr x3, =0x123456789abcdef
    ctz w0, w3
    bl show
    ldr x3, =0xf0
    abs x0, x3
    bl show
    ldr x3, =0xf0
    cnt x0, x3
    bl show
    ldr x3, =0xf0
    ctz x0, x3
    bl show
    ldr x3, =0xf0
    abs w0, w3
    bl show
    ldr x3, =0xf0
    cnt w0, w3
    bl show
    ldr x3, =0xf0
    ctz w0, w3
    bl show
    ldr x3, =0x100000000
    abs x0, x3
    bl show
    ldr x3, =0x100000000
    cnt x0, x3
    bl show
    ldr x3, =0x100000000
    ctz x0, x3
    bl show
    ldr x3, =0x100000000
    abs w0, w3
    bl show
    ldr x3, =0x100000000
    cnt w0, w3
    bl show
    ldr x3, =0x100000000
    ctz w0, w3
    bl show
    ldr x3, =0x123456789abcdef
    ldr x4, =0x7fffffffffffffff
    smax x0, x3, x4
    bl show
    ldr x3, =0x123456789abcdef
    ldr x4, =0x7fffffffffffffff
    smin x0, x3, x4
    bl show
    ldr x3, =0x123456789abcdef
    ldr x4, =0x7fffffffffffffff
    umax x0, x3, x4
    bl show
    ldr x3, =0x123456789abcdef
    ldr x4, =0x7fffffffffffffff
    umin x0, x3, x4
    bl show
    ldr x3, =0x123456789abcdef
    ldr x4, =0x7fffffffffffffff
    smax w0, w3, w4
    bl show
    ldr x3, =0x123456789abcdef
    ldr x4, =0x7fffffffffffffff
    smin w0, w3, w4
    bl show
    ldr x3, =0x123456789abcdef
    ldr x4, =0x7fffffffffffffff
    umax w0, w3, w4
    bl show
    ldr x3, =0x123456789abcdef
    ldr x4, =0x7fffffffffffffff
    umin w0, w3, w4
    bl show
    ldr x3, =0x100000000
    ldr x4, =0x80000000
    smax x0, x3, x4
    bl show
    ldr x3, =0x100000000
    ldr x4, =0x80000000
    smin x0, x3, x4
    bl show
    ldr x3, =0x100000000
    ldr x4, =0x80000000
    umax x0, x3, x4
    bl show
    ldr x3, =0x100000000
    ldr x4, =0x80000000
    umin x0, x3, x4
    bl show
    ldr x3, =0x100000000
    ldr x4, =0x80000000
    smax w0, w3, w4
    bl show
    ldr x3, =0x100000000
    ldr x4, =0x80000000
    smin w0, w3, w4
    bl show
    ldr x3, =0x100000000
    ldr x4, =0x80000000
    umax w0, w3, w4
    bl show
    ldr x3, =0x100000000
    ldr x4, =0x80000000
    umin w0, w3, w4
    bl show
    ldr x3, =0x100000000
    ldr x4, =0x100000000
    smax x0, x3, x4
    bl show
    ldr x3, =0x100000000
    ldr x4, =0x100000000
    smin x0, x3, x4
    bl show
    ldr x3, =0x100000000
    ldr x4, =0x100000000
    umax x0, x3, x4
    bl show
    ldr x3, =0x100000000
    ldr x4, =0x100000000
    umin x0, x3, x4
    bl show
    ldr x3, =0x100000000
    ldr x4, =0x100000000
    smax w0, w3, w4
    bl show
    ldr x3, =0x100000000
    ldr x4, =0x100000000
    smin w0, w3, w4
    bl show
    ldr x3, =0x100000000
    ldr x4, =0x100000000
    umax w0, w3, w4
    bl show
    ldr x3, =0x100000000
    ldr x4, =0x100000000
    umin w0, w3, w4
    bl show
    ldr x3, =0xf0
    ldr x4, =0xffffffff80000000
    smax x0, x3, x4
    bl show
    ldr x3, =0xf0
    ldr x4, =0xffffffff80000000
    smin x0, x3, x4
    bl show
    ldr x3, =0xf0
    ldr x4, =0xffffffff80000000
    umax x0, x3, x4
    bl show
    ldr x3, =0xf0
    ldr x4, =0xffffffff80000000
    umin x0, x3, x4
    bl show
    ldr x3, =0xf0
    ldr x4, =0xffffffff80000000
    smax w0, w3, w4
    bl show
    ldr x3, =0xf0
    ldr x4, =0xffffffff80000000
    smin w0, w3, w4
    bl show
    ldr x3, =0xf0
    ldr x4, =0xffffffff80000000
    umax w0, w3, w4
    bl show
    ldr x3, =0xf0
    ldr x4, =0xffffffff80000000
    umin w0, w3, w4
    bl show
    ldr x3, =0x0
    ldr x4, =0xffffffff
    smax x0, x3, x4
    bl show
    ldr x3, =0x0
    ldr x4, =0xffffffff
    smin x0, x3, x4
    bl show
    ldr x3, =0x0
    ldr x4, =0xffffffff
    umax x0, x3, x4
    bl show
    ldr x3, =0x0
    ldr x4, =0xffffffff
    umin x0, x3, x4
    bl show
    ldr x3, =0x0
    ldr x4, =0xffffffff
    smax w0, w3, w4
    bl show
    ldr x3, =0x0
    ldr x4, =0xffffffff
    smin w0, w3, w4
    bl show
    ldr x3, =0x0
    ldr x4, =0xffffffff
    umax w0, w3, w4
    bl show
    ldr x3, =0x0
    ldr x4, =0xffffffff
    umin w0, w3, w4
    bl show
    ldr x3, =0x8000000000000000
    ldr x4, =0xf0
    smax x0, x3, x4
    bl show
    ldr x3, =0x8000000000000000
    ldr x4, =0xf0
    smin x0, x3, x4
    bl show
    ldr x3, =0x8000000000000000
    ldr x4, =0xf0
    umax x0, x3, x4
    bl show
    ldr x3, =0x8000000000000000
    ldr x4, =0xf0
    umin x0, x3, x4
    bl show
    ldr x3, =0x8000000000000000
    ldr x4, =0xf0
    smax w0, w3, w4
    bl show
    ldr x3, =0x8000000000000000
    ldr x4, =0xf0
    smin w0, w3, w4
    bl show
    ldr x3, =0x8000000000000000
    ldr x4, =0xf0
    umax w0, w3, w4
    bl show
    ldr x3, =0x8000000000000000
    ldr x4, =0xf0
    umin w0, w3, w4
    bl show
    ldr x3, =0x0
    ldr x4, =0xffffffffffffffff
    smax x0, x3, x4
    bl show
    ldr x3, =0x0
    ldr x4, =0xffffffffffffffff
    smin x0, x3, x4
    bl show
    ldr x3, =0x0
    ldr x4, =0xffffffffffffffff
    umax x0, x3, x4
    bl show
    ldr x3, =0x0
    ldr x4, =0xffffffffffffffff
    umin x0, x3, x4
    bl show
    ldr x3, =0x0
    ldr x4, =0xffffffffffffffff
    smax w0, w3, w4
    bl show
    ldr x3, =0x0
    ldr x4, =0xffffffffffffffff
    smin w0, w3, w4
    bl show
    ldr x3, =0x0
    ldr x4, =0xffffffffffffffff
    umax w0, w3, w4
    bl show
    ldr x3, =0x0
    ldr x4, =0xffffffffffffffff
    umin w0, w3, w4
    bl show
    ldr x3, =0x1
    ldr x4, =0x80000000
    smax x0, x3, x4
    bl show
    ldr x3, =0x1
    ldr x4, =0x80000000
    smin x0, x3, x4
    bl show
    ldr x3, =0x1
    ldr x4, =0x80000000
    umax x0, x3, x4
    bl show
    ldr x3, =0x1
    ldr x4, =0x80000000
    umin x0, x3, x4
    bl show
    ldr x3, =0x1
    ldr x4, =0x80000000
    smax w0, w3, w4
    bl show
    ldr x3, =0x1
    ldr x4, =0x80000000
    smin w0, w3, w4
    bl show
    ldr x3, =0x1
    ldr x4, =0x80000000
    umax w0, w3, w4
    bl show
    ldr x3, =0x1
    ldr x4, =0x80000000
    umin w0, w3, w4
    bl show
    ldr x3, =0xffffffff
    ldr x4, =0x8000000000000000
    smax x0, x3, x4
    bl show
    ldr x3, =0xffffffff
    ldr x4, =0x8000000000000000
    smin x0, x3, x4
    bl show
    ldr x3, =0xffffffff
    ldr x4, =0x8000000000000000
    umax x0, x3, x4
    bl show
    ldr x3, =0xffffffff
    ldr x4, =0x8000000000000000
    umin x0, x3, x4
    bl show
    ldr x3, =0xffffffff
    ldr x4, =0x8000000000000000
    smax w0, w3, w4
    bl show
    ldr x3, =0xffffffff
    ldr x4, =0x8000000000000000
    smin w0, w3, w4
    bl show
    ldr x3, =0xffffffff
    ldr x4, =0x8000000000000000
    umax w0, w3, w4
    bl show
    ldr x3, =0xffffffff
    ldr x4, =0x8000000000000000
    umin w0, w3, w4
    bl show
    ldr x3, =0x7fffffff
    ldr x4, =0xffffffff80000000
    smax x0, x3, x4
    bl show
    ldr x3, =0x7fffffff
    ldr x4, =0xffffffff80000000
    smin x0, x3, x4
    bl show
    ldr x3, =0x7fffffff
    ldr x4, =0xffffffff80000000
    umax x0, x3, x4
    bl show
    ldr x3, =0x7fffffff
    ldr x4, =0xffffffff80000000
    umin x0, x3, x4
    bl show
    ldr x3, =0x7fffffff
    ldr x4, =0xffffffff80000000
    smax w0, w3, w4
    bl show
    ldr x3, =0x7fffffff
    ldr x4, =0xffffffff80000000
    smin w0, w3, w4
    bl show
    ldr x3, =0x7fffffff
    ldr x4, =0xffffffff80000000
    umax w0, w3, w4
    bl show
    ldr x3, =0x7fffffff
    ldr x4, =0xffffffff80000000
    umin w0, w3, w4
    bl show
    ldr x3, =0x1
    ldr x4, =0x123456789abcdef
    smax x0, x3, x4
    bl show
    ldr x3, =0x1
    ldr x4, =0x123456789abcdef
    smin x0, x3, x4
    bl show
    ldr x3, =0x1
    ldr x4, =0x123456789abcdef
    umax x0, x3, x4
    bl show
    ldr x3, =0x1
    ldr x4, =0x123456789abcdef
    umin x0, x3, x4
    bl show
    ldr x3, =0x1
    ldr x4, =0x123456789abcdef
    smax w0, w3, w4
    bl show
    ldr x3, =0x1
    ldr x4, =0x123456789abcdef
    smin w0, w3, w4
    bl show
    ldr x3, =0x1
    ldr x4, =0x123456789abcdef
    umax w0, w3, w4
    bl show
    ldr x3, =0x1
    ldr x4, =0x123456789abcdef
    umin w0, w3, w4
    bl show
    ldr x3, =0x8000000000000000
    ldr x4, =0x0
    smax x0, x3, x4
    bl show
    ldr x3, =0x8000000000000000
    ldr x4, =0x0
    smin x0, x3, x4
    bl show
    ldr x3, =0x8000000000000000
    ldr x4, =0x0
    umax x0, x3, x4
    bl show
    ldr x3, =0x8000000000000000
    ldr x4, =0x0
    umin x0, x3, x4
    bl show
    ldr x3, =0x8000000000000000
    ldr x4, =0x0
    smax w0, w3, w4
    bl show
    ldr x3, =0x8000000000000000
    ldr x4, =0x0
    smin w0, w3, w4
    bl show
    ldr x3, =0x8000000000000000
    ldr x4, =0x0
    umax w0, w3, w4
    bl show
    ldr x3, =0x8000000000000000
    ldr x4, =0x0
    umin w0, w3, w4
    bl show
    b 9f
    .ltorg
9:
    ldr x3, =0x100000000
    smax x0, x3, #-1
    bl show
    ldr x3, =0x100000000
    smin x0, x3, #-1
    bl show
    ldr x3, =0x100000000
    umax x0, x3, #1
    bl show
    ldr x3, =0x100000000
    umin x0, x3, #255
    bl show
    ldr x3, =0x100000000
    smax w0, w3, #0
    bl show
    ldr x3, =0x100000000
    smin w0, w3, #-128
    bl show
    ldr x3, =0x100000000
    umax w0, w3, #128
    bl show
    ldr x3, =0x100000000
    umin w0, w3, #255
    bl show
    ldr x3, =0x7fffffff
    smax x0, x3, #-1
    bl show
    ldr x3, =0x7fffffff
    smin x0, x3, #-1
    bl show
    ldr x3, =0x7fffffff
    umax x0, x3, #128
    bl show
    ldr x3, =0x7fffffff
    umin x0, x3, #0
    bl show
    ldr x3, =0x7fffffff
    smax w0, w3, #0
    bl show
    ldr x3, =0x7fffffff
    smin w0, w3, #0
    bl show
    ldr x3, =0x7fffffff
    umax w0, w3, #0
    bl show
    ldr x3, =0x7fffffff
    umin w0, w3, #128
    bl show
    ldr x3, =0xffffffffffffffff
    smax x0, x3, #-128
    bl show
    ldr x3, =0xffffffffffffffff
    smin x0, x3, #0
    bl show
    ldr x3, =0xffffffffffffffff
    umax x0, x3, #128
    bl show
    ldr x3, =0xffffffffffffffff
    umin x0, x3, #128
    bl show
    ldr x3, =0xffffffffffffffff
    smax w0, w3, #1
    bl show
    ldr x3, =0xffffffffffffffff
    smin w0, w3, #0
    bl show
    ldr x3, =0xffffffffffffffff
    umax w0, w3, #1
    bl show
    ldr x3, =0xffffffffffffffff
    umin w0, w3, #255
    bl show
    ldr x3, =0xffffffffffffffff
    smax x0, x3, #1
    bl show
    ldr x3, =0xffffffffffffffff
    smin x0, x3, #-1
    bl show
    ldr x3, =0xffffffffffffffff
    umax x0, x3, #0
    bl show
    ldr x3, =0xffffffffffffffff
    umin x0, x3, #128
    bl show
    ldr x3, =0xffffffffffffffff
    smax w0, w3, #-128
    bl show
    ldr x3, =0xffffffffffffffff
    smin w0, w3, #0
    bl show
    ldr x3, =0xffffffffffffffff
    umax w0, w3, #255
    bl show
    ldr x3, =0xffffffffffffffff
    umin w0, w3, #0
    bl show
    ldr x3, =0xffffffffffffffff
    smax x0, x3, #127
    bl show
    ldr x3, =0xffffffffffffffff
    smin x0, x3, #1
    bl show
    ldr x3, =0xffffffffffffffff
    umax x0, x3, #128
    bl show
    ldr x3, =0xffffffffffffffff
    umin x0, x3, #255
    bl show
    ldr x3, =0xffffffffffffffff
    smax w0, w3, #127
    bl show
    ldr x3, =0xffffffffffffffff
    smin w0, w3, #-128
    bl show
    ldr x3, =0xffffffffffffffff
    umax w0, w3, #255
    bl show
    ldr x3, =0xffffffffffffffff
    umin w0, w3, #0
    bl show
    ldr x3, =0x123456789abcdef
    smax x0, x3, #-1
    bl show
    ldr x3, =0x123456789abcdef
    smin x0, x3, #127
    bl show
    ldr x3, =0x123456789abcdef
    umax x0, x3, #1
    bl show
    ldr x3, =0x123456789abcdef
    umin x0, x3, #0
    bl show
    ldr x3, =0x123456789abcdef
    smax w0, w3, #-1
    bl show
    ldr x3, =0x123456789abcdef
    smin w0, w3, #1
    bl show
    ldr x3, =0x123456789abcdef
    umax w0, w3, #128
    bl show
    ldr x3, =0x123456789abcdef
    umin w0, w3, #128
    bl show
    ldr x3, =0xffffffffffffffff
    smax x0, x3, #127
    bl show
    ldr x3, =0xffffffffffffffff
    smin x0, x3, #0
    bl show
    ldr x3, =0xffffffffffffffff
    umax x0, x3, #255
    bl show
    ldr x3, =0xffffffffffffffff
    umin x0, x3, #0
    bl show
    ldr x3, =0xffffffffffffffff
    smax w0, w3, #127
    bl show
    ldr x3, =0xffffffffffffffff
    smin w0, w3, #0
    bl show
    ldr x3, =0xffffffffffffffff
    umax w0, w3, #128
    bl show
    ldr x3, =0xffffffffffffffff
    umin w0, w3, #0
    bl show
    ldr x3, =0x0
    smax x0, x3, #1
    bl show
    ldr x3, =0x0
    smin x0, x3, #-128
    bl show
    ldr x3, =0x0
    umax x0, x3, #1
    bl show
    ldr x3, =0x0
    umin x0, x3, #128
    bl show
    ldr x3, =0x0
    smax w0, w3, #127
    bl show
    ldr x3, =0x0
    smin w0, w3, #127
    bl show
    ldr x3, =0x0
    umax w0, w3, #128
    bl show
    ldr x3, =0x0
    umin w0, w3, #1
    bl show
    ldr x3, =0x8000000000000000
    smax x0, x3, #0
    bl show
    ldr x3, =0x8000000000000000
    smin x0, x3, #0
    bl show
    ldr x3, =0x8000000000000000
    umax x0, x3, #0
    bl show
    ldr x3, =0x8000000000000000
    umin x0, x3, #128
    bl show
    ldr x3, =0x8000000000000000
    smax w0, w3, #0
    bl show
    ldr x3, =0x8000000000000000
    smin w0, w3, #0
    bl show
    ldr x3, =0x8000000000000000
    umax w0, w3, #1
    bl show
    ldr x3, =0x8000000000000000
    umin w0, w3, #0
    bl show
    ldr x3, =0xffffffffffffffff
    smax x0, x3, #-1
    bl show
    ldr x3, =0xffffffffffffffff
    smin x0, x3, #0
    bl show
    ldr x3, =0xffffffffffffffff
    umax x0, x3, #255
    bl show
    ldr x3, =0xffffffffffffffff
    umin x0, x3, #1
    bl show
    ldr x3, =0xffffffffffffffff
    smax w0, w3, #-128
    bl show
    ldr x3, =0xffffffffffffffff
    smin w0, w3, #-128
    bl show
    ldr x3, =0xffffffffffffffff
    umax w0, w3, #255
    bl show
    ldr x3, =0xffffffffffffffff
    umin w0, w3, #0
    bl show
    ldr x3, =0x7fffffffffffffff
    smax x0, x3, #-1
    bl show
    ldr x3, =0x7fffffffffffffff
    smin x0, x3, #127
    bl show
    ldr x3, =0x7fffffffffffffff
    umax x0, x3, #128
    bl show
    ldr x3, =0x7fffffffffffffff
    umin x0, x3, #128
    bl show
    ldr x3, =0x7fffffffffffffff
    smax w0, w3, #1
    bl show
    ldr x3, =0x7fffffffffffffff
    smin w0, w3, #1
    bl show
    ldr x3, =0x7fffffffffffffff
    umax w0, w3, #1
    bl show
    ldr x3, =0x7fffffffffffffff
    umin w0, w3, #0
    bl show
    ldr x3, =0x8000000000000000
    smax x0, x3, #-128
    bl show
    ldr x3, =0x8000000000000000
    smin x0, x3, #1
    bl show
    ldr x3, =0x8000000000000000
    umax x0, x3, #128
    bl show
    ldr x3, =0x8000000000000000
    umin x0, x3, #1
    bl show
    ldr x3, =0x8000000000000000
    smax w0, w3, #-1
    bl show
    ldr x3, =0x8000000000000000
    smin w0, w3, #127
    bl show
    ldr x3, =0x8000000000000000
    umax w0, w3, #1
    bl show
    ldr x3, =0x8000000000000000
    umin w0, w3, #255
    bl show
    mov x0, #0
    mov x8, #93
    svc #0

show:
    mov x10, #16
    ldr x11, =line
1:  sub x10, x10, #1
    and x12, x0, #15
    cmp x12, #10
    add x13, x12, #48
    add x14, x12, #87
    csel x12, x13, x14, lo
    strb w12, [x11, x10]
    lsr x0, x0, #4
    cbnz x10, 1b
    mov x0, #1
    mov x1, x11
    mov x2, #17
    mov x8, #64
    svc #0
    ret
