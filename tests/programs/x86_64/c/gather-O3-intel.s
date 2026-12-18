# exit: 0
	.file	"gather.c"
	.intel_syntax noprefix
	.text
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB6436:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	vpcmpeqd	ymm3, ymm3, ymm3
	mov	esi, 22
	lea	rdx, table[rip]
	vmovdqa	ymm7, ymm3
	vmovdqa	ymm4, ymm3
	movabs	r9, -3689348814741910323
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	r13
	push	r12
	push	rbx
	and	rsp, -32
	sub	rsp, 96
	.cfi_offset 13, -24
	.cfi_offset 12, -32
	.cfi_offset 3, -40
	vmovdqa	ymm0, YMMWORD PTR .LC0[rip]
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 88[rsp], rax
	xor	eax, eax
	mov	eax, 50
	lea	r8, 64[rsp]
	vmovd	xmm2, eax
	lea	rax, weights[rip]
	vpbroadcastd	ymm2, xmm2
	vpgatherdd	ymm5, DWORD PTR [rdx+ymm0*4], ymm7
	vpcmpgtd	ymm2, ymm5, ymm2
	vmovdqa	ymm6, ymm2
	vpgatherdd	ymm4, DWORD PTR [rdx+ymm0*4], ymm6
	vxorpd	xmm0, xmm0, xmm0
	vmovdqa	ymm6, YMMWORD PTR .LC2[rip]
	vcmppd	ymm0, ymm0, ymm0, 0
	vgatherqpd	ymm1, QWORD PTR [rax+ymm6*8], ymm0
	vpmaskmovd	YMMWORD PTR [rsp], ymm3, ymm5
	vmovdqa	ymm7, YMMWORD PTR [rsp]
	mov	BYTE PTR 87[rsp], 10
	vextracti128	xmm0, ymm7, 0x1
	vpmovsxdq	ymm3, xmm7
	vpmovsxdq	ymm0, xmm0
	vpaddq	ymm0, ymm0, ymm3
	vextracti128	xmm3, ymm0, 0x1
	vpaddq	xmm0, xmm3, xmm0
	vpsrldq	xmm3, xmm0, 8
	vpaddq	xmm0, xmm0, xmm3
	vmovq	rcx, xmm0
	.p2align 4,,10
	.p2align 3
.L2:
	mov	rax, rcx
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r8+rsi], al
	mov	rax, rcx
	mov	rcx, rdx
	mov	rdx, rsi
	sub	rsi, 1
	cmp	rax, 9
	ja	.L2
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	vpxor	xmm0, xmm0, xmm0
	mov	r10, rsp
	lea	rbx, 32[rsp]
	movabs	r9, -3689348814741910323
	vpmaskmovd	YMMWORD PTR [rsp], ymm2, ymm0
	mov	r12, r10
	vpcmpeqd	ymm0, ymm0, ymm0
	mov	r13d, 24
	vpmaskmovd	ymm0, ymm0, YMMWORD PTR [rsp]
	vmovdqa	YMMWORD PTR [rsp], ymm0
	.p2align 4,,10
	.p2align 3
.L4:
	mov	BYTE PTR 87[rsp], 10
	mov	esi, DWORD PTR [r12]
	mov	ecx, 22
	.p2align 4,,10
	.p2align 3
.L3:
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
	ja	.L3
	mov	edx, r13d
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
	add	r12, 4
	cmp	rbx, r12
	jne	.L4
	vmovdqa	YMMWORD PTR [rsp], ymm4
	mov	edi, 1
	movabs	r9, -3689348814741910323
	mov	r12d, 24
	.p2align 4,,10
	.p2align 3
.L6:
	mov	BYTE PTR 87[rsp], 10
	mov	esi, DWORD PTR [r10]
	mov	ecx, 22
	.p2align 4,,10
	.p2align 3
.L5:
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
	ja	.L5
	mov	edx, r12d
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
	cmp	rbx, r10
	jne	.L6
	vunpckhpd	xmm2, xmm1, xmm1
	vaddsd	xmm0, xmm1, xmm2
	vextractf128	xmm1, ymm1, 0x1
	vaddsd	xmm0, xmm0, xmm1
	vunpckhpd	xmm1, xmm1, xmm1
	vaddsd	xmm0, xmm0, xmm1
	vmulsd	xmm0, xmm0, QWORD PTR .LC3[rip]
	vmovsd	xmm1, QWORD PTR .LC4[rip]
	vcomisd	xmm0, xmm1
	jnb	.L7
	vcvttsd2si	rcx, xmm0
.L8:
	mov	BYTE PTR 87[rsp], 10
	mov	esi, 22
	movabs	r9, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L9:
	mov	rax, rcx
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r8+rsi], al
	mov	rax, rcx
	mov	rcx, rdx
	mov	rdx, rsi
	sub	rsi, 1
	cmp	rax, 9
	ja	.L9
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	vpxor	xmm0, xmm0, xmm0
	mov	eax, 7
	lea	rdi, 48[rsp]
	xor	edx, edx
	vmovdqa	XMMWORD PTR 48[rsp], xmm0
	vmovd	xmm0, eax
	vmovdqa	xmm1, XMMWORD PTR .LC6[rip]
	mov	ecx, 22
	movabs	r9, -3689348814741910323
	vpbroadcastb	xmm0, xmm0
	vmaskmovdqu	xmm0, xmm1
	cmp	BYTE PTR 48[rsp], 7
	mov	BYTE PTR 87[rsp], 10
	sete	dl
	xor	eax, eax
	cmp	BYTE PTR 49[rsp], 7
	sete	al
	lea	rdx, [rax+rdx*2]
	xor	eax, eax
	cmp	BYTE PTR 50[rsp], 7
	sete	al
	lea	rdx, [rax+rdx*2]
	xor	eax, eax
	cmp	BYTE PTR 51[rsp], 7
	sete	al
	lea	rdx, [rax+rdx*2]
	xor	eax, eax
	cmp	BYTE PTR 52[rsp], 7
	sete	al
	lea	rdx, [rax+rdx*2]
	xor	eax, eax
	cmp	BYTE PTR 53[rsp], 7
	sete	al
	lea	rdx, [rax+rdx*2]
	xor	eax, eax
	cmp	BYTE PTR 54[rsp], 7
	sete	al
	lea	rdx, [rax+rdx*2]
	xor	eax, eax
	cmp	BYTE PTR 55[rsp], 7
	sete	al
	lea	rdx, [rax+rdx*2]
	xor	eax, eax
	cmp	BYTE PTR 56[rsp], 7
	sete	al
	lea	rdx, [rax+rdx*2]
	xor	eax, eax
	cmp	BYTE PTR 57[rsp], 7
	sete	al
	lea	rdx, [rax+rdx*2]
	xor	eax, eax
	cmp	BYTE PTR 58[rsp], 7
	sete	al
	lea	rdx, [rax+rdx*2]
	xor	eax, eax
	cmp	BYTE PTR 59[rsp], 7
	sete	al
	lea	rdx, [rax+rdx*2]
	xor	eax, eax
	cmp	BYTE PTR 60[rsp], 7
	sete	al
	lea	rdx, [rax+rdx*2]
	xor	eax, eax
	cmp	BYTE PTR 61[rsp], 7
	sete	al
	lea	rdx, [rax+rdx*2]
	xor	eax, eax
	cmp	BYTE PTR 62[rsp], 7
	sete	al
	lea	rdx, [rax+rdx*2]
	xor	eax, eax
	cmp	BYTE PTR 63[rsp], 7
	sete	al
	lea	rsi, [rax+rdx*2]
	.p2align 4,,10
	.p2align 3
.L10:
	mov	rax, rsi
	mul	r9
	mov	rax, rsi
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r8+rcx], al
	mov	rax, rsi
	mov	rsi, rdx
	mov	rdx, rcx
	sub	rcx, 1
	cmp	rax, 9
	ja	.L10
	movsx	rcx, edx
	mov	eax, 1
	lea	rsi, [r8+rcx]
	mov	ecx, 24
	mov	rdi, rax
	sub	ecx, edx
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR 88[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L21
	xor	eax, eax
	vzeroupper
	lea	rsp, -24[rbp]
	pop	rbx
	pop	r12
	pop	r13
	pop	rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
.L7:
	.cfi_restore_state
	vsubsd	xmm0, xmm0, xmm1
	vcvttsd2si	rcx, xmm0
	btc	rcx, 63
	jmp	.L8
.L21:
	vzeroupper
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE6436:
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
