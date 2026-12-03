	.file	"translations.cpp"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%d files"
.LC1:
	.string	"one file"
.LC2:
	.string	""
	.text
	.p2align 4
	.type	_ZL6countsv, @function
_ZL6countsv:
.LFB87:
	.cfi_startproc
	pushq	%r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	pushq	%r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	pushq	%r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	leaq	.LC0(%rip), %r12
	pushq	%rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	leaq	.LC1(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	leaq	_ZZL6countsvE3all(%rip), %rbx
	leaq	60(%rbx), %r13
	.p2align 4,,10
	.p2align 3
.L2:
	movslq	(%rbx), %rdx
	movq	%r12, %rsi
	movq	%rbp, %rdi
	addq	$4, %rbx
	movq	%rdx, %r14
	call	ngettext@PLT
	movl	%r14d, %edx
	movl	$2, %edi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	$124, %edi
	call	putchar@PLT
	cmpq	%r13, %rbx
	jne	.L2
	popq	%rbx
	.cfi_def_cfa_offset 40
	leaq	.LC2(%rip), %rdi
	popq	%rbp
	.cfi_def_cfa_offset 32
	popq	%r12
	.cfi_def_cfa_offset 24
	popq	%r13
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	jmp	puts@PLT
	.cfi_endproc
.LFE87:
	.size	_ZL6countsv, .-_ZL6countsv
	.section	.rodata.str1.1
.LC3:
	.string	"%s/%s"
.LC4:
	.string	"%s/%s/%s"
.LC5:
	.string	"%s/%s/%s/%s.mo"
.LC6:
	.string	"tool"
.LC7:
	.string	"w"
	.text
	.p2align 4
	.type	_ZL9cataloguePKcS0_S0_S0_PK4textii.constprop.0, @function
_ZL9cataloguePKcS0_S0_S0_PK4textii.constprop.0:
.LFB89:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movq	%rdx, %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	movq	%rsi, %r13
	movl	$493, %esi
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	movl	%r8d, %r12d
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$296, %rsp
	.cfi_def_cfa_offset 352
	movq	%rcx, 24(%rsp)
	leaq	80(%rsp), %rbx
	movl	%r9d, 12(%rsp)
	movq	%fs:40, %rax
	movq	%rax, 280(%rsp)
	xorl	%eax, %eax
	call	mkdir@PLT
	movq	%r13, %r9
	movq	%rbp, %r8
	movl	$200, %edx
	leaq	.LC3(%rip), %rcx
	movq	%rbx, %rdi
	movl	$2, %esi
	xorl	%eax, %eax
	call	__sprintf_chk@PLT
	movq	%rbx, %rdi
	movl	$493, %esi
	call	mkdir@PLT
	subq	$8, %rsp
	.cfi_def_cfa_offset 360
	movq	%r13, %r9
	movq	%rbp, %r8
	pushq	%r14
	.cfi_def_cfa_offset 368
	leaq	.LC4(%rip), %rcx
	movl	$200, %edx
	xorl	%eax, %eax
	movq	%rbx, %rdi
	movl	$2, %esi
	call	__sprintf_chk@PLT
	movq	%rbx, %rdi
	movl	$493, %esi
	call	mkdir@PLT
	movq	%rbp, %r8
	movq	%rbx, %rdi
	movq	%r13, %r9
	leaq	.LC6(%rip), %rax
	movl	$200, %edx
	movl	$2, %esi
	pushq	%rax
	.cfi_def_cfa_offset 376
	leaq	.LC5(%rip), %rcx
	xorl	%eax, %eax
	pushq	%r14
	.cfi_def_cfa_offset 384
	call	__sprintf_chk@PLT
	addq	$32, %rsp
	.cfi_def_cfa_offset 352
	movq	%rbx, %rdi
	leaq	.LC7(%rip), %rsi
	call	fopen@PLT
	movl	%r12d, %r11d
	movl	12(%rsp), %r8d
	pxor	%xmm0, %xmm0
	sall	$4, %r11d
	movq	%rax, %rbx
	leal	28(,%r12,8), %eax
	movups	%xmm0, 52(%rsp)
	leal	28(%r11), %r15d
	movl	%eax, 64(%rsp)
	leaq	48(%rsp), %rdi
	movl	%r12d, 56(%rsp)
	leaq	76(%rsp), %rcx
	leaq	52(%rsp), %rax
	movl	$0, 68(%rsp)
	movl	$-1794895138, 48(%rsp)
	movl	$28, 60(%rsp)
	movl	%r15d, 72(%rsp)
	testl	%r8d, %r8d
	jne	.L35
.L7:
	addq	$8, %rax
	cmpq	%rcx, %rax
	jne	.L7
.L9:
	movl	$4, %esi
	movq	%rbx, %rcx
	movl	$7, %edx
	call	fwrite@PLT
	movq	24(%rsp), %rsi
	movslq	%r12d, %r10
	movl	$0, 8(%rsp)
	leaq	(%r10,%r10,2), %rax
	leaq	(%rsi,%rax,8), %rbp
	leaq	40(%rsp), %rax
	movq	%rsi, %r14
	movq	%rax, 16(%rsp)
.L10:
	movq	24(%rsp), %r13
	jmp	.L14
	.p2align 4,,10
	.p2align 3
.L37:
	movl	20(%r13), %r12d
.L12:
	movl	12(%rsp), %ecx
	movl	%r12d, %edx
	movl	%r15d, %eax
	testl	%ecx, %ecx
	je	.L13
	bswap	%edx
	bswap	%eax
.L13:
	movq	16(%rsp), %rdi
	movl	%edx, 40(%rsp)
	movq	%rbx, %rcx
	addq	$24, %r13
	movl	$2, %edx
	movl	$4, %esi
	movl	%eax, 44(%rsp)
	leal	1(%r12,%r15), %r15d
	call	fwrite@PLT
	cmpq	%rbp, %r13
	je	.L36
.L14:
	movl	8(%rsp), %esi
	testl	%esi, %esi
	jne	.L37
	movl	16(%r13), %r12d
	jmp	.L12
	.p2align 4,,10
	.p2align 3
.L36:
	movl	8(%rsp), %eax
	testl	%eax, %eax
	jne	.L21
	movl	$1, 8(%rsp)
	jmp	.L10
	.p2align 4,,10
	.p2align 3
.L21:
	xorl	%eax, %eax
.L15:
	testl	%eax, %eax
	je	.L38
	.p2align 4,,10
	.p2align 3
.L16:
	movl	20(%r14), %eax
	movq	8(%r14), %rdi
	movq	%rbx, %rcx
	movl	$1, %esi
	addq	$24, %r14
	leal	1(%rax), %edx
	movslq	%edx, %rdx
	call	fwrite@PLT
	cmpq	%rbp, %r14
	jne	.L16
	movq	%rbx, %rdi
	call	fclose@PLT
	movq	280(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L39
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
	.p2align 4,,10
	.p2align 3
.L38:
	.cfi_restore_state
	movq	24(%rsp), %r13
	.p2align 4,,10
	.p2align 3
.L18:
	movl	16(%r13), %eax
	movq	0(%r13), %rdi
	movq	%rbx, %rcx
	movl	$1, %esi
	addq	$24, %r13
	leal	1(%rax), %edx
	movslq	%edx, %rdx
	call	fwrite@PLT
	cmpq	%r13, %rbp
	jne	.L18
	movl	8(%rsp), %eax
	jmp	.L15
.L35:
	movq	%rdi, %rax
	.p2align 4,,10
	.p2align 3
.L8:
	movl	(%rax), %edx
	addq	$4, %rax
	bswap	%edx
	movl	%edx, -4(%rax)
	cmpq	%rax, %rcx
	jne	.L8
	jmp	.L9
.L39:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE89:
	.size	_ZL9cataloguePKcS0_S0_S0_PK4textii.constprop.0, .-_ZL9cataloguePKcS0_S0_S0_PK4textii.constprop.0
	.section	.rodata.str1.1
.LC8:
	.string	"a set"
.LC9:
	.string	"no set"
.LC10:
	.string	"LC_MESSAGES"
.LC11:
	.string	"fr"
.LC12:
	.string	"texts"
.LC13:
	.string	"fr_CA"
.LC14:
	.string	"LC_TIME"
.LC15:
	.string	"pl.utf8"
.LC16:
	.string	"sl_SI"
.LC17:
	.string	"others"
.LC18:
	.string	"%s, "
.LC19:
	.string	"%s "
.LC20:
	.string	"UTF-8"
.LC21:
	.string	"Open"
.LC22:
	.string	"%d %s\n"
.LC23:
	.string	"fr_FR.UTF-8"
.LC24:
	.string	"no French"
.LC25:
	.string	"Good \"day\"\n"
.LC26:
	.string	"Close"
.LC27:
	.string	"%s, %s, %s%d\n"
.LC28:
	.string	"none"
.LC29:
	.string	"%s, %s, %s\n"
.LC30:
	.string	"door\004Open"
.LC31:
	.string	"Plural-Forms"
.LC32:
	.string	"%d\n"
.LC33:
	.string	"many"
.LC34:
	.string	"one"
.LC35:
	.string	"fr_CA.UTF-8"
.LC36:
	.string	"no Canadian French"
.LC37:
	.string	"%s, %s"
.LC38:
	.string	"pl_PL.UTF-8"
.LC39:
	.string	"no Polish"
.LC40:
	.string	"sl_SI.UTF-8"
.LC41:
	.string	"no Slovene"
.LC42:
	.string	"xx:pl:sl_SI:fr"
.LC43:
	.string	"LANGUAGE"
.LC44:
	.string	"%s, %s, %s"
.LC45:
	.string	"C:fr"
.LC46:
	.string	"C"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB88:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	xorl	%r9d, %r9d
	movl	$5, %r8d
	leaq	_ZL6french(%rip), %rcx
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	leaq	_ZL8canadian(%rip), %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	leaq	.LC12(%rip), %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	leaq	.LC11(%rip), %rbp
	movq	%r12, %rdi
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	leaq	.LC10(%rip), %rbx
	movq	%rbp, %rsi
	movq	%rbx, %rdx
	subq	$24, %rsp
	.cfi_def_cfa_offset 80
	call	_ZL9cataloguePKcS0_S0_S0_PK4textii.constprop.0
	xorl	%r9d, %r9d
	movq	%r13, %rcx
	movq	%rbx, %rdx
	movl	$2, %r8d
	leaq	.LC13(%rip), %rsi
	movq	%r12, %rdi
	call	_ZL9cataloguePKcS0_S0_S0_PK4textii.constprop.0
	xorl	%r9d, %r9d
	movq	%rbp, %rsi
	movq	%r12, %rdi
	movl	$2, %r8d
	leaq	_ZL5times(%rip), %rcx
	leaq	.LC14(%rip), %rdx
	call	_ZL9cataloguePKcS0_S0_S0_PK4textii.constprop.0
	movq	%rbx, %rdx
	movq	%r12, %rdi
	movl	$1, %r9d
	movl	$2, %r8d
	leaq	_ZL6polish(%rip), %rcx
	leaq	.LC15(%rip), %rsi
	call	_ZL9cataloguePKcS0_S0_S0_PK4textii.constprop.0
	xorl	%r9d, %r9d
	movq	%rbx, %rdx
	movq	%r12, %rdi
	movl	$3, %r8d
	leaq	_ZL7slovene(%rip), %rcx
	leaq	.LC16(%rip), %rsi
	call	_ZL9cataloguePKcS0_S0_S0_PK4textii.constprop.0
	xorl	%r9d, %r9d
	movq	%r13, %rcx
	movq	%rbx, %rdx
	movl	$2, %r8d
	movq	%rbp, %rsi
	leaq	.LC17(%rip), %rdi
	call	_ZL9cataloguePKcS0_S0_S0_PK4textii.constprop.0
	xorl	%edi, %edi
	leaq	.LC18(%rip), %rbx
	leaq	.LC6(%rip), %rbp
	call	textdomain@PLT
	movq	%rbx, %rsi
	movl	$2, %edi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%esi, %esi
	movq	%rbp, %rdi
	call	bindtextdomain@PLT
	movq	%rax, %rdi
	call	puts@PLT
	movq	%r12, %rsi
	movq	%rbp, %rdi
	call	bindtextdomain@PLT
	movq	%rbx, %rsi
	movl	$2, %edi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%esi, %esi
	movq	%rbp, %rdi
	call	bindtextdomain@PLT
	movq	%rax, %rdi
	call	puts@PLT
	movq	%rbp, %rdi
	call	textdomain@PLT
	movq	%rbx, %rsi
	movl	$2, %edi
	leaq	.LC21(%rip), %rbx
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%edi, %edi
	call	textdomain@PLT
	movq	%rax, %rdi
	call	puts@PLT
	xorl	%esi, %esi
	movq	%rbp, %rdi
	call	bind_textdomain_codeset@PLT
	leaq	.LC9(%rip), %rdx
	movl	$2, %edi
	leaq	.LC19(%rip), %rsi
	testq	%rax, %rax
	leaq	.LC8(%rip), %rax
	cmovne	%rax, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	leaq	.LC20(%rip), %rsi
	movq	%rbp, %rdi
	call	bind_textdomain_codeset@PLT
	movq	%rax, %rdi
	call	puts@PLT
	movq	%rbx, %rdi
	call	gettext@PLT
	movq	%rbx, %rdi
	movq	%rax, %r13
	call	gettext@PLT
	xorl	%edx, %edx
	movq	%r13, %rcx
	movl	$2, %edi
	cmpq	%rax, %rbx
	leaq	.LC22(%rip), %rsi
	leaq	.LC23(%rip), %r13
	sete	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	call	_ZL6countsv
	movq	%r13, %rsi
	movl	$6, %edi
	call	setlocale@PLT
	testq	%rax, %rax
	je	.L51
.L42:
	call	__errno_location@PLT
	leaq	.LC25(%rip), %r15
	movl	$5, (%rax)
	movq	%r15, %rdi
	call	gettext@PLT
	leaq	.LC26(%rip), %rdi
	movq	%rax, (%rsp)
	call	gettext@PLT
	movq	%rbx, %rdi
	movq	%rax, %r14
	call	gettext@PLT
	movq	(%rsp), %r8
	movq	%r14, %rcx
	movl	$5, %r9d
	movq	%rax, %rdx
	leaq	.LC27(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	movl	$2, %edx
	movq	%rbx, %rsi
	movq	%rbp, %rdi
	call	dcgettext@PLT
	leaq	.LC28(%rip), %r14
	movq	%rbx, %rsi
	movq	%r14, %rdi
	movq	%rax, 8(%rsp)
	call	dgettext@PLT
	movq	%rbx, %rsi
	movq	%rbp, %rdi
	movq	%rax, (%rsp)
	call	dgettext@PLT
	movq	8(%rsp), %r8
	movq	(%rsp), %rcx
	leaq	.LC29(%rip), %rsi
	movq	%rax, %rdx
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	leaq	.LC30(%rip), %rdi
	call	gettext@PLT
	movq	%rax, %rdi
	call	puts@PLT
	leaq	.LC2(%rip), %rdi
	call	gettext@PLT
	xorl	%edx, %edx
	testq	%rax, %rax
	je	.L43
	leaq	.LC2(%rip), %rdi
	call	gettext@PLT
	leaq	.LC31(%rip), %rsi
	movq	%rax, %rdi
	call	strstr@PLT
	testq	%rax, %rax
	setne	%dl
.L43:
	movzbl	%dl, %edx
	leaq	.LC32(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	call	_ZL6countsv
	leaq	.LC34(%rip), %rsi
	movl	$2, %ecx
	movq	%r14, %rdi
	leaq	.LC33(%rip), %rdx
	call	dngettext@PLT
	movq	%rax, %rdi
	call	puts@PLT
	leaq	.LC35(%rip), %rsi
	movl	$5, %edi
	call	setlocale@PLT
	testq	%rax, %rax
	je	.L52
.L44:
	movq	%r15, %rdi
	call	gettext@PLT
	movq	%rbx, %rdi
	movq	%rax, %r14
	call	gettext@PLT
	leaq	.LC37(%rip), %rsi
	movl	$2, %edi
	movq	%r14, %rcx
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	leaq	.LC38(%rip), %rsi
	movl	$5, %edi
	call	setlocale@PLT
	testq	%rax, %rax
	je	.L53
.L45:
	call	_ZL6countsv
	leaq	.LC40(%rip), %rsi
	movl	$5, %edi
	call	setlocale@PLT
	testq	%rax, %rax
	je	.L54
.L46:
	call	_ZL6countsv
	leaq	.LC43(%rip), %r14
	movl	$1, %edx
	leaq	.LC42(%rip), %rsi
	movq	%r14, %rdi
	call	setenv@PLT
	movq	%r13, %rsi
	movl	$5, %edi
	call	setlocale@PLT
	movq	%r15, %rdi
	call	gettext@PLT
	leaq	.LC26(%rip), %rdi
	movq	%rax, (%rsp)
	call	gettext@PLT
	movq	%rbx, %rdi
	movq	%rax, %r15
	call	gettext@PLT
	movq	(%rsp), %r8
	movq	%r15, %rcx
	leaq	.LC44(%rip), %rsi
	movq	%rax, %rdx
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	call	_ZL6countsv
	movl	$1, %edx
	movq	%r14, %rdi
	leaq	.LC45(%rip), %rsi
	call	setenv@PLT
	movq	%rbp, %rdi
	leaq	.LC17(%rip), %rsi
	call	bindtextdomain@PLT
	movq	%r12, %rsi
	movq	%rbp, %rdi
	call	bindtextdomain@PLT
	movq	%r13, %rsi
	movl	$5, %edi
	call	setlocale@PLT
	movq	%rbx, %rdi
	call	gettext@PLT
	movq	%rax, %rdi
	call	puts@PLT
	movq	%r14, %rdi
	call	unsetenv@PLT
	movq	%r13, %rsi
	movl	$5, %edi
	call	setlocale@PLT
	leaq	.LC17(%rip), %rsi
	movq	%rbp, %rdi
	call	bindtextdomain@PLT
	movq	%rbx, %rdi
	call	gettext@PLT
	movq	%rax, %rdi
	call	puts@PLT
	leaq	.LC46(%rip), %rsi
	movl	$6, %edi
	call	setlocale@PLT
	movq	%rbx, %rdi
	call	gettext@PLT
	movq	%rax, %rdi
	call	puts@PLT
	addq	$24, %rsp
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
.L51:
	.cfi_restore_state
	leaq	.LC24(%rip), %rdi
	call	puts@PLT
	jmp	.L42
.L52:
	leaq	.LC36(%rip), %rdi
	call	puts@PLT
	jmp	.L44
.L53:
	leaq	.LC39(%rip), %rdi
	call	puts@PLT
	jmp	.L45
.L54:
	leaq	.LC41(%rip), %rdi
	call	puts@PLT
	jmp	.L46
	.cfi_endproc
.LFE88:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	_ZZL6countsvE3all, @object
	.size	_ZZL6countsvE3all, 60
_ZZL6countsvE3all:
	.long	0
	.long	1
	.long	2
	.long	3
	.long	4
	.long	5
	.long	11
	.long	12
	.long	21
	.long	22
	.long	25
	.long	101
	.long	103
	.long	112
	.long	122
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC47:
	.string	"Content-Type: text/plain; charset=UTF-8\n"
	.section	.rodata.str1.1
.LC48:
	.string	"Heure"
	.section	.data.rel.ro.local,"aw"
	.align 32
	.type	_ZL5times, @object
	.size	_ZL5times, 48
_ZL5times:
	.quad	.LC2
	.quad	.LC47
	.long	0
	.long	40
	.quad	.LC21
	.quad	.LC48
	.long	4
	.long	5
	.section	.rodata.str1.1
.LC49:
	.string	"Ouvrir (CA)"
	.section	.data.rel.ro.local
	.align 32
	.type	_ZL8canadian, @object
	.size	_ZL8canadian, 48
_ZL8canadian:
	.quad	.LC2
	.quad	.LC47
	.long	0
	.long	40
	.quad	.LC21
	.quad	.LC49
	.long	4
	.long	11
	.section	.rodata.str1.8
	.align 8
.LC50:
	.string	"Content-Type: text/plain; charset=UTF-8\nPlural-Forms: nplurals=4; plural=(n%100==1 ? 1 : n%100==2 ? 2 : n%100==3 || n%100==4 ? 3 : 0);\n"
	.section	.rodata.str1.1
.LC51:
	.string	"Zapri"
	.section	.rodata
.LC52:
	.string	"one file"
	.string	"%d files"
	.align 8
.LC53:
	.string	"%d datotek"
	.string	"%d datoteka"
	.string	"%d datoteki"
	.string	"%d datoteke"
	.section	.data.rel.ro.local
	.align 32
	.type	_ZL7slovene, @object
	.size	_ZL7slovene, 72
_ZL7slovene:
	.quad	.LC2
	.quad	.LC50
	.long	0
	.long	135
	.quad	.LC26
	.quad	.LC51
	.long	5
	.long	5
	.quad	.LC52
	.quad	.LC53
	.long	17
	.long	46
	.section	.rodata.str1.8
	.align 8
.LC54:
	.string	"Content-Type: text/plain; charset=UTF-8\nPlural-Forms: nplurals=3; plural=(n==1 ? 0 : n%10>=2 && n%10<=4 && (n%100<10 || n%100>=20) ? 1 : 2);\n"
	.section	.rodata
.LC55:
	.string	"plik"
	.string	"%d pliki"
	.string	"%d plik\303\263w"
	.section	.data.rel.ro.local
	.align 32
	.type	_ZL6polish, @object
	.size	_ZL6polish, 48
_ZL6polish:
	.quad	.LC2
	.quad	.LC54
	.long	0
	.long	141
	.quad	.LC52
	.quad	.LC55
	.long	17
	.long	24
	.section	.rodata.str1.8
	.align 8
.LC56:
	.string	"Content-Type: text/plain; charset=UTF-8\nPlural-Forms: nplurals=2; plural=(n > 1);\n"
	.section	.rodata.str1.1
.LC57:
	.string	"Bonne \"journ\303\251e\"\n"
.LC58:
	.string	"Ouvrir"
.LC59:
	.string	"Ouverte"
	.section	.rodata
.LC60:
	.string	"un fichier"
	.string	"%d fichiers"
	.section	.data.rel.ro.local
	.align 32
	.type	_ZL6french, @object
	.size	_ZL6french, 120
_ZL6french:
	.quad	.LC2
	.quad	.LC56
	.long	0
	.long	82
	.quad	.LC25
	.quad	.LC57
	.long	11
	.long	17
	.quad	.LC21
	.quad	.LC58
	.long	4
	.long	6
	.quad	.LC30
	.quad	.LC59
	.long	9
	.long	7
	.quad	.LC52
	.quad	.LC60
	.long	17
	.long	22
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
