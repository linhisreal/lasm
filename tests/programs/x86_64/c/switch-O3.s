# exit: 0
	.file	"switch.c"
	.text
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB4:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$48, %rsp
	.cfi_def_cfa_offset 80
	movq	%fs:40, %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
	movl	$8, 12(%rsp)
	movl	12(%rsp), %eax
	testl	%eax, %eax
	jle	.L5
	xorl	%r10d, %r10d
	xorl	%ebx, %ebx
	leaq	16(%rsp), %r8
	movl	$1, %edi
	leaq	CSWTCH.7(%rip), %r12
	movl	$24, %ebp
	movabsq	$-3689348814741910323, %r9
	.p2align 4,,10
	.p2align 3
.L2:
	movq	$-1, %rax
	cmpq	$6, %r10
	ja	.L3
	movslq	(%r12,%r10,4), %rax
.L3:
	movb	$10, 39(%rsp)
	addq	%rax, %rbx
	movl	$22, %ecx
	movq	%rbx, %rsi
	.p2align 4,,10
	.p2align 3
.L4:
	movq	%rsi, %rax
	mulq	%r9
	movq	%rsi, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %r11
	addq	%r11, %r11
	subq	%r11, %rax
	movq	%rcx, %r11
	addl	$48, %eax
	movb	%al, (%r8,%rcx)
	movq	%rsi, %rax
	subq	$1, %rcx
	movq	%rdx, %rsi
	cmpq	$9, %rax
	ja	.L4
	movl	%ebp, %edx
	movslq	%r11d, %rsi
	movq	%rdi, %rax
	subl	%r11d, %edx
	addq	%r8, %rsi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movl	12(%rsp), %eax
	addq	$1, %r10
	cmpl	%r10d, %eax
	jg	.L2
.L5:
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L14
	addq	$48, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L14:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.section	.rodata
	.align 16
	.type	CSWTCH.7, @object
	.size	CSWTCH.7, 28
CSWTCH.7:
	.long	11
	.long	23
	.long	37
	.long	41
	.long	59
	.long	67
	.long	73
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
