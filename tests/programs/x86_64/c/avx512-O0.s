	.file	"avx512.c"
	.text
	.type	sys3, @function
sys3:
.LFB4863:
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
.LFE4863:
	.size	sys3, .-sys3
	.type	print, @function
print:
.LFB4864:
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
.LFE4864:
	.size	print, .-print
	.type	print_num, @function
print_num:
.LFB4865:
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
	decl	-36(%rbp)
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
.LFE4865:
	.size	print_num, .-print_num
	.data
	.align 4
	.type	seed, @object
	.size	seed, 4
seed:
	.long	9
	.local	a
	.comm	a,800,32
	.local	b
	.comm	b,800,32
	.local	at
	.comm	at,800,32
	.local	bytes
	.comm	bytes,200,32
	.local	other
	.comm	other,200,32
	.local	words
	.comm	words,400,32
	.local	longs
	.comm	longs,1600,32
	.local	f
	.comm	f,800,32
	.local	g
	.comm	g,800,32
	.local	d
	.comm	d,1600,32
	.local	h
	.comm	h,400,32
	.text
	.type	sum_bits, @function
sum_bits:
.LFB4866:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, -40(%rbp)
	movq	%rsi, -48(%rbp)
	movq	-40(%rbp), %rax
	movq	%rax, -8(%rbp)
	movabsq	$-3750763034362895579, %rax
	movq	%rax, -24(%rbp)
	movq	$0, -16(%rbp)
	jmp	.L8
.L9:
	movq	-8(%rbp), %rdx
	movq	-16(%rbp), %rax
	addq	%rdx, %rax
	movzbl	(%rax), %eax
	movzbl	%al, %eax
	xorq	-24(%rbp), %rax
	movabsq	$1099511628211, %rdx
	imulq	%rdx, %rax
	movq	%rax, -24(%rbp)
	incq	-16(%rbp)
.L8:
	movq	-16(%rbp), %rax
	cmpq	-48(%rbp), %rax
	jb	.L9
	movq	-24(%rbp), %rax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4866:
	.size	sum_bits, .-sum_bits
	.type	below, @function
below:
.LFB4867:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, -24(%rbp)
	movl	%esi, -28(%rbp)
	movl	%edx, -32(%rbp)
	movl	$0, -8(%rbp)
	movl	$0, -4(%rbp)
	jmp	.L12
.L13:
	movl	-4(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movl	(%rax), %eax
	cmpl	%eax, -32(%rbp)
	setg	%al
	movzbl	%al, %eax
	addl	%eax, -8(%rbp)
	incl	-4(%rbp)
.L12:
	movl	-4(%rbp), %eax
	cmpl	-28(%rbp), %eax
	jl	.L13
	movl	-8(%rbp), %eax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4867:
	.size	below, .-below
	.type	keep_even, @function
keep_even:
.LFB4868:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	andq	$-64, %rsp
	subq	$264, %rsp
	movq	%rdi, -48(%rsp)
	movq	%rsi, -56(%rsp)
	movl	%edx, -60(%rsp)
	movl	$0, -20(%rsp)
	movl	$0, -16(%rsp)
	jmp	.L16
.L23:
	movl	-60(%rsp), %eax
	subl	-16(%rsp), %eax
	cmpl	$15, %eax
	jg	.L17
	movl	-60(%rsp), %eax
	subl	-16(%rsp), %eax
	movl	$1, %edx
	shlx	%eax, %edx, %eax
	decl	%eax
	jmp	.L18
.L17:
	movl	$-1, %eax
.L18:
	movw	%ax, -30(%rsp)
	movl	-16(%rsp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	movq	-56(%rsp), %rax
	addq	%rax, %rdx
	movzwl	-30(%rsp), %eax
	movw	%ax, -22(%rsp)
	movq	%rdx, (%rsp)
	movzwl	-22(%rsp), %edx
	vpxor	%xmm0, %xmm0, %xmm0
	movq	(%rsp), %rax
	kmovw	%edx, %k1
	vmovdqu32	(%rax), %zmm0{%k1}
	vmovdqa64	%zmm0, 8(%rsp)
	movl	$1, -12(%rsp)
	vpbroadcastd	-12(%rsp), %zmm0
	vmovdqa64	%zmm0, %zmm1
	movzwl	-30(%rsp), %eax
	movw	%ax, -24(%rsp)
	vmovdqa64	8(%rsp), %zmm0
	vmovdqa64	%zmm0, 136(%rsp)
	vmovdqa64	%zmm1, 200(%rsp)
	movzwl	-24(%rsp), %eax
	vmovdqa32	200(%rsp), %zmm1
	vmovdqa32	136(%rsp), %zmm0
	kmovw	%eax, %k2
	vptestnmd	%zmm1, %zmm0, %k0{%k2}
	kmovw	%k0, %eax
	movw	%ax, -28(%rsp)
	movzwl	-28(%rsp), %eax
	movl	-20(%rsp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,4), %rcx
	movq	-48(%rsp), %rdx
	addq	%rcx, %rdx
	movq	%rdx, -8(%rsp)
	movw	%ax, -26(%rsp)
	vmovdqa64	8(%rsp), %zmm0
	vmovdqa64	%zmm0, 72(%rsp)
	movzwl	-26(%rsp), %edx
	vmovdqa32	72(%rsp), %zmm0
	movq	-8(%rsp), %rax
	kmovw	%edx, %k3
	vpcompressd	%zmm0, (%rax){%k3}
	nop
	movzwl	-28(%rsp), %eax
	popcntl	%eax, %eax
	addl	%eax, -20(%rsp)
	addl	$16, -16(%rsp)
.L16:
	movl	-16(%rsp), %eax
	cmpl	-60(%rsp), %eax
	jl	.L23
	movl	-20(%rsp), %eax
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4868:
	.size	keep_even, .-keep_even
	.type	dot, @function
dot:
.LFB4869:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	andq	$-64, %rsp
	subq	$704, %rsp
	movq	%rdi, 40(%rsp)
	movq	%rsi, 32(%rsp)
	movl	%edx, 28(%rsp)
	movq	%fs:40, %rax
	movq	%rax, 696(%rsp)
	xorl	%eax, %eax
	vxorps	%xmm0, %xmm0, %xmm0
	vmovaps	%zmm0, 320(%rsp)
	movl	$0, 60(%rsp)
	jmp	.L27
.L35:
	movl	28(%rsp), %eax
	subl	60(%rsp), %eax
	cmpl	$15, %eax
	jg	.L28
	movl	28(%rsp), %eax
	subl	60(%rsp), %eax
	movl	$1, %edx
	shlx	%eax, %edx, %eax
	decl	%eax
	jmp	.L29
.L28:
	movl	$-1, %eax
.L29:
	movw	%ax, 52(%rsp)
	movzwl	52(%rsp), %eax
	movl	60(%rsp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,4), %rcx
	movq	32(%rsp), %rdx
	addq	%rdx, %rcx
	movzwl	52(%rsp), %edx
	movw	%dx, 58(%rsp)
	movq	%rcx, 72(%rsp)
	movzwl	58(%rsp), %ecx
	vxorps	%xmm0, %xmm0, %xmm0
	movq	72(%rsp), %rdx
	kmovw	%ecx, %k1
	vmovups	(%rdx), %zmm0{%k1}
	nop
	movl	60(%rsp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,4), %rcx
	movq	40(%rsp), %rdx
	addq	%rdx, %rcx
	movzwl	52(%rsp), %edx
	movw	%dx, 56(%rsp)
	movq	%rcx, 64(%rsp)
	movzwl	56(%rsp), %ecx
	vxorps	%xmm1, %xmm1, %xmm1
	movq	64(%rsp), %rdx
	kmovw	%ecx, %k2
	vmovups	(%rdx), %zmm1{%k2}
	nop
	vmovaps	%zmm1, 384(%rsp)
	vmovaps	%zmm0, 448(%rsp)
	vmovaps	320(%rsp), %zmm0
	vmovaps	%zmm0, 512(%rsp)
	movw	%ax, 54(%rsp)
	movzwl	54(%rsp), %eax
	cwtl
	vmovaps	384(%rsp), %zmm2
	vmovaps	448(%rsp), %zmm1
	vmovaps	512(%rsp), %zmm0
	kmovw	%eax, %k3
	vfmadd231ps	%zmm1, %zmm2, %zmm0{%k3}
	nop
	vmovaps	%zmm0, 320(%rsp)
	addl	$16, 60(%rsp)
.L27:
	movl	60(%rsp), %eax
	cmpl	28(%rsp), %eax
	jl	.L35
	vmovaps	320(%rsp), %zmm0
	vmovaps	%zmm0, 576(%rsp)
	vmovapd	160(%rsp), %ymm1
	vmovapd	576(%rsp), %zmm0
	movl	$-1, %eax
	kmovb	%eax, %k4
	vextractf64x4	$0x1, %zmm0, %ymm1{%k4}
	vmovapd	%ymm1, 192(%rsp)
	vmovapd	224(%rsp), %ymm1
	vmovapd	576(%rsp), %zmm0
	movl	$-1, %eax
	kmovb	%eax, %k5
	vextractf64x4	$0x0, %zmm0, %ymm1{%k5}
	vmovapd	%ymm1, 256(%rsp)
	vmovaps	192(%rsp), %ymm0
	vaddps	256(%rsp), %ymm0, %ymm0
	vmovaps	%ymm0, 288(%rsp)
	vmovaps	288(%rsp), %ymm0
	vextractf128	$0x1, %ymm0, 96(%rsp)
	vmovaps	288(%rsp), %ymm0
	vmovaps	%xmm0, 112(%rsp)
	vmovaps	96(%rsp), %xmm0
	vaddps	112(%rsp), %xmm0, %xmm0
	vmovaps	%xmm0, 128(%rsp)
	vmovaps	128(%rsp), %xmm0
	vpermilps	$78, %xmm0, %xmm0
	vmovaps	%xmm0, 144(%rsp)
	vmovaps	128(%rsp), %xmm0
	vaddps	144(%rsp), %xmm0, %xmm0
	vmovaps	%xmm0, 80(%rsp)
	vmovss	80(%rsp), %xmm1
	vmovss	84(%rsp), %xmm0
	vaddss	%xmm0, %xmm1, %xmm0
	movq	696(%rsp), %rax
	subq	%fs:40, %rax
	je	.L40
	call	__stack_chk_fail@PLT
.L40:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4869:
	.size	dot, .-dot
	.globl	main
	.type	main, @function
main:
.LFB4870:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$32, %rsp
	movl	seed(%rip), %eax
	movl	%eax, -20(%rbp)
	movl	$0, -16(%rbp)
	jmp	.L42
.L43:
	movl	-20(%rbp), %eax
	imull	$1103515245, %eax, %eax
	addl	$12345, %eax
	movl	%eax, -20(%rbp)
	movl	-20(%rbp), %eax
	shrl	$8, %eax
	movl	%eax, %edx
	movslq	%edx, %rax
	imulq	$274877907, %rax, %rax
	shrq	$32, %rax
	sarl	$6, %eax
	movl	%edx, %ecx
	sarl	$31, %ecx
	subl	%ecx, %eax
	imull	$1000, %eax, %ecx
	movl	%edx, %eax
	subl	%ecx, %eax
	leal	-500(%rax), %ecx
	movl	-16(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	a(%rip), %rax
	movl	%ecx, (%rdx,%rax)
	movl	-20(%rbp), %eax
	shrl	$16, %eax
	movl	%eax, %ecx
	movl	%ecx, %eax
	imulq	$1374389535, %rax, %rax
	shrq	$32, %rax
	shrl	$6, %eax
	imull	$200, %eax, %edx
	movl	%ecx, %eax
	subl	%edx, %eax
	movl	%eax, %ecx
	movl	-16(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	at(%rip), %rax
	movl	%ecx, (%rdx,%rax)
	movl	-20(%rbp), %eax
	shrl	$11, %eax
	movl	%eax, %ecx
	movl	-16(%rbp), %eax
	cltq
	leaq	bytes(%rip), %rdx
	movb	%cl, (%rax,%rdx)
	movl	-20(%rbp), %eax
	shrl	$13, %eax
	movl	%eax, %ecx
	movl	-16(%rbp), %eax
	cltq
	leaq	(%rax,%rax), %rdx
	leaq	words(%rip), %rax
	movw	%cx, (%rdx,%rax)
	movl	-20(%rbp), %edx
	movl	-20(%rbp), %eax
	imulq	%rdx, %rax
	movl	-16(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,8), %rcx
	leaq	longs(%rip), %rdx
	movq	%rax, (%rcx,%rdx)
	incl	-16(%rbp)
.L42:
	cmpl	$199, -16(%rbp)
	jle	.L43
	movl	$0, -12(%rbp)
	jmp	.L44
.L51:
	movl	-12(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	at(%rip), %rax
	movl	(%rdx,%rax), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	a(%rip), %rax
	movl	(%rdx,%rax), %eax
	testl	%eax, %eax
	jle	.L45
	movl	-12(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	at(%rip), %rax
	movl	(%rdx,%rax), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	a(%rip), %rax
	movl	(%rdx,%rax), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	jmp	.L46
.L45:
	movl	-12(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	a(%rip), %rax
	movl	(%rdx,%rax), %eax
	sarl	$2, %eax
.L46:
	movl	-12(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,4), %rcx
	leaq	b(%rip), %rdx
	movl	%eax, (%rcx,%rdx)
	movl	-12(%rbp), %eax
	cltq
	leaq	bytes(%rip), %rdx
	movzbl	(%rax,%rdx), %eax
	cmpb	$100, %al
	jbe	.L47
	movl	-12(%rbp), %eax
	cltq
	leaq	bytes(%rip), %rdx
	movzbl	(%rax,%rdx), %eax
	subl	$100, %eax
	jmp	.L48
.L47:
	movl	-12(%rbp), %eax
	cltq
	leaq	bytes(%rip), %rdx
	movzbl	(%rax,%rdx), %eax
	xorl	$90, %eax
.L48:
	movl	-12(%rbp), %edx
	movslq	%edx, %rdx
	leaq	other(%rip), %rcx
	movb	%al, (%rdx,%rcx)
	movl	-12(%rbp), %eax
	cltq
	leaq	(%rax,%rax), %rdx
	leaq	words(%rip), %rax
	movzwl	(%rdx,%rax), %eax
	cmpw	$9000, %ax
	jbe	.L49
	movl	-12(%rbp), %eax
	cltq
	leaq	(%rax,%rax), %rdx
	leaq	words(%rip), %rax
	movzwl	(%rdx,%rax), %eax
	movzwl	%ax, %eax
	imull	$43691, %eax, %eax
	shrl	$16, %eax
	shrw	%ax
	jmp	.L50
.L49:
	movl	-12(%rbp), %eax
	cltq
	leaq	(%rax,%rax), %rdx
	leaq	words(%rip), %rax
	movzwl	(%rdx,%rax), %edx
	movl	%edx, %eax
	sall	$3, %eax
	subl	%edx, %eax
.L50:
	movl	-12(%rbp), %edx
	movslq	%edx, %rdx
	leaq	(%rdx,%rdx), %rcx
	leaq	words(%rip), %rdx
	movw	%ax, (%rcx,%rdx)
	movl	-12(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	longs(%rip), %rax
	movq	(%rdx,%rax), %rdx
	movabsq	$-7046029254386353131, %rax
	imulq	%rdx, %rax
	movl	-12(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,8), %rcx
	leaq	longs(%rip), %rdx
	movq	(%rcx,%rdx), %rdx
	shrq	$29, %rdx
	xorq	%rdx, %rax
	movq	%rax, %rcx
	movl	-12(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	longs(%rip), %rax
	movq	%rcx, (%rdx,%rax)
	movl	-12(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	a(%rip), %rax
	movl	(%rdx,%rax), %eax
	vcvtsi2ssl	%eax, %xmm0, %xmm0
	vmovss	.LC0(%rip), %xmm1
	vdivss	%xmm1, %xmm0, %xmm0
	movl	-12(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	f(%rip), %rax
	vmovss	%xmm0, (%rdx,%rax)
	incl	-12(%rbp)
.L44:
	cmpl	$199, -12(%rbp)
	jle	.L51
	movl	$0, -8(%rbp)
	jmp	.L52
.L56:
	movl	-8(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	f(%rip), %rax
	vmovss	(%rdx,%rax), %xmm1
	vxorps	%xmm0, %xmm0, %xmm0
	vcomiss	%xmm1, %xmm0
	jbe	.L59
	movl	-8(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	f(%rip), %rax
	vmovss	(%rdx,%rax), %xmm0
	vmovss	.LC2(%rip), %xmm1
	vxorps	%xmm1, %xmm0, %xmm0
	jmp	.L55
.L59:
	movl	-8(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	f(%rip), %rax
	vmovss	(%rdx,%rax), %xmm1
	vmovss	.LC3(%rip), %xmm0
	vmulss	%xmm0, %xmm1, %xmm0
	vmovss	.LC4(%rip), %xmm1
	vaddss	%xmm1, %xmm0, %xmm0
.L55:
	movl	-8(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	g(%rip), %rax
	vmovss	%xmm0, (%rdx,%rax)
	movl	-8(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	longs(%rip), %rax
	movq	(%rdx,%rax), %rax
	vcvtusi2sdq	%rax, %xmm0, %xmm0
	vmovsd	.LC5(%rip), %xmm1
	vdivsd	%xmm1, %xmm0, %xmm0
	movl	-8(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	d(%rip), %rax
	vmovsd	%xmm0, (%rdx,%rax)
	movl	-8(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	f(%rip), %rax
	vmovss	(%rdx,%rax), %xmm0
	vcvtss2sh	%xmm0, %xmm0, %xmm0
	vmovw	.LC6(%rip), %xmm1
	vmulsh	%xmm1, %xmm0, %xmm1
	movl	-8(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	a(%rip), %rax
	movl	(%rdx,%rax), %eax
	vcvtsi2shl	%eax, %xmm0, %xmm0
	vaddsh	%xmm0, %xmm1, %xmm0
	movl	-8(%rbp), %eax
	cltq
	leaq	(%rax,%rax), %rdx
	leaq	h(%rip), %rax
	vmovw	%xmm0, (%rdx,%rax)
	incl	-8(%rbp)
.L52:
	cmpl	$199, -8(%rbp)
	jle	.L56
	movl	$800, %esi
	leaq	b(%rip), %rax
	movq	%rax, %rdi
	call	sum_bits
	movq	%rax, %rdi
	call	print_num
	movl	$200, %esi
	leaq	other(%rip), %rax
	movq	%rax, %rdi
	call	sum_bits
	movq	%rax, %rdi
	call	print_num
	movl	$400, %esi
	leaq	words(%rip), %rax
	movq	%rax, %rdi
	call	sum_bits
	movq	%rax, %rdi
	call	print_num
	movl	$1600, %esi
	leaq	longs(%rip), %rax
	movq	%rax, %rdi
	call	sum_bits
	movq	%rax, %rdi
	call	print_num
	movl	$800, %esi
	leaq	g(%rip), %rax
	movq	%rax, %rdi
	call	sum_bits
	movq	%rax, %rdi
	call	print_num
	movl	$1600, %esi
	leaq	d(%rip), %rax
	movq	%rax, %rdi
	call	sum_bits
	movq	%rax, %rdi
	call	print_num
	movl	$400, %esi
	leaq	h(%rip), %rax
	movq	%rax, %rdi
	call	sum_bits
	movq	%rax, %rdi
	call	print_num
	movl	$17, %edx
	movl	$200, %esi
	leaq	a(%rip), %rax
	movq	%rax, %rdi
	call	below
	cltq
	movq	%rax, %rdi
	call	print_num
	movl	$200, %edx
	leaq	a(%rip), %rax
	movq	%rax, %rsi
	leaq	b(%rip), %rax
	movq	%rax, %rdi
	call	keep_even
	movl	%eax, -4(%rbp)
	movl	-4(%rbp), %eax
	cltq
	movq	%rax, %rdi
	call	print_num
	movl	-4(%rbp), %eax
	cltq
	salq	$2, %rax
	movq	%rax, %rsi
	leaq	b(%rip), %rax
	movq	%rax, %rdi
	call	sum_bits
	movq	%rax, %rdi
	call	print_num
	movl	$200, %edx
	leaq	g(%rip), %rax
	movq	%rax, %rsi
	leaq	f(%rip), %rax
	movq	%rax, %rdi
	call	dot
	vmovd	%xmm0, %eax
	vmovss	.LC7(%rip), %xmm0
	vmovd	%eax, %xmm2
	vaddss	%xmm0, %xmm2, %xmm0
	vcvttss2usi	%xmm0, %rax
	movq	%rax, %rdi
	call	print_num
	movl	$0, %eax
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4870:
	.size	main, .-main
	.section	.rodata
	.align 4
.LC0:
	.long	1090519040
	.align 16
.LC2:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.align 4
.LC3:
	.long	1056964608
	.align 4
.LC4:
	.long	1065353216
	.align 8
.LC5:
	.long	0
	.long	1074266112
	.align 2
.LC6:
	.value	15872
	.align 4
.LC7:
	.long	1203982336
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
