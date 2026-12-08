# exit: 4
	.file	"blockmatch.c"
	.intel_syntax noprefix
	.text
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB656:
	.cfi_startproc
	endbr64
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	sub	rsp, 32
	.cfi_def_cfa_offset 48
	movdqa	xmm0, XMMWORD PTR .LC1[rip]
	movdqa	xmm2, XMMWORD PTR .LC0[rip]
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	xor	eax, eax
	movdqa	xmm1, XMMWORD PTR .LC2[rip]
	mpsadbw	xmm2, xmm0, 0
	mpsadbw	xmm1, xmm0, 0
	phminposuw	xmm2, xmm2
	phminposuw	xmm1, xmm1
	pextrw	r8d, xmm2, 0
	pextrw	edx, xmm1, 0
	cmp	edx, r8d
	jb	.L2
	pextrw	r10d, xmm2, 1
.L3:
	movdqa	xmm1, XMMWORD PTR .LC3[rip]
	mpsadbw	xmm1, xmm0, 0
	phminposuw	xmm1, xmm1
	pextrw	edx, xmm1, 0
	cmp	edx, r8d
	jnb	.L4
	pextrw	r10d, xmm1, 1
	mov	r8d, edx
	add	r10d, 16
.L4:
	movdqa	xmm1, XMMWORD PTR .LC4[rip]
	mpsadbw	xmm1, xmm0, 0
	phminposuw	xmm1, xmm1
	pextrw	edx, xmm1, 0
	cmp	edx, r8d
	jnb	.L5
	pextrw	r10d, xmm1, 1
	mov	r8d, edx
	add	r10d, 24
.L5:
	movdqa	xmm1, XMMWORD PTR .LC5[rip]
	mpsadbw	xmm1, xmm0, 0
	phminposuw	xmm1, xmm1
	pextrw	edx, xmm1, 0
	cmp	edx, r8d
	jnb	.L6
	pextrw	r10d, xmm1, 1
	mov	r8d, edx
	add	r10d, 32
.L6:
	movdqa	xmm1, XMMWORD PTR .LC6[rip]
	mpsadbw	xmm1, xmm0, 0
	phminposuw	xmm1, xmm1
	pextrw	edx, xmm1, 0
	cmp	edx, r8d
	jnb	.L7
	pextrw	r10d, xmm1, 1
	mov	r8d, edx
	add	r10d, 40
.L7:
	movdqa	xmm1, XMMWORD PTR .LC7[rip]
	mpsadbw	xmm1, xmm0, 0
	phminposuw	xmm0, xmm1
	pextrw	edx, xmm0, 0
	cmp	edx, r8d
	jnb	.L8
	pextrw	r10d, xmm0, 1
	mov	r8d, edx
	add	r10d, 48
.L8:
	mov	BYTE PTR 23[rsp], 10
	mov	esi, r10d
	mov	ecx, 22
	mov	r9, rsp
	movabs	r11, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L9:
	mov	rax, rsi
	mov	rbx, rcx
	mul	r11
	mov	rax, rsi
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r9+rcx], al
	mov	rax, rsi
	sub	rcx, 1
	mov	rsi, rdx
	cmp	rax, 9
	ja	.L9
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, ebx
	sub	edx, ebx
	add	rsi, r9
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	BYTE PTR 23[rsp], 10
	mov	edi, r8d
	mov	ecx, 22
	movabs	r11, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L10:
	mov	rax, rdi
	mov	r8, rcx
	mul	r11
	mov	rax, rdi
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR [r9+rcx], al
	mov	rax, rdi
	sub	rcx, 1
	mov	rdi, rdx
	cmp	rax, 9
	ja	.L10
	movsx	rdx, r8d
	mov	eax, 1
	lea	rsi, [r9+rdx]
	mov	edx, 24
	mov	rdi, rax
	sub	edx, r8d
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	eax, r10d
	and	eax, 7
	mov	rdx, QWORD PTR 24[rsp]
	sub	rdx, QWORD PTR fs:40
	jne	.L16
	add	rsp, 32
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
.L2:
	.cfi_restore_state
	pextrw	r10d, xmm1, 1
	mov	r8d, edx
	add	r10d, 8
	jmp	.L3
.L16:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE656:
	.size	main, .-main
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.byte	12
	.byte	-56
	.byte	37
	.byte	91
	.byte	5
	.byte	-116
	.byte	66
	.byte	18
	.byte	-6
	.byte	3
	.byte	77
	.byte	-127
	.byte	44
	.byte	-66
	.byte	8
	.byte	61
	.align 16
.LC1:
	.byte	-108
	.byte	35
	.byte	-46
	.byte	84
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
	.byte	-6
	.byte	3
	.byte	77
	.byte	-127
	.byte	44
	.byte	-66
	.byte	8
	.byte	61
	.byte	99
	.byte	23
	.byte	-76
	.byte	7
	.byte	-105
	.byte	32
	.byte	-46
	.byte	88
	.align 16
.LC3:
	.byte	99
	.byte	23
	.byte	-76
	.byte	7
	.byte	-105
	.byte	32
	.byte	-46
	.byte	88
	.byte	14
	.byte	-86
	.byte	55
	.byte	-17
	.byte	2
	.byte	120
	.byte	73
	.byte	46
	.align 16
.LC4:
	.byte	14
	.byte	-86
	.byte	55
	.byte	-17
	.byte	2
	.byte	120
	.byte	73
	.byte	46
	.byte	-123
	.byte	9
	.byte	-34
	.byte	64
	.byte	17
	.byte	101
	.byte	-11
	.byte	30
	.align 16
.LC5:
	.byte	-123
	.byte	9
	.byte	-34
	.byte	64
	.byte	17
	.byte	101
	.byte	-11
	.byte	30
	.byte	-98
	.byte	81
	.byte	6
	.byte	-59
	.byte	49
	.byte	113
	.byte	26
	.byte	-90
	.align 16
.LC6:
	.byte	-98
	.byte	81
	.byte	6
	.byte	-59
	.byte	49
	.byte	113
	.byte	26
	.byte	-90
	.byte	71
	.byte	-21
	.byte	4
	.byte	-113
	.byte	58
	.byte	-67
	.byte	11
	.byte	97
	.align 16
.LC7:
	.byte	71
	.byte	-21
	.byte	4
	.byte	-113
	.byte	58
	.byte	-67
	.byte	11
	.byte	97
	.byte	-42
	.byte	35
	.byte	124
	.byte	79
	.byte	-94
	.byte	1
	.byte	-49
	.byte	52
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
