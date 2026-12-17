# exit: 4
	.file	"sum.c"
	.text
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB3:
	.cfi_startproc
	endbr64
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movl	$22, %ecx
	movl	$10, %esi
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movb	$10, 23(%rsp)
	movabsq	$1099635084562, %rax
.L2:
	xorl	%edx, %edx
	divq	%rsi
	addl	$48, %edx
	movb	%dl, (%rsp,%rcx)
	decq	%rcx
	cmpq	$9, %rcx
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
.L4:
	cmpq	$1001, (%rax)
	sbbl	$-1, %edx
	addq	$8, %rax
	cmpq	%rcx, %rax
	jne	.L4
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	je	.L5
	call	__stack_chk_fail@PLT
.L5:
	movl	%edx, %eax
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	ret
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
