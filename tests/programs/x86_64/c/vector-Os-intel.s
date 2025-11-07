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
	mov	ecx, 22
	mov	r9d, 10
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	xor	eax, eax
	mov	BYTE PTR 23[rsp], 10
.L2:
	mov	rax, rdi
	xor	edx, edx
	mov	r8, rcx
	mov	rsi, rsp
	div	r9
	add	edx, 48
	mov	BYTE PTR [rsp+rcx], dl
	mov	rdx, rdi
	dec	rcx
	mov	rdi, rax
	cmp	rdx, 9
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
	je	.L3
	call	__stack_chk_fail@PLT
.L3:
	add	rsp, 40
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE2:
	.size	print_num, .-print_num
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB5:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	lea	rcx, k[rip]
	mov	r8d, 101
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	lea	r9, 64[rcx]
	mov	rdi, rcx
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
	sub	rsp, 40
	.cfi_def_cfa_offset 96
	mov	esi, DWORD PTR seed[rip]
.L8:
	imul	esi, esi, 1103515245
	add	rcx, 4
	add	esi, 12345
	mov	eax, esi
	shr	eax, 16
	cdq
	idiv	r8d
	sub	edx, 50
	mov	DWORD PTR -4[rcx], edx
	cmp	r9, rcx
	jne	.L8
	vmovss	xmm1, DWORD PTR .LC1[rip]
	xor	eax, eax
	lea	rcx, f[rip]
.L9:
	vcvtsi2ss	xmm0, xmm0, DWORD PTR [rdi+rax]
	vdivss	xmm0, xmm0, xmm1
	vmovss	DWORD PTR [rcx+rax], xmm0
	add	rax, 4
	cmp	rax, 64
	jne	.L9
	xor	eax, eax
	lea	rdx, a[rip]
	lea	r8, b[rip]
.L10:
	vcvtsi2sd	xmm0, xmm0, DWORD PTR [rdi+rax]
	vmovsd	QWORD PTR [rdx+rax*2], xmm0
	vcvtss2sd	xmm0, xmm0, DWORD PTR [rcx+rax]
	vmovsd	QWORD PTR [r8+rax*2], xmm0
	add	rax, 4
	cmp	rax, 64
	jne	.L10
	xor	eax, eax
	vmovsd	xmm2, QWORD PTR .LC3[rip]
	vmovsd	xmm3, QWORD PTR .LC2[rip]
	lea	rsi, c[rip]
	lea	rcx, g[rip]
.L14:
	vmovsd	xmm0, QWORD PTR [rdx+rax*8]
	vmovsd	xmm1, QWORD PTR [r8+rax*8]
	vcomisd	xmm1, xmm0
	jbe	.L31
	vmulsd	xmm1, xmm0, xmm3
	jmp	.L13
.L31:
	vdivsd	xmm1, xmm1, xmm2
.L13:
	vaddsd	xmm0, xmm0, xmm1
	vmovsd	QWORD PTR [rsi+rax*8], xmm1
	vcvtsd2ss	xmm0, xmm0, xmm0
	vmovss	DWORD PTR [rcx+rax*4], xmm0
	inc	rax
	cmp	rax, 16
	jne	.L14
	movabs	rdi, -3750763034362895579
	xor	eax, eax
	movabs	rdx, 1099511628211
.L15:
	xor	rdi, QWORD PTR [rsi+rax*8]
	vcvtss2sd	xmm4, xmm4, DWORD PTR [rcx+rax*4]
	vmovq	r8, xmm4
	inc	rax
	imul	rdi, rdx
	xor	rdi, r8
	imul	rdi, rdx
	cmp	rax, 16
	jne	.L15
	lea	r12, modes.0[rip]
	lea	r13, b[rip+128]
	call	print_num
	lea	r14, 16[r12]
.L18:
	mov	ebx, DWORD PTR [r12]
	mov	edi, ebx
	call	fesetround@PLT
	test	eax, eax
	jne	.L21
	call	fegetround@PLT
	cmp	ebx, eax
	jne	.L21
	lea	rbp, b[rip]
	xor	ebx, ebx
	mov	r15, rbp
.L17:
	vmovsd	xmm1, QWORD PTR [r15]
	vmulsd	xmm0, xmm1, QWORD PTR .LC4[rip]
	add	r15, 8
	vroundsd	xmm5, xmm1, xmm1, 4
	vmovsd	QWORD PTR 16[rsp], xmm1
	vmovsd	QWORD PTR 8[rsp], xmm5
	call	lrint@PLT
	vmovsd	xmm1, QWORD PTR 16[rsp]
	vdivsd	xmm0, xmm1, QWORD PTR .LC5[rip]
	vaddsd	xmm6, xmm0, QWORD PTR .LC2[rip]
	mov	rsi, rax
	mov	rax, QWORD PTR 8[rsp]
	vdivsd	xmm1, xmm1, QWORD PTR .LC3[rip]
	vcvtsd2ss	xmm1, xmm1, xmm1
	vcvtss2sd	xmm1, xmm1, xmm1
	vmovq	rdx, xmm1
	xor	rbx, rax
	vmovq	rcx, xmm6
	movabs	rax, 1099511628211
	imul	rbx, rax
	xor	rbx, rcx
	imul	rbx, rax
	xor	rbx, rsi
	imul	rbx, rax
	xor	rbx, rdx
	imul	rbx, rax
	cmp	r13, r15
	jne	.L17
	mov	rdi, rbx
	add	r12, 4
	call	print_num
	cmp	r14, r12
	jne	.L18
	xor	edi, edi
	call	fesetround@PLT
	vxorpd	xmm1, xmm1, xmm1
.L19:
	mov	rbx, QWORD PTR 0[rbp]
	vmovsd	QWORD PTR 24[rsp], xmm1
	add	rbp, 8
	vmovq	xmm0, rbx
	call	floor@PLT
	vmovsd	QWORD PTR 8[rsp], xmm0
	vmovq	xmm0, rbx
	call	ceil@PLT
	vmovsd	QWORD PTR 16[rsp], xmm0
	vmovq	xmm0, rbx
	call	trunc@PLT
	vmovsd	xmm7, QWORD PTR 8[rsp]
	vmovsd	xmm1, QWORD PTR 24[rsp]
	vmovsd	xmm2, xmm0, xmm0
	vaddsd	xmm0, xmm7, QWORD PTR 16[rsp]
	vaddsd	xmm0, xmm0, xmm2
	vaddsd	xmm1, xmm1, xmm0
	cmp	r13, rbp
	jne	.L19
	vmovq	rdi, xmm1
	call	print_num
	mov	eax, 3
	jmp	.L7
.L21:
	mov	eax, 1
.L7:
	add	rsp, 40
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
