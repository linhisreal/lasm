	.file	"locales.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"== %s\n"
.LC5:
	.string	"%.2f %8.3e %a %g|"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC6:
	.string	"%'d|%'15d|%'-15d|%'015d|%'.9d|%'llu|"
	.align 8
.LC12:
	.string	"%'.2f|%'16.2f|%'016.2f|%'.0f|%'g|%'.9g\n"
	.section	.rodata.str4.8,"aMS",@progbits,4
	.align 8
.LC14:
	.string	"%"
	.string	""
	.string	""
	.string	"'"
	.string	""
	.string	""
	.string	"1"
	.string	""
	.string	""
	.string	"2"
	.string	""
	.string	""
	.string	"d"
	.string	""
	.string	""
	.string	"|"
	.string	""
	.string	""
	.string	"%"
	.string	""
	.string	""
	.string	"'"
	.string	""
	.string	""
	.string	"0"
	.string	""
	.string	""
	.string	"1"
	.string	""
	.string	""
	.string	"4"
	.string	""
	.string	""
	.string	"d"
	.string	""
	.string	""
	.string	"|"
	.string	""
	.string	""
	.string	"%"
	.string	""
	.string	""
	.string	"."
	.string	""
	.string	""
	.string	"1"
	.string	""
	.string	""
	.string	"f"
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.section	.rodata.str1.1
.LC15:
	.string	"%ls|"
.LC17:
	.string	"%'d %'.3f"
.LC18:
	.string	"%'d %'lf"
.LC19:
	.string	"%d "
.LC20:
	.string	"%d %.3f|"
.LC21:
	.string	"-12%s5e2x"
.LC22:
	.string	"%g %s|"
.LC23:
	.string	"%g %d|"
.LC24:
	.string	"%'d%39s"
.LC25:
	.string	"1,23,456.5 1.234"
.LC26:
	.string	"%d %d %s|"
	.section	.rodata.str1.8
	.align 8
.LC28:
	.string	"%Id|%'I14d|%I06d|%I.2f|%'I012.1f|"
	.section	.rodata.str1.1
.LC29:
	.string	"%Id %If"
.LC30:
	.string	"\340\245\252\340\245\250 \340\245\247.\340\245\253"
.LC31:
	.string	"%d\n"
.LC32:
	.string	"none"
.LC33:
	.string	"%ld %s;"
.LC35:
	.string	""
.LC36:
	.string	"%s,"
	.section	.rodata.str1.8
	.align 8
.LC37:
	.string	"%c|%x|%X|%r|%p|%P|%A %a %B %b %^b %#p|%12A|%OB %Ob"
	.align 8
.LC38:
	.string	"%Ec|%Ex|%EX|%EC|%Ey|%EY|%-Ey|%-EY|%Od|%Om|%Oy|%OH|%5OM|%Ed|%OY"
	.section	.rodata.str1.1
.LC39:
	.string	"%s"
.LC40:
	.string	"%s;"
.LC41:
	.string	"nAME"
.LC42:
	.string	"Name"
.LC43:
	.string	"title"
.LC44:
	.string	"TITLE"
.LC45:
	.string	"%x %x %d %d\n"
.LC46:
	.string	"cote"
.LC47:
	.string	"%s "
.LC48:
	.string	"C"
.LC49:
	.string	"sv_SE.utf8"
.LC50:
	.string	"de_DE.UTF-8"
.LC51:
	.string	"%s %s\n"
.LC52:
	.string	"\303\244"
.LC53:
	.string	"z"
.LC55:
	.string	"%.1f %d %s\n"
.LC56:
	.string	"%.1f %d\n"
.LC57:
	.string	"LC_CTYPE=C;LC_TIME=C"
.LC58:
	.string	"LC_ALL"
.LC59:
	.string	"fr_FR.UTF-8"
.LC60:
	.string	"LANG"
.LC61:
	.string	"en_US.UTF-8"
.LC62:
	.string	"LC_NUMERIC"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB5:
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
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$1992, %rsp
	.cfi_def_cfa_offset 2048
	movq	%fs:40, %rax
	movq	%rax, 1976(%rsp)
	leaq	names(%rip), %rax
	movq	%rax, 40(%rsp)
	leaq	1376(%rsp), %rax
	movq	%rax, 56(%rsp)
	movq	%rax, %r14
.L25:
	movq	40(%rsp), %rax
	movl	$6, %edi
	movq	(%rax), %rsi
	call	setlocale@PLT
	movq	%rax, %rsi
	testq	%rax, %rax
	je	.L2
	leaq	.LC0(%rip), %rdi
	xorl	%eax, %eax
	leaq	.LC19(%rip), %rbp
	call	printf@PLT
	pxor	%xmm0, %xmm0
	leaq	.LC5(%rip), %rdi
	movsd	.LC4(%rip), %xmm1
	movsd	.LC2(%rip), %xmm3
	movsd	.LC3(%rip), %xmm2
	movaps	%xmm0, 1328(%rsp)
	movl	$4, %eax
	movaps	%xmm0, 1344(%rsp)
	movapd	%xmm1, %xmm0
	leaq	formats.3(%rip), %r13
	movq	$0, 1360(%rsp)
	movl	$0, 68(%rsp)
	movq	$0x000000000, 88(%rsp)
	call	printf@PLT
	subq	$8, %rsp
	.cfi_def_cfa_offset 2056
	movl	$1234567, %ecx
	xorl	%eax, %eax
	pushq	$-1
	.cfi_def_cfa_offset 2064
	movl	$1234567, %r9d
	movl	$1234567, %r8d
	movl	$-1234567, %edx
	movl	$1234567, %esi
	leaq	.LC6(%rip), %rdi
	call	printf@PLT
	movsd	.LC11(%rip), %xmm1
	movsd	.LC7(%rip), %xmm5
	leaq	.LC12(%rip), %rdi
	movsd	.LC8(%rip), %xmm4
	movl	$6, %eax
	movsd	.LC9(%rip), %xmm3
	leaq	544(%rsp), %r15
	movsd	.LC10(%rip), %xmm2
	movapd	%xmm1, %xmm0
	leaq	84(%rsp), %rbx
	leaq	1344(%rsp), %r12
	call	printf@PLT
	movsd	.LC13(%rip), %xmm0
	movq	%r15, %rdi
	movl	$1234567, %r8d
	movl	$1234567, %ecx
	movl	$200, %esi
	movl	$1, %eax
	movq	%r15, 32(%rsp)
	leaq	.LC14(%rip), %rdx
	call	swprintf@PLT
	movq	%r15, %rsi
	leaq	.LC15(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movsd	.LC16(%rip), %xmm0
	movl	$7654321, %edx
	movq	%r14, %rdi
	leaq	.LC17(%rip), %rsi
	movl	$1, %eax
	call	sprintf@PLT
	leaq	104(%rsp), %rcx
	movq	%rbx, %rdx
	movq	%r14, %rdi
	leaq	.LC18(%rip), %rsi
	xorl	%eax, %eax
	call	sscanf@PLT
	movq	%rbp, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movsd	104(%rsp), %xmm0
	movl	84(%rsp), %esi
	leaq	.LC20(%rip), %rdi
	movl	$1, %eax
	call	printf@PLT
	call	localeconv@PLT
	leaq	.LC21(%rip), %rsi
	movq	%r14, %rdi
	movq	(%rax), %rdx
	xorl	%eax, %eax
	call	sprintf@PLT
	leaq	88(%rsp), %rsi
	movq	%r14, %rdi
	call	strtod@PLT
	movq	88(%rsp), %rsi
	movl	$1, %eax
	leaq	.LC22(%rip), %rdi
	movsd	%xmm0, 104(%rsp)
	call	printf@PLT
	movl	$200, %edx
	movq	%r14, %rsi
	movq	%r15, %rdi
	call	mbstowcs@PLT
	leaq	96(%rsp), %rsi
	movq	%r15, %rdi
	call	wcstod@PLT
	movq	96(%rsp), %rsi
	movl	$1, %eax
	leaq	.LC23(%rip), %rdi
	movsd	%xmm0, 104(%rsp)
	subq	%r15, %rsi
	sarq	$2, %rsi
	call	printf@PLT
	movq	%r12, %rcx
	movq	%r15, %rdx
	xorl	%eax, %eax
	leaq	.LC24(%rip), %rsi
	leaq	.LC25(%rip), %rdi
	call	sscanf@PLT
	movl	544(%rsp), %edx
	movq	%r12, %rcx
	leaq	.LC26(%rip), %rdi
	movl	%eax, 84(%rsp)
	movl	%eax, %esi
	xorl	%eax, %eax
	leaq	80(%r13), %r12
	call	printf@PLT
	movl	$42, %ecx
	movl	$-1234567, %edx
	movsd	.LC4(%rip), %xmm1
	movsd	.LC27(%rip), %xmm0
	movl	$1234567890, %esi
	movl	$2, %eax
	leaq	.LC28(%rip), %rdi
	call	printf@PLT
	movq	%rbx, %rdx
	movq	%r15, %rcx
	xorl	%eax, %eax
	leaq	.LC29(%rip), %rsi
	leaq	.LC30(%rip), %rdi
	movl	$0, 84(%rsp)
	call	sscanf@PLT
	movq	%rbp, %rdi
	leaq	.LC33(%rip), %rbx
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movl	84(%rsp), %esi
	leaq	.LC31(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	popq	%rax
	.cfi_def_cfa_offset 2056
	popq	%rdx
	.cfi_def_cfa_offset 2048
	.p2align 4,,10
	.p2align 3
.L3:
	movq	0(%r13), %r15
	movl	$200, %esi
	movq	%r14, %rdi
	addq	$8, %r13
	movsd	.LC11(%rip), %xmm0
	movl	$1, %eax
	movq	%r15, %rdx
	call	strfmon@PLT
	movq	%r14, %rdx
	movq	%rbx, %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r15, %rdx
	movl	$200, %esi
	movq	%r14, %rdi
	movsd	.LC34(%rip), %xmm0
	movl	$1, %eax
	call	strfmon@PLT
	movq	%r14, %rdx
	movq	%rbx, %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	cmpq	%r12, %r13
	jne	.L3
	call	localeconv@PLT
	leaq	.LC35(%rip), %rdi
	xorl	%r13d, %r13d
	leaq	.LC36(%rip), %r12
	movq	%rax, %rbx
	call	puts@PLT
	jmp	.L6
	.p2align 4,,10
	.p2align 3
.L5:
	addq	$1, %r13
	cmpq	$10, %r13
	je	.L48
.L6:
	movl	$132, %eax
	btq	%r13, %rax
	jc	.L5
	movq	(%rbx,%r13,8), %rsi
	movq	%r12, %rdi
	xorl	%eax, %eax
	addq	$1, %r13
	call	printf@PLT
	cmpq	$10, %r13
	jne	.L6
.L48:
	leaq	80(%rbx), %r13
	movl	$-1, %r12d
	addq	$94, %rbx
	.p2align 4,,10
	.p2align 3
.L8:
	movsbl	0(%r13), %esi
	movq	%rbp, %rdi
	movl	%esi, %eax
	notl	%eax
	testb	$127, %al
	cmove	%r12d, %esi
	xorl	%eax, %eax
	addq	$1, %r13
	call	printf@PLT
	cmpq	%rbx, %r13
	jne	.L8
	leaq	days.2(%rip), %r13
	leaq	.LC35(%rip), %rdi
	call	puts@PLT
	movq	%r13, %r15
	leaq	168(%r13), %r12
	leaq	.LC37(%rip), %rbp
	leaq	.LC38(%rip), %rbx
.L9:
	movq	%r15, %rcx
	movq	%rbp, %rdx
	movl	$600, %esi
	movq	%r14, %rdi
	call	strftime@PLT
	movq	%r14, %rdi
	call	puts@PLT
	movq	%r15, %rcx
	movq	%rbx, %rdx
	movl	$600, %esi
	movq	%r14, %rdi
	addq	$56, %r15
	call	strftime@PLT
	movq	%r14, %rdi
	call	puts@PLT
	cmpq	%r12, %r15
	jne	.L9
	movq	%r13, %rdi
	leaq	items.1(%rip), %r12
	leaq	.LC40(%rip), %rbx
	call	asctime@PLT
	leaq	.LC39(%rip), %rdi
	leaq	56(%r12), %rbp
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	.p2align 4,,10
	.p2align 3
.L10:
	movl	(%r12), %edi
	addq	$4, %r12
	call	nl_langinfo@PLT
	movq	%rbx, %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	cmpq	%rbp, %r12
	jne	.L10
	leaq	.LC35(%rip), %rdi
	xorl	%ebp, %ebp
	xorl	%ebx, %ebx
	call	puts@PLT
	.p2align 4,,10
	.p2align 3
.L12:
	movl	%ebp, %edi
	call	towlower@PLT
	movl	%ebp, %edi
	movl	%eax, %r12d
	call	towupper@PLT
	movl	%ebp, %edi
	movl	%eax, %edx
	leal	(%r12,%r12,2), %eax
	addl	%eax, %edx
	movl	%ebx, %eax
	sall	$5, %eax
	subl	%ebx, %eax
	leal	(%rdx,%rax), %ebx
	call	iswspace@PLT
	movl	%eax, %edx
	leal	5(%rbx), %eax
	testl	%edx, %edx
	cmovne	%eax, %ebx
	addl	$1, %ebp
	cmpl	$5120, %ebp
	jne	.L12
	xorl	%r12d, %r12d
	.p2align 4,,10
	.p2align 3
.L13:
	movl	%r12d, %edi
	movl	%ebx, %ebp
	call	tolower@PLT
	sall	$5, %ebp
	movl	%r12d, %edi
	addl	$1, %r12d
	subl	%ebx, %ebp
	movl	%eax, %ebx
	call	toupper@PLT
	leal	(%rbx,%rbx,2), %ebx
	addl	%eax, %ebx
	addl	%ebp, %ebx
	cmpl	$256, %r12d
	jne	.L13
	leaq	.LC41(%rip), %rsi
	leaq	.LC42(%rip), %rdi
	movq	%r14, %r15
	call	strcasecmp@PLT
	leaq	.LC43(%rip), %rsi
	leaq	.LC44(%rip), %rdi
	movl	%eax, %ebp
	call	strcasecmp@PLT
	movl	$105, %edi
	movl	%eax, %r12d
	call	towupper@PLT
	xorl	%ecx, %ecx
	testl	%r12d, %r12d
	movl	%ebp, %r8d
	sete	%cl
	movl	%eax, %edx
	movl	%ebx, %esi
	xorl	%eax, %eax
	leaq	.LC45(%rip), %rdi
	xorl	%r13d, %r13d
	leaq	words.0(%rip), %rbx
	call	printf@PLT
	leaq	256(%rsp), %rbp
	.p2align 4,,10
	.p2align 3
.L14:
	movq	%r13, %r12
	testq	%r13, %r13
	je	.L44
	movq	%r13, 8(%rsp)
	movq	(%rbx,%r13,8), %r14
	movq	%rbp, %r13
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L18:
	movq	%rbp, 0(%r13,%r12,8)
	subq	$1, %r12
	movslq	%r12d, %rax
	testl	%r12d, %r12d
	je	.L49
.L15:
	movq	-8(%r13,%r12,8), %rbp
	movq	%r14, %rsi
	movq	%rbp, %rdi
	call	strcoll@PLT
	testl	%eax, %eax
	jg	.L18
	movq	%r13, %rbp
	movq	8(%rsp), %r13
	movslq	%r12d, %rax
.L16:
	addq	$1, %r13
	movq	%r14, 256(%rsp,%rax,8)
	cmpq	$33, %r13
	jne	.L14
	leaq	96(%rsp), %rax
	movl	$0, 8(%rsp)
	movq	%r15, %r14
	xorl	%r15d, %r15d
	movq	%rax, 32(%rsp)
	movq	%r14, 48(%rsp)
	movq	%r15, %r14
	movq	%rbp, %r15
	.p2align 4,,10
	.p2align 3
.L19:
	movq	(%r15,%r14,8), %rbp
	leaq	.LC47(%rip), %rdi
	xorl	%eax, %eax
	movq	%r14, %rbx
	andl	$1, %ebx
	movq	%rbp, %rsi
	negq	%rbx
	call	printf@PLT
	movl	%r14d, %eax
	movq	%rbx, %r12
	movl	$300, %edx
	andl	$1, %eax
	andl	$300, %r12d
	movq	%rbp, %rsi
	andl	$80, %ebx
	movl	%eax, 28(%rsp)
	movq	16(%rsp), %rax
	addq	%rax, %r12
	movq	%r12, %rdi
	call	strxfrm@PLT
	movl	$20, %edx
	movq	%rbp, %rsi
	movq	%rax, %r13
	movq	32(%rsp), %rax
	addq	%rax, %rbx
	movq	%rbx, %rdi
	call	mbstowcs@PLT
	movq	%r12, %rdi
	call	strlen@PLT
	movq	%rax, %rdx
	movl	$1, %eax
	cmpq	%rdx, %r13
	je	.L50
.L21:
	addl	%eax, 8(%rsp)
	testq	%r14, %r14
	je	.L30
	cmpl	$1, 28(%rsp)
	movq	16(%rsp), %rax
	movq	%r12, %rsi
	sbbq	%rbp, %rbp
	movq	%rbp, %rdi
	andl	$300, %edi
	addq	%rax, %rdi
	call	strcmp@PLT
	movl	%eax, %edx
	movl	$1, %eax
	testl	%edx, %edx
	jle	.L51
.L23:
	addq	$1, %r14
	addl	%eax, 8(%rsp)
	cmpq	$33, %r14
	jne	.L19
	movl	8(%rsp), %esi
	leaq	.LC31(%rip), %rdi
	xorl	%eax, %eax
	movq	48(%rsp), %r14
	call	printf@PLT
.L4:
	addq	$8, 40(%rsp)
	movq	40(%rsp), %rax
	leaq	104+names(%rip), %rcx
	cmpq	%rcx, %rax
	jne	.L25
	leaq	.LC48(%rip), %rbp
	movl	$6, %edi
	leaq	.LC55(%rip), %r12
	movq	%rbp, %rsi
	call	setlocale@PLT
	leaq	.LC49(%rip), %rsi
	movl	$3, %edi
	call	setlocale@PLT
	leaq	.LC50(%rip), %rsi
	movl	$1, %edi
	movq	%rax, %rbx
	call	setlocale@PLT
	movq	%rbx, %rdx
	leaq	.LC51(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%esi, %esi
	movl	$6, %edi
	call	setlocale@PLT
	leaq	.LC52(%rip), %rsi
	leaq	.LC53(%rip), %rdi
	movq	%rax, %rbx
	call	strcoll@PLT
	movsd	.LC54(%rip), %xmm0
	movq	%rbx, %rdx
	movq	%r12, %rdi
	shrl	$31, %eax
	movl	%eax, %esi
	movl	$1, %eax
	call	printf@PLT
	xorl	%esi, %esi
	movl	$6, %edi
	call	setlocale@PLT
	movq	56(%rsp), %rbx
	movq	%rax, %rsi
	movq	%rbx, %rdi
	call	strcpy@PLT
	movq	%rbp, %rsi
	movl	$6, %edi
	call	setlocale@PLT
	movq	%rbx, %rsi
	movl	$6, %edi
	call	setlocale@PLT
	movsd	.LC54(%rip), %xmm0
	xorl	%esi, %esi
	leaq	.LC56(%rip), %rdi
	testq	%rax, %rax
	movl	$1, %eax
	setne	%sil
	call	printf@PLT
	xorl	%esi, %esi
	movl	$1, %edi
	call	setlocale@PLT
	leaq	.LC57(%rip), %rsi
	movl	$6, %edi
	movq	%rax, %rbx
	call	setlocale@PLT
	xorl	%esi, %esi
	movq	%rbx, %rdx
	movq	%r12, %rdi
	testq	%rax, %rax
	movsd	.LC54(%rip), %xmm0
	movl	$1, %eax
	sete	%sil
	call	printf@PLT
	movl	$1, %edx
	leaq	.LC35(%rip), %rsi
	leaq	.LC58(%rip), %rdi
	call	setenv@PLT
	movl	$1, %edx
	leaq	.LC59(%rip), %rsi
	leaq	.LC60(%rip), %rdi
	call	setenv@PLT
	movl	$1, %edx
	leaq	.LC61(%rip), %rsi
	leaq	.LC62(%rip), %rdi
	call	setenv@PLT
	movl	$6, %edi
	leaq	.LC35(%rip), %rsi
	call	setlocale@PLT
	movq	%rax, %rdi
	call	puts@PLT
	movq	1976(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L52
	addq	$1992, %rsp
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
.L49:
	.cfi_restore_state
	movq	%r13, %rbp
	movq	8(%rsp), %r13
	jmp	.L16
	.p2align 4,,10
	.p2align 3
.L30:
	movl	$1, %r14d
	jmp	.L19
	.p2align 4,,10
	.p2align 3
.L50:
	xorl	%edx, %edx
	xorl	%edi, %edi
	movq	%rbp, %rsi
	call	strxfrm@PLT
	cmpq	%rax, %r13
	setne	%al
	movzbl	%al, %eax
	jmp	.L21
	.p2align 4,,10
	.p2align 3
.L51:
	movq	32(%rsp), %rax
	andl	$80, %ebp
	movq	%rbx, %rsi
	leaq	(%rax,%rbp), %rdi
	call	wcscoll@PLT
	testl	%eax, %eax
	setg	%al
	movzbl	%al, %eax
	jmp	.L23
.L44:
	leaq	.LC46(%rip), %rax
	movl	$1, %r13d
	movq	%rax, 256(%rsp)
	jmp	.L14
.L2:
	leaq	.LC32(%rip), %rsi
	leaq	.LC0(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	jmp	.L4
.L52:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE5:
	.size	main, .-main
	.section	.rodata.str1.1
.LC64:
	.string	"c\303\264te"
.LC65:
	.string	"cot\303\251"
.LC66:
	.string	"C\303\264t\303\251"
.LC67:
	.string	"zebra"
.LC68:
	.string	"Zebra"
.LC69:
	.string	"\303\245ngstr\303\266m"
.LC70:
	.string	"angle"
.LC71:
	.string	"\303\261u"
.LC72:
	.string	"nz"
.LC73:
	.string	"ch"
.LC74:
	.string	"cz"
.LC75:
	.string	"\303\266"
.LC76:
	.string	"oz"
.LC77:
	.string	"a-b"
.LC78:
	.string	"ab"
.LC79:
	.string	"a b"
.LC80:
	.string	"\303\206"
.LC81:
	.string	"ae"
.LC82:
	.string	"\303\237"
.LC83:
	.string	"ss"
.LC84:
	.string	"I"
.LC85:
	.string	"\304\261"
.LC86:
	.string	"i"
.LC87:
	.string	"1"
.LC88:
	.string	"10"
.LC89:
	.string	"2"
.LC90:
	.string	"\344\270\255"
.LC91:
	.string	"\340\271\200\340\270\201"
.LC92:
	.string	"\340\270\201"
.LC93:
	.string	"\340\244\225"
.LC94:
	.string	"\341\212\240"
	.section	.data.rel.ro.local,"aw"
	.align 32
	.type	words.0, @object
	.size	words.0, 264
words.0:
	.quad	.LC46
	.quad	.LC64
	.quad	.LC65
	.quad	.LC66
	.quad	.LC67
	.quad	.LC68
	.quad	.LC69
	.quad	.LC70
	.quad	.LC71
	.quad	.LC72
	.quad	.LC73
	.quad	.LC74
	.quad	.LC75
	.quad	.LC76
	.quad	.LC77
	.quad	.LC78
	.quad	.LC79
	.quad	.LC80
	.quad	.LC81
	.quad	.LC82
	.quad	.LC83
	.quad	.LC84
	.quad	.LC85
	.quad	.LC86
	.quad	.LC87
	.quad	.LC88
	.quad	.LC89
	.quad	.LC90
	.quad	.LC91
	.quad	.LC92
	.quad	.LC93
	.quad	.LC94
	.quad	.LC35
	.section	.rodata
	.align 32
	.type	items.1, @object
	.size	items.1, 56
items.1:
	.long	14
	.long	65536
	.long	65537
	.long	327680
	.long	327681
	.long	262159
	.long	131074
	.long	131112
	.long	131113
	.long	131115
	.long	131116
	.long	131180
	.long	131183
	.long	393216
	.align 32
	.type	days.2, @object
	.size	days.2, 168
days.2:
	.long	9
	.long	5
	.long	15
	.long	14
	.long	8
	.long	119
	.long	6
	.long	256
	.long	0
	.zero	20
	.long	0
	.long	0
	.long	3
	.long	7
	.long	0
	.long	89
	.long	6
	.long	6
	.long	0
	.zero	20
	.long	59
	.long	59
	.long	23
	.long	1
	.long	4
	.long	24
	.long	4
	.long	121
	.long	0
	.zero	20
	.section	.rodata.str1.1
.LC95:
	.string	"%n"
.LC96:
	.string	"%i"
.LC97:
	.string	"%!n"
.LC98:
	.string	"%=*#10n"
.LC99:
	.string	"%(n"
.LC100:
	.string	"%^n"
.LC101:
	.string	"%-22n|"
.LC102:
	.string	"%22n"
.LC103:
	.string	"%(#5i"
.LC104:
	.string	"%.0n"
	.section	.data.rel.ro.local
	.align 32
	.type	formats.3, @object
	.size	formats.3, 80
formats.3:
	.quad	.LC95
	.quad	.LC96
	.quad	.LC97
	.quad	.LC98
	.quad	.LC99
	.quad	.LC100
	.quad	.LC101
	.quad	.LC102
	.quad	.LC103
	.quad	.LC104
	.section	.rodata.str1.1
.LC105:
	.string	"en_US.utf8"
.LC106:
	.string	"tr_TR.UTF-8"
.LC107:
	.string	"hi_IN"
.LC108:
	.string	"ja_JP.UTF-8"
.LC109:
	.string	"th_TH.UTF-8"
.LC110:
	.string	"sv_SE.UTF-8"
.LC111:
	.string	"ps_AF.UTF-8"
.LC112:
	.string	"de_CH.UTF-8"
.LC113:
	.string	"am_ET"
.LC114:
	.string	"xx_XX.UTF-8"
.LC115:
	.string	"de_DE.latin1"
	.section	.data.rel.ro.local
	.align 32
	.type	names, @object
	.size	names, 104
names:
	.quad	.LC50
	.quad	.LC105
	.quad	.LC59
	.quad	.LC106
	.quad	.LC107
	.quad	.LC108
	.quad	.LC109
	.quad	.LC110
	.quad	.LC111
	.quad	.LC112
	.quad	.LC113
	.quad	.LC114
	.quad	.LC115
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC2:
	.long	0
	.long	1070596096
	.align 8
.LC3:
	.long	0
	.long	1073217536
	.align 8
.LC4:
	.long	0
	.long	1083394560
	.align 8
.LC7:
	.long	0
	.long	1093850759
	.align 8
.LC8:
	.long	0
	.long	1083394048
	.align 8
.LC9:
	.long	2025163840
	.long	1142271773
	.align 8
.LC10:
	.long	-468151435
	.long	-1053632889
	.align 8
.LC11:
	.long	-468151435
	.long	1093850759
	.align 8
.LC13:
	.long	0
	.long	1074003968
	.align 8
.LC16:
	.long	0
	.long	1086187040
	.align 8
.LC27:
	.long	0
	.long	1076428800
	.align 8
.LC34:
	.long	0
	.long	-1064089088
	.align 8
.LC54:
	.long	0
	.long	1071644672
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
