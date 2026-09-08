	.file	"places.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC1:
	.string	"TZ"
.LC2:
	.string	"%s: %s %s %ld %d\n"
.LC3:
	.string	"%Y-%m-%d %H:%M:%S %Z %z %j"
.LC4:
	.string	" "
.LC5:
	.string	"%s %s %d"
.LC6:
	.string	" %s %s %ld\n"
.LC8:
	.string	" %lld"
.LC9:
	.string	""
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
	leaq	tzname(%rip), %r15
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
	leaq	zones(%rip), %rbx
	subq	$184, %rsp
	.cfi_def_cfa_offset 240
	movq	%fs:40, %rax
	movq	%rax, 168(%rsp)
	xorl	%eax, %eax
	leaq	16(%rsp), %r12
	leaq	80(%rsp), %rbp
	.p2align 4,,10
	.p2align 3
.L8:
	movq	(%rbx), %r13
	movl	$1, %edx
	leaq	.LC1(%rip), %rdi
	leaq	times(%rip), %r14
	movq	%r13, %rsi
	call	setenv@PLT
	call	tzset@PLT
	movl	daylight(%rip), %eax
	movq	(%r15), %rdx
	movq	%r13, %rsi
	movq	timezone(%rip), %r8
	movq	8+tzname(%rip), %rcx
	leaq	.LC2(%rip), %rdi
	testl	%eax, %eax
	setne	%r9b
	xorl	%eax, %eax
	movzbl	%r9b, %r9d
	call	printf@PLT
	.p2align 4,,10
	.p2align 3
.L2:
	movq	(%r14), %rax
	movq	%r12, %rdi
	addq	$8, %r14
	movq	%rax, 16(%rsp)
	call	localtime@PLT
	leaq	.LC3(%rip), %rdx
	movl	$80, %esi
	movq	%rbp, %rdi
	movq	%rax, %r13
	movq	%rax, %rcx
	call	strftime@PLT
	movl	32(%r13), %ecx
	movq	%rbp, %rdx
	xorl	%eax, %eax
	leaq	.LC4(%rip), %rsi
	leaq	.LC5(%rip), %rdi
	call	printf@PLT
	movq	(%r15), %rsi
	xorl	%eax, %eax
	movq	timezone(%rip), %rcx
	movq	8+tzname(%rip), %rdx
	leaq	.LC6(%rip), %rdi
	call	printf@PLT
	leaq	176+times(%rip), %rax
	cmpq	%rax, %r14
	jne	.L2
	movq	%rbx, 8(%rsp)
	leaq	dates(%rip), %r13
	movl	$10, %esi
	xorl	%eax, %eax
	movq	.LC0(%rip), %xmm0
	movl	$2, %ecx
	movl	$30, %edx
	.p2align 4,,10
	.p2align 3
.L3:
	movl	$-1, %r14d
	movq	%r13, %rbx
.L7:
	movq	.LC7(%rip), %xmm2
	pxor	%xmm1, %xmm1
	movq	%r12, %rdi
	movl	%esi, 28(%rsp)
	movups	%xmm1, 40(%rsp)
	paddd	%xmm2, %xmm0
	movl	%eax, 16(%rsp)
	movl	%edx, 20(%rsp)
	movl	%ecx, 24(%rsp)
	movl	%r14d, 48(%rsp)
	movups	%xmm1, 56(%rsp)
	movq	%xmm0, 32(%rsp)
	call	mktime@PLT
	leaq	.LC8(%rip), %rdi
	movq	%rax, %r13
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	cmpq	$-1, %r13
	je	.L4
	movq	%r12, %rcx
	leaq	.LC3(%rip), %rdx
	movl	$80, %esi
	movq	%rbp, %rdi
	call	strftime@PLT
	movl	48(%rsp), %ecx
	movq	%rbp, %rdx
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rsi
	leaq	.LC5(%rip), %rdi
	call	printf@PLT
.L4:
	movl	$10, %edi
	addl	$1, %r14d
	call	putchar@PLT
	cmpl	$2, %r14d
	je	.L17
	movq	(%rbx), %xmm0
	movl	20(%rbx), %eax
	movl	16(%rbx), %edx
	movl	12(%rbx), %ecx
	movl	8(%rbx), %esi
	pshufd	$225, %xmm0, %xmm0
	jmp	.L7
	.p2align 4,,10
	.p2align 3
.L17:
	movq	%rbx, %r13
	leaq	216+dates(%rip), %rax
	addq	$24, %r13
	cmpq	%rax, %r13
	je	.L6
	movq	0(%r13), %xmm0
	movl	20(%r13), %eax
	movl	16(%r13), %edx
	movl	12(%r13), %ecx
	movl	8(%r13), %esi
	pshufd	$225, %xmm0, %xmm0
	jmp	.L3
	.p2align 4,,10
	.p2align 3
.L6:
	movq	8(%rsp), %rbx
	leaq	128+zones(%rip), %rax
	addq	$8, %rbx
	cmpq	%rax, %rbx
	jne	.L8
	movq	168(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L18
	addq	$184, %rsp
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
.L18:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	dates, @object
	.size	dates, 216
dates:
	.long	2024
	.long	3
	.long	10
	.long	2
	.long	30
	.long	0
	.long	2024
	.long	7
	.long	4
	.long	12
	.long	0
	.long	0
	.long	2024
	.long	1
	.long	31
	.long	23
	.long	59
	.long	59
	.long	2011
	.long	12
	.long	30
	.long	12
	.long	0
	.long	0
	.long	1969
	.long	7
	.long	20
	.long	20
	.long	17
	.long	40
	.long	1995
	.long	14
	.long	40
	.long	25
	.long	61
	.long	61
	.long	1943
	.long	6
	.long	1
	.long	0
	.long	0
	.long	0
	.long	2024
	.long	3
	.long	31
	.long	1
	.long	30
	.long	0
	.long	2090
	.long	7
	.long	1
	.long	0
	.long	0
	.long	0
	.align 32
	.type	times, @object
	.size	times, 176
times:
	.quad	-2147483648
	.quad	-1633280400
	.quad	-1000000000
	.quad	-880218000
	.quad	0
	.quad	9972000
	.quad	120000000
	.quad	467596800
	.quad	828234000
	.quad	1000000000
	.quad	1111885199
	.quad	1325239200
	.quad	1325325600
	.quad	1552201199
	.quad	1552201200
	.quad	1583000000
	.quad	1711846800
	.quad	1720000000
	.quad	1730611799
	.quad	1730615400
	.quad	2000000000
	.quad	2147483647
	.section	.rodata.str1.1
.LC11:
	.string	"America/New_York"
.LC12:
	.string	"Europe/London"
.LC13:
	.string	"Europe/Dublin"
.LC14:
	.string	"Asia/Ho_Chi_Minh"
.LC15:
	.string	"Asia/Kolkata"
.LC16:
	.string	"Australia/Lord_Howe"
.LC17:
	.string	"America/Sao_Paulo"
.LC18:
	.string	"Africa/Casablanca"
.LC19:
	.string	"Pacific/Apia"
.LC20:
	.string	":Asia/Tokyo"
.LC21:
	.string	"EST5EDT"
.LC22:
	.string	"UTC"
.LC23:
	.string	"Etc/GMT+5"
.LC24:
	.string	"Asia/Tehran"
.LC25:
	.string	"America/St_Johns"
.LC26:
	.string	"/no/such/file"
	.section	.data.rel.ro.local,"aw"
	.align 32
	.type	zones, @object
	.size	zones, 128
zones:
	.quad	.LC11
	.quad	.LC12
	.quad	.LC13
	.quad	.LC14
	.quad	.LC15
	.quad	.LC16
	.quad	.LC17
	.quad	.LC18
	.quad	.LC19
	.quad	.LC20
	.quad	.LC21
	.quad	.LC22
	.quad	.LC23
	.quad	.LC24
	.quad	.LC25
	.quad	.LC26
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	3
	.long	2024
	.align 8
.LC7:
	.long	-1
	.long	-1900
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
