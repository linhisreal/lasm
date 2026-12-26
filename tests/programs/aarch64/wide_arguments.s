# exit: 22
    .text
    .globl main
main:
    // pread64 at -1, which is EINVAL only if both words of the offset arrive.
    mov x0, #-100
    adrp x1, name
    add x1, x1, :lo12:name
    mov x2, #0x42
    mov x3, #0x1b6
    mov x8, #56
    svc #0
    adrp x1, room
    add x1, x1, :lo12:room
    mov x2, #4
    mov x3, #-1
    mov x8, #67
    svc #0
    neg x0, x0
    ret

    .section .rodata
name:
    .asciz "/tmp/f"
    .bss
room:
    .zero 8
