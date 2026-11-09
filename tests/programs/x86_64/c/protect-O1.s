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
	.text
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$24, %rsp
	.cfi_def_cfa_offset 80
	movl	$34, %r10d
	movq	$-1, %r8
	movl	$0, %r9d
	movl	$9, %eax
	movl	$0, %edi
	movl	$16384, %esi
	movl	$3, %edx
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rbx
	movl	$0, %edx
.L2:
	leal	4095(%rdx), %eax
	testl	%edx, %edx
	cmovns	%edx, %eax
	sarl	$12, %eax
	addl	$97, %eax
	movb	%al, (%rbx,%rdx)
	addq	$1, %rdx
	cmpq	$16384, %rdx
	jne	.L2
	leaq	1(%rbx), %rdi
	movl	$0, %r10d
	movq	$-1, %r8
	movl	$0, %r9d
	movl	$10, %ebp
	movl	$4096, %r14d
	movl	$1, %r12d
	movq	%rbp, %rax
	movq	%r14, %rsi
	movq	%r12, %rdx
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rsi
	leaq	.LC0(%rip), %r13
	movq	%r13, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	4096(%rbx), %r15
	movl	$0, %r10d
	movq	$-1, %r8
	movl	$0, %r9d
	movq	%rbp, %rax
	movq	%r15, %rdi
	movq	%r14, %rsi
	movl	$0, %edx
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rsi
	movq	%r13, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, %r10d
	movq	$-1, %r8
	movl	$0, %r9d
	movq	%r12, %rax
	movq	%r12, %rdi
	movq	%r15, %rsi
	movl	$3, %edx
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rsi
	movq	%r13, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, %r10d
	movq	$-1, %r8
	movl	$0, %r9d
	movq	%rbp, %rax
	movq	%r15, %rdi
	movq	%r14, %rsi
	movq	%r12, %rdx
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rsi
	movq	%r13, %rdi
	movl	$0, %eax
	call	printf@PLT
	movsbl	8192(%rbx), %ecx
	movsbl	4096(%rbx), %edx
	movsbl	4095(%rbx), %esi
	leaq	.LC1(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	8192(%rbx), %rdi
	movl	$0, %r10d
	movq	$-1, %r8
	movl	$0, %r9d
	movl	$11, %eax
	movq	%rdi, (%rsp)
	movq	%r14, %rsi
	movl	$0, %edx
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rsi
	movq	%r13, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	12288(%rbx), %rdi
	movl	$0, %r10d
	movq	$-1, %r8
	movl	$0, %r9d
	movl	$5, %esi
	movq	%rbp, %rax
	movl	$3, %edx
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, 8(%rsp)
	movl	$12288, %esi
	movq	%rbp, %rax
	movq	%rbx, %rdi
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rsi
	movq	8(%rsp), %rdx
	leaq	.LC2(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, %r10d
	movq	$-1, %r8
	movl	$0, %r9d
	movq	%rbp, %rax
	movq	%r15, %rdi
	movq	%r12, %rsi
	movl	$3, %edx
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rsi
	movq	%r13, %rdi
	movl	$0, %eax
	call	printf@PLT
	movb	$122, 4096(%rbx)
	movl	$50, %r10d
	movq	$-1, %r8
	movl	$0, %r9d
	movl	$9, %eax
	movq	(%rsp), %rdi
	movq	%r14, %rsi
	movq	%r12, %rdx
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	cmpq	%rax, %rdi
	sete	%sil
	movzbl	%sil, %esi
	leaq	.LC3(%rip), %r14
	movq	%r14, %rdi
	movl	$0, %eax
	call	printf@PLT
	movsbl	4096(%rbx), %edx
	movsbl	8192(%rbx), %esi
	leaq	.LC4(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, %r10d
	movq	$-1, %r8
	movl	$0, %r9d
	leaq	page(%rip), %rdi
	movq	%rbp, %rax
	movq	%r12, %rsi
	movq	%r12, %rdx
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rsi
	movq	%r13, %rdi
	movl	$0, %eax
	call	printf@PLT
	movb	$7, 4096+page(%rip)
	movsbl	page(%rip), %esi
	addl	$7, %esi
	movq	%r14, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, %eax
	addq	$24, %rsp
	.cfi_def_cfa_offset 56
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
