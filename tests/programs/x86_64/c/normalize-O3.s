# exit: 0
	.file	"normalize.c"
	.text
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB542:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	xorl	%r10d, %r10d
	movl	$1, %edi
	movabsq	$-3689348814741910323, %r9
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	movl	$24, %ebx
	subq	$88, %rsp
	.cfi_def_cfa_offset 128
	movaps	.LC0(%rip), %xmm0
	movq	%fs:40, %rax
	movq	%rax, 72(%rsp)
	xorl	%eax, %eax
	leaq	16(%rsp), %r13
	leaq	48(%rsp), %r8
	movq	%rsp, %r12
	rsqrtps	%xmm0, %xmm2
	leaq	32(%rsp), %rbp
	mulps	%xmm2, %xmm0
	movaps	%xmm2, 16(%rsp)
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
	movaps	%xmm0, (%rsp)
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
	movss	.LC9(%rip), %xmm1
	movaps	%xmm0, 32(%rsp)
.L5:
	movb	$10, 71(%rsp)
	movl	0(%r13,%r10), %esi
	movl	$22, %ecx
	.p2align 4,,10
	.p2align 3
.L2:
	movq	%rsi, %rax
	mulq	%r9
	movq	%rsi, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %r11
	addq	%r11, %r11
	subq	%r11, %rax
	movq	%rcx, %r11
	addl	$48, %eax
	movb	%al, (%r8,%rcx)
	movq	%rsi, %rax
	subq	$1, %rcx
	movq	%rdx, %rsi
	cmpq	$9, %rax
	ja	.L2
	movl	%ebx, %edx
	movslq	%r11d, %rsi
	movq	%rdi, %rax
	subl	%r11d, %edx
	addq	%r8, %rsi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movss	(%r12,%r10), %xmm0
	movb	$10, 71(%rsp)
	movl	$22, %esi
	mulss	%xmm1, %xmm0
	cvttss2siq	%xmm0, %rcx
	movl	%ecx, %ecx
	.p2align 4,,10
	.p2align 3
.L3:
	movq	%rcx, %rax
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %r11
	addq	%r11, %r11
	subq	%r11, %rax
	movq	%rsi, %r11
	addl	$48, %eax
	movb	%al, (%r8,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L3
	movl	%ebx, %edx
	movslq	%r11d, %rsi
	movq	%rdi, %rax
	subl	%r11d, %edx
	addq	%r8, %rsi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movb	$10, 71(%rsp)
	movl	0(%rbp,%r10), %esi
	movl	$22, %ecx
	.p2align 4,,10
	.p2align 3
.L4:
	movq	%rsi, %rax
	mulq	%r9
	movq	%rsi, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %r11
	addq	%r11, %r11
	subq	%r11, %rax
	movq	%rcx, %r11
	addl	$48, %eax
	movb	%al, (%r8,%rcx)
	movq	%rsi, %rax
	subq	$1, %rcx
	movq	%rdx, %rsi
	cmpq	$9, %rax
	ja	.L4
	movl	%ebx, %edx
	movslq	%r11d, %rsi
	movq	%rdi, %rax
	subl	%r11d, %edx
	addq	%r8, %rsi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	addq	$4, %r10
	cmpq	$16, %r10
	jne	.L5
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L13
	addq	$88, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
.L13:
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
