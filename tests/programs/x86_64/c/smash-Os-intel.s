# exit: 134
	.file	"smash.c"
	.intel_syntax noprefix
	.text
	.type	fill.constprop.0, @function
fill.constprop.0:
.LFB6:
	.cfi_startproc
	xor	eax, eax
.L2:
	lea	rdx, [rdi+rax]
	inc	rax
	mov	BYTE PTR [rdx], 120
	cmp	rax, 32
	jne	.L2
	ret
	.cfi_endproc
.LFE6:
	.size	fill.constprop.0, .-fill.constprop.0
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
	je	.L6
	call	__stack_chk_fail@PLT
.L6:
	add	rsp, 24
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE8:
	.size	victim.constprop.0.isra.0, .-victim.constprop.0.isra.0
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"before\n"
.LC1:
	.string	"after\n"
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB5:
	.cfi_startproc
	endbr64
	mov	edi, 1
	lea	rsi, .LC0[rip]
	push	rax
	.cfi_def_cfa_offset 16
	mov	edx, 7
	mov	rax, rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	call	victim.constprop.0.isra.0
	mov	edi, 1
	mov	edx, 6
	lea	rsi, .LC1[rip]
	mov	rax, rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xor	eax, eax
	pop	rdx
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
