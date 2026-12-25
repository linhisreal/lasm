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
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB2:
	.cfi_startproc
	endbr64
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	xor	ebx, ebx
	sub	rsp, 176
	.cfi_def_cfa_offset 192
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 168[rsp], rax
	xor	eax, eax
	lea	rdx, 72[rsp]
	mov	rdi, rdx
	call	init
	lea	rdi, 8[rsp]
	call	fill
	mov	rsi, QWORD PTR malloc@GOTPCREL[rip]
	xor	eax, eax
.L4:
	xor	ecx, ecx
	cmp	QWORD PTR [rdx+rax*8], rsi
	sete	cl
	inc	rax
	add	ebx, ecx
	cmp	rax, 8
	jne	.L4
	mov	rcx, QWORD PTR free@GOTPCREL[rip]
	xor	eax, eax
	lea	rsi, 136[rsp]
.L5:
	xor	edx, edx
	cmp	QWORD PTR [rsi+rax], rcx
	sete	dl
	add	rax, 8
	add	ebx, edx
	cmp	rax, 32
	jne	.L5
	lea	rdi, .LC0[rip]
	call	[QWORD PTR 64[rsp]]
	xor	eax, eax
	mov	esi, ebx
	lea	rdi, .LC1[rip]
	call	printf@PLT
	mov	rax, QWORD PTR 168[rsp]
	sub	rax, QWORD PTR fs:40
	je	.L6
	call	__stack_chk_fail@PLT
.L6:
	add	rsp, 176
	.cfi_def_cfa_offset 16
	xor	eax, eax
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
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
