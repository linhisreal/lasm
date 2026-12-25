# exit: 0
	.file	"null_lookup.c"
	.intel_syntax noprefix
	.text
	.globl	find
	.type	find, @function
find:
.LFB0:
	.cfi_startproc
	endbr64
	mov	rax, rdi
	test	rdi, rdi
	je	.L1
.L3:
	cmp	DWORD PTR [rax], esi
	je	.L1
	mov	rax, QWORD PTR 8[rax]
	test	rax, rax
	jne	.L3
.L1:
	ret
	.cfi_endproc
.LFE0:
	.size	find, .-find
	.globl	get
	.type	get, @function
get:
.LFB1:
	.cfi_startproc
	endbr64
	mov	esi, edi
	lea	rdi, b[rip]
	call	find
	test	rax, rax
	je	.L8
	mov	eax, DWORD PTR 4[rax]
	ret
.L8:
	mov	eax, DWORD PTR ds:4
	ret
	.cfi_endproc
.LFE1:
	.size	get, .-get
	.globl	two
	.type	two, @function
two:
.LFB3:
	.cfi_startproc
	endbr64
	lea	rax, a[rip]
	cmp	edi, 1
	je	.L11
	cmp	edi, 2
	lea	rax, b[rip]
	mov	edx, 0
	cmovne	rax, rdx
.L11:
	mov	eax, DWORD PTR 4[rax]
	ret
	.cfi_endproc
.LFE3:
	.size	two, .-two
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%d %d %d %d\n"
	.text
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
	mov	edi, 2
	call	two
	mov	r12d, eax
	mov	edi, 1
	call	two
	mov	ebp, eax
	mov	edi, 2
	call	get
	mov	ebx, eax
	mov	edi, 1
	call	get
	mov	esi, eax
	mov	r8d, r12d
	mov	ecx, ebp
	mov	edx, ebx
	lea	rdi, .LC0[rip]
	mov	eax, 0
	call	printf@PLT
	mov	eax, 0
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
	.section	.data.rel.local,"aw"
	.align 16
	.type	b, @object
	.size	b, 16
b:
	.long	2
	.long	20
	.quad	a
	.data
	.align 16
	.type	a, @object
	.size	a, 16
a:
	.long	1
	.long	10
	.quad	0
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
