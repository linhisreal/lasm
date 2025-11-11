# exit: 3
	.file	"crypto.c"
	.text
	.type	print_num, @function
print_num:
.LFB662:
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movb	$10, 23(%rsp)
	movl	$22, %ecx
	movabsq	$-3689348814741910323, %r9
.L2:
	movq	%rdi, %rax
	mulq	%r9
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	movq	%rdi, %rax
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%rsp,%rcx)
	movq	%rdi, %rax
	movq	%rdx, %rdi
	movq	%rcx, %r8
	subq	$1, %rcx
	cmpq	$9, %rax
	ja	.L2
	movl	$1, %eax
	movslq	%r8d, %rdx
	leaq	(%rsp,%rdx), %rsi
	movl	$24, %edx
	subl	%r8d, %edx
	movslq	%edx, %rdx
	movq	%rax, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L6
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L6:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE662:
	.size	print_num, .-print_num
	.type	expand, @function
expand:
.LFB663:
	.cfi_startproc
	pshufd	$255, %xmm1, %xmm1
	movdqa	%xmm0, %xmm2
	pslldq	$4, %xmm2
	pxor	%xmm0, %xmm2
	movdqa	%xmm2, %xmm0
	pslldq	$4, %xmm0
	pxor	%xmm0, %xmm2
	movdqa	%xmm2, %xmm0
	pslldq	$4, %xmm0
	pxor	%xmm1, %xmm0
	pxor	%xmm2, %xmm0
	ret
	.cfi_endproc
.LFE663:
	.size	expand, .-expand
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC4:
	.string	"123456789"
	.text
	.globl	main
	.type	main, @function
main:
.LFB664:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	subq	$224, %rsp
	.cfi_def_cfa_offset 240
	movq	%fs:40, %rax
	movq	%rax, 216(%rsp)
	xorl	%eax, %eax
	movdqa	.LC1(%rip), %xmm0
	movaps	%xmm0, 32(%rsp)
	aeskeygenassist	$1, %xmm0, %xmm1
	call	expand
	movaps	%xmm0, 48(%rsp)
	aeskeygenassist	$2, %xmm0, %xmm1
	call	expand
	movaps	%xmm0, 64(%rsp)
	aeskeygenassist	$4, %xmm0, %xmm1
	call	expand
	movaps	%xmm0, 80(%rsp)
	aeskeygenassist	$8, %xmm0, %xmm1
	call	expand
	movaps	%xmm0, 96(%rsp)
	aeskeygenassist	$16, %xmm0, %xmm1
	call	expand
	movaps	%xmm0, 112(%rsp)
	aeskeygenassist	$32, %xmm0, %xmm1
	call	expand
	movaps	%xmm0, 128(%rsp)
	aeskeygenassist	$64, %xmm0, %xmm1
	call	expand
	movaps	%xmm0, 144(%rsp)
	aeskeygenassist	$128, %xmm0, %xmm1
	call	expand
	movaps	%xmm0, 160(%rsp)
	aeskeygenassist	$27, %xmm0, %xmm1
	call	expand
	movaps	%xmm0, 176(%rsp)
	aeskeygenassist	$54, %xmm0, %xmm1
	call	expand
	movaps	%xmm0, (%rsp)
	movaps	%xmm0, 192(%rsp)
	leaq	32(%rsp), %rbx
	leaq	48(%rsp), %rax
	leaq	192(%rsp), %rdx
	movdqa	.LC0(%rip), %xmm0
.L9:
	aesenc	(%rax), %xmm0
	addq	$16, %rax
	cmpq	%rdx, %rax
	jne	.L9
	aesenclast	(%rsp), %xmm0
	movaps	%xmm0, 16(%rsp)
	movd	%xmm0, %edi
	call	print_num
	movdqa	16(%rsp), %xmm5
	pextrd	$3, %xmm5, %edi
	call	print_num
	movdqa	16(%rsp), %xmm0
	pxor	(%rsp), %xmm0
	leaq	176(%rsp), %rax
.L10:
	aesimc	(%rax), %xmm1
	aesdec	%xmm1, %xmm0
	subq	$16, %rax
	cmpq	%rbx, %rax
	jne	.L10
	aesdeclast	.LC1(%rip), %xmm0
	pcmpeqb	.LC2(%rip), %xmm0
	pmovmskb	%xmm0, %eax
	cmpl	$65535, %eax
	sete	%dil
	movzbl	%dil, %edi
	call	print_num
	movdqa	.LC3(%rip), %xmm0
	pclmulqdq	$16, (%rsp), %xmm0
	movq	%xmm0, %rdi
	call	print_num
	leaq	1+.LC4(%rip), %rcx
	movl	$-1, %eax
	movl	$49, %edx
.L11:
	crc32b	%dl, %eax
	addq	$1, %rcx
	movzbl	-1(%rcx), %edx
	testb	%dl, %dl
	jne	.L11
	notl	%eax
	movl	%eax, %ebx
	movl	%eax, %edi
	call	print_num
	movl	%ebx, %eax
	andl	$7, %eax
	movq	216(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L17
	addq	$224, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
.L17:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE664:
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
