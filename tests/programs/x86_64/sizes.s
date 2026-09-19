# exit: 0
# Prints how long pieces of code are, as data, constants and differences of addresses.
        .text
        .globl  main
short:  xorl    %eax, %eax
        testl   %eax, %eax
        je      1f
        movq    $1, %rcx
        movabsq $0x123456789abcdef0, %rdx
1:      ret
short_end:
        .p2align 4
wide:   vaddps  %ymm9, %ymm1, %ymm2
        vaddps  64(%rdi){1to16}, %zmm17, %zmm3{%k1}
        lock xaddl %ebx, 4096(%rsp)
        jmp     far
        rep movsb
        .rept   40
        addq    $1000, %r12
        .endr
far:    ret
wide_end:
        .set    SHORT, short_end - short
plain:  cmpl    $1000, 8(%rax)
        shlq    $1, %r9
plain_end:
        .set    PLAIN, plain_end - plain

main:   pushq   %rbx
        leaq    table(%rip), %rbx
1:      movl    (%rbx), %esi
        testl   %esi, %esi
        je      2f
        leaq    format(%rip), %rdi
        xorl    %eax, %eax
        call    printf
back:   addq    $4, %rbx
        jmp     1b
2:      leaq    wide_end(%rip), %rsi
        leaq    wide(%rip), %rax
        subq    %rax, %rsi
        leaq    format(%rip), %rdi
        xorl    %eax, %eax
        call    printf
        call    3f
3:      popq    %rsi
        leaq    back(%rip), %rax
        subq    %rax, %rsi
        leaq    format(%rip), %rdi
        xorl    %eax, %eax
        call    printf
        # Padding right after an instruction that repeats.
        leaq    table(%rip), %rsi
        leaq    copied(%rip), %rdi
        movl    $2, %ecx
        rep movsl
        .balign 16
        movl    copied + 4(%rip), %esi
        leaq    format(%rip), %rdi
        xorl    %eax, %eax
        call    printf
        .if     PLAIN == 10
        movl    $0, %eax
        .else
        movl    $1, %eax
        .endif
        popq    %rbx
        ret
main_end:

        .local  copied
        .comm   copied, 8, 4
        .section .rodata
format: .string "%d\n"
        .balign 4
table:  .long   SHORT, short_end - 1b, wide_end - wide, far - wide, main - wide, main_end - main, PLAIN
        .fill   PLAIN + 3, 1, 0
        .balign 4
        .long   0
        .section .note.GNU-stack,"",@progbits
