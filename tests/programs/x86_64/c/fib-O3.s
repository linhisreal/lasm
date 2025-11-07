# exit: 0
	.file	"fib.c"
	.text
	.p2align 4
	.type	fib, @function
fib:
.LFB3:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movq	%rdi, %r15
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
	subq	$200, %rsp
	.cfi_def_cfa_offset 256
	cmpq	$1, %rdi
	je	.L2
	leaq	-1(%rdi), %rax
	movq	%rdi, %r14
	xorl	%ebx, %ebx
	movq	%rax, %rdx
	andq	$-2, %rdx
	subq	%rdx, %r14
	movq	%r14, %r13
.L34:
	movq	%rax, %r12
	cmpq	%r13, %r15
	je	.L3
	subq	$2, %r15
	movq	%r12, %rdi
	xorl	%ebp, %ebp
	movq	%r15, %rax
	andq	$-2, %rax
	subq	%rax, %rdi
	movq	%r12, %rax
	movq	%rbx, %r12
	movq	%r15, %rbx
	movq	%rdi, 112(%rsp)
.L32:
	movq	112(%rsp), %rdi
	leaq	-1(%rax), %rdx
	movq	%rdx, %r15
	cmpq	%rdi, %rax
	je	.L4
	subq	$2, %rax
	movq	%r15, %rdi
	xorl	%r14d, %r14d
	movq	%rax, %rdx
	movq	%rax, 72(%rsp)
	andq	$-2, %rdx
	subq	%rdx, %rdi
	movq	%r15, %rdx
	movq	%r13, %r15
	movq	%r12, %r13
	movq	%rdi, 120(%rsp)
.L29:
	movq	120(%rsp), %rax
	leaq	-1(%rdx), %rsi
	movq	%rsi, %r8
	cmpq	%rax, %rdx
	je	.L5
	subq	$2, %rdx
	movq	%r8, %rax
	movq	%r14, 88(%rsp)
	xorl	%r12d, %r12d
	movq	%rdx, %rsi
	movq	%rdx, 96(%rsp)
	andq	$-2, %rsi
	movq	%rbp, 80(%rsp)
	movq	%r13, %rbp
	movq	%rbx, %r13
	subq	%rsi, %rax
	movq	%r15, %rbx
	movq	%rax, 128(%rsp)
.L26:
	movq	128(%rsp), %rax
	leaq	-1(%r8), %rsi
	movq	%rsi, %r10
	cmpq	%rax, %r8
	je	.L6
	leaq	-2(%r8), %rsi
	movq	%r10, %r15
	xorl	%r14d, %r14d
	movq	%rbx, %rdx
	movq	%rsi, %rcx
	movq	%rsi, 104(%rsp)
	movq	%rbp, %rsi
	andq	$-2, %rcx
	subq	%rcx, %r15
	movq	%r12, %rcx
	movq	%r13, %r12
	movq	%r10, %r13
.L23:
	leaq	-1(%r13), %r8
	movq	%r8, %rbx
	cmpq	%r15, %r13
	je	.L7
.L70:
	subq	$2, %r13
	movq	%r8, %r10
	xorl	%ebp, %ebp
	movq	%rdx, %r8
	movq	%r13, %rax
	movq	%r13, 8(%rsp)
	movq	%rbx, %rdx
	andq	$-2, %rax
	subq	%rax, %r10
	.p2align 4,,10
	.p2align 3
.L20:
	leaq	-1(%rdx), %rax
	movq	%rax, %rbx
	cmpq	%r10, %rdx
	je	.L8
	leaq	-2(%rdx), %rdi
	leaq	-5(%rdx), %r11
	movq	%rdi, %rax
	leaq	-4(%rdx), %r9
	leaq	-3(%rdx), %r13
	movq	%rbx, %rdx
	andq	$-2, %rax
	movq	%r9, 16(%rsp)
	movq	%r11, %r9
	subq	%rax, %rdx
	xorl	%eax, %eax
	movq	%rdx, 56(%rsp)
	movq	%rax, %r11
	movq	%r13, %rax
.L17:
	movq	56(%rsp), %rdx
	cmpq	%rdx, %rbx
	je	.L9
	movq	%rax, %rdx
	leaq	-4(%rbx), %r13
	movq	%rsi, 32(%rsp)
	movq	%rdi, %rsi
	andq	$-2, %rdx
	movq	%rcx, 40(%rsp)
	movq	%rax, %rcx
	subq	%rdx, %r13
	movq	16(%rsp), %rdx
	movq	%r12, 48(%rsp)
	movq	%rbx, %r12
	movq	%r13, 24(%rsp)
	leaq	-6(%rbx), %r13
	andq	$-2, %rdx
	movq	$0, (%rsp)
	subq	%rdx, %r13
	movq	%r13, 64(%rsp)
	movq	%r9, %r13
	leaq	2(%r13), %rdx
	cmpq	%r13, 24(%rsp)
	je	.L10
.L67:
	xorl	%ebx, %ebx
.L11:
	leaq	-1(%rdx), %rdi
	movq	%rsi, 184(%rsp)
	movq	%rcx, 176(%rsp)
	movq	%r9, 168(%rsp)
	movq	%r10, 160(%rsp)
	movq	%r8, 152(%rsp)
	movq	%r11, 144(%rsp)
	movq	%rdx, 136(%rsp)
	call	fib
	movq	136(%rsp), %rdx
	movq	144(%rsp), %r11
	addq	%rax, %rbx
	movq	152(%rsp), %r8
	movq	160(%rsp), %r10
	subq	$2, %rdx
	movq	168(%rsp), %r9
	movq	176(%rsp), %rcx
	cmpq	$1, %rdx
	movq	184(%rsp), %rsi
	jg	.L11
	movq	%r13, %rax
	andl	$1, %eax
	addq	%rbx, %rax
	addq	%rax, (%rsp)
	leaq	-2(%r13), %rax
	cmpq	%rax, 64(%rsp)
	je	.L66
	movq	%rax, %r13
	leaq	2(%r13), %rdx
	cmpq	%r13, 24(%rsp)
	jne	.L67
.L10:
	movq	(%rsp), %r13
	movq	%r12, %rbx
	movq	%rcx, %rax
	movq	%rsi, %rdi
	movq	40(%rsp), %rcx
	movq	32(%rsp), %rsi
	movq	48(%rsp), %r12
	addq	%r13, %rdx
.L13:
	subq	$2, %rbx
	addq	%rdx, %r11
	subq	$2, %rax
	subq	$2, %r9
	subq	$2, 16(%rsp)
	cmpq	$1, %rbx
	jne	.L17
	movq	%r11, %rax
	movq	%rdi, %rdx
	addq	$1, %rax
	addq	%rax, %rbp
	cmpq	$1, %rdi
	jne	.L20
	movq	8(%rsp), %r13
	movq	%r8, %rdx
	addq	$1, %rbp
.L71:
	addq	%rbp, %r14
	cmpq	$1, %r13
	jne	.L23
.L69:
	movq	%rsi, %rbp
	movq	104(%rsp), %rsi
	movq	%r12, %r13
	movq	%rdx, %rbx
	movq	%rcx, %r12
	addq	$1, %r14
.L22:
	movq	%rsi, %r8
	addq	%r14, %r12
	cmpq	$1, %rsi
	jne	.L26
	movq	%rbx, %r15
	movq	88(%rsp), %r14
	movq	%r13, %rbx
	movq	%rbp, %r13
	movq	96(%rsp), %rdx
	movq	80(%rsp), %rbp
	addq	$1, %r12
.L25:
	addq	%r12, %r14
	cmpq	$1, %rdx
	jne	.L29
	movq	72(%rsp), %rax
	addq	$1, %r14
	movq	%r13, %r12
	movq	%r15, %r13
	addq	%r14, %rbp
	cmpq	$1, %rax
	jne	.L32
.L72:
	movq	%rbx, %r15
	addq	$1, %rbp
	movq	%r12, %rbx
	addq	%rbp, %rbx
	cmpq	$1, %r15
	jne	.L68
.L55:
	leaq	1(%rbx), %r15
	jmp	.L2
	.p2align 4,,10
	.p2align 3
.L8:
	movq	8(%rsp), %r13
	addq	%rax, %rbp
	movq	%r8, %rdx
	addq	%rbp, %r14
	cmpq	$1, %r13
	je	.L69
	leaq	-1(%r13), %r8
	movq	%r8, %rbx
	cmpq	%r15, %r13
	jne	.L70
.L7:
	movq	%rsi, %rbp
	movq	%r12, %r13
	movq	104(%rsp), %rsi
	movq	%rdx, %rbx
	movq	%rcx, %r12
	addq	%r8, %r14
	jmp	.L22
	.p2align 4,,10
	.p2align 3
.L9:
	leaq	-1(%rbx,%r11), %rax
	movq	%rdi, %rdx
	addq	%rax, %rbp
	cmpq	$1, %rdi
	jne	.L20
	movq	8(%rsp), %r13
	movq	%r8, %rdx
	addq	$1, %rbp
	jmp	.L71
.L6:
	movq	%rbx, %r15
	movq	88(%rsp), %r14
	movq	%r13, %rbx
	movq	96(%rsp), %rdx
	movq	%rbp, %r13
	addq	%rsi, %r12
	movq	80(%rsp), %rbp
	jmp	.L25
	.p2align 4,,10
	.p2align 3
.L66:
	movq	(%rsp), %rdx
	movq	%r12, %rbx
	movq	%rcx, %rax
	movq	%rsi, %rdi
	movq	40(%rsp), %rcx
	movq	32(%rsp), %rsi
	movq	48(%rsp), %r12
	leaq	1(%rdx,%r13), %rdx
	jmp	.L13
.L5:
	movq	72(%rsp), %rax
	addq	%rsi, %r14
	movq	%r13, %r12
	movq	%r15, %r13
	addq	%r14, %rbp
	cmpq	$1, %rax
	jne	.L32
	jmp	.L72
.L3:
	leaq	(%rax,%rbx), %r15
.L2:
	addq	$200, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%r15, %rax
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
.L4:
	.cfi_restore_state
	movq	%rbx, %r15
	addq	%rdx, %rbp
	movq	%r12, %rbx
	addq	%rbp, %rbx
	cmpq	$1, %r15
	je	.L55
.L68:
	leaq	-1(%r15), %rax
	jmp	.L34
	.cfi_endproc
.LFE3:
	.size	fib, .-fib
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB4:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movl	$17, %r13d
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	xorl	%ebp, %ebp
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	leaq	2(%r13), %rbx
	subq	$40, %rsp
	.cfi_def_cfa_offset 80
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	cmpq	$-1, %r13
	je	.L74
.L84:
	xorl	%r12d, %r12d
.L75:
	leaq	-1(%rbx), %rdi
	subq	$2, %rbx
	call	fib
	addq	%rax, %r12
	cmpq	$1, %rbx
	jg	.L75
	movq	%r13, %rax
	subq	$2, %r13
	andl	$1, %eax
	leaq	2(%r13), %rbx
	addq	%r12, %rax
	addq	%rax, %rbp
	cmpq	$-1, %r13
	jne	.L84
.L74:
	movb	$10, 23(%rsp)
	leaq	1(%rbp), %rcx
	movl	$22, %edi
	movq	%rsp, %rsi
	movabsq	$-3689348814741910323, %r9
	.p2align 4,,10
	.p2align 3
.L77:
	movq	%rcx, %rax
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %r8
	addq	%r8, %r8
	subq	%r8, %rax
	movq	%rdi, %r8
	addl	$48, %eax
	movb	%al, (%rsi,%rdi)
	movq	%rcx, %rax
	subq	$1, %rdi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L77
	movslq	%r8d, %rdx
	movl	$1, %eax
	addq	%rdx, %rsi
	movl	$24, %edx
	movq	%rax, %rdi
	subl	%r8d, %edx
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L85
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
.L85:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE4:
	.size	main, .-main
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
