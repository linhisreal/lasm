	.file	"avx512.c"
	.intel_syntax noprefix
	.text
	.type	sys3, @function
sys3:
.LFB4863:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	QWORD PTR -24[rbp], rdi
	mov	QWORD PTR -32[rbp], rsi
	mov	QWORD PTR -40[rbp], rdx
	mov	QWORD PTR -48[rbp], rcx
	mov	rax, QWORD PTR -24[rbp]
	mov	rdi, QWORD PTR -32[rbp]
	mov	rsi, QWORD PTR -40[rbp]
	mov	rdx, QWORD PTR -48[rbp]
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	QWORD PTR -8[rbp], rax
	mov	rax, QWORD PTR -8[rbp]
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4863:
	.size	sys3, .-sys3
	.type	print, @function
print:
.LFB4864:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 16
	mov	QWORD PTR -8[rbp], rdi
	mov	QWORD PTR -16[rbp], rsi
	mov	rax, QWORD PTR -8[rbp]
	mov	rdx, QWORD PTR -16[rbp]
	mov	rcx, rdx
	mov	rdx, rax
	mov	esi, 1
	mov	edi, 1
	call	sys3
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4864:
	.size	print, .-print
	.type	print_num, @function
print_num:
.LFB4865:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 64
	mov	QWORD PTR -56[rbp], rdi
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -8[rbp], rax
	xor	eax, eax
	mov	DWORD PTR -36[rbp], 23
	mov	eax, DWORD PTR -36[rbp]
	cdqe
	mov	BYTE PTR -32[rbp+rax], 10
.L5:
	mov	rcx, QWORD PTR -56[rbp]
	movabs	rdx, -3689348814741910323
	mov	rax, rcx
	mul	rdx
	shr	rdx, 3
	mov	rax, rdx
	sal	rax, 2
	add	rax, rdx
	add	rax, rax
	sub	rcx, rax
	mov	rdx, rcx
	mov	eax, edx
	add	eax, 48
	dec	DWORD PTR -36[rbp]
	mov	edx, eax
	mov	eax, DWORD PTR -36[rbp]
	cdqe
	mov	BYTE PTR -32[rbp+rax], dl
	mov	rax, QWORD PTR -56[rbp]
	movabs	rdx, -3689348814741910323
	mul	rdx
	mov	rax, rdx
	shr	rax, 3
	mov	QWORD PTR -56[rbp], rax
	cmp	QWORD PTR -56[rbp], 0
	jne	.L5
	mov	eax, 24
	sub	eax, DWORD PTR -36[rbp]
	cdqe
	mov	edx, DWORD PTR -36[rbp]
	movsx	rdx, edx
	lea	rcx, -32[rbp]
	add	rdx, rcx
	mov	rsi, rax
	mov	rdi, rdx
	call	print
	nop
	mov	rax, QWORD PTR -8[rbp]
	sub	rax, QWORD PTR fs:40
	je	.L6
	call	__stack_chk_fail@PLT
.L6:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4865:
	.size	print_num, .-print_num
	.data
	.align 4
	.type	seed, @object
	.size	seed, 4
seed:
	.long	9
	.local	a
	.comm	a,800,32
	.local	b
	.comm	b,800,32
	.local	at
	.comm	at,800,32
	.local	bytes
	.comm	bytes,200,32
	.local	other
	.comm	other,200,32
	.local	words
	.comm	words,400,32
	.local	longs
	.comm	longs,1600,32
	.local	f
	.comm	f,800,32
	.local	g
	.comm	g,800,32
	.local	d
	.comm	d,1600,32
	.local	h
	.comm	h,400,32
	.text
	.type	sum_bits, @function
sum_bits:
.LFB4866:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	QWORD PTR -40[rbp], rdi
	mov	QWORD PTR -48[rbp], rsi
	mov	rax, QWORD PTR -40[rbp]
	mov	QWORD PTR -8[rbp], rax
	movabs	rax, -3750763034362895579
	mov	QWORD PTR -24[rbp], rax
	mov	QWORD PTR -16[rbp], 0
	jmp	.L8
.L9:
	mov	rdx, QWORD PTR -8[rbp]
	mov	rax, QWORD PTR -16[rbp]
	add	rax, rdx
	movzx	eax, BYTE PTR [rax]
	movzx	eax, al
	xor	rax, QWORD PTR -24[rbp]
	movabs	rdx, 1099511628211
	imul	rax, rdx
	mov	QWORD PTR -24[rbp], rax
	inc	QWORD PTR -16[rbp]
.L8:
	mov	rax, QWORD PTR -16[rbp]
	cmp	rax, QWORD PTR -48[rbp]
	jb	.L9
	mov	rax, QWORD PTR -24[rbp]
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4866:
	.size	sum_bits, .-sum_bits
	.type	below, @function
below:
.LFB4867:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	QWORD PTR -24[rbp], rdi
	mov	DWORD PTR -28[rbp], esi
	mov	DWORD PTR -32[rbp], edx
	mov	DWORD PTR -8[rbp], 0
	mov	DWORD PTR -4[rbp], 0
	jmp	.L12
.L13:
	mov	eax, DWORD PTR -4[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR -24[rbp]
	add	rax, rdx
	mov	eax, DWORD PTR [rax]
	cmp	DWORD PTR -32[rbp], eax
	setg	al
	movzx	eax, al
	add	DWORD PTR -8[rbp], eax
	inc	DWORD PTR -4[rbp]
.L12:
	mov	eax, DWORD PTR -4[rbp]
	cmp	eax, DWORD PTR -28[rbp]
	jl	.L13
	mov	eax, DWORD PTR -8[rbp]
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4867:
	.size	below, .-below
	.type	keep_even, @function
keep_even:
.LFB4868:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	and	rsp, -64
	sub	rsp, 264
	mov	QWORD PTR -48[rsp], rdi
	mov	QWORD PTR -56[rsp], rsi
	mov	DWORD PTR -60[rsp], edx
	mov	DWORD PTR -20[rsp], 0
	mov	DWORD PTR -16[rsp], 0
	jmp	.L16
.L23:
	mov	eax, DWORD PTR -60[rsp]
	sub	eax, DWORD PTR -16[rsp]
	cmp	eax, 15
	jg	.L17
	mov	eax, DWORD PTR -60[rsp]
	sub	eax, DWORD PTR -16[rsp]
	mov	edx, 1
	shlx	eax, edx, eax
	dec	eax
	jmp	.L18
.L17:
	mov	eax, -1
.L18:
	mov	WORD PTR -30[rsp], ax
	mov	eax, DWORD PTR -16[rsp]
	cdqe
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR -56[rsp]
	add	rdx, rax
	movzx	eax, WORD PTR -30[rsp]
	mov	WORD PTR -22[rsp], ax
	mov	QWORD PTR [rsp], rdx
	movzx	edx, WORD PTR -22[rsp]
	vpxor	xmm0, xmm0, xmm0
	mov	rax, QWORD PTR [rsp]
	kmovw	k1, edx
	vmovdqu32	zmm0{k1}, ZMMWORD PTR [rax]
	vmovdqa64	ZMMWORD PTR 8[rsp], zmm0
	mov	DWORD PTR -12[rsp], 1
	vpbroadcastd	zmm0, DWORD PTR -12[rsp]
	vmovdqa64	zmm1, zmm0
	movzx	eax, WORD PTR -30[rsp]
	mov	WORD PTR -24[rsp], ax
	vmovdqa64	zmm0, ZMMWORD PTR 8[rsp]
	vmovdqa64	ZMMWORD PTR 136[rsp], zmm0
	vmovdqa64	ZMMWORD PTR 200[rsp], zmm1
	movzx	eax, WORD PTR -24[rsp]
	vmovdqa32	zmm1, ZMMWORD PTR 200[rsp]
	vmovdqa32	zmm0, ZMMWORD PTR 136[rsp]
	kmovw	k2, eax
	vptestnmd	k0{k2}, zmm0, zmm1
	kmovw	eax, k0
	mov	WORD PTR -28[rsp], ax
	movzx	eax, WORD PTR -28[rsp]
	mov	edx, DWORD PTR -20[rsp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*4]
	mov	rdx, QWORD PTR -48[rsp]
	add	rdx, rcx
	mov	QWORD PTR -8[rsp], rdx
	mov	WORD PTR -26[rsp], ax
	vmovdqa64	zmm0, ZMMWORD PTR 8[rsp]
	vmovdqa64	ZMMWORD PTR 72[rsp], zmm0
	movzx	edx, WORD PTR -26[rsp]
	vmovdqa32	zmm0, ZMMWORD PTR 72[rsp]
	mov	rax, QWORD PTR -8[rsp]
	kmovw	k3, edx
	vpcompressd	ZMMWORD PTR [rax]{k3}, zmm0
	nop
	movzx	eax, WORD PTR -28[rsp]
	popcnt	eax, eax
	add	DWORD PTR -20[rsp], eax
	add	DWORD PTR -16[rsp], 16
.L16:
	mov	eax, DWORD PTR -16[rsp]
	cmp	eax, DWORD PTR -60[rsp]
	jl	.L23
	mov	eax, DWORD PTR -20[rsp]
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4868:
	.size	keep_even, .-keep_even
	.type	dot, @function
dot:
.LFB4869:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	and	rsp, -64
	sub	rsp, 704
	mov	QWORD PTR 40[rsp], rdi
	mov	QWORD PTR 32[rsp], rsi
	mov	DWORD PTR 28[rsp], edx
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 696[rsp], rax
	xor	eax, eax
	vxorps	xmm0, xmm0, xmm0
	vmovaps	ZMMWORD PTR 320[rsp], zmm0
	mov	DWORD PTR 60[rsp], 0
	jmp	.L27
.L35:
	mov	eax, DWORD PTR 28[rsp]
	sub	eax, DWORD PTR 60[rsp]
	cmp	eax, 15
	jg	.L28
	mov	eax, DWORD PTR 28[rsp]
	sub	eax, DWORD PTR 60[rsp]
	mov	edx, 1
	shlx	eax, edx, eax
	dec	eax
	jmp	.L29
.L28:
	mov	eax, -1
.L29:
	mov	WORD PTR 52[rsp], ax
	movzx	eax, WORD PTR 52[rsp]
	mov	edx, DWORD PTR 60[rsp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*4]
	mov	rdx, QWORD PTR 32[rsp]
	add	rcx, rdx
	movzx	edx, WORD PTR 52[rsp]
	mov	WORD PTR 58[rsp], dx
	mov	QWORD PTR 72[rsp], rcx
	movzx	ecx, WORD PTR 58[rsp]
	vxorps	xmm0, xmm0, xmm0
	mov	rdx, QWORD PTR 72[rsp]
	kmovw	k1, ecx
	vmovups	zmm0{k1}, ZMMWORD PTR [rdx]
	nop
	mov	edx, DWORD PTR 60[rsp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*4]
	mov	rdx, QWORD PTR 40[rsp]
	add	rcx, rdx
	movzx	edx, WORD PTR 52[rsp]
	mov	WORD PTR 56[rsp], dx
	mov	QWORD PTR 64[rsp], rcx
	movzx	ecx, WORD PTR 56[rsp]
	vxorps	xmm1, xmm1, xmm1
	mov	rdx, QWORD PTR 64[rsp]
	kmovw	k2, ecx
	vmovups	zmm1{k2}, ZMMWORD PTR [rdx]
	nop
	vmovaps	ZMMWORD PTR 384[rsp], zmm1
	vmovaps	ZMMWORD PTR 448[rsp], zmm0
	vmovaps	zmm0, ZMMWORD PTR 320[rsp]
	vmovaps	ZMMWORD PTR 512[rsp], zmm0
	mov	WORD PTR 54[rsp], ax
	movzx	eax, WORD PTR 54[rsp]
	cwde
	vmovaps	zmm2, ZMMWORD PTR 384[rsp]
	vmovaps	zmm1, ZMMWORD PTR 448[rsp]
	vmovaps	zmm0, ZMMWORD PTR 512[rsp]
	kmovw	k3, eax
	vfmadd231ps	zmm0{k3}, zmm2, zmm1
	nop
	vmovaps	ZMMWORD PTR 320[rsp], zmm0
	add	DWORD PTR 60[rsp], 16
.L27:
	mov	eax, DWORD PTR 60[rsp]
	cmp	eax, DWORD PTR 28[rsp]
	jl	.L35
	vmovaps	zmm0, ZMMWORD PTR 320[rsp]
	vmovaps	ZMMWORD PTR 576[rsp], zmm0
	vmovapd	ymm1, YMMWORD PTR 160[rsp]
	vmovapd	zmm0, ZMMWORD PTR 576[rsp]
	mov	eax, -1
	kmovb	k4, eax
	vextractf64x4	ymm1{k4}, zmm0, 0x1
	vmovapd	YMMWORD PTR 192[rsp], ymm1
	vmovapd	ymm1, YMMWORD PTR 224[rsp]
	vmovapd	zmm0, ZMMWORD PTR 576[rsp]
	mov	eax, -1
	kmovb	k5, eax
	vextractf64x4	ymm1{k5}, zmm0, 0x0
	vmovapd	YMMWORD PTR 256[rsp], ymm1
	vmovaps	ymm0, YMMWORD PTR 192[rsp]
	vaddps	ymm0, ymm0, YMMWORD PTR 256[rsp]
	vmovaps	YMMWORD PTR 288[rsp], ymm0
	vmovaps	ymm0, YMMWORD PTR 288[rsp]
	vextractf128	XMMWORD PTR 96[rsp], ymm0, 0x1
	vmovaps	ymm0, YMMWORD PTR 288[rsp]
	vmovaps	XMMWORD PTR 112[rsp], xmm0
	vmovaps	xmm0, XMMWORD PTR 96[rsp]
	vaddps	xmm0, xmm0, XMMWORD PTR 112[rsp]
	vmovaps	XMMWORD PTR 128[rsp], xmm0
	vmovaps	xmm0, XMMWORD PTR 128[rsp]
	vpermilps	xmm0, xmm0, 78
	vmovaps	XMMWORD PTR 144[rsp], xmm0
	vmovaps	xmm0, XMMWORD PTR 128[rsp]
	vaddps	xmm0, xmm0, XMMWORD PTR 144[rsp]
	vmovaps	XMMWORD PTR 80[rsp], xmm0
	vmovss	xmm1, DWORD PTR 80[rsp]
	vmovss	xmm0, DWORD PTR 84[rsp]
	vaddss	xmm0, xmm1, xmm0
	mov	rax, QWORD PTR 696[rsp]
	sub	rax, QWORD PTR fs:40
	je	.L40
	call	__stack_chk_fail@PLT
.L40:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4869:
	.size	dot, .-dot
	.globl	main
	.type	main, @function
main:
.LFB4870:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 32
	mov	eax, DWORD PTR seed[rip]
	mov	DWORD PTR -20[rbp], eax
	mov	DWORD PTR -16[rbp], 0
	jmp	.L42
.L43:
	mov	eax, DWORD PTR -20[rbp]
	imul	eax, eax, 1103515245
	add	eax, 12345
	mov	DWORD PTR -20[rbp], eax
	mov	eax, DWORD PTR -20[rbp]
	shr	eax, 8
	mov	edx, eax
	movsx	rax, edx
	imul	rax, rax, 274877907
	shr	rax, 32
	sar	eax, 6
	mov	ecx, edx
	sar	ecx, 31
	sub	eax, ecx
	imul	ecx, eax, 1000
	mov	eax, edx
	sub	eax, ecx
	lea	ecx, -500[rax]
	mov	eax, DWORD PTR -16[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, a[rip]
	mov	DWORD PTR [rdx+rax], ecx
	mov	eax, DWORD PTR -20[rbp]
	shr	eax, 16
	mov	ecx, eax
	mov	eax, ecx
	imul	rax, rax, 1374389535
	shr	rax, 32
	shr	eax, 6
	imul	edx, eax, 200
	mov	eax, ecx
	sub	eax, edx
	mov	ecx, eax
	mov	eax, DWORD PTR -16[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, at[rip]
	mov	DWORD PTR [rdx+rax], ecx
	mov	eax, DWORD PTR -20[rbp]
	shr	eax, 11
	mov	ecx, eax
	mov	eax, DWORD PTR -16[rbp]
	cdqe
	lea	rdx, bytes[rip]
	mov	BYTE PTR [rax+rdx], cl
	mov	eax, DWORD PTR -20[rbp]
	shr	eax, 13
	mov	ecx, eax
	mov	eax, DWORD PTR -16[rbp]
	cdqe
	lea	rdx, [rax+rax]
	lea	rax, words[rip]
	mov	WORD PTR [rdx+rax], cx
	mov	edx, DWORD PTR -20[rbp]
	mov	eax, DWORD PTR -20[rbp]
	imul	rax, rdx
	mov	edx, DWORD PTR -16[rbp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*8]
	lea	rdx, longs[rip]
	mov	QWORD PTR [rcx+rdx], rax
	inc	DWORD PTR -16[rbp]
.L42:
	cmp	DWORD PTR -16[rbp], 199
	jle	.L43
	mov	DWORD PTR -12[rbp], 0
	jmp	.L44
.L51:
	mov	eax, DWORD PTR -12[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, at[rip]
	mov	eax, DWORD PTR [rdx+rax]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, a[rip]
	mov	eax, DWORD PTR [rdx+rax]
	test	eax, eax
	jle	.L45
	mov	eax, DWORD PTR -12[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, at[rip]
	mov	eax, DWORD PTR [rdx+rax]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, a[rip]
	mov	edx, DWORD PTR [rdx+rax]
	mov	eax, edx
	add	eax, eax
	add	eax, edx
	jmp	.L46
.L45:
	mov	eax, DWORD PTR -12[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, a[rip]
	mov	eax, DWORD PTR [rdx+rax]
	sar	eax, 2
.L46:
	mov	edx, DWORD PTR -12[rbp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*4]
	lea	rdx, b[rip]
	mov	DWORD PTR [rcx+rdx], eax
	mov	eax, DWORD PTR -12[rbp]
	cdqe
	lea	rdx, bytes[rip]
	movzx	eax, BYTE PTR [rax+rdx]
	cmp	al, 100
	jbe	.L47
	mov	eax, DWORD PTR -12[rbp]
	cdqe
	lea	rdx, bytes[rip]
	movzx	eax, BYTE PTR [rax+rdx]
	sub	eax, 100
	jmp	.L48
.L47:
	mov	eax, DWORD PTR -12[rbp]
	cdqe
	lea	rdx, bytes[rip]
	movzx	eax, BYTE PTR [rax+rdx]
	xor	eax, 90
.L48:
	mov	edx, DWORD PTR -12[rbp]
	movsx	rdx, edx
	lea	rcx, other[rip]
	mov	BYTE PTR [rdx+rcx], al
	mov	eax, DWORD PTR -12[rbp]
	cdqe
	lea	rdx, [rax+rax]
	lea	rax, words[rip]
	movzx	eax, WORD PTR [rdx+rax]
	cmp	ax, 9000
	jbe	.L49
	mov	eax, DWORD PTR -12[rbp]
	cdqe
	lea	rdx, [rax+rax]
	lea	rax, words[rip]
	movzx	eax, WORD PTR [rdx+rax]
	movzx	eax, ax
	imul	eax, eax, 43691
	shr	eax, 16
	shr	ax
	jmp	.L50
.L49:
	mov	eax, DWORD PTR -12[rbp]
	cdqe
	lea	rdx, [rax+rax]
	lea	rax, words[rip]
	movzx	edx, WORD PTR [rdx+rax]
	mov	eax, edx
	sal	eax, 3
	sub	eax, edx
.L50:
	mov	edx, DWORD PTR -12[rbp]
	movsx	rdx, edx
	lea	rcx, [rdx+rdx]
	lea	rdx, words[rip]
	mov	WORD PTR [rcx+rdx], ax
	mov	eax, DWORD PTR -12[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, longs[rip]
	mov	rdx, QWORD PTR [rdx+rax]
	movabs	rax, -7046029254386353131
	imul	rax, rdx
	mov	edx, DWORD PTR -12[rbp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*8]
	lea	rdx, longs[rip]
	mov	rdx, QWORD PTR [rcx+rdx]
	shr	rdx, 29
	xor	rax, rdx
	mov	rcx, rax
	mov	eax, DWORD PTR -12[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, longs[rip]
	mov	QWORD PTR [rdx+rax], rcx
	mov	eax, DWORD PTR -12[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, a[rip]
	mov	eax, DWORD PTR [rdx+rax]
	vcvtsi2ss	xmm0, xmm0, eax
	vmovss	xmm1, DWORD PTR .LC0[rip]
	vdivss	xmm0, xmm0, xmm1
	mov	eax, DWORD PTR -12[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, f[rip]
	vmovss	DWORD PTR [rdx+rax], xmm0
	inc	DWORD PTR -12[rbp]
.L44:
	cmp	DWORD PTR -12[rbp], 199
	jle	.L51
	mov	DWORD PTR -8[rbp], 0
	jmp	.L52
.L56:
	mov	eax, DWORD PTR -8[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, f[rip]
	vmovss	xmm1, DWORD PTR [rdx+rax]
	vxorps	xmm0, xmm0, xmm0
	vcomiss	xmm0, xmm1
	jbe	.L59
	mov	eax, DWORD PTR -8[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, f[rip]
	vmovss	xmm0, DWORD PTR [rdx+rax]
	vmovss	xmm1, DWORD PTR .LC2[rip]
	vxorps	xmm0, xmm0, xmm1
	jmp	.L55
.L59:
	mov	eax, DWORD PTR -8[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, f[rip]
	vmovss	xmm1, DWORD PTR [rdx+rax]
	vmovss	xmm0, DWORD PTR .LC3[rip]
	vmulss	xmm0, xmm1, xmm0
	vmovss	xmm1, DWORD PTR .LC4[rip]
	vaddss	xmm0, xmm0, xmm1
.L55:
	mov	eax, DWORD PTR -8[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, g[rip]
	vmovss	DWORD PTR [rdx+rax], xmm0
	mov	eax, DWORD PTR -8[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, longs[rip]
	mov	rax, QWORD PTR [rdx+rax]
	vcvtusi2sd	xmm0, xmm0, rax
	vmovsd	xmm1, QWORD PTR .LC5[rip]
	vdivsd	xmm0, xmm0, xmm1
	mov	eax, DWORD PTR -8[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, d[rip]
	vmovsd	QWORD PTR [rdx+rax], xmm0
	mov	eax, DWORD PTR -8[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, f[rip]
	vmovss	xmm0, DWORD PTR [rdx+rax]
	vcvtss2sh	xmm0, xmm0, xmm0
	vmovw	xmm1, WORD PTR .LC6[rip]
	vmulsh	xmm1, xmm0, xmm1
	mov	eax, DWORD PTR -8[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, a[rip]
	mov	eax, DWORD PTR [rdx+rax]
	vcvtsi2sh	xmm0, xmm0, eax
	vaddsh	xmm0, xmm1, xmm0
	mov	eax, DWORD PTR -8[rbp]
	cdqe
	lea	rdx, [rax+rax]
	lea	rax, h[rip]
	vmovw	WORD PTR [rdx+rax], xmm0
	inc	DWORD PTR -8[rbp]
.L52:
	cmp	DWORD PTR -8[rbp], 199
	jle	.L56
	mov	esi, 800
	lea	rax, b[rip]
	mov	rdi, rax
	call	sum_bits
	mov	rdi, rax
	call	print_num
	mov	esi, 200
	lea	rax, other[rip]
	mov	rdi, rax
	call	sum_bits
	mov	rdi, rax
	call	print_num
	mov	esi, 400
	lea	rax, words[rip]
	mov	rdi, rax
	call	sum_bits
	mov	rdi, rax
	call	print_num
	mov	esi, 1600
	lea	rax, longs[rip]
	mov	rdi, rax
	call	sum_bits
	mov	rdi, rax
	call	print_num
	mov	esi, 800
	lea	rax, g[rip]
	mov	rdi, rax
	call	sum_bits
	mov	rdi, rax
	call	print_num
	mov	esi, 1600
	lea	rax, d[rip]
	mov	rdi, rax
	call	sum_bits
	mov	rdi, rax
	call	print_num
	mov	esi, 400
	lea	rax, h[rip]
	mov	rdi, rax
	call	sum_bits
	mov	rdi, rax
	call	print_num
	mov	edx, 17
	mov	esi, 200
	lea	rax, a[rip]
	mov	rdi, rax
	call	below
	cdqe
	mov	rdi, rax
	call	print_num
	mov	edx, 200
	lea	rax, a[rip]
	mov	rsi, rax
	lea	rax, b[rip]
	mov	rdi, rax
	call	keep_even
	mov	DWORD PTR -4[rbp], eax
	mov	eax, DWORD PTR -4[rbp]
	cdqe
	mov	rdi, rax
	call	print_num
	mov	eax, DWORD PTR -4[rbp]
	cdqe
	sal	rax, 2
	mov	rsi, rax
	lea	rax, b[rip]
	mov	rdi, rax
	call	sum_bits
	mov	rdi, rax
	call	print_num
	mov	edx, 200
	lea	rax, g[rip]
	mov	rsi, rax
	lea	rax, f[rip]
	mov	rdi, rax
	call	dot
	vmovd	eax, xmm0
	vmovss	xmm0, DWORD PTR .LC7[rip]
	vmovd	xmm2, eax
	vaddss	xmm0, xmm2, xmm0
	vcvttss2usi	rax, xmm0
	mov	rdi, rax
	call	print_num
	mov	eax, 0
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4870:
	.size	main, .-main
	.section	.rodata
	.align 4
.LC0:
	.long	1090519040
	.align 16
.LC2:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.align 4
.LC3:
	.long	1056964608
	.align 4
.LC4:
	.long	1065353216
	.align 8
.LC5:
	.long	0
	.long	1074266112
	.align 2
.LC6:
	.value	15872
	.align 4
.LC7:
	.long	1203982336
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
