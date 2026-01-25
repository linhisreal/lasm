# exit: 0
	.file	"fmamix.c"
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
	.type	state, @object
	.size	state, 8
state:
	.quad	-7046029254386353131
	.local	as
	.comm	as,4800,32
	.local	bs
	.comm	bs,4800,32
	.local	cs
	.comm	cs,4800,32
	.local	fa
	.comm	fa,2400,32
	.local	fb
	.comm	fb,2400,32
	.local	fc
	.comm	fc,2400,32
	.text
	.type	next, @function
next:
.LFB3:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	state(%rip), %rax
	salq	$13, %rax
	movq	%rax, %rdx
	movq	state(%rip), %rax
	xorq	%rdx, %rax
	movq	%rax, state(%rip)
	movq	state(%rip), %rax
	shrq	$7, %rax
	movq	%rax, %rdx
	movq	state(%rip), %rax
	xorq	%rdx, %rax
	movq	%rax, state(%rip)
	movq	state(%rip), %rax
	salq	$17, %rax
	movq	%rax, %rdx
	movq	state(%rip), %rax
	xorq	%rdx, %rax
	movq	%rax, state(%rip)
	movq	state(%rip), %rax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE3:
	.size	next, .-next
	.type	pick, @function
pick:
.LFB4:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$64, %rsp
	movl	%edi, -52(%rbp)
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	call	next
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
	shrq	$56, %rax
	movl	-52(%rbp), %edx
	addl	%edx, %edx
	movslq	%edx, %rsi
	movl	$0, %edx
	divq	%rsi
	movq	%rdx, %rcx
	movq	%rcx, %rdx
	movl	-52(%rbp), %eax
	cltq
	subq	%rax, %rdx
	leaq	1023(%rdx), %rax
	movq	%rax, -16(%rbp)
	movabsq	$-9218868437227405313, %rax
	andq	-24(%rbp), %rax
	movq	-16(%rbp), %rdx
	salq	$52, %rdx
	orq	%rdx, %rax
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rax
	movq	%rax, -32(%rbp)
	vmovsd	-32(%rbp), %xmm0
	movq	-8(%rbp), %rax
	subq	%fs:40, %rax
	je	.L11
	call	__stack_chk_fail@PLT
.L11:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4:
	.size	pick, .-pick
	.type	mix, @function
mix:
.LFB5:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, -8(%rbp)
	movq	%rsi, -16(%rbp)
	movq	-8(%rbp), %rax
	xorq	-16(%rbp), %rax
	movabsq	$1099511628211, %rdx
	imulq	%rdx, %rax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE5:
	.size	mix, .-mix
	.type	bits, @function
bits:
.LFB6:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$32, %rsp
	vmovsd	%xmm0, -24(%rbp)
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	movq	-24(%rbp), %rax
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
	movq	-8(%rbp), %rdx
	subq	%fs:40, %rdx
	je	.L16
	call	__stack_chk_fail@PLT
.L16:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6:
	.size	bits, .-bits
	.globl	main
	.type	main, @function
main:
.LFB7:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$48, %rsp
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	movl	$0, -40(%rbp)
	jmp	.L18
.L25:
	movl	$40, %edi
	call	pick
	vmovq	%xmm0, %rax
	movl	-40(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,8), %rcx
	leaq	as(%rip), %rdx
	movq	%rax, (%rcx,%rdx)
	movl	$40, %edi
	call	pick
	vmovq	%xmm0, %rax
	movl	-40(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,8), %rcx
	leaq	bs(%rip), %rdx
	movq	%rax, (%rcx,%rdx)
	movl	-40(%rbp), %ecx
	movslq	%ecx, %rax
	imulq	$1431655766, %rax, %rax
	shrq	$32, %rax
	movq	%rax, %rdx
	movl	%ecx, %eax
	sarl	$31, %eax
	subl	%eax, %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	subl	%eax, %ecx
	movl	%ecx, %edx
	testl	%edx, %edx
	jne	.L19
	movl	-40(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	as(%rip), %rax
	vmovsd	(%rdx,%rax), %xmm0
	vmovq	.LC0(%rip), %xmm1
	vxorpd	%xmm1, %xmm0, %xmm1
	movl	-40(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	bs(%rip), %rax
	vmovsd	(%rdx,%rax), %xmm0
	vmulsd	%xmm0, %xmm1, %xmm3
	vmovq	%xmm3, %rax
	jmp	.L20
.L19:
	movl	-40(%rbp), %ecx
	movslq	%ecx, %rax
	imulq	$1431655766, %rax, %rax
	shrq	$32, %rax
	movq	%rax, %rdx
	movl	%ecx, %eax
	sarl	$31, %eax
	subl	%eax, %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	subl	%eax, %ecx
	movl	%ecx, %edx
	cmpl	$1, %edx
	jne	.L21
	movl	$4, %eax
	jmp	.L22
.L21:
	movl	$90, %eax
.L22:
	movl	%eax, %edi
	call	pick
	vmovq	%xmm0, %rax
.L20:
	movl	-40(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,8), %rcx
	leaq	cs(%rip), %rdx
	movq	%rax, (%rcx,%rdx)
	movl	$20, %edi
	call	pick
	vcvtsd2ss	%xmm0, %xmm0, %xmm0
	movl	-40(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	fa(%rip), %rax
	vmovss	%xmm0, (%rdx,%rax)
	movl	$20, %edi
	call	pick
	vcvtsd2ss	%xmm0, %xmm0, %xmm0
	movl	-40(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	fb(%rip), %rax
	vmovss	%xmm0, (%rdx,%rax)
	movl	-40(%rbp), %eax
	andl	$1, %eax
	testl	%eax, %eax
	je	.L23
	movl	$50, %edi
	call	pick
	vcvtsd2ss	%xmm0, %xmm0, %xmm0
	jmp	.L24
.L23:
	movl	-40(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	fa(%rip), %rax
	vmovss	(%rdx,%rax), %xmm0
	vmovss	.LC1(%rip), %xmm1
	vxorps	%xmm1, %xmm0, %xmm1
	movl	-40(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	fb(%rip), %rax
	vmovss	(%rdx,%rax), %xmm0
	vmulss	%xmm0, %xmm1, %xmm0
.L24:
	movl	-40(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	fc(%rip), %rax
	vmovss	%xmm0, (%rdx,%rax)
	addl	$1, -40(%rbp)
.L18:
	cmpl	$599, -40(%rbp)
	jle	.L25
	movabsq	$-3750763034362895579, %rax
	movq	%rax, -24(%rbp)
	movl	$0, -36(%rbp)
	jmp	.L26
.L27:
	movl	-36(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	cs(%rip), %rax
	vmovsd	(%rdx,%rax), %xmm1
	movl	-36(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	bs(%rip), %rax
	movq	(%rdx,%rax), %rax
	movl	-36(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,8), %rcx
	leaq	as(%rip), %rdx
	vmovsd	(%rcx,%rdx), %xmm0
	vmovsd	%xmm1, %xmm1, %xmm2
	vmovsd	%xmm0, %xmm0, %xmm1
	vmovq	%rax, %xmm0
	call	fma@PLT
	vmovq	%xmm0, %rax
	vmovq	%rax, %xmm0
	call	bits
	movq	%rax, %rdx
	movq	-24(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%rax, -24(%rbp)
	movl	-36(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	cs(%rip), %rax
	vmovsd	(%rdx,%rax), %xmm2
	movl	-36(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	bs(%rip), %rax
	movq	(%rdx,%rax), %rax
	movl	-36(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,8), %rcx
	leaq	as(%rip), %rdx
	vmovsd	(%rcx,%rdx), %xmm0
	vmovq	.LC0(%rip), %xmm1
	vxorpd	%xmm1, %xmm0, %xmm0
	vmovsd	%xmm0, %xmm0, %xmm1
	vmovq	%rax, %xmm0
	call	fma@PLT
	vmovq	%xmm0, %rax
	vmovq	%rax, %xmm0
	call	bits
	movq	%rax, %rdx
	movq	-24(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%rax, -24(%rbp)
	movl	-36(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	bs(%rip), %rax
	movq	(%rdx,%rax), %rax
	movl	-36(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,8), %rcx
	leaq	as(%rip), %rdx
	vmovsd	(%rcx,%rdx), %xmm0
	vxorpd	%xmm2, %xmm2, %xmm2
	vmovsd	%xmm0, %xmm0, %xmm1
	vmovq	%rax, %xmm0
	call	fma@PLT
	vmovq	%xmm0, %rax
	vmovq	%rax, %xmm0
	call	bits
	movq	%rax, %rdx
	movq	-24(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%rax, -24(%rbp)
	movl	-36(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	fc(%rip), %rax
	vmovss	(%rdx,%rax), %xmm1
	movl	-36(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	fb(%rip), %rax
	movl	(%rdx,%rax), %eax
	movl	-36(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,4), %rcx
	leaq	fa(%rip), %rdx
	vmovss	(%rcx,%rdx), %xmm0
	vmovaps	%xmm1, %xmm2
	vmovaps	%xmm0, %xmm1
	vmovd	%eax, %xmm0
	call	fmaf@PLT
	vmovd	%xmm0, %eax
	movl	%eax, -48(%rbp)
	movl	-48(%rbp), %eax
	movl	%eax, -44(%rbp)
	movl	-44(%rbp), %eax
	movl	%eax, %edx
	movq	-24(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%rax, -24(%rbp)
	addl	$1, -36(%rbp)
.L26:
	cmpl	$599, -36(%rbp)
	jle	.L27
	movq	-24(%rbp), %rax
	movq	%rax, %rdi
	call	print_num
	movl	$0, -32(%rbp)
	jmp	.L28
.L29:
	movl	-32(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	cs(%rip), %rax
	vmovsd	(%rdx,%rax), %xmm1
	vmovsd	.LC3(%rip), %xmm0
	vmulsd	%xmm0, %xmm1, %xmm1
	movl	-32(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	bs(%rip), %rax
	movq	(%rdx,%rax), %rax
	movl	-32(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,8), %rcx
	leaq	as(%rip), %rdx
	vmovsd	(%rcx,%rdx), %xmm0
	vmovsd	%xmm1, %xmm1, %xmm2
	vmovsd	%xmm0, %xmm0, %xmm1
	vmovq	%rax, %xmm0
	call	fma@PLT
	vmovq	%xmm0, %rax
	movl	-32(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,8), %rcx
	leaq	cs(%rip), %rdx
	movq	%rax, (%rcx,%rdx)
	addl	$1, -32(%rbp)
.L28:
	cmpl	$599, -32(%rbp)
	jle	.L29
	movq	$0, -16(%rbp)
	movl	$0, -28(%rbp)
	jmp	.L30
.L31:
	movl	-28(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	cs(%rip), %rax
	movq	(%rdx,%rax), %rax
	vmovq	%rax, %xmm0
	call	bits
	movq	%rax, %rdx
	movq	-16(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%rax, -16(%rbp)
	addl	$1, -28(%rbp)
.L30:
	cmpl	$599, -28(%rbp)
	jle	.L31
	movq	-16(%rbp), %rax
	movq	%rax, %rdi
	call	print_num
	movl	$0, %eax
	movq	-8(%rbp), %rdx
	subq	%fs:40, %rdx
	je	.L33
	call	__stack_chk_fail@PLT
.L33:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE7:
	.size	main, .-main
	.section	.rodata
	.align 16
.LC0:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.align 16
.LC1:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.align 8
.LC3:
	.long	0
	.long	1071644672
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
