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
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	lea	rdx, .LC0[rip]
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 72
	.cfi_def_cfa_offset 128
	mov	rcx, QWORD PTR 128[rsp]
	mov	rsi, QWORD PTR 136[rsp]
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 56[rsp], rax
	xor	eax, eax
	mov	r10, rcx
	mov	rax, rsi
	mov	rdi, rcx
	mov	r13, rcx
	shr	r10, 40
	movzx	eax, ah
	shr	rdi, 32
	mov	r8, rcx
	mov	r11d, r10d
	mov	r9, rax
	mov	rax, rcx
	and	r10d, 15
	shr	r11b, 4
	shr	rax, 48
	mov	QWORD PTR 16[rsp], r10
	mov	ebp, r9d
	mov	rbx, r11
	mov	r11d, edi
	mov	r15d, eax
	and	eax, 15
	shr	r11b, 4
	shr	r15b, 4
	movzx	eax, BYTE PTR [rdx+rax]
	and	ebx, 15
	mov	r10d, r11d
	and	r15d, 15
	shr	r8, 16
	mov	QWORD PTR [rsp], rbx
	mov	r11, r10
	movzx	r15d, BYTE PTR [rdx+r15]
	shr	r13, 56
	mov	r12d, esi
	and	r11d, 15
	and	r13d, 15
	mov	ebx, r8d
	sal	rax, 8
	mov	QWORD PTR 24[rsp], r11
	mov	r11, rcx
	movzx	r13d, BYTE PTR [rdx+r13]
	mov	r14, rcx
	shr	bpl, 4
	shr	r12b, 4
	mov	r10d, ecx
	or	rax, r15
	shr	r11, 24
	shr	bl, 4
	and	ebp, 15
	and	r9d, 15
	and	r12d, 15
	and	esi, 15
	shr	r14, 60
	and	r11d, 15
	shr	r10d, 28
	and	ebx, 15
	and	r8d, 15
	and	edi, 15
	sal	rax, 8
	or	rax, r13
	movzx	r13d, BYTE PTR [rdx+r14]
	sal	rax, 8
	or	rax, r13
	movzx	r13d, BYTE PTR [rdx+rsi]
	sal	rax, 8
	mov	rsi, rax
	movzx	eax, BYTE PTR [rdx+r12]
	or	rsi, r13
	sal	rsi, 8
	or	rsi, rax
	movzx	eax, BYTE PTR [rdx+r9]
	movzx	r9d, BYTE PTR [rdx+rbp]
	sal	rsi, 8
	or	rsi, rax
	movzx	eax, BYTE PTR [rdx+r8]
	movzx	r8d, BYTE PTR [rdx+rbx]
	sal	rsi, 8
	sal	rax, 8
	or	rsi, r9
	or	rax, r8
	movzx	r8d, BYTE PTR [rdx+r11]
	sal	rax, 8
	or	rax, r8
	movzx	r8d, BYTE PTR [rdx+r10]
	movzx	edi, BYTE PTR [rdx+rdi]
	mov	BYTE PTR 52[rsp], 10
	sal	rax, 8
	mov	r11, QWORD PTR 24[rsp]
	mov	r10, QWORD PTR 16[rsp]
	or	rax, r8
	mov	rbx, QWORD PTR [rsp]
	mov	r8d, ecx
	mov	QWORD PTR [rsp], rsi
	sal	rax, 8
	shr	r8b, 4
	or	rax, rdi
	movzx	edi, BYTE PTR [rdx+r11]
	and	r8d, 15
	sal	rax, 8
	or	rax, rdi
	movzx	edi, BYTE PTR [rdx+r10]
	sal	rax, 8
	or	rax, rdi
	movzx	edi, BYTE PTR [rdx+rbx]
	sal	rax, 8
	or	rax, rdi
	mov	QWORD PTR 8[rsp], rax
	movzx	eax, ch
	and	ecx, 15
	movdqa	xmm0, XMMWORD PTR [rsp]
	mov	edi, eax
	mov	rsi, rax
	movzx	eax, BYTE PTR [rdx+rcx]
	movzx	ecx, BYTE PTR [rdx+r8]
	shr	dil, 4
	and	esi, 15
	movaps	XMMWORD PTR 32[rsp], xmm0
	and	edi, 15
	sal	eax, 8
	or	eax, ecx
	movzx	ecx, BYTE PTR [rdx+rsi]
	movzx	edx, BYTE PTR [rdx+rdi]
	lea	rsi, 32[rsp]
	sal	eax, 8
	or	eax, ecx
	sal	eax, 8
	or	eax, edx
	mov	edx, 21
	mov	DWORD PTR 48[rsp], eax
	mov	eax, 1
	mov	rdi, rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR 56[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L5
	add	rsp, 72
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
.L5:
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
	fld	DWORD PTR .LC1[rip]
	.p2align 4,,10
	.p2align 3
.L7:
	fld	st(2)
	fdiv	st, st(2)
	faddp	st(2), st
	fmul	st(1), st
	sub	eax, 1
	jne	.L7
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
	ja	.L11
	fxch	st(1)
	fcomi	st, st(1)
	mov	eax, 1
	jbe	.L13
	fstp	st(0)
	fstp	st(0)
	ret
.L13:
	xor	edx, edx
	fucomip	st, st(1)
	fstp	st(0)
	setp	dl
	cmove	eax, edx
	add	eax, eax
	ret
.L11:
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
	jne	.L22
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L22:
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
	fld	TBYTE PTR .LC8[rip]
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
	fld	DWORD PTR .LC2[rip]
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
	jns	.L25
	fadd	DWORD PTR .LC16[rip]
.L25:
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
.L26:
	mov	DWORD PTR -16[rbp], eax
	fild	DWORD PTR -16[rbp]
	add	eax, 1
	fmulp	st(1), st
	cmp	eax, 200
	jne	.L26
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
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC1:
	.long	1056964608
	.align 4
.LC2:
	.long	2143289344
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
	.long	1439902102
	.long	-963776345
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
