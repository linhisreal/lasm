# exit: 3
	.file	"stdlib.c"
	.text
	.p2align 4
	.type	by_value, @function
by_value:
.LFB0:
	.cfi_startproc
	endbr64
	movslq	(%rdi), %rax
	movslq	(%rsi), %rcx
	movq	%rax, %rdx
	imulq	$1717986919, %rax, %rax
	sarl	$31, %edx
	sarq	$34, %rax
	subl	%edx, %eax
	movq	%rcx, %rdx
	imulq	$1717986919, %rcx, %rcx
	sarl	$31, %edx
	sarq	$34, %rcx
	subl	%ecx, %edx
	addl	%edx, %eax
	ret
	.cfi_endproc
.LFE0:
	.size	by_value, .-by_value
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"first"
	.text
	.p2align 4
	.type	first, @function
first:
.LFB2:
	.cfi_startproc
	endbr64
	leaq	.LC0(%rip), %rdi
	jmp	puts@PLT
	.cfi_endproc
.LFE2:
	.size	first, .-first
	.section	.rodata.str1.1
.LC1:
	.string	"bye"
	.text
	.p2align 4
	.type	bye, @function
bye:
.LFB1:
	.cfi_startproc
	endbr64
	leaq	.LC1(%rip), %rdi
	jmp	puts@PLT
	.cfi_endproc
.LFE1:
	.size	bye, .-bye
	.section	.rodata.str1.1
.LC2:
	.string	"!!!"
.LC3:
	.string	"%s %d %s %d\n"
.LC4:
	.string	"hEllO"
.LC5:
	.string	"HeLLo"
.LC6:
	.string	"%d %d %d %d %d\n"
.LC7:
	.string	"xyzW"
.LC8:
	.string	"Wor"
.LC9:
	.string	"%s|%s|%s|%s|%d\n"
.LC10:
	.string	"%d %d %d\n"
.LC11:
	.string	" ,!"
.LC12:
	.string	""
.LC13:
	.string	"[%s]"
.LC14:
	.string	"zz"
.LC15:
	.string	"-9223372036854775809"
.LC16:
	.string	"4000000000"
.LC17:
	.string	"777"
.LC18:
	.string	" -0x1fz"
.LC19:
	.string	"%ld %ld %lu %lld %llu\n"
.LC20:
	.string	"42 is it"
.LC21:
	.string	"%s %d\n"
.LC22:
	.string	"%d%c"
.LC23:
	.string	"%d\n"
.LC24:
	.string	"%u\n"
.LC25:
	.string	"copied"
.LC26:
	.string	"%d %s\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB4:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	leaq	.LC2(%rip), %rsi
	movl	$1, %edx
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
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$664, %rsp
	.cfi_def_cfa_offset 720
	leaq	512(%rsp), %rbx
	leaq	576(%rsp), %r12
	movq	%fs:40, %rax
	movq	%rax, 648(%rsp)
	xorl	%eax, %eax
	movq	%rbx, %rdi
	movabsq	$9056056326776136, %rax
	movq	%rax, 512(%rsp)
	movl	$100, %eax
	movl	$1819438935, 519(%rsp)
	movw	%ax, 523(%rsp)
	call	strncat@PLT
	xorl	%edx, %edx
	movq	%rbx, %rdi
	movq	$6513249, 576(%rsp)
	movw	%dx, 584(%rsp)
	call	strlen@PLT
	movq	%r12, %rcx
	movq	%rbx, %rsi
	movsbl	585(%rsp), %r8d
	movl	%eax, %edx
	leaq	.LC3(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	leaq	.LC4(%rip), %rsi
	leaq	.LC5(%rip), %rdi
	call	strcasecmp@PLT
	xorl	%r8d, %r8d
	xorl	%ecx, %ecx
	movl	$1, %edx
	movl	%eax, %r9d
	movl	$1, %esi
	leaq	.LC6(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movl	$113, %esi
	movq	%rbx, %rdi
	call	strchr@PLT
	leaq	.LC7(%rip), %rsi
	movq	%rbx, %rdi
	movq	%rax, %r15
	call	strpbrk@PLT
	leaq	.LC8(%rip), %rsi
	movq	%rbx, %rdi
	movq	%rax, %r14
	call	strstr@PLT
	movl	$111, %esi
	movq	%rbx, %rdi
	movq	%rax, %r13
	call	strrchr@PLT
	movl	$111, %esi
	movq	%rbx, %rdi
	movq	%rax, %rbp
	call	strchr@PLT
	xorl	%r9d, %r9d
	testq	%r15, %r15
	movq	%r14, %r8
	sete	%r9b
	movq	%r13, %rcx
	movq	%rax, %rsi
	movq	%rbp, %rdx
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	leaq	.LC11(%rip), %rbp
	call	printf@PLT
	movl	$20, %edx
	movq	%rbx, %rdi
	movl	$44, %esi
	call	memchr@PLT
	movl	$4, %edx
	movl	$4, %esi
	leaq	.LC10(%rip), %rdi
	movl	%eax, %ecx
	xorl	%eax, %eax
	leaq	.LC13(%rip), %r13
	subl	%ebx, %ecx
	call	printf@PLT
	movq	%rbp, %rsi
	movq	%rbx, %rdi
	call	strtok@PLT
	movq	%rax, %rsi
	testq	%rax, %rax
	je	.L8
	.p2align 4,,10
	.p2align 3
.L6:
	movq	%r13, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbp, %rsi
	xorl	%edi, %edi
	call	strtok@PLT
	movq	%rax, %rsi
	testq	%rax, %rax
	jne	.L6
.L8:
	leaq	.LC12(%rip), %rdi
	movq	%r12, %r14
	movl	$77, %ebp
	movl	$95, %r13d
	call	puts@PLT
	movdqa	.LC27(%rip), %xmm0
	movb	$0, 592(%rsp)
	movaps	%xmm0, 576(%rsp)
	jmp	.L7
.L65:
	andl	$32, %ebp
	movl	%r15d, %edi
	je	.L11
	call	toupper@PLT
	movl	%eax, %ebp
.L12:
	movb	%bpl, (%r14)
	movzbl	1(%r14), %ebp
	addq	$1, %r14
	testb	%bpl, %bpl
	je	.L64
.L7:
	movsbl	%bpl, %r15d
	movl	%r15d, %edi
	call	isalpha@PLT
	testl	%eax, %eax
	jne	.L65
	leal	-48(%r15), %eax
	cmpl	$9, %eax
	jbe	.L33
	movl	%r15d, %edi
	call	ispunct@PLT
	testl	%eax, %eax
	cmovne	%r13d, %ebp
	addq	$1, %r14
	movb	%bpl, -1(%r14)
	movzbl	(%r14), %ebp
	testb	%bpl, %bpl
	jne	.L7
.L64:
	movq	%r12, %rdi
	call	puts@PLT
	movl	$36, %edx
	xorl	%esi, %esi
	leaq	.LC14(%rip), %rdi
	call	strtoull@PLT
	movl	$10, %edx
	xorl	%esi, %esi
	leaq	.LC15(%rip), %rdi
	movq	%rax, %r14
	call	strtoll@PLT
	movl	$10, %edx
	xorl	%esi, %esi
	leaq	.LC16(%rip), %rdi
	movq	%rax, %r13
	call	strtoul@PLT
	movl	$8, %edx
	xorl	%esi, %esi
	leaq	.LC17(%rip), %rdi
	movq	%rax, %r12
	call	strtol@PLT
	leaq	8(%rsp), %rsi
	xorl	%edx, %edx
	leaq	.LC18(%rip), %rdi
	movq	%rax, %rbp
	call	strtol@PLT
	movq	%r12, %rcx
	movq	%r14, %r9
	movq	%r13, %r8
	movq	%rax, %rsi
	movq	%rbp, %rdx
	leaq	.LC19(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	leaq	.LC20(%rip), %rdi
	leaq	272(%rsp), %rbp
	call	atoi@PLT
	movq	8(%rsp), %rsi
	leaq	.LC21(%rip), %rdi
	movq	%rbp, %r12
	movl	%eax, %edx
	xorl	%eax, %eax
	call	printf@PLT
	movl	$7, %edi
	call	srand@PLT
	.p2align 4,,10
	.p2align 3
.L9:
	call	rand@PLT
	addq	$4, %r12
	movslq	%eax, %rdx
	movl	%eax, %ecx
	imulq	$274877907, %rdx, %rdx
	sarl	$31, %ecx
	sarq	$37, %rdx
	subl	%ecx, %edx
	imull	$500, %edx, %edx
	subl	%edx, %eax
	movl	%eax, -4(%r12)
	cmpq	%r12, %rbx
	jne	.L9
	movl	$4, %edx
	movl	$60, %esi
	movq	%rbp, %rdi
	xorl	%r13d, %r13d
	leaq	by_value(%rip), %rcx
	leaq	.LC22(%rip), %r12
	movl	$3435973837, %ebx
	call	qsort@PLT
	.p2align 4,,10
	.p2align 3
.L15:
	movl	%r13d, %eax
	movl	%r13d, %edx
	movl	0(%rbp,%r13,4), %esi
	movq	%r12, %rdi
	imulq	%rbx, %rax
	shrq	$36, %rax
	leal	(%rax,%rax,4), %eax
	sall	$2, %eax
	subl	%eax, %edx
	movl	$10, %eax
	cmpl	$19, %edx
	movl	$32, %edx
	cmove	%eax, %edx
	xorl	%eax, %eax
	addq	$1, %r13
	call	printf@PLT
	cmpq	$60, %r13
	jne	.L15
	movl	404(%rsp), %eax
	movq	%rbp, %rsi
	leaq	4(%rsp), %rdi
	leaq	by_value(%rip), %r8
	movl	$4, %ecx
	movl	$60, %edx
	movl	%eax, 4(%rsp)
	call	bsearch@PLT
	xorl	%esi, %esi
	testq	%rax, %rax
	je	.L16
	movslq	(%rax), %rdx
	xorl	%esi, %esi
	movq	%rdx, %rax
	imulq	$1717986919, %rdx, %rdx
	sarl	$31, %eax
	sarq	$34, %rdx
	subl	%eax, %edx
	movslq	4(%rsp), %rax
	movq	%rax, %rcx
	imulq	$1717986919, %rax, %rax
	sarl	$31, %ecx
	sarq	$34, %rax
	subl	%ecx, %eax
	cmpl	%eax, %edx
	sete	%sil
.L16:
	leaq	.LC23(%rip), %rdi
	xorl	%eax, %eax
	xorl	%ebx, %ebx
	xorl	%ebp, %ebp
	call	printf@PLT
	xorl	%eax, %eax
	leaq	16(%rsp), %rdi
	movl	$16, %ecx
	rep stosq
	movl	$16, %ecx
	leaq	144(%rsp), %rdi
	movabsq	$72340172838076673, %r12
	rep stosq
	.p2align 4,,10
	.p2align 3
.L31:
	call	rand@PLT
	cltd
	shrl	$28, %edx
	leal	(%rax,%rdx), %r13d
	andl	$15, %r13d
	subl	%edx, %r13d
	call	rand@PLT
	imull	$-858993459, %ebx, %edx
	movslq	%r13d, %r13
	movq	16(%rsp,%r13,8), %r15
	rorl	%edx
	cmpl	$429496730, %edx
	sbbl	%ecx, %ecx
	cltd
	andl	$4800, %ecx
	addl	$200, %ecx
	idivl	%ecx
	addl	$1, %edx
	movslq	%edx, %r14
	testq	%r15, %r15
	je	.L66
	call	rand@PLT
	testb	$1, %al
	je	.L22
	movq	144(%rsp,%r13,8), %rsi
	testq	%rsi, %rsi
	je	.L23
	addq	%r15, %rsi
	movq	%r15, %rdx
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L24:
	movl	%eax, %ecx
	addq	$1, %rdx
	sall	$5, %ecx
	subl	%eax, %ecx
	movzbl	-1(%rdx), %eax
	addl	%ecx, %eax
	cmpq	%rsi, %rdx
	jne	.L24
	addl	%eax, %ebp
.L23:
	movq	%r15, %rdi
	call	free@PLT
	movq	$0, 16(%rsp,%r13,8)
.L25:
	addl	$1, %ebx
	cmpl	$600, %ebx
	jne	.L31
	movl	%ebp, %esi
	leaq	.LC24(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	leaq	.LC25(%rip), %rdi
	call	strdup@PLT
	xorl	%esi, %esi
	leaq	.LC26(%rip), %rdi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	printf@PLT
	leaq	bye(%rip), %rdi
	call	atexit@PLT
	leaq	first(%rip), %rdi
	call	atexit@PLT
	movl	$3, %edi
	call	exit@PLT
.L11:
	call	tolower@PLT
	movl	%eax, %ebp
	jmp	.L12
.L33:
	movl	$35, %ebp
	jmp	.L12
	.p2align 4,,10
	.p2align 3
.L22:
	movq	%r14, %rsi
	movq	%r15, %rdi
	call	realloc@PLT
	movq	%rax, 16(%rsp,%r13,8)
	movq	%rax, %r8
	movq	144(%rsp,%r13,8), %rax
	cmpq	%rax, %r14
	cmovbe	%r14, %rax
	leaq	-1(%rax), %rdx
.L21:
	testq	%rax, %rax
	je	.L20
	leaq	1(%r8,%rdx), %rsi
	xorl	%eax, %eax
	movq	%r8, %rdx
	.p2align 4,,10
	.p2align 3
.L26:
	movl	%eax, %ecx
	addq	$1, %rdx
	sall	$5, %ecx
	subl	%eax, %ecx
	movzbl	-1(%rdx), %eax
	addl	%ecx, %eax
	cmpq	%rsi, %rdx
	jne	.L26
	addl	%eax, %ebp
.L20:
	movzbl	%bl, %eax
	imulq	%r12, %rax
	cmpq	$8, %r14
	jnb	.L27
	testb	$4, %r14b
	jne	.L67
	testq	%r14, %r14
	je	.L28
	movb	%al, (%r8)
	testb	$2, %r14b
	jne	.L68
.L28:
	movq	%r14, 144(%rsp,%r13,8)
	jmp	.L25
	.p2align 4,,10
	.p2align 3
.L27:
	leaq	-1(%r14), %rcx
	movq	%r8, %rdi
	movq	%rax, -8(%r8,%r14)
	shrq	$3, %rcx
	rep stosq
	jmp	.L28
	.p2align 4,,10
	.p2align 3
.L66:
	imull	$-1431655765, %ebx, %eax
	cmpl	$1431655765, %eax
	jbe	.L19
	movq	%r14, %rdi
	call	malloc@PLT
	movq	%rax, 16(%rsp,%r13,8)
	movq	%rax, %r8
	jmp	.L20
	.p2align 4,,10
	.p2align 3
.L19:
	movl	$1, %esi
	movq	%r14, %rdi
	call	calloc@PLT
	leaq	-1(%r14), %rdx
	movq	%rax, 16(%rsp,%r13,8)
	movq	%rax, %r8
	movq	%r14, %rax
	jmp	.L21
.L67:
	movl	%eax, (%r8)
	movl	%eax, -4(%r8,%r14)
	jmp	.L28
.L68:
	movw	%ax, -2(%r8,%r14)
	jmp	.L28
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC27:
	.quad	3616707591324330317
	.quad	3343205160504536115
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
