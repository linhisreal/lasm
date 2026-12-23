	.file	"tile_halves.c"
	.intel_syntax noprefix
	.text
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
	sub	rsp, 104
	.cfi_def_cfa_offset 160
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 88[rsp], rax
	xor	eax, eax
	mov	eax, 4112
	movaps	XMMWORD PTR 32[rsp], xmm0
	movaps	XMMWORD PTR 64[rsp], xmm0
	mov	QWORD PTR 16[rsp], 1
	mov	QWORD PTR 24[rsp], 0
	mov	BYTE PTR 32[rsp], 64
	mov	BYTE PTR 34[rsp], 64
	mov	WORD PTR 64[rsp], ax
	mov	BYTE PTR 36[rsp], 64
	mov	BYTE PTR 66[rsp], 16
	movaps	XMMWORD PTR 48[rsp], xmm0
	ldtilecfg	ZMMWORD PTR 16[rsp]
	lea	r13, c[rip]
	xor	r9d, r9d
	lea	r15, a[rip]
	lea	r14, b[rip]
	lea	rbx, 1024[r13]
	mov	ebp, 2863311531
	lea	r12, special.0[rip]
	.p2align 4,,10
	.p2align 3
.L2:
	mov	ecx, r9d
	mov	rax, rcx
	imul	rax, rbp
	shr	rax, 33
	mov	edx, eax
	imul	rdx, rbp
	shr	rdx, 33
	lea	esi, [rdx+rdx*2]
	sub	eax, esi
	mov	edx, eax
	mov	eax, DWORD PTR seed[rip]
	cmp	r9d, 20
	jg	.L50
	test	edx, edx
	je	.L33
	cmp	edx, 1
	je	.L34
	lea	rdi, a[rip]
	mov	edx, eax
	lea	r8, 1024[rdi]
	jmp	.L16
	.p2align 4,,10
	.p2align 3
.L14:
	sal	esi, 16
	and	esi, -2080440320
	or	esi, 1006632960
.L21:
	imul	edx, edx, 1664525
	add	edx, 1013904223
	imul	r10d, edx, 389569705
	shr	edx, 8
	imul	r11d, edx, 678152731
	add	r10d, 1196435762
	cmp	r11d, 226050910
	ja	.L19
	imul	rdx, rdx, 1808407283
	shr	rdx, 35
	mov	r11d, edx
	imul	r11, rbp
	shr	r11, 35
	lea	r11d, [r11+r11*2]
	sal	r11d, 2
	sub	edx, r11d
	movzx	edx, WORD PTR [r12+rdx*2]
	or	edx, esi
.L47:
	mov	DWORD PTR [rdi], edx
	imul	edx, r10d, 1664525
	add	rdi, 4
	add	edx, 1013904223
	cmp	r8, rdi
	je	.L51
.L16:
	imul	edx, edx, 1664525
	add	edx, 1013904223
	mov	esi, edx
	shr	esi, 8
	imul	r10d, esi, 678152731
	cmp	r10d, 226050910
	ja	.L14
	imul	rsi, rsi, 1808407283
	shr	rsi, 35
	mov	r10d, esi
	imul	r10, rbp
	shr	r10, 35
	lea	r10d, [r10+r10*2]
	sal	r10d, 2
	sub	esi, r10d
	movzx	esi, WORD PTR [r12+rsi*2]
	sal	esi, 16
	jmp	.L21
	.p2align 4,,10
	.p2align 3
.L19:
	and	edx, 33791
	or	edx, esi
	or	dh, 60
	jmp	.L47
.L51:
	lea	rdi, b[rip]
	mov	edx, eax
	lea	r8, 1024[rdi]
	jmp	.L24
	.p2align 4,,10
	.p2align 3
.L22:
	sal	r10d, 16
	and	r10d, -2080440320
	or	r10d, 1006632960
.L29:
	imul	edx, edx, 1664525
	add	edx, 1013904223
	mov	esi, edx
	shr	esi, 8
	imul	r11d, esi, 678152731
	cmp	r11d, 226050910
	ja	.L27
	imul	rsi, rsi, 1808407283
	shr	rsi, 35
	mov	r11d, esi
	imul	r11, rbp
	shr	r11, 35
	lea	r11d, [r11+r11*2]
	sal	r11d, 2
	sub	esi, r11d
	movzx	esi, WORD PTR [r12+rsi*2]
.L48:
	imul	edx, edx, 1664525
	or	esi, r10d
	add	rdi, 4
	mov	DWORD PTR -4[rdi], esi
	add	edx, 1013904223
	cmp	r8, rdi
	je	.L52
.L24:
	imul	edx, edx, -1354167659
	sub	edx, 775096599
	mov	r10d, edx
	shr	r10d, 8
	imul	esi, r10d, 678152731
	cmp	esi, 226050910
	ja	.L22
	imul	r10, r10, 1808407283
	shr	r10, 35
	mov	esi, r10d
	imul	rsi, rbp
	shr	rsi, 35
	lea	esi, [rsi+rsi*2]
	sal	esi, 2
	sub	r10d, esi
	movzx	r10d, WORD PTR [r12+r10*2]
	sal	r10d, 16
	jmp	.L29
	.p2align 4,,10
	.p2align 3
.L27:
	and	esi, 33791
	or	esi, 15360
	jmp	.L48
.L52:
	lea	rsi, c[rip]
	.p2align 4,,10
	.p2align 3
.L30:
	imul	eax, eax, -1432516515
	add	rsi, 4
	add	eax, 1649599747
	mov	edx, eax
	shr	edx, 8
	and	edx, 4095
	add	edx, 1065353216
	mov	DWORD PTR -4[rsi], edx
	cmp	rbx, rsi
	jne	.L30
.L31:
	imul	rcx, rbp
	mov	DWORD PTR seed[rip], eax
	mov	rdx, rcx
	shr	rdx, 33
	lea	eax, [rdx+rdx*2]
	mov	edx, r9d
	sub	edx, eax
	mov	eax, 64
#APP
# 54 "tile_halves.c" 1
	tileloadd	%tmm1, [r15+rax*1]
# 0 "" 2
# 55 "tile_halves.c" 1
	tileloadd	%tmm2, [r14+rax*1]
# 0 "" 2
# 56 "tile_halves.c" 1
	tileloadd	%tmm0, [r13+rax*1]
# 0 "" 2
#NO_APP
	test	edx, edx
	jne	.L4
#APP
# 58 "tile_halves.c" 1
	tdpfp16ps	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
.L5:
	mov	eax, 64
#APP
# 63 "tile_halves.c" 1
	tilestored	[r13+rax*1], %tmm0
# 0 "" 2
#NO_APP
	lea	r13, c[rip]
	mov	r8d, -2128831035
	mov	rax, r13
	.p2align 4,,10
	.p2align 3
.L7:
	xor	r8d, DWORD PTR [rax]
	add	rax, 4
	imul	r8d, r8d, 16777619
	cmp	rbx, rax
	jne	.L7
	mov	ecx, DWORD PTR c[rip]
	lea	rsi, .LC1[rip]
	mov	edi, 2
	xor	eax, eax
	mov	DWORD PTR 12[rsp], r9d
	call	__printf_chk@PLT
	mov	r9d, DWORD PTR 12[rsp]
	add	r9d, 1
	cmp	r9d, 24
	jne	.L2
	mov	rax, QWORD PTR 88[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L53
	add	rsp, 104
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
.L4:
	.cfi_restore_state
	cmp	edx, 1
	je	.L54
#APP
# 62 "tile_halves.c" 1
	tcmmrlfp16ps	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	jmp	.L5
.L33:
	xor	esi, esi
	.p2align 4,,10
	.p2align 3
.L12:
	imul	eax, eax, 1664525
	add	eax, 1013904223
	imul	edx, eax, 1664525
	sal	eax, 8
	and	eax, -2080440320
	add	edx, 1013904223
	mov	edi, edx
	imul	edx, edx, 1664525
	shr	edi, 8
	and	edi, 33791
	or	eax, edi
	add	edx, 1013904223
	or	eax, 1006648320
	mov	DWORD PTR [r15+rsi], eax
	imul	eax, edx, 1664525
	sal	edx, 8
	and	edx, -2080440320
	add	eax, 1013904223
	mov	edi, eax
	imul	eax, eax, 1664525
	shr	edi, 8
	and	edi, 33791
	or	edx, edi
	add	eax, 1013904223
	or	edx, 1006648320
	mov	DWORD PTR [r14+rsi], edx
	mov	edx, eax
	shr	edx, 8
	and	edx, 4095
	add	edx, 1065353216
	mov	DWORD PTR 0[r13+rsi], edx
	add	rsi, 4
	cmp	rsi, 1024
	jne	.L12
	jmp	.L31
.L50:
	lea	rsi, a[rip]
	mov	edx, eax
	lea	rdi, 1024[rsi]
	.p2align 4,,10
	.p2align 3
.L10:
	imul	edx, edx, 1664525
	add	rsi, 4
	add	edx, 1013904223
	imul	r8d, edx, 1664525
	shr	edx, 8
	sal	edx, 16
	add	r8d, 1013904223
	mov	r10d, r8d
	imul	r8d, r8d, -1354167659
	shr	r10d, 8
	movzx	r10d, r10w
	or	edx, r10d
	mov	DWORD PTR -4[rsi], edx
	lea	edx, -775096599[r8]
	cmp	rdi, rsi
	jne	.L10
	lea	rsi, c[rip]
	mov	edx, eax
	.p2align 4,,10
	.p2align 3
.L11:
	imul	edx, edx, -1432516515
	add	rsi, 4
	add	edx, 1649599747
	mov	edi, edx
	shr	edi, 8
	imul	edi, edi, 77773
	mov	DWORD PTR -4[rsi], edi
	cmp	rsi, rbx
	jne	.L11
	lea	rdx, b[rip]
	lea	rsi, 1024[rdx]
	.p2align 4,,10
	.p2align 3
.L3:
	imul	eax, eax, -1354167659
	add	rdx, 4
	sub	eax, 775096599
	imul	edi, eax, 1664525
	shr	eax, 8
	sal	eax, 16
	add	edi, 1013904223
	mov	r8d, edi
	imul	edi, edi, 1664525
	shr	r8d, 8
	movzx	r8d, r8w
	or	eax, r8d
	mov	DWORD PTR -4[rdx], eax
	lea	eax, 1013904223[rdi]
	cmp	rsi, rdx
	jne	.L3
	jmp	.L31
.L54:
#APP
# 60 "tile_halves.c" 1
	tcmmimfp16ps	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	jmp	.L5
.L34:
	xor	esi, esi
	.p2align 4,,10
	.p2align 3
.L13:
	imul	eax, eax, 1664525
	lea	edi, 1013904223[rax]
	imul	r8d, edi, 1664525
	shr	edi, 8
	sal	edi, 16
	add	r8d, 1013904223
	imul	eax, r8d, 1664525
	shr	r8d, 8
	movzx	r8d, r8w
	or	edi, r8d
	add	eax, 1013904223
	mov	DWORD PTR [r15+rsi], edi
	imul	edx, eax, 1664525
	shr	eax, 8
	sal	eax, 16
	add	edx, 1013904223
	mov	edi, edx
	shr	edi, 8
	movzx	edi, di
	or	eax, edi
	mov	DWORD PTR [r14+rsi], eax
	imul	eax, edx, 1664525
	add	eax, 1013904223
	mov	edx, eax
	shr	edx, 8
	and	edx, 4095
	add	edx, 1065353216
	mov	DWORD PTR 0[r13+rsi], edx
	add	rsi, 4
	cmp	rsi, 1024
	jne	.L13
	jmp	.L31
.L53:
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
