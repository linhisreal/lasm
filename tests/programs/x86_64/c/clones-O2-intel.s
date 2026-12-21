	.file	"clones.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.type	dot.default, @function
dot.default:
.LFB23:
	.cfi_startproc
	endbr64
	test	edx, edx
	jle	.L4
	movsx	rdx, edx
	xor	eax, eax
	xor	ecx, ecx
	lea	r8, 0[0+rdx*4]
	.p2align 4,,10
	.p2align 3
.L3:
	mov	edx, DWORD PTR [rdi+rax]
	imul	edx, DWORD PTR [rsi+rax]
	add	rax, 4
	add	ecx, edx
	cmp	r8, rax
	jne	.L3
	mov	eax, ecx
	ret
	.p2align 4,,10
	.p2align 3
.L4:
	xor	ecx, ecx
	mov	eax, ecx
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
	test	edx, edx
	jle	.L10
	movsx	rdx, edx
	xor	eax, eax
	xor	ecx, ecx
	lea	r8, 0[0+rdx*4]
	.p2align 4,,10
	.p2align 3
.L9:
	mov	edx, DWORD PTR [rdi+rax]
	imul	edx, DWORD PTR [rsi+rax]
	add	rax, 4
	add	ecx, edx
	cmp	rax, r8
	jne	.L9
	mov	eax, ecx
	ret
	.p2align 4,,10
	.p2align 3
.L10:
	xor	ecx, ecx
	mov	eax, ecx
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
	test	edx, edx
	jle	.L16
	movsx	rdx, edx
	xor	eax, eax
	xor	ecx, ecx
	lea	r8, 0[0+rdx*4]
	.p2align 4,,10
	.p2align 3
.L15:
	mov	edx, DWORD PTR [rdi+rax]
	imul	edx, DWORD PTR [rsi+rax]
	add	rax, 4
	add	ecx, edx
	cmp	rax, r8
	jne	.L15
	mov	eax, ecx
	ret
	.p2align 4,,10
	.p2align 3
.L16:
	xor	ecx, ecx
	mov	eax, ecx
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
	test	edx, edx
	jle	.L22
	movsx	rdx, edx
	xor	eax, eax
	xor	ecx, ecx
	lea	r8, 0[0+rdx*4]
	.p2align 4,,10
	.p2align 3
.L21:
	mov	edx, DWORD PTR [rdi+rax]
	imul	edx, DWORD PTR [rsi+rax]
	add	rax, 4
	add	ecx, edx
	cmp	r8, rax
	jne	.L21
	mov	eax, ecx
	ret
	.p2align 4,,10
	.p2align 3
.L22:
	xor	ecx, ecx
	mov	eax, ecx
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
	sub	rsp, 8
	.cfi_def_cfa_offset 16
	call	__cpu_indicator_init@PLT
	mov	rax, QWORD PTR __cpu_model@GOTPCREL[rip]
	mov	eax, DWORD PTR 12[rax]
	test	ah, -128
	je	.L26
	lea	rax, dot.avx512f[rip]
.L25:
	add	rsp, 8
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L26:
	.cfi_restore_state
	test	ah, 4
	je	.L27
	lea	rax, dot.avx2[rip]
	jmp	.L25
.L27:
	test	ah, 1
	lea	rdx, dot.sse4_2[rip]
	lea	rax, dot.default[rip]
	cmovne	rax, rdx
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
	sub	rsp, 296
	.cfi_def_cfa_offset 304
	mov	edx, 1
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 280[rsp], rax
	xor	eax, eax
	mov	rdi, rsp
	lea	rsi, 144[rsp]
	.p2align 4,,10
	.p2align 3
.L31:
	mov	DWORD PTR [rsi+rax*4], edx
	add	edx, 2
	mov	DWORD PTR [rdi+rax*4], eax
	add	rax, 1
	cmp	rax, 33
	jne	.L31
	mov	edx, 33
	call	dot@PLT
	lea	rsi, .LC0[rip]
	mov	edi, 2
	mov	edx, eax
	xor	eax, eax
	call	__printf_chk@PLT
	call	__cpu_indicator_init@PLT
	mov	rax, QWORD PTR __cpu_model@GOTPCREL[rip]
	mov	edi, 2
	lea	rsi, .LC1[rip]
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
	jne	.L35
	xor	eax, eax
	add	rsp, 296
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
