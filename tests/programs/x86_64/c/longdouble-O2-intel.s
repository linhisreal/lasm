	.file	"longdouble.c"
	.intel_syntax noprefix
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"0123456789abcdef"
	.text
	.p2align 4
	.type	hex, @function
hex:
.LFB3:
	.cfi_startproc
	sub	rsp, 56
	.cfi_def_cfa_offset 64
	lea	r8, .LC0[rip]
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 40[rsp], rax
	xor	eax, eax
	fld	TBYTE PTR 64[rsp]
	lea	rsi, 16[rsp]
	mov	r9, rsp
	lea	rcx, 9[rsp]
	mov	rdx, rsi
	fstp	TBYTE PTR [rsp]
	.p2align 4,,10
	.p2align 3
.L2:
	movzx	eax, BYTE PTR [rcx]
	add	rdx, 2
	mov	edi, eax
	and	eax, 15
	shr	dil, 4
	movzx	eax, BYTE PTR [r8+rax]
	and	edi, 15
	movzx	edi, BYTE PTR [r8+rdi]
	mov	BYTE PTR -1[rdx], al
	mov	rax, rcx
	sub	rcx, 1
	mov	BYTE PTR -2[rdx], dil
	cmp	r9, rax
	jne	.L2
	mov	eax, 1
	mov	BYTE PTR 36[rsp], 10
	mov	edx, 21
	mov	rdi, rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR 40[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L7
	add	rsp, 56
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L7:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE3:
	.size	hex, .-hex
	.p2align 4
	.type	root, @function
root:
.LFB5:
	.cfi_startproc
	fld	TBYTE PTR 8[rsp]
	mov	eax, 40
	fld	st(0)
	fld	DWORD PTR .LC2[rip]
	.p2align 4,,10
	.p2align 3
.L9:
	fld	st(2)
	fdiv	st, st(2)
	faddp	st(2), st
	fmul	st(1), st
	sub	eax, 1
	jne	.L9
	fstp	st(0)
	fstp	st(1)
	ret
	.cfi_endproc
.LFE5:
	.size	root, .-root
	.p2align 4
	.type	order, @function
order:
.LFB8:
	.cfi_startproc
	fld	TBYTE PTR 8[rsp]
	fld	TBYTE PTR 24[rsp]
	fcomi	st, st(1)
	ja	.L13
	fxch	st(1)
	fcomi	st, st(1)
	mov	eax, 1
	jbe	.L15
	fstp	st(0)
	fstp	st(0)
	ret
.L15:
	xor	edx, edx
	fucomip	st, st(1)
	fstp	st(0)
	setp	dl
	cmove	eax, edx
	add	eax, eax
	ret
.L13:
	fstp	st(0)
	fstp	st(0)
	or	eax, -1
	ret
	.cfi_endproc
.LFE8:
	.size	order, .-order
	.p2align 4
	.type	narrow.constprop.0, @function
narrow.constprop.0:
.LFB14:
	.cfi_startproc
	movsd	xmm0, QWORD PTR .LC3[rip]
	ret
	.cfi_endproc
.LFE14:
	.size	narrow.constprop.0, .-narrow.constprop.0
	.p2align 4
	.type	fromu.constprop.0, @function
fromu.constprop.0:
.LFB15:
	.cfi_startproc
	fld	TBYTE PTR .LC4[rip]
	ret
	.cfi_endproc
.LFE15:
	.size	fromu.constprop.0, .-fromu.constprop.0
	.p2align 4
	.type	uwhole.constprop.0, @function
uwhole.constprop.0:
.LFB16:
	.cfi_startproc
	movabs	rax, -3446744073709551616
	ret
	.cfi_endproc
.LFE16:
	.size	uwhole.constprop.0, .-uwhole.constprop.0
	.p2align 4
	.type	whole.constprop.0, @function
whole.constprop.0:
.LFB17:
	.cfi_startproc
	movabs	rax, -12345678901
	ret
	.cfi_endproc
.LFE17:
	.size	whole.constprop.0, .-whole.constprop.0
	.p2align 4
	.type	pick.constprop.0, @function
pick.constprop.0:
.LFB18:
	.cfi_startproc
	fld	DWORD PTR .LC5[rip]
	ret
	.cfi_endproc
.LFE18:
	.size	pick.constprop.0, .-pick.constprop.0
	.p2align 4
	.type	sum.constprop.0, @function
sum.constprop.0:
.LFB19:
	.cfi_startproc
	sub	rsp, 40
	.cfi_def_cfa_offset 48
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	xor	eax, eax
	lea	rax, 48[rsp]
	mov	QWORD PTR 8[rsp], rax
	lea	rax, 63[rsp]
	and	rax, -16
	fld	TBYTE PTR [rax]
	fldz
	faddp	st(1), st
	fld	TBYTE PTR 16[rax]
	faddp	st(1), st
	fld	TBYTE PTR 32[rax]
	faddp	st(1), st
	fld	TBYTE PTR 48[rax]
	faddp	st(1), st
	mov	rax, QWORD PTR 24[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L24
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L24:
	.cfi_restore_state
	fstp	st(0)
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE19:
	.size	sum.constprop.0, .-sum.constprop.0
	.p2align 4
	.type	poly.constprop.0, @function
poly.constprop.0:
.LFB20:
	.cfi_startproc
	fldz
	lea	rax, c.0[rip]
	lea	rdx, -80[rax]
	fld	TBYTE PTR .LC8[rip]
	.p2align 4,,10
	.p2align 3
.L26:
	fmul	st(1), st
	sub	rax, 16
	fld	TBYTE PTR 80[rax]
	faddp	st(2), st
	cmp	rax, rdx
	jne	.L26
	fstp	st(0)
	ret
	.cfi_endproc
.LFE20:
	.size	poly.constprop.0, .-poly.constprop.0
	.section	.text.startup,"ax",@progbits
	.p2align 4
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
	sub	rsp, 16
	call	poly.constprop.0
	sub	rsp, 16
	fstp	TBYTE PTR [rsp]
	call	hex
	fld	DWORD PTR .LC10[rip]
	sub	rsp, 16
	fstp	TBYTE PTR [rsp]
	call	root
	fstp	TBYTE PTR [rsp]
	call	hex
	add	rsp, 32
	xor	eax, eax
	movabs	r8, -3228180212899171533
	movabs	r9, -8301034833169298227
	push	29670
	movabs	r10, -8301034833169298227
	movabs	rdi, -3334208383500317599
	push	rdi
	mov	edi, 4
	push	49152
	push	r8
	push	16384
	push	r9
	push	16383
	push	r10
	call	sum.constprop.0
	add	rsp, 48
	fstp	TBYTE PTR [rsp]
	call	hex
	call	pick.constprop.0
	sub	rsp, 16
	fstp	TBYTE PTR [rsp]
	call	hex
	fld	TBYTE PTR .LC18[rip]
	fstp	TBYTE PTR 16[rsp]
	fld1
	fstp	TBYTE PTR [rsp]
	call	order
	mov	ecx, eax
	fld1
	imul	ecx, ecx, 100
	fstp	TBYTE PTR 16[rsp]
	fld	TBYTE PTR .LC18[rip]
	fstp	TBYTE PTR [rsp]
	call	order
	fld	DWORD PTR .LC15[rip]
	lea	eax, [rax+rax*4]
	lea	ecx, [rcx+rax*2]
	fld	st(0)
	fstp	TBYTE PTR 16[rsp]
	fstp	TBYTE PTR [rsp]
	call	order
	pop	r11
	pop	rdx
	add	ecx, eax
	mov	DWORD PTR -16[rbp], ecx
	fild	DWORD PTR -16[rbp]
	fstp	TBYTE PTR [rsp]
	call	hex
	sub	rsp, 16
	fld1
	fstp	TBYTE PTR [rsp]
	fld	DWORD PTR .LC1[rip]
	fstp	TBYTE PTR -16[rbp]
	push	QWORD PTR -8[rbp]
	push	QWORD PTR -16[rbp]
	call	order
	pop	rcx
	pop	rsi
	mov	DWORD PTR -16[rbp], eax
	fild	DWORD PTR -16[rbp]
	fstp	TBYTE PTR [rsp]
	call	hex
	add	rsp, 32
	call	whole.constprop.0
	sub	rsp, 16
	mov	QWORD PTR -16[rbp], rax
	fild	QWORD PTR -16[rbp]
	fstp	TBYTE PTR [rsp]
	call	hex
	call	uwhole.constprop.0
	mov	QWORD PTR -16[rbp], rax
	fild	QWORD PTR -16[rbp]
	test	rax, rax
	jns	.L29
	fadd	DWORD PTR .LC16[rip]
.L29:
	sub	rsp, 16
	fstp	TBYTE PTR [rsp]
	call	hex
	add	rsp, 32
	call	fromu.constprop.0
	sub	rsp, 16
	fstp	TBYTE PTR [rsp]
	call	hex
	call	narrow.constprop.0
	sub	rsp, 16
	movsd	QWORD PTR -16[rbp], xmm0
	fld	QWORD PTR -16[rbp]
	fstp	TBYTE PTR [rsp]
	call	hex
	fld	DWORD PTR .LC15[rip]
	add	rsp, 32
	fstp	TBYTE PTR -16[rbp]
	push	QWORD PTR -8[rbp]
	push	QWORD PTR -16[rbp]
	call	root
	fstp	TBYTE PTR [rsp]
	call	root
	fsub	DWORD PTR .LC17[rip]
	fabs
	fstp	TBYTE PTR [rsp]
	call	hex
	pop	rcx
	mov	eax, 1
	pop	rsi
	fld1
	.p2align 4,,10
	.p2align 3
.L30:
	mov	DWORD PTR -16[rbp], eax
	fild	DWORD PTR -16[rbp]
	add	eax, 1
	fmulp	st(1), st
	cmp	eax, 200
	jne	.L30
	sub	rsp, 16
	fstp	TBYTE PTR [rsp]
	call	hex
	pop	rax
	xor	eax, eax
	pop	rdx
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
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC1:
	.long	2143289344
	.align 4
.LC2:
	.long	1056964608
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC3:
	.long	1431655765
	.long	1070945621
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC4:
	.long	-11
	.long	-1
	.long	16446
	.long	0
	.section	.rodata.cst4
	.align 4
.LC5:
	.long	-1071644672
	.section	.rodata.cst16
	.align 16
.LC8:
	.long	858993459
	.long	-1288490189
	.long	16382
	.long	0
	.section	.rodata.cst4
	.align 4
.LC10:
	.long	1073741824
	.align 4
.LC15:
	.long	1077936128
	.align 4
.LC16:
	.long	1602224128
	.align 4
.LC17:
	.long	1088946176
	.section	.rodata.cst16
	.align 16
.LC18:
	.long	0
	.long	-2147483648
	.long	16384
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
