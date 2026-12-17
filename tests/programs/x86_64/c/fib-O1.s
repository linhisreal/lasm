# exit: 0
	.file	"fib.c"
	.text
	.type	fib, @function
fib:
.LFB3:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	movq	%rdi, %rbx
	cmpq	$1, %rdi
	jg	.L4
.L2:
	movq	%rbx, %rax
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L4:
	.cfi_restore_state
	leaq	-1(%rdi), %rdi
	call	fib
	movq	%rax, %rbp
	leaq	-2(%rbx), %rdi
	call	fib
	leaq	0(%rbp,%rax), %rbx
	jmp	.L2
	.cfi_endproc
.LFE3:
	.size	fib, .-fib
	.globl	main
	.type	main, @function
main:
.LFB4:
	.cfi_startproc
	endbr64
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movl	$20, %edi
	call	fib
	movq	%rax, %rcx
	movb	$10, 23(%rsp)
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r9
.L6:
	movq	%rcx, %rax
	mulq	%r9
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	movq	%rcx, %rax
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%rsp,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %r8
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L6
	movl	$1, %eax
	movslq	%r8d, %rdx
	leaq	(%rsp,%rdx), %rsi
	movl	$24, %edx
	subl	%r8d, %edx
	movslq	%edx, %rdx
	movq	%rax, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L10
	movl	$0, %eax
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L10:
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
