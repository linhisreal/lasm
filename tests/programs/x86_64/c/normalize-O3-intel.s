# exit: 0
	.file	"normalize.c"
	.intel_syntax noprefix
	.text
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB542:
	.cfi_startproc
	endbr64
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	xor	r10d, r10d
	mov	edi, 1
	movabs	r9, -3689348814741910323
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	mov	ebx, 24
	sub	rsp, 88
	.cfi_def_cfa_offset 128
	movaps	xmm0, XMMWORD PTR .LC0[rip]
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 72[rsp], rax
	xor	eax, eax
	lea	r13, 16[rsp]
	lea	r8, 48[rsp]
	mov	r12, rsp
	rsqrtps	xmm2, xmm0
	lea	rbp, 32[rsp]
	mulps	xmm0, xmm2
	movaps	XMMWORD PTR 16[rsp], xmm2
	movaps	xmm1, xmm0
	movss	xmm0, DWORD PTR .LC2[rip]
	mulps	xmm1, xmm2
	shufps	xmm0, xmm0, 0
	subps	xmm0, xmm1
	movss	xmm1, DWORD PTR .LC4[rip]
	shufps	xmm1, xmm1, 0
	mulps	xmm1, xmm2
	mulps	xmm0, xmm1
	mulps	xmm0, XMMWORD PTR .LC5[rip]
	movaps	XMMWORD PTR [rsp], xmm0
	movaps	xmm0, XMMWORD PTR .LC6[rip]
	rcpps	xmm2, xmm0
	mulps	xmm0, xmm2
	movaps	xmm1, xmm2
	addps	xmm1, xmm2
	mulps	xmm0, xmm2
	subps	xmm1, xmm0
	movss	xmm0, DWORD PTR .LC8[rip]
	shufps	xmm0, xmm0, 0
	mulps	xmm0, xmm1
	movss	xmm1, DWORD PTR .LC9[rip]
	movaps	XMMWORD PTR 32[rsp], xmm0
.L5:
	mov	BYTE PTR 71[rsp], 10
	mov	esi, DWORD PTR 0[r13+r10]
	mov	ecx, 22
	.p2align 4,,10
	.p2align 3
.L2:
	mov	rax, rsi
	mul	r9
	mov	rax, rsi
	shr	rdx, 3
	lea	r11, [rdx+rdx*4]
	add	r11, r11
	sub	rax, r11
	mov	r11, rcx
	add	eax, 48
	mov	BYTE PTR [r8+rcx], al
	mov	rax, rsi
	sub	rcx, 1
	mov	rsi, rdx
	cmp	rax, 9
	ja	.L2
	mov	edx, ebx
	movsx	rsi, r11d
	mov	rax, rdi
	sub	edx, r11d
	add	rsi, r8
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movss	xmm0, DWORD PTR [r12+r10]
	mov	BYTE PTR 71[rsp], 10
	mov	esi, 22
	mulss	xmm0, xmm1
	cvttss2si	rcx, xmm0
	mov	ecx, ecx
	.p2align 4,,10
	.p2align 3
.L3:
	mov	rax, rcx
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	r11, [rdx+rdx*4]
	add	r11, r11
	sub	rax, r11
	mov	r11, rsi
	add	eax, 48
	mov	BYTE PTR [r8+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L3
	mov	edx, ebx
	movsx	rsi, r11d
	mov	rax, rdi
	sub	edx, r11d
	add	rsi, r8
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	BYTE PTR 71[rsp], 10
	mov	esi, DWORD PTR 0[rbp+r10]
	mov	ecx, 22
	.p2align 4,,10
	.p2align 3
.L4:
	mov	rax, rsi
	mul	r9
	mov	rax, rsi
	shr	rdx, 3
	lea	r11, [rdx+rdx*4]
	add	r11, r11
	sub	rax, r11
	mov	r11, rcx
	add	eax, 48
	mov	BYTE PTR [r8+rcx], al
	mov	rax, rsi
	sub	rcx, 1
	mov	rsi, rdx
	cmp	rax, 9
	ja	.L4
	mov	edx, ebx
	movsx	rsi, r11d
	mov	rax, rdi
	sub	edx, r11d
	add	rsi, r8
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	add	r10, 4
	cmp	r10, 16
	jne	.L5
	mov	rax, QWORD PTR 72[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L13
	add	rsp, 88
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	xor	eax, eax
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
.L13:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE542:
	.size	main, .-main
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.long	1103626240
	.long	1077936128
	.long	1110048768
	.long	1124205568
	.set	.LC2,.LC0+4
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC4:
	.long	1056964608
	.section	.rodata.cst16
	.align 16
.LC5:
	.long	1082130432
	.long	1065353216
	.long	1086324736
	.long	1091567616
	.align 16
.LC6:
	.long	1077936128
	.long	1088421888
	.long	1048576000
	.long	1232348160
	.section	.rodata.cst4
	.align 4
.LC8:
	.long	1120403456
	.set	.LC9,.LC6+12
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
