# exit: 0
	.text
	.file	"lam.cpp"
	.globl	main                            # -- Begin function main
	.p2align	4, 0x90
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
	pushq	%rbx
	.cfi_def_cfa_offset 16
	subq	$16, %rsp
	.cfi_def_cfa_offset 32
	.cfi_offset %rbx, -16
	movl	$5, 12(%rsp)
	leaq	12(%rsp), %rdi
	callq	_Z2apIZ4mainE3$_0EiT_i
	movl	%eax, %ebx
	movl	$9, %edi
	callq	_Z2apIPFiiEEiT_i.specialized.1
	leaq	.L.str(%rip), %rdi
	movl	%ebx, %esi
	movl	%eax, %edx
	xorl	%eax, %eax
	callq	printf@PLT
	xorl	%eax, %eax
	addq	$16, %rsp
	.cfi_def_cfa_offset 16
	popq	%rbx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        # -- End function
	.p2align	4, 0x90                         # -- Begin function _Z2apIZ4mainE3$_0EiT_i
	.type	_Z2apIZ4mainE3$_0EiT_i,@function
_Z2apIZ4mainE3$_0EiT_i:                 # @"_Z2apIZ4mainE3$_0EiT_i"
	.cfi_startproc
# %bb.0:
	movl	(%rdi), %ecx
	leal	(%rcx,%rcx,2), %eax
	leal	(%rax,%rcx,4), %eax
	addl	$11, %eax
                                        # kill: def $ecx killed $ecx killed $rcx
	addl	$2, %ecx
	movl	%ecx, (%rdi)
	retq
.Lfunc_end1:
	.size	_Z2apIZ4mainE3$_0EiT_i, .Lfunc_end1-_Z2apIZ4mainE3$_0EiT_i
	.cfi_endproc
                                        # -- End function
	.p2align	4, 0x90                         # -- Begin function _Z2apIPFiiEEiT_i.specialized.1
	.type	_Z2apIPFiiEEiT_i.specialized.1,@function
_Z2apIPFiiEEiT_i.specialized.1:         # @_Z2apIPFiiEEiT_i.specialized.1
	.cfi_startproc
# %bb.0:
                                        # kill: def $edi killed $edi def $rdi
	leal	-1(,%rdi,2), %eax
	retq
.Lfunc_end2:
	.size	_Z2apIPFiiEEiT_i.specialized.1, .Lfunc_end2-_Z2apIPFiiEEiT_i.specialized.1
	.cfi_endproc
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d %d\n"
	.size	.L.str, 7

	.section	".note.GNU-stack","",@progbits
	.addrsig
