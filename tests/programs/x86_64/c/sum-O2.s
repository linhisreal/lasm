# exit: 4
	.file	"sum.c"
	.text
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB3:
	.cfi_startproc
	endbr64
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movl	$22, %esi
	movabsq	$1099635084562, %rcx
	movabsq	$-3689348814741910323, %rdi
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movb	$10, 23(%rsp)
	movq	%rsp, %r8
	.p2align 4,,10
	.p2align 3
.L2:
	movq	%rcx, %rax
	mulq	%rdi
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rax
	addq	%rax, %rax
	subq	%rax, %rcx
	addl	$48, %ecx
	movb	%cl, (%r8,%rsi)
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rsi
	jne	.L2
	movl	$1, %eax
	leaq	10(%rsp), %rsi
	movl	$14, %edx
	movq	%rax, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	values(%rip), %rax
	xorl	%edx, %edx
	leaq	40(%rax), %rcx
	.p2align 4,,10
	.p2align 3
.L4:
	cmpq	$1001, (%rax)
	sbbl	$-1, %edx
	addq	$8, %rax
	cmpq	%rax, %rcx
	jne	.L4
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L10
	movl	%edx, %eax
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L10:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	values, @object
	.size	values, 40
values:
	.quad	5
	.quad	-7
	.quad	1099511627776
	.quad	123456789
	.quad	-1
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
