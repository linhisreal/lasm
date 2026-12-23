	.file	"longdouble.c"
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
	.section	.rodata
.LC0:
	.string	"0123456789abcdef"
	.text
	.type	hex, @function
hex:
.LFB3:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 64
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -8[rbp], rax
	xor	eax, eax
	fld	TBYTE PTR 16[rbp]
	fstp	TBYTE PTR -48[rbp]
	mov	DWORD PTR -52[rbp], 0
	jmp	.L5
.L6:
	mov	eax, 9
	sub	eax, DWORD PTR -52[rbp]
	cdqe
	movzx	eax, BYTE PTR -48[rbp+rax]
	shr	al, 4
	movzx	eax, al
	mov	edx, DWORD PTR -52[rbp]
	lea	ecx, [rdx+rdx]
	cdqe
	lea	rdx, .LC0[rip]
	movzx	edx, BYTE PTR [rax+rdx]
	movsx	rax, ecx
	mov	BYTE PTR -32[rbp+rax], dl
	mov	eax, 9
	sub	eax, DWORD PTR -52[rbp]
	cdqe
	movzx	eax, BYTE PTR -48[rbp+rax]
	movzx	eax, al
	and	eax, 15
	mov	edx, eax
	mov	eax, DWORD PTR -52[rbp]
	add	eax, eax
	lea	ecx, 1[rax]
	movsx	rax, edx
	lea	rdx, .LC0[rip]
	movzx	edx, BYTE PTR [rax+rdx]
	movsx	rax, ecx
	mov	BYTE PTR -32[rbp+rax], dl
	add	DWORD PTR -52[rbp], 1
.L5:
	cmp	DWORD PTR -52[rbp], 9
	jle	.L6
	mov	BYTE PTR -12[rbp], 10
	lea	rax, -32[rbp]
	mov	esi, 21
	mov	rdi, rax
	call	print
	nop
	mov	rax, QWORD PTR -8[rbp]
	sub	rax, QWORD PTR fs:40
	je	.L7
	call	__stack_chk_fail@PLT
.L7:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE3:
	.size	hex, .-hex
	.type	poly, @function
poly:
.LFB4:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	QWORD PTR -40[rbp], rdi
	mov	DWORD PTR -44[rbp], esi
	fldz
	fstp	TBYTE PTR -16[rbp]
	mov	eax, DWORD PTR -44[rbp]
	sub	eax, 1
	mov	DWORD PTR -20[rbp], eax
	jmp	.L9
.L10:
	fld	TBYTE PTR -16[rbp]
	fld	TBYTE PTR 16[rbp]
	fmulp	st(1), st
	mov	eax, DWORD PTR -20[rbp]
	cdqe
	sal	rax, 4
	mov	rdx, rax
	mov	rax, QWORD PTR -40[rbp]
	add	rax, rdx
	fld	TBYTE PTR [rax]
	faddp	st(1), st
	fstp	TBYTE PTR -16[rbp]
	sub	DWORD PTR -20[rbp], 1
.L9:
	cmp	DWORD PTR -20[rbp], 0
	jns	.L10
	fld	TBYTE PTR -16[rbp]
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4:
	.size	poly, .-poly
	.type	root, @function
root:
.LFB5:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	fld	TBYTE PTR 16[rbp]
	fstp	TBYTE PTR -16[rbp]
	mov	DWORD PTR -20[rbp], 0
	jmp	.L13
.L14:
	fld	TBYTE PTR 16[rbp]
	fld	TBYTE PTR -16[rbp]
	fdivp	st(1), st
	fld	TBYTE PTR -16[rbp]
	faddp	st(1), st
	fld	TBYTE PTR .LC3[rip]
	fdivp	st(1), st
	fstp	TBYTE PTR -16[rbp]
	add	DWORD PTR -20[rbp], 1
.L13:
	cmp	DWORD PTR -20[rbp], 39
	jle	.L14
	fld	TBYTE PTR -16[rbp]
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE5:
	.size	root, .-root
	.type	sum, @function
sum:
.LFB6:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 240
	mov	DWORD PTR -228[rbp], edi
	mov	QWORD PTR -168[rbp], rsi
	mov	QWORD PTR -160[rbp], rdx
	mov	QWORD PTR -152[rbp], rcx
	mov	QWORD PTR -144[rbp], r8
	mov	QWORD PTR -136[rbp], r9
	test	al, al
	je	.L17
	movaps	XMMWORD PTR -128[rbp], xmm0
	movaps	XMMWORD PTR -112[rbp], xmm1
	movaps	XMMWORD PTR -96[rbp], xmm2
	movaps	XMMWORD PTR -80[rbp], xmm3
	movaps	XMMWORD PTR -64[rbp], xmm4
	movaps	XMMWORD PTR -48[rbp], xmm5
	movaps	XMMWORD PTR -32[rbp], xmm6
	movaps	XMMWORD PTR -16[rbp], xmm7
.L17:
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -184[rbp], rax
	xor	eax, eax
	fldz
	fstp	TBYTE PTR -224[rbp]
	mov	DWORD PTR -208[rbp], 8
	mov	DWORD PTR -204[rbp], 48
	lea	rax, 16[rbp]
	mov	QWORD PTR -200[rbp], rax
	lea	rax, -176[rbp]
	mov	QWORD PTR -192[rbp], rax
	jmp	.L18
.L19:
	mov	rax, QWORD PTR -200[rbp]
	add	rax, 15
	and	rax, -16
	lea	rdx, 16[rax]
	mov	QWORD PTR -200[rbp], rdx
	fld	TBYTE PTR [rax]
	fld	TBYTE PTR -224[rbp]
	faddp	st(1), st
	fstp	TBYTE PTR -224[rbp]
.L18:
	mov	eax, DWORD PTR -228[rbp]
	lea	edx, -1[rax]
	mov	DWORD PTR -228[rbp], edx
	test	eax, eax
	jne	.L19
	fld	TBYTE PTR -224[rbp]
	mov	rax, QWORD PTR -184[rbp]
	sub	rax, QWORD PTR fs:40
	je	.L21
	fstp	st(0)
	call	__stack_chk_fail@PLT
.L21:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6:
	.size	sum, .-sum
	.type	pick, @function
pick:
.LFB7:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	fld	TBYTE PTR 16[rbp]
	fld	TBYTE PTR 32[rbp]
	fcomip	st, st(1)
	fstp	st(0)
	jbe	.L28
	fld	TBYTE PTR 16[rbp]
	jmp	.L26
.L28:
	fld	TBYTE PTR 32[rbp]
.L26:
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE7:
	.size	pick, .-pick
	.type	order, @function
order:
.LFB8:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	fld	TBYTE PTR 16[rbp]
	fld	TBYTE PTR 32[rbp]
	fcomip	st, st(1)
	fstp	st(0)
	jbe	.L43
	mov	eax, -1
	jmp	.L39
.L43:
	fld	TBYTE PTR 32[rbp]
	fld	TBYTE PTR 16[rbp]
	fcomip	st, st(1)
	fstp	st(0)
	jbe	.L44
	mov	eax, 1
	jmp	.L39
.L44:
	fld	TBYTE PTR 16[rbp]
	fld	TBYTE PTR 32[rbp]
	fucomip	st, st(1)
	fstp	st(0)
	jp	.L36
	fld	TBYTE PTR 16[rbp]
	fld	TBYTE PTR 32[rbp]
	fucomip	st, st(1)
	fstp	st(0)
	jne	.L36
	mov	eax, 0
	jmp	.L39
.L36:
	mov	eax, 2
.L39:
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE8:
	.size	order, .-order
	.type	whole, @function
whole:
.LFB9:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	fld	TBYTE PTR 16[rbp]
	fnstcw	WORD PTR -2[rbp]
	movzx	eax, WORD PTR -2[rbp]
	or	ah, 12
	mov	WORD PTR -4[rbp], ax
	fldcw	WORD PTR -4[rbp]
	fistp	QWORD PTR -16[rbp]
	fldcw	WORD PTR -2[rbp]
	mov	rax, QWORD PTR -16[rbp]
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE9:
	.size	whole, .-whole
	.type	uwhole, @function
uwhole:
.LFB10:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	fld	TBYTE PTR .LC4[rip]
	fld	TBYTE PTR 16[rbp]
	fcomip	st, st(1)
	fstp	st(0)
	jnb	.L48
	fld	TBYTE PTR 16[rbp]
	fnstcw	WORD PTR -2[rbp]
	movzx	eax, WORD PTR -2[rbp]
	or	ah, 12
	mov	WORD PTR -4[rbp], ax
	fldcw	WORD PTR -4[rbp]
	fistp	QWORD PTR -16[rbp]
	fldcw	WORD PTR -2[rbp]
	mov	rdx, QWORD PTR -16[rbp]
	jmp	.L49
.L48:
	fld	TBYTE PTR 16[rbp]
	fld	TBYTE PTR .LC4[rip]
	fsubp	st(1), st
	fnstcw	WORD PTR -2[rbp]
	movzx	eax, WORD PTR -2[rbp]
	or	ah, 12
	mov	WORD PTR -4[rbp], ax
	fldcw	WORD PTR -4[rbp]
	fistp	QWORD PTR -16[rbp]
	fldcw	WORD PTR -2[rbp]
	mov	rdx, QWORD PTR -16[rbp]
	movabs	rax, -9223372036854775808
	xor	rdx, rax
.L49:
	mov	rax, rdx
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE10:
	.size	uwhole, .-uwhole
	.type	fromu, @function
fromu:
.LFB11:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	QWORD PTR -8[rbp], rdi
	fild	QWORD PTR -8[rbp]
	cmp	QWORD PTR -8[rbp], 0
	jns	.L53
	fld	TBYTE PTR .LC5[rip]
	faddp	st(1), st
.L53:
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE11:
	.size	fromu, .-fromu
	.type	narrow, @function
narrow:
.LFB12:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	fld	TBYTE PTR 16[rbp]
	fstp	QWORD PTR -8[rbp]
	movsd	xmm0, QWORD PTR -8[rbp]
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE12:
	.size	narrow, .-narrow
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
	sub	rsp, 56
	.cfi_offset 3, -24
	fld1
	fstp	TBYTE PTR -32[rbp]
	fld	TBYTE PTR .LC7[rip]
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	mov	esi, 5
	lea	rax, c.0[rip]
	mov	rdi, rax
	call	poly
	add	rsp, 16
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	call	hex
	add	rsp, 16
	fld	TBYTE PTR .LC3[rip]
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	call	root
	add	rsp, 16
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	call	hex
	add	rsp, 16
	fld	TBYTE PTR .LC8[rip]
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	fld	TBYTE PTR .LC9[rip]
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	fld	TBYTE PTR .LC10[rip]
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	fld	TBYTE PTR .LC11[rip]
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	mov	edi, 4
	mov	eax, 0
	call	sum
	add	rsp, 64
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	call	hex
	add	rsp, 16
	fld	TBYTE PTR .LC12[rip]
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	fld	TBYTE PTR .LC13[rip]
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	call	pick
	add	rsp, 32
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	call	hex
	add	rsp, 16
	fld	TBYTE PTR .LC3[rip]
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	fld1
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	call	order
	add	rsp, 32
	imul	ebx, eax, 100
	fld1
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	fld	TBYTE PTR .LC3[rip]
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	call	order
	add	rsp, 32
	mov	edx, eax
	mov	eax, edx
	sal	eax, 2
	add	eax, edx
	add	eax, eax
	add	ebx, eax
	fld	TBYTE PTR .LC14[rip]
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	fld	TBYTE PTR .LC14[rip]
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	call	order
	add	rsp, 32
	add	eax, ebx
	mov	DWORD PTR -64[rbp], eax
	fild	DWORD PTR -64[rbp]
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	call	hex
	add	rsp, 16
	fld1
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	fld	TBYTE PTR .LC15[rip]
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	call	order
	add	rsp, 32
	mov	DWORD PTR -64[rbp], eax
	fild	DWORD PTR -64[rbp]
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	call	hex
	add	rsp, 16
	fld	TBYTE PTR .LC16[rip]
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	call	whole
	add	rsp, 16
	mov	QWORD PTR -64[rbp], rax
	fild	QWORD PTR -64[rbp]
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	call	hex
	add	rsp, 16
	fld	TBYTE PTR .LC17[rip]
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	call	uwhole
	add	rsp, 16
	mov	QWORD PTR -64[rbp], rax
	fild	QWORD PTR -64[rbp]
	test	rax, rax
	jns	.L57
	fld	TBYTE PTR .LC5[rip]
	faddp	st(1), st
.L57:
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	call	hex
	add	rsp, 16
	mov	rdi, -11
	call	fromu
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	call	hex
	add	rsp, 16
	fld	TBYTE PTR .LC18[rip]
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	call	narrow
	add	rsp, 16
	movsd	QWORD PTR -64[rbp], xmm0
	fld	QWORD PTR -64[rbp]
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	call	hex
	add	rsp, 16
	fld	TBYTE PTR .LC14[rip]
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	call	root
	add	rsp, 16
	lea	rsp, -16[rsp]
	fstp	TBYTE PTR [rsp]
	call	root
	add	rsp, 16
	fld	TBYTE PTR .LC19[rip]
	fsubp	st(1), st
	fabs
	fstp	TBYTE PTR -64[rbp]
	mov	rax, QWORD PTR -64[rbp]
	mov	edx, DWORD PTR -56[rbp]
	push	rdx
	push	rax
	call	hex
	add	rsp, 16
	mov	DWORD PTR -36[rbp], 1
	jmp	.L58
.L59:
	fild	DWORD PTR -36[rbp]
	fld	TBYTE PTR -32[rbp]
	fmulp	st(1), st
	fstp	TBYTE PTR -32[rbp]
	add	DWORD PTR -36[rbp], 1
.L58:
	cmp	DWORD PTR -36[rbp], 199
	jle	.L59
	push	QWORD PTR -24[rbp]
	push	QWORD PTR -32[rbp]
	call	hex
	add	rsp, 16
	mov	eax, 0
	mov	rbx, QWORD PTR -8[rbp]
	leave
	.cfi_def_cfa 7, 8
	ret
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
	.align 16
.LC3:
	.long	0
	.long	-2147483648
	.long	16384
	.long	0
	.align 16
.LC4:
	.long	0
	.long	-2147483648
	.long	16446
	.long	0
	.align 16
.LC5:
	.long	0
	.long	-2147483648
	.long	16447
	.long	0
	.align 16
.LC7:
	.long	858993459
	.long	-1288490189
	.long	16382
	.long	0
	.align 16
.LC8:
	.long	-27947935
	.long	-776305885
	.long	29670
	.long	0
	.align 16
.LC9:
	.long	858993459
	.long	-751619277
	.long	49152
	.long	0
	.align 16
.LC10:
	.long	-858993459
	.long	-1932735284
	.long	16384
	.long	0
	.align 16
.LC11:
	.long	-858993459
	.long	-1932735284
	.long	16383
	.long	0
	.align 16
.LC12:
	.long	0
	.long	-1610612736
	.long	49152
	.long	0
	.align 16
.LC13:
	.long	0
	.long	-1073741824
	.long	16383
	.long	0
	.align 16
.LC14:
	.long	0
	.long	-1073741824
	.long	16384
	.long	0
	.align 16
.LC15:
	.long	0
	.long	-1073741824
	.long	32767
	.long	0
	.align 16
.LC16:
	.long	1879048192
	.long	-1208547571
	.long	49184
	.long	0
	.align 16
.LC17:
	.long	-824442880
	.long	-802507642
	.long	16446
	.long	0
	.align 16
.LC18:
	.long	-1431655765
	.long	-1431655766
	.long	16381
	.long	0
	.align 16
.LC19:
	.long	0
	.long	-402653184
	.long	16385
	.long	0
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
