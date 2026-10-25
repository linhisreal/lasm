# exit: 2
# open, write, lseek, rename, read and unlink with x86-64's own numbers.
.globl _start
.text
_start:
    lea old(%rip), %rdi
    mov $0x42, %esi             # O_RDWR | O_CREAT
    mov $0x1b4, %edx
    mov $2, %eax
    syscall
    mov %rax, %rbx
    mov %rbx, %rdi
    lea text(%rip), %rsi
    mov $12, %edx
    mov $1, %eax
    syscall
    mov %rbx, %rdi
    mov $-6, %rsi
    mov $2, %edx                # SEEK_END
    mov $8, %eax
    syscall
    cmp $6, %rax
    jne 1f
    lea old(%rip), %rdi
    lea new(%rip), %rsi
    mov $82, %eax
    syscall
    mov %rbx, %rdi
    lea room(%rip), %rsi
    mov $100, %edx
    xor %eax, %eax
    syscall
    mov %rax, %rdx
    mov $1, %edi
    lea room(%rip), %rsi
    mov $1, %eax
    syscall
    lea new(%rip), %rdi
    mov $87, %eax
    syscall
    test %rax, %rax
    jne 1f
    lea new(%rip), %rdi
    xor %esi, %esi
    mov $2, %eax
    syscall
    neg %eax                    # ENOENT
    mov %eax, %edi
    mov $60, %eax
    syscall
1:  mov $1, %edi
    mov $60, %eax
    syscall
.section .rodata
old: .string "lasm-files-old"
new: .string "lasm-files-new"
text: .ascii "hello there\n"
.bss
room: .skip 100
