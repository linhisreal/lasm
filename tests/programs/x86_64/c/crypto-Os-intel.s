# exit: 3
	.file	"crypto.c"
	.intel_syntax noprefix
	.text
	.type	print_num, @function
print_num:
.LFB657:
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
.LFE657:
	.size	print_num, .-print_num
	.type	expand, @function
expand:
.LFB658:
	.cfi_startproc
	movaps	xmm2, xmm0
	pshufd	xmm1, xmm1, 255
	pslldq	xmm2, 4
	xorps	xmm2, xmm0
	movaps	xmm0, xmm2
	pslldq	xmm0, 4
	xorps	xmm2, xmm0
	movaps	xmm0, xmm2
	pslldq	xmm0, 4
	xorps	xmm0, xmm1
	xorps	xmm0, xmm2
	ret
	.cfi_endproc
.LFE658:
	.size	expand, .-expand
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC4:
	.string	"123456789"
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB659:
	.cfi_startproc
	endbr64
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	sub	rsp, 224
	.cfi_def_cfa_offset 240
	movaps	xmm0, XMMWORD PTR .LC1[rip]
	aeskeygenassist	xmm1, XMMWORD PTR .LC1[rip], 1
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 216[rsp], rax
	xor	eax, eax
	lea	rdx, 48[rsp]
	call	expand
	aeskeygenassist	xmm1, xmm0, 2
	movaps	XMMWORD PTR 48[rsp], xmm0
	call	expand
	aeskeygenassist	xmm1, xmm0, 4
	movaps	XMMWORD PTR 64[rsp], xmm0
	call	expand
	aeskeygenassist	xmm1, xmm0, 8
	movaps	XMMWORD PTR 80[rsp], xmm0
	call	expand
	aeskeygenassist	xmm1, xmm0, 16
	movaps	XMMWORD PTR 96[rsp], xmm0
	call	expand
	aeskeygenassist	xmm1, xmm0, 32
	movaps	XMMWORD PTR 112[rsp], xmm0
	call	expand
	aeskeygenassist	xmm1, xmm0, 64
	movaps	XMMWORD PTR 128[rsp], xmm0
	call	expand
	aeskeygenassist	xmm1, xmm0, 128
	movaps	XMMWORD PTR 144[rsp], xmm0
	call	expand
	aeskeygenassist	xmm1, xmm0, 27
	movaps	XMMWORD PTR 160[rsp], xmm0
	call	expand
	aeskeygenassist	xmm1, xmm0, 54
	movaps	XMMWORD PTR 176[rsp], xmm0
	call	expand
	movaps	XMMWORD PTR [rsp], xmm0
	movaps	xmm0, XMMWORD PTR .LC0[rip]
.L9:
	aesenc	xmm0, XMMWORD PTR [rdx+rax]
	add	rax, 16
	cmp	rax, 144
	jne	.L9
	aesenclast	xmm0, XMMWORD PTR [rsp]
	movd	edi, xmm0
	movaps	XMMWORD PTR 16[rsp], xmm0
	call	print_num
	movaps	xmm0, XMMWORD PTR 16[rsp]
	pextrd	edi, xmm0, 3
	call	print_num
	movaps	xmm0, XMMWORD PTR 16[rsp]
	xor	eax, eax
	xorps	xmm0, XMMWORD PTR [rsp]
	lea	rdx, 176[rsp]
.L10:
	aesimc	xmm1, XMMWORD PTR [rdx+rax]
	sub	rax, 16
	aesdec	xmm0, xmm1
	cmp	rax, -144
	jne	.L10
	aesdeclast	xmm0, XMMWORD PTR .LC1[rip]
	xor	edi, edi
	pcmpeqb	xmm0, XMMWORD PTR .LC2[rip]
	pmovmskb	eax, xmm0
	cmp	eax, 65535
	sete	dil
	call	print_num
	movaps	xmm0, XMMWORD PTR .LC3[rip]
	pclmulqdq	xmm0, XMMWORD PTR [rsp], 16
	movq	rdi, xmm0
	call	print_num
	lea	rdx, .LC4[rip]
	or	eax, -1
.L11:
	mov	cl, BYTE PTR [rdx]
	inc	rdx
	test	cl, cl
	je	.L17
	crc32	eax, cl
	jmp	.L11
.L17:
	not	eax
	mov	edi, eax
	mov	rbx, rdi
	call	print_num
	mov	eax, ebx
	and	eax, 7
	mov	rdx, QWORD PTR 216[rsp]
	sub	rdx, QWORD PTR fs:40
	je	.L13
	call	__stack_chk_fail@PLT
.L13:
	add	rsp, 224
	.cfi_def_cfa_offset 16
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE659:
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
