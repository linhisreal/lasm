	.file	"clones.c"
	.intel_syntax noprefix
	.text
	.type	dot.default, @function
dot.default:
.LFB13:
	.cfi_startproc
	endbr64
	xor	eax, eax
	xor	ecx, ecx
.L2:
	cmp	edx, eax
	jle	.L5
	mov	r8d, DWORD PTR [rdi+rax*4]
	imul	r8d, DWORD PTR [rsi+rax*4]
	inc	rax
	add	ecx, r8d
	jmp	.L2
.L5:
	mov	eax, ecx
	ret
	.cfi_endproc
.LFE13:
	.size	dot.default, .-dot.default
	.type	dot.avx512f, @function
dot.avx512f:
.LFB15:
	.cfi_startproc
	endbr64
	xor	eax, eax
	xor	ecx, ecx
.L7:
	cmp	edx, eax
	jle	.L10
	mov	r8d, DWORD PTR [rdi+rax*4]
	imul	r8d, DWORD PTR [rsi+rax*4]
	inc	rax
	add	ecx, r8d
	jmp	.L7
.L10:
	mov	eax, ecx
	ret
	.cfi_endproc
.LFE15:
	.size	dot.avx512f, .-dot.avx512f
	.type	dot.avx2, @function
dot.avx2:
.LFB16:
	.cfi_startproc
	endbr64
	xor	eax, eax
	xor	ecx, ecx
.L12:
	cmp	edx, eax
	jle	.L15
	mov	r8d, DWORD PTR [rdi+rax*4]
	imul	r8d, DWORD PTR [rsi+rax*4]
	inc	rax
	add	ecx, r8d
	jmp	.L12
.L15:
	mov	eax, ecx
	ret
	.cfi_endproc
.LFE16:
	.size	dot.avx2, .-dot.avx2
	.type	dot.sse4_2, @function
dot.sse4_2:
.LFB17:
	.cfi_startproc
	endbr64
	xor	eax, eax
	xor	ecx, ecx
.L17:
	cmp	edx, eax
	jle	.L20
	mov	r8d, DWORD PTR [rdi+rax*4]
	imul	r8d, DWORD PTR [rsi+rax*4]
	inc	rax
	add	ecx, r8d
	jmp	.L17
.L20:
	mov	eax, ecx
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
	push	rcx
	.cfi_def_cfa_offset 16
	call	__cpu_indicator_init@PLT
	mov	rax, QWORD PTR __cpu_model@GOTPCREL[rip]
	mov	eax, DWORD PTR 12[rax]
	bt	eax, 15
	jnc	.L22
	lea	rax, dot.avx512f[rip]
	jmp	.L21
.L22:
	bt	eax, 10
	jnc	.L23
	lea	rax, dot.avx2[rip]
	jmp	.L21
.L23:
	test	ah, 1
	lea	rdx, dot.sse4_2[rip]
	lea	rax, dot.default[rip]
	cmovne	rax, rdx
.L21:
	pop	rdx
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
	sub	rsp, 280
	.cfi_def_cfa_offset 288
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 264[rsp], rax
	xor	eax, eax
.L27:
	lea	edx, 1[rax+rax]
	mov	rdi, rsp
	lea	rsi, 132[rsp]
	mov	DWORD PTR [rdi+rax*4], eax
	mov	DWORD PTR [rsi+rax*4], edx
	inc	rax
	cmp	rax, 33
	jne	.L27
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
	mov	rax, QWORD PTR 264[rsp]
	sub	rax, QWORD PTR fs:40
	je	.L28
	call	__stack_chk_fail@PLT
.L28:
	xor	eax, eax
	add	rsp, 280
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
