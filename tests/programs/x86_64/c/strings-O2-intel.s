# exit: 3
	.file	"strings.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.type	print_num, @function
print_num:
.LFB655:
	.cfi_startproc
	sub	rsp, 40
	.cfi_def_cfa_offset 48
	mov	rcx, rdi
	movabs	r9, -3689348814741910323
	mov	edi, 22
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	xor	eax, eax
	mov	BYTE PTR 23[rsp], 10
	mov	rsi, rsp
	.p2align 4,,10
	.p2align 3
.L2:
	mov	rax, rcx
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	r8, [rdx+rdx*4]
	add	r8, r8
	sub	rax, r8
	mov	r8, rdi
	add	eax, 48
	mov	BYTE PTR [rsi+rdi], al
	mov	rax, rcx
	sub	rdi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L2
	movsx	rdx, r8d
	mov	eax, 1
	add	rsi, rdx
	mov	edx, 24
	mov	rdi, rax
	sub	edx, r8d
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR 24[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L7
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L7:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE655:
	.size	print_num, .-print_num
	.p2align 4
	.type	find.constprop.0, @function
find.constprop.0:
.LFB663:
	.cfi_startproc
	movdqa	xmm1, XMMWORD PTR [rdi]
	xor	eax, eax
	lea	rdx, text[rip]
	jmp	.L11
	.p2align 4,,10
	.p2align 3
.L20:
	add	rax, 8
.L11:
	movdqu	xmm2, XMMWORD PTR [rdx+rax]
	pcmpistri	xmm1, xmm2, 12
	cmp	ecx, 15
	jg	.L9
	pcmpistrm	xmm1, xmm2, 12
	jnc	.L9
	cmp	ecx, 7
	jle	.L19
.L9:
	pcmpistrm	xmm1, xmm2, 12
	jne	.L20
	mov	rax, -1
	ret
.L19:
	movsx	rcx, ecx
	add	rax, rcx
	ret
	.cfi_endproc
.LFE663:
	.size	find.constprop.0, .-find.constprop.0
	.p2align 4
	.type	find_any.constprop.0, @function
find_any.constprop.0:
.LFB664:
	.cfi_startproc
	movdqa	xmm1, XMMWORD PTR [rdi]
	movdqa	xmm3, XMMWORD PTR .LC0[rip]
	mov	edx, 0
	lea	rax, text[rip]
	pcmpistrm	xmm1, xmm3, 0
	movdqa	xmm2, xmm3
	jnc	.L22
	jmp	.L24
	.p2align 4,,10
	.p2align 3
.L28:
	add	rdx, 16
	movdqa	xmm2, XMMWORD PTR [rax+rdx]
	pcmpistrm	xmm1, xmm2, 0
	jc	.L24
.L22:
	pcmpistrm	xmm1, xmm2, 0
	jne	.L28
	or	rax, -1
	ret
.L24:
	pcmpistri	xmm1, xmm2, 0
	movsx	rax, ecx
	add	rax, rdx
	ret
	.cfi_endproc
.LFE664:
	.size	find_any.constprop.0, .-find_any.constprop.0
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC5:
	.string	"abc"
.LC6:
	.string	"abd"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB662:
	.cfi_startproc
	endbr64
	pxor	xmm0, xmm0
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	mov	eax, 0
	pcmpistri	xmm0, XMMWORD PTR .LC0[rip], 8
	je	.L32
	lea	rdx, text[rip]
	.p2align 4,,10
	.p2align 3
.L30:
	add	rax, 16
	pcmpistri	xmm0, XMMWORD PTR [rdx+rax], 8
	jne	.L30
.L32:
	movsx	rdi, ecx
	mov	ebx, 16
	add	rdi, rax
	call	print_num
	lea	rdi, sets.1[rip]
	call	find_any.constprop.0
	lea	rdi, 1[rax]
	call	print_num
	lea	rdi, sets.1[rip+16]
	call	find_any.constprop.0
	lea	rdi, 1[rax]
	call	print_num
	lea	rdi, needles.0[rip]
	call	find.constprop.0
	lea	rdi, 1[rax]
	call	print_num
	lea	rdi, needles.0[rip+16]
	call	find.constprop.0
	lea	rdi, 1[rax]
	call	print_num
	mov	eax, 4
	mov	edx, 12
	movdqa	xmm0, XMMWORD PTR .LC1[rip]
	pcmpestrm	xmm0, XMMWORD PTR .LC2[rip], 4
	movd	edi, xmm0
	popcnt	di, di
	movzx	edi, di
	call	print_num
	mov	eax, ebx
	mov	edx, ebx
	movdqa	xmm0, XMMWORD PTR .LC3[rip]
	pcmpestri	xmm0, XMMWORD PTR .LC4[rip], 24
	movsx	rdi, ecx
	call	print_num
	mov	eax, ebx
	mov	edx, ebx
	pop	rbx
	.cfi_def_cfa_offset 8
	movdqu	xmm1, XMMWORD PTR .LC5[rip]
	pcmpestri	xmm1, XMMWORD PTR .LC6[rip], 24
	xor	eax, eax
	cmp	ecx, 2
	sete	al
	lea	eax, [rax+rax*2]
	ret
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
	.align 32
	.type	sets.1, @object
	.size	sets.1, 32
sets.1:
	.string	"xz"
	.zero	13
	.string	"!?"
	.zero	13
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
.LC2:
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
.LC3:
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
.LC4:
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
