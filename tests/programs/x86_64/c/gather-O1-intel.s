# exit: 0
	.file	"gather.c"
	.intel_syntax noprefix
	.text
	.type	print_num, @function
print_num:
.LFB6435:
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
.LFE6435:
	.size	print_num, .-print_num
	.globl	main
	.type	main, @function
main:
.LFB6436:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	r13
	push	r12
	push	rbx
	and	rsp, -32
	sub	rsp, 160
	.cfi_offset 13, -24
	.cfi_offset 12, -32
	.cfi_offset 3, -40
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 152[rsp], rax
	xor	eax, eax
	lea	rdx, table[rip]
	vmovdqa	ymm3, YMMWORD PTR .LC0[rip]
	vpcmpeqd	ymm1, ymm1, ymm1
	vmovdqa	ymm7, ymm1
	vpgatherdd	ymm2, DWORD PTR [rdx+ymm3*4], ymm7
	mov	eax, 50
	vmovd	xmm0, eax
	vpbroadcastd	ymm0, xmm0
	vpcmpgtd	ymm4, ymm2, ymm0
	vmovdqa	YMMWORD PTR [rsp], ymm4
	vmovdqa	ymm5, ymm1
	vpgatherdd	ymm5, DWORD PTR [rdx+ymm3*4], ymm4
	vmovdqa	YMMWORD PTR 64[rsp], ymm5
	vxorpd	xmm0, xmm0, xmm0
	vcmppd	ymm0, ymm0, ymm0, 0
	lea	rax, weights[rip]
	vmovdqa	ymm3, YMMWORD PTR .LC2[rip]
	vgatherqpd	ymm7, QWORD PTR [rax+ymm3*8], ymm0
	vmovapd	YMMWORD PTR 32[rsp], ymm7
	lea	r13, 96[rsp]
	vpmaskmovd	YMMWORD PTR 96[rsp], ymm1, ymm2
	mov	rbx, r13
	lea	r12, 128[rsp]
	mov	rax, r13
	mov	edi, 0
.L8:
	movsx	rdx, DWORD PTR [rax]
	add	rdi, rdx
	add	rax, 4
	cmp	rax, r12
	jne	.L8
	call	print_num
	vpxor	xmm0, xmm0, xmm0
	vmovdqa	ymm5, YMMWORD PTR [rsp]
	vpmaskmovd	YMMWORD PTR 96[rsp], ymm5, ymm0
	vpcmpeqd	ymm0, ymm0, ymm0
	vpmaskmovd	ymm0, ymm0, YMMWORD PTR 96[rsp]
	vmovdqa	YMMWORD PTR 96[rsp], ymm0
	mov	r9, r13
	movabs	r8, -3689348814741910323
	mov	edi, 1
	mov	r10d, 24
.L10:
	mov	esi, DWORD PTR [r9]
	mov	BYTE PTR 151[rsp], 10
	mov	ecx, 22
.L9:
	mov	rax, rsi
	mul	r8
	shr	rdx, 3
	lea	r11, [rdx+rdx*4]
	add	r11, r11
	mov	rax, rsi
	sub	rax, r11
	add	eax, 48
	mov	BYTE PTR 128[rsp+rcx], al
	mov	rax, rsi
	mov	rsi, rdx
	mov	r11, rcx
	sub	rcx, 1
	cmp	rax, 9
	ja	.L9
	movsx	rax, r11d
	lea	rsi, 128[rsp+rax]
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
	cmp	r9, r12
	jne	.L10
	vmovdqa	ymm7, YMMWORD PTR 64[rsp]
	vmovdqa	YMMWORD PTR 96[rsp], ymm7
	movabs	r8, -3689348814741910323
	mov	edi, 1
	mov	r9d, 24
.L12:
	mov	esi, DWORD PTR [rbx]
	mov	BYTE PTR 151[rsp], 10
	mov	ecx, 22
.L11:
	mov	rax, rsi
	mul	r8
	shr	rdx, 3
	lea	r10, [rdx+rdx*4]
	add	r10, r10
	mov	rax, rsi
	sub	rax, r10
	add	eax, 48
	mov	BYTE PTR 128[rsp+rcx], al
	mov	rax, rsi
	mov	rsi, rdx
	mov	r10, rcx
	sub	rcx, 1
	cmp	rax, 9
	ja	.L11
	movsx	rax, r10d
	lea	rsi, 128[rsp+rax]
	mov	edx, r9d
	sub	edx, r10d
	movsx	rdx, edx
	mov	rax, rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	add	rbx, 4
	cmp	rbx, r12
	jne	.L12
	vmovapd	ymm6, YMMWORD PTR 32[rsp]
	vunpckhpd	xmm0, xmm6, xmm6
	vaddsd	xmm0, xmm0, xmm6
	vextractf128	xmm1, ymm6, 0x1
	vaddsd	xmm0, xmm0, xmm1
	vunpckhpd	xmm1, xmm1, xmm1
	vaddsd	xmm0, xmm0, xmm1
	vmulsd	xmm0, xmm0, QWORD PTR .LC3[rip]
	vcomisd	xmm0, QWORD PTR .LC4[rip]
	jnb	.L13
	vcvttsd2si	rdi, xmm0
.L14:
	call	print_num
	mov	QWORD PTR 128[rsp], 0
	mov	QWORD PTR 136[rsp], 0
	lea	rdi, 128[rsp]
	mov	eax, 7
	vmovd	xmm0, eax
	vpbroadcastb	xmm0, xmm0
	vmovdqa	xmm1, XMMWORD PTR .LC6[rip]
	vmaskmovdqu	xmm0, xmm1
	lea	rcx, 144[rsp]
	mov	eax, 0
.L15:
	cmp	BYTE PTR [rdi], 7
	sete	dl
	movzx	edx, dl
	lea	rax, [rdx+rax*2]
	add	rdi, 1
	cmp	rdi, rcx
	jne	.L15
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR 152[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L24
	mov	eax, 0
	lea	rsp, -24[rbp]
	pop	rbx
	pop	r12
	pop	r13
	pop	rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
.L13:
	.cfi_restore_state
	vsubsd	xmm0, xmm0, QWORD PTR .LC4[rip]
	vcvttsd2si	rdi, xmm0
	btc	rdi, 63
	jmp	.L14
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
