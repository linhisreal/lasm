	.file	"zones.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"TZ"
.LC1:
	.string	"%s: %s %s %ld %d\n"
.LC2:
	.string	"%Y-%m-%d %H:%M:%S %Z %z %j"
.LC3:
	.string	" "
.LC4:
	.string	"%s %s %d\n"
.LC5:
	.string	"  %lld"
.LC6:
	.string	" %d %d\n"
.LC8:
	.string	""
.LC9:
	.string	"  %d\n"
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
	leaq	112+times(%rip), %r15
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	leaq	.LC2(%rip), %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$200, %rsp
	.cfi_def_cfa_offset 256
	movq	%fs:40, %rax
	movq	%rax, 184(%rsp)
	leaq	zones(%rip), %rax
	leaq	24(%rsp), %r14
	leaq	32(%rsp), %rbp
	leaq	96(%rsp), %rbx
	movq	%rax, 8(%rsp)
	.p2align 4,,10
	.p2align 3
.L3:
	movq	8(%rsp), %rax
	movl	$1, %edx
	leaq	.LC0(%rip), %rdi
	movq	(%rax), %r12
	movq	%r12, %rsi
	call	setenv@PLT
	call	tzset@PLT
	movl	daylight(%rip), %eax
	movq	timezone(%rip), %r8
	movq	%r12, %rsi
	movq	8+tzname(%rip), %rcx
	leaq	.LC1(%rip), %rdi
	leaq	times(%rip), %r12
	testl	%eax, %eax
	leaq	tzname(%rip), %rax
	setne	%r9b
	movq	(%rax), %rdx
	xorl	%eax, %eax
	movzbl	%r9b, %r9d
	call	printf@PLT
	.p2align 4,,10
	.p2align 3
.L2:
	movq	(%r12), %rax
	movq	%r14, %rdi
	addq	$8, %r12
	movq	%rax, 24(%rsp)
	call	localtime@PLT
	movq	%rbp, %rcx
	movq	%r13, %rdx
	movl	$80, %esi
	movdqu	(%rax), %xmm0
	movq	%rbx, %rdi
	movaps	%xmm0, 32(%rsp)
	movdqu	16(%rax), %xmm1
	movaps	%xmm1, 48(%rsp)
	movdqu	32(%rax), %xmm2
	movaps	%xmm2, 64(%rsp)
	movq	48(%rax), %rax
	movq	%rax, 80(%rsp)
	call	strftime@PLT
	movl	64(%rsp), %ecx
	movq	%rbx, %rdx
	xorl	%eax, %eax
	leaq	.LC3(%rip), %rsi
	leaq	.LC4(%rip), %rdi
	call	printf@PLT
	movq	%rbp, %rdi
	addl	$5, 48(%rsp)
	movl	$0, 64(%rsp)
	call	mktime@PLT
	leaq	.LC5(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movl	64(%rsp), %edx
	movl	40(%rsp), %esi
	xorl	%eax, %eax
	leaq	.LC6(%rip), %rdi
	call	printf@PLT
	cmpq	%r12, %r15
	jne	.L2
	movdqa	.LC7(%rip), %xmm4
	pxor	%xmm3, %xmm3
	movq	%rbp, %rdi
	movq	$0, 80(%rsp)
	movaps	%xmm3, 48(%rsp)
	movaps	%xmm3, 32(%rsp)
	movaps	%xmm3, 64(%rsp)
	movups	%xmm4, 36(%rsp)
	movl	$124, 52(%rsp)
	movl	$-1, 64(%rsp)
	call	mktime@PLT
	leaq	.LC5(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbp, %rcx
	movq	%r13, %rdx
	movl	$80, %esi
	movq	%rbx, %rdi
	call	strftime@PLT
	movl	64(%rsp), %ecx
	movq	%rbx, %rdx
	xorl	%eax, %eax
	leaq	.LC8(%rip), %rsi
	leaq	.LC4(%rip), %rdi
	call	printf@PLT
	movq	%r14, %rdi
	movq	$1720000000, 24(%rsp)
	call	gmtime@PLT
	leaq	.LC9(%rip), %rdi
	movl	8(%rax), %esi
	xorl	%eax, %eax
	call	printf@PLT
	addq	$8, 8(%rsp)
	movq	8(%rsp), %rax
	leaq	96+zones(%rip), %rcx
	cmpq	%rcx, %rax
	jne	.L3
	movq	184(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L9
	addq	$200, %rsp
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
.L9:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	times, @object
	.size	times, 112
times:
	.quad	0
	.quad	951782400
	.quad	1111885199
	.quad	1111885200
	.quad	1711846799
	.quad	1711846800
	.quad	1710053999
	.quad	1710054000
	.quad	1730005200
	.quad	1730611799
	.quad	1730615400
	.quad	1712415600
	.quad	1728144000
	.quad	2000000000
	.section	.rodata.str1.1
.LC11:
	.string	"UTC0"
.LC12:
	.string	"EST5EDT,M3.2.0,M11.1.0"
.LC13:
	.string	"CET-1CEST,M3.5.0,M10.5.0/3"
.LC14:
	.string	"AEST-10AEDT,M10.1.0,M4.1.0/3"
.LC15:
	.string	"<+0330>-3:30"
.LC16:
	.string	"NZST-12NZDT,M9.5.0,M4.1.0/3"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC17:
	.string	"<-03>3<-02>,M3.5.0/-2,M10.5.0/-1"
	.section	.rodata.str1.1
.LC18:
	.string	"GMT0BST,M3.5.0/1,M10.5.0"
	.section	.rodata.str1.8
	.align 8
.LC19:
	.string	"ABC5:15:30DEF3,J60/0,300/12:30"
	.section	.rodata.str1.1
.LC20:
	.string	":IST-5:30"
.LC21:
	.string	"9bad"
.LC22:
	.string	"Foo/Bar"
	.section	.data.rel.ro.local,"aw"
	.align 32
	.type	zones, @object
	.size	zones, 96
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
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC7:
	.long	30
	.long	12
	.long	32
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
