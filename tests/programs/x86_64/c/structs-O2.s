# exit: 0
	.file	"structs.c"
	.text
	.p2align 4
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
	.p2align 4
	.type	copy, @function
copy:
.LFB4:
	.cfi_startproc
	jmp	memcpy@PLT
	.cfi_endproc
.LFE4:
	.size	copy, .-copy
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB5:
	.cfi_startproc
	endbr64
	subq	$152, %rsp
	.cfi_def_cfa_offset 160
	movdqa	48+shapes(%rip), %xmm0
	movq	48+shapes(%rip), %rdi
	movq	%fs:40, %rax
	movq	%rax, 136(%rsp)
	xorl	%eax, %eax
	movdqa	64+shapes(%rip), %xmm1
	movdqa	80+shapes(%rip), %xmm2
	movaps	%xmm0, 16(%rsp)
	movq	24(%rsp), %rsi
	movaps	%xmm1, 32(%rsp)
	movaps	%xmm2, 48(%rsp)
	call	swap
	leaq	16(%rsp), %rsi
	leaq	64(%rsp), %rdi
	movq	$48, 8(%rsp)
	movq	%rdx, 24(%rsp)
	movq	8(%rsp), %rdx
	movq	%rax, 16(%rsp)
	call	copy
	movq	72(%rsp), %rax
	movl	$22, %edi
	imulq	$1000, 64(%rsp), %rdx
	movb	$10, 135(%rsp)
	leaq	112(%rsp), %rsi
	movabsq	$-3689348814741910323, %r9
	leaq	(%rax,%rax,4), %rax
	leaq	(%rax,%rax,4), %rax
	leaq	(%rdx,%rax,4), %rdx
	movq	80(%rsp), %rax
	leaq	(%rax,%rax,4), %rax
	leaq	(%rdx,%rax,2), %rcx
	addq	88(%rsp), %rcx
	.p2align 4,,10
	.p2align 3
.L5:
	movq	%rcx, %rax
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %r8
	addq	%r8, %r8
	subq	%r8, %rax
	movq	%rdi, %r8
	addl	$48, %eax
	movb	%al, (%rsi,%rdi)
	movq	%rcx, %rax
	subq	$1, %rdi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L5
	movl	$24, %edx
	movslq	%r8d, %rax
	movl	$1, %edi
	subl	%r8d, %edx
	addq	%rax, %rsi
	movq	%rdi, %rax
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movl	$6, %edx
	leaq	96(%rsp), %rsi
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
	xorl	%eax, %eax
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
