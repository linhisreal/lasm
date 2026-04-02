# exit: 0
	.file	"bits.c"
	.text
	.type	mix, @function
mix:
.LFB3:
	.cfi_startproc
	xorq	h(%rip), %rdi
	movabsq	$1099511628211, %rax
	imulq	%rax, %rdi
	movq	%rdi, h(%rip)
	ret
	.cfi_endproc
.LFE3:
	.size	mix, .-mix
	.globl	main
	.type	main, @function
main:
.LFB5:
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
	subq	$72, %rsp
	.cfi_def_cfa_offset 128
	movq	%fs:40, %rax
	movq	%rax, 56(%rsp)
	xorl	%eax, %eax
	movl	$0, %r13d
	movabsq	$-3689348814741910323, %r12
	jmp	.L7
.L16:
	movl	$7, %edi
	call	mix
	jmp	.L5
.L17:
	movq	56(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L15
	movl	$0, %eax
	addq	$72, %rsp
	.cfi_remember_state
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
.L3:
	.cfi_restore_state
	movl	$64, %edi
	call	mix
	movl	$64, %edi
.L8:
	call	mix
	xorl	%edi, %edi
	lzcntl	%r14d, %edi
	testl	%r14d, %r14d
	movl	$32, %eax
	cmove	%rax, %rdi
	call	mix
	andn	(%rsp), %rbx, %rdi
	call	mix
	blsi	%rbx, %rdi
	call	mix
	leaq	-1(%rbx), %r15
	movq	%r15, %rdi
	xorq	%rbx, %rdi
	call	mix
	movq	%r15, %rdi
	andq	%rbx, %rdi
	call	mix
	shlx	%rbp, %rbx, %rdi
	call	mix
	shrx	%rbp, %rbx, %r15
	movq	%r15, %rdi
	call	mix
	sarx	%rbp, %rbx, %rdi
	call	mix
	rorx	$13, %rbx, %rdi
	call	mix
	pdep	(%rsp), %rbx, %rdi
	call	mix
	pext	(%rsp), %rbx, %rdi
	call	mix
	movl	$267390960, %ecx
	pdep	%ecx, %r14d, %edi
	movl	%edi, %edi
	call	mix
	movl	$267390960, %ecx
	pext	%ecx, %r14d, %edi
	movl	%edi, %edi
	call	mix
	leal	3(%rbp), %edi
	movl	%edi, %edi
	bzhi	%rdi, %rbx, %rdi
	call	mix
	movl	%ebp, %edi
	orl	$4096, %edi
	movl	%edi, %edi
	bextr	%rdi, %rbx, %rdi
	call	mix
	movq	(%rsp), %rax
	movl	$0, %edx
	movl	$0, %edi
	orl	$1, %ebp
	movq	%rax, 16(%rsp)
	movq	%rdx, 24(%rsp)
	movq	%rax, %rdx
	xorl	%eax, %eax
	movq	%rbx, (%rsp)
	movq	%rdi, 8(%rsp)
	orq	%rbx, %rax
	orq	%rdi, %rdx
	movl	%ebp, %ecx
	shrdq	%rdx, %rax
	shrx	%rcx, %rdx, %rdx
	testb	$64, %cl
	je	.L18
	movq	%rdx, %rax
	xorl	%edx, %edx
.L18:
	movq	%rax, %rdi
	call	mix
	movq	(%rsp), %rsi
	movq	8(%rsp), %rdi
	movq	%rsi, %rdi
	xorl	%esi, %esi
	movq	%rsi, %rax
	movq	%rdi, %rdx
	orq	16(%rsp), %rax
	orq	24(%rsp), %rdx
	movl	%ebp, %ecx
	shldq	%rax, %rdx
	shlx	%rcx, %rax, %rax
	testb	$64, %cl
	je	.L19
	movq	%rax, %rdx
	xorl	%eax, %eax
.L19:
	movq	%rdx, %rdi
	call	mix
	testb	$1, %r15b
	jne	.L16
.L5:
	movq	%rbx, %rdi
	bswap	%rdi
	call	mix
	xorl	%edi, %edi
	popcntq	%rbx, %rdi
	call	mix
	movq	h(%rip), %rsi
	movb	$10, 55(%rsp)
	movl	$22, %ecx
.L6:
	movq	%rsi, %rax
	mulq	%r12
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	movq	%rsi, %rax
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, 32(%rsp,%rcx)
	movq	%rsi, %rax
	movq	%rdx, %rsi
	movq	%rcx, %r8
	subq	$1, %rcx
	cmpq	$9, %rax
	ja	.L6
	movl	$1, %eax
	movslq	%r8d, %rdx
	leaq	32(%rsp,%rdx), %rsi
	movl	$24, %edx
	subl	%r8d, %edx
	movslq	%edx, %rdx
	movq	%rax, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	cmpl	$6, %r13d
	je	.L17
.L7:
	movslq	%r13d, %rax
	leaq	values(%rip), %rsi
	movq	(%rsi,%rax,8), %rbx
	movl	%r13d, %edx
	addl	$1, %r13d
	movslq	%r13d, %rax
	imulq	$715827883, %rax, %rax
	shrq	$32, %rax
	movl	%r13d, %ecx
	sarl	$31, %ecx
	subl	%ecx, %eax
	leal	(%rax,%rax,2), %ecx
	addl	%ecx, %ecx
	movl	%r13d, %eax
	subl	%ecx, %eax
	cltq
	movq	(%rsi,%rax,8), %rsi
	movq	%rsi, (%rsp)
	movslq	%edx, %rax
	imulq	$1717986919, %rax, %rax
	sarq	$33, %rax
	movl	%edx, %ecx
	sarl	$31, %ecx
	subl	%ecx, %eax
	leal	(%rax,%rax,4), %ecx
	movl	%edx, %eax
	subl	%ecx, %eax
	cltq
	leaq	small(%rip), %rcx
	movl	(%rcx,%rax,4), %r14d
	movl	%esi, %ebp
	andl	$63, %ebp
	testq	%rbx, %rbx
	je	.L3
	xorl	%edi, %edi
	lzcntq	%rbx, %rdi
	call	mix
	xorl	%edi, %edi
	tzcntq	%rbx, %rdi
	jmp	.L8
.L15:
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
