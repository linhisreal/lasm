	.file	"avx512.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.type	print_num, @function
print_num:
.LFB6435:
	.cfi_startproc
	sub	rsp, 40
	.cfi_def_cfa_offset 48
	mov	rcx, rdi
	movabs	r9, -3689348814741910323
	mov	edi, 22
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	xor	eax, eax
	mov	BYTE PTR 23[rsp], 10
	mov	rsi, rsp
	.p2align 4,,10
	.p2align 3
.L2:
	mov	rax, rcx
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	r8, [rdx+rdx*4]
	add	r8, r8
	sub	rax, r8
	mov	r8, rdi
	add	eax, 48
	mov	BYTE PTR [rsi+rdi], al
	mov	rax, rcx
	dec	rdi
	mov	rcx, rdx
	cmp	rax, 9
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
	jne	.L8
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L8:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE6435:
	.size	print_num, .-print_num
	.p2align 4
	.type	dot.constprop.0, @function
dot.constprop.0:
.LFB6441:
	.cfi_startproc
	vxorps	xmm0, xmm0, xmm0
	lea	rdi, g[rip]
	lea	rsi, f[rip]
	xor	eax, eax
	.p2align 4,,10
	.p2align 3
.L11:
	lea	rcx, [rdi+rax]
	lea	rdx, [rsi+rax]
	cmp	rax, 768
	jne	.L12
	mov	eax, 255
	kmovw	k1, eax
	vmovups	zmm1{k1}{z}, ZMMWORD PTR [rcx]
	vmovups	zmm2{k1}{z}, ZMMWORD PTR [rdx]
	vfmadd231ps	zmm0{k1}, zmm2, zmm1
	vextractf64x4	ymm1, zmm0, 0x1
	vaddps	ymm0, ymm1, ymm0
	vextractf128	xmm1, ymm0, 0x1
	vaddps	xmm0, xmm1, xmm0
	vpermilps	xmm1, xmm0, 78
	vaddps	xmm1, xmm1, xmm0
	vmovaps	xmm0, xmm1
	vshufps	xmm1, xmm1, xmm1, 85
	vaddss	xmm0, xmm0, xmm1
	vzeroupper
	ret
	.p2align 4,,10
	.p2align 3
.L12:
	vmovups	zmm1, ZMMWORD PTR [rcx]
	vmovups	zmm2, ZMMWORD PTR [rdx]
	add	rax, 64
	vfmadd231ps	zmm0, zmm2, zmm1
	jmp	.L11
	.cfi_endproc
.LFE6441:
	.size	dot.constprop.0, .-dot.constprop.0
	.p2align 4
	.type	keep_even.constprop.0, @function
keep_even.constprop.0:
.LFB6442:
	.cfi_startproc
	lea	rax, a[rip]
	mov	edx, 1
	lea	rdi, b[rip]
	xor	ecx, ecx
	lea	r8, 768[rax]
	lea	r9, 832[rax]
	vpbroadcastd	zmm1, edx
	.p2align 4,,10
	.p2align 3
.L15:
	movsx	rdx, ecx
	lea	rsi, [rdi+rdx*4]
	cmp	r8, rax
	jne	.L18
	mov	eax, 255
	kmovw	k1, eax
	mov	eax, 1
	vmovdqu32	zmm1{k1}{z}, ZMMWORD PTR a[rip+768]
	vpbroadcastd	zmm0, eax
	vptestnmd	k1{k1}, zmm1, zmm0
	kmovw	eax, k1
	vpcompressd	ZMMWORD PTR [rsi]{k1}, zmm1
	popcnt	eax, eax
	add	ecx, eax
.L13:
	mov	eax, ecx
	vzeroupper
	ret
	.p2align 4,,10
	.p2align 3
.L18:
	vmovdqu32	zmm0, ZMMWORD PTR [rax]
	add	rax, 64
	vptestnmd	k1, zmm0, zmm1
	vptestnmd	k0, zmm0, zmm1
	vpcompressd	ZMMWORD PTR [rsi]{k1}, zmm0
	kmovd	edx, k0
	popcnt	edx, edx
	add	ecx, edx
	cmp	rax, r9
	jne	.L15
	jmp	.L13
	.cfi_endproc
.LFE6442:
	.size	keep_even.constprop.0, .-keep_even.constprop.0
	.p2align 4
	.type	below.constprop.0, @function
below.constprop.0:
.LFB6443:
	.cfi_startproc
	lea	rax, a[rip]
	mov	edx, 16
	vpxor	xmm1, xmm1, xmm1
	lea	rcx, 800[rax]
	vpbroadcastd	ymm2, edx
	.p2align 4,,10
	.p2align 3
.L20:
	vpminsd	ymm0, ymm2, YMMWORD PTR [rax]
	add	rax, 32
	vpcmpeqd	ymm0, ymm0, YMMWORD PTR -32[rax]
	vpsubd	ymm1, ymm1, ymm0
	cmp	rcx, rax
	jne	.L20
	vmovdqa	xmm0, xmm1
	vextracti128	xmm1, ymm1, 0x1
	vpaddd	xmm0, xmm0, xmm1
	vpsrldq	xmm1, xmm0, 8
	vpaddd	xmm0, xmm0, xmm1
	vpsrldq	xmm1, xmm0, 4
	vpaddd	xmm0, xmm0, xmm1
	vmovd	eax, xmm0
	vzeroupper
	ret
	.cfi_endproc
.LFE6443:
	.size	below.constprop.0, .-below.constprop.0
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB6440:
	.cfi_startproc
	endbr64
	push	r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	mov	eax, DWORD PTR seed[rip]
	xor	edx, edx
	lea	rsi, a[rip]
	lea	r10, at[rip]
	lea	r9, bytes[rip]
	lea	r8, words[rip]
	lea	rdi, longs[rip]
	push	r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	push	r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	push	rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	push	rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	.p2align 4,,10
	.p2align 3
.L23:
	imul	eax, eax, 1103515245
	add	eax, 12345
	mov	r11d, eax
	shr	r11d, 8
	mov	ecx, r11d
	imul	rcx, rcx, 274877907
	shr	rcx, 38
	imul	ecx, ecx, 1000
	sub	r11d, ecx
	sub	r11d, 500
	mov	DWORD PTR [rsi+rdx*4], r11d
	mov	r11d, eax
	shr	r11d, 16
	mov	ecx, r11d
	imul	rcx, rcx, 1374389535
	shr	rcx, 38
	imul	ecx, ecx, 200
	sub	r11d, ecx
	mov	ecx, eax
	shr	ecx, 11
	mov	DWORD PTR [r10+rdx*4], r11d
	mov	BYTE PTR [r9+rdx], cl
	mov	ecx, eax
	shr	ecx, 13
	mov	WORD PTR [r8+rdx*2], cx
	mov	ecx, eax
	imul	rcx, rcx
	mov	QWORD PTR [rdi+rdx*8], rcx
	inc	rdx
	cmp	rdx, 200
	jne	.L23
	vmovss	xmm1, DWORD PTR .LC2[rip]
	vxorps	xmm2, xmm2, xmm2
	xor	eax, eax
	lea	rbx, b[rip]
	lea	rbp, other[rip]
	lea	rdx, f[rip]
	movabs	r11, -7046029254386353131
	jmp	.L30
	.p2align 4,,10
	.p2align 3
.L60:
	imul	r13d, ecx, 43691
	shr	r13d, 17
.L29:
	vcvtsi2ss	xmm0, xmm2, r12d
	mov	rcx, QWORD PTR [rdi+rax*8]
	mov	WORD PTR [r8+rax*2], r13w
	mov	r13, rcx
	imul	rcx, r11
	shr	r13, 29
	vmulss	xmm0, xmm0, xmm1
	xor	rcx, r13
	mov	QWORD PTR [rdi+rax*8], rcx
	vmovss	DWORD PTR [rdx+rax*4], xmm0
	inc	rax
	cmp	rax, 200
	je	.L59
.L30:
	movsx	rcx, DWORD PTR [r10+rax*4]
	mov	r12d, DWORD PTR [rsi+rax*4]
	mov	r13d, DWORD PTR [rsi+rcx*4]
	mov	ecx, r12d
	sar	ecx, 2
	lea	r14d, 0[r13+r13*2]
	test	r13d, r13d
	movzx	r13d, BYTE PTR [r9+rax]
	cmovg	ecx, r14d
	lea	r14d, -100[r13]
	mov	DWORD PTR [rbx+rax*4], ecx
	mov	ecx, r13d
	xor	ecx, 90
	cmp	r13b, 101
	cmovnb	ecx, r14d
	mov	BYTE PTR 0[rbp+rax], cl
	movzx	ecx, WORD PTR [r8+rax*2]
	cmp	cx, 9000
	ja	.L60
	lea	r13d, 0[0+rcx*8]
	sub	r13d, ecx
	jmp	.L29
.L59:
	vmovsd	xmm6, QWORD PTR .LC7[rip]
	vmovw	xmm5, WORD PTR .LC8[rip]
	xor	eax, eax
	lea	r9, g[rip]
	vmovss	xmm8, DWORD PTR .LC5[rip]
	vmovss	xmm7, DWORD PTR .LC6[rip]
	lea	r8, d[rip]
	lea	rcx, h[rip]
	vxorps	xmm4, xmm4, xmm4
	vmovss	xmm3, DWORD PTR .LC4[rip]
	.p2align 4,,10
	.p2align 3
.L34:
	vmovss	xmm0, DWORD PTR [rdx+rax*4]
	vcomiss	xmm4, xmm0
	vxorps	xmm1, xmm0, xmm3
	ja	.L33
	vmovaps	xmm1, xmm0
	vfmadd132ss	xmm1, xmm7, xmm8
.L33:
	vmovss	DWORD PTR [r9+rax*4], xmm1
	vcvtusi2sd	xmm1, xmm2, QWORD PTR [rdi+rax*8]
	vcvtss2sh	xmm0, xmm0, xmm0
	vdivsd	xmm1, xmm1, xmm6
	vmovsd	QWORD PTR [r8+rax*8], xmm1
	vcvtsi2sh	xmm1, xmm1, DWORD PTR [rsi+rax*4]
	vfmadd132sh	xmm0, xmm1, xmm5
	vmovw	WORD PTR [rcx+rax*2], xmm0
	inc	rax
	cmp	rax, 200
	jne	.L34
	lea	rbp, b[rip]
	movabs	rdi, -3750763034362895579
	movabs	rcx, 1099511628211
	lea	rsi, 800[rbp]
	mov	rax, rbp
	.p2align 4,,10
	.p2align 3
.L35:
	movzx	edx, BYTE PTR [rax]
	inc	rax
	xor	rdi, rdx
	imul	rdi, rcx
	cmp	rax, rsi
	jne	.L35
	call	print_num
	lea	rax, other[rip]
	movabs	rdi, -3750763034362895579
	movabs	rcx, 1099511628211
	lea	rsi, 200[rax]
	.p2align 4,,10
	.p2align 3
.L36:
	movzx	edx, BYTE PTR [rax]
	inc	rax
	xor	rdi, rdx
	imul	rdi, rcx
	cmp	rsi, rax
	jne	.L36
	call	print_num
	lea	rax, words[rip]
	movabs	rdi, -3750763034362895579
	movabs	rcx, 1099511628211
	lea	rsi, 400[rax]
	.p2align 4,,10
	.p2align 3
.L37:
	movzx	edx, BYTE PTR [rax]
	inc	rax
	xor	rdi, rdx
	imul	rdi, rcx
	cmp	rsi, rax
	jne	.L37
	call	print_num
	lea	rax, longs[rip]
	movabs	rdi, -3750763034362895579
	movabs	rcx, 1099511628211
	lea	rsi, 1600[rax]
	.p2align 4,,10
	.p2align 3
.L38:
	movzx	edx, BYTE PTR [rax]
	inc	rax
	xor	rdi, rdx
	imul	rdi, rcx
	cmp	rsi, rax
	jne	.L38
	call	print_num
	lea	rax, g[rip]
	movabs	rdi, -3750763034362895579
	movabs	rcx, 1099511628211
	lea	rsi, 800[rax]
	.p2align 4,,10
	.p2align 3
.L39:
	movzx	edx, BYTE PTR [rax]
	inc	rax
	xor	rdi, rdx
	imul	rdi, rcx
	cmp	rax, rsi
	jne	.L39
	call	print_num
	lea	rax, d[rip]
	movabs	rdi, -3750763034362895579
	movabs	rcx, 1099511628211
	lea	rsi, 1600[rax]
	.p2align 4,,10
	.p2align 3
.L40:
	movzx	edx, BYTE PTR [rax]
	inc	rax
	xor	rdi, rdx
	imul	rdi, rcx
	cmp	rsi, rax
	jne	.L40
	call	print_num
	lea	rax, h[rip]
	movabs	rdi, -3750763034362895579
	movabs	rcx, 1099511628211
	lea	rsi, 400[rax]
	.p2align 4,,10
	.p2align 3
.L41:
	movzx	edx, BYTE PTR [rax]
	inc	rax
	xor	rdi, rdx
	imul	rdi, rcx
	cmp	rax, rsi
	jne	.L41
	call	print_num
	call	below.constprop.0
	movsx	rdi, eax
	call	print_num
	call	keep_even.constprop.0
	movsx	r12, eax
	mov	rdi, r12
	call	print_num
	sal	r12, 2
	movabs	rdi, -3750763034362895579
	je	.L42
	lea	rax, [r12+rbx]
	movabs	rcx, 1099511628211
	.p2align 4,,10
	.p2align 3
.L43:
	movzx	edx, BYTE PTR 0[rbp]
	inc	rbp
	xor	rdi, rdx
	imul	rdi, rcx
	cmp	rax, rbp
	jne	.L43
.L42:
	call	print_num
	call	dot.constprop.0
	vaddss	xmm0, xmm0, DWORD PTR .LC9[rip]
	vcvttss2usi	rdi, xmm0
	call	print_num
	pop	rbx
	.cfi_def_cfa_offset 40
	xor	eax, eax
	pop	rbp
	.cfi_def_cfa_offset 32
	pop	r12
	.cfi_def_cfa_offset 24
	pop	r13
	.cfi_def_cfa_offset 16
	pop	r14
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
.LC2:
	.long	1040187392
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC4:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.section	.rodata.cst4
	.align 4
.LC5:
	.long	1056964608
	.align 4
.LC6:
	.long	1065353216
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC7:
	.long	0
	.long	1074266112
	.set	.LC8,.LC2+2
	.section	.rodata.cst4
	.align 4
.LC9:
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
