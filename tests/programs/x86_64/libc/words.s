# exit: 4
	.file	"words.c"
	.text
	.p2align 4
	.type	by_number, @function
by_number:
.LFB2:
	.cfi_startproc
	endbr64
	movl	(%rdi), %eax
	subl	(%rsi), %eax
	ret
	.cfi_endproc
.LFE2:
	.size	by_number, .-by_number
	.p2align 4
	.type	by_way, @function
by_way:
.LFB3:
	.cfi_startproc
	endbr64
	movl	(%rdi), %eax
	subl	(%rsi), %eax
	imull	(%rdx), %eax
	ret
	.cfi_endproc
.LFE3:
	.size	by_way, .-by_way
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"never"
	.text
	.p2align 4
	.type	never, @function
never:
.LFB6:
	.cfi_startproc
	endbr64
	leaq	.LC0(%rip), %rdi
	jmp	puts@PLT
	.cfi_endproc
.LFE6:
	.size	never, .-never
	.section	.rodata.str1.1
.LC1:
	.string	"quick"
	.text
	.p2align 4
	.type	bye, @function
bye:
.LFB5:
	.cfi_startproc
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	leaq	.LC1(%rip), %rdi
	call	puts@PLT
	xorl	%edi, %edi
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	jmp	fflush@PLT
	.cfi_endproc
.LFE5:
	.size	bye, .-bye
	.p2align 4
	.type	word, @function
word:
.LFB7:
	.cfi_startproc
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	leal	1(%rdx), %ecx
	xorl	%edx, %edx
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movq	%rdi, %r12
	movq	%rsi, %rdi
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	imull	$1103515245, seed(%rip), %ebx
	addl	$12345, %ebx
	movl	%ebx, %eax
	movl	%ebx, seed(%rip)
	shrl	$16, %eax
	andl	$32767, %eax
	divl	%ecx
	movl	%edx, %r13d
	call	strlen@PLT
	testl	%r13d, %r13d
	je	.L8
	movl	%r13d, %r8d
	movl	%eax, %esi
	movq	%r12, %rcx
	leaq	(%r12,%r8), %rdi
	.p2align 4,,10
	.p2align 3
.L9:
	imull	$1103515245, %ebx, %ebx
	xorl	%edx, %edx
	addq	$1, %rcx
	addl	$12345, %ebx
	movl	%ebx, %eax
	shrl	$16, %eax
	andl	$32767, %eax
	divl	%esi
	movl	%edx, %edx
	movzbl	0(%rbp,%rdx), %eax
	movb	%al, -1(%rcx)
	cmpq	%rdi, %rcx
	jne	.L9
	movl	%ebx, seed(%rip)
	addq	%r8, %r12
.L8:
	movb	$0, (%r12)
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
.LFE7:
	.size	word, .-word
	.p2align 4
	.type	visit, @function
visit:
.LFB4:
	.cfi_startproc
	endbr64
	andl	$-3, %esi
	cmpl	$1, %esi
	jne	.L15
	movq	(%rdi), %rax
	xorl	%edx, %edx
	movl	(%rax), %eax
	cmpl	last(%rip), %eax
	setg	%dl
	addl	$1, seen(%rip)
	andl	%edx, ordered(%rip)
	movl	%eax, last(%rip)
.L15:
	ret
	.cfi_endproc
.LFE4:
	.size	visit, .-visit
	.section	.rodata.str1.1
.LC2:
	.string	"ab*?@(|)+!"
.LC3:
	.string	"ab/.*?[]!-\\"
.LC4:
	.string	""
.LC5:
	.string	"q"
.LC6:
	.string	"x"
.LC7:
	.string	"abc"
.LC8:
	.string	"WORLD"
.LC9:
	.string	"Hello World"
.LC10:
	.string	"%s|%d|%s\n"
.LC11:
	.string	"aAbB1"
.LC12:
	.string	"%u\n"
.LC13:
	.string	"0012a."
.LC14:
	.string	"ab/.Aab"
.LC15:
	.string	"bcdd"
.LC16:
	.string	"@(a|bc)+(d)"
.LC17:
	.string	"src/a/b"
.LC18:
	.string	"src/*"
.LC19:
	.string	"Abc"
.LC20:
	.string	"[[:upper:]]*"
.LC21:
	.string	"file.c"
.LC22:
	.string	"*.[ch]"
.LC23:
	.string	"%d %d %d %d\n"
.LC24:
	.string	"one:two"
.LC25:
	.string	"%d %s\n"
.LC26:
	.string	"a.b.c"
.LC27:
	.string	"%s %s\n"
.LC28:
	.string	"%s "
.LC29:
	.string	"%s|%s|%s\n"
.LC30:
	.string	"%d %s|%d %s\n"
.LC31:
	.string	"%d %d\n"
.LC32:
	.string	"ffffffffffffffff"
.LC33:
	.string	"-9223372036854775808"
.LC34:
	.string	"%lld %llu\n"
.LC35:
	.string	"%d\n"
.LC37:
	.string	"%d "
.LC38:
	.string	"key%d"
.LC39:
	.string	"none"
.LC40:
	.string	"key37"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB8:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	leaq	.LC4(%rip), %rsi
	leaq	.LC5(%rip), %rdi
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movl	$99, %r14d
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	leaq	.LC11(%rip), %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	movl	$400, %r12d
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$152, %rsp
	.cfi_def_cfa_offset 208
	movq	%fs:40, %rax
	movq	%rax, 136(%rsp)
	xorl	%eax, %eax
	call	strcasestr@PLT
	leaq	.LC6(%rip), %rsi
	leaq	.LC7(%rip), %rdi
	movq	%rax, %rbx
	call	strcasestr@PLT
	leaq	.LC8(%rip), %rsi
	leaq	.LC9(%rip), %rdi
	movq	%rax, %rbp
	call	strcasestr@PLT
	xorl	%edx, %edx
	testq	%rbp, %rbp
	movq	%rbx, %rcx
	sete	%dl
	movq	%rax, %rsi
	leaq	.LC10(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%r15d, %r15d
	leaq	48(%rsp), %rbx
	leaq	96(%rsp), %rbp
	.p2align 4,,10
	.p2align 3
.L19:
	movl	$12, %edx
	movq	%r13, %rsi
	movq	%rbx, %rdi
	call	word
	movl	$3, %edx
	movq	%r13, %rsi
	movq	%rbp, %rdi
	call	word
	movq	%rbp, %rsi
	movq	%rbx, %rdi
	call	strcasestr@PLT
	movl	%r15d, %edx
	sall	$5, %edx
	movq	%rax, %rcx
	subl	%r15d, %edx
	subq	%rbx, %rcx
	testq	%rax, %rax
	cmove	%r14d, %ecx
	leal	(%rdx,%rcx), %r15d
	subl	$1, %r12d
	jne	.L19
	movl	%r15d, %esi
	leaq	.LC12(%rip), %rdi
	xorl	%eax, %eax
	movl	$1500, %r13d
	call	printf@PLT
	leaq	.LC13(%rip), %r14
	.p2align 4,,10
	.p2align 3
.L20:
	movl	$7, %edx
	movq	%r14, %rsi
	movq	%rbx, %rdi
	movl	%r15d, %r12d
	call	word
	movl	$7, %edx
	movq	%r14, %rsi
	movq	%rbp, %rdi
	call	word
	movq	%rbp, %rsi
	movq	%rbx, %rdi
	sall	$5, %r12d
	call	strverscmp@PLT
	subl	%r15d, %r12d
	xorl	%edx, %edx
	testl	%eax, %eax
	setg	%dl
	shrl	$31, %eax
	subl	%eax, %edx
	leal	1(%r12,%rdx), %r15d
	subl	$1, %r13d
	jne	.L20
	movl	%r15d, %esi
	leaq	.LC12(%rip), %rdi
	xorl	%eax, %eax
	movl	$4000, %r12d
	call	printf@PLT
	movl	$3435973837, %r14d
	.p2align 4,,10
	.p2align 3
.L22:
	imull	$1103515245, seed(%rip), %eax
	leaq	ways.3(%rip), %rcx
	movq	%rbx, %rdi
	leaq	.LC2(%rip), %rsi
	addl	$12345, %eax
	movl	%eax, seed(%rip)
	shrl	$16, %eax
	andl	$32767, %eax
	movl	%eax, %edx
	imulq	%r14, %rdx
	shrq	$35, %rdx
	leal	(%rdx,%rdx,4), %edx
	addl	%edx, %edx
	subl	%edx, %eax
	movl	$7, %edx
	movl	(%rcx,%rax,4), %r13d
	leaq	.LC3(%rip), %rax
	cmpl	$32, %r13d
	cmovne	%rax, %rsi
	call	word
	movl	$7, %edx
	leaq	.LC14(%rip), %rsi
	movq	%rbp, %rdi
	call	word
	movl	%r13d, %edx
	movq	%rbp, %rsi
	movq	%rbx, %rdi
	call	fnmatch@PLT
	movl	%eax, %edx
	movl	%r15d, %eax
	sall	$5, %eax
	subl	%r15d, %eax
	leal	(%rdx,%rax), %r15d
	subl	$1, %r12d
	jne	.L22
	movl	%r15d, %esi
	leaq	.LC12(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movl	$32, %edx
	leaq	.LC15(%rip), %rsi
	leaq	.LC16(%rip), %rdi
	call	fnmatch@PLT
	movl	$1, %edx
	leaq	.LC17(%rip), %rsi
	leaq	.LC18(%rip), %rdi
	movl	%eax, %r14d
	leaq	paths.2(%rip), %r15
	call	fnmatch@PLT
	xorl	%edx, %edx
	leaq	.LC19(%rip), %rsi
	leaq	.LC20(%rip), %rdi
	movl	%eax, %r13d
	call	fnmatch@PLT
	xorl	%edx, %edx
	leaq	.LC21(%rip), %rsi
	leaq	.LC22(%rip), %rdi
	movl	%eax, %r12d
	call	fnmatch@PLT
	movl	%r14d, %r8d
	movl	%r13d, %ecx
	movl	%r12d, %edx
	movl	%eax, %esi
	leaq	.LC23(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	movq	%rbx, %rdi
	leaq	64(%r15), %r14
	movl	$7, %ecx
	movl	$58, %edx
	movaps	%xmm0, 48(%rsp)
	leaq	.LC24(%rip), %rsi
	movaps	%xmm0, 64(%rsp)
	leaq	.LC28(%rip), %r13
	movq	$0, 80(%rsp)
	call	memccpy@PLT
	movq	%rbx, %rdx
	leaq	.LC25(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	subl	%ebx, %esi
	call	printf@PLT
	leaq	3+.LC26(%rip), %rdx
	leaq	.LC27(%rip), %rdi
	xorl	%eax, %eax
	leaq	-2(%rdx), %rsi
	call	printf@PLT
	.p2align 4,,10
	.p2align 3
.L23:
	movq	(%r15), %r12
	addq	$8, %r15
	movq	%r12, %rdi
	call	basename@PLT
	movq	%r13, %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r12, %rsi
	movq	%rbx, %rdi
	call	strcpy@PLT
	movq	%rbx, %rdi
	call	__xpg_basename@PLT
	movq	%r13, %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r12, %rsi
	movq	%rbx, %rdi
	call	strcpy@PLT
	movq	%rbx, %rdi
	call	dirname@PLT
	movq	%rax, %rdi
	call	puts@PLT
	cmpq	%r14, %r15
	jne	.L23
	movl	$99, %edi
	leaq	.LC31(%rip), %r15
	leaq	numbers.1(%rip), %r14
	call	strsignal@PLT
	movl	$14, %edi
	movq	%rax, %r13
	call	strsignal@PLT
	movl	$11, %edi
	movq	%rax, %r12
	call	strsignal@PLT
	movq	%r13, %rcx
	movq	%r12, %rdx
	leaq	.LC29(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	leaq	2000(%r14), %r13
	call	printf@PLT
	movq	%rbp, %rsi
	movl	$40, %edx
	movl	$13, %edi
	call	__xpg_strerror_r@PLT
	movq	%rbx, %rsi
	movl	$4, %edx
	movl	$13, %edi
	movl	%eax, %r12d
	call	__xpg_strerror_r@PLT
	movq	%rbx, %r8
	movq	%rbp, %rdx
	movl	%r12d, %esi
	movl	%eax, %ecx
	leaq	.LC30(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movl	$40, %edx
	movq	%rbx, %rsi
	movl	$2, %edi
	call	strerror_r@PLT
	leaq	16(%rsp), %rbp
	leaq	by_number(%rip), %r12
	movq	%rax, %rdi
	call	puts@PLT
	movl	$5, %esi
	movl	$-17, %edi
	call	div@PLT
	movl	$5, %esi
	movl	$-17, %edi
	shrq	$32, %rax
	movl	%eax, %ebx
	call	div@PLT
	movl	%ebx, %edx
	movq	%r15, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%esi, %esi
	movl	$16, %edx
	leaq	.LC32(%rip), %rdi
	call	strtoumax@PLT
	xorl	%esi, %esi
	movl	$10, %edx
	leaq	.LC33(%rip), %rdi
	movq	%rax, %rbx
	call	strtoimax@PLT
	movq	%rbx, %rdx
	leaq	.LC34(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	movl	$4, %edx
	movabsq	$9223372036854775807, %rsi
	call	reallocarray@PLT
	xorl	%esi, %esi
	leaq	.LC35(%rip), %rdi
	testq	%rax, %rax
	sete	%sil
	xorl	%eax, %eax
	xorl	%ebx, %ebx
	call	printf@PLT
	movq	$0, 16(%rsp)
	.p2align 4,,10
	.p2align 3
.L24:
	imull	$1103515245, seed(%rip), %eax
	movq	%r14, %rdi
	movq	%rbp, %rsi
	addl	$12345, %eax
	movl	%eax, seed(%rip)
	shrl	$16, %eax
	andl	$32767, %eax
	movl	%eax, %edx
	imulq	$1374389535, %rdx, %rdx
	shrq	$39, %rdx
	imull	$400, %edx, %edx
	subl	%edx, %eax
	movq	%r12, %rdx
	movl	%eax, (%r14)
	call	tsearch@PLT
	cmpq	%r14, (%rax)
	sete	%al
	addq	$4, %r14
	movzbl	%al, %eax
	addl	%eax, %ebx
	cmpq	%r14, %r13
	jne	.L24
	movl	$0, 24(%rsp)
	leaq	24(%rsp), %r13
	.p2align 4,,10
	.p2align 3
.L25:
	movq	%r12, %rdx
	movq	%rbp, %rsi
	movq	%r13, %rdi
	call	tdelete@PLT
	cmpq	$1, %rax
	movl	24(%rsp), %eax
	adcl	$-1, %ebx
	addl	$3, %eax
	movl	%eax, 24(%rsp)
	cmpl	$399, %eax
	jle	.L25
	movq	16(%rsp), %rdi
	leaq	8(%rsp), %r14
	leaq	visit(%rip), %rsi
	call	twalk@PLT
	movq	%r12, %rdx
	movq	%rbp, %rsi
	movq	%r14, %rdi
	movl	$3, 8(%rsp)
	leaq	keys.0(%rip), %rbp
	leaq	.LC38(%rip), %r12
	call	tfind@PLT
	movl	ordered(%rip), %ecx
	xorl	%r8d, %r8d
	movl	%ebx, %esi
	testq	%rax, %rax
	movl	seen(%rip), %edx
	leaq	32(%rsp), %rbx
	leaq	.LC23(%rip), %rdi
	sete	%r8b
	xorl	%eax, %eax
	call	printf@PLT
	movl	$4, %ecx
	movq	%r13, %rdx
	movq	%rbx, %rsi
	movq	.LC36(%rip), %rax
	leaq	by_number(%rip), %r8
	movq	%r14, %rdi
	movq	$2, 24(%rsp)
	movq	$0, 40(%rsp)
	movq	%rax, 32(%rsp)
	movl	$9, 8(%rsp)
	call	lfind@PLT
	xorl	%esi, %esi
	leaq	.LC37(%rip), %rdi
	testq	%rax, %rax
	sete	%sil
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbx, %rsi
	movl	$4, %ecx
	movq	%r13, %rdx
	leaq	by_number(%rip), %r8
	movq	%r14, %rdi
	call	lsearch@PLT
	movl	$4, %ecx
	movq	%rbx, %rsi
	movq	%r13, %rdx
	leaq	by_number(%rip), %r8
	movq	%r14, %rdi
	xorl	%ebx, %ebx
	call	lsearch@PLT
	movl	40(%rsp), %edx
	movl	24(%rsp), %esi
	movq	%r15, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movl	$50, %edi
	call	hcreate@PLT
	.p2align 4,,10
	.p2align 3
.L26:
	movl	%ebx, %edx
	movq	%rbp, %rdi
	movq	%r12, %rsi
	xorl	%eax, %eax
	call	sprintf@PLT
	movq	%rbp, %rdi
	movq	%rbx, %rsi
	movl	$1, %edx
	call	hsearch@PLT
	addq	$1, %rbx
	addq	$8, %rbp
	cmpq	$50, %rbx
	jne	.L26
	xorl	%edx, %edx
	xorl	%esi, %esi
	leaq	.LC39(%rip), %rdi
	call	hsearch@PLT
	xorl	%edx, %edx
	xorl	%esi, %esi
	leaq	.LC40(%rip), %rdi
	movq	%rax, %rbx
	call	hsearch@PLT
	xorl	%edx, %edx
	testq	%rbx, %rbx
	movq	%r15, %rdi
	movl	8(%rax), %esi
	sete	%dl
	xorl	%eax, %eax
	call	printf@PLT
	call	hdestroy@PLT
	movl	$500, %esi
	leaq	12(%rsp), %r8
	leaq	by_way(%rip), %rcx
	movl	$4, %edx
	leaq	numbers.1(%rip), %rdi
	movl	$-1, 12(%rsp)
	call	qsort_r@PLT
	movl	4+numbers.1(%rip), %eax
	xorl	%esi, %esi
	cmpl	%eax, numbers.1(%rip)
	jl	.L27
	movl	1000+numbers.1(%rip), %edx
	cmpl	%edx, %eax
	jl	.L27
	xorl	%esi, %esi
	cmpl	1996+numbers.1(%rip), %edx
	setge	%sil
.L27:
	leaq	.LC35(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	leaq	never(%rip), %rdi
	call	atexit@PLT
	leaq	bye(%rip), %rdi
	call	at_quick_exit@PLT
	movl	$4, %edi
	call	quick_exit@PLT
	.cfi_endproc
.LFE8:
	.size	main, .-main
	.local	keys.0
	.comm	keys.0,400,32
	.local	numbers.1
	.comm	numbers.1,2000,32
	.section	.rodata.str1.1
.LC42:
	.string	"/usr/lib/x.c"
.LC43:
	.string	"/usr/"
.LC44:
	.string	"usr"
.LC45:
	.string	"/"
.LC46:
	.string	"a//b//"
.LC47:
	.string	"."
.LC48:
	.string	"//"
	.section	.data.rel.ro.local,"aw"
	.align 32
	.type	paths.2, @object
	.size	paths.2, 64
paths.2:
	.quad	.LC42
	.quad	.LC43
	.quad	.LC44
	.quad	.LC45
	.quad	.LC46
	.quad	.LC4
	.quad	.LC47
	.quad	.LC48
	.section	.rodata
	.align 32
	.type	ways.3, @object
	.size	ways.3, 40
ways.3:
	.long	0
	.long	1
	.long	2
	.long	4
	.long	5
	.long	8
	.long	16
	.long	7
	.long	32
	.long	32
	.data
	.align 4
	.type	ordered, @object
	.size	ordered, 4
ordered:
	.long	1
	.align 4
	.type	last, @object
	.size	last, 4
last:
	.long	-1
	.local	seen
	.comm	seen,4,4
	.align 4
	.type	seed, @object
	.size	seed, 4
seed:
	.long	7
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC36:
	.long	5
	.long	6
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
