	.file	"clones.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.type	dot.default, @function
dot.default:
.LFB23:
	.cfi_startproc
	endbr64
	mov	rcx, rdi
	mov	edi, edx
	test	edx, edx
	jle	.L7
	lea	eax, -1[rdx]
	cmp	eax, 2
	jbe	.L8
	shr	edx, 2
	xor	eax, eax
	pxor	xmm3, xmm3
	sal	rdx, 4
	.p2align 4,,10
	.p2align 3
.L4:
	movdqu	xmm0, XMMWORD PTR [rcx+rax]
	movdqu	xmm2, XMMWORD PTR [rsi+rax]
	movdqu	xmm1, XMMWORD PTR [rcx+rax]
	movdqu	xmm4, XMMWORD PTR [rsi+rax]
	add	rax, 16
	psrlq	xmm0, 32
	psrlq	xmm2, 32
	pmuludq	xmm1, xmm4
	pmuludq	xmm0, xmm2
	pshufd	xmm1, xmm1, 8
	pshufd	xmm0, xmm0, 8
	punpckldq	xmm1, xmm0
	paddd	xmm3, xmm1
	cmp	rdx, rax
	jne	.L4
	movdqa	xmm0, xmm3
	mov	edx, edi
	psrldq	xmm0, 8
	and	edx, -4
	paddd	xmm3, xmm0
	movdqa	xmm0, xmm3
	psrldq	xmm0, 4
	paddd	xmm3, xmm0
	movd	eax, xmm3
	test	dil, 3
	je	.L11
.L3:
	movsx	r10, edx
	mov	r9d, DWORD PTR [rcx+r10*4]
	imul	r9d, DWORD PTR [rsi+r10*4]
	lea	r8, 0[0+r10*4]
	add	eax, r9d
	lea	r9d, 1[rdx]
	cmp	edi, r9d
	jle	.L1
	mov	r9d, DWORD PTR 4[rcx+r8]
	imul	r9d, DWORD PTR 4[rsi+r8]
	add	edx, 2
	add	eax, r9d
	cmp	edi, edx
	jle	.L1
	mov	edx, DWORD PTR 8[rsi+r8]
	imul	edx, DWORD PTR 8[rcx+r8]
	add	eax, edx
	ret
	.p2align 4,,10
	.p2align 3
.L7:
	xor	eax, eax
.L1:
	ret
	.p2align 4,,10
	.p2align 3
.L11:
	ret
.L8:
	xor	edx, edx
	xor	eax, eax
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
	mov	ecx, edx
	test	edx, edx
	jle	.L20
	lea	eax, -1[rdx]
	cmp	eax, 14
	jbe	.L21
	shr	edx, 4
	xor	eax, eax
	vpxor	xmm1, xmm1, xmm1
	sal	rdx, 6
	.p2align 4,,10
	.p2align 3
.L15:
	vmovdqu32	zmm3, ZMMWORD PTR [rdi+rax]
	vpmulld	zmm0, zmm3, ZMMWORD PTR [rsi+rax]
	add	rax, 64
	vpaddd	zmm1, zmm1, zmm0
	cmp	rax, rdx
	jne	.L15
	vmovdqa	ymm2, ymm1
	vextracti64x4	ymm1, zmm1, 0x1
	mov	edx, ecx
	vpaddd	ymm2, ymm2, ymm1
	and	edx, -16
	vextracti128	xmm1, ymm2, 0x1
	mov	r8d, edx
	vpaddd	xmm0, xmm2, xmm1
	vpsrldq	xmm1, xmm0, 8
	vpaddd	xmm0, xmm0, xmm1
	vpsrldq	xmm1, xmm0, 4
	vpaddd	xmm0, xmm0, xmm1
	vmovd	eax, xmm0
	cmp	ecx, edx
	je	.L32
.L14:
	mov	r9d, ecx
	sub	r9d, r8d
	lea	r10d, -1[r9]
	cmp	r10d, 6
	jbe	.L18
	vmovdqu	ymm4, YMMWORD PTR [rdi+r8*4]
	vpmulld	ymm1, ymm4, YMMWORD PTR [rsi+r8*4]
	vpaddd	ymm1, ymm1, ymm2
	mov	r8d, r9d
	vmovdqa	xmm0, xmm1
	vextracti128	xmm1, ymm1, 0x1
	and	r8d, -8
	vpaddd	xmm0, xmm0, xmm1
	add	edx, r8d
	and	r9d, 7
	vpsrldq	xmm1, xmm0, 8
	vpaddd	xmm0, xmm0, xmm1
	vpsrldq	xmm1, xmm0, 4
	vpaddd	xmm0, xmm0, xmm1
	vmovd	eax, xmm0
	je	.L32
.L18:
	movsx	r10, edx
	mov	r9d, DWORD PTR [rdi+r10*4]
	imul	r9d, DWORD PTR [rsi+r10*4]
	lea	r8, 0[0+r10*4]
	add	eax, r9d
	lea	r9d, 1[rdx]
	cmp	r9d, ecx
	jge	.L32
	mov	r9d, DWORD PTR 4[rsi+r8]
	imul	r9d, DWORD PTR 4[rdi+r8]
	add	eax, r9d
	lea	r9d, 2[rdx]
	cmp	ecx, r9d
	jle	.L32
	mov	r9d, DWORD PTR 8[rsi+r8]
	imul	r9d, DWORD PTR 8[rdi+r8]
	add	eax, r9d
	lea	r9d, 3[rdx]
	cmp	ecx, r9d
	jle	.L32
	mov	r9d, DWORD PTR 12[rdi+r8]
	imul	r9d, DWORD PTR 12[rsi+r8]
	add	eax, r9d
	lea	r9d, 4[rdx]
	cmp	ecx, r9d
	jle	.L32
	mov	r9d, DWORD PTR 16[rdi+r8]
	imul	r9d, DWORD PTR 16[rsi+r8]
	add	eax, r9d
	lea	r9d, 5[rdx]
	cmp	ecx, r9d
	jle	.L32
	mov	r9d, DWORD PTR 20[rdi+r8]
	imul	r9d, DWORD PTR 20[rsi+r8]
	add	edx, 6
	add	eax, r9d
	cmp	ecx, edx
	jle	.L32
	mov	edx, DWORD PTR 24[rdi+r8]
	imul	edx, DWORD PTR 24[rsi+r8]
	add	eax, edx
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
	xor	eax, eax
	ret
.L21:
	vpxor	xmm2, xmm2, xmm2
	xor	r8d, r8d
	xor	eax, eax
	xor	edx, edx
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
	mov	r8d, edx
	test	edx, edx
	jle	.L42
	lea	eax, -1[rdx]
	cmp	eax, 6
	jbe	.L43
	shr	edx, 3
	xor	eax, eax
	vpxor	xmm1, xmm1, xmm1
	sal	rdx, 5
	.p2align 4,,10
	.p2align 3
.L37:
	vmovdqu	ymm3, YMMWORD PTR [rdi+rax]
	vpmulld	ymm0, ymm3, YMMWORD PTR [rsi+rax]
	add	rax, 32
	vpaddd	ymm1, ymm1, ymm0
	cmp	rax, rdx
	jne	.L37
	vmovdqa	xmm0, xmm1
	vextracti128	xmm1, ymm1, 0x1
	mov	edx, r8d
	vpaddd	xmm1, xmm0, xmm1
	and	edx, -8
	vpsrldq	xmm0, xmm1, 8
	mov	ecx, edx
	vpaddd	xmm0, xmm1, xmm0
	vpsrldq	xmm2, xmm0, 4
	vpaddd	xmm0, xmm0, xmm2
	vmovd	eax, xmm0
	cmp	r8d, edx
	je	.L50
	vzeroupper
.L36:
	mov	r9d, r8d
	sub	r9d, ecx
	lea	r10d, -1[r9]
	cmp	r10d, 2
	jbe	.L40
	mov	eax, ecx
	mov	ecx, r9d
	vmovdqu	xmm4, XMMWORD PTR [rdi+rax*4]
	vpmulld	xmm0, xmm4, XMMWORD PTR [rsi+rax*4]
	vpaddd	xmm0, xmm0, xmm1
	and	ecx, -4
	vpsrldq	xmm1, xmm0, 8
	add	edx, ecx
	and	r9d, 3
	vpaddd	xmm0, xmm0, xmm1
	vpsrldq	xmm1, xmm0, 4
	vpaddd	xmm0, xmm0, xmm1
	vmovd	eax, xmm0
	je	.L34
.L40:
	movsx	r10, edx
	mov	r9d, DWORD PTR [rdi+r10*4]
	imul	r9d, DWORD PTR [rsi+r10*4]
	lea	rcx, 0[0+r10*4]
	add	eax, r9d
	lea	r9d, 1[rdx]
	cmp	r9d, r8d
	jge	.L34
	mov	r9d, DWORD PTR 4[rsi+rcx]
	imul	r9d, DWORD PTR 4[rdi+rcx]
	add	edx, 2
	add	eax, r9d
	cmp	edx, r8d
	jge	.L34
	mov	edx, DWORD PTR 8[rdi+rcx]
	imul	edx, DWORD PTR 8[rsi+rcx]
	add	eax, edx
	ret
	.p2align 4,,10
	.p2align 3
.L42:
	xor	eax, eax
.L34:
	ret
	.p2align 4,,10
	.p2align 3
.L50:
	vzeroupper
	ret
.L43:
	vpxor	xmm1, xmm1, xmm1
	xor	ecx, ecx
	xor	eax, eax
	xor	edx, edx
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
	mov	rcx, rdi
	mov	edi, edx
	test	edx, edx
	jle	.L57
	lea	eax, -1[rdx]
	cmp	eax, 2
	jbe	.L58
	shr	edx, 2
	xor	eax, eax
	pxor	xmm0, xmm0
	sal	rdx, 4
	.p2align 4,,10
	.p2align 3
.L54:
	movdqu	xmm1, XMMWORD PTR [rcx+rax]
	movdqu	xmm2, XMMWORD PTR [rsi+rax]
	add	rax, 16
	pmulld	xmm1, xmm2
	paddd	xmm0, xmm1
	cmp	rdx, rax
	jne	.L54
	movdqa	xmm1, xmm0
	mov	edx, edi
	psrldq	xmm1, 8
	and	edx, -4
	paddd	xmm0, xmm1
	movdqa	xmm1, xmm0
	psrldq	xmm1, 4
	paddd	xmm0, xmm1
	movd	eax, xmm0
	test	dil, 3
	je	.L61
.L53:
	movsx	r10, edx
	mov	r9d, DWORD PTR [rcx+r10*4]
	imul	r9d, DWORD PTR [rsi+r10*4]
	lea	r8, 0[0+r10*4]
	add	eax, r9d
	lea	r9d, 1[rdx]
	cmp	r9d, edi
	jge	.L51
	mov	r9d, DWORD PTR 4[rcx+r8]
	imul	r9d, DWORD PTR 4[rsi+r8]
	add	edx, 2
	add	eax, r9d
	cmp	edi, edx
	jle	.L51
	mov	edx, DWORD PTR 8[rsi+r8]
	imul	edx, DWORD PTR 8[rcx+r8]
	add	eax, edx
	ret
	.p2align 4,,10
	.p2align 3
.L57:
	xor	eax, eax
.L51:
	ret
	.p2align 4,,10
	.p2align 3
.L61:
	ret
.L58:
	xor	eax, eax
	xor	edx, edx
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
	sub	rsp, 8
	.cfi_def_cfa_offset 16
	call	__cpu_indicator_init@PLT
	mov	rax, QWORD PTR __cpu_model@GOTPCREL[rip]
	mov	eax, DWORD PTR 12[rax]
	test	ah, -128
	je	.L63
	lea	rax, dot.avx512f[rip]
.L62:
	add	rsp, 8
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L63:
	.cfi_restore_state
	test	ah, 4
	je	.L64
	lea	rax, dot.avx2[rip]
	jmp	.L62
.L64:
	test	ah, 1
	lea	rdx, dot.sse4_2[rip]
	lea	rax, dot.default[rip]
	cmovne	rax, rdx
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
	sub	rsp, 296
	.cfi_def_cfa_offset 304
	movdqa	xmm0, XMMWORD PTR .LC0[rip]
	mov	edx, 33
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 280[rsp], rax
	xor	eax, eax
	lea	rsi, 144[rsp]
	mov	rdi, rsp
	movaps	XMMWORD PTR [rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC1[rip]
	movaps	XMMWORD PTR 144[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC2[rip]
	movaps	XMMWORD PTR 16[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC3[rip]
	movaps	XMMWORD PTR 160[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC4[rip]
	movaps	XMMWORD PTR 32[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC5[rip]
	movaps	XMMWORD PTR 176[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC6[rip]
	movaps	XMMWORD PTR 48[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC7[rip]
	movaps	XMMWORD PTR 192[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC8[rip]
	movaps	XMMWORD PTR 64[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC9[rip]
	movaps	XMMWORD PTR 208[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC10[rip]
	movaps	XMMWORD PTR 80[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC11[rip]
	movaps	XMMWORD PTR 224[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC12[rip]
	movaps	XMMWORD PTR 96[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC13[rip]
	movaps	XMMWORD PTR 240[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC14[rip]
	mov	DWORD PTR 128[rsp], 32
	movaps	XMMWORD PTR 112[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC15[rip]
	mov	DWORD PTR 272[rsp], 65
	movaps	XMMWORD PTR 256[rsp], xmm0
	call	dot@PLT
	lea	rsi, .LC16[rip]
	mov	edi, 2
	mov	edx, eax
	xor	eax, eax
	call	__printf_chk@PLT
	call	__cpu_indicator_init@PLT
	mov	rax, QWORD PTR __cpu_model@GOTPCREL[rip]
	mov	edi, 2
	lea	rsi, .LC17[rip]
	mov	edx, DWORD PTR 12[rax]
	mov	rax, QWORD PTR __cpu_features2@GOTPCREL[rip]
	mov	r8d, DWORD PTR 8[rax]
	mov	ecx, edx
	shr	edx, 4
	xor	eax, eax
	shr	ecx, 10
	and	edx, 1
	shr	r8d
	and	ecx, 1
	and	r8d, 1
	call	__printf_chk@PLT
	mov	rax, QWORD PTR 280[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L70
	xor	eax, eax
	add	rsp, 296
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
