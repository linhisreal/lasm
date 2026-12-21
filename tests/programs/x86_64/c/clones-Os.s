	.file	"clones.c"
	.text
	.type	dot.default, @function
dot.default:
.LFB13:
	.cfi_startproc
	endbr64
	xorl	%eax, %eax
	xorl	%ecx, %ecx
.L2:
	cmpl	%eax, %edx
	jle	.L5
	movl	(%rdi,%rax,4), %r8d
	imull	(%rsi,%rax,4), %r8d
	incq	%rax
	addl	%r8d, %ecx
	jmp	.L2
.L5:
	movl	%ecx, %eax
	ret
	.cfi_endproc
.LFE13:
	.size	dot.default, .-dot.default
	.type	dot.avx512f, @function
dot.avx512f:
.LFB15:
	.cfi_startproc
	endbr64
	xorl	%eax, %eax
	xorl	%ecx, %ecx
.L7:
	cmpl	%eax, %edx
	jle	.L10
	movl	(%rdi,%rax,4), %r8d
	imull	(%rsi,%rax,4), %r8d
	incq	%rax
	addl	%r8d, %ecx
	jmp	.L7
.L10:
	movl	%ecx, %eax
	ret
	.cfi_endproc
.LFE15:
	.size	dot.avx512f, .-dot.avx512f
	.type	dot.avx2, @function
dot.avx2:
.LFB16:
	.cfi_startproc
	endbr64
	xorl	%eax, %eax
	xorl	%ecx, %ecx
.L12:
	cmpl	%eax, %edx
	jle	.L15
	movl	(%rdi,%rax,4), %r8d
	imull	(%rsi,%rax,4), %r8d
	incq	%rax
	addl	%r8d, %ecx
	jmp	.L12
.L15:
	movl	%ecx, %eax
	ret
	.cfi_endproc
.LFE16:
	.size	dot.avx2, .-dot.avx2
	.type	dot.sse4_2, @function
dot.sse4_2:
.LFB17:
	.cfi_startproc
	endbr64
	xorl	%eax, %eax
	xorl	%ecx, %ecx
.L17:
	cmpl	%eax, %edx
	jle	.L20
	movl	(%rdi,%rax,4), %r8d
	imull	(%rsi,%rax,4), %r8d
	incq	%rax
	addl	%r8d, %ecx
	jmp	.L17
.L20:
	movl	%ecx, %eax
	ret
	.cfi_endproc
.LFE17:
	.size	dot.sse4_2, .-dot.sse4_2
	.section	.text.dot.resolver,"axG",@progbits,dot.resolver,comdat
	.weak	dot.resolver
	.type	dot.resolver, @function
dot.resolver:
.LFB19:
	.cfi_startproc
	endbr64
	pushq	%rcx
	.cfi_def_cfa_offset 16
	call	__cpu_indicator_init@PLT
	movq	__cpu_model@GOTPCREL(%rip), %rax
	movl	12(%rax), %eax
	btl	$15, %eax
	jnc	.L22
	leaq	dot.avx512f(%rip), %rax
	jmp	.L21
.L22:
	btl	$10, %eax
	jnc	.L23
	leaq	dot.avx2(%rip), %rax
	jmp	.L21
.L23:
	testb	$1, %ah
	leaq	dot.sse4_2(%rip), %rdx
	leaq	dot.default(%rip), %rax
	cmovne	%rdx, %rax
.L21:
	popq	%rdx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE19:
	.size	dot.resolver, .-dot.resolver
	.globl	dot
	.type	dot, @gnu_indirect_function
	.set	dot,dot.resolver
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%d\n"
.LC1:
	.string	"%d %d %d\n"
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB14:
	.cfi_startproc
	endbr64
	subq	$280, %rsp
	.cfi_def_cfa_offset 288
	movq	%fs:40, %rax
	movq	%rax, 264(%rsp)
	xorl	%eax, %eax
.L27:
	leal	1(%rax,%rax), %edx
	movq	%rsp, %rdi
	leaq	132(%rsp), %rsi
	movl	%eax, (%rdi,%rax,4)
	movl	%edx, (%rsi,%rax,4)
	incq	%rax
	cmpq	$33, %rax
	jne	.L27
	movl	$33, %edx
	call	dot@PLT
	leaq	.LC0(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	call	__cpu_indicator_init@PLT
	movq	__cpu_model@GOTPCREL(%rip), %rax
	movl	$2, %edi
	leaq	.LC1(%rip), %rsi
	movl	12(%rax), %edx
	movq	__cpu_features2@GOTPCREL(%rip), %rax
	movl	8(%rax), %r8d
	movl	%edx, %ecx
	shrl	$4, %edx
	xorl	%eax, %eax
	shrl	$10, %ecx
	andl	$1, %edx
	shrl	%r8d
	andl	$1, %ecx
	andl	$1, %r8d
	call	__printf_chk@PLT
	movq	264(%rsp), %rax
	subq	%fs:40, %rax
	je	.L28
	call	__stack_chk_fail@PLT
.L28:
	xorl	%eax, %eax
	addq	$280, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE14:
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
