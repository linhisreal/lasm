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
	.globl	main
	.type	main, @function
main:
.LFB5:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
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
	sub	rsp, 88
	.cfi_def_cfa_offset 144
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 72[rsp], rax
	xor	eax, eax
	mov	r14d, 0
	movabs	r13, -3689348814741910323
	jmp	.L7
.L16:
	mov	edi, 7
	call	mix
	jmp	.L5
.L17:
	mov	rax, QWORD PTR 72[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L15
	mov	eax, 0
	add	rsp, 88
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
.L3:
	.cfi_restore_state
	mov	edi, 64
	call	mix
	mov	edi, 64
.L8:
	call	mix
	mov	eax, DWORD PTR [rsp]
	xor	edi, edi
	lzcnt	edi, eax
	test	eax, eax
	mov	esi, 32
	cmove	rdi, rsi
	call	mix
	andn	rdi, rbx, rbp
	call	mix
	blsi	rdi, rbx
	call	mix
	lea	r15, -1[rbx]
	mov	rdi, r15
	xor	rdi, rbx
	call	mix
	mov	rdi, r15
	and	rdi, rbx
	call	mix
	shlx	rdi, rbx, r12
	call	mix
	shrx	r15, rbx, r12
	mov	rdi, r15
	call	mix
	sarx	rdi, rbx, r12
	call	mix
	rorx	rdi, rbx, 13
	call	mix
	pdep	rdi, rbx, rbp
	call	mix
	pext	rdi, rbx, rbp
	call	mix
	mov	eax, DWORD PTR [rsp]
	mov	ecx, 267390960
	pdep	edi, eax, ecx
	mov	edi, edi
	call	mix
	mov	eax, DWORD PTR [rsp]
	mov	ecx, 267390960
	pext	edi, eax, ecx
	mov	edi, edi
	call	mix
	lea	edi, 3[r12]
	mov	edi, edi
	bzhi	rdi, rbx, rdi
	call	mix
	mov	edi, r12d
	or	edi, 4096
	mov	edi, edi
	bextr	rdi, rbx, rdi
	call	mix
	mov	rax, rbp
	mov	edx, 0
	mov	edi, 0
	or	r12d, 1
	mov	QWORD PTR 16[rsp], rbp
	mov	QWORD PTR 24[rsp], rdx
	mov	rdx, rax
	xor	eax, eax
	mov	QWORD PTR [rsp], rbx
	mov	QWORD PTR 8[rsp], rdi
	or	rax, rbx
	or	rdx, rdi
	mov	ecx, r12d
	shrd	rax, rdx, cl
	shrx	rdx, rdx, rcx
	test	cl, 64
	je	.L18
	mov	rax, rdx
	xor	edx, edx
.L18:
	mov	rdi, rax
	call	mix
	mov	rsi, QWORD PTR [rsp]
	mov	rdi, QWORD PTR 8[rsp]
	mov	rdi, rsi
	xor	esi, esi
	mov	rax, rsi
	mov	rdx, rdi
	or	rax, QWORD PTR 16[rsp]
	or	rdx, QWORD PTR 24[rsp]
	mov	ecx, r12d
	shld	rdx, rax, cl
	shlx	rax, rax, rcx
	test	cl, 64
	je	.L19
	mov	rdx, rax
	xor	eax, eax
.L19:
	mov	rdi, rdx
	call	mix
	test	r15b, 1
	jne	.L16
.L5:
	mov	rdi, rbx
	bswap	rdi
	call	mix
	xor	edi, edi
	popcnt	rdi, rbx
	call	mix
	mov	rdx, rbp
	mulx	rdx, rax, rbx
	mov	r12, rdx
	mov	rdi, rax
	call	mix
	mov	rdi, r12
	call	mix
	mov	rdi, rbp
	add	rdi, rbx
	adc	rdi, rbx
	mov	QWORD PTR 40[rsp], rdi
	adc	rdi, 0
	call	mix
	mov	rsi, QWORD PTR h[rip]
	mov	BYTE PTR 71[rsp], 10
	mov	ecx, 22
.L6:
	mov	rax, rsi
	mul	r13
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	mov	rax, rsi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR 48[rsp+rcx], al
	mov	rax, rsi
	mov	rsi, rdx
	mov	r8, rcx
	sub	rcx, 1
	cmp	rax, 9
	ja	.L6
	mov	eax, 1
	movsx	rdx, r8d
	lea	rsi, 48[rsp+rdx]
	mov	edx, 24
	sub	edx, r8d
	movsx	rdx, edx
	mov	rdi, rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	cmp	r14d, 6
	je	.L17
.L7:
	movsx	rax, r14d
	lea	rsi, values[rip]
	mov	rbx, QWORD PTR [rsi+rax*8]
	mov	edx, r14d
	add	r14d, 1
	movsx	rax, r14d
	imul	rax, rax, 715827883
	shr	rax, 32
	mov	ecx, r14d
	sar	ecx, 31
	sub	eax, ecx
	lea	ecx, [rax+rax*2]
	add	ecx, ecx
	mov	eax, r14d
	sub	eax, ecx
	cdqe
	mov	rbp, QWORD PTR [rsi+rax*8]
	movsx	rax, edx
	imul	rax, rax, 1717986919
	sar	rax, 33
	mov	ecx, edx
	sar	ecx, 31
	sub	eax, ecx
	lea	ecx, [rax+rax*4]
	mov	eax, edx
	sub	eax, ecx
	cdqe
	lea	rcx, small[rip]
	mov	eax, DWORD PTR [rcx+rax*4]
	mov	DWORD PTR [rsp], eax
	mov	r12d, ebp
	and	r12d, 63
	test	rbx, rbx
	je	.L3
	xor	edi, edi
	lzcnt	rdi, rbx
	call	mix
	xor	edi, edi
	tzcnt	rdi, rbx
	jmp	.L8
.L15:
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
