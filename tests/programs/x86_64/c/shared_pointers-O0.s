# exit: 0
	.file	"shared_pointers.c"
	.text
	.globl	init
	.type	init, @function
init:
.LFB0:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, -24(%rbp)
	movl	$0, -8(%rbp)
	jmp	.L2
.L3:
	movq	-24(%rbp), %rax
	movl	-8(%rbp), %edx
	movslq	%edx, %rdx
	movq	malloc@GOTPCREL(%rip), %rcx
	movq	%rcx, (%rax,%rdx,8)
	addl	$1, -8(%rbp)
.L2:
	cmpl	$7, -8(%rbp)
	jle	.L3
	movl	$0, -4(%rbp)
	jmp	.L4
.L5:
	movq	-24(%rbp), %rax
	movl	-4(%rbp), %edx
	movslq	%edx, %rdx
	addq	$8, %rdx
	movq	free@GOTPCREL(%rip), %rcx
	movq	%rcx, (%rax,%rdx,8)
	addl	$1, -4(%rbp)
.L4:
	cmpl	$3, -4(%rbp)
	jle	.L5
	nop
	nop
	popq	%rbp
	.cfi_def_cfa 7, 8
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
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, -24(%rbp)
	movl	$0, -4(%rbp)
	jmp	.L7
.L8:
	movq	-24(%rbp), %rax
	movl	-4(%rbp), %edx
	movslq	%edx, %rdx
	movq	puts@GOTPCREL(%rip), %rcx
	movq	%rcx, (%rax,%rdx,8)
	addl	$1, -4(%rbp)
.L7:
	cmpl	$7, -4(%rbp)
	jle	.L8
	nop
	nop
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1:
	.size	fill, .-fill
	.section	.rodata
.LC0:
	.string	"hey"
.LC1:
	.string	"%d\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB2:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$192, %rsp
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	leaq	-112(%rbp), %rax
	movq	%rax, %rdi
	call	init
	leaq	-176(%rbp), %rax
	movq	%rax, %rdi
	call	fill
	movl	$0, -188(%rbp)
	movl	$0, -184(%rbp)
	jmp	.L10
.L11:
	movl	-184(%rbp), %eax
	cltq
	movq	-112(%rbp,%rax,8), %rax
	movq	malloc@GOTPCREL(%rip), %rdx
	cmpq	%rdx, %rax
	sete	%al
	movzbl	%al, %eax
	addl	%eax, -188(%rbp)
	addl	$1, -184(%rbp)
.L10:
	cmpl	$7, -184(%rbp)
	jle	.L11
	movl	$0, -180(%rbp)
	jmp	.L12
.L13:
	movl	-180(%rbp), %eax
	cltq
	addq	$8, %rax
	movq	-112(%rbp,%rax,8), %rax
	movq	free@GOTPCREL(%rip), %rdx
	cmpq	%rdx, %rax
	sete	%al
	movzbl	%al, %eax
	addl	%eax, -188(%rbp)
	addl	$1, -180(%rbp)
.L12:
	cmpl	$3, -180(%rbp)
	jle	.L13
	movq	-120(%rbp), %rax
	leaq	.LC0(%rip), %rdx
	movq	%rdx, %rdi
	call	*%rax
	movl	-188(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC1(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, %eax
	movq	-8(%rbp), %rdx
	subq	%fs:40, %rdx
	je	.L15
	call	__stack_chk_fail@PLT
.L15:
	leave
	.cfi_def_cfa 7, 8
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
