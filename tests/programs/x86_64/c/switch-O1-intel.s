# exit: 0
	.file	"switch.c"
	.intel_syntax noprefix
	.text
	.globl	main
	.type	main, @function
main:
.LFB4:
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
	sub	rsp, 56
	.cfi_def_cfa_offset 112
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 40[rsp], rax
	xor	eax, eax
	mov	DWORD PTR 12[rsp], 8
	mov	eax, DWORD PTR 12[rsp]
	test	eax, eax
	jle	.L2
	mov	r9d, 0
	mov	r10d, 0
	mov	r15d, -1
	lea	rbx, .L5[rip]
	mov	r12d, 23
	mov	r14d, 73
	mov	r13d, 67
	mov	ebp, 11
	movabs	r8, -3689348814741910323
	jmp	.L13
.L11:
	mov	eax, ebp
.L10:
	cdqe
	add	r10, rax
	mov	rsi, r10
	mov	BYTE PTR 39[rsp], 10
	mov	ecx, 22
.L12:
	mov	rax, rsi
	mul	r8
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	mov	rax, rsi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR 16[rsp+rcx], al
	mov	rax, rsi
	mov	rsi, rdx
	mov	rdi, rcx
	sub	rcx, 1
	cmp	rax, 9
	ja	.L12
	mov	eax, 1
	movsx	rdx, edi
	lea	rsi, 16[rsp+rdx]
	mov	edx, 24
	sub	edx, edi
	movsx	rdx, edx
	mov	rdi, rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	add	r9d, 1
	mov	eax, DWORD PTR 12[rsp]
	cmp	eax, r9d
	jle	.L2
.L13:
	cmp	r9d, 6
	ja	.L3
	mov	eax, r9d
	movsx	rax, DWORD PTR [rbx+rax*4]
	add	rax, rbx
	notrack jmp	rax
	.section	.rodata
	.align 4
	.align 4
.L5:
	.long	.L11-.L5
	.long	.L15-.L5
	.long	.L9-.L5
	.long	.L8-.L5
	.long	.L7-.L5
	.long	.L6-.L5
	.long	.L4-.L5
	.text
.L9:
	mov	eax, 37
	jmp	.L10
.L8:
	mov	eax, 41
	jmp	.L10
.L7:
	mov	eax, 59
	jmp	.L10
.L6:
	mov	eax, r13d
	jmp	.L10
.L4:
	mov	eax, r14d
	jmp	.L10
.L3:
	mov	eax, r15d
	jmp	.L10
.L15:
	mov	eax, r12d
	jmp	.L10
.L2:
	mov	rax, QWORD PTR 40[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L19
	mov	eax, 0
	add	rsp, 56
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
.L19:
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
