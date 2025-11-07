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
	movq	%rdx, %rcx
	rep movsb
	ret
	.cfi_endproc
.LFE4:
	.size	copy, .-copy
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"\n"
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB5:
	.cfi_startproc
	endbr64
	subq	$152, %rsp
	.cfi_def_cfa_offset 160
	leaq	48+shapes(%rip), %rsi
	movl	$12, %ecx
	movl	$10, %r8d
	movq	%fs:40, %rax
	movq	%rax, 136(%rsp)
	xorl	%eax, %eax
	leaq	16(%rsp), %rdi
	rep movsl
	movq	16(%rsp), %rdi
	movq	24(%rsp), %rsi
	call	swap
	leaq	64(%rsp), %rdi
	leaq	16(%rsp), %rsi
	movq	$48, 8(%rsp)
	movq	%rdx, 24(%rsp)
	movq	8(%rsp), %rdx
	movq	%rax, 16(%rsp)
	call	copy
	imulq	$100, 72(%rsp), %rax
	movl	$22, %edi
	movb	$10, 135(%rsp)
	imulq	$1000, 64(%rsp), %rcx
	addq	%rax, %rcx
	imulq	$10, 80(%rsp), %rax
	addq	%rax, %rcx
	addq	88(%rsp), %rcx
.L4:
	movq	%rcx, %rax
	xorl	%edx, %edx
	leaq	112(%rsp), %rsi
	divq	%r8
	addl	$48, %edx
	movb	%dl, 112(%rsp,%rdi)
	movq	%rcx, %rdx
	movq	%rax, %rcx
	movq	%rdi, %rax
	decq	%rdi
	cmpq	$9, %rdx
	ja	.L4
	movslq	%eax, %rdx
	movl	$1, %edi
	addq	%rdx, %rsi
	movl	$24, %edx
	subl	%eax, %edx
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
	je	.L5
	call	__stack_chk_fail@PLT
.L5:
	xorl	%eax, %eax
	addq	$152, %rsp
	.cfi_def_cfa_offset 8
	ret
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
