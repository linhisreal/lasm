	.text
	.file	"usage.c"
	.globl	argc_of                         # -- Begin function argc_of
	.p2align	4, 0x90
	.type	argc_of,@function
argc_of:                                # @argc_of
# %bb.0:
	movslq	%edi, %rax
	cmpq	$1, (%rsi,%rax,8)
	sbbl	$-1, %eax
                                        # kill: def $eax killed $eax killed $rax
	retq
.Lfunc_end0:
	.size	argc_of, .Lfunc_end0-argc_of
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	4, 0x90
	.type	main,@function
main:                                   # @main
# %bb.0:
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	movq	%rdx, %r14
	movq	%rsi, %r15
	movl	%edi, %ebx
	cmpl	$1, %edi
	jg	.LBB1_2
# %bb.1:
	movq	(%r15), %rsi
	movl	$.L.str, %edi
	xorl	%eax, %eax
	callq	printf
.LBB1_2:
	movslq	%ebx, %rax
	cmpq	$1, (%r15,%rax,8)
	sbbl	$-1, %ebx
	xorl	%edx, %edx
	cmpq	$0, (%r14)
	sete	%dl
	movl	$.L.str.1, %edi
	movl	%ebx, %esi
	xorl	%eax, %eax
	callq	printf
	xorl	%eax, %eax
	popq	%rbx
	popq	%r14
	popq	%r15
	retq
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"usage: %s <name>\n"
	.size	.L.str, 18

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"%d %d\n"
	.size	.L.str.1, 7

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
