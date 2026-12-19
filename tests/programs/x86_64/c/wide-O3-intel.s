# exit: 0
	.file	"wide.c"
	.intel_syntax noprefix
	.text
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB4:
	.cfi_startproc
	endbr64
	sub	rsp, 40
	.cfi_def_cfa_offset 48
	mov	esi, 22
	movabs	rdx, 1099511628211
	movabs	r10, -3689348814741910323
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	xor	eax, eax
	mov	BYTE PTR 23[rsp], 10
	mov	r8, rsp
	mov	rcx, QWORD PTR sa[rip]
	mov	rax, QWORD PTR sb[rip]
	imul	rcx, rax
	mov	rax, QWORD PTR h[rip]
	xor	rax, rcx
	imul	rax, rdx
	mov	QWORD PTR h[rip], rax
	.p2align 4,,10
	.p2align 3
.L2:
	mov	rax, rcx
	mov	r9, rsi
	mul	r10
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r8+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L2
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR sa[rip]
	mov	BYTE PTR 23[rsp], 10
	movabs	r10, -3689348814741910323
	mov	rsi, QWORD PTR sb[rip]
	cqo
	idiv	rsi
	movabs	rdx, 1099511628211
	mov	esi, 22
	mov	rcx, rax
	xor	rax, QWORD PTR h[rip]
	imul	rax, rdx
	mov	QWORD PTR h[rip], rax
	.p2align 4,,10
	.p2align 3
.L3:
	mov	rax, rcx
	mov	r9, rsi
	mul	r10
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r8+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L3
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR sa[rip]
	mov	BYTE PTR 23[rsp], 10
	mov	esi, 22
	movabs	r10, -3689348814741910323
	mov	rdi, QWORD PTR sb[rip]
	cqo
	idiv	rdi
	mov	rax, QWORD PTR h[rip]
	mov	rcx, rdx
	xor	rax, rdx
	movabs	rdx, 1099511628211
	imul	rax, rdx
	mov	QWORD PTR h[rip], rax
	.p2align 4,,10
	.p2align 3
.L4:
	mov	rax, rcx
	mov	r9, rsi
	mul	r10
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r8+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L4
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR ua[rip]
	xor	edx, edx
	mov	rsi, QWORD PTR ub[rip]
	mov	BYTE PTR 23[rsp], 10
	movabs	r10, -3689348814741910323
	div	rsi
	movabs	rdx, 1099511628211
	mov	esi, 22
	mov	rcx, rax
	xor	rax, QWORD PTR h[rip]
	imul	rax, rdx
	mov	QWORD PTR h[rip], rax
	.p2align 4,,10
	.p2align 3
.L5:
	mov	rax, rcx
	mov	r9, rsi
	mul	r10
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r8+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L5
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR ua[rip]
	mov	rdi, QWORD PTR ub[rip]
	xor	edx, edx
	mov	BYTE PTR 23[rsp], 10
	movabs	r10, -3689348814741910323
	mov	esi, 22
	div	rdi
	mov	rax, QWORD PTR h[rip]
	mov	rcx, rdx
	xor	rax, rdx
	movabs	rdx, 1099511628211
	imul	rax, rdx
	mov	QWORD PTR h[rip], rax
	.p2align 4,,10
	.p2align 3
.L6:
	mov	rax, rcx
	mov	r9, rsi
	mul	r10
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r8+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L6
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rcx, QWORD PTR ua[rip]
	mov	BYTE PTR 23[rsp], 10
	mov	esi, 22
	movabs	rdx, 1099511628211
	mov	rax, QWORD PTR ub[rip]
	movabs	r10, -3689348814741910323
	imul	rcx, rax
	mov	rax, QWORD PTR h[rip]
	xor	rax, rcx
	imul	rax, rdx
	mov	QWORD PTR h[rip], rax
	.p2align 4,,10
	.p2align 3
.L7:
	mov	rax, rcx
	mov	r9, rsi
	mul	r10
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r8+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L7
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR ua[rip]
	mov	ecx, DWORD PTR si[rip]
	mov	BYTE PTR 23[rsp], 10
	movabs	rdx, 1099511628211
	movabs	r10, -3689348814741910323
	mov	esi, 22
	shr	rax, cl
	mov	rcx, rax
	xor	rax, QWORD PTR h[rip]
	imul	rax, rdx
	mov	QWORD PTR h[rip], rax
	.p2align 4,,10
	.p2align 3
.L8:
	mov	rax, rcx
	mov	r9, rsi
	mul	r10
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r8+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L8
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rcx, QWORD PTR sa[rip]
	mov	BYTE PTR 23[rsp], 10
	mov	esi, 22
	movabs	rdx, 1099511628211
	mov	rax, QWORD PTR h[rip]
	movabs	r10, -3689348814741910323
	sar	rcx, 7
	xor	rax, rcx
	imul	rax, rdx
	mov	QWORD PTR h[rip], rax
	.p2align 4,,10
	.p2align 3
.L9:
	mov	rax, rcx
	mov	r9, rsi
	mul	r10
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r8+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L9
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rcx, QWORD PTR ua[rip]
	mov	BYTE PTR 23[rsp], 10
	mov	esi, 22
	movabs	rdx, 1099511628211
	mov	rax, QWORD PTR h[rip]
	movabs	r10, -3689348814741910323
	sal	rcx, 13
	xor	rax, rcx
	imul	rax, rdx
	mov	QWORD PTR h[rip], rax
	.p2align 4,,10
	.p2align 3
.L10:
	mov	rax, rcx
	mov	r9, rsi
	mul	r10
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r8+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L10
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR sa[rip]
	mov	ecx, DWORD PTR ui[rip]
	mov	BYTE PTR 23[rsp], 10
	movabs	rdx, 1099511628211
	movabs	r10, -3689348814741910323
	mov	esi, 22
	and	ecx, 31
	sar	rax, cl
	mov	rcx, rax
	xor	rax, QWORD PTR h[rip]
	imul	rax, rdx
	mov	QWORD PTR h[rip], rax
	.p2align 4,,10
	.p2align 3
.L11:
	mov	rax, rcx
	mov	r9, rsi
	mul	r10
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r8+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L11
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	ecx, DWORD PTR ui[rip]
	mov	BYTE PTR 23[rsp], 10
	mov	esi, 22
	movabs	rdx, 1099511628211
	mov	rax, QWORD PTR h[rip]
	movabs	r10, -3689348814741910323
	shr	ecx, 3
	bsr	ecx, ecx
	xor	ecx, 31
	xor	rax, rcx
	imul	rax, rdx
	mov	QWORD PTR h[rip], rax
	.p2align 4,,10
	.p2align 3
.L12:
	mov	rax, rcx
	mov	r9, rsi
	mul	r10
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r8+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L12
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	r10d, DWORD PTR ui[rip]
	mov	BYTE PTR 23[rsp], 10
	mov	ecx, 22
	movabs	rdx, 1099511628211
	mov	rax, QWORD PTR h[rip]
	movabs	rdi, -3689348814741910323
	sal	r10d, 4
	rep bsf	r10d, r10d
	xor	rax, r10
	imul	rax, rdx
	mov	QWORD PTR h[rip], rax
	.p2align 4,,10
	.p2align 3
.L13:
	mov	rax, r10
	mov	r9, rcx
	mul	rdi
	mov	rax, r10
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR [r8+rcx], al
	mov	rax, r10
	sub	rcx, 1
	mov	r10, rdx
	cmp	rax, 9
	ja	.L13
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	r10d, DWORD PTR ui[rip]
	mov	BYTE PTR 23[rsp], 10
	mov	ecx, 22
	movabs	rdx, 1099511628211
	mov	rax, QWORD PTR h[rip]
	movabs	rdi, -3689348814741910323
	xor	r10d, 305419896
	popcnt	r10d, r10d
	xor	rax, r10
	imul	rax, rdx
	mov	QWORD PTR h[rip], rax
	.p2align 4,,10
	.p2align 3
.L14:
	mov	rax, r10
	mov	r9, rcx
	mul	rdi
	mov	rax, r10
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR [r8+rcx], al
	mov	rax, r10
	sub	rcx, 1
	mov	r10, rdx
	cmp	rax, 9
	ja	.L14
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR h[rip]
	mov	BYTE PTR 23[rsp], 10
	mov	ecx, 22
	movabs	rdx, 1099511628211
	mov	r10, QWORD PTR ua[rip]
	movabs	rdi, -3689348814741910323
	popcnt	r10, r10
	xor	rax, r10
	imul	rax, rdx
	mov	QWORD PTR h[rip], rax
	.p2align 4,,10
	.p2align 3
.L15:
	mov	rax, r10
	mov	r9, rcx
	mul	rdi
	mov	rax, r10
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR [r8+rcx], al
	mov	rax, r10
	sub	rcx, 1
	mov	r10, rdx
	cmp	rax, 9
	ja	.L15
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	r11, QWORD PTR ub[rip]
	mov	BYTE PTR 23[rsp], 10
	mov	ecx, 22
	movabs	rdx, 1099511628211
	mov	rax, QWORD PTR h[rip]
	movabs	r10, -3689348814741910323
	bsr	r11, r11
	xor	r11d, 63
	xor	rax, r11
	imul	rax, rdx
	mov	QWORD PTR h[rip], rax
	.p2align 4,,10
	.p2align 3
.L16:
	mov	rax, r11
	mov	rsi, r11
	mov	r9, rcx
	mul	r10
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rsi, rdi
	add	esi, 48
	mov	BYTE PTR [r8+rcx], sil
	mov	rsi, r11
	sub	rcx, 1
	mov	r11, rdx
	cmp	rsi, 9
	ja	.L16
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	r10d, DWORD PTR ui[rip]
	mov	BYTE PTR 23[rsp], 10
	mov	ecx, 22
	movabs	rdx, 1099511628211
	mov	rax, QWORD PTR h[rip]
	movabs	rdi, -3689348814741910323
	bswap	r10d
	mov	r10d, r10d
	xor	rax, r10
	imul	rax, rdx
	mov	QWORD PTR h[rip], rax
	.p2align 4,,10
	.p2align 3
.L17:
	mov	rax, r10
	mov	r9, rcx
	mul	rdi
	mov	rax, r10
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR [r8+rcx], al
	mov	rax, r10
	sub	rcx, 1
	mov	r10, rdx
	cmp	rax, 9
	ja	.L17
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR h[rip]
	mov	BYTE PTR 23[rsp], 10
	mov	ecx, 22
	movabs	rdx, 1099511628211
	mov	r11, QWORD PTR ua[rip]
	movabs	r10, -3689348814741910323
	bswap	r11
	xor	rax, r11
	imul	rax, rdx
	mov	QWORD PTR h[rip], rax
	.p2align 4,,10
	.p2align 3
.L18:
	mov	rax, r11
	mov	rsi, r11
	mov	r9, rcx
	mul	r10
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rsi, rdi
	add	esi, 48
	mov	BYTE PTR [r8+rcx], sil
	mov	rsi, r11
	sub	rcx, 1
	mov	r11, rdx
	cmp	rsi, 9
	ja	.L18
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movsd	xmm0, QWORD PTR d[rip]
	mov	BYTE PTR 23[rsp], 10
	mov	ecx, 22
	movabs	rdx, 1099511628211
	mov	rax, QWORD PTR h[rip]
	movabs	rdi, -3689348814741910323
	cvttsd2si	r10, xmm0
	xor	rax, r10
	imul	rax, rdx
	mov	QWORD PTR h[rip], rax
	.p2align 4,,10
	.p2align 3
.L19:
	mov	rax, r10
	mov	r9, rcx
	mul	rdi
	mov	rax, r10
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR [r8+rcx], al
	mov	rax, r10
	sub	rcx, 1
	mov	r10, rdx
	cmp	rax, 9
	ja	.L19
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movsd	xmm0, QWORD PTR big[rip]
	movsd	xmm1, QWORD PTR .LC0[rip]
	comisd	xmm0, xmm1
	jnb	.L20
	cvttsd2si	r10, xmm0
.L21:
	mov	rax, QWORD PTR h[rip]
	mov	BYTE PTR 23[rsp], 10
	mov	ecx, 22
	movabs	rdx, 1099511628211
	movabs	rdi, -3689348814741910323
	xor	rax, r10
	imul	rax, rdx
	mov	QWORD PTR h[rip], rax
	.p2align 4,,10
	.p2align 3
.L22:
	mov	rax, r10
	mov	r9, rcx
	mul	rdi
	mov	rax, r10
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR [r8+rcx], al
	mov	rax, r10
	sub	rcx, 1
	mov	r10, rdx
	cmp	rax, 9
	ja	.L22
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movsd	xmm0, QWORD PTR d[rip]
	mov	BYTE PTR 23[rsp], 10
	mov	ecx, 22
	movabs	rdx, 1099511628211
	xorpd	xmm0, XMMWORD PTR .LC1[rip]
	mov	rax, QWORD PTR h[rip]
	movabs	rdi, -3689348814741910323
	cvttsd2si	r10, xmm0
	mov	r10d, r10d
	xor	rax, r10
	imul	rax, rdx
	mov	QWORD PTR h[rip], rax
	.p2align 4,,10
	.p2align 3
.L23:
	mov	rax, r10
	mov	r9, rcx
	mul	rdi
	mov	rax, r10
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR [r8+rcx], al
	mov	rax, r10
	sub	rcx, 1
	mov	r10, rdx
	cmp	rax, 9
	ja	.L23
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movss	xmm0, DWORD PTR f[rip]
	mov	BYTE PTR 23[rsp], 10
	mov	ecx, 22
	movabs	rdx, 1099511628211
	mov	rax, QWORD PTR h[rip]
	movabs	rdi, -3689348814741910323
	cvttss2si	r10, xmm0
	xor	rax, r10
	imul	rax, rdx
	mov	QWORD PTR h[rip], rax
	.p2align 4,,10
	.p2align 3
.L24:
	mov	rax, r10
	mov	r9, rcx
	mul	rdi
	mov	rax, r10
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR [r8+rcx], al
	mov	rax, r10
	sub	rcx, 1
	mov	r10, rdx
	cmp	rax, 9
	ja	.L24
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movss	xmm0, DWORD PTR f[rip]
	mov	BYTE PTR 23[rsp], 10
	mov	ecx, 22
	movabs	rdx, 1099511628211
	mov	rax, QWORD PTR h[rip]
	movabs	rdi, -3689348814741910323
	cvttss2si	r10d, xmm0
	movsx	r10, r10d
	xor	rax, r10
	imul	rax, rdx
	mov	QWORD PTR h[rip], rax
	.p2align 4,,10
	.p2align 3
.L25:
	mov	rax, r10
	mov	r9, rcx
	mul	rdi
	mov	rax, r10
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR [r8+rcx], al
	mov	rax, r10
	sub	rcx, 1
	mov	r10, rdx
	cmp	rax, 9
	ja	.L25
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rdx, QWORD PTR sa[rip]
	mov	rax, QWORD PTR ua[rip]
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, rdx
	test	rax, rax
	js	.L26
	pxor	xmm1, xmm1
	cvtsi2sd	xmm1, rax
.L27:
	addsd	xmm0, xmm1
	mov	BYTE PTR 23[rsp], 10
	mov	ecx, 22
	divsd	xmm0, QWORD PTR .LC2[rip]
	cvttsd2si	r10, xmm0
	mov	rax, QWORD PTR h[rip]
	movabs	rdx, 1099511628211
	movabs	rdi, -3689348814741910323
	xor	rax, r10
	imul	rax, rdx
	mov	QWORD PTR h[rip], rax
	.p2align 4,,10
	.p2align 3
.L28:
	mov	rax, r10
	mov	r9, rcx
	mul	rdi
	mov	rax, r10
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR [r8+rcx], al
	mov	rax, r10
	sub	rcx, 1
	mov	r10, rdx
	cmp	rax, 9
	ja	.L28
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	eax, DWORD PTR ui[rip]
	mov	edx, DWORD PTR si[rip]
	pxor	xmm0, xmm0
	pxor	xmm1, xmm1
	mov	BYTE PTR 23[rsp], 10
	mov	ecx, 22
	movabs	rdi, -3689348814741910323
	cvtsi2ss	xmm0, rax
	mov	rax, QWORD PTR h[rip]
	cvtsi2ss	xmm1, edx
	movabs	rdx, 1099511628211
	addss	xmm0, xmm1
	cvttss2si	r10, xmm0
	mov	r10d, r10d
	xor	rax, r10
	imul	rax, rdx
	mov	QWORD PTR h[rip], rax
	.p2align 4,,10
	.p2align 3
.L31:
	mov	rax, r10
	mov	r9, rcx
	mul	rdi
	mov	rax, r10
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR [r8+rcx], al
	mov	rax, r10
	sub	rcx, 1
	mov	r10, rdx
	cmp	rax, 9
	ja	.L31
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR ua[rip]
	test	rax, rax
	js	.L32
	pxor	xmm0, xmm0
	cvtsi2ss	xmm0, rax
.L33:
	cvttss2si	r10, xmm0
	mov	BYTE PTR 23[rsp], 10
	mov	ecx, 22
	mov	rax, QWORD PTR h[rip]
	movabs	rdx, 1099511628211
	movabs	rdi, -3689348814741910323
	mov	r10d, r10d
	xor	rax, r10
	imul	rax, rdx
	mov	QWORD PTR h[rip], rax
	.p2align 4,,10
	.p2align 3
.L34:
	mov	rax, r10
	mov	r9, rcx
	mul	rdi
	mov	rax, r10
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR [r8+rcx], al
	mov	rax, r10
	sub	rcx, 1
	mov	r10, rdx
	cmp	rax, 9
	ja	.L34
	mov	edx, 24
	mov	edi, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rax, rdi
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movsd	xmm0, QWORD PTR d[rip]
	mov	BYTE PTR 23[rsp], 10
	lea	rsi, 22[rsp]
	movabs	r9, 1099511628211
	movsd	xmm1, QWORD PTR big[rip]
	comisd	xmm1, xmm0
	seta	al
	seta	dl
	movzx	eax, al
	xor	rax, QWORD PTR h[rip]
	imul	rax, r9
	mov	QWORD PTR h[rip], rax
	lea	eax, 48[rdx]
	mov	edx, 2
	mov	BYTE PTR 22[rsp], al
	mov	rax, rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movss	xmm0, DWORD PTR f[rip]
	movsd	xmm1, QWORD PTR d[rip]
	mov	BYTE PTR 23[rsp], 10
	cvtss2sd	xmm0, xmm0
	comisd	xmm0, xmm1
	seta	al
	seta	cl
	movzx	eax, al
	xor	rax, QWORD PTR h[rip]
	imul	rax, r9
	mov	QWORD PTR h[rip], rax
	lea	eax, 48[rcx]
	mov	BYTE PTR 22[rsp], al
	mov	rax, rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movsx	rax, DWORD PTR si[rip]
	mov	rcx, QWORD PTR sa[rip]
	mov	BYTE PTR 23[rsp], 10
	cmp	rax, rcx
	setg	al
	setg	cl
	movzx	eax, al
	xor	rax, QWORD PTR h[rip]
	imul	rax, r9
	mov	QWORD PTR h[rip], rax
	lea	eax, 48[rcx]
	mov	BYTE PTR 22[rsp], al
	mov	rax, rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR ua[rip]
	mov	rcx, QWORD PTR sa[rip]
	mov	BYTE PTR 23[rsp], 10
	cmp	rcx, rax
	setb	al
	setb	cl
	movzx	eax, al
	xor	rax, QWORD PTR h[rip]
	imul	rax, r9
	mov	QWORD PTR h[rip], rax
	lea	eax, 48[rcx]
	mov	BYTE PTR 22[rsp], al
	mov	rax, rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	BYTE PTR 23[rsp], 10
	mov	ecx, 22
	mov	rsi, QWORD PTR h[rip]
	movabs	r10, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L35:
	mov	rax, rsi
	mov	r9, rcx
	mul	r10
	mov	rax, rsi
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r8+rcx], al
	mov	rax, rsi
	sub	rcx, 1
	mov	rsi, rdx
	cmp	rax, 9
	ja	.L35
	movsx	rdx, r9d
	mov	eax, 1
	lea	rsi, [r8+rdx]
	mov	edx, 24
	mov	rdi, rax
	sub	edx, r9d
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR 24[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L65
	xor	eax, eax
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L20:
	.cfi_restore_state
	subsd	xmm0, xmm1
	cvttsd2si	r10, xmm0
	btc	r10, 63
	jmp	.L21
.L26:
	mov	rdx, rax
	and	eax, 1
	pxor	xmm1, xmm1
	shr	rdx
	or	rdx, rax
	cvtsi2sd	xmm1, rdx
	addsd	xmm1, xmm1
	jmp	.L27
.L32:
	mov	rdx, rax
	and	eax, 1
	pxor	xmm0, xmm0
	shr	rdx
	or	rdx, rax
	cvtsi2ss	xmm0, rdx
	addss	xmm0, xmm0
	jmp	.L33
.L65:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.data
	.align 8
	.type	h, @object
	.size	h, 8
h:
	.quad	1469598103934665603
	.align 4
	.type	f, @object
	.size	f, 4
f:
	.long	1206984805
	.align 8
	.type	big, @object
	.size	big, 8
big:
	.long	1620131072
	.long	1138841828
	.align 8
	.type	d, @object
	.size	d, 8
d:
	.long	771751936
	.long	-1037994407
	.align 4
	.type	ui, @object
	.size	ui, 4
ui:
	.long	-2147483647
	.align 4
	.type	si, @object
	.size	si, 4
si:
	.long	-77
	.align 8
	.type	ub, @object
	.size	ub, 8
ub:
	.quad	74565
	.align 8
	.type	ua, @object
	.size	ua, 8
ua:
	.quad	-81985529216486896
	.align 8
	.type	sb, @object
	.size	sb, 8
sb:
	.quad	98765
	.align 8
	.type	sa, @object
	.size	sa, 8
sa:
	.quad	-1234567890123
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	0
	.long	1138753536
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC1:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.section	.rodata.cst8
	.align 8
.LC2:
	.long	0
	.long	1093567616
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
