# exit: 3
	.file	"crypto.c"
	.text
	.type	sys3, @function
sys3:
.LFB596:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movq	%rdx, -40(%rbp)
	movq	%rcx, -48(%rbp)
	movq	-24(%rbp), %rax
	movq	-32(%rbp), %rdi
	movq	-40(%rbp), %rsi
	movq	-48(%rbp), %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE596:
	.size	sys3, .-sys3
	.type	print, @function
print:
.LFB597:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movq	%rdi, -8(%rbp)
	movq	%rsi, -16(%rbp)
	movq	-8(%rbp), %rax
	movq	-16(%rbp), %rdx
	movq	%rdx, %rcx
	movq	%rax, %rdx
	movl	$1, %esi
	movl	$1, %edi
	call	sys3
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE597:
	.size	print, .-print
	.type	print_num, @function
print_num:
.LFB598:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$64, %rsp
	movq	%rdi, -56(%rbp)
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	movl	$23, -36(%rbp)
	movl	-36(%rbp), %eax
	cltq
	movb	$10, -32(%rbp,%rax)
.L5:
	movq	-56(%rbp), %rcx
	movabsq	$-3689348814741910323, %rdx
	movq	%rcx, %rax
	mulq	%rdx
	shrq	$3, %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	addq	%rax, %rax
	subq	%rax, %rcx
	movq	%rcx, %rdx
	movl	%edx, %eax
	addl	$48, %eax
	subl	$1, -36(%rbp)
	movl	%eax, %edx
	movl	-36(%rbp), %eax
	cltq
	movb	%dl, -32(%rbp,%rax)
	movq	-56(%rbp), %rax
	movabsq	$-3689348814741910323, %rdx
	mulq	%rdx
	movq	%rdx, %rax
	shrq	$3, %rax
	movq	%rax, -56(%rbp)
	cmpq	$0, -56(%rbp)
	jne	.L5
	movl	$24, %eax
	subl	-36(%rbp), %eax
	cltq
	movl	-36(%rbp), %edx
	movslq	%edx, %rdx
	leaq	-32(%rbp), %rcx
	addq	%rcx, %rdx
	movq	%rax, %rsi
	movq	%rdx, %rdi
	call	print
	nop
	movq	-8(%rbp), %rax
	subq	%fs:40, %rax
	je	.L6
	call	__stack_chk_fail@PLT
.L6:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE598:
	.size	print_num, .-print_num
	.type	expand, @function
expand:
.LFB599:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$40, %rsp
	movaps	%xmm0, -144(%rbp)
	movaps	%xmm1, -160(%rbp)
	movdqa	-160(%rbp), %xmm0
	pshufd	$255, %xmm0, %xmm0
	movaps	%xmm0, -160(%rbp)
	movdqa	-144(%rbp), %xmm0
	pslldq	$4, %xmm0
	movdqa	%xmm0, %xmm1
	movdqa	-144(%rbp), %xmm0
	movaps	%xmm0, -32(%rbp)
	movaps	%xmm1, -16(%rbp)
	movdqa	-32(%rbp), %xmm1
	movdqa	-16(%rbp), %xmm0
	pxor	%xmm1, %xmm0
	movaps	%xmm0, -144(%rbp)
	movdqa	-144(%rbp), %xmm0
	pslldq	$4, %xmm0
	movdqa	%xmm0, %xmm1
	movdqa	-144(%rbp), %xmm0
	movaps	%xmm0, -64(%rbp)
	movaps	%xmm1, -48(%rbp)
	movdqa	-64(%rbp), %xmm1
	movdqa	-48(%rbp), %xmm0
	pxor	%xmm1, %xmm0
	movaps	%xmm0, -144(%rbp)
	movdqa	-144(%rbp), %xmm0
	pslldq	$4, %xmm0
	movdqa	%xmm0, %xmm1
	movdqa	-144(%rbp), %xmm0
	movaps	%xmm0, -96(%rbp)
	movaps	%xmm1, -80(%rbp)
	movdqa	-96(%rbp), %xmm1
	movdqa	-80(%rbp), %xmm0
	pxor	%xmm1, %xmm0
	movaps	%xmm0, -144(%rbp)
	movdqa	-144(%rbp), %xmm0
	movaps	%xmm0, -128(%rbp)
	movdqa	-160(%rbp), %xmm0
	movaps	%xmm0, -112(%rbp)
	movdqa	-128(%rbp), %xmm1
	movdqa	-112(%rbp), %xmm0
	pxor	%xmm1, %xmm0
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE599:
	.size	expand, .-expand
	.section	.rodata
.LC0:
	.string	"123456789"
	.text
	.globl	main
	.type	main, @function
main:
.LFB600:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$608, %rsp
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	leaq	key_bytes.1(%rip), %rax
	movq	%rax, -560(%rbp)
	movq	-560(%rbp), %rax
	movdqu	(%rax), %xmm0
	movaps	%xmm0, -192(%rbp)
	movdqa	-192(%rbp), %xmm0
	aeskeygenassist	$1, %xmm0, %xmm1
	movdqa	-192(%rbp), %xmm0
	call	expand
	movaps	%xmm0, -176(%rbp)
	movdqa	-176(%rbp), %xmm0
	aeskeygenassist	$2, %xmm0, %xmm1
	movdqa	-176(%rbp), %xmm0
	call	expand
	movaps	%xmm0, -160(%rbp)
	movdqa	-160(%rbp), %xmm0
	aeskeygenassist	$4, %xmm0, %xmm1
	movdqa	-160(%rbp), %xmm0
	call	expand
	movaps	%xmm0, -144(%rbp)
	movdqa	-144(%rbp), %xmm0
	aeskeygenassist	$8, %xmm0, %xmm1
	movdqa	-144(%rbp), %xmm0
	call	expand
	movaps	%xmm0, -128(%rbp)
	movdqa	-128(%rbp), %xmm0
	aeskeygenassist	$16, %xmm0, %xmm1
	movdqa	-128(%rbp), %xmm0
	call	expand
	movaps	%xmm0, -112(%rbp)
	movdqa	-112(%rbp), %xmm0
	aeskeygenassist	$32, %xmm0, %xmm1
	movdqa	-112(%rbp), %xmm0
	call	expand
	movaps	%xmm0, -96(%rbp)
	movdqa	-96(%rbp), %xmm0
	aeskeygenassist	$64, %xmm0, %xmm1
	movdqa	-96(%rbp), %xmm0
	call	expand
	movaps	%xmm0, -80(%rbp)
	movdqa	-80(%rbp), %xmm0
	aeskeygenassist	$128, %xmm0, %xmm1
	movdqa	-80(%rbp), %xmm0
	call	expand
	movaps	%xmm0, -64(%rbp)
	movdqa	-64(%rbp), %xmm0
	aeskeygenassist	$27, %xmm0, %xmm1
	movdqa	-64(%rbp), %xmm0
	call	expand
	movaps	%xmm0, -48(%rbp)
	movdqa	-48(%rbp), %xmm0
	aeskeygenassist	$54, %xmm0, %xmm1
	movdqa	-48(%rbp), %xmm0
	call	expand
	movaps	%xmm0, -32(%rbp)
	movdqa	-192(%rbp), %xmm0
	leaq	plain.0(%rip), %rax
	movq	%rax, -568(%rbp)
	movq	-568(%rbp), %rax
	movdqu	(%rax), %xmm1
	movaps	%xmm1, -464(%rbp)
	movaps	%xmm0, -448(%rbp)
	movdqa	-464(%rbp), %xmm1
	movdqa	-448(%rbp), %xmm0
	pxor	%xmm1, %xmm0
	movaps	%xmm0, -512(%rbp)
	movl	$1, -600(%rbp)
	jmp	.L17
.L19:
	movl	-600(%rbp), %eax
	cltq
	salq	$4, %rax
	addq	%rbp, %rax
	subq	$192, %rax
	movdqa	(%rax), %xmm0
	movdqa	-512(%rbp), %xmm1
	movaps	%xmm1, -432(%rbp)
	movaps	%xmm0, -416(%rbp)
	movdqa	-432(%rbp), %xmm0
	aesenc	-416(%rbp), %xmm0
	nop
	movaps	%xmm0, -512(%rbp)
	addl	$1, -600(%rbp)
.L17:
	cmpl	$9, -600(%rbp)
	jle	.L19
	movdqa	-32(%rbp), %xmm0
	movdqa	-512(%rbp), %xmm1
	movaps	%xmm1, -352(%rbp)
	movaps	%xmm0, -336(%rbp)
	movdqa	-352(%rbp), %xmm0
	aesenclast	-336(%rbp), %xmm0
	nop
	movaps	%xmm0, -512(%rbp)
	movdqa	-512(%rbp), %xmm0
	movaps	%xmm0, -368(%rbp)
	movdqa	-368(%rbp), %xmm0
	movd	%xmm0, %eax
	movl	%eax, %eax
	movq	%rax, %rdi
	call	print_num
	movdqa	-512(%rbp), %xmm0
	pextrd	$3, %xmm0, %eax
	movl	%eax, %eax
	movq	%rax, %rdi
	call	print_num
	movdqa	-32(%rbp), %xmm0
	movdqa	-512(%rbp), %xmm1
	movaps	%xmm1, -400(%rbp)
	movaps	%xmm0, -384(%rbp)
	movdqa	-400(%rbp), %xmm1
	movdqa	-384(%rbp), %xmm0
	pxor	%xmm1, %xmm0
	movaps	%xmm0, -496(%rbp)
	movl	$9, -596(%rbp)
	jmp	.L23
.L26:
	movl	-596(%rbp), %eax
	cltq
	salq	$4, %rax
	addq	%rbp, %rax
	subq	$192, %rax
	movdqa	(%rax), %xmm0
	movaps	%xmm0, -288(%rbp)
	aesimc	-288(%rbp), %xmm0
	nop
	movdqa	-496(%rbp), %xmm1
	movaps	%xmm1, -320(%rbp)
	movaps	%xmm0, -304(%rbp)
	movdqa	-320(%rbp), %xmm0
	aesdec	-304(%rbp), %xmm0
	nop
	movaps	%xmm0, -496(%rbp)
	subl	$1, -596(%rbp)
.L23:
	cmpl	$0, -596(%rbp)
	jg	.L26
	movdqa	-192(%rbp), %xmm0
	movdqa	-496(%rbp), %xmm1
	movaps	%xmm1, -224(%rbp)
	movaps	%xmm0, -208(%rbp)
	movdqa	-224(%rbp), %xmm0
	aesdeclast	-208(%rbp), %xmm0
	nop
	movaps	%xmm0, -496(%rbp)
	leaq	plain.0(%rip), %rax
	movq	%rax, -536(%rbp)
	movq	-536(%rbp), %rax
	movdqu	(%rax), %xmm0
	movdqa	%xmm0, %xmm1
	movdqa	-496(%rbp), %xmm0
	movaps	%xmm0, -256(%rbp)
	movaps	%xmm1, -240(%rbp)
	movdqa	-256(%rbp), %xmm1
	movdqa	-240(%rbp), %xmm0
	pcmpeqb	%xmm1, %xmm0
	movaps	%xmm0, -272(%rbp)
	movdqa	-272(%rbp), %xmm0
	pmovmskb	%xmm0, %eax
	cmpl	$65535, %eax
	sete	%al
	movzbl	%al, %eax
	movl	%eax, -584(%rbp)
	movl	-584(%rbp), %eax
	cltq
	movq	%rax, %rdi
	call	print_num
	movdqa	-32(%rbp), %xmm1
	movq	$0, -552(%rbp)
	movq	$135, -544(%rbp)
	movq	-552(%rbp), %rax
	movq	-544(%rbp), %xmm0
	pinsrq	$1, %rax, %xmm0
	pclmulqdq	$16, %xmm1, %xmm0
	movaps	%xmm0, -480(%rbp)
	movdqa	-480(%rbp), %xmm0
	movaps	%xmm0, -528(%rbp)
	movq	-528(%rbp), %rax
	movq	%rax, %rdi
	call	print_num
	leaq	.LC0(%rip), %rax
	movq	%rax, -576(%rbp)
	movl	$-1, -592(%rbp)
	movl	$0, -588(%rbp)
	jmp	.L33
.L35:
	movl	-588(%rbp), %eax
	movslq	%eax, %rdx
	movq	-576(%rbp), %rax
	addq	%rdx, %rax
	movzbl	(%rax), %eax
	movzbl	%al, %eax
	movl	-592(%rbp), %edx
	movl	%edx, -580(%rbp)
	movb	%al, -601(%rbp)
	movzbl	-601(%rbp), %edx
	movl	-580(%rbp), %eax
	crc32b	%dl, %eax
	movl	%eax, -592(%rbp)
	addl	$1, -588(%rbp)
.L33:
	movl	-588(%rbp), %eax
	movslq	%eax, %rdx
	movq	-576(%rbp), %rax
	addq	%rdx, %rax
	movzbl	(%rax), %eax
	testb	%al, %al
	jne	.L35
	notl	-592(%rbp)
	movl	-592(%rbp), %eax
	movq	%rax, %rdi
	call	print_num
	movl	-592(%rbp), %eax
	andl	$7, %eax
	movq	-8(%rbp), %rdx
	subq	%fs:40, %rdx
	je	.L37
	call	__stack_chk_fail@PLT
.L37:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE600:
	.size	main, .-main
	.section	.rodata
	.align 16
	.type	key_bytes.1, @object
	.size	key_bytes.1, 16
key_bytes.1:
	.string	""
	.ascii	"\001\002\003\004\005\006\007\b\t\n\013\f\r\016\017"
	.align 16
	.type	plain.0, @object
	.size	plain.0, 16
plain.0:
	.string	""
	.ascii	"\021\"3DUfw\210\231\252\273\314\335\356\377"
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
