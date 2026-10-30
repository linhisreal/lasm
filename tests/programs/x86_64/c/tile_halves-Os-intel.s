	.file	"tile_halves.c"
	.intel_syntax noprefix
	.text
	.type	next, @function
next:
.LFB6441:
	.cfi_startproc
	imul	eax, DWORD PTR seed[rip], 1664525
	add	eax, 1013904223
	mov	DWORD PTR seed[rip], eax
	shr	eax, 8
	ret
	.cfi_endproc
.LFE6441:
	.size	next, .-next
	.type	half, @function
half:
.LFB6442:
	.cfi_startproc
	call	next
	mov	ecx, eax
	test	edi, edi
	je	.L7
	dec	edi
	jne	.L5
	movzx	ecx, ax
	jmp	.L2
.L5:
	mov	esi, 19
	xor	edx, edx
	div	esi
	test	edx, edx
	je	.L6
.L7:
	and	ecx, 33791
	or	ch, 60
	jmp	.L2
.L6:
	mov	ecx, 12
	xor	edx, edx
	div	ecx
	lea	rax, special.0[rip]
	mov	edx, edx
	movzx	ecx, WORD PTR [rax+rdx*2]
.L2:
	mov	eax, ecx
	ret
	.cfi_endproc
.LFE6442:
	.size	half, .-half
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%d %08x %08x\n"
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB6444:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	mov	ecx, 12
	xor	edx, edx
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
	lea	rdi, 40[rsp]
	mov	QWORD PTR 32[rsp], rdx
	mov	QWORD PTR 24[rsp], 1
	rep stosd
	mov	BYTE PTR 40[rsp], 64
	mov	BYTE PTR 42[rsp], 64
	mov	BYTE PTR 44[rsp], 64
	mov	WORD PTR 72[rsp], 4112
	mov	BYTE PTR 74[rsp], 16
	ldtilecfg	ZMMWORD PTR 24[rsp]
	xor	ebx, ebx
	mov	ebp, 3
.L10:
	mov	eax, ebx
	lea	r8, a[rip]
	lea	r9, c[rip]
	cdq
	lea	r10, b[rip]
	mov	r12, r9
	mov	r14, r8
	idiv	ebp
	lea	r15, 1024[r8]
	mov	r13, r10
	mov	r11, r9
	cdq
	idiv	ebp
	mov	DWORD PTR 12[rsp], edx
.L13:
	mov	edi, DWORD PTR 12[rsp]
	call	half
	mov	edi, DWORD PTR 12[rsp]
	sal	eax, 16
	mov	DWORD PTR [r8], eax
	call	half
	or	DWORD PTR [r8], eax
	mov	edi, DWORD PTR 12[rsp]
	call	half
	mov	edi, DWORD PTR 12[rsp]
	sal	eax, 16
	mov	DWORD PTR [r10], eax
	call	half
	or	DWORD PTR [r10], eax
	cmp	ebx, 20
	jle	.L11
	call	next
	imul	eax, eax, 77773
	jmp	.L12
.L11:
	call	next
	and	eax, 4095
	add	eax, 1065353216
.L12:
	add	r8, 4
	mov	DWORD PTR [r12], eax
	add	r10, 4
	add	r12, 4
	cmp	r8, r15
	jne	.L13
	mov	eax, ebx
	cdq
	idiv	ebp
	mov	eax, 64
#APP
# 54 "tile_halves.c" 1
	tileloadd	%tmm1, [r14+rax*1]
# 0 "" 2
# 55 "tile_halves.c" 1
	tileloadd	%tmm2, [r13+rax*1]
# 0 "" 2
# 56 "tile_halves.c" 1
	tileloadd	%tmm0, [r11+rax*1]
# 0 "" 2
#NO_APP
	test	edx, edx
	jne	.L14
#APP
# 58 "tile_halves.c" 1
	tdpfp16ps	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	jmp	.L15
.L14:
	cmp	edx, 1
	jne	.L16
#APP
# 60 "tile_halves.c" 1
	tcmmimfp16ps	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	jmp	.L15
.L16:
#APP
# 62 "tile_halves.c" 1
	tcmmrlfp16ps	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
.L15:
	mov	eax, 64
#APP
# 63 "tile_halves.c" 1
	tilestored	[r11+rax*1], %tmm0
# 0 "" 2
#NO_APP
	lea	rax, c[rip+1024]
	mov	r8d, -2128831035
.L17:
	xor	r8d, DWORD PTR [r9]
	add	r9, 4
	imul	r8d, r8d, 16777619
	cmp	r9, rax
	jne	.L17
	mov	ecx, DWORD PTR [r11]
	lea	rsi, .LC0[rip]
	xor	eax, eax
	inc	ebx
	mov	edi, 2
	call	__printf_chk@PLT
	cmp	ebx, 24
	jne	.L10
	mov	rax, QWORD PTR 88[rsp]
	sub	rax, QWORD PTR fs:40
	je	.L19
	call	__stack_chk_fail@PLT
.L19:
	add	rsp, 104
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
	.cfi_endproc
.LFE6444:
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
