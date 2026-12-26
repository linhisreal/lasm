# exit: 134
	.file	"signals.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"told %d %d %d\n"
	.text
	.p2align 4
	.globl	told
	.type	told, @function
told:
.LFB1:
	.cfi_startproc
	endbr64
	xorl	%ecx, %ecx
	movl	(%rsi), %edx
	cmpl	$-6, 8(%rsi)
	movl	%edi, %esi
	sete	%cl
	leaq	.LC0(%rip), %rdi
	xorl	%eax, %eax
	jmp	printf@PLT
	.cfi_endproc
.LFE1:
	.size	told, .-told
	.section	.rodata.str1.1
.LC1:
	.string	""
.LC2:
	.string	"%*s> %d\n"
.LC3:
	.string	"%*s< %d\n"
	.text
	.p2align 4
	.globl	nested
	.type	nested, @function
nested:
.LFB0:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	leaq	.LC1(%rip), %rbp
	movl	%edi, %ecx
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rbp, %rdx
	movl	%edi, %ebx
	leaq	.LC2(%rip), %rdi
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	movl	level(%rip), %esi
	leal	1(%rsi), %eax
	addl	%esi, %esi
	movl	%eax, level(%rip)
	xorl	%eax, %eax
	call	printf@PLT
	cmpl	$10, %ebx
	je	.L8
.L5:
	movl	level(%rip), %eax
	movl	%ebx, %ecx
	movq	%rbp, %rdx
	leaq	.LC3(%rip), %rdi
	leal	-1(%rax), %esi
	xorl	%eax, %eax
	movl	%esi, level(%rip)
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	addl	%esi, %esi
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	jmp	printf@PLT
	.p2align 4,,10
	.p2align 3
.L8:
	.cfi_restore_state
	movl	raised(%rip), %eax
	leal	1(%rax), %edx
	movl	%edx, raised(%rip)
	cmpl	$1, %eax
	jg	.L5
	movl	$10, %edi
	call	raise@PLT
	movl	$12, %edi
	call	raise@PLT
	jmp	.L5
	.cfi_endproc
.LFE0:
	.size	nested, .-nested
	.section	.rodata.str1.1
.LC4:
	.string	"last %d\n"
	.text
	.p2align 4
	.globl	last
	.type	last, @function
last:
.LFB2:
	.cfi_startproc
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movl	%edi, %esi
	leaq	.LC4(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	jmp	fflush@PLT
	.cfi_endproc
.LFE2:
	.size	last, .-last
	.section	.rodata.str1.1
.LC5:
	.string	"%d %d\n"
.LC6:
	.string	"%d\n"
.LC7:
	.string	"%d"
.LC8:
	.string	" %d\n"
.LC9:
	.string	"%d %d %d\n"
.LC10:
	.string	"waiting %d %d %d\n"
.LC11:
	.string	"waiting %d\n"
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
	movl	$12, %edi
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	leaq	.LC5(%rip), %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	leaq	.LC6(%rip), %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	leaq	nested(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rbp, %rsi
	subq	$728, %rsp
	.cfi_def_cfa_offset 784
	movq	%fs:40, %rax
	movq	%rax, 712(%rsp)
	xorl	%eax, %eax
	leaq	400(%rsp), %r12
	call	signal@PLT
	movq	%rbp, %rsi
	movl	$10, %edi
	movq	%rax, %rbx
	call	signal@PLT
	xorl	%edx, %edx
	testq	%rbx, %rbx
	movq	%r14, %rdi
	sete	%dl
	xorl	%esi, %esi
	leaq	560(%rsp), %rbx
	testq	%rax, %rax
	sete	%sil
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbp, %rsi
	movl	$10, %edi
	call	signal@PLT
	xorl	%esi, %esi
	movq	%r13, %rdi
	cmpq	%rax, %rbp
	sete	%sil
	xorl	%eax, %eax
	call	printf@PLT
	movl	$10, %edi
	call	raise@PLT
	xorl	%eax, %eax
	movl	$18, %ecx
	movq	%rbx, %rdx
	leaq	408(%rsp), %rdi
	movq	%r12, %rsi
	rep stosq
	leaq	told(%rip), %rax
	movl	$12, %edi
	movl	$4, 536(%rsp)
	movq	%rax, 400(%rsp)
	call	sigaction@PLT
	leaq	.LC7(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%esi, %esi
	cmpq	%rbp, 560(%rsp)
	leaq	.LC8(%rip), %rdi
	sete	%sil
	xorl	%eax, %eax
	call	printf@PLT
	movl	$12, %edi
	call	raise@PLT
	xorl	%edx, %edx
	movq	%r12, %rsi
	movl	$12, %edi
	movl	$-2147483644, 536(%rsp)
	call	sigaction@PLT
	call	getpid@PLT
	movl	$12, %esi
	movl	%eax, %edi
	call	kill@PLT
	movq	%rbx, %rdx
	xorl	%esi, %esi
	movl	$12, %edi
	call	sigaction@PLT
	xorl	%esi, %esi
	leaq	16(%rsp), %rbx
	movq	%r13, %rdi
	cmpq	$0, 560(%rsp)
	sete	%sil
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbx, %rdi
	call	sigemptyset@PLT
	movq	%rbx, %rdi
	movl	$10, %esi
	call	sigaddset@PLT
	movq	%rbx, %rdi
	movl	$40, %esi
	call	sigaddset@PLT
	movq	%rbx, %rdi
	movl	$40, %esi
	call	sigismember@PLT
	movq	%rbx, %rdi
	movl	$11, %esi
	movl	%eax, %r15d
	call	sigismember@PLT
	movq	%rbx, %rdi
	movl	$10, %esi
	movl	%eax, %r12d
	call	sigismember@PLT
	leaq	.LC9(%rip), %r8
	movl	%r15d, %ecx
	movl	%r12d, %edx
	movq	%r8, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%esi, %esi
	movq	%rbx, %rdi
	call	sigaddset@PLT
	movl	%eax, %r12d
	call	__errno_location@PLT
	movl	%r12d, %esi
	movq	%r14, %rdi
	leaq	272(%rsp), %r12
	movl	(%rax), %edx
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbp, %rsi
	movl	$40, %edi
	call	signal@PLT
	xorl	%edx, %edx
	movq	%rbx, %rsi
	xorl	%edi, %edi
	call	sigprocmask@PLT
	movq	%r13, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movl	$10, %edi
	call	raise@PLT
	movl	$40, %edi
	call	raise@PLT
	movl	$10, %edi
	call	raise@PLT
	movq	%r12, %rdi
	call	sigpending@PLT
	movl	$40, %esi
	movq	%r12, %rdi
	call	sigismember@PLT
	movl	$11, %esi
	movq	%r12, %rdi
	movl	%eax, 12(%rsp)
	call	sigismember@PLT
	movl	$10, %esi
	movq	%r12, %rdi
	movl	%eax, %r15d
	call	sigismember@PLT
	movl	12(%rsp), %ecx
	movl	%r15d, %edx
	leaq	.LC10(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	leaq	144(%rsp), %r15
	call	printf@PLT
	movq	%rbx, %rdi
	movl	$40, %esi
	call	sigdelset@PLT
	movq	%r15, %rdx
	movq	%rbx, %rsi
	movl	$1, %edi
	call	sigprocmask@PLT
	movl	$40, %esi
	movq	%r15, %rdi
	call	sigismember@PLT
	movl	$10, %esi
	movq	%r15, %rdi
	movl	%eax, %ebx
	call	sigismember@PLT
	movl	%ebx, %edx
	movq	%r14, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movl	$1, %esi
	movl	$40, %edi
	call	signal@PLT
	movq	%r12, %rdi
	call	sigpending@PLT
	movl	$40, %esi
	movq	%r12, %rdi
	call	sigismember@PLT
	leaq	.LC11(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbp, %rsi
	movl	$9, %edi
	call	signal@PLT
	movq	%rax, %rbx
	call	__errno_location@PLT
	xorl	%esi, %esi
	cmpq	$-1, %rbx
	movq	%r14, %rdi
	movl	(%rax), %edx
	sete	%sil
	xorl	%eax, %eax
	call	printf@PLT
	movl	$99, %edi
	call	raise@PLT
	xorl	%edi, %edi
	movl	%eax, %ebp
	call	raise@PLT
	movl	$17, %edi
	movl	%eax, %ebx
	call	raise@PLT
	leaq	.LC9(%rip), %r8
	movl	%ebp, %ecx
	movl	%ebx, %edx
	movq	%r8, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movl	$1, %esi
	movl	$15, %edi
	call	signal@PLT
	movl	$15, %edi
	call	raise@PLT
	movq	%r13, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	leaq	last(%rip), %rsi
	movl	$6, %edi
	call	signal@PLT
	call	abort@PLT
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.globl	raised
	.bss
	.align 4
	.type	raised, @object
	.size	raised, 4
raised:
	.zero	4
	.globl	level
	.align 4
	.type	level, @object
	.size	level, 4
level:
	.zero	4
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
