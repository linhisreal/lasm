# exit: 142
	.file	"waits.c"
	.text
	.p2align 4
	.type	ring, @function
ring:
.LFB0:
	.cfi_startproc
	endbr64
	movl	rang(%rip), %edx
	xorl	%eax, %eax
	cmpl	$14, %edi
	sete	%al
	addl	%edx, %eax
	movl	%eax, rang(%rip)
	ret
	.cfi_endproc
.LFE0:
	.size	ring, .-ring
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC2:
	.string	"%d "
.LC3:
	.string	"%d %d %d\n"
.LC4:
	.string	"%d\n"
.LC5:
	.string	"x"
.LC6:
	.string	"%d %d\n"
.LC8:
	.string	"c"
.LC9:
	.string	"%c\n"
.LC11:
	.string	"/dev/urandom"
.LC12:
	.string	"%u %d "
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
	movl	$1, %r13d
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	leaq	.LC4(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	leaq	.LC2(%rip), %rbx
	subq	$856, %rsp
	.cfi_def_cfa_offset 912
	movq	%fs:40, %rax
	movq	%rax, 840(%rsp)
	xorl	%eax, %eax
	leaq	136(%rsp), %rdi
	movb	$0, 15(%rsp)
	leaq	144(%rsp), %r12
	call	pipe@PLT
	xorl	%edx, %edx
	movl	$3, %esi
	movq	%r12, %rdi
	movl	136(%rsp), %eax
	leaq	176(%rsp), %r14
	movl	$1, 148(%rsp)
	leaq	15(%rsp), %r15
	movl	$4, 156(%rsp)
	movl	%eax, 144(%rsp)
	movl	140(%rsp), %eax
	movl	%eax, 152(%rsp)
	movabsq	$2533283380330495, %rax
	movq	%rax, 160(%rsp)
	call	poll@PLT
	movq	%rbx, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movswl	166(%rsp), %ecx
	xorl	%eax, %eax
	movswl	158(%rsp), %edx
	movswl	150(%rsp), %esi
	leaq	.LC3(%rip), %rdi
	call	printf@PLT
	movl	$20, %edx
	movl	$1, %esi
	movq	%r12, %rdi
	call	poll@PLT
	movq	%rbp, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movl	140(%rsp), %edi
	movl	$1, %edx
	leaq	.LC5(%rip), %rsi
	call	write@PLT
	movl	$-1, %edx
	movl	$1, %esi
	movq	%r12, %rdi
	call	poll@PLT
	movq	%rbx, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movswl	150(%rsp), %esi
	movq	%rbp, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%eax, %eax
	movl	$32, %ecx
	movq	%r13, %rdx
	leaq	176(%rsp), %rdi
	movq	%r14, %rsi
	rep stosq
	leaq	432(%rsp), %rdi
	movl	$32, %ecx
	rep stosq
	movl	136(%rsp), %ecx
	testl	%ecx, %ecx
	leal	63(%rcx), %eax
	cmovns	%ecx, %eax
	salq	%cl, %rdx
	movl	140(%rsp), %ecx
	sarl	$6, %eax
	testl	%ecx, %ecx
	leal	1(%rcx), %edi
	cltq
	movq	%rdx, 176(%rsp,%rax,8)
	leal	63(%rcx), %eax
	movq	%r13, %rdx
	cmovns	%ecx, %eax
	salq	%cl, %rdx
	xorl	%r8d, %r8d
	xorl	%ecx, %ecx
	sarl	$6, %eax
	cltq
	movq	%rdx, 432(%rsp,%rax,8)
	leaq	432(%rsp), %rdx
	call	select@PLT
	movq	%rbx, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movl	140(%rsp), %ecx
	movq	%r13, %rax
	xorl	%edx, %edx
	salq	%cl, %rax
	movl	136(%rsp), %ecx
	cmpq	432(%rsp), %rax
	sete	%dl
	xorl	%esi, %esi
	salq	%cl, %r13
	cmpq	176(%rsp), %r13
	leaq	.LC6(%rip), %r13
	sete	%sil
	movq	%r13, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movl	136(%rsp), %edi
	movl	$1, %edx
	movq	%r15, %rsi
	call	read@PLT
	movl	136(%rsp), %eax
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	movdqa	.LC7(%rip), %xmm0
	leaq	16(%rsp), %r8
	movq	%r14, %rsi
	leal	1(%rax), %edi
	movaps	%xmm0, 16(%rsp)
	call	select@PLT
	movq	%rbx, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%esi, %esi
	movq	%rbp, %rdi
	cmpq	$0, 176(%rsp)
	sete	%sil
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	call	fork@PLT
	testl	%eax, %eax
	jne	.L4
	movl	$20000, %edi
	call	usleep@PLT
	movl	140(%rsp), %edi
	movl	$1, %edx
	leaq	.LC8(%rip), %rsi
	call	write@PLT
	xorl	%edi, %edi
	call	_exit@PLT
.L4:
	orl	$-1, %edx
	movq	%r12, %rdi
	movl	$1, %esi
	movl	%eax, %r14d
	movw	$1, 148(%rsp)
	call	poll@PLT
	movq	%rbx, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movl	136(%rsp), %edi
	movl	$1, %edx
	movq	%r15, %rsi
	call	read@PLT
	movsbl	15(%rsp), %esi
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edx, %edx
	xorl	%esi, %esi
	movl	%r14d, %edi
	call	waitpid@PLT
	movl	140(%rsp), %edi
	call	close@PLT
	orl	$-1, %edx
	movq	%r12, %rdi
	movl	$1, %esi
	call	poll@PLT
	movq	%rbx, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movswl	150(%rsp), %esi
	movq	%rbp, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movl	136(%rsp), %edi
	call	close@PLT
	xorl	%edx, %edx
	movq	%r12, %rdi
	movl	$1, %esi
	call	poll@PLT
	movq	%rbx, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movswl	150(%rsp), %esi
	movq	%rbp, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	leaq	ring(%rip), %rsi
	movl	$14, %edi
	call	signal@PLT
	movl	$100, %edi
	call	alarm@PLT
	movq	%rbx, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movl	$50, %edi
	call	alarm@PLT
	movq	%rbx, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	alarm@PLT
	movq	%rbp, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%esi, %esi
	movl	$20000, %edi
	call	ualarm@PLT
	call	pause@PLT
	movq	%rbx, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movl	rang(%rip), %r12d
	call	__errno_location@PLT
	movq	%r13, %rdi
	movl	(%rax), %esi
	movl	%r12d, %edx
	xorl	%eax, %eax
	call	printf@PLT
	leaq	32(%rsp), %rsi
	xorl	%edx, %edx
	xorl	%edi, %edi
	movdqa	.LC10(%rip), %xmm0
	movaps	%xmm0, 32(%rsp)
	movaps	%xmm0, 48(%rsp)
	call	setitimer@PLT
	.p2align 4,,10
	.p2align 3
.L5:
	movl	rang(%rip), %eax
	cmpl	$3, %eax
	jle	.L5
	xorl	%edi, %edi
	leaq	64(%rsp), %rsi
	call	getitimer@PLT
	xorl	%edx, %edx
	cmpq	$0, 80(%rsp)
	je	.L14
.L6:
	movl	72(%rsp), %esi
	xorl	%r12d, %r12d
	movq	%r13, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movl	%r12d, %eax
	leaq	96(%rsp), %rdi
	xorl	%edx, %edx
	movl	$8, %ecx
	leaq	96(%rsp), %rsi
	rep stosl
	xorl	%edi, %edi
	call	setitimer@PLT
	movl	$15000, %edi
	movl	rang(%rip), %r13d
	call	usleep@PLT
	movl	rang(%rip), %eax
	xorl	%esi, %esi
	movq	%rbp, %rdi
	cmpl	%r13d, %eax
	sete	%sil
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%esi, %esi
	movl	$20000, %edi
	call	ualarm@PLT
	orl	$-1, %edx
	xorl	%esi, %esi
	xorl	%edi, %edi
	call	poll@PLT
	movq	%rbx, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	call	__errno_location@PLT
	movq	%rbp, %rdi
	movl	(%rax), %esi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%esi, %esi
	movl	$20000, %edi
	call	ualarm@PLT
	movl	$5000, %edx
	xorl	%esi, %esi
	xorl	%edi, %edi
	call	poll@PLT
	movq	%rbp, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movl	%r12d, %eax
	movl	$16, %ecx
	xorl	%esi, %esi
	leaq	688(%rsp), %rdi
	rep stosl
	leaq	.LC11(%rip), %rdi
	call	open@PLT
	leaq	688(%rsp), %rsi
	movl	$64, %edx
	movl	%eax, %edi
	movl	%eax, %r12d
	call	read@PLT
	movq	%rbx, %rdi
	leaq	752(%rsp), %rbx
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movzbl	688(%rsp), %ecx
	leaq	689(%rsp), %rax
	xorl	%esi, %esi
	.p2align 4,,10
	.p2align 3
.L7:
	xorl	%edx, %edx
	cmpb	%cl, (%rax)
	setne	%dl
	addq	$1, %rax
	orl	%edx, %esi
	cmpq	%rax, %rbx
	jne	.L7
	movq	%rbp, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbx, %rdi
	movl	$80, %esi
	call	gethostname@PLT
	movl	%eax, %ebx
	call	getuid@PLT
	movl	%ebx, %edx
	leaq	.LC12(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movl	%r12d, %edi
	call	isatty@PLT
	movq	%rbp, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%esi, %esi
	movl	$14, %edi
	call	signal@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	xorl	%esi, %esi
	movl	$10000, %edi
	call	ualarm@PLT
.L8:
	jmp	.L8
.L14:
	xorl	%edx, %edx
	cmpq	$5000, 88(%rsp)
	setle	%dl
	jmp	.L6
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.local	rang
	.comm	rang,4,4
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC7:
	.quad	0
	.quad	10000
	.align 16
.LC10:
	.quad	0
	.quad	5000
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
