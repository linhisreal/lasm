# exit: 0
	.file	"gather.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.type	print_num, @function
print_num:
.LFB6435:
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
.LFE6435:
	.size	print_num, .-print_num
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
	lea	rdx, table[rip]
	vmovdqa	ymm7, ymm3
	vmovdqa	ymm5, ymm3
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	r12
	.cfi_offset 12, -24
	mov	r12d, 24
	push	rbx
	and	rsp, -32
	sub	rsp, 160
	.cfi_offset 3, -32
	vmovdqa	ymm0, YMMWORD PTR .LC0[rip]
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 152[rsp], rax
	xor	eax, eax
	mov	eax, 50
	lea	rbx, 96[rsp]
	vmovd	xmm4, eax
	lea	rax, weights[rip]
	vpbroadcastd	ymm4, xmm4
	vpgatherdd	ymm1, DWORD PTR [rdx+ymm0*4], ymm7
	vpcmpgtd	ymm4, ymm1, ymm4
	vmovdqa	ymm6, ymm4
	vmovdqa	YMMWORD PTR [rsp], ymm4
	vpgatherdd	ymm5, DWORD PTR [rdx+ymm0*4], ymm6
	vxorpd	xmm0, xmm0, xmm0
	vmovdqa	ymm6, YMMWORD PTR .LC2[rip]
	vcmppd	ymm0, ymm0, ymm0, 0
	vmovdqa	YMMWORD PTR 32[rsp], ymm5
	vgatherqpd	ymm2, QWORD PTR [rax+ymm6*8], ymm0
	vpmaskmovd	YMMWORD PTR 96[rsp], ymm3, ymm1
	vmovdqa	ymm7, YMMWORD PTR 96[rsp]
	vmovapd	YMMWORD PTR 64[rsp], ymm2
	vextracti128	xmm1, ymm7, 0x1
	vpmovsxdq	ymm0, xmm7
	vpmovsxdq	ymm1, xmm1
	vpaddq	ymm1, ymm1, ymm0
	vextracti128	xmm0, ymm1, 0x1
	vpaddq	xmm0, xmm0, xmm1
	vpsrldq	xmm1, xmm0, 8
	vpaddq	xmm0, xmm0, xmm1
	vmovq	rdi, xmm0
	vzeroupper
	call	print_num
	mov	r8, rbx
	vpxor	xmm0, xmm0, xmm0
	vpcmpeqd	ymm3, ymm3, ymm3
	vmovdqa	ymm4, YMMWORD PTR [rsp]
	mov	r10, r8
	mov	edi, 1
	vmovdqa	ymm5, YMMWORD PTR 32[rsp]
	vmovapd	ymm2, YMMWORD PTR 64[rsp]
	lea	rbx, 128[rsp]
	movabs	r9, -3689348814741910323
	vpmaskmovd	YMMWORD PTR 96[rsp], ymm4, ymm0
	vpmaskmovd	ymm3, ymm3, YMMWORD PTR 96[rsp]
	vmovdqa	YMMWORD PTR 96[rsp], ymm3
	.p2align 4,,10
	.p2align 3
.L11:
	mov	BYTE PTR 151[rsp], 10
	mov	esi, DWORD PTR [r10]
	mov	ecx, 22
	.p2align 4,,10
	.p2align 3
.L10:
	mov	rax, rsi
	mul	r9
	mov	rax, rsi
	shr	rdx, 3
	lea	r11, [rdx+rdx*4]
	add	r11, r11
	sub	rax, r11
	mov	r11, rcx
	add	eax, 48
	mov	BYTE PTR [rbx+rcx], al
	mov	rax, rsi
	sub	rcx, 1
	mov	rsi, rdx
	cmp	rax, 9
	ja	.L10
	mov	edx, r12d
	movsx	rsi, r11d
	mov	rax, rdi
	sub	edx, r11d
	add	rsi, rbx
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	add	r10, 4
	cmp	rbx, r10
	jne	.L11
	vmovdqa	YMMWORD PTR 96[rsp], ymm5
	mov	edi, 1
	movabs	r9, -3689348814741910323
	mov	r10d, 24
	.p2align 4,,10
	.p2align 3
.L13:
	mov	BYTE PTR 151[rsp], 10
	mov	esi, DWORD PTR [r8]
	mov	ecx, 22
	.p2align 4,,10
	.p2align 3
.L12:
	mov	rax, rsi
	mul	r9
	mov	rax, rsi
	shr	rdx, 3
	lea	r11, [rdx+rdx*4]
	add	r11, r11
	sub	rax, r11
	mov	r11, rcx
	add	eax, 48
	mov	BYTE PTR [rbx+rcx], al
	mov	rax, rsi
	sub	rcx, 1
	mov	rsi, rdx
	cmp	rax, 9
	ja	.L12
	mov	edx, r10d
	movsx	rsi, r11d
	mov	rax, rdi
	sub	edx, r11d
	add	rsi, rbx
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	add	r8, 4
	cmp	r8, rbx
	jne	.L13
	vunpckhpd	xmm1, xmm2, xmm2
	vaddsd	xmm0, xmm2, xmm1
	vextractf128	xmm1, ymm2, 0x1
	vaddsd	xmm0, xmm0, xmm1
	vunpckhpd	xmm1, xmm1, xmm1
	vaddsd	xmm0, xmm0, xmm1
	vmulsd	xmm0, xmm0, QWORD PTR .LC3[rip]
	vmovsd	xmm1, QWORD PTR .LC4[rip]
	vcomisd	xmm0, xmm1
	jnb	.L14
	vcvttsd2si	rdi, xmm0
.L15:
	vzeroupper
	call	print_num
	vpxor	xmm0, xmm0, xmm0
	mov	eax, 7
	vmovdqa	XMMWORD PTR 128[rsp], xmm0
	vmovd	xmm0, eax
	vmovdqa	xmm1, XMMWORD PTR .LC6[rip]
	mov	rdi, rbx
	vpbroadcastb	xmm0, xmm0
	lea	rdx, 144[rsp]
	vmaskmovdqu	xmm0, xmm1
	xor	edi, edi
	.p2align 4,,10
	.p2align 3
.L16:
	xor	eax, eax
	cmp	BYTE PTR [rbx], 7
	sete	al
	add	rbx, 1
	lea	rdi, [rax+rdi*2]
	cmp	rdx, rbx
	jne	.L16
	call	print_num
	mov	rax, QWORD PTR 152[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L24
	lea	rsp, -16[rbp]
	xor	eax, eax
	pop	rbx
	pop	r12
	pop	rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
.L14:
	.cfi_restore_state
	vsubsd	xmm0, xmm0, xmm1
	vcvttsd2si	rdi, xmm0
	btc	rdi, 63
	jmp	.L15
.L24:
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
