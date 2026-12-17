# exit: 134
	.file	"smash.c"
	.text
	.type	fill, @function
fill:
.LFB3:
	.cfi_startproc
	testl	%esi, %esi
	jle	.L1
	movq	%rdi, %rax
	movslq	%esi, %rsi
	addq	%rsi, %rdi
.L3:
	movb	$120, (%rax)
	addq	$1, %rax
	cmpq	%rdi, %rax
	jne	.L3
.L1:
	ret
	.cfi_endproc
.LFE3:
	.size	fill, .-fill
	.type	victim, @function
victim:
.LFB4:
	.cfi_startproc
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	movl	%edi, %esi
	movq	%fs:40, %rax
	movq	%rax, 8(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %rdi
	call	fill
	movsbl	(%rsp), %eax
	movq	8(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L8
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L8:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE4:
	.size	victim, .-victim
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"before\n"
.LC1:
	.string	"after\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB5:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movl	$1, %ebx
	leaq	.LC0(%rip), %rsi
	movl	$7, %edx
	movq	%rbx, %rax
	movq	%rbx, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movl	$32, %edi
	call	victim
	leaq	.LC1(%rip), %rsi
	movl	$6, %edx
	movq	%rbx, %rax
	movq	%rbx, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movl	$0, %eax
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE5:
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
