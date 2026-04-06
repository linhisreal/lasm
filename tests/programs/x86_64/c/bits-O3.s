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
	subq	$104, %rsp
	.cfi_def_cfa_offset 160
	movq	%fs:40, %rax
	movq	%rax, 88(%rsp)
	xorl	%eax, %eax
	leaq	56(%rsp), %rax
	leaq	64(%rsp), %rbp
	movq	%rax, 40(%rsp)
	.p2align 4,,10
	.p2align 3
.L7:
	movslq	%r12d, %rax
	movl	%r12d, %esi
	addl	$1, %r12d
	movl	$2863311531, %edi
	movl	%r12d, %ecx
	leaq	values(%rip), %rbx
	imulq	%rdi, %rcx
	movq	(%rbx,%rax,8), %rdx
	imulq	$1717986919, %rax, %rax
	shrq	$34, %rcx
	leal	(%rcx,%rcx,2), %edi
	movl	%r12d, %ecx
	sarq	$33, %rax
	addl	%edi, %edi
	subl	%edi, %ecx
	leaq	small(%rip), %rdi
	movslq	%ecx, %rcx
	movq	(%rbx,%rcx,8), %rbx
	movl	%esi, %ecx
	sarl	$31, %ecx
	subl	%ecx, %eax
	movl	%ebx, %r8d
	leal	(%rax,%rax,4), %ecx
	movl	%esi, %eax
	andl	$63, %r8d
	subl	%ecx, %eax
	movq	h(%rip), %rcx
	cltq
	movl	(%rdi,%rax,4), %eax
	testq	%rdx, %rdx
	je	.L2
	xorl	%esi, %esi
	xorl	%r10d, %r10d
	lzcntq	%rdx, %rsi
	xorq	%rsi, %rcx
	tzcntq	%rdx, %r10
	imulq	%r15, %rcx
.L3:
	xorq	%rcx, %r10
	xorl	%r9d, %r9d
	leaq	-1(%rdx), %r11
	movl	$32, %edi
	lzcntl	%eax, %r9d
	imulq	%r15, %r10
	testl	%eax, %eax
	movl	$267390960, %ecx
	cmove	%rdi, %r9
	pdep	%ecx, %eax, %esi
	pext	%ecx, %eax, %eax
	movl	%r8d, %ecx
	orb	$16, %ch
	movl	%eax, 20(%rsp)
	leal	3(%r8), %eax
	shrx	%r8, %rdx, %rdi
	xorq	%r10, %r9
	bzhi	%rax, %rdx, %rax
	movq	%rax, 24(%rsp)
	movslq	%ecx, %rax
	imulq	%r15, %r9
	bextr	%rax, %rdx, %rcx
	andn	%rbx, %rdx, %rax
	movl	%esi, %esi
	movq	%rdi, 8(%rsp)
	pdep	%rbx, %rdx, %rdi
	pext	%rbx, %rdx, %r13
	movq	%rcx, 32(%rsp)
	movl	%r8d, %ecx
	xorq	%r9, %rax
	blsi	%rdx, %r9
	orl	$1, %ecx
	imulq	%r15, %rax
	xorq	%r9, %rax
	movq	%r11, %r9
	andq	%rdx, %r11
	imulq	%r15, %rax
	xorq	%rdx, %r9
	xorq	%r9, %rax
	shlx	%r8, %rdx, %r9
	sarx	%r8, %rdx, %r8
	imulq	%r15, %rax
	xorq	%r11, %rax
	movq	8(%rsp), %r11
	imulq	%r15, %rax
	xorq	%r9, %rax
	movq	%rbx, %r9
	imulq	%r15, %rax
	xorq	%r11, %rax
	imulq	%r15, %rax
	xorq	%r8, %rax
	rorx	$13, %rdx, %r8
	imulq	%r15, %rax
	xorq	%r8, %rax
	imulq	%r15, %rax
	xorq	%rax, %rdi
	movl	20(%rsp), %eax
	imulq	%r15, %rdi
	xorq	%r13, %rdi
	imulq	%r15, %rdi
	xorq	%rdi, %rsi
	imulq	%r15, %rsi
	xorq	%rax, %rsi
	movq	24(%rsp), %rax
	xorl	%edi, %edi
	xorl	%r8d, %r8d
	imulq	%r15, %rsi
	orq	%rdi, %r9
	orq	%rdx, %r8
	xorl	%r11d, %r11d
	shrdq	%r9, %r8
	shrx	%rcx, %r9, %r9
	movq	%rdx, %rdi
	xorq	%rsi, %rax
	movq	32(%rsp), %rsi
	imulq	%r15, %rax
	xorq	%rsi, %rax
	imulq	%r15, %rax
	testb	$64, %cl
	cmovne	%r9, %r8
	xorl	%esi, %esi
	orq	%r11, %rdi
	orq	%rbx, %rsi
	xorq	%r8, %rax
	shldq	%rsi, %rdi
	shlx	%rcx, %rsi, %rsi
	imulq	%r15, %rax
	testb	$64, %cl
	cmovne	%rsi, %rdi
	xorq	%rdi, %rax
	imulq	%r15, %rax
	movq	%rax, %rcx
	testb	$1, 8(%rsp)
	je	.L5
	xorq	$7, %rcx
	imulq	%r15, %rcx
.L5:
	movq	%rdx, %rax
	mulx	%rbx, %rsi, %rdi
	bswap	%rax
	xorq	%rcx, %rax
	xorl	%ecx, %ecx
	imulq	%r15, %rax
	popcntq	%rdx, %rcx
	xorq	%rcx, %rax
	imulq	%r15, %rax
	xorq	%rsi, %rax
	imulq	%r15, %rax
	xorq	%rdi, %rax
	movq	40(%rsp), %rdi
	imulq	%r15, %rax
	addq	%rdx, %rbx
	adcq	%rdx, %rbx
	movq	%rbx, (%rdi)
	adcq	$0, %rbx
	movl	$22, %edi
	movq	%rbx, %rcx
	movb	$10, 87(%rsp)
	xorq	%rax, %rcx
	imulq	%r15, %rcx
	movq	%rcx, h(%rip)
	.p2align 4,,10
	.p2align 3
.L6:
	movq	%rcx, %rax
	movq	%rdi, %r8
	mulq	%r14
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, 0(%rbp,%rdi)
	movq	%rcx, %rax
	subq	$1, %rdi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L6
	movl	$24, %edx
	movslq	%r8d, %rsi
	movl	$1, %eax
	subl	%r8d, %edx
	addq	%rbp, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	cmpl	$6, %r12d
	jne	.L7
	movq	88(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L17
	addq	$104, %rsp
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
	xorq	$64, %rcx
	movl	$64, %r10d
	imulq	%r15, %rcx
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
