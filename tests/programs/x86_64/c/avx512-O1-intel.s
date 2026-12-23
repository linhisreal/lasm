	.file	"avx512.c"
	.intel_syntax noprefix
	.text
	.type	print_num, @function
print_num:
.LFB6435:
	.cfi_startproc
	sub	rsp, 40
	.cfi_def_cfa_offset 48
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	xor	eax, eax
	mov	BYTE PTR 23[rsp], 10
	mov	ecx, 22
	movabs	r9, -3689348814741910323
.L2:
	mov	rax, rdi
	mul	r9
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	mov	rax, rdi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR [rsp+rcx], al
	mov	rax, rdi
	mov	rdi, rdx
	mov	r8, rcx
	dec	rcx
	cmp	rax, 9
	ja	.L2
	mov	eax, 1
	movsx	rdx, r8d
	lea	rsi, [rsp+rdx]
	mov	edx, 24
	sub	edx, r8d
	movsx	rdx, edx
	mov	rdi, rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR 24[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L6
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L6:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE6435:
	.size	print_num, .-print_num
	.type	sum_bits, @function
sum_bits:
.LFB6436:
	.cfi_startproc
	movabs	rax, -3750763034362895579
	test	rsi, rsi
	je	.L7
	mov	rdx, rdi
	add	rdi, rsi
	movabs	rsi, 1099511628211
.L9:
	movzx	ecx, BYTE PTR [rdx]
	xor	rax, rcx
	imul	rax, rsi
	inc	rdx
	cmp	rdx, rdi
	jne	.L9
.L7:
	ret
	.cfi_endproc
.LFE6436:
	.size	sum_bits, .-sum_bits
	.type	below, @function
below:
.LFB6437:
	.cfi_startproc
	test	esi, esi
	jle	.L15
	mov	rax, rdi
	movsx	rsi, esi
	lea	rdi, [rdi+rsi*4]
	mov	ecx, 0
.L14:
	cmp	DWORD PTR [rax], edx
	setl	sil
	movzx	esi, sil
	add	ecx, esi
	add	rax, 4
	cmp	rax, rdi
	jne	.L14
.L12:
	mov	eax, ecx
	ret
.L15:
	mov	ecx, 0
	jmp	.L12
	.cfi_endproc
.LFE6437:
	.size	below, .-below
	.type	keep_even, @function
keep_even:
.LFB6438:
	.cfi_startproc
	mov	r8, rdi
	test	edx, edx
	jle	.L21
	mov	ecx, edx
	lea	r10d, -16[rdx]
	dec	edx
	and	edx, -16
	sub	r10d, edx
	mov	edi, 0
	mov	r9d, -1
	mov	r11d, 1
	vpbroadcastd	zmm1, r11d
.L20:
	mov	edx, r9d
	shlx	eax, r11d, ecx
	dec	eax
	cmp	ecx, 16
	cmovl	edx, eax
	kmovw	k1, edx
	vmovdqu32	zmm0{k1}{z}, ZMMWORD PTR [rsi]
	vptestnmd	k1{k1}, zmm0, zmm1
	movsx	rdx, edi
	kmovw	eax, k1
	vpcompressd	ZMMWORD PTR [r8+rdx*4]{k1}, zmm0
	popcnt	eax, eax
	add	edi, eax
	sub	ecx, 16
	add	rsi, 64
	cmp	ecx, r10d
	jne	.L20
.L17:
	mov	eax, edi
	ret
.L21:
	mov	edi, 0
	jmp	.L17
	.cfi_endproc
.LFE6438:
	.size	keep_even, .-keep_even
	.type	dot, @function
dot:
.LFB6439:
	.cfi_startproc
	test	edx, edx
	jle	.L28
	mov	ecx, edx
	lea	r9d, -16[rdx]
	dec	edx
	and	edx, -16
	sub	r9d, edx
	vxorps	xmm0, xmm0, xmm0
	mov	r8d, -1
	mov	r10d, 1
.L27:
	mov	edx, r8d
	shlx	eax, r10d, ecx
	dec	eax
	cmp	ecx, 16
	cmovl	edx, eax
	kmovw	k1, edx
	vmovups	zmm1{k1}{z}, ZMMWORD PTR [rsi]
	vmovups	zmm2{k1}{z}, ZMMWORD PTR [rdi]
	vfmadd231ps	zmm0{k1}, zmm2, zmm1
	sub	ecx, 16
	add	rsi, 64
	add	rdi, 64
	cmp	ecx, r9d
	jne	.L27
.L25:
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
.L28:
	vxorps	xmm0, xmm0, xmm0
	jmp	.L25
	.cfi_endproc
.LFE6439:
	.size	dot, .-dot
	.globl	main
	.type	main, @function
main:
.LFB6440:
	.cfi_startproc
	endbr64
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	sub	rsp, 8
	.cfi_def_cfa_offset 48
	mov	eax, DWORD PTR seed[rip]
	mov	edx, 0
	lea	r10, a[rip]
	lea	r9, at[rip]
	lea	r8, bytes[rip]
	lea	rdi, words[rip]
	lea	rsi, longs[rip]
.L32:
	imul	eax, eax, 1103515245
	add	eax, 12345
	mov	r11d, eax
	shr	r11d, 8
	movsx	rcx, r11d
	imul	rcx, rcx, 274877907
	sar	rcx, 38
	imul	ecx, ecx, 1000
	sub	r11d, ecx
	sub	r11d, 500
	mov	DWORD PTR [r10+rdx*4], r11d
	mov	r11d, eax
	shr	r11d, 16
	mov	ecx, r11d
	imul	rcx, rcx, 1374389535
	shr	rcx, 38
	imul	ecx, ecx, 200
	sub	r11d, ecx
	mov	DWORD PTR [r9+rdx*4], r11d
	mov	ecx, eax
	shr	ecx, 11
	mov	BYTE PTR [r8+rdx], cl
	mov	ecx, eax
	shr	ecx, 13
	mov	WORD PTR [rdi+rdx*2], cx
	mov	ecx, eax
	imul	rcx, rcx
	mov	QWORD PTR [rsi+rdx*8], rcx
	inc	rdx
	cmp	rdx, 200
	jne	.L32
	vxorps	xmm2, xmm2, xmm2
	mov	eax, 0
	lea	rcx, a[rip]
	lea	rbp, at[rip]
	lea	rbx, b[rip]
	lea	r11, bytes[rip]
	lea	r10, other[rip]
	lea	rdi, words[rip]
	lea	rsi, longs[rip]
	movabs	r9, -7046029254386353131
	lea	r8, f[rip]
	vmovss	xmm1, DWORD PTR .LC1[rip]
	jmp	.L39
.L33:
	mov	edx, 2
	sarx	edx, DWORD PTR [rcx+rax*4], edx
	jmp	.L34
.L37:
	lea	r12d, 0[0+rdx*8]
	sub	r12d, edx
.L38:
	mov	WORD PTR [rdi+rax*2], r12w
	mov	rdx, QWORD PTR [rsi+rax*8]
	mov	r12, rdx
	imul	r12, r9
	shr	rdx, 29
	xor	r12, rdx
	mov	QWORD PTR [rsi+rax*8], r12
	vcvtsi2ss	xmm0, xmm2, DWORD PTR [rcx+rax*4]
	vmulss	xmm0, xmm0, xmm1
	vmovss	DWORD PTR [r8+rax*4], xmm0
	inc	rax
	cmp	rax, 200
	je	.L49
.L39:
	movsx	rdx, DWORD PTR 0[rbp+rax*4]
	mov	edx, DWORD PTR [rcx+rdx*4]
	test	edx, edx
	jle	.L33
	lea	edx, [rdx+rdx*2]
.L34:
	mov	DWORD PTR [rbx+rax*4], edx
	movzx	r12d, BYTE PTR [r11+rax]
	lea	r13d, -100[r12]
	mov	edx, r12d
	xor	edx, 90
	cmp	r12b, 101
	cmovnb	edx, r13d
	mov	BYTE PTR [r10+rax], dl
	movzx	edx, WORD PTR [rdi+rax*2]
	cmp	dx, 9000
	jbe	.L37
	movzx	edx, dx
	imul	r12d, edx, 43691
	shr	r12d, 17
	jmp	.L38
.L49:
	mov	eax, 0
	lea	r9, f[rip]
	vmovss	xmm8, DWORD PTR .LC4[rip]
	vmovss	xmm7, DWORD PTR .LC5[rip]
	vmovss	xmm6, DWORD PTR .LC3[rip]
	lea	r8, g[rip]
	lea	rdi, d[rip]
	lea	rsi, longs[rip]
	vmovsd	xmm5, QWORD PTR .LC6[rip]
	lea	rcx, h[rip]
	vmovw	xmm4, WORD PTR .LC7[rip]
	jmp	.L43
.L42:
	vmovss	DWORD PTR [r8+rax*4], xmm1
	vcvtusi2sd	xmm1, xmm2, QWORD PTR [rsi+rax*8]
	vdivsd	xmm1, xmm1, xmm5
	vmovsd	QWORD PTR [rdi+rax*8], xmm1
	lea	rdx, a[rip]
	vcvtsi2sh	xmm1, xmm1, DWORD PTR [rdx+rax*4]
	vcvtss2sh	xmm0, xmm0, xmm0
	vmulsh	xmm0, xmm0, xmm4
	vaddsh	xmm0, xmm1, xmm0
	vmovw	WORD PTR [rcx+rax*2], xmm0
	inc	rax
	cmp	rax, 200
	je	.L50
.L43:
	vmovss	xmm0, DWORD PTR [r9+rax*4]
	vxorps	xmm1, xmm0, xmm6
	vxorps	xmm3, xmm3, xmm3
	vcomiss	xmm3, xmm0
	ja	.L42
	vmulss	xmm1, xmm0, xmm8
	vaddss	xmm1, xmm1, xmm7
	jmp	.L42
.L50:
	mov	esi, 800
	lea	r12, b[rip]
	mov	rdi, r12
	call	sum_bits
	mov	rdi, rax
	call	print_num
	mov	esi, 200
	lea	rdi, other[rip]
	call	sum_bits
	mov	rdi, rax
	call	print_num
	mov	esi, 400
	lea	rdi, words[rip]
	call	sum_bits
	mov	rdi, rax
	call	print_num
	mov	esi, 1600
	lea	rdi, longs[rip]
	call	sum_bits
	mov	rdi, rax
	call	print_num
	mov	esi, 800
	lea	rbp, g[rip]
	mov	rdi, rbp
	call	sum_bits
	mov	rdi, rax
	call	print_num
	mov	esi, 1600
	lea	rdi, d[rip]
	call	sum_bits
	mov	rdi, rax
	call	print_num
	mov	esi, 400
	lea	rdi, h[rip]
	call	sum_bits
	mov	rdi, rax
	call	print_num
	mov	edx, 17
	mov	esi, 200
	lea	rbx, a[rip]
	mov	rdi, rbx
	call	below
	movsx	rdi, eax
	call	print_num
	mov	edx, 200
	mov	rsi, rbx
	mov	rdi, r12
	call	keep_even
	movsx	rbx, eax
	mov	rdi, rbx
	call	print_num
	lea	rsi, 0[0+rbx*4]
	mov	rdi, r12
	call	sum_bits
	mov	rdi, rax
	call	print_num
	mov	edx, 200
	mov	rsi, rbp
	lea	rdi, f[rip]
	call	dot
	vaddss	xmm0, xmm0, DWORD PTR .LC8[rip]
	vcvttss2usi	rdi, xmm0
	call	print_num
	mov	eax, 0
	add	rsp, 8
	.cfi_def_cfa_offset 40
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE6440:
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
