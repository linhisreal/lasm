# exit: 3
	.file	"vector.c"
	.intel_syntax noprefix
	.text
	.type	print_num, @function
print_num:
.LFB2:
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
	sub	rcx, 1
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
.LFE2:
	.size	print_num, .-print_num
	.globl	main
	.type	main, @function
main:
.LFB5:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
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
	sub	rsp, 56
	.cfi_def_cfa_offset 112
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 40[rsp], rax
	xor	eax, eax
	mov	ecx, DWORD PTR seed[rip]
	lea	rsi, k[rip]
	lea	rdi, 64[rsi]
.L8:
	imul	ecx, ecx, 1103515245
	add	ecx, 12345
	mov	edx, ecx
	shr	edx, 16
	movsx	rax, edx
	imul	rax, rax, 680390859
	sar	rax, 36
	imul	eax, eax, 101
	sub	edx, eax
	sub	edx, 50
	mov	DWORD PTR [rsi], edx
	add	rsi, 4
	cmp	rsi, rdi
	jne	.L8
	vxorps	xmm2, xmm2, xmm2
	mov	eax, 0
	lea	rcx, f[rip]
	lea	rdx, k[rip]
	vmovss	xmm1, DWORD PTR .LC1[rip]
.L9:
	vcvtsi2ss	xmm0, xmm2, DWORD PTR [rdx+rax]
	vdivss	xmm0, xmm0, xmm1
	vmovss	DWORD PTR [rcx+rax], xmm0
	add	rax, 4
	cmp	rax, 64
	jne	.L9
	mov	eax, 0
	lea	rdi, a[rip]
	lea	rsi, k[rip]
	lea	rcx, b[rip]
	lea	rdx, f[rip]
.L10:
	vcvtsi2sd	xmm0, xmm2, DWORD PTR [rsi+rax]
	vmovsd	QWORD PTR [rdi+rax*2], xmm0
	vcvtss2sd	xmm0, xmm2, DWORD PTR [rdx+rax]
	vmovsd	QWORD PTR [rcx+rax*2], xmm0
	add	rax, 4
	cmp	rax, 64
	jne	.L10
	mov	eax, 0
	lea	rdi, a[rip]
	lea	rsi, b[rip]
	vmovsd	xmm4, QWORD PTR .LC3[rip]
	vmovsd	xmm3, QWORD PTR .LC2[rip]
	lea	rcx, c[rip]
	lea	rdx, g[rip]
	jmp	.L14
.L34:
	vdivsd	xmm1, xmm1, xmm4
.L13:
	vmovsd	QWORD PTR [rcx+rax*8], xmm1
	vaddsd	xmm0, xmm0, xmm1
	vcvtsd2ss	xmm0, xmm0, xmm0
	vmovss	DWORD PTR [rdx+rax*4], xmm0
	add	rax, 1
	cmp	rax, 16
	je	.L36
.L14:
	vmovsd	xmm0, QWORD PTR [rdi+rax*8]
	vmovsd	xmm1, QWORD PTR [rsi+rax*8]
	vcomisd	xmm1, xmm0
	jbe	.L34
	vmulsd	xmm1, xmm0, xmm3
	jmp	.L13
.L36:
	mov	eax, 0
	movabs	rdi, -3750763034362895579
	lea	r8, c[rip]
	movabs	rcx, 1099511628211
	lea	rsi, g[rip]
.L15:
	xor	rdi, QWORD PTR [r8+rax*8]
	imul	rdi, rcx
	vcvtss2sd	xmm0, xmm2, DWORD PTR [rsi+rax*4]
	vmovq	rdx, xmm0
	xor	rdi, rdx
	imul	rdi, rcx
	add	rax, 1
	cmp	rax, 16
	jne	.L15
	call	print_num
	lea	r15, modes.0[rip]
.L19:
	mov	ebx, DWORD PTR [r15]
	mov	edi, ebx
	call	fesetround@PLT
	test	eax, eax
	jne	.L22
	call	fegetround@PLT
	cmp	ebx, eax
	jne	.L23
	lea	r14, b[rip]
	lea	r13, 128[r14]
	mov	r12, r14
	mov	ebp, 0
.L17:
	vmovsd	xmm5, QWORD PTR [r12]
	vroundsd	xmm6, xmm5, xmm5, 4
	vmovq	rbx, xmm6
	vmovsd	QWORD PTR 8[rsp], xmm5
	vmulsd	xmm0, xmm5, QWORD PTR .LC4[rip]
	call	lrint@PLT
	vmovsd	xmm5, QWORD PTR 8[rsp]
	vdivsd	xmm0, xmm5, QWORD PTR .LC5[rip]
	vaddsd	xmm0, xmm0, QWORD PTR .LC2[rip]
	xor	rbx, rbp
	movabs	rbp, 1099511628211
	imul	rbx, rbp
	vmovq	rsi, xmm0
	xor	rbx, rsi
	imul	rbx, rbp
	xor	rbx, rax
	imul	rbx, rbp
	vdivsd	xmm0, xmm5, QWORD PTR .LC3[rip]
	vcvtsd2ss	xmm0, xmm0, xmm0
	vcvtss2sd	xmm0, xmm0, xmm0
	vmovq	rax, xmm0
	xor	rbx, rax
	imul	rbp, rbx
	add	r12, 8
	cmp	r13, r12
	jne	.L17
	mov	BYTE PTR 39[rsp], 10
	mov	ecx, 22
	movabs	rdi, -3689348814741910323
.L18:
	mov	rax, rbp
	mul	rdi
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	mov	rax, rbp
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR 16[rsp+rcx], al
	mov	rax, rbp
	mov	rbp, rdx
	mov	r8, rcx
	sub	rcx, 1
	cmp	rax, 9
	ja	.L18
	mov	eax, 1
	movsx	rdx, r8d
	lea	rsi, 16[rsp+rdx]
	mov	edx, 24
	sub	edx, r8d
	movsx	rdx, edx
	mov	rdi, rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	add	r15, 4
	lea	rax, modes.0[rip+16]
	cmp	r15, rax
	jne	.L19
	mov	edi, 0
	call	fesetround@PLT
	vxorpd	xmm2, xmm2, xmm2
.L20:
	vroundsd	xmm0, xmm0, QWORD PTR [r14], 9
	vroundsd	xmm3, xmm3, QWORD PTR [r14], 10
	vroundsd	xmm1, xmm1, QWORD PTR [r14], 11
	vaddsd	xmm0, xmm0, xmm3
	vaddsd	xmm0, xmm0, xmm1
	vaddsd	xmm2, xmm2, xmm0
	add	r14, 8
	cmp	r14, r13
	jne	.L20
	vmovq	rdi, xmm2
	call	print_num
	mov	eax, 3
.L7:
	mov	rdx, QWORD PTR 40[rsp]
	sub	rdx, QWORD PTR fs:40
	jne	.L37
	add	rsp, 56
	.cfi_remember_state
	.cfi_def_cfa_offset 56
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
.L22:
	.cfi_restore_state
	mov	eax, 1
	jmp	.L7
.L23:
	mov	eax, 1
	jmp	.L7
.L37:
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
.LC1:
	.long	1077936128
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC2:
	.long	-1717986918
	.long	1069128089
	.align 8
.LC3:
	.long	0
	.long	1075576832
	.align 8
.LC4:
	.long	0
	.long	1073217536
	.align 8
.LC5:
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
