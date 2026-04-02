# exit: 0
	.file	"wide.c"
	.text
	.p2align 4
	.type	print_num, @function
print_num:
.LFB2:
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movq	%rdi, %rcx
	movabsq	$-3689348814741910323, %r9
	movl	$22, %edi
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movb	$10, 23(%rsp)
	movq	%rsp, %rsi
	.p2align 4,,10
	.p2align 3
.L2:
	movq	%rcx, %rax
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %r8
	addq	%r8, %r8
	subq	%r8, %rax
	movq	%rdi, %r8
	addl	$48, %eax
	movb	%al, (%rsi,%rdi)
	movq	%rcx, %rax
	subq	$1, %rdi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L2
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
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L7
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L7:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2:
	.size	print_num, .-print_num
	.p2align 4
	.type	mix, @function
mix:
.LFB3:
	.cfi_startproc
	movq	h(%rip), %rax
	movabsq	$1099511628211, %rdx
	xorq	%rdi, %rax
	imulq	%rdx, %rax
	movq	%rax, h(%rip)
	jmp	print_num
	.cfi_endproc
.LFE3:
	.size	mix, .-mix
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB4:
	.cfi_startproc
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movq	sa(%rip), %rdi
	movq	sb(%rip), %rax
	imulq	%rax, %rdi
	call	mix
	movq	sa(%rip), %rax
	movq	sb(%rip), %rcx
	cqto
	idivq	%rcx
	movq	%rax, %rdi
	call	mix
	movq	sa(%rip), %rax
	movq	sb(%rip), %rcx
	cqto
	idivq	%rcx
	movq	%rdx, %rdi
	call	mix
	movq	ua(%rip), %rax
	xorl	%edx, %edx
	movq	ub(%rip), %rcx
	divq	%rcx
	movq	%rax, %rdi
	call	mix
	movq	ua(%rip), %rax
	xorl	%edx, %edx
	movq	ub(%rip), %rcx
	divq	%rcx
	movq	%rdx, %rdi
	call	mix
	movq	ua(%rip), %rdi
	movq	ub(%rip), %rax
	imulq	%rax, %rdi
	call	mix
	movq	ua(%rip), %rdi
	movl	si(%rip), %ecx
	shrq	%cl, %rdi
	call	mix
	movq	sa(%rip), %rdi
	sarq	$7, %rdi
	call	mix
	movq	ua(%rip), %rdi
	salq	$13, %rdi
	call	mix
	movq	sa(%rip), %rdi
	movl	ui(%rip), %ecx
	andl	$31, %ecx
	sarq	%cl, %rdi
	call	mix
	movl	ui(%rip), %edi
	shrl	$3, %edi
	bsrl	%edi, %edi
	xorl	$31, %edi
	call	mix
	movl	ui(%rip), %edi
	sall	$4, %edi
	rep bsfl	%edi, %edi
	call	mix
	movl	ui(%rip), %edi
	xorl	$305419896, %edi
	popcntl	%edi, %edi
	call	mix
	movq	ua(%rip), %rdi
	popcntq	%rdi, %rdi
	call	mix
	movq	ub(%rip), %rdi
	bsrq	%rdi, %rdi
	xorl	$63, %edi
	call	mix
	movl	ui(%rip), %edi
	bswap	%edi
	movl	%edi, %edi
	call	mix
	movq	ua(%rip), %rdi
	bswap	%rdi
	call	mix
	movsd	d(%rip), %xmm0
	cvttsd2siq	%xmm0, %rdi
	call	mix
	movsd	big(%rip), %xmm0
	movsd	.LC0(%rip), %xmm1
	comisd	%xmm1, %xmm0
	jnb	.L10
	cvttsd2siq	%xmm0, %rdi
.L11:
	call	mix
	movsd	d(%rip), %xmm0
	xorpd	.LC1(%rip), %xmm0
	cvttsd2siq	%xmm0, %rdi
	movl	%edi, %edi
	call	mix
	movss	f(%rip), %xmm0
	cvttss2siq	%xmm0, %rdi
	call	mix
	movss	f(%rip), %xmm0
	cvttss2sil	%xmm0, %edi
	movslq	%edi, %rdi
	call	mix
	movq	sa(%rip), %rdx
	pxor	%xmm0, %xmm0
	movq	ua(%rip), %rax
	cvtsi2sdq	%rdx, %xmm0
	testq	%rax, %rax
	js	.L12
	pxor	%xmm1, %xmm1
	cvtsi2sdq	%rax, %xmm1
.L13:
	addsd	%xmm1, %xmm0
	divsd	.LC2(%rip), %xmm0
	cvttsd2siq	%xmm0, %rdi
	call	mix
	movl	ui(%rip), %eax
	movl	si(%rip), %edx
	pxor	%xmm0, %xmm0
	pxor	%xmm1, %xmm1
	cvtsi2ssq	%rax, %xmm0
	cvtsi2ssl	%edx, %xmm1
	addss	%xmm1, %xmm0
	cvttss2siq	%xmm0, %rdi
	movl	%edi, %edi
	call	mix
	movq	ua(%rip), %rax
	testq	%rax, %rax
	js	.L16
	pxor	%xmm0, %xmm0
	cvtsi2ssq	%rax, %xmm0
.L17:
	cvttss2siq	%xmm0, %rdi
	movl	%edi, %edi
	call	mix
	movsd	d(%rip), %xmm0
	xorl	%edi, %edi
	movsd	big(%rip), %xmm1
	comisd	%xmm0, %xmm1
	seta	%dil
	call	mix
	movss	f(%rip), %xmm0
	xorl	%edi, %edi
	movsd	d(%rip), %xmm1
	cvtss2sd	%xmm0, %xmm0
	comisd	%xmm1, %xmm0
	seta	%dil
	call	mix
	movslq	si(%rip), %rax
	xorl	%edi, %edi
	movq	sa(%rip), %rdx
	cmpq	%rdx, %rax
	setg	%dil
	call	mix
	movq	ua(%rip), %rax
	xorl	%edi, %edi
	movq	sa(%rip), %rdx
	cmpq	%rax, %rdx
	setb	%dil
	call	mix
	movq	h(%rip), %rdi
	call	print_num
	xorl	%eax, %eax
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L10:
	.cfi_restore_state
	subsd	%xmm1, %xmm0
	cvttsd2siq	%xmm0, %rdi
	btcq	$63, %rdi
	jmp	.L11
.L12:
	movq	%rax, %rdx
	andl	$1, %eax
	pxor	%xmm1, %xmm1
	shrq	%rdx
	orq	%rax, %rdx
	cvtsi2sdq	%rdx, %xmm1
	addsd	%xmm1, %xmm1
	jmp	.L13
.L16:
	movq	%rax, %rdx
	andl	$1, %eax
	pxor	%xmm0, %xmm0
	shrq	%rdx
	orq	%rax, %rdx
	cvtsi2ssq	%rdx, %xmm0
	addss	%xmm0, %xmm0
	jmp	.L17
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.data
	.align 8
	.type	h, @object
	.size	h, 8
h:
	.quad	1469598103934665603
	.align 4
	.type	f, @object
	.size	f, 4
f:
	.long	1206984805
	.align 8
	.type	big, @object
	.size	big, 8
big:
	.long	1620131072
	.long	1138841828
	.align 8
	.type	d, @object
	.size	d, 8
d:
	.long	771751936
	.long	-1037994407
	.align 4
	.type	ui, @object
	.size	ui, 4
ui:
	.long	-2147483647
	.align 4
	.type	si, @object
	.size	si, 4
si:
	.long	-77
	.align 8
	.type	ub, @object
	.size	ub, 8
ub:
	.quad	74565
	.align 8
	.type	ua, @object
	.size	ua, 8
ua:
	.quad	-81985529216486896
	.align 8
	.type	sb, @object
	.size	sb, 8
sb:
	.quad	98765
	.align 8
	.type	sa, @object
	.size	sa, 8
sa:
	.quad	-1234567890123
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	0
	.long	1138753536
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC1:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.section	.rodata.cst8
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
