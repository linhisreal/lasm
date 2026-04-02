# exit: 0
	.file	"wide.c"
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
	.align 8
	.type	sa, @object
	.size	sa, 8
sa:
	.quad	-1234567890123
	.align 8
	.type	sb, @object
	.size	sb, 8
sb:
	.quad	98765
	.align 8
	.type	ua, @object
	.size	ua, 8
ua:
	.quad	-81985529216486896
	.align 8
	.type	ub, @object
	.size	ub, 8
ub:
	.quad	74565
	.align 4
	.type	si, @object
	.size	si, 4
si:
	.long	-77
	.align 4
	.type	ui, @object
	.size	ui, 4
ui:
	.long	-2147483647
	.align 8
	.type	d, @object
	.size	d, 8
d:
	.long	771751936
	.long	-1037994407
	.align 8
	.type	big, @object
	.size	big, 8
big:
	.long	1620131072
	.long	1138841828
	.align 4
	.type	f, @object
	.size	f, 4
f:
	.long	1206984805
	.align 8
	.type	h, @object
	.size	h, 8
h:
	.quad	1469598103934665603
	.text
	.type	mix, @function
mix:
.LFB3:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 16
	mov	QWORD PTR -8[rbp], rdi
	mov	rax, QWORD PTR h[rip]
	xor	rax, QWORD PTR -8[rbp]
	movabs	rdx, 1099511628211
	imul	rax, rdx
	mov	QWORD PTR h[rip], rax
	mov	rax, QWORD PTR -8[rbp]
	mov	rdi, rax
	call	print_num
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE3:
	.size	mix, .-mix
	.globl	main
	.type	main, @function
main:
.LFB4:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 16
	mov	rdx, QWORD PTR sa[rip]
	mov	rax, QWORD PTR sb[rip]
	imul	rax, rdx
	mov	rdi, rax
	call	mix
	mov	rax, QWORD PTR sa[rip]
	mov	rsi, QWORD PTR sb[rip]
	cqo
	idiv	rsi
	mov	rdi, rax
	call	mix
	mov	rax, QWORD PTR sa[rip]
	mov	rsi, QWORD PTR sb[rip]
	cqo
	idiv	rsi
	mov	rcx, rdx
	mov	rax, rcx
	mov	rdi, rax
	call	mix
	mov	rax, QWORD PTR ua[rip]
	mov	rsi, QWORD PTR ub[rip]
	mov	edx, 0
	div	rsi
	mov	rdi, rax
	call	mix
	mov	rax, QWORD PTR ua[rip]
	mov	rsi, QWORD PTR ub[rip]
	mov	edx, 0
	div	rsi
	mov	rcx, rdx
	mov	rax, rcx
	mov	rdi, rax
	call	mix
	mov	rdx, QWORD PTR ua[rip]
	mov	rax, QWORD PTR ub[rip]
	imul	rax, rdx
	mov	rdi, rax
	call	mix
	mov	rdx, QWORD PTR ua[rip]
	mov	eax, DWORD PTR si[rip]
	and	eax, 63
	mov	ecx, eax
	shr	rdx, cl
	mov	rax, rdx
	mov	rdi, rax
	call	mix
	mov	rax, QWORD PTR sa[rip]
	sar	rax, 7
	mov	rdi, rax
	call	mix
	mov	rax, QWORD PTR ua[rip]
	sal	rax, 13
	mov	rdi, rax
	call	mix
	mov	rdx, QWORD PTR sa[rip]
	mov	eax, DWORD PTR ui[rip]
	and	eax, 31
	mov	ecx, eax
	sar	rdx, cl
	mov	rax, rdx
	mov	rdi, rax
	call	mix
	mov	eax, DWORD PTR ui[rip]
	shr	eax, 3
	bsr	eax, eax
	xor	eax, 31
	cdqe
	mov	rdi, rax
	call	mix
	mov	eax, DWORD PTR ui[rip]
	sal	eax, 4
	rep bsf	eax, eax
	cdqe
	mov	rdi, rax
	call	mix
	mov	eax, DWORD PTR ui[rip]
	xor	eax, 305419896
	popcnt	eax, eax
	cdqe
	mov	rdi, rax
	call	mix
	mov	rax, QWORD PTR ua[rip]
	popcnt	rax, rax
	cdqe
	mov	rdi, rax
	call	mix
	mov	rax, QWORD PTR ub[rip]
	bsr	rax, rax
	xor	rax, 63
	cdqe
	mov	rdi, rax
	call	mix
	mov	eax, DWORD PTR ui[rip]
	bswap	eax
	mov	eax, eax
	mov	rdi, rax
	call	mix
	mov	rax, QWORD PTR ua[rip]
	bswap	rax
	mov	rdi, rax
	call	mix
	movsd	xmm0, QWORD PTR d[rip]
	cvttsd2si	rax, xmm0
	mov	rdi, rax
	call	mix
	movsd	xmm0, QWORD PTR big[rip]
	comisd	xmm0, QWORD PTR .LC0[rip]
	jnb	.L9
	cvttsd2si	rax, xmm0
	jmp	.L10
.L9:
	movsd	xmm1, QWORD PTR .LC0[rip]
	subsd	xmm0, xmm1
	cvttsd2si	rax, xmm0
	movabs	rdx, -9223372036854775808
	xor	rax, rdx
.L10:
	mov	rdi, rax
	call	mix
	movsd	xmm0, QWORD PTR d[rip]
	movq	xmm1, QWORD PTR .LC1[rip]
	xorpd	xmm0, xmm1
	cvttsd2si	rax, xmm0
	mov	eax, eax
	mov	rdi, rax
	call	mix
	movss	xmm0, DWORD PTR f[rip]
	cvttss2si	rax, xmm0
	mov	rdi, rax
	call	mix
	movss	xmm0, DWORD PTR f[rip]
	cvttss2si	eax, xmm0
	cdqe
	mov	rdi, rax
	call	mix
	mov	rax, QWORD PTR sa[rip]
	pxor	xmm1, xmm1
	cvtsi2sd	xmm1, rax
	mov	rax, QWORD PTR ua[rip]
	test	rax, rax
	js	.L11
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, rax
	jmp	.L12
.L11:
	mov	rdx, rax
	shr	rdx
	and	eax, 1
	or	rdx, rax
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, rdx
	addsd	xmm0, xmm0
.L12:
	addsd	xmm0, xmm1
	movsd	QWORD PTR -8[rbp], xmm0
	movsd	xmm0, QWORD PTR -8[rbp]
	movsd	xmm1, QWORD PTR .LC2[rip]
	divsd	xmm0, xmm1
	cvttsd2si	rax, xmm0
	mov	rdi, rax
	call	mix
	mov	eax, DWORD PTR ui[rip]
	mov	eax, eax
	test	rax, rax
	js	.L13
	pxor	xmm0, xmm0
	cvtsi2ss	xmm0, rax
	jmp	.L14
.L13:
	mov	rdx, rax
	shr	rdx
	and	eax, 1
	or	rdx, rax
	pxor	xmm0, xmm0
	cvtsi2ss	xmm0, rdx
	addss	xmm0, xmm0
.L14:
	mov	eax, DWORD PTR si[rip]
	pxor	xmm1, xmm1
	cvtsi2ss	xmm1, eax
	addss	xmm0, xmm1
	movss	DWORD PTR -12[rbp], xmm0
	movss	xmm0, DWORD PTR -12[rbp]
	cvttss2si	rax, xmm0
	mov	eax, eax
	mov	rdi, rax
	call	mix
	mov	rax, QWORD PTR ua[rip]
	test	rax, rax
	js	.L15
	pxor	xmm0, xmm0
	cvtsi2ss	xmm0, rax
	jmp	.L16
.L15:
	mov	rdx, rax
	shr	rdx
	and	eax, 1
	or	rdx, rax
	pxor	xmm0, xmm0
	cvtsi2ss	xmm0, rdx
	addss	xmm0, xmm0
.L16:
	cvttss2si	rax, xmm0
	mov	eax, eax
	mov	rdi, rax
	call	mix
	movsd	xmm1, QWORD PTR d[rip]
	movsd	xmm0, QWORD PTR big[rip]
	comisd	xmm0, xmm1
	seta	al
	movzx	eax, al
	mov	rdi, rax
	call	mix
	movss	xmm0, DWORD PTR f[rip]
	cvtss2sd	xmm0, xmm0
	movsd	xmm1, QWORD PTR d[rip]
	comisd	xmm0, xmm1
	seta	al
	movzx	eax, al
	mov	rdi, rax
	call	mix
	mov	eax, DWORD PTR si[rip]
	movsx	rdx, eax
	mov	rax, QWORD PTR sa[rip]
	cmp	rdx, rax
	setg	al
	movzx	eax, al
	mov	rdi, rax
	call	mix
	mov	rax, QWORD PTR ua[rip]
	mov	rdx, QWORD PTR sa[rip]
	cmp	rdx, rax
	setb	al
	movzx	eax, al
	mov	rdi, rax
	call	mix
	mov	rax, QWORD PTR h[rip]
	mov	rdi, rax
	call	print_num
	mov	eax, 0
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.section	.rodata
	.align 8
.LC0:
	.long	0
	.long	1138753536
	.align 16
.LC1:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.align 8
.LC2:
	.long	0
	.long	1093567616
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
