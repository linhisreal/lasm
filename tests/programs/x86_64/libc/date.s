	.file	"date.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%d-%d-%d %d:%d:%d %d %d %d\n"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC1:
	.string	"%a %A %b %B %C %d %D %e %F %g %G %H %I %j %k %l %m %M %p %P %r"
	.align 8
.LC2:
	.string	"%R %s %S %T %u %U %V %w %W %x %X %y %Y %z %% %c"
	.section	.rodata.str1.1
.LC5:
	.string	"%ld %s"
.LC6:
	.string	"%s"
	.section	.rodata.str1.8
	.align 8
.LC7:
	.string	"[%-d|%_m|%5Y|%^a|%#p|%010j|%Ey]"
	.section	.rodata.str1.1
.LC8:
	.string	"%d"
.LC9:
	.string	"%Y"
.LC10:
	.string	" %s %d\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB0:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	leaq	.LC0(%rip), %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	leaq	.LC1(%rip), %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	leaq	times.0(%rip), %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	leaq	64(%r12), %r15
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$280, %rsp
	.cfi_def_cfa_offset 336
	movq	%fs:40, %rax
	movq	%rax, 264(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %rbp
	leaq	64(%rsp), %rbx
	.p2align 4,,10
	.p2align 3
.L2:
	movq	%r12, %rdi
	call	gmtime@PLT
	movq	%rbp, %rdi
	movdqu	(%rax), %xmm1
	movaps	%xmm1, (%rsp)
	movdqu	16(%rax), %xmm2
	movaps	%xmm2, 16(%rsp)
	movdqu	32(%rax), %xmm3
	movaps	%xmm3, 32(%rsp)
	movq	48(%rax), %rax
	movq	%rax, 48(%rsp)
	call	timegm@PLT
	cmpq	%rax, (%r12)
	movq	%r14, %rdi
	sete	%al
	addq	$8, %r12
	movzbl	%al, %eax
	pushq	%rax
	.cfi_def_cfa_offset 344
	movl	36(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 352
	movl	40(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 360
	movl	24(%rsp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 368
	movl	36(%rsp), %r9d
	xorl	%eax, %eax
	movl	40(%rsp), %r8d
	movl	44(%rsp), %ecx
	movl	48(%rsp), %edx
	movl	52(%rsp), %esi
	call	printf@PLT
	addq	$32, %rsp
	.cfi_def_cfa_offset 336
	movq	%rbp, %rcx
	movq	%r13, %rdx
	movl	$200, %esi
	movq	%rbx, %rdi
	call	strftime@PLT
	movq	%rbx, %rdi
	call	puts@PLT
	movq	%rbp, %rcx
	movl	$200, %esi
	movq	%rbx, %rdi
	leaq	.LC2(%rip), %rdx
	call	strftime@PLT
	movq	%rbx, %rdi
	call	puts@PLT
	cmpq	%r12, %r15
	jne	.L2
	pxor	%xmm0, %xmm0
	movq	.LC4(%rip), %rax
	movq	%rbp, %rdi
	movups	%xmm0, 24(%rsp)
	movups	%xmm0, 40(%rsp)
	movdqa	.LC3(%rip), %xmm0
	movq	%rax, 16(%rsp)
	movaps	%xmm0, (%rsp)
	call	mktime@PLT
	movq	%rbp, %rdi
	movq	%rax, %r12
	call	asctime@PLT
	movq	%r12, %rsi
	leaq	.LC5(%rip), %rdi
	leaq	24+times.0(%rip), %r12
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r12, %rdi
	call	ctime@PLT
	leaq	.LC6(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbp, %rsi
	movq	%r12, %rdi
	call	localtime_r@PLT
	movq	%rbp, %rcx
	movl	$200, %esi
	movq	%rbx, %rdi
	leaq	.LC7(%rip), %rdx
	call	strftime@PLT
	leaq	.LC8(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	leaq	60(%rsp), %rdi
	movl	$4, %esi
	movq	%rbp, %rcx
	leaq	.LC9(%rip), %rdx
	call	strftime@PLT
	movq	%rbx, %rsi
	leaq	.LC10(%rip), %rdi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	printf@PLT
	movq	264(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L7
	addq	$280, %rsp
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
.L7:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	times.0, @object
	.size	times.0, 64
times.0:
	.quad	0
	.quad	-1
	.quad	951782400
	.quad	1709210096
	.quad	1735603200
	.quad	2147483647
	.quad	-2147483648
	.quad	-1234567890
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC3:
	.long	75
	.long	-3
	.long	50
	.long	31
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC4:
	.long	13
	.long	123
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
