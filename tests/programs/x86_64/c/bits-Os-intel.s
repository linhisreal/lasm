# exit: 0
	.file	"bits.c"
	.intel_syntax noprefix
	.text
	.type	mix, @function
mix:
.LFB3:
	.cfi_startproc
	xor	rdi, QWORD PTR h[rip]
	movabs	rax, 1099511628211
	imul	rdi, rax
	mov	QWORD PTR h[rip], rdi
	ret
	.cfi_endproc
.LFE3:
	.size	mix, .-mix
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB5:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	xor	ebx, ebx
	sub	rsp, 40
	.cfi_def_cfa_offset 64
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	xor	eax, eax
.L8:
	lea	rdi, values[rip]
	movsx	rax, ebx
	mov	ecx, ebx
	inc	ebx
	mov	rsi, QWORD PTR [rdi+rax*8]
	mov	eax, ebx
	mov	r8d, 6
	cdq
	idiv	r8d
	mov	eax, ecx
	movsx	rdx, edx
	mov	r10, QWORD PTR [rdi+rdx*8]
	mov	edi, 5
	cdq
	idiv	edi
	lzcnt	rdi, rsi
	lea	rax, small[rip]
	mov	ecx, r10d
	and	ecx, 63
	movsx	rdx, edx
	mov	edx, DWORD PTR [rax+rdx*4]
	call	mix
	tzcnt	rdi, rsi
	call	mix
	mov	edi, 32
	test	edx, edx
	je	.L5
	lzcnt	edi, edx
.L5:
	lea	r8, -1[rsi]
	shrx	rbp, rsi, rcx
	xor	r9d, r9d
	xor	r11d, r11d
	call	mix
	andn	rdi, rsi, r10
	call	mix
	blsi	rdi, rsi
	call	mix
	mov	rdi, r8
	xor	rdi, rsi
	call	mix
	mov	rdi, r8
	mov	r8d, 267390960
	and	rdi, rsi
	call	mix
	shlx	rdi, rsi, rcx
	call	mix
	mov	rdi, rbp
	call	mix
	sarx	rdi, rsi, rcx
	call	mix
	mov	rdi, rsi
	ror	rdi, 13
	call	mix
	pdep	rdi, rsi, r10
	call	mix
	pext	rdi, rsi, r10
	call	mix
	pdep	edi, edx, r8d
	mov	edi, edi
	call	mix
	pext	edi, edx, r8d
	mov	edi, edi
	mov	rdx, r10
	call	mix
	lea	edi, 3[rcx]
	or	rdx, r9
	mov	r9, rsi
	bzhi	rdi, rsi, rdi
	call	mix
	mov	edi, ecx
	or	ecx, 1
	or	edi, 4096
	movsx	rdi, edi
	bextr	rdi, rsi, rdi
	call	mix
	xor	eax, eax
	or	rax, rsi
	shrd	rax, rdx, cl
	test	cl, 64
	shrx	rdx, rdx, rcx
	cmovne	rax, rdx
	xor	r8d, r8d
	or	r9, r11
	or	r8, r10
	mov	rdi, rax
	shld	r9, r8, cl
	shlx	r8, r8, rcx
	call	mix
	test	cl, 64
	cmovne	r9, r8
	mov	rdi, r9
	call	mix
	and	ebp, 1
	je	.L6
	mov	edi, 7
	call	mix
.L6:
	mov	rdi, rsi
	mov	ecx, 22
	mov	r9d, 10
	bswap	rdi
	call	mix
	popcnt	rdi, rsi
	call	mix
	mov	BYTE PTR 23[rsp], 10
	mov	rdi, QWORD PTR h[rip]
.L7:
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
	ja	.L7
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
	cmp	ebx, 6
	jne	.L8
	mov	rax, QWORD PTR 24[rsp]
	sub	rax, QWORD PTR fs:40
	je	.L9
	call	__stack_chk_fail@PLT
.L9:
	add	rsp, 40
	.cfi_def_cfa_offset 24
	xor	eax, eax
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE5:
	.size	main, .-main
	.data
	.align 8
	.type	h, @object
	.size	h, 8
h:
	.quad	1469598103934665603
	.align 16
	.type	small, @object
	.size	small, 20
small:
	.long	0
	.long	1
	.long	-2147483648
	.long	305419896
	.long	61680
	.align 32
	.type	values, @object
	.size	values, 48
values:
	.quad	0
	.quad	1
	.quad	-9223372036854775808
	.quad	-81985529216486896
	.quad	67553994410561280
	.quad	4294967295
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
