# exit: 4
	.file	"blockmatch.c"
	.text
	.p2align 4
	.type	print_num, @function
print_num:
.LFB655:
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
.LFE655:
	.size	print_num, .-print_num
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB656:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	xorl	%edx, %edx
	movl	$-1, %ebp
	leaq	frame(%rip), %rsi
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	xorl	%ebx, %ebx
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	movdqa	.LC0(%rip), %xmm1
	.p2align 4,,10
	.p2align 3
.L10:
	movdqu	(%rsi,%rdx), %xmm0
	mpsadbw	$0, %xmm1, %xmm0
	phminposuw	%xmm0, %xmm0
	pextrw	$0, %xmm0, %ecx
	cmpl	%ebp, %ecx
	jnb	.L9
	pextrw	$1, %xmm0, %eax
	movl	%ecx, %ebp
	leal	(%rax,%rdx), %ebx
.L9:
	addq	$8, %rdx
	cmpq	$56, %rdx
	jne	.L10
	movl	%ebx, %edi
	call	print_num
	movl	%ebp, %edi
	call	print_num
	movl	%ebx, %eax
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	andl	$7, %eax
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE656:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	frame, @object
	.size	frame, 64
frame:
	.ascii	"\f\310%[\005\214B\022\372\003M\201,\276\b=c\027\264\007\227 "
	.ascii	"\322X\016\2527\357\002xI.\205\t\336@\021e\365\036\236Q\006\305"
	.ascii	"1q\032\246G\353\004\217:\275\013a\326#|O\242\001\3174"
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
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
