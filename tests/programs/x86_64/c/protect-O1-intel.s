	.file	"protect.c"
	.intel_syntax noprefix
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%ld\n"
.LC1:
	.string	"%c%c%c\n"
.LC2:
	.string	"%ld %ld\n"
.LC3:
	.string	"%d\n"
.LC4:
	.string	"%d %c\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB1:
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
	sub	rsp, 24
	.cfi_def_cfa_offset 80
	mov	r10d, 34
	mov	r8, -1
	mov	r9d, 0
	mov	eax, 9
	mov	edi, 0
	mov	esi, 16384
	mov	edx, 3
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rbx, rax
	mov	edx, 0
.L2:
	lea	eax, 4095[rdx]
	test	edx, edx
	cmovns	eax, edx
	sar	eax, 12
	add	eax, 97
	mov	BYTE PTR [rbx+rdx], al
	add	rdx, 1
	cmp	rdx, 16384
	jne	.L2
	lea	rdi, 1[rbx]
	mov	r10d, 0
	mov	r8, -1
	mov	r9d, 0
	mov	ebp, 10
	mov	r14d, 4096
	mov	r12d, 1
	mov	rax, rbp
	mov	rsi, r14
	mov	rdx, r12
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rsi, rax
	lea	r13, .LC0[rip]
	mov	rdi, r13
	mov	eax, 0
	call	printf@PLT
	lea	r15, 4096[rbx]
	mov	r10d, 0
	mov	r8, -1
	mov	r9d, 0
	mov	rax, rbp
	mov	rdi, r15
	mov	rsi, r14
	mov	edx, 0
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rsi, rax
	mov	rdi, r13
	mov	eax, 0
	call	printf@PLT
	mov	r10d, 0
	mov	r8, -1
	mov	r9d, 0
	mov	rax, r12
	mov	rdi, r12
	mov	rsi, r15
	mov	edx, 3
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rsi, rax
	mov	rdi, r13
	mov	eax, 0
	call	printf@PLT
	mov	r10d, 0
	mov	r8, -1
	mov	r9d, 0
	mov	rax, rbp
	mov	rdi, r15
	mov	rsi, r14
	mov	rdx, r12
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rsi, rax
	mov	rdi, r13
	mov	eax, 0
	call	printf@PLT
	movsx	ecx, BYTE PTR 8192[rbx]
	movsx	edx, BYTE PTR 4096[rbx]
	movsx	esi, BYTE PTR 4095[rbx]
	lea	rdi, .LC1[rip]
	mov	eax, 0
	call	printf@PLT
	lea	rdi, 8192[rbx]
	mov	r10d, 0
	mov	r8, -1
	mov	r9d, 0
	mov	eax, 11
	mov	QWORD PTR [rsp], rdi
	mov	rsi, r14
	mov	edx, 0
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rsi, rax
	mov	rdi, r13
	mov	eax, 0
	call	printf@PLT
	lea	rdi, 12288[rbx]
	mov	r10d, 0
	mov	r8, -1
	mov	r9d, 0
	mov	esi, 5
	mov	rax, rbp
	mov	edx, 3
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	mov	QWORD PTR 8[rsp], rax
	mov	esi, 12288
	mov	rax, rbp
	mov	rdi, rbx
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rsi, rax
	mov	rdx, QWORD PTR 8[rsp]
	lea	rdi, .LC2[rip]
	mov	eax, 0
	call	printf@PLT
	mov	r10d, 0
	mov	r8, -1
	mov	r9d, 0
	mov	rax, rbp
	mov	rdi, r15
	mov	rsi, r12
	mov	edx, 3
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rsi, rax
	mov	rdi, r13
	mov	eax, 0
	call	printf@PLT
	mov	BYTE PTR 4096[rbx], 122
	mov	r10d, 50
	mov	r8, -1
	mov	r9d, 0
	mov	eax, 9
	mov	rdi, QWORD PTR [rsp]
	mov	rsi, r14
	mov	rdx, r12
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	cmp	rdi, rax
	sete	sil
	movzx	esi, sil
	lea	r14, .LC3[rip]
	mov	rdi, r14
	mov	eax, 0
	call	printf@PLT
	movsx	edx, BYTE PTR 4096[rbx]
	movsx	esi, BYTE PTR 8192[rbx]
	lea	rdi, .LC4[rip]
	mov	eax, 0
	call	printf@PLT
	mov	r10d, 0
	mov	r8, -1
	mov	r9d, 0
	lea	rdi, page[rip]
	mov	rax, rbp
	mov	rsi, r12
	mov	rdx, r12
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rsi, rax
	mov	rdi, r13
	mov	eax, 0
	call	printf@PLT
	mov	BYTE PTR page[rip+4096], 7
	movsx	esi, BYTE PTR page[rip]
	add	esi, 7
	mov	rdi, r14
	mov	eax, 0
	call	printf@PLT
	mov	eax, 0
	add	rsp, 24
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
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.local	page
	.comm	page,8192,4096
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
