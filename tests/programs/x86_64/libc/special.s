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
.LC10:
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
	subq	$24, %rsp
	.cfi_def_cfa_offset 80
	call	printf@PLT
	pxor	%xmm0, %xmm0
	jmp	.L9
	.p2align 4,,10
	.p2align 3
.L52:
	movq	%r14, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movsd	8(%rsp), %xmm1
	pxor	%xmm0, %xmm0
	cvtsd2ss	%xmm1, %xmm0
	call	erff@PLT
	ucomiss	%xmm0, %xmm0
	jnp	.L43
.L53:
	leaq	.LC4(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %rbx
	call	printf@PLT
	cmpq	%r12, %rbx
	je	.L8
.L54:
	movsd	(%rbx), %xmm0
	call	erf@PLT
.L9:
	ucomisd	%xmm0, %xmm0
	movsd	(%rbx), %xmm1
	movsd	%xmm1, 8(%rsp)
	jp	.L52
	movq	%r15, %rdi
	movl	$1, %eax
	call	printf@PLT
	movsd	8(%rsp), %xmm1
	pxor	%xmm0, %xmm0
	cvtsd2ss	%xmm1, %xmm0
	call	erff@PLT
	ucomiss	%xmm0, %xmm0
	jp	.L53
.L43:
	movq	%r13, %rdi
	movl	$1, %eax
	addq	$8, %rbx
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r12, %rbx
	jne	.L54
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
.L56:
	movq	%r14, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	cvtsd2ss	8(%rsp), %xmm0
	call	erfcf@PLT
	ucomiss	%xmm0, %xmm0
	jnp	.L45
.L57:
	leaq	.LC4(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %rbx
	call	printf@PLT
	cmpq	%r12, %rbx
	je	.L55
.L16:
	movsd	(%rbx), %xmm2
	movapd	%xmm2, %xmm0
	movsd	%xmm2, 8(%rsp)
	call	erfc@PLT
	ucomisd	%xmm0, %xmm0
	jp	.L56
	movq	%r15, %rdi
	movl	$1, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	cvtsd2ss	8(%rsp), %xmm0
	call	erfcf@PLT
	ucomiss	%xmm0, %xmm0
	jp	.L57
.L45:
	movq	%r13, %rdi
	movl	$1, %eax
	addq	$8, %rbx
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r12, %rbx
	jne	.L16
.L55:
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
.L59:
	movq	%r14, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	cvtsd2ss	8(%rsp), %xmm0
	call	tgammaf@PLT
	ucomiss	%xmm0, %xmm0
	jnp	.L47
.L60:
	leaq	.LC4(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %rbx
	call	printf@PLT
	cmpq	%r12, %rbx
	je	.L58
.L23:
	movsd	(%rbx), %xmm3
	movapd	%xmm3, %xmm0
	movsd	%xmm3, 8(%rsp)
	call	tgamma@PLT
	ucomisd	%xmm0, %xmm0
	jp	.L59
	movq	%r15, %rdi
	movl	$1, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	cvtsd2ss	8(%rsp), %xmm0
	call	tgammaf@PLT
	ucomiss	%xmm0, %xmm0
	jp	.L60
.L47:
	movq	%r13, %rdi
	movl	$1, %eax
	addq	$8, %rbx
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r12, %rbx
	jne	.L23
.L58:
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
.L62:
	movq	%r14, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	cvtsd2ss	8(%rsp), %xmm0
	call	lgammaf@PLT
	ucomiss	%xmm0, %xmm0
	jnp	.L49
.L63:
	movq	%rbx, %rdi
	xorl	%eax, %eax
	addq	$8, %rbp
	call	printf@PLT
	cmpq	%r12, %rbp
	je	.L61
.L30:
	movsd	0(%rbp), %xmm4
	movapd	%xmm4, %xmm0
	movsd	%xmm4, 8(%rsp)
	call	lgamma@PLT
	ucomisd	%xmm0, %xmm0
	jp	.L62
	movq	%r15, %rdi
	movl	$1, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	cvtsd2ss	8(%rsp), %xmm0
	call	lgammaf@PLT
	ucomiss	%xmm0, %xmm0
	jp	.L63
.L49:
	movq	%r13, %rdi
	movl	$1, %eax
	addq	$8, %rbp
	cvtss2sd	%xmm0, %xmm0
	call	printf@PLT
	cmpq	%r12, %rbp
	jne	.L30
.L61:
	leaq	.LC6(%rip), %rdi
	call	puts@PLT
	movl	$1, %ecx
	xorl	%eax, %eax
	movl	$1, %edx
	movl	$-1, %esi
	leaq	.LC10(%rip), %rdi
	call	printf@PLT
	addq	$24, %rsp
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
