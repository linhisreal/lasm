	.file	"avx512.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.type	dot.constprop.0, @function
dot.constprop.0:
.LFB6441:
	.cfi_startproc
	vmovups	zmm3, ZMMWORD PTR f[rip]
	vxorps	xmm0, xmm0, xmm0
	vmovups	zmm4, ZMMWORD PTR f[rip+64]
	mov	eax, 255
	vmovups	zmm5, ZMMWORD PTR f[rip+128]
	vmovups	zmm6, ZMMWORD PTR f[rip+192]
	kmovw	k1, eax
	vfmadd231ps	zmm0, zmm3, ZMMWORD PTR g[rip]
	vmovups	zmm7, ZMMWORD PTR f[rip+256]
	vmovups	zmm2, ZMMWORD PTR f[rip+320]
	vmovups	zmm3, ZMMWORD PTR f[rip+384]
	vmovups	zmm1{k1}{z}, ZMMWORD PTR g[rip+768]
	vfmadd231ps	zmm0, zmm4, ZMMWORD PTR g[rip+64]
	vmovups	zmm4, ZMMWORD PTR f[rip+448]
	vfmadd231ps	zmm0, zmm5, ZMMWORD PTR g[rip+128]
	vmovups	zmm5, ZMMWORD PTR f[rip+512]
	vfmadd231ps	zmm0, zmm6, ZMMWORD PTR g[rip+192]
	vmovups	zmm6, ZMMWORD PTR f[rip+576]
	vfmadd231ps	zmm0, zmm7, ZMMWORD PTR g[rip+256]
	vmovups	zmm7, ZMMWORD PTR f[rip+640]
	vfmadd231ps	zmm0, zmm2, ZMMWORD PTR g[rip+320]
	vmovups	zmm2, ZMMWORD PTR f[rip+704]
	vfmadd231ps	zmm0, zmm3, ZMMWORD PTR g[rip+384]
	vfmadd231ps	zmm0, zmm4, ZMMWORD PTR g[rip+448]
	vfmadd231ps	zmm0, zmm5, ZMMWORD PTR g[rip+512]
	vfmadd231ps	zmm0, zmm6, ZMMWORD PTR g[rip+576]
	vfmadd231ps	zmm0, zmm7, ZMMWORD PTR g[rip+640]
	vfmadd231ps	zmm0, zmm2, ZMMWORD PTR g[rip+704]
	vmovups	zmm2{k1}{z}, ZMMWORD PTR f[rip+768]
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
	.cfi_endproc
.LFE6441:
	.size	dot.constprop.0, .-dot.constprop.0
	.p2align 4
	.type	keep_even.constprop.0, @function
keep_even.constprop.0:
.LFB6442:
	.cfi_startproc
	vmovdqu32	zmm1, ZMMWORD PTR a[rip]
	mov	eax, 1
	lea	rcx, b[rip]
	xor	esi, esi
	vpbroadcastd	zmm0, eax
	vptestnmd	k1, zmm1, zmm0
	vptestnmd	k0, zmm1, zmm0
	vpcompressd	ZMMWORD PTR b[rip]{k1}, zmm1
	vmovdqu32	zmm1, ZMMWORD PTR a[rip+64]
	kmovd	edx, k0
	popcnt	esi, edx
	mov	rdx, rsi
	vptestnmd	k1, zmm1, zmm0
	vptestnmd	k2, zmm1, zmm0
	vpcompressd	ZMMWORD PTR [rcx+rsi*4]{k1}, zmm1
	vmovdqu32	zmm1, ZMMWORD PTR a[rip+128]
	kmovd	eax, k2
	popcnt	eax, eax
	add	edx, eax
	movsx	rsi, edx
	vptestnmd	k1, zmm1, zmm0
	vptestnmd	k3, zmm1, zmm0
	vpcompressd	ZMMWORD PTR [rcx+rsi*4]{k1}, zmm1
	vmovdqu32	zmm1, ZMMWORD PTR a[rip+192]
	kmovd	eax, k3
	popcnt	eax, eax
	add	edx, eax
	movsx	rsi, edx
	vptestnmd	k1, zmm1, zmm0
	vptestnmd	k4, zmm1, zmm0
	vpcompressd	ZMMWORD PTR [rcx+rsi*4]{k1}, zmm1
	vmovdqu32	zmm1, ZMMWORD PTR a[rip+256]
	kmovd	eax, k4
	popcnt	eax, eax
	add	edx, eax
	movsx	rsi, edx
	vptestnmd	k1, zmm1, zmm0
	vptestnmd	k5, zmm1, zmm0
	vpcompressd	ZMMWORD PTR [rcx+rsi*4]{k1}, zmm1
	vmovdqu32	zmm1, ZMMWORD PTR a[rip+320]
	kmovd	eax, k5
	popcnt	eax, eax
	add	edx, eax
	movsx	rsi, edx
	vptestnmd	k1, zmm1, zmm0
	vptestnmd	k6, zmm1, zmm0
	vpcompressd	ZMMWORD PTR [rcx+rsi*4]{k1}, zmm1
	vmovdqu32	zmm1, ZMMWORD PTR a[rip+384]
	kmovd	eax, k6
	popcnt	eax, eax
	add	edx, eax
	movsx	rsi, edx
	vptestnmd	k1, zmm1, zmm0
	vptestnmd	k7, zmm1, zmm0
	vpcompressd	ZMMWORD PTR [rcx+rsi*4]{k1}, zmm1
	vmovdqu32	zmm1, ZMMWORD PTR a[rip+448]
	kmovd	eax, k7
	popcnt	eax, eax
	add	edx, eax
	movsx	rsi, edx
	vptestnmd	k1, zmm1, zmm0
	vptestnmd	k0, zmm1, zmm0
	vpcompressd	ZMMWORD PTR [rcx+rsi*4]{k1}, zmm1
	vmovdqu32	zmm1, ZMMWORD PTR a[rip+512]
	kmovd	eax, k0
	popcnt	eax, eax
	add	edx, eax
	movsx	rsi, edx
	vptestnmd	k1, zmm1, zmm0
	vptestnmd	k2, zmm1, zmm0
	vpcompressd	ZMMWORD PTR [rcx+rsi*4]{k1}, zmm1
	vmovdqu32	zmm1, ZMMWORD PTR a[rip+576]
	kmovd	eax, k2
	popcnt	eax, eax
	add	edx, eax
	movsx	rsi, edx
	vptestnmd	k1, zmm1, zmm0
	vptestnmd	k3, zmm1, zmm0
	vpcompressd	ZMMWORD PTR [rcx+rsi*4]{k1}, zmm1
	vmovdqu32	zmm1, ZMMWORD PTR a[rip+640]
	kmovd	eax, k3
	popcnt	eax, eax
	add	edx, eax
	movsx	rsi, edx
	vptestnmd	k1, zmm1, zmm0
	vptestnmd	k4, zmm1, zmm0
	vpcompressd	ZMMWORD PTR [rcx+rsi*4]{k1}, zmm1
	vmovdqu32	zmm1, ZMMWORD PTR a[rip+704]
	kmovd	eax, k4
	popcnt	eax, eax
	add	edx, eax
	vptestnmd	k1, zmm1, zmm0
	movsx	rsi, edx
	vptestnmd	k5, zmm1, zmm0
	vpcompressd	ZMMWORD PTR [rcx+rsi*4]{k1}, zmm1
	kmovd	eax, k5
	popcnt	eax, eax
	add	edx, eax
	mov	eax, 255
	kmovw	k1, eax
	vmovdqu32	zmm1{k1}{z}, ZMMWORD PTR a[rip+768]
	movsx	rsi, edx
	vptestnmd	k1{k1}, zmm1, zmm0
	vpcompressd	ZMMWORD PTR [rcx+rsi*4]{k1}, zmm1
	kmovw	eax, k1
	popcnt	eax, eax
	add	eax, edx
	vzeroupper
	ret
	.cfi_endproc
.LFE6442:
	.size	keep_even.constprop.0, .-keep_even.constprop.0
	.p2align 4
	.type	below.constprop.0, @function
below.constprop.0:
.LFB6443:
	.cfi_startproc
	vmovdqa32	zmm4, ZMMWORD PTR a[rip]
	mov	edx, 16
	vmovdqa32	zmm5, ZMMWORD PTR a[rip+64]
	mov	eax, 1
	vpbroadcastd	zmm1, edx
	vmovdqa32	zmm6, ZMMWORD PTR a[rip+128]
	vpternlogd	zmm2, zmm2, zmm2, 0xFF
	vmovdqa32	zmm7, ZMMWORD PTR a[rip+192]
	vpcmpd	k1, zmm4, zmm1, 2
	vmovdqa32	zmm4, ZMMWORD PTR a[rip+256]
	vpbroadcastd	zmm0{k1}{z}, eax
	vpcmpd	k1, zmm5, zmm1, 2
	vmovdqa32	zmm5, ZMMWORD PTR a[rip+320]
	vmovdqa32	zmm3{k1}{z}, zmm2
	vpcmpd	k1, zmm6, zmm1, 2
	vmovdqa32	zmm6, ZMMWORD PTR a[rip+384]
	vpsubd	zmm0, zmm0, zmm3
	vmovdqa32	zmm3{k1}{z}, zmm2
	vpcmpd	k1, zmm7, zmm1, 2
	vmovdqa32	zmm7, ZMMWORD PTR a[rip+448]
	vpsubd	zmm0, zmm0, zmm3
	vmovdqa32	zmm3{k1}{z}, zmm2
	vpcmpd	k1, zmm4, zmm1, 2
	vmovdqa32	zmm4, ZMMWORD PTR a[rip+512]
	vpsubd	zmm0, zmm0, zmm3
	vmovdqa32	zmm3{k1}{z}, zmm2
	vpcmpd	k1, zmm5, zmm1, 2
	vmovdqa32	zmm5, ZMMWORD PTR a[rip+576]
	vpsubd	zmm0, zmm0, zmm3
	vmovdqa32	zmm3{k1}{z}, zmm2
	vpcmpd	k1, zmm6, zmm1, 2
	vmovdqa32	zmm6, ZMMWORD PTR a[rip+640]
	vpsubd	zmm0, zmm0, zmm3
	vmovdqa32	zmm3{k1}{z}, zmm2
	vpcmpd	k1, zmm7, zmm1, 2
	vmovdqa32	zmm7, ZMMWORD PTR a[rip+704]
	vpsubd	zmm0, zmm0, zmm3
	vmovdqa32	zmm3{k1}{z}, zmm2
	vpcmpd	k1, zmm4, zmm1, 2
	vpsubd	zmm0, zmm0, zmm3
	vmovdqa32	zmm3{k1}{z}, zmm2
	vpcmpd	k1, zmm5, zmm1, 2
	vpsubd	zmm0, zmm0, zmm3
	vmovdqa32	zmm3{k1}{z}, zmm2
	vpcmpd	k1, zmm6, zmm1, 2
	vpsubd	zmm0, zmm0, zmm3
	vmovdqa32	zmm3{k1}{z}, zmm2
	vpcmpd	k1, zmm7, zmm1, 2
	vpsubd	zmm0, zmm0, zmm3
	vmovdqa32	zmm1{k1}{z}, zmm2
	vpsubd	zmm0, zmm0, zmm1
	vmovdqa	ymm1, ymm0
	vextracti32x8	ymm0, zmm0, 0x1
	vpaddd	ymm1, ymm1, ymm0
	vpbroadcastd	ymm0, edx
	vpminsd	ymm0, ymm0, YMMWORD PTR a[rip+768]
	vpcmpeqd	ymm0, ymm0, YMMWORD PTR a[rip+768]
	vpsubd	ymm1, ymm1, ymm0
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
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	xor	edi, edi
	lea	rcx, a[rip]
	lea	r10, at[rip]
	lea	r9, words[rip]
	lea	rsi, longs[rip]
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	r15
	push	r14
	push	r13
	push	r12
	push	rbx
	and	rsp, -64
	sub	rsp, 64
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 56[rsp], rax
	xor	eax, eax
	lea	rax, bytes[rip]
	mov	edx, DWORD PTR seed[rip]
	.p2align 4,,10
	.p2align 3
.L6:
	imul	edx, edx, 1103515245
	add	edx, 12345
	mov	r11d, edx
	shr	r11d, 8
	mov	r8d, r11d
	imul	r8, r8, 274877907
	shr	r8, 38
	imul	r8d, r8d, 1000
	sub	r11d, r8d
	sub	r11d, 500
	mov	DWORD PTR [rcx+rdi*4], r11d
	mov	r11d, edx
	shr	r11d, 16
	mov	r8d, r11d
	imul	r8, r8, 1374389535
	shr	r8, 38
	imul	r8d, r8d, 200
	sub	r11d, r8d
	mov	r8d, edx
	shr	r8d, 11
	mov	DWORD PTR [r10+rdi*4], r11d
	mov	BYTE PTR [rax+rdi], r8b
	mov	r8d, edx
	shr	r8d, 13
	mov	WORD PTR [r9+rdi*2], r8w
	mov	r8d, edx
	imul	r8, r8
	mov	QWORD PTR [rsi+rdi*8], r8
	inc	rdi
	cmp	rdi, 200
	jne	.L6
	mov	edx, 3
	lea	r9, longs[rip]
	lea	rdi, f[rip]
	vbroadcastss	zmm9, DWORD PTR .LC11[rip]
	kxnorw	k1, k1, k1
	vpbroadcastd	zmm7, edx
	mov	edx, 100
	mov	QWORD PTR 24[rsp], r9
	lea	r10, words[rip]
	vpbroadcastb	zmm14, edx
	mov	edx, 90
	lea	r8, b[rip]
	mov	r15, rdi
	vpbroadcastb	zmm13, edx
	mov	edx, -100
	lea	r14, a[rip]
	mov	r12, r8
	vpbroadcastb	zmm12, edx
	mov	edx, 9000
	lea	r13, at[rip]
	mov	rbx, r10
	vpbroadcastw	zmm11, edx
	mov	edx, -21845
	vpxor	xmm8, xmm8, xmm8
	xor	r11d, r11d
	vpbroadcastw	zmm10, edx
	movabs	rdx, -7046029254386353131
	vpbroadcastq	zmm0, rdx
	mov	rdx, r9
.L7:
	vmovdqa32	zmm4, ZMMWORD PTR 0[r13]
	kmovw	k3, k1
	vmovdqa32	zmm3, ZMMWORD PTR 64[r13]
	kmovw	k6, k1
	kmovw	k4, k1
	kmovw	k5, k1
	vmovdqa32	zmm2, ZMMWORD PTR 128[r13]
	vmovdqa32	zmm1, ZMMWORD PTR 192[r14]
	lea	rsi, other[rip]
	add	r15, 256
	vpgatherdd	zmm16{k3}, [rcx+zmm4*4]
	vmovdqa32	zmm4, ZMMWORD PTR 192[r13]
	vpgatherdd	zmm15{k4}, [rcx+zmm3*4]
	vmovdqa32	zmm3, ZMMWORD PTR 64[r14]
	vpcmpd	k2, zmm16, zmm8, 6
	vpgatherdd	zmm6{k5}, [rcx+zmm2*4]
	vmovdqa32	zmm2, ZMMWORD PTR 128[r14]
	add	rdx, 512
	vpgatherdd	zmm5{k6}, [rcx+zmm4*4]
	vmovdqa32	zmm4, ZMMWORD PTR [r14]
	sub	rbx, -128
	add	r12, 256
	add	r14, 256
	add	r13, 256
	vpsrad	zmm17, zmm4, 2
	vcvtdq2ps	zmm4, zmm4
	vmulps	zmm4, zmm4, zmm9
	vpmulld	zmm17{k2}, zmm16, zmm7
	vpcmpd	k2, zmm15, zmm8, 6
	vpsrad	zmm16, zmm3, 2
	vcvtdq2ps	zmm3, zmm3
	vmulps	zmm3, zmm3, zmm9
	vpmulld	zmm16{k2}, zmm15, zmm7
	vpcmpd	k2, zmm6, zmm8, 6
	vpsrad	zmm15, zmm2, 2
	vmovdqa32	ZMMWORD PTR -256[r12], zmm17
	vcvtdq2ps	zmm2, zmm2
	vmulps	zmm2, zmm2, zmm9
	vpmulld	zmm15{k2}, zmm6, zmm7
	vpcmpd	k2, zmm5, zmm8, 6
	vpsrad	zmm6, zmm1, 2
	vcvtdq2ps	zmm1, zmm1
	vmovdqa32	ZMMWORD PTR -192[r12], zmm16
	vmulps	zmm1, zmm1, zmm9
	vpmulld	zmm6{k2}, zmm5, zmm7
	vmovdqa32	ZMMWORD PTR -128[r12], zmm15
	vmovdqa32	ZMMWORD PTR -64[r12], zmm6
	vmovdqa64	zmm6, ZMMWORD PTR [rax+r11]
	vpcmpub	k2, zmm6, zmm14, 6
	vpxorq	zmm5, zmm6, zmm13
	vpaddb	zmm5{k2}, zmm6, zmm12
	vmovdqa64	ZMMWORD PTR [rsi+r11], zmm5
	add	r11, 64
	vmovdqa64	zmm5, ZMMWORD PTR -128[rbx]
	vmovdqa64	zmm15, ZMMWORD PTR -64[rbx]
	vpmulhuw	zmm16, zmm5, zmm10
	vpcmpuw	k2, zmm5, zmm11, 6
	vpsllw	zmm6, zmm5, 3
	vpsubw	zmm6, zmm6, zmm5
	vpsllw	zmm5, zmm15, 3
	vpsubw	zmm5, zmm5, zmm15
	vpsrlw	zmm6{k2}, zmm16, 1
	vpmulhuw	zmm16, zmm15, zmm10
	vpcmpuw	k2, zmm15, zmm11, 6
	vmovdqa64	ZMMWORD PTR -128[rbx], zmm6
	vpsrlq	zmm6, ZMMWORD PTR -512[rdx], 29
	vpsrlw	zmm5{k2}, zmm16, 1
	vmovdqa64	ZMMWORD PTR -64[rbx], zmm5
	vxorps	xmm5, xmm5, xmm5
	vpmullq	zmm5, zmm0, ZMMWORD PTR -512[rdx]
	vpxorq	zmm5, zmm6, zmm5
	vpsrlq	zmm6, ZMMWORD PTR -448[rdx], 29
	vmovdqa64	ZMMWORD PTR -512[rdx], zmm5
	vxorps	xmm5, xmm5, xmm5
	vpmullq	zmm5, zmm0, ZMMWORD PTR -448[rdx]
	vpxorq	zmm5, zmm6, zmm5
	vpsrlq	zmm6, ZMMWORD PTR -384[rdx], 29
	vmovdqa64	ZMMWORD PTR -448[rdx], zmm5
	vxorps	xmm5, xmm5, xmm5
	vpmullq	zmm5, zmm0, ZMMWORD PTR -384[rdx]
	vpxorq	zmm5, zmm6, zmm5
	vpsrlq	zmm6, ZMMWORD PTR -320[rdx], 29
	vmovdqa64	ZMMWORD PTR -384[rdx], zmm5
	vxorps	xmm5, xmm5, xmm5
	vpmullq	zmm5, zmm0, ZMMWORD PTR -320[rdx]
	vpxorq	zmm5, zmm6, zmm5
	vpsrlq	zmm6, ZMMWORD PTR -256[rdx], 29
	vmovdqa64	ZMMWORD PTR -320[rdx], zmm5
	vxorps	xmm5, xmm5, xmm5
	vpmullq	zmm5, zmm0, ZMMWORD PTR -256[rdx]
	vpxorq	zmm5, zmm6, zmm5
	vpsrlq	zmm6, ZMMWORD PTR -192[rdx], 29
	vmovdqa64	ZMMWORD PTR -256[rdx], zmm5
	vxorps	xmm5, xmm5, xmm5
	vpmullq	zmm5, zmm0, ZMMWORD PTR -192[rdx]
	vpxorq	zmm5, zmm6, zmm5
	vpsrlq	zmm6, ZMMWORD PTR -128[rdx], 29
	vmovdqa64	ZMMWORD PTR -192[rdx], zmm5
	vxorps	xmm5, xmm5, xmm5
	vpmullq	zmm5, zmm0, ZMMWORD PTR -128[rdx]
	vpxorq	zmm5, zmm6, zmm5
	vpsrlq	zmm6, ZMMWORD PTR -64[rdx], 29
	vmovdqa64	ZMMWORD PTR -128[rdx], zmm5
	vxorps	xmm5, xmm5, xmm5
	vpmullq	zmm5, zmm0, ZMMWORD PTR -64[rdx]
	vpxorq	zmm5, zmm6, zmm5
	vmovdqa64	ZMMWORD PTR -64[rdx], zmm5
	vmovaps	ZMMWORD PTR -256[r15], zmm4
	vmovaps	ZMMWORD PTR -192[r15], zmm3
	vmovaps	ZMMWORD PTR -128[r15], zmm2
	vmovaps	ZMMWORD PTR -64[r15], zmm1
	cmp	r11, 192
	jne	.L7
	movsx	rax, DWORD PTR at[rip+768]
	mov	r11d, DWORD PTR a[rip+768]
	mov	rsi, QWORD PTR 24[rsp]
	mov	edx, DWORD PTR [rcx+rax*4]
	mov	eax, r11d
	sar	eax, 2
	test	edx, edx
	jle	.L9
	lea	eax, [rdx+rdx*2]
.L9:
	movzx	edx, BYTE PTR bytes[rip+192]
	mov	DWORD PTR b[rip+768], eax
	mov	eax, edx
	lea	ebx, -100[rdx]
	xor	eax, 90
	cmp	dl, 101
	movzx	edx, WORD PTR words[rip+384]
	cmovnb	eax, ebx
	mov	BYTE PTR other[rip+192], al
	imul	eax, edx, 7
	cmp	dx, 9000
	ja	.L113
.L13:
	vxorps	xmm2, xmm2, xmm2
	mov	WORD PTR words[rip+384], ax
	mov	rax, QWORD PTR longs[rip+1536]
	movabs	rbx, -7046029254386353131
	vcvtsi2ss	xmm0, xmm2, r11d
	mov	r11d, DWORD PTR a[rip+772]
	mov	rdx, rax
	imul	rax, rbx
	shr	rdx, 29
	vmovaps	xmm1, xmm0
	vmovss	xmm0, DWORD PTR .LC11[rip]
	xor	rax, rdx
	mov	QWORD PTR longs[rip+1536], rax
	movsx	rax, DWORD PTR at[rip+772]
	vmulss	xmm1, xmm1, xmm0
	mov	edx, DWORD PTR [rcx+rax*4]
	mov	eax, r11d
	sar	eax, 2
	vmovss	DWORD PTR f[rip+768], xmm1
	test	edx, edx
	jle	.L15
	lea	eax, [rdx+rdx*2]
.L15:
	movzx	edx, BYTE PTR bytes[rip+193]
	mov	DWORD PTR b[rip+772], eax
	mov	eax, edx
	lea	ebx, -100[rdx]
	xor	eax, 90
	cmp	dl, 101
	movzx	edx, WORD PTR words[rip+386]
	cmovnb	eax, ebx
	mov	BYTE PTR other[rip+193], al
	imul	eax, edx, 7
	cmp	dx, 9000
	ja	.L114
.L19:
	mov	rdx, QWORD PTR longs[rip+1544]
	vcvtsi2ss	xmm1, xmm2, r11d
	mov	r11d, DWORD PTR a[rip+776]
	mov	WORD PTR words[rip+386], ax
	movabs	rax, -7046029254386353131
	imul	rax, rdx
	shr	rdx, 29
	vmulss	xmm1, xmm1, xmm0
	xor	rax, rdx
	mov	QWORD PTR longs[rip+1544], rax
	movsx	rax, DWORD PTR at[rip+776]
	mov	edx, DWORD PTR [rcx+rax*4]
	mov	eax, r11d
	vmovss	DWORD PTR f[rip+772], xmm1
	sar	eax, 2
	test	edx, edx
	jle	.L21
	lea	eax, [rdx+rdx*2]
.L21:
	movzx	edx, BYTE PTR bytes[rip+194]
	mov	DWORD PTR b[rip+776], eax
	mov	eax, edx
	lea	ebx, -100[rdx]
	xor	eax, 90
	cmp	dl, 101
	movzx	edx, WORD PTR words[rip+388]
	cmovnb	eax, ebx
	mov	BYTE PTR other[rip+194], al
	imul	eax, edx, 7
	cmp	dx, 9000
	ja	.L115
.L25:
	mov	rdx, QWORD PTR longs[rip+1552]
	vcvtsi2ss	xmm1, xmm2, r11d
	mov	r11d, DWORD PTR a[rip+780]
	mov	WORD PTR words[rip+388], ax
	movabs	rax, -7046029254386353131
	imul	rax, rdx
	shr	rdx, 29
	vmulss	xmm1, xmm1, xmm0
	xor	rax, rdx
	mov	QWORD PTR longs[rip+1552], rax
	movsx	rax, DWORD PTR at[rip+780]
	mov	edx, DWORD PTR [rcx+rax*4]
	mov	eax, r11d
	vmovss	DWORD PTR f[rip+776], xmm1
	sar	eax, 2
	test	edx, edx
	jle	.L27
	lea	eax, [rdx+rdx*2]
.L27:
	movzx	edx, BYTE PTR bytes[rip+195]
	mov	DWORD PTR b[rip+780], eax
	mov	eax, edx
	lea	ebx, -100[rdx]
	xor	eax, 90
	cmp	dl, 101
	movzx	edx, WORD PTR words[rip+390]
	cmovnb	eax, ebx
	mov	BYTE PTR other[rip+195], al
	imul	eax, edx, 7
	cmp	dx, 9000
	ja	.L116
.L31:
	mov	rdx, QWORD PTR longs[rip+1560]
	vcvtsi2ss	xmm1, xmm2, r11d
	mov	r11d, DWORD PTR a[rip+784]
	mov	WORD PTR words[rip+390], ax
	movabs	rax, -7046029254386353131
	imul	rax, rdx
	shr	rdx, 29
	vmulss	xmm1, xmm1, xmm0
	xor	rax, rdx
	mov	QWORD PTR longs[rip+1560], rax
	movsx	rax, DWORD PTR at[rip+784]
	mov	edx, DWORD PTR [rcx+rax*4]
	mov	eax, r11d
	vmovss	DWORD PTR f[rip+780], xmm1
	sar	eax, 2
	test	edx, edx
	jle	.L33
	lea	eax, [rdx+rdx*2]
.L33:
	movzx	edx, BYTE PTR bytes[rip+196]
	mov	DWORD PTR b[rip+784], eax
	mov	eax, edx
	lea	ebx, -100[rdx]
	xor	eax, 90
	cmp	dl, 101
	movzx	edx, WORD PTR words[rip+392]
	cmovnb	eax, ebx
	mov	BYTE PTR other[rip+196], al
	imul	eax, edx, 7
	cmp	dx, 9000
	ja	.L117
.L37:
	mov	WORD PTR words[rip+392], ax
	mov	rax, QWORD PTR longs[rip+1568]
	vcvtsi2ss	xmm1, xmm2, r11d
	movabs	rbx, -7046029254386353131
	mov	r11d, DWORD PTR a[rip+788]
	mov	rdx, rax
	imul	rax, rbx
	shr	rdx, 29
	vmulss	xmm1, xmm1, xmm0
	xor	rax, rdx
	mov	QWORD PTR longs[rip+1568], rax
	movsx	rax, DWORD PTR at[rip+788]
	mov	edx, DWORD PTR [rcx+rax*4]
	mov	eax, r11d
	vmovss	DWORD PTR f[rip+784], xmm1
	sar	eax, 2
	test	edx, edx
	jle	.L39
	lea	eax, [rdx+rdx*2]
.L39:
	movzx	edx, BYTE PTR bytes[rip+197]
	mov	DWORD PTR b[rip+788], eax
	mov	eax, edx
	lea	ebx, -100[rdx]
	xor	eax, 90
	cmp	dl, 101
	movzx	edx, WORD PTR words[rip+394]
	cmovnb	eax, ebx
	mov	BYTE PTR other[rip+197], al
	imul	eax, edx, 7
	cmp	dx, 9000
	ja	.L118
.L43:
	mov	WORD PTR words[rip+394], ax
	mov	rax, QWORD PTR longs[rip+1576]
	vcvtsi2ss	xmm1, xmm2, r11d
	movabs	rbx, -7046029254386353131
	mov	r11d, DWORD PTR a[rip+792]
	mov	rdx, rax
	imul	rax, rbx
	shr	rdx, 29
	vmulss	xmm1, xmm1, xmm0
	xor	rax, rdx
	mov	QWORD PTR longs[rip+1576], rax
	movsx	rax, DWORD PTR at[rip+792]
	mov	edx, DWORD PTR [rcx+rax*4]
	mov	eax, r11d
	vmovss	DWORD PTR f[rip+788], xmm1
	sar	eax, 2
	test	edx, edx
	jle	.L45
	lea	eax, [rdx+rdx*2]
.L45:
	movzx	edx, BYTE PTR bytes[rip+198]
	mov	DWORD PTR b[rip+792], eax
	mov	eax, edx
	lea	ebx, -100[rdx]
	xor	eax, 90
	cmp	dl, 101
	movzx	edx, WORD PTR words[rip+396]
	cmovnb	eax, ebx
	mov	BYTE PTR other[rip+198], al
	imul	eax, edx, 7
	cmp	dx, 9000
	jbe	.L49
	mov	eax, edx
	mov	ebx, 3
	xor	edx, edx
	div	bx
.L49:
	mov	rdx, QWORD PTR longs[rip+1584]
	mov	WORD PTR words[rip+396], ax
	movabs	rax, -7046029254386353131
	vcvtsi2ss	xmm1, xmm2, r11d
	mov	r11d, DWORD PTR a[rip+796]
	imul	rax, rdx
	shr	rdx, 29
	mov	ebx, r11d
	sar	ebx, 2
	vmulss	xmm1, xmm1, xmm0
	xor	rax, rdx
	mov	QWORD PTR longs[rip+1584], rax
	movsx	rax, DWORD PTR at[rip+796]
	mov	edx, DWORD PTR [rcx+rax*4]
	test	edx, edx
	lea	eax, [rdx+rdx*2]
	movzx	edx, BYTE PTR bytes[rip+199]
	vmovss	DWORD PTR f[rip+792], xmm1
	cmovle	eax, ebx
	mov	ebx, edx
	xor	ebx, 90
	mov	DWORD PTR b[rip+796], eax
	cmp	dl, 100
	lea	eax, -100[rdx]
	cmovbe	eax, ebx
	mov	BYTE PTR other[rip+199], al
	movzx	eax, WORD PTR words[rip+398]
	cmp	ax, 9000
	ja	.L54
	imul	eax, eax, 7
.L53:
	vcvtsi2ss	xmm1, xmm2, r11d
	mov	WORD PTR words[rip+398], ax
	mov	rax, QWORD PTR longs[rip+1592]
	movabs	rbx, -7046029254386353131
	vmovsd	xmm5, QWORD PTR .LC14[rip]
	vmovw	xmm4, WORD PTR .LC15[rip]
	lea	r11, d[rip]
	vxorps	xmm3, xmm3, xmm3
	mov	rdx, rax
	imul	rax, rbx
	vmovss	xmm7, DWORD PTR .LC16[rip]
	vmovss	xmm6, DWORD PTR .LC17[rip]
	shr	rdx, 29
	lea	rbx, g[rip]
	vmovss	xmm8, DWORD PTR .LC13[rip]
	vmulss	xmm1, xmm1, xmm0
	xor	rax, rdx
	lea	rdx, h[rip]
	mov	QWORD PTR longs[rip+1592], rax
	xor	eax, eax
	vmovss	DWORD PTR f[rip+796], xmm1
	jmp	.L52
	.p2align 4,,10
	.p2align 3
.L110:
	vmovaps	xmm1, xmm0
	vfmadd132ss	xmm1, xmm6, xmm7
.L112:
	vmovss	DWORD PTR [rbx+rax*4], xmm1
	vcvtusi2sd	xmm1, xmm2, QWORD PTR [rsi+rax*8]
	vcvtss2sh	xmm0, xmm0, xmm0
	vdivsd	xmm1, xmm1, xmm5
	vmovsd	QWORD PTR [r11+rax*8], xmm1
	vcvtsi2sh	xmm1, xmm1, DWORD PTR [rcx+rax*4]
	vfmadd132sh	xmm0, xmm1, xmm4
	vmovw	WORD PTR [rdx+rax*2], xmm0
	inc	rax
	cmp	rax, 200
	je	.L119
.L52:
	vmovss	xmm0, DWORD PTR [rdi+rax*4]
	vcomiss	xmm3, xmm0
	jbe	.L110
	vxorps	xmm1, xmm0, xmm8
	jmp	.L112
.L54:
	mov	ebx, 3
	xor	edx, edx
	div	bx
	jmp	.L53
.L118:
	mov	eax, edx
	mov	ebx, 3
	xor	edx, edx
	div	bx
	jmp	.L43
.L117:
	mov	eax, edx
	mov	ebx, 3
	xor	edx, edx
	div	bx
	jmp	.L37
.L116:
	mov	eax, edx
	mov	ebx, 3
	xor	edx, edx
	div	bx
	jmp	.L31
.L115:
	mov	eax, edx
	mov	ebx, 3
	xor	edx, edx
	div	bx
	jmp	.L25
.L114:
	mov	eax, edx
	mov	ebx, 3
	xor	edx, edx
	div	bx
	jmp	.L19
.L113:
	mov	eax, edx
	mov	ebx, 3
	xor	edx, edx
	div	bx
	jmp	.L13
.L119:
	lea	rsi, b[rip+800]
	movabs	r12, -3750763034362895579
	movabs	rcx, 1099511628211
	lea	rdx, -800[rsi]
	.p2align 4,,10
	.p2align 3
.L64:
	movzx	eax, BYTE PTR [rdx]
	inc	rdx
	xor	r12, rax
	imul	r12, rcx
	cmp	rsi, rdx
	jne	.L64
	mov	BYTE PTR 55[rsp], 10
	mov	edi, 22
	lea	rbx, 32[rsp]
	movabs	r11, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L65:
	mov	rax, r12
	mul	r11
	mov	rax, r12
	shr	rdx, 3
	lea	rcx, [rdx+rdx*4]
	add	rcx, rcx
	sub	rax, rcx
	add	eax, 48
	mov	BYTE PTR [rbx+rdi], al
	mov	rax, r12
	mov	r12, rdx
	mov	rdx, rdi
	dec	rdi
	cmp	rax, 9
	ja	.L65
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	add	rsi, rbx
	mov	rdi, rax
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	lea	rdx, other[rip]
	movabs	r12, -3750763034362895579
	movabs	rcx, 1099511628211
	lea	rsi, 200[rdx]
	.p2align 4,,10
	.p2align 3
.L66:
	movzx	eax, BYTE PTR [rdx]
	inc	rdx
	xor	r12, rax
	imul	r12, rcx
	cmp	rsi, rdx
	jne	.L66
	mov	BYTE PTR 55[rsp], 10
	mov	edi, 22
	movabs	r11, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L67:
	mov	rax, r12
	mul	r11
	mov	rax, r12
	shr	rdx, 3
	lea	rcx, [rdx+rdx*4]
	add	rcx, rcx
	sub	rax, rcx
	add	eax, 48
	mov	BYTE PTR [rbx+rdi], al
	mov	rax, r12
	mov	r12, rdx
	mov	rdx, rdi
	dec	rdi
	cmp	rax, 9
	ja	.L67
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	add	rsi, rbx
	mov	rdi, rax
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	lea	rcx, words[rip+400]
	movabs	rdi, -3750763034362895579
	movabs	rdx, 1099511628211
	.p2align 4,,10
	.p2align 3
.L68:
	movzx	eax, BYTE PTR [r10]
	inc	r10
	xor	rdi, rax
	imul	rdi, rdx
	cmp	rcx, r10
	jne	.L68
	mov	BYTE PTR 55[rsp], 10
	mov	r10d, 22
	movabs	r11, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L69:
	mov	rax, rdi
	mul	r11
	mov	rax, rdi
	shr	rdx, 3
	lea	rcx, [rdx+rdx*4]
	add	rcx, rcx
	sub	rax, rcx
	add	eax, 48
	mov	BYTE PTR [rbx+r10], al
	mov	rax, rdi
	mov	rdi, rdx
	mov	rdx, r10
	dec	r10
	cmp	rax, 9
	ja	.L69
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	add	rsi, rbx
	mov	rdi, rax
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	lea	rsi, longs[rip+1600]
	movabs	rcx, -3750763034362895579
	movabs	rdx, 1099511628211
	.p2align 4,,10
	.p2align 3
.L70:
	movzx	eax, BYTE PTR [r9]
	inc	r9
	xor	rcx, rax
	imul	rcx, rdx
	cmp	rsi, r9
	jne	.L70
	mov	BYTE PTR 55[rsp], 10
	mov	esi, 22
	movabs	r9, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L71:
	mov	rax, rcx
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [rbx+rsi], al
	mov	rax, rcx
	mov	rcx, rdx
	mov	rdx, rsi
	dec	rsi
	cmp	rax, 9
	ja	.L71
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	add	rsi, rbx
	mov	rdi, rax
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	lea	rax, g[rip]
	movabs	rcx, -3750763034362895579
	movabs	rsi, 1099511628211
	lea	rdi, 800[rax]
	.p2align 4,,10
	.p2align 3
.L72:
	movzx	edx, BYTE PTR [rax]
	inc	rax
	xor	rcx, rdx
	imul	rcx, rsi
	cmp	rdi, rax
	jne	.L72
	mov	BYTE PTR 55[rsp], 10
	mov	edi, 22
	movabs	r9, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L73:
	mov	rax, rcx
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR [rbx+rdi], al
	mov	rax, rcx
	mov	rcx, rdx
	mov	rdx, rdi
	dec	rdi
	cmp	rax, 9
	ja	.L73
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	add	rsi, rbx
	mov	rdi, rax
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	lea	rax, d[rip]
	movabs	rcx, -3750763034362895579
	movabs	rsi, 1099511628211
	lea	rdi, 1600[rax]
	.p2align 4,,10
	.p2align 3
.L74:
	movzx	edx, BYTE PTR [rax]
	inc	rax
	xor	rcx, rdx
	imul	rcx, rsi
	cmp	rdi, rax
	jne	.L74
	mov	BYTE PTR 55[rsp], 10
	mov	edi, 22
	movabs	r9, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L75:
	mov	rax, rcx
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR [rbx+rdi], al
	mov	rax, rcx
	mov	rcx, rdx
	mov	rdx, rdi
	dec	rdi
	cmp	rax, 9
	ja	.L75
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	add	rsi, rbx
	mov	rdi, rax
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	lea	rax, h[rip]
	movabs	rcx, -3750763034362895579
	movabs	rsi, 1099511628211
	lea	rdi, 400[rax]
	.p2align 4,,10
	.p2align 3
.L76:
	movzx	edx, BYTE PTR [rax]
	inc	rax
	xor	rcx, rdx
	imul	rcx, rsi
	cmp	rdi, rax
	jne	.L76
	mov	BYTE PTR 55[rsp], 10
	mov	edi, 22
	movabs	r9, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L77:
	mov	rax, rcx
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR [rbx+rdi], al
	mov	rax, rcx
	mov	rcx, rdx
	mov	rdx, rdi
	dec	rdi
	cmp	rax, 9
	ja	.L77
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	add	rsi, rbx
	mov	rdi, rax
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	vzeroupper
	call	below.constprop.0
	mov	BYTE PTR 55[rsp], 10
	mov	edi, 22
	movabs	r9, -3689348814741910323
	movsx	rsi, eax
	.p2align 4,,10
	.p2align 3
.L78:
	mov	rax, rsi
	mul	r9
	mov	rax, rsi
	shr	rdx, 3
	lea	rcx, [rdx+rdx*4]
	add	rcx, rcx
	sub	rax, rcx
	add	eax, 48
	mov	BYTE PTR [rbx+rdi], al
	mov	rax, rsi
	mov	rsi, rdx
	mov	rdx, rdi
	dec	rdi
	cmp	rax, 9
	ja	.L78
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	add	rsi, rbx
	mov	rdi, rax
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	call	keep_even.constprop.0
	mov	BYTE PTR 55[rsp], 10
	mov	esi, 22
	movabs	r10, -3689348814741910323
	movsx	r9, eax
	mov	rdi, r9
	.p2align 4,,10
	.p2align 3
.L79:
	mov	rax, rdi
	mul	r10
	mov	rax, rdi
	shr	rdx, 3
	lea	rcx, [rdx+rdx*4]
	add	rcx, rcx
	sub	rax, rcx
	add	eax, 48
	mov	BYTE PTR [rbx+rsi], al
	mov	rax, rdi
	mov	rdi, rdx
	mov	rdx, rsi
	dec	rsi
	cmp	rax, 9
	ja	.L79
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	add	rsi, rbx
	mov	rdi, rax
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	sal	r9, 2
	movabs	rcx, -3750763034362895579
	je	.L80
	lea	rdx, [r9+r8]
	movabs	rsi, 1099511628211
	.p2align 4,,10
	.p2align 3
.L81:
	movzx	eax, BYTE PTR [r8]
	inc	r8
	xor	rcx, rax
	imul	rcx, rsi
	cmp	rdx, r8
	jne	.L81
.L80:
	mov	BYTE PTR 55[rsp], 10
	mov	esi, 22
	movabs	r8, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L82:
	mov	rax, rcx
	mul	r8
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [rbx+rsi], al
	mov	rax, rcx
	mov	rcx, rdx
	mov	rdx, rsi
	dec	rsi
	cmp	rax, 9
	ja	.L82
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	add	rsi, rbx
	mov	rdi, rax
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	call	dot.constprop.0
	mov	BYTE PTR 55[rsp], 10
	mov	ecx, 22
	movabs	r8, -3689348814741910323
	vaddss	xmm0, xmm0, DWORD PTR .LC18[rip]
	vcvttss2usi	rsi, xmm0
	.p2align 4,,10
	.p2align 3
.L83:
	mov	rax, rsi
	mul	r8
	mov	rax, rsi
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [rbx+rcx], al
	mov	rax, rsi
	mov	rsi, rdx
	mov	rdx, rcx
	dec	rcx
	cmp	rax, 9
	ja	.L83
	movsx	rcx, edx
	mov	eax, 1
	lea	rsi, [rbx+rcx]
	mov	ecx, 24
	mov	rdi, rax
	sub	ecx, edx
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR 56[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L120
	lea	rsp, -40[rbp]
	xor	eax, eax
	pop	rbx
	pop	r12
	pop	r13
	pop	r14
	pop	r15
	pop	rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
.L120:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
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
	.comm	f,800,64
	.local	longs
	.comm	longs,1600,64
	.local	words
	.comm	words,400,64
	.local	other
	.comm	other,200,64
	.local	bytes
	.comm	bytes,200,64
	.local	at
	.comm	at,800,64
	.local	b
	.comm	b,800,64
	.local	a
	.comm	a,800,64
	.data
	.align 4
	.type	seed, @object
	.size	seed, 4
seed:
	.long	9
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC11:
	.long	1040187392
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC13:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC14:
	.long	0
	.long	1074266112
	.set	.LC15,.LC11+2
	.section	.rodata.cst4
	.align 4
.LC16:
	.long	1056964608
	.align 4
.LC17:
	.long	1065353216
	.align 4
.LC18:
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
