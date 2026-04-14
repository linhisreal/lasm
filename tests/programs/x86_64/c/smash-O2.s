# exit: 134
	.file	"smash.c"
	.text
	.p2align 4
	.type	fill.constprop.0, @function
fill.constprop.0:
.LFB6:
	.cfi_startproc
	leaq	32(%rdi), %rax
.L2:
	movb	$120, (%rdi)
	addq	$2, %rdi
	movb	$120, -1(%rdi)
	cmpq	%rax, %rdi
	jne	.L2
	ret
	.cfi_endproc
.LFE6:
	.size	fill.constprop.0, .-fill.constprop.0
	.p2align 4
	.type	victim.constprop.0.isra.0, @function
victim.constprop.0.isra.0:
.LFB8:
	.cfi_startproc
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	movq	%fs:40, %rax
	movq	%rax, 8(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %rdi
	call	fill.constprop.0
	movq	8(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L9
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L9:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE8:
	.size	victim.constprop.0.isra.0, .-victim.constprop.0.isra.0
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"before\n"
.LC1:
	.string	"after\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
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
	call	victim.constprop.0.isra.0
	movl	$6, %edx
	movq	%rbx, %rax
	movq	%rbx, %rdi
	leaq	.LC1(%rip), %rsi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xorl	%eax, %eax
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
