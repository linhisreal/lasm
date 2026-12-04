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
	movq	%rdi, %rbp
	movq	%rax, %rdx
	andq	$-2, %rdx
	subq	%rdx, %r14
	movq	%r14, %r13
.L34:
	movq	%rax, %r12
	cmpq	%r13, %rbp
	je	.L3
	subq	$2, %rbp
	movq	%r12, %rdi
	movq	%rbx, 80(%rsp)
	xorl	%r15d, %r15d
	movq	%rbp, %rax
	movq	%rbp, %rbx
	movq	%r13, %rbp
	andq	$-2, %rax
	subq	%rax, %rdi
	movq	%r12, %rax
	movq	%rdi, 128(%rsp)
.L32:
	movq	128(%rsp), %rdi
	leaq	-1(%rax), %rdx
	movq	%rdx, %r13
	cmpq	%rdi, %rax
	je	.L4
	subq	$2, %rax
	movq	%r13, %rdi
	xorl	%r14d, %r14d
	movq	%rax, %rdx
	movq	%rax, %rcx
	movq	%rbx, %rax
	movq	%r15, %rbx
	andq	$-2, %rdx
	movq	%rax, %r15
	subq	%rdx, %rdi
	movq	%rdi, 120(%rsp)
.L29:
	leaq	-1(%r13), %rdx
	movq	%rdx, %r8
	cmpq	%r13, 120(%rsp)
	je	.L5
	subq	$2, %r13
	movq	%rdx, %rax
	movq	%r14, 88(%rsp)
	xorl	%r12d, %r12d
	movq	%r13, %rsi
	movq	%rbp, 96(%rsp)
	movq	%rcx, %rdi
	movq	%rbx, %rbp
	andq	$-2, %rsi
	movq	%r13, %rbx
	movq	%r15, %r13
	subq	%rsi, %rax
	movq	%rax, 112(%rsp)
.L26:
	leaq	-1(%r8), %rsi
	movq	%rsi, %r10
	cmpq	%r8, 112(%rsp)
	je	.L6
	leaq	-2(%r8), %rsi
	movq	%r10, %r15
	xorl	%r14d, %r14d
	movq	%rdi, %r11
	movq	%rsi, %rcx
	movq	%rsi, 104(%rsp)
	movq	%rbx, %rdx
	movq	%rbp, %rsi
	andq	$-2, %rcx
	subq	%rcx, %r15
	movq	%r12, %rcx
	movq	%r13, %r12
	movq	%r10, %r13
.L23:
	leaq	-1(%r13), %r8
	cmpq	%r13, %r15
	je	.L7
.L70:
	subq	$2, %r13
	movq	%r8, %r10
	xorl	%ebp, %ebp
	movq	%rdx, %rdi
	movq	%r13, %rax
	movq	%r13, 8(%rsp)
	andq	$-2, %rax
	subq	%rax, %r10
	movq	%r10, 32(%rsp)
	movq	%rcx, %r10
	movq	%r8, %rcx
	.p2align 4,,10
	.p2align 3
.L20:
	leaq	-1(%rcx), %rax
	movq	%rax, %rbx
	cmpq	%rcx, 32(%rsp)
	je	.L8
	leaq	-2(%rcx), %r8
	leaq	-4(%rcx), %rdx
	movq	%r8, %rax
	leaq	-5(%rcx), %r9
	leaq	-3(%rcx), %r13
	movq	%rdx, 16(%rsp)
	andq	$-2, %rax
	movq	%rbx, %rcx
	subq	%rax, %rcx
	xorl	%eax, %eax
	movq	%rcx, 64(%rsp)
	movq	%r9, %rcx
	movq	%rax, %r9
	movq	%r13, %rax
.L17:
	movq	64(%rsp), %rdx
	cmpq	%rdx, %rbx
	je	.L9
	movq	%rax, %rdx
	leaq	-4(%rbx), %r13
	movq	%rsi, 40(%rsp)
	movq	%rax, %rsi
	andq	$-2, %rdx
	movq	%r10, 48(%rsp)
	movq	%rdi, %r10
	subq	%rdx, %r13
	movq	16(%rsp), %rdx
	movq	%r12, 56(%rsp)
	movq	%rbx, %r12
	movq	%r13, 24(%rsp)
	leaq	-6(%rbx), %r13
	andq	$-2, %rdx
	movq	$0, (%rsp)
	subq	%rdx, %r13
	movq	%r13, 72(%rsp)
	movq	%rcx, %r13
	leaq	2(%r13), %rdx
	cmpq	%r13, 24(%rsp)
	je	.L10
.L67:
	xorl	%ebx, %ebx
.L11:
	leaq	-1(%rdx), %rdi
	movq	%r8, 184(%rsp)
	movq	%r10, 176(%rsp)
	movq	%r11, 168(%rsp)
	movq	%rsi, 160(%rsp)
	movq	%rcx, 152(%rsp)
	movq	%r9, 144(%rsp)
	movq	%rdx, 136(%rsp)
	call	fib
	movq	136(%rsp), %rdx
	movq	144(%rsp), %r9
	addq	%rax, %rbx
	movq	152(%rsp), %rcx
	movq	160(%rsp), %rsi
	subq	$2, %rdx
	movq	168(%rsp), %r11
	movq	176(%rsp), %r10
	cmpq	$1, %rdx
	movq	184(%rsp), %r8
	jg	.L11
	movq	%r13, %rax
	andl	$1, %eax
	addq	%rbx, %rax
	addq	%rax, (%rsp)
	leaq	-2(%r13), %rax
	cmpq	%rax, 72(%rsp)
	je	.L66
	movq	%rax, %r13
	leaq	2(%r13), %rdx
	cmpq	%r13, 24(%rsp)
	jne	.L67
.L10:
	movq	(%rsp), %r13
	movq	%r12, %rbx
	movq	%rsi, %rax
	movq	%r10, %rdi
	movq	40(%rsp), %rsi
	movq	48(%rsp), %r10
	movq	56(%rsp), %r12
	addq	%r13, %rdx
.L13:
	subq	$2, %rbx
	addq	%rdx, %r9
	subq	$2, %rax
	subq	$2, %rcx
	subq	$2, 16(%rsp)
	cmpq	$1, %rbx
	jne	.L17
	movq	%r9, %rax
	movq	%r8, %rcx
	addq	$1, %rax
	addq	%rax, %rbp
	cmpq	$1, %r8
	jne	.L20
	movq	8(%rsp), %r13
	movq	%r10, %rcx
	movq	%rdi, %rdx
	addq	$1, %rbp
.L71:
	addq	%rbp, %r14
	cmpq	$1, %r13
	jne	.L23
.L69:
	movq	%rsi, %rbp
	movq	104(%rsp), %rsi
	movq	%r12, %r13
	movq	%r11, %rdi
	movq	%rdx, %rbx
	movq	%rcx, %r12
	addq	$1, %r14
.L22:
	movq	%rsi, %r8
	addq	%r14, %r12
	cmpq	$1, %rsi
	jne	.L26
	movq	%r13, %r15
	movq	88(%rsp), %r14
	movq	%rbx, %r13
	movq	%rbp, %rbx
	movq	96(%rsp), %rbp
	movq	%rdi, %rcx
	addq	$1, %r12
.L25:
	addq	%r12, %r14
	cmpq	$1, %r13
	jne	.L29
	movq	%r15, %rdi
	addq	$1, %r14
	movq	%rbx, %r15
	movq	%rcx, %rax
	movq	%rdi, %rbx
	addq	%r14, %r15
	cmpq	$1, %rax
	jne	.L32
.L72:
	movq	%rbp, %r13
	movq	%rbx, %rbp
	movq	80(%rsp), %rbx
	addq	$1, %r15
	addq	%r15, %rbx
	cmpq	$1, %rbp
	jne	.L68
.L55:
	leaq	1(%rbx), %r15
	jmp	.L2
	.p2align 4,,10
	.p2align 3
.L8:
	movq	8(%rsp), %r13
	addq	%rax, %rbp
	movq	%r10, %rcx
	movq	%rdi, %rdx
	addq	%rbp, %r14
	cmpq	$1, %r13
	je	.L69
	leaq	-1(%r13), %r8
	cmpq	%r13, %r15
	jne	.L70
.L7:
	movq	%rsi, %rbp
	movq	%r12, %r13
	movq	104(%rsp), %rsi
	movq	%r11, %rdi
	movq	%rdx, %rbx
	movq	%rcx, %r12
	addq	%r8, %r14
	jmp	.L22
	.p2align 4,,10
	.p2align 3
.L9:
	leaq	-1(%rbx,%r9), %rax
	movq	%r8, %rcx
	addq	%rax, %rbp
	cmpq	$1, %r8
	jne	.L20
	movq	8(%rsp), %r13
	movq	%r10, %rcx
	movq	%rdi, %rdx
	addq	$1, %rbp
	jmp	.L71
.L6:
	movq	%r13, %r15
	movq	88(%rsp), %r14
	movq	%rbx, %r13
	movq	%rdi, %rcx
	movq	%rbp, %rbx
	addq	%rsi, %r12
	movq	96(%rsp), %rbp
	jmp	.L25
	.p2align 4,,10
	.p2align 3
.L66:
	movq	(%rsp), %rdx
	movq	%r12, %rbx
	movq	%rsi, %rax
	movq	%r10, %rdi
	movq	40(%rsp), %rsi
	movq	48(%rsp), %r10
	movq	56(%rsp), %r12
	leaq	1(%rdx,%r13), %rdx
	jmp	.L13
.L5:
	movq	%r15, %rdi
	addq	%rdx, %r14
	movq	%rbx, %r15
	movq	%rcx, %rax
	movq	%rdi, %rbx
	addq	%r14, %r15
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
	movq	%rbp, %r13
	movq	%rbx, %rbp
	movq	80(%rsp), %rbx
	addq	%rdx, %r15
	addq	%r15, %rbx
	cmpq	$1, %rbp
	je	.L55
.L68:
	leaq	-1(%rbp), %rax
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
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movl	$20, %edi
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	call	fib
	movb	$10, 23(%rsp)
	movl	$22, %edi
	movq	%rsp, %rsi
	movabsq	$-3689348814741910323, %r9
	movq	%rax, %rcx
	.p2align 4,,10
	.p2align 3
.L74:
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
	ja	.L74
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
	jne	.L78
	xorl	%eax, %eax
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L78:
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
