# exit: 0
	.file	"gather.c"
	.intel_syntax noprefix
	.text
	.type	sys3, @function
sys3:
.LFB4863:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	QWORD PTR -24[rbp], rdi
	mov	QWORD PTR -32[rbp], rsi
	mov	QWORD PTR -40[rbp], rdx
	mov	QWORD PTR -48[rbp], rcx
	mov	rax, QWORD PTR -24[rbp]
	mov	rdi, QWORD PTR -32[rbp]
	mov	rsi, QWORD PTR -40[rbp]
	mov	rdx, QWORD PTR -48[rbp]
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	QWORD PTR -8[rbp], rax
	mov	rax, QWORD PTR -8[rbp]
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4863:
	.size	sys3, .-sys3
	.type	print, @function
print:
.LFB4864:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 16
	mov	QWORD PTR -8[rbp], rdi
	mov	QWORD PTR -16[rbp], rsi
	mov	rax, QWORD PTR -8[rbp]
	mov	rdx, QWORD PTR -16[rbp]
	mov	rcx, rdx
	mov	rdx, rax
	mov	esi, 1
	mov	edi, 1
	call	sys3
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4864:
	.size	print, .-print
	.type	print_num, @function
print_num:
.LFB4865:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 64
	mov	QWORD PTR -56[rbp], rdi
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -8[rbp], rax
	xor	eax, eax
	mov	DWORD PTR -36[rbp], 23
	mov	eax, DWORD PTR -36[rbp]
	cdqe
	mov	BYTE PTR -32[rbp+rax], 10
.L5:
	mov	rcx, QWORD PTR -56[rbp]
	movabs	rdx, -3689348814741910323
	mov	rax, rcx
	mul	rdx
	shr	rdx, 3
	mov	rax, rdx
	sal	rax, 2
	add	rax, rdx
	add	rax, rax
	sub	rcx, rax
	mov	rdx, rcx
	mov	eax, edx
	add	eax, 48
	sub	DWORD PTR -36[rbp], 1
	mov	edx, eax
	mov	eax, DWORD PTR -36[rbp]
	cdqe
	mov	BYTE PTR -32[rbp+rax], dl
	mov	rax, QWORD PTR -56[rbp]
	movabs	rdx, -3689348814741910323
	mul	rdx
	mov	rax, rdx
	shr	rax, 3
	mov	QWORD PTR -56[rbp], rax
	cmp	QWORD PTR -56[rbp], 0
	jne	.L5
	mov	eax, 24
	sub	eax, DWORD PTR -36[rbp]
	cdqe
	mov	edx, DWORD PTR -36[rbp]
	movsx	rdx, edx
	lea	rcx, -32[rbp]
	add	rdx, rcx
	mov	rsi, rax
	mov	rdi, rdx
	call	print
	nop
	mov	rax, QWORD PTR -8[rbp]
	sub	rax, QWORD PTR fs:40
	je	.L6
	call	__stack_chk_fail@PLT
.L6:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4865:
	.size	print_num, .-print_num
	.section	.rodata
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
	.text
	.globl	main
	.type	main, @function
main:
.LFB4866:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	r15
	push	r14
	push	r13
	push	r12
	push	rbx
	and	rsp, -32
	sub	rsp, 1056
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 1048[rsp], rax
	xor	eax, eax
	mov	DWORD PTR 116[rsp], 31
	mov	DWORD PTR 120[rsp], 0
	mov	DWORD PTR 124[rsp], 7
	mov	DWORD PTR 128[rsp], 12
	mov	DWORD PTR 132[rsp], 3
	mov	DWORD PTR 136[rsp], 28
	mov	DWORD PTR 140[rsp], 19
	mov	DWORD PTR 144[rsp], 5
	mov	eax, DWORD PTR 144[rsp]
	mov	DWORD PTR 148[rsp], eax
	mov	eax, DWORD PTR 140[rsp]
	mov	DWORD PTR 152[rsp], eax
	mov	eax, DWORD PTR 136[rsp]
	mov	DWORD PTR 156[rsp], eax
	mov	eax, DWORD PTR 132[rsp]
	mov	DWORD PTR 160[rsp], eax
	mov	eax, DWORD PTR 128[rsp]
	mov	DWORD PTR 164[rsp], eax
	mov	eax, DWORD PTR 124[rsp]
	mov	DWORD PTR 168[rsp], eax
	mov	eax, DWORD PTR 120[rsp]
	mov	DWORD PTR 172[rsp], eax
	mov	eax, DWORD PTR 116[rsp]
	mov	DWORD PTR 176[rsp], eax
	mov	eax, DWORD PTR 148[rsp]
	vmovd	xmm0, DWORD PTR 152[rsp]
	vpinsrd	xmm1, xmm0, eax, 1
	mov	eax, DWORD PTR 156[rsp]
	vmovd	xmm0, DWORD PTR 160[rsp]
	vpinsrd	xmm0, xmm0, eax, 1
	vpunpcklqdq	xmm1, xmm0, xmm1
	mov	eax, DWORD PTR 164[rsp]
	vmovd	xmm0, DWORD PTR 168[rsp]
	vpinsrd	xmm2, xmm0, eax, 1
	mov	eax, DWORD PTR 172[rsp]
	vmovd	xmm0, DWORD PTR 176[rsp]
	vpinsrd	xmm0, xmm0, eax, 1
	vpunpcklqdq	xmm0, xmm0, xmm2
	vinserti128	ymm0, ymm0, xmm1, 0x1
	nop
	vmovdqa	YMMWORD PTR 384[rsp], ymm0
	mov	DWORD PTR 112[rsp], -1
	vpbroadcastd	ymm0, DWORD PTR 112[rsp]
	vmovdqa	ymm2, ymm0
	vmovdqa	ymm1, YMMWORD PTR 384[rsp]
	vpxor	xmm0, xmm0, xmm0
	lea	rax, table[rip]
	vpgatherdd	ymm0, DWORD PTR [rax+ymm1*4], ymm2
	vmovdqa	YMMWORD PTR 416[rsp], ymm0
	mov	DWORD PTR 108[rsp], 50
	vpbroadcastd	ymm0, DWORD PTR 108[rsp]
	vmovdqa	ymm1, ymm0
	vmovdqa	ymm0, YMMWORD PTR 416[rsp]
	vmovdqa	YMMWORD PTR 640[rsp], ymm0
	vmovdqa	YMMWORD PTR 672[rsp], ymm1
	vmovdqa	ymm0, YMMWORD PTR 640[rsp]
	vmovdqa	ymm1, YMMWORD PTR 672[rsp]
	vpcmpgtd	ymm0, ymm0, ymm1
	vmovdqa	YMMWORD PTR 448[rsp], ymm0
	vmovdqa	ymm0, YMMWORD PTR 448[rsp]
	vmovdqa	ymm1, YMMWORD PTR 384[rsp]
	mov	DWORD PTR 104[rsp], -1
	vpbroadcastd	ymm2, DWORD PTR 104[rsp]
	lea	rax, table[rip]
	vpgatherdd	ymm2, DWORD PTR [rax+ymm1*4], ymm0
	vmovdqa	ymm0, ymm2
	vmovdqa	YMMWORD PTR 480[rsp], ymm0
	vxorpd	xmm1, xmm1, xmm1
	vxorpd	xmm0, xmm0, xmm0
	vcmppd	ymm0, ymm0, ymm1, 0
	mov	QWORD PTR 208[rsp], 6
	mov	QWORD PTR 216[rsp], 1
	mov	QWORD PTR 224[rsp], 5
	mov	QWORD PTR 232[rsp], 3
	mov	rax, QWORD PTR 232[rsp]
	mov	QWORD PTR 240[rsp], rax
	mov	rax, QWORD PTR 224[rsp]
	mov	QWORD PTR 248[rsp], rax
	mov	rax, QWORD PTR 216[rsp]
	mov	QWORD PTR 256[rsp], rax
	mov	rax, QWORD PTR 208[rsp]
	mov	QWORD PTR 264[rsp], rax
	mov	rax, QWORD PTR 240[rsp]
	vmovq	xmm1, QWORD PTR 248[rsp]
	vpinsrq	xmm2, xmm1, rax, 1
	mov	rax, QWORD PTR 256[rsp]
	vmovq	xmm1, QWORD PTR 264[rsp]
	vpinsrq	xmm1, xmm1, rax, 1
	vinserti128	ymm1, ymm1, xmm2, 0x1
	vmovdqa	ymm2, ymm1
	nop
	vxorpd	xmm1, xmm1, xmm1
	lea	rax, weights[rip]
	vgatherqpd	ymm1, QWORD PTR [rax+ymm2*8], ymm0
	vmovapd	ymm0, ymm1
	vmovapd	YMMWORD PTR 512[rsp], ymm0
	mov	DWORD PTR 100[rsp], -1
	vpbroadcastd	ymm0, DWORD PTR 100[rsp]
	lea	rax, 960[rsp]
	mov	QWORD PTR 200[rsp], rax
	vmovdqa	YMMWORD PTR 576[rsp], ymm0
	vmovdqa	ymm0, YMMWORD PTR 416[rsp]
	vmovdqa	YMMWORD PTR 608[rsp], ymm0
	vmovdqa	ymm0, YMMWORD PTR 608[rsp]
	vmovdqa	ymm1, YMMWORD PTR 576[rsp]
	mov	rax, QWORD PTR 200[rsp]
	vpmaskmovd	YMMWORD PTR [rax], ymm1, ymm0
	nop
	mov	QWORD PTR 184[rsp], 0
	mov	DWORD PTR 84[rsp], 0
	jmp	.L21
.L22:
	mov	eax, DWORD PTR 84[rsp]
	cdqe
	mov	eax, DWORD PTR 960[rsp+rax*4]
	cdqe
	add	QWORD PTR 184[rsp], rax
	add	DWORD PTR 84[rsp], 1
.L21:
	cmp	DWORD PTR 84[rsp], 7
	jle	.L22
	mov	rax, QWORD PTR 184[rsp]
	mov	rdi, rax
	call	print_num
	mov	DWORD PTR 180[rsp], 0
	vpbroadcastd	ymm0, DWORD PTR 180[rsp]
	vmovdqa	ymm1, ymm0
	lea	rax, 960[rsp]
	mov	QWORD PTR 288[rsp], rax
	vmovdqa	ymm0, YMMWORD PTR 448[rsp]
	vmovdqa	YMMWORD PTR 832[rsp], ymm0
	vmovdqa	YMMWORD PTR 864[rsp], ymm1
	vmovdqa	ymm0, YMMWORD PTR 864[rsp]
	vmovdqa	ymm1, YMMWORD PTR 832[rsp]
	mov	rax, QWORD PTR 288[rsp]
	vpmaskmovd	YMMWORD PTR [rax], ymm1, ymm0
	nop
	vpxor	xmm0, xmm0, xmm0
	vpxor	xmm1, xmm1, xmm1
	vmovdqa	YMMWORD PTR 768[rsp], ymm1
	vmovdqa	YMMWORD PTR 800[rsp], ymm0
	vmovdqa	ymm1, YMMWORD PTR 768[rsp]
	vmovdqa	ymm0, YMMWORD PTR 800[rsp]
	vpcmpeqd	ymm0, ymm1, ymm0
	lea	rax, 960[rsp]
	mov	QWORD PTR 280[rsp], rax
	vmovdqa	YMMWORD PTR 736[rsp], ymm0
	vmovdqa	ymm0, YMMWORD PTR 736[rsp]
	mov	rax, QWORD PTR 280[rsp]
	vpmaskmovd	ymm0, ymm0, YMMWORD PTR [rax]
	vmovdqa	YMMWORD PTR 544[rsp], ymm0
	lea	rax, 960[rsp]
	mov	QWORD PTR 272[rsp], rax
	vmovdqa	ymm0, YMMWORD PTR 544[rsp]
	vmovdqa	YMMWORD PTR 704[rsp], ymm0
	vmovdqa	ymm0, YMMWORD PTR 704[rsp]
	mov	rax, QWORD PTR 272[rsp]
	vmovdqu	YMMWORD PTR [rax], ymm0
	nop
	mov	DWORD PTR 88[rsp], 0
	jmp	.L28
.L29:
	mov	eax, DWORD PTR 88[rsp]
	cdqe
	mov	eax, DWORD PTR 960[rsp+rax*4]
	mov	eax, eax
	mov	rdi, rax
	call	print_num
	add	DWORD PTR 88[rsp], 1
.L28:
	cmp	DWORD PTR 88[rsp], 7
	jle	.L29
	lea	rax, 960[rsp]
	mov	QWORD PTR 296[rsp], rax
	vmovdqa	ymm0, YMMWORD PTR 480[rsp]
	vmovdqa	YMMWORD PTR 896[rsp], ymm0
	vmovdqa	ymm0, YMMWORD PTR 896[rsp]
	mov	rax, QWORD PTR 296[rsp]
	vmovdqu	YMMWORD PTR [rax], ymm0
	nop
	mov	DWORD PTR 92[rsp], 0
	jmp	.L30
.L31:
	mov	eax, DWORD PTR 92[rsp]
	cdqe
	mov	eax, DWORD PTR 960[rsp+rax*4]
	mov	eax, eax
	mov	rdi, rax
	call	print_num
	add	DWORD PTR 92[rsp], 1
.L30:
	cmp	DWORD PTR 92[rsp], 7
	jle	.L31
	lea	rax, 992[rsp]
	mov	QWORD PTR 312[rsp], rax
	vmovapd	ymm0, YMMWORD PTR 512[rsp]
	vmovapd	YMMWORD PTR 928[rsp], ymm0
	vmovapd	ymm0, YMMWORD PTR 928[rsp]
	mov	rax, QWORD PTR 312[rsp]
	vmovupd	YMMWORD PTR [rax], ymm0
	nop
	vmovsd	xmm1, QWORD PTR 992[rsp]
	vmovsd	xmm0, QWORD PTR 1000[rsp]
	vaddsd	xmm1, xmm1, xmm0
	vmovsd	xmm0, QWORD PTR 1008[rsp]
	vaddsd	xmm1, xmm1, xmm0
	vmovsd	xmm0, QWORD PTR 1016[rsp]
	vaddsd	xmm1, xmm1, xmm0
	vmovsd	xmm0, QWORD PTR .LC0[rip]
	vmulsd	xmm0, xmm1, xmm0
	vcomisd	xmm0, QWORD PTR .LC1[rip]
	jnb	.L32
	vcvttsd2si	rax, xmm0
	jmp	.L33
.L32:
	vmovsd	xmm1, QWORD PTR .LC1[rip]
	vsubsd	xmm0, xmm0, xmm1
	vcvttsd2si	rax, xmm0
	movabs	rdx, -9223372036854775808
	xor	rax, rdx
.L33:
	mov	rdi, rax
	call	print_num
	mov	QWORD PTR 1024[rsp], 0
	mov	QWORD PTR 1032[rsp], 0
	mov	BYTE PTR 67[rsp], 7
	movsx	edx, BYTE PTR 67[rsp]
	movsx	ecx, BYTE PTR 67[rsp]
	movsx	esi, BYTE PTR 67[rsp]
	movsx	edi, BYTE PTR 67[rsp]
	movsx	r8d, BYTE PTR 67[rsp]
	movsx	r9d, BYTE PTR 67[rsp]
	movsx	r10d, BYTE PTR 67[rsp]
	movsx	r11d, BYTE PTR 67[rsp]
	movsx	ebx, BYTE PTR 67[rsp]
	movsx	r12d, BYTE PTR 67[rsp]
	movsx	r13d, BYTE PTR 67[rsp]
	movsx	r14d, BYTE PTR 67[rsp]
	movsx	r15d, BYTE PTR 67[rsp]
	movsx	eax, BYTE PTR 67[rsp]
	mov	DWORD PTR 28[rsp], eax
	movsx	eax, BYTE PTR 67[rsp]
	mov	DWORD PTR 24[rsp], eax
	movsx	eax, BYTE PTR 67[rsp]
	mov	BYTE PTR 68[rsp], al
	movzx	eax, BYTE PTR 24[rsp]
	mov	BYTE PTR 69[rsp], al
	movzx	eax, BYTE PTR 28[rsp]
	mov	BYTE PTR 70[rsp], al
	mov	BYTE PTR 71[rsp], r15b
	mov	BYTE PTR 72[rsp], r14b
	mov	BYTE PTR 73[rsp], r13b
	mov	BYTE PTR 74[rsp], r12b
	mov	BYTE PTR 75[rsp], bl
	mov	BYTE PTR 76[rsp], r11b
	mov	BYTE PTR 77[rsp], r10b
	mov	BYTE PTR 78[rsp], r9b
	mov	BYTE PTR 79[rsp], r8b
	mov	BYTE PTR 80[rsp], dil
	mov	BYTE PTR 81[rsp], sil
	mov	BYTE PTR 82[rsp], cl
	mov	BYTE PTR 83[rsp], dl
	movzx	eax, BYTE PTR 83[rsp]
	vmovd	xmm0, eax
	movzx	eax, BYTE PTR 82[rsp]
	vpinsrb	xmm0, xmm0, eax, 1
	vmovdqa	xmm1, xmm0
	movzx	eax, BYTE PTR 81[rsp]
	vmovd	xmm0, eax
	movzx	eax, BYTE PTR 80[rsp]
	vpinsrb	xmm0, xmm0, eax, 1
	vmovdqa	xmm8, xmm0
	movzx	eax, BYTE PTR 79[rsp]
	vmovd	xmm0, eax
	movzx	eax, BYTE PTR 78[rsp]
	vpinsrb	xmm0, xmm0, eax, 1
	vmovdqa	xmm4, xmm0
	movzx	eax, BYTE PTR 77[rsp]
	vmovd	xmm0, eax
	movzx	eax, BYTE PTR 76[rsp]
	vpinsrb	xmm0, xmm0, eax, 1
	vmovdqa	xmm7, xmm0
	movzx	eax, BYTE PTR 75[rsp]
	vmovd	xmm0, eax
	movzx	eax, BYTE PTR 74[rsp]
	vpinsrb	xmm0, xmm0, eax, 1
	vmovdqa	xmm2, xmm0
	movzx	eax, BYTE PTR 73[rsp]
	vmovd	xmm0, eax
	movzx	eax, BYTE PTR 72[rsp]
	vpinsrb	xmm0, xmm0, eax, 1
	vmovdqa	xmm6, xmm0
	movzx	eax, BYTE PTR 71[rsp]
	vmovd	xmm0, eax
	movzx	eax, BYTE PTR 70[rsp]
	vpinsrb	xmm0, xmm0, eax, 1
	vmovdqa	xmm3, xmm0
	movzx	eax, BYTE PTR 69[rsp]
	vmovd	xmm0, eax
	movzx	eax, BYTE PTR 68[rsp]
	vpinsrb	xmm0, xmm0, eax, 1
	vmovdqa	xmm5, xmm0
	vpunpcklwd	xmm0, xmm1, xmm8
	vmovdqa	xmm1, xmm0
	vpunpcklwd	xmm0, xmm4, xmm7
	vmovdqa	xmm4, xmm0
	vpunpcklwd	xmm0, xmm2, xmm6
	vmovdqa	xmm2, xmm0
	vpunpcklwd	xmm0, xmm3, xmm5
	vmovdqa	xmm3, xmm0
	vpunpckldq	xmm0, xmm1, xmm4
	vmovdqa	xmm1, xmm0
	vpunpckldq	xmm0, xmm2, xmm3
	vpunpcklqdq	xmm0, xmm1, xmm0
	nop
	vmovdqa	XMMWORD PTR 320[rsp], xmm0
	mov	BYTE PTR 35[rsp], -1
	mov	BYTE PTR 36[rsp], 0
	mov	BYTE PTR 37[rsp], -1
	mov	BYTE PTR 38[rsp], 0
	mov	BYTE PTR 39[rsp], 0
	mov	BYTE PTR 40[rsp], 0
	mov	BYTE PTR 41[rsp], -1
	mov	BYTE PTR 42[rsp], -1
	mov	BYTE PTR 43[rsp], 0
	mov	BYTE PTR 44[rsp], 0
	mov	BYTE PTR 45[rsp], 0
	mov	BYTE PTR 46[rsp], 0
	mov	BYTE PTR 47[rsp], 0
	mov	BYTE PTR 48[rsp], 0
	mov	BYTE PTR 49[rsp], 0
	mov	BYTE PTR 50[rsp], -1
	movsx	edx, BYTE PTR 35[rsp]
	movsx	ecx, BYTE PTR 36[rsp]
	movsx	esi, BYTE PTR 37[rsp]
	movsx	edi, BYTE PTR 38[rsp]
	movsx	r8d, BYTE PTR 39[rsp]
	movsx	r9d, BYTE PTR 40[rsp]
	movsx	r10d, BYTE PTR 41[rsp]
	movsx	r11d, BYTE PTR 42[rsp]
	movsx	ebx, BYTE PTR 43[rsp]
	movsx	r12d, BYTE PTR 44[rsp]
	movsx	r13d, BYTE PTR 45[rsp]
	movsx	r14d, BYTE PTR 46[rsp]
	movsx	r15d, BYTE PTR 47[rsp]
	movsx	eax, BYTE PTR 48[rsp]
	mov	DWORD PTR 28[rsp], eax
	movsx	eax, BYTE PTR 49[rsp]
	mov	DWORD PTR 24[rsp], eax
	movsx	eax, BYTE PTR 50[rsp]
	mov	BYTE PTR 51[rsp], al
	movzx	eax, BYTE PTR 24[rsp]
	mov	BYTE PTR 52[rsp], al
	movzx	eax, BYTE PTR 28[rsp]
	mov	BYTE PTR 53[rsp], al
	mov	BYTE PTR 54[rsp], r15b
	mov	BYTE PTR 55[rsp], r14b
	mov	BYTE PTR 56[rsp], r13b
	mov	BYTE PTR 57[rsp], r12b
	mov	BYTE PTR 58[rsp], bl
	mov	BYTE PTR 59[rsp], r11b
	mov	BYTE PTR 60[rsp], r10b
	mov	BYTE PTR 61[rsp], r9b
	mov	BYTE PTR 62[rsp], r8b
	mov	BYTE PTR 63[rsp], dil
	mov	BYTE PTR 64[rsp], sil
	mov	BYTE PTR 65[rsp], cl
	mov	BYTE PTR 66[rsp], dl
	movzx	eax, BYTE PTR 66[rsp]
	vmovd	xmm0, eax
	movzx	eax, BYTE PTR 65[rsp]
	vpinsrb	xmm0, xmm0, eax, 1
	vmovdqa	xmm1, xmm0
	movzx	eax, BYTE PTR 64[rsp]
	vmovd	xmm0, eax
	movzx	eax, BYTE PTR 63[rsp]
	vpinsrb	xmm0, xmm0, eax, 1
	vmovdqa	xmm8, xmm0
	movzx	eax, BYTE PTR 62[rsp]
	vmovd	xmm0, eax
	movzx	eax, BYTE PTR 61[rsp]
	vpinsrb	xmm0, xmm0, eax, 1
	vmovdqa	xmm4, xmm0
	movzx	eax, BYTE PTR 60[rsp]
	vmovd	xmm0, eax
	movzx	eax, BYTE PTR 59[rsp]
	vpinsrb	xmm0, xmm0, eax, 1
	vmovdqa	xmm7, xmm0
	movzx	eax, BYTE PTR 58[rsp]
	vmovd	xmm0, eax
	movzx	eax, BYTE PTR 57[rsp]
	vpinsrb	xmm0, xmm0, eax, 1
	vmovdqa	xmm2, xmm0
	movzx	eax, BYTE PTR 56[rsp]
	vmovd	xmm0, eax
	movzx	eax, BYTE PTR 55[rsp]
	vpinsrb	xmm0, xmm0, eax, 1
	vmovdqa	xmm6, xmm0
	movzx	eax, BYTE PTR 54[rsp]
	vmovd	xmm0, eax
	movzx	eax, BYTE PTR 53[rsp]
	vpinsrb	xmm0, xmm0, eax, 1
	vmovdqa	xmm3, xmm0
	movzx	eax, BYTE PTR 52[rsp]
	vmovd	xmm0, eax
	movzx	eax, BYTE PTR 51[rsp]
	vpinsrb	xmm0, xmm0, eax, 1
	vmovdqa	xmm5, xmm0
	vpunpcklwd	xmm0, xmm1, xmm8
	vmovdqa	xmm1, xmm0
	vpunpcklwd	xmm0, xmm4, xmm7
	vmovdqa	xmm4, xmm0
	vpunpcklwd	xmm0, xmm2, xmm6
	vmovdqa	xmm2, xmm0
	vpunpcklwd	xmm0, xmm3, xmm5
	vmovdqa	xmm3, xmm0
	vpunpckldq	xmm0, xmm1, xmm4
	vmovdqa	xmm1, xmm0
	vpunpckldq	xmm0, xmm2, xmm3
	vpunpcklqdq	xmm0, xmm1, xmm0
	nop
	vmovdqa	XMMWORD PTR 336[rsp], xmm0
	vmovdqa	xmm0, XMMWORD PTR 320[rsp]
	vmovdqa	XMMWORD PTR 352[rsp], xmm0
	vmovdqa	xmm0, XMMWORD PTR 336[rsp]
	vmovdqa	XMMWORD PTR 368[rsp], xmm0
	lea	rax, 1024[rsp]
	mov	QWORD PTR 304[rsp], rax
	vmovdqa	xmm1, XMMWORD PTR 368[rsp]
	vmovdqa	xmm0, XMMWORD PTR 352[rsp]
	mov	rax, QWORD PTR 304[rsp]
	mov	rdi, rax
	vmaskmovdqu	xmm0, xmm1
	nop
	mov	QWORD PTR 192[rsp], 0
	mov	DWORD PTR 96[rsp], 0
	jmp	.L38
.L39:
	mov	rax, QWORD PTR 192[rsp]
	lea	rdx, [rax+rax]
	mov	eax, DWORD PTR 96[rsp]
	cdqe
	movzx	eax, BYTE PTR 1024[rsp+rax]
	cmp	al, 7
	sete	al
	movzx	eax, al
	add	rax, rdx
	mov	QWORD PTR 192[rsp], rax
	add	DWORD PTR 96[rsp], 1
.L38:
	cmp	DWORD PTR 96[rsp], 15
	jle	.L39
	mov	rax, QWORD PTR 192[rsp]
	mov	rdi, rax
	call	print_num
	mov	eax, 0
	mov	rdx, QWORD PTR 1048[rsp]
	sub	rdx, QWORD PTR fs:40
	je	.L41
	call	__stack_chk_fail@PLT
.L41:
	lea	rsp, -40[rbp]
	pop	rbx
	pop	r12
	pop	r13
	pop	r14
	pop	r15
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4866:
	.size	main, .-main
	.section	.rodata
	.align 8
.LC0:
	.long	0
	.long	1079574528
	.align 8
.LC1:
	.long	0
	.long	1138753536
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
