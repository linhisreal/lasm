	.file	"avx512.c"
	.text
	.type	print_num, @function
print_num:
.LFB6430:
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movl	$22, %ecx
	movl	$10, %r9d
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movb	$10, 23(%rsp)
.L2:
	movq	%rdi, %rax
	xorl	%edx, %edx
	movq	%rcx, %r8
	movq	%rsp, %rsi
	divq	%r9
	addl	$48, %edx
	movb	%dl, (%rsp,%rcx)
	movq	%rdi, %rdx
	decq	%rcx
	movq	%rax, %rdi
	cmpq	$9, %rdx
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
	je	.L3
	call	__stack_chk_fail@PLT
.L3:
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE6430:
	.size	print_num, .-print_num
	.type	sum_bits, @function
sum_bits:
.LFB6431:
	.cfi_startproc
	xorl	%edx, %edx
	movabsq	$-3750763034362895579, %rax
	movabsq	$1099511628211, %rcx
.L8:
	cmpq	%rsi, %rdx
	je	.L10
	movzbl	(%rdi,%rdx), %r8d
	incq	%rdx
	xorq	%r8, %rax
	imulq	%rcx, %rax
	jmp	.L8
.L10:
	ret
	.cfi_endproc
.LFE6431:
	.size	sum_bits, .-sum_bits
	.type	dot.constprop.0, @function
dot.constprop.0:
.LFB6436:
	.cfi_startproc
	leaq	g(%rip), %rcx
	leaq	f(%rip), %rdx
	movl	$200, %eax
	movl	$255, %edi
	vxorps	%xmm0, %xmm0, %xmm0
	orl	$-1, %esi
.L13:
	cmpl	$16, %eax
	movl	%esi, %r8d
	cmovl	%edi, %r8d
	subl	$16, %eax
	addq	$64, %rcx
	addq	$64, %rdx
	kmovw	%r8d, %k1
	vmovups	-64(%rcx), %zmm1{%k1}{z}
	vmovups	-64(%rdx), %zmm2{%k1}{z}
	vfmadd231ps	%zmm1, %zmm2, %zmm0{%k1}
	cmpl	$-8, %eax
	jne	.L13
	vextractf64x4	$0x1, %zmm0, %ymm1
	vaddps	%ymm0, %ymm1, %ymm0
	vextractf128	$0x1, %ymm0, %xmm1
	vaddps	%xmm0, %xmm1, %xmm0
	vpermilps	$78, %xmm0, %xmm1
	vaddps	%xmm0, %xmm1, %xmm1
	vmovaps	%xmm1, %xmm0
	vshufps	$85, %xmm1, %xmm1, %xmm1
	vaddss	%xmm1, %xmm0, %xmm0
	ret
	.cfi_endproc
.LFE6436:
	.size	dot.constprop.0, .-dot.constprop.0
	.type	keep_even.constprop.0, @function
keep_even.constprop.0:
.LFB6437:
	.cfi_startproc
	movl	$1, %eax
	leaq	a(%rip), %rsi
	movl	$200, %ecx
	xorl	%edx, %edx
	movl	$255, %r9d
	vpbroadcastd	%eax, %zmm0
	leaq	b(%rip), %rdi
	orl	$-1, %r8d
.L18:
	cmpl	$16, %ecx
	movl	%r8d, %eax
	cmovl	%r9d, %eax
	subl	$16, %ecx
	addq	$64, %rsi
	kmovw	%eax, %k1
	vmovdqu32	-64(%rsi), %zmm1{%k1}{z}
	movslq	%edx, %rax
	vptestnmd	%zmm0, %zmm1, %k1{%k1}
	vpcompressd	%zmm1, (%rdi,%rax,4){%k1}
	kmovw	%k1, %eax
	popcntw	%ax, %ax
	movzwl	%ax, %eax
	addl	%eax, %edx
	cmpl	$-8, %ecx
	jne	.L18
	movl	%edx, %eax
	ret
	.cfi_endproc
.LFE6437:
	.size	keep_even.constprop.0, .-keep_even.constprop.0
	.type	below.constprop.0, @function
below.constprop.0:
.LFB6438:
	.cfi_startproc
	leaq	a(%rip), %rax
	xorl	%edx, %edx
	leaq	800(%rax), %rcx
.L22:
	xorl	%esi, %esi
	cmpl	$16, (%rax)
	setle	%sil
	addq	$4, %rax
	addl	%esi, %edx
	cmpq	%rax, %rcx
	jne	.L22
	movl	%edx, %eax
	ret
	.cfi_endproc
.LFE6438:
	.size	below.constprop.0, .-below.constprop.0
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB6435:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	xorl	%esi, %esi
	leaq	a(%rip), %rdi
	leaq	at(%rip), %r9
	leaq	bytes(%rip), %r10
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
	leaq	words(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	leaq	longs(%rip), %rbx
	pushq	%rcx
	.cfi_def_cfa_offset 64
	movl	seed(%rip), %ecx
.L25:
	imull	$1103515245, %ecx, %ecx
	movl	$1000, %r8d
	addl	$12345, %ecx
	movl	%ecx, %eax
	shrl	$8, %eax
	cltd
	idivl	%r8d
	movl	%ecx, %eax
	movl	$200, %r8d
	shrl	$16, %eax
	subl	$500, %edx
	movl	%edx, (%rdi,%rsi,4)
	xorl	%edx, %edx
	divl	%r8d
	movl	%ecx, %eax
	shrl	$11, %eax
	movb	%al, (%r10,%rsi)
	movl	%ecx, %eax
	shrl	$13, %eax
	movw	%ax, 0(%rbp,%rsi,2)
	movl	%ecx, %eax
	imulq	%rax, %rax
	movq	%rax, (%rbx,%rsi,8)
	movl	%edx, (%r9,%rsi,4)
	incq	%rsi
	cmpq	$200, %rsi
	jne	.L25
	vmovss	.LC1(%rip), %xmm1
	xorl	%ecx, %ecx
	leaq	b(%rip), %r12
	leaq	other(%rip), %r13
	movl	$3, %r11d
	movabsq	$-7046029254386353131, %r14
	leaq	f(%rip), %rsi
.L32:
	movslq	(%r9,%rcx,4), %rax
	movl	(%rdi,%rcx,4), %r8d
	movl	(%rdi,%rax,4), %edx
	movl	%r8d, %eax
	sarl	$2, %eax
	testl	%edx, %edx
	jle	.L27
	leal	(%rdx,%rdx,2), %eax
.L27:
	movl	%eax, (%r12,%rcx,4)
	movb	(%r10,%rcx), %al
	movl	%eax, %edx
	xorl	$90, %edx
	cmpb	$100, %al
	jbe	.L29
	leal	-100(%rax), %edx
.L29:
	movb	%dl, 0(%r13,%rcx)
	movw	0(%rbp,%rcx,2), %dx
	imull	$7, %edx, %eax
	cmpw	$9000, %dx
	jbe	.L31
	movl	%edx, %eax
	xorl	%edx, %edx
	divw	%r11w
.L31:
	movw	%ax, 0(%rbp,%rcx,2)
	movq	(%rbx,%rcx,8), %rax
	vcvtsi2ssl	%r8d, %xmm0, %xmm0
	movq	%rax, %rdx
	shrq	$29, %rax
	imulq	%r14, %rdx
	vmulss	%xmm1, %xmm0, %xmm0
	xorq	%rdx, %rax
	movq	%rax, (%rbx,%rcx,8)
	vmovss	%xmm0, (%rsi,%rcx,4)
	incq	%rcx
	cmpq	$200, %rcx
	jne	.L32
	vmovss	.LC4(%rip), %xmm4
	vmovss	.LC5(%rip), %xmm5
	xorl	%eax, %eax
	vxorps	%xmm3, %xmm3, %xmm3
	vmovsd	.LC6(%rip), %xmm2
	vmovss	.LC3(%rip), %xmm6
	leaq	g(%rip), %rdx
	leaq	d(%rip), %r15
	leaq	h(%rip), %r14
.L36:
	vmovss	(%rsi,%rax,4), %xmm0
	vcomiss	%xmm0, %xmm3
	vxorps	%xmm6, %xmm0, %xmm1
	ja	.L35
	vmovaps	%xmm0, %xmm1
	vfmadd132ss	%xmm4, %xmm5, %xmm1
.L35:
	vmovss	%xmm1, (%rdx,%rax,4)
	vcvtusi2sdq	(%rbx,%rax,8), %xmm1, %xmm1
	vcvtss2sh	%xmm0, %xmm0, %xmm0
	vdivsd	%xmm2, %xmm1, %xmm1
	vmovsd	%xmm1, (%r15,%rax,8)
	vcvtsi2shl	(%rdi,%rax,4), %xmm1, %xmm1
	vfmadd132sh	.LC7(%rip), %xmm1, %xmm0
	vmovw	%xmm0, (%r14,%rax,2)
	incq	%rax
	cmpq	$200, %rax
	jne	.L36
	movl	$800, %esi
	movq	%r12, %rdi
	call	sum_bits
	movq	%rax, %rdi
	call	print_num
	movl	$200, %esi
	movq	%r13, %rdi
	call	sum_bits
	movq	%rax, %rdi
	call	print_num
	movl	$400, %esi
	movq	%rbp, %rdi
	call	sum_bits
	movq	%rax, %rdi
	call	print_num
	movl	$1600, %esi
	movq	%rbx, %rdi
	call	sum_bits
	movq	%rax, %rdi
	call	print_num
	leaq	g(%rip), %rdx
	movl	$800, %esi
	movq	%rdx, %rdi
	call	sum_bits
	movq	%rax, %rdi
	call	print_num
	movl	$1600, %esi
	movq	%r15, %rdi
	call	sum_bits
	movq	%rax, %rdi
	call	print_num
	movl	$400, %esi
	movq	%r14, %rdi
	call	sum_bits
	movq	%rax, %rdi
	call	print_num
	call	below.constprop.0
	movslq	%eax, %rdi
	call	print_num
	call	keep_even.constprop.0
	movslq	%eax, %rbx
	movq	%rbx, %rdi
	call	print_num
	leaq	0(,%rbx,4), %rsi
	movq	%r12, %rdi
	call	sum_bits
	movq	%rax, %rdi
	call	print_num
	call	dot.constprop.0
	vaddss	.LC8(%rip), %xmm0, %xmm0
	vcvttss2usi	%xmm0, %rdi
	call	print_num
	popq	%rdx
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
	.cfi_endproc
.LFE6435:
	.size	main, .-main
	.local	h
	.comm	h,400,32
	.local	d
	.comm	d,1600,32
	.local	g
	.comm	g,800,32
	.local	f
	.comm	f,800,32
	.local	longs
	.comm	longs,1600,32
	.local	words
	.comm	words,400,32
	.local	other
	.comm	other,200,32
	.local	bytes
	.comm	bytes,200,32
	.local	at
	.comm	at,800,32
	.local	b
	.comm	b,800,32
	.local	a
	.comm	a,800,32
	.data
	.align 4
	.type	seed, @object
	.size	seed, 4
seed:
	.long	9
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC1:
	.long	1040187392
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC3:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.section	.rodata.cst4
	.align 4
.LC4:
	.long	1056964608
	.align 4
.LC5:
	.long	1065353216
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC6:
	.long	0
	.long	1074266112
	.set	.LC7,.LC1+2
	.section	.rodata.cst4
	.align 4
.LC8:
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
