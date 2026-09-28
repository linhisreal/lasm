	.file	"avx512.c"
	.text
	.type	print_num, @function
print_num:
.LFB6435:
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movb	$10, 23(%rsp)
	movl	$22, %ecx
	movabsq	$-3689348814741910323, %r9
.L2:
	movq	%rdi, %rax
	mulq	%r9
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	movq	%rdi, %rax
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%rsp,%rcx)
	movq	%rdi, %rax
	movq	%rdx, %rdi
	movq	%rcx, %r8
	decq	%rcx
	cmpq	$9, %rax
	ja	.L2
	movl	$1, %eax
	movslq	%r8d, %rdx
	leaq	(%rsp,%rdx), %rsi
	movl	$24, %edx
	subl	%r8d, %edx
	movslq	%edx, %rdx
	movq	%rax, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L6
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L6:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE6435:
	.size	print_num, .-print_num
	.type	sum_bits, @function
sum_bits:
.LFB6436:
	.cfi_startproc
	movabsq	$-3750763034362895579, %rax
	testq	%rsi, %rsi
	je	.L7
	movq	%rdi, %rdx
	addq	%rsi, %rdi
	movabsq	$1099511628211, %rsi
.L9:
	movzbl	(%rdx), %ecx
	xorq	%rcx, %rax
	imulq	%rsi, %rax
	incq	%rdx
	cmpq	%rdi, %rdx
	jne	.L9
.L7:
	ret
	.cfi_endproc
.LFE6436:
	.size	sum_bits, .-sum_bits
	.type	below, @function
below:
.LFB6437:
	.cfi_startproc
	testl	%esi, %esi
	jle	.L15
	movq	%rdi, %rax
	movslq	%esi, %rsi
	leaq	(%rdi,%rsi,4), %rdi
	movl	$0, %ecx
.L14:
	cmpl	%edx, (%rax)
	setl	%sil
	movzbl	%sil, %esi
	addl	%esi, %ecx
	addq	$4, %rax
	cmpq	%rdi, %rax
	jne	.L14
.L12:
	movl	%ecx, %eax
	ret
.L15:
	movl	$0, %ecx
	jmp	.L12
	.cfi_endproc
.LFE6437:
	.size	below, .-below
	.type	keep_even, @function
keep_even:
.LFB6438:
	.cfi_startproc
	movq	%rdi, %r8
	testl	%edx, %edx
	jle	.L21
	movl	%edx, %ecx
	leal	-16(%rdx), %r10d
	decl	%edx
	andl	$-16, %edx
	subl	%edx, %r10d
	movl	$0, %edi
	movl	$-1, %r9d
	movl	$1, %r11d
	vpbroadcastd	%r11d, %zmm1
.L20:
	movl	%r9d, %edx
	shlx	%ecx, %r11d, %eax
	decl	%eax
	cmpl	$16, %ecx
	cmovl	%eax, %edx
	kmovw	%edx, %k1
	vmovdqu32	(%rsi), %zmm0{%k1}{z}
	vptestnmd	%zmm1, %zmm0, %k1{%k1}
	movslq	%edi, %rdx
	kmovw	%k1, %eax
	vpcompressd	%zmm0, (%r8,%rdx,4){%k1}
	popcntl	%eax, %eax
	addl	%eax, %edi
	subl	$16, %ecx
	addq	$64, %rsi
	cmpl	%r10d, %ecx
	jne	.L20
.L17:
	movl	%edi, %eax
	ret
.L21:
	movl	$0, %edi
	jmp	.L17
	.cfi_endproc
.LFE6438:
	.size	keep_even, .-keep_even
	.type	dot, @function
dot:
.LFB6439:
	.cfi_startproc
	testl	%edx, %edx
	jle	.L28
	movl	%edx, %ecx
	leal	-16(%rdx), %r9d
	decl	%edx
	andl	$-16, %edx
	subl	%edx, %r9d
	vxorps	%xmm0, %xmm0, %xmm0
	movl	$-1, %r8d
	movl	$1, %r10d
.L27:
	movl	%r8d, %edx
	shlx	%ecx, %r10d, %eax
	decl	%eax
	cmpl	$16, %ecx
	cmovl	%eax, %edx
	kmovw	%edx, %k1
	vmovups	(%rsi), %zmm1{%k1}{z}
	vmovups	(%rdi), %zmm2{%k1}{z}
	vfmadd231ps	%zmm1, %zmm2, %zmm0{%k1}
	subl	$16, %ecx
	addq	$64, %rsi
	addq	$64, %rdi
	cmpl	%r9d, %ecx
	jne	.L27
.L25:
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
.L28:
	vxorps	%xmm0, %xmm0, %xmm0
	jmp	.L25
	.cfi_endproc
.LFE6439:
	.size	dot, .-dot
	.globl	main
	.type	main, @function
main:
.LFB6440:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	movl	seed(%rip), %eax
	movl	$0, %edx
	leaq	a(%rip), %r10
	leaq	at(%rip), %r9
	leaq	bytes(%rip), %r8
	leaq	words(%rip), %rdi
	leaq	longs(%rip), %rsi
.L32:
	imull	$1103515245, %eax, %eax
	addl	$12345, %eax
	movl	%eax, %r11d
	shrl	$8, %r11d
	movslq	%r11d, %rcx
	imulq	$274877907, %rcx, %rcx
	sarq	$38, %rcx
	imull	$1000, %ecx, %ecx
	subl	%ecx, %r11d
	subl	$500, %r11d
	movl	%r11d, (%r10,%rdx,4)
	movl	%eax, %r11d
	shrl	$16, %r11d
	movl	%r11d, %ecx
	imulq	$1374389535, %rcx, %rcx
	shrq	$38, %rcx
	imull	$200, %ecx, %ecx
	subl	%ecx, %r11d
	movl	%r11d, (%r9,%rdx,4)
	movl	%eax, %ecx
	shrl	$11, %ecx
	movb	%cl, (%r8,%rdx)
	movl	%eax, %ecx
	shrl	$13, %ecx
	movw	%cx, (%rdi,%rdx,2)
	movl	%eax, %ecx
	imulq	%rcx, %rcx
	movq	%rcx, (%rsi,%rdx,8)
	incq	%rdx
	cmpq	$200, %rdx
	jne	.L32
	vxorps	%xmm2, %xmm2, %xmm2
	movl	$0, %eax
	leaq	a(%rip), %rcx
	leaq	at(%rip), %rbp
	leaq	b(%rip), %rbx
	leaq	bytes(%rip), %r11
	leaq	other(%rip), %r10
	leaq	words(%rip), %rdi
	leaq	longs(%rip), %rsi
	movabsq	$-7046029254386353131, %r9
	leaq	f(%rip), %r8
	vmovss	.LC1(%rip), %xmm1
	jmp	.L39
.L33:
	movl	$2, %edx
	sarx	%edx, (%rcx,%rax,4), %edx
	jmp	.L34
.L37:
	leal	0(,%rdx,8), %r12d
	subl	%edx, %r12d
.L38:
	movw	%r12w, (%rdi,%rax,2)
	movq	(%rsi,%rax,8), %rdx
	movq	%rdx, %r12
	imulq	%r9, %r12
	shrq	$29, %rdx
	xorq	%rdx, %r12
	movq	%r12, (%rsi,%rax,8)
	vcvtsi2ssl	(%rcx,%rax,4), %xmm2, %xmm0
	vmulss	%xmm1, %xmm0, %xmm0
	vmovss	%xmm0, (%r8,%rax,4)
	incq	%rax
	cmpq	$200, %rax
	je	.L49
.L39:
	movslq	0(%rbp,%rax,4), %rdx
	movl	(%rcx,%rdx,4), %edx
	testl	%edx, %edx
	jle	.L33
	leal	(%rdx,%rdx,2), %edx
.L34:
	movl	%edx, (%rbx,%rax,4)
	movzbl	(%r11,%rax), %r12d
	leal	-100(%r12), %r13d
	movl	%r12d, %edx
	xorl	$90, %edx
	cmpb	$101, %r12b
	cmovnb	%r13d, %edx
	movb	%dl, (%r10,%rax)
	movzwl	(%rdi,%rax,2), %edx
	cmpw	$9000, %dx
	jbe	.L37
	movzwl	%dx, %edx
	imull	$43691, %edx, %r12d
	shrl	$17, %r12d
	jmp	.L38
.L49:
	movl	$0, %eax
	leaq	f(%rip), %r9
	vmovss	.LC4(%rip), %xmm8
	vmovss	.LC5(%rip), %xmm7
	vmovss	.LC3(%rip), %xmm6
	leaq	g(%rip), %r8
	leaq	d(%rip), %rdi
	leaq	longs(%rip), %rsi
	vmovsd	.LC6(%rip), %xmm5
	leaq	h(%rip), %rcx
	vmovw	.LC7(%rip), %xmm4
	jmp	.L43
.L42:
	vmovss	%xmm1, (%r8,%rax,4)
	vcvtusi2sdq	(%rsi,%rax,8), %xmm2, %xmm1
	vdivsd	%xmm5, %xmm1, %xmm1
	vmovsd	%xmm1, (%rdi,%rax,8)
	leaq	a(%rip), %rdx
	vcvtsi2shl	(%rdx,%rax,4), %xmm1, %xmm1
	vcvtss2sh	%xmm0, %xmm0, %xmm0
	vmulsh	%xmm4, %xmm0, %xmm0
	vaddsh	%xmm0, %xmm1, %xmm0
	vmovw	%xmm0, (%rcx,%rax,2)
	incq	%rax
	cmpq	$200, %rax
	je	.L50
.L43:
	vmovss	(%r9,%rax,4), %xmm0
	vxorps	%xmm6, %xmm0, %xmm1
	vxorps	%xmm3, %xmm3, %xmm3
	vcomiss	%xmm0, %xmm3
	ja	.L42
	vmulss	%xmm8, %xmm0, %xmm1
	vaddss	%xmm7, %xmm1, %xmm1
	jmp	.L42
.L50:
	movl	$800, %esi
	leaq	b(%rip), %r12
	movq	%r12, %rdi
	call	sum_bits
	movq	%rax, %rdi
	call	print_num
	movl	$200, %esi
	leaq	other(%rip), %rdi
	call	sum_bits
	movq	%rax, %rdi
	call	print_num
	movl	$400, %esi
	leaq	words(%rip), %rdi
	call	sum_bits
	movq	%rax, %rdi
	call	print_num
	movl	$1600, %esi
	leaq	longs(%rip), %rdi
	call	sum_bits
	movq	%rax, %rdi
	call	print_num
	movl	$800, %esi
	leaq	g(%rip), %rbp
	movq	%rbp, %rdi
	call	sum_bits
	movq	%rax, %rdi
	call	print_num
	movl	$1600, %esi
	leaq	d(%rip), %rdi
	call	sum_bits
	movq	%rax, %rdi
	call	print_num
	movl	$400, %esi
	leaq	h(%rip), %rdi
	call	sum_bits
	movq	%rax, %rdi
	call	print_num
	movl	$17, %edx
	movl	$200, %esi
	leaq	a(%rip), %rbx
	movq	%rbx, %rdi
	call	below
	movslq	%eax, %rdi
	call	print_num
	movl	$200, %edx
	movq	%rbx, %rsi
	movq	%r12, %rdi
	call	keep_even
	movslq	%eax, %rbx
	movq	%rbx, %rdi
	call	print_num
	leaq	0(,%rbx,4), %rsi
	movq	%r12, %rdi
	call	sum_bits
	movq	%rax, %rdi
	call	print_num
	movl	$200, %edx
	movq	%rbp, %rsi
	leaq	f(%rip), %rdi
	call	dot
	vaddss	.LC8(%rip), %xmm0, %xmm0
	vcvttss2usi	%xmm0, %rdi
	call	print_num
	movl	$0, %eax
	addq	$8, %rsp
	.cfi_def_cfa_offset 40
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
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
