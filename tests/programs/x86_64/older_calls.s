# exit: 5
    .global _start
    .bss
room: .skip 128
status: .skip 4
    .balign 4
ends: .skip 8
    .data
file: .asciz "older.tmp"
said: .ascii "from the file\n"
SAID = . - said
child: .ascii "in the child\n"
CHILD = . - child
good: .ascii "ok\n"
wrong: .ascii "wrong\n"
parts: .long child, 7, child + 7, CHILD - 7
pair: .long 1, 1, 0, ends
message: .long 0, pair, 4, 0
    .text
check:
    # Says whether eax is what ecx holds.
    cmp %ecx, %eax
    mov $wrong, %ecx
    mov $6, %edx
    jne 1f
    mov $good, %ecx
    mov $3, %edx
1:  mov $4, %eax
    mov $1, %ebx
    int $0x80
    ret
_start:
    mov $8, %eax            # creat
    mov $file, %ebx
    mov $0600, %ecx
    int $0x80
    mov %eax, %esi
    mov $4, %eax
    mov %esi, %ebx
    mov $said, %ecx
    mov $SAID, %edx
    int $0x80
    mov $197, %eax          # fstat64
    mov %esi, %ebx
    mov $room, %ecx
    int $0x80
    mov room + 44, %eax
    mov $SAID, %ecx
    call check
    mov $6, %eax            # close
    mov %esi, %ebx
    int $0x80
    mov $5, %eax            # open
    mov $file, %ebx
    xor %ecx, %ecx
    int $0x80
    mov %eax, %ebx
    mov $3, %eax            # read
    mov $room, %ecx
    mov $128, %edx
    int $0x80
    mov %eax, %edx
    mov $4, %eax
    mov $1, %ebx
    int $0x80
    mov $10, %eax           # unlink
    mov $file, %ebx
    int $0x80
    xor %ecx, %ecx
    call check
    mov $10, %eax
    mov $file, %ebx
    int $0x80
    mov $-2, %ecx
    call check
    mov $77, %r12d
    mov $2, %eax            # fork
    int $0x80
    test %eax, %eax
    jnz parent
    mov $146, %eax          # writev
    mov $1, %ebx
    mov $parts, %ecx
    mov $2, %edx
    int $0x80
    mov $1, %eax
    lea -74(%r12), %ebx
    int $0x80
parent:
    mov %eax, %ebx
    mov %eax, %r13d
    mov $7, %eax            # waitpid
    mov $status, %ecx
    xor %edx, %edx
    int $0x80
    mov %r13d, %ecx
    call check
    mov status, %eax
    mov $0x300, %ecx
    call check
    mov $13, %eax           # time
    xor %ebx, %ebx
    int $0x80
    cmp $1600000000, %eax
    setg %al
    movzx %al, %eax
    mov $1, %ecx
    call check
    mov $20, %eax           # getpid
    int $0x80
    mov %eax, %ebx
    mov $37, %eax           # kill
    mov $0, %ecx
    int $0x80
    mov $0, %ecx
    call check
    mov $102, %eax          # socketcall: socketpair, send, recv
    mov $8, %ebx
    mov $pair, %ecx
    int $0x80
    mov $0, %ecx
    call check
    mov ends, %eax
    mov %eax, message
    mov $102, %eax
    mov $9, %ebx
    mov $message, %ecx
    int $0x80
    mov $4, %ecx
    call check
    mov ends+4, %eax
    mov %eax, message
    movl $status, message+4
    mov $102, %eax
    mov $10, %ebx
    mov $message, %ecx
    int $0x80
    mov $4, %ecx
    call check
    mov status, %eax
    mov pair, %ecx
    call check
    mov $1, %eax
    mov $5, %ebx
    int $0x80
