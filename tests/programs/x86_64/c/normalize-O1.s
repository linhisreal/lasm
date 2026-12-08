# exit: 0
	.file	"normalize.c"
	.text
	.globl	main
	.type	main, @function
main:
.LFB542:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$88, %rsp
	.cfi_def_cfa_offset 112
	movq	%fs:40, %rax
	movq	%rax, 72(%rsp)
	xorl	%eax, %eax
	movaps	.LC0(%rip), %xmm0
	rsqrtps	%xmm0, %xmm2
	mulps	%xmm2, %xmm0
	movaps	%xmm0, %xmm1
	mulps	%xmm2, %xmm1
	movss	.LC2(%rip), %xmm0
	shufps	$0, %xmm0, %xmm0
	subps	%xmm1, %xmm0
	movss	.LC4(%rip), %xmm1
	shufps	$0, %xmm1, %xmm1
	mulps	%xmm2, %xmm1
	mulps	%xmm1, %xmm0
	mulps	.LC5(%rip), %xmm0
	movaps	%xmm0, (%rsp)
	movaps	%xmm2, 16(%rsp)
	movaps	.LC6(%rip), %xmm0
	rcpps	%xmm0, %xmm2
	movaps	%xmm2, %xmm1
	addps	%xmm2, %xmm1
	mulps	%xmm2, %xmm0
	mulps	%xmm2, %xmm0
	subps	%xmm0, %xmm1
	movss	.LC8(%rip), %xmm0
	shufps	$0, %xmm0, %xmm0
	mulps	%xmm1, %xmm0
	movaps	%xmm0, 32(%rsp)
	movl	$0, %r9d
	leaq	16(%rsp), %rbp
	movabsq	$-3689348814741910323, %r8
	movl	$1, %edi
	movl	$24, %r10d
	movss	.LC9(%rip), %xmm1
	leaq	32(%rsp), %rbx
.L5:
	movl	(%r9,%rbp), %esi
	movb	$10, 71(%rsp)
	movl	$22, %ecx
.L2:
	movq	%rsi, %rax
	mulq	%r8
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %r11
	addq	%r11, %r11
	movq	%rsi, %rax
	subq	%r11, %rax
	addl	$48, %eax
	movb	%al, 48(%rsp,%rcx)
	movq	%rsi, %rax
	movq	%rdx, %rsi
	movq	%rcx, %r11
	subq	$1, %rcx
	cmpq	$9, %rax
	ja	.L2
	movslq	%r11d, %rax
	leaq	48(%rsp,%rax), %rsi
	movl	%r10d, %edx
	subl	%r11d, %edx
	movslq	%edx, %rdx
	movq	%rdi, %rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movaps	%xmm1, %xmm0
	mulss	(%rsp,%r9), %xmm0
	cvttss2siq	%xmm0, %rcx
	movl	%ecx, %ecx
	movb	$10, 71(%rsp)
	movl	$22, %esi
.L3:
	movq	%rcx, %rax
	mulq	%r8
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %r11
	addq	%r11, %r11
	movq	%rcx, %rax
	subq	%r11, %rax
	addl	$48, %eax
	movb	%al, 48(%rsp,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %r11
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L3
	movslq	%r11d, %rax
	leaq	48(%rsp,%rax), %rsi
	movl	%r10d, %edx
	subl	%r11d, %edx
	movslq	%edx, %rdx
	movq	%rdi, %rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movl	(%r9,%rbx), %esi
	movb	$10, 71(%rsp)
	movl	$22, %ecx
.L4:
	movq	%rsi, %rax
	mulq	%r8
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %r11
	addq	%r11, %r11
	movq	%rsi, %rax
	subq	%r11, %rax
	addl	$48, %eax
	movb	%al, 48(%rsp,%rcx)
	movq	%rsi, %rax
	movq	%rdx, %rsi
	movq	%rcx, %r11
	subq	$1, %rcx
	cmpq	$9, %rax
	ja	.L4
	movslq	%r11d, %rax
	leaq	48(%rsp,%rax), %rsi
	movl	%r10d, %edx
	subl	%r11d, %edx
	movslq	%edx, %rdx
	movq	%rdi, %rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	addq	$4, %r9
	cmpq	$16, %r9
	jne	.L5
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L12
	movl	$0, %eax
	addq	$88, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L12:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE542:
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
