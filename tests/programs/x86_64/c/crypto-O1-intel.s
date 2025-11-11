# exit: 3
	.file	"crypto.c"
	.intel_syntax noprefix
	.text
	.type	print_num, @function
print_num:
.LFB662:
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
.LFE662:
	.size	print_num, .-print_num
	.type	expand, @function
expand:
.LFB663:
	.cfi_startproc
	pshufd	xmm1, xmm1, 255
	movdqa	xmm2, xmm0
	pslldq	xmm2, 4
	pxor	xmm2, xmm0
	movdqa	xmm0, xmm2
	pslldq	xmm0, 4
	pxor	xmm2, xmm0
	movdqa	xmm0, xmm2
	pslldq	xmm0, 4
	pxor	xmm0, xmm1
	pxor	xmm0, xmm2
	ret
	.cfi_endproc
.LFE663:
	.size	expand, .-expand
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC4:
	.string	"123456789"
	.text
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
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 216[rsp], rax
	xor	eax, eax
	movdqa	xmm0, XMMWORD PTR .LC1[rip]
	movaps	XMMWORD PTR 32[rsp], xmm0
	aeskeygenassist	xmm1, xmm0, 1
	call	expand
	movaps	XMMWORD PTR 48[rsp], xmm0
	aeskeygenassist	xmm1, xmm0, 2
	call	expand
	movaps	XMMWORD PTR 64[rsp], xmm0
	aeskeygenassist	xmm1, xmm0, 4
	call	expand
	movaps	XMMWORD PTR 80[rsp], xmm0
	aeskeygenassist	xmm1, xmm0, 8
	call	expand
	movaps	XMMWORD PTR 96[rsp], xmm0
	aeskeygenassist	xmm1, xmm0, 16
	call	expand
	movaps	XMMWORD PTR 112[rsp], xmm0
	aeskeygenassist	xmm1, xmm0, 32
	call	expand
	movaps	XMMWORD PTR 128[rsp], xmm0
	aeskeygenassist	xmm1, xmm0, 64
	call	expand
	movaps	XMMWORD PTR 144[rsp], xmm0
	aeskeygenassist	xmm1, xmm0, 128
	call	expand
	movaps	XMMWORD PTR 160[rsp], xmm0
	aeskeygenassist	xmm1, xmm0, 27
	call	expand
	movaps	XMMWORD PTR 176[rsp], xmm0
	aeskeygenassist	xmm1, xmm0, 54
	call	expand
	movaps	XMMWORD PTR [rsp], xmm0
	movaps	XMMWORD PTR 192[rsp], xmm0
	lea	rbx, 32[rsp]
	lea	rax, 48[rsp]
	lea	rdx, 192[rsp]
	movdqa	xmm0, XMMWORD PTR .LC0[rip]
.L9:
	aesenc	xmm0, XMMWORD PTR [rax]
	add	rax, 16
	cmp	rax, rdx
	jne	.L9
	aesenclast	xmm0, XMMWORD PTR [rsp]
	movaps	XMMWORD PTR 16[rsp], xmm0
	movd	edi, xmm0
	call	print_num
	movdqa	xmm5, XMMWORD PTR 16[rsp]
	pextrd	edi, xmm5, 3
	call	print_num
	movdqa	xmm0, XMMWORD PTR 16[rsp]
	pxor	xmm0, XMMWORD PTR [rsp]
	lea	rax, 176[rsp]
.L10:
	aesimc	xmm1, XMMWORD PTR [rax]
	aesdec	xmm0, xmm1
	sub	rax, 16
	cmp	rax, rbx
	jne	.L10
	aesdeclast	xmm0, XMMWORD PTR .LC1[rip]
	pcmpeqb	xmm0, XMMWORD PTR .LC2[rip]
	pmovmskb	eax, xmm0
	cmp	eax, 65535
	sete	dil
	movzx	edi, dil
	call	print_num
	movdqa	xmm0, XMMWORD PTR .LC3[rip]
	pclmulqdq	xmm0, XMMWORD PTR [rsp], 16
	movq	rdi, xmm0
	call	print_num
	lea	rcx, .LC4[rip+1]
	mov	eax, -1
	mov	edx, 49
.L11:
	crc32	eax, dl
	add	rcx, 1
	movzx	edx, BYTE PTR -1[rcx]
	test	dl, dl
	jne	.L11
	not	eax
	mov	ebx, eax
	mov	edi, eax
	call	print_num
	mov	eax, ebx
	and	eax, 7
	mov	rdx, QWORD PTR 216[rsp]
	sub	rdx, QWORD PTR fs:40
	jne	.L17
	add	rsp, 224
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
.L17:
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
