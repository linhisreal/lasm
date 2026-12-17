# exit: 3
	.file	"strings.c"
	.intel_syntax noprefix
	.text
	.type	print_num, @function
print_num:
.LFB650:
	.cfi_startproc
	sub	rsp, 40
	.cfi_def_cfa_offset 48
	mov	ecx, 22
	mov	r9d, 10
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	xor	eax, eax
	mov	BYTE PTR 23[rsp], 10
.L2:
	mov	rax, rdi
	xor	edx, edx
	mov	r8, rcx
	mov	rsi, rsp
	div	r9
	add	edx, 48
	mov	BYTE PTR [rsp+rcx], dl
	mov	rdx, rdi
	dec	rcx
	mov	rdi, rax
	cmp	rdx, 9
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
	je	.L3
	call	__stack_chk_fail@PLT
.L3:
	add	rsp, 40
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE650:
	.size	print_num, .-print_num
	.type	find.constprop.0, @function
find.constprop.0:
.LFB658:
	.cfi_startproc
	movaps	xmm2, XMMWORD PTR [rdi]
	xor	eax, eax
	lea	rdx, text[rip]
.L10:
	movups	xmm1, XMMWORD PTR [rdx+rax]
	pcmpistri	xmm2, xmm1, 12
	cmp	ecx, 15
	jg	.L8
	pcmpistrm	xmm2, xmm1, 12
	jnc	.L8
	cmp	ecx, 7
	jg	.L8
	movsx	rcx, ecx
	add	rax, rcx
	ret
.L8:
	pcmpistrm	xmm2, xmm1, 12
	je	.L11
	add	rax, 8
	jmp	.L10
.L11:
	or	rax, -1
	ret
	.cfi_endproc
.LFE658:
	.size	find.constprop.0, .-find.constprop.0
	.type	find_any.constprop.0, @function
find_any.constprop.0:
.LFB659:
	.cfi_startproc
	movaps	xmm2, XMMWORD PTR [rdi]
	xor	edx, edx
	lea	rax, text[rip]
.L21:
	movaps	xmm1, XMMWORD PTR [rax+rdx]
	pcmpistri	xmm2, xmm1, 0
	jnc	.L19
	movsx	rax, ecx
	add	rax, rdx
	ret
.L19:
	pcmpistrm	xmm2, xmm1, 0
	je	.L22
	add	rdx, 16
	jmp	.L21
.L22:
	or	rax, -1
	ret
	.cfi_endproc
.LFE659:
	.size	find_any.constprop.0, .-find_any.constprop.0
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC4:
	.string	"abc"
.LC5:
	.string	"abd"
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB657:
	.cfi_startproc
	endbr64
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	xor	eax, eax
	lea	rdx, text[rip]
	xorps	xmm0, xmm0
.L26:
	pcmpistri	xmm0, XMMWORD PTR [rdx+rax], 8
	je	.L29
	add	rax, 16
	jmp	.L26
.L29:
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
	movaps	xmm0, XMMWORD PTR .LC0[rip]
	pcmpestrm	xmm0, XMMWORD PTR .LC1[rip], 4
	movd	edi, xmm0
	popcnt	di, di
	movzx	edi, di
	call	print_num
	mov	eax, ebx
	mov	edx, ebx
	movaps	xmm0, XMMWORD PTR .LC2[rip]
	pcmpestri	xmm0, XMMWORD PTR .LC3[rip], 24
	movsx	rdi, ecx
	call	print_num
	mov	eax, ebx
	mov	edx, ebx
	movups	xmm1, XMMWORD PTR .LC4[rip]
	pcmpestri	xmm1, XMMWORD PTR .LC5[rip], 24
	xor	eax, eax
	pop	rbx
	.cfi_def_cfa_offset 8
	cmp	ecx, 2
	sete	al
	lea	eax, [rax+rax*2]
	ret
	.cfi_endproc
.LFE657:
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
.LC1:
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
.LC2:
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
