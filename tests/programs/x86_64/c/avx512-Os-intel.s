	.file	"avx512.c"
	.intel_syntax noprefix
	.text
	.type	print_num, @function
print_num:
.LFB6430:
	.cfi_startproc
	sub	rsp, 40
	.cfi_def_cfa_offset 48
	mov	ecx, 22
	mov	r9d, 10
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	xor	eax, eax
	mov	BYTE PTR 23[rsp], 10
.L2:
	mov	rax, rdi
	xor	edx, edx
	mov	r8, rcx
	mov	rsi, rsp
	div	r9
	add	edx, 48
	mov	BYTE PTR [rsp+rcx], dl
	mov	rdx, rdi
	dec	rcx
	mov	rdi, rax
	cmp	rdx, 9
	ja	.L2
	movsx	rdx, r8d
	mov	eax, 1
	add	rsi, rdx
	mov	edx, 24
	mov	rdi, rax
	sub	edx, r8d
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR 24[rsp]
	sub	rax, QWORD PTR fs:40
	je	.L3
	call	__stack_chk_fail@PLT
.L3:
	add	rsp, 40
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE6430:
	.size	print_num, .-print_num
	.type	sum_bits, @function
sum_bits:
.LFB6431:
	.cfi_startproc
	xor	edx, edx
	movabs	rax, -3750763034362895579
	movabs	rcx, 1099511628211
.L8:
	cmp	rdx, rsi
	je	.L10
	movzx	r8d, BYTE PTR [rdi+rdx]
	inc	rdx
	xor	rax, r8
	imul	rax, rcx
	jmp	.L8
.L10:
	ret
	.cfi_endproc
.LFE6431:
	.size	sum_bits, .-sum_bits
	.type	dot.constprop.0, @function
dot.constprop.0:
.LFB6436:
	.cfi_startproc
	lea	rcx, g[rip]
	lea	rdx, f[rip]
	mov	eax, 200
	mov	edi, 255
	vxorps	xmm0, xmm0, xmm0
	or	esi, -1
.L13:
	cmp	eax, 16
	mov	r8d, esi
	cmovl	r8d, edi
	sub	eax, 16
	add	rcx, 64
	add	rdx, 64
	kmovw	k1, r8d
	vmovups	zmm1{k1}{z}, ZMMWORD PTR -64[rcx]
	vmovups	zmm2{k1}{z}, ZMMWORD PTR -64[rdx]
	vfmadd231ps	zmm0{k1}, zmm2, zmm1
	cmp	eax, -8
	jne	.L13
	vextractf64x4	ymm1, zmm0, 0x1
	vaddps	ymm0, ymm1, ymm0
	vextractf128	xmm1, ymm0, 0x1
	vaddps	xmm0, xmm1, xmm0
	vpermilps	xmm1, xmm0, 78
	vaddps	xmm1, xmm1, xmm0
	vmovaps	xmm0, xmm1
	vshufps	xmm1, xmm1, xmm1, 85
	vaddss	xmm0, xmm0, xmm1
	ret
	.cfi_endproc
.LFE6436:
	.size	dot.constprop.0, .-dot.constprop.0
	.type	keep_even.constprop.0, @function
keep_even.constprop.0:
.LFB6437:
	.cfi_startproc
	mov	eax, 1
	lea	rsi, a[rip]
	mov	ecx, 200
	xor	edx, edx
	mov	r9d, 255
	vpbroadcastd	zmm0, eax
	lea	rdi, b[rip]
	or	r8d, -1
.L18:
	cmp	ecx, 16
	mov	eax, r8d
	cmovl	eax, r9d
	sub	ecx, 16
	add	rsi, 64
	kmovw	k1, eax
	vmovdqu32	zmm1{k1}{z}, ZMMWORD PTR -64[rsi]
	movsx	rax, edx
	vptestnmd	k1{k1}, zmm1, zmm0
	vpcompressd	ZMMWORD PTR [rdi+rax*4]{k1}, zmm1
	kmovw	eax, k1
	popcnt	ax, ax
	movzx	eax, ax
	add	edx, eax
	cmp	ecx, -8
	jne	.L18
	mov	eax, edx
	ret
	.cfi_endproc
.LFE6437:
	.size	keep_even.constprop.0, .-keep_even.constprop.0
	.type	below.constprop.0, @function
below.constprop.0:
.LFB6438:
	.cfi_startproc
	lea	rax, a[rip]
	xor	edx, edx
	lea	rcx, 800[rax]
.L22:
	xor	esi, esi
	cmp	DWORD PTR [rax], 16
	setle	sil
	add	rax, 4
	add	edx, esi
	cmp	rcx, rax
	jne	.L22
	mov	eax, edx
	ret
	.cfi_endproc
.LFE6438:
	.size	below.constprop.0, .-below.constprop.0
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB6435:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	xor	esi, esi
	lea	rdi, a[rip]
	lea	r9, at[rip]
	lea	r10, bytes[rip]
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
	lea	rbp, words[rip]
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	lea	rbx, longs[rip]
	push	rcx
	.cfi_def_cfa_offset 64
	mov	ecx, DWORD PTR seed[rip]
.L25:
	imul	ecx, ecx, 1103515245
	mov	r8d, 1000
	add	ecx, 12345
	mov	eax, ecx
	shr	eax, 8
	cdq
	idiv	r8d
	mov	eax, ecx
	mov	r8d, 200
	shr	eax, 16
	sub	edx, 500
	mov	DWORD PTR [rdi+rsi*4], edx
	xor	edx, edx
	div	r8d
	mov	eax, ecx
	shr	eax, 11
	mov	BYTE PTR [r10+rsi], al
	mov	eax, ecx
	shr	eax, 13
	mov	WORD PTR 0[rbp+rsi*2], ax
	mov	eax, ecx
	imul	rax, rax
	mov	QWORD PTR [rbx+rsi*8], rax
	mov	DWORD PTR [r9+rsi*4], edx
	inc	rsi
	cmp	rsi, 200
	jne	.L25
	vmovss	xmm1, DWORD PTR .LC1[rip]
	xor	ecx, ecx
	lea	r12, b[rip]
	lea	r13, other[rip]
	mov	r11d, 3
	movabs	r14, -7046029254386353131
	lea	rsi, f[rip]
.L32:
	movsx	rax, DWORD PTR [r9+rcx*4]
	mov	r8d, DWORD PTR [rdi+rcx*4]
	mov	edx, DWORD PTR [rdi+rax*4]
	mov	eax, r8d
	sar	eax, 2
	test	edx, edx
	jle	.L27
	lea	eax, [rdx+rdx*2]
.L27:
	mov	DWORD PTR [r12+rcx*4], eax
	mov	al, BYTE PTR [r10+rcx]
	mov	edx, eax
	xor	edx, 90
	cmp	al, 100
	jbe	.L29
	lea	edx, -100[rax]
.L29:
	mov	BYTE PTR 0[r13+rcx], dl
	mov	dx, WORD PTR 0[rbp+rcx*2]
	imul	eax, edx, 7
	cmp	dx, 9000
	jbe	.L31
	mov	eax, edx
	xor	edx, edx
	div	r11w
.L31:
	mov	WORD PTR 0[rbp+rcx*2], ax
	mov	rax, QWORD PTR [rbx+rcx*8]
	vcvtsi2ss	xmm0, xmm0, r8d
	mov	rdx, rax
	shr	rax, 29
	imul	rdx, r14
	vmulss	xmm0, xmm0, xmm1
	xor	rax, rdx
	mov	QWORD PTR [rbx+rcx*8], rax
	vmovss	DWORD PTR [rsi+rcx*4], xmm0
	inc	rcx
	cmp	rcx, 200
	jne	.L32
	vmovss	xmm4, DWORD PTR .LC4[rip]
	vmovss	xmm5, DWORD PTR .LC5[rip]
	xor	eax, eax
	vxorps	xmm3, xmm3, xmm3
	vmovsd	xmm2, QWORD PTR .LC6[rip]
	vmovss	xmm6, DWORD PTR .LC3[rip]
	lea	rdx, g[rip]
	lea	r15, d[rip]
	lea	r14, h[rip]
.L36:
	vmovss	xmm0, DWORD PTR [rsi+rax*4]
	vcomiss	xmm3, xmm0
	vxorps	xmm1, xmm0, xmm6
	ja	.L35
	vmovaps	xmm1, xmm0
	vfmadd132ss	xmm1, xmm5, xmm4
.L35:
	vmovss	DWORD PTR [rdx+rax*4], xmm1
	vcvtusi2sd	xmm1, xmm1, QWORD PTR [rbx+rax*8]
	vcvtss2sh	xmm0, xmm0, xmm0
	vdivsd	xmm1, xmm1, xmm2
	vmovsd	QWORD PTR [r15+rax*8], xmm1
	vcvtsi2sh	xmm1, xmm1, DWORD PTR [rdi+rax*4]
	vfmadd132sh	xmm0, xmm1, WORD PTR .LC7[rip]
	vmovw	WORD PTR [r14+rax*2], xmm0
	inc	rax
	cmp	rax, 200
	jne	.L36
	mov	esi, 800
	mov	rdi, r12
	call	sum_bits
	mov	rdi, rax
	call	print_num
	mov	esi, 200
	mov	rdi, r13
	call	sum_bits
	mov	rdi, rax
	call	print_num
	mov	esi, 400
	mov	rdi, rbp
	call	sum_bits
	mov	rdi, rax
	call	print_num
	mov	esi, 1600
	mov	rdi, rbx
	call	sum_bits
	mov	rdi, rax
	call	print_num
	lea	rdx, g[rip]
	mov	esi, 800
	mov	rdi, rdx
	call	sum_bits
	mov	rdi, rax
	call	print_num
	mov	esi, 1600
	mov	rdi, r15
	call	sum_bits
	mov	rdi, rax
	call	print_num
	mov	esi, 400
	mov	rdi, r14
	call	sum_bits
	mov	rdi, rax
	call	print_num
	call	below.constprop.0
	movsx	rdi, eax
	call	print_num
	call	keep_even.constprop.0
	movsx	rbx, eax
	mov	rdi, rbx
	call	print_num
	lea	rsi, 0[0+rbx*4]
	mov	rdi, r12
	call	sum_bits
	mov	rdi, rax
	call	print_num
	call	dot.constprop.0
	vaddss	xmm0, xmm0, DWORD PTR .LC8[rip]
	vcvttss2usi	rdi, xmm0
	call	print_num
	pop	rdx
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
.LFE6435:
	.size	main, .-main
	.local	h
	.comm	h,400,32
	.local	d
	.comm	d,1600,32
	.local	g
	.comm	g,800,32
	.local	f
	.comm	f,800,32
	.local	longs
	.comm	longs,1600,32
	.local	words
	.comm	words,400,32
	.local	other
	.comm	other,200,32
	.local	bytes
	.comm	bytes,200,32
	.local	at
	.comm	at,800,32
	.local	b
	.comm	b,800,32
	.local	a
	.comm	a,800,32
	.data
	.align 4
	.type	seed, @object
	.size	seed, 4
seed:
	.long	9
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC1:
	.long	1040187392
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC3:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.section	.rodata.cst4
	.align 4
.LC4:
	.long	1056964608
	.align 4
.LC5:
	.long	1065353216
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC6:
	.long	0
	.long	1074266112
	.set	.LC7,.LC1+2
	.section	.rodata.cst4
	.align 4
.LC8:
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
