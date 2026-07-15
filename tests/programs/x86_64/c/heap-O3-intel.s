	.file	"heap.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.type	sys6.constprop.0, @function
sys6.constprop.0:
.LFB12:
	.cfi_startproc
	mov	r10, rdx
	mov	r8, -1
	xor	r9d, r9d
	mov	eax, 9
	mov	edx, 3
#APP
# 18 "heap.c" 1
	syscall
# 0 "" 2
#NO_APP
	ret
	.cfi_endproc
.LFE12:
	.size	sys6.constprop.0, .-sys6.constprop.0
	.p2align 4
	.type	sys6.constprop.1, @function
sys6.constprop.1:
.LFB13:
	.cfi_startproc
	mov	r10, rcx
	xor	r8d, r8d
	xor	r9d, r9d
	mov	eax, 25
#APP
# 18 "heap.c" 1
	syscall
# 0 "" 2
#NO_APP
	ret
	.cfi_endproc
.LFE13:
	.size	sys6.constprop.1, .-sys6.constprop.1
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB11:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	mov	esi, 12288
	mov	edx, 34
	xor	edi, edi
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
	sub	rsp, 136
	.cfi_def_cfa_offset 192
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 120[rsp], rax
	xor	eax, eax
	call	sys6.constprop.0
	lea	r9, 96[rsp]
	mov	BYTE PTR 119[rsp], 10
	mov	ecx, 22
	mov	QWORD PTR 8[rsp], r9
	mov	rsi, rax
	mov	rbp, rax
	movabs	r8, -3689348814741910323
	and	esi, 4095
.L5:
	mov	rax, rsi
	mul	r8
	mov	rax, rsi
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r9+rcx], al
	mov	rax, rsi
	mov	rsi, rdx
	mov	rdx, rcx
	sub	rcx, 1
	cmp	rax, 9
	ja	.L5
	mov	rbx, QWORD PTR 8[rsp]
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	mov	rdi, rax
	add	rsi, rbx
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xor	ecx, ecx
	mov	r9, rbp
	lea	rbx, 12288[rbp]
	mov	rax, rbp
.L6:
	mov	edx, ecx
	add	rax, 1
	sal	edx, 5
	sub	edx, ecx
	movzx	ecx, BYTE PTR -1[rax]
	add	ecx, edx
	cmp	rax, rbx
	jne	.L6
	mov	BYTE PTR 119[rsp], 10
	mov	r10, QWORD PTR 8[rsp]
	mov	esi, 22
	movabs	r8, -3689348814741910323
.L7:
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
	ja	.L7
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	add	rsi, rdi
	movsx	rdx, ecx
	mov	rdi, rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movdqa	xmm15, XMMWORD PTR .LC0[rip]
	movdqa	xmm5, XMMWORD PTR .LC1[rip]
	mov	rax, rbp
	movdqa	xmm6, XMMWORD PTR .LC2[rip]
	movdqa	xmm7, XMMWORD PTR .LC3[rip]
	movdqa	xmm8, XMMWORD PTR .LC4[rip]
	movdqa	xmm2, xmm15
	movdqa	xmm9, XMMWORD PTR .LC5[rip]
	movdqa	xmm3, XMMWORD PTR .LC9[rip]
	movdqa	xmm4, XMMWORD PTR .LC10[rip]
	movdqa	xmm10, XMMWORD PTR .LC6[rip]
	movdqa	xmm11, XMMWORD PTR .LC7[rip]
	movdqa	xmm12, XMMWORD PTR .LC8[rip]
.L8:
	movdqa	xmm13, xmm2
	add	rax, 16
	paddq	xmm2, xmm5
	movdqa	xmm1, xmm13
	movdqa	xmm0, xmm13
	movdqa	xmm14, xmm13
	paddq	xmm1, xmm6
	paddq	xmm14, xmm8
	shufps	xmm0, xmm1, 136
	movdqa	xmm1, xmm13
	paddq	xmm1, xmm7
	shufps	xmm1, xmm14, 136
	movdqa	xmm14, xmm0
	punpcklwd	xmm0, xmm1
	punpckhwd	xmm14, xmm1
	movdqa	xmm1, xmm0
	punpckhwd	xmm1, xmm14
	punpcklwd	xmm0, xmm14
	movdqa	xmm14, xmm13
	punpcklwd	xmm0, xmm1
	movdqa	xmm1, xmm13
	paddq	xmm14, xmm10
	paddq	xmm1, xmm9
	pand	xmm0, xmm3
	shufps	xmm1, xmm14, 136
	movdqa	xmm14, xmm13
	paddq	xmm13, xmm12
	paddq	xmm14, xmm11
	shufps	xmm14, xmm13, 136
	movdqa	xmm13, xmm1
	punpcklwd	xmm1, xmm14
	punpckhwd	xmm13, xmm14
	movdqa	xmm14, xmm1
	punpckhwd	xmm14, xmm13
	punpcklwd	xmm1, xmm13
	punpcklwd	xmm1, xmm14
	pand	xmm1, xmm3
	packuswb	xmm0, xmm1
	movdqa	xmm1, xmm0
	paddb	xmm1, xmm0
	paddb	xmm1, xmm1
	paddb	xmm1, xmm1
	psubb	xmm1, xmm0
	movdqa	xmm0, xmm1
	paddb	xmm0, xmm4
	movups	XMMWORD PTR -16[rax], xmm0
	cmp	rbx, rax
	jne	.L8
	lea	r12, 4096[rbp]
	mov	eax, 11
	mov	esi, 1
	xor	edx, edx
	mov	rdi, r12
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	BYTE PTR 119[rsp], 10
	mov	r10, QWORD PTR 8[rsp]
	mov	rcx, rax
	mov	esi, 22
	movabs	r8, -3689348814741910323
.L9:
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
	ja	.L9
	mov	r14, QWORD PTR 8[rsp]
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	mov	QWORD PTR 16[rsp], r9
	mov	rdi, rax
	add	rsi, r14
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	esi, 4096
	mov	edx, 50
	mov	rdi, r12
	call	sys6.constprop.0
	mov	BYTE PTR 119[rsp], 10
	mov	r9, QWORD PTR 16[rsp]
	mov	r10, r14
	sub	rax, rbp
	mov	esi, 22
	movabs	r8, -3689348814741910323
	mov	rcx, rax
.L10:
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
	ja	.L10
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	add	rsi, rdi
	movsx	rdx, ecx
	mov	rdi, rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xor	ecx, ecx
	mov	rax, rbp
.L11:
	mov	edx, ecx
	add	rax, 1
	sal	edx, 5
	sub	edx, ecx
	movzx	ecx, BYTE PTR -1[rax]
	add	ecx, edx
	cmp	rbx, rax
	jne	.L11
	mov	BYTE PTR 119[rsp], 10
	mov	r10, QWORD PTR 8[rsp]
	mov	esi, 22
	movabs	r8, -3689348814741910323
.L12:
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
	ja	.L12
	mov	r14, QWORD PTR 8[rsp]
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	mov	QWORD PTR 16[rsp], r9
	mov	rdi, rax
	add	rsi, r14
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	esi, 4096
	mov	edx, 1048610
	mov	rdi, r12
	call	sys6.constprop.0
	mov	BYTE PTR 119[rsp], 10
	mov	r9, QWORD PTR 16[rsp]
	mov	r10, r14
	neg	rax
	mov	esi, 22
	movabs	r8, -3689348814741910323
	mov	rcx, rax
.L13:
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
	ja	.L13
	mov	r14, QWORD PTR 8[rsp]
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	mov	QWORD PTR 16[rsp], r9
	mov	rdi, rax
	add	rsi, r14
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	lea	r12, 1[rbp]
	mov	esi, 4096
	mov	edx, 50
	mov	rdi, r12
	call	sys6.constprop.0
	mov	BYTE PTR 119[rsp], 10
	mov	r9, QWORD PTR 16[rsp]
	mov	r10, r14
	neg	rax
	mov	esi, 22
	movabs	r8, -3689348814741910323
	mov	rcx, rax
.L14:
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
	ja	.L14
	mov	r14, QWORD PTR 8[rsp]
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	mov	QWORD PTR 16[rsp], r9
	mov	rdi, rax
	add	rsi, r14
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xor	esi, esi
	mov	edx, 34
	xor	edi, edi
	call	sys6.constprop.0
	mov	BYTE PTR 119[rsp], 10
	mov	r9, QWORD PTR 16[rsp]
	mov	r10, r14
	neg	rax
	mov	esi, 22
	movabs	r8, -3689348814741910323
	mov	rcx, rax
.L15:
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
	ja	.L15
	mov	r14, QWORD PTR 8[rsp]
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	mov	QWORD PTR 16[rsp], r9
	mov	rdi, rax
	add	rsi, r14
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	esi, 4096
	mov	edx, 32
	xor	edi, edi
	call	sys6.constprop.0
	mov	BYTE PTR 119[rsp], 10
	mov	r9, QWORD PTR 16[rsp]
	mov	r10, r14
	neg	rax
	mov	esi, 22
	movabs	r8, -3689348814741910323
	mov	rcx, rax
.L16:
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
	ja	.L16
	mov	r14, QWORD PTR 8[rsp]
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	mov	QWORD PTR 16[rsp], r9
	mov	rdi, rax
	add	rsi, r14
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	esi, 4096
	mov	edx, 2
	xor	edi, edi
	call	sys6.constprop.0
	mov	BYTE PTR 119[rsp], 10
	mov	r9, QWORD PTR 16[rsp]
	mov	r10, r14
	neg	rax
	mov	esi, 22
	movabs	r8, -3689348814741910323
	mov	rcx, rax
.L17:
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
	ja	.L17
	mov	r10, QWORD PTR 8[rsp]
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	mov	rdi, rax
	add	rsi, r10
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	eax, 11
	mov	esi, 4096
	xor	edx, edx
	mov	rdi, r12
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	BYTE PTR 119[rsp], 10
	neg	rax
	mov	esi, 22
	movabs	r8, -3689348814741910323
	mov	rcx, rax
.L18:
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
	ja	.L18
	mov	r10, QWORD PTR 8[rsp]
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	mov	rdi, rax
	add	rsi, r10
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xor	edx, edx
	mov	eax, 11
	mov	rdi, rbp
	mov	rsi, rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	BYTE PTR 119[rsp], 10
	neg	rax
	mov	esi, 22
	movabs	r8, -3689348814741910323
	mov	rcx, rax
.L19:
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
	ja	.L19
	mov	r10, QWORD PTR 8[rsp]
	mov	eax, 24
	mov	r8d, 1
	movsx	rsi, edx
	sub	eax, edx
	mov	rdi, r8
	movsx	rdx, eax
	add	rsi, r10
	mov	rax, r8
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	eax, 10
	mov	esi, 4096
	mov	rdi, rbp
	mov	rdx, r8
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	BYTE PTR 119[rsp], 10
	mov	rcx, rax
	mov	esi, 22
	movabs	r8, -3689348814741910323
.L20:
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
	ja	.L20
	mov	r10, QWORD PTR 8[rsp]
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	mov	rdi, rax
	add	rsi, r10
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	eax, 10
	mov	esi, 4096
	mov	edx, 3
	mov	rdi, rbp
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	BYTE PTR 119[rsp], 10
	mov	rcx, rax
	mov	esi, 22
	movabs	r8, -3689348814741910323
.L21:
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
	ja	.L21
	mov	r14, QWORD PTR 8[rsp]
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	mov	rdi, rax
	add	rsi, r14
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xor	edx, edx
	mov	eax, 12
	mov	rdi, rdx
	mov	rsi, rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	BYTE PTR 119[rsp], 10
	mov	rsi, rax
	mov	r8, rax
	mov	ecx, 22
	and	esi, 4095
	mov	r11, r14
	movabs	r10, -3689348814741910323
.L22:
	mov	rax, rsi
	mul	r10
	mov	rax, rsi
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r11+rcx], al
	mov	rax, rsi
	mov	rsi, rdx
	mov	rdx, rcx
	sub	rcx, 1
	cmp	rax, 9
	ja	.L22
	mov	rbp, QWORD PTR 8[rsp]
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	mov	rdi, rax
	add	rsi, rbp
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xor	edx, edx
	lea	r10, 10000[r8]
	mov	eax, 12
	mov	rdi, r10
	mov	rsi, rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	BYTE PTR 119[rsp], 10
	sub	rax, r8
	mov	esi, 22
	movabs	r11, -3689348814741910323
	mov	rcx, rax
.L23:
	mov	rax, rcx
	mul	r11
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR 0[rbp+rsi], al
	mov	rax, rcx
	mov	rcx, rdx
	mov	rdx, rsi
	sub	rsi, 1
	cmp	rax, 9
	ja	.L23
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	add	rsi, rdi
	movsx	rdx, ecx
	mov	rdi, rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xor	ecx, ecx
	mov	rax, r8
.L24:
	mov	edx, ecx
	add	rax, 1
	sal	edx, 5
	sub	edx, ecx
	movzx	ecx, BYTE PTR -1[rax]
	add	ecx, edx
	cmp	r10, rax
	jne	.L24
	mov	BYTE PTR 119[rsp], 10
	mov	rbp, QWORD PTR 8[rsp]
	mov	esi, 22
	movabs	r11, -3689348814741910323
.L25:
	mov	rax, rcx
	mul	r11
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR 0[rbp+rsi], al
	mov	rax, rcx
	mov	rcx, rdx
	mov	rdx, rsi
	sub	rsi, 1
	cmp	rax, 9
	ja	.L25
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	add	rsi, rdi
	movsx	rdx, ecx
	mov	rdi, rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movdqa	xmm4, XMMWORD PTR .LC11[rip]
	mov	rax, r8
	movdqa	xmm2, xmm15
.L26:
	movdqa	xmm13, xmm2
	add	rax, 16
	paddq	xmm2, xmm5
	movdqa	xmm1, xmm13
	movdqa	xmm0, xmm13
	movdqa	xmm14, xmm13
	paddq	xmm1, xmm6
	paddq	xmm14, xmm8
	shufps	xmm0, xmm1, 136
	movdqa	xmm1, xmm13
	paddq	xmm1, xmm7
	shufps	xmm1, xmm14, 136
	movdqa	xmm14, xmm0
	punpcklwd	xmm0, xmm1
	punpckhwd	xmm14, xmm1
	movdqa	xmm1, xmm0
	punpckhwd	xmm1, xmm14
	punpcklwd	xmm0, xmm14
	movdqa	xmm14, xmm13
	punpcklwd	xmm0, xmm1
	movdqa	xmm1, xmm13
	paddq	xmm14, xmm10
	paddq	xmm1, xmm9
	pand	xmm0, xmm3
	shufps	xmm1, xmm14, 136
	movdqa	xmm14, xmm13
	paddq	xmm13, xmm12
	paddq	xmm14, xmm11
	shufps	xmm14, xmm13, 136
	movdqa	xmm13, xmm1
	punpcklwd	xmm1, xmm14
	punpckhwd	xmm13, xmm14
	movdqa	xmm14, xmm1
	punpckhwd	xmm14, xmm13
	punpcklwd	xmm1, xmm13
	punpcklwd	xmm1, xmm14
	pand	xmm1, xmm3
	packuswb	xmm0, xmm1
	movdqa	xmm1, xmm0
	paddb	xmm1, xmm0
	paddb	xmm1, xmm1
	paddb	xmm1, xmm1
	psubb	xmm1, xmm0
	movdqa	xmm0, xmm1
	paddb	xmm0, xmm4
	movups	XMMWORD PTR -16[rax], xmm0
	cmp	r10, rax
	jne	.L26
	mov	rax, r8
	xor	ecx, ecx
.L27:
	mov	edx, ecx
	add	rax, 1
	sal	edx, 5
	sub	edx, ecx
	movzx	ecx, BYTE PTR -1[rax]
	add	ecx, edx
	cmp	r10, rax
	jne	.L27
	mov	BYTE PTR 119[rsp], 10
	mov	r11, QWORD PTR 8[rsp]
	mov	esi, 22
	movabs	r10, -3689348814741910323
.L28:
	mov	rax, rcx
	mul	r10
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r11+rsi], al
	mov	rax, rcx
	mov	rcx, rdx
	mov	rdx, rsi
	sub	rsi, 1
	cmp	rax, 9
	ja	.L28
	mov	r14, QWORD PTR 8[rsp]
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	mov	rdi, rax
	add	rsi, r14
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xor	edx, edx
	lea	rbp, 5000[r8]
	mov	eax, 12
	mov	rdi, rbp
	mov	rsi, rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	BYTE PTR 119[rsp], 10
	sub	rax, r8
	mov	esi, 22
	mov	r11, r14
	movabs	r10, -3689348814741910323
	mov	rcx, rax
.L29:
	mov	rax, rcx
	mul	r10
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r11+rsi], al
	mov	rax, rcx
	mov	rcx, rdx
	mov	rdx, rsi
	sub	rsi, 1
	cmp	rax, 9
	ja	.L29
	mov	r14, QWORD PTR 8[rsp]
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	mov	rdi, rax
	add	rsi, r14
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xor	edx, edx
	lea	r10, 20000[r8]
	mov	eax, 12
	mov	rdi, r10
	mov	rsi, rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	BYTE PTR 119[rsp], 10
	sub	rax, r8
	mov	esi, 22
	mov	r11, r14
	movabs	rdi, -3689348814741910323
	mov	rcx, rax
.L30:
	mov	rax, rcx
	mul	rdi
	mov	rax, rcx
	shr	rdx, 3
	lea	r12, [rdx+rdx*4]
	add	r12, r12
	sub	rax, r12
	add	eax, 48
	mov	BYTE PTR [r11+rsi], al
	mov	rax, rcx
	mov	rcx, rdx
	mov	rdx, rsi
	sub	rsi, 1
	cmp	rax, 9
	ja	.L30
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	add	rsi, rdi
	movsx	rdx, ecx
	mov	rdi, rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xor	ecx, ecx
	mov	rax, r8
.L31:
	mov	edx, ecx
	add	rax, 1
	sal	edx, 5
	sub	edx, ecx
	movzx	ecx, BYTE PTR -1[rax]
	add	ecx, edx
	cmp	rbp, rax
	jne	.L31
	mov	BYTE PTR 119[rsp], 10
	mov	rbp, QWORD PTR 8[rsp]
	mov	esi, 22
	movabs	r11, -3689348814741910323
.L32:
	mov	rax, rcx
	mul	r11
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR 0[rbp+rsi], al
	mov	rax, rcx
	mov	rcx, rdx
	mov	rdx, rsi
	sub	rsi, 1
	cmp	rax, 9
	ja	.L32
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	add	rsi, rdi
	movsx	rdx, ecx
	mov	rdi, rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xor	ecx, ecx
	lea	rax, 8192[r8]
.L33:
	mov	edx, ecx
	add	rax, 1
	sal	edx, 5
	sub	edx, ecx
	movzx	ecx, BYTE PTR -1[rax]
	add	ecx, edx
	cmp	r10, rax
	jne	.L33
	mov	BYTE PTR 119[rsp], 10
	mov	r11, QWORD PTR 8[rsp]
	mov	esi, 22
	movabs	r10, -3689348814741910323
.L34:
	mov	rax, rcx
	mul	r10
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r11+rsi], al
	mov	rax, rcx
	mov	rcx, rdx
	mov	rdx, rsi
	sub	rsi, 1
	cmp	rax, 9
	ja	.L34
	mov	r14, QWORD PTR 8[rsp]
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	mov	rdi, rax
	add	rsi, r14
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xor	edx, edx
	mov	eax, 12
	mov	edi, 4096
	mov	rsi, rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	BYTE PTR 119[rsp], 10
	sub	rax, r8
	mov	esi, 22
	mov	r11, r14
	movabs	r10, -3689348814741910323
	mov	rcx, rax
.L35:
	mov	rax, rcx
	mul	r10
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r11+rsi], al
	mov	rax, rcx
	mov	rcx, rdx
	mov	rdx, rsi
	sub	rsi, 1
	cmp	rax, 9
	ja	.L35
	mov	r10, QWORD PTR 8[rsp]
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	mov	rdi, rax
	add	rsi, r10
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xor	edx, edx
	mov	eax, 12
	mov	rdi, r8
	mov	rsi, rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	BYTE PTR 119[rsp], 10
	sub	rax, r8
	mov	esi, 22
	movabs	r8, -3689348814741910323
	mov	rcx, rax
.L36:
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
	ja	.L36
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	add	rsi, rdi
	movsx	rdx, ecx
	mov	rdi, rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	QWORD PTR 16[rsp], rbx
	pxor	xmm0, xmm0
	xor	ebp, ebp
	xor	r12d, r12d
	mov	QWORD PTR 24[rsp], r9
	xor	ecx, ecx
	xor	r15d, r15d
	xor	r13d, r13d
	movaps	XMMWORD PTR 32[rsp], xmm0
	xor	edx, edx
	lea	r14, unused[rip]
	movaps	XMMWORD PTR 48[rsp], xmm0
	movaps	XMMWORD PTR 64[rsp], xmm0
	movaps	XMMWORD PTR 80[rsp], xmm0
	.p2align 4,,10
	.p2align 3
.L48:
	mov	eax, ebp
	mov	r9d, ebp
	mov	ebx, r12d
	imul	rax, rax, 274877907
	and	ebx, 7
	shr	rax, 37
	imul	eax, eax, 500
	sub	r9d, eax
	mov	rax, QWORD PTR unused[rip]
	add	r9d, 40
	movsx	r9, r9d
	test	rcx, rcx
	je	.L37
	lea	r8, -16[rcx]
	mov	QWORD PTR -16[rcx], rax
	lea	r10, 15[r9]
	mov	QWORD PTR unused[rip], r8
	and	r10, -16
.L38:
	mov	rax, r14
	jmp	.L42
	.p2align 4,,10
	.p2align 3
.L40:
	mov	rax, r8
	mov	r8, QWORD PTR [r8]
	test	r8, r8
	je	.L39
.L42:
	cmp	QWORD PTR 8[r8], r10
	jl	.L40
	mov	rcx, QWORD PTR [r8]
	add	r8, 16
	mov	esi, r13d
	mov	QWORD PTR [rax], rcx
	mov	rax, r8
.L41:
	movd	xmm4, esi
	mov	rcx, r9
	mov	QWORD PTR 32[rsp+rbx*8], rax
	movdqa	xmm2, xmm15
	punpcklbw	xmm4, xmm4
	and	rcx, -16
	mov	rax, r8
	punpcklwd	xmm4, xmm4
	lea	rdi, [rcx+r8]
	pshufd	xmm4, xmm4, 0
	.p2align 4,,10
	.p2align 3
.L44:
	movdqa	xmm13, xmm2
	add	rax, 16
	paddq	xmm2, xmm5
	movdqa	xmm1, xmm13
	movdqa	xmm0, xmm13
	movdqa	xmm14, xmm13
	paddq	xmm1, xmm6
	paddq	xmm14, xmm8
	shufps	xmm0, xmm1, 136
	movdqa	xmm1, xmm13
	paddq	xmm1, xmm7
	shufps	xmm1, xmm14, 136
	movdqa	xmm14, xmm0
	punpcklwd	xmm0, xmm1
	punpckhwd	xmm14, xmm1
	movdqa	xmm1, xmm0
	punpckhwd	xmm1, xmm14
	punpcklwd	xmm0, xmm14
	movdqa	xmm14, xmm13
	punpcklwd	xmm0, xmm1
	movdqa	xmm1, xmm13
	paddq	xmm14, xmm10
	paddq	xmm1, xmm9
	pand	xmm0, xmm3
	shufps	xmm1, xmm14, 136
	movdqa	xmm14, xmm13
	paddq	xmm13, xmm12
	paddq	xmm14, xmm11
	shufps	xmm14, xmm13, 136
	movdqa	xmm13, xmm1
	punpcklwd	xmm1, xmm14
	punpckhwd	xmm13, xmm14
	movdqa	xmm14, xmm1
	punpckhwd	xmm14, xmm13
	punpcklwd	xmm1, xmm13
	punpcklwd	xmm1, xmm14
	pand	xmm1, xmm3
	packuswb	xmm0, xmm1
	movdqa	xmm1, xmm0
	paddb	xmm1, xmm0
	paddb	xmm1, xmm1
	paddb	xmm1, xmm1
	psubb	xmm1, xmm0
	paddb	xmm1, xmm4
	movups	XMMWORD PTR -16[rax], xmm1
	cmp	rdi, rax
	jne	.L44
	cmp	rcx, r9
	je	.L45
	lea	eax, [rsi+rcx*8]
	lea	rdi, 1[rcx]
	sub	eax, ecx
	mov	BYTE PTR [r8+rcx], al
	cmp	r9, rdi
	jle	.L45
	lea	eax, [rsi+rdi*8]
	sub	eax, edi
	mov	BYTE PTR 1[r8+rcx], al
	lea	rax, 2[rcx]
	cmp	r9, rax
	jle	.L45
	lea	edi, [rsi+rax*8]
	sub	edi, eax
	lea	rax, 3[rcx]
	mov	BYTE PTR 2[r8+rcx], dil
	cmp	r9, rax
	jle	.L45
	lea	edi, [rsi+rax*8]
	sub	edi, eax
	lea	rax, 4[rcx]
	mov	BYTE PTR 3[r8+rcx], dil
	cmp	r9, rax
	jle	.L45
	lea	edi, [rsi+rax*8]
	sub	edi, eax
	lea	rax, 5[rcx]
	mov	BYTE PTR 4[r8+rcx], dil
	cmp	r9, rax
	jle	.L45
	lea	edi, [rsi+rax*8]
	sub	edi, eax
	lea	rax, 6[rcx]
	mov	BYTE PTR 5[r8+rcx], dil
	cmp	r9, rax
	jle	.L45
	lea	edi, [rsi+rax*8]
	sub	edi, eax
	lea	rax, 7[rcx]
	mov	BYTE PTR 6[r8+rcx], dil
	cmp	r9, rax
	jle	.L45
	lea	edi, [rsi+rax*8]
	sub	edi, eax
	lea	rax, 8[rcx]
	mov	BYTE PTR 7[r8+rcx], dil
	cmp	r9, rax
	jle	.L45
	lea	edi, [rsi+rax*8]
	sub	edi, eax
	lea	rax, 9[rcx]
	mov	BYTE PTR 8[r8+rcx], dil
	cmp	r9, rax
	jle	.L45
	lea	edi, [rsi+rax*8]
	sub	edi, eax
	lea	rax, 10[rcx]
	mov	BYTE PTR 9[r8+rcx], dil
	cmp	r9, rax
	jle	.L45
	lea	edi, [rsi+rax*8]
	sub	edi, eax
	lea	rax, 11[rcx]
	mov	BYTE PTR 10[r8+rcx], dil
	cmp	r9, rax
	jle	.L45
	lea	edi, [rsi+rax*8]
	sub	edi, eax
	lea	rax, 12[rcx]
	mov	BYTE PTR 11[r8+rcx], dil
	cmp	r9, rax
	jle	.L45
	lea	edi, [rsi+rax*8]
	sub	edi, eax
	lea	rax, 13[rcx]
	mov	BYTE PTR 12[r8+rcx], dil
	cmp	r9, rax
	jle	.L45
	lea	edi, [rsi+rax*8]
	sub	edi, eax
	lea	rax, 14[rcx]
	mov	BYTE PTR 13[r8+rcx], dil
	cmp	r9, rax
	jle	.L45
	lea	esi, [rsi+rax*8]
	sub	esi, eax
	mov	BYTE PTR 14[r8+rcx], sil
	.p2align 4,,10
	.p2align 3
.L45:
	xor	ecx, ecx
	xor	eax, eax
	.p2align 4,,10
	.p2align 3
.L46:
	mov	esi, eax
	sal	esi, 5
	sub	esi, eax
	movzx	eax, BYTE PTR [r8+rcx]
	add	rcx, 1
	add	eax, esi
	cmp	r9, rcx
	jg	.L46
	add	r13d, 1
	add	r15d, eax
	add	r12d, 5
	add	ebp, 37
	cmp	r13d, 400
	je	.L47
	mov	eax, r12d
	and	eax, 7
	mov	rcx, QWORD PTR 32[rsp+rax*8]
	jmp	.L48
	.p2align 4,,10
	.p2align 3
.L39:
	mov	eax, 12
	mov	rdi, rdx
	mov	rsi, rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	r8, rax
	lea	rdi, 16[r10+rax]
	mov	eax, 12
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	cmp	rdi, rax
	jne	.L43
	mov	QWORD PTR 8[r8], r10
	add	r8, 16
	mov	esi, r13d
	mov	rax, r8
	jmp	.L41
	.p2align 4,,10
	.p2align 3
.L37:
	lea	r10, 15[r9]
	and	r10, -16
	test	rax, rax
	je	.L39
	mov	r8, rax
	jmp	.L38
	.p2align 4,,10
	.p2align 3
.L43:
	mov	esi, r13d
	xor	eax, eax
	xor	r8d, r8d
	jmp	.L41
.L47:
	mov	BYTE PTR 119[rsp], 10
	mov	rbx, QWORD PTR 16[rsp]
	mov	ecx, 22
	movabs	rdi, -3689348814741910323
	mov	r9, QWORD PTR 24[rsp]
	mov	r8, QWORD PTR 8[rsp]
.L49:
	mov	rax, r15
	mul	rdi
	mov	rax, r15
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR [r8+rcx], al
	mov	rax, r15
	mov	r15, rdx
	mov	rdx, rcx
	sub	rcx, 1
	cmp	rax, 9
	ja	.L49
	mov	r10, QWORD PTR 8[rsp]
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	mov	rdi, rax
	add	rsi, r10
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	QWORD PTR 24[rsp], r9
	xor	r14d, r14d
	xor	ebp, ebp
	mov	r13d, 11
	mov	QWORD PTR 16[rsp], rbx
	mov	r12d, 1
	mov	ebx, r14d
	movabs	r15, -3689348814741910323
	mov	r14, r10
	.p2align 4,,10
	.p2align 3
.L55:
	mov	edx, 33
	xor	edi, edi
	mov	esi, 100000
	call	sys6.constprop.0
	mov	rdi, rax
	mov	rcx, rax
	lea	r9, 100[rax]
	mov	rdx, rax
	xor	eax, eax
	.p2align 4,,10
	.p2align 3
.L50:
	mov	esi, eax
	add	rdx, 1
	sal	esi, 5
	sub	esi, eax
	movzx	eax, BYTE PTR -1[rdx]
	add	eax, esi
	cmp	r9, rdx
	jne	.L50
	lea	r10, 99000[rdi]
	lea	r11, 100000[rdi]
	xor	edx, edx
	mov	rsi, r10
	.p2align 4,,10
	.p2align 3
.L51:
	mov	r8d, edx
	add	rsi, 1
	sal	r8d, 5
	sub	r8d, edx
	movzx	edx, BYTE PTR -1[rsi]
	add	edx, r8d
	cmp	r11, rsi
	jne	.L51
	movd	xmm0, ebx
	movdqa	xmm1, XMMWORD PTR .LC13[rip]
	add	eax, ebp
	punpcklbw	xmm0, xmm0
	add	eax, edx
	movzx	edx, bl
	punpcklwd	xmm0, xmm0
	mov	dh, dl
	pshufd	xmm0, xmm0, 0
	movd	xmm4, edx
	movzx	edx, bl
	paddb	xmm1, xmm0
	pshuflw	xmm13, xmm4, 0
	mov	dh, dl
	movq	xmm4, QWORD PTR .LC12[rip]
	movups	XMMWORD PTR [rdi], xmm1
	movdqa	xmm1, XMMWORD PTR .LC14[rip]
	movd	xmm2, edx
	lea	rdx, 99992[rdi]
	paddb	xmm13, xmm4
	movdqa	xmm4, xmm0
	paddb	xmm1, xmm0
	movups	XMMWORD PTR 16[rdi], xmm1
	movdqa	xmm1, XMMWORD PTR .LC15[rip]
	movq	rsi, xmm13
	paddb	xmm1, xmm0
	movups	XMMWORD PTR 32[rdi], xmm1
	movdqa	xmm1, XMMWORD PTR .LC16[rip]
	paddb	xmm1, xmm0
	movups	XMMWORD PTR 48[rdi], xmm1
	movdqa	xmm1, XMMWORD PTR .LC17[rip]
	paddb	xmm1, xmm0
	paddb	xmm0, XMMWORD PTR .LC18[rip]
	movups	XMMWORD PTR 64[rdi], xmm1
	movups	XMMWORD PTR 80[rdi], xmm0
	pshuflw	xmm0, xmm2, 0
	movd	xmm2, DWORD PTR .LC19[rip]
	paddb	xmm0, xmm2
	movdqa	xmm2, xmm15
	movd	DWORD PTR 96[rdi], xmm0
	.p2align 4,,10
	.p2align 3
.L52:
	movdqa	xmm14, xmm2
	add	r10, 16
	paddq	xmm2, xmm5
	movdqa	xmm1, xmm14
	movdqa	xmm0, xmm14
	movdqa	xmm13, xmm14
	paddq	xmm1, xmm6
	paddq	xmm13, xmm8
	shufps	xmm0, xmm1, 136
	movdqa	xmm1, xmm14
	paddq	xmm1, xmm7
	shufps	xmm1, xmm13, 136
	movdqa	xmm13, xmm0
	punpcklwd	xmm0, xmm1
	punpckhwd	xmm13, xmm1
	movdqa	xmm1, xmm0
	punpckhwd	xmm1, xmm13
	punpcklwd	xmm0, xmm13
	movdqa	xmm13, xmm14
	punpcklwd	xmm0, xmm1
	movdqa	xmm1, xmm14
	paddq	xmm13, xmm10
	paddq	xmm1, xmm9
	pand	xmm0, xmm3
	shufps	xmm1, xmm13, 136
	movdqa	xmm13, xmm14
	paddq	xmm14, xmm12
	paddq	xmm13, xmm11
	shufps	xmm13, xmm14, 136
	movdqa	xmm14, xmm1
	punpcklwd	xmm1, xmm13
	punpckhwd	xmm14, xmm13
	movdqa	xmm13, xmm1
	punpckhwd	xmm13, xmm14
	punpcklwd	xmm1, xmm14
	punpcklwd	xmm1, xmm13
	pand	xmm1, xmm3
	packuswb	xmm0, xmm1
	movdqa	xmm1, xmm0
	paddb	xmm1, xmm0
	paddb	xmm1, xmm1
	paddb	xmm1, xmm1
	psubb	xmm1, xmm0
	paddb	xmm1, xmm4
	movups	XMMWORD PTR -16[r10], xmm1
	cmp	rdx, r10
	jne	.L52
	mov	QWORD PTR 99992[rdi], rsi
	xor	ebp, ebp
	.p2align 4,,10
	.p2align 3
.L53:
	mov	edx, ebp
	add	rcx, 1
	sal	edx, 5
	sub	edx, ebp
	movzx	ebp, BYTE PTR -1[rcx]
	add	ebp, edx
	cmp	r11, rcx
	jne	.L53
	add	ebp, eax
	mov	esi, 100000
	xor	edx, edx
	mov	rax, r13
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	BYTE PTR 119[rsp], 10
	mov	rcx, rax
	mov	esi, 22
	.p2align 4,,10
	.p2align 3
.L54:
	mov	rax, rcx
	mul	r15
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	mov	rdi, rsi
	add	eax, 48
	mov	BYTE PTR [r14+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L54
	mov	edx, 24
	movsx	rsi, edi
	mov	rax, r12
	sub	edx, edi
	add	rsi, r14
	mov	rdi, r12
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	add	ebx, 1
	cmp	ebx, 40
	jne	.L55
	mov	BYTE PTR 119[rsp], 10
	mov	rbx, QWORD PTR 16[rsp]
	mov	ebp, ebp
	mov	ecx, 22
	mov	r9, QWORD PTR 24[rsp]
	mov	r8, QWORD PTR 8[rsp]
	movabs	rdi, -3689348814741910323
.L56:
	mov	rax, rbp
	mul	rdi
	mov	rax, rbp
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR [r8+rcx], al
	mov	rax, rbp
	mov	rbp, rdx
	mov	rdx, rcx
	sub	rcx, 1
	cmp	rax, 9
	ja	.L56
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	mov	QWORD PTR 16[rsp], r9
	add	rsi, rdi
	movsx	rdx, ecx
	mov	rdi, rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	edx, 34
	xor	edi, edi
	mov	esi, 8192
	call	sys6.constprop.0
	movdqa	xmm2, XMMWORD PTR .LC20[rip]
	mov	r9, QWORD PTR 16[rsp]
	mov	rdi, rax
	lea	rcx, 8192[rax]
	mov	rdx, rax
.L57:
	movdqa	xmm1, xmm15
	add	rdx, 16
	paddq	xmm15, xmm5
	movdqa	xmm4, xmm1
	movdqa	xmm0, xmm1
	movdqa	xmm13, xmm1
	paddq	xmm4, xmm6
	paddq	xmm13, xmm8
	shufps	xmm0, xmm4, 136
	movdqa	xmm4, xmm1
	paddq	xmm4, xmm7
	shufps	xmm4, xmm13, 136
	movdqa	xmm13, xmm0
	punpcklwd	xmm0, xmm4
	punpckhwd	xmm13, xmm4
	movdqa	xmm4, xmm0
	punpckhwd	xmm4, xmm13
	punpcklwd	xmm0, xmm13
	movdqa	xmm13, xmm1
	punpcklwd	xmm0, xmm4
	movdqa	xmm4, xmm1
	paddq	xmm13, xmm10
	paddq	xmm4, xmm9
	pand	xmm0, xmm3
	shufps	xmm4, xmm13, 136
	movdqa	xmm13, xmm1
	paddq	xmm1, xmm12
	movdqa	xmm14, xmm4
	paddq	xmm13, xmm11
	shufps	xmm13, xmm1, 136
	movdqa	xmm1, xmm4
	punpckhwd	xmm14, xmm13
	punpcklwd	xmm1, xmm13
	movdqa	xmm4, xmm1
	punpcklwd	xmm1, xmm14
	punpckhwd	xmm4, xmm14
	punpcklwd	xmm1, xmm4
	pand	xmm1, xmm3
	packuswb	xmm0, xmm1
	movdqa	xmm1, xmm0
	paddb	xmm1, xmm0
	paddb	xmm1, xmm1
	paddb	xmm1, xmm1
	psubb	xmm1, xmm0
	movdqa	xmm0, xmm1
	paddb	xmm0, xmm2
	movups	XMMWORD PTR -16[rdx], xmm0
	cmp	rdx, rcx
	jne	.L57
	xor	r13d, r13d
.L58:
	mov	edx, r13d
	add	rax, 1
	sal	edx, 5
	sub	edx, r13d
	movzx	r13d, BYTE PTR -1[rax]
	add	r13d, edx
	cmp	rax, rcx
	jne	.L58
	mov	edx, 81920
	mov	ecx, 1
	mov	esi, 8192
	mov	QWORD PTR 16[rsp], r9
	call	sys6.constprop.1
	mov	r9, QWORD PTR 16[rsp]
	mov	r12, rax
	mov	rbp, rax
	lea	r8, 8192[rax]
	mov	rdx, rax
	xor	eax, eax
.L59:
	mov	ecx, eax
	add	rdx, 1
	sal	ecx, 5
	sub	ecx, eax
	movzx	eax, BYTE PTR -1[rdx]
	add	eax, ecx
	cmp	r8, rdx
	jne	.L59
	cmp	eax, r13d
	mov	BYTE PTR 119[rsp], 10
	lea	rsi, 118[rsp]
	mov	edx, 2
	sete	al
	add	eax, 48
	mov	BYTE PTR 118[rsp], al
	mov	eax, 1
	mov	rdi, rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xor	ecx, ecx
	lea	rdx, 81920[r12]
.L60:
	mov	eax, ecx
	add	r8, 1
	sal	eax, 5
	sub	eax, ecx
	movzx	ecx, BYTE PTR -1[r8]
	add	ecx, eax
	cmp	rdx, r8
	jne	.L60
	mov	BYTE PTR 119[rsp], 10
	mov	r10, QWORD PTR 8[rsp]
	mov	esi, 22
	movabs	r8, -3689348814741910323
.L61:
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
	ja	.L61
	mov	r14, QWORD PTR 8[rsp]
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	mov	QWORD PTR 16[rsp], r9
	mov	rdi, rax
	add	rsi, r14
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xor	ecx, ecx
	mov	esi, 81920
	mov	edx, 4096
	mov	rdi, r12
	call	sys6.constprop.1
	mov	BYTE PTR 119[rsp], 10
	mov	r9, QWORD PTR 16[rsp]
	mov	r10, r14
	sub	rax, r12
	mov	esi, 22
	movabs	r8, -3689348814741910323
	mov	rcx, rax
.L62:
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
	ja	.L62
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	add	rsi, rdi
	movsx	rdx, ecx
	mov	rdi, rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xor	ecx, ecx
	add	r12, 4096
.L63:
	mov	eax, ecx
	add	rbp, 1
	sal	eax, 5
	sub	eax, ecx
	movzx	ecx, BYTE PTR -1[rbp]
	add	ecx, eax
	cmp	r12, rbp
	jne	.L63
	mov	BYTE PTR 119[rsp], 10
	mov	r10, QWORD PTR 8[rsp]
	mov	esi, 22
	movabs	r8, -3689348814741910323
.L64:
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
	ja	.L64
	mov	rdi, QWORD PTR 8[rsp]
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	add	rsi, rdi
	movsx	rdx, ecx
	mov	rdi, rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xor	ecx, ecx
.L65:
	mov	eax, ecx
	add	r9, 1
	sal	eax, 5
	sub	eax, ecx
	movzx	ecx, BYTE PTR -1[r9]
	add	ecx, eax
	cmp	rbx, r9
	jne	.L65
	mov	BYTE PTR 119[rsp], 10
	mov	r9, QWORD PTR 8[rsp]
	mov	esi, 22
	movabs	r8, -3689348814741910323
.L66:
	mov	rax, rcx
	mul	r8
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r9+rsi], al
	mov	rax, rcx
	mov	rcx, rdx
	mov	rdx, rsi
	sub	rsi, 1
	cmp	rax, 9
	ja	.L66
	mov	rsi, QWORD PTR 8[rsp]
	movsx	rcx, edx
	mov	eax, 1
	mov	rdi, rax
	add	rsi, rcx
	mov	ecx, 24
	sub	ecx, edx
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR 120[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L125
	add	rsp, 136
	.cfi_remember_state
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
.L125:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE11:
	.size	main, .-main
	.local	unused
	.comm	unused,8,8
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.quad	0
	.quad	1
	.align 16
.LC1:
	.quad	16
	.quad	16
	.align 16
.LC2:
	.quad	2
	.quad	2
	.align 16
.LC3:
	.quad	4
	.quad	4
	.align 16
.LC4:
	.quad	6
	.quad	6
	.align 16
.LC5:
	.quad	8
	.quad	8
	.align 16
.LC6:
	.quad	10
	.quad	10
	.align 16
.LC7:
	.quad	12
	.quad	12
	.align 16
.LC8:
	.quad	14
	.quad	14
	.align 16
.LC9:
	.value	255
	.value	255
	.value	255
	.value	255
	.value	255
	.value	255
	.value	255
	.value	255
	.align 16
.LC10:
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.align 16
.LC11:
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC12:
	.byte	32
	.byte	39
	.byte	46
	.byte	53
	.byte	60
	.byte	67
	.byte	74
	.byte	81
	.section	.rodata.cst16
	.align 16
.LC13:
	.byte	0
	.byte	7
	.byte	14
	.byte	21
	.byte	28
	.byte	35
	.byte	42
	.byte	49
	.byte	56
	.byte	63
	.byte	70
	.byte	77
	.byte	84
	.byte	91
	.byte	98
	.byte	105
	.align 16
.LC14:
	.byte	112
	.byte	119
	.byte	126
	.byte	-123
	.byte	-116
	.byte	-109
	.byte	-102
	.byte	-95
	.byte	-88
	.byte	-81
	.byte	-74
	.byte	-67
	.byte	-60
	.byte	-53
	.byte	-46
	.byte	-39
	.align 16
.LC15:
	.byte	-32
	.byte	-25
	.byte	-18
	.byte	-11
	.byte	-4
	.byte	3
	.byte	10
	.byte	17
	.byte	24
	.byte	31
	.byte	38
	.byte	45
	.byte	52
	.byte	59
	.byte	66
	.byte	73
	.align 16
.LC16:
	.byte	80
	.byte	87
	.byte	94
	.byte	101
	.byte	108
	.byte	115
	.byte	122
	.byte	-127
	.byte	-120
	.byte	-113
	.byte	-106
	.byte	-99
	.byte	-92
	.byte	-85
	.byte	-78
	.byte	-71
	.align 16
.LC17:
	.byte	-64
	.byte	-57
	.byte	-50
	.byte	-43
	.byte	-36
	.byte	-29
	.byte	-22
	.byte	-15
	.byte	-8
	.byte	-1
	.byte	6
	.byte	13
	.byte	20
	.byte	27
	.byte	34
	.byte	41
	.align 16
.LC18:
	.byte	48
	.byte	55
	.byte	62
	.byte	69
	.byte	76
	.byte	83
	.byte	90
	.byte	97
	.byte	104
	.byte	111
	.byte	118
	.byte	125
	.byte	-124
	.byte	-117
	.byte	-110
	.byte	-103
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC19:
	.byte	-96
	.byte	-89
	.byte	-82
	.byte	-75
	.section	.rodata.cst16
	.align 16
.LC20:
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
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
