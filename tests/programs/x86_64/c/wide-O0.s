# exit: 0
	.file	"wide.c"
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
	.align 8
	.type	sa, @object
	.size	sa, 8
sa:
	.quad	-1234567890123
	.align 8
	.type	sb, @object
	.size	sb, 8
sb:
	.quad	98765
	.align 8
	.type	ua, @object
	.size	ua, 8
ua:
	.quad	-81985529216486896
	.align 8
	.type	ub, @object
	.size	ub, 8
ub:
	.quad	74565
	.align 4
	.type	si, @object
	.size	si, 4
si:
	.long	-77
	.align 4
	.type	ui, @object
	.size	ui, 4
ui:
	.long	-2147483647
	.align 8
	.type	d, @object
	.size	d, 8
d:
	.long	771751936
	.long	-1037994407
	.align 8
	.type	big, @object
	.size	big, 8
big:
	.long	1620131072
	.long	1138841828
	.align 4
	.type	f, @object
	.size	f, 4
f:
	.long	1206984805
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
	subq	$16, %rsp
	movq	%rdi, -8(%rbp)
	movq	h(%rip), %rax
	xorq	-8(%rbp), %rax
	movabsq	$1099511628211, %rdx
	imulq	%rdx, %rax
	movq	%rax, h(%rip)
	movq	-8(%rbp), %rax
	movq	%rax, %rdi
	call	print_num
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE3:
	.size	mix, .-mix
	.globl	main
	.type	main, @function
main:
.LFB4:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movq	sa(%rip), %rdx
	movq	sb(%rip), %rax
	imulq	%rdx, %rax
	movq	%rax, %rdi
	call	mix
	movq	sa(%rip), %rax
	movq	sb(%rip), %rsi
	cqto
	idivq	%rsi
	movq	%rax, %rdi
	call	mix
	movq	sa(%rip), %rax
	movq	sb(%rip), %rsi
	cqto
	idivq	%rsi
	movq	%rdx, %rcx
	movq	%rcx, %rax
	movq	%rax, %rdi
	call	mix
	movq	ua(%rip), %rax
	movq	ub(%rip), %rsi
	movl	$0, %edx
	divq	%rsi
	movq	%rax, %rdi
	call	mix
	movq	ua(%rip), %rax
	movq	ub(%rip), %rsi
	movl	$0, %edx
	divq	%rsi
	movq	%rdx, %rcx
	movq	%rcx, %rax
	movq	%rax, %rdi
	call	mix
	movq	ua(%rip), %rdx
	movq	ub(%rip), %rax
	imulq	%rdx, %rax
	movq	%rax, %rdi
	call	mix
	movq	ua(%rip), %rdx
	movl	si(%rip), %eax
	andl	$63, %eax
	movl	%eax, %ecx
	shrq	%cl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdi
	call	mix
	movq	sa(%rip), %rax
	sarq	$7, %rax
	movq	%rax, %rdi
	call	mix
	movq	ua(%rip), %rax
	salq	$13, %rax
	movq	%rax, %rdi
	call	mix
	movq	sa(%rip), %rdx
	movl	ui(%rip), %eax
	andl	$31, %eax
	movl	%eax, %ecx
	sarq	%cl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdi
	call	mix
	movl	ui(%rip), %eax
	shrl	$3, %eax
	bsrl	%eax, %eax
	xorl	$31, %eax
	cltq
	movq	%rax, %rdi
	call	mix
	movl	ui(%rip), %eax
	sall	$4, %eax
	rep bsfl	%eax, %eax
	cltq
	movq	%rax, %rdi
	call	mix
	movl	ui(%rip), %eax
	xorl	$305419896, %eax
	popcntl	%eax, %eax
	cltq
	movq	%rax, %rdi
	call	mix
	movq	ua(%rip), %rax
	popcntq	%rax, %rax
	cltq
	movq	%rax, %rdi
	call	mix
	movq	ub(%rip), %rax
	bsrq	%rax, %rax
	xorq	$63, %rax
	cltq
	movq	%rax, %rdi
	call	mix
	movl	ui(%rip), %eax
	bswap	%eax
	movl	%eax, %eax
	movq	%rax, %rdi
	call	mix
	movq	ua(%rip), %rax
	bswap	%rax
	movq	%rax, %rdi
	call	mix
	movsd	d(%rip), %xmm0
	cvttsd2siq	%xmm0, %rax
	movq	%rax, %rdi
	call	mix
	movsd	big(%rip), %xmm0
	comisd	.LC0(%rip), %xmm0
	jnb	.L9
	cvttsd2siq	%xmm0, %rax
	jmp	.L10
.L9:
	movsd	.LC0(%rip), %xmm1
	subsd	%xmm1, %xmm0
	cvttsd2siq	%xmm0, %rax
	movabsq	$-9223372036854775808, %rdx
	xorq	%rdx, %rax
.L10:
	movq	%rax, %rdi
	call	mix
	movsd	d(%rip), %xmm0
	movq	.LC1(%rip), %xmm1
	xorpd	%xmm1, %xmm0
	cvttsd2siq	%xmm0, %rax
	movl	%eax, %eax
	movq	%rax, %rdi
	call	mix
	movss	f(%rip), %xmm0
	cvttss2siq	%xmm0, %rax
	movq	%rax, %rdi
	call	mix
	movss	f(%rip), %xmm0
	cvttss2sil	%xmm0, %eax
	cltq
	movq	%rax, %rdi
	call	mix
	movq	sa(%rip), %rax
	pxor	%xmm1, %xmm1
	cvtsi2sdq	%rax, %xmm1
	movq	ua(%rip), %rax
	testq	%rax, %rax
	js	.L11
	pxor	%xmm0, %xmm0
	cvtsi2sdq	%rax, %xmm0
	jmp	.L12
.L11:
	movq	%rax, %rdx
	shrq	%rdx
	andl	$1, %eax
	orq	%rax, %rdx
	pxor	%xmm0, %xmm0
	cvtsi2sdq	%rdx, %xmm0
	addsd	%xmm0, %xmm0
.L12:
	addsd	%xmm1, %xmm0
	movsd	%xmm0, -8(%rbp)
	movsd	-8(%rbp), %xmm0
	movsd	.LC2(%rip), %xmm1
	divsd	%xmm1, %xmm0
	cvttsd2siq	%xmm0, %rax
	movq	%rax, %rdi
	call	mix
	movl	ui(%rip), %eax
	movl	%eax, %eax
	testq	%rax, %rax
	js	.L13
	pxor	%xmm0, %xmm0
	cvtsi2ssq	%rax, %xmm0
	jmp	.L14
.L13:
	movq	%rax, %rdx
	shrq	%rdx
	andl	$1, %eax
	orq	%rax, %rdx
	pxor	%xmm0, %xmm0
	cvtsi2ssq	%rdx, %xmm0
	addss	%xmm0, %xmm0
.L14:
	movl	si(%rip), %eax
	pxor	%xmm1, %xmm1
	cvtsi2ssl	%eax, %xmm1
	addss	%xmm1, %xmm0
	movss	%xmm0, -12(%rbp)
	movss	-12(%rbp), %xmm0
	cvttss2siq	%xmm0, %rax
	movl	%eax, %eax
	movq	%rax, %rdi
	call	mix
	movq	ua(%rip), %rax
	testq	%rax, %rax
	js	.L15
	pxor	%xmm0, %xmm0
	cvtsi2ssq	%rax, %xmm0
	jmp	.L16
.L15:
	movq	%rax, %rdx
	shrq	%rdx
	andl	$1, %eax
	orq	%rax, %rdx
	pxor	%xmm0, %xmm0
	cvtsi2ssq	%rdx, %xmm0
	addss	%xmm0, %xmm0
.L16:
	cvttss2siq	%xmm0, %rax
	movl	%eax, %eax
	movq	%rax, %rdi
	call	mix
	movsd	d(%rip), %xmm1
	movsd	big(%rip), %xmm0
	comisd	%xmm1, %xmm0
	seta	%al
	movzbl	%al, %eax
	movq	%rax, %rdi
	call	mix
	movss	f(%rip), %xmm0
	cvtss2sd	%xmm0, %xmm0
	movsd	d(%rip), %xmm1
	comisd	%xmm1, %xmm0
	seta	%al
	movzbl	%al, %eax
	movq	%rax, %rdi
	call	mix
	movl	si(%rip), %eax
	movslq	%eax, %rdx
	movq	sa(%rip), %rax
	cmpq	%rax, %rdx
	setg	%al
	movzbl	%al, %eax
	movq	%rax, %rdi
	call	mix
	movq	ua(%rip), %rax
	movq	sa(%rip), %rdx
	cmpq	%rax, %rdx
	setb	%al
	movzbl	%al, %eax
	movq	%rax, %rdi
	call	mix
	movq	h(%rip), %rax
	movq	%rax, %rdi
	call	print_num
	movl	$0, %eax
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.section	.rodata
	.align 8
.LC0:
	.long	0
	.long	1138753536
	.align 16
.LC1:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.align 8
.LC2:
	.long	0
	.long	1093567616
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
