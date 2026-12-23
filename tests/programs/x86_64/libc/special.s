	.file	"special.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC1:
	.string	"erf"
.LC2:
	.string	" nan"
.LC3:
	.string	" %.14g"
.LC4:
	.string	"/nan"
.LC5:
	.string	"/%.5g"
.LC6:
	.string	""
.LC7:
	.string	"erfc"
.LC8:
	.string	"tgamma"
.LC9:
	.string	"lgamma"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC11:
	.string	"%.12g %.12g %.12g %.12g %.5g %.5g"
	.section	.rodata.str1.1
.LC12:
	.string	" %.12g %.12g %.12g %.12g\n"
.LC14:
	.string	"%g %g %g\n"
.LC15:
	.string	"%d %d %d\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB0:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	leaq	.LC1(%rip), %rdi
	xorl	%eax, %eax
	leaq	.LC3(%rip), %r15
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	leaq	.LC2(%rip), %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	leaq	.LC5(%rip), %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	leaq	values(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	leaq	216(%rbp), %r12
	movq	%rbp, %rbx
	subq	$40, %rsp
	.cfi_def_cfa_offset 96
	call	printf@PLT
	pxor	%xmm0, %xmm0
	jmp	.L9
	.p2align 4,,10
	.p2align 3
.L54:
	movq	%r14, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movsd	(%rsp), %xmm1
	pxor	%xmm0, %xmm0
	cvtsd2ss	%xmm1, %xmm0
	call	erff@PLT
	ucomiss	%xmm0, %xmm0
	jnp	.L45
.L55:
	leaq	.LC4(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %rbx
	call	printf@PLT
	cmpq	%r12, %rbx
	je	.L8
.L56:
	movsd	(%rbx), %xmm0
	call	erf@PLT
.L9:
	ucomisd	%xmm0, %xmm0
	movsd	(%rbx), %xmm1
	movsd	%xmm1, (%rsp)
	jp	.L54
	movq	%r15, %rdi
	movl	$1, %eax
	call	printf@PLT
	movsd	(%rsp), %xmm1
	pxor	%xmm0, %xmm0
	cvtsd2ss	%xmm1, %xmm0
	call	erff@PLT
	ucomiss	%xmm0, %xmm0
	jp	.L55
.L45:
	movq	%r13, %rdi
	movl	$1, %eax
	addq	$8, %rbx
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r12, %rbx
	jne	.L56
.L8:
	leaq	.LC6(%rip), %rdi
	leaq	values(%rip), %rbx
	call	puts@PLT
	leaq	.LC7(%rip), %rdi
	xorl	%eax, %eax
	leaq	.LC3(%rip), %r15
	call	printf@PLT
	leaq	.LC2(%rip), %r14
	leaq	.LC5(%rip), %r13
	jmp	.L16
	.p2align 4,,10
	.p2align 3
.L58:
	movq	%r14, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	cvtsd2ss	(%rsp), %xmm0
	call	erfcf@PLT
	ucomiss	%xmm0, %xmm0
	jnp	.L47
.L59:
	leaq	.LC4(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %rbx
	call	printf@PLT
	cmpq	%r12, %rbx
	je	.L57
.L16:
	movsd	(%rbx), %xmm6
	movapd	%xmm6, %xmm0
	movsd	%xmm6, (%rsp)
	call	erfc@PLT
	ucomisd	%xmm0, %xmm0
	jp	.L58
	movq	%r15, %rdi
	movl	$1, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	cvtsd2ss	(%rsp), %xmm0
	call	erfcf@PLT
	ucomiss	%xmm0, %xmm0
	jp	.L59
.L47:
	movq	%r13, %rdi
	movl	$1, %eax
	addq	$8, %rbx
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r12, %rbx
	jne	.L16
.L57:
	leaq	.LC6(%rip), %rdi
	leaq	values(%rip), %rbx
	call	puts@PLT
	leaq	.LC8(%rip), %rdi
	xorl	%eax, %eax
	leaq	.LC3(%rip), %r15
	call	printf@PLT
	leaq	.LC2(%rip), %r14
	leaq	.LC5(%rip), %r13
	jmp	.L23
	.p2align 4,,10
	.p2align 3
.L61:
	movq	%r14, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	cvtsd2ss	(%rsp), %xmm0
	call	tgammaf@PLT
	ucomiss	%xmm0, %xmm0
	jnp	.L49
.L62:
	leaq	.LC4(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %rbx
	call	printf@PLT
	cmpq	%r12, %rbx
	je	.L60
.L23:
	movsd	(%rbx), %xmm7
	movapd	%xmm7, %xmm0
	movsd	%xmm7, (%rsp)
	call	tgamma@PLT
	ucomisd	%xmm0, %xmm0
	jp	.L61
	movq	%r15, %rdi
	movl	$1, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	cvtsd2ss	(%rsp), %xmm0
	call	tgammaf@PLT
	ucomiss	%xmm0, %xmm0
	jp	.L62
.L49:
	movq	%r13, %rdi
	movl	$1, %eax
	addq	$8, %rbx
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r12, %rbx
	jne	.L23
.L60:
	leaq	.LC6(%rip), %rdi
	leaq	.LC3(%rip), %r15
	call	puts@PLT
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	leaq	.LC2(%rip), %r14
	call	printf@PLT
	leaq	.LC5(%rip), %r13
	leaq	.LC4(%rip), %rbx
	jmp	.L30
	.p2align 4,,10
	.p2align 3
.L64:
	movq	%r14, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	cvtsd2ss	(%rsp), %xmm0
	call	lgammaf@PLT
	ucomiss	%xmm0, %xmm0
	jnp	.L51
.L65:
	movq	%rbx, %rdi
	xorl	%eax, %eax
	addq	$8, %rbp
	call	printf@PLT
	cmpq	%r12, %rbp
	je	.L63
.L30:
	movsd	0(%rbp), %xmm4
	movapd	%xmm4, %xmm0
	movsd	%xmm4, (%rsp)
	call	lgamma@PLT
	ucomisd	%xmm0, %xmm0
	jp	.L64
	movq	%r15, %rdi
	movl	$1, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	cvtsd2ss	(%rsp), %xmm0
	call	lgammaf@PLT
	ucomiss	%xmm0, %xmm0
	jp	.L65
.L51:
	movq	%r13, %rdi
	movl	$1, %eax
	addq	$8, %rbp
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r12, %rbp
	jne	.L30
.L63:
	leaq	.LC6(%rip), %rdi
	leaq	at.0(%rip), %r14
	call	puts@PLT
	leaq	88(%r14), %r13
	leaq	.LC11(%rip), %r12
	leaq	.LC12(%rip), %rbp
	.p2align 4,,10
	.p2align 3
.L31:
	movq	(%r14), %rbx
	pxor	%xmm1, %xmm1
	addq	$8, %r14
	movq	%rbx, %xmm5
	cvtsd2ss	%xmm5, %xmm1
	movaps	%xmm1, %xmm0
	movss	%xmm1, (%rsp)
	call	y1f@PLT
	movss	(%rsp), %xmm1
	movss	%xmm0, 28(%rsp)
	movaps	%xmm1, %xmm0
	call	j0f@PLT
	movss	%xmm0, 24(%rsp)
	movq	%rbx, %xmm0
	call	y1@PLT
	movsd	%xmm0, 16(%rsp)
	movq	%rbx, %xmm0
	call	y0@PLT
	movsd	%xmm0, 8(%rsp)
	movq	%rbx, %xmm0
	xorpd	.LC10(%rip), %xmm0
	call	j1@PLT
	movsd	%xmm0, (%rsp)
	movq	%rbx, %xmm0
	call	j0@PLT
	movsd	16(%rsp), %xmm3
	movsd	(%rsp), %xmm1
	movq	%r12, %rdi
	movsd	8(%rsp), %xmm2
	movss	28(%rsp), %xmm5
	movl	$6, %eax
	movss	24(%rsp), %xmm4
	cvtss2sd	%xmm5, %xmm5
	cvtss2sd	%xmm4, %xmm4
	call	printf@PLT
	movl	$-15, %edi
	movq	%rbx, %xmm0
	call	yn@PLT
	movl	$2, %edi
	movsd	%xmm0, 16(%rsp)
	movq	%rbx, %xmm0
	call	yn@PLT
	movl	$-20, %edi
	movsd	%xmm0, 8(%rsp)
	movq	%rbx, %xmm0
	call	jn@PLT
	movl	$3, %edi
	movsd	%xmm0, (%rsp)
	movq	%rbx, %xmm0
	call	jn@PLT
	movsd	16(%rsp), %xmm3
	movsd	(%rsp), %xmm1
	movq	%rbp, %rdi
	movsd	8(%rsp), %xmm2
	movl	$4, %eax
	call	printf@PLT
	cmpq	%r13, %r14
	jne	.L31
	pxor	%xmm0, %xmm0
	call	y0@PLT
	pxor	%xmm2, %xmm2
	movl	$3, %eax
	leaq	.LC14(%rip), %rdi
	movapd	%xmm0, %xmm1
	movsd	.LC13(%rip), %xmm0
	call	printf@PLT
	movl	$1, %ecx
	xorl	%eax, %eax
	movl	$1, %edx
	movl	$-1, %esi
	leaq	.LC15(%rip), %rdi
	call	printf@PLT
	addq	$40, %rsp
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
.LFE0:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	at.0, @object
	.size	at.0, 88
at.0:
	.long	0
	.long	1070596096
	.long	0
	.long	1072693248
	.long	0
	.long	1073741824
	.long	0
	.long	1074659328
	.long	0
	.long	1075445760
	.long	0
	.long	1076396032
	.long	0
	.long	1077411840
	.long	0
	.long	1077510144
	.long	0
	.long	1077805056
	.long	0
	.long	1079570432
	.long	0
	.long	1083130880
	.align 32
	.type	values, @object
	.size	values, 216
values:
	.long	0
	.long	0
	.long	0
	.long	-2147483648
	.long	0
	.long	1070596096
	.long	-1717986918
	.long	-1076258407
	.long	0
	.long	1071644672
	.long	0
	.long	1072168960
	.long	0
	.long	1072693248
	.long	-1821066134
	.long	1072694296
	.long	0
	.long	1073217536
	.long	0
	.long	1073741824
	.long	1717986918
	.long	-1073584538
	.long	0
	.long	1074659328
	.long	0
	.long	1075052544
	.long	0
	.long	1075445760
	.long	-1717986918
	.long	1076402585
	.long	0
	.long	1077608448
	.long	0
	.long	1077805056
	.long	0
	.long	1080381440
	.long	1717986918
	.long	1080391270
	.long	0
	.long	-1072300032
	.long	0
	.long	-1069277184
	.long	0
	.long	-1066979328
	.long	210911779
	.long	1002937505
	.long	536870912
	.long	1107468383
	.long	0
	.long	-1073217536
	.long	0
	.long	2146435072
	.long	0
	.long	2146959360
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC10:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC13:
	.long	0
	.long	1072693248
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
