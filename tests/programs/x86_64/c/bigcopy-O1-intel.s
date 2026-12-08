# exit: 0
	.file	"bigcopy.c"
	.intel_syntax noprefix
	.text
	.type	print_num, @function
print_num:
.LFB2:
	.cfi_startproc
	sub	rsp, 40
	.cfi_def_cfa_offset 48
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	xor	eax, eax
	mov	BYTE PTR 23[rsp], 10
	mov	ecx, 22
	movabs	r9, -3689348814741910323
.L2:
	mov	rax, rdi
	mul	r9
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	mov	rax, rdi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR [rsp+rcx], al
	mov	rax, rdi
	mov	rdi, rdx
	mov	r8, rcx
	sub	rcx, 1
	cmp	rax, 9
	ja	.L2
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
	jne	.L6
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L6:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2:
	.size	print_num, .-print_num
	.type	ends, @function
ends:
.LFB3:
	.cfi_startproc
	mov	rax, QWORD PTR 8[rsp]
	lea	rax, [rax+rax*4]
	lea	rdx, [rax+rax*4]
	mov	rax, QWORD PTR 160[rsp]
	lea	rax, [rax+rax*4]
	add	rax, rax
	lea	rax, [rax+rdx*4]
	add	rax, QWORD PTR 320[rsp]
	ret
	.cfi_endproc
.LFE3:
	.size	ends, .-ends
	.globl	main
	.type	main, @function
main:
.LFB4:
	.cfi_startproc
	endbr64
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	sub	rsp, 336
	.cfi_def_cfa_offset 352
	mov	ebx, 40
	mov	rax, QWORD PTR fs:[rbx]
	mov	QWORD PTR 328[rsp], rax
	xor	eax, eax
	mov	rdi, rsp
	lea	rsi, g[rip]
	mov	rcx, rbx
	rep movsq
	mov	QWORD PTR 312[rsp], 7
	sub	rsp, 320
	.cfi_def_cfa_offset 672
	lea	rsi, 320[rsp]
	mov	rdi, rsp
	mov	rcx, rbx
	rep movsq
	call	ends
	add	rsp, 320
	.cfi_def_cfa_offset 352
	mov	rdi, rax
	call	print_num
	sub	rsp, 320
	.cfi_def_cfa_offset 672
	lea	rsi, g[rip]
	mov	rdi, rsp
	mov	rcx, rbx
	rep movsq
	call	ends
	add	rsp, 320
	.cfi_def_cfa_offset 352
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR 328[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L11
	mov	eax, 0
	add	rsp, 336
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
.L11:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	g, @object
	.size	g, 320
g:
	.quad	3
	.quad	1
	.quad	4
	.quad	1
	.quad	5
	.quad	9
	.quad	2
	.quad	6
	.quad	5
	.quad	3
	.quad	5
	.quad	8
	.quad	9
	.quad	7
	.quad	9
	.quad	3
	.quad	2
	.quad	3
	.quad	8
	.quad	4
	.zero	160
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
