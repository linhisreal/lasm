# exit: 134
	.file	"smash.c"
	.text
	.type	fill.constprop.0, @function
fill.constprop.0:
.LFB6:
	.cfi_startproc
	xorl	%eax, %eax
.L2:
	leaq	(%rdi,%rax), %rdx
	incq	%rax
	movb	$120, (%rdx)
	cmpq	$32, %rax
	jne	.L2
	ret
	.cfi_endproc
.LFE6:
	.size	fill.constprop.0, .-fill.constprop.0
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
	je	.L6
	call	__stack_chk_fail@PLT
.L6:
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE8:
	.size	victim.constprop.0.isra.0, .-victim.constprop.0.isra.0
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"before\n"
.LC1:
	.string	"after\n"
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB5:
	.cfi_startproc
	endbr64
	movl	$1, %edi
	leaq	.LC0(%rip), %rsi
	pushq	%rax
	.cfi_def_cfa_offset 16
	movl	$7, %edx
	movq	%rdi, %rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	call	victim.constprop.0.isra.0
	movl	$1, %edi
	movl	$6, %edx
	leaq	.LC1(%rip), %rsi
	movq	%rdi, %rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xorl	%eax, %eax
	popq	%rdx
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
