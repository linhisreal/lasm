# exit: 134
	.file	"smash.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.type	fill.constprop.0, @function
fill.constprop.0:
.LFB6:
	.cfi_startproc
	lea	rax, 32[rdi]
.L2:
	mov	BYTE PTR [rdi], 120
	add	rdi, 2
	mov	BYTE PTR -1[rdi], 120
	cmp	rdi, rax
	jne	.L2
	ret
	.cfi_endproc
.LFE6:
	.size	fill.constprop.0, .-fill.constprop.0
	.p2align 4
	.type	victim.constprop.0.isra.0, @function
victim.constprop.0.isra.0:
.LFB8:
	.cfi_startproc
	sub	rsp, 24
	.cfi_def_cfa_offset 32
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 8[rsp], rax
	xor	eax, eax
	mov	rdi, rsp
	call	fill.constprop.0
	mov	rax, QWORD PTR 8[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L9
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L9:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE8:
	.size	victim.constprop.0.isra.0, .-victim.constprop.0.isra.0
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"before\n"
.LC1:
	.string	"after\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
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
	call	victim.constprop.0.isra.0
	mov	edx, 6
	mov	rax, rbx
	mov	rdi, rbx
	lea	rsi, .LC1[rip]
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xor	eax, eax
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
