# exit: 3
	.file	"streams_c.c"
	.text
	.p2align 4
	.type	give, @function
give:
.LFB0:
	.cfi_startproc
	endbr64
	testq	%rdx, %rdx
	je	.L6
	movl	left(%rip), %ecx
	xorl	%r8d, %r8d
	xorl	%eax, %eax
	jmp	.L3
	.p2align 4,,10
	.p2align 3
.L4:
	movzbl	(%rdi), %r8d
	subl	$1, %ecx
	addl	%ecx, %r8d
	movb	%r8b, (%rsi,%rax)
	addq	$1, %rax
	movl	$1, %r8d
	cmpq	%rax, %rdx
	je	.L12
.L3:
	testl	%ecx, %ecx
	jne	.L4
	testb	%r8b, %r8b
	je	.L1
	movl	$0, left(%rip)
	ret
.L6:
	xorl	%eax, %eax
.L1:
	ret
	.p2align 4,,10
	.p2align 3
.L12:
	movl	%ecx, left(%rip)
	movq	%rdx, %rax
	ret
	.cfi_endproc
.LFE0:
	.size	give, .-give
	.p2align 4
	.type	take, @function
take:
.LFB1:
	.cfi_startproc
	endbr64
	movq	%rdx, %rax
	testq	%rdx, %rdx
	je	.L14
	leaq	(%rsi,%rdx), %r8
	.p2align 4,,10
	.p2align 3
.L15:
	xorl	%ecx, %ecx
	cmpb	$120, (%rsi)
	sete	%cl
	addq	$1, %rsi
	addl	$1, (%rdi,%rcx,4)
	cmpq	%r8, %rsi
	jne	.L15
.L14:
	ret
	.cfi_endproc
.LFE1:
	.size	take, .-take
	.p2align 4
	.type	end, @function
end:
.LFB2:
	.cfi_startproc
	endbr64
	addl	$1, closed(%rip)
	xorl	%eax, %eax
	ret
	.cfi_endproc
.LFE2:
	.size	end, .-end
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"first line\nsecond\n"
.LC1:
	.string	"/tmp/lasm-streams"
.LC2:
	.string	"w+"
.LC3:
	.string	"/tmp/lasm-streams/a"
.LC4:
	.string	"%d %d\n"
.LC5:
	.string	"hird"
.LC6:
	.string	":4\n"
.LC7:
	.string	"%ld\n"
.LC8:
	.string	"%c%c %d\n"
.LC9:
	.string	"%ld "
.LC10:
	.string	"%s"
.LC11:
	.string	"%d "
.LC12:
	.string	"%d %d %d %d\n"
.LC13:
	.string	"%d\n"
.LC14:
	.string	"%c %d\n"
.LC15:
	.string	"r"
.LC16:
	.string	"w"
.LC17:
	.string	"/tmp/lasm-streams/b"
.LC18:
	.string	"other"
.LC19:
	.string	"%d-%s"
.LC20:
	.string	"%d-%99s"
.LC21:
	.string	"%d %s\n"
.LC22:
	.string	"/tmp/lasm-streams/none/x"
.LC23:
	.string	"%d %s"
.LC24:
	.string	"%d %s "
.LC25:
	.string	"[%s] %d %ld\n"
.LC26:
	.string	"%05d"
.LC27:
	.string	"%s %ld\n"
.LC28:
	.string	"a+"
.LC29:
	.string	"+more"
.LC30:
	.string	"%s %s\n"
.LC31:
	.string	"%d,"
.LC32:
	.string	"%d %.12s %s\n"
.LC33:
	.string	"AB"
.LC34:
	.string	"%d %.6s\n"
	.section	.rodata.str4.4,"aMS",@progbits,4
	.align 4
.LC35:
	.string	"w"
	.string	""
	.string	""
	.string	"i"
	.string	""
	.string	""
	.string	"d"
	.string	""
	.string	""
	.string	"e"
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.align 4
.LC36:
	.string	"%"
	.string	""
	.string	""
	.string	"d"
	.string	""
	.string	""
	.string	" "
	.string	""
	.string	""
	.string	"%"
	.string	""
	.string	""
	.string	"l"
	.string	""
	.string	""
	.string	"s"
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.section	.rodata.str1.1
.LC37:
	.string	"%d %ls\n"
.LC38:
	.string	"%s "
.LC39:
	.string	"xaxbx"
.LC40:
	.string	"%d %d %d\n"
.LC41:
	.string	"into the file"
.LC42:
	.string	" and more"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB3:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movl	$511, %esi
	leaq	.LC1(%rip), %rdi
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
	leaq	.LC4(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	leaq	.LC0(%rip), %rbx
	subq	$296, %rsp
	.cfi_def_cfa_offset 352
	movq	%fs:40, %rax
	movq	%rax, 280(%rsp)
	xorl	%eax, %eax
	movq	$0, 24(%rsp)
	movq	$0, 32(%rsp)
	call	mkdir@PLT
	leaq	.LC2(%rip), %rsi
	leaq	.LC3(%rip), %rdi
	call	fopen@PLT
	movq	%rax, %r13
	movq	%rax, %rdi
	call	flockfile@PLT
	movq	%r13, %rdi
	call	ftrylockfile@PLT
	xorl	%esi, %esi
	testq	%r13, %r13
	movq	%rbp, %rdi
	movl	%eax, %edx
	setne	%sil
	xorl	%eax, %eax
	call	printf@PLT
	movl	$102, %eax
	jmp	.L24
	.p2align 4,,10
	.p2align 3
.L22:
	leaq	1(%rdx), %rcx
	addq	$1, %rbx
	movq	%rcx, 40(%r13)
	movb	%al, (%rdx)
	movzbl	(%rbx), %eax
	testb	%al, %al
	je	.L40
.L24:
	movq	40(%r13), %rdx
	cmpq	48(%r13), %rdx
	jb	.L22
	movzbl	%al, %esi
	movq	%r13, %rdi
	addq	$1, %rbx
	call	__overflow@PLT
	movzbl	(%rbx), %eax
	testb	%al, %al
	jne	.L24
.L40:
	movq	%r13, %rsi
	movl	$116, %edi
	call	putc_unlocked@PLT
	movq	%r13, %rcx
	movl	$4, %edx
	movl	$1, %esi
	leaq	.LC5(%rip), %rdi
	call	fwrite_unlocked@PLT
	movq	%r13, %rcx
	movl	$3, %edx
	movl	$1, %esi
	leaq	.LC6(%rip), %rdi
	call	fwrite_unlocked@PLT
	movq	%r13, %rdi
	call	funlockfile@PLT
	movq	%r13, %rdi
	call	ftell@PLT
	leaq	.LC7(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edx, %edx
	xorl	%esi, %esi
	movq	%r13, %rdi
	call	fseek@PLT
	movq	%r13, %rdi
	call	getc_unlocked@PLT
	movl	0(%r13), %ebx
	movl	%eax, %r12d
	movq	8(%r13), %rax
	shrl	$4, %ebx
	andl	$1, %ebx
	cmpq	16(%r13), %rax
	jnb	.L41
	leaq	1(%rax), %rdx
	movq	%rdx, 8(%r13)
	movzbl	(%rax), %edx
.L26:
	movl	%ebx, %ecx
	movl	%r12d, %esi
	leaq	32(%rsp), %r15
	xorl	%eax, %eax
	leaq	24(%rsp), %r12
	leaq	.LC8(%rip), %rdi
	call	printf@PLT
	movq	%r13, %rcx
	movl	$10, %edx
	movq	%r15, %rsi
	movq	%r12, %rdi
	leaq	.LC9(%rip), %rbx
	call	__getdelim@PLT
	movq	%rbx, %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movq	24(%rsp), %rsi
	leaq	.LC10(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r13, %rcx
	movl	$58, %edx
	movq	%r15, %rsi
	movq	%r12, %rdi
	leaq	176(%rsp), %r12
	leaq	.LC11(%rip), %r15
	call	__getdelim@PLT
	movq	%rbx, %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movq	24(%rsp), %rdi
	call	puts@PLT
	movq	%r13, %rcx
	movl	$50, %edx
	movq	%r12, %rdi
	movl	$1, %esi
	call	fread_unlocked@PLT
	movq	%r15, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	8(%r13), %rax
	cmpq	16(%r13), %rax
	jnb	.L42
	leaq	1(%rax), %rdx
	movq	%rdx, 8(%r13)
	movzbl	(%rax), %ebx
.L28:
	movq	%r13, %rdi
	call	ferror_unlocked@PLT
	movl	0(%r13), %edx
	movq	%r13, %rdi
	movl	%eax, 8(%rsp)
	shrl	$4, %edx
	andl	$1, %edx
	movl	%edx, %r14d
	call	feof_unlocked@PLT
	movl	8(%rsp), %ecx
	xorl	%esi, %esi
	movl	%ebx, %r8d
	testl	%eax, %eax
	movl	%r14d, %edx
	leaq	.LC12(%rip), %rdi
	setne	%sil
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r13, %rdi
	call	clearerr_unlocked@PLT
	movl	0(%r13), %esi
	movq	%rbp, %rdi
	xorl	%eax, %eax
	movl	%esi, %edx
	shrl	$4, %esi
	shrl	$5, %edx
	andl	$1, %esi
	andl	$1, %edx
	call	printf@PLT
	movq	%r13, %rsi
	movl	$122, %edi
	call	ungetc@PLT
	leaq	.LC13(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r13, %rdi
	call	fileno_unlocked@PLT
	movq	%r13, %rdi
	movl	%eax, %ebx
	call	fileno@PLT
	cmpl	%eax, %ebx
	movq	8(%r13), %rax
	sete	%bl
	movzbl	%bl, %ebx
	cmpq	16(%r13), %rax
	jnb	.L43
	leaq	1(%rax), %rdx
	movq	%rdx, 8(%r13)
	movzbl	(%rax), %esi
.L30:
	movl	%ebx, %edx
	leaq	.LC14(%rip), %rdi
	leaq	20(%rsp), %r14
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r13, %rdi
	leaq	.LC15(%rip), %r13
	call	fclose@PLT
	movq	%r13, %rsi
	leaq	.LC3(%rip), %rdi
	call	fopen@PLT
	movl	$120, %edi
	movq	%rax, %rsi
	movq	%rax, %rbx
	call	fputc@PLT
	movq	%r15, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbx, %rdi
	call	ferror@PLT
	movl	(%rbx), %esi
	xorl	%edx, %edx
	movq	%rbp, %rdi
	testl	%eax, %eax
	leaq	144(%rsp), %rbp
	setne	%dl
	shrl	$5, %esi
	xorl	%eax, %eax
	andl	$1, %esi
	call	printf@PLT
	movq	%rbx, %rdx
	leaq	.LC16(%rip), %rsi
	leaq	.LC17(%rip), %rdi
	call	freopen@PLT
	leaq	.LC18(%rip), %rcx
	movl	$12, %edx
	leaq	.LC19(%rip), %rsi
	movq	%rax, %rbx
	movq	%rax, %rdi
	xorl	%eax, %eax
	call	fprintf@PLT
	movq	%rbx, %rdx
	movq	%r13, %rsi
	leaq	.LC17(%rip), %rdi
	call	freopen@PLT
	movq	%r12, %rcx
	movq	%r14, %rdx
	leaq	.LC20(%rip), %rsi
	movq	%rax, %rbx
	movq	%rax, %rdi
	xorl	%eax, %eax
	movl	$0, 20(%rsp)
	call	fscanf@PLT
	movq	%r15, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movl	20(%rsp), %esi
	movq	%r12, %rdx
	xorl	%eax, %eax
	leaq	.LC21(%rip), %rdi
	call	printf@PLT
	movq	%rbx, %rdx
	movq	%r13, %rsi
	leaq	.LC22(%rip), %rdi
	call	freopen@PLT
	xorl	%esi, %esi
	leaq	.LC13(%rip), %rdi
	testq	%rax, %rax
	sete	%sil
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbp, %rdi
	movq	%r13, %rdx
	movl	$13, %esi
	movdqa	.LC43(%rip), %xmm0
	movl	$0, 160(%rsp)
	movaps	%xmm0, 144(%rsp)
	call	fmemopen@PLT
	movq	%r12, %rcx
	movq	%r14, %rdx
	leaq	.LC23(%rip), %rsi
	movq	%rax, %rbx
	movq	%rax, %rdi
	xorl	%eax, %eax
	call	fscanf@PLT
	movq	%r15, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movl	20(%rsp), %esi
	movq	%r12, %rdx
	xorl	%eax, %eax
	leaq	.LC24(%rip), %rdi
	call	printf@PLT
	movq	%rbx, %rdx
	movl	$100, %esi
	movq	%r12, %rdi
	call	fgets@PLT
	movq	%rbx, %rdi
	call	ftell@PLT
	movq	%rbx, %rdi
	movq	%rax, %r14
	call	fgetc@PLT
	movq	%r14, %rcx
	movq	%r12, %rsi
	leaq	.LC25(%rip), %rdi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbx, %rdi
	call	fclose@PLT
	movq	%rbp, %rdi
	movl	$20, %esi
	leaq	.LC16(%rip), %rdx
	call	fmemopen@PLT
	xorl	%ecx, %ecx
	xorl	%esi, %esi
	movl	$2, %edx
	movq	%rax, %rbx
	movq	%rax, %rdi
	call	setvbuf@PLT
	movl	$42, %edx
	movq	%rbx, %rdi
	xorl	%eax, %eax
	leaq	.LC26(%rip), %rsi
	call	fprintf@PLT
	movq	%rbx, %rdi
	call	fflush@PLT
	movq	%rbx, %rdi
	call	ftell@PLT
	movq	%rbp, %rsi
	leaq	.LC27(%rip), %rdi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbx, %rdi
	call	fclose@PLT
	movq	%rbp, %rdi
	movl	$20, %esi
	leaq	.LC28(%rip), %rdx
	call	fmemopen@PLT
	movl	$5, %edx
	movl	$1, %esi
	leaq	.LC29(%rip), %rdi
	movq	%rax, %rcx
	movq	%rax, %rbx
	call	fwrite@PLT
	xorl	%edx, %edx
	movq	%rbx, %rdi
	movl	$1, %esi
	call	fseek@PLT
	movq	%rbx, %rdx
	movl	$100, %esi
	movq	%r12, %rdi
	call	fgets@PLT
	movq	%rbx, %rdi
	call	fclose@PLT
	movq	%rbp, %rsi
	xorl	%eax, %eax
	movq	%r12, %rdx
	leaq	.LC30(%rip), %rdi
	xorl	%r14d, %r14d
	leaq	.LC31(%rip), %rbp
	call	printf@PLT
	leaq	48(%rsp), %rax
	leaq	40(%rsp), %rdi
	movq	$0, 40(%rsp)
	movq	%rax, %rsi
	movq	%rax, 8(%rsp)
	movq	$0, 48(%rsp)
	call	open_memstream@PLT
	movq	%rax, %rbx
	.p2align 4,,10
	.p2align 3
.L31:
	movl	%r14d, %edx
	movq	%rbp, %rsi
	movq	%rbx, %rdi
	xorl	%eax, %eax
	call	fprintf@PLT
	addl	$1, %r14d
	cmpl	$100, %r14d
	jne	.L31
	movq	%rbx, %rdi
	call	fflush@PLT
	movq	40(%rsp), %rdx
	movq	48(%rsp), %rsi
	xorl	%eax, %eax
	leaq	.LC32(%rip), %rdi
	leaq	-6(%rdx,%rsi), %rcx
	call	printf@PLT
	xorl	%edx, %edx
	xorl	%esi, %esi
	movq	%rbx, %rdi
	call	fseek@PLT
	movq	%rbx, %rcx
	movl	$2, %edx
	movl	$1, %esi
	leaq	.LC33(%rip), %rdi
	call	fwrite@PLT
	movq	%rbx, %rdi
	call	fclose@PLT
	movq	40(%rsp), %rdx
	movl	48(%rsp), %esi
	xorl	%eax, %eax
	leaq	.LC34(%rip), %rdi
	call	printf@PLT
	movq	40(%rsp), %rdi
	call	free@PLT
	movq	8(%rsp), %rsi
	leaq	56(%rsp), %rdi
	movq	$0, 56(%rsp)
	call	open_wmemstream@PLT
	leaq	.LC35(%rip), %rcx
	movl	$7, %edx
	leaq	.LC36(%rip), %rsi
	movq	%rax, %rbx
	movq	%rax, %rdi
	xorl	%eax, %eax
	call	fwprintf@PLT
	movq	%rbx, %rdi
	call	fclose@PLT
	movq	56(%rsp), %rdx
	movl	48(%rsp), %esi
	xorl	%eax, %eax
	leaq	.LC37(%rip), %rdi
	call	printf@PLT
	movq	56(%rsp), %rdi
	call	free@PLT
	pxor	%xmm0, %xmm0
	movb	$97, 19(%rsp)
	movq	%r13, %rsi
	leaq	give(%rip), %rax
	movups	%xmm0, 72(%rsp)
	leaq	19(%rsp), %rdi
	subq	$32, %rsp
	.cfi_def_cfa_offset 384
	movq	$0, 168(%rsp)
	movq	$0, 120(%rsp)
	movq	%rax, 96(%rsp)
	movdqa	96(%rsp), %xmm1
	movdqa	112(%rsp), %xmm2
	movups	%xmm1, (%rsp)
	movups	%xmm2, 16(%rsp)
	call	fopencookie@PLT
	addq	$32, %rsp
	.cfi_def_cfa_offset 352
	movl	$100, %esi
	movq	%r12, %rdi
	movq	%rax, %rdx
	movq	%rax, %rbx
	call	fgets@PLT
	leaq	.LC38(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbx, %rdi
	call	feof@PLT
	xorl	%esi, %esi
	leaq	.LC13(%rip), %rdi
	testl	%eax, %eax
	setne	%sil
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbx, %rdi
	call	fclose@PLT
	leaq	take(%rip), %rax
	leaq	136(%rsp), %rdi
	movq	$0, 96(%rsp)
	movq	%rax, 104(%rsp)
	leaq	end(%rip), %rax
	leaq	.LC16(%rip), %rsi
	movq	$0, 112(%rsp)
	movq	%rax, 120(%rsp)
	subq	$32, %rsp
	.cfi_def_cfa_offset 384
	movdqa	128(%rsp), %xmm3
	movdqa	144(%rsp), %xmm4
	movups	%xmm3, (%rsp)
	movups	%xmm4, 16(%rsp)
	call	fopencookie@PLT
	addq	$32, %rsp
	.cfi_def_cfa_offset 352
	movl	$5, %edx
	movl	$1, %esi
	movq	%rax, %rcx
	movq	%rax, %rbx
	leaq	.LC39(%rip), %rdi
	call	fwrite@PLT
	movq	%rbx, %rdi
	call	fclose@PLT
	movl	closed(%rip), %ecx
	xorl	%eax, %eax
	movl	140(%rsp), %edx
	movl	136(%rsp), %esi
	leaq	.LC40(%rip), %rdi
	call	printf@PLT
	xorl	%esi, %esi
	cmpq	$0, stdin(%rip)
	movq	%r15, %rdi
	setne	%sil
	xorl	%eax, %eax
	call	printf@PLT
	movl	$111, %edi
	call	putchar_unlocked@PLT
	movl	$107, %edi
	call	putchar_unlocked@PLT
	movl	$10, %edi
	call	putchar_unlocked@PLT
	call	getchar_unlocked@PLT
	leaq	.LC13(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	movq	stdout(%rip), %rdx
	leaq	.LC16(%rip), %rsi
	leaq	.LC3(%rip), %rdi
	call	freopen@PLT
	leaq	.LC41(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	leaq	.LC42(%rip), %rdi
	call	puts@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	movq	%r13, %rsi
	leaq	.LC3(%rip), %rdi
	call	fopen@PLT
	movl	$100, %esi
	movq	%r12, %rdi
	movq	%rax, %rdx
	call	fgets@PLT
	movq	stderr(%rip), %rsi
	movq	%r12, %rdi
	call	fputs@PLT
	xorl	%eax, %eax
	cmpb	$105, 176(%rsp)
	jne	.L32
	xorl	%eax, %eax
	cmpb	$97, 190(%rsp)
	sete	%al
.L32:
	leaq	.LC3(%rip), %rdi
	movl	%eax, 20(%rsp)
	call	unlink@PLT
	leaq	.LC17(%rip), %rdi
	call	unlink@PLT
	leaq	.LC1(%rip), %rdi
	call	rmdir@PLT
	cmpl	$1, 20(%rsp)
	sbbl	%eax, %eax
	andl	$-2, %eax
	addl	$3, %eax
	movq	280(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L44
	addq	$296, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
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
.L43:
	.cfi_restore_state
	movq	%r13, %rdi
	call	__uflow@PLT
	movl	%eax, %esi
	jmp	.L30
.L42:
	movq	%r13, %rdi
	call	__uflow@PLT
	movl	%eax, %ebx
	jmp	.L28
.L41:
	movq	%r13, %rdi
	call	__uflow@PLT
	movl	%eax, %edx
	jmp	.L26
.L44:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.local	closed
	.comm	closed,4,4
	.data
	.align 4
	.type	left, @object
	.size	left, 4
left:
	.long	5
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC43:
	.quad	8314896635098313265
	.quad	435710945312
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
