	.file	"clones.c"
	.text
	.p2align 4
	.type	dot.default, @function
dot.default:
.LFB23:
	.cfi_startproc
	endbr64
	movq	%rdi, %rcx
	movl	%edx, %edi
	testl	%edx, %edx
	jle	.L7
	leal	-1(%rdx), %eax
	cmpl	$2, %eax
	jbe	.L8
	shrl	$2, %edx
	xorl	%eax, %eax
	pxor	%xmm3, %xmm3
	salq	$4, %rdx
	.p2align 4,,10
	.p2align 3
.L4:
	movdqu	(%rcx,%rax), %xmm0
	movdqu	(%rsi,%rax), %xmm2
	movdqu	(%rcx,%rax), %xmm1
	movdqu	(%rsi,%rax), %xmm4
	addq	$16, %rax
	psrlq	$32, %xmm0
	psrlq	$32, %xmm2
	pmuludq	%xmm4, %xmm1
	pmuludq	%xmm2, %xmm0
	pshufd	$8, %xmm1, %xmm1
	pshufd	$8, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm1
	paddd	%xmm1, %xmm3
	cmpq	%rax, %rdx
	jne	.L4
	movdqa	%xmm3, %xmm0
	movl	%edi, %edx
	psrldq	$8, %xmm0
	andl	$-4, %edx
	paddd	%xmm0, %xmm3
	movdqa	%xmm3, %xmm0
	psrldq	$4, %xmm0
	paddd	%xmm0, %xmm3
	movd	%xmm3, %eax
	testb	$3, %dil
	je	.L11
.L3:
	movslq	%edx, %r10
	movl	(%rcx,%r10,4), %r9d
	imull	(%rsi,%r10,4), %r9d
	leaq	0(,%r10,4), %r8
	addl	%r9d, %eax
	leal	1(%rdx), %r9d
	cmpl	%r9d, %edi
	jle	.L1
	movl	4(%rcx,%r8), %r9d
	imull	4(%rsi,%r8), %r9d
	addl	$2, %edx
	addl	%r9d, %eax
	cmpl	%edx, %edi
	jle	.L1
	movl	8(%rsi,%r8), %edx
	imull	8(%rcx,%r8), %edx
	addl	%edx, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L7:
	xorl	%eax, %eax
.L1:
	ret
	.p2align 4,,10
	.p2align 3
.L11:
	ret
.L8:
	xorl	%edx, %edx
	xorl	%eax, %eax
	jmp	.L3
	.cfi_endproc
.LFE23:
	.size	dot.default, .-dot.default
	.p2align 4
	.type	dot.avx512f, @function
dot.avx512f:
.LFB25:
	.cfi_startproc
	endbr64
	movl	%edx, %ecx
	testl	%edx, %edx
	jle	.L20
	leal	-1(%rdx), %eax
	cmpl	$14, %eax
	jbe	.L21
	shrl	$4, %edx
	xorl	%eax, %eax
	vpxor	%xmm1, %xmm1, %xmm1
	salq	$6, %rdx
	.p2align 4,,10
	.p2align 3
.L15:
	vmovdqu32	(%rdi,%rax), %zmm3
	vpmulld	(%rsi,%rax), %zmm3, %zmm0
	addq	$64, %rax
	vpaddd	%zmm0, %zmm1, %zmm1
	cmpq	%rdx, %rax
	jne	.L15
	vmovdqa	%ymm1, %ymm2
	vextracti64x4	$0x1, %zmm1, %ymm1
	movl	%ecx, %edx
	vpaddd	%ymm1, %ymm2, %ymm2
	andl	$-16, %edx
	vextracti128	$0x1, %ymm2, %xmm1
	movl	%edx, %r8d
	vpaddd	%xmm1, %xmm2, %xmm0
	vpsrldq	$8, %xmm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vpsrldq	$4, %xmm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vmovd	%xmm0, %eax
	cmpl	%edx, %ecx
	je	.L32
.L14:
	movl	%ecx, %r9d
	subl	%r8d, %r9d
	leal	-1(%r9), %r10d
	cmpl	$6, %r10d
	jbe	.L18
	vmovdqu	(%rdi,%r8,4), %ymm4
	vpmulld	(%rsi,%r8,4), %ymm4, %ymm1
	vpaddd	%ymm2, %ymm1, %ymm1
	movl	%r9d, %r8d
	vmovdqa	%xmm1, %xmm0
	vextracti128	$0x1, %ymm1, %xmm1
	andl	$-8, %r8d
	vpaddd	%xmm1, %xmm0, %xmm0
	addl	%r8d, %edx
	andl	$7, %r9d
	vpsrldq	$8, %xmm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vpsrldq	$4, %xmm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vmovd	%xmm0, %eax
	je	.L32
.L18:
	movslq	%edx, %r10
	movl	(%rdi,%r10,4), %r9d
	imull	(%rsi,%r10,4), %r9d
	leaq	0(,%r10,4), %r8
	addl	%r9d, %eax
	leal	1(%rdx), %r9d
	cmpl	%ecx, %r9d
	jge	.L32
	movl	4(%rsi,%r8), %r9d
	imull	4(%rdi,%r8), %r9d
	addl	%r9d, %eax
	leal	2(%rdx), %r9d
	cmpl	%r9d, %ecx
	jle	.L32
	movl	8(%rsi,%r8), %r9d
	imull	8(%rdi,%r8), %r9d
	addl	%r9d, %eax
	leal	3(%rdx), %r9d
	cmpl	%r9d, %ecx
	jle	.L32
	movl	12(%rdi,%r8), %r9d
	imull	12(%rsi,%r8), %r9d
	addl	%r9d, %eax
	leal	4(%rdx), %r9d
	cmpl	%r9d, %ecx
	jle	.L32
	movl	16(%rdi,%r8), %r9d
	imull	16(%rsi,%r8), %r9d
	addl	%r9d, %eax
	leal	5(%rdx), %r9d
	cmpl	%r9d, %ecx
	jle	.L32
	movl	20(%rdi,%r8), %r9d
	imull	20(%rsi,%r8), %r9d
	addl	$6, %edx
	addl	%r9d, %eax
	cmpl	%edx, %ecx
	jle	.L32
	movl	24(%rdi,%r8), %edx
	imull	24(%rsi,%r8), %edx
	addl	%edx, %eax
	vzeroupper
	ret
	.p2align 4,,10
	.p2align 3
.L32:
	vzeroupper
	ret
	.p2align 4,,10
	.p2align 3
.L20:
	xorl	%eax, %eax
	ret
.L21:
	vpxor	%xmm2, %xmm2, %xmm2
	xorl	%r8d, %r8d
	xorl	%eax, %eax
	xorl	%edx, %edx
	jmp	.L14
	.cfi_endproc
.LFE25:
	.size	dot.avx512f, .-dot.avx512f
	.p2align 4
	.type	dot.avx2, @function
dot.avx2:
.LFB26:
	.cfi_startproc
	endbr64
	movl	%edx, %r8d
	testl	%edx, %edx
	jle	.L42
	leal	-1(%rdx), %eax
	cmpl	$6, %eax
	jbe	.L43
	shrl	$3, %edx
	xorl	%eax, %eax
	vpxor	%xmm1, %xmm1, %xmm1
	salq	$5, %rdx
	.p2align 4,,10
	.p2align 3
.L37:
	vmovdqu	(%rdi,%rax), %ymm3
	vpmulld	(%rsi,%rax), %ymm3, %ymm0
	addq	$32, %rax
	vpaddd	%ymm0, %ymm1, %ymm1
	cmpq	%rdx, %rax
	jne	.L37
	vmovdqa	%xmm1, %xmm0
	vextracti128	$0x1, %ymm1, %xmm1
	movl	%r8d, %edx
	vpaddd	%xmm1, %xmm0, %xmm1
	andl	$-8, %edx
	vpsrldq	$8, %xmm1, %xmm0
	movl	%edx, %ecx
	vpaddd	%xmm0, %xmm1, %xmm0
	vpsrldq	$4, %xmm0, %xmm2
	vpaddd	%xmm2, %xmm0, %xmm0
	vmovd	%xmm0, %eax
	cmpl	%edx, %r8d
	je	.L50
	vzeroupper
.L36:
	movl	%r8d, %r9d
	subl	%ecx, %r9d
	leal	-1(%r9), %r10d
	cmpl	$2, %r10d
	jbe	.L40
	movl	%ecx, %eax
	movl	%r9d, %ecx
	vmovdqu	(%rdi,%rax,4), %xmm4
	vpmulld	(%rsi,%rax,4), %xmm4, %xmm0
	vpaddd	%xmm1, %xmm0, %xmm0
	andl	$-4, %ecx
	vpsrldq	$8, %xmm0, %xmm1
	addl	%ecx, %edx
	andl	$3, %r9d
	vpaddd	%xmm1, %xmm0, %xmm0
	vpsrldq	$4, %xmm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vmovd	%xmm0, %eax
	je	.L34
.L40:
	movslq	%edx, %r10
	movl	(%rdi,%r10,4), %r9d
	imull	(%rsi,%r10,4), %r9d
	leaq	0(,%r10,4), %rcx
	addl	%r9d, %eax
	leal	1(%rdx), %r9d
	cmpl	%r8d, %r9d
	jge	.L34
	movl	4(%rsi,%rcx), %r9d
	imull	4(%rdi,%rcx), %r9d
	addl	$2, %edx
	addl	%r9d, %eax
	cmpl	%r8d, %edx
	jge	.L34
	movl	8(%rdi,%rcx), %edx
	imull	8(%rsi,%rcx), %edx
	addl	%edx, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L42:
	xorl	%eax, %eax
.L34:
	ret
	.p2align 4,,10
	.p2align 3
.L50:
	vzeroupper
	ret
.L43:
	vpxor	%xmm1, %xmm1, %xmm1
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	xorl	%edx, %edx
	jmp	.L36
	.cfi_endproc
.LFE26:
	.size	dot.avx2, .-dot.avx2
	.p2align 4
	.type	dot.sse4_2, @function
dot.sse4_2:
.LFB27:
	.cfi_startproc
	endbr64
	movq	%rdi, %rcx
	movl	%edx, %edi
	testl	%edx, %edx
	jle	.L57
	leal	-1(%rdx), %eax
	cmpl	$2, %eax
	jbe	.L58
	shrl	$2, %edx
	xorl	%eax, %eax
	pxor	%xmm0, %xmm0
	salq	$4, %rdx
	.p2align 4,,10
	.p2align 3
.L54:
	movdqu	(%rcx,%rax), %xmm1
	movdqu	(%rsi,%rax), %xmm2
	addq	$16, %rax
	pmulld	%xmm2, %xmm1
	paddd	%xmm1, %xmm0
	cmpq	%rax, %rdx
	jne	.L54
	movdqa	%xmm0, %xmm1
	movl	%edi, %edx
	psrldq	$8, %xmm1
	andl	$-4, %edx
	paddd	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	psrldq	$4, %xmm1
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	testb	$3, %dil
	je	.L61
.L53:
	movslq	%edx, %r10
	movl	(%rcx,%r10,4), %r9d
	imull	(%rsi,%r10,4), %r9d
	leaq	0(,%r10,4), %r8
	addl	%r9d, %eax
	leal	1(%rdx), %r9d
	cmpl	%edi, %r9d
	jge	.L51
	movl	4(%rcx,%r8), %r9d
	imull	4(%rsi,%r8), %r9d
	addl	$2, %edx
	addl	%r9d, %eax
	cmpl	%edx, %edi
	jle	.L51
	movl	8(%rsi,%r8), %edx
	imull	8(%rcx,%r8), %edx
	addl	%edx, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L57:
	xorl	%eax, %eax
.L51:
	ret
	.p2align 4,,10
	.p2align 3
.L61:
	ret
.L58:
	xorl	%eax, %eax
	xorl	%edx, %edx
	jmp	.L53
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
	je	.L63
	leaq	dot.avx512f(%rip), %rax
.L62:
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L63:
	.cfi_restore_state
	testb	$4, %ah
	je	.L64
	leaq	dot.avx2(%rip), %rax
	jmp	.L62
.L64:
	testb	$1, %ah
	leaq	dot.sse4_2(%rip), %rdx
	leaq	dot.default(%rip), %rax
	cmovne	%rdx, %rax
	jmp	.L62
	.cfi_endproc
.LFE29:
	.size	dot.resolver, .-dot.resolver
	.globl	dot
	.type	dot, @gnu_indirect_function
	.set	dot,dot.resolver
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC16:
	.string	"%d\n"
.LC17:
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
	movdqa	.LC0(%rip), %xmm0
	movl	$33, %edx
	movq	%fs:40, %rax
	movq	%rax, 280(%rsp)
	xorl	%eax, %eax
	leaq	144(%rsp), %rsi
	movq	%rsp, %rdi
	movaps	%xmm0, (%rsp)
	movdqa	.LC1(%rip), %xmm0
	movaps	%xmm0, 144(%rsp)
	movdqa	.LC2(%rip), %xmm0
	movaps	%xmm0, 16(%rsp)
	movdqa	.LC3(%rip), %xmm0
	movaps	%xmm0, 160(%rsp)
	movdqa	.LC4(%rip), %xmm0
	movaps	%xmm0, 32(%rsp)
	movdqa	.LC5(%rip), %xmm0
	movaps	%xmm0, 176(%rsp)
	movdqa	.LC6(%rip), %xmm0
	movaps	%xmm0, 48(%rsp)
	movdqa	.LC7(%rip), %xmm0
	movaps	%xmm0, 192(%rsp)
	movdqa	.LC8(%rip), %xmm0
	movaps	%xmm0, 64(%rsp)
	movdqa	.LC9(%rip), %xmm0
	movaps	%xmm0, 208(%rsp)
	movdqa	.LC10(%rip), %xmm0
	movaps	%xmm0, 80(%rsp)
	movdqa	.LC11(%rip), %xmm0
	movaps	%xmm0, 224(%rsp)
	movdqa	.LC12(%rip), %xmm0
	movaps	%xmm0, 96(%rsp)
	movdqa	.LC13(%rip), %xmm0
	movaps	%xmm0, 240(%rsp)
	movdqa	.LC14(%rip), %xmm0
	movl	$32, 128(%rsp)
	movaps	%xmm0, 112(%rsp)
	movdqa	.LC15(%rip), %xmm0
	movl	$65, 272(%rsp)
	movaps	%xmm0, 256(%rsp)
	call	dot@PLT
	leaq	.LC16(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	call	__cpu_indicator_init@PLT
	movq	__cpu_model@GOTPCREL(%rip), %rax
	movl	$2, %edi
	leaq	.LC17(%rip), %rsi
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
	jne	.L70
	xorl	%eax, %eax
	addq	$296, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L70:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE24:
	.size	main, .-main
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.long	0
	.long	1
	.long	2
	.long	3
	.align 16
.LC1:
	.long	1
	.long	3
	.long	5
	.long	7
	.align 16
.LC2:
	.long	4
	.long	5
	.long	6
	.long	7
	.align 16
.LC3:
	.long	9
	.long	11
	.long	13
	.long	15
	.align 16
.LC4:
	.long	8
	.long	9
	.long	10
	.long	11
	.align 16
.LC5:
	.long	17
	.long	19
	.long	21
	.long	23
	.align 16
.LC6:
	.long	12
	.long	13
	.long	14
	.long	15
	.align 16
.LC7:
	.long	25
	.long	27
	.long	29
	.long	31
	.align 16
.LC8:
	.long	16
	.long	17
	.long	18
	.long	19
	.align 16
.LC9:
	.long	33
	.long	35
	.long	37
	.long	39
	.align 16
.LC10:
	.long	20
	.long	21
	.long	22
	.long	23
	.align 16
.LC11:
	.long	41
	.long	43
	.long	45
	.long	47
	.align 16
.LC12:
	.long	24
	.long	25
	.long	26
	.long	27
	.align 16
.LC13:
	.long	49
	.long	51
	.long	53
	.long	55
	.align 16
.LC14:
	.long	28
	.long	29
	.long	30
	.long	31
	.align 16
.LC15:
	.long	57
	.long	59
	.long	61
	.long	63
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
