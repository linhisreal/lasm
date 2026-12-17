# exit: 0
	.file	"structs.c"
	.text
	.type	swap, @function
swap:
.LFB3:
	.cfi_startproc
	movq	%rdi, %rdx
	movq	%rsi, %rax
	ret
	.cfi_endproc
.LFE3:
	.size	swap, .-swap
	.type	copy, @function
copy:
.LFB4:
	.cfi_startproc
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	call	memcpy@PLT
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE4:
	.size	copy, .-copy
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB5:
	.cfi_startproc
	endbr64
	subq	$152, %rsp
	.cfi_def_cfa_offset 160
	movq	%fs:40, %rax
	movq	%rax, 136(%rsp)
	xorl	%eax, %eax
	movq	48+shapes(%rip), %rax
	movq	%rax, %rdi
	movq	%rax, 16(%rsp)
	movq	56+shapes(%rip), %rax
	movq	%rax, 24(%rsp)
	movdqa	64+shapes(%rip), %xmm0
	movaps	%xmm0, 32(%rsp)
	movdqa	80+shapes(%rip), %xmm1
	movaps	%xmm1, 48(%rsp)
	movq	%rax, %rsi
	call	swap
	movq	%rax, 16(%rsp)
	movq	%rdx, 24(%rsp)
	movq	$48, 8(%rsp)
	movq	8(%rsp), %rdx
	leaq	16(%rsp), %rsi
	leaq	64(%rsp), %rdi
	call	copy
	imulq	$1000, 64(%rsp), %rdx
	movq	72(%rsp), %rax
	leaq	(%rax,%rax,4), %rax
	leaq	(%rax,%rax,4), %rax
	leaq	(%rdx,%rax,4), %rdx
	movq	80(%rsp), %rax
	leaq	(%rax,%rax,4), %rax
	leaq	(%rdx,%rax,2), %rcx
	addq	88(%rsp), %rcx
	movb	$10, 135(%rsp)
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r9
.L5:
	movq	%rcx, %rax
	mulq	%r9
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	movq	%rcx, %rax
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, 112(%rsp,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %r8
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L5
	movl	$1, %edi
	movslq	%r8d, %rax
	leaq	112(%rsp,%rax), %rsi
	movl	$24, %edx
	subl	%r8d, %edx
	movslq	%edx, %rdx
	movq	%rdi, %rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	96(%rsp), %rsi
	movl	$6, %edx
	movq	%rdi, %rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC0(%rip), %rsi
	movq	%rdi, %rax
	movq	%rdi, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	136(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L9
	movl	$0, %eax
	addq	$152, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L9:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE5:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	shapes, @object
	.size	shapes, 96
shapes:
	.quad	1
	.quad	2
	.quad	3
	.quad	4
	.string	"first"
	.zero	10
	.quad	5
	.quad	6
	.quad	7
	.quad	8
	.string	"second"
	.zero	9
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
