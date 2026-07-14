	.file	"longdouble.c"
	.intel_syntax noprefix
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"0123456789abcdef"
	.text
	.type	hex, @function
hex:
.LFB3:
	.cfi_startproc
	sub	rsp, 56
	.cfi_def_cfa_offset 64
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 40[rsp], rax
	xor	eax, eax
	fld	TBYTE PTR 64[rsp]
	fstp	TBYTE PTR [rsp]
	mov	r8, rsp
	lea	rcx, 9[rsp]
	lea	rdx, 16[rsp]
	lea	rdi, .LC0[rip]
.L2:
	movzx	eax, BYTE PTR [rcx]
	mov	esi, eax
	shr	sil, 4
	and	esi, 15
	movzx	esi, BYTE PTR [rdi+rsi]
	mov	BYTE PTR [rdx], sil
	and	eax, 15
	movzx	eax, BYTE PTR [rdi+rax]
	mov	BYTE PTR 1[rdx], al
	mov	rax, rcx
	sub	rcx, 1
	add	rdx, 2
	cmp	rax, r8
	jne	.L2
	mov	BYTE PTR 36[rsp], 10
	mov	eax, 1
	lea	rsi, 16[rsp]
	mov	edx, 21
	mov	rdi, rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR 40[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L6
	add	rsp, 56
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L6:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE3:
	.size	hex, .-hex
	.type	poly, @function
poly:
.LFB4:
	.cfi_startproc
	fld	TBYTE PTR 8[rsp]
	mov	edx, esi
	sub	edx, 1
	js	.L10
	movsx	rdx, edx
	sal	rdx, 4
	lea	rax, [rdi+rdx]
	lea	rdx, -16[rdi+rdx]
	lea	ecx, -1[rsi]
	sal	rcx, 4
	sub	rdx, rcx
	fldz
.L9:
	fmul	st, st(1)
	fld	TBYTE PTR [rax]
	faddp	st(1), st
	sub	rax, 16
	cmp	rax, rdx
	jne	.L9
	fstp	st(1)
	ret
.L10:
	fstp	st(0)
	fldz
	ret
	.cfi_endproc
.LFE4:
	.size	poly, .-poly
	.type	root, @function
root:
.LFB5:
	.cfi_startproc
	fld	TBYTE PTR 8[rsp]
	fld	st(0)
	mov	eax, 40
	fld	DWORD PTR .LC4[rip]
.L13:
	fld	st(2)
	fdiv	st, st(2)
	faddp	st(2), st
	fmul	st(1), st
	sub	eax, 1
	jne	.L13
	fstp	st(0)
	fstp	st(1)
	ret
	.cfi_endproc
.LFE5:
	.size	root, .-root
	.type	pick, @function
pick:
.LFB7:
	.cfi_startproc
	fld	TBYTE PTR 8[rsp]
	fld	TBYTE PTR 24[rsp]
	fcomi	st, st(1)
	fcmovnbe	st, st(1)
	fstp	st(1)
	ret
	.cfi_endproc
.LFE7:
	.size	pick, .-pick
	.type	order, @function
order:
.LFB8:
	.cfi_startproc
	fld	TBYTE PTR 8[rsp]
	fld	TBYTE PTR 24[rsp]
	fcomi	st, st(1)
	ja	.L22
	fxch	st(1)
	mov	eax, 1
	fcomi	st, st(1)
	ja	.L24
	fucomip	st, st(1)
	fstp	st(0)
	setp	al
	movzx	eax, al
	mov	edx, 1
	cmovne	eax, edx
	add	eax, eax
	ret
.L22:
	fstp	st(0)
	fstp	st(0)
	mov	eax, -1
	jmp	.L20
.L24:
	fstp	st(0)
	fstp	st(0)
.L20:
	ret
	.cfi_endproc
.LFE8:
	.size	order, .-order
	.type	whole, @function
whole:
.LFB9:
	.cfi_startproc
	fnstcw	WORD PTR -10[rsp]
	movzx	eax, WORD PTR -10[rsp]
	or	ah, 12
	mov	WORD PTR -12[rsp], ax
	fld	TBYTE PTR 8[rsp]
	fldcw	WORD PTR -12[rsp]
	fistp	QWORD PTR -24[rsp]
	fldcw	WORD PTR -10[rsp]
	mov	rax, QWORD PTR -24[rsp]
	ret
	.cfi_endproc
.LFE9:
	.size	whole, .-whole
	.type	uwhole, @function
uwhole:
.LFB10:
	.cfi_startproc
	fld	DWORD PTR .LC5[rip]
	fld	TBYTE PTR 8[rsp]
	fcomi	st, st(1)
	fstp	st(1)
	jnb	.L27
	fnstcw	WORD PTR -10[rsp]
	movzx	eax, WORD PTR -10[rsp]
	or	ah, 12
	mov	WORD PTR -12[rsp], ax
	fldcw	WORD PTR -12[rsp]
	fistp	QWORD PTR -24[rsp]
	fldcw	WORD PTR -10[rsp]
	mov	rax, QWORD PTR -24[rsp]
	ret
.L27:
	fsub	DWORD PTR .LC5[rip]
	fnstcw	WORD PTR -10[rsp]
	movzx	eax, WORD PTR -10[rsp]
	or	ah, 12
	mov	WORD PTR -12[rsp], ax
	fldcw	WORD PTR -12[rsp]
	fistp	QWORD PTR -24[rsp]
	fldcw	WORD PTR -10[rsp]
	mov	rax, QWORD PTR -24[rsp]
	btc	rax, 63
	ret
	.cfi_endproc
.LFE10:
	.size	uwhole, .-uwhole
	.type	fromu, @function
fromu:
.LFB11:
	.cfi_startproc
	mov	QWORD PTR -16[rsp], rdi
	fild	QWORD PTR -16[rsp]
	test	rdi, rdi
	js	.L32
.L31:
	ret
.L32:
	fadd	DWORD PTR .LC6[rip]
	ret
	.cfi_endproc
.LFE11:
	.size	fromu, .-fromu
	.type	narrow, @function
narrow:
.LFB12:
	.cfi_startproc
	fld	TBYTE PTR 8[rsp]
	fstp	QWORD PTR -16[rsp]
	movsd	xmm0, QWORD PTR -16[rsp]
	ret
	.cfi_endproc
.LFE12:
	.size	narrow, .-narrow
	.type	sum, @function
sum:
.LFB6:
	.cfi_startproc
	sub	rsp, 40
	.cfi_def_cfa_offset 48
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	xor	eax, eax
	lea	rax, 48[rsp]
	mov	QWORD PTR 8[rsp], rax
	test	edi, edi
	je	.L38
	lea	edx, -1[rdi]
	fldz
.L36:
	mov	rax, QWORD PTR 8[rsp]
	add	rax, 15
	and	rax, -16
	lea	rcx, 16[rax]
	mov	QWORD PTR 8[rsp], rcx
	fld	TBYTE PTR [rax]
	faddp	st(1), st
	sub	edx, 1
	cmp	edx, -1
	jne	.L36
.L34:
	mov	rax, QWORD PTR 24[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L41
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L38:
	.cfi_restore_state
	fldz
	jmp	.L34
.L41:
	fstp	st(0)
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE6:
	.size	sum, .-sum
	.globl	main
	.type	main, @function
main:
.LFB13:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	rbx
	sub	rsp, 24
	.cfi_offset 3, -24
	push	16382
	push	858993459
	mov	DWORD PTR 4[rsp], -1288490189
	mov	esi, 5
	lea	rdi, c.0[rip]
	call	poly
	fstp	TBYTE PTR [rsp]
	call	hex
	fld	DWORD PTR .LC9[rip]
	fstp	TBYTE PTR -32[rbp]
	push	QWORD PTR -24[rbp]
	push	QWORD PTR -32[rbp]
	call	root
	fstp	TBYTE PTR [rsp]
	call	hex
	add	rsp, 32
	push	29670
	push	-27947935
	mov	DWORD PTR 4[rsp], -776305885
	push	49152
	push	858993459
	mov	DWORD PTR 4[rsp], -751619277
	push	16384
	push	-858993459
	mov	DWORD PTR 4[rsp], -1932735284
	push	16383
	push	-858993459
	mov	DWORD PTR 4[rsp], -1932735284
	mov	edi, 4
	mov	eax, 0
	call	sum
	add	rsp, 48
	fstp	TBYTE PTR [rsp]
	call	hex
	fld	DWORD PTR .LC14[rip]
	fstp	TBYTE PTR -32[rbp]
	push	QWORD PTR -24[rbp]
	push	QWORD PTR -32[rbp]
	fld	DWORD PTR .LC15[rip]
	fstp	TBYTE PTR -32[rbp]
	push	QWORD PTR -24[rbp]
	push	QWORD PTR -32[rbp]
	call	pick
	add	rsp, 16
	fstp	TBYTE PTR [rsp]
	call	hex
	add	rsp, 32
	fld	DWORD PTR .LC9[rip]
	fstp	TBYTE PTR -32[rbp]
	push	QWORD PTR -24[rbp]
	push	QWORD PTR -32[rbp]
	fld1
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	call	order
	add	rsp, 16
	mov	ebx, eax
	fld1
	fstp	TBYTE PTR [rsp]
	push	QWORD PTR -24[rbp]
	push	QWORD PTR -32[rbp]
	call	order
	imul	ebx, ebx, 100
	lea	eax, [rax+rax*4]
	lea	ebx, [rbx+rax*2]
	fld	DWORD PTR .LC16[rip]
	fld	st(0)
	fstp	TBYTE PTR 16[rsp]
	fstp	TBYTE PTR [rsp]
	call	order
	add	rsp, 16
	add	ebx, eax
	mov	DWORD PTR -32[rbp], ebx
	fild	DWORD PTR -32[rbp]
	fstp	TBYTE PTR [rsp]
	call	hex
	fld1
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	fld	DWORD PTR .LC1[rip]
	fstp	TBYTE PTR -32[rbp]
	push	QWORD PTR -24[rbp]
	push	QWORD PTR -32[rbp]
	call	order
	add	rsp, 16
	mov	DWORD PTR -32[rbp], eax
	fild	DWORD PTR -32[rbp]
	fstp	TBYTE PTR [rsp]
	call	hex
	add	rsp, 32
	fld	QWORD PTR .LC17[rip]
	fstp	TBYTE PTR -32[rbp]
	push	QWORD PTR -24[rbp]
	push	QWORD PTR -32[rbp]
	call	whole
	mov	QWORD PTR -32[rbp], rax
	fild	QWORD PTR -32[rbp]
	fstp	TBYTE PTR [rsp]
	call	hex
	fld	QWORD PTR .LC18[rip]
	fstp	TBYTE PTR -32[rbp]
	push	QWORD PTR -24[rbp]
	push	QWORD PTR -32[rbp]
	call	uwhole
	add	rsp, 16
	mov	QWORD PTR -32[rbp], rax
	fild	QWORD PTR -32[rbp]
	test	rax, rax
	js	.L47
.L43:
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	call	hex
	add	rsp, 32
	mov	rdi, -11
	call	fromu
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	call	hex
	push	16381
	push	-1431655765
	mov	DWORD PTR 4[rsp], -1431655766
	call	narrow
	movsd	QWORD PTR -32[rbp], xmm0
	fld	QWORD PTR -32[rbp]
	fstp	TBYTE PTR [rsp]
	call	hex
	add	rsp, 32
	fld	DWORD PTR .LC16[rip]
	fstp	TBYTE PTR -32[rbp]
	push	QWORD PTR -24[rbp]
	push	QWORD PTR -32[rbp]
	call	root
	fstp	TBYTE PTR [rsp]
	call	root
	fsub	DWORD PTR .LC20[rip]
	fabs
	fstp	TBYTE PTR [rsp]
	call	hex
	add	rsp, 16
	mov	eax, 1
	fld1
.L44:
	mov	DWORD PTR -32[rbp], eax
	fild	DWORD PTR -32[rbp]
	fmulp	st(1), st
	add	eax, 1
	cmp	eax, 200
	jne	.L44
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	call	hex
	add	rsp, 16
	mov	eax, 0
	mov	rbx, QWORD PTR -8[rbp]
	leave
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
.L47:
	.cfi_restore_state
	fadd	DWORD PTR .LC6[rip]
	jmp	.L43
	.cfi_endproc
.LFE13:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	c.0, @object
	.size	c.0, 80
c.0:
	.long	0
	.long	-2147483648
	.long	16383
	.long	0
	.long	0
	.long	-2147483648
	.long	49150
	.long	0
	.long	-1431655767
	.long	-1431655766
	.long	16381
	.long	0
	.long	0
	.long	-2147483648
	.long	49149
	.long	0
	.long	-858993459
	.long	-858993460
	.long	16380
	.long	0
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC1:
	.long	2143289344
	.align 4
.LC4:
	.long	1056964608
	.align 4
.LC5:
	.long	1593835520
	.align 4
.LC6:
	.long	1602224128
	.align 4
.LC9:
	.long	1073741824
	.align 4
.LC14:
	.long	-1071644672
	.align 4
.LC15:
	.long	1069547520
	.align 4
.LC16:
	.long	1077936128
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC17:
	.long	-508690432
	.long	-1039728928
	.align 8
.LC18:
	.long	-1864770688
	.long	1139410262
	.section	.rodata.cst4
	.align 4
.LC20:
	.long	1088946176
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
