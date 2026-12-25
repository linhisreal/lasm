# exit: 0
	.file	"null_lookup.c"
	.text
	.p2align 4
	.globl	find
	.type	find, @function
find:
.LFB0:
	.cfi_startproc
	endbr64
	jmp	.L7
	.p2align 4,,10
	.p2align 3
.L3:
	cmpl	%esi, (%rdi)
	je	.L5
	movq	8(%rdi), %rdi
.L7:
	testq	%rdi, %rdi
	jne	.L3
	xorl	%eax, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L5:
	movq	%rdi, %rax
	ret
	.cfi_endproc
.LFE0:
	.size	find, .-find
	.p2align 4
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
	je	.L13
	movl	4(%rax), %eax
	ret
	.p2align 4,,10
	.p2align 3
.L13:
	movl	4, %eax
	ud2
	.cfi_endproc
.LFE1:
	.size	get, .-get
	.section	.text.unlikely,"ax",@progbits
.LCOLDB0:
	.text
.LHOTB0:
	.p2align 4
	.globl	two
	.type	two, @function
two:
.LFB3:
	.cfi_startproc
	endbr64
	cmpl	$1, %edi
	je	.L17
	cmpl	$2, %edi
	jne	.L16
	leaq	b(%rip), %rax
	movl	4(%rax), %eax
	ret
	.p2align 4,,10
	.p2align 3
.L17:
	leaq	a(%rip), %rax
	movl	4(%rax), %eax
	ret
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	two.cold, @function
two.cold:
.LFSB3:
.L16:
	movl	4, %eax
	ud2
	.cfi_endproc
.LFE3:
	.text
	.size	two, .-two
	.section	.text.unlikely
	.size	two.cold, .-two.cold
.LCOLDE0:
	.text
.LHOTE0:
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC1:
	.string	"%d %d %d %d\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB4:
	.cfi_startproc
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movl	$2, %edi
	call	two
	movl	$1, %edi
	movl	%eax, %r8d
	call	two
	movl	$2, %edi
	movl	%eax, %ecx
	call	get
	movl	$1, %edi
	movl	%eax, %edx
	call	get
	leaq	.LC1(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%eax, %eax
	addq	$8, %rsp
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
