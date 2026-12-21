	.file	"clones.c"
	.intel_syntax noprefix
	.text
	.type	dot.default, @function
dot.default:
.LFB23:
	.cfi_startproc
	endbr64
	test	edx, edx
	jle	.L4
	movsx	rdx, edx
	lea	r8, 0[0+rdx*4]
	mov	eax, 0
	mov	ecx, 0
.L3:
	mov	edx, DWORD PTR [rdi+rax]
	imul	edx, DWORD PTR [rsi+rax]
	add	ecx, edx
	add	rax, 4
	cmp	rax, r8
	jne	.L3
.L1:
	mov	eax, ecx
	ret
.L4:
	mov	ecx, 0
	jmp	.L1
	.cfi_endproc
.LFE23:
	.size	dot.default, .-dot.default
	.type	dot.avx512f, @function
dot.avx512f:
.LFB25:
	.cfi_startproc
	endbr64
	test	edx, edx
	jle	.L9
	movsx	rdx, edx
	lea	r8, 0[0+rdx*4]
	mov	eax, 0
	mov	ecx, 0
.L8:
	mov	edx, DWORD PTR [rdi+rax]
	imul	edx, DWORD PTR [rsi+rax]
	add	ecx, edx
	add	rax, 4
	cmp	rax, r8
	jne	.L8
.L6:
	mov	eax, ecx
	ret
.L9:
	mov	ecx, 0
	jmp	.L6
	.cfi_endproc
.LFE25:
	.size	dot.avx512f, .-dot.avx512f
	.type	dot.avx2, @function
dot.avx2:
.LFB26:
	.cfi_startproc
	endbr64
	test	edx, edx
	jle	.L14
	movsx	rdx, edx
	lea	r8, 0[0+rdx*4]
	mov	eax, 0
	mov	ecx, 0
.L13:
	mov	edx, DWORD PTR [rdi+rax]
	imul	edx, DWORD PTR [rsi+rax]
	add	ecx, edx
	add	rax, 4
	cmp	rax, r8
	jne	.L13
.L11:
	mov	eax, ecx
	ret
.L14:
	mov	ecx, 0
	jmp	.L11
	.cfi_endproc
.LFE26:
	.size	dot.avx2, .-dot.avx2
	.type	dot.sse4_2, @function
dot.sse4_2:
.LFB27:
	.cfi_startproc
	endbr64
	test	edx, edx
	jle	.L19
	movsx	rdx, edx
	lea	r8, 0[0+rdx*4]
	mov	eax, 0
	mov	ecx, 0
.L18:
	mov	edx, DWORD PTR [rdi+rax]
	imul	edx, DWORD PTR [rsi+rax]
	add	ecx, edx
	add	rax, 4
	cmp	rax, r8
	jne	.L18
.L16:
	mov	eax, ecx
	ret
.L19:
	mov	ecx, 0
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
	sub	rsp, 8
	.cfi_def_cfa_offset 16
	call	__cpu_indicator_init@PLT
	mov	rax, QWORD PTR __cpu_model@GOTPCREL[rip]
	test	BYTE PTR 13[rax], -128
	je	.L22
	lea	rax, dot.avx512f[rip]
.L21:
	add	rsp, 8
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L22:
	.cfi_restore_state
	mov	rax, QWORD PTR __cpu_model@GOTPCREL[rip]
	test	BYTE PTR 13[rax], 4
	je	.L23
	lea	rax, dot.avx2[rip]
	jmp	.L21
.L23:
	mov	rax, QWORD PTR __cpu_model@GOTPCREL[rip]
	test	BYTE PTR 13[rax], 1
	lea	rax, dot.default[rip]
	lea	rdx, dot.sse4_2[rip]
	cmovne	rax, rdx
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
	sub	rsp, 296
	.cfi_def_cfa_offset 304
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 280[rsp], rax
	xor	eax, eax
	mov	edx, 1
.L27:
	mov	DWORD PTR [rsp+rax*4], eax
	mov	DWORD PTR 144[rsp+rax*4], edx
	add	rax, 1
	add	edx, 2
	cmp	rax, 33
	jne	.L27
	lea	rsi, 144[rsp]
	mov	rdi, rsp
	mov	edx, 33
	call	dot@PLT
	mov	edx, eax
	lea	rsi, .LC0[rip]
	mov	edi, 2
	mov	eax, 0
	call	__printf_chk@PLT
	call	__cpu_indicator_init@PLT
	mov	rax, QWORD PTR __cpu_model@GOTPCREL[rip]
	mov	edx, DWORD PTR 12[rax]
	mov	rax, QWORD PTR __cpu_features2@GOTPCREL[rip]
	mov	r8d, DWORD PTR 8[rax]
	shr	r8d
	mov	ecx, edx
	shr	ecx, 10
	and	ecx, 1
	shr	edx, 4
	and	edx, 1
	and	r8d, 1
	lea	rsi, .LC1[rip]
	mov	edi, 2
	mov	eax, 0
	call	__printf_chk@PLT
	mov	rax, QWORD PTR 280[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L31
	mov	eax, 0
	add	rsp, 296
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
