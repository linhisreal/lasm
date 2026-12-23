	.file	"long.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	" nan"
.LC1:
	.string	" %.13Lg"
	.text
	.p2align 4
	.type	put, @function
put:
.LFB0:
	.cfi_startproc
	fldt	8(%rsp)
	fucomi	%st(0), %st
	jnp	.L5
	fstp	%st(0)
	leaq	.LC0(%rip), %rdi
	xorl	%eax, %eax
	jmp	printf@PLT
	.p2align 4,,10
	.p2align 3
.L5:
	fstpt	8(%rsp)
	leaq	.LC1(%rip), %rdi
	xorl	%eax, %eax
	jmp	printf@PLT
	.cfi_endproc
.LFE0:
	.size	put, .-put
	.section	.rodata.str1.1
.LC4:
	.string	"%s"
.LC10:
	.string	"signgam %d\n"
.LC12:
	.string	" %d %d"
.LC13:
	.string	" %d\n"
.LC18:
	.string	" %d %d\n"
.LC19:
	.string	"%a %a\n"
.LC23:
	.string	"%d %ld %ld\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	leaq	one(%rip), %r15
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	leaq	.LC0(%rip), %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	leaq	.LC1(%rip), %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	leaq	176+in.0(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$184, %rsp
	.cfi_def_cfa_offset 240
	movq	%fs:40, %rax
	movq	%rax, 168(%rsp)
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L12:
	movq	(%r15), %rsi
	leaq	.LC4(%rip), %rdi
	xorl	%eax, %eax
	leaq	in.0(%rip), %rbx
	call	printf@PLT
	movq	8(%r15), %r12
	jmp	.L11
	.p2align 4,,10
	.p2align 3
.L29:
	fstp	%st(0)
	movq	%r14, %rdi
	xorl	%eax, %eax
	addq	$16, %rbx
	call	printf@PLT
	cmpq	%rbp, %rbx
	je	.L28
.L11:
	pushq	8(%rbx)
	.cfi_def_cfa_offset 248
	pushq	(%rbx)
	.cfi_def_cfa_offset 256
	call	*%r12
	popq	%rax
	.cfi_def_cfa_offset 248
	fucomi	%st(0), %st
	popq	%rdx
	.cfi_def_cfa_offset 240
	jp	.L29
	subq	$16, %rsp
	.cfi_def_cfa_offset 256
	movq	%r13, %rdi
	xorl	%eax, %eax
	addq	$16, %rbx
	fstpt	(%rsp)
	call	printf@PLT
	popq	%r11
	.cfi_def_cfa_offset 248
	popq	%rax
	.cfi_def_cfa_offset 240
	cmpq	%rbp, %rbx
	jne	.L11
.L28:
	movl	$10, %edi
	addq	$16, %r15
	call	putchar@PLT
	leaq	544+one(%rip), %rax
	cmpq	%rax, %r15
	jne	.L12
	leaq	two(%rip), %rax
	movl	$3123612579, %r15d
	movq	%rax, (%rsp)
	.p2align 4,,10
	.p2align 3
.L18:
	movq	(%rsp), %rbx
	leaq	.LC4(%rip), %rdi
	xorl	%eax, %eax
	movl	$8, %r12d
	movq	(%rbx), %rsi
	call	printf@PLT
	movq	8(%rbx), %r14
	flds	.LC3(%rip)
	leaq	in.0(%rip), %rbx
	jmp	.L17
	.p2align 4,,10
	.p2align 3
.L30:
	fstp	%st(0)
	leaq	.LC0(%rip), %rdi
	xorl	%eax, %eax
	addq	$16, %rbx
	call	printf@PLT
	cmpq	%rbp, %rbx
	je	.L16
.L31:
	movl	%r12d, %eax
	leaq	in.0(%rip), %rcx
	imulq	%r15, %rax
	shrq	$35, %rax
	leal	(%rax,%rax,4), %edx
	leal	(%rax,%rdx,2), %edx
	movl	%r12d, %eax
	addl	$3, %r12d
	subl	%edx, %eax
	cltq
	salq	$4, %rax
	fldt	(%rcx,%rax)
.L17:
	subq	$16, %rsp
	.cfi_def_cfa_offset 256
	fstpt	(%rsp)
	pushq	8(%rbx)
	.cfi_def_cfa_offset 264
	pushq	(%rbx)
	.cfi_def_cfa_offset 272
	call	*%r14
	addq	$32, %rsp
	.cfi_def_cfa_offset 240
	fucomi	%st(0), %st
	jp	.L30
	subq	$16, %rsp
	.cfi_def_cfa_offset 256
	movq	%r13, %rdi
	xorl	%eax, %eax
	addq	$16, %rbx
	fstpt	(%rsp)
	call	printf@PLT
	popq	%r9
	.cfi_def_cfa_offset 248
	popq	%r10
	.cfi_def_cfa_offset 240
	cmpq	%rbp, %rbx
	jne	.L31
.L16:
	movl	$10, %edi
	call	putchar@PLT
	addq	$16, (%rsp)
	movq	(%rsp), %rax
	leaq	144+two(%rip), %rsi
	cmpq	%rsi, %rax
	jne	.L18
	flds	.LC5(%rip)
	subq	$16, %rsp
	.cfi_def_cfa_offset 256
	fstpt	96(%rsp)
	flds	.LC6(%rip)
	fstpt	112(%rsp)
	flds	.LC7(%rip)
	fstpt	128(%rsp)
	fld1
	fstpt	144(%rsp)
	fldt	144(%rsp)
	fchs
	fldt	.LC30(%rip)
	fmulp	%st, %st(1)
	fstpt	(%rsp)
	call	lgammal@PLT
	fstp	%st(0)
	movl	signgam(%rip), %esi
	leaq	.LC10(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	fldt	96(%rsp)
	leaq	88(%rsp), %rdi
	subq	$16, %rsp
	.cfi_def_cfa_offset 272
	fchs
	fstpt	(%rsp)
	call	frexpl@PLT
	popq	%rax
	.cfi_def_cfa_offset 264
	popq	%rdx
	.cfi_def_cfa_offset 256
	fstpt	(%rsp)
	call	put
	fldt	96(%rsp)
	leaq	160(%rsp), %rdi
	subq	$16, %rsp
	.cfi_def_cfa_offset 272
	fchs
	fstpt	(%rsp)
	call	modfl@PLT
	popq	%rcx
	.cfi_def_cfa_offset 264
	popq	%rsi
	.cfi_def_cfa_offset 256
	fstpt	(%rsp)
	call	put
	pushq	168(%rsp)
	.cfi_def_cfa_offset 264
	pushq	168(%rsp)
	.cfi_def_cfa_offset 272
	call	put
	fldt	128(%rsp)
	popq	%rdi
	.cfi_def_cfa_offset 264
	fmuls	.LC11(%rip)
	popq	%r8
	.cfi_def_cfa_offset 256
	fstpt	(%rsp)
	call	ilogbl@PLT
	movl	88(%rsp), %esi
	leaq	.LC12(%rip), %rdi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	printf@PLT
	fldt	112(%rsp)
	subq	$16, %rsp
	.cfi_def_cfa_offset 272
	movl	$-900, %edi
	fldt	.LC30(%rip)
	fmulp	%st, %st(1)
	fstpt	(%rsp)
	call	ldexpl@PLT
	popq	%r9
	.cfi_def_cfa_offset 264
	popq	%r10
	.cfi_def_cfa_offset 256
	fstpt	(%rsp)
	call	put
	fldt	112(%rsp)
	subq	$16, %rsp
	.cfi_def_cfa_offset 272
	movl	$100, %edi
	fldt	.LC30(%rip)
	fmulp	%st, %st(1)
	fstpt	(%rsp)
	call	scalblnl@PLT
	popq	%r11
	.cfi_def_cfa_offset 264
	popq	%rbx
	.cfi_def_cfa_offset 256
	fstpt	(%rsp)
	call	put
	fldt	112(%rsp)
	leaq	92(%rsp), %rdi
	subq	$32, %rsp
	.cfi_def_cfa_offset 288
	fldt	128(%rsp)
	fxch	%st(1)
	fstpt	16(%rsp)
	fstpt	(%rsp)
	call	remquol@PLT
	addq	$32, %rsp
	.cfi_def_cfa_offset 256
	fstpt	(%rsp)
	call	put
	movl	92(%rsp), %esi
	leaq	.LC13(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	leaq	48(%rsp), %rsi
	leaq	64(%rsp), %rdi
	fldt	144(%rsp)
	fmuls	.LC14(%rip)
	subq	$16, %rsp
	.cfi_def_cfa_offset 272
	fstpt	(%rsp)
	call	sincosl@PLT
	fldt	64(%rsp)
	fstpt	32(%rsp)
	addq	$32, %rsp
	.cfi_def_cfa_offset 240
	pushq	56(%rsp)
	.cfi_def_cfa_offset 248
	pushq	56(%rsp)
	.cfi_def_cfa_offset 256
	call	put
	fldt	16(%rsp)
	subq	$16, %rsp
	.cfi_def_cfa_offset 272
	fstpt	(%rsp)
	call	put
	fldt	160(%rsp)
	popq	%rbp
	.cfi_def_cfa_offset 264
	movl	$1000, %edi
	popq	%r12
	.cfi_def_cfa_offset 256
	movl	$0, %r12d
	fstpt	(%rsp)
	call	ldexpl@PLT
	subq	$16, %rsp
	.cfi_def_cfa_offset 272
	fstpt	(%rsp)
	call	sinl@PLT
	fstpt	(%rsp)
	call	put
	fldt	144(%rsp)
	popq	%r14
	.cfi_def_cfa_offset 264
	movl	$3, %edi
	popq	%r15
	.cfi_def_cfa_offset 256
	fstpt	(%rsp)
	call	jnl@PLT
	subq	$16, %rsp
	.cfi_def_cfa_offset 272
	fstpt	(%rsp)
	call	put
	fldt	144(%rsp)
	popq	%rax
	.cfi_def_cfa_offset 264
	movl	$20, %edi
	popq	%rdx
	.cfi_def_cfa_offset 256
	fstpt	(%rsp)
	call	jnl@PLT
	subq	$16, %rsp
	.cfi_def_cfa_offset 272
	fstpt	(%rsp)
	call	put
	fldt	144(%rsp)
	popq	%rcx
	.cfi_def_cfa_offset 264
	movl	$4, %edi
	popq	%rsi
	.cfi_def_cfa_offset 256
	fstpt	(%rsp)
	call	ynl@PLT
	subq	$16, %rsp
	.cfi_def_cfa_offset 272
	fstpt	(%rsp)
	call	put
	addq	$32, %rsp
	.cfi_def_cfa_offset 240
	xorl	%eax, %eax
	movabsq	$-3370268412444812493, %rdi
	pushq	$16379
	.cfi_def_cfa_offset 248
	pushq	%rdi
	.cfi_def_cfa_offset 256
	movq	%r13, %rdi
	call	printf@PLT
	fldt	144(%rsp)
	subq	$32, %rsp
	.cfi_def_cfa_offset 288
	flds	.LC16(%rip)
	fstpt	16(%rsp)
	fstpt	(%rsp)
	call	nextafterl@PLT
	addq	$48, %rsp
	.cfi_def_cfa_offset 240
	pushq	$0
	.cfi_def_cfa_offset 248
	pushq	$0
	.cfi_def_cfa_offset 256
	subq	$16, %rsp
	.cfi_def_cfa_offset 272
	fstpt	(%rsp)
	call	nextafterl@PLT
	fstpt	32(%rsp)
	fldt	160(%rsp)
	fldt	.LC31(%rip)
	fstpt	16(%rsp)
	fstpt	(%rsp)
	call	nextafterl@PLT
	fldt	32(%rsp)
	addq	$32, %rsp
	.cfi_def_cfa_offset 240
	xorl	%edx, %edx
	leaq	.LC18(%rip), %rdi
	fld1
	fucomi	%st(1), %st
	fstp	%st(1)
	fxch	%st(1)
	setnp	%dl
	cmovne	%r12d, %edx
	xorl	%esi, %esi
	fcomip	%st(1), %st
	fstp	%st(0)
	seta	%sil
	xorl	%eax, %eax
	call	printf@PLT
	fldt	128(%rsp)
	fstps	(%rsp)
	flds	.LC9(%rip)
	movss	(%rsp), %xmm0
	fstpt	(%rsp)
	pushq	8(%rsp)
	.cfi_def_cfa_offset 248
	pushq	8(%rsp)
	.cfi_def_cfa_offset 256
	call	nexttowardf@PLT
	fldt	144(%rsp)
	movss	%xmm0, 44(%rsp)
	fstpl	16(%rsp)
	fldt	.LC31(%rip)
	movsd	16(%rsp), %xmm0
	subq	$16, %rsp
	.cfi_def_cfa_offset 272
	fstpt	(%rsp)
	call	nexttoward@PLT
	movss	60(%rsp), %xmm1
	addq	$32, %rsp
	.cfi_def_cfa_offset 240
	leaq	.LC19(%rip), %rdi
	movl	$2, %eax
	cvtss2sd	%xmm1, %xmm1
	call	printf@PLT
	fldt	96(%rsp)
	subq	$16, %rsp
	.cfi_def_cfa_offset 256
	fldt	.LC30(%rip)
	fmulp	%st, %st(1)
	fstpt	(%rsp)
	call	lrintl@PLT
	fldt	112(%rsp)
	subq	$16, %rsp
	.cfi_def_cfa_offset 272
	movq	%rax, %rbp
	fchs
	fldt	.LC30(%rip)
	fmulp	%st, %st(1)
	fstpt	(%rsp)
	call	lroundl@PLT
	fldt	160(%rsp)
	movabsq	$-9223372036854775808, %r8
	movq	%rax, %rbx
	fldt	160(%rsp)
	flds	.LC21(%rip)
	addq	$32, %rsp
	.cfi_def_cfa_offset 240
	pushq	$49151
	.cfi_def_cfa_offset 248
	pushq	%r8
	.cfi_def_cfa_offset 256
	fadd	%st, %st(1)
	fxch	%st(1)
	subq	$32, %rsp
	.cfi_def_cfa_offset 288
	fstpt	16(%rsp)
	fsubrp	%st, %st(1)
	fstpt	(%rsp)
	call	fmal@PLT
	addq	$48, %rsp
	.cfi_def_cfa_offset 240
	xorl	%esi, %esi
	movq	%rbp, %rcx
	flds	.LC22(%rip)
	movq	%rbx, %rdx
	leaq	.LC23(%rip), %rdi
	fucomip	%st(1), %st
	fstp	%st(0)
	setnp	%sil
	cmovne	%r12d, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	168(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L32
	addq	$184, %rsp
	.cfi_remember_state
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
.L32:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	in.0, @object
	.size	in.0, 176
in.0:
	.long	0
	.long	0
	.long	0
	.long	0
	.long	0
	.long	0
	.long	32768
	.long	0
	.long	0
	.long	-1073741824
	.long	16381
	.long	0
	.long	0
	.long	-1073741824
	.long	49150
	.long	0
	.long	0
	.long	-2147483648
	.long	16383
	.long	0
	.long	0
	.long	-2013265920
	.long	16383
	.long	0
	.long	0
	.long	-1610612736
	.long	49152
	.long	0
	.long	0
	.long	-402653184
	.long	16385
	.long	0
	.long	0
	.long	-1543503872
	.long	16387
	.long	0
	.long	0
	.long	-2147483648
	.long	16313
	.long	0
	.long	0
	.long	-2147483648
	.long	32767
	.long	0
	.section	.rodata.str1.1
.LC32:
	.string	"atan2l"
.LC33:
	.string	"powl"
.LC34:
	.string	"hypotl"
.LC35:
	.string	"fmodl"
.LC36:
	.string	"remainderl"
.LC37:
	.string	"fdiml"
.LC38:
	.string	"fminl"
.LC39:
	.string	"fmaxl"
.LC40:
	.string	"copysignl"
	.section	.data.rel.ro,"aw"
	.align 32
	.type	two, @object
	.size	two, 144
two:
	.quad	.LC32
	.quad	atan2l
	.quad	.LC33
	.quad	powl
	.quad	.LC34
	.quad	hypotl
	.quad	.LC35
	.quad	fmodl
	.quad	.LC36
	.quad	remainderl
	.quad	.LC37
	.quad	fdiml
	.quad	.LC38
	.quad	fminl
	.quad	.LC39
	.quad	fmaxl
	.quad	.LC40
	.quad	copysignl
	.section	.rodata.str1.1
.LC41:
	.string	"expl"
.LC42:
	.string	"expm1l"
.LC43:
	.string	"exp2l"
.LC44:
	.string	"logl"
.LC45:
	.string	"log2l"
.LC46:
	.string	"log10l"
.LC47:
	.string	"log1pl"
.LC48:
	.string	"sinl"
.LC49:
	.string	"cosl"
.LC50:
	.string	"tanl"
.LC51:
	.string	"asinl"
.LC52:
	.string	"acosl"
.LC53:
	.string	"atanl"
.LC54:
	.string	"sinhl"
.LC55:
	.string	"coshl"
.LC56:
	.string	"tanhl"
.LC57:
	.string	"asinhl"
.LC58:
	.string	"acoshl"
.LC59:
	.string	"atanhl"
.LC60:
	.string	"cbrtl"
.LC61:
	.string	"erfl"
.LC62:
	.string	"erfcl"
.LC63:
	.string	"tgammal"
.LC64:
	.string	"lgammal"
.LC65:
	.string	"sqrtl"
.LC66:
	.string	"j0l"
.LC67:
	.string	"j1l"
.LC68:
	.string	"y0l"
.LC69:
	.string	"y1l"
.LC70:
	.string	"rintl"
.LC71:
	.string	"nearbyintl"
.LC72:
	.string	"roundl"
.LC73:
	.string	"roundevenl"
.LC74:
	.string	"logbl"
	.section	.data.rel.ro
	.align 32
	.type	one, @object
	.size	one, 544
one:
	.quad	.LC41
	.quad	expl
	.quad	.LC42
	.quad	expm1l
	.quad	.LC43
	.quad	exp2l
	.quad	.LC44
	.quad	logl
	.quad	.LC45
	.quad	log2l
	.quad	.LC46
	.quad	log10l
	.quad	.LC47
	.quad	log1pl
	.quad	.LC48
	.quad	sinl
	.quad	.LC49
	.quad	cosl
	.quad	.LC50
	.quad	tanl
	.quad	.LC51
	.quad	asinl
	.quad	.LC52
	.quad	acosl
	.quad	.LC53
	.quad	atanl
	.quad	.LC54
	.quad	sinhl
	.quad	.LC55
	.quad	coshl
	.quad	.LC56
	.quad	tanhl
	.quad	.LC57
	.quad	asinhl
	.quad	.LC58
	.quad	acoshl
	.quad	.LC59
	.quad	atanhl
	.quad	.LC60
	.quad	cbrtl
	.quad	.LC61
	.quad	erfl
	.quad	.LC62
	.quad	erfcl
	.quad	.LC63
	.quad	tgammal
	.quad	.LC64
	.quad	lgammal
	.quad	.LC65
	.quad	sqrtl
	.quad	.LC66
	.quad	j0l
	.quad	.LC67
	.quad	j1l
	.quad	.LC68
	.quad	y0l
	.quad	.LC69
	.quad	y1l
	.quad	.LC70
	.quad	rintl
	.quad	.LC71
	.quad	nearbyintl
	.quad	.LC72
	.quad	roundl
	.quad	.LC73
	.quad	roundevenl
	.quad	.LC74
	.quad	logbl
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC3:
	.long	1065877504
	.align 4
.LC5:
	.long	1109786624
	.align 4
.LC6:
	.long	1077936128
	.align 4
.LC7:
	.long	1088946176
	.align 4
.LC9:
	.long	1056964608
	.align 4
.LC11:
	.long	1040187392
	.align 4
.LC14:
	.long	1203982336
	.align 4
.LC16:
	.long	1073741824
	.align 4
.LC21:
	.long	729808896
	.align 4
.LC22:
	.long	-1753219072
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC30:
	.long	0
	.long	-2147483648
	.long	16382
	.long	0
	.align 16
.LC31:
	.long	0
	.long	-2147483648
	.long	16384
	.long	0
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
