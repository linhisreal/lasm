# exit: 0
	.file	"fib.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.type	fib, @function
fib:
.LFB3:
	.cfi_startproc
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	mov	r15, rdi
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
	sub	rsp, 200
	.cfi_def_cfa_offset 256
	cmp	rdi, 1
	je	.L2
	lea	rax, -1[rdi]
	mov	r14, rdi
	xor	ebx, ebx
	mov	rdx, rax
	and	rdx, -2
	sub	r14, rdx
	mov	r13, r14
.L34:
	mov	r12, rax
	cmp	r15, r13
	je	.L3
	sub	r15, 2
	mov	rdi, r12
	xor	ebp, ebp
	mov	rax, r15
	and	rax, -2
	sub	rdi, rax
	mov	rax, r12
	mov	r12, rbx
	mov	rbx, r15
	mov	QWORD PTR 112[rsp], rdi
.L32:
	mov	rdi, QWORD PTR 112[rsp]
	lea	rdx, -1[rax]
	mov	r15, rdx
	cmp	rax, rdi
	je	.L4
	sub	rax, 2
	mov	rdi, r15
	xor	r14d, r14d
	mov	rdx, rax
	mov	QWORD PTR 72[rsp], rax
	and	rdx, -2
	sub	rdi, rdx
	mov	rdx, r15
	mov	r15, r13
	mov	r13, r12
	mov	QWORD PTR 120[rsp], rdi
.L29:
	mov	rax, QWORD PTR 120[rsp]
	lea	rsi, -1[rdx]
	mov	r8, rsi
	cmp	rdx, rax
	je	.L5
	sub	rdx, 2
	mov	rax, r8
	mov	QWORD PTR 88[rsp], r14
	xor	r12d, r12d
	mov	rsi, rdx
	mov	QWORD PTR 96[rsp], rdx
	and	rsi, -2
	mov	QWORD PTR 80[rsp], rbp
	mov	rbp, r13
	mov	r13, rbx
	sub	rax, rsi
	mov	rbx, r15
	mov	QWORD PTR 128[rsp], rax
.L26:
	mov	rax, QWORD PTR 128[rsp]
	lea	rsi, -1[r8]
	mov	r10, rsi
	cmp	r8, rax
	je	.L6
	lea	rsi, -2[r8]
	mov	r15, r10
	xor	r14d, r14d
	mov	rdx, rbx
	mov	rcx, rsi
	mov	QWORD PTR 104[rsp], rsi
	mov	rsi, rbp
	and	rcx, -2
	sub	r15, rcx
	mov	rcx, r12
	mov	r12, r13
	mov	r13, r10
.L23:
	lea	r8, -1[r13]
	mov	rbx, r8
	cmp	r13, r15
	je	.L7
.L70:
	sub	r13, 2
	mov	r10, r8
	xor	ebp, ebp
	mov	r8, rdx
	mov	rax, r13
	mov	QWORD PTR 8[rsp], r13
	mov	rdx, rbx
	and	rax, -2
	sub	r10, rax
	.p2align 4,,10
	.p2align 3
.L20:
	lea	rax, -1[rdx]
	mov	rbx, rax
	cmp	rdx, r10
	je	.L8
	lea	rdi, -2[rdx]
	lea	r11, -5[rdx]
	mov	rax, rdi
	lea	r9, -4[rdx]
	lea	r13, -3[rdx]
	mov	rdx, rbx
	and	rax, -2
	mov	QWORD PTR 16[rsp], r9
	mov	r9, r11
	sub	rdx, rax
	xor	eax, eax
	mov	QWORD PTR 56[rsp], rdx
	mov	r11, rax
	mov	rax, r13
.L17:
	mov	rdx, QWORD PTR 56[rsp]
	cmp	rbx, rdx
	je	.L9
	mov	rdx, rax
	lea	r13, -4[rbx]
	mov	QWORD PTR 32[rsp], rsi
	mov	rsi, rdi
	and	rdx, -2
	mov	QWORD PTR 40[rsp], rcx
	mov	rcx, rax
	sub	r13, rdx
	mov	rdx, QWORD PTR 16[rsp]
	mov	QWORD PTR 48[rsp], r12
	mov	r12, rbx
	mov	QWORD PTR 24[rsp], r13
	lea	r13, -6[rbx]
	and	rdx, -2
	mov	QWORD PTR [rsp], 0
	sub	r13, rdx
	mov	QWORD PTR 64[rsp], r13
	mov	r13, r9
	lea	rdx, 2[r13]
	cmp	QWORD PTR 24[rsp], r13
	je	.L10
.L67:
	xor	ebx, ebx
.L11:
	lea	rdi, -1[rdx]
	mov	QWORD PTR 184[rsp], rsi
	mov	QWORD PTR 176[rsp], rcx
	mov	QWORD PTR 168[rsp], r9
	mov	QWORD PTR 160[rsp], r10
	mov	QWORD PTR 152[rsp], r8
	mov	QWORD PTR 144[rsp], r11
	mov	QWORD PTR 136[rsp], rdx
	call	fib
	mov	rdx, QWORD PTR 136[rsp]
	mov	r11, QWORD PTR 144[rsp]
	add	rbx, rax
	mov	r8, QWORD PTR 152[rsp]
	mov	r10, QWORD PTR 160[rsp]
	sub	rdx, 2
	mov	r9, QWORD PTR 168[rsp]
	mov	rcx, QWORD PTR 176[rsp]
	cmp	rdx, 1
	mov	rsi, QWORD PTR 184[rsp]
	jg	.L11
	mov	rax, r13
	and	eax, 1
	add	rax, rbx
	add	QWORD PTR [rsp], rax
	lea	rax, -2[r13]
	cmp	QWORD PTR 64[rsp], rax
	je	.L66
	mov	r13, rax
	lea	rdx, 2[r13]
	cmp	QWORD PTR 24[rsp], r13
	jne	.L67
.L10:
	mov	r13, QWORD PTR [rsp]
	mov	rbx, r12
	mov	rax, rcx
	mov	rdi, rsi
	mov	rcx, QWORD PTR 40[rsp]
	mov	rsi, QWORD PTR 32[rsp]
	mov	r12, QWORD PTR 48[rsp]
	add	rdx, r13
.L13:
	sub	rbx, 2
	add	r11, rdx
	sub	rax, 2
	sub	r9, 2
	sub	QWORD PTR 16[rsp], 2
	cmp	rbx, 1
	jne	.L17
	mov	rax, r11
	mov	rdx, rdi
	add	rax, 1
	add	rbp, rax
	cmp	rdi, 1
	jne	.L20
	mov	r13, QWORD PTR 8[rsp]
	mov	rdx, r8
	add	rbp, 1
.L71:
	add	r14, rbp
	cmp	r13, 1
	jne	.L23
.L69:
	mov	rbp, rsi
	mov	rsi, QWORD PTR 104[rsp]
	mov	r13, r12
	mov	rbx, rdx
	mov	r12, rcx
	add	r14, 1
.L22:
	mov	r8, rsi
	add	r12, r14
	cmp	rsi, 1
	jne	.L26
	mov	r15, rbx
	mov	r14, QWORD PTR 88[rsp]
	mov	rbx, r13
	mov	r13, rbp
	mov	rdx, QWORD PTR 96[rsp]
	mov	rbp, QWORD PTR 80[rsp]
	add	r12, 1
.L25:
	add	r14, r12
	cmp	rdx, 1
	jne	.L29
	mov	rax, QWORD PTR 72[rsp]
	add	r14, 1
	mov	r12, r13
	mov	r13, r15
	add	rbp, r14
	cmp	rax, 1
	jne	.L32
.L72:
	mov	r15, rbx
	add	rbp, 1
	mov	rbx, r12
	add	rbx, rbp
	cmp	r15, 1
	jne	.L68
.L55:
	lea	r15, 1[rbx]
	jmp	.L2
	.p2align 4,,10
	.p2align 3
.L8:
	mov	r13, QWORD PTR 8[rsp]
	add	rbp, rax
	mov	rdx, r8
	add	r14, rbp
	cmp	r13, 1
	je	.L69
	lea	r8, -1[r13]
	mov	rbx, r8
	cmp	r13, r15
	jne	.L70
.L7:
	mov	rbp, rsi
	mov	r13, r12
	mov	rsi, QWORD PTR 104[rsp]
	mov	rbx, rdx
	mov	r12, rcx
	add	r14, r8
	jmp	.L22
	.p2align 4,,10
	.p2align 3
.L9:
	lea	rax, -1[rbx+r11]
	mov	rdx, rdi
	add	rbp, rax
	cmp	rdi, 1
	jne	.L20
	mov	r13, QWORD PTR 8[rsp]
	mov	rdx, r8
	add	rbp, 1
	jmp	.L71
.L6:
	mov	r15, rbx
	mov	r14, QWORD PTR 88[rsp]
	mov	rbx, r13
	mov	rdx, QWORD PTR 96[rsp]
	mov	r13, rbp
	add	r12, rsi
	mov	rbp, QWORD PTR 80[rsp]
	jmp	.L25
	.p2align 4,,10
	.p2align 3
.L66:
	mov	rdx, QWORD PTR [rsp]
	mov	rbx, r12
	mov	rax, rcx
	mov	rdi, rsi
	mov	rcx, QWORD PTR 40[rsp]
	mov	rsi, QWORD PTR 32[rsp]
	mov	r12, QWORD PTR 48[rsp]
	lea	rdx, 1[rdx+r13]
	jmp	.L13
.L5:
	mov	rax, QWORD PTR 72[rsp]
	add	r14, rsi
	mov	r12, r13
	mov	r13, r15
	add	rbp, r14
	cmp	rax, 1
	jne	.L32
	jmp	.L72
.L3:
	lea	r15, [rax+rbx]
.L2:
	add	rsp, 200
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	mov	rax, r15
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
.L4:
	.cfi_restore_state
	mov	r15, rbx
	add	rbp, rdx
	mov	rbx, r12
	add	rbx, rbp
	cmp	r15, 1
	je	.L55
.L68:
	lea	rax, -1[r15]
	jmp	.L34
	.cfi_endproc
.LFE3:
	.size	fib, .-fib
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB4:
	.cfi_startproc
	endbr64
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	mov	r13d, 17
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	xor	ebp, ebp
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	lea	rbx, 2[r13]
	sub	rsp, 40
	.cfi_def_cfa_offset 80
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	xor	eax, eax
	cmp	r13, -1
	je	.L74
.L84:
	xor	r12d, r12d
.L75:
	lea	rdi, -1[rbx]
	sub	rbx, 2
	call	fib
	add	r12, rax
	cmp	rbx, 1
	jg	.L75
	mov	rax, r13
	sub	r13, 2
	and	eax, 1
	lea	rbx, 2[r13]
	add	rax, r12
	add	rbp, rax
	cmp	r13, -1
	jne	.L84
.L74:
	mov	BYTE PTR 23[rsp], 10
	lea	rcx, 1[rbp]
	mov	edi, 22
	mov	rsi, rsp
	movabs	r9, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L77:
	mov	rax, rcx
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	r8, [rdx+rdx*4]
	add	r8, r8
	sub	rax, r8
	mov	r8, rdi
	add	eax, 48
	mov	BYTE PTR [rsi+rdi], al
	mov	rax, rcx
	sub	rdi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L77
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
	jne	.L85
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	xor	eax, eax
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
.L85:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE4:
	.size	main, .-main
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
