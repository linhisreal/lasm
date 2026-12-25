# exit: 0
	.file	"shared_pointers.c"
	.intel_syntax noprefix
	.text
	.globl	init
	.type	init, @function
init:
.LFB0:
	.cfi_startproc
	endbr64
	mov	rax, QWORD PTR malloc@GOTPCREL[rip]
	mov	QWORD PTR [rdi], rax
	mov	QWORD PTR 8[rdi], rax
	mov	QWORD PTR 16[rdi], rax
	mov	QWORD PTR 24[rdi], rax
	mov	QWORD PTR 32[rdi], rax
	mov	QWORD PTR 40[rdi], rax
	mov	QWORD PTR 48[rdi], rax
	mov	QWORD PTR 56[rdi], rax
	mov	rax, QWORD PTR free@GOTPCREL[rip]
	mov	QWORD PTR 64[rdi], rax
	mov	QWORD PTR 72[rdi], rax
	mov	QWORD PTR 80[rdi], rax
	mov	QWORD PTR 88[rdi], rax
	ret
	.cfi_endproc
.LFE0:
	.size	init, .-init
	.globl	fill
	.type	fill, @function
fill:
.LFB1:
	.cfi_startproc
	endbr64
	mov	rax, QWORD PTR puts@GOTPCREL[rip]
	mov	QWORD PTR [rdi], rax
	mov	QWORD PTR 8[rdi], rax
	mov	QWORD PTR 16[rdi], rax
	mov	QWORD PTR 24[rdi], rax
	mov	QWORD PTR 32[rdi], rax
	mov	QWORD PTR 40[rdi], rax
	mov	QWORD PTR 48[rdi], rax
	mov	QWORD PTR 56[rdi], rax
	ret
	.cfi_endproc
.LFE1:
	.size	fill, .-fill
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"hey"
.LC1:
	.string	"%d\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB2:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	sub	rsp, 184
	.cfi_def_cfa_offset 208
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 168[rsp], rax
	xor	eax, eax
	lea	rbp, 64[rsp]
	mov	rdi, rbp
	call	init
	mov	rdi, rsp
	call	fill
	mov	rdx, rbp
	lea	rdi, 128[rsp]
	mov	rax, rbp
	mov	ebx, 0
	mov	rsi, QWORD PTR malloc@GOTPCREL[rip]
.L4:
	cmp	QWORD PTR [rax], rsi
	sete	cl
	movzx	ecx, cl
	add	ebx, ecx
	add	rax, 8
	cmp	rax, rdi
	jne	.L4
	add	rbp, 32
	mov	rcx, QWORD PTR free@GOTPCREL[rip]
.L5:
	cmp	QWORD PTR 64[rdx], rcx
	sete	al
	movzx	eax, al
	add	ebx, eax
	add	rdx, 8
	cmp	rdx, rbp
	jne	.L5
	lea	rdi, .LC0[rip]
	call	[QWORD PTR 56[rsp]]
	mov	esi, ebx
	lea	rdi, .LC1[rip]
	mov	eax, 0
	call	printf@PLT
	mov	rax, QWORD PTR 168[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L10
	mov	eax, 0
	add	rsp, 184
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
.L10:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2:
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
