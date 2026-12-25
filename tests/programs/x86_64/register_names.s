	.text
	.file	"register_names.c"
	.globl	d1                              # -- Begin function d1
	.p2align	4, 0x90
	.type	d1,@function
d1:                                     # @d1
# %bb.0:
	movl	%edi, %eax
	imull	x1(%rip), %eax
	retq
.Lfunc_end0:
	.size	d1, .Lfunc_end0-d1
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	4, 0x90
	.type	main,@function
main:                                   # @main
# %bb.0:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	subq	$16, %rsp
	movl	s0(%rip), %ebx
	movl	x1(%rip), %ebp
	addl	%ebx, %ebp
	movl	%ebp, x1(%rip)
	movsd	d0(%rip), %xmm0                 # xmm0 = mem[0],zero
	addsd	%xmm0, %xmm0
	movsd	%xmm0, 8(%rsp)                  # 8-byte Spill
	movsd	%xmm0, d0(%rip)
	movl	v2(%rip), %r14d
	addl	w3(%rip), %r14d
	addl	q1+4(%rip), %r14d
	movl	%r14d, q1+4(%rip)
	movl	lr(%rip), %r15d
	movq	x7(%rip), %rax
	movl	(%rax), %r12d
	movl	$3, %edi
	callq	d1
	movl	%eax, (%rsp)
	movl	$.L.str, %edi
	movl	%ebp, %esi
	movl	%ebx, %edx
	movsd	8(%rsp), %xmm0                  # 8-byte Reload
                                        # xmm0 = mem[0],zero
	movl	%r14d, %ecx
	movl	%r15d, %r8d
	movl	%r12d, %r9d
	movb	$1, %al
	callq	printf
	xorl	%eax, %eax
	addq	$16, %rsp
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
                                        # -- End function
	.type	x1,@object                      # @x1
	.data
	.globl	x1
	.p2align	2, 0x0
x1:
	.long	4                               # 0x4
	.size	x1, 4

	.type	s0,@object                      # @s0
	.globl	s0
	.p2align	2, 0x0
s0:
	.long	5                               # 0x5
	.size	s0, 4

	.type	w3,@object                      # @w3
	.globl	w3
	.p2align	2, 0x0
w3:
	.long	7                               # 0x7
	.size	w3, 4

	.type	v2,@object                      # @v2
	.globl	v2
	.p2align	2, 0x0
v2:
	.long	9                               # 0x9
	.size	v2, 4

	.type	lr,@object                      # @lr
	.globl	lr
	.p2align	2, 0x0
lr:
	.long	8                               # 0x8
	.size	lr, 4

	.type	d0,@object                      # @d0
	.globl	d0
	.p2align	3, 0x0
d0:
	.quad	0x4004000000000000              # double 2.5
	.size	d0, 8

	.type	q1,@object                      # @q1
	.globl	q1
	.p2align	2, 0x0
q1:
	.long	1                               # 0x1
	.long	2                               # 0x2
	.long	3                               # 0x3
	.size	q1, 12

	.type	x7,@object                      # @x7
	.globl	x7
	.p2align	3, 0x0
x7:
	.quad	q1+8
	.size	x7, 8

	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d %d %.1f %d %d %d %d\n"
	.size	.L.str, 24

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym q1
