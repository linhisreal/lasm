# exit: 3
	.file	"crypto.c"
	.intel_syntax noprefix
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC4:
	.string	"123456789"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB664:
	.cfi_startproc
	endbr64
	sub	rsp, 216
	.cfi_def_cfa_offset 224
	mov	ecx, 22
	movdqa	xmm0, XMMWORD PTR .LC0[rip]
	movabs	r10, -3689348814741910323
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 200[rsp], rax
	xor	eax, eax
	mov	BYTE PTR 199[rsp], 10
	lea	r8, 176[rsp]
	movdqa	xmm2, xmm0
	aeskeygenassist	xmm1, xmm0, 1
	movaps	XMMWORD PTR [rsp], xmm0
	pslldq	xmm2, 4
	pshufd	xmm1, xmm1, 255
	pxor	xmm0, xmm2
	movdqa	xmm2, xmm0
	pslldq	xmm2, 4
	pxor	xmm0, xmm2
	movdqa	xmm10, xmm0
	pslldq	xmm10, 4
	pxor	xmm10, xmm1
	pxor	xmm10, xmm0
	movdqa	xmm0, xmm10
	aeskeygenassist	xmm1, xmm10, 2
	movaps	XMMWORD PTR 16[rsp], xmm10
	pslldq	xmm0, 4
	pshufd	xmm1, xmm1, 255
	pxor	xmm0, xmm10
	movdqa	xmm2, xmm0
	pslldq	xmm2, 4
	pxor	xmm0, xmm2
	movdqa	xmm9, xmm0
	pslldq	xmm9, 4
	pxor	xmm9, xmm1
	pxor	xmm9, xmm0
	movdqa	xmm0, xmm9
	aeskeygenassist	xmm1, xmm9, 4
	movaps	XMMWORD PTR 32[rsp], xmm9
	pslldq	xmm0, 4
	pshufd	xmm1, xmm1, 255
	pxor	xmm0, xmm9
	movdqa	xmm2, xmm0
	pslldq	xmm2, 4
	pxor	xmm0, xmm2
	movdqa	xmm8, xmm0
	pslldq	xmm8, 4
	pxor	xmm8, xmm1
	pxor	xmm8, xmm0
	movdqa	xmm0, xmm8
	aeskeygenassist	xmm1, xmm8, 8
	movaps	XMMWORD PTR 48[rsp], xmm8
	pslldq	xmm0, 4
	pshufd	xmm1, xmm1, 255
	pxor	xmm0, xmm8
	movdqa	xmm2, xmm0
	pslldq	xmm2, 4
	pxor	xmm0, xmm2
	movdqa	xmm7, xmm0
	pslldq	xmm7, 4
	pxor	xmm7, xmm1
	pxor	xmm7, xmm0
	movdqa	xmm0, xmm7
	aeskeygenassist	xmm1, xmm7, 16
	movaps	XMMWORD PTR 64[rsp], xmm7
	pslldq	xmm0, 4
	pshufd	xmm1, xmm1, 255
	pxor	xmm0, xmm7
	movdqa	xmm2, xmm0
	pslldq	xmm2, 4
	pxor	xmm0, xmm2
	movdqa	xmm6, xmm0
	pslldq	xmm6, 4
	pxor	xmm6, xmm1
	pxor	xmm6, xmm0
	movdqa	xmm0, xmm6
	aeskeygenassist	xmm1, xmm6, 32
	movaps	XMMWORD PTR 80[rsp], xmm6
	pslldq	xmm0, 4
	pshufd	xmm1, xmm1, 255
	pxor	xmm0, xmm6
	movdqa	xmm2, xmm0
	pslldq	xmm2, 4
	pxor	xmm0, xmm2
	movdqa	xmm4, xmm0
	pslldq	xmm4, 4
	pxor	xmm4, xmm1
	pxor	xmm4, xmm0
	movdqa	xmm0, xmm4
	aeskeygenassist	xmm1, xmm4, 64
	movaps	XMMWORD PTR 96[rsp], xmm4
	pslldq	xmm0, 4
	pshufd	xmm1, xmm1, 255
	pxor	xmm0, xmm4
	movdqa	xmm2, xmm0
	pslldq	xmm2, 4
	pxor	xmm0, xmm2
	movdqa	xmm3, xmm0
	pslldq	xmm3, 4
	pxor	xmm3, xmm1
	pxor	xmm3, xmm0
	movdqa	xmm0, xmm3
	aeskeygenassist	xmm1, xmm3, 128
	movaps	XMMWORD PTR 112[rsp], xmm3
	pslldq	xmm0, 4
	pshufd	xmm1, xmm1, 255
	pxor	xmm0, xmm3
	movdqa	xmm2, xmm0
	pslldq	xmm2, 4
	pxor	xmm0, xmm2
	movdqa	xmm2, xmm0
	pslldq	xmm2, 4
	pxor	xmm2, xmm1
	pxor	xmm2, xmm0
	movdqa	xmm0, xmm2
	aeskeygenassist	xmm5, xmm2, 27
	movaps	XMMWORD PTR 128[rsp], xmm2
	pslldq	xmm0, 4
	pshufd	xmm5, xmm5, 255
	pxor	xmm0, xmm2
	movdqa	xmm1, xmm0
	pslldq	xmm1, 4
	pxor	xmm0, xmm1
	movdqa	xmm1, xmm0
	pslldq	xmm1, 4
	pxor	xmm1, xmm5
	pxor	xmm1, xmm0
	movdqa	xmm0, xmm1
	aeskeygenassist	xmm11, xmm1, 54
	movaps	XMMWORD PTR 144[rsp], xmm1
	pslldq	xmm0, 4
	pshufd	xmm11, xmm11, 255
	pxor	xmm0, xmm1
	movdqa	xmm5, xmm0
	pslldq	xmm5, 4
	pxor	xmm0, xmm5
	movdqa	xmm5, xmm0
	pslldq	xmm5, 4
	pxor	xmm5, xmm11
	pxor	xmm5, xmm0
	movdqa	xmm0, XMMWORD PTR .LC1[rip]
	movaps	XMMWORD PTR 160[rsp], xmm5
	aesenc	xmm0, xmm10
	aesenc	xmm0, xmm9
	aesenc	xmm0, xmm8
	aesenc	xmm0, xmm7
	aesenc	xmm0, xmm6
	aesenc	xmm0, xmm4
	aesenc	xmm0, xmm3
	aesenc	xmm0, xmm2
	aesenc	xmm0, xmm1
	aesenclast	xmm0, xmm5
	movd	esi, xmm0
	.p2align 4,,10
	.p2align 3
.L2:
	mov	rax, rsi
	mov	r9, rcx
	mul	r10
	mov	rax, rsi
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r8+rcx], al
	mov	rax, rsi
	sub	rcx, 1
	mov	rsi, rdx
	cmp	rax, 9
	ja	.L2
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	BYTE PTR 199[rsp], 10
	pextrd	esi, xmm0, 3
	mov	ecx, 22
	movabs	r10, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L3:
	mov	rax, rsi
	mov	r9, rcx
	mul	r10
	mov	rax, rsi
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r8+rcx], al
	mov	rax, rsi
	sub	rcx, 1
	mov	rsi, rdx
	cmp	rax, 9
	ja	.L3
	mov	edx, 24
	mov	edi, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rax, rdi
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	pxor	xmm0, XMMWORD PTR 160[rsp]
	mov	BYTE PTR 199[rsp], 10
	aesimc	xmm1, XMMWORD PTR 144[rsp]
	lea	rsi, 198[rsp]
	mov	edx, 2
	aesdec	xmm0, xmm1
	aesimc	xmm1, XMMWORD PTR 128[rsp]
	aesdec	xmm0, xmm1
	aesimc	xmm1, XMMWORD PTR 112[rsp]
	aesdec	xmm0, xmm1
	aesimc	xmm1, XMMWORD PTR 96[rsp]
	aesdec	xmm0, xmm1
	aesimc	xmm1, XMMWORD PTR 80[rsp]
	aesdec	xmm0, xmm1
	aesimc	xmm1, XMMWORD PTR 64[rsp]
	aesdec	xmm0, xmm1
	aesimc	xmm1, XMMWORD PTR 48[rsp]
	aesdec	xmm0, xmm1
	aesimc	xmm1, XMMWORD PTR 32[rsp]
	aesdec	xmm0, xmm1
	aesimc	xmm1, XMMWORD PTR 16[rsp]
	aesdec	xmm0, xmm1
	aesdeclast	xmm0, XMMWORD PTR [rsp]
	pcmpeqb	xmm0, XMMWORD PTR .LC2[rip]
	pmovmskb	eax, xmm0
	cmp	eax, 65535
	sete	al
	add	eax, 48
	mov	BYTE PTR 198[rsp], al
	mov	rax, rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movdqa	xmm0, XMMWORD PTR .LC3[rip]
	mov	esi, 22
	mov	BYTE PTR 199[rsp], 10
	movabs	r10, -3689348814741910323
	pclmulqdq	xmm0, XMMWORD PTR 160[rsp], 16
	movq	rcx, xmm0
	.p2align 4,,10
	.p2align 3
.L4:
	mov	rax, rcx
	mov	r9, rsi
	mul	r10
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r8+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L4
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	lea	rcx, .LC4[rip+1]
	mov	r9d, -1
	mov	edx, 49
	.p2align 4,,10
	.p2align 3
.L5:
	add	rcx, 1
	crc32	r9d, dl
	movzx	edx, BYTE PTR -1[rcx]
	test	dl, dl
	jne	.L5
	mov	BYTE PTR 199[rsp], 10
	not	r9d
	mov	ecx, 22
	movabs	r11, -3689348814741910323
	mov	esi, r9d
	.p2align 4,,10
	.p2align 3
.L6:
	mov	rax, rsi
	mov	rdi, rsi
	mov	r10, rcx
	mul	r11
	shr	rdx, 3
	lea	rax, [rdx+rdx*4]
	add	rax, rax
	sub	rdi, rax
	mov	rax, rsi
	mov	rsi, rdx
	add	edi, 48
	mov	BYTE PTR [r8+rcx], dil
	sub	rcx, 1
	cmp	rax, 9
	ja	.L6
	movsx	rdx, r10d
	mov	eax, 1
	lea	rsi, [r8+rdx]
	mov	edx, 24
	mov	rdi, rax
	sub	edx, r10d
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	eax, r9d
	and	eax, 7
	mov	rdx, QWORD PTR 200[rsp]
	sub	rdx, QWORD PTR fs:40
	jne	.L15
	add	rsp, 216
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L15:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE664:
	.size	main, .-main
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.quad	506097522914230528
	.quad	1084818905618843912
	.align 16
.LC1:
	.quad	8097560366627688448
	.quad	-1089641583808049024
	.align 16
.LC2:
	.byte	0
	.byte	17
	.byte	34
	.byte	51
	.byte	68
	.byte	85
	.byte	102
	.byte	119
	.byte	-120
	.byte	-103
	.byte	-86
	.byte	-69
	.byte	-52
	.byte	-35
	.byte	-18
	.byte	-1
	.align 16
.LC3:
	.quad	135
	.quad	0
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
