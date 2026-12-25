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
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	QWORD PTR -24[rbp], rdi
	mov	DWORD PTR -8[rbp], 0
	jmp	.L2
.L3:
	mov	rax, QWORD PTR -24[rbp]
	mov	edx, DWORD PTR -8[rbp]
	movsx	rdx, edx
	mov	rcx, QWORD PTR malloc@GOTPCREL[rip]
	mov	QWORD PTR [rax+rdx*8], rcx
	add	DWORD PTR -8[rbp], 1
.L2:
	cmp	DWORD PTR -8[rbp], 7
	jle	.L3
	mov	DWORD PTR -4[rbp], 0
	jmp	.L4
.L5:
	mov	rax, QWORD PTR -24[rbp]
	mov	edx, DWORD PTR -4[rbp]
	movsx	rdx, edx
	add	rdx, 8
	mov	rcx, QWORD PTR free@GOTPCREL[rip]
	mov	QWORD PTR [rax+rdx*8], rcx
	add	DWORD PTR -4[rbp], 1
.L4:
	cmp	DWORD PTR -4[rbp], 3
	jle	.L5
	nop
	nop
	pop	rbp
	.cfi_def_cfa 7, 8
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
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	QWORD PTR -24[rbp], rdi
	mov	DWORD PTR -4[rbp], 0
	jmp	.L7
.L8:
	mov	rax, QWORD PTR -24[rbp]
	mov	edx, DWORD PTR -4[rbp]
	movsx	rdx, edx
	mov	rcx, QWORD PTR puts@GOTPCREL[rip]
	mov	QWORD PTR [rax+rdx*8], rcx
	add	DWORD PTR -4[rbp], 1
.L7:
	cmp	DWORD PTR -4[rbp], 7
	jle	.L8
	nop
	nop
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1:
	.size	fill, .-fill
	.section	.rodata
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
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 192
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -8[rbp], rax
	xor	eax, eax
	lea	rax, -112[rbp]
	mov	rdi, rax
	call	init
	lea	rax, -176[rbp]
	mov	rdi, rax
	call	fill
	mov	DWORD PTR -188[rbp], 0
	mov	DWORD PTR -184[rbp], 0
	jmp	.L10
.L11:
	mov	eax, DWORD PTR -184[rbp]
	cdqe
	mov	rax, QWORD PTR -112[rbp+rax*8]
	mov	rdx, QWORD PTR malloc@GOTPCREL[rip]
	cmp	rax, rdx
	sete	al
	movzx	eax, al
	add	DWORD PTR -188[rbp], eax
	add	DWORD PTR -184[rbp], 1
.L10:
	cmp	DWORD PTR -184[rbp], 7
	jle	.L11
	mov	DWORD PTR -180[rbp], 0
	jmp	.L12
.L13:
	mov	eax, DWORD PTR -180[rbp]
	cdqe
	add	rax, 8
	mov	rax, QWORD PTR -112[rbp+rax*8]
	mov	rdx, QWORD PTR free@GOTPCREL[rip]
	cmp	rax, rdx
	sete	al
	movzx	eax, al
	add	DWORD PTR -188[rbp], eax
	add	DWORD PTR -180[rbp], 1
.L12:
	cmp	DWORD PTR -180[rbp], 3
	jle	.L13
	mov	rax, QWORD PTR -120[rbp]
	lea	rdx, .LC0[rip]
	mov	rdi, rdx
	call	rax
	mov	eax, DWORD PTR -188[rbp]
	mov	esi, eax
	lea	rax, .LC1[rip]
	mov	rdi, rax
	mov	eax, 0
	call	printf@PLT
	mov	eax, 0
	mov	rdx, QWORD PTR -8[rbp]
	sub	rdx, QWORD PTR fs:40
	je	.L15
	call	__stack_chk_fail@PLT
.L15:
	leave
	.cfi_def_cfa 7, 8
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
