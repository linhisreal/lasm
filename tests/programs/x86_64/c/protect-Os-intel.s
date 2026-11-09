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
	.section	.text.startup,"ax",@progbits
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
	or	r8, -1
	xor	r9d, r9d
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	mov	eax, 9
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
	push	rcx
	.cfi_def_cfa_offset 64
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rbx, rax
	xor	eax, eax
.L2:
	mov	edx, eax
	sar	edx, 12
	add	edx, 97
	mov	BYTE PTR [rbx+rax], dl
	inc	rax
	cmp	rax, 16384
	jne	.L2
	mov	ebp, 4096
	lea	rdi, 1[rbx]
	xor	r10d, r10d
	or	r8, -1
	xor	r9d, r9d
	mov	eax, 10
	mov	rsi, rbp
	mov	edx, 1
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	lea	rdi, .LC0[rip]
	mov	rsi, rax
	xor	r15d, r15d
	xor	eax, eax
	call	printf@PLT
	xor	r10d, r10d
	or	r8, -1
	xor	r9d, r9d
	lea	r12, 4096[rbx]
	mov	eax, 10
	mov	rsi, rbp
	mov	rdx, r15
	mov	rdi, r12
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	lea	rdi, .LC0[rip]
	mov	rsi, rax
	xor	eax, eax
	mov	r13d, 3
	call	printf@PLT
	mov	eax, 1
	xor	r10d, r10d
	xor	r9d, r9d
	or	r8, -1
	mov	rdi, rax
	mov	rsi, r12
	mov	rdx, r13
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	lea	rdi, .LC0[rip]
	mov	rsi, rax
	xor	eax, eax
	call	printf@PLT
	xor	r10d, r10d
	or	r8, -1
	xor	r9d, r9d
	mov	eax, 10
	mov	rdi, r12
	mov	rsi, rbp
	mov	edx, 1
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	lea	rdi, .LC0[rip]
	mov	rsi, rax
	xor	eax, eax
	call	printf@PLT
	movsx	edx, BYTE PTR 4096[rbx]
	xor	eax, eax
	movsx	esi, BYTE PTR 4095[rbx]
	movsx	ecx, BYTE PTR 8192[rbx]
	lea	rdi, .LC1[rip]
	lea	r14, 8192[rbx]
	call	printf@PLT
	xor	r10d, r10d
	or	r8, -1
	xor	r9d, r9d
	mov	eax, 11
	mov	rdi, r14
	mov	rsi, rbp
	mov	rdx, r15
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	lea	rdi, .LC0[rip]
	mov	rsi, rax
	xor	eax, eax
	call	printf@PLT
	xor	r10d, r10d
	or	r8, -1
	xor	r9d, r9d
	lea	rdi, 12288[rbx]
	mov	esi, 5
	mov	eax, 10
	mov	rdx, r13
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	mov	esi, 12288
	mov	r15, rax
	mov	rdi, rbx
	mov	eax, 10
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	lea	rdi, .LC2[rip]
	mov	rsi, rax
	mov	rdx, r15
	xor	eax, eax
	call	printf@PLT
	xor	r10d, r10d
	or	r8, -1
	xor	r9d, r9d
	mov	eax, 10
	mov	rdi, r12
	mov	esi, 1
	mov	rdx, r13
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	lea	rdi, .LC0[rip]
	mov	rsi, rax
	xor	eax, eax
	call	printf@PLT
	or	r8, -1
	xor	r9d, r9d
	mov	rdi, r14
	mov	BYTE PTR 4096[rbx], 122
	mov	eax, 9
	mov	rsi, rbp
	mov	edx, 1
	mov	r10d, 50
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	xor	esi, esi
	lea	rbp, .LC3[rip]
	cmp	r14, rax
	sete	sil
	mov	rdi, rbp
	xor	eax, eax
	call	printf@PLT
	movsx	edx, BYTE PTR 4096[rbx]
	movsx	esi, BYTE PTR 8192[rbx]
	xor	eax, eax
	lea	rdi, .LC4[rip]
	call	printf@PLT
	mov	esi, 1
	xor	r10d, r10d
	xor	r9d, r9d
	or	r8, -1
	lea	rdi, page[rip]
	mov	eax, 10
	mov	rdx, rsi
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	lea	rdi, .LC0[rip]
	mov	rsi, rax
	xor	eax, eax
	call	printf@PLT
	movsx	esi, BYTE PTR page[rip]
	mov	rdi, rbp
	xor	eax, eax
	mov	BYTE PTR page[rip+4096], 7
	add	esi, 7
	call	printf@PLT
	pop	rdx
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
