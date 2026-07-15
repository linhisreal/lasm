	.file	"heap.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.type	print_num, @function
print_num:
.LFB2:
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
	sub	rdi, 1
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
	jne	.L7
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L7:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2:
	.size	print_num, .-print_num
	.p2align 4
	.type	sys6.constprop.0, @function
sys6.constprop.0:
.LFB13:
	.cfi_startproc
	mov	rax, rdi
	mov	r10, r8
	mov	rdi, rsi
	mov	r8, r9
	mov	rsi, rdx
	xor	r9d, r9d
	mov	rdx, rcx
#APP
# 18 "heap.c" 1
	syscall
# 0 "" 2
#NO_APP
	ret
	.cfi_endproc
.LFE13:
	.size	sys6.constprop.0, .-sys6.constprop.0
	.p2align 4
	.type	map, @function
map:
.LFB4:
	.cfi_startproc
	mov	r8, rdx
	mov	r9, -1
	mov	rdx, rsi
	mov	ecx, 3
	mov	rsi, rdi
	mov	edi, 9
	jmp	sys6.constprop.0
	.cfi_endproc
.LFE4:
	.size	map, .-map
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
	mov	edx, 34
	mov	esi, 12288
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
	sub	rsp, 120
	.cfi_def_cfa_offset 176
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 104[rsp], rax
	xor	eax, eax
	call	map
	mov	rdi, rax
	mov	rbx, rax
	mov	QWORD PTR [rsp], rax
	and	edi, 4095
	lea	r14, 12288[rbx]
	call	print_num
	mov	rdx, rbx
	xor	eax, eax
.L11:
	mov	ecx, eax
	add	rdx, 1
	sal	ecx, 5
	sub	ecx, eax
	movzx	eax, BYTE PTR -1[rdx]
	add	eax, ecx
	cmp	rdx, r14
	jne	.L11
	mov	edi, eax
	call	print_num
	movdqa	xmm3, XMMWORD PTR .LC0[rip]
	movdqa	xmm4, XMMWORD PTR .LC10[rip]
	mov	rax, rbx
.L12:
	movdqa	xmm1, XMMWORD PTR .LC2[rip]
	movdqa	xmm2, xmm3
	movdqa	xmm5, XMMWORD PTR .LC4[rip]
	add	rax, 16
	movdqa	xmm0, xmm2
	paddq	xmm3, XMMWORD PTR .LC1[rip]
	paddq	xmm1, xmm2
	paddq	xmm5, xmm2
	shufps	xmm0, xmm1, 136
	movdqa	xmm1, XMMWORD PTR .LC3[rip]
	paddq	xmm1, xmm2
	shufps	xmm1, xmm5, 136
	movdqa	xmm5, xmm0
	punpcklwd	xmm0, xmm1
	punpckhwd	xmm5, xmm1
	movdqa	xmm1, xmm0
	punpckhwd	xmm1, xmm5
	punpcklwd	xmm0, xmm5
	movdqa	xmm5, XMMWORD PTR .LC6[rip]
	punpcklwd	xmm0, xmm1
	movdqa	xmm1, XMMWORD PTR .LC5[rip]
	pand	xmm0, XMMWORD PTR .LC9[rip]
	paddq	xmm5, xmm2
	paddq	xmm1, xmm2
	shufps	xmm1, xmm5, 136
	movdqa	xmm5, XMMWORD PTR .LC7[rip]
	paddq	xmm5, xmm2
	paddq	xmm2, XMMWORD PTR .LC8[rip]
	shufps	xmm5, xmm2, 136
	movdqa	xmm2, xmm1
	punpcklwd	xmm1, xmm5
	punpckhwd	xmm2, xmm5
	movdqa	xmm5, xmm1
	punpckhwd	xmm5, xmm2
	punpcklwd	xmm1, xmm2
	punpcklwd	xmm1, xmm5
	pand	xmm1, XMMWORD PTR .LC9[rip]
	packuswb	xmm0, xmm1
	movdqa	xmm1, xmm0
	paddb	xmm1, xmm0
	paddb	xmm1, xmm1
	paddb	xmm1, xmm1
	psubb	xmm1, xmm0
	movdqa	xmm0, xmm1
	paddb	xmm0, xmm4
	movups	XMMWORD PTR -16[rax], xmm0
	cmp	rax, r14
	jne	.L12
	lea	rbp, 4096[rbx]
	mov	eax, 11
	mov	esi, 1
	xor	edx, edx
	mov	rdi, rbp
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rdi, rax
	call	print_num
	mov	edx, 50
	mov	esi, 4096
	mov	rdi, rbp
	call	map
	sub	rax, rbx
	mov	rdi, rax
	call	print_num
	mov	rdx, rbx
	xor	eax, eax
.L13:
	mov	ecx, eax
	add	rdx, 1
	sal	ecx, 5
	sub	ecx, eax
	movzx	eax, BYTE PTR -1[rdx]
	add	eax, ecx
	cmp	rdx, r14
	jne	.L13
	mov	edi, eax
	lea	r15, 1[rbx]
	mov	r13d, 4096
	xor	r12d, r12d
	call	print_num
	mov	edx, 1048610
	mov	esi, 4096
	mov	rdi, rbp
	call	map
	mov	ebp, 11
	neg	rax
	mov	rdi, rax
	call	print_num
	mov	edx, 50
	mov	esi, 4096
	mov	rdi, r15
	call	map
	neg	rax
	mov	rdi, rax
	call	print_num
	xor	esi, esi
	mov	edx, 34
	xor	edi, edi
	call	map
	neg	rax
	mov	rdi, rax
	call	print_num
	mov	edx, 32
	mov	esi, 4096
	xor	edi, edi
	call	map
	neg	rax
	mov	rdi, rax
	call	print_num
	mov	edx, 2
	mov	esi, 4096
	xor	edi, edi
	call	map
	neg	rax
	mov	rdi, rax
	call	print_num
	mov	rax, rbp
	mov	rdi, r15
	mov	rsi, r13
	mov	rdx, r12
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	neg	rax
	mov	rdi, rax
	call	print_num
	mov	rax, rbp
	mov	rdi, rbx
	mov	rsi, r12
	mov	rdx, r12
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	neg	rax
	mov	ebp, 10
	mov	rdi, rax
	call	print_num
	mov	edx, 1
	mov	rax, rbp
	mov	rdi, rbx
	mov	rsi, r13
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rdi, rax
	call	print_num
	mov	edx, 3
	mov	rax, rbp
	mov	rdi, rbx
	mov	rsi, r13
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	r13d, 12
	mov	rdi, rax
	call	print_num
	mov	rax, r13
	mov	rdi, r12
	mov	rsi, r12
	mov	rdx, r12
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rbx, rax
	mov	rdi, rax
	and	edi, 4095
	lea	rbp, 10000[rbx]
	call	print_num
	mov	rax, r13
	mov	rdi, rbp
	mov	rsi, r12
	mov	rdx, r12
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	sub	rax, rbx
	mov	rdi, rax
	call	print_num
	mov	rdx, rbx
	xor	eax, eax
.L14:
	mov	ecx, eax
	add	rdx, 1
	sal	ecx, 5
	sub	ecx, eax
	movzx	eax, BYTE PTR -1[rdx]
	add	eax, ecx
	cmp	rdx, rbp
	jne	.L14
	mov	edi, eax
	call	print_num
	movdqa	xmm3, XMMWORD PTR .LC0[rip]
	movdqa	xmm4, XMMWORD PTR .LC11[rip]
	mov	rax, rbx
.L15:
	movdqa	xmm1, XMMWORD PTR .LC2[rip]
	movdqa	xmm2, xmm3
	movdqa	xmm5, XMMWORD PTR .LC4[rip]
	add	rax, 16
	movdqa	xmm0, xmm2
	paddq	xmm3, XMMWORD PTR .LC1[rip]
	paddq	xmm1, xmm2
	paddq	xmm5, xmm2
	shufps	xmm0, xmm1, 136
	movdqa	xmm1, XMMWORD PTR .LC3[rip]
	paddq	xmm1, xmm2
	shufps	xmm1, xmm5, 136
	movdqa	xmm5, xmm0
	punpcklwd	xmm0, xmm1
	punpckhwd	xmm5, xmm1
	movdqa	xmm1, xmm0
	punpckhwd	xmm1, xmm5
	punpcklwd	xmm0, xmm5
	movdqa	xmm5, XMMWORD PTR .LC6[rip]
	punpcklwd	xmm0, xmm1
	movdqa	xmm1, XMMWORD PTR .LC5[rip]
	pand	xmm0, XMMWORD PTR .LC9[rip]
	paddq	xmm5, xmm2
	paddq	xmm1, xmm2
	shufps	xmm1, xmm5, 136
	movdqa	xmm5, XMMWORD PTR .LC7[rip]
	paddq	xmm5, xmm2
	paddq	xmm2, XMMWORD PTR .LC8[rip]
	shufps	xmm5, xmm2, 136
	movdqa	xmm2, xmm1
	punpcklwd	xmm1, xmm5
	punpckhwd	xmm2, xmm5
	movdqa	xmm5, xmm1
	punpckhwd	xmm5, xmm2
	punpcklwd	xmm1, xmm2
	punpcklwd	xmm1, xmm5
	pand	xmm1, XMMWORD PTR .LC9[rip]
	packuswb	xmm0, xmm1
	movdqa	xmm1, xmm0
	paddb	xmm1, xmm0
	paddb	xmm1, xmm1
	paddb	xmm1, xmm1
	psubb	xmm1, xmm0
	movdqa	xmm0, xmm1
	paddb	xmm0, xmm4
	movups	XMMWORD PTR -16[rax], xmm0
	cmp	rax, rbp
	jne	.L15
	mov	rdx, rbx
	xor	eax, eax
.L16:
	mov	ecx, eax
	add	rdx, 1
	sal	ecx, 5
	sub	ecx, eax
	movzx	eax, BYTE PTR -1[rdx]
	add	eax, ecx
	cmp	rdx, rbp
	jne	.L16
	mov	edi, eax
	xor	r15d, r15d
	mov	r13d, 12
	call	print_num
	mov	rax, r13
	mov	rsi, r15
	mov	rdx, r15
	lea	r12, 5000[rbx]
	mov	rdi, r12
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	sub	rax, rbx
	lea	rbp, 20000[rbx]
	mov	rdi, rax
	call	print_num
	mov	rax, r13
	mov	rdi, rbp
	mov	rsi, r15
	mov	rdx, r15
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	sub	rax, rbx
	mov	rdi, rax
	call	print_num
	mov	rdx, rbx
	xor	eax, eax
.L17:
	mov	ecx, eax
	add	rdx, 1
	sal	ecx, 5
	sub	ecx, eax
	movzx	eax, BYTE PTR -1[rdx]
	add	eax, ecx
	cmp	r12, rdx
	jne	.L17
	mov	edi, eax
	call	print_num
	lea	rdx, 8192[rbx]
	xor	eax, eax
.L18:
	mov	ecx, eax
	add	rdx, 1
	sal	ecx, 5
	sub	ecx, eax
	movzx	eax, BYTE PTR -1[rdx]
	add	eax, ecx
	cmp	rbp, rdx
	jne	.L18
	mov	edi, eax
	xor	r12d, r12d
	mov	ebp, 12
	call	print_num
	mov	edi, 4096
	mov	rax, rbp
	mov	rsi, r12
	mov	rdx, r12
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	sub	rax, rbx
	mov	rdi, rax
	call	print_num
	mov	rax, rbp
	mov	rdi, rbx
	mov	rsi, r12
	mov	rdx, r12
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	sub	rax, rbx
	xor	r13d, r13d
	xor	ebx, ebx
	xor	ebp, ebp
	mov	rdi, rax
	lea	r15, unused[rip]
	call	print_num
	mov	QWORD PTR 8[rsp], r14
	pxor	xmm0, xmm0
	xor	ecx, ecx
	movaps	XMMWORD PTR 16[rsp], xmm0
	xor	r10d, r10d
	xor	edx, edx
	movaps	XMMWORD PTR 32[rsp], xmm0
	movaps	XMMWORD PTR 48[rsp], xmm0
	movaps	XMMWORD PTR 64[rsp], xmm0
	.p2align 4,,10
	.p2align 3
.L28:
	mov	eax, r10d
	mov	r8d, r10d
	mov	r12d, ebx
	mov	rsi, QWORD PTR unused[rip]
	imul	rax, rax, 274877907
	and	r12d, 7
	shr	rax, 37
	imul	eax, eax, 500
	sub	r8d, eax
	add	r8d, 40
	movsx	r8, r8d
	test	rcx, rcx
	je	.L19
	lea	rax, -16[rcx]
	mov	QWORD PTR -16[rcx], rsi
	lea	r9, 15[r8]
	mov	QWORD PTR unused[rip], rax
	and	r9, -16
.L20:
	mov	rcx, r15
	jmp	.L24
	.p2align 4,,10
	.p2align 3
.L22:
	mov	rcx, rax
	mov	rax, QWORD PTR [rax]
	test	rax, rax
	je	.L21
.L24:
	cmp	QWORD PTR 8[rax], r9
	jl	.L22
	mov	rsi, QWORD PTR [rax]
	mov	QWORD PTR [rcx], rsi
	lea	rcx, 16[rax]
.L23:
	mov	QWORD PTR 16[rsp+r12*8], rcx
	mov	esi, ebp
	xor	eax, eax
	.p2align 4,,10
	.p2align 3
.L25:
	mov	BYTE PTR [rcx+rax], sil
	add	rax, 1
	add	esi, 7
	cmp	r8, rax
	jg	.L25
	xor	esi, esi
	xor	eax, eax
	.p2align 4,,10
	.p2align 3
.L26:
	mov	edi, eax
	sal	edi, 5
	sub	edi, eax
	movzx	eax, BYTE PTR [rcx+rsi]
	add	rsi, 1
	add	eax, edi
	cmp	r8, rsi
	jg	.L26
	add	ebp, 1
	add	r13d, eax
	add	ebx, 5
	add	r10d, 37
	cmp	ebp, 400
	je	.L27
	mov	eax, ebx
	and	eax, 7
	mov	rcx, QWORD PTR 16[rsp+rax*8]
	jmp	.L28
	.p2align 4,,10
	.p2align 3
.L21:
	mov	eax, 12
	mov	rdi, rdx
	mov	rsi, rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	r14, rax
	lea	rdi, 16[r9+rax]
	mov	eax, 12
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xor	ecx, ecx
	cmp	rdi, rax
	jne	.L23
	mov	QWORD PTR 8[r14], r9
	lea	rcx, 16[r14]
	jmp	.L23
	.p2align 4,,10
	.p2align 3
.L19:
	lea	r9, 15[r8]
	and	r9, -16
	test	rsi, rsi
	je	.L21
	mov	rax, rsi
	jmp	.L20
.L27:
	mov	edi, r13d
	mov	r14, QWORD PTR 8[rsp]
	mov	ebp, -68
	xor	ebx, ebx
	call	print_num
	lea	r12, 80[rsp]
	movabs	r15, -3689348814741910323
	mov	r13d, 1
	.p2align 4,,10
	.p2align 3
.L35:
	mov	r8d, 33
	mov	edx, 100000
	xor	esi, esi
	mov	edi, 9
	mov	r9, -1
	mov	ecx, 3
	call	sys6.constprop.0
	mov	rdi, rax
	mov	rsi, rax
	lea	r8, 100[rax]
	mov	rdx, rax
	xor	eax, eax
	.p2align 4,,10
	.p2align 3
.L29:
	mov	ecx, eax
	add	rdx, 1
	sal	ecx, 5
	sub	ecx, eax
	movzx	eax, BYTE PTR -1[rdx]
	add	eax, ecx
	cmp	r8, rdx
	jne	.L29
	lea	rcx, 99000[rdi]
	lea	r8, 100000[rdi]
	xor	edx, edx
	mov	r9, rcx
	.p2align 4,,10
	.p2align 3
.L30:
	mov	r10d, edx
	add	r9, 1
	sal	r10d, 5
	sub	r10d, edx
	movzx	edx, BYTE PTR -1[r9]
	add	edx, r10d
	cmp	r9, r8
	jne	.L30
	add	eax, ebx
	lea	r9d, 68[rbp]
	mov	r10, rdi
	add	eax, edx
	mov	edx, r9d
	.p2align 4,,10
	.p2align 3
.L31:
	mov	BYTE PTR [r10], dl
	add	edx, 7
	add	r10, 1
	cmp	bpl, dl
	jne	.L31
	.p2align 4,,10
	.p2align 3
.L32:
	mov	BYTE PTR [rcx], r9b
	add	rcx, 1
	add	r9d, 7
	cmp	rcx, r8
	jne	.L32
	xor	ebx, ebx
	.p2align 4,,10
	.p2align 3
.L33:
	mov	edx, ebx
	add	rsi, 1
	sal	edx, 5
	sub	edx, ebx
	movzx	ebx, BYTE PTR -1[rsi]
	add	ebx, edx
	cmp	r8, rsi
	jne	.L33
	add	ebx, eax
	mov	esi, 100000
	xor	edx, edx
	mov	eax, 11
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	BYTE PTR 103[rsp], 10
	mov	rcx, rax
	mov	esi, 22
	.p2align 4,,10
	.p2align 3
.L34:
	mov	rax, rcx
	mul	r15
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	mov	rdi, rsi
	add	eax, 48
	mov	BYTE PTR [r12+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L34
	mov	edx, 24
	movsx	rsi, edi
	mov	rax, r13
	sub	edx, edi
	add	rsi, r12
	mov	rdi, r13
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	add	ebp, 1
	cmp	bpl, -28
	jne	.L35
	mov	edi, ebx
	call	print_num
	mov	edx, 34
	mov	esi, 8192
	xor	edi, edi
	call	map
	movdqa	xmm3, XMMWORD PTR .LC0[rip]
	movdqa	xmm4, XMMWORD PTR .LC12[rip]
	mov	rsi, rax
	lea	rcx, 8192[rax]
	mov	rdx, rax
.L36:
	movdqa	xmm1, XMMWORD PTR .LC2[rip]
	movdqa	xmm2, xmm3
	movdqa	xmm5, XMMWORD PTR .LC4[rip]
	add	rdx, 16
	movdqa	xmm0, xmm2
	paddq	xmm3, XMMWORD PTR .LC1[rip]
	paddq	xmm1, xmm2
	paddq	xmm5, xmm2
	shufps	xmm0, xmm1, 136
	movdqa	xmm1, XMMWORD PTR .LC3[rip]
	paddq	xmm1, xmm2
	shufps	xmm1, xmm5, 136
	movdqa	xmm5, xmm0
	punpcklwd	xmm0, xmm1
	punpckhwd	xmm5, xmm1
	movdqa	xmm1, xmm0
	punpckhwd	xmm1, xmm5
	punpcklwd	xmm0, xmm5
	movdqa	xmm5, XMMWORD PTR .LC6[rip]
	punpcklwd	xmm0, xmm1
	movdqa	xmm1, XMMWORD PTR .LC5[rip]
	pand	xmm0, XMMWORD PTR .LC9[rip]
	paddq	xmm5, xmm2
	paddq	xmm1, xmm2
	shufps	xmm1, xmm5, 136
	movdqa	xmm5, XMMWORD PTR .LC7[rip]
	paddq	xmm5, xmm2
	paddq	xmm2, XMMWORD PTR .LC8[rip]
	shufps	xmm5, xmm2, 136
	movdqa	xmm2, xmm1
	punpcklwd	xmm1, xmm5
	punpckhwd	xmm2, xmm5
	movdqa	xmm5, xmm1
	punpckhwd	xmm5, xmm2
	punpcklwd	xmm1, xmm2
	punpcklwd	xmm1, xmm5
	pand	xmm1, XMMWORD PTR .LC9[rip]
	packuswb	xmm0, xmm1
	movdqa	xmm1, xmm0
	paddb	xmm1, xmm0
	paddb	xmm1, xmm1
	paddb	xmm1, xmm1
	psubb	xmm1, xmm0
	movdqa	xmm0, xmm1
	paddb	xmm0, xmm4
	movups	XMMWORD PTR -16[rdx], xmm0
	cmp	rcx, rdx
	jne	.L36
	xor	r12d, r12d
.L37:
	mov	edx, r12d
	add	rax, 1
	sal	edx, 5
	sub	edx, r12d
	movzx	r12d, BYTE PTR -1[rax]
	add	r12d, edx
	cmp	rcx, rax
	jne	.L37
	mov	edx, 8192
	xor	r9d, r9d
	mov	r8d, 1
	mov	ecx, 81920
	mov	edi, 25
	call	sys6.constprop.0
	mov	rbp, rax
	mov	rbx, rax
	lea	r13, 8192[rax]
	mov	rdx, rax
	xor	eax, eax
.L38:
	mov	ecx, eax
	add	rdx, 1
	sal	ecx, 5
	sub	ecx, eax
	movzx	eax, BYTE PTR -1[rdx]
	add	eax, ecx
	cmp	r13, rdx
	jne	.L38
	xor	edi, edi
	cmp	eax, r12d
	sete	dil
	call	print_num
	lea	rcx, 81920[rbp]
	xor	eax, eax
.L39:
	mov	edx, eax
	add	r13, 1
	sal	edx, 5
	sub	edx, eax
	movzx	eax, BYTE PTR -1[r13]
	add	eax, edx
	cmp	rcx, r13
	jne	.L39
	mov	edi, eax
	call	print_num
	mov	rsi, rbp
	xor	r9d, r9d
	xor	r8d, r8d
	mov	ecx, 4096
	mov	edx, 81920
	mov	edi, 25
	call	sys6.constprop.0
	sub	rax, rbp
	add	rbp, 4096
	mov	rdi, rax
	call	print_num
	xor	eax, eax
.L40:
	mov	edx, eax
	add	rbx, 1
	sal	edx, 5
	sub	edx, eax
	movzx	eax, BYTE PTR -1[rbx]
	add	eax, edx
	cmp	rbx, rbp
	jne	.L40
	mov	edi, eax
	call	print_num
	mov	rdx, QWORD PTR [rsp]
	xor	eax, eax
.L41:
	mov	ecx, eax
	add	rdx, 1
	sal	ecx, 5
	sub	ecx, eax
	movzx	eax, BYTE PTR -1[rdx]
	add	eax, ecx
	cmp	rdx, r14
	jne	.L41
	mov	edi, eax
	call	print_num
	mov	rax, QWORD PTR 104[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L72
	add	rsp, 120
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
.L72:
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
	.align 16
.LC12:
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
