# exit: 4
	.file	"float.c"
	.intel_syntax noprefix
	.text
	.type	sys3, @function
sys3:
.LFB0:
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
.LFE0:
	.size	sys3, .-sys3
	.type	print, @function
print:
.LFB1:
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
.LFE1:
	.size	print, .-print
	.type	print_num, @function
print_num:
.LFB2:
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
.LFE2:
	.size	print_num, .-print_num
	.data
	.align 32
	.type	dv, @object
	.size	dv, 48
dv:
	.long	0
	.long	1073217536
	.long	0
	.long	-1073610752
	.long	-1717986918
	.long	1069128089
	.long	536870912
	.long	1107468383
	.long	0
	.long	1074266112
	.long	0
	.long	0
	.align 16
	.type	fv, @object
	.size	fv, 16
fv:
	.long	1036831949
	.long	1075838976
	.long	-1057488896
	.long	981668463
	.align 16
	.type	iv, @object
	.size	iv, 24
iv:
	.quad	-7
	.quad	9007199254740993
	.quad	123456789
	.text
	.type	bits, @function
bits:
.LFB3:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	movsd	QWORD PTR -24[rbp], xmm0
	movsd	xmm0, QWORD PTR -24[rbp]
	movsd	QWORD PTR -8[rbp], xmm0
	mov	rax, QWORD PTR -8[rbp]
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE3:
	.size	bits, .-bits
	.type	fbits, @function
fbits:
.LFB4:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	movss	DWORD PTR -20[rbp], xmm0
	movss	xmm0, DWORD PTR -20[rbp]
	movss	DWORD PTR -4[rbp], xmm0
	mov	eax, DWORD PTR -4[rbp]
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4:
	.size	fbits, .-fbits
	.type	poly, @function
poly:
.LFB5:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	movsd	QWORD PTR -8[rbp], xmm0
	movsd	xmm0, QWORD PTR -8[rbp]
	addsd	xmm0, xmm0
	movsd	xmm1, QWORD PTR .LC0[rip]
	subsd	xmm0, xmm1
	movapd	xmm1, xmm0
	mulsd	xmm1, QWORD PTR -8[rbp]
	movsd	xmm0, QWORD PTR .LC1[rip]
	addsd	xmm0, xmm1
	movsd	xmm1, QWORD PTR .LC2[rip]
	divsd	xmm0, xmm1
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE5:
	.size	poly, .-poly
	.local	scaled
	.comm	scaled,64,32
	.globl	main
	.type	main, @function
main:
.LFB6:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 48
	pxor	xmm0, xmm0
	movsd	QWORD PTR -16[rbp], xmm0
	mov	DWORD PTR -40[rbp], 0
	jmp	.L14
.L15:
	mov	eax, DWORD PTR -40[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, dv[rip]
	movsd	xmm1, QWORD PTR [rdx+rax]
	mov	eax, DWORD PTR -40[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, dv[rip]
	movsd	xmm0, QWORD PTR [rdx+rax]
	mulsd	xmm0, xmm1
	movsd	xmm1, QWORD PTR -16[rbp]
	addsd	xmm0, xmm1
	movsd	QWORD PTR -16[rbp], xmm0
	add	DWORD PTR -40[rbp], 1
.L14:
	cmp	DWORD PTR -40[rbp], 4
	jle	.L15
	mov	rax, QWORD PTR -16[rbp]
	movq	xmm0, rax
	call	bits
	mov	rdi, rax
	call	print_num
	pxor	xmm0, xmm0
	movss	DWORD PTR -36[rbp], xmm0
	mov	DWORD PTR -32[rbp], 0
	jmp	.L16
.L17:
	mov	eax, DWORD PTR -32[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, fv[rip]
	movss	xmm0, DWORD PTR [rdx+rax]
	movss	xmm1, DWORD PTR .LC5[rip]
	divss	xmm0, xmm1
	movss	xmm1, DWORD PTR -36[rbp]
	addss	xmm0, xmm1
	movss	DWORD PTR -36[rbp], xmm0
	add	DWORD PTR -32[rbp], 1
.L16:
	cmp	DWORD PTR -32[rbp], 3
	jle	.L17
	mov	eax, DWORD PTR -36[rbp]
	movd	xmm0, eax
	call	fbits
	mov	eax, eax
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR dv[rip+16]
	movq	xmm0, rax
	call	poly
	movq	rax, xmm0
	movq	xmm0, rax
	call	bits
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR dv[rip+24]
	movq	xmm0, rax
	call	sqrt@PLT
	movq	rax, xmm0
	movq	xmm0, rax
	call	bits
	mov	rdi, rax
	call	print_num
	mov	eax, DWORD PTR fv[rip+4]
	movd	xmm0, eax
	call	sqrtf@PLT
	movd	eax, xmm0
	movd	xmm0, eax
	call	fbits
	mov	eax, eax
	mov	rdi, rax
	call	print_num
	movsd	xmm0, QWORD PTR dv[rip+8]
	movq	xmm1, QWORD PTR .LC6[rip]
	andpd	xmm0, xmm1
	movq	rax, xmm0
	movq	xmm0, rax
	call	bits
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR dv[rip+8]
	movsd	xmm0, QWORD PTR dv[rip]
	movapd	xmm1, xmm0
	movq	xmm0, rax
	call	fmin@PLT
	movq	rax, xmm0
	movq	xmm0, rax
	call	bits
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR dv[rip+8]
	movsd	xmm0, QWORD PTR dv[rip]
	movapd	xmm1, xmm0
	movq	xmm0, rax
	call	fmax@PLT
	movq	rax, xmm0
	movq	xmm0, rax
	call	bits
	mov	rdi, rax
	call	print_num
	movsd	xmm0, QWORD PTR dv[rip+24]
	movsd	xmm1, QWORD PTR .LC0[rip]
	divsd	xmm0, xmm1
	cvttsd2si	rax, xmm0
	mov	rdi, rax
	call	print_num
	movss	xmm0, DWORD PTR fv[rip+8]
	cvttss2si	rax, xmm0
	mov	rdi, rax
	call	print_num
	movss	xmm0, DWORD PTR fv[rip+4]
	cvttss2si	eax, xmm0
	mov	eax, eax
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR iv[rip]
	pxor	xmm2, xmm2
	cvtsi2sd	xmm2, rax
	movq	rax, xmm2
	movq	xmm0, rax
	call	bits
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR iv[rip+8]
	pxor	xmm3, xmm3
	cvtsi2ss	xmm3, rax
	movd	eax, xmm3
	movd	xmm0, eax
	call	fbits
	mov	eax, eax
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR iv[rip+16]
	pxor	xmm4, xmm4
	cvtsi2sd	xmm4, rax
	movq	rax, xmm4
	movq	xmm0, rax
	call	bits
	mov	rdi, rax
	call	print_num
	movss	xmm0, DWORD PTR fv[rip]
	pxor	xmm5, xmm5
	cvtss2sd	xmm5, xmm0
	movq	rax, xmm5
	movq	xmm0, rax
	call	bits
	mov	rdi, rax
	call	print_num
	movsd	xmm0, QWORD PTR dv[rip+16]
	pxor	xmm6, xmm6
	cvtsd2ss	xmm6, xmm0
	movd	eax, xmm6
	movd	xmm0, eax
	call	fbits
	mov	eax, eax
	mov	rdi, rax
	call	print_num
	mov	DWORD PTR -28[rbp], 0
	jmp	.L18
.L19:
	pxor	xmm1, xmm1
	cvtsi2sd	xmm1, DWORD PTR -28[rbp]
	movsd	xmm0, QWORD PTR dv[rip]
	mulsd	xmm1, xmm0
	movsd	xmm0, QWORD PTR dv[rip+32]
	addsd	xmm0, xmm1
	mov	eax, DWORD PTR -28[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, scaled[rip]
	movsd	QWORD PTR [rdx+rax], xmm0
	add	DWORD PTR -28[rbp], 1
.L18:
	cmp	DWORD PTR -28[rbp], 7
	jle	.L19
	mov	rax, QWORD PTR scaled[rip+56]
	movq	xmm0, rax
	call	bits
	mov	rdi, rax
	call	print_num
	mov	DWORD PTR -24[rbp], 0
	mov	DWORD PTR -20[rbp], 0
	jmp	.L20
.L23:
	mov	eax, DWORD PTR -20[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, dv[rip]
	movsd	xmm0, QWORD PTR [rdx+rax]
	movsd	xmm1, QWORD PTR .LC7[rip]
	comisd	xmm0, xmm1
	jbe	.L21
	add	DWORD PTR -24[rbp], 1
.L21:
	add	DWORD PTR -20[rbp], 1
.L20:
	cmp	DWORD PTR -20[rbp], 5
	jle	.L23
	movsd	xmm0, QWORD PTR dv[rip+40]
	movsd	xmm1, QWORD PTR dv[rip+40]
	divsd	xmm0, xmm1
	movsd	QWORD PTR -8[rbp], xmm0
	movsd	xmm0, QWORD PTR -8[rbp]
	ucomisd	xmm0, QWORD PTR -8[rbp]
	jnp	.L24
	add	DWORD PTR -24[rbp], 1
.L24:
	movsd	xmm0, QWORD PTR -8[rbp]
	pxor	xmm1, xmm1
	comisd	xmm0, xmm1
	ja	.L26
	pxor	xmm0, xmm0
	comisd	xmm0, QWORD PTR -8[rbp]
	ja	.L26
	pxor	xmm0, xmm0
	ucomisd	xmm0, QWORD PTR -8[rbp]
	jp	.L27
	pxor	xmm0, xmm0
	ucomisd	xmm0, QWORD PTR -8[rbp]
	jne	.L27
.L26:
	add	DWORD PTR -24[rbp], 10
.L27:
	mov	eax, DWORD PTR -24[rbp]
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6:
	.size	main, .-main
	.section	.rodata
	.align 8
.LC0:
	.long	0
	.long	1074266112
	.align 8
.LC1:
	.long	0
	.long	1071644672
	.align 8
.LC2:
	.long	0
	.long	1075576832
	.align 4
.LC5:
	.long	1077936128
	.align 16
.LC6:
	.long	-1
	.long	2147483647
	.long	0
	.long	0
	.align 8
.LC7:
	.long	0
	.long	1072693248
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
