# exit: 4
	.file	"blockmatch.c"
	.text
	.type	sys3, @function
sys3:
.LFB591:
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
.LFE591:
	.size	sys3, .-sys3
	.type	print, @function
print:
.LFB592:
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
.LFE592:
	.size	print, .-print
	.type	print_num, @function
print_num:
.LFB593:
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
.LFE593:
	.size	print_num, .-print_num
	.section	.rodata
	.align 32
	.type	frame, @object
	.size	frame, 64
frame:
	.ascii	"\f\310%[\005\214B\022\372\003M\201,\276\b=c\027\264\007\227 "
	.ascii	"\322X\016\2527\357\002xI.\205\t\336@\021e\365\036\236Q\006\305"
	.ascii	"1q\032\246G\353\004\217:\275\013a\326#|O\242\001\3174"
	.text
	.globl	main
	.type	main, @function
main:
.LFB594:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	addq	$-128, %rsp
	leaq	block.0(%rip), %rax
	movl	(%rax), %eax
	movl	%eax, -108(%rbp)
	movl	$0, -104(%rbp)
	movl	$0, -100(%rbp)
	movl	$0, -96(%rbp)
	movl	-108(%rbp), %eax
	movl	%eax, -92(%rbp)
	movl	-104(%rbp), %eax
	movd	-100(%rbp), %xmm0
	movdqa	%xmm0, %xmm1
	pinsrd	$1, %eax, %xmm1
	movl	-96(%rbp), %eax
	movd	-92(%rbp), %xmm0
	pinsrd	$1, %eax, %xmm0
	punpcklqdq	%xmm1, %xmm0
	nop
	movaps	%xmm0, -80(%rbp)
	movl	$-1, -124(%rbp)
	movl	$0, -120(%rbp)
	movl	$0, -116(%rbp)
	jmp	.L10
.L14:
	movl	-116(%rbp), %eax
	cltq
	leaq	frame(%rip), %rdx
	addq	%rdx, %rax
	movq	%rax, -88(%rbp)
	movq	-88(%rbp), %rax
	movdqu	(%rax), %xmm0
	movaps	%xmm0, -64(%rbp)
	movdqa	-80(%rbp), %xmm1
	movdqa	-64(%rbp), %xmm0
	mpsadbw	$0, %xmm1, %xmm0
	movaps	%xmm0, -48(%rbp)
	movdqa	-48(%rbp), %xmm0
	movaps	%xmm0, -16(%rbp)
	movdqa	-16(%rbp), %xmm0
	phminposuw	%xmm0, %xmm0
	movaps	%xmm0, -32(%rbp)
	movdqa	-32(%rbp), %xmm0
	pextrw	$0, %xmm0, %eax
	movzwl	%ax, %eax
	movl	%eax, -112(%rbp)
	movl	-112(%rbp), %eax
	cmpl	-124(%rbp), %eax
	jnb	.L13
	movl	-112(%rbp), %eax
	movl	%eax, -124(%rbp)
	movdqa	-32(%rbp), %xmm0
	pextrw	$1, %xmm0, %eax
	movzwl	%ax, %edx
	movl	-116(%rbp), %eax
	addl	%edx, %eax
	movl	%eax, -120(%rbp)
.L13:
	addl	$8, -116(%rbp)
.L10:
	cmpl	$53, -116(%rbp)
	jle	.L14
	movl	-120(%rbp), %eax
	movq	%rax, %rdi
	call	print_num
	movl	-124(%rbp), %eax
	movq	%rax, %rdi
	call	print_num
	movl	-120(%rbp), %eax
	andl	$7, %eax
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE594:
	.size	main, .-main
	.section	.rodata
	.type	block.0, @object
	.size	block.0, 4
block.0:
	.ascii	"\224#\322T"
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
