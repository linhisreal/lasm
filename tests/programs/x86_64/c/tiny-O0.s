	.file	"tiny.c"
	.text
	.data
	.align 8
	.type	seed, @object
	.size	seed, 8
seed:
	.quad	88172645463325252
	.text
	.type	next, @function
next:
.LFB0:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	seed(%rip), %rax
	salq	$13, %rax
	movq	%rax, %rdx
	movq	seed(%rip), %rax
	xorq	%rdx, %rax
	movq	%rax, seed(%rip)
	movq	seed(%rip), %rax
	shrq	$7, %rax
	movq	%rax, %rdx
	movq	seed(%rip), %rax
	xorq	%rdx, %rax
	movq	%rax, seed(%rip)
	movq	seed(%rip), %rax
	salq	$17, %rax
	movq	%rax, %rdx
	movq	seed(%rip), %rax
	xorq	%rdx, %rax
	movq	%rax, seed(%rip)
	movq	seed(%rip), %rax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	next, .-next
	.type	wide, @function
wide:
.LFB1:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$32, %rsp
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	call	next
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
	shrq	$60, %rax
	leaq	(%rax,%rax), %rdx
	leaq	powers.1(%rip), %rax
	movzwl	(%rdx,%rax), %eax
	movswq	%ax, %rax
	salq	$52, %rax
	movq	%rax, %rdx
	movq	-16(%rbp), %rax
	salq	$63, %rax
	orq	%rdx, %rax
	movq	%rax, -32(%rbp)
	movq	-16(%rbp), %rax
	andl	$2, %eax
	testq	%rax, %rax
	je	.L4
	call	next
	shrq	$12, %rax
	movq	%rax, %rdx
	movq	-32(%rbp), %rax
	orq	%rdx, %rax
	movq	%rax, -32(%rbp)
	jmp	.L5
.L4:
	movq	-16(%rbp), %rax
	andl	$4, %eax
	testq	%rax, %rax
	je	.L5
	movq	-16(%rbp), %rax
	shrq	$5, %rax
	andl	$7, %eax
	movq	%rax, %rdx
	movq	-32(%rbp), %rax
	orq	%rdx, %rax
	movq	%rax, -32(%rbp)
.L5:
	movq	-32(%rbp), %rax
	movq	%rax, -24(%rbp)
	vmovsd	-24(%rbp), %xmm0
	movq	-8(%rbp), %rax
	subq	%fs:40, %rax
	je	.L7
	call	__stack_chk_fail@PLT
.L7:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1:
	.size	wide, .-wide
	.type	narrow, @function
narrow:
.LFB2:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$32, %rsp
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	call	next
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
	shrq	$60, %rax
	movq	%rax, %rdx
	leaq	powers.0(%rip), %rax
	movzbl	(%rdx,%rax), %eax
	movzbl	%al, %eax
	sall	$23, %eax
	movl	%eax, %edx
	movq	-16(%rbp), %rax
	sall	$31, %eax
	orl	%edx, %eax
	movl	%eax, -24(%rbp)
	movq	-16(%rbp), %rax
	andl	$2, %eax
	testq	%rax, %rax
	je	.L9
	call	next
	shrq	$41, %rax
	movl	%eax, %edx
	movl	-24(%rbp), %eax
	orl	%edx, %eax
	movl	%eax, -24(%rbp)
	jmp	.L10
.L9:
	movq	-16(%rbp), %rax
	andl	$4, %eax
	testq	%rax, %rax
	je	.L10
	movq	-16(%rbp), %rax
	shrq	$5, %rax
	andl	$7, %eax
	movl	%eax, %edx
	movl	-24(%rbp), %eax
	orl	%edx, %eax
	movl	%eax, -24(%rbp)
.L10:
	movl	-24(%rbp), %eax
	movl	%eax, -20(%rbp)
	vmovss	-20(%rbp), %xmm0
	movq	-8(%rbp), %rax
	subq	%fs:40, %rax
	je	.L12
	call	__stack_chk_fail@PLT
.L12:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE2:
	.size	narrow, .-narrow
	.local	sums
	.comm	sums,80,32
	.type	wides, @function
wides:
.LFB3:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$32, %rsp
	movl	%edi, -20(%rbp)
	vmovsd	%xmm0, -32(%rbp)
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	movq	-32(%rbp), %rax
	movq	%rax, -16(%rbp)
	movl	-20(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	sums(%rip), %rax
	movq	(%rdx,%rax), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	movq	%rax, %rcx
	movq	-16(%rbp), %rax
	addq	%rax, %rcx
	movl	-20(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	sums(%rip), %rax
	movq	%rcx, (%rdx,%rax)
	nop
	movq	-8(%rbp), %rax
	subq	%fs:40, %rax
	je	.L14
	call	__stack_chk_fail@PLT
.L14:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE3:
	.size	wides, .-wides
	.type	narrows, @function
narrows:
.LFB4:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$32, %rsp
	movl	%edi, -20(%rbp)
	vmovss	%xmm0, -24(%rbp)
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	movl	-24(%rbp), %eax
	movl	%eax, -12(%rbp)
	movl	-20(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	sums(%rip), %rax
	movq	(%rdx,%rax), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	movl	-12(%rbp), %edx
	movl	%edx, %edx
	leaq	(%rax,%rdx), %rcx
	movl	-20(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	sums(%rip), %rax
	movq	%rcx, (%rdx,%rax)
	nop
	movq	-8(%rbp), %rax
	subq	%fs:40, %rax
	je	.L16
	call	__stack_chk_fail@PLT
.L16:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4:
	.size	narrows, .-narrows
	.section	.rodata
.LC3:
	.string	"%d %016llx\n"
.LC8:
	.string	"%g %g %g\n"
.LC13:
	.string	"%g %g\n"
	.text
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
	subq	$64, %rsp
	movl	$0, -56(%rbp)
	jmp	.L18
.L25:
	call	wide
	vmovq	%xmm0, %rax
	movq	%rax, -24(%rbp)
	call	wide
	vmovq	%xmm0, %rax
	movq	%rax, -16(%rbp)
	call	wide
	vmovq	%xmm0, %rax
	movq	%rax, -8(%rbp)
	vmovsd	-24(%rbp), %xmm0
	vaddsd	-16(%rbp), %xmm0, %xmm4
	vmovq	%xmm4, %rax
	vmovq	%rax, %xmm0
	movl	$0, %edi
	call	wides
	vmovsd	-24(%rbp), %xmm0
	vsubsd	-16(%rbp), %xmm0, %xmm5
	vmovq	%xmm5, %rax
	vmovq	%rax, %xmm0
	movl	$1, %edi
	call	wides
	vmovsd	-24(%rbp), %xmm0
	vmulsd	-16(%rbp), %xmm0, %xmm6
	vmovq	%xmm6, %rax
	vmovq	%rax, %xmm0
	movl	$2, %edi
	call	wides
	vxorpd	%xmm0, %xmm0, %xmm0
	vucomisd	-16(%rbp), %xmm0
	jp	.L29
	vxorpd	%xmm0, %xmm0, %xmm0
	vucomisd	-16(%rbp), %xmm0
	je	.L19
.L29:
	vmovsd	-24(%rbp), %xmm0
	vdivsd	-16(%rbp), %xmm0, %xmm7
	vmovq	%xmm7, %rax
	vmovq	%rax, %xmm0
	movl	$3, %edi
	call	wides
.L19:
	vmovsd	-24(%rbp), %xmm3
	vmovsd	-8(%rbp), %xmm4
	vfmadd132sd	-16(%rbp), %xmm4, %xmm3
	vmovq	%xmm3, %rax
	vmovq	%rax, %xmm0
	movl	$4, %edi
	call	wides
	vcvtsd2ss	-24(%rbp), %xmm5, %xmm5
	vmovd	%xmm5, %eax
	vmovd	%eax, %xmm0
	movl	$5, %edi
	call	narrows
	call	narrow
	vmovd	%xmm0, %eax
	movl	%eax, -44(%rbp)
	call	narrow
	vmovd	%xmm0, %eax
	movl	%eax, -40(%rbp)
	call	narrow
	vmovd	%xmm0, %eax
	movl	%eax, -36(%rbp)
	vmovss	-44(%rbp), %xmm0
	vaddss	-40(%rbp), %xmm0, %xmm6
	vmovd	%xmm6, %eax
	vmovd	%eax, %xmm0
	movl	$6, %edi
	call	narrows
	vmovss	-44(%rbp), %xmm0
	vmulss	-40(%rbp), %xmm0, %xmm0
	vsubss	-36(%rbp), %xmm0, %xmm7
	vmovd	%xmm7, %eax
	vmovd	%eax, %xmm0
	movl	$7, %edi
	call	narrows
	vxorps	%xmm0, %xmm0, %xmm0
	vucomiss	-40(%rbp), %xmm0
	jp	.L30
	vxorps	%xmm0, %xmm0, %xmm0
	vucomiss	-40(%rbp), %xmm0
	je	.L21
.L30:
	vmovss	-44(%rbp), %xmm0
	vdivss	-40(%rbp), %xmm0, %xmm3
	vmovd	%xmm3, %eax
	vmovd	%eax, %xmm0
	movl	$8, %edi
	call	narrows
.L21:
	vmovss	-40(%rbp), %xmm0
	vmovss	.LC2(%rip), %xmm1
	vxorps	%xmm1, %xmm0, %xmm0
	vmovss	-36(%rbp), %xmm4
	vfmadd132ss	-44(%rbp), %xmm4, %xmm0
	vmovd	%xmm0, %eax
	vmovd	%eax, %xmm0
	movl	$9, %edi
	call	narrows
	vmovsd	-16(%rbp), %xmm0
	vcomisd	-24(%rbp), %xmm0
	jbe	.L23
	movq	40+sums(%rip), %rax
	addq	$7, %rax
	movq	%rax, 40+sums(%rip)
.L23:
	addl	$1, -56(%rbp)
.L18:
	cmpl	$2999, -56(%rbp)
	jle	.L25
	movl	$0, -52(%rbp)
	jmp	.L26
.L27:
	movl	-52(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	sums(%rip), %rax
	movq	(%rdx,%rax), %rdx
	movl	-52(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC3(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	addl	$1, -52(%rbp)
.L26:
	cmpl	$9, -52(%rbp)
	jle	.L27
	vmovsd	.LC4(%rip), %xmm0
	vmovsd	%xmm0, -32(%rbp)
	vmovsd	-32(%rbp), %xmm0
	vmovsd	.LC5(%rip), %xmm1
	vsubsd	%xmm1, %xmm0, %xmm2
	vmovsd	-32(%rbp), %xmm0
	vmovsd	.LC6(%rip), %xmm1
	vdivsd	%xmm1, %xmm0, %xmm5
	vmovq	%xmm5, %rax
	vmovsd	.LC7(%rip), %xmm0
	vmovsd	%xmm0, %xmm0, %xmm1
	vmovq	%rax, %xmm0
	leaq	.LC8(%rip), %rax
	movq	%rax, %rdi
	movl	$3, %eax
	call	printf@PLT
	vmovss	.LC9(%rip), %xmm0
	vmovss	%xmm0, -48(%rbp)
	vmovsd	-32(%rbp), %xmm1
	vmovsd	.LC10(%rip), %xmm0
	vmulsd	%xmm0, %xmm1, %xmm1
	vmovsd	.LC11(%rip), %xmm0
	vmulsd	%xmm0, %xmm1, %xmm0
	vcvtsd2ss	%xmm0, %xmm0, %xmm0
	vcvtss2sd	%xmm0, %xmm0, %xmm2
	vmovss	-48(%rbp), %xmm0
	vmovss	.LC12(%rip), %xmm1
	vdivss	%xmm1, %xmm0, %xmm0
	vcvtss2sd	%xmm0, %xmm0, %xmm6
	vmovq	%xmm6, %rax
	vmovsd	%xmm2, %xmm2, %xmm1
	vmovq	%rax, %xmm0
	leaq	.LC13(%rip), %rax
	movq	%rax, %rdi
	movl	$2, %eax
	call	printf@PLT
	movl	$0, %eax
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE5:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	powers.1, @object
	.size	powers.1, 32
powers.1:
	.value	0
	.value	0
	.value	1
	.value	2
	.value	30
	.value	53
	.value	54
	.value	511
	.value	512
	.value	520
	.value	969
	.value	1022
	.value	1023
	.value	1024
	.value	1076
	.value	1534
	.align 16
	.type	powers.0, @object
	.size	powers.0, 16
powers.0:
	.string	""
	.string	""
	.ascii	"\001\002\f\030\031?@Fg~\177\200\227\276"
	.align 16
.LC2:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.align 8
.LC4:
	.long	0
	.long	1048576
	.align 8
.LC5:
	.long	0
	.long	1572864
	.align 8
.LC6:
	.long	0
	.long	1074790400
	.align 8
.LC7:
	.long	3
	.long	0
	.align 4
.LC9:
	.long	8388608
	.align 8
.LC10:
	.long	0
	.long	2144337920
	.align 8
.LC11:
	.long	662132636
	.long	933325862
	.align 4
.LC12:
	.long	1073741824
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
