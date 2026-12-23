	.file	"avx512.c"
	.text
	.p2align 4
	.type	print_num, @function
print_num:
.LFB6435:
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
	decq	%rdi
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
	jne	.L8
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L8:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE6435:
	.size	print_num, .-print_num
	.p2align 4
	.type	dot.constprop.0, @function
dot.constprop.0:
.LFB6441:
	.cfi_startproc
	vxorps	%xmm0, %xmm0, %xmm0
	leaq	g(%rip), %rdi
	leaq	f(%rip), %rsi
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L11:
	leaq	(%rdi,%rax), %rcx
	leaq	(%rsi,%rax), %rdx
	cmpq	$768, %rax
	jne	.L12
	movl	$255, %eax
	kmovw	%eax, %k1
	vmovups	(%rcx), %zmm1{%k1}{z}
	vmovups	(%rdx), %zmm2{%k1}{z}
	vfmadd231ps	%zmm1, %zmm2, %zmm0{%k1}
	vextractf64x4	$0x1, %zmm0, %ymm1
	vaddps	%ymm0, %ymm1, %ymm0
	vextractf128	$0x1, %ymm0, %xmm1
	vaddps	%xmm0, %xmm1, %xmm0
	vpermilps	$78, %xmm0, %xmm1
	vaddps	%xmm0, %xmm1, %xmm1
	vmovaps	%xmm1, %xmm0
	vshufps	$85, %xmm1, %xmm1, %xmm1
	vaddss	%xmm1, %xmm0, %xmm0
	vzeroupper
	ret
	.p2align 4,,10
	.p2align 3
.L12:
	vmovups	(%rcx), %zmm1
	vmovups	(%rdx), %zmm2
	addq	$64, %rax
	vfmadd231ps	%zmm1, %zmm2, %zmm0
	jmp	.L11
	.cfi_endproc
.LFE6441:
	.size	dot.constprop.0, .-dot.constprop.0
	.p2align 4
	.type	keep_even.constprop.0, @function
keep_even.constprop.0:
.LFB6442:
	.cfi_startproc
	leaq	a(%rip), %rax
	movl	$1, %edx
	leaq	b(%rip), %rdi
	xorl	%ecx, %ecx
	leaq	768(%rax), %r8
	leaq	832(%rax), %r9
	vpbroadcastd	%edx, %zmm1
	.p2align 4,,10
	.p2align 3
.L15:
	movslq	%ecx, %rdx
	leaq	(%rdi,%rdx,4), %rsi
	cmpq	%rax, %r8
	jne	.L18
	movl	$255, %eax
	kmovw	%eax, %k1
	movl	$1, %eax
	vmovdqu32	768+a(%rip), %zmm1{%k1}{z}
	vpbroadcastd	%eax, %zmm0
	vptestnmd	%zmm0, %zmm1, %k1{%k1}
	kmovw	%k1, %eax
	vpcompressd	%zmm1, (%rsi){%k1}
	popcntl	%eax, %eax
	addl	%eax, %ecx
.L13:
	movl	%ecx, %eax
	vzeroupper
	ret
	.p2align 4,,10
	.p2align 3
.L18:
	vmovdqu32	(%rax), %zmm0
	addq	$64, %rax
	vptestnmd	%zmm1, %zmm0, %k1
	vptestnmd	%zmm1, %zmm0, %k0
	vpcompressd	%zmm0, (%rsi){%k1}
	kmovd	%k0, %edx
	popcntl	%edx, %edx
	addl	%edx, %ecx
	cmpq	%r9, %rax
	jne	.L15
	jmp	.L13
	.cfi_endproc
.LFE6442:
	.size	keep_even.constprop.0, .-keep_even.constprop.0
	.p2align 4
	.type	below.constprop.0, @function
below.constprop.0:
.LFB6443:
	.cfi_startproc
	leaq	a(%rip), %rax
	movl	$16, %edx
	vpxor	%xmm1, %xmm1, %xmm1
	leaq	800(%rax), %rcx
	vpbroadcastd	%edx, %ymm2
	.p2align 4,,10
	.p2align 3
.L20:
	vpminsd	(%rax), %ymm2, %ymm0
	addq	$32, %rax
	vpcmpeqd	-32(%rax), %ymm0, %ymm0
	vpsubd	%ymm0, %ymm1, %ymm1
	cmpq	%rax, %rcx
	jne	.L20
	vmovdqa	%xmm1, %xmm0
	vextracti128	$0x1, %ymm1, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vpsrldq	$8, %xmm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vpsrldq	$4, %xmm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vmovd	%xmm0, %eax
	vzeroupper
	ret
	.cfi_endproc
.LFE6443:
	.size	below.constprop.0, .-below.constprop.0
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB6440:
	.cfi_startproc
	endbr64
	pushq	%r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	movl	seed(%rip), %eax
	xorl	%edx, %edx
	leaq	a(%rip), %rsi
	leaq	at(%rip), %r10
	leaq	bytes(%rip), %r9
	leaq	words(%rip), %r8
	leaq	longs(%rip), %rdi
	pushq	%r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	pushq	%r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	pushq	%rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	pushq	%rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	.p2align 4,,10
	.p2align 3
.L23:
	imull	$1103515245, %eax, %eax
	addl	$12345, %eax
	movl	%eax, %r11d
	shrl	$8, %r11d
	movl	%r11d, %ecx
	imulq	$274877907, %rcx, %rcx
	shrq	$38, %rcx
	imull	$1000, %ecx, %ecx
	subl	%ecx, %r11d
	subl	$500, %r11d
	movl	%r11d, (%rsi,%rdx,4)
	movl	%eax, %r11d
	shrl	$16, %r11d
	movl	%r11d, %ecx
	imulq	$1374389535, %rcx, %rcx
	shrq	$38, %rcx
	imull	$200, %ecx, %ecx
	subl	%ecx, %r11d
	movl	%eax, %ecx
	shrl	$11, %ecx
	movl	%r11d, (%r10,%rdx,4)
	movb	%cl, (%r9,%rdx)
	movl	%eax, %ecx
	shrl	$13, %ecx
	movw	%cx, (%r8,%rdx,2)
	movl	%eax, %ecx
	imulq	%rcx, %rcx
	movq	%rcx, (%rdi,%rdx,8)
	incq	%rdx
	cmpq	$200, %rdx
	jne	.L23
	vmovss	.LC2(%rip), %xmm1
	vxorps	%xmm2, %xmm2, %xmm2
	xorl	%eax, %eax
	leaq	b(%rip), %rbx
	leaq	other(%rip), %rbp
	leaq	f(%rip), %rdx
	movabsq	$-7046029254386353131, %r11
	jmp	.L30
	.p2align 4,,10
	.p2align 3
.L60:
	imull	$43691, %ecx, %r13d
	shrl	$17, %r13d
.L29:
	vcvtsi2ssl	%r12d, %xmm2, %xmm0
	movq	(%rdi,%rax,8), %rcx
	movw	%r13w, (%r8,%rax,2)
	movq	%rcx, %r13
	imulq	%r11, %rcx
	shrq	$29, %r13
	vmulss	%xmm1, %xmm0, %xmm0
	xorq	%r13, %rcx
	movq	%rcx, (%rdi,%rax,8)
	vmovss	%xmm0, (%rdx,%rax,4)
	incq	%rax
	cmpq	$200, %rax
	je	.L59
.L30:
	movslq	(%r10,%rax,4), %rcx
	movl	(%rsi,%rax,4), %r12d
	movl	(%rsi,%rcx,4), %r13d
	movl	%r12d, %ecx
	sarl	$2, %ecx
	leal	0(%r13,%r13,2), %r14d
	testl	%r13d, %r13d
	movzbl	(%r9,%rax), %r13d
	cmovg	%r14d, %ecx
	leal	-100(%r13), %r14d
	movl	%ecx, (%rbx,%rax,4)
	movl	%r13d, %ecx
	xorl	$90, %ecx
	cmpb	$101, %r13b
	cmovnb	%r14d, %ecx
	movb	%cl, 0(%rbp,%rax)
	movzwl	(%r8,%rax,2), %ecx
	cmpw	$9000, %cx
	ja	.L60
	leal	0(,%rcx,8), %r13d
	subl	%ecx, %r13d
	jmp	.L29
.L59:
	vmovsd	.LC7(%rip), %xmm6
	vmovw	.LC8(%rip), %xmm5
	xorl	%eax, %eax
	leaq	g(%rip), %r9
	vmovss	.LC5(%rip), %xmm8
	vmovss	.LC6(%rip), %xmm7
	leaq	d(%rip), %r8
	leaq	h(%rip), %rcx
	vxorps	%xmm4, %xmm4, %xmm4
	vmovss	.LC4(%rip), %xmm3
	.p2align 4,,10
	.p2align 3
.L34:
	vmovss	(%rdx,%rax,4), %xmm0
	vcomiss	%xmm0, %xmm4
	vxorps	%xmm3, %xmm0, %xmm1
	ja	.L33
	vmovaps	%xmm0, %xmm1
	vfmadd132ss	%xmm8, %xmm7, %xmm1
.L33:
	vmovss	%xmm1, (%r9,%rax,4)
	vcvtusi2sdq	(%rdi,%rax,8), %xmm2, %xmm1
	vcvtss2sh	%xmm0, %xmm0, %xmm0
	vdivsd	%xmm6, %xmm1, %xmm1
	vmovsd	%xmm1, (%r8,%rax,8)
	vcvtsi2shl	(%rsi,%rax,4), %xmm1, %xmm1
	vfmadd132sh	%xmm5, %xmm1, %xmm0
	vmovw	%xmm0, (%rcx,%rax,2)
	incq	%rax
	cmpq	$200, %rax
	jne	.L34
	leaq	b(%rip), %rbp
	movabsq	$-3750763034362895579, %rdi
	movabsq	$1099511628211, %rcx
	leaq	800(%rbp), %rsi
	movq	%rbp, %rax
	.p2align 4,,10
	.p2align 3
.L35:
	movzbl	(%rax), %edx
	incq	%rax
	xorq	%rdx, %rdi
	imulq	%rcx, %rdi
	cmpq	%rsi, %rax
	jne	.L35
	call	print_num
	leaq	other(%rip), %rax
	movabsq	$-3750763034362895579, %rdi
	movabsq	$1099511628211, %rcx
	leaq	200(%rax), %rsi
	.p2align 4,,10
	.p2align 3
.L36:
	movzbl	(%rax), %edx
	incq	%rax
	xorq	%rdx, %rdi
	imulq	%rcx, %rdi
	cmpq	%rax, %rsi
	jne	.L36
	call	print_num
	leaq	words(%rip), %rax
	movabsq	$-3750763034362895579, %rdi
	movabsq	$1099511628211, %rcx
	leaq	400(%rax), %rsi
	.p2align 4,,10
	.p2align 3
.L37:
	movzbl	(%rax), %edx
	incq	%rax
	xorq	%rdx, %rdi
	imulq	%rcx, %rdi
	cmpq	%rax, %rsi
	jne	.L37
	call	print_num
	leaq	longs(%rip), %rax
	movabsq	$-3750763034362895579, %rdi
	movabsq	$1099511628211, %rcx
	leaq	1600(%rax), %rsi
	.p2align 4,,10
	.p2align 3
.L38:
	movzbl	(%rax), %edx
	incq	%rax
	xorq	%rdx, %rdi
	imulq	%rcx, %rdi
	cmpq	%rax, %rsi
	jne	.L38
	call	print_num
	leaq	g(%rip), %rax
	movabsq	$-3750763034362895579, %rdi
	movabsq	$1099511628211, %rcx
	leaq	800(%rax), %rsi
	.p2align 4,,10
	.p2align 3
.L39:
	movzbl	(%rax), %edx
	incq	%rax
	xorq	%rdx, %rdi
	imulq	%rcx, %rdi
	cmpq	%rsi, %rax
	jne	.L39
	call	print_num
	leaq	d(%rip), %rax
	movabsq	$-3750763034362895579, %rdi
	movabsq	$1099511628211, %rcx
	leaq	1600(%rax), %rsi
	.p2align 4,,10
	.p2align 3
.L40:
	movzbl	(%rax), %edx
	incq	%rax
	xorq	%rdx, %rdi
	imulq	%rcx, %rdi
	cmpq	%rax, %rsi
	jne	.L40
	call	print_num
	leaq	h(%rip), %rax
	movabsq	$-3750763034362895579, %rdi
	movabsq	$1099511628211, %rcx
	leaq	400(%rax), %rsi
	.p2align 4,,10
	.p2align 3
.L41:
	movzbl	(%rax), %edx
	incq	%rax
	xorq	%rdx, %rdi
	imulq	%rcx, %rdi
	cmpq	%rsi, %rax
	jne	.L41
	call	print_num
	call	below.constprop.0
	movslq	%eax, %rdi
	call	print_num
	call	keep_even.constprop.0
	movslq	%eax, %r12
	movq	%r12, %rdi
	call	print_num
	salq	$2, %r12
	movabsq	$-3750763034362895579, %rdi
	je	.L42
	leaq	(%r12,%rbx), %rax
	movabsq	$1099511628211, %rcx
	.p2align 4,,10
	.p2align 3
.L43:
	movzbl	0(%rbp), %edx
	incq	%rbp
	xorq	%rdx, %rdi
	imulq	%rcx, %rdi
	cmpq	%rbp, %rax
	jne	.L43
.L42:
	call	print_num
	call	dot.constprop.0
	vaddss	.LC9(%rip), %xmm0, %xmm0
	vcvttss2usi	%xmm0, %rdi
	call	print_num
	popq	%rbx
	.cfi_def_cfa_offset 40
	xorl	%eax, %eax
	popq	%rbp
	.cfi_def_cfa_offset 32
	popq	%r12
	.cfi_def_cfa_offset 24
	popq	%r13
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE6440:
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
.LC2:
	.long	1040187392
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC4:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.section	.rodata.cst4
	.align 4
.LC5:
	.long	1056964608
	.align 4
.LC6:
	.long	1065353216
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC7:
	.long	0
	.long	1074266112
	.set	.LC8,.LC2+2
	.section	.rodata.cst4
	.align 4
.LC9:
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
