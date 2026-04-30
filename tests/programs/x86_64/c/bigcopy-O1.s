# exit: 0
	.file	"bigcopy.c"
	.text
	.type	print_num, @function
print_num:
.LFB2:
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movb	$10, 23(%rsp)
	movl	$22, %ecx
	movabsq	$-3689348814741910323, %r9
.L2:
	movq	%rdi, %rax
	mulq	%r9
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	movq	%rdi, %rax
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%rsp,%rcx)
	movq	%rdi, %rax
	movq	%rdx, %rdi
	movq	%rcx, %r8
	subq	$1, %rcx
	cmpq	$9, %rax
	ja	.L2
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
	jne	.L6
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L6:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2:
	.size	print_num, .-print_num
	.type	ends, @function
ends:
.LFB3:
	.cfi_startproc
	movq	8(%rsp), %rax
	leaq	(%rax,%rax,4), %rax
	leaq	(%rax,%rax,4), %rdx
	movq	160(%rsp), %rax
	leaq	(%rax,%rax,4), %rax
	addq	%rax, %rax
	leaq	(%rax,%rdx,4), %rax
	addq	320(%rsp), %rax
	ret
	.cfi_endproc
.LFE3:
	.size	ends, .-ends
	.globl	main
	.type	main, @function
main:
.LFB4:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	subq	$336, %rsp
	.cfi_def_cfa_offset 352
	movl	$40, %ebx
	movq	%fs:(%rbx), %rax
	movq	%rax, 328(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %rdi
	leaq	g(%rip), %rsi
	movq	%rbx, %rcx
	rep movsq
	movq	$7, 312(%rsp)
	subq	$320, %rsp
	.cfi_def_cfa_offset 672
	leaq	320(%rsp), %rsi
	movq	%rsp, %rdi
	movq	%rbx, %rcx
	rep movsq
	call	ends
	addq	$320, %rsp
	.cfi_def_cfa_offset 352
	movq	%rax, %rdi
	call	print_num
	subq	$320, %rsp
	.cfi_def_cfa_offset 672
	leaq	g(%rip), %rsi
	movq	%rsp, %rdi
	movq	%rbx, %rcx
	rep movsq
	call	ends
	addq	$320, %rsp
	.cfi_def_cfa_offset 352
	movq	%rax, %rdi
	call	print_num
	movq	328(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L11
	movl	$0, %eax
	addq	$336, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
.L11:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	g, @object
	.size	g, 320
g:
	.quad	3
	.quad	1
	.quad	4
	.quad	1
	.quad	5
	.quad	9
	.quad	2
	.quad	6
	.quad	5
	.quad	3
	.quad	5
	.quad	8
	.quad	9
	.quad	7
	.quad	9
	.quad	3
	.quad	2
	.quad	3
	.quad	8
	.quad	4
	.zero	160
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
