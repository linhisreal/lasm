# exit: 3
	.file	"vector.c"
	.intel_syntax noprefix
	.text
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB5:
	.cfi_startproc
	endbr64
	lea	r10, 8[rsp]
	.cfi_def_cfa 10, 0
	and	rsp, -32
	push	QWORD PTR -8[r10]
	push	rbp
	mov	rbp, rsp
	.cfi_escape 0x10,0x6,0x2,0x76,0
	push	r15
	push	r14
	push	r13
	push	r12
	push	r10
	.cfi_escape 0xf,0x3,0x76,0x58,0x6
	.cfi_escape 0x10,0xf,0x2,0x76,0x78
	.cfi_escape 0x10,0xe,0x2,0x76,0x70
	.cfi_escape 0x10,0xd,0x2,0x76,0x68
	.cfi_escape 0x10,0xc,0x2,0x76,0x60
	push	rbx
	sub	rsp, 96
	.cfi_escape 0x10,0x3,0x2,0x76,0x50
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -56[rbp], rax
	mov	eax, DWORD PTR seed[rip]
	imul	ebx, eax, 1103515245
	add	ebx, 12345
	imul	edi, ebx, 1103515245
	add	edi, 12345
	imul	r12d, edi, 1103515245
	add	r12d, 12345
	imul	ecx, r12d, 1103515245
	add	ecx, 12345
	imul	r13d, ecx, 1103515245
	vmovd	xmm4, ecx
	add	r13d, 12345
	imul	r8d, r13d, 1103515245
	vpinsrd	xmm1, xmm4, r13d, 1
	vmovd	xmm4, eax
	mov	eax, 1103515245
	add	r8d, 12345
	imul	r14d, r8d, 1103515245
	vmovd	xmm7, r8d
	add	r14d, 12345
	imul	edx, r14d, 1103515245
	vpinsrd	xmm0, xmm7, r14d, 1
	vmovd	xmm7, edi
	vpunpcklqdq	xmm1, xmm1, xmm0
	vpinsrd	xmm2, xmm7, r12d, 1
	vpinsrd	xmm0, xmm4, ebx, 1
	vpunpcklqdq	xmm0, xmm0, xmm2
	vmovd	xmm4, eax
	mov	eax, 12345
	lea	esi, 12345[rdx]
	vinserti128	ymm0, ymm0, xmm1, 0x1
	vpbroadcastd	ymm4, xmm4
	imul	r9d, esi, 1103515245
	mov	DWORD PTR -88[rbp], esi
	vpmulld	ymm0, ymm0, ymm4
	vmovd	xmm3, eax
	vpbroadcastd	ymm3, xmm3
	mov	eax, 680390859
	add	r9d, 12345
	imul	edx, r9d, 1103515245
	vpaddd	ymm0, ymm0, ymm3
	vpsrld	ymm0, ymm0, 16
	add	edx, 12345
	imul	r10d, edx, 1103515245
	mov	DWORD PTR -96[rbp], edx
	vmovd	xmm6, DWORD PTR -96[rbp]
	add	r10d, 12345
	imul	edx, r10d, 1103515245
	vpinsrd	xmm5, xmm6, r10d, 1
	add	edx, 12345
	imul	r11d, edx, 1103515245
	add	r11d, 12345
	imul	esi, r11d, 1103515245
	add	esi, 12345
	imul	r15d, esi, 1103515245
	vmovd	xmm7, esi
	add	r15d, 12345
	vpinsrd	xmm2, xmm7, r15d, 1
	vmovd	xmm7, edx
	vpinsrd	xmm1, xmm7, r11d, 1
	vmovd	xmm7, DWORD PTR -88[rbp]
	vpunpcklqdq	xmm1, xmm1, xmm2
	vpinsrd	xmm2, xmm7, r9d, 1
	vpunpcklqdq	xmm2, xmm2, xmm5
	vinserti128	ymm2, ymm2, xmm1, 0x1
	vpmulld	ymm2, ymm2, ymm4
	vpsrlq	ymm4, ymm0, 32
	vpaddd	ymm2, ymm2, ymm3
	vmovd	xmm3, eax
	mov	eax, 101
	vpbroadcastd	ymm3, xmm3
	vpsrld	ymm2, ymm2, 16
	vmovd	xmm5, eax
	mov	eax, -50
	vpmuldq	ymm1, ymm0, ymm3
	vpmuldq	ymm4, ymm4, ymm3
	vpbroadcastd	ymm5, xmm5
	vpsrlq	ymm6, ymm2, 32
	vpshufd	ymm1, ymm1, 245
	vpblendd	ymm1, ymm1, ymm4, 170
	vmovd	xmm4, eax
	vpsrad	ymm1, ymm1, 4
	vpbroadcastd	ymm4, xmm4
	vpmulld	ymm1, ymm1, ymm5
	vpsubd	ymm0, ymm0, ymm1
	vpmuldq	ymm1, ymm2, ymm3
	vpmuldq	ymm3, ymm6, ymm3
	vpaddd	ymm0, ymm0, ymm4
	vcvtdq2ps	ymm11, ymm0
	vmovdqa	YMMWORD PTR k[rip], ymm0
	vpshufd	ymm1, ymm1, 245
	vpblendd	ymm1, ymm1, ymm3, 170
	vcvtdq2pd	ymm3, xmm0
	vextracti128	xmm0, ymm0, 0x1
	vpsrad	ymm1, ymm1, 4
	vcvtdq2pd	ymm0, xmm0
	vpmulld	ymm1, ymm1, ymm5
	vmovapd	xmm5, xmm3
	vpsubd	ymm2, ymm2, ymm1
	vbroadcastss	ymm1, DWORD PTR .LC7[rip]
	vpaddd	ymm2, ymm2, ymm4
	vmovsd	xmm4, xmm3, xmm3
	vdivps	ymm11, ymm11, ymm1
	vcvtdq2ps	ymm7, ymm2
	vmovdqa	YMMWORD PTR k[rip+32], ymm2
	vcvtdq2pd	ymm12, xmm2
	vextracti128	xmm2, ymm2, 0x1
	vcvtdq2pd	ymm2, xmm2
	vdivps	ymm7, ymm7, ymm1
	vcvtps2pd	ymm1, xmm11
	vcomisd	xmm1, xmm3
	vmovaps	YMMWORD PTR f[rip], ymm11
	vmovapd	xmm6, xmm1
	vextractf128	xmm11, ymm11, 0x1
	vcvtps2pd	ymm11, xmm11
	vmovaps	YMMWORD PTR f[rip+32], ymm7
	vcvtps2pd	ymm14, xmm7
	vextractf128	xmm7, ymm7, 0x1
	vmovapd	YMMWORD PTR a[rip], ymm3
	vcvtps2pd	ymm7, xmm7
	vmovapd	YMMWORD PTR a[rip+32], ymm0
	vmovapd	YMMWORD PTR b[rip], ymm1
	vmovapd	YMMWORD PTR b[rip+32], ymm11
	vmovapd	YMMWORD PTR a[rip+64], ymm12
	vmovapd	YMMWORD PTR a[rip+96], ymm2
	vmovapd	YMMWORD PTR b[rip+64], ymm14
	vmovapd	YMMWORD PTR b[rip+96], ymm7
	ja	.L2
	vmovsd	xmm10, QWORD PTR .LC8[rip]
	vdivsd	xmm9, xmm1, xmm10
	vmovq	rax, xmm9
.L3:
	vmovq	xmm9, rax
	vunpckhpd	xmm5, xmm5, xmm5
	vunpckhpd	xmm6, xmm6, xmm6
	mov	QWORD PTR c[rip], rax
	vaddsd	xmm4, xmm4, xmm9
	vcomisd	xmm6, xmm5
	vcvtsd2ss	xmm4, xmm4, xmm4
	vmovss	DWORD PTR g[rip], xmm4
	ja	.L4
	vmovsd	xmm10, QWORD PTR .LC8[rip]
	vdivsd	xmm6, xmm6, xmm10
	vmovq	r9, xmm6
.L5:
	vmovq	xmm6, r9
	vextractf128	xmm3, ymm3, 0x1
	vextractf128	xmm1, ymm1, 0x1
	mov	QWORD PTR c[rip+8], r9
	vaddsd	xmm5, xmm6, xmm5
	vcomisd	xmm1, xmm3
	vmovsd	xmm6, xmm3, xmm3
	vcvtsd2ss	xmm5, xmm5, xmm5
	vmovss	DWORD PTR g[rip+4], xmm5
	ja	.L6
	vmovsd	xmm10, QWORD PTR .LC8[rip]
	vdivsd	xmm9, xmm1, xmm10
	vmovq	r10, xmm9
.L7:
	vmovq	xmm9, r10
	vunpckhpd	xmm3, xmm3, xmm3
	vunpckhpd	xmm1, xmm1, xmm1
	mov	QWORD PTR c[rip+16], r10
	vaddsd	xmm6, xmm9, xmm6
	vcomisd	xmm1, xmm3
	vcvtsd2ss	xmm6, xmm6, xmm6
	vmovd	ecx, xmm6
	vmovss	DWORD PTR g[rip+8], xmm6
	ja	.L8
	vmovsd	xmm10, QWORD PTR .LC8[rip]
	vdivsd	xmm6, xmm1, xmm10
	vmovq	r11, xmm6
.L9:
	vmovq	xmm6, r11
	vcomisd	xmm11, xmm0
	mov	QWORD PTR c[rip+24], r11
	vmovsd	xmm9, xmm0, xmm0
	vaddsd	xmm3, xmm6, xmm3
	vmovapd	xmm1, xmm11
	vmovapd	xmm6, xmm0
	vcvtsd2ss	xmm3, xmm3, xmm3
	vmovss	DWORD PTR g[rip+12], xmm3
	ja	.L10
	vmovsd	xmm10, QWORD PTR .LC8[rip]
	vdivsd	xmm8, xmm11, xmm10
	vmovq	rbx, xmm8
.L11:
	vmovq	xmm13, rbx
	vunpckhpd	xmm6, xmm6, xmm6
	vunpckhpd	xmm1, xmm1, xmm1
	mov	QWORD PTR c[rip+32], rbx
	vaddsd	xmm9, xmm13, xmm9
	vcomisd	xmm1, xmm6
	vcvtsd2ss	xmm9, xmm9, xmm9
	vmovss	DWORD PTR g[rip+16], xmm9
	ja	.L12
	vmovsd	xmm10, QWORD PTR .LC8[rip]
	vdivsd	xmm1, xmm1, xmm10
	vmovq	r12, xmm1
.L13:
	vextractf128	xmm0, ymm0, 0x1
	vmovq	xmm1, r12
	vextractf128	xmm11, ymm11, 0x1
	mov	QWORD PTR c[rip+40], r12
	vaddsd	xmm6, xmm1, xmm6
	vcomisd	xmm11, xmm0
	vmovsd	xmm8, xmm0, xmm0
	vcvtsd2ss	xmm6, xmm6, xmm6
	vmovss	DWORD PTR g[rip+20], xmm6
	ja	.L14
	vmovsd	xmm10, QWORD PTR .LC8[rip]
	vdivsd	xmm1, xmm11, xmm10
	vmovsd	QWORD PTR -88[rbp], xmm1
.L15:
	vunpckhpd	xmm0, xmm0, xmm0
	vunpckhpd	xmm11, xmm11, xmm11
	vaddsd	xmm8, xmm8, xmm1
	vmovsd	QWORD PTR c[rip+48], xmm1
	vcomisd	xmm11, xmm0
	vcvtsd2ss	xmm8, xmm8, xmm8
	vmovss	DWORD PTR g[rip+24], xmm8
	ja	.L16
	vmovsd	xmm10, QWORD PTR .LC8[rip]
	vdivsd	xmm1, xmm11, xmm10
	vmovsd	QWORD PTR -96[rbp], xmm1
.L17:
	vaddsd	xmm0, xmm0, xmm1
	vcomisd	xmm14, xmm12
	vmovsd	QWORD PTR c[rip+56], xmm1
	vmovapd	xmm11, xmm12
	vmovapd	xmm13, xmm14
	vcvtsd2ss	xmm1, xmm0, xmm0
	vmovsd	xmm0, xmm12, xmm12
	vmovss	DWORD PTR g[rip+28], xmm1
	ja	.L18
	vmovsd	xmm10, QWORD PTR .LC8[rip]
	vdivsd	xmm15, xmm14, xmm10
	vmovq	r13, xmm15
.L19:
	vmovq	xmm15, r13
	vunpckhpd	xmm11, xmm11, xmm11
	vunpckhpd	xmm13, xmm13, xmm13
	mov	QWORD PTR c[rip+64], r13
	vaddsd	xmm0, xmm0, xmm15
	vcomisd	xmm13, xmm11
	vcvtsd2ss	xmm0, xmm0, xmm0
	vmovss	DWORD PTR g[rip+32], xmm0
	ja	.L20
	vmovsd	xmm10, QWORD PTR .LC8[rip]
	vdivsd	xmm13, xmm13, xmm10
	vmovq	r14, xmm13
.L21:
	vmovq	xmm13, r14
	vextractf128	xmm12, ymm12, 0x1
	vextractf128	xmm14, ymm14, 0x1
	mov	QWORD PTR c[rip+72], r14
	vaddsd	xmm11, xmm11, xmm13
	vcomisd	xmm14, xmm12
	vmovsd	xmm13, xmm12, xmm12
	vcvtsd2ss	xmm11, xmm11, xmm11
	vmovss	DWORD PTR g[rip+36], xmm11
	ja	.L22
	vmovsd	xmm10, QWORD PTR .LC8[rip]
	vdivsd	xmm15, xmm14, xmm10
	vmovq	r15, xmm15
.L23:
	vmovq	xmm15, r15
	vunpckhpd	xmm12, xmm12, xmm12
	vunpckhpd	xmm14, xmm14, xmm14
	mov	QWORD PTR c[rip+80], r15
	vaddsd	xmm13, xmm13, xmm15
	vcomisd	xmm14, xmm12
	vcvtsd2ss	xmm13, xmm13, xmm13
	vmovss	DWORD PTR g[rip+40], xmm13
	ja	.L24
	vmovsd	xmm10, QWORD PTR .LC8[rip]
	vdivsd	xmm14, xmm14, xmm10
	vmovq	rdi, xmm14
.L25:
	vmovq	xmm14, rdi
	vcomisd	xmm7, xmm2
	vmovapd	XMMWORD PTR -112[rbp], xmm2
	vaddsd	xmm12, xmm12, xmm14
	mov	QWORD PTR c[rip+88], rdi
	vmovapd	xmm14, xmm7
	vcvtsd2ss	xmm15, xmm12, xmm12
	vmovss	DWORD PTR -120[rbp], xmm15
	vmovss	DWORD PTR g[rip+44], xmm15
	vmovsd	xmm15, xmm2, xmm2
	ja	.L26
	vmovsd	xmm10, QWORD PTR .LC8[rip]
	vdivsd	xmm10, xmm7, xmm10
	vmovq	r8, xmm10
.L27:
	vmovsd	xmm12, QWORD PTR -104[rbp]
	vmovq	xmm10, r8
	vunpckhpd	xmm14, xmm14, xmm14
	mov	QWORD PTR c[rip+96], r8
	vaddsd	xmm15, xmm15, xmm10
	vcomisd	xmm14, xmm12
	vcvtsd2ss	xmm15, xmm15, xmm15
	vmovss	DWORD PTR -124[rbp], xmm15
	vmovss	DWORD PTR g[rip+48], xmm15
	ja	.L28
	vmovsd	xmm10, QWORD PTR .LC8[rip]
	vdivsd	xmm14, xmm14, xmm10
	vmovsd	QWORD PTR -112[rbp], xmm14
.L29:
	vaddsd	xmm12, xmm12, xmm14
	vextractf128	xmm2, ymm2, 0x1
	vmovsd	QWORD PTR c[rip+104], xmm14
	vextractf128	xmm14, ymm7, 0x1
	vcomisd	xmm14, xmm2
	vcvtsd2ss	xmm15, xmm12, xmm12
	vmovsd	xmm12, xmm2, xmm2
	vmovss	DWORD PTR g[rip+52], xmm15
	ja	.L30
	vmovsd	xmm10, QWORD PTR .LC8[rip]
	vdivsd	xmm7, xmm14, xmm10
.L31:
	vunpckhpd	xmm2, xmm2, xmm2
	vunpckhpd	xmm14, xmm14, xmm14
	vaddsd	xmm12, xmm12, xmm7
	vmovsd	QWORD PTR c[rip+112], xmm7
	vcomisd	xmm14, xmm2
	vcvtsd2ss	xmm12, xmm12, xmm12
	vmovss	DWORD PTR g[rip+56], xmm12
	jbe	.L52
	vmovsd	xmm10, QWORD PTR .LC9[rip]
	vmulsd	xmm10, xmm2, xmm10
.L34:
	vcvtss2sd	xmm4, xmm4, xmm4
	vmovq	rdx, xmm4
	vcvtss2sd	xmm5, xmm5, xmm5
	vmovd	xmm4, ecx
	vcvtss2sd	xmm4, xmm4, xmm4
	vmovq	rcx, xmm4
	vcvtss2sd	xmm4, xmm3, xmm3
	vcvtss2sd	xmm9, xmm9, xmm9
	vcvtss2sd	xmm6, xmm6, xmm6
	vcvtss2sd	xmm8, xmm8, xmm8
	vcvtss2sd	xmm1, xmm1, xmm1
	vcvtss2sd	xmm0, xmm0, xmm0
	vcvtss2sd	xmm11, xmm11, xmm11
	vcvtss2sd	xmm13, xmm13, xmm13
	vcvtss2sd	xmm15, xmm15, xmm15
	vcvtss2sd	xmm12, xmm12, xmm12
	movabs	rsi, -3750763034362895579
	vaddsd	xmm2, xmm10, xmm2
	mov	BYTE PTR -57[rbp], 10
	xor	rsi, rax
	vmovsd	QWORD PTR c[rip+120], xmm10
	movabs	rax, 1099511628211
	imul	rsi, rax
	vcvtsd2ss	xmm2, xmm2, xmm2
	vmovss	DWORD PTR g[rip+60], xmm2
	vcvtss2sd	xmm2, xmm2, xmm2
	xor	rdx, rsi
	vmovq	rsi, xmm5
	imul	rdx, rax
	xor	rdx, r9
	movabs	r9, -3689348814741910323
	imul	rdx, rax
	xor	rdx, rsi
	vmovq	rsi, xmm13
	imul	rdx, rax
	xor	rdx, r10
	lea	r10, -80[rbp]
	imul	rdx, rax
	xor	rcx, rdx
	vmovq	rdx, xmm4
	imul	rcx, rax
	xor	rcx, r11
	imul	rcx, rax
	xor	rdx, rcx
	vmovq	rcx, xmm9
	imul	rdx, rax
	xor	rdx, rbx
	imul	rdx, rax
	xor	rdx, rcx
	vmovq	rcx, xmm6
	vcvtss2sd	xmm6, xmm6, DWORD PTR -120[rbp]
	imul	rdx, rax
	xor	rdx, r12
	imul	rdx, rax
	xor	rdx, rcx
	mov	rcx, QWORD PTR -88[rbp]
	imul	rdx, rax
	xor	rdx, rcx
	vmovq	rcx, xmm8
	imul	rdx, rax
	xor	rdx, rcx
	mov	rcx, QWORD PTR -96[rbp]
	imul	rdx, rax
	xor	rdx, rcx
	vmovq	rcx, xmm1
	imul	rdx, rax
	xor	rdx, rcx
	vmovq	rcx, xmm0
	imul	rdx, rax
	xor	rdx, r13
	imul	rdx, rax
	xor	rdx, rcx
	vmovq	rcx, xmm11
	imul	rdx, rax
	xor	rdx, r14
	imul	rdx, rax
	xor	rcx, rdx
	imul	rcx, rax
	xor	rcx, r15
	imul	rcx, rax
	xor	rcx, rsi
	imul	rcx, rax
	xor	rcx, rdi
	vmovq	rdi, xmm6
	vcvtss2sd	xmm6, xmm6, DWORD PTR -124[rbp]
	imul	rcx, rax
	xor	rcx, rdi
	mov	rdi, QWORD PTR -112[rbp]
	imul	rcx, rax
	xor	rcx, r8
	vmovq	r8, xmm6
	imul	rcx, rax
	xor	rcx, r8
	imul	rcx, rax
	xor	rcx, rdi
	vmovq	rdi, xmm15
	imul	rcx, rax
	xor	rcx, rdi
	vmovq	rdi, xmm7
	imul	rcx, rax
	xor	rcx, rdi
	vmovq	rdi, xmm12
	imul	rcx, rax
	xor	rcx, rdi
	vmovq	rdi, xmm10
	imul	rcx, rax
	xor	rcx, rdi
	vmovq	rdi, xmm2
	imul	rcx, rax
	xor	rcx, rdi
	mov	edi, 22
	imul	rcx, rax
	.p2align 4,,10
	.p2align 3
.L35:
	mov	rax, rcx
	mov	r8, rdi
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR [r10+rdi], al
	mov	rax, rcx
	sub	rdi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L35
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r8d
	sub	edx, r8d
	add	rsi, r10
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	lea	rax, modes.0[rip]
	mov	QWORD PTR -96[rbp], r10
	mov	QWORD PTR -112[rbp], rax
	vzeroupper
.L39:
	mov	rax, QWORD PTR -112[rbp]
	mov	ebx, DWORD PTR [rax]
	mov	edi, ebx
	call	fesetround@PLT
	test	eax, eax
	jne	.L44
	call	fegetround@PLT
	cmp	ebx, eax
	jne	.L44
	lea	rax, b[rip]
	xor	r14d, r14d
	movabs	r15, 1099511628211
	mov	QWORD PTR -120[rbp], rax
	lea	r12, 128[rax]
	mov	r13, rax
	.p2align 4,,10
	.p2align 3
.L37:
	vmovsd	xmm1, QWORD PTR 0[r13]
	vmulsd	xmm0, xmm1, QWORD PTR .LC10[rip]
	add	r13, 8
	vroundsd	xmm5, xmm1, xmm1, 4
	vmovq	rbx, xmm5
	vmovsd	QWORD PTR -88[rbp], xmm1
	xor	rbx, r14
	imul	rbx, r15
	call	lrint@PLT
	vmovsd	xmm1, QWORD PTR -88[rbp]
	vdivsd	xmm0, xmm1, QWORD PTR .LC11[rip]
	vaddsd	xmm0, xmm0, QWORD PTR .LC9[rip]
	vdivsd	xmm1, xmm1, QWORD PTR .LC8[rip]
	vcvtsd2ss	xmm1, xmm1, xmm1
	vcvtss2sd	xmm1, xmm1, xmm1
	vmovq	rsi, xmm0
	xor	rbx, rsi
	imul	rbx, r15
	xor	rbx, rax
	vmovq	rax, xmm1
	imul	rbx, r15
	xor	rbx, rax
	imul	rbx, r15
	mov	r14, rbx
	cmp	r12, r13
	jne	.L37
	mov	BYTE PTR -57[rbp], 10
	mov	ecx, 22
	movabs	r8, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L38:
	mov	rax, r14
	mov	rsi, QWORD PTR -96[rbp]
	mov	r9, rcx
	mul	r8
	mov	rax, r14
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [rsi+rcx], al
	mov	rax, r14
	sub	rcx, 1
	mov	r14, rdx
	cmp	rax, 9
	ja	.L38
	mov	edx, 24
	mov	rdi, rsi
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, rdi
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	add	QWORD PTR -112[rbp], 4
	mov	rax, QWORD PTR -112[rbp]
	lea	rdi, modes.0[rip+16]
	cmp	rdi, rax
	jne	.L39
	mov	r10, QWORD PTR -96[rbp]
	xor	edi, edi
	mov	r14, QWORD PTR -120[rbp]
	mov	QWORD PTR -88[rbp], r10
	call	fesetround@PLT
	mov	r10, QWORD PTR -88[rbp]
	vxorpd	xmm2, xmm2, xmm2
	.p2align 4,,10
	.p2align 3
.L40:
	vroundsd	xmm0, xmm0, QWORD PTR [r14], 9
	vroundsd	xmm3, xmm3, QWORD PTR [r14], 10
	vaddsd	xmm0, xmm0, xmm3
	add	r14, 8
	vroundsd	xmm1, xmm1, QWORD PTR -8[r14], 11
	vaddsd	xmm0, xmm0, xmm1
	vaddsd	xmm2, xmm2, xmm0
	cmp	r12, r14
	jne	.L40
	mov	BYTE PTR -57[rbp], 10
	vmovq	rcx, xmm2
	mov	esi, 22
	movabs	r8, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L41:
	mov	rax, rcx
	mul	r8
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r10+rsi], al
	mov	rax, rcx
	mov	rcx, rdx
	mov	rdx, rsi
	sub	rsi, 1
	cmp	rax, 9
	ja	.L41
	movsx	rcx, edx
	mov	eax, 1
	lea	rsi, [r10+rcx]
	mov	ecx, 24
	mov	rdi, rax
	sub	ecx, edx
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	eax, 3
.L1:
	mov	rdx, QWORD PTR -56[rbp]
	sub	rdx, QWORD PTR fs:40
	jne	.L55
	add	rsp, 96
	pop	rbx
	pop	r10
	.cfi_remember_state
	.cfi_def_cfa 10, 0
	pop	r12
	pop	r13
	pop	r14
	pop	r15
	pop	rbp
	lea	rsp, -8[r10]
	.cfi_def_cfa 7, 8
	ret
.L4:
	.cfi_restore_state
	vmovsd	xmm10, QWORD PTR .LC9[rip]
	vmulsd	xmm6, xmm5, xmm10
	vmovq	r9, xmm6
	jmp	.L5
.L2:
	vmovsd	xmm10, QWORD PTR .LC9[rip]
	vmulsd	xmm9, xmm3, xmm10
	vmovq	rax, xmm9
	jmp	.L3
.L8:
	vmovsd	xmm10, QWORD PTR .LC9[rip]
	vmulsd	xmm6, xmm3, xmm10
	vmovq	r11, xmm6
	jmp	.L9
.L6:
	vmovsd	xmm10, QWORD PTR .LC9[rip]
	vmulsd	xmm9, xmm3, xmm10
	vmovq	r10, xmm9
	jmp	.L7
.L16:
	vmovsd	xmm10, QWORD PTR .LC9[rip]
	vmulsd	xmm1, xmm0, xmm10
	vmovsd	QWORD PTR -96[rbp], xmm1
	jmp	.L17
.L14:
	vmovsd	xmm10, QWORD PTR .LC9[rip]
	vmulsd	xmm1, xmm0, xmm10
	vmovsd	QWORD PTR -88[rbp], xmm1
	jmp	.L15
.L12:
	vmovsd	xmm10, QWORD PTR .LC9[rip]
	vmulsd	xmm1, xmm6, xmm10
	vmovq	r12, xmm1
	jmp	.L13
.L10:
	vmovsd	xmm10, QWORD PTR .LC9[rip]
	vmulsd	xmm8, xmm0, xmm10
	vmovq	rbx, xmm8
	jmp	.L11
.L52:
	vmovsd	xmm10, QWORD PTR .LC8[rip]
	vdivsd	xmm10, xmm14, xmm10
	jmp	.L34
.L30:
	vmovsd	xmm10, QWORD PTR .LC9[rip]
	vmulsd	xmm7, xmm2, xmm10
	jmp	.L31
.L28:
	vmovsd	xmm10, QWORD PTR .LC9[rip]
	vmulsd	xmm14, xmm12, xmm10
	vmovsd	QWORD PTR -112[rbp], xmm14
	jmp	.L29
.L26:
	vmovsd	xmm10, QWORD PTR .LC9[rip]
	vmulsd	xmm12, xmm2, xmm10
	vmovq	r8, xmm12
	jmp	.L27
.L24:
	vmovsd	xmm10, QWORD PTR .LC9[rip]
	vmulsd	xmm14, xmm12, xmm10
	vmovq	rdi, xmm14
	jmp	.L25
.L22:
	vmovsd	xmm10, QWORD PTR .LC9[rip]
	vmulsd	xmm15, xmm12, xmm10
	vmovq	r15, xmm15
	jmp	.L23
.L20:
	vmovsd	xmm10, QWORD PTR .LC9[rip]
	vmulsd	xmm13, xmm11, xmm10
	vmovq	r14, xmm13
	jmp	.L21
.L18:
	vmovsd	xmm10, QWORD PTR .LC9[rip]
	vmulsd	xmm15, xmm12, xmm10
	vmovq	r13, xmm15
	jmp	.L19
.L44:
	mov	eax, 1
	jmp	.L1
.L55:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE5:
	.size	main, .-main
	.section	.rodata
	.align 16
	.type	modes.0, @object
	.size	modes.0, 16
modes.0:
	.long	0
	.long	1024
	.long	2048
	.long	3072
	.local	k
	.comm	k,64,32
	.local	g
	.comm	g,64,32
	.local	f
	.comm	f,64,32
	.local	c
	.comm	c,128,32
	.local	b
	.comm	b,128,32
	.local	a
	.comm	a,128,32
	.data
	.align 4
	.type	seed, @object
	.size	seed, 4
seed:
	.long	7
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC7:
	.long	1077936128
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC8:
	.long	0
	.long	1075576832
	.align 8
.LC9:
	.long	-1717986918
	.long	1069128089
	.align 8
.LC10:
	.long	0
	.long	1073217536
	.align 8
.LC11:
	.long	0
	.long	1074266112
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
