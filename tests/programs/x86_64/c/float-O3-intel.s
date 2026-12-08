# exit: 4
	.file	"float.c"
	.intel_syntax noprefix
	.text
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB6:
	.cfi_startproc
	endbr64
	movabs	r9, -3689348814741910323
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	mov	esi, 22
	sub	rsp, 32
	.cfi_def_cfa_offset 48
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	xor	eax, eax
	mov	BYTE PTR 23[rsp], 10
	mov	rbx, rsp
	movsd	xmm1, QWORD PTR dv[rip]
	movsd	xmm0, QWORD PTR dv[rip]
	movsd	xmm2, QWORD PTR dv[rip+8]
	mulsd	xmm0, xmm1
	pxor	xmm1, xmm1
	addsd	xmm0, xmm1
	movsd	xmm1, QWORD PTR dv[rip+8]
	mulsd	xmm1, xmm2
	movsd	xmm2, QWORD PTR dv[rip+16]
	addsd	xmm1, xmm0
	movsd	xmm0, QWORD PTR dv[rip+16]
	mulsd	xmm0, xmm2
	movsd	xmm2, QWORD PTR dv[rip+24]
	addsd	xmm0, xmm1
	movsd	xmm1, QWORD PTR dv[rip+24]
	mulsd	xmm1, xmm2
	addsd	xmm1, xmm0
	movsd	xmm0, QWORD PTR dv[rip+32]
	movsd	xmm2, QWORD PTR dv[rip+32]
	mulsd	xmm0, xmm2
	addsd	xmm0, xmm1
	movq	rcx, xmm0
	.p2align 4,,10
	.p2align 3
.L2:
	mov	rax, rcx
	mov	r8, rsi
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [rbx+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L2
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r8d
	sub	edx, r8d
	add	rsi, rbx
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	pxor	xmm0, xmm0
	mov	BYTE PTR 23[rsp], 10
	mov	esi, 22
	movss	xmm1, DWORD PTR fv[rip]
	movss	xmm2, DWORD PTR .LC1[rip]
	movabs	r9, -3689348814741910323
	divss	xmm1, xmm2
	addss	xmm1, xmm0
	movss	xmm0, DWORD PTR fv[rip+4]
	divss	xmm0, xmm2
	addss	xmm0, xmm1
	movss	xmm1, DWORD PTR fv[rip+8]
	divss	xmm1, xmm2
	addss	xmm1, xmm0
	movss	xmm0, DWORD PTR fv[rip+12]
	divss	xmm0, xmm2
	addss	xmm0, xmm1
	movd	ecx, xmm0
	.p2align 4,,10
	.p2align 3
.L3:
	mov	rax, rcx
	mov	r8, rsi
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [rbx+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L3
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r8d
	sub	edx, r8d
	add	rsi, rbx
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movsd	xmm1, QWORD PTR dv[rip+16]
	mov	BYTE PTR 23[rsp], 10
	mov	esi, 22
	movabs	r9, -3689348814741910323
	movapd	xmm0, xmm1
	addsd	xmm0, xmm1
	subsd	xmm0, QWORD PTR .LC3[rip]
	mulsd	xmm0, xmm1
	addsd	xmm0, QWORD PTR .LC4[rip]
	divsd	xmm0, QWORD PTR .LC5[rip]
	movq	rcx, xmm0
	.p2align 4,,10
	.p2align 3
.L4:
	mov	rax, rcx
	mov	r8, rsi
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [rbx+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L4
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r8d
	sub	edx, r8d
	add	rsi, rbx
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movsd	xmm0, QWORD PTR dv[rip+24]
	pxor	xmm1, xmm1
	ucomisd	xmm1, xmm0
	ja	.L64
	sqrtsd	xmm0, xmm0
.L7:
	mov	BYTE PTR 23[rsp], 10
	movq	rcx, xmm0
	mov	esi, 22
	movabs	r9, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L8:
	mov	rax, rcx
	mov	r8, rsi
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [rbx+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L8
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r8d
	sub	edx, r8d
	add	rsi, rbx
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movss	xmm0, DWORD PTR fv[rip+4]
	pxor	xmm1, xmm1
	ucomiss	xmm1, xmm0
	ja	.L65
	sqrtss	xmm0, xmm0
.L11:
	mov	BYTE PTR 23[rsp], 10
	movd	ecx, xmm0
	mov	esi, 22
	movabs	r9, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L12:
	mov	rax, rcx
	mov	r8, rsi
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [rbx+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L12
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r8d
	sub	edx, r8d
	add	rsi, rbx
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movsd	xmm0, QWORD PTR dv[rip+8]
	mov	BYTE PTR 23[rsp], 10
	mov	esi, 22
	movabs	r9, -3689348814741910323
	andpd	xmm0, XMMWORD PTR .LC6[rip]
	movq	rcx, xmm0
	.p2align 4,,10
	.p2align 3
.L13:
	mov	rax, rcx
	mov	r8, rsi
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [rbx+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L13
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r8d
	sub	edx, r8d
	add	rsi, rbx
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movsd	xmm0, QWORD PTR dv[rip+8]
	movsd	xmm1, QWORD PTR dv[rip]
	call	fmin@PLT
	mov	BYTE PTR 23[rsp], 10
	mov	esi, 22
	movabs	r9, -3689348814741910323
	movq	rcx, xmm0
	.p2align 4,,10
	.p2align 3
.L14:
	mov	rax, rcx
	mov	r8, rsi
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [rbx+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L14
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r8d
	sub	edx, r8d
	add	rsi, rbx
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movsd	xmm0, QWORD PTR dv[rip+8]
	movsd	xmm1, QWORD PTR dv[rip]
	call	fmax@PLT
	mov	BYTE PTR 23[rsp], 10
	mov	esi, 22
	movabs	r9, -3689348814741910323
	movq	rcx, xmm0
	.p2align 4,,10
	.p2align 3
.L15:
	mov	rax, rcx
	mov	r8, rsi
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [rbx+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L15
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r8d
	sub	edx, r8d
	add	rsi, rbx
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movsd	xmm0, QWORD PTR dv[rip+24]
	mov	BYTE PTR 23[rsp], 10
	divsd	xmm0, QWORD PTR .LC3[rip]
	cvttsd2si	rsi, xmm0
	movabs	r9, -3689348814741910323
	mov	ecx, 22
	.p2align 4,,10
	.p2align 3
.L16:
	mov	rax, rsi
	mov	r8, rcx
	mul	r9
	mov	rax, rsi
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [rbx+rcx], al
	mov	rax, rsi
	sub	rcx, 1
	mov	rsi, rdx
	cmp	rax, 9
	ja	.L16
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r8d
	sub	edx, r8d
	add	rsi, rbx
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movss	xmm0, DWORD PTR fv[rip+8]
	mov	BYTE PTR 23[rsp], 10
	mov	ecx, 22
	movabs	r9, -3689348814741910323
	cvttss2si	rsi, xmm0
	.p2align 4,,10
	.p2align 3
.L17:
	mov	rax, rsi
	mov	r8, rcx
	mul	r9
	mov	rax, rsi
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [rbx+rcx], al
	mov	rax, rsi
	sub	rcx, 1
	mov	rsi, rdx
	cmp	rax, 9
	ja	.L17
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r8d
	sub	edx, r8d
	add	rsi, rbx
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movss	xmm0, DWORD PTR fv[rip+4]
	mov	BYTE PTR 23[rsp], 10
	mov	esi, 22
	movabs	r9, -3689348814741910323
	cvttss2si	ecx, xmm0
	mov	ecx, ecx
	.p2align 4,,10
	.p2align 3
.L18:
	mov	rax, rcx
	mov	r8, rsi
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [rbx+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L18
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r8d
	sub	edx, r8d
	add	rsi, rbx
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR iv[rip]
	pxor	xmm3, xmm3
	mov	BYTE PTR 23[rsp], 10
	mov	ecx, 22
	movabs	r9, -3689348814741910323
	cvtsi2sd	xmm3, rax
	movq	rsi, xmm3
	.p2align 4,,10
	.p2align 3
.L19:
	mov	rax, rsi
	mov	r8, rcx
	mul	r9
	mov	rax, rsi
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [rbx+rcx], al
	mov	rax, rsi
	sub	rcx, 1
	mov	rsi, rdx
	cmp	rax, 9
	ja	.L19
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r8d
	sub	edx, r8d
	add	rsi, rbx
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR iv[rip+8]
	pxor	xmm0, xmm0
	mov	BYTE PTR 23[rsp], 10
	mov	esi, 22
	movabs	r9, -3689348814741910323
	cvtsi2ss	xmm0, rax
	movd	ecx, xmm0
	.p2align 4,,10
	.p2align 3
.L20:
	mov	rax, rcx
	mov	r8, rsi
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [rbx+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L20
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r8d
	sub	edx, r8d
	add	rsi, rbx
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR iv[rip+16]
	pxor	xmm4, xmm4
	mov	BYTE PTR 23[rsp], 10
	mov	ecx, 22
	movabs	r9, -3689348814741910323
	cvtsi2sd	xmm4, rax
	movq	rsi, xmm4
	.p2align 4,,10
	.p2align 3
.L21:
	mov	rax, rsi
	mov	r8, rcx
	mul	r9
	mov	rax, rsi
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [rbx+rcx], al
	mov	rax, rsi
	sub	rcx, 1
	mov	rsi, rdx
	cmp	rax, 9
	ja	.L21
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r8d
	sub	edx, r8d
	add	rsi, rbx
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	BYTE PTR 23[rsp], 10
	pxor	xmm5, xmm5
	mov	esi, 22
	movss	xmm0, DWORD PTR fv[rip]
	movabs	r9, -3689348814741910323
	cvtss2sd	xmm5, xmm0
	movq	rcx, xmm5
	.p2align 4,,10
	.p2align 3
.L22:
	mov	rax, rcx
	mov	r8, rsi
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [rbx+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L22
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r8d
	sub	edx, r8d
	add	rsi, rbx
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movsd	xmm0, QWORD PTR dv[rip+16]
	mov	BYTE PTR 23[rsp], 10
	mov	esi, 22
	movabs	r9, -3689348814741910323
	cvtsd2ss	xmm0, xmm0
	movd	ecx, xmm0
	.p2align 4,,10
	.p2align 3
.L23:
	mov	rax, rcx
	mov	r8, rsi
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [rbx+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L23
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r8d
	sub	edx, r8d
	add	rsi, rbx
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	pxor	xmm2, xmm2
	mov	BYTE PTR 23[rsp], 10
	mov	esi, 22
	movsd	xmm0, QWORD PTR dv[rip]
	movsd	xmm1, QWORD PTR dv[rip+32]
	movabs	r9, -3689348814741910323
	mulsd	xmm0, xmm2
	addsd	xmm0, xmm1
	movsd	xmm1, QWORD PTR dv[rip]
	movsd	QWORD PTR scaled[rip], xmm0
	movsd	xmm0, QWORD PTR dv[rip+32]
	addsd	xmm0, xmm1
	movsd	QWORD PTR scaled[rip+8], xmm0
	movsd	xmm0, QWORD PTR dv[rip]
	movsd	xmm1, QWORD PTR dv[rip+32]
	addsd	xmm0, xmm0
	addsd	xmm0, xmm1
	movsd	QWORD PTR scaled[rip+16], xmm0
	movsd	xmm0, QWORD PTR dv[rip]
	mulsd	xmm0, QWORD PTR .LC3[rip]
	movsd	xmm1, QWORD PTR dv[rip+32]
	addsd	xmm0, xmm1
	movsd	QWORD PTR scaled[rip+24], xmm0
	movsd	xmm0, QWORD PTR dv[rip]
	mulsd	xmm0, QWORD PTR .LC7[rip]
	movsd	xmm1, QWORD PTR dv[rip+32]
	addsd	xmm0, xmm1
	movsd	QWORD PTR scaled[rip+32], xmm0
	movsd	xmm0, QWORD PTR dv[rip]
	mulsd	xmm0, QWORD PTR .LC8[rip]
	movsd	xmm1, QWORD PTR dv[rip+32]
	addsd	xmm0, xmm1
	movsd	QWORD PTR scaled[rip+40], xmm0
	movsd	xmm0, QWORD PTR dv[rip]
	mulsd	xmm0, QWORD PTR .LC9[rip]
	movsd	xmm1, QWORD PTR dv[rip+32]
	addsd	xmm0, xmm1
	movsd	QWORD PTR scaled[rip+48], xmm0
	movsd	xmm0, QWORD PTR dv[rip]
	mulsd	xmm0, QWORD PTR .LC5[rip]
	movsd	xmm1, QWORD PTR dv[rip+32]
	addsd	xmm0, xmm1
	movsd	QWORD PTR scaled[rip+56], xmm0
	movq	rcx, xmm0
	.p2align 4,,10
	.p2align 3
.L24:
	mov	rax, rcx
	mov	r8, rsi
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [rbx+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L24
	movsx	rdx, r8d
	mov	eax, 1
	lea	rsi, [rbx+rdx]
	mov	edx, 24
	mov	rdi, rax
	sub	edx, r8d
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movsd	xmm1, QWORD PTR dv[rip]
	movsd	xmm0, QWORD PTR .LC10[rip]
	xor	eax, eax
	comisd	xmm1, xmm0
	movsd	xmm1, QWORD PTR dv[rip+8]
	seta	al
	xor	edx, edx
	comisd	xmm1, xmm0
	movsd	xmm1, QWORD PTR dv[rip+16]
	seta	dl
	add	eax, edx
	xor	edx, edx
	comisd	xmm1, xmm0
	movsd	xmm1, QWORD PTR dv[rip+24]
	seta	dl
	add	eax, edx
	xor	edx, edx
	comisd	xmm1, xmm0
	movsd	xmm1, QWORD PTR dv[rip+32]
	seta	dl
	add	eax, edx
	xor	edx, edx
	comisd	xmm1, xmm0
	movsd	xmm1, QWORD PTR dv[rip+40]
	seta	dl
	add	eax, edx
	xor	edx, edx
	comisd	xmm1, xmm0
	movsd	xmm0, QWORD PTR dv[rip+40]
	movsd	xmm1, QWORD PTR dv[rip+40]
	divsd	xmm0, xmm1
	seta	dl
	add	eax, edx
	ucomisd	xmm0, xmm0
	jnp	.L66
	add	eax, 1
.L1:
	mov	rdx, QWORD PTR 24[rsp]
	sub	rdx, QWORD PTR fs:40
	jne	.L69
	add	rsp, 32
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L66:
	.cfi_restore_state
	add	eax, 10
	jmp	.L1
.L64:
	call	sqrt@PLT
	jmp	.L7
.L65:
	call	sqrtf@PLT
	jmp	.L11
.L69:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE6:
	.size	main, .-main
	.local	scaled
	.comm	scaled,64,32
	.data
	.align 16
	.type	iv, @object
	.size	iv, 24
iv:
	.quad	-7
	.quad	9007199254740993
	.quad	123456789
	.align 16
	.type	fv, @object
	.size	fv, 16
fv:
	.long	1036831949
	.long	1075838976
	.long	-1057488896
	.long	981668463
	.align 32
	.type	dv, @object
	.size	dv, 48
dv:
	.long	0
	.long	1073217536
	.long	0
	.long	-1073610752
	.long	-1717986918
	.long	1069128089
	.long	536870912
	.long	1107468383
	.long	0
	.long	1074266112
	.long	0
	.long	0
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC1:
	.long	1077936128
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC3:
	.long	0
	.long	1074266112
	.align 8
.LC4:
	.long	0
	.long	1071644672
	.align 8
.LC5:
	.long	0
	.long	1075576832
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC6:
	.long	-1
	.long	2147483647
	.long	0
	.long	0
	.section	.rodata.cst8
	.align 8
.LC7:
	.long	0
	.long	1074790400
	.align 8
.LC8:
	.long	0
	.long	1075052544
	.align 8
.LC9:
	.long	0
	.long	1075314688
	.align 8
.LC10:
	.long	0
	.long	1072693248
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
