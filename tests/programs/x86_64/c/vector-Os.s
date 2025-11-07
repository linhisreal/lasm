# exit: 3
	.file	"vector.c"
	.text
	.type	print_num, @function
print_num:
.LFB2:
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
.LFE2:
	.size	print_num, .-print_num
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB5:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	leaq	k(%rip), %rcx
	movl	$101, %r8d
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	leaq	64(%rcx), %r9
	movq	%rcx, %rdi
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$40, %rsp
	.cfi_def_cfa_offset 96
	movl	seed(%rip), %esi
.L8:
	imull	$1103515245, %esi, %esi
	addq	$4, %rcx
	addl	$12345, %esi
	movl	%esi, %eax
	shrl	$16, %eax
	cltd
	idivl	%r8d
	subl	$50, %edx
	movl	%edx, -4(%rcx)
	cmpq	%rcx, %r9
	jne	.L8
	vmovss	.LC1(%rip), %xmm1
	xorl	%eax, %eax
	leaq	f(%rip), %rcx
.L9:
	vcvtsi2ssl	(%rdi,%rax), %xmm0, %xmm0
	vdivss	%xmm1, %xmm0, %xmm0
	vmovss	%xmm0, (%rcx,%rax)
	addq	$4, %rax
	cmpq	$64, %rax
	jne	.L9
	xorl	%eax, %eax
	leaq	a(%rip), %rdx
	leaq	b(%rip), %r8
.L10:
	vcvtsi2sdl	(%rdi,%rax), %xmm0, %xmm0
	vmovsd	%xmm0, (%rdx,%rax,2)
	vcvtss2sd	(%rcx,%rax), %xmm0, %xmm0
	vmovsd	%xmm0, (%r8,%rax,2)
	addq	$4, %rax
	cmpq	$64, %rax
	jne	.L10
	xorl	%eax, %eax
	vmovsd	.LC3(%rip), %xmm2
	vmovsd	.LC2(%rip), %xmm3
	leaq	c(%rip), %rsi
	leaq	g(%rip), %rcx
.L14:
	vmovsd	(%rdx,%rax,8), %xmm0
	vmovsd	(%r8,%rax,8), %xmm1
	vcomisd	%xmm0, %xmm1
	jbe	.L31
	vmulsd	%xmm3, %xmm0, %xmm1
	jmp	.L13
.L31:
	vdivsd	%xmm2, %xmm1, %xmm1
.L13:
	vaddsd	%xmm1, %xmm0, %xmm0
	vmovsd	%xmm1, (%rsi,%rax,8)
	vcvtsd2ss	%xmm0, %xmm0, %xmm0
	vmovss	%xmm0, (%rcx,%rax,4)
	incq	%rax
	cmpq	$16, %rax
	jne	.L14
	movabsq	$-3750763034362895579, %rdi
	xorl	%eax, %eax
	movabsq	$1099511628211, %rdx
.L15:
	xorq	(%rsi,%rax,8), %rdi
	vcvtss2sd	(%rcx,%rax,4), %xmm4, %xmm4
	vmovq	%xmm4, %r8
	incq	%rax
	imulq	%rdx, %rdi
	xorq	%r8, %rdi
	imulq	%rdx, %rdi
	cmpq	$16, %rax
	jne	.L15
	leaq	modes.0(%rip), %r12
	leaq	128+b(%rip), %r13
	call	print_num
	leaq	16(%r12), %r14
.L18:
	movl	(%r12), %ebx
	movl	%ebx, %edi
	call	fesetround@PLT
	testl	%eax, %eax
	jne	.L21
	call	fegetround@PLT
	cmpl	%eax, %ebx
	jne	.L21
	leaq	b(%rip), %rbp
	xorl	%ebx, %ebx
	movq	%rbp, %r15
.L17:
	vmovsd	(%r15), %xmm1
	vmulsd	.LC4(%rip), %xmm1, %xmm0
	addq	$8, %r15
	vroundsd	$4, %xmm1, %xmm1, %xmm5
	vmovsd	%xmm1, 16(%rsp)
	vmovsd	%xmm5, 8(%rsp)
	call	lrint@PLT
	vmovsd	16(%rsp), %xmm1
	vdivsd	.LC5(%rip), %xmm1, %xmm0
	vaddsd	.LC2(%rip), %xmm0, %xmm6
	movq	%rax, %rsi
	movq	8(%rsp), %rax
	vdivsd	.LC3(%rip), %xmm1, %xmm1
	vcvtsd2ss	%xmm1, %xmm1, %xmm1
	vcvtss2sd	%xmm1, %xmm1, %xmm1
	vmovq	%xmm1, %rdx
	xorq	%rax, %rbx
	vmovq	%xmm6, %rcx
	movabsq	$1099511628211, %rax
	imulq	%rax, %rbx
	xorq	%rcx, %rbx
	imulq	%rax, %rbx
	xorq	%rsi, %rbx
	imulq	%rax, %rbx
	xorq	%rdx, %rbx
	imulq	%rax, %rbx
	cmpq	%r15, %r13
	jne	.L17
	movq	%rbx, %rdi
	addq	$4, %r12
	call	print_num
	cmpq	%r12, %r14
	jne	.L18
	xorl	%edi, %edi
	call	fesetround@PLT
	vxorpd	%xmm1, %xmm1, %xmm1
.L19:
	movq	0(%rbp), %rbx
	vmovsd	%xmm1, 24(%rsp)
	addq	$8, %rbp
	vmovq	%rbx, %xmm0
	call	floor@PLT
	vmovsd	%xmm0, 8(%rsp)
	vmovq	%rbx, %xmm0
	call	ceil@PLT
	vmovsd	%xmm0, 16(%rsp)
	vmovq	%rbx, %xmm0
	call	trunc@PLT
	vmovsd	8(%rsp), %xmm7
	vmovsd	24(%rsp), %xmm1
	vmovsd	%xmm0, %xmm0, %xmm2
	vaddsd	16(%rsp), %xmm7, %xmm0
	vaddsd	%xmm2, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm1, %xmm1
	cmpq	%rbp, %r13
	jne	.L19
	vmovq	%xmm1, %rdi
	call	print_num
	movl	$3, %eax
	jmp	.L7
.L21:
	movl	$1, %eax
.L7:
	addq	$40, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE5:
	.size	main, .-main
	.section	.rodata
	.align 16
	.type	modes.0, @object
	.size	modes.0, 16
modes.0:
	.long	0
	.long	1024
	.long	2048
	.long	3072
	.local	k
	.comm	k,64,32
	.local	g
	.comm	g,64,32
	.local	f
	.comm	f,64,32
	.local	c
	.comm	c,128,32
	.local	b
	.comm	b,128,32
	.local	a
	.comm	a,128,32
	.data
	.align 4
	.type	seed, @object
	.size	seed, 4
seed:
	.long	7
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC1:
	.long	1077936128
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC2:
	.long	-1717986918
	.long	1069128089
	.align 8
.LC3:
	.long	0
	.long	1075576832
	.align 8
.LC4:
	.long	0
	.long	1073217536
	.align 8
.LC5:
	.long	0
	.long	1074266112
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
