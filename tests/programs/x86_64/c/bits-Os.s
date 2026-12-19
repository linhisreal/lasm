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
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB5:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	xorl	%r9d, %r9d
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$48, %rsp
	.cfi_def_cfa_offset 80
	movq	%fs:40, %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
.L8:
	leaq	values(%rip), %rdi
	movslq	%r9d, %rax
	movl	%r9d, %ecx
	incl	%r9d
	movq	(%rdi,%rax,8), %rsi
	movl	%r9d, %eax
	movl	$6, %r8d
	cltd
	idivl	%r8d
	movl	%ecx, %eax
	movslq	%edx, %rdx
	movq	(%rdi,%rdx,8), %r8
	movl	$5, %edi
	cltd
	idivl	%edi
	lzcntq	%rsi, %rdi
	leaq	small(%rip), %rax
	movl	%r8d, %ecx
	andl	$63, %ecx
	movslq	%edx, %rdx
	movl	(%rax,%rdx,4), %edx
	call	mix
	tzcntq	%rsi, %rdi
	call	mix
	movl	$32, %edi
	testl	%edx, %edx
	je	.L5
	lzcntl	%edx, %edi
.L5:
	leaq	-1(%rsi), %r10
	shrx	%rcx, %rsi, %rbx
	xorl	%r11d, %r11d
	xorl	%r13d, %r13d
	call	mix
	andn	%r8, %rsi, %rdi
	call	mix
	blsi	%rsi, %rdi
	call	mix
	movq	%r10, %rdi
	xorq	%rsi, %rdi
	call	mix
	movq	%r10, %rdi
	movl	$267390960, %r10d
	andq	%rsi, %rdi
	call	mix
	shlx	%rcx, %rsi, %rdi
	call	mix
	movq	%rbx, %rdi
	call	mix
	sarx	%rcx, %rsi, %rdi
	call	mix
	movq	%rsi, %rdi
	rorq	$13, %rdi
	call	mix
	pdep	%r8, %rsi, %rdi
	call	mix
	pext	%r8, %rsi, %rdi
	call	mix
	pdep	%r10d, %edx, %edi
	movl	%edi, %edi
	call	mix
	pext	%r10d, %edx, %edi
	movl	%edi, %edi
	movq	%r8, %rdx
	call	mix
	leal	3(%rcx), %edi
	orq	%r11, %rdx
	movq	%rsi, %r11
	bzhi	%rdi, %rsi, %rdi
	call	mix
	movl	%ecx, %edi
	orl	$1, %ecx
	orl	$4096, %edi
	movslq	%edi, %rdi
	bextr	%rdi, %rsi, %rdi
	call	mix
	xorl	%eax, %eax
	orq	%rsi, %rax
	shrdq	%rdx, %rax
	testb	$64, %cl
	shrx	%rcx, %rdx, %rdx
	cmovne	%rdx, %rax
	xorl	%r10d, %r10d
	orq	%r13, %r11
	orq	%r8, %r10
	movq	%rax, %rdi
	shldq	%r10, %r11
	shlx	%rcx, %r10, %r10
	call	mix
	testb	$64, %cl
	cmovne	%r10, %r11
	movq	%r11, %rdi
	call	mix
	andb	$1, %bl
	je	.L6
	movl	$7, %edi
	call	mix
.L6:
	movq	%r8, %rdx
	movq	%rsi, %rdi
	movl	$10, %r10d
	mulx	%rsi, %rcx, %rbx
	bswap	%rdi
	call	mix
	popcntq	%rsi, %rdi
	call	mix
	movq	%rcx, %rdi
	movl	$22, %ecx
	call	mix
	movq	%rbx, %rdi
	call	mix
	movq	%r8, %rdi
	addq	%rsi, %rdi
	adcq	%rsi, %rdi
	movq	%rdi, 8(%rsp)
	adcq	$0, %rdi
	call	mix
	movb	$10, 39(%rsp)
	movq	h(%rip), %rdi
.L7:
	movq	%rdi, %rax
	xorl	%edx, %edx
	leaq	16(%rsp), %rsi
	movq	%rcx, %r8
	divq	%r10
	addl	$48, %edx
	movb	%dl, 16(%rsp,%rcx)
	movq	%rdi, %rdx
	decq	%rcx
	movq	%rax, %rdi
	cmpq	$9, %rdx
	ja	.L7
	movslq	%r8d, %rdx
	movl	$1, %eax
	addq	%rdx, %rsi
	movl	$24, %edx
	movq	%rax, %rdi
	subl	%r8d, %edx
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	cmpl	$6, %r9d
	jne	.L8
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	je	.L9
	call	__stack_chk_fail@PLT
.L9:
	addq	$48, %rsp
	.cfi_def_cfa_offset 32
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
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
