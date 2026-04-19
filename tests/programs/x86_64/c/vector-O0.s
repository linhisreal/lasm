# exit: 3
	.file	"vector.c"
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
	.align 4
	.type	seed, @object
	.size	seed, 4
seed:
	.long	7
	.local	a
	.comm	a,128,32
	.local	b
	.comm	b,128,32
	.local	c
	.comm	c,128,32
	.local	f
	.comm	f,64,32
	.local	g
	.comm	g,64,32
	.local	k
	.comm	k,64,32
	.text
	.type	bits, @function
bits:
.LFB3:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	vmovsd	%xmm0, -24(%rbp)
	vmovsd	-24(%rbp), %xmm0
	vmovsd	%xmm0, -8(%rbp)
	movq	-8(%rbp), %rax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE3:
	.size	bits, .-bits
	.type	mix, @function
mix:
.LFB4:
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
.LFE4:
	.size	mix, .-mix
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
	subq	$88, %rsp
	.cfi_offset 3, -24
	movl	seed(%rip), %eax
	movl	%eax, -76(%rbp)
	movl	$0, -72(%rbp)
	jmp	.L12
.L13:
	movl	-76(%rbp), %eax
	imull	$1103515245, %eax, %eax
	addl	$12345, %eax
	movl	%eax, -76(%rbp)
	movl	-76(%rbp), %eax
	shrl	$16, %eax
	movl	%eax, %edx
	movslq	%edx, %rax
	imulq	$680390859, %rax, %rax
	shrq	$32, %rax
	sarl	$4, %eax
	movl	%edx, %ecx
	sarl	$31, %ecx
	subl	%ecx, %eax
	imull	$101, %eax, %ecx
	movl	%edx, %eax
	subl	%ecx, %eax
	leal	-50(%rax), %ecx
	movl	-72(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	k(%rip), %rax
	movl	%ecx, (%rdx,%rax)
	addl	$1, -72(%rbp)
.L12:
	cmpl	$15, -72(%rbp)
	jle	.L13
	movl	$0, -68(%rbp)
	jmp	.L14
.L15:
	movl	-68(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	k(%rip), %rax
	movl	(%rdx,%rax), %eax
	vcvtsi2ssl	%eax, %xmm0, %xmm0
	vmovss	.LC0(%rip), %xmm1
	vdivss	%xmm1, %xmm0, %xmm0
	movl	-68(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	f(%rip), %rax
	vmovss	%xmm0, (%rdx,%rax)
	addl	$1, -68(%rbp)
.L14:
	cmpl	$15, -68(%rbp)
	jle	.L15
	movl	$0, -64(%rbp)
	jmp	.L16
.L17:
	movl	-64(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	k(%rip), %rax
	movl	(%rdx,%rax), %eax
	vcvtsi2sdl	%eax, %xmm0, %xmm0
	movl	-64(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	a(%rip), %rax
	vmovsd	%xmm0, (%rdx,%rax)
	movl	-64(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	f(%rip), %rax
	vmovss	(%rdx,%rax), %xmm0
	vcvtss2sd	%xmm0, %xmm0, %xmm0
	movl	-64(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	b(%rip), %rax
	vmovsd	%xmm0, (%rdx,%rax)
	addl	$1, -64(%rbp)
.L16:
	cmpl	$15, -64(%rbp)
	jle	.L17
	movl	$0, -60(%rbp)
	jmp	.L18
.L22:
	movl	-60(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	a(%rip), %rax
	vmovsd	(%rdx,%rax), %xmm1
	movl	-60(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	b(%rip), %rax
	vmovsd	(%rdx,%rax), %xmm0
	vcomisd	%xmm1, %xmm0
	jbe	.L35
	movl	-60(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	a(%rip), %rax
	vmovsd	(%rdx,%rax), %xmm1
	vmovsd	.LC1(%rip), %xmm0
	vmulsd	%xmm0, %xmm1, %xmm0
	jmp	.L21
.L35:
	movl	-60(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	b(%rip), %rax
	vmovsd	(%rdx,%rax), %xmm0
	vmovsd	.LC2(%rip), %xmm1
	vdivsd	%xmm1, %xmm0, %xmm0
.L21:
	movl	-60(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	c(%rip), %rax
	vmovsd	%xmm0, (%rdx,%rax)
	movl	-60(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	c(%rip), %rax
	vmovsd	(%rdx,%rax), %xmm1
	movl	-60(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	a(%rip), %rax
	vmovsd	(%rdx,%rax), %xmm0
	vaddsd	%xmm0, %xmm1, %xmm0
	vcvtsd2ss	%xmm0, %xmm0, %xmm0
	movl	-60(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	g(%rip), %rax
	vmovss	%xmm0, (%rdx,%rax)
	addl	$1, -60(%rbp)
.L18:
	cmpl	$15, -60(%rbp)
	jle	.L22
	movabsq	$-3750763034362895579, %rax
	movq	%rax, -40(%rbp)
	movl	$0, -56(%rbp)
	jmp	.L23
.L24:
	movl	-56(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	g(%rip), %rax
	vmovss	(%rdx,%rax), %xmm0
	vcvtss2sd	%xmm0, %xmm0, %xmm2
	vmovq	%xmm2, %rax
	vmovq	%rax, %xmm0
	call	bits
	movq	%rax, %rbx
	movl	-56(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	c(%rip), %rax
	movq	(%rdx,%rax), %rax
	vmovq	%rax, %xmm0
	call	bits
	movq	%rax, %rdx
	movq	-40(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%rbx, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%rax, -40(%rbp)
	addl	$1, -56(%rbp)
.L23:
	cmpl	$15, -56(%rbp)
	jle	.L24
	movq	-40(%rbp), %rax
	movq	%rax, %rdi
	call	print_num
	movl	$0, -52(%rbp)
	jmp	.L25
.L31:
	movl	-52(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	modes.0(%rip), %rax
	movl	(%rdx,%rax), %eax
	movl	%eax, %edi
	call	fesetround@PLT
	testl	%eax, %eax
	jne	.L26
	call	fegetround@PLT
	movl	%eax, %edx
	movl	-52(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rcx
	leaq	modes.0(%rip), %rax
	movl	(%rcx,%rax), %eax
	cmpl	%eax, %edx
	je	.L27
.L26:
	movl	$1, %eax
	jmp	.L28
.L27:
	movq	$0, -32(%rbp)
	movl	$0, -48(%rbp)
	jmp	.L29
.L30:
	movl	-48(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	b(%rip), %rax
	movq	(%rdx,%rax), %rax
	vmovq	%rax, %xmm0
	call	rint@PLT
	vmovq	%xmm0, %rax
	vmovq	%rax, %xmm0
	call	bits
	movq	%rax, %rdx
	movq	-32(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%rax, -32(%rbp)
	movl	-48(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	b(%rip), %rax
	vmovsd	(%rdx,%rax), %xmm0
	vmovsd	.LC3(%rip), %xmm1
	vdivsd	%xmm1, %xmm0, %xmm1
	vmovsd	.LC1(%rip), %xmm0
	vaddsd	%xmm0, %xmm1, %xmm3
	vmovq	%xmm3, %rax
	vmovq	%rax, %xmm0
	call	bits
	movq	%rax, %rdx
	movq	-32(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%rax, -32(%rbp)
	movl	-48(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	b(%rip), %rax
	vmovsd	(%rdx,%rax), %xmm1
	vmovsd	.LC4(%rip), %xmm0
	vmulsd	%xmm0, %xmm1, %xmm4
	vmovq	%xmm4, %rax
	vmovq	%rax, %xmm0
	call	lrint@PLT
	movq	%rax, %rdx
	movq	-32(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%rax, -32(%rbp)
	movl	-48(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	b(%rip), %rax
	vmovsd	(%rdx,%rax), %xmm0
	vmovsd	.LC2(%rip), %xmm1
	vdivsd	%xmm1, %xmm0, %xmm0
	vcvtsd2ss	%xmm0, %xmm0, %xmm0
	vcvtss2sd	%xmm0, %xmm0, %xmm5
	vmovq	%xmm5, %rax
	vmovq	%rax, %xmm0
	call	bits
	movq	%rax, %rdx
	movq	-32(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%rax, -32(%rbp)
	addl	$1, -48(%rbp)
.L29:
	cmpl	$15, -48(%rbp)
	jle	.L30
	movq	-32(%rbp), %rax
	movq	%rax, %rdi
	call	print_num
	addl	$1, -52(%rbp)
.L25:
	cmpl	$3, -52(%rbp)
	jle	.L31
	movl	$0, %edi
	call	fesetround@PLT
	vxorpd	%xmm0, %xmm0, %xmm0
	vmovsd	%xmm0, -24(%rbp)
	movl	$0, -44(%rbp)
	jmp	.L32
.L33:
	movl	-44(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	b(%rip), %rax
	movq	(%rdx,%rax), %rax
	vmovq	%rax, %xmm0
	call	floor@PLT
	vmovsd	%xmm0, -88(%rbp)
	movl	-44(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	b(%rip), %rax
	movq	(%rdx,%rax), %rax
	vmovq	%rax, %xmm0
	call	ceil@PLT
	vaddsd	-88(%rbp), %xmm0, %xmm6
	vmovsd	%xmm6, -88(%rbp)
	movl	-44(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	b(%rip), %rax
	movq	(%rdx,%rax), %rax
	vmovq	%rax, %xmm0
	call	trunc@PLT
	vaddsd	-88(%rbp), %xmm0, %xmm0
	vmovsd	-24(%rbp), %xmm1
	vaddsd	%xmm0, %xmm1, %xmm0
	vmovsd	%xmm0, -24(%rbp)
	addl	$1, -44(%rbp)
.L32:
	cmpl	$15, -44(%rbp)
	jle	.L33
	movq	-24(%rbp), %rax
	vmovq	%rax, %xmm0
	call	bits
	movq	%rax, %rdi
	call	print_num
	movl	$3, %eax
.L28:
	movq	-8(%rbp), %rbx
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE5:
	.size	main, .-main
	.section	.rodata
	.align 16
	.type	modes.0, @object
	.size	modes.0, 16
modes.0:
	.long	0
	.long	1024
	.long	2048
	.long	3072
	.align 4
.LC0:
	.long	1077936128
	.align 8
.LC1:
	.long	-1717986918
	.long	1069128089
	.align 8
.LC2:
	.long	0
	.long	1075576832
	.align 8
.LC3:
	.long	0
	.long	1074266112
	.align 8
.LC4:
	.long	0
	.long	1073217536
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
