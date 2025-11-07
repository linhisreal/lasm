# exit: 0
	.file	"fib.c"
	.intel_syntax noprefix
	.text
	.type	fib, @function
fib:
.LFB3:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	sub	rsp, 8
	.cfi_def_cfa_offset 32
	mov	rbx, rdi
	cmp	rdi, 1
	jg	.L4
.L2:
	mov	rax, rbx
	add	rsp, 8
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
.L4:
	.cfi_restore_state
	lea	rdi, -1[rdi]
	call	fib
	mov	rbp, rax
	lea	rdi, -2[rbx]
	call	fib
	lea	rbx, 0[rbp+rax]
	jmp	.L2
	.cfi_endproc
.LFE3:
	.size	fib, .-fib
	.globl	main
	.type	main, @function
main:
.LFB4:
	.cfi_startproc
	endbr64
	sub	rsp, 40
	.cfi_def_cfa_offset 48
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	xor	eax, eax
	mov	edi, 20
	call	fib
	mov	rcx, rax
	mov	BYTE PTR 23[rsp], 10
	mov	esi, 22
	movabs	r9, -3689348814741910323
.L6:
	mov	rax, rcx
	mul	r9
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	mov	rax, rcx
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [rsp+rsi], al
	mov	rax, rcx
	mov	rcx, rdx
	mov	r8, rsi
	sub	rsi, 1
	cmp	rax, 9
	ja	.L6
	mov	eax, 1
	movsx	rdx, r8d
	lea	rsi, [rsp+rdx]
	mov	edx, 24
	sub	edx, r8d
	movsx	rdx, edx
	mov	rdi, rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR 24[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L10
	mov	eax, 0
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L10:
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
