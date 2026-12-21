	.file	"clones.c"
	.text
	.p2align 4
	.type	dot.default, @function
dot.default:
.LFB23:
	.cfi_startproc
	endbr64
	testl	%edx, %edx
	jle	.L4
	movslq	%edx, %rdx
	xorl	%eax, %eax
	xorl	%ecx, %ecx
	leaq	0(,%rdx,4), %r8
	.p2align 4,,10
	.p2align 3
.L3:
	movl	(%rdi,%rax), %edx
	imull	(%rsi,%rax), %edx
	addq	$4, %rax
	addl	%edx, %ecx
	cmpq	%rax, %r8
	jne	.L3
	movl	%ecx, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L4:
	xorl	%ecx, %ecx
	movl	%ecx, %eax
	ret
	.cfi_endproc
.LFE23:
	.size	dot.default, .-dot.default
	.p2align 4
	.type	dot.avx512f, @function
dot.avx512f:
.LFB25:
	.cfi_startproc
	endbr64
	testl	%edx, %edx
	jle	.L10
	movslq	%edx, %rdx
	xorl	%eax, %eax
	xorl	%ecx, %ecx
	leaq	0(,%rdx,4), %r8
	.p2align 4,,10
	.p2align 3
.L9:
	movl	(%rdi,%rax), %edx
	imull	(%rsi,%rax), %edx
	addq	$4, %rax
	addl	%edx, %ecx
	cmpq	%r8, %rax
	jne	.L9
	movl	%ecx, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L10:
	xorl	%ecx, %ecx
	movl	%ecx, %eax
	ret
	.cfi_endproc
.LFE25:
	.size	dot.avx512f, .-dot.avx512f
	.p2align 4
	.type	dot.avx2, @function
dot.avx2:
.LFB26:
	.cfi_startproc
	endbr64
	testl	%edx, %edx
	jle	.L16
	movslq	%edx, %rdx
	xorl	%eax, %eax
	xorl	%ecx, %ecx
	leaq	0(,%rdx,4), %r8
	.p2align 4,,10
	.p2align 3
.L15:
	movl	(%rdi,%rax), %edx
	imull	(%rsi,%rax), %edx
	addq	$4, %rax
	addl	%edx, %ecx
	cmpq	%r8, %rax
	jne	.L15
	movl	%ecx, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L16:
	xorl	%ecx, %ecx
	movl	%ecx, %eax
	ret
	.cfi_endproc
.LFE26:
	.size	dot.avx2, .-dot.avx2
	.p2align 4
	.type	dot.sse4_2, @function
dot.sse4_2:
.LFB27:
	.cfi_startproc
	endbr64
	testl	%edx, %edx
	jle	.L22
	movslq	%edx, %rdx
	xorl	%eax, %eax
	xorl	%ecx, %ecx
	leaq	0(,%rdx,4), %r8
	.p2align 4,,10
	.p2align 3
.L21:
	movl	(%rdi,%rax), %edx
	imull	(%rsi,%rax), %edx
	addq	$4, %rax
	addl	%edx, %ecx
	cmpq	%rax, %r8
	jne	.L21
	movl	%ecx, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L22:
	xorl	%ecx, %ecx
	movl	%ecx, %eax
	ret
	.cfi_endproc
.LFE27:
	.size	dot.sse4_2, .-dot.sse4_2
	.section	.text.dot.resolver,"axG",@progbits,dot.resolver,comdat
	.p2align 4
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
	movl	12(%rax), %eax
	testb	$-128, %ah
	je	.L26
	leaq	dot.avx512f(%rip), %rax
.L25:
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L26:
	.cfi_restore_state
	testb	$4, %ah
	je	.L27
	leaq	dot.avx2(%rip), %rax
	jmp	.L25
.L27:
	testb	$1, %ah
	leaq	dot.sse4_2(%rip), %rdx
	leaq	dot.default(%rip), %rax
	cmovne	%rdx, %rax
	jmp	.L25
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
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB24:
	.cfi_startproc
	endbr64
	subq	$296, %rsp
	.cfi_def_cfa_offset 304
	movl	$1, %edx
	movq	%fs:40, %rax
	movq	%rax, 280(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %rdi
	leaq	144(%rsp), %rsi
	.p2align 4,,10
	.p2align 3
.L31:
	movl	%edx, (%rsi,%rax,4)
	addl	$2, %edx
	movl	%eax, (%rdi,%rax,4)
	addq	$1, %rax
	cmpq	$33, %rax
	jne	.L31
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
	movq	280(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L35
	xorl	%eax, %eax
	addq	$296, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L35:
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
