	.file	"clones.c"
	.text
	.type	dot.default, @function
dot.default:
.LFB23:
	.cfi_startproc
	endbr64
	testl	%edx, %edx
	jle	.L4
	movslq	%edx, %rdx
	leaq	0(,%rdx,4), %r8
	movl	$0, %eax
	movl	$0, %ecx
.L3:
	movl	(%rdi,%rax), %edx
	imull	(%rsi,%rax), %edx
	addl	%edx, %ecx
	addq	$4, %rax
	cmpq	%r8, %rax
	jne	.L3
.L1:
	movl	%ecx, %eax
	ret
.L4:
	movl	$0, %ecx
	jmp	.L1
	.cfi_endproc
.LFE23:
	.size	dot.default, .-dot.default
	.type	dot.avx512f, @function
dot.avx512f:
.LFB25:
	.cfi_startproc
	endbr64
	testl	%edx, %edx
	jle	.L9
	movslq	%edx, %rdx
	leaq	0(,%rdx,4), %r8
	movl	$0, %eax
	movl	$0, %ecx
.L8:
	movl	(%rdi,%rax), %edx
	imull	(%rsi,%rax), %edx
	addl	%edx, %ecx
	addq	$4, %rax
	cmpq	%r8, %rax
	jne	.L8
.L6:
	movl	%ecx, %eax
	ret
.L9:
	movl	$0, %ecx
	jmp	.L6
	.cfi_endproc
.LFE25:
	.size	dot.avx512f, .-dot.avx512f
	.type	dot.avx2, @function
dot.avx2:
.LFB26:
	.cfi_startproc
	endbr64
	testl	%edx, %edx
	jle	.L14
	movslq	%edx, %rdx
	leaq	0(,%rdx,4), %r8
	movl	$0, %eax
	movl	$0, %ecx
.L13:
	movl	(%rdi,%rax), %edx
	imull	(%rsi,%rax), %edx
	addl	%edx, %ecx
	addq	$4, %rax
	cmpq	%r8, %rax
	jne	.L13
.L11:
	movl	%ecx, %eax
	ret
.L14:
	movl	$0, %ecx
	jmp	.L11
	.cfi_endproc
.LFE26:
	.size	dot.avx2, .-dot.avx2
	.type	dot.sse4_2, @function
dot.sse4_2:
.LFB27:
	.cfi_startproc
	endbr64
	testl	%edx, %edx
	jle	.L19
	movslq	%edx, %rdx
	leaq	0(,%rdx,4), %r8
	movl	$0, %eax
	movl	$0, %ecx
.L18:
	movl	(%rdi,%rax), %edx
	imull	(%rsi,%rax), %edx
	addl	%edx, %ecx
	addq	$4, %rax
	cmpq	%r8, %rax
	jne	.L18
.L16:
	movl	%ecx, %eax
	ret
.L19:
	movl	$0, %ecx
	jmp	.L16
	.cfi_endproc
.LFE27:
	.size	dot.sse4_2, .-dot.sse4_2
	.section	.text.dot.resolver,"axG",@progbits,dot.resolver,comdat
	.weak	dot.resolver
	.type	dot.resolver, @function
dot.resolver:
.LFB29:
	.cfi_startproc
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	call	__cpu_indicator_init@PLT
	movq	__cpu_model@GOTPCREL(%rip), %rax
	testb	$-128, 13(%rax)
	je	.L22
	leaq	dot.avx512f(%rip), %rax
.L21:
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L22:
	.cfi_restore_state
	movq	__cpu_model@GOTPCREL(%rip), %rax
	testb	$4, 13(%rax)
	je	.L23
	leaq	dot.avx2(%rip), %rax
	jmp	.L21
.L23:
	movq	__cpu_model@GOTPCREL(%rip), %rax
	testb	$1, 13(%rax)
	leaq	dot.default(%rip), %rax
	leaq	dot.sse4_2(%rip), %rdx
	cmovne	%rdx, %rax
	jmp	.L21
	.cfi_endproc
.LFE29:
	.size	dot.resolver, .-dot.resolver
	.globl	dot
	.type	dot, @gnu_indirect_function
	.set	dot,dot.resolver
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%d\n"
.LC1:
	.string	"%d %d %d\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB24:
	.cfi_startproc
	endbr64
	subq	$296, %rsp
	.cfi_def_cfa_offset 304
	movq	%fs:40, %rax
	movq	%rax, 280(%rsp)
	xorl	%eax, %eax
	movl	$1, %edx
.L27:
	movl	%eax, (%rsp,%rax,4)
	movl	%edx, 144(%rsp,%rax,4)
	addq	$1, %rax
	addl	$2, %edx
	cmpq	$33, %rax
	jne	.L27
	leaq	144(%rsp), %rsi
	movq	%rsp, %rdi
	movl	$33, %edx
	call	dot@PLT
	movl	%eax, %edx
	leaq	.LC0(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	call	__cpu_indicator_init@PLT
	movq	__cpu_model@GOTPCREL(%rip), %rax
	movl	12(%rax), %edx
	movq	__cpu_features2@GOTPCREL(%rip), %rax
	movl	8(%rax), %r8d
	shrl	%r8d
	movl	%edx, %ecx
	shrl	$10, %ecx
	andl	$1, %ecx
	shrl	$4, %edx
	andl	$1, %edx
	andl	$1, %r8d
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movq	280(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L31
	movl	$0, %eax
	addq	$296, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L31:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE24:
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
