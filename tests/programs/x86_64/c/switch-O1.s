# exit: 0
	.file	"switch.c"
	.text
	.globl	main
	.type	main, @function
main:
.LFB4:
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
	subq	$56, %rsp
	.cfi_def_cfa_offset 112
	movq	%fs:40, %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
	movl	$8, 12(%rsp)
	movl	12(%rsp), %eax
	testl	%eax, %eax
	jle	.L2
	movl	$0, %r9d
	movl	$0, %r10d
	movl	$-1, %r15d
	leaq	.L5(%rip), %rbx
	movl	$23, %r12d
	movl	$73, %r14d
	movl	$67, %r13d
	movl	$11, %ebp
	movabsq	$-3689348814741910323, %r8
	jmp	.L13
.L11:
	movl	%ebp, %eax
.L10:
	cltq
	addq	%rax, %r10
	movq	%r10, %rsi
	movb	$10, 39(%rsp)
	movl	$22, %ecx
.L12:
	movq	%rsi, %rax
	mulq	%r8
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	movq	%rsi, %rax
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, 16(%rsp,%rcx)
	movq	%rsi, %rax
	movq	%rdx, %rsi
	movq	%rcx, %rdi
	subq	$1, %rcx
	cmpq	$9, %rax
	ja	.L12
	movl	$1, %eax
	movslq	%edi, %rdx
	leaq	16(%rsp,%rdx), %rsi
	movl	$24, %edx
	subl	%edi, %edx
	movslq	%edx, %rdx
	movq	%rax, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	addl	$1, %r9d
	movl	12(%rsp), %eax
	cmpl	%r9d, %eax
	jle	.L2
.L13:
	cmpl	$6, %r9d
	ja	.L3
	movl	%r9d, %eax
	movslq	(%rbx,%rax,4), %rax
	addq	%rbx, %rax
	notrack jmp	*%rax
	.section	.rodata
	.align 4
	.align 4
.L5:
	.long	.L11-.L5
	.long	.L15-.L5
	.long	.L9-.L5
	.long	.L8-.L5
	.long	.L7-.L5
	.long	.L6-.L5
	.long	.L4-.L5
	.text
.L9:
	movl	$37, %eax
	jmp	.L10
.L8:
	movl	$41, %eax
	jmp	.L10
.L7:
	movl	$59, %eax
	jmp	.L10
.L6:
	movl	%r13d, %eax
	jmp	.L10
.L4:
	movl	%r14d, %eax
	jmp	.L10
.L3:
	movl	%r15d, %eax
	jmp	.L10
.L15:
	movl	%r12d, %eax
	jmp	.L10
.L2:
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L19
	movl	$0, %eax
	addq	$56, %rsp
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
.L19:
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
