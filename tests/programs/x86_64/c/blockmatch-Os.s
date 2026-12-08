# exit: 4
	.file	"blockmatch.c"
	.text
	.type	print_num, @function
print_num:
.LFB650:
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
.LFE650:
	.size	print_num, .-print_num
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB651:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	xorl	%eax, %eax
	orl	$-1, %ebp
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	xorl	%ebx, %ebx
	pushq	%rcx
	.cfi_def_cfa_offset 32
	movaps	.LC0(%rip), %xmm1
	leaq	frame(%rip), %rcx
.L9:
	movups	(%rcx,%rax), %xmm0
	mpsadbw	$0, %xmm1, %xmm0
	phminposuw	%xmm0, %xmm0
	pextrw	$0, %xmm0, %edx
	cmpl	%ebp, %edx
	jnb	.L8
	pextrw	$1, %xmm0, %ebx
	movl	%edx, %ebp
	addl	%eax, %ebx
.L8:
	addq	$8, %rax
	cmpq	$56, %rax
	jne	.L9
	movl	%ebx, %edi
	call	print_num
	movl	%ebp, %edi
	call	print_num
	movl	%ebx, %eax
	popq	%rdx
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	andl	$7, %eax
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE651:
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
