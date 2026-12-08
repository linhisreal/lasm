# exit: 4
	.file	"blockmatch.c"
	.intel_syntax noprefix
	.text
	.type	sys3, @function
sys3:
.LFB591:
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
.LFE591:
	.size	sys3, .-sys3
	.type	print, @function
print:
.LFB592:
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
.LFE592:
	.size	print, .-print
	.type	print_num, @function
print_num:
.LFB593:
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
.LFE593:
	.size	print_num, .-print_num
	.section	.rodata
	.align 32
	.type	frame, @object
	.size	frame, 64
frame:
	.ascii	"\f\310%[\005\214B\022\372\003M\201,\276\b=c\027\264\007\227 "
	.ascii	"\322X\016\2527\357\002xI.\205\t\336@\021e\365\036\236Q\006\305"
	.ascii	"1q\032\246G\353\004\217:\275\013a\326#|O\242\001\3174"
	.text
	.globl	main
	.type	main, @function
main:
.LFB594:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	add	rsp, -128
	lea	rax, block.0[rip]
	mov	eax, DWORD PTR [rax]
	mov	DWORD PTR -108[rbp], eax
	mov	DWORD PTR -104[rbp], 0
	mov	DWORD PTR -100[rbp], 0
	mov	DWORD PTR -96[rbp], 0
	mov	eax, DWORD PTR -108[rbp]
	mov	DWORD PTR -92[rbp], eax
	mov	eax, DWORD PTR -104[rbp]
	movd	xmm0, DWORD PTR -100[rbp]
	movdqa	xmm1, xmm0
	pinsrd	xmm1, eax, 1
	mov	eax, DWORD PTR -96[rbp]
	movd	xmm0, DWORD PTR -92[rbp]
	pinsrd	xmm0, eax, 1
	punpcklqdq	xmm0, xmm1
	nop
	movaps	XMMWORD PTR -80[rbp], xmm0
	mov	DWORD PTR -124[rbp], -1
	mov	DWORD PTR -120[rbp], 0
	mov	DWORD PTR -116[rbp], 0
	jmp	.L10
.L14:
	mov	eax, DWORD PTR -116[rbp]
	cdqe
	lea	rdx, frame[rip]
	add	rax, rdx
	mov	QWORD PTR -88[rbp], rax
	mov	rax, QWORD PTR -88[rbp]
	movdqu	xmm0, XMMWORD PTR [rax]
	movaps	XMMWORD PTR -64[rbp], xmm0
	movdqa	xmm1, XMMWORD PTR -80[rbp]
	movdqa	xmm0, XMMWORD PTR -64[rbp]
	mpsadbw	xmm0, xmm1, 0
	movaps	XMMWORD PTR -48[rbp], xmm0
	movdqa	xmm0, XMMWORD PTR -48[rbp]
	movaps	XMMWORD PTR -16[rbp], xmm0
	movdqa	xmm0, XMMWORD PTR -16[rbp]
	phminposuw	xmm0, xmm0
	movaps	XMMWORD PTR -32[rbp], xmm0
	movdqa	xmm0, XMMWORD PTR -32[rbp]
	pextrw	eax, xmm0, 0
	movzx	eax, ax
	mov	DWORD PTR -112[rbp], eax
	mov	eax, DWORD PTR -112[rbp]
	cmp	eax, DWORD PTR -124[rbp]
	jnb	.L13
	mov	eax, DWORD PTR -112[rbp]
	mov	DWORD PTR -124[rbp], eax
	movdqa	xmm0, XMMWORD PTR -32[rbp]
	pextrw	eax, xmm0, 1
	movzx	edx, ax
	mov	eax, DWORD PTR -116[rbp]
	add	eax, edx
	mov	DWORD PTR -120[rbp], eax
.L13:
	add	DWORD PTR -116[rbp], 8
.L10:
	cmp	DWORD PTR -116[rbp], 53
	jle	.L14
	mov	eax, DWORD PTR -120[rbp]
	mov	rdi, rax
	call	print_num
	mov	eax, DWORD PTR -124[rbp]
	mov	rdi, rax
	call	print_num
	mov	eax, DWORD PTR -120[rbp]
	and	eax, 7
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE594:
	.size	main, .-main
	.section	.rodata
	.type	block.0, @object
	.size	block.0, 4
block.0:
	.ascii	"\224#\322T"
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
