# exit: 4
	.file	"blockmatch.c"
	.text
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB656:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	subq	$32, %rsp
	.cfi_def_cfa_offset 48
	movdqa	.LC1(%rip), %xmm0
	movdqa	.LC0(%rip), %xmm2
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movdqa	.LC2(%rip), %xmm1
	mpsadbw	$0, %xmm0, %xmm2
	mpsadbw	$0, %xmm0, %xmm1
	phminposuw	%xmm2, %xmm2
	phminposuw	%xmm1, %xmm1
	pextrw	$0, %xmm2, %r8d
	pextrw	$0, %xmm1, %edx
	cmpl	%r8d, %edx
	jb	.L2
	pextrw	$1, %xmm2, %r10d
.L3:
	movdqa	.LC3(%rip), %xmm1
	mpsadbw	$0, %xmm0, %xmm1
	phminposuw	%xmm1, %xmm1
	pextrw	$0, %xmm1, %edx
	cmpl	%r8d, %edx
	jnb	.L4
	pextrw	$1, %xmm1, %r10d
	movl	%edx, %r8d
	addl	$16, %r10d
.L4:
	movdqa	.LC4(%rip), %xmm1
	mpsadbw	$0, %xmm0, %xmm1
	phminposuw	%xmm1, %xmm1
	pextrw	$0, %xmm1, %edx
	cmpl	%r8d, %edx
	jnb	.L5
	pextrw	$1, %xmm1, %r10d
	movl	%edx, %r8d
	addl	$24, %r10d
.L5:
	movdqa	.LC5(%rip), %xmm1
	mpsadbw	$0, %xmm0, %xmm1
	phminposuw	%xmm1, %xmm1
	pextrw	$0, %xmm1, %edx
	cmpl	%r8d, %edx
	jnb	.L6
	pextrw	$1, %xmm1, %r10d
	movl	%edx, %r8d
	addl	$32, %r10d
.L6:
	movdqa	.LC6(%rip), %xmm1
	mpsadbw	$0, %xmm0, %xmm1
	phminposuw	%xmm1, %xmm1
	pextrw	$0, %xmm1, %edx
	cmpl	%r8d, %edx
	jnb	.L7
	pextrw	$1, %xmm1, %r10d
	movl	%edx, %r8d
	addl	$40, %r10d
.L7:
	movdqa	.LC7(%rip), %xmm1
	mpsadbw	$0, %xmm0, %xmm1
	phminposuw	%xmm1, %xmm0
	pextrw	$0, %xmm0, %edx
	cmpl	%r8d, %edx
	jnb	.L8
	pextrw	$1, %xmm0, %r10d
	movl	%edx, %r8d
	addl	$48, %r10d
.L8:
	movb	$10, 23(%rsp)
	movl	%r10d, %esi
	movl	$22, %ecx
	movq	%rsp, %r9
	movabsq	$-3689348814741910323, %r11
	.p2align 4,,10
	.p2align 3
.L9:
	movq	%rsi, %rax
	movq	%rcx, %rbx
	mulq	%r11
	movq	%rsi, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r9,%rcx)
	movq	%rsi, %rax
	subq	$1, %rcx
	movq	%rdx, %rsi
	cmpq	$9, %rax
	ja	.L9
	movl	$24, %edx
	movl	$1, %eax
	movslq	%ebx, %rsi
	subl	%ebx, %edx
	addq	%r9, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movb	$10, 23(%rsp)
	movl	%r8d, %edi
	movl	$22, %ecx
	movabsq	$-3689348814741910323, %r11
	.p2align 4,,10
	.p2align 3
.L10:
	movq	%rdi, %rax
	movq	%rcx, %r8
	mulq	%r11
	movq	%rdi, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%r9,%rcx)
	movq	%rdi, %rax
	subq	$1, %rcx
	movq	%rdx, %rdi
	cmpq	$9, %rax
	ja	.L10
	movslq	%r8d, %rdx
	movl	$1, %eax
	leaq	(%r9,%rdx), %rsi
	movl	$24, %edx
	movq	%rax, %rdi
	subl	%r8d, %edx
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movl	%r10d, %eax
	andl	$7, %eax
	movq	24(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L16
	addq	$32, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
.L2:
	.cfi_restore_state
	pextrw	$1, %xmm1, %r10d
	movl	%edx, %r8d
	addl	$8, %r10d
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
