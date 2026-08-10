	.file	"tile_halves.c"
	.intel_syntax noprefix
	.text
	.type	next, @function
next:
.LFB6456:
	.cfi_startproc
	imul	eax, DWORD PTR seed[rip], 1664525
	add	eax, 1013904223
	mov	DWORD PTR seed[rip], eax
	shr	eax, 8
	ret
	.cfi_endproc
.LFE6456:
	.size	next, .-next
	.type	half, @function
half:
.LFB6457:
	.cfi_startproc
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	mov	ebx, edi
	call	next
	test	ebx, ebx
	je	.L8
	cmp	ebx, 1
	je	.L9
	mov	ecx, eax
	mov	edx, 2938661835
	imul	rcx, rdx
	shr	rcx, 32
	mov	edx, eax
	sub	edx, ecx
	shr	edx
	add	edx, ecx
	shr	edx, 4
	lea	ecx, [rdx+rdx*8]
	lea	edx, [rdx+rcx*2]
	cmp	eax, edx
	je	.L6
	and	eax, 33791
	or	ah, 60
	jmp	.L2
.L8:
	and	eax, 33791
	or	ah, 60
.L2:
	pop	rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L9:
	.cfi_restore_state
	movzx	eax, ax
	jmp	.L2
.L6:
	mov	edx, eax
	mov	ecx, 2938661835
	imul	rdx, rcx
	shr	rdx, 32
	sub	eax, edx
	shr	eax
	add	eax, edx
	shr	eax, 4
	mov	edx, eax
	lea	rcx, -75350304[rcx]
	imul	rdx, rcx
	shr	rdx, 35
	lea	edx, [rdx+rdx*2]
	sal	edx, 2
	sub	eax, edx
	lea	rdx, special.0[rip]
	movzx	eax, WORD PTR [rdx+rax*2]
	jmp	.L2
	.cfi_endproc
.LFE6457:
	.size	half, .-half
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%d %08x %08x\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB6459:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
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
	mov	QWORD PTR 16[rsp], 1
	mov	QWORD PTR 24[rsp], 0
	mov	QWORD PTR 32[rsp], 0
	mov	QWORD PTR 40[rsp], 0
	mov	QWORD PTR 48[rsp], 0
	mov	QWORD PTR 56[rsp], 0
	mov	QWORD PTR 64[rsp], 0
	mov	QWORD PTR 72[rsp], 0
	mov	BYTE PTR 32[rsp], 64
	mov	BYTE PTR 64[rsp], 16
	mov	BYTE PTR 34[rsp], 64
	mov	BYTE PTR 65[rsp], 16
	mov	BYTE PTR 36[rsp], 64
	mov	BYTE PTR 66[rsp], 16
	ldtilecfg	ZMMWORD PTR 16[rsp]
	mov	DWORD PTR 12[rsp], 0
	lea	r15, a[rip+1024]
	jmp	.L11
.L25:
	call	next
	imul	eax, eax, 77773
.L13:
	mov	DWORD PTR [r14], eax
	add	rbx, 4
	add	rbp, 4
	add	r14, 4
	cmp	rbx, r15
	je	.L24
.L14:
	mov	edi, r12d
	call	half
	sal	eax, 16
	mov	DWORD PTR [rbx], eax
	mov	edi, r12d
	call	half
	or	DWORD PTR [rbx], eax
	mov	edi, r12d
	call	half
	sal	eax, 16
	mov	DWORD PTR 0[rbp], eax
	mov	edi, r12d
	call	half
	or	DWORD PTR 0[rbp], eax
	cmp	DWORD PTR 12[rsp], 20
	jg	.L25
	call	next
	and	eax, 4095
	add	eax, 1065353216
	jmp	.L13
.L24:
	mov	ecx, DWORD PTR 12[rsp]
	movsx	rdx, ecx
	imul	rdx, rdx, 1431655766
	shr	rdx, 32
	mov	eax, ecx
	sar	eax, 31
	sub	edx, eax
	lea	eax, [rdx+rdx*2]
	sub	ecx, eax
	mov	edx, ecx
	lea	rax, a[rip]
	mov	esi, 64
#APP
# 54 "tile_halves.c" 1
	tileloadd	%tmm1, [rax+rsi*1]
# 0 "" 2
#NO_APP
	lea	rax, b[rip]
#APP
# 55 "tile_halves.c" 1
	tileloadd	%tmm2, [rax+rsi*1]
# 0 "" 2
#NO_APP
	lea	rax, c[rip]
#APP
# 56 "tile_halves.c" 1
	tileloadd	%tmm0, [rax+rsi*1]
# 0 "" 2
#NO_APP
	test	ecx, ecx
	jne	.L15
#APP
# 58 "tile_halves.c" 1
	tdpfp16ps	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
.L16:
	lea	rax, c[rip]
	mov	esi, 64
#APP
# 63 "tile_halves.c" 1
	tilestored	[rax+rsi*1], %tmm0
# 0 "" 2
#NO_APP
	lea	rax, 1024[rax]
	mov	r8d, -2128831035
.L18:
	xor	r8d, DWORD PTR 0[r13]
	imul	r8d, r8d, 16777619
	add	r13, 4
	cmp	r13, rax
	jne	.L18
	lea	rax, c[rip]
	mov	ecx, DWORD PTR [rax]
	lea	rsi, .LC0[rip]
	mov	edi, 2
	mov	eax, 0
	call	__printf_chk@PLT
	add	DWORD PTR 12[rsp], 1
	mov	eax, DWORD PTR 12[rsp]
	cmp	eax, 24
	je	.L19
.L11:
	mov	ecx, DWORD PTR 12[rsp]
	movsx	rax, ecx
	imul	rax, rax, 1431655766
	shr	rax, 32
	mov	edx, ecx
	sar	edx, 31
	sub	eax, edx
	movsx	r12, eax
	imul	r12, r12, 1431655766
	shr	r12, 32
	cdq
	sub	r12d, edx
	lea	edx, [r12+r12*2]
	sub	eax, edx
	mov	r12d, eax
	lea	rbx, a[rip]
	lea	rbp, b[rip]
	lea	r13, c[rip]
	mov	r14, r13
	jmp	.L14
.L15:
	cmp	ecx, 1
	je	.L26
#APP
# 62 "tile_halves.c" 1
	tcmmrlfp16ps	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	jmp	.L16
.L26:
#APP
# 60 "tile_halves.c" 1
	tcmmimfp16ps	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	jmp	.L16
.L19:
	mov	rax, QWORD PTR 88[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L27
	mov	eax, 0
	add	rsp, 104
	.cfi_remember_state
	.cfi_def_cfa_offset 56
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
.L27:
	.cfi_restore_state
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
