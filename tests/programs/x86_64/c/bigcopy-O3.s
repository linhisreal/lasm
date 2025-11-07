# exit: 0
	.file	"bigcopy.c"
	.text
	.p2align 4
	.type	ends.isra.0, @function
ends.isra.0:
.LFB5:
	.cfi_startproc
	leaq	(%rdi,%rdi,4), %rax
	leaq	(%rax,%rax,4), %rcx
	leaq	(%rsi,%rsi,4), %rax
	addq	%rax, %rax
	leaq	(%rax,%rcx,4), %rax
	addq	%rdx, %rax
	ret
	.cfi_endproc
.LFE5:
	.size	ends.isra.0, .-ends.isra.0
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB4:
	.cfi_startproc
	endbr64
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movl	$4, %esi
	movl	$7, %edx
	movl	$3, %edi
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %r8
	movabsq	$-3689348814741910323, %r10
	call	ends.isra.0
	movb	$10, 23(%rsp)
	movl	$22, %esi
	movq	%rax, %rcx
	.p2align 4,,10
	.p2align 3
.L4:
	movq	%rcx, %rax
	movq	%rsi, %r9
	mulq	%r10
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L4
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movl	$3, %edi
	xorl	%edx, %edx
	movl	$4, %esi
	movabsq	$-3689348814741910323, %r10
	call	ends.isra.0
	movb	$10, 23(%rsp)
	movl	$22, %edi
	movq	%rax, %rcx
	.p2align 4,,10
	.p2align 3
.L5:
	movq	%rcx, %rax
	movq	%rdi, %r9
	mulq	%r10
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rdi)
	movq	%rcx, %rax
	subq	$1, %rdi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L5
	movslq	%r9d, %rdx
	movl	$1, %eax
	leaq	(%r8,%rdx), %rsi
	movl	$24, %edx
	movq	%rax, %rdi
	subl	%r9d, %edx
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L10
	xorl	%eax, %eax
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L10:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE4:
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
