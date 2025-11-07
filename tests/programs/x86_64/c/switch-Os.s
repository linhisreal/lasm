# exit: 0
	.file	"switch.c"
	.text
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB4:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$10, %r10d
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movl	$1, %edi
	leaq	CSWTCH.7(%rip), %rbp
	movl	$24, %r12d
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$48, %rsp
	.cfi_def_cfa_offset 80
	movq	%fs:40, %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
	movl	$8, 12(%rsp)
	leaq	16(%rsp), %rbx
.L2:
	movl	12(%rsp), %eax
	cmpl	%r8d, %eax
	jle	.L11
	orq	$-1, %rax
	cmpq	$6, %r8
	ja	.L3
	movsbq	0(%rbp,%r8), %rax
.L3:
	movb	$10, 39(%rsp)
	addq	%rax, %r9
	movl	$22, %ecx
	movq	%r9, %rsi
.L4:
	movq	%rsi, %rax
	xorl	%edx, %edx
	divq	%r10
	addl	$48, %edx
	movb	%dl, (%rcx,%rbx)
	movq	%rsi, %rdx
	movq	%rax, %rsi
	movq	%rcx, %rax
	decq	%rcx
	cmpq	$9, %rdx
	ja	.L4
	movl	%r12d, %edx
	movslq	%eax, %rsi
	subl	%eax, %edx
	addq	%rbx, %rsi
	movq	%rdi, %rax
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	incq	%r8
	jmp	.L2
.L11:
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	je	.L6
	call	__stack_chk_fail@PLT
.L6:
	addq	$48, %rsp
	.cfi_def_cfa_offset 32
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.section	.rodata
	.type	CSWTCH.7, @object
	.size	CSWTCH.7, 7
CSWTCH.7:
	.byte	11
	.byte	23
	.byte	37
	.byte	41
	.byte	59
	.byte	67
	.byte	73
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
