# exit: 3
	.file	"strings.c"
	.intel_syntax noprefix
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC9:
	.string	"abc"
.LC10:
	.string	"abd"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB662:
	.cfi_startproc
	endbr64
	sub	rsp, 40
	.cfi_def_cfa_offset 48
	movdqa	xmm7, XMMWORD PTR .LC0[rip]
	pxor	xmm1, xmm1
	lea	r9, text[rip]
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	xor	eax, eax
	pcmpistri	xmm1, xmm7, 8
	je	.L4
	.p2align 4,,10
	.p2align 3
.L2:
	add	rax, 16
	pcmpistri	xmm1, XMMWORD PTR [r9+rax], 8
	jne	.L2
.L4:
	mov	BYTE PTR 23[rsp], 10
	movsx	rcx, ecx
	mov	esi, 22
	mov	r8, rsp
	movabs	r11, -3689348814741910323
	add	rcx, rax
	.p2align 4,,10
	.p2align 3
.L3:
	mov	rax, rcx
	mov	r10, rsi
	mul	r11
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r8+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L3
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r10d
	sub	edx, r10d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movdqa	xmm2, XMMWORD PTR .LC1[rip]
	movdqa	xmm1, xmm7
	mov	eax, 0
	pcmpistrm	xmm2, xmm7, 0
	jnc	.L5
	jmp	.L7
	.p2align 4,,10
	.p2align 3
.L61:
	add	rax, 16
	movdqa	xmm1, XMMWORD PTR [r9+rax]
	pcmpistrm	xmm2, xmm1, 0
	jc	.L7
.L5:
	pcmpistrm	xmm2, xmm1, 0
	jne	.L61
	or	rcx, -1
	jmp	.L6
.L7:
	pcmpistri	xmm2, xmm1, 0
	movsx	rcx, ecx
	add	rcx, rax
.L6:
	mov	BYTE PTR 23[rsp], 10
	add	rcx, 1
	mov	esi, 22
	movabs	r11, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L8:
	mov	rax, rcx
	mov	r10, rsi
	mul	r11
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r8+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L8
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r10d
	sub	edx, r10d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movdqa	xmm1, XMMWORD PTR .LC2[rip]
	movdqa	xmm6, xmm7
	mov	eax, 0
	pcmpistrm	xmm1, xmm7, 0
	jnc	.L9
	jmp	.L11
	.p2align 4,,10
	.p2align 3
.L62:
	add	rax, 16
	movdqa	xmm6, XMMWORD PTR [r9+rax]
	pcmpistrm	xmm1, xmm6, 0
	jc	.L11
.L9:
	pcmpistrm	xmm1, xmm6, 0
	jne	.L62
	or	rcx, -1
	jmp	.L10
.L11:
	pcmpistri	xmm1, xmm6, 0
	movsx	rcx, ecx
	add	rcx, rax
.L10:
	mov	BYTE PTR 23[rsp], 10
	add	rcx, 1
	mov	esi, 22
	movabs	r11, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L12:
	mov	rax, rcx
	mov	r10, rsi
	mul	r11
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r8+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L12
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r10d
	sub	edx, r10d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movdqa	xmm1, XMMWORD PTR .LC3[rip]
	xor	eax, eax
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L64:
	add	rax, 8
.L15:
	movdqu	xmm5, XMMWORD PTR [r9+rax]
	pcmpistri	xmm1, xmm5, 12
	cmp	ecx, 15
	jg	.L13
	pcmpistrm	xmm1, xmm5, 12
	mov	edx, 0
	setc	dl
	cmp	ecx, 7
	jg	.L13
	test	edx, edx
	jne	.L63
.L13:
	pcmpistrm	xmm1, xmm5, 12
	jne	.L64
	xor	esi, esi
.L14:
	mov	BYTE PTR 23[rsp], 10
	mov	ecx, 22
	movabs	r11, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L16:
	mov	rax, rsi
	mov	r10, rcx
	mul	r11
	mov	rax, rsi
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r8+rcx], al
	mov	rax, rsi
	sub	rcx, 1
	mov	rsi, rdx
	cmp	rax, 9
	ja	.L16
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r10d
	sub	edx, r10d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movdqa	xmm1, XMMWORD PTR .LC4[rip]
	xor	eax, eax
	jmp	.L19
	.p2align 4,,10
	.p2align 3
.L66:
	add	rax, 8
.L19:
	movdqu	xmm4, XMMWORD PTR [r9+rax]
	pcmpistri	xmm1, xmm4, 12
	cmp	ecx, 15
	jg	.L17
	pcmpistrm	xmm1, xmm4, 12
	mov	edx, 0
	setc	dl
	cmp	ecx, 7
	jg	.L17
	test	edx, edx
	jne	.L65
.L17:
	pcmpistrm	xmm1, xmm4, 12
	jne	.L66
	xor	esi, esi
.L18:
	mov	BYTE PTR 23[rsp], 10
	mov	ecx, 22
	movabs	r10, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L20:
	mov	rax, rsi
	mov	r9, rcx
	mul	r10
	mov	rax, rsi
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r8+rcx], al
	mov	rax, rsi
	sub	rcx, 1
	mov	rsi, rdx
	cmp	rax, 9
	ja	.L20
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	eax, 4
	mov	edx, 12
	mov	BYTE PTR 23[rsp], 10
	movdqa	xmm0, XMMWORD PTR .LC5[rip]
	pcmpestrm	xmm0, XMMWORD PTR .LC6[rip], 4
	mov	esi, 22
	movabs	r10, -3689348814741910323
	movd	ecx, xmm0
	popcnt	cx, cx
	movzx	ecx, cx
	.p2align 4,,10
	.p2align 3
.L21:
	mov	rax, rcx
	mov	r9, rsi
	mul	r10
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r8+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L21
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r9d
	sub	edx, r9d
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	eax, 16
	mov	BYTE PTR 23[rsp], 10
	mov	esi, 22
	movdqa	xmm0, XMMWORD PTR .LC7[rip]
	movabs	r10, -3689348814741910323
	mov	edx, eax
	pcmpestri	xmm0, XMMWORD PTR .LC8[rip], 24
	movsx	rcx, ecx
	.p2align 4,,10
	.p2align 3
.L22:
	mov	rax, rcx
	mov	r9, rsi
	mul	r10
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r8+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L22
	movsx	rdx, r9d
	mov	eax, 1
	lea	rsi, [r8+rdx]
	mov	edx, 24
	mov	rdi, rax
	sub	edx, r9d
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	eax, 16
	movdqu	xmm3, XMMWORD PTR .LC9[rip]
	mov	edx, eax
	pcmpestri	xmm3, XMMWORD PTR .LC10[rip], 24
	xor	eax, eax
	cmp	ecx, 2
	sete	al
	lea	eax, [rax+rax*2]
	mov	rdx, QWORD PTR 24[rsp]
	sub	rdx, QWORD PTR fs:40
	jne	.L67
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L65:
	.cfi_restore_state
	movsx	rcx, ecx
	lea	rsi, 1[rax+rcx]
	jmp	.L18
.L63:
	movsx	rcx, ecx
	lea	rsi, 1[rax+rcx]
	jmp	.L14
.L67:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE662:
	.size	main, .-main
	.section	.rodata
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
	.byte	108
	.byte	97
	.byte	122
	.byte	121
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
	.byte	99
	.byte	97
	.byte	116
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
.LC5:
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
.LC6:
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
.LC7:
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
.LC8:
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
