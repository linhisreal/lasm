	.file	"tile_halves.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.type	half, @function
half:
.LFB6457:
	.cfi_startproc
	imul	eax, DWORD PTR seed[rip], 1664525
	add	eax, 1013904223
	mov	DWORD PTR seed[rip], eax
	shr	eax, 8
	test	edi, edi
	je	.L6
	cmp	edi, 1
	je	.L8
	imul	edx, eax, 678152731
	cmp	edx, 226050910
	jbe	.L5
.L6:
	and	eax, 33791
	or	ah, 60
	ret
	.p2align 4,,10
	.p2align 3
.L5:
	cdqe
	mov	ecx, 2863311531
	imul	rax, rax, 1808407283
	shr	rax, 35
	mov	edx, eax
	imul	rdx, rcx
	shr	rdx, 35
	lea	edx, [rdx+rdx*2]
	sal	edx, 2
	sub	eax, edx
	lea	rdx, special.0[rip]
	movzx	eax, WORD PTR [rdx+rax*2]
	ret
	.p2align 4,,10
	.p2align 3
.L8:
	movzx	eax, ax
	ret
	.cfi_endproc
.LFE6457:
	.size	half, .-half
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC1:
	.string	"%d %08x %08x\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB6459:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pxor	xmm0, xmm0
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 88
	.cfi_def_cfa_offset 144
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 72[rsp], rax
	xor	eax, eax
	mov	eax, 4112
	movaps	XMMWORD PTR 16[rsp], xmm0
	movaps	XMMWORD PTR 48[rsp], xmm0
	mov	QWORD PTR [rsp], 1
	mov	QWORD PTR 8[rsp], 0
	mov	BYTE PTR 16[rsp], 64
	mov	BYTE PTR 18[rsp], 64
	mov	WORD PTR 48[rsp], ax
	mov	BYTE PTR 20[rsp], 64
	mov	BYTE PTR 50[rsp], 16
	movaps	XMMWORD PTR 32[rsp], xmm0
	ldtilecfg	ZMMWORD PTR [rsp]
	xor	r15d, r15d
	lea	rbp, c[rip+1024]
	lea	rbx, a[rip+1024]
	mov	r13d, 2863311531
	mov	r12d, 64
	.p2align 4,,10
	.p2align 3
.L10:
	mov	r14d, r15d
	lea	r11, c[rip]
	lea	rsi, a[rip]
	mov	rax, r14
	lea	r8, b[rip]
	mov	r9, r11
	mov	r10, r11
	imul	rax, r13
	shr	rax, 33
	mov	edi, eax
	imul	rdi, r13
	shr	rdi, 33
	lea	edx, [rdi+rdi*2]
	sub	eax, edx
	mov	edi, eax
	jmp	.L13
	.p2align 4,,10
	.p2align 3
.L11:
	and	eax, 4095
	add	eax, 1065353216
.L12:
	add	rsi, 4
	mov	DWORD PTR [r10], eax
	add	r8, 4
	add	r10, 4
	mov	DWORD PTR seed[rip], edx
	cmp	rsi, rbx
	je	.L23
.L13:
	call	half
	sal	eax, 16
	mov	DWORD PTR [rsi], eax
	call	half
	or	DWORD PTR [rsi], eax
	call	half
	sal	eax, 16
	mov	DWORD PTR [r8], eax
	call	half
	or	DWORD PTR [r8], eax
	imul	edx, DWORD PTR seed[rip], 1664525
	add	edx, 1013904223
	mov	eax, edx
	shr	eax, 8
	cmp	r15d, 20
	jle	.L11
	imul	eax, eax, 77773
	jmp	.L12
.L23:
	mov	rdx, r14
	imul	rdx, r13
	shr	rdx, 33
	lea	eax, [rdx+rdx*2]
	mov	edx, r15d
	sub	edx, eax
	lea	rax, a[rip]
#APP
# 54 "tile_halves.c" 1
	tileloadd	%tmm1, [rax+r12*1]
# 0 "" 2
#NO_APP
	lea	rax, b[rip]
#APP
# 55 "tile_halves.c" 1
	tileloadd	%tmm2, [rax+r12*1]
# 0 "" 2
# 56 "tile_halves.c" 1
	tileloadd	%tmm0, [r9+r12*1]
# 0 "" 2
#NO_APP
	test	edx, edx
	jne	.L14
#APP
# 58 "tile_halves.c" 1
	tdpfp16ps	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
.L15:
#APP
# 63 "tile_halves.c" 1
	tilestored	[r9+r12*1], %tmm0
# 0 "" 2
#NO_APP
	mov	r8d, -2128831035
	.p2align 4,,10
	.p2align 3
.L17:
	xor	r8d, DWORD PTR [r11]
	add	r11, 4
	imul	r8d, r8d, 16777619
	cmp	rbp, r11
	jne	.L17
	mov	ecx, DWORD PTR [r9]
	lea	rsi, .LC1[rip]
	xor	eax, eax
	add	r15d, 1
	mov	edi, 2
	call	__printf_chk@PLT
	cmp	r15d, 24
	jne	.L10
	mov	rax, QWORD PTR 72[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L24
	add	rsp, 88
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	xor	eax, eax
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
.L14:
	.cfi_restore_state
	cmp	edx, 1
	je	.L25
#APP
# 62 "tile_halves.c" 1
	tcmmrlfp16ps	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	jmp	.L15
.L25:
#APP
# 60 "tile_halves.c" 1
	tcmmimfp16ps	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	jmp	.L15
.L24:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE6459:
	.size	main, .-main
	.section	.rodata
	.align 16
	.type	special.0, @object
	.size	special.0, 24
special.0:
	.value	0
	.value	-32768
	.value	1
	.value	-31745
	.value	1024
	.value	31743
	.value	-1025
	.value	31744
	.value	-1024
	.value	32257
	.value	-766
	.value	32003
	.local	c
	.comm	c,1024,32
	.local	b
	.comm	b,1024,32
	.local	a
	.comm	a,1024,32
	.data
	.align 4
	.type	seed, @object
	.size	seed, 4
seed:
	.long	99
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
