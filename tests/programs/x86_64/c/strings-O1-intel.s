# exit: 3
	.file	"strings.c"
	.intel_syntax noprefix
	.text
	.type	print_num, @function
print_num:
.LFB655:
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
.LFE655:
	.size	print_num, .-print_num
	.type	find, @function
find:
.LFB659:
	.cfi_startproc
	mov	eax, 0
	movdqu	xmm1, XMMWORD PTR [rsi]
	jmp	.L10
.L8:
	pcmpistrm	xmm1, xmm2, 12
	je	.L11
	add	rax, 8
.L10:
	movdqu	xmm2, XMMWORD PTR [rdi+rax]
	pcmpistri	xmm1, xmm2, 12
	cmp	ecx, 15
	jg	.L8
	pcmpistrm	xmm1, xmm2, 12
	jnc	.L8
	cmp	ecx, 7
	jg	.L8
	movsx	rcx, ecx
	add	rax, rcx
	ret
.L11:
	mov	rax, -1
	ret
	.cfi_endproc
.LFE659:
	.size	find, .-find
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC7:
	.string	"abc"
.LC8:
	.string	"abd"
	.text
	.globl	main
	.type	main, @function
main:
.LFB662:
	.cfi_startproc
	endbr64
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	pxor	xmm0, xmm0
	pcmpistrm	xmm0, XMMWORD PTR .LC0[rip], 8
	mov	eax, 0
	lea	rdx, text[rip]
	pxor	xmm1, xmm1
	je	.L31
.L13:
	add	rax, 16
	movdqa	xmm6, XMMWORD PTR [rdx+rax]
	pcmpistrm	xmm1, xmm6, 8
	jne	.L13
	pxor	xmm1, xmm1
	pcmpistri	xmm1, xmm6, 8
.L16:
	movsx	rdi, ecx
	add	rdi, rax
	call	print_num
	movdqa	xmm0, XMMWORD PTR .LC1[rip]
	pcmpistrm	xmm0, XMMWORD PTR .LC0[rip], 0
	jc	.L23
	movdqa	xmm5, XMMWORD PTR .LC0[rip]
	mov	eax, 0
	movdqa	xmm1, XMMWORD PTR .LC1[rip]
	lea	rdx, text[rip]
	movdqa	xmm2, xmm1
.L15:
	pcmpistrm	xmm1, xmm5, 0
	je	.L24
	add	rax, 16
	movdqa	xmm5, XMMWORD PTR [rdx+rax]
	pcmpistrm	xmm2, xmm5, 0
	jnc	.L15
.L14:
	movdqa	xmm1, XMMWORD PTR .LC1[rip]
	pcmpistri	xmm1, xmm5, 0
	movsx	rdi, ecx
	add	rdi, rax
.L17:
	add	rdi, 1
	call	print_num
	movdqa	xmm0, XMMWORD PTR .LC2[rip]
	pcmpistrm	xmm0, XMMWORD PTR .LC0[rip], 0
	jc	.L32
	movdqa	xmm4, XMMWORD PTR .LC0[rip]
	mov	eax, 0
	movdqa	xmm1, XMMWORD PTR .LC2[rip]
	lea	rdx, text[rip]
	movdqa	xmm2, xmm1
.L18:
	pcmpistrm	xmm1, xmm4, 0
	je	.L26
	add	rax, 16
	movdqa	xmm4, XMMWORD PTR [rdx+rax]
	pcmpistrm	xmm2, xmm4, 0
	jnc	.L18
.L20:
	movdqa	xmm1, XMMWORD PTR .LC2[rip]
	pcmpistri	xmm1, xmm4, 0
	movsx	rdi, ecx
	add	rdi, rax
.L19:
	add	rdi, 1
	call	print_num
	lea	rsi, needles.0[rip]
	lea	rbx, text[rip]
	mov	rdi, rbx
	call	find
	lea	rdi, 1[rax]
	call	print_num
	lea	rsi, needles.0[rip+16]
	mov	rdi, rbx
	call	find
	lea	rdi, 1[rax]
	call	print_num
	movdqa	xmm0, XMMWORD PTR .LC3[rip]
	mov	eax, 4
	mov	edx, 12
	pcmpestrm	xmm0, XMMWORD PTR .LC4[rip], 4
	movd	edi, xmm0
	movzx	edi, di
	popcnt	edi, edi
	call	print_num
	movdqa	xmm0, XMMWORD PTR .LC5[rip]
	mov	ebx, 16
	mov	eax, ebx
	mov	edx, ebx
	pcmpestri	xmm0, XMMWORD PTR .LC6[rip], 24
	movsx	rdi, ecx
	call	print_num
	movdqu	xmm3, XMMWORD PTR .LC7[rip]
	mov	eax, ebx
	mov	edx, ebx
	pcmpestri	xmm3, XMMWORD PTR .LC8[rip], 24
	cmp	ecx, 2
	sete	al
	movzx	eax, al
	lea	eax, [rax+rax*2]
	pop	rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L31:
	.cfi_restore_state
	pcmpistri	xmm1, XMMWORD PTR .LC0[rip], 8
	jmp	.L16
.L23:
	movdqa	xmm5, XMMWORD PTR .LC0[rip]
	mov	eax, 0
	jmp	.L14
.L24:
	mov	rdi, -1
	jmp	.L17
.L32:
	movdqa	xmm4, XMMWORD PTR .LC0[rip]
	mov	eax, 0
	jmp	.L20
.L26:
	mov	rdi, -1
	jmp	.L19
	.cfi_endproc
.LFE662:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	needles.0, @object
	.size	needles.0, 32
needles.0:
	.string	"lazy"
	.zero	11
	.string	"cat"
	.zero	12
	.align 16
	.type	text, @object
	.size	text, 64
text:
	.string	"The quick brown fox jumps over the lazy dog, then naps."
	.zero	8
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.byte	84
	.byte	104
	.byte	101
	.byte	32
	.byte	113
	.byte	117
	.byte	105
	.byte	99
	.byte	107
	.byte	32
	.byte	98
	.byte	114
	.byte	111
	.byte	119
	.byte	110
	.byte	32
	.align 16
.LC1:
	.byte	120
	.byte	122
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.align 16
.LC2:
	.byte	33
	.byte	63
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.align 16
.LC3:
	.byte	97
	.byte	122
	.byte	65
	.byte	90
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.align 16
.LC4:
	.byte	113
	.byte	117
	.byte	105
	.byte	99
	.byte	107
	.byte	32
	.byte	98
	.byte	114
	.byte	111
	.byte	119
	.byte	110
	.byte	32
	.byte	102
	.byte	111
	.byte	120
	.byte	32
	.align 16
.LC5:
	.byte	115
	.byte	97
	.byte	109
	.byte	101
	.byte	32
	.byte	112
	.byte	114
	.byte	101
	.byte	102
	.byte	105
	.byte	120
	.byte	58
	.byte	32
	.byte	97
	.byte	98
	.byte	99
	.align 16
.LC6:
	.byte	115
	.byte	97
	.byte	109
	.byte	101
	.byte	32
	.byte	112
	.byte	114
	.byte	101
	.byte	102
	.byte	105
	.byte	120
	.byte	58
	.byte	32
	.byte	97
	.byte	98
	.byte	100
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
