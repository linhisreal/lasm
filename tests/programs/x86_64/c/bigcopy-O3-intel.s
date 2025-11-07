# exit: 0
	.file	"bigcopy.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.type	ends.isra.0, @function
ends.isra.0:
.LFB5:
	.cfi_startproc
	lea	rax, [rdi+rdi*4]
	lea	rcx, [rax+rax*4]
	lea	rax, [rsi+rsi*4]
	add	rax, rax
	lea	rax, [rax+rcx*4]
	add	rax, rdx
	ret
	.cfi_endproc
.LFE5:
	.size	ends.isra.0, .-ends.isra.0
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB4:
	.cfi_startproc
	endbr64
	sub	rsp, 40
	.cfi_def_cfa_offset 48
	mov	esi, 4
	mov	edx, 7
	mov	edi, 3
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	xor	eax, eax
	mov	r8, rsp
	movabs	r10, -3689348814741910323
	call	ends.isra.0
	mov	BYTE PTR 23[rsp], 10
	mov	esi, 22
	mov	rcx, rax
	.p2align 4,,10
	.p2align 3
.L4:
	mov	rax, rcx
	mov	r9, rsi
	mul	r10
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r8+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L4
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	edi, 3
	xor	edx, edx
	mov	esi, 4
	movabs	r10, -3689348814741910323
	call	ends.isra.0
	mov	BYTE PTR 23[rsp], 10
	mov	edi, 22
	mov	rcx, rax
	.p2align 4,,10
	.p2align 3
.L5:
	mov	rax, rcx
	mov	r9, rdi
	mul	r10
	mov	rax, rcx
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR [r8+rdi], al
	mov	rax, rcx
	sub	rdi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L5
	movsx	rdx, r9d
	mov	eax, 1
	lea	rsi, [r8+rdx]
	mov	edx, 24
	mov	rdi, rax
	sub	edx, r9d
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR 24[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L10
	xor	eax, eax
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
