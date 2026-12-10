# exit: 0
	.file	"gather.c"
	.intel_syntax noprefix
	.text
	.type	print_num, @function
print_num:
.LFB6430:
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
.LFE6430:
	.size	print_num, .-print_num
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB6431:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	vpcmpeqd	ymm0, ymm0, ymm0
	lea	rdx, table[rip]
	xor	edi, edi
	vmovdqa	ymm6, ymm0
	vmovdqa	ymm5, ymm0
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	r12
	push	rbx
	and	rsp, -32
	sub	rsp, 160
	.cfi_offset 12, -24
	.cfi_offset 3, -32
	vmovdqa	ymm2, YMMWORD PTR .LC0[rip]
	vmovdqa	ymm4, YMMWORD PTR .LC2[rip]
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 152[rsp], rax
	xor	eax, eax
	mov	eax, 50
	lea	r12, 104[rsp]
	vmovd	xmm1, eax
	lea	rax, weights[rip]
	vpbroadcastd	ymm1, xmm1
	vpgatherdd	ymm3, DWORD PTR [rdx+ymm2*4], ymm6
	vpcmpgtd	ymm1, ymm3, ymm1
	vmovdqa	ymm7, ymm1
	vpgatherdd	ymm5, DWORD PTR [rdx+ymm2*4], ymm7
	vxorpd	xmm2, xmm2, xmm2
	vcmppd	ymm2, ymm2, ymm2, 0
	vmovdqa	YMMWORD PTR 32[rsp], ymm5
	vgatherqpd	ymm6, QWORD PTR [rax+ymm4*8], ymm2
	xor	eax, eax
	vpmaskmovd	YMMWORD PTR 104[rsp], ymm0, ymm3
	vmovapd	YMMWORD PTR 64[rsp], ymm6
.L8:
	movsx	rdx, DWORD PTR [r12+rax*4]
	inc	rax
	add	rdi, rdx
	cmp	rax, 8
	jne	.L8
	vmovdqa	YMMWORD PTR [rsp], ymm1
	xor	ebx, ebx
	call	print_num
	vmovdqa	ymm1, YMMWORD PTR [rsp]
	vpxor	xmm2, xmm2, xmm2
	vpcmpeqd	ymm0, ymm0, ymm0
	vpmaskmovd	YMMWORD PTR 104[rsp], ymm1, ymm2
	vpmaskmovd	ymm0, ymm0, YMMWORD PTR 104[rsp]
	vmovdqu	YMMWORD PTR 104[rsp], ymm0
.L9:
	mov	edi, DWORD PTR [r12+rbx*4]
	inc	rbx
	call	print_num
	cmp	rbx, 8
	jne	.L9
	vmovdqa	ymm4, YMMWORD PTR 32[rsp]
	xor	ebx, ebx
	vmovdqu	YMMWORD PTR 104[rsp], ymm4
.L10:
	mov	edi, DWORD PTR [r12+rbx*4]
	inc	rbx
	call	print_num
	cmp	rbx, 8
	jne	.L10
	vmovapd	xmm1, XMMWORD PTR 64[rsp]
	vmovapd	ymm3, YMMWORD PTR 64[rsp]
	vmovsd	xmm0, xmm1, xmm1
	vunpckhpd	xmm1, xmm1, xmm1
	vaddsd	xmm0, xmm0, xmm1
	vextractf128	xmm1, ymm3, 0x1
	vaddsd	xmm0, xmm0, xmm1
	vunpckhpd	xmm1, xmm1, xmm1
	vaddsd	xmm0, xmm0, xmm1
	vmulsd	xmm0, xmm0, QWORD PTR .LC3[rip]
	vmovsd	xmm1, QWORD PTR .LC4[rip]
	vcomisd	xmm0, xmm1
	jnb	.L11
	vcvttsd2si	rdi, xmm0
	jmp	.L12
.L11:
	vsubsd	xmm0, xmm0, xmm1
	vcvttsd2si	rdi, xmm0
	btc	rdi, 63
.L12:
	call	print_num
	vpxor	xmm0, xmm0, xmm0
	mov	al, 7
	xor	edx, edx
	vmovdqa	xmm1, XMMWORD PTR .LC6[rip]
	lea	rdi, 136[rsp]
	vmovdqu	XMMWORD PTR 136[rsp], xmm0
	vmovd	xmm0, eax
	vpbroadcastb	xmm0, xmm0
	xor	eax, eax
	vmaskmovdqu	xmm0, xmm1
.L13:
	add	rax, rax
	xor	ecx, ecx
	cmp	BYTE PTR [rdi+rdx], 7
	sete	cl
	inc	rdx
	add	rax, rcx
	cmp	rdx, 16
	jne	.L13
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR 152[rsp]
	sub	rax, QWORD PTR fs:40
	je	.L14
	call	__stack_chk_fail@PLT
.L14:
	lea	rsp, -16[rbp]
	xor	eax, eax
	pop	rbx
	pop	r12
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6431:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	weights, @object
	.size	weights, 64
weights:
	.long	0
	.long	1071644672
	.long	0
	.long	1072955392
	.long	0
	.long	1073741824
	.long	0
	.long	1072168960
	.long	0
	.long	1073217536
	.long	0
	.long	1074266112
	.long	0
	.long	1070596096
	.long	0
	.long	1072693248
	.align 32
	.type	table, @object
	.size	table, 128
table:
	.long	3
	.long	141
	.long	59
	.long	26
	.long	53
	.long	58
	.long	97
	.long	93
	.long	23
	.long	84
	.long	62
	.long	64
	.long	33
	.long	83
	.long	27
	.long	95
	.long	2
	.long	88
	.long	41
	.long	97
	.long	16
	.long	93
	.long	99
	.long	37
	.long	51
	.long	5
	.long	82
	.long	9
	.long	74
	.long	94
	.long	45
	.long	92
	.section	.rodata.cst32,"aM",@progbits,32
	.align 32
.LC0:
	.long	31
	.long	0
	.long	7
	.long	12
	.long	3
	.long	28
	.long	19
	.long	5
	.align 32
.LC2:
	.quad	6
	.quad	1
	.quad	5
	.quad	3
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC3:
	.long	0
	.long	1079574528
	.align 8
.LC4:
	.long	0
	.long	1138753536
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC6:
	.byte	-1
	.byte	0
	.byte	-1
	.byte	0
	.byte	0
	.byte	0
	.byte	-1
	.byte	-1
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	-1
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
