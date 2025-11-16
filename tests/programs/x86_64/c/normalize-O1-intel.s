# exit: 0
	.file	"normalize.c"
	.intel_syntax noprefix
	.text
	.globl	main
	.type	main, @function
main:
.LFB542:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	sub	rsp, 88
	.cfi_def_cfa_offset 112
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 72[rsp], rax
	xor	eax, eax
	movaps	xmm0, XMMWORD PTR .LC0[rip]
	rsqrtps	xmm2, xmm0
	mulps	xmm0, xmm2
	movaps	xmm1, xmm0
	mulps	xmm1, xmm2
	movss	xmm0, DWORD PTR .LC2[rip]
	shufps	xmm0, xmm0, 0
	subps	xmm0, xmm1
	movss	xmm1, DWORD PTR .LC4[rip]
	shufps	xmm1, xmm1, 0
	mulps	xmm1, xmm2
	mulps	xmm0, xmm1
	mulps	xmm0, XMMWORD PTR .LC5[rip]
	movaps	XMMWORD PTR [rsp], xmm0
	movaps	XMMWORD PTR 16[rsp], xmm2
	movaps	xmm0, XMMWORD PTR .LC6[rip]
	rcpps	xmm2, xmm0
	movaps	xmm1, xmm2
	addps	xmm1, xmm2
	mulps	xmm0, xmm2
	mulps	xmm0, xmm2
	subps	xmm1, xmm0
	movss	xmm0, DWORD PTR .LC8[rip]
	shufps	xmm0, xmm0, 0
	mulps	xmm0, xmm1
	movaps	XMMWORD PTR 32[rsp], xmm0
	mov	r9d, 0
	lea	rbp, 16[rsp]
	movabs	r8, -3689348814741910323
	mov	edi, 1
	mov	r10d, 24
	movss	xmm1, DWORD PTR .LC9[rip]
	lea	rbx, 32[rsp]
.L5:
	mov	esi, DWORD PTR [r9+rbp]
	mov	BYTE PTR 71[rsp], 10
	mov	ecx, 22
.L2:
	mov	rax, rsi
	mul	r8
	shr	rdx, 3
	lea	r11, [rdx+rdx*4]
	add	r11, r11
	mov	rax, rsi
	sub	rax, r11
	add	eax, 48
	mov	BYTE PTR 48[rsp+rcx], al
	mov	rax, rsi
	mov	rsi, rdx
	mov	r11, rcx
	sub	rcx, 1
	cmp	rax, 9
	ja	.L2
	movsx	rax, r11d
	lea	rsi, 48[rsp+rax]
	mov	edx, r10d
	sub	edx, r11d
	movsx	rdx, edx
	mov	rax, rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movaps	xmm0, xmm1
	mulss	xmm0, DWORD PTR [rsp+r9]
	cvttss2si	rcx, xmm0
	mov	ecx, ecx
	mov	BYTE PTR 71[rsp], 10
	mov	esi, 22
.L3:
	mov	rax, rcx
	mul	r8
	shr	rdx, 3
	lea	r11, [rdx+rdx*4]
	add	r11, r11
	mov	rax, rcx
	sub	rax, r11
	add	eax, 48
	mov	BYTE PTR 48[rsp+rsi], al
	mov	rax, rcx
	mov	rcx, rdx
	mov	r11, rsi
	sub	rsi, 1
	cmp	rax, 9
	ja	.L3
	movsx	rax, r11d
	lea	rsi, 48[rsp+rax]
	mov	edx, r10d
	sub	edx, r11d
	movsx	rdx, edx
	mov	rax, rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	esi, DWORD PTR [r9+rbx]
	mov	BYTE PTR 71[rsp], 10
	mov	ecx, 22
.L4:
	mov	rax, rsi
	mul	r8
	shr	rdx, 3
	lea	r11, [rdx+rdx*4]
	add	r11, r11
	mov	rax, rsi
	sub	rax, r11
	add	eax, 48
	mov	BYTE PTR 48[rsp+rcx], al
	mov	rax, rsi
	mov	rsi, rdx
	mov	r11, rcx
	sub	rcx, 1
	cmp	rax, 9
	ja	.L4
	movsx	rax, r11d
	lea	rsi, 48[rsp+rax]
	mov	edx, r10d
	sub	edx, r11d
	movsx	rdx, edx
	mov	rax, rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	add	r9, 4
	cmp	r9, 16
	jne	.L5
	mov	rax, QWORD PTR 72[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L12
	mov	eax, 0
	add	rsp, 88
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
.L12:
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
