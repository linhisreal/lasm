# exit: 3
	.file	"crypto.c"
	.text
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
	subq	$216, %rsp
	.cfi_def_cfa_offset 224
	movl	$22, %ecx
	movdqa	.LC0(%rip), %xmm0
	movabsq	$-3689348814741910323, %r10
	movq	%fs:40, %rax
	movq	%rax, 200(%rsp)
	xorl	%eax, %eax
	movb	$10, 199(%rsp)
	leaq	176(%rsp), %r8
	movdqa	%xmm0, %xmm2
	aeskeygenassist	$1, %xmm0, %xmm1
	movaps	%xmm0, (%rsp)
	pslldq	$4, %xmm2
	pshufd	$255, %xmm1, %xmm1
	pxor	%xmm2, %xmm0
	movdqa	%xmm0, %xmm2
	pslldq	$4, %xmm2
	pxor	%xmm2, %xmm0
	movdqa	%xmm0, %xmm10
	pslldq	$4, %xmm10
	pxor	%xmm1, %xmm10
	pxor	%xmm0, %xmm10
	movdqa	%xmm10, %xmm0
	aeskeygenassist	$2, %xmm10, %xmm1
	movaps	%xmm10, 16(%rsp)
	pslldq	$4, %xmm0
	pshufd	$255, %xmm1, %xmm1
	pxor	%xmm10, %xmm0
	movdqa	%xmm0, %xmm2
	pslldq	$4, %xmm2
	pxor	%xmm2, %xmm0
	movdqa	%xmm0, %xmm9
	pslldq	$4, %xmm9
	pxor	%xmm1, %xmm9
	pxor	%xmm0, %xmm9
	movdqa	%xmm9, %xmm0
	aeskeygenassist	$4, %xmm9, %xmm1
	movaps	%xmm9, 32(%rsp)
	pslldq	$4, %xmm0
	pshufd	$255, %xmm1, %xmm1
	pxor	%xmm9, %xmm0
	movdqa	%xmm0, %xmm2
	pslldq	$4, %xmm2
	pxor	%xmm2, %xmm0
	movdqa	%xmm0, %xmm8
	pslldq	$4, %xmm8
	pxor	%xmm1, %xmm8
	pxor	%xmm0, %xmm8
	movdqa	%xmm8, %xmm0
	aeskeygenassist	$8, %xmm8, %xmm1
	movaps	%xmm8, 48(%rsp)
	pslldq	$4, %xmm0
	pshufd	$255, %xmm1, %xmm1
	pxor	%xmm8, %xmm0
	movdqa	%xmm0, %xmm2
	pslldq	$4, %xmm2
	pxor	%xmm2, %xmm0
	movdqa	%xmm0, %xmm7
	pslldq	$4, %xmm7
	pxor	%xmm1, %xmm7
	pxor	%xmm0, %xmm7
	movdqa	%xmm7, %xmm0
	aeskeygenassist	$16, %xmm7, %xmm1
	movaps	%xmm7, 64(%rsp)
	pslldq	$4, %xmm0
	pshufd	$255, %xmm1, %xmm1
	pxor	%xmm7, %xmm0
	movdqa	%xmm0, %xmm2
	pslldq	$4, %xmm2
	pxor	%xmm2, %xmm0
	movdqa	%xmm0, %xmm6
	pslldq	$4, %xmm6
	pxor	%xmm1, %xmm6
	pxor	%xmm0, %xmm6
	movdqa	%xmm6, %xmm0
	aeskeygenassist	$32, %xmm6, %xmm1
	movaps	%xmm6, 80(%rsp)
	pslldq	$4, %xmm0
	pshufd	$255, %xmm1, %xmm1
	pxor	%xmm6, %xmm0
	movdqa	%xmm0, %xmm2
	pslldq	$4, %xmm2
	pxor	%xmm2, %xmm0
	movdqa	%xmm0, %xmm4
	pslldq	$4, %xmm4
	pxor	%xmm1, %xmm4
	pxor	%xmm0, %xmm4
	movdqa	%xmm4, %xmm0
	aeskeygenassist	$64, %xmm4, %xmm1
	movaps	%xmm4, 96(%rsp)
	pslldq	$4, %xmm0
	pshufd	$255, %xmm1, %xmm1
	pxor	%xmm4, %xmm0
	movdqa	%xmm0, %xmm2
	pslldq	$4, %xmm2
	pxor	%xmm2, %xmm0
	movdqa	%xmm0, %xmm3
	pslldq	$4, %xmm3
	pxor	%xmm1, %xmm3
	pxor	%xmm0, %xmm3
	movdqa	%xmm3, %xmm0
	aeskeygenassist	$128, %xmm3, %xmm1
	movaps	%xmm3, 112(%rsp)
	pslldq	$4, %xmm0
	pshufd	$255, %xmm1, %xmm1
	pxor	%xmm3, %xmm0
	movdqa	%xmm0, %xmm2
	pslldq	$4, %xmm2
	pxor	%xmm2, %xmm0
	movdqa	%xmm0, %xmm2
	pslldq	$4, %xmm2
	pxor	%xmm1, %xmm2
	pxor	%xmm0, %xmm2
	movdqa	%xmm2, %xmm0
	aeskeygenassist	$27, %xmm2, %xmm5
	movaps	%xmm2, 128(%rsp)
	pslldq	$4, %xmm0
	pshufd	$255, %xmm5, %xmm5
	pxor	%xmm2, %xmm0
	movdqa	%xmm0, %xmm1
	pslldq	$4, %xmm1
	pxor	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	pslldq	$4, %xmm1
	pxor	%xmm5, %xmm1
	pxor	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	aeskeygenassist	$54, %xmm1, %xmm11
	movaps	%xmm1, 144(%rsp)
	pslldq	$4, %xmm0
	pshufd	$255, %xmm11, %xmm11
	pxor	%xmm1, %xmm0
	movdqa	%xmm0, %xmm5
	pslldq	$4, %xmm5
	pxor	%xmm5, %xmm0
	movdqa	%xmm0, %xmm5
	pslldq	$4, %xmm5
	pxor	%xmm11, %xmm5
	pxor	%xmm0, %xmm5
	movdqa	.LC1(%rip), %xmm0
	movaps	%xmm5, 160(%rsp)
	aesenc	%xmm10, %xmm0
	aesenc	%xmm9, %xmm0
	aesenc	%xmm8, %xmm0
	aesenc	%xmm7, %xmm0
	aesenc	%xmm6, %xmm0
	aesenc	%xmm4, %xmm0
	aesenc	%xmm3, %xmm0
	aesenc	%xmm2, %xmm0
	aesenc	%xmm1, %xmm0
	aesenclast	%xmm5, %xmm0
	movd	%xmm0, %esi
	.p2align 4,,10
	.p2align 3
.L2:
	movq	%rsi, %rax
	movq	%rcx, %r9
	mulq	%r10
	movq	%rsi, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rcx)
	movq	%rsi, %rax
	subq	$1, %rcx
	movq	%rdx, %rsi
	cmpq	$9, %rax
	ja	.L2
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movb	$10, 199(%rsp)
	pextrd	$3, %xmm0, %esi
	movl	$22, %ecx
	movabsq	$-3689348814741910323, %r10
	.p2align 4,,10
	.p2align 3
.L3:
	movq	%rsi, %rax
	movq	%rcx, %r9
	mulq	%r10
	movq	%rsi, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rcx)
	movq	%rsi, %rax
	subq	$1, %rcx
	movq	%rdx, %rsi
	cmpq	$9, %rax
	ja	.L3
	movl	$24, %edx
	movl	$1, %edi
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rdi, %rax
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	pxor	160(%rsp), %xmm0
	movb	$10, 199(%rsp)
	aesimc	144(%rsp), %xmm1
	leaq	198(%rsp), %rsi
	movl	$2, %edx
	aesdec	%xmm1, %xmm0
	aesimc	128(%rsp), %xmm1
	aesdec	%xmm1, %xmm0
	aesimc	112(%rsp), %xmm1
	aesdec	%xmm1, %xmm0
	aesimc	96(%rsp), %xmm1
	aesdec	%xmm1, %xmm0
	aesimc	80(%rsp), %xmm1
	aesdec	%xmm1, %xmm0
	aesimc	64(%rsp), %xmm1
	aesdec	%xmm1, %xmm0
	aesimc	48(%rsp), %xmm1
	aesdec	%xmm1, %xmm0
	aesimc	32(%rsp), %xmm1
	aesdec	%xmm1, %xmm0
	aesimc	16(%rsp), %xmm1
	aesdec	%xmm1, %xmm0
	aesdeclast	(%rsp), %xmm0
	pcmpeqb	.LC2(%rip), %xmm0
	pmovmskb	%xmm0, %eax
	cmpl	$65535, %eax
	sete	%al
	addl	$48, %eax
	movb	%al, 198(%rsp)
	movq	%rdi, %rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movdqa	.LC3(%rip), %xmm0
	movl	$22, %esi
	movb	$10, 199(%rsp)
	movabsq	$-3689348814741910323, %r10
	pclmulqdq	$16, 160(%rsp), %xmm0
	movq	%xmm0, %rcx
	.p2align 4,,10
	.p2align 3
.L4:
	movq	%rcx, %rax
	movq	%rsi, %r9
	mulq	%r10
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L4
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	1+.LC4(%rip), %rcx
	movl	$-1, %r9d
	movl	$49, %edx
	.p2align 4,,10
	.p2align 3
.L5:
	addq	$1, %rcx
	crc32b	%dl, %r9d
	movzbl	-1(%rcx), %edx
	testb	%dl, %dl
	jne	.L5
	movb	$10, 199(%rsp)
	notl	%r9d
	movl	$22, %ecx
	movabsq	$-3689348814741910323, %r11
	movl	%r9d, %esi
	.p2align 4,,10
	.p2align 3
.L6:
	movq	%rsi, %rax
	movq	%rsi, %rdi
	movq	%rcx, %r10
	mulq	%r11
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rax
	addq	%rax, %rax
	subq	%rax, %rdi
	movq	%rsi, %rax
	movq	%rdx, %rsi
	addl	$48, %edi
	movb	%dil, (%r8,%rcx)
	subq	$1, %rcx
	cmpq	$9, %rax
	ja	.L6
	movslq	%r10d, %rdx
	movl	$1, %eax
	leaq	(%r8,%rdx), %rsi
	movl	$24, %edx
	movq	%rax, %rdi
	subl	%r10d, %edx
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movl	%r9d, %eax
	andl	$7, %eax
	movq	200(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L15
	addq	$216, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L15:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE664:
	.size	main, .-main
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.quad	506097522914230528
	.quad	1084818905618843912
	.align 16
.LC1:
	.quad	8097560366627688448
	.quad	-1089641583808049024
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
