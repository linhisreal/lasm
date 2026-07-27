	.file	"maths.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC8:
	.string	"sin"
.LC9:
	.string	" nan"
.LC10:
	.string	" %.14g"
.LC11:
	.string	" |"
.LC12:
	.string	" %.5g"
.LC13:
	.string	""
.LC14:
	.string	"cos"
.LC15:
	.string	"tan"
.LC16:
	.string	"asin"
.LC17:
	.string	"acos"
.LC18:
	.string	"atan"
.LC19:
	.string	"sinh"
.LC20:
	.string	"cosh"
.LC21:
	.string	"tanh"
.LC22:
	.string	"asinh"
.LC23:
	.string	"acosh"
.LC24:
	.string	"atanh"
.LC25:
	.string	"exp"
.LC26:
	.string	"exp2"
.LC27:
	.string	"expm1"
.LC28:
	.string	"log"
.LC29:
	.string	"log2"
.LC30:
	.string	"log10"
.LC31:
	.string	"log1p"
.LC32:
	.string	"cbrt"
.LC33:
	.string	"sqrt"
.LC34:
	.string	"fabs"
.LC37:
	.string	"floor"
.LC40:
	.string	"ceil"
.LC41:
	.string	"trunc"
.LC42:
	.string	"round"
.LC43:
	.string	"rint"
.LC44:
	.string	"nearbyint"
.LC45:
	.string	"logb"
.LC46:
	.string	"pow"
.LC47:
	.string	"atan2"
.LC48:
	.string	"hypot"
.LC49:
	.string	"fmod"
.LC50:
	.string	"remainder"
.LC51:
	.string	"copysign"
.LC54:
	.string	"fmin"
.LC55:
	.string	"fmax"
.LC56:
	.string	"fdim"
.LC57:
	.string	"nextafter"
.LC60:
	.string	"%g %d %g %d\n"
.LC65:
	.string	"%g %g %.14g %.14g\n"
.LC68:
	.string	"%ld %lld %ld %.17g\n"
.LC69:
	.string	"%Lg %Lg %Lg %Lg %Lg %Lg\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB2:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	leaq	.LC8(%rip), %rdi
	xorl	%eax, %eax
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	leaq	.LC10(%rip), %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	leaq	8+values(%rip), %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	leaq	-8(%r12), %rbp
	movq	%r12, %r13
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rbp, %r15
	leaq	144(%rbp), %rbx
	subq	$40, %rsp
	.cfi_def_cfa_offset 96
	call	printf@PLT
	pxor	%xmm0, %xmm0
	jmp	.L6
	.p2align 4,,10
	.p2align 3
.L576:
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rdi
	call	printf@PLT
	cmpq	%rbx, %r13
	je	.L5
.L577:
	movsd	0(%r13), %xmm0
	addq	$8, %r13
	call	sin@PLT
.L6:
	ucomisd	%xmm0, %xmm0
	jp	.L576
	movq	%r14, %rdi
	movl	$1, %eax
	call	printf@PLT
	cmpq	%rbx, %r13
	jne	.L577
.L5:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	72+values(%rip), %r13
	call	printf@PLT
	leaq	-64(%r13), %r14
	pxor	%xmm0, %xmm0
	jmp	.L11
	.p2align 4,,10
	.p2align 3
.L578:
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rdi
	call	printf@PLT
	cmpq	%r13, %r14
	je	.L10
.L579:
	pxor	%xmm0, %xmm0
	addq	$8, %r14
	cvtsd2ss	-8(%r14), %xmm0
	call	sinf@PLT
.L11:
	ucomiss	%xmm0, %xmm0
	jp	.L578
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L579
.L10:
	leaq	.LC13(%rip), %rdi
	leaq	8+values(%rip), %r14
	call	puts@PLT
	leaq	.LC14(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movsd	.LC2(%rip), %xmm0
	jmp	.L16
	.p2align 4,,10
	.p2align 3
.L580:
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rdi
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L15
.L581:
	movsd	(%r14), %xmm0
	addq	$8, %r14
	call	cos@PLT
.L16:
	ucomisd	%xmm0, %xmm0
	jp	.L580
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L581
.L15:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	8+values(%rip), %r14
	call	printf@PLT
	movss	.LC3(%rip), %xmm0
	jmp	.L21
	.p2align 4,,10
	.p2align 3
.L582:
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rdi
	call	printf@PLT
	cmpq	%r13, %r14
	je	.L20
.L583:
	pxor	%xmm0, %xmm0
	addq	$8, %r14
	cvtsd2ss	-8(%r14), %xmm0
	call	cosf@PLT
.L21:
	ucomiss	%xmm0, %xmm0
	jp	.L582
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L583
.L20:
	leaq	.LC13(%rip), %rdi
	leaq	8+values(%rip), %r14
	call	puts@PLT
	leaq	.LC15(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	jmp	.L26
	.p2align 4,,10
	.p2align 3
.L584:
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rdi
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L25
.L585:
	movsd	(%r14), %xmm0
	addq	$8, %r14
	call	tan@PLT
.L26:
	ucomisd	%xmm0, %xmm0
	jp	.L584
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L585
.L25:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	8+values(%rip), %r14
	call	printf@PLT
	pxor	%xmm0, %xmm0
	jmp	.L31
	.p2align 4,,10
	.p2align 3
.L586:
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rdi
	call	printf@PLT
	cmpq	%r13, %r14
	je	.L30
.L587:
	pxor	%xmm0, %xmm0
	addq	$8, %r14
	cvtsd2ss	-8(%r14), %xmm0
	call	tanf@PLT
.L31:
	ucomiss	%xmm0, %xmm0
	jp	.L586
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L587
.L30:
	leaq	.LC13(%rip), %rdi
	leaq	values(%rip), %r14
	call	puts@PLT
	leaq	.LC16(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	jmp	.L35
	.p2align 4,,10
	.p2align 3
.L589:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L588
.L35:
	movsd	(%r14), %xmm0
	call	asin@PLT
	ucomisd	%xmm0, %xmm0
	jp	.L589
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L35
.L588:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	values(%rip), %r14
	call	printf@PLT
	jmp	.L39
	.p2align 4,,10
	.p2align 3
.L591:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%r13, %r14
	je	.L590
.L39:
	pxor	%xmm0, %xmm0
	cvtsd2ss	(%r14), %xmm0
	call	asinf@PLT
	ucomiss	%xmm0, %xmm0
	jp	.L591
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L39
.L590:
	leaq	.LC13(%rip), %rdi
	leaq	values(%rip), %r14
	call	puts@PLT
	leaq	.LC17(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	jmp	.L43
	.p2align 4,,10
	.p2align 3
.L593:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L592
.L43:
	movsd	(%r14), %xmm0
	call	acos@PLT
	ucomisd	%xmm0, %xmm0
	jp	.L593
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L43
.L592:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	values(%rip), %r14
	call	printf@PLT
	jmp	.L47
	.p2align 4,,10
	.p2align 3
.L595:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%r13, %r14
	je	.L594
.L47:
	pxor	%xmm0, %xmm0
	cvtsd2ss	(%r14), %xmm0
	call	acosf@PLT
	ucomiss	%xmm0, %xmm0
	jp	.L595
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L47
.L594:
	leaq	.LC13(%rip), %rdi
	leaq	8+values(%rip), %r14
	call	puts@PLT
	leaq	.LC18(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	jmp	.L52
	.p2align 4,,10
	.p2align 3
.L596:
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rdi
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L51
.L597:
	movsd	(%r14), %xmm0
	addq	$8, %r14
	call	atan@PLT
.L52:
	ucomisd	%xmm0, %xmm0
	jp	.L596
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L597
.L51:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	8+values(%rip), %r14
	call	printf@PLT
	pxor	%xmm0, %xmm0
	jmp	.L57
	.p2align 4,,10
	.p2align 3
.L598:
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rdi
	call	printf@PLT
	cmpq	%r13, %r14
	je	.L56
.L599:
	pxor	%xmm0, %xmm0
	addq	$8, %r14
	cvtsd2ss	-8(%r14), %xmm0
	call	atanf@PLT
.L57:
	ucomiss	%xmm0, %xmm0
	jp	.L598
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L599
.L56:
	leaq	.LC13(%rip), %rdi
	leaq	values(%rip), %r14
	call	puts@PLT
	leaq	.LC19(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	jmp	.L61
	.p2align 4,,10
	.p2align 3
.L601:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L600
.L61:
	movsd	(%r14), %xmm0
	call	sinh@PLT
	ucomisd	%xmm0, %xmm0
	jp	.L601
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L61
.L600:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	values(%rip), %r14
	call	printf@PLT
	jmp	.L65
	.p2align 4,,10
	.p2align 3
.L603:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%r13, %r14
	je	.L602
.L65:
	pxor	%xmm0, %xmm0
	cvtsd2ss	(%r14), %xmm0
	call	sinhf@PLT
	ucomiss	%xmm0, %xmm0
	jp	.L603
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L65
.L602:
	leaq	.LC13(%rip), %rdi
	leaq	values(%rip), %r14
	call	puts@PLT
	leaq	.LC20(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	jmp	.L69
	.p2align 4,,10
	.p2align 3
.L605:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L604
.L69:
	movsd	(%r14), %xmm0
	call	cosh@PLT
	ucomisd	%xmm0, %xmm0
	jp	.L605
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L69
.L604:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	values(%rip), %r14
	call	printf@PLT
	jmp	.L73
	.p2align 4,,10
	.p2align 3
.L607:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%r13, %r14
	je	.L606
.L73:
	pxor	%xmm0, %xmm0
	cvtsd2ss	(%r14), %xmm0
	call	coshf@PLT
	ucomiss	%xmm0, %xmm0
	jp	.L607
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L73
.L606:
	leaq	.LC13(%rip), %rdi
	leaq	8+values(%rip), %r14
	call	puts@PLT
	leaq	.LC21(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	jmp	.L78
	.p2align 4,,10
	.p2align 3
.L608:
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rdi
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L77
.L609:
	movsd	(%r14), %xmm0
	addq	$8, %r14
	call	tanh@PLT
.L78:
	ucomisd	%xmm0, %xmm0
	jp	.L608
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L609
.L77:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	8+values(%rip), %r14
	call	printf@PLT
	pxor	%xmm0, %xmm0
	jmp	.L83
	.p2align 4,,10
	.p2align 3
.L610:
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rdi
	call	printf@PLT
	cmpq	%r13, %r14
	je	.L82
.L611:
	pxor	%xmm0, %xmm0
	addq	$8, %r14
	cvtsd2ss	-8(%r14), %xmm0
	call	tanhf@PLT
.L83:
	ucomiss	%xmm0, %xmm0
	jp	.L610
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L611
.L82:
	leaq	.LC13(%rip), %rdi
	leaq	8+values(%rip), %r14
	call	puts@PLT
	leaq	.LC22(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	jmp	.L88
	.p2align 4,,10
	.p2align 3
.L612:
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rdi
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L87
.L613:
	movsd	(%r14), %xmm0
	addq	$8, %r14
	call	asinh@PLT
.L88:
	ucomisd	%xmm0, %xmm0
	jp	.L612
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L613
.L87:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	8+values(%rip), %r14
	call	printf@PLT
	pxor	%xmm0, %xmm0
	jmp	.L93
	.p2align 4,,10
	.p2align 3
.L614:
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rdi
	call	printf@PLT
	cmpq	%r13, %r14
	je	.L92
.L615:
	pxor	%xmm0, %xmm0
	addq	$8, %r14
	cvtsd2ss	-8(%r14), %xmm0
	call	asinhf@PLT
.L93:
	ucomiss	%xmm0, %xmm0
	jp	.L614
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L615
.L92:
	leaq	.LC13(%rip), %rdi
	leaq	values(%rip), %r14
	call	puts@PLT
	leaq	.LC23(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	jmp	.L97
	.p2align 4,,10
	.p2align 3
.L617:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L616
.L97:
	movsd	(%r14), %xmm0
	call	acosh@PLT
	ucomisd	%xmm0, %xmm0
	jp	.L617
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L97
.L616:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	values(%rip), %r14
	call	printf@PLT
	jmp	.L101
	.p2align 4,,10
	.p2align 3
.L619:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%r13, %r14
	je	.L618
.L101:
	pxor	%xmm0, %xmm0
	cvtsd2ss	(%r14), %xmm0
	call	acoshf@PLT
	ucomiss	%xmm0, %xmm0
	jp	.L619
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L101
.L618:
	leaq	.LC13(%rip), %rdi
	leaq	values(%rip), %r14
	call	puts@PLT
	leaq	.LC24(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	jmp	.L105
	.p2align 4,,10
	.p2align 3
.L621:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L620
.L105:
	movsd	(%r14), %xmm0
	call	atanh@PLT
	ucomisd	%xmm0, %xmm0
	jp	.L621
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L105
.L620:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	values(%rip), %r14
	call	printf@PLT
	jmp	.L109
	.p2align 4,,10
	.p2align 3
.L623:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%r13, %r14
	je	.L622
.L109:
	pxor	%xmm0, %xmm0
	cvtsd2ss	(%r14), %xmm0
	call	atanhf@PLT
	ucomiss	%xmm0, %xmm0
	jp	.L623
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L109
.L622:
	leaq	.LC13(%rip), %rdi
	leaq	values(%rip), %r14
	call	puts@PLT
	leaq	.LC25(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	jmp	.L113
	.p2align 4,,10
	.p2align 3
.L625:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L624
.L113:
	movsd	(%r14), %xmm0
	call	exp@PLT
	ucomisd	%xmm0, %xmm0
	jp	.L625
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L113
.L624:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	values(%rip), %r14
	call	printf@PLT
	jmp	.L117
	.p2align 4,,10
	.p2align 3
.L627:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%r13, %r14
	je	.L626
.L117:
	pxor	%xmm0, %xmm0
	cvtsd2ss	(%r14), %xmm0
	call	expf@PLT
	ucomiss	%xmm0, %xmm0
	jp	.L627
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L117
.L626:
	leaq	.LC13(%rip), %rdi
	leaq	values(%rip), %r14
	call	puts@PLT
	leaq	.LC26(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	jmp	.L121
	.p2align 4,,10
	.p2align 3
.L629:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L628
.L121:
	movsd	(%r14), %xmm0
	call	exp2@PLT
	ucomisd	%xmm0, %xmm0
	jp	.L629
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L121
.L628:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	values(%rip), %r14
	call	printf@PLT
	jmp	.L125
	.p2align 4,,10
	.p2align 3
.L631:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%r13, %r14
	je	.L630
.L125:
	pxor	%xmm0, %xmm0
	cvtsd2ss	(%r14), %xmm0
	call	exp2f@PLT
	ucomiss	%xmm0, %xmm0
	jp	.L631
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L125
.L630:
	leaq	.LC13(%rip), %rdi
	leaq	values(%rip), %r14
	call	puts@PLT
	leaq	.LC27(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	jmp	.L129
	.p2align 4,,10
	.p2align 3
.L633:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L632
.L129:
	movsd	(%r14), %xmm0
	call	expm1@PLT
	ucomisd	%xmm0, %xmm0
	jp	.L633
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L129
.L632:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	values(%rip), %r14
	call	printf@PLT
	jmp	.L133
	.p2align 4,,10
	.p2align 3
.L635:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%r13, %r14
	je	.L634
.L133:
	pxor	%xmm0, %xmm0
	cvtsd2ss	(%r14), %xmm0
	call	expm1f@PLT
	ucomiss	%xmm0, %xmm0
	jp	.L635
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L133
.L634:
	leaq	.LC13(%rip), %rdi
	leaq	values(%rip), %r14
	call	puts@PLT
	leaq	.LC28(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	jmp	.L137
	.p2align 4,,10
	.p2align 3
.L637:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L636
.L137:
	movsd	(%r14), %xmm0
	call	log@PLT
	ucomisd	%xmm0, %xmm0
	jp	.L637
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L137
.L636:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	values(%rip), %r14
	call	printf@PLT
	jmp	.L141
	.p2align 4,,10
	.p2align 3
.L639:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%r13, %r14
	je	.L638
.L141:
	pxor	%xmm0, %xmm0
	cvtsd2ss	(%r14), %xmm0
	call	logf@PLT
	ucomiss	%xmm0, %xmm0
	jp	.L639
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L141
.L638:
	leaq	.LC13(%rip), %rdi
	leaq	values(%rip), %r14
	call	puts@PLT
	leaq	.LC29(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	jmp	.L145
	.p2align 4,,10
	.p2align 3
.L641:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L640
.L145:
	movsd	(%r14), %xmm0
	call	log2@PLT
	ucomisd	%xmm0, %xmm0
	jp	.L641
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L145
.L640:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	values(%rip), %r14
	call	printf@PLT
	jmp	.L149
	.p2align 4,,10
	.p2align 3
.L643:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%r13, %r14
	je	.L642
.L149:
	pxor	%xmm0, %xmm0
	cvtsd2ss	(%r14), %xmm0
	call	log2f@PLT
	ucomiss	%xmm0, %xmm0
	jp	.L643
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L149
.L642:
	leaq	.LC13(%rip), %rdi
	leaq	values(%rip), %r14
	call	puts@PLT
	leaq	.LC30(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	jmp	.L153
	.p2align 4,,10
	.p2align 3
.L645:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L644
.L153:
	movsd	(%r14), %xmm0
	call	log10@PLT
	ucomisd	%xmm0, %xmm0
	jp	.L645
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L153
.L644:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	values(%rip), %r14
	call	printf@PLT
	jmp	.L157
	.p2align 4,,10
	.p2align 3
.L647:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%r13, %r14
	je	.L646
.L157:
	pxor	%xmm0, %xmm0
	cvtsd2ss	(%r14), %xmm0
	call	log10f@PLT
	ucomiss	%xmm0, %xmm0
	jp	.L647
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L157
.L646:
	leaq	.LC13(%rip), %rdi
	leaq	values(%rip), %r14
	call	puts@PLT
	leaq	.LC31(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	jmp	.L161
	.p2align 4,,10
	.p2align 3
.L649:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L648
.L161:
	movsd	(%r14), %xmm0
	call	log1p@PLT
	ucomisd	%xmm0, %xmm0
	jp	.L649
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L161
.L648:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	values(%rip), %r14
	call	printf@PLT
	jmp	.L165
	.p2align 4,,10
	.p2align 3
.L651:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%r13, %r14
	je	.L650
.L165:
	pxor	%xmm0, %xmm0
	cvtsd2ss	(%r14), %xmm0
	call	log1pf@PLT
	ucomiss	%xmm0, %xmm0
	jp	.L651
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L165
.L650:
	leaq	.LC13(%rip), %rdi
	leaq	8+values(%rip), %r14
	call	puts@PLT
	leaq	.LC32(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	jmp	.L170
	.p2align 4,,10
	.p2align 3
.L652:
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rdi
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L169
.L653:
	movsd	(%r14), %xmm0
	addq	$8, %r14
	call	cbrt@PLT
.L170:
	ucomisd	%xmm0, %xmm0
	jp	.L652
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L653
.L169:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	8+values(%rip), %r14
	call	printf@PLT
	pxor	%xmm0, %xmm0
	jmp	.L175
	.p2align 4,,10
	.p2align 3
.L654:
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rdi
	call	printf@PLT
	cmpq	%r13, %r14
	je	.L174
.L655:
	pxor	%xmm0, %xmm0
	addq	$8, %r14
	cvtsd2ss	-8(%r14), %xmm0
	call	cbrtf@PLT
.L175:
	ucomiss	%xmm0, %xmm0
	jp	.L654
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L655
.L174:
	leaq	.LC13(%rip), %rdi
	leaq	values(%rip), %r14
	call	puts@PLT
	leaq	.LC33(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	jmp	.L182
	.p2align 4,,10
	.p2align 3
.L657:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L656
.L182:
	movsd	(%r14), %xmm0
	pxor	%xmm5, %xmm5
	ucomisd	%xmm0, %xmm5
	ja	.L534
	sqrtsd	%xmm0, %xmm0
.L178:
	ucomisd	%xmm0, %xmm0
	jp	.L657
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L182
.L656:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	values(%rip), %r14
	call	printf@PLT
	jmp	.L189
	.p2align 4,,10
	.p2align 3
.L659:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%r13, %r14
	je	.L658
.L189:
	pxor	%xmm0, %xmm0
	pxor	%xmm5, %xmm5
	cvtsd2ss	(%r14), %xmm0
	ucomiss	%xmm0, %xmm5
	ja	.L536
	sqrtss	%xmm0, %xmm0
.L185:
	ucomiss	%xmm0, %xmm0
	jp	.L659
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L189
.L658:
	leaq	.LC13(%rip), %rdi
	leaq	values(%rip), %r14
	call	puts@PLT
	leaq	.LC34(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	jmp	.L193
	.p2align 4,,10
	.p2align 3
.L661:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L660
.L193:
	movsd	(%r14), %xmm0
	andpd	.LC35(%rip), %xmm0
	ucomisd	%xmm0, %xmm0
	jp	.L661
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L193
.L660:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	values(%rip), %r14
	call	printf@PLT
	jmp	.L197
	.p2align 4,,10
	.p2align 3
.L663:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%r13, %r14
	je	.L662
.L197:
	pxor	%xmm0, %xmm0
	cvtsd2ss	(%r14), %xmm0
	andps	.LC36(%rip), %xmm0
	ucomiss	%xmm0, %xmm0
	jp	.L663
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L197
.L662:
	leaq	.LC13(%rip), %rdi
	leaq	8+values(%rip), %r14
	call	puts@PLT
	leaq	.LC37(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	jmp	.L203
	.p2align 4,,10
	.p2align 3
.L664:
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rdi
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L201
.L665:
	movsd	(%r14), %xmm0
	movsd	.LC75(%rip), %xmm1
	movsd	.LC38(%rip), %xmm3
	andpd	%xmm0, %xmm1
	ucomisd	%xmm1, %xmm3
	jbe	.L202
	cvttsd2siq	%xmm0, %rax
	pxor	%xmm1, %xmm1
	movsd	.LC2(%rip), %xmm5
	cvtsi2sdq	%rax, %xmm1
	movapd	%xmm1, %xmm2
	cmpnlesd	%xmm0, %xmm2
	andpd	%xmm5, %xmm2
	subsd	%xmm2, %xmm1
	movsd	.LC75(%rip), %xmm2
	andnpd	%xmm0, %xmm2
	orpd	%xmm2, %xmm1
	movapd	%xmm1, %xmm0
.L202:
	addq	$8, %r14
.L203:
	ucomisd	%xmm0, %xmm0
	jp	.L664
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L665
.L201:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	8+values(%rip), %r14
	call	printf@PLT
	pxor	%xmm0, %xmm0
	jmp	.L209
	.p2align 4,,10
	.p2align 3
.L666:
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rdi
	call	printf@PLT
	cmpq	%r13, %r14
	je	.L207
.L667:
	movss	.LC74(%rip), %xmm1
	movss	.LC39(%rip), %xmm3
	pxor	%xmm0, %xmm0
	cvtsd2ss	(%r14), %xmm0
	andps	%xmm0, %xmm1
	ucomiss	%xmm1, %xmm3
	jbe	.L208
	cvttss2sil	%xmm0, %eax
	pxor	%xmm1, %xmm1
	movss	.LC3(%rip), %xmm3
	cvtsi2ssl	%eax, %xmm1
	movaps	%xmm1, %xmm2
	cmpnless	%xmm0, %xmm2
	andps	%xmm3, %xmm2
	subss	%xmm2, %xmm1
	movss	.LC74(%rip), %xmm2
	andnps	%xmm0, %xmm2
	orps	%xmm2, %xmm1
	movaps	%xmm1, %xmm0
.L208:
	addq	$8, %r14
.L209:
	ucomiss	%xmm0, %xmm0
	jp	.L666
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L667
.L207:
	leaq	.LC13(%rip), %rdi
	leaq	8+values(%rip), %r14
	call	puts@PLT
	leaq	.LC40(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	jmp	.L215
	.p2align 4,,10
	.p2align 3
.L668:
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rdi
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L213
.L669:
	movsd	(%r14), %xmm0
	movsd	.LC75(%rip), %xmm1
	movsd	.LC38(%rip), %xmm3
	andpd	%xmm0, %xmm1
	ucomisd	%xmm1, %xmm3
	jbe	.L214
	cvttsd2siq	%xmm0, %rax
	pxor	%xmm1, %xmm1
	movapd	%xmm0, %xmm2
	movsd	.LC2(%rip), %xmm6
	cvtsi2sdq	%rax, %xmm1
	cmpnlesd	%xmm1, %xmm2
	andpd	%xmm6, %xmm2
	addsd	%xmm2, %xmm1
	movsd	.LC75(%rip), %xmm2
	andnpd	%xmm0, %xmm2
	orpd	%xmm2, %xmm1
	movapd	%xmm1, %xmm0
.L214:
	addq	$8, %r14
.L215:
	ucomisd	%xmm0, %xmm0
	jp	.L668
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L669
.L213:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	8+values(%rip), %r14
	call	printf@PLT
	pxor	%xmm0, %xmm0
	jmp	.L221
	.p2align 4,,10
	.p2align 3
.L670:
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rdi
	call	printf@PLT
	cmpq	%r13, %r14
	je	.L219
.L671:
	movss	.LC74(%rip), %xmm1
	movss	.LC39(%rip), %xmm7
	pxor	%xmm0, %xmm0
	cvtsd2ss	(%r14), %xmm0
	andps	%xmm0, %xmm1
	ucomiss	%xmm1, %xmm7
	jbe	.L220
	cvttss2sil	%xmm0, %eax
	pxor	%xmm1, %xmm1
	movaps	%xmm0, %xmm2
	movss	.LC3(%rip), %xmm7
	cvtsi2ssl	%eax, %xmm1
	cmpnless	%xmm1, %xmm2
	andps	%xmm7, %xmm2
	addss	%xmm2, %xmm1
	movss	.LC74(%rip), %xmm2
	andnps	%xmm0, %xmm2
	orps	%xmm2, %xmm1
	movaps	%xmm1, %xmm0
.L220:
	addq	$8, %r14
.L221:
	ucomiss	%xmm0, %xmm0
	jp	.L670
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L671
.L219:
	leaq	.LC13(%rip), %rdi
	leaq	8+values(%rip), %r14
	call	puts@PLT
	leaq	.LC41(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	jmp	.L227
	.p2align 4,,10
	.p2align 3
.L672:
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rdi
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L225
.L673:
	movsd	(%r14), %xmm0
	movsd	.LC75(%rip), %xmm1
	movsd	.LC38(%rip), %xmm7
	andpd	%xmm0, %xmm1
	ucomisd	%xmm1, %xmm7
	jbe	.L226
	cvttsd2siq	%xmm0, %rax
	pxor	%xmm1, %xmm1
	movsd	.LC75(%rip), %xmm2
	andnpd	%xmm0, %xmm2
	cvtsi2sdq	%rax, %xmm1
	orpd	%xmm2, %xmm1
	movapd	%xmm1, %xmm0
.L226:
	addq	$8, %r14
.L227:
	ucomisd	%xmm0, %xmm0
	jp	.L672
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L673
.L225:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	8+values(%rip), %r14
	call	printf@PLT
	pxor	%xmm0, %xmm0
	jmp	.L233
	.p2align 4,,10
	.p2align 3
.L674:
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rdi
	call	printf@PLT
	cmpq	%r13, %r14
	je	.L231
.L675:
	movss	.LC74(%rip), %xmm1
	movss	.LC39(%rip), %xmm5
	pxor	%xmm0, %xmm0
	cvtsd2ss	(%r14), %xmm0
	andps	%xmm0, %xmm1
	ucomiss	%xmm1, %xmm5
	jbe	.L232
	cvttss2sil	%xmm0, %eax
	pxor	%xmm1, %xmm1
	movss	.LC74(%rip), %xmm2
	andnps	%xmm0, %xmm2
	cvtsi2ssl	%eax, %xmm1
	orps	%xmm2, %xmm1
	movaps	%xmm1, %xmm0
.L232:
	addq	$8, %r14
.L233:
	ucomiss	%xmm0, %xmm0
	jp	.L674
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L675
.L231:
	leaq	.LC13(%rip), %rdi
	leaq	8+values(%rip), %r14
	call	puts@PLT
	leaq	.LC42(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	jmp	.L238
	.p2align 4,,10
	.p2align 3
.L676:
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rdi
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L237
.L677:
	movsd	(%r14), %xmm0
	addq	$8, %r14
	call	round@PLT
.L238:
	ucomisd	%xmm0, %xmm0
	jp	.L676
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L677
.L237:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	8+values(%rip), %r14
	call	printf@PLT
	pxor	%xmm0, %xmm0
	jmp	.L243
	.p2align 4,,10
	.p2align 3
.L678:
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rdi
	call	printf@PLT
	cmpq	%r13, %r14
	je	.L242
.L679:
	pxor	%xmm0, %xmm0
	addq	$8, %r14
	cvtsd2ss	-8(%r14), %xmm0
	call	roundf@PLT
.L243:
	ucomiss	%xmm0, %xmm0
	jp	.L678
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L679
.L242:
	leaq	.LC13(%rip), %rdi
	leaq	values(%rip), %r14
	call	puts@PLT
	leaq	.LC43(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movsd	.LC35(%rip), %xmm5
	movsd	%xmm5, (%rsp)
	jmp	.L248
	.p2align 4,,10
	.p2align 3
.L681:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L680
.L248:
	movsd	(%rsp), %xmm4
	movsd	(%r14), %xmm0
	movsd	.LC38(%rip), %xmm6
	movapd	%xmm4, %xmm1
	andpd	%xmm0, %xmm1
	ucomisd	%xmm1, %xmm6
	jbe	.L244
	addsd	%xmm6, %xmm1
	andnpd	%xmm0, %xmm4
	subsd	%xmm6, %xmm1
	orpd	%xmm4, %xmm1
	movapd	%xmm1, %xmm0
.L244:
	ucomisd	%xmm0, %xmm0
	jp	.L681
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L248
.L680:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	values(%rip), %r14
	call	printf@PLT
	movss	.LC36(%rip), %xmm5
	movss	%xmm5, (%rsp)
	jmp	.L253
	.p2align 4,,10
	.p2align 3
.L683:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%r13, %r14
	je	.L682
.L253:
	movss	(%rsp), %xmm7
	movss	.LC39(%rip), %xmm6
	pxor	%xmm0, %xmm0
	cvtsd2ss	(%r14), %xmm0
	movaps	%xmm7, %xmm1
	andps	%xmm0, %xmm1
	ucomiss	%xmm1, %xmm6
	jbe	.L249
	addss	%xmm6, %xmm1
	andnps	%xmm0, %xmm7
	subss	%xmm6, %xmm1
	orps	%xmm7, %xmm1
	movaps	%xmm1, %xmm0
.L249:
	ucomiss	%xmm0, %xmm0
	jp	.L683
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L253
.L682:
	leaq	.LC13(%rip), %rdi
	leaq	values(%rip), %r14
	call	puts@PLT
	leaq	.LC44(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	jmp	.L257
	.p2align 4,,10
	.p2align 3
.L685:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L684
.L257:
	movsd	(%r14), %xmm0
	call	nearbyint@PLT
	ucomisd	%xmm0, %xmm0
	jp	.L685
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L257
.L684:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	values(%rip), %r14
	call	printf@PLT
	jmp	.L261
	.p2align 4,,10
	.p2align 3
.L687:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%r13, %r14
	je	.L686
.L261:
	pxor	%xmm0, %xmm0
	cvtsd2ss	(%r14), %xmm0
	call	nearbyintf@PLT
	ucomiss	%xmm0, %xmm0
	jp	.L687
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L261
.L686:
	leaq	.LC13(%rip), %rdi
	leaq	values(%rip), %r14
	call	puts@PLT
	leaq	.LC45(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	jmp	.L265
	.p2align 4,,10
	.p2align 3
.L689:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L688
.L265:
	movsd	(%r14), %xmm0
	call	logb@PLT
	ucomisd	%xmm0, %xmm0
	jp	.L689
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L265
.L688:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	values(%rip), %r14
	call	printf@PLT
	jmp	.L269
	.p2align 4,,10
	.p2align 3
.L691:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%r13, %r14
	je	.L690
.L269:
	pxor	%xmm0, %xmm0
	cvtsd2ss	(%r14), %xmm0
	call	logbf@PLT
	ucomiss	%xmm0, %xmm0
	jp	.L691
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L269
.L690:
	leaq	.LC13(%rip), %rdi
	leaq	values(%rip), %r14
	movl	$10, %r13d
	call	puts@PLT
	leaq	.LC46(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movsd	.LC4(%rip), %xmm1
	jmp	.L274
	.p2align 4,,10
	.p2align 3
.L692:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L273
.L693:
	movl	%r13d, %eax
	imulq	$954437177, %rax, %rax
	shrq	$34, %rax
	leal	(%rax,%rax,8), %ecx
	movl	%r13d, %eax
	addl	$7, %r13d
	addl	%ecx, %ecx
	subl	%ecx, %eax
	cltq
	movsd	0(%rbp,%rax,8), %xmm1
.L274:
	movsd	(%r14), %xmm0
	call	pow@PLT
	ucomisd	%xmm0, %xmm0
	jp	.L692
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L693
.L273:
	leaq	values(%rip), %rbp
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbp, %r14
	movq	%rbp, %r13
	jmp	.L278
	.p2align 4,,10
	.p2align 3
.L695:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
.L277:
	subq	$8, %r13
	leaq	-48+values(%rip), %rax
	addq	$8, %r14
	cmpq	%rax, %r13
	je	.L694
.L278:
	pxor	%xmm0, %xmm0
	pxor	%xmm1, %xmm1
	cvtsd2ss	16(%r14), %xmm0
	cvtsd2ss	56(%r13), %xmm1
	call	powf@PLT
	ucomiss	%xmm0, %xmm0
	jp	.L695
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	jmp	.L277
	.p2align 4,,10
	.p2align 3
.L694:
	leaq	.LC13(%rip), %rdi
	leaq	values(%rip), %r14
	movl	$10, %r13d
	call	puts@PLT
	leaq	.LC47(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movsd	.LC4(%rip), %xmm1
	jmp	.L283
	.p2align 4,,10
	.p2align 3
.L696:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L282
.L697:
	movl	%r13d, %eax
	imulq	$954437177, %rax, %rax
	shrq	$34, %rax
	leal	(%rax,%rax,8), %ecx
	movl	%r13d, %eax
	addl	$7, %r13d
	addl	%ecx, %ecx
	subl	%ecx, %eax
	cltq
	movsd	0(%rbp,%rax,8), %xmm1
.L283:
	movsd	(%r14), %xmm0
	call	atan2@PLT
	ucomisd	%xmm0, %xmm0
	jp	.L696
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L697
.L282:
	leaq	values(%rip), %rbp
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbp, %r14
	movq	%rbp, %r13
	jmp	.L287
	.p2align 4,,10
	.p2align 3
.L699:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
.L286:
	subq	$8, %r13
	leaq	-48+values(%rip), %rax
	addq	$8, %r14
	cmpq	%rax, %r13
	je	.L698
.L287:
	pxor	%xmm0, %xmm0
	pxor	%xmm1, %xmm1
	cvtsd2ss	16(%r14), %xmm0
	cvtsd2ss	56(%r13), %xmm1
	call	atan2f@PLT
	ucomiss	%xmm0, %xmm0
	jp	.L699
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	jmp	.L286
	.p2align 4,,10
	.p2align 3
.L698:
	leaq	.LC13(%rip), %rdi
	leaq	values(%rip), %r14
	movl	$10, %r13d
	call	puts@PLT
	leaq	.LC48(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movsd	.LC4(%rip), %xmm1
	jmp	.L292
	.p2align 4,,10
	.p2align 3
.L700:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L291
.L701:
	movl	%r13d, %eax
	imulq	$954437177, %rax, %rax
	shrq	$34, %rax
	leal	(%rax,%rax,8), %ecx
	movl	%r13d, %eax
	addl	$7, %r13d
	addl	%ecx, %ecx
	subl	%ecx, %eax
	cltq
	movsd	0(%rbp,%rax,8), %xmm1
.L292:
	movsd	(%r14), %xmm0
	call	hypot@PLT
	ucomisd	%xmm0, %xmm0
	jp	.L700
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r14
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L701
.L291:
	leaq	values(%rip), %rbp
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbp, %r14
	movq	%rbp, %r13
	jmp	.L296
	.p2align 4,,10
	.p2align 3
.L703:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
.L295:
	subq	$8, %r13
	leaq	-48+values(%rip), %rax
	addq	$8, %r14
	cmpq	%rax, %r13
	je	.L702
.L296:
	pxor	%xmm0, %xmm0
	pxor	%xmm1, %xmm1
	cvtsd2ss	16(%r14), %xmm0
	cvtsd2ss	56(%r13), %xmm1
	call	hypotf@PLT
	ucomiss	%xmm0, %xmm0
	jp	.L703
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	jmp	.L295
	.p2align 4,,10
	.p2align 3
.L702:
	leaq	.LC13(%rip), %rdi
	leaq	values(%rip), %r13
	movl	$10, %r14d
	call	puts@PLT
	leaq	.LC49(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movsd	.LC4(%rip), %xmm1
	pxor	%xmm0, %xmm0
	jmp	.L302
	.p2align 4,,10
	.p2align 3
.L704:
	movl	%r14d, %eax
	imulq	$954437177, %rax, %rax
	shrq	$34, %rax
	leal	(%rax,%rax,8), %esi
	movl	%r14d, %eax
	addl	%esi, %esi
	subl	%esi, %eax
	cltq
	movsd	0(%rbp,%rax,8), %xmm1
	movsd	%xmm1, (%rsp)
	fldl	(%rsp)
	fldl	0(%r13)
.L301:
	fprem
	fnstsw	%ax
	testb	$4, %ah
	jne	.L301
	fstp	%st(1)
	fstpl	(%rsp)
	movsd	(%rsp), %xmm0
	addl	$7, %r14d
.L302:
	ucomisd	%xmm0, %xmm0
	movsd	0(%r13), %xmm2
	jp	.L560
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	call	printf@PLT
.L299:
	addq	$8, %r13
	cmpq	%rbx, %r13
	jne	.L704
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	leaq	48+values(%rip), %rax
	movss	.LC5(%rip), %xmm2
	movq	%rax, 16(%rsp)
	leaq	-48(%rax), %r13
	movq	%rax, %r14
	jmp	.L308
	.p2align 4,,10
	.p2align 3
.L705:
	pxor	%xmm6, %xmm6
	pxor	%xmm4, %xmm4
	cvtsd2ss	16(%r13), %xmm6
	cvtsd2ss	8(%r14), %xmm4
	movss	%xmm6, (%rsp)
	movss	%xmm4, 28(%rsp)
	flds	28(%rsp)
	flds	(%rsp)
.L307:
	fprem
	fnstsw	%ax
	testb	$4, %ah
	jne	.L307
	fstp	%st(1)
	fstps	(%rsp)
	movss	(%rsp), %xmm2
.L308:
	ucomiss	%xmm2, %xmm2
	movsd	8(%r14), %xmm1
	movsd	16(%r13), %xmm0
	jp	.L561
	pxor	%xmm0, %xmm0
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	cvtss2sd	%xmm2, %xmm0
	call	printf@PLT
.L305:
	subq	$8, %r14
	addq	$8, %r13
	cmpq	%r15, %r14
	jne	.L705
	leaq	.LC13(%rip), %rdi
	leaq	values(%rip), %r13
	movl	$10, %r14d
	call	puts@PLT
	leaq	.LC50(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movsd	.LC4(%rip), %xmm1
	pxor	%xmm0, %xmm0
	jmp	.L314
	.p2align 4,,10
	.p2align 3
.L706:
	movl	%r14d, %eax
	imulq	$954437177, %rax, %rax
	shrq	$34, %rax
	leal	(%rax,%rax,8), %esi
	movl	%r14d, %eax
	addl	%esi, %esi
	subl	%esi, %eax
	cltq
	movsd	0(%rbp,%rax,8), %xmm1
	movsd	%xmm1, (%rsp)
	fldl	(%rsp)
	fldl	0(%r13)
.L313:
	fprem1
	fnstsw	%ax
	testb	$4, %ah
	jne	.L313
	fstp	%st(1)
	fstpl	(%rsp)
	movsd	(%rsp), %xmm0
	addl	$7, %r14d
.L314:
	ucomisd	%xmm0, %xmm0
	movsd	0(%r13), %xmm2
	jp	.L562
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	call	printf@PLT
.L311:
	addq	$8, %r13
	cmpq	%rbx, %r13
	jne	.L706
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	values(%rip), %r13
	call	printf@PLT
	leaq	48(%r13), %r14
	movss	.LC5(%rip), %xmm2
	jmp	.L320
	.p2align 4,,10
	.p2align 3
.L707:
	pxor	%xmm6, %xmm6
	pxor	%xmm4, %xmm4
	cvtsd2ss	16(%r13), %xmm6
	cvtsd2ss	8(%r14), %xmm4
	movss	%xmm6, (%rsp)
	movss	%xmm4, 28(%rsp)
	flds	28(%rsp)
	flds	(%rsp)
.L319:
	fprem1
	fnstsw	%ax
	testb	$4, %ah
	jne	.L319
	fstp	%st(1)
	fstps	(%rsp)
	movss	(%rsp), %xmm2
.L320:
	ucomiss	%xmm2, %xmm2
	movsd	8(%r14), %xmm1
	movsd	16(%r13), %xmm0
	jp	.L563
	pxor	%xmm0, %xmm0
	leaq	.LC12(%rip), %rdi
	movl	$1, %eax
	cvtss2sd	%xmm2, %xmm0
	call	printf@PLT
.L317:
	subq	$8, %r14
	addq	$8, %r13
	cmpq	%r15, %r14
	jne	.L707
	leaq	.LC13(%rip), %rdi
	leaq	8+values(%rip), %r14
	movl	$10, %r13d
	call	puts@PLT
	leaq	.LC51(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movsd	.LC6(%rip), %xmm0
	jmp	.L325
	.p2align 4,,10
	.p2align 3
.L708:
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rdi
	call	printf@PLT
	cmpq	%rbx, %r14
	je	.L324
.L709:
	movl	%r13d, %eax
	movsd	(%r14), %xmm2
	movq	.LC52(%rip), %xmm0
	addq	$8, %r14
	imulq	$954437177, %rax, %rax
	andnpd	%xmm2, %xmm0
	shrq	$34, %rax
	leal	(%rax,%rax,8), %esi
	movl	%r13d, %eax
	addl	$7, %r13d
	addl	%esi, %esi
	subl	%esi, %eax
	cltq
	movsd	0(%rbp,%rax,8), %xmm1
	andpd	.LC52(%rip), %xmm1
	orpd	%xmm1, %xmm0
.L325:
	ucomisd	%xmm0, %xmm0
	jp	.L708
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	call	printf@PLT
	cmpq	%rbx, %r14
	jne	.L709
.L324:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	values(%rip), %r14
	call	printf@PLT
	leaq	48(%r14), %r13
	movss	.LC5(%rip), %xmm0
	jmp	.L330
	.p2align 4,,10
	.p2align 3
.L710:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	subq	$8, %r13
	addq	$8, %r14
	call	printf@PLT
	cmpq	%r15, %r13
	je	.L329
.L711:
	pxor	%xmm1, %xmm1
	pxor	%xmm2, %xmm2
	movss	.LC53(%rip), %xmm0
	cvtsd2ss	8(%r13), %xmm1
	andps	.LC53(%rip), %xmm1
	cvtsd2ss	16(%r14), %xmm2
	andnps	%xmm2, %xmm0
	orps	%xmm1, %xmm0
.L330:
	ucomiss	%xmm0, %xmm0
	jp	.L710
	leaq	.LC12(%rip), %rdi
	subq	$8, %r13
	cvtss2sd	%xmm0, %xmm0
	addq	$8, %r14
	movl	$1, %eax
	call	printf@PLT
	cmpq	%r15, %r13
	jne	.L711
.L329:
	leaq	.LC13(%rip), %rdi
	leaq	8+values(%rip), %r13
	movl	$10, %r14d
	call	puts@PLT
	leaq	.LC54(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movsd	.LC4(%rip), %xmm0
	jmp	.L335
	.p2align 4,,10
	.p2align 3
.L712:
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rdi
	call	printf@PLT
	cmpq	%rbx, %r13
	je	.L334
.L713:
	movl	%r14d, %eax
	movsd	0(%r13), %xmm1
	addq	$8, %r13
	imulq	$954437177, %rax, %rax
	shrq	$34, %rax
	leal	(%rax,%rax,8), %edx
	movl	%r14d, %eax
	addl	$7, %r14d
	addl	%edx, %edx
	subl	%edx, %eax
	cltq
	movsd	0(%rbp,%rax,8), %xmm0
	call	fmin@PLT
.L335:
	ucomisd	%xmm0, %xmm0
	jp	.L712
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	call	printf@PLT
	cmpq	%rbx, %r13
	jne	.L713
.L334:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	values(%rip), %r14
	call	printf@PLT
	leaq	48(%r14), %r13
	movss	.LC5(%rip), %xmm0
	jmp	.L340
	.p2align 4,,10
	.p2align 3
.L714:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	subq	$8, %r13
	addq	$8, %r14
	call	printf@PLT
	cmpq	%r15, %r13
	je	.L339
.L715:
	pxor	%xmm0, %xmm0
	pxor	%xmm1, %xmm1
	cvtsd2ss	8(%r13), %xmm0
	cvtsd2ss	16(%r14), %xmm1
	call	fminf@PLT
.L340:
	ucomiss	%xmm0, %xmm0
	jp	.L714
	leaq	.LC12(%rip), %rdi
	subq	$8, %r13
	cvtss2sd	%xmm0, %xmm0
	addq	$8, %r14
	movl	$1, %eax
	call	printf@PLT
	cmpq	%r15, %r13
	jne	.L715
.L339:
	leaq	.LC13(%rip), %rdi
	movl	$10, %r13d
	leaq	.LC10(%rip), %r14
	call	puts@PLT
	leaq	.LC55(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	jmp	.L345
	.p2align 4,,10
	.p2align 3
.L716:
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rdi
	call	printf@PLT
	cmpq	%rbx, %r12
	je	.L344
.L717:
	movl	%r13d, %eax
	movsd	(%r12), %xmm1
	addq	$8, %r12
	imulq	$954437177, %rax, %rax
	shrq	$34, %rax
	leal	(%rax,%rax,8), %edx
	movl	%r13d, %eax
	addl	$7, %r13d
	addl	%edx, %edx
	subl	%edx, %eax
	cltq
	movsd	0(%rbp,%rax,8), %xmm0
	call	fmax@PLT
.L345:
	ucomisd	%xmm0, %xmm0
	jp	.L716
	movq	%r14, %rdi
	movl	$1, %eax
	call	printf@PLT
	cmpq	%rbx, %r12
	jne	.L717
.L344:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	values(%rip), %r12
	call	printf@PLT
	leaq	.LC12(%rip), %r13
	movss	.LC7(%rip), %xmm0
	leaq	.LC9(%rip), %r14
	jmp	.L350
	.p2align 4,,10
	.p2align 3
.L718:
	movq	%r14, %rdi
	xorl	%eax, %eax
	call	printf@PLT
.L348:
	subq	$8, 16(%rsp)
	movq	16(%rsp), %rax
	addq	$8, %r12
	cmpq	%r15, %rax
	je	.L349
	pxor	%xmm0, %xmm0
	pxor	%xmm1, %xmm1
	cvtsd2ss	8(%rax), %xmm0
	cvtsd2ss	16(%r12), %xmm1
	call	fmaxf@PLT
.L350:
	ucomiss	%xmm0, %xmm0
	jp	.L718
	movq	%r13, %rdi
	movl	$1, %eax
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	jmp	.L348
.L562:
	movapd	%xmm2, %xmm0
	call	remainder@PLT
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	jmp	.L311
.L560:
	movapd	%xmm2, %xmm0
	call	fmod@PLT
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	jmp	.L299
.L561:
	cvtsd2ss	%xmm1, %xmm1
	cvtsd2ss	%xmm0, %xmm0
	call	fmodf@PLT
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rdi
	call	printf@PLT
	jmp	.L305
.L563:
	cvtsd2ss	%xmm1, %xmm1
	cvtsd2ss	%xmm0, %xmm0
	call	remainderf@PLT
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rdi
	call	printf@PLT
	jmp	.L317
	.p2align 4,,10
	.p2align 3
.L349:
	leaq	.LC13(%rip), %rdi
	leaq	values(%rip), %r13
	movl	$10, %r12d
	call	puts@PLT
	leaq	.LC56(%rip), %rdi
	xorl	%eax, %eax
	leaq	.LC9(%rip), %r14
	call	printf@PLT
	movsd	.LC4(%rip), %xmm1
	jmp	.L355
	.p2align 4,,10
	.p2align 3
.L719:
	movq	%r14, %rdi
	xorl	%eax, %eax
	addq	$8, %r13
	call	printf@PLT
	cmpq	%rbx, %r13
	je	.L354
.L720:
	movl	%r12d, %eax
	imulq	$954437177, %rax, %rax
	shrq	$34, %rax
	leal	(%rax,%rax,8), %ecx
	movl	%r12d, %eax
	addl	$7, %r12d
	addl	%ecx, %ecx
	subl	%ecx, %eax
	cltq
	movsd	0(%rbp,%rax,8), %xmm1
.L355:
	movsd	0(%r13), %xmm0
	call	fdim@PLT
	ucomisd	%xmm0, %xmm0
	jp	.L719
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r13
	call	printf@PLT
	cmpq	%rbx, %r13
	jne	.L720
.L354:
	leaq	values(%rip), %rbp
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbp, %r13
	movq	%rbp, %r12
	leaq	.LC12(%rip), %r14
	jmp	.L359
	.p2align 4,,10
	.p2align 3
.L722:
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
.L358:
	subq	$8, %r12
	leaq	-48+values(%rip), %rax
	addq	$8, %r13
	cmpq	%rax, %r12
	je	.L721
.L359:
	pxor	%xmm0, %xmm0
	pxor	%xmm1, %xmm1
	cvtsd2ss	16(%r13), %xmm0
	cvtsd2ss	56(%r12), %xmm1
	call	fdimf@PLT
	ucomiss	%xmm0, %xmm0
	jp	.L722
	movq	%r14, %rdi
	movl	$1, %eax
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	jmp	.L358
	.p2align 4,,10
	.p2align 3
.L721:
	leaq	.LC13(%rip), %rdi
	leaq	values(%rip), %r13
	movl	$10, %r12d
	call	puts@PLT
	leaq	.LC57(%rip), %rdi
	xorl	%eax, %eax
	leaq	.LC9(%rip), %r14
	call	printf@PLT
	movsd	.LC4(%rip), %xmm1
	jmp	.L364
	.p2align 4,,10
	.p2align 3
.L723:
	movq	%r14, %rdi
	xorl	%eax, %eax
	addq	$8, %r13
	call	printf@PLT
	cmpq	%rbx, %r13
	je	.L363
.L724:
	movl	%r12d, %eax
	imulq	$954437177, %rax, %rax
	shrq	$34, %rax
	leal	(%rax,%rax,8), %ecx
	movl	%r12d, %eax
	addl	$7, %r12d
	addl	%ecx, %ecx
	subl	%ecx, %eax
	cltq
	movsd	0(%rbp,%rax,8), %xmm1
.L364:
	movsd	0(%r13), %xmm0
	call	nextafter@PLT
	ucomisd	%xmm0, %xmm0
	jp	.L723
	leaq	.LC10(%rip), %rdi
	movl	$1, %eax
	addq	$8, %r13
	call	printf@PLT
	cmpq	%rbx, %r13
	jne	.L724
.L363:
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	leaq	values(%rip), %rbx
	call	printf@PLT
	leaq	.LC12(%rip), %r12
	leaq	.LC9(%rip), %rbp
	jmp	.L368
	.p2align 4,,10
	.p2align 3
.L726:
	movq	%rbp, %rdi
	xorl	%eax, %eax
	call	printf@PLT
.L367:
	subq	$8, %r15
	leaq	-48+values(%rip), %rax
	addq	$8, %rbx
	cmpq	%rax, %r15
	je	.L725
.L368:
	pxor	%xmm0, %xmm0
	pxor	%xmm1, %xmm1
	cvtsd2ss	16(%rbx), %xmm0
	cvtsd2ss	56(%r15), %xmm1
	call	nextafterf@PLT
	ucomiss	%xmm0, %xmm0
	jp	.L726
	movq	%r12, %rdi
	movl	$1, %eax
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	jmp	.L367
	.p2align 4,,10
	.p2align 3
.L725:
	leaq	.LC13(%rip), %rdi
	call	puts@PLT
	movl	$-1030, %edx
	movl	$11, %esi
	movsd	.LC58(%rip), %xmm1
	movsd	.LC59(%rip), %xmm0
	leaq	.LC60(%rip), %rdi
	movl	$2, %eax
	call	printf@PLT
	movsd	.LC61(%rip), %xmm3
	movsd	.LC62(%rip), %xmm2
	leaq	.LC65(%rip), %rdi
	movsd	.LC63(%rip), %xmm1
	movsd	.LC64(%rip), %xmm0
	movl	$4, %eax
	call	printf@PLT
	movsd	.LC66(%rip), %xmm0
	call	lrint@PLT
	movsd	.LC67(%rip), %xmm0
	movabsq	$1000000000000001, %rdx
	movq	$-3, %rsi
	movq	%rax, %rcx
	leaq	.LC68(%rip), %rdi
	movl	$1, %eax
	call	printf@PLT
	flds	.LC70(%rip)
	leaq	.LC69(%rip), %rdi
	xorl	%eax, %eax
	fstpt	(%rsp)
	flds	.LC71(%rip)
	pushq	8(%rsp)
	.cfi_def_cfa_offset 104
	pushq	8(%rsp)
	.cfi_def_cfa_offset 112
	fstpt	16(%rsp)
	flds	.LC72(%rip)
	pushq	24(%rsp)
	.cfi_def_cfa_offset 120
	pushq	24(%rsp)
	.cfi_def_cfa_offset 128
	subq	$64, %rsp
	.cfi_def_cfa_offset 192
	fld	%st(0)
	fstpt	48(%rsp)
	flds	.LC73(%rip)
	fld	%st(0)
	fstpt	32(%rsp)
	fstpt	16(%rsp)
	fstpt	(%rsp)
	call	printf@PLT
	addq	$136, %rsp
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
.L534:
	.cfi_def_cfa_offset 96
	call	sqrt@PLT
	jmp	.L178
.L536:
	call	sqrtf@PLT
	jmp	.L185
	.cfi_endproc
.LFE2:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	values, @object
	.size	values, 144
values:
	.long	0
	.long	0
	.long	0
	.long	-2147483648
	.long	858993459
	.long	1070805811
	.long	1717986918
	.long	-1075419546
	.long	0
	.long	1072693248
	.long	0
	.long	1073217536
	.long	0
	.long	-1073479680
	.long	0
	.long	1076101120
	.long	1834810029
	.long	1083394629
	.long	0
	.long	-1053916032
	.long	105764242
	.long	1149300943
	.long	-400107883
	.long	1041313291
	.long	0
	.long	1082536960
	.long	0
	.long	-1064876032
	.long	-2013235812
	.long	2117592124
	.long	-1955535317
	.long	4712
	.long	0
	.long	2146435072
	.long	0
	.long	2146959360
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC2:
	.long	0
	.long	1072693248
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC3:
	.long	1065353216
	.section	.rodata.cst8
	.align 8
.LC4:
	.long	1717986918
	.long	-1075419546
	.section	.rodata.cst4
	.align 4
.LC5:
	.long	1050253722
	.set	.LC6,.LC52
	.align 4
.LC7:
	.long	1092616192
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC35:
	.long	-1
	.long	2147483647
	.long	0
	.long	0
	.align 16
.LC36:
	.long	2147483647
	.long	0
	.long	0
	.long	0
	.section	.rodata.cst8
	.align 8
.LC38:
	.long	0
	.long	1127219200
	.section	.rodata.cst4
	.align 4
.LC39:
	.long	1258291200
	.section	.rodata.cst16
	.align 16
.LC52:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.align 16
.LC53:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.section	.rodata.cst8
	.align 8
.LC58:
	.long	12
	.long	0
	.align 8
.LC59:
	.long	0
	.long	-1075623424
	.align 8
.LC61:
	.long	-1850099091
	.long	-1075570177
	.align 8
.LC62:
	.long	-1026497623
	.long	1072227833
	.align 8
.LC63:
	.long	0
	.long	-1073217536
	.align 8
.LC64:
	.long	0
	.long	-1075314688
	.align 8
.LC66:
	.long	0
	.long	1074003968
	.align 8
.LC67:
	.long	0
	.long	1016070144
	.section	.rodata.cst4
	.align 4
.LC70:
	.long	-1071644672
	.align 4
.LC71:
	.long	1075838976
	.align 4
.LC72:
	.long	-1069547520
	.align 4
.LC73:
	.long	-1073741824
	.set	.LC74,.LC35+4
	.set	.LC75,.LC35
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
