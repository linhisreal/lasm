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
	sub	rsp, 104
	.cfi_def_cfa_offset 160
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 88[rsp], rax
	xor	eax, eax
	lea	rax, 56[rsp]
	lea	rbp, 64[rsp]
	mov	QWORD PTR 40[rsp], rax
	.p2align 4,,10
	.p2align 3
.L7:
	movsx	rax, r12d
	mov	esi, r12d
	add	r12d, 1
	mov	edi, 2863311531
	mov	ecx, r12d
	lea	rbx, values[rip]
	imul	rcx, rdi
	mov	rdx, QWORD PTR [rbx+rax*8]
	imul	rax, rax, 1717986919
	shr	rcx, 34
	lea	edi, [rcx+rcx*2]
	mov	ecx, r12d
	sar	rax, 33
	add	edi, edi
	sub	ecx, edi
	lea	rdi, small[rip]
	movsx	rcx, ecx
	mov	rbx, QWORD PTR [rbx+rcx*8]
	mov	ecx, esi
	sar	ecx, 31
	sub	eax, ecx
	mov	r8d, ebx
	lea	ecx, [rax+rax*4]
	mov	eax, esi
	and	r8d, 63
	sub	eax, ecx
	mov	rcx, QWORD PTR h[rip]
	cdqe
	mov	eax, DWORD PTR [rdi+rax*4]
	test	rdx, rdx
	je	.L2
	xor	esi, esi
	xor	r10d, r10d
	lzcnt	rsi, rdx
	xor	rcx, rsi
	tzcnt	r10, rdx
	imul	rcx, r15
.L3:
	xor	r10, rcx
	xor	r9d, r9d
	lea	r11, -1[rdx]
	mov	edi, 32
	lzcnt	r9d, eax
	imul	r10, r15
	test	eax, eax
	mov	ecx, 267390960
	cmove	r9, rdi
	pdep	esi, eax, ecx
	pext	eax, eax, ecx
	mov	ecx, r8d
	or	ch, 16
	mov	DWORD PTR 20[rsp], eax
	lea	eax, 3[r8]
	shrx	rdi, rdx, r8
	xor	r9, r10
	bzhi	rax, rdx, rax
	mov	QWORD PTR 24[rsp], rax
	movsx	rax, ecx
	imul	r9, r15
	bextr	rcx, rdx, rax
	andn	rax, rdx, rbx
	mov	esi, esi
	mov	QWORD PTR 8[rsp], rdi
	pdep	rdi, rdx, rbx
	pext	r13, rdx, rbx
	mov	QWORD PTR 32[rsp], rcx
	mov	ecx, r8d
	xor	rax, r9
	blsi	r9, rdx
	or	ecx, 1
	imul	rax, r15
	xor	rax, r9
	mov	r9, r11
	and	r11, rdx
	imul	rax, r15
	xor	r9, rdx
	xor	rax, r9
	shlx	r9, rdx, r8
	sarx	r8, rdx, r8
	imul	rax, r15
	xor	rax, r11
	mov	r11, QWORD PTR 8[rsp]
	imul	rax, r15
	xor	rax, r9
	mov	r9, rbx
	imul	rax, r15
	xor	rax, r11
	imul	rax, r15
	xor	rax, r8
	rorx	r8, rdx, 13
	imul	rax, r15
	xor	rax, r8
	imul	rax, r15
	xor	rdi, rax
	mov	eax, DWORD PTR 20[rsp]
	imul	rdi, r15
	xor	rdi, r13
	imul	rdi, r15
	xor	rsi, rdi
	imul	rsi, r15
	xor	rsi, rax
	mov	rax, QWORD PTR 24[rsp]
	xor	edi, edi
	xor	r8d, r8d
	imul	rsi, r15
	or	r9, rdi
	or	r8, rdx
	xor	r11d, r11d
	shrd	r8, r9, cl
	shrx	r9, r9, rcx
	mov	rdi, rdx
	xor	rax, rsi
	mov	rsi, QWORD PTR 32[rsp]
	imul	rax, r15
	xor	rax, rsi
	imul	rax, r15
	test	cl, 64
	cmovne	r8, r9
	xor	esi, esi
	or	rdi, r11
	or	rsi, rbx
	xor	rax, r8
	shld	rdi, rsi, cl
	shlx	rsi, rsi, rcx
	imul	rax, r15
	test	cl, 64
	cmovne	rdi, rsi
	xor	rax, rdi
	imul	rax, r15
	mov	rcx, rax
	test	BYTE PTR 8[rsp], 1
	je	.L5
	xor	rcx, 7
	imul	rcx, r15
.L5:
	mov	rax, rdx
	mulx	rdi, rsi, rbx
	bswap	rax
	xor	rax, rcx
	xor	ecx, ecx
	imul	rax, r15
	popcnt	rcx, rdx
	xor	rax, rcx
	imul	rax, r15
	xor	rax, rsi
	imul	rax, r15
	xor	rax, rdi
	mov	rdi, QWORD PTR 40[rsp]
	imul	rax, r15
	add	rbx, rdx
	adc	rbx, rdx
	mov	QWORD PTR [rdi], rbx
	adc	rbx, 0
	mov	edi, 22
	mov	rcx, rbx
	mov	BYTE PTR 87[rsp], 10
	xor	rcx, rax
	imul	rcx, r15
	mov	QWORD PTR h[rip], rcx
	.p2align 4,,10
	.p2align 3
.L6:
	mov	rax, rcx
	mov	r8, rdi
	mul	r14
	mov	rax, rcx
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR 0[rbp+rdi], al
	mov	rax, rcx
	sub	rdi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L6
	mov	edx, 24
	movsx	rsi, r8d
	mov	eax, 1
	sub	edx, r8d
	add	rsi, rbp
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	cmp	r12d, 6
	jne	.L7
	mov	rax, QWORD PTR 88[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L17
	add	rsp, 104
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
	xor	rcx, 64
	mov	r10d, 64
	imul	rcx, r15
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
