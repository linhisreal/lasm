# exit: 6
	.file	"host.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%s: "
.LC1:
	.string	"[%s] %d-%d-%d %d:%d:%d %d %d\n"
.LC2:
	.string	"no"
	.text
	.p2align 4
	.type	show, @function
show:
.LFB0:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pxor	%xmm0, %xmm0
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rsi, %rbx
	subq	$72, %rsp
	.cfi_def_cfa_offset 96
	movq	%fs:40, %rax
	movq	%rax, 56(%rsp)
	xorl	%eax, %eax
	movups	%xmm0, 36(%rsp)
	movq	%rsp, %rdx
	movd	unset(%rip), %xmm0
	movl	$0, 52(%rsp)
	pshufd	$0, %xmm0, %xmm1
	movd	%xmm0, 32(%rsp)
	movaps	%xmm1, (%rsp)
	movaps	%xmm1, 16(%rsp)
	call	strptime@PLT
	movq	%rbx, %rsi
	leaq	.LC0(%rip), %rdi
	movq	%rax, %rbp
	xorl	%eax, %eax
	call	printf@PLT
	testq	%rbp, %rbp
	je	.L2
	movl	28(%rsp), %eax
	movq	%rbp, %rsi
	leaq	.LC1(%rip), %rdi
	pushq	%rax
	.cfi_def_cfa_offset 104
	movl	32(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 112
	movl	16(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 120
	movl	28(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 128
	movl	40(%rsp), %r9d
	xorl	%eax, %eax
	movl	44(%rsp), %r8d
	movl	48(%rsp), %ecx
	movl	52(%rsp), %edx
	call	printf@PLT
	addq	$32, %rsp
	.cfi_def_cfa_offset 96
.L1:
	movq	56(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L7
	addq	$72, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L2:
	.cfi_restore_state
	leaq	.LC2(%rip), %rdi
	call	puts@PLT
	jmp	.L1
.L7:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE0:
	.size	show, .-show
	.section	.rodata.str1.1
.LC3:
	.string	"%Y-%m-%d %H:%M:%S"
.LC4:
	.string	"2024-02-29 23:59:58 rest"
.LC5:
	.string	"%FT%R"
.LC6:
	.string	"2024-02-29T01:02"
.LC7:
	.string	"%a, %d %b %Y %T"
.LC8:
	.string	"Tue, 05 Mar 2019 07:08:09"
.LC9:
	.string	"%A %B %d %y"
.LC10:
	.string	"Wednesday December 31 99"
.LC11:
	.string	"%I:%M:%S %p"
.LC12:
	.string	"12:30:15 AM"
.LC13:
	.string	"%I %p"
.LC14:
	.string	"11 pm"
.LC15:
	.string	"%j %Y"
.LC16:
	.string	"60 2023"
.LC17:
	.string	"%D"
.LC18:
	.string	"03/04/05"
.LC19:
	.string	" %e%% %k"
.LC20:
	.string	"  7%  8"
.LC21:
	.string	"%c"
.LC22:
	.string	"Thu Jan  1 00:00:00 1970"
.LC23:
	.string	"%m"
.LC24:
	.string	"13"
.LC25:
	.string	"%Y/%d"
.LC26:
	.string	"2024/x"
.LC27:
	.string	"%C %y"
.LC28:
	.string	"20 69"
.LC29:
	.string	"%h%n%d"
.LC30:
	.string	"May 9"
.LC31:
	.string	"%e"
.LC32:
	.string	"7"
.LC33:
	.string	"%U %Y"
.LC34:
	.string	"30 1999"
.LC35:
	.string	"%y"
.LC36:
	.string	"31"
.LC37:
	.string	"%Y %W %u"
.LC38:
	.string	"2020 10 3"
.LC39:
	.string	"%d %s\n"
.LC40:
	.string	"%u %u %u\n"
.LC41:
	.string	"%x %x\n"
.LC42:
	.string	"/dev/null"
.LC43:
	.string	"%d %d\n"
.LC44:
	.string	"/tmp/lasm-host"
.LC45:
	.string	"0123456789"
.LC46:
	.string	"%d "
.LC47:
	.string	"%d %d %d\n"
.LC48:
	.string	"%d\n"
.LC49:
	.string	"w"
.LC50:
	.string	"/dev/full"
.LC51:
	.string	"%d"
.LC52:
	.string	"file"
.LC53:
	.string	"done"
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
	leaq	.LC3(%rip), %rsi
	leaq	.LC4(%rip), %rdi
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	leaq	.LC43(%rip), %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	leaq	.LC29(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	leaq	.LC30(%rip), %rbx
	subq	$440, %rsp
	.cfi_def_cfa_offset 496
	movq	%fs:40, %rax
	movq	%rax, 424(%rsp)
	xorl	%eax, %eax
	leaq	400(%rsp), %r12
	call	show
	leaq	.LC5(%rip), %rsi
	leaq	.LC6(%rip), %rdi
	call	show
	leaq	.LC7(%rip), %rsi
	leaq	.LC8(%rip), %rdi
	call	show
	leaq	.LC9(%rip), %rsi
	leaq	.LC10(%rip), %rdi
	call	show
	leaq	.LC11(%rip), %rsi
	leaq	.LC12(%rip), %rdi
	call	show
	leaq	.LC13(%rip), %rsi
	leaq	.LC14(%rip), %rdi
	call	show
	leaq	.LC15(%rip), %rsi
	leaq	.LC16(%rip), %rdi
	call	show
	leaq	.LC17(%rip), %rsi
	leaq	.LC18(%rip), %rdi
	call	show
	leaq	.LC19(%rip), %rsi
	leaq	.LC20(%rip), %rdi
	call	show
	leaq	.LC21(%rip), %rsi
	leaq	.LC22(%rip), %rdi
	call	show
	leaq	.LC23(%rip), %rsi
	leaq	.LC24(%rip), %rdi
	call	show
	leaq	.LC25(%rip), %rsi
	leaq	.LC26(%rip), %rdi
	call	show
	leaq	.LC27(%rip), %rsi
	leaq	.LC28(%rip), %rdi
	call	show
	movq	%rbp, %rsi
	movq	%rbx, %rdi
	call	show
	leaq	.LC31(%rip), %rsi
	leaq	.LC32(%rip), %rdi
	movl	$0, unset(%rip)
	call	show
	movq	%rbp, %rsi
	movq	%rbx, %rdi
	movq	%rsp, %rbx
	call	show
	leaq	.LC33(%rip), %rsi
	leaq	.LC34(%rip), %rdi
	call	show
	leaq	.LC35(%rip), %rsi
	leaq	.LC36(%rip), %rdi
	call	show
	leaq	.LC37(%rip), %rsi
	leaq	.LC38(%rip), %rdi
	call	show
	movq	%rbx, %rdi
	call	uname@PLT
	movq	%rbx, %rdx
	leaq	.LC39(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	call	getgid@PLT
	movl	%eax, %ebp
	call	geteuid@PLT
	movl	%eax, %ebx
	call	getuid@PLT
	movl	%ebp, %ecx
	movl	%ebx, %edx
	leaq	.LC40(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	leaq	.LC44(%rip), %rbp
	call	printf@PLT
	movl	$4660, %edi
	call	ntohs@PLT
	movl	$16909060, %edi
	movl	%eax, %ebx
	call	htonl@PLT
	movzwl	%bx, %edx
	leaq	.LC41(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movl	$2, %esi
	leaq	.LC42(%rip), %rdi
	xorl	%eax, %eax
	call	open@PLT
	movl	%eax, %edi
	call	isatty@PLT
	movl	%eax, %ebx
	call	__errno_location@PLT
	movl	%ebx, %esi
	movq	%r13, %rdi
	movl	(%rax), %edx
	xorl	%eax, %eax
	call	printf@PLT
	movl	$384, %edx
	movq	%rbp, %rdi
	xorl	%eax, %eax
	movl	$66, %esi
	call	open@PLT
	movl	$10, %edx
	leaq	.LC45(%rip), %rsi
	movl	%eax, %edi
	movl	%eax, %ebx
	call	write@PLT
	leaq	.LC46(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	movl	$2, %esi
	movl	%ebx, %edi
	movaps	%xmm0, 400(%rsp)
	movl	$0, 416(%rsp)
	call	flock@PLT
	movl	%ebx, %edi
	movl	%eax, %r15d
	call	fsync@PLT
	movl	$20, %r8d
	movq	%r12, %rsi
	movl	%ebx, %edi
	movl	$3, %ecx
	movl	$4, %edx
	movl	%eax, %r14d
	call	__pread_chk@PLT
	movl	%r15d, %ecx
	movl	%r14d, %edx
	leaq	.LC47(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r12, %rdi
	call	puts@PLT
	movl	%ebx, %edi
	call	close@PLT
	movl	$4, %esi
	movq	%rbp, %rdi
	call	truncate@PLT
	xorl	%esi, %esi
	movq	%rbp, %rdi
	call	__open_2@PLT
	xorl	%ecx, %ecx
	movl	$20, %edx
	movq	%r12, %rsi
	movl	%eax, %edi
	movl	%eax, %ebx
	leaq	.LC48(%rip), %r12
	call	pread@PLT
	movq	%r12, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movl	%ebx, %edi
	call	close@PLT
	movq	%rbp, %rdi
	call	unlink@PLT
	leaq	.LC49(%rip), %rsi
	leaq	.LC50(%rip), %rdi
	call	fopen@PLT
	movq	%rax, %rdi
	movq	%rax, %rbx
	call	fileno@PLT
	movl	%eax, %edi
	call	isatty@PLT
	xorl	%esi, %esi
	testq	%rbx, %rbx
	movq	%r13, %rdi
	setne	%sil
	movl	%eax, %edx
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbx, %rdi
	call	fclose@PLT
	movq	program_invocation_short_name(%rip), %rdi
	xorl	%esi, %esi
	testq	%rdi, %rdi
	je	.L9
	movq	__progname(%rip), %rsi
	call	strcmp@PLT
	xorl	%esi, %esi
	testl	%eax, %eax
	sete	%sil
.L9:
	movq	%r12, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	movl	$5, %esi
	leaq	.LC51(%rip), %rdi
	xorl	%eax, %eax
	call	warnx@PLT
	call	__errno_location@PLT
	leaq	.LC52(%rip), %rdi
	movl	$2, (%rax)
	xorl	%eax, %eax
	call	warn@PLT
	leaq	.LC53(%rip), %rsi
	movl	$6, %edi
	xorl	%eax, %eax
	call	errx@PLT
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.data
	.align 4
	.type	unset, @object
	.size	unset, 4
unset:
	.long	-1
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
