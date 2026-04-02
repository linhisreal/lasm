# exit: 0
	.file	"wide.c"
	.intel_syntax noprefix
	.text
	.type	print_num, @function
print_num:
.LFB2:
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
.LFE2:
	.size	print_num, .-print_num
	.type	mix, @function
mix:
.LFB3:
	.cfi_startproc
	mov	rax, QWORD PTR h[rip]
	movabs	rdx, 1099511628211
	xor	rax, rdi
	imul	rax, rdx
	mov	QWORD PTR h[rip], rax
	jmp	print_num
	.cfi_endproc
.LFE3:
	.size	mix, .-mix
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB4:
	.cfi_startproc
	endbr64
	push	rcx
	.cfi_def_cfa_offset 16
	mov	rdi, QWORD PTR sa[rip]
	mov	rax, QWORD PTR sb[rip]
	imul	rdi, rax
	call	mix
	mov	rax, QWORD PTR sa[rip]
	mov	rcx, QWORD PTR sb[rip]
	cqo
	idiv	rcx
	mov	rdi, rax
	call	mix
	mov	rax, QWORD PTR sa[rip]
	mov	rcx, QWORD PTR sb[rip]
	cqo
	idiv	rcx
	mov	rdi, rdx
	call	mix
	mov	rax, QWORD PTR ua[rip]
	xor	edx, edx
	mov	rcx, QWORD PTR ub[rip]
	div	rcx
	mov	rdi, rax
	call	mix
	mov	rax, QWORD PTR ua[rip]
	xor	edx, edx
	mov	rcx, QWORD PTR ub[rip]
	div	rcx
	mov	rdi, rdx
	call	mix
	mov	rdi, QWORD PTR ua[rip]
	mov	rax, QWORD PTR ub[rip]
	imul	rdi, rax
	call	mix
	mov	rdi, QWORD PTR ua[rip]
	mov	ecx, DWORD PTR si[rip]
	shr	rdi, cl
	call	mix
	mov	rdi, QWORD PTR sa[rip]
	sar	rdi, 7
	call	mix
	mov	rdi, QWORD PTR ua[rip]
	sal	rdi, 13
	call	mix
	mov	rdi, QWORD PTR sa[rip]
	mov	ecx, DWORD PTR ui[rip]
	and	ecx, 31
	sar	rdi, cl
	call	mix
	mov	edi, DWORD PTR ui[rip]
	shr	edi, 3
	bsr	edi, edi
	xor	edi, 31
	call	mix
	mov	edi, DWORD PTR ui[rip]
	sal	edi, 4
	bsf	edi, edi
	call	mix
	mov	edi, DWORD PTR ui[rip]
	xor	edi, 305419896
	popcnt	edi, edi
	call	mix
	mov	rdi, QWORD PTR ua[rip]
	popcnt	rdi, rdi
	call	mix
	mov	rdi, QWORD PTR ub[rip]
	bsr	rdi, rdi
	xor	edi, 63
	call	mix
	mov	edi, DWORD PTR ui[rip]
	bswap	edi
	mov	edi, edi
	call	mix
	mov	rdi, QWORD PTR ua[rip]
	bswap	rdi
	call	mix
	movsd	xmm0, QWORD PTR d[rip]
	cvttsd2si	rdi, xmm0
	call	mix
	movsd	xmm0, QWORD PTR big[rip]
	movsd	xmm1, QWORD PTR .LC0[rip]
	comisd	xmm0, xmm1
	jnb	.L9
	cvttsd2si	rdi, xmm0
	jmp	.L10
.L9:
	subsd	xmm0, xmm1
	cvttsd2si	rdi, xmm0
	btc	rdi, 63
.L10:
	call	mix
	movsd	xmm0, QWORD PTR d[rip]
	xorps	xmm0, XMMWORD PTR .LC1[rip]
	cvttsd2si	rdi, xmm0
	mov	edi, edi
	call	mix
	movss	xmm0, DWORD PTR f[rip]
	cvttss2si	rdi, xmm0
	call	mix
	movss	xmm0, DWORD PTR f[rip]
	cvttss2si	edi, xmm0
	movsx	rdi, edi
	call	mix
	mov	rdx, QWORD PTR sa[rip]
	mov	rax, QWORD PTR ua[rip]
	cvtsi2sd	xmm0, rdx
	test	rax, rax
	js	.L11
	cvtsi2sd	xmm1, rax
	jmp	.L12
.L11:
	mov	rdx, rax
	and	eax, 1
	shr	rdx
	or	rdx, rax
	cvtsi2sd	xmm1, rdx
	addsd	xmm1, xmm1
.L12:
	addsd	xmm0, xmm1
	divsd	xmm0, QWORD PTR .LC2[rip]
	cvttsd2si	rdi, xmm0
	call	mix
	mov	eax, DWORD PTR ui[rip]
	mov	edx, DWORD PTR si[rip]
	cvtsi2ss	xmm0, rax
	cvtsi2ss	xmm1, edx
	addss	xmm0, xmm1
	cvttss2si	rdi, xmm0
	mov	edi, edi
	call	mix
	mov	rax, QWORD PTR ua[rip]
	test	rax, rax
	js	.L15
	cvtsi2ss	xmm0, rax
	jmp	.L16
.L15:
	mov	rdx, rax
	and	eax, 1
	shr	rdx
	or	rdx, rax
	cvtsi2ss	xmm0, rdx
	addss	xmm0, xmm0
.L16:
	cvttss2si	rdi, xmm0
	mov	edi, edi
	call	mix
	movsd	xmm0, QWORD PTR d[rip]
	xor	edi, edi
	movsd	xmm1, QWORD PTR big[rip]
	comisd	xmm1, xmm0
	seta	dil
	call	mix
	movss	xmm0, DWORD PTR f[rip]
	xor	edi, edi
	movsd	xmm1, QWORD PTR d[rip]
	cvtss2sd	xmm0, xmm0
	comisd	xmm0, xmm1
	seta	dil
	call	mix
	movsx	rax, DWORD PTR si[rip]
	xor	edi, edi
	mov	rdx, QWORD PTR sa[rip]
	cmp	rax, rdx
	setg	dil
	call	mix
	mov	rax, QWORD PTR ua[rip]
	xor	edi, edi
	mov	rdx, QWORD PTR sa[rip]
	cmp	rdx, rax
	setb	dil
	call	mix
	mov	rdi, QWORD PTR h[rip]
	call	print_num
	xor	eax, eax
	pop	rdx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.data
	.align 8
	.type	h, @object
	.size	h, 8
h:
	.quad	1469598103934665603
	.align 4
	.type	f, @object
	.size	f, 4
f:
	.long	1206984805
	.align 8
	.type	big, @object
	.size	big, 8
big:
	.long	1620131072
	.long	1138841828
	.align 8
	.type	d, @object
	.size	d, 8
d:
	.long	771751936
	.long	-1037994407
	.align 4
	.type	ui, @object
	.size	ui, 4
ui:
	.long	-2147483647
	.align 4
	.type	si, @object
	.size	si, 4
si:
	.long	-77
	.align 8
	.type	ub, @object
	.size	ub, 8
ub:
	.quad	74565
	.align 8
	.type	ua, @object
	.size	ua, 8
ua:
	.quad	-81985529216486896
	.align 8
	.type	sb, @object
	.size	sb, 8
sb:
	.quad	98765
	.align 8
	.type	sa, @object
	.size	sa, 8
sa:
	.quad	-1234567890123
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	0
	.long	1138753536
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC1:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.section	.rodata.cst8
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
