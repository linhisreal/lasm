# exit: 0
	.file	"switch.c"
	.intel_syntax noprefix
	.text
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB4:
	.cfi_startproc
	endbr64
	push	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	xor	r8d, r8d
	xor	r9d, r9d
	mov	r10d, 10
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	mov	edi, 1
	lea	rbp, CSWTCH.7[rip]
	mov	r12d, 24
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	sub	rsp, 48
	.cfi_def_cfa_offset 80
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 40[rsp], rax
	xor	eax, eax
	mov	DWORD PTR 12[rsp], 8
	lea	rbx, 16[rsp]
.L2:
	mov	eax, DWORD PTR 12[rsp]
	cmp	eax, r8d
	jle	.L11
	or	rax, -1
	cmp	r8, 6
	ja	.L3
	movsx	rax, BYTE PTR 0[rbp+r8]
.L3:
	mov	BYTE PTR 39[rsp], 10
	add	r9, rax
	mov	ecx, 22
	mov	rsi, r9
.L4:
	mov	rax, rsi
	xor	edx, edx
	div	r10
	add	edx, 48
	mov	BYTE PTR [rcx+rbx], dl
	mov	rdx, rsi
	mov	rsi, rax
	mov	rax, rcx
	dec	rcx
	cmp	rdx, 9
	ja	.L4
	mov	edx, r12d
	movsx	rsi, eax
	sub	edx, eax
	add	rsi, rbx
	mov	rax, rdi
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	inc	r8
	jmp	.L2
.L11:
	mov	rax, QWORD PTR 40[rsp]
	sub	rax, QWORD PTR fs:40
	je	.L6
	call	__stack_chk_fail@PLT
.L6:
	add	rsp, 48
	.cfi_def_cfa_offset 32
	xor	eax, eax
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.section	.rodata
	.type	CSWTCH.7, @object
	.size	CSWTCH.7, 7
CSWTCH.7:
	.byte	11
	.byte	23
	.byte	37
	.byte	41
	.byte	59
	.byte	67
	.byte	73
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
