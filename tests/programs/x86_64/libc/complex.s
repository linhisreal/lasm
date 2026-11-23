	.file	"complex.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC1:
	.string	" %s(%.*g, %.*g)"
	.text
	.p2align 4
	.globl	show
	.type	show, @function
show:
.LFB0:
	.cfi_startproc
	endbr64
	ucomisd	%xmm0, %xmm0
	movl	%esi, %edx
	jp	.L10
	ucomisd	%xmm1, %xmm1
	movq	%xmm1, %rax
	cmovp	.LC0(%rip), %rax
	movq	%rax, %xmm1
.L4:
	movq	%rdi, %rsi
	movl	%edx, %ecx
	movl	$2, %eax
	leaq	.LC1(%rip), %rdi
	jmp	printf@PLT
	.p2align 4,,10
	.p2align 3
.L10:
	ucomisd	%xmm1, %xmm1
	movq	.LC0(%rip), %rcx
	movq	%xmm1, %rax
	movq	%rcx, %xmm0
	cmovp	%rcx, %rax
	movq	%rax, %xmm1
	jmp	.L4
	.cfi_endproc
.LFE0:
	.size	show, .-show
	.section	.rodata.str1.1
.LC18:
	.string	""
.LC19:
	.string	" %.12g %.12g %g %g\n"
.LC22:
	.string	"cpow"
.LC25:
	.string	"\n"
.LC32:
	.string	"\n%g %g %g %.12g\n"
	.section	.rodata
	.align 8
.LC21:
	.long	1566985492
	.long	1069989190
	.long	1084987862
	.long	1069297650
	.align 8
.LC23:
	.long	1610612736
	.long	1069989190
	.long	1073741824
	.long	1069297650
	.align 8
.LC24:
	.long	1717986918
	.long	-1071815066
	.long	0
	.long	1074987008
	.align 8
.LC26:
	.long	-1279840209
	.long	-2118465113
	.long	-767904125
	.long	28316311
	.align 8
.LC27:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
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
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	leaq	544+all(%rip), %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	leaq	.LC1(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	leaq	.LC18(%rip), %rbx
	subq	$360, %rsp
	.cfi_def_cfa_offset 416
	movapd	.LC3(%rip), %xmm0
	movq	%fs:40, %rax
	movq	%rax, 344(%rsp)
	xorl	%eax, %eax
	leaq	336(%rsp), %rax
	leaq	96(%rsp), %r14
	movaps	%xmm0, 96(%rsp)
	movapd	.LC4(%rip), %xmm0
	movaps	%xmm0, 112(%rsp)
	movapd	.LC5(%rip), %xmm0
	movaps	%xmm0, 128(%rsp)
	movapd	.LC6(%rip), %xmm0
	movaps	%xmm0, 144(%rsp)
	movapd	.LC7(%rip), %xmm0
	movaps	%xmm0, 160(%rsp)
	movapd	.LC8(%rip), %xmm0
	movaps	%xmm0, 176(%rsp)
	movq	.LC9(%rip), %xmm0
	movaps	%xmm0, 192(%rsp)
	movapd	.LC10(%rip), %xmm0
	movaps	%xmm0, 208(%rsp)
	movapd	.LC11(%rip), %xmm0
	movq	.LC0(%rip), %r12
	movq	%rax, 80(%rsp)
	movaps	%xmm0, 224(%rsp)
	movq	.LC12(%rip), %xmm0
	movaps	%xmm0, 240(%rsp)
	movapd	.LC13(%rip), %xmm0
	movaps	%xmm0, 256(%rsp)
	movapd	.LC14(%rip), %xmm0
	movaps	%xmm0, 272(%rsp)
	movapd	.LC15(%rip), %xmm0
	movaps	%xmm0, 288(%rsp)
	movapd	.LC16(%rip), %xmm0
	movaps	%xmm0, 304(%rsp)
	movq	.LC17(%rip), %xmm0
	movaps	%xmm0, 320(%rsp)
	.p2align 4,,10
	.p2align 3
.L38:
	movsd	(%r14), %xmm6
	movsd	8(%r14), %xmm7
	ucomisd	%xmm6, %xmm6
	movsd	%xmm6, 24(%rsp)
	movsd	%xmm7, 16(%rsp)
	jp	.L54
	ucomisd	%xmm7, %xmm7
	jnp	.L15
	movl	$6, %ecx
	movapd	%xmm6, %xmm0
	movq	%rbx, %rsi
	movq	%rbp, %rdi
	movsd	.LC0(%rip), %xmm1
	movl	$6, %edx
	movl	$2, %eax
	call	printf@PLT
	movsd	24(%rsp), %xmm2
	pxor	%xmm3, %xmm3
.L16:
	movsd	24(%rsp), %xmm1
	movsd	16(%rsp), %xmm0
	movsd	%xmm3, 32(%rsp)
	movsd	%xmm2, 8(%rsp)
	call	atan2@PLT
	movsd	24(%rsp), %xmm1
	movq	%xmm0, %r15
	movsd	16(%rsp), %xmm0
	call	atan2@PLT
	movq	%r15, %xmm7
	movsd	8(%rsp), %xmm2
	movsd	32(%rsp), %xmm3
	ucomisd	%xmm0, %xmm7
	jp	.L41
	je	.L60
.L41:
	xorl	%r15d, %r15d
.L19:
	movsd	16(%rsp), %xmm1
	movsd	24(%rsp), %xmm0
	movsd	%xmm3, 32(%rsp)
	movsd	%xmm2, 8(%rsp)
	call	cabs@PLT
	movsd	32(%rsp), %xmm3
	movsd	8(%rsp), %xmm2
	movq	%r15, %xmm1
	leaq	.LC19(%rip), %rdi
	movl	$4, %eax
	leaq	all(%rip), %r15
	call	printf@PLT
	fldl	24(%rsp)
	pxor	%xmm7, %xmm7
	pxor	%xmm6, %xmm6
	cvtsd2ss	24(%rsp), %xmm7
	cvtsd2ss	16(%rsp), %xmm6
	movss	%xmm7, 32(%rsp)
	movss	%xmm6, 44(%rsp)
	fstpt	48(%rsp)
	fldl	16(%rsp)
	fstpt	64(%rsp)
	jmp	.L37
	.p2align 4,,10
	.p2align 3
.L62:
	ucomisd	%xmm1, %xmm1
	movq	.LC0(%rip), %rax
	movq	%xmm1, %rdx
	cmovp	%r12, %rax
	cmovp	%r12, %rdx
	movq	%rax, %xmm0
	movq	%rdx, %xmm1
.L24:
	movl	$12, %ecx
	movl	$12, %edx
	movq	%rbp, %rdi
	movl	$2, %eax
	call	printf@PLT
	movss	32(%rsp), %xmm4
	movss	44(%rsp), %xmm5
	movss	%xmm4, 88(%rsp)
	movss	%xmm5, 92(%rsp)
	movq	88(%rsp), %xmm0
	call	*16(%r15)
	pxor	%xmm1, %xmm1
	movq	%xmm0, %rax
	shrq	$32, %rax
	ucomiss	%xmm0, %xmm0
	movd	%eax, %xmm2
	cvtss2sd	%xmm2, %xmm1
	jnp	.L25
	ucomiss	%xmm2, %xmm2
	jnp	.L26
	movsd	.LC0(%rip), %xmm1
	movapd	%xmm1, %xmm0
.L31:
	movl	$5, %ecx
	movl	$5, %edx
	movq	%rbx, %rsi
	movq	%rbp, %rdi
	movl	$2, %eax
	call	printf@PLT
	pushq	72(%rsp)
	.cfi_def_cfa_offset 424
	pushq	72(%rsp)
	.cfi_def_cfa_offset 432
	pushq	72(%rsp)
	.cfi_def_cfa_offset 440
	pushq	72(%rsp)
	.cfi_def_cfa_offset 448
	call	*24(%r15)
	fstpl	40(%rsp)
	movsd	40(%rsp), %xmm0
	fstpl	40(%rsp)
	movsd	40(%rsp), %xmm1
	addq	$32, %rsp
	.cfi_def_cfa_offset 416
	ucomisd	%xmm0, %xmm0
	jnp	.L33
	ucomisd	%xmm1, %xmm1
	movq	.LC0(%rip), %rax
	movq	%xmm1, %rcx
	movq	%rax, %xmm0
	cmovp	%rax, %rcx
	movq	%rcx, %xmm1
.L36:
	movl	$12, %ecx
	movl	$12, %edx
	movq	%rbx, %rsi
	movq	%rbp, %rdi
	movl	$2, %eax
	addq	$32, %r15
	call	printf@PLT
	movq	%rbx, %rdi
	call	puts@PLT
	cmpq	%r15, %r13
	je	.L61
.L37:
	movsd	24(%rsp), %xmm0
	movsd	16(%rsp), %xmm1
	call	*8(%r15)
	movq	(%r15), %rsi
	ucomisd	%xmm0, %xmm0
	jp	.L62
	ucomisd	%xmm1, %xmm1
	movq	%xmm1, %rax
	cmovp	.LC0(%rip), %rax
	movq	%rax, %xmm1
	jmp	.L24
	.p2align 4,,10
	.p2align 3
.L33:
	ucomisd	%xmm1, %xmm1
	movq	%xmm1, %rax
	cmovp	.LC0(%rip), %rax
	movq	%rax, %xmm1
	jmp	.L36
	.p2align 4,,10
	.p2align 3
.L25:
	ucomiss	%xmm2, %xmm2
	cvtss2sd	%xmm0, %xmm0
	movapd	%xmm0, %xmm3
	andpd	.LC20(%rip), %xmm3
	jp	.L56
	movapd	%xmm1, %xmm2
	andpd	.LC20(%rip), %xmm2
	movq	%xmm1, %rax
	ucomisd	%xmm2, %xmm2
	movq	%xmm2, %rdx
	cmovp	%rdx, %rax
	movq	%rax, %xmm1
.L28:
	ucomisd	%xmm3, %xmm3
	movq	%xmm0, %rdi
	movq	%xmm3, %rax
	cmovnp	%rdi, %rax
	movq	%rax, %xmm0
	jmp	.L31
	.p2align 4,,10
	.p2align 3
.L26:
	movapd	%xmm1, %xmm0
	andpd	.LC20(%rip), %xmm0
	ucomisd	%xmm0, %xmm0
	jp	.L63
	movsd	.LC0(%rip), %xmm0
	jmp	.L31
	.p2align 4,,10
	.p2align 3
.L56:
	movsd	.LC0(%rip), %xmm1
	jmp	.L28
	.p2align 4,,10
	.p2align 3
.L63:
	movapd	%xmm0, %xmm1
	movsd	.LC0(%rip), %xmm0
	jmp	.L31
	.p2align 4,,10
	.p2align 3
.L61:
	addq	$16, %r14
	cmpq	%r14, 80(%rsp)
	jne	.L38
	movsd	.LC21(%rip), %xmm0
	movsd	8+.LC21(%rip), %xmm1
	movl	$11, %esi
	leaq	.LC22(%rip), %rdi
	call	show
	movsd	.LC23(%rip), %xmm0
	movl	$5, %esi
	movq	%rbx, %rdi
	movsd	8+.LC23(%rip), %xmm1
	call	show
	movsd	.LC21(%rip), %xmm0
	movl	$11, %esi
	movq	%rbx, %rdi
	movsd	8+.LC21(%rip), %xmm1
	call	show
	movsd	.LC24(%rip), %xmm0
	movsd	8+.LC24(%rip), %xmm1
	movl	$12, %esi
	leaq	.LC25(%rip), %rdi
	call	show
	movsd	.LC26(%rip), %xmm0
	movl	$12, %esi
	movq	%rbx, %rdi
	movsd	8+.LC26(%rip), %xmm1
	call	show
	movsd	.LC27(%rip), %xmm0
	movq	%rbx, %rdi
	movsd	8+.LC27(%rip), %xmm1
	movl	$12, %esi
	call	show
	movsd	.LC28(%rip), %xmm3
	movsd	.LC29(%rip), %xmm2
	leaq	.LC32(%rip), %rdi
	movsd	.LC30(%rip), %xmm1
	movsd	.LC31(%rip), %xmm0
	movl	$4, %eax
	call	printf@PLT
	movq	344(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L64
	addq	$360, %rsp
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
	.p2align 4,,10
	.p2align 3
.L54:
	.cfi_restore_state
	movsd	16(%rsp), %xmm7
	ucomisd	%xmm7, %xmm7
	jp	.L65
	movl	$6, %ecx
	movl	$6, %edx
	movq	%rbx, %rsi
	movq	%rbp, %rdi
	movq	.LC0(%rip), %rax
	movsd	16(%rsp), %xmm1
	movq	%rax, %xmm0
	movl	$2, %eax
	call	printf@PLT
	movsd	16(%rsp), %xmm3
	pxor	%xmm2, %xmm2
	jmp	.L16
	.p2align 4,,10
	.p2align 3
.L60:
	movsd	24(%rsp), %xmm1
	movsd	16(%rsp), %xmm0
	call	atan2@PLT
	movsd	8(%rsp), %xmm2
	movsd	32(%rsp), %xmm3
	movq	%xmm0, %r15
	jmp	.L19
	.p2align 4,,10
	.p2align 3
.L15:
	movl	$6, %ecx
	movl	$6, %edx
	movq	%rbx, %rsi
	movq	%rbp, %rdi
	movsd	16(%rsp), %xmm1
	movsd	24(%rsp), %xmm0
	movl	$2, %eax
	call	printf@PLT
	movsd	16(%rsp), %xmm3
	movsd	24(%rsp), %xmm2
	jmp	.L16
	.p2align 4,,10
	.p2align 3
.L65:
	movl	$6, %ecx
	movl	$6, %edx
	movq	%rbx, %rsi
	movq	%rbp, %rdi
	movq	.LC0(%rip), %rax
	movq	%rax, %xmm1
	movq	%rax, %xmm0
	movl	$2, %eax
	call	printf@PLT
	pxor	%xmm3, %xmm3
	movapd	%xmm3, %xmm2
	jmp	.L16
.L64:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.globl	all
	.section	.rodata.str1.1
.LC34:
	.string	"cexp"
.LC35:
	.string	"clog"
.LC36:
	.string	"csqrt"
.LC37:
	.string	"csin"
.LC38:
	.string	"ccos"
.LC39:
	.string	"ctan"
.LC40:
	.string	"csinh"
.LC41:
	.string	"ccosh"
.LC42:
	.string	"ctanh"
.LC43:
	.string	"casin"
.LC44:
	.string	"cacos"
.LC45:
	.string	"catan"
.LC46:
	.string	"casinh"
.LC47:
	.string	"cacosh"
.LC48:
	.string	"catanh"
.LC49:
	.string	"conj"
.LC50:
	.string	"cproj"
	.section	.data.rel,"aw"
	.align 32
	.type	all, @object
	.size	all, 544
all:
	.quad	.LC34
	.quad	cexp
	.quad	cexpf
	.quad	cexpl
	.quad	.LC35
	.quad	clog
	.quad	clogf
	.quad	clogl
	.quad	.LC36
	.quad	csqrt
	.quad	csqrtf
	.quad	csqrtl
	.quad	.LC37
	.quad	csin
	.quad	csinf
	.quad	csinl
	.quad	.LC38
	.quad	ccos
	.quad	ccosf
	.quad	ccosl
	.quad	.LC39
	.quad	ctan
	.quad	ctanf
	.quad	ctanl
	.quad	.LC40
	.quad	csinh
	.quad	csinhf
	.quad	csinhl
	.quad	.LC41
	.quad	ccosh
	.quad	ccoshf
	.quad	ccoshl
	.quad	.LC42
	.quad	ctanh
	.quad	ctanhf
	.quad	ctanhl
	.quad	.LC43
	.quad	casin
	.quad	casinf
	.quad	casinl
	.quad	.LC44
	.quad	cacos
	.quad	cacosf
	.quad	cacosl
	.quad	.LC45
	.quad	catan
	.quad	catanf
	.quad	catanl
	.quad	.LC46
	.quad	casinh
	.quad	casinhf
	.quad	casinhl
	.quad	.LC47
	.quad	cacosh
	.quad	cacoshf
	.quad	cacoshl
	.quad	.LC48
	.quad	catanh
	.quad	catanhf
	.quad	catanhl
	.quad	.LC49
	.quad	conj
	.quad	conjf
	.quad	conjl
	.quad	.LC50
	.quad	cproj
	.quad	cprojf
	.quad	cprojl
	.set	.LC0,.LC16+8
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC3:
	.long	0
	.long	1071644672
	.long	0
	.long	1070596096
	.align 16
.LC4:
	.long	0
	.long	-1074266112
	.long	0
	.long	1073741824
	.align 16
.LC5:
	.long	0
	.long	1074266112
	.long	0
	.long	-1072693248
	.align 16
.LC6:
	.long	858993459
	.long	-1075629261
	.long	-817266993
	.long	-1075209831
	.align 16
.LC7:
	.long	-400107883
	.long	1041313291
	.long	0
	.long	1072693248
	.align 16
.LC8:
	.long	0
	.long	1082535936
	.long	0
	.long	1072693248
	.align 16
.LC9:
	.long	0
	.long	-1073741824
	.long	0
	.long	0
	.align 16
.LC10:
	.long	0
	.long	-1073741824
	.long	0
	.long	-2147483648
	.align 16
.LC11:
	.long	0
	.long	0
	.long	0
	.long	-2147483648
	.align 16
.LC12:
	.long	0
	.long	1072693248
	.long	0
	.long	0
	.align 16
.LC13:
	.long	-673750438
	.long	1769269016
	.long	-673750438
	.long	-378214632
	.align 16
.LC14:
	.long	0
	.long	2146435072
	.long	0
	.long	1072693248
	.align 16
.LC15:
	.long	0
	.long	-1048576
	.long	0
	.long	2146435072
	.align 16
.LC16:
	.long	0
	.long	0
	.long	0
	.long	2146959360
	.align 16
.LC17:
	.long	0
	.long	2146959360
	.long	0
	.long	0
	.align 16
.LC20:
	.long	-1
	.long	2147483647
	.long	0
	.long	0
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC28:
	.long	-868157236
	.long	1075039415
	.align 8
.LC29:
	.long	0
	.long	1074790400
	.align 8
.LC30:
	.long	1610612736
	.long	1073291771
	.align 8
.LC31:
	.long	0
	.long	1075052544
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
