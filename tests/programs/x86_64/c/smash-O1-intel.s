# exit: 134
	.file	"smash.c"
	.intel_syntax noprefix
	.text
	.type	fill, @function
fill:
.LFB3:
	.cfi_startproc
	test	esi, esi
	jle	.L1
	mov	rax, rdi
	movsx	rsi, esi
	add	rdi, rsi
.L3:
	mov	BYTE PTR [rax], 120
	add	rax, 1
	cmp	rax, rdi
	jne	.L3
.L1:
	ret
	.cfi_endproc
.LFE3:
	.size	fill, .-fill
	.type	victim, @function
victim:
.LFB4:
	.cfi_startproc
	sub	rsp, 24
	.cfi_def_cfa_offset 32
	mov	esi, edi
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 8[rsp], rax
	xor	eax, eax
	mov	rdi, rsp
	call	fill
	movsx	eax, BYTE PTR [rsp]
	mov	rdx, QWORD PTR 8[rsp]
	sub	rdx, QWORD PTR fs:40
	jne	.L8
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L8:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE4:
	.size	victim, .-victim
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"before\n"
.LC1:
	.string	"after\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB5:
	.cfi_startproc
	endbr64
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	mov	ebx, 1
	lea	rsi, .LC0[rip]
	mov	edx, 7
	mov	rax, rbx
	mov	rdi, rbx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	edi, 32
	call	victim
	lea	rsi, .LC1[rip]
	mov	edx, 6
	mov	rax, rbx
	mov	rdi, rbx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	eax, 0
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE5:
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
