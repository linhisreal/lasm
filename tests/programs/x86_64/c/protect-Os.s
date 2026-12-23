	.file	"protect.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%ld\n"
.LC1:
	.string	"%c%c%c\n"
.LC2:
	.string	"%ld %ld\n"
.LC3:
	.string	"%d\n"
.LC4:
	.string	"%d %c\n"
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movl	$34, %r10d
	orq	$-1, %r8
	xorl	%r9d, %r9d
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movl	$9, %eax
	xorl	%edi, %edi
	movl	$16384, %esi
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	movl	$3, %edx
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	pushq	%rcx
	.cfi_def_cfa_offset 64
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rbx
	xorl	%eax, %eax
.L2:
	movl	%eax, %edx
	sarl	$12, %edx
	addl	$97, %edx
	movb	%dl, (%rbx,%rax)
	incq	%rax
	cmpq	$16384, %rax
	jne	.L2
	movl	$4096, %ebp
	leaq	1(%rbx), %rdi
	xorl	%r10d, %r10d
	orq	$-1, %r8
	xorl	%r9d, %r9d
	movl	$10, %eax
	movq	%rbp, %rsi
	movl	$1, %edx
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC0(%rip), %rdi
	movq	%rax, %rsi
	xorl	%r15d, %r15d
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%r10d, %r10d
	orq	$-1, %r8
	xorl	%r9d, %r9d
	leaq	4096(%rbx), %r12
	movl	$10, %eax
	movq	%rbp, %rsi
	movq	%r15, %rdx
	movq	%r12, %rdi
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC0(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	movl	$3, %r13d
	call	printf@PLT
	movl	$1, %eax
	xorl	%r10d, %r10d
	xorl	%r9d, %r9d
	orq	$-1, %r8
	movq	%rax, %rdi
	movq	%r12, %rsi
	movq	%r13, %rdx
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC0(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%r10d, %r10d
	orq	$-1, %r8
	xorl	%r9d, %r9d
	movl	$10, %eax
	movq	%r12, %rdi
	movq	%rbp, %rsi
	movl	$1, %edx
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC0(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movsbl	4096(%rbx), %edx
	xorl	%eax, %eax
	movsbl	4095(%rbx), %esi
	movsbl	8192(%rbx), %ecx
	leaq	.LC1(%rip), %rdi
	leaq	8192(%rbx), %r14
	call	printf@PLT
	xorl	%r10d, %r10d
	orq	$-1, %r8
	xorl	%r9d, %r9d
	movl	$11, %eax
	movq	%r14, %rdi
	movq	%rbp, %rsi
	movq	%r15, %rdx
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC0(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%r10d, %r10d
	orq	$-1, %r8
	xorl	%r9d, %r9d
	leaq	12288(%rbx), %rdi
	movl	$5, %esi
	movl	$10, %eax
	movq	%r13, %rdx
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	movl	$12288, %esi
	movq	%rax, %r15
	movq	%rbx, %rdi
	movl	$10, %eax
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC2(%rip), %rdi
	movq	%rax, %rsi
	movq	%r15, %rdx
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%r10d, %r10d
	orq	$-1, %r8
	xorl	%r9d, %r9d
	movl	$10, %eax
	movq	%r12, %rdi
	movl	$1, %esi
	movq	%r13, %rdx
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC0(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	orq	$-1, %r8
	xorl	%r9d, %r9d
	movq	%r14, %rdi
	movb	$122, 4096(%rbx)
	movl	$9, %eax
	movq	%rbp, %rsi
	movl	$1, %edx
	movl	$50, %r10d
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	xorl	%esi, %esi
	leaq	.LC3(%rip), %rbp
	cmpq	%rax, %r14
	sete	%sil
	movq	%rbp, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movsbl	4096(%rbx), %edx
	movsbl	8192(%rbx), %esi
	xorl	%eax, %eax
	leaq	.LC4(%rip), %rdi
	call	printf@PLT
	movl	$1, %esi
	xorl	%r10d, %r10d
	xorl	%r9d, %r9d
	orq	$-1, %r8
	leaq	page(%rip), %rdi
	movl	$10, %eax
	movq	%rsi, %rdx
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC0(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movsbl	page(%rip), %esi
	movq	%rbp, %rdi
	xorl	%eax, %eax
	movb	$7, 4096+page(%rip)
	addl	$7, %esi
	call	printf@PLT
	popq	%rdx
	.cfi_def_cfa_offset 56
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.local	page
	.comm	page,8192,4096
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
