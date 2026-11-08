# exit: 0
	.file	"null_lookup.c"
	.text
	.globl	find
	.type	find, @function
find:
.LFB0:
	.cfi_startproc
	endbr64
	movq	%rdi, %rax
	testq	%rdi, %rdi
	je	.L1
.L3:
	cmpl	%esi, (%rax)
	je	.L1
	movq	8(%rax), %rax
	testq	%rax, %rax
	jne	.L3
.L1:
	ret
	.cfi_endproc
.LFE0:
	.size	find, .-find
	.globl	get
	.type	get, @function
get:
.LFB1:
	.cfi_startproc
	endbr64
	movl	%edi, %esi
	leaq	b(%rip), %rdi
	call	find
	testq	%rax, %rax
	je	.L8
	movl	4(%rax), %eax
	ret
.L8:
	movl	4, %eax
	ret
	.cfi_endproc
.LFE1:
	.size	get, .-get
	.globl	two
	.type	two, @function
two:
.LFB3:
	.cfi_startproc
	endbr64
	leaq	a(%rip), %rax
	cmpl	$1, %edi
	je	.L11
	cmpl	$2, %edi
	leaq	b(%rip), %rax
	movl	$0, %edx
	cmovne	%rdx, %rax
.L11:
	movl	4(%rax), %eax
	ret
	.cfi_endproc
.LFE3:
	.size	two, .-two
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%d %d %d %d\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB4:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movl	$2, %edi
	call	two
	movl	%eax, %r12d
	movl	$1, %edi
	call	two
	movl	%eax, %ebp
	movl	$2, %edi
	call	get
	movl	%eax, %ebx
	movl	$1, %edi
	call	get
	movl	%eax, %esi
	movl	%r12d, %r8d
	movl	%ebp, %ecx
	movl	%ebx, %edx
	leaq	.LC0(%rip), %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, %eax
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.section	.data.rel.local,"aw"
	.align 16
	.type	b, @object
	.size	b, 16
b:
	.long	2
	.long	20
	.quad	a
	.data
	.align 16
	.type	a, @object
	.size	a, 16
a:
	.long	1
	.long	10
	.quad	0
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
