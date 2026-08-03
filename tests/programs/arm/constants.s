# exit: 41
@ Constants from .equ, .set and `=`, and lengths counted from `.`.
.syntax unified
.arch armv7-a
.equ SYS_write, 4
.set SYS_exit, SYS_write - 3
STDOUT = 1
.data
msg: .ascii "hello\n"
len = . - msg
.equ half, (msg_end - msg) / 2
msg_end:
.p2align 2
table: .word 5, 6, 7, COUNT
buffer: .skip SIZE * 2
buffer_end:
.set SIZE, 8
.equ COUNT, 3
.text
.global _start
_start:
    mov r0, #STDOUT
    ldr r1, =msg
    mov r2, #len
    mov r7, #SYS_write
    svc #0
    adr r8, thumb + 1
    bx r8
.thumb
.thumb_func
thumb:
    movs r0, #STDOUT
    ldr r1, =msg
    movs r2, #half
    movs r7, #SYS_write
    svc #0
    ldr r3, =table
    ldr r0, [r3, #4*COUNT]      @ 3
    ldr r4, [r3], #COUNT + 1
    add r0, r0, r4, lsl #(COUNT - 1) @ 23
    add r0, r0, #buffer_end - buffer @ 39
    .set STEP, 1
    adds r0, #STEP              @ 40
    .set STEP, 3
    adds r0, #STEP              @ 43
    subs r0, #1 << 1            @ 41
    movs r7, #SYS_exit
    svc #0
