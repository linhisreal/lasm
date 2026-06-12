# exit: 41
// Constants from .equ, .set and `=`, and lengths counted from `.`.
.equ SYS_write, 64
.set SYS_exit, SYS_write + 29
STDOUT = 1
.equ FLAGS, 1 << 6 | 2          // 66
.equ MASK, ~0 & 0xF ^ 5         // 10
.data
msg: .ascii "hello\n"
len = . - msg
.equ half, (msg_end - msg) / 2
msg_end:
table: .word 5, 6, 7, COUNT
buffer: .skip SIZE * 2
buffer_end:
.set SIZE, 8
.equ COUNT, 3
.text
.global _start
_start:
    mov x0, #STDOUT
    ldr x1, =msg
    mov x2, len
    mov x8, SYS_write
    svc #0
    mov x0, STDOUT
    ldr x1, =msg
    mov x2, #half
    mov x8, #SYS_write
    svc #0
    adr x1, newline
    mov x0, #1
    mov x2, #(newline_end - newline)
    svc #0
    ldr x3, =table
    ldr w0, [x3, #4*COUNT]      // 3
    ldr w4, [x3], #COUNT + 1
    add w0, w0, w4, lsl #(COUNT - 1) // 23
    add w0, w0, #buffer_end - buffer // 39
    .set STEP, 1
    add w0, w0, #STEP           // 40
    .set STEP, 11
    add w0, w0, #STEP           // 51
    sub w0, w0, #MASK           // 41
    cmp w0, #FLAGS
    b.ge 1f
    mov x8, #SYS_exit
    svc #0
1:  mov x0, #1
    mov x8, #SYS_exit
    svc #0
newline: .ascii "!\n"
newline_end:
