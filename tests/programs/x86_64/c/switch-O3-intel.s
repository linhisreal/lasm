# exit: 0
	.file	"switch.c"
	.intel_syntax noprefix
	.text
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB4:
	.cfi_startproc
	endbr64
	push	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	sub	rsp, 48
	.cfi_def_cfa_offset 80
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 40[rsp], rax
	xor	eax, eax
	mov	DWORD PTR 12[rsp], 8
	mov	eax, DWORD PTR 12[rsp]
	test	eax, eax
	jle	.L5
	xor	r10d, r10d
	xor	ebx, ebx
	lea	r8, 16[rsp]
	mov	edi, 1
	lea	r12, CSWTCH.7[rip]
	mov	ebp, 24
	movabs	r9, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L2:
	mov	rax, -1
	cmp	r10, 6
	ja	.L3
	movsx	rax, DWORD PTR [r12+r10*4]
.L3:
	mov	BYTE PTR 39[rsp], 10
	add	rbx, rax
	mov	ecx, 22
	mov	rsi, rbx
	.p2align 4,,10
	.p2align 3
.L4:
	mov	rax, rsi
	mul	r9
	mov	rax, rsi
	shr	rdx, 3
	lea	r11, [rdx+rdx*4]
	add	r11, r11
	sub	rax, r11
	mov	r11, rcx
	add	eax, 48
	mov	BYTE PTR [r8+rcx], al
	mov	rax, rsi
	sub	rcx, 1
	mov	rsi, rdx
	cmp	rax, 9
	ja	.L4
	mov	edx, ebp
	movsx	rsi, r11d
	mov	rax, rdi
	sub	edx, r11d
	add	rsi, r8
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	eax, DWORD PTR 12[rsp]
	add	r10, 1
	cmp	eax, r10d
	jg	.L2
.L5:
	mov	rax, QWORD PTR 40[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L14
	add	rsp, 48
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	xor	eax, eax
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	ret
.L14:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.section	.rodata
	.align 16
	.type	CSWTCH.7, @object
	.size	CSWTCH.7, 28
CSWTCH.7:
	.long	11
	.long	23
	.long	37
	.long	41
	.long	59
	.long	67
	.long	73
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
