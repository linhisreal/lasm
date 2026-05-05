# exit: 3
	.file	"crypto.c"
	.text
	.p2align 4
	.type	print_num, @function
print_num:
.LFB662:
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movq	%rdi, %rcx
	movabsq	$-3689348814741910323, %r9
	movl	$22, %edi
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movb	$10, 23(%rsp)
	movq	%rsp, %rsi
	.p2align 4,,10
	.p2align 3
.L2:
	movq	%rcx, %rax
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %r8
	addq	%r8, %r8
	subq	%r8, %rax
	movq	%rdi, %r8
	addl	$48, %eax
	movb	%al, (%rsi,%rdi)
	movq	%rcx, %rax
	subq	$1, %rdi
	movq	%rdx, %rcx
	cmpq	$9, %rax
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
	jne	.L7
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L7:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE662:
	.size	print_num, .-print_num
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC4:
	.string	"123456789"
	.section	.text.startup,"ax",@progbits
	.p2align 4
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
	movdqa	.LC1(%rip), %xmm2
	movq	%fs:40, %rax
	movq	%rax, 216(%rsp)
	xorl	%eax, %eax
	leaq	32(%rsp), %rbx
	leaq	48(%rsp), %rax
	movdqa	%xmm2, %xmm1
	aeskeygenassist	$1, %xmm2, %xmm3
	leaq	192(%rsp), %rdx
	pslldq	$4, %xmm1
	pshufd	$255, %xmm3, %xmm3
	pxor	%xmm2, %xmm1
	movdqa	%xmm1, %xmm0
	pslldq	$4, %xmm0
	pxor	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	pslldq	$4, %xmm0
	pxor	%xmm3, %xmm0
	pxor	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	aeskeygenassist	$2, %xmm0, %xmm3
	movaps	%xmm0, 48(%rsp)
	pslldq	$4, %xmm1
	pshufd	$255, %xmm3, %xmm3
	pxor	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	pslldq	$4, %xmm1
	pxor	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	pslldq	$4, %xmm0
	pxor	%xmm3, %xmm0
	pxor	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	aeskeygenassist	$4, %xmm0, %xmm3
	movaps	%xmm0, 64(%rsp)
	pslldq	$4, %xmm1
	pshufd	$255, %xmm3, %xmm3
	pxor	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	pslldq	$4, %xmm1
	pxor	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	pslldq	$4, %xmm0
	pxor	%xmm3, %xmm0
	pxor	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	aeskeygenassist	$8, %xmm0, %xmm3
	movaps	%xmm0, 80(%rsp)
	pslldq	$4, %xmm1
	pshufd	$255, %xmm3, %xmm3
	pxor	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	pslldq	$4, %xmm1
	pxor	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	pslldq	$4, %xmm0
	pxor	%xmm3, %xmm0
	pxor	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	aeskeygenassist	$16, %xmm0, %xmm3
	movaps	%xmm0, 96(%rsp)
	pslldq	$4, %xmm1
	pshufd	$255, %xmm3, %xmm3
	pxor	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	pslldq	$4, %xmm1
	pxor	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	pslldq	$4, %xmm0
	pxor	%xmm3, %xmm0
	pxor	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	aeskeygenassist	$32, %xmm0, %xmm3
	movaps	%xmm0, 112(%rsp)
	pslldq	$4, %xmm1
	pshufd	$255, %xmm3, %xmm3
	pxor	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	pslldq	$4, %xmm1
	pxor	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	pslldq	$4, %xmm0
	pxor	%xmm3, %xmm0
	pxor	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	aeskeygenassist	$64, %xmm0, %xmm3
	movaps	%xmm0, 128(%rsp)
	pslldq	$4, %xmm1
	pshufd	$255, %xmm3, %xmm3
	pxor	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	pslldq	$4, %xmm1
	pxor	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	pslldq	$4, %xmm0
	pxor	%xmm3, %xmm0
	pxor	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	aeskeygenassist	$128, %xmm0, %xmm3
	movaps	%xmm0, 144(%rsp)
	pslldq	$4, %xmm1
	pshufd	$255, %xmm3, %xmm3
	pxor	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	pslldq	$4, %xmm1
	pxor	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	pslldq	$4, %xmm0
	pxor	%xmm3, %xmm0
	pxor	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	aeskeygenassist	$27, %xmm0, %xmm3
	movaps	%xmm0, 160(%rsp)
	pslldq	$4, %xmm1
	pshufd	$255, %xmm3, %xmm3
	pxor	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	pslldq	$4, %xmm1
	pxor	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	pslldq	$4, %xmm0
	pxor	%xmm3, %xmm0
	pxor	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	aeskeygenassist	$54, %xmm0, %xmm3
	movaps	%xmm0, 176(%rsp)
	pslldq	$4, %xmm1
	pshufd	$255, %xmm3, %xmm3
	pxor	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	pslldq	$4, %xmm1
	pxor	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	pslldq	$4, %xmm1
	pxor	%xmm3, %xmm1
	pxor	%xmm0, %xmm1
	movdqa	.LC0(%rip), %xmm0
	movaps	%xmm1, (%rsp)
.L9:
	aesenc	(%rax), %xmm0
	addq	$48, %rax
	aesenc	-32(%rax), %xmm0
	aesenc	-16(%rax), %xmm0
	cmpq	%rax, %rdx
	jne	.L9
	aesenclast	(%rsp), %xmm0
	movd	%xmm0, %edi
	movaps	%xmm0, 16(%rsp)
	call	print_num
	movdqa	16(%rsp), %xmm0
	pextrd	$3, %xmm0, %edi
	call	print_num
	movdqa	16(%rsp), %xmm0
	movdqa	.LC1(%rip), %xmm2
	leaq	176(%rsp), %rax
	pxor	(%rsp), %xmm0
	.p2align 4,,10
	.p2align 3
.L10:
	aesimc	(%rax), %xmm1
	subq	$16, %rax
	aesdec	%xmm1, %xmm0
	cmpq	%rax, %rbx
	jne	.L10
	aesdeclast	%xmm2, %xmm0
	xorl	%edi, %edi
	pcmpeqb	.LC2(%rip), %xmm0
	pmovmskb	%xmm0, %eax
	cmpl	$65535, %eax
	sete	%dil
	call	print_num
	movdqa	.LC3(%rip), %xmm0
	pclmulqdq	$16, (%rsp), %xmm0
	movq	%xmm0, %rdi
	call	print_num
	movl	$-1, %eax
	movl	$49, %edx
	leaq	1+.LC4(%rip), %rcx
	.p2align 4,,10
	.p2align 3
.L11:
	addq	$1, %rcx
	crc32b	%dl, %eax
	movzbl	-1(%rcx), %edx
	testb	%dl, %dl
	jne	.L11
	notl	%eax
	movl	%eax, %edi
	movq	%rdi, %rbx
	call	print_num
	movl	%ebx, %eax
	andl	$7, %eax
	movq	216(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L19
	addq	$224, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
.L19:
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
