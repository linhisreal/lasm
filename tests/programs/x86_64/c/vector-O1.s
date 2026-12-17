# exit: 3
	.file	"vector.c"
	.text
	.type	print_num, @function
print_num:
.LFB2:
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movb	$10, 23(%rsp)
	movl	$22, %ecx
	movabsq	$-3689348814741910323, %r9
.L2:
	movq	%rdi, %rax
	mulq	%r9
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	movq	%rdi, %rax
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%rsp,%rcx)
	movq	%rdi, %rax
	movq	%rdx, %rdi
	movq	%rcx, %r8
	subq	$1, %rcx
	cmpq	$9, %rax
	ja	.L2
	movl	$1, %eax
	movslq	%r8d, %rdx
	leaq	(%rsp,%rdx), %rsi
	movl	$24, %edx
	subl	%r8d, %edx
	movslq	%edx, %rdx
	movq	%rax, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L6
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L6:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2:
	.size	print_num, .-print_num
	.globl	main
	.type	main, @function
main:
.LFB5:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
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
	subq	$56, %rsp
	.cfi_def_cfa_offset 112
	movq	%fs:40, %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
	movl	seed(%rip), %ecx
	leaq	k(%rip), %rsi
	leaq	64(%rsi), %rdi
.L8:
	imull	$1103515245, %ecx, %ecx
	addl	$12345, %ecx
	movl	%ecx, %edx
	shrl	$16, %edx
	movslq	%edx, %rax
	imulq	$680390859, %rax, %rax
	sarq	$36, %rax
	imull	$101, %eax, %eax
	subl	%eax, %edx
	subl	$50, %edx
	movl	%edx, (%rsi)
	addq	$4, %rsi
	cmpq	%rdi, %rsi
	jne	.L8
	vxorps	%xmm2, %xmm2, %xmm2
	movl	$0, %eax
	leaq	f(%rip), %rcx
	leaq	k(%rip), %rdx
	vmovss	.LC1(%rip), %xmm1
.L9:
	vcvtsi2ssl	(%rdx,%rax), %xmm2, %xmm0
	vdivss	%xmm1, %xmm0, %xmm0
	vmovss	%xmm0, (%rcx,%rax)
	addq	$4, %rax
	cmpq	$64, %rax
	jne	.L9
	movl	$0, %eax
	leaq	a(%rip), %rdi
	leaq	k(%rip), %rsi
	leaq	b(%rip), %rcx
	leaq	f(%rip), %rdx
.L10:
	vcvtsi2sdl	(%rsi,%rax), %xmm2, %xmm0
	vmovsd	%xmm0, (%rdi,%rax,2)
	vcvtss2sd	(%rdx,%rax), %xmm2, %xmm0
	vmovsd	%xmm0, (%rcx,%rax,2)
	addq	$4, %rax
	cmpq	$64, %rax
	jne	.L10
	movl	$0, %eax
	leaq	a(%rip), %rdi
	leaq	b(%rip), %rsi
	vmovsd	.LC3(%rip), %xmm4
	vmovsd	.LC2(%rip), %xmm3
	leaq	c(%rip), %rcx
	leaq	g(%rip), %rdx
	jmp	.L14
.L34:
	vdivsd	%xmm4, %xmm1, %xmm1
.L13:
	vmovsd	%xmm1, (%rcx,%rax,8)
	vaddsd	%xmm1, %xmm0, %xmm0
	vcvtsd2ss	%xmm0, %xmm0, %xmm0
	vmovss	%xmm0, (%rdx,%rax,4)
	addq	$1, %rax
	cmpq	$16, %rax
	je	.L36
.L14:
	vmovsd	(%rdi,%rax,8), %xmm0
	vmovsd	(%rsi,%rax,8), %xmm1
	vcomisd	%xmm0, %xmm1
	jbe	.L34
	vmulsd	%xmm3, %xmm0, %xmm1
	jmp	.L13
.L36:
	movl	$0, %eax
	movabsq	$-3750763034362895579, %rdi
	leaq	c(%rip), %r8
	movabsq	$1099511628211, %rcx
	leaq	g(%rip), %rsi
.L15:
	xorq	(%r8,%rax,8), %rdi
	imulq	%rcx, %rdi
	vcvtss2sd	(%rsi,%rax,4), %xmm2, %xmm0
	vmovq	%xmm0, %rdx
	xorq	%rdx, %rdi
	imulq	%rcx, %rdi
	addq	$1, %rax
	cmpq	$16, %rax
	jne	.L15
	call	print_num
	leaq	modes.0(%rip), %r15
.L19:
	movl	(%r15), %ebx
	movl	%ebx, %edi
	call	fesetround@PLT
	testl	%eax, %eax
	jne	.L22
	call	fegetround@PLT
	cmpl	%eax, %ebx
	jne	.L23
	leaq	b(%rip), %r14
	leaq	128(%r14), %r13
	movq	%r14, %r12
	movl	$0, %ebp
.L17:
	vmovsd	(%r12), %xmm5
	vroundsd	$4, %xmm5, %xmm5, %xmm6
	vmovq	%xmm6, %rbx
	vmovsd	%xmm5, 8(%rsp)
	vmulsd	.LC4(%rip), %xmm5, %xmm0
	call	lrint@PLT
	vmovsd	8(%rsp), %xmm5
	vdivsd	.LC5(%rip), %xmm5, %xmm0
	vaddsd	.LC2(%rip), %xmm0, %xmm0
	xorq	%rbp, %rbx
	movabsq	$1099511628211, %rbp
	imulq	%rbp, %rbx
	vmovq	%xmm0, %rsi
	xorq	%rsi, %rbx
	imulq	%rbp, %rbx
	xorq	%rax, %rbx
	imulq	%rbp, %rbx
	vdivsd	.LC3(%rip), %xmm5, %xmm0
	vcvtsd2ss	%xmm0, %xmm0, %xmm0
	vcvtss2sd	%xmm0, %xmm0, %xmm0
	vmovq	%xmm0, %rax
	xorq	%rax, %rbx
	imulq	%rbx, %rbp
	addq	$8, %r12
	cmpq	%r12, %r13
	jne	.L17
	movb	$10, 39(%rsp)
	movl	$22, %ecx
	movabsq	$-3689348814741910323, %rdi
.L18:
	movq	%rbp, %rax
	mulq	%rdi
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	movq	%rbp, %rax
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, 16(%rsp,%rcx)
	movq	%rbp, %rax
	movq	%rdx, %rbp
	movq	%rcx, %r8
	subq	$1, %rcx
	cmpq	$9, %rax
	ja	.L18
	movl	$1, %eax
	movslq	%r8d, %rdx
	leaq	16(%rsp,%rdx), %rsi
	movl	$24, %edx
	subl	%r8d, %edx
	movslq	%edx, %rdx
	movq	%rax, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	addq	$4, %r15
	leaq	16+modes.0(%rip), %rax
	cmpq	%rax, %r15
	jne	.L19
	movl	$0, %edi
	call	fesetround@PLT
	vxorpd	%xmm2, %xmm2, %xmm2
.L20:
	vroundsd	$9, (%r14), %xmm0, %xmm0
	vroundsd	$10, (%r14), %xmm3, %xmm3
	vroundsd	$11, (%r14), %xmm1, %xmm1
	vaddsd	%xmm3, %xmm0, %xmm0
	vaddsd	%xmm1, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm2, %xmm2
	addq	$8, %r14
	cmpq	%r13, %r14
	jne	.L20
	vmovq	%xmm2, %rdi
	call	print_num
	movl	$3, %eax
.L7:
	movq	40(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L37
	addq	$56, %rsp
	.cfi_remember_state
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
.L22:
	.cfi_restore_state
	movl	$1, %eax
	jmp	.L7
.L23:
	movl	$1, %eax
	jmp	.L7
.L37:
	call	__stack_chk_fail@PLT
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
