# exit: 3
	.file	"crypto.c"
	.text
	.type	print_num, @function
print_num:
.LFB657:
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movl	$22, %ecx
	movl	$10, %r9d
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movb	$10, 23(%rsp)
.L2:
	movq	%rdi, %rax
	xorl	%edx, %edx
	movq	%rcx, %r8
	movq	%rsp, %rsi
	divq	%r9
	addl	$48, %edx
	movb	%dl, (%rsp,%rcx)
	movq	%rdi, %rdx
	decq	%rcx
	movq	%rax, %rdi
	cmpq	$9, %rdx
	ja	.L2
	movslq	%r8d, %rdx
	movl	$1, %eax
	addq	%rdx, %rsi
	movl	$24, %edx
	movq	%rax, %rdi
	subl	%r8d, %edx
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	je	.L3
	call	__stack_chk_fail@PLT
.L3:
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE657:
	.size	print_num, .-print_num
	.type	expand, @function
expand:
.LFB658:
	.cfi_startproc
	movaps	%xmm0, %xmm2
	pshufd	$255, %xmm1, %xmm1
	pslldq	$4, %xmm2
	xorps	%xmm0, %xmm2
	movaps	%xmm2, %xmm0
	pslldq	$4, %xmm0
	xorps	%xmm0, %xmm2
	movaps	%xmm2, %xmm0
	pslldq	$4, %xmm0
	xorps	%xmm1, %xmm0
	xorps	%xmm2, %xmm0
	ret
	.cfi_endproc
.LFE658:
	.size	expand, .-expand
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC4:
	.string	"123456789"
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB659:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	subq	$224, %rsp
	.cfi_def_cfa_offset 240
	movaps	.LC1(%rip), %xmm0
	aeskeygenassist	$1, .LC1(%rip), %xmm1
	movq	%fs:40, %rax
	movq	%rax, 216(%rsp)
	xorl	%eax, %eax
	leaq	48(%rsp), %rdx
	call	expand
	aeskeygenassist	$2, %xmm0, %xmm1
	movaps	%xmm0, 48(%rsp)
	call	expand
	aeskeygenassist	$4, %xmm0, %xmm1
	movaps	%xmm0, 64(%rsp)
	call	expand
	aeskeygenassist	$8, %xmm0, %xmm1
	movaps	%xmm0, 80(%rsp)
	call	expand
	aeskeygenassist	$16, %xmm0, %xmm1
	movaps	%xmm0, 96(%rsp)
	call	expand
	aeskeygenassist	$32, %xmm0, %xmm1
	movaps	%xmm0, 112(%rsp)
	call	expand
	aeskeygenassist	$64, %xmm0, %xmm1
	movaps	%xmm0, 128(%rsp)
	call	expand
	aeskeygenassist	$128, %xmm0, %xmm1
	movaps	%xmm0, 144(%rsp)
	call	expand
	aeskeygenassist	$27, %xmm0, %xmm1
	movaps	%xmm0, 160(%rsp)
	call	expand
	aeskeygenassist	$54, %xmm0, %xmm1
	movaps	%xmm0, 176(%rsp)
	call	expand
	movaps	%xmm0, (%rsp)
	movaps	.LC0(%rip), %xmm0
.L9:
	aesenc	(%rdx,%rax), %xmm0
	addq	$16, %rax
	cmpq	$144, %rax
	jne	.L9
	aesenclast	(%rsp), %xmm0
	movd	%xmm0, %edi
	movaps	%xmm0, 16(%rsp)
	call	print_num
	movaps	16(%rsp), %xmm0
	pextrd	$3, %xmm0, %edi
	call	print_num
	movaps	16(%rsp), %xmm0
	xorl	%eax, %eax
	xorps	(%rsp), %xmm0
	leaq	176(%rsp), %rdx
.L10:
	aesimc	(%rdx,%rax), %xmm1
	subq	$16, %rax
	aesdec	%xmm1, %xmm0
	cmpq	$-144, %rax
	jne	.L10
	aesdeclast	.LC1(%rip), %xmm0
	xorl	%edi, %edi
	pcmpeqb	.LC2(%rip), %xmm0
	pmovmskb	%xmm0, %eax
	cmpl	$65535, %eax
	sete	%dil
	call	print_num
	movaps	.LC3(%rip), %xmm0
	pclmulqdq	$16, (%rsp), %xmm0
	movq	%xmm0, %rdi
	call	print_num
	leaq	.LC4(%rip), %rdx
	orl	$-1, %eax
.L11:
	movb	(%rdx), %cl
	incq	%rdx
	testb	%cl, %cl
	je	.L17
	crc32b	%cl, %eax
	jmp	.L11
.L17:
	notl	%eax
	movl	%eax, %edi
	movq	%rdi, %rbx
	call	print_num
	movl	%ebx, %eax
	andl	$7, %eax
	movq	216(%rsp), %rdx
	subq	%fs:40, %rdx
	je	.L13
	call	__stack_chk_fail@PLT
.L13:
	addq	$224, %rsp
	.cfi_def_cfa_offset 16
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE659:
	.size	main, .-main
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.quad	8097560366627688448
	.quad	-1089641583808049024
	.align 16
.LC1:
	.quad	506097522914230528
	.quad	1084818905618843912
	.align 16
.LC2:
	.byte	0
	.byte	17
	.byte	34
	.byte	51
	.byte	68
	.byte	85
	.byte	102
	.byte	119
	.byte	-120
	.byte	-103
	.byte	-86
	.byte	-69
	.byte	-52
	.byte	-35
	.byte	-18
	.byte	-1
	.align 16
.LC3:
	.quad	135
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
