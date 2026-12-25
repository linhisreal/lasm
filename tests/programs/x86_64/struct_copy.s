# exit: 0
	.text
	.file	"struct_copy.c"
	.globl	mk                              # -- Begin function mk
	.p2align	4, 0x90
	.type	mk,@function
mk:                                     # @mk
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)                  # 8-byte Spill
	leaq	16(%rbp), %rsi
	movq	24(%rsi), %rax
	addq	$1, %rax
	movq	%rax, 24(%rsi)
	movl	$400, %edx                      # imm = 0x190
	callq	memcpy@PLT
	movq	-8(%rbp), %rax                  # 8-byte Reload
	addq	$16, %rsp
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end0:
	.size	mk, .Lfunc_end0-mk
	.cfi_endproc
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	4, 0x90
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$816, %rsp                      # imm = 0x330
	movl	$0, -4(%rbp)
	movl	$0, -8(%rbp)
.LBB1_1:                                # =>This Inner Loop Header: Depth=1
	cmpl	$50, -8(%rbp)
	jge	.LBB1_4
# %bb.2:                                #   in Loop: Header=BB1_1 Depth=1
	imull	$3, -8(%rbp), %eax
	movslq	%eax, %rdx
	movslq	-8(%rbp), %rcx
	leaq	g(%rip), %rax
	movq	%rdx, (%rax,%rcx,8)
# %bb.3:                                #   in Loop: Header=BB1_1 Depth=1
	movl	-8(%rbp), %eax
	addl	$1, %eax
	movl	%eax, -8(%rbp)
	jmp	.LBB1_1
.LBB1_4:
	leaq	h(%rip), %rdi
	leaq	g(%rip), %rsi
	movl	$400, %edx                      # imm = 0x190
	callq	memcpy@PLT
	leaq	h(%rip), %rsi
	movq	%rsp, %rdi
	movl	$50, %ecx
	rep;movsq (%rsi), %es:(%rdi)
	leaq	-408(%rbp), %rdi
	callq	mk
	movl	$0, -412(%rbp)
	movl	$0, -416(%rbp)
.LBB1_5:                                # =>This Inner Loop Header: Depth=1
	cmpl	$50, -416(%rbp)
	jge	.LBB1_8
# %bb.6:                                #   in Loop: Header=BB1_5 Depth=1
	movslq	-416(%rbp), %rax
	movq	-408(%rbp,%rax,8), %rcx
	movslq	-416(%rbp), %rax
	xorq	%rax, %rcx
	movslq	-412(%rbp), %rax
	addq	%rcx, %rax
                                        # kill: def $eax killed $eax killed $rax
	movl	%eax, -412(%rbp)
# %bb.7:                                #   in Loop: Header=BB1_5 Depth=1
	movl	-416(%rbp), %eax
	addl	$1, %eax
	movl	%eax, -416(%rbp)
	jmp	.LBB1_5
.LBB1_8:
	movl	-412(%rbp), %esi
	leaq	.L.str(%rip), %rdi
	movb	$0, %al
	callq	printf@PLT
	xorl	%eax, %eax
	addq	$816, %rsp                      # imm = 0x330
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        # -- End function
	.type	g,@object                       # @g
	.bss
	.globl	g
	.p2align	3, 0x0
g:
	.zero	400
	.size	g, 400

	.type	h,@object                       # @h
	.globl	h
	.p2align	3, 0x0
h:
	.zero	400
	.size	h, 400

	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d\n"
	.size	.L.str, 4

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym mk
	.addrsig_sym printf
	.addrsig_sym g
	.addrsig_sym h
