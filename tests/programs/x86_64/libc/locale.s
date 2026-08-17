	.file	"locale.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%x %x %x %x %d\n"
.LC1:
	.string	"upper"
.LC2:
	.string	"punct"
.LC3:
	.string	"none"
.LC4:
	.string	"%d %llx\n"
	.section	.rodata.str4.4,"aMS",@progbits,4
	.align 4
.LC5:
	.string	"\351"
	.string	""
	.string	""
	.string	"t"
	.string	""
	.string	""
	.string	"\351"
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.align 4
.LC6:
	.string	"\311"
	.string	""
	.string	""
	.string	"T"
	.string	""
	.string	""
	.string	"\311"
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.section	.rodata.str1.1
.LC7:
	.string	"%d"
	.section	.rodata.str4.4
	.align 4
.LC8:
	.string	"a"
	.string	""
	.string	""
	.string	"-N"
	.string	""
	.string	"e"
	.string	""
	.string	""
	.string	"\001\003"
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.section	.rodata.str1.1
.LC9:
	.string	" %d\n"
	.text
	.p2align 4
	.type	classes, @function
classes:
.LFB0:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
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
	leaq	picked(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$40, %rsp
	.cfi_def_cfa_offset 96
	.p2align 4,,10
	.p2align 3
.L2:
	movl	0(%rbp), %r12d
	movl	%r12d, %edi
	call	iswalpha@PLT
	movl	%r12d, %edi
	movl	%eax, 28(%rsp)
	call	iswupper@PLT
	movl	%r12d, %edi
	movl	%eax, 24(%rsp)
	call	iswlower@PLT
	movl	%r12d, %edi
	movl	%eax, 20(%rsp)
	call	iswalnum@PLT
	movl	%r12d, %edi
	movl	%eax, 16(%rsp)
	call	iswdigit@PLT
	movl	%r12d, %edi
	movl	%eax, 12(%rsp)
	call	iswspace@PLT
	movl	%r12d, %edi
	movl	%eax, 8(%rsp)
	call	iswblank@PLT
	movl	%r12d, %edi
	movl	%eax, 4(%rsp)
	call	iswcntrl@PLT
	movl	%r12d, %edi
	movl	%eax, %ebx
	call	iswgraph@PLT
	movl	%r12d, %edi
	movl	%eax, %r15d
	call	iswprint@PLT
	movl	%r12d, %edi
	movl	%eax, %r14d
	call	iswpunct@PLT
	movl	%r12d, %edi
	movl	%eax, %r13d
	call	iswxdigit@PLT
	movl	20(%rsp), %r11d
	xorl	%edi, %edi
	movl	12(%rsp), %esi
	movl	24(%rsp), %r10d
	movl	28(%rsp), %r9d
	testl	%r11d, %r11d
	movl	16(%rsp), %r8d
	movl	8(%rsp), %ecx
	setne	%dil
	movl	4(%rsp), %edx
	sall	$2, %edi
	testl	%r10d, %r10d
	setne	%r10b
	movzbl	%r10b, %r10d
	addl	%r10d, %r10d
	orl	%r10d, %edi
	testl	%r9d, %r9d
	setne	%r9b
	movzbl	%r9b, %r9d
	orl	%r9d, %edi
	testl	%r8d, %r8d
	setne	%r8b
	movzbl	%r8b, %r8d
	sall	$3, %r8d
	orl	%r8d, %edi
	testl	%esi, %esi
	setne	%sil
	movzbl	%sil, %esi
	sall	$4, %esi
	orl	%edi, %esi
	testl	%ecx, %ecx
	movl	%r12d, %edi
	setne	%cl
	movzbl	%cl, %ecx
	sall	$5, %ecx
	orl	%esi, %ecx
	testl	%edx, %edx
	setne	%dl
	movzbl	%dl, %edx
	sall	$6, %edx
	orl	%ecx, %edx
	xorl	%ecx, %ecx
	testl	%ebx, %ebx
	setne	%cl
	movl	%edx, %ebx
	xorl	%edx, %edx
	sall	$7, %ecx
	orl	%ecx, %ebx
	testl	%r15d, %r15d
	setne	%dl
	sall	$8, %edx
	orl	%edx, %ebx
	xorl	%edx, %edx
	testl	%r14d, %r14d
	setne	%dl
	sall	$9, %edx
	orl	%edx, %ebx
	xorl	%edx, %edx
	testl	%r13d, %r13d
	setne	%dl
	sall	$10, %edx
	orl	%edx, %ebx
	testl	%eax, %eax
	setne	%al
	addq	$4, %rbp
	movzbl	%al, %eax
	sall	$11, %eax
	orl	%eax, %ebx
	call	wcwidth@PLT
	movl	%r12d, %edi
	movl	%eax, %r14d
	call	towlower@PLT
	movl	%r12d, %edi
	movl	%eax, %r13d
	call	towupper@PLT
	movl	%r14d, %r9d
	movl	%r13d, %r8d
	movl	%ebx, %edx
	movl	%eax, %ecx
	movl	%r12d, %esi
	leaq	.LC0(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	leaq	200+picked(%rip), %rax
	cmpq	%rax, %rbp
	jne	.L2
	xorl	%ebx, %ebx
	xorl	%r13d, %r13d
	leaq	.LC1(%rip), %r12
	leaq	.LC2(%rip), %rbp
	.p2align 4,,10
	.p2align 3
.L4:
	movq	%r12, %rdi
	movq	%r13, %r15
	call	wctype@PLT
	salq	$5, %r15
	movl	%ebx, %edi
	movq	%rax, %rsi
	subq	%r13, %r15
	call	iswctype@PLT
	leaq	3(%r15), %r14
	movq	%rbp, %rdi
	testl	%eax, %eax
	cmove	%r15, %r14
	call	wctype@PLT
	movl	%ebx, %edi
	movq	%rax, %rsi
	call	iswctype@PLT
	movl	%ebx, %edi
	movl	%eax, %r13d
	call	towupper@PLT
	testl	%r13d, %r13d
	setne	%r13b
	movl	%eax, %eax
	addl	$1, %ebx
	movzbl	%r13b, %r13d
	addq	%r14, %rax
	addq	%rax, %r13
	cmpl	$592, %ebx
	jne	.L4
	leaq	.LC3(%rip), %rdi
	call	wctype@PLT
	movl	$97, %edi
	movq	%rax, %rsi
	call	iswctype@PLT
	movq	%r13, %rdx
	leaq	.LC4(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	leaq	.LC5(%rip), %rsi
	leaq	.LC6(%rip), %rdi
	call	wcscasecmp@PLT
	xorl	%esi, %esi
	leaq	.LC7(%rip), %rdi
	testl	%eax, %eax
	sete	%sil
	xorl	%eax, %eax
	call	printf@PLT
	movl	$9, %esi
	leaq	.LC8(%rip), %rdi
	call	wcswidth@PLT
	addq	$40, %rsp
	.cfi_def_cfa_offset 56
	leaq	.LC9(%rip), %rdi
	popq	%rbx
	.cfi_def_cfa_offset 48
	movl	%eax, %esi
	popq	%rbp
	.cfi_def_cfa_offset 40
	xorl	%eax, %eax
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	jmp	printf@PLT
	.cfi_endproc
.LFE0:
	.size	classes, .-classes
	.section	.rodata.str1.1
.LC10:
	.string	"set"
.LC11:
	.string	"not"
.LC12:
	.string	"one"
.LC13:
	.string	"LASM_A"
.LC14:
	.string	" %s"
.LC15:
	.string	"two"
.LC16:
	.string	" %d"
.LC17:
	.string	"three"
.LC18:
	.string	" %s\n"
.LC19:
	.string	""
.LC20:
	.string	"a=b"
.LC21:
	.string	"LASM"
.LC22:
	.string	"OWN"
.LC23:
	.string	"%s"
.LC24:
	.string	"xx_XX"
.LC25:
	.string	"C.UTF-8"
.LC26:
	.string	"C.utf8"
.LC27:
	.string	"C"
.LC28:
	.string	"LC_ALL"
.LC29:
	.string	"LANG"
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
	xorl	%edx, %edx
	leaq	.LC12(%rip), %rsi
	leaq	.LC7(%rip), %r15
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	leaq	.LC14(%rip), %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	leaq	.LC19(%rip), %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	leaq	.LC16(%rip), %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	leaq	.LC18(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	leaq	.LC13(%rip), %rbx
	movq	%rbx, %rdi
	subq	$8, %rsp
	.cfi_def_cfa_offset 64
	call	setenv@PLT
	movq	%r15, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbx, %rdi
	call	getenv@PLT
	movq	%r14, %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edx, %edx
	movq	%rbx, %rdi
	leaq	.LC15(%rip), %rsi
	call	setenv@PLT
	movq	%r12, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbx, %rdi
	call	getenv@PLT
	movq	%r14, %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movl	$1, %edx
	movq	%rbx, %rdi
	leaq	.LC17(%rip), %rsi
	call	setenv@PLT
	movq	%r12, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbx, %rdi
	call	getenv@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movl	$1, %edx
	movq	%r13, %rsi
	leaq	.LC20(%rip), %rdi
	call	setenv@PLT
	movq	%r15, %rdi
	leaq	.LC22(%rip), %r15
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	leaq	.LC21(%rip), %rdi
	call	getenv@PLT
	xorl	%esi, %esi
	movq	%r12, %rdi
	testq	%rax, %rax
	sete	%sil
	xorl	%eax, %eax
	call	printf@PLT
	leaq	own.0(%rip), %rdi
	call	putenv@PLT
	movq	%r15, %rdi
	movb	$70, 4+own.0(%rip)
	call	getenv@PLT
	movq	%r14, %rdi
	leaq	.LC27(%rip), %r14
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbx, %rdi
	call	unsetenv@PLT
	movq	%r12, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbx, %rdi
	leaq	.LC23(%rip), %rbx
	call	getenv@PLT
	xorl	%esi, %esi
	movq	%r12, %rdi
	leaq	.LC25(%rip), %r12
	testq	%rax, %rax
	sete	%sil
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r15, %rdi
	call	getenv@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%esi, %esi
	movl	$6, %edi
	call	setlocale@PLT
	movq	%rbx, %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	leaq	.LC24(%rip), %rsi
	movl	$6, %edi
	call	setlocale@PLT
	xorl	%esi, %esi
	leaq	.LC9(%rip), %rdi
	testq	%rax, %rax
	sete	%sil
	xorl	%eax, %eax
	call	printf@PLT
	call	classes
	movq	%r12, %rsi
	xorl	%edi, %edi
	call	setlocale@PLT
	movq	%rbx, %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%esi, %esi
	movl	$6, %edi
	call	setlocale@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	call	classes
	leaq	.LC26(%rip), %rsi
	movl	$6, %edi
	call	setlocale@PLT
	leaq	.LC11(%rip), %rsi
	movq	%rbx, %rdi
	testq	%rax, %rax
	leaq	.LC10(%rip), %rax
	cmovne	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r14, %rsi
	movl	$1, %edi
	call	setlocale@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r14, %rsi
	leaq	.LC28(%rip), %r14
	movl	$1, %edx
	movq	%r14, %rdi
	call	setenv@PLT
	movq	%r13, %rsi
	movl	$6, %edi
	call	setlocale@PLT
	movq	%rbx, %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r14, %rdi
	call	unsetenv@PLT
	movl	$1, %edx
	movq	%r12, %rsi
	leaq	.LC29(%rip), %rdi
	call	setenv@PLT
	movq	%r13, %rsi
	movl	$6, %edi
	call	setlocale@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	addq	$8, %rsp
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
.LFE2:
	.size	main, .-main
	.data
	.align 8
	.type	own.0, @object
	.size	own.0, 10
own.0:
	.string	"OWN=first"
	.section	.rodata
	.align 32
	.type	picked, @object
	.size	picked, 200
picked:
	.long	0
	.long	9
	.long	32
	.long	48
	.long	65
	.long	122
	.long	126
	.long	127
	.long	133
	.long	160
	.long	170
	.long	201
	.long	223
	.long	233
	.long	255
	.long	304
	.long	305
	.long	376
	.long	452
	.long	453
	.long	454
	.long	768
	.long	913
	.long	962
	.long	969
	.long	1046
	.long	1078
	.long	1488
	.long	1632
	.long	4256
	.long	7838
	.long	8199
	.long	8201
	.long	8232
	.long	8364
	.long	8544
	.long	11264
	.long	12288
	.long	20013
	.long	42570
	.long	44032
	.long	57344
	.long	65534
	.long	66560
	.long	66600
	.long	119808
	.long	125251
	.long	128512
	.long	131072
	.long	1114112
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
