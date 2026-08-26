	.file	"protect.c"
	.intel_syntax noprefix
	.text
	.type	call, @function
call:
.LFB0:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	QWORD PTR -24[rbp], rdi
	mov	QWORD PTR -32[rbp], rsi
	mov	QWORD PTR -40[rbp], rdx
	mov	QWORD PTR -48[rbp], rcx
	mov	QWORD PTR -56[rbp], r8
	mov	r10, QWORD PTR -56[rbp]
	mov	r8, -1
	mov	r9d, 0
	mov	rax, QWORD PTR -24[rbp]
	mov	rdi, QWORD PTR -32[rbp]
	mov	rsi, QWORD PTR -40[rbp]
	mov	rdx, QWORD PTR -48[rbp]
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	mov	QWORD PTR -8[rbp], rax
	mov	rax, QWORD PTR -8[rbp]
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	call, .-call
	.local	page
	.comm	page,8192,4096
	.section	.rodata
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
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	rbx
	sub	rsp, 24
	.cfi_offset 3, -24
	mov	r8d, 34
	mov	ecx, 3
	mov	edx, 16384
	mov	esi, 0
	mov	edi, 9
	call	call
	mov	QWORD PTR -24[rbp], rax
	mov	DWORD PTR -28[rbp], 0
	jmp	.L4
.L5:
	mov	eax, DWORD PTR -28[rbp]
	lea	edx, 4095[rax]
	test	eax, eax
	cmovs	eax, edx
	sar	eax, 12
	lea	ecx, 97[rax]
	mov	eax, DWORD PTR -28[rbp]
	movsx	rdx, eax
	mov	rax, QWORD PTR -24[rbp]
	add	rax, rdx
	mov	edx, ecx
	mov	BYTE PTR [rax], dl
	add	DWORD PTR -28[rbp], 1
.L4:
	cmp	DWORD PTR -28[rbp], 16383
	jle	.L5
	mov	rax, QWORD PTR -24[rbp]
	add	rax, 1
	mov	r8d, 0
	mov	ecx, 1
	mov	edx, 4096
	mov	rsi, rax
	mov	edi, 10
	call	call
	mov	rsi, rax
	lea	rax, .LC0[rip]
	mov	rdi, rax
	mov	eax, 0
	call	printf@PLT
	mov	rax, QWORD PTR -24[rbp]
	add	rax, 4096
	mov	r8d, 0
	mov	ecx, 0
	mov	edx, 4096
	mov	rsi, rax
	mov	edi, 10
	call	call
	mov	rsi, rax
	lea	rax, .LC0[rip]
	mov	rdi, rax
	mov	eax, 0
	call	printf@PLT
	mov	rax, QWORD PTR -24[rbp]
	add	rax, 4096
	mov	r8d, 0
	mov	ecx, 3
	mov	rdx, rax
	mov	esi, 1
	mov	edi, 1
	call	call
	mov	rsi, rax
	lea	rax, .LC0[rip]
	mov	rdi, rax
	mov	eax, 0
	call	printf@PLT
	mov	rax, QWORD PTR -24[rbp]
	add	rax, 4096
	mov	r8d, 0
	mov	ecx, 1
	mov	edx, 4096
	mov	rsi, rax
	mov	edi, 10
	call	call
	mov	rsi, rax
	lea	rax, .LC0[rip]
	mov	rdi, rax
	mov	eax, 0
	call	printf@PLT
	mov	rax, QWORD PTR -24[rbp]
	add	rax, 8192
	movzx	eax, BYTE PTR [rax]
	movsx	ecx, al
	mov	rax, QWORD PTR -24[rbp]
	add	rax, 4096
	movzx	eax, BYTE PTR [rax]
	movsx	edx, al
	mov	rax, QWORD PTR -24[rbp]
	add	rax, 4095
	movzx	eax, BYTE PTR [rax]
	movsx	eax, al
	mov	esi, eax
	lea	rax, .LC1[rip]
	mov	rdi, rax
	mov	eax, 0
	call	printf@PLT
	mov	rax, QWORD PTR -24[rbp]
	add	rax, 8192
	mov	r8d, 0
	mov	ecx, 0
	mov	edx, 4096
	mov	rsi, rax
	mov	edi, 11
	call	call
	mov	rsi, rax
	lea	rax, .LC0[rip]
	mov	rdi, rax
	mov	eax, 0
	call	printf@PLT
	mov	rax, QWORD PTR -24[rbp]
	add	rax, 12288
	mov	r8d, 0
	mov	ecx, 3
	mov	edx, 5
	mov	rsi, rax
	mov	edi, 10
	call	call
	mov	rbx, rax
	mov	rax, QWORD PTR -24[rbp]
	mov	r8d, 0
	mov	ecx, 3
	mov	edx, 12288
	mov	rsi, rax
	mov	edi, 10
	call	call
	mov	rdx, rbx
	mov	rsi, rax
	lea	rax, .LC2[rip]
	mov	rdi, rax
	mov	eax, 0
	call	printf@PLT
	mov	rax, QWORD PTR -24[rbp]
	add	rax, 4096
	mov	r8d, 0
	mov	ecx, 3
	mov	edx, 1
	mov	rsi, rax
	mov	edi, 10
	call	call
	mov	rsi, rax
	lea	rax, .LC0[rip]
	mov	rdi, rax
	mov	eax, 0
	call	printf@PLT
	mov	rax, QWORD PTR -24[rbp]
	add	rax, 4096
	mov	BYTE PTR [rax], 122
	mov	rax, QWORD PTR -24[rbp]
	add	rax, 8192
	mov	r8d, 50
	mov	ecx, 1
	mov	edx, 4096
	mov	rsi, rax
	mov	edi, 9
	call	call
	mov	rdx, QWORD PTR -24[rbp]
	add	rdx, 8192
	cmp	rax, rdx
	sete	al
	movzx	eax, al
	mov	esi, eax
	lea	rax, .LC3[rip]
	mov	rdi, rax
	mov	eax, 0
	call	printf@PLT
	mov	rax, QWORD PTR -24[rbp]
	add	rax, 4096
	movzx	eax, BYTE PTR [rax]
	movsx	edx, al
	mov	rax, QWORD PTR -24[rbp]
	add	rax, 8192
	movzx	eax, BYTE PTR [rax]
	movsx	eax, al
	mov	esi, eax
	lea	rax, .LC4[rip]
	mov	rdi, rax
	mov	eax, 0
	call	printf@PLT
	lea	rax, page[rip]
	mov	r8d, 0
	mov	ecx, 1
	mov	edx, 1
	mov	rsi, rax
	mov	edi, 10
	call	call
	mov	rsi, rax
	lea	rax, .LC0[rip]
	mov	rdi, rax
	mov	eax, 0
	call	printf@PLT
	mov	BYTE PTR page[rip+4096], 7
	movzx	eax, BYTE PTR page[rip]
	movsx	edx, al
	movzx	eax, BYTE PTR page[rip+4096]
	movsx	eax, al
	add	eax, edx
	mov	esi, eax
	lea	rax, .LC3[rip]
	mov	rdi, rax
	mov	eax, 0
	call	printf@PLT
	mov	eax, 0
	mov	rbx, QWORD PTR -8[rbp]
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1:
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
