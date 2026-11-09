	.file	"protect.c"
	.intel_syntax noprefix
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC7:
	.string	"%ld\n"
.LC8:
	.string	"%c%c%c\n"
.LC9:
	.string	"%ld %ld\n"
.LC10:
	.string	"%d\n"
.LC11:
	.string	"%d %c\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	mov	r10d, 34
	xor	r9d, r9d
	mov	eax, 9
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	mov	r8, -1
	xor	edi, edi
	mov	esi, 16384
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	mov	edx, 3
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 40
	.cfi_def_cfa_offset 96
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	movdqa	xmm2, XMMWORD PTR .LC0[rip]
	movdqa	xmm7, XMMWORD PTR .LC2[rip]
	mov	rbx, rax
	lea	rdx, 16384[rax]
	movdqa	xmm6, XMMWORD PTR .LC3[rip]
	movdqa	xmm5, XMMWORD PTR .LC4[rip]
	movdqa	xmm3, XMMWORD PTR .LC5[rip]
	movdqa	xmm4, XMMWORD PTR .LC6[rip]
	movdqa	xmm8, XMMWORD PTR .LC1[rip]
	.p2align 4,,10
	.p2align 3
.L2:
	movdqa	xmm9, xmm2
	add	rax, 16
	paddd	xmm2, xmm8
	movdqa	xmm10, xmm9
	movdqa	xmm0, xmm9
	movdqa	xmm1, xmm9
	paddd	xmm10, xmm7
	punpcklwd	xmm0, xmm10
	punpckhwd	xmm1, xmm10
	movdqa	xmm10, xmm0
	punpcklwd	xmm0, xmm1
	punpckhwd	xmm10, xmm1
	movdqa	xmm1, xmm9
	paddd	xmm9, xmm5
	paddd	xmm1, xmm6
	punpcklwd	xmm0, xmm10
	movdqa	xmm10, xmm1
	psrlw	xmm0, 12
	punpcklwd	xmm1, xmm9
	punpckhwd	xmm10, xmm9
	movdqa	xmm9, xmm1
	pand	xmm0, xmm3
	punpckhwd	xmm9, xmm10
	punpcklwd	xmm1, xmm10
	punpcklwd	xmm1, xmm9
	psrlw	xmm1, 12
	pand	xmm1, xmm3
	packuswb	xmm0, xmm1
	paddb	xmm0, xmm4
	movups	XMMWORD PTR -16[rax], xmm0
	cmp	rdx, rax
	jne	.L2
	mov	ebp, 10
	lea	rdi, 1[rbx]
	xor	r10d, r10d
	xor	r9d, r9d
	mov	r14d, 4096
	mov	r12d, 1
	mov	r8, -1
	mov	rax, rbp
	mov	rsi, r14
	mov	rdx, r12
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	lea	r13, .LC7[rip]
	mov	rsi, rax
	xor	eax, eax
	mov	rdi, r13
	call	printf@PLT
	xor	r10d, r10d
	xor	r9d, r9d
	mov	rax, rbp
	lea	rdi, 4096[rbx]
	mov	r8, -1
	mov	rsi, r14
	xor	edx, edx
	mov	QWORD PTR 8[rsp], rdi
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	mov	r15d, 3
	mov	rsi, rax
	mov	rdi, r13
	xor	eax, eax
	call	printf@PLT
	mov	rsi, QWORD PTR 8[rsp]
	xor	r10d, r10d
	xor	r9d, r9d
	mov	r8, -1
	mov	rax, r12
	mov	rdi, r12
	mov	rdx, r15
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rsi, rax
	mov	rdi, r13
	xor	eax, eax
	call	printf@PLT
	mov	rdi, QWORD PTR 8[rsp]
	xor	r10d, r10d
	xor	r9d, r9d
	mov	r8, -1
	mov	rax, rbp
	mov	rsi, r14
	mov	rdx, r12
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rsi, rax
	mov	rdi, r13
	xor	eax, eax
	call	printf@PLT
	movsx	ecx, BYTE PTR 8192[rbx]
	xor	eax, eax
	movsx	edx, BYTE PTR 4096[rbx]
	movsx	esi, BYTE PTR 4095[rbx]
	lea	rdi, .LC8[rip]
	call	printf@PLT
	xor	r10d, r10d
	xor	r9d, r9d
	mov	rsi, r14
	lea	rax, 8192[rbx]
	mov	r8, -1
	xor	edx, edx
	mov	rcx, rax
	mov	eax, 11
	mov	QWORD PTR 16[rsp], rcx
	mov	rdi, rcx
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rsi, rax
	mov	rdi, r13
	xor	eax, eax
	call	printf@PLT
	xor	r10d, r10d
	xor	r9d, r9d
	mov	esi, 5
	lea	rdi, 12288[rbx]
	mov	r8, -1
	mov	rax, rbp
	mov	rdx, r15
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	mov	esi, 12288
	mov	QWORD PTR 24[rsp], rax
	mov	rdi, rbx
	mov	rax, rbp
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rdx, QWORD PTR 24[rsp]
	mov	rsi, rax
	lea	rdi, .LC9[rip]
	xor	eax, eax
	call	printf@PLT
	mov	rdi, QWORD PTR 8[rsp]
	xor	r10d, r10d
	xor	r9d, r9d
	mov	r8, -1
	mov	rax, rbp
	mov	rsi, r12
	mov	rdx, r15
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rsi, rax
	mov	rdi, r13
	xor	eax, eax
	call	printf@PLT
	mov	rdi, QWORD PTR 16[rsp]
	xor	r9d, r9d
	mov	rsi, r14
	mov	BYTE PTR 4096[rbx], 122
	mov	r10d, 50
	mov	eax, 9
	mov	rdx, r12
	mov	r8, -1
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	xor	esi, esi
	lea	r14, .LC10[rip]
	cmp	rdi, rax
	sete	sil
	mov	rdi, r14
	xor	eax, eax
	call	printf@PLT
	movsx	edx, BYTE PTR 4096[rbx]
	movsx	esi, BYTE PTR 8192[rbx]
	xor	eax, eax
	lea	rdi, .LC11[rip]
	call	printf@PLT
	xor	r10d, r10d
	xor	r9d, r9d
	mov	rax, rbp
	mov	r8, -1
	lea	rdi, page[rip]
	mov	rsi, r12
	mov	rdx, r12
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rsi, rax
	mov	rdi, r13
	xor	eax, eax
	call	printf@PLT
	movsx	esi, BYTE PTR page[rip]
	mov	rdi, r14
	xor	eax, eax
	mov	BYTE PTR page[rip+4096], 7
	add	esi, 7
	call	printf@PLT
	add	rsp, 40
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
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.local	page
	.comm	page,8192,4096
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.long	0
	.long	1
	.long	2
	.long	3
	.align 16
.LC1:
	.long	16
	.long	16
	.long	16
	.long	16
	.align 16
.LC2:
	.long	4
	.long	4
	.long	4
	.long	4
	.align 16
.LC3:
	.long	8
	.long	8
	.long	8
	.long	8
	.align 16
.LC4:
	.long	12
	.long	12
	.long	12
	.long	12
	.align 16
.LC5:
	.value	255
	.value	255
	.value	255
	.value	255
	.value	255
	.value	255
	.value	255
	.value	255
	.align 16
.LC6:
	.byte	97
	.byte	97
	.byte	97
	.byte	97
	.byte	97
	.byte	97
	.byte	97
	.byte	97
	.byte	97
	.byte	97
	.byte	97
	.byte	97
	.byte	97
	.byte	97
	.byte	97
	.byte	97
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
