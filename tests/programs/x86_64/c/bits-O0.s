# exit: 0
	.file	"bits.c"
	.text
	.type	sys3, @function
sys3:
.LFB0:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movq	%rdx, -40(%rbp)
	movq	%rcx, -48(%rbp)
	movq	-24(%rbp), %rax
	movq	-32(%rbp), %rdi
	movq	-40(%rbp), %rsi
	movq	-48(%rbp), %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	sys3, .-sys3
	.type	print, @function
print:
.LFB1:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movq	%rdi, -8(%rbp)
	movq	%rsi, -16(%rbp)
	movq	-8(%rbp), %rax
	movq	-16(%rbp), %rdx
	movq	%rdx, %rcx
	movq	%rax, %rdx
	movl	$1, %esi
	movl	$1, %edi
	call	sys3
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1:
	.size	print, .-print
	.type	print_num, @function
print_num:
.LFB2:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$64, %rsp
	movq	%rdi, -56(%rbp)
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	movl	$23, -36(%rbp)
	movl	-36(%rbp), %eax
	cltq
	movb	$10, -32(%rbp,%rax)
.L5:
	movq	-56(%rbp), %rcx
	movabsq	$-3689348814741910323, %rdx
	movq	%rcx, %rax
	mulq	%rdx
	shrq	$3, %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	addq	%rax, %rax
	subq	%rax, %rcx
	movq	%rcx, %rdx
	movl	%edx, %eax
	addl	$48, %eax
	subl	$1, -36(%rbp)
	movl	%eax, %edx
	movl	-36(%rbp), %eax
	cltq
	movb	%dl, -32(%rbp,%rax)
	movq	-56(%rbp), %rax
	movabsq	$-3689348814741910323, %rdx
	mulq	%rdx
	movq	%rdx, %rax
	shrq	$3, %rax
	movq	%rax, -56(%rbp)
	cmpq	$0, -56(%rbp)
	jne	.L5
	movl	$24, %eax
	subl	-36(%rbp), %eax
	cltq
	movl	-36(%rbp), %edx
	movslq	%edx, %rdx
	leaq	-32(%rbp), %rcx
	addq	%rcx, %rdx
	movq	%rax, %rsi
	movq	%rdx, %rdi
	call	print
	nop
	movq	-8(%rbp), %rax
	subq	%fs:40, %rax
	je	.L6
	call	__stack_chk_fail@PLT
.L6:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE2:
	.size	print_num, .-print_num
	.data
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
	.align 16
	.type	small, @object
	.size	small, 20
small:
	.long	0
	.long	1
	.long	-2147483648
	.long	305419896
	.long	61680
	.align 8
	.type	h, @object
	.size	h, 8
h:
	.quad	1469598103934665603
	.text
	.type	mix, @function
mix:
.LFB3:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, -8(%rbp)
	movq	h(%rip), %rax
	xorq	-8(%rbp), %rax
	movabsq	$1099511628211, %rdx
	imulq	%rdx, %rax
	movq	%rax, h(%rip)
	nop
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE3:
	.size	mix, .-mix
	.type	rotr, @function
rotr:
.LFB4:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, -8(%rbp)
	movl	%esi, -12(%rbp)
	movl	-12(%rbp), %eax
	movq	-8(%rbp), %rdx
	movl	%eax, %ecx
	rorq	%cl, %rdx
	movq	%rdx, %rax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4:
	.size	rotr, .-rotr
	.globl	main
	.type	main, @function
main:
.LFB5:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%rbx
	subq	$40, %rsp
	.cfi_offset 3, -24
	movl	$6, -44(%rbp)
	movl	$0, -48(%rbp)
	jmp	.L11
.L19:
	movl	-48(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	values(%rip), %rax
	movq	(%rdx,%rax), %rax
	movq	%rax, -32(%rbp)
	movl	-48(%rbp), %eax
	addl	$1, %eax
	cltd
	idivl	-44(%rbp)
	movl	%edx, %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	values(%rip), %rax
	movq	(%rdx,%rax), %rax
	movq	%rax, -24(%rbp)
	movl	-48(%rbp), %ecx
	movslq	%ecx, %rax
	imulq	$1717986919, %rax, %rax
	shrq	$32, %rax
	movl	%eax, %edx
	sarl	%edx
	movl	%ecx, %eax
	sarl	$31, %eax
	subl	%eax, %edx
	movl	%edx, %eax
	sall	$2, %eax
	addl	%edx, %eax
	subl	%eax, %ecx
	movl	%ecx, %edx
	movslq	%edx, %rax
	leaq	0(,%rax,4), %rdx
	leaq	small(%rip), %rax
	movl	(%rdx,%rax), %eax
	movl	%eax, -40(%rbp)
	movq	-24(%rbp), %rax
	andl	$63, %eax
	movl	%eax, -36(%rbp)
	cmpq	$0, -32(%rbp)
	je	.L12
	xorl	%eax, %eax
	lzcntq	-32(%rbp), %rax
	cltq
	jmp	.L13
.L12:
	movl	$64, %eax
.L13:
	movq	%rax, %rdi
	call	mix
	cmpq	$0, -32(%rbp)
	je	.L14
	xorl	%eax, %eax
	tzcntq	-32(%rbp), %rax
	cltq
	jmp	.L15
.L14:
	movl	$64, %eax
.L15:
	movq	%rax, %rdi
	call	mix
	cmpl	$0, -40(%rbp)
	je	.L16
	xorl	%eax, %eax
	lzcntl	-40(%rbp), %eax
	cltq
	jmp	.L17
.L16:
	movl	$32, %eax
.L17:
	movq	%rax, %rdi
	call	mix
	movq	-32(%rbp), %rax
	notq	%rax
	andq	-24(%rbp), %rax
	movq	%rax, %rdi
	call	mix
	movq	-32(%rbp), %rax
	negq	%rax
	andq	-32(%rbp), %rax
	movq	%rax, %rdi
	call	mix
	movq	-32(%rbp), %rax
	subq	$1, %rax
	xorq	-32(%rbp), %rax
	movq	%rax, %rdi
	call	mix
	movq	-32(%rbp), %rax
	subq	$1, %rax
	andq	-32(%rbp), %rax
	movq	%rax, %rdi
	call	mix
	movl	-36(%rbp), %eax
	movq	-32(%rbp), %rdx
	shlx	%rax, %rdx, %rax
	movq	%rax, %rdi
	call	mix
	movl	-36(%rbp), %eax
	movq	-32(%rbp), %rdx
	shrx	%rax, %rdx, %rax
	movq	%rax, %rdi
	call	mix
	movq	-32(%rbp), %rdx
	movl	-36(%rbp), %eax
	sarx	%rax, %rdx, %rax
	movq	%rax, %rdi
	call	mix
	movq	-32(%rbp), %rax
	movl	$13, %esi
	movq	%rax, %rdi
	call	rotr
	movq	%rax, %rdi
	call	mix
	movq	-32(%rbp), %rax
	movq	-24(%rbp), %rdx
	pdep	%rdx, %rax, %rax
	movq	%rax, %rdi
	call	mix
	movq	-32(%rbp), %rax
	movq	-24(%rbp), %rdx
	pext	%rdx, %rax, %rax
	movq	%rax, %rdi
	call	mix
	movl	-40(%rbp), %eax
	movl	$267390960, %edx
	pdep	%edx, %eax, %eax
	movl	%eax, %eax
	movq	%rax, %rdi
	call	mix
	movl	-40(%rbp), %eax
	movl	$267390960, %edx
	pext	%edx, %eax, %eax
	movl	%eax, %eax
	movq	%rax, %rdi
	call	mix
	movl	-36(%rbp), %eax
	addl	$3, %eax
	movl	%eax, %eax
	bzhi	%rax, -32(%rbp), %rax
	movq	%rax, %rdi
	call	mix
	movl	-36(%rbp), %eax
	orb	$16, %ah
	movl	%eax, %eax
	bextr	%rax, -32(%rbp), %rax
	movq	%rax, %rdi
	call	mix
	movq	-24(%rbp), %rax
	movl	$0, %edx
	movq	%rax, %rdx
	xorl	%eax, %eax
	movq	-32(%rbp), %rcx
	movl	$0, %ebx
	orq	%rcx, %rax
	orq	%rbx, %rdx
	movl	-36(%rbp), %ecx
	orl	$1, %ecx
	shrdq	%rdx, %rax
	shrx	%rcx, %rdx, %rdx
	testb	$64, %cl
	je	.L21
	movq	%rdx, %rax
	xorl	%edx, %edx
.L21:
	movq	%rax, %rdi
	call	mix
	movq	-32(%rbp), %rax
	movl	$0, %edx
	movq	%rax, %rdx
	xorl	%eax, %eax
	movq	-24(%rbp), %rcx
	movl	$0, %ebx
	orq	%rcx, %rax
	orq	%rbx, %rdx
	movl	-36(%rbp), %ecx
	orl	$1, %ecx
	shldq	%rax, %rdx
	shlx	%rcx, %rax, %rax
	testb	$64, %cl
	je	.L22
	movq	%rax, %rdx
	xorl	%eax, %eax
.L22:
	movq	%rdx, %rax
	xorl	%edx, %edx
	movq	%rax, %rdi
	call	mix
	movl	-36(%rbp), %eax
	andl	$63, %eax
	movq	-32(%rbp), %rdx
	shrx	%rax, %rdx, %rax
	andl	$1, %eax
	testq	%rax, %rax
	je	.L18
	movl	$7, %edi
	call	mix
.L18:
	movq	-32(%rbp), %rax
	bswap	%rax
	movq	%rax, %rdi
	call	mix
	xorl	%eax, %eax
	popcntq	-32(%rbp), %rax
	cltq
	movq	%rax, %rdi
	call	mix
	movq	h(%rip), %rax
	movq	%rax, %rdi
	call	print_num
	addl	$1, -48(%rbp)
.L11:
	movl	-48(%rbp), %eax
	cmpl	-44(%rbp), %eax
	jl	.L19
	movl	$0, %eax
	movq	-8(%rbp), %rbx
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE5:
	.size	main, .-main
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
