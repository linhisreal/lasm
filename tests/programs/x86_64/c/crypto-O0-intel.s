# exit: 3
	.file	"crypto.c"
	.intel_syntax noprefix
	.text
	.type	sys3, @function
sys3:
.LFB596:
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
.LFE596:
	.size	sys3, .-sys3
	.type	print, @function
print:
.LFB597:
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
.LFE597:
	.size	print, .-print
	.type	print_num, @function
print_num:
.LFB598:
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
.LFE598:
	.size	print_num, .-print_num
	.type	expand, @function
expand:
.LFB599:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 40
	movaps	XMMWORD PTR -144[rbp], xmm0
	movaps	XMMWORD PTR -160[rbp], xmm1
	movdqa	xmm0, XMMWORD PTR -160[rbp]
	pshufd	xmm0, xmm0, 255
	movaps	XMMWORD PTR -160[rbp], xmm0
	movdqa	xmm0, XMMWORD PTR -144[rbp]
	pslldq	xmm0, 4
	movdqa	xmm1, xmm0
	movdqa	xmm0, XMMWORD PTR -144[rbp]
	movaps	XMMWORD PTR -32[rbp], xmm0
	movaps	XMMWORD PTR -16[rbp], xmm1
	movdqa	xmm1, XMMWORD PTR -32[rbp]
	movdqa	xmm0, XMMWORD PTR -16[rbp]
	pxor	xmm0, xmm1
	movaps	XMMWORD PTR -144[rbp], xmm0
	movdqa	xmm0, XMMWORD PTR -144[rbp]
	pslldq	xmm0, 4
	movdqa	xmm1, xmm0
	movdqa	xmm0, XMMWORD PTR -144[rbp]
	movaps	XMMWORD PTR -64[rbp], xmm0
	movaps	XMMWORD PTR -48[rbp], xmm1
	movdqa	xmm1, XMMWORD PTR -64[rbp]
	movdqa	xmm0, XMMWORD PTR -48[rbp]
	pxor	xmm0, xmm1
	movaps	XMMWORD PTR -144[rbp], xmm0
	movdqa	xmm0, XMMWORD PTR -144[rbp]
	pslldq	xmm0, 4
	movdqa	xmm1, xmm0
	movdqa	xmm0, XMMWORD PTR -144[rbp]
	movaps	XMMWORD PTR -96[rbp], xmm0
	movaps	XMMWORD PTR -80[rbp], xmm1
	movdqa	xmm1, XMMWORD PTR -96[rbp]
	movdqa	xmm0, XMMWORD PTR -80[rbp]
	pxor	xmm0, xmm1
	movaps	XMMWORD PTR -144[rbp], xmm0
	movdqa	xmm0, XMMWORD PTR -144[rbp]
	movaps	XMMWORD PTR -128[rbp], xmm0
	movdqa	xmm0, XMMWORD PTR -160[rbp]
	movaps	XMMWORD PTR -112[rbp], xmm0
	movdqa	xmm1, XMMWORD PTR -128[rbp]
	movdqa	xmm0, XMMWORD PTR -112[rbp]
	pxor	xmm0, xmm1
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE599:
	.size	expand, .-expand
	.section	.rodata
.LC0:
	.string	"123456789"
	.text
	.globl	main
	.type	main, @function
main:
.LFB600:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 608
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -8[rbp], rax
	xor	eax, eax
	lea	rax, key_bytes.1[rip]
	mov	QWORD PTR -560[rbp], rax
	mov	rax, QWORD PTR -560[rbp]
	movdqu	xmm0, XMMWORD PTR [rax]
	movaps	XMMWORD PTR -192[rbp], xmm0
	movdqa	xmm0, XMMWORD PTR -192[rbp]
	aeskeygenassist	xmm1, xmm0, 1
	movdqa	xmm0, XMMWORD PTR -192[rbp]
	call	expand
	movaps	XMMWORD PTR -176[rbp], xmm0
	movdqa	xmm0, XMMWORD PTR -176[rbp]
	aeskeygenassist	xmm1, xmm0, 2
	movdqa	xmm0, XMMWORD PTR -176[rbp]
	call	expand
	movaps	XMMWORD PTR -160[rbp], xmm0
	movdqa	xmm0, XMMWORD PTR -160[rbp]
	aeskeygenassist	xmm1, xmm0, 4
	movdqa	xmm0, XMMWORD PTR -160[rbp]
	call	expand
	movaps	XMMWORD PTR -144[rbp], xmm0
	movdqa	xmm0, XMMWORD PTR -144[rbp]
	aeskeygenassist	xmm1, xmm0, 8
	movdqa	xmm0, XMMWORD PTR -144[rbp]
	call	expand
	movaps	XMMWORD PTR -128[rbp], xmm0
	movdqa	xmm0, XMMWORD PTR -128[rbp]
	aeskeygenassist	xmm1, xmm0, 16
	movdqa	xmm0, XMMWORD PTR -128[rbp]
	call	expand
	movaps	XMMWORD PTR -112[rbp], xmm0
	movdqa	xmm0, XMMWORD PTR -112[rbp]
	aeskeygenassist	xmm1, xmm0, 32
	movdqa	xmm0, XMMWORD PTR -112[rbp]
	call	expand
	movaps	XMMWORD PTR -96[rbp], xmm0
	movdqa	xmm0, XMMWORD PTR -96[rbp]
	aeskeygenassist	xmm1, xmm0, 64
	movdqa	xmm0, XMMWORD PTR -96[rbp]
	call	expand
	movaps	XMMWORD PTR -80[rbp], xmm0
	movdqa	xmm0, XMMWORD PTR -80[rbp]
	aeskeygenassist	xmm1, xmm0, 128
	movdqa	xmm0, XMMWORD PTR -80[rbp]
	call	expand
	movaps	XMMWORD PTR -64[rbp], xmm0
	movdqa	xmm0, XMMWORD PTR -64[rbp]
	aeskeygenassist	xmm1, xmm0, 27
	movdqa	xmm0, XMMWORD PTR -64[rbp]
	call	expand
	movaps	XMMWORD PTR -48[rbp], xmm0
	movdqa	xmm0, XMMWORD PTR -48[rbp]
	aeskeygenassist	xmm1, xmm0, 54
	movdqa	xmm0, XMMWORD PTR -48[rbp]
	call	expand
	movaps	XMMWORD PTR -32[rbp], xmm0
	movdqa	xmm0, XMMWORD PTR -192[rbp]
	lea	rax, plain.0[rip]
	mov	QWORD PTR -568[rbp], rax
	mov	rax, QWORD PTR -568[rbp]
	movdqu	xmm1, XMMWORD PTR [rax]
	movaps	XMMWORD PTR -464[rbp], xmm1
	movaps	XMMWORD PTR -448[rbp], xmm0
	movdqa	xmm1, XMMWORD PTR -464[rbp]
	movdqa	xmm0, XMMWORD PTR -448[rbp]
	pxor	xmm0, xmm1
	movaps	XMMWORD PTR -512[rbp], xmm0
	mov	DWORD PTR -600[rbp], 1
	jmp	.L17
.L19:
	mov	eax, DWORD PTR -600[rbp]
	cdqe
	sal	rax, 4
	add	rax, rbp
	sub	rax, 192
	movdqa	xmm0, XMMWORD PTR [rax]
	movdqa	xmm1, XMMWORD PTR -512[rbp]
	movaps	XMMWORD PTR -432[rbp], xmm1
	movaps	XMMWORD PTR -416[rbp], xmm0
	movdqa	xmm0, XMMWORD PTR -432[rbp]
	aesenc	xmm0, XMMWORD PTR -416[rbp]
	nop
	movaps	XMMWORD PTR -512[rbp], xmm0
	add	DWORD PTR -600[rbp], 1
.L17:
	cmp	DWORD PTR -600[rbp], 9
	jle	.L19
	movdqa	xmm0, XMMWORD PTR -32[rbp]
	movdqa	xmm1, XMMWORD PTR -512[rbp]
	movaps	XMMWORD PTR -352[rbp], xmm1
	movaps	XMMWORD PTR -336[rbp], xmm0
	movdqa	xmm0, XMMWORD PTR -352[rbp]
	aesenclast	xmm0, XMMWORD PTR -336[rbp]
	nop
	movaps	XMMWORD PTR -512[rbp], xmm0
	movdqa	xmm0, XMMWORD PTR -512[rbp]
	movaps	XMMWORD PTR -368[rbp], xmm0
	movdqa	xmm0, XMMWORD PTR -368[rbp]
	movd	eax, xmm0
	mov	eax, eax
	mov	rdi, rax
	call	print_num
	movdqa	xmm0, XMMWORD PTR -512[rbp]
	pextrd	eax, xmm0, 3
	mov	eax, eax
	mov	rdi, rax
	call	print_num
	movdqa	xmm0, XMMWORD PTR -32[rbp]
	movdqa	xmm1, XMMWORD PTR -512[rbp]
	movaps	XMMWORD PTR -400[rbp], xmm1
	movaps	XMMWORD PTR -384[rbp], xmm0
	movdqa	xmm1, XMMWORD PTR -400[rbp]
	movdqa	xmm0, XMMWORD PTR -384[rbp]
	pxor	xmm0, xmm1
	movaps	XMMWORD PTR -496[rbp], xmm0
	mov	DWORD PTR -596[rbp], 9
	jmp	.L23
.L26:
	mov	eax, DWORD PTR -596[rbp]
	cdqe
	sal	rax, 4
	add	rax, rbp
	sub	rax, 192
	movdqa	xmm0, XMMWORD PTR [rax]
	movaps	XMMWORD PTR -288[rbp], xmm0
	aesimc	xmm0, XMMWORD PTR -288[rbp]
	nop
	movdqa	xmm1, XMMWORD PTR -496[rbp]
	movaps	XMMWORD PTR -320[rbp], xmm1
	movaps	XMMWORD PTR -304[rbp], xmm0
	movdqa	xmm0, XMMWORD PTR -320[rbp]
	aesdec	xmm0, XMMWORD PTR -304[rbp]
	nop
	movaps	XMMWORD PTR -496[rbp], xmm0
	sub	DWORD PTR -596[rbp], 1
.L23:
	cmp	DWORD PTR -596[rbp], 0
	jg	.L26
	movdqa	xmm0, XMMWORD PTR -192[rbp]
	movdqa	xmm1, XMMWORD PTR -496[rbp]
	movaps	XMMWORD PTR -224[rbp], xmm1
	movaps	XMMWORD PTR -208[rbp], xmm0
	movdqa	xmm0, XMMWORD PTR -224[rbp]
	aesdeclast	xmm0, XMMWORD PTR -208[rbp]
	nop
	movaps	XMMWORD PTR -496[rbp], xmm0
	lea	rax, plain.0[rip]
	mov	QWORD PTR -536[rbp], rax
	mov	rax, QWORD PTR -536[rbp]
	movdqu	xmm0, XMMWORD PTR [rax]
	movdqa	xmm1, xmm0
	movdqa	xmm0, XMMWORD PTR -496[rbp]
	movaps	XMMWORD PTR -256[rbp], xmm0
	movaps	XMMWORD PTR -240[rbp], xmm1
	movdqa	xmm1, XMMWORD PTR -256[rbp]
	movdqa	xmm0, XMMWORD PTR -240[rbp]
	pcmpeqb	xmm0, xmm1
	movaps	XMMWORD PTR -272[rbp], xmm0
	movdqa	xmm0, XMMWORD PTR -272[rbp]
	pmovmskb	eax, xmm0
	cmp	eax, 65535
	sete	al
	movzx	eax, al
	mov	DWORD PTR -584[rbp], eax
	mov	eax, DWORD PTR -584[rbp]
	cdqe
	mov	rdi, rax
	call	print_num
	movdqa	xmm1, XMMWORD PTR -32[rbp]
	mov	QWORD PTR -552[rbp], 0
	mov	QWORD PTR -544[rbp], 135
	mov	rax, QWORD PTR -552[rbp]
	movq	xmm0, QWORD PTR -544[rbp]
	pinsrq	xmm0, rax, 1
	pclmulqdq	xmm0, xmm1, 16
	movaps	XMMWORD PTR -480[rbp], xmm0
	movdqa	xmm0, XMMWORD PTR -480[rbp]
	movaps	XMMWORD PTR -528[rbp], xmm0
	mov	rax, QWORD PTR -528[rbp]
	mov	rdi, rax
	call	print_num
	lea	rax, .LC0[rip]
	mov	QWORD PTR -576[rbp], rax
	mov	DWORD PTR -592[rbp], -1
	mov	DWORD PTR -588[rbp], 0
	jmp	.L33
.L35:
	mov	eax, DWORD PTR -588[rbp]
	movsx	rdx, eax
	mov	rax, QWORD PTR -576[rbp]
	add	rax, rdx
	movzx	eax, BYTE PTR [rax]
	movzx	eax, al
	mov	edx, DWORD PTR -592[rbp]
	mov	DWORD PTR -580[rbp], edx
	mov	BYTE PTR -601[rbp], al
	movzx	edx, BYTE PTR -601[rbp]
	mov	eax, DWORD PTR -580[rbp]
	crc32	eax, dl
	mov	DWORD PTR -592[rbp], eax
	add	DWORD PTR -588[rbp], 1
.L33:
	mov	eax, DWORD PTR -588[rbp]
	movsx	rdx, eax
	mov	rax, QWORD PTR -576[rbp]
	add	rax, rdx
	movzx	eax, BYTE PTR [rax]
	test	al, al
	jne	.L35
	not	DWORD PTR -592[rbp]
	mov	eax, DWORD PTR -592[rbp]
	mov	rdi, rax
	call	print_num
	mov	eax, DWORD PTR -592[rbp]
	and	eax, 7
	mov	rdx, QWORD PTR -8[rbp]
	sub	rdx, QWORD PTR fs:40
	je	.L37
	call	__stack_chk_fail@PLT
.L37:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE600:
	.size	main, .-main
	.section	.rodata
	.align 16
	.type	key_bytes.1, @object
	.size	key_bytes.1, 16
key_bytes.1:
	.string	""
	.ascii	"\001\002\003\004\005\006\007\b\t\n\013\f\r\016\017"
	.align 16
	.type	plain.0, @object
	.size	plain.0, 16
plain.0:
	.string	""
	.ascii	"\021\"3DUfw\210\231\252\273\314\335\356\377"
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
