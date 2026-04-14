# exit: 4
	.file	"sum.c"
	.intel_syntax noprefix
	.text
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB3:
	.cfi_startproc
	endbr64
	sub	rsp, 40
	.cfi_def_cfa_offset 48
	mov	esi, 22
	movabs	rcx, 1099635084562
	movabs	rdi, -3689348814741910323
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	xor	eax, eax
	mov	BYTE PTR 23[rsp], 10
	mov	r8, rsp
	.p2align 4,,10
	.p2align 3
.L2:
	mov	rax, rcx
	mul	rdi
	shr	rdx, 3
	lea	rax, [rdx+rdx*4]
	add	rax, rax
	sub	rcx, rax
	add	ecx, 48
	mov	BYTE PTR [r8+rsi], cl
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rsi, 9
	jne	.L2
	mov	eax, 1
	lea	rsi, 10[rsp]
	mov	edx, 14
	mov	rdi, rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	lea	rax, values[rip]
	xor	edx, edx
	lea	rcx, 40[rax]
	.p2align 4,,10
	.p2align 3
.L4:
	cmp	QWORD PTR [rax], 1001
	sbb	edx, -1
	add	rax, 8
	cmp	rcx, rax
	jne	.L4
	mov	rax, QWORD PTR 24[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L10
	mov	eax, edx
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L10:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	values, @object
	.size	values, 40
values:
	.quad	5
	.quad	-7
	.quad	1099511627776
	.quad	123456789
	.quad	-1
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
