	.file	"tile_halves.c"
	.intel_syntax noprefix
	.text
	.data
	.align 4
	.type	seed, @object
	.size	seed, 4
seed:
	.long	99
	.local	a
	.comm	a,1024,32
	.local	b
	.comm	b,1024,32
	.local	c
	.comm	c,1024,32
	.text
	.type	next, @function
next:
.LFB4863:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	eax, DWORD PTR seed[rip]
	imul	eax, eax, 1664525
	add	eax, 1013904223
	mov	DWORD PTR seed[rip], eax
	mov	eax, DWORD PTR seed[rip]
	shr	eax, 8
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4863:
	.size	next, .-next
	.type	half, @function
half:
.LFB4864:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 24
	mov	DWORD PTR -20[rbp], edi
	call	next
	mov	DWORD PTR -4[rbp], eax
	cmp	DWORD PTR -20[rbp], 0
	jne	.L4
	mov	eax, DWORD PTR -4[rbp]
	and	eax, 33791
	or	ah, 60
	jmp	.L5
.L4:
	cmp	DWORD PTR -20[rbp], 1
	jne	.L6
	mov	eax, DWORD PTR -4[rbp]
	movzx	eax, ax
	jmp	.L5
.L6:
	mov	ecx, DWORD PTR -4[rbp]
	mov	edx, ecx
	mov	eax, 2938661835
	imul	rax, rdx
	shr	rax, 32
	mov	edx, ecx
	sub	edx, eax
	shr	edx
	add	eax, edx
	shr	eax, 4
	mov	edx, eax
	mov	eax, edx
	sal	eax, 3
	add	eax, edx
	add	eax, eax
	add	eax, edx
	sub	ecx, eax
	mov	edx, ecx
	test	edx, edx
	je	.L7
	mov	eax, DWORD PTR -4[rbp]
	and	eax, 33791
	or	ah, 60
	jmp	.L5
.L7:
	mov	edx, DWORD PTR -4[rbp]
	mov	ecx, edx
	mov	eax, 2938661835
	imul	rax, rcx
	shr	rax, 32
	sub	edx, eax
	shr	edx
	add	eax, edx
	shr	eax, 4
	mov	ecx, eax
	mov	edx, ecx
	mov	eax, 2863311531
	imul	rax, rdx
	shr	rax, 32
	mov	edx, eax
	shr	edx, 3
	mov	eax, edx
	add	eax, eax
	add	eax, edx
	sal	eax, 2
	sub	ecx, eax
	mov	edx, ecx
	mov	eax, edx
	lea	rdx, [rax+rax]
	lea	rax, special.0[rip]
	movzx	eax, WORD PTR [rdx+rax]
	movzx	eax, ax
.L5:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4864:
	.size	half, .-half
	.type	multiply, @function
multiply:
.LFB4865:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	DWORD PTR -4[rbp], edi
	lea	rax, a[rip]
	mov	edx, 64
#APP
# 54 "tile_halves.c" 1
	tileloadd	%tmm1, [rax+rdx*1]
# 0 "" 2
#NO_APP
	lea	rax, b[rip]
	mov	edx, 64
#APP
# 55 "tile_halves.c" 1
	tileloadd	%tmm2, [rax+rdx*1]
# 0 "" 2
#NO_APP
	lea	rax, c[rip]
	mov	edx, 64
#APP
# 56 "tile_halves.c" 1
	tileloadd	%tmm0, [rax+rdx*1]
# 0 "" 2
#NO_APP
	cmp	DWORD PTR -4[rbp], 0
	jne	.L10
#APP
# 58 "tile_halves.c" 1
	tdpfp16ps	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	jmp	.L11
.L10:
	cmp	DWORD PTR -4[rbp], 1
	jne	.L12
#APP
# 60 "tile_halves.c" 1
	tcmmimfp16ps	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
	jmp	.L11
.L12:
#APP
# 62 "tile_halves.c" 1
	tcmmrlfp16ps	%tmm0, %tmm1, %tmm2
# 0 "" 2
#NO_APP
.L11:
	lea	rax, c[rip]
	mov	edx, 64
#APP
# 63 "tile_halves.c" 1
	tilestored	[rax+rdx*1], %tmm0
# 0 "" 2
#NO_APP
	nop
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4865:
	.size	multiply, .-multiply
	.section	.rodata
.LC0:
	.string	"%d %08x %08x\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB4866:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 112
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -8[rbp], rax
	xor	eax, eax
	mov	QWORD PTR -80[rbp], 1
	mov	QWORD PTR -72[rbp], 0
	mov	QWORD PTR -64[rbp], 0
	mov	QWORD PTR -56[rbp], 0
	mov	QWORD PTR -48[rbp], 0
	mov	QWORD PTR -40[rbp], 0
	mov	QWORD PTR -32[rbp], 0
	mov	QWORD PTR -24[rbp], 0
	mov	DWORD PTR -108[rbp], 0
	jmp	.L14
.L15:
	mov	eax, DWORD PTR -108[rbp]
	add	eax, 8
	add	eax, eax
	cdqe
	mov	BYTE PTR -80[rbp+rax], 64
	mov	eax, DWORD PTR -108[rbp]
	add	eax, 48
	cdqe
	mov	BYTE PTR -80[rbp+rax], 16
	add	DWORD PTR -108[rbp], 1
.L14:
	cmp	DWORD PTR -108[rbp], 2
	jle	.L15
	lea	rax, -80[rbp]
	mov	QWORD PTR -88[rbp], rax
	mov	rax, QWORD PTR -88[rbp]
	ldtilecfg	ZMMWORD PTR [rax]
	nop
	mov	DWORD PTR -104[rbp], 0
	jmp	.L16
.L23:
	mov	DWORD PTR -100[rbp], 0
	jmp	.L17
.L20:
	mov	eax, DWORD PTR -104[rbp]
	movsx	rdx, eax
	imul	rdx, rdx, 1431655766
	shr	rdx, 32
	sar	eax, 31
	mov	ecx, edx
	sub	ecx, eax
	movsx	rax, ecx
	imul	rax, rax, 1431655766
	shr	rax, 32
	mov	rdx, rax
	mov	eax, ecx
	sar	eax, 31
	sub	edx, eax
	mov	eax, edx
	add	eax, eax
	add	eax, edx
	sub	ecx, eax
	mov	edx, ecx
	mov	edi, edx
	call	half
	sal	eax, 16
	mov	ecx, eax
	mov	eax, DWORD PTR -100[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, a[rip]
	mov	DWORD PTR [rdx+rax], ecx
	mov	eax, DWORD PTR -104[rbp]
	movsx	rdx, eax
	imul	rdx, rdx, 1431655766
	shr	rdx, 32
	sar	eax, 31
	mov	ecx, edx
	sub	ecx, eax
	movsx	rax, ecx
	imul	rax, rax, 1431655766
	shr	rax, 32
	mov	rdx, rax
	mov	eax, ecx
	sar	eax, 31
	sub	edx, eax
	mov	eax, edx
	add	eax, eax
	add	eax, edx
	sub	ecx, eax
	mov	edx, ecx
	mov	edi, edx
	call	half
	mov	edx, DWORD PTR -100[rbp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*4]
	lea	rdx, a[rip]
	mov	edx, DWORD PTR [rcx+rdx]
	or	eax, edx
	mov	ecx, eax
	mov	eax, DWORD PTR -100[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, a[rip]
	mov	DWORD PTR [rdx+rax], ecx
	mov	eax, DWORD PTR -104[rbp]
	movsx	rdx, eax
	imul	rdx, rdx, 1431655766
	shr	rdx, 32
	sar	eax, 31
	mov	ecx, edx
	sub	ecx, eax
	movsx	rax, ecx
	imul	rax, rax, 1431655766
	shr	rax, 32
	mov	rdx, rax
	mov	eax, ecx
	sar	eax, 31
	sub	edx, eax
	mov	eax, edx
	add	eax, eax
	add	eax, edx
	sub	ecx, eax
	mov	edx, ecx
	mov	edi, edx
	call	half
	sal	eax, 16
	mov	ecx, eax
	mov	eax, DWORD PTR -100[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, b[rip]
	mov	DWORD PTR [rdx+rax], ecx
	mov	eax, DWORD PTR -104[rbp]
	movsx	rdx, eax
	imul	rdx, rdx, 1431655766
	shr	rdx, 32
	sar	eax, 31
	mov	ecx, edx
	sub	ecx, eax
	movsx	rax, ecx
	imul	rax, rax, 1431655766
	shr	rax, 32
	mov	rdx, rax
	mov	eax, ecx
	sar	eax, 31
	sub	edx, eax
	mov	eax, edx
	add	eax, eax
	add	eax, edx
	sub	ecx, eax
	mov	edx, ecx
	mov	edi, edx
	call	half
	mov	edx, DWORD PTR -100[rbp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*4]
	lea	rdx, b[rip]
	mov	edx, DWORD PTR [rcx+rdx]
	or	eax, edx
	mov	ecx, eax
	mov	eax, DWORD PTR -100[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, b[rip]
	mov	DWORD PTR [rdx+rax], ecx
	cmp	DWORD PTR -104[rbp], 20
	jle	.L18
	call	next
	imul	eax, eax, 77773
	jmp	.L19
.L18:
	call	next
	and	eax, 4095
	add	eax, 1065353216
.L19:
	mov	edx, DWORD PTR -100[rbp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*4]
	lea	rdx, c[rip]
	mov	DWORD PTR [rcx+rdx], eax
	add	DWORD PTR -100[rbp], 1
.L17:
	cmp	DWORD PTR -100[rbp], 255
	jle	.L20
	mov	ecx, DWORD PTR -104[rbp]
	movsx	rax, ecx
	imul	rax, rax, 1431655766
	shr	rax, 32
	mov	rdx, rax
	mov	eax, ecx
	sar	eax, 31
	sub	edx, eax
	mov	eax, edx
	add	eax, eax
	add	eax, edx
	sub	ecx, eax
	mov	edx, ecx
	mov	edi, edx
	call	multiply
	mov	DWORD PTR -96[rbp], -2128831035
	mov	DWORD PTR -92[rbp], 0
	jmp	.L21
.L22:
	mov	eax, DWORD PTR -92[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, c[rip]
	mov	eax, DWORD PTR [rdx+rax]
	xor	eax, DWORD PTR -96[rbp]
	imul	eax, eax, 16777619
	mov	DWORD PTR -96[rbp], eax
	add	DWORD PTR -92[rbp], 1
.L21:
	cmp	DWORD PTR -92[rbp], 255
	jle	.L22
	mov	edi, DWORD PTR c[rip]
	mov	edx, DWORD PTR -104[rbp]
	movsx	rax, edx
	imul	rax, rax, 1431655766
	shr	rax, 32
	mov	rcx, rax
	mov	eax, edx
	sar	eax, 31
	mov	esi, ecx
	sub	esi, eax
	mov	eax, esi
	add	eax, eax
	add	eax, esi
	mov	esi, edx
	sub	esi, eax
	mov	eax, DWORD PTR -96[rbp]
	mov	ecx, eax
	mov	edx, edi
	lea	rax, .LC0[rip]
	mov	rdi, rax
	mov	eax, 0
	call	printf@PLT
	add	DWORD PTR -104[rbp], 1
.L16:
	cmp	DWORD PTR -104[rbp], 23
	jle	.L23
	mov	eax, 0
	mov	rdx, QWORD PTR -8[rbp]
	sub	rdx, QWORD PTR fs:40
	je	.L25
	call	__stack_chk_fail@PLT
.L25:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4866:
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
