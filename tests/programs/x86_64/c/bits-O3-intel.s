# exit: 0
	.file	"bits.c"
	.intel_syntax noprefix
	.text
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB5:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movabs	r15, 1099511628211
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movabs	r14, -3689348814741910323
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	xor	r12d, r12d
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 88
	.cfi_def_cfa_offset 144
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 72[rsp], rax
	xor	eax, eax
	lea	r13, 48[rsp]
	.p2align 4,,10
	.p2align 3
.L7:
	movsx	rcx, r12d
	mov	esi, r12d
	add	r12d, 1
	mov	edi, 2863311531
	mov	eax, r12d
	lea	rbx, values[rip]
	imul	rax, rdi
	mov	rdx, QWORD PTR [rbx+rcx*8]
	imul	rcx, rcx, 1717986919
	shr	rax, 34
	lea	edi, [rax+rax*2]
	mov	eax, r12d
	sar	rcx, 33
	add	edi, edi
	sub	eax, edi
	mov	edi, esi
	sar	edi, 31
	cdqe
	sub	ecx, edi
	mov	rax, QWORD PTR [rbx+rax*8]
	lea	rbx, small[rip]
	lea	edi, [rcx+rcx*4]
	sub	esi, edi
	mov	rdi, QWORD PTR h[rip]
	movsx	rcx, esi
	mov	esi, eax
	mov	ecx, DWORD PTR [rbx+rcx*4]
	and	esi, 63
	test	rdx, rdx
	je	.L2
	xor	r8d, r8d
	lzcnt	r8, rdx
	xor	rdi, r8
	xor	r8d, r8d
	imul	rdi, r15
	tzcnt	r8, rdx
.L3:
	xor	r8, rdi
	xor	edi, edi
	mov	QWORD PTR 16[rsp], rax
	lea	r9, -1[rdx]
	imul	r8, r15
	lzcnt	edi, ecx
	mov	ebx, 32
	test	ecx, ecx
	cmove	rdi, rbx
	pdep	rbp, rdx, rax
	shrx	rbx, rdx, rsi
	mov	QWORD PTR 8[rsp], rbx
	pext	rbx, rdx, rax
	andn	rax, rdx, rax
	mov	r11d, 267390960
	mov	QWORD PTR 24[rsp], 0
	xor	rdi, r8
	mov	r10d, r11d
	pdep	r11d, ecx, r11d
	mov	r11d, r11d
	imul	rdi, r15
	pext	r10d, ecx, r10d
	lea	ecx, 3[rsi]
	bzhi	rcx, rdx, rcx
	mov	QWORD PTR 32[rsp], rcx
	mov	ecx, esi
	or	ch, 16
	xor	rax, rdi
	blsi	rdi, rdx
	movsx	rcx, ecx
	imul	rax, r15
	bextr	rcx, rdx, rcx
	mov	QWORD PTR 40[rsp], rcx
	mov	ecx, esi
	or	ecx, 1
	xor	rax, rdi
	mov	rdi, r9
	and	r9, rdx
	imul	rax, r15
	xor	rdi, rdx
	xor	rax, rdi
	shlx	rdi, rdx, rsi
	sarx	rsi, rdx, rsi
	imul	rax, r15
	xor	rax, r9
	imul	rax, r15
	xor	rax, rdi
	mov	rdi, QWORD PTR 8[rsp]
	imul	rax, r15
	xor	rax, rdi
	imul	rax, r15
	xor	rsi, rax
	rorx	rax, rdx, 13
	imul	rsi, r15
	xor	rax, rsi
	mov	esi, r10d
	mov	r10, QWORD PTR 16[rsp]
	imul	rax, r15
	mov	r9, r10
	xor	rax, rbp
	imul	rax, r15
	xor	rax, rbx
	mov	rbx, QWORD PTR 32[rsp]
	imul	rax, r15
	xor	rax, r11
	mov	r11, QWORD PTR 24[rsp]
	imul	rax, r15
	xor	rax, rsi
	xor	edi, edi
	xor	r8d, r8d
	imul	rax, r15
	or	r9, rdi
	or	r8, rdx
	mov	rdi, rdx
	shrd	r8, r9, cl
	shrx	r9, r9, rcx
	xor	rax, rbx
	mov	rbx, QWORD PTR 40[rsp]
	imul	rax, r15
	xor	rax, rbx
	imul	rax, r15
	test	cl, 64
	cmovne	r8, r9
	xor	esi, esi
	or	rdi, r11
	or	rsi, r10
	xor	rax, r8
	shld	rdi, rsi, cl
	shlx	rsi, rsi, rcx
	imul	rax, r15
	test	cl, 64
	cmovne	rdi, rsi
	xor	rax, rdi
	imul	rax, r15
	test	BYTE PTR 8[rsp], 1
	je	.L5
	xor	rax, 7
	imul	rax, r15
.L5:
	mov	rcx, rdx
	popcnt	rdx, rdx
	mov	BYTE PTR 71[rsp], 10
	mov	esi, 22
	bswap	rcx
	xor	rcx, rax
	imul	rcx, r15
	xor	rcx, rdx
	imul	rcx, r15
	mov	QWORD PTR h[rip], rcx
	.p2align 4,,10
	.p2align 3
.L6:
	mov	rax, rcx
	mul	r14
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	mov	rdi, rsi
	add	eax, 48
	mov	BYTE PTR 0[r13+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L6
	mov	edx, 24
	movsx	rsi, edi
	mov	eax, 1
	sub	edx, edi
	add	rsi, r13
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	cmp	r12d, 6
	jne	.L7
	mov	rax, QWORD PTR 72[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L17
	add	rsp, 88
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	xor	eax, eax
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
	.p2align 4,,10
	.p2align 3
.L2:
	.cfi_restore_state
	xor	rdi, 64
	mov	r8d, 64
	imul	rdi, r15
	jmp	.L3
.L17:
	call	__stack_chk_fail@PLT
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
