# exit: 0
	.file	"normalize.c"
	.text
	.type	print_num, @function
print_num:
.LFB534:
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
.LFE534:
	.size	print_num, .-print_num
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB537:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	xorl	%ebx, %ebx
	subq	$64, %rsp
	.cfi_def_cfa_offset 80
	movaps	.LC0(%rip), %xmm0
	movq	%fs:40, %rax
	movq	%rax, 56(%rsp)
	xorl	%eax, %eax
	rsqrtps	%xmm0, %xmm2
	mulps	%xmm2, %xmm0
	movups	%xmm2, 24(%rsp)
	movaps	%xmm0, %xmm1
	movss	.LC2(%rip), %xmm0
	mulps	%xmm2, %xmm1
	shufps	$0, %xmm0, %xmm0
	subps	%xmm1, %xmm0
	movss	.LC4(%rip), %xmm1
	shufps	$0, %xmm1, %xmm1
	mulps	%xmm2, %xmm1
	mulps	%xmm1, %xmm0
	mulps	.LC5(%rip), %xmm0
	movups	%xmm0, 8(%rsp)
	movaps	.LC6(%rip), %xmm0
	rcpps	%xmm0, %xmm2
	mulps	%xmm2, %xmm0
	movaps	%xmm2, %xmm1
	addps	%xmm2, %xmm1
	mulps	%xmm2, %xmm0
	subps	%xmm0, %xmm1
	movss	.LC8(%rip), %xmm0
	shufps	$0, %xmm0, %xmm0
	mulps	%xmm1, %xmm0
	movups	%xmm0, 40(%rsp)
.L8:
	movl	24(%rsp,%rbx), %edi
	call	print_num
	movss	.LC9(%rip), %xmm0
	mulss	8(%rsp,%rbx), %xmm0
	cvttss2siq	%xmm0, %rdi
	movl	%edi, %edi
	call	print_num
	movl	40(%rsp,%rbx), %edi
	addq	$4, %rbx
	call	print_num
	cmpq	$16, %rbx
	jne	.L8
	movq	56(%rsp), %rax
	subq	%fs:40, %rax
	je	.L9
	call	__stack_chk_fail@PLT
.L9:
	addq	$64, %rsp
	.cfi_def_cfa_offset 16
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE537:
	.size	main, .-main
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.long	1103626240
	.long	1077936128
	.long	1110048768
	.long	1124205568
	.set	.LC2,.LC0+4
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC4:
	.long	1056964608
	.section	.rodata.cst16
	.align 16
.LC5:
	.long	1082130432
	.long	1065353216
	.long	1086324736
	.long	1091567616
	.align 16
.LC6:
	.long	1077936128
	.long	1088421888
	.long	1048576000
	.long	1232348160
	.section	.rodata.cst4
	.align 4
.LC8:
	.long	1120403456
	.set	.LC9,.LC6+12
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
