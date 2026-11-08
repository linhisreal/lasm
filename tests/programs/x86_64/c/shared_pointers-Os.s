# exit: 0
	.file	"shared_pointers.c"
	.text
	.globl	init
	.type	init, @function
init:
.LFB0:
	.cfi_startproc
	endbr64
	movq	malloc@GOTPCREL(%rip), %rax
	movq	%rax, (%rdi)
	movq	%rax, 8(%rdi)
	movq	%rax, 16(%rdi)
	movq	%rax, 24(%rdi)
	movq	%rax, 32(%rdi)
	movq	%rax, 40(%rdi)
	movq	%rax, 48(%rdi)
	movq	%rax, 56(%rdi)
	movq	free@GOTPCREL(%rip), %rax
	movq	%rax, 64(%rdi)
	movq	%rax, 72(%rdi)
	movq	%rax, 80(%rdi)
	movq	%rax, 88(%rdi)
	ret
	.cfi_endproc
.LFE0:
	.size	init, .-init
	.globl	fill
	.type	fill, @function
fill:
.LFB1:
	.cfi_startproc
	endbr64
	movq	puts@GOTPCREL(%rip), %rax
	movq	%rax, (%rdi)
	movq	%rax, 8(%rdi)
	movq	%rax, 16(%rdi)
	movq	%rax, 24(%rdi)
	movq	%rax, 32(%rdi)
	movq	%rax, 40(%rdi)
	movq	%rax, 48(%rdi)
	movq	%rax, 56(%rdi)
	ret
	.cfi_endproc
.LFE1:
	.size	fill, .-fill
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"hey"
.LC1:
	.string	"%d\n"
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB2:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	xorl	%ebx, %ebx
	subq	$176, %rsp
	.cfi_def_cfa_offset 192
	movq	%fs:40, %rax
	movq	%rax, 168(%rsp)
	xorl	%eax, %eax
	leaq	72(%rsp), %rdx
	movq	%rdx, %rdi
	call	init
	leaq	8(%rsp), %rdi
	call	fill
	movq	malloc@GOTPCREL(%rip), %rsi
	xorl	%eax, %eax
.L4:
	xorl	%ecx, %ecx
	cmpq	%rsi, (%rdx,%rax,8)
	sete	%cl
	incq	%rax
	addl	%ecx, %ebx
	cmpq	$8, %rax
	jne	.L4
	movq	free@GOTPCREL(%rip), %rcx
	xorl	%eax, %eax
	leaq	136(%rsp), %rsi
.L5:
	xorl	%edx, %edx
	cmpq	%rcx, (%rsi,%rax)
	sete	%dl
	addq	$8, %rax
	addl	%edx, %ebx
	cmpq	$32, %rax
	jne	.L5
	leaq	.LC0(%rip), %rdi
	call	*64(%rsp)
	xorl	%eax, %eax
	movl	%ebx, %esi
	leaq	.LC1(%rip), %rdi
	call	printf@PLT
	movq	168(%rsp), %rax
	subq	%fs:40, %rax
	je	.L6
	call	__stack_chk_fail@PLT
.L6:
	addq	$176, %rsp
	.cfi_def_cfa_offset 16
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE2:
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
