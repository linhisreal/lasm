# exit: 0
	.file	"bits.c"
	.text
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB5:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movabsq	$1099511628211, %r15
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movabsq	$-3689348814741910323, %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	xorl	%r12d, %r12d
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$88, %rsp
	.cfi_def_cfa_offset 144
	movq	%fs:40, %rax
	movq	%rax, 72(%rsp)
	xorl	%eax, %eax
	leaq	48(%rsp), %r13
	.p2align 4,,10
	.p2align 3
.L7:
	movslq	%r12d, %rcx
	movl	%r12d, %esi
	addl	$1, %r12d
	movl	$2863311531, %edi
	movl	%r12d, %eax
	leaq	values(%rip), %rbx
	imulq	%rdi, %rax
	movq	(%rbx,%rcx,8), %rdx
	imulq	$1717986919, %rcx, %rcx
	shrq	$34, %rax
	leal	(%rax,%rax,2), %edi
	movl	%r12d, %eax
	sarq	$33, %rcx
	addl	%edi, %edi
	subl	%edi, %eax
	movl	%esi, %edi
	sarl	$31, %edi
	cltq
	subl	%edi, %ecx
	movq	(%rbx,%rax,8), %rax
	leaq	small(%rip), %rbx
	leal	(%rcx,%rcx,4), %edi
	subl	%edi, %esi
	movq	h(%rip), %rdi
	movslq	%esi, %rcx
	movl	%eax, %esi
	movl	(%rbx,%rcx,4), %ecx
	andl	$63, %esi
	testq	%rdx, %rdx
	je	.L2
	xorl	%r8d, %r8d
	lzcntq	%rdx, %r8
	xorq	%r8, %rdi
	xorl	%r8d, %r8d
	imulq	%r15, %rdi
	tzcntq	%rdx, %r8
.L3:
	xorq	%rdi, %r8
	xorl	%edi, %edi
	movq	%rax, 16(%rsp)
	leaq	-1(%rdx), %r9
	imulq	%r15, %r8
	lzcntl	%ecx, %edi
	movl	$32, %ebx
	testl	%ecx, %ecx
	cmove	%rbx, %rdi
	pdep	%rax, %rdx, %rbp
	shrx	%rsi, %rdx, %rbx
	movq	%rbx, 8(%rsp)
	pext	%rax, %rdx, %rbx
	andn	%rax, %rdx, %rax
	movl	$267390960, %r11d
	movq	$0, 24(%rsp)
	xorq	%r8, %rdi
	movl	%r11d, %r10d
	pdep	%r11d, %ecx, %r11d
	movl	%r11d, %r11d
	imulq	%r15, %rdi
	pext	%r10d, %ecx, %r10d
	leal	3(%rsi), %ecx
	bzhi	%rcx, %rdx, %rcx
	movq	%rcx, 32(%rsp)
	movl	%esi, %ecx
	orb	$16, %ch
	xorq	%rdi, %rax
	blsi	%rdx, %rdi
	movslq	%ecx, %rcx
	imulq	%r15, %rax
	bextr	%rcx, %rdx, %rcx
	movq	%rcx, 40(%rsp)
	movl	%esi, %ecx
	orl	$1, %ecx
	xorq	%rdi, %rax
	movq	%r9, %rdi
	andq	%rdx, %r9
	imulq	%r15, %rax
	xorq	%rdx, %rdi
	xorq	%rdi, %rax
	shlx	%rsi, %rdx, %rdi
	sarx	%rsi, %rdx, %rsi
	imulq	%r15, %rax
	xorq	%r9, %rax
	imulq	%r15, %rax
	xorq	%rdi, %rax
	movq	8(%rsp), %rdi
	imulq	%r15, %rax
	xorq	%rdi, %rax
	imulq	%r15, %rax
	xorq	%rax, %rsi
	rorx	$13, %rdx, %rax
	imulq	%r15, %rsi
	xorq	%rsi, %rax
	movl	%r10d, %esi
	movq	16(%rsp), %r10
	imulq	%r15, %rax
	movq	%r10, %r9
	xorq	%rbp, %rax
	imulq	%r15, %rax
	xorq	%rbx, %rax
	movq	32(%rsp), %rbx
	imulq	%r15, %rax
	xorq	%r11, %rax
	movq	24(%rsp), %r11
	imulq	%r15, %rax
	xorq	%rsi, %rax
	xorl	%edi, %edi
	xorl	%r8d, %r8d
	imulq	%r15, %rax
	orq	%rdi, %r9
	orq	%rdx, %r8
	movq	%rdx, %rdi
	shrdq	%r9, %r8
	shrx	%rcx, %r9, %r9
	xorq	%rbx, %rax
	movq	40(%rsp), %rbx
	imulq	%r15, %rax
	xorq	%rbx, %rax
	imulq	%r15, %rax
	testb	$64, %cl
	cmovne	%r9, %r8
	xorl	%esi, %esi
	orq	%r11, %rdi
	orq	%r10, %rsi
	xorq	%r8, %rax
	shldq	%rsi, %rdi
	shlx	%rcx, %rsi, %rsi
	imulq	%r15, %rax
	testb	$64, %cl
	cmovne	%rsi, %rdi
	xorq	%rdi, %rax
	imulq	%r15, %rax
	testb	$1, 8(%rsp)
	je	.L5
	xorq	$7, %rax
	imulq	%r15, %rax
.L5:
	movq	%rdx, %rcx
	popcntq	%rdx, %rdx
	movb	$10, 71(%rsp)
	movl	$22, %esi
	bswap	%rcx
	xorq	%rax, %rcx
	imulq	%r15, %rcx
	xorq	%rdx, %rcx
	imulq	%r15, %rcx
	movq	%rcx, h(%rip)
	.p2align 4,,10
	.p2align 3
.L6:
	movq	%rcx, %rax
	mulq	%r14
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	movq	%rsi, %rdi
	addl	$48, %eax
	movb	%al, 0(%r13,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L6
	movl	$24, %edx
	movslq	%edi, %rsi
	movl	$1, %eax
	subl	%edi, %edx
	addq	%r13, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	cmpl	$6, %r12d
	jne	.L7
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L17
	addq	$88, %rsp
	.cfi_remember_state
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
	.p2align 4,,10
	.p2align 3
.L2:
	.cfi_restore_state
	xorq	$64, %rdi
	movl	$64, %r8d
	imulq	%r15, %rdi
	jmp	.L3
.L17:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE5:
	.size	main, .-main
	.data
	.align 8
	.type	h, @object
	.size	h, 8
h:
	.quad	1469598103934665603
	.align 16
	.type	small, @object
	.size	small, 20
small:
	.long	0
	.long	1
	.long	-2147483648
	.long	305419896
	.long	61680
	.align 32
	.type	values, @object
	.size	values, 48
values:
	.quad	0
	.quad	1
	.quad	-9223372036854775808
	.quad	-81985529216486896
	.quad	67553994410561280
	.quad	4294967295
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
