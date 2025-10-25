# exit: 3
	.file	"vector.c"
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
	jne	.L8
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L8:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2:
	.size	print_num, .-print_num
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
	lea	rdi, k[rip]
	push	QWORD PTR -8[r10]
	mov	rsi, rdi
	lea	r8, 64[rdi]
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
	sub	rsp, 64
	.cfi_escape 0x10,0x3,0x2,0x76,0x50
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -56[rbp], rax
	xor	eax, eax
	mov	ecx, DWORD PTR seed[rip]
	.p2align 4,,10
	.p2align 3
.L10:
	imul	ecx, ecx, 1103515245
	add	rsi, 4
	add	ecx, 12345
	mov	edx, ecx
	shr	edx, 16
	movsx	rax, edx
	imul	rax, rax, 680390859
	shr	rax, 36
	imul	eax, eax, 101
	sub	edx, eax
	sub	edx, 50
	mov	DWORD PTR -4[rsi], edx
	cmp	r8, rsi
	jne	.L10
	lea	rdx, a[rip]
	lea	rcx, b[rip]
	xor	eax, eax
	vbroadcastss	ymm1, DWORD PTR .LC2[rip]
	vcvtdq2ps	ymm0, YMMWORD PTR k[rip]
	lea	r9, 32[rdx]
	lea	r8, f[rip]
	vdivps	ymm0, ymm0, ymm1
	lea	rsi, 32[rcx]
	vmovaps	YMMWORD PTR f[rip], ymm0
	vcvtdq2ps	ymm0, YMMWORD PTR k[rip+32]
	vdivps	ymm0, ymm0, ymm1
	vmovaps	YMMWORD PTR f[rip+32], ymm0
.L11:
	vmovdqa	ymm6, YMMWORD PTR [rdi+rax]
	vmovaps	ymm7, YMMWORD PTR [r8+rax]
	vcvtdq2pd	ymm0, XMMWORD PTR [rdi+rax]
	vmovapd	YMMWORD PTR [rdx+rax*2], ymm0
	vextracti128	xmm0, ymm6, 0x1
	vcvtdq2pd	ymm0, xmm0
	vmovapd	YMMWORD PTR [r9+rax*2], ymm0
	vcvtps2pd	ymm0, XMMWORD PTR [r8+rax]
	vmovapd	YMMWORD PTR [rcx+rax*2], ymm0
	vextractf128	xmm0, ymm7, 0x1
	vcvtps2pd	ymm0, xmm0
	vmovapd	YMMWORD PTR [rsi+rax*2], ymm0
	add	rax, 32
	cmp	rax, 64
	jne	.L11
	xor	eax, eax
	vmovsd	xmm3, QWORD PTR .LC4[rip]
	vmovsd	xmm2, QWORD PTR .LC3[rip]
	lea	rsi, c[rip]
	lea	r8, g[rip]
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L37:
	vmulsd	xmm1, xmm0, xmm2
.L14:
	vaddsd	xmm0, xmm0, xmm1
	vmovsd	QWORD PTR [rsi+rax*8], xmm1
	vcvtsd2ss	xmm0, xmm0, xmm0
	vmovss	DWORD PTR [r8+rax*4], xmm0
	add	rax, 1
	cmp	rax, 16
	je	.L36
.L15:
	vmovsd	xmm0, QWORD PTR [rdx+rax*8]
	vmovsd	xmm1, QWORD PTR [rcx+rax*8]
	vcomisd	xmm1, xmm0
	ja	.L37
	vdivsd	xmm1, xmm1, xmm3
	jmp	.L14
	.p2align 4,,10
	.p2align 3
.L36:
	movabs	rdi, -3750763034362895579
	vxorps	xmm1, xmm1, xmm1
	xor	eax, eax
	movabs	rcx, 1099511628211
	.p2align 4,,10
	.p2align 3
.L16:
	xor	rdi, QWORD PTR [rsi+rax*8]
	vcvtss2sd	xmm0, xmm1, DWORD PTR [r8+rax*4]
	vmovq	rdx, xmm0
	add	rax, 1
	imul	rdi, rcx
	xor	rdi, rdx
	imul	rdi, rcx
	cmp	rax, 16
	jne	.L16
	vzeroupper
	call	print_num
	lea	rax, modes.0[rip]
	mov	QWORD PTR -104[rbp], rax
.L20:
	mov	rax, QWORD PTR -104[rbp]
	mov	ebx, DWORD PTR [rax]
	mov	edi, ebx
	call	fesetround@PLT
	test	eax, eax
	jne	.L24
	call	fegetround@PLT
	cmp	ebx, eax
	jne	.L24
	lea	rax, b[rip]
	xor	r15d, r15d
	movabs	r14, 1099511628211
	mov	QWORD PTR -96[rbp], rax
	lea	r12, 128[rax]
	mov	r13, rax
	.p2align 4,,10
	.p2align 3
.L18:
	vmovsd	xmm1, QWORD PTR 0[r13]
	vmulsd	xmm0, xmm1, QWORD PTR .LC5[rip]
	add	r13, 8
	vroundsd	xmm4, xmm1, xmm1, 4
	vmovq	rbx, xmm4
	vmovsd	QWORD PTR -88[rbp], xmm1
	xor	rbx, r15
	imul	rbx, r14
	call	lrint@PLT
	vmovsd	xmm1, QWORD PTR -88[rbp]
	vdivsd	xmm0, xmm1, QWORD PTR .LC6[rip]
	vaddsd	xmm0, xmm0, QWORD PTR .LC3[rip]
	vdivsd	xmm1, xmm1, QWORD PTR .LC4[rip]
	vcvtsd2ss	xmm1, xmm1, xmm1
	vcvtss2sd	xmm1, xmm1, xmm1
	vmovq	rsi, xmm0
	xor	rbx, rsi
	imul	rbx, r14
	xor	rbx, rax
	vmovq	rax, xmm1
	imul	rbx, r14
	xor	rbx, rax
	imul	rbx, r14
	mov	r15, rbx
	cmp	r13, r12
	jne	.L18
	mov	BYTE PTR -57[rbp], 10
	mov	ecx, 22
	lea	rsi, -80[rbp]
	movabs	r8, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L19:
	mov	rax, r15
	mul	r8
	mov	rax, r15
	shr	rdx, 3
	lea	r9, [rdx+rdx*4]
	add	r9, r9
	sub	rax, r9
	mov	r9, rcx
	add	eax, 48
	mov	BYTE PTR [rsi+rcx], al
	mov	rax, r15
	sub	rcx, 1
	mov	r15, rdx
	cmp	rax, 9
	ja	.L19
	movsx	rdx, r9d
	mov	eax, 1
	add	rsi, rdx
	mov	edx, 24
	mov	rdi, rax
	sub	edx, r9d
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	add	QWORD PTR -104[rbp], 4
	mov	rax, QWORD PTR -104[rbp]
	lea	rdi, modes.0[rip+16]
	cmp	rdi, rax
	jne	.L20
	xor	edi, edi
	call	fesetround@PLT
	vxorpd	xmm2, xmm2, xmm2
	.p2align 4,,10
	.p2align 3
.L21:
	mov	rax, QWORD PTR -96[rbp]
	vmovsd	xmm5, QWORD PTR [rax]
	add	rax, 8
	mov	QWORD PTR -96[rbp], rax
	vroundsd	xmm0, xmm5, xmm5, 9
	vroundsd	xmm3, xmm5, xmm5, 10
	vaddsd	xmm0, xmm0, xmm3
	vroundsd	xmm1, xmm5, xmm5, 11
	vmovsd	QWORD PTR -88[rbp], xmm5
	vaddsd	xmm0, xmm0, xmm1
	vaddsd	xmm2, xmm2, xmm0
	cmp	rax, r12
	jne	.L21
	vmovq	rdi, xmm2
	call	print_num
	mov	eax, 3
.L9:
	mov	rdx, QWORD PTR -56[rbp]
	sub	rdx, QWORD PTR fs:40
	jne	.L38
	add	rsp, 64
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
.L24:
	.cfi_restore_state
	mov	eax, 1
	jmp	.L9
.L38:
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
.LC2:
	.long	1077936128
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC3:
	.long	-1717986918
	.long	1069128089
	.align 8
.LC4:
	.long	0
	.long	1075576832
	.align 8
.LC5:
	.long	0
	.long	1073217536
	.align 8
.LC6:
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
