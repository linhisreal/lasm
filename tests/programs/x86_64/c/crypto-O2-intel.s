# exit: 3
	.file	"crypto.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.type	print_num, @function
print_num:
.LFB662:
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
	jne	.L7
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L7:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE662:
	.size	print_num, .-print_num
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
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	sub	rsp, 224
	.cfi_def_cfa_offset 240
	movdqa	xmm2, XMMWORD PTR .LC1[rip]
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 216[rsp], rax
	xor	eax, eax
	lea	rbx, 32[rsp]
	lea	rax, 48[rsp]
	movdqa	xmm1, xmm2
	aeskeygenassist	xmm3, xmm2, 1
	lea	rdx, 192[rsp]
	pslldq	xmm1, 4
	pshufd	xmm3, xmm3, 255
	pxor	xmm1, xmm2
	movdqa	xmm0, xmm1
	pslldq	xmm0, 4
	pxor	xmm1, xmm0
	movdqa	xmm0, xmm1
	pslldq	xmm0, 4
	pxor	xmm0, xmm3
	pxor	xmm0, xmm1
	movdqa	xmm1, xmm0
	aeskeygenassist	xmm3, xmm0, 2
	movaps	XMMWORD PTR 48[rsp], xmm0
	pslldq	xmm1, 4
	pshufd	xmm3, xmm3, 255
	pxor	xmm0, xmm1
	movdqa	xmm1, xmm0
	pslldq	xmm1, 4
	pxor	xmm1, xmm0
	movdqa	xmm0, xmm1
	pslldq	xmm0, 4
	pxor	xmm0, xmm3
	pxor	xmm0, xmm1
	movdqa	xmm1, xmm0
	aeskeygenassist	xmm3, xmm0, 4
	movaps	XMMWORD PTR 64[rsp], xmm0
	pslldq	xmm1, 4
	pshufd	xmm3, xmm3, 255
	pxor	xmm0, xmm1
	movdqa	xmm1, xmm0
	pslldq	xmm1, 4
	pxor	xmm1, xmm0
	movdqa	xmm0, xmm1
	pslldq	xmm0, 4
	pxor	xmm0, xmm3
	pxor	xmm0, xmm1
	movdqa	xmm1, xmm0
	aeskeygenassist	xmm3, xmm0, 8
	movaps	XMMWORD PTR 80[rsp], xmm0
	pslldq	xmm1, 4
	pshufd	xmm3, xmm3, 255
	pxor	xmm0, xmm1
	movdqa	xmm1, xmm0
	pslldq	xmm1, 4
	pxor	xmm1, xmm0
	movdqa	xmm0, xmm1
	pslldq	xmm0, 4
	pxor	xmm0, xmm3
	pxor	xmm0, xmm1
	movdqa	xmm1, xmm0
	aeskeygenassist	xmm3, xmm0, 16
	movaps	XMMWORD PTR 96[rsp], xmm0
	pslldq	xmm1, 4
	pshufd	xmm3, xmm3, 255
	pxor	xmm0, xmm1
	movdqa	xmm1, xmm0
	pslldq	xmm1, 4
	pxor	xmm1, xmm0
	movdqa	xmm0, xmm1
	pslldq	xmm0, 4
	pxor	xmm0, xmm3
	pxor	xmm0, xmm1
	movdqa	xmm1, xmm0
	aeskeygenassist	xmm3, xmm0, 32
	movaps	XMMWORD PTR 112[rsp], xmm0
	pslldq	xmm1, 4
	pshufd	xmm3, xmm3, 255
	pxor	xmm0, xmm1
	movdqa	xmm1, xmm0
	pslldq	xmm1, 4
	pxor	xmm1, xmm0
	movdqa	xmm0, xmm1
	pslldq	xmm0, 4
	pxor	xmm0, xmm3
	pxor	xmm0, xmm1
	movdqa	xmm1, xmm0
	aeskeygenassist	xmm3, xmm0, 64
	movaps	XMMWORD PTR 128[rsp], xmm0
	pslldq	xmm1, 4
	pshufd	xmm3, xmm3, 255
	pxor	xmm0, xmm1
	movdqa	xmm1, xmm0
	pslldq	xmm1, 4
	pxor	xmm1, xmm0
	movdqa	xmm0, xmm1
	pslldq	xmm0, 4
	pxor	xmm0, xmm3
	pxor	xmm0, xmm1
	movdqa	xmm1, xmm0
	aeskeygenassist	xmm3, xmm0, 128
	movaps	XMMWORD PTR 144[rsp], xmm0
	pslldq	xmm1, 4
	pshufd	xmm3, xmm3, 255
	pxor	xmm0, xmm1
	movdqa	xmm1, xmm0
	pslldq	xmm1, 4
	pxor	xmm1, xmm0
	movdqa	xmm0, xmm1
	pslldq	xmm0, 4
	pxor	xmm0, xmm3
	pxor	xmm0, xmm1
	movdqa	xmm1, xmm0
	aeskeygenassist	xmm3, xmm0, 27
	movaps	XMMWORD PTR 160[rsp], xmm0
	pslldq	xmm1, 4
	pshufd	xmm3, xmm3, 255
	pxor	xmm0, xmm1
	movdqa	xmm1, xmm0
	pslldq	xmm1, 4
	pxor	xmm1, xmm0
	movdqa	xmm0, xmm1
	pslldq	xmm0, 4
	pxor	xmm0, xmm3
	pxor	xmm0, xmm1
	movdqa	xmm1, xmm0
	aeskeygenassist	xmm3, xmm0, 54
	movaps	XMMWORD PTR 176[rsp], xmm0
	pslldq	xmm1, 4
	pshufd	xmm3, xmm3, 255
	pxor	xmm0, xmm1
	movdqa	xmm1, xmm0
	pslldq	xmm1, 4
	pxor	xmm0, xmm1
	movdqa	xmm1, xmm0
	pslldq	xmm1, 4
	pxor	xmm1, xmm3
	pxor	xmm1, xmm0
	movdqa	xmm0, XMMWORD PTR .LC0[rip]
	movaps	XMMWORD PTR [rsp], xmm1
.L9:
	aesenc	xmm0, XMMWORD PTR [rax]
	add	rax, 48
	aesenc	xmm0, XMMWORD PTR -32[rax]
	aesenc	xmm0, XMMWORD PTR -16[rax]
	cmp	rdx, rax
	jne	.L9
	aesenclast	xmm0, XMMWORD PTR [rsp]
	movd	edi, xmm0
	movaps	XMMWORD PTR 16[rsp], xmm0
	call	print_num
	movdqa	xmm0, XMMWORD PTR 16[rsp]
	pextrd	edi, xmm0, 3
	call	print_num
	movdqa	xmm0, XMMWORD PTR 16[rsp]
	movdqa	xmm2, XMMWORD PTR .LC1[rip]
	lea	rax, 176[rsp]
	pxor	xmm0, XMMWORD PTR [rsp]
	.p2align 4,,10
	.p2align 3
.L10:
	aesimc	xmm1, XMMWORD PTR [rax]
	sub	rax, 16
	aesdec	xmm0, xmm1
	cmp	rbx, rax
	jne	.L10
	aesdeclast	xmm0, xmm2
	xor	edi, edi
	pcmpeqb	xmm0, XMMWORD PTR .LC2[rip]
	pmovmskb	eax, xmm0
	cmp	eax, 65535
	sete	dil
	call	print_num
	movdqa	xmm0, XMMWORD PTR .LC3[rip]
	pclmulqdq	xmm0, XMMWORD PTR [rsp], 16
	movq	rdi, xmm0
	call	print_num
	mov	eax, -1
	mov	edx, 49
	lea	rcx, .LC4[rip+1]
	.p2align 4,,10
	.p2align 3
.L11:
	add	rcx, 1
	crc32	eax, dl
	movzx	edx, BYTE PTR -1[rcx]
	test	dl, dl
	jne	.L11
	not	eax
	mov	edi, eax
	mov	rbx, rdi
	call	print_num
	mov	eax, ebx
	and	eax, 7
	mov	rdx, QWORD PTR 216[rsp]
	sub	rdx, QWORD PTR fs:40
	jne	.L19
	add	rsp, 224
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
.L19:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE664:
	.size	main, .-main
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.quad	8097560366627688448
	.quad	-1089641583808049024
	.align 16
.LC1:
	.quad	506097522914230528
	.quad	1084818905618843912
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
