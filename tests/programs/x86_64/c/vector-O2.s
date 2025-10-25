# exit: 3
	.file	"vector.c"
	.text
	.p2align 4
	.type	print_num, @function
print_num:
.LFB2:
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movq	%rdi, %rcx
	movabsq	$-3689348814741910323, %r9
	movl	$22, %edi
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movb	$10, 23(%rsp)
	movq	%rsp, %rsi
	.p2align 4,,10
	.p2align 3
.L2:
	movq	%rcx, %rax
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %r8
	addq	%r8, %r8
	subq	%r8, %rax
	movq	%rdi, %r8
	addl	$48, %eax
	movb	%al, (%rsi,%rdi)
	movq	%rcx, %rax
	subq	$1, %rdi
	movq	%rdx, %rcx
	cmpq	$9, %rax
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
	jne	.L8
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L8:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2:
	.size	print_num, .-print_num
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB5:
	.cfi_startproc
	endbr64
	leaq	8(%rsp), %r10
	.cfi_def_cfa 10, 0
	andq	$-32, %rsp
	leaq	k(%rip), %rdi
	pushq	-8(%r10)
	movq	%rdi, %rsi
	leaq	64(%rdi), %r8
	pushq	%rbp
	movq	%rsp, %rbp
	.cfi_escape 0x10,0x6,0x2,0x76,0
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%r10
	.cfi_escape 0xf,0x3,0x76,0x58,0x6
	.cfi_escape 0x10,0xf,0x2,0x76,0x78
	.cfi_escape 0x10,0xe,0x2,0x76,0x70
	.cfi_escape 0x10,0xd,0x2,0x76,0x68
	.cfi_escape 0x10,0xc,0x2,0x76,0x60
	pushq	%rbx
	subq	$64, %rsp
	.cfi_escape 0x10,0x3,0x2,0x76,0x50
	movq	%fs:40, %rax
	movq	%rax, -56(%rbp)
	xorl	%eax, %eax
	movl	seed(%rip), %ecx
	.p2align 4,,10
	.p2align 3
.L10:
	imull	$1103515245, %ecx, %ecx
	addq	$4, %rsi
	addl	$12345, %ecx
	movl	%ecx, %edx
	shrl	$16, %edx
	movslq	%edx, %rax
	imulq	$680390859, %rax, %rax
	shrq	$36, %rax
	imull	$101, %eax, %eax
	subl	%eax, %edx
	subl	$50, %edx
	movl	%edx, -4(%rsi)
	cmpq	%rsi, %r8
	jne	.L10
	leaq	a(%rip), %rdx
	leaq	b(%rip), %rcx
	xorl	%eax, %eax
	vbroadcastss	.LC2(%rip), %ymm1
	vcvtdq2ps	k(%rip), %ymm0
	leaq	32(%rdx), %r9
	leaq	f(%rip), %r8
	vdivps	%ymm1, %ymm0, %ymm0
	leaq	32(%rcx), %rsi
	vmovaps	%ymm0, f(%rip)
	vcvtdq2ps	32+k(%rip), %ymm0
	vdivps	%ymm1, %ymm0, %ymm0
	vmovaps	%ymm0, 32+f(%rip)
.L11:
	vmovdqa	(%rdi,%rax), %ymm6
	vmovaps	(%r8,%rax), %ymm7
	vcvtdq2pd	(%rdi,%rax), %ymm0
	vmovapd	%ymm0, (%rdx,%rax,2)
	vextracti128	$0x1, %ymm6, %xmm0
	vcvtdq2pd	%xmm0, %ymm0
	vmovapd	%ymm0, (%r9,%rax,2)
	vcvtps2pd	(%r8,%rax), %ymm0
	vmovapd	%ymm0, (%rcx,%rax,2)
	vextractf128	$0x1, %ymm7, %xmm0
	vcvtps2pd	%xmm0, %ymm0
	vmovapd	%ymm0, (%rsi,%rax,2)
	addq	$32, %rax
	cmpq	$64, %rax
	jne	.L11
	xorl	%eax, %eax
	vmovsd	.LC4(%rip), %xmm3
	vmovsd	.LC3(%rip), %xmm2
	leaq	c(%rip), %rsi
	leaq	g(%rip), %r8
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L37:
	vmulsd	%xmm2, %xmm0, %xmm1
.L14:
	vaddsd	%xmm1, %xmm0, %xmm0
	vmovsd	%xmm1, (%rsi,%rax,8)
	vcvtsd2ss	%xmm0, %xmm0, %xmm0
	vmovss	%xmm0, (%r8,%rax,4)
	addq	$1, %rax
	cmpq	$16, %rax
	je	.L36
.L15:
	vmovsd	(%rdx,%rax,8), %xmm0
	vmovsd	(%rcx,%rax,8), %xmm1
	vcomisd	%xmm0, %xmm1
	ja	.L37
	vdivsd	%xmm3, %xmm1, %xmm1
	jmp	.L14
	.p2align 4,,10
	.p2align 3
.L36:
	movabsq	$-3750763034362895579, %rdi
	vxorps	%xmm1, %xmm1, %xmm1
	xorl	%eax, %eax
	movabsq	$1099511628211, %rcx
	.p2align 4,,10
	.p2align 3
.L16:
	xorq	(%rsi,%rax,8), %rdi
	vcvtss2sd	(%r8,%rax,4), %xmm1, %xmm0
	vmovq	%xmm0, %rdx
	addq	$1, %rax
	imulq	%rcx, %rdi
	xorq	%rdx, %rdi
	imulq	%rcx, %rdi
	cmpq	$16, %rax
	jne	.L16
	vzeroupper
	call	print_num
	leaq	modes.0(%rip), %rax
	movq	%rax, -104(%rbp)
.L20:
	movq	-104(%rbp), %rax
	movl	(%rax), %ebx
	movl	%ebx, %edi
	call	fesetround@PLT
	testl	%eax, %eax
	jne	.L24
	call	fegetround@PLT
	cmpl	%eax, %ebx
	jne	.L24
	leaq	b(%rip), %rax
	xorl	%r15d, %r15d
	movabsq	$1099511628211, %r14
	movq	%rax, -96(%rbp)
	leaq	128(%rax), %r12
	movq	%rax, %r13
	.p2align 4,,10
	.p2align 3
.L18:
	vmovsd	0(%r13), %xmm1
	vmulsd	.LC5(%rip), %xmm1, %xmm0
	addq	$8, %r13
	vroundsd	$4, %xmm1, %xmm1, %xmm4
	vmovq	%xmm4, %rbx
	vmovsd	%xmm1, -88(%rbp)
	xorq	%r15, %rbx
	imulq	%r14, %rbx
	call	lrint@PLT
	vmovsd	-88(%rbp), %xmm1
	vdivsd	.LC6(%rip), %xmm1, %xmm0
	vaddsd	.LC3(%rip), %xmm0, %xmm0
	vdivsd	.LC4(%rip), %xmm1, %xmm1
	vcvtsd2ss	%xmm1, %xmm1, %xmm1
	vcvtss2sd	%xmm1, %xmm1, %xmm1
	vmovq	%xmm0, %rsi
	xorq	%rsi, %rbx
	imulq	%r14, %rbx
	xorq	%rax, %rbx
	vmovq	%xmm1, %rax
	imulq	%r14, %rbx
	xorq	%rax, %rbx
	imulq	%r14, %rbx
	movq	%rbx, %r15
	cmpq	%r12, %r13
	jne	.L18
	movb	$10, -57(%rbp)
	movl	$22, %ecx
	leaq	-80(%rbp), %rsi
	movabsq	$-3689348814741910323, %r8
	.p2align 4,,10
	.p2align 3
.L19:
	movq	%r15, %rax
	mulq	%r8
	movq	%r15, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %r9
	addq	%r9, %r9
	subq	%r9, %rax
	movq	%rcx, %r9
	addl	$48, %eax
	movb	%al, (%rsi,%rcx)
	movq	%r15, %rax
	subq	$1, %rcx
	movq	%rdx, %r15
	cmpq	$9, %rax
	ja	.L19
	movslq	%r9d, %rdx
	movl	$1, %eax
	addq	%rdx, %rsi
	movl	$24, %edx
	movq	%rax, %rdi
	subl	%r9d, %edx
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	addq	$4, -104(%rbp)
	movq	-104(%rbp), %rax
	leaq	16+modes.0(%rip), %rdi
	cmpq	%rax, %rdi
	jne	.L20
	xorl	%edi, %edi
	call	fesetround@PLT
	vxorpd	%xmm2, %xmm2, %xmm2
	.p2align 4,,10
	.p2align 3
.L21:
	movq	-96(%rbp), %rax
	vmovsd	(%rax), %xmm5
	addq	$8, %rax
	movq	%rax, -96(%rbp)
	vroundsd	$9, %xmm5, %xmm5, %xmm0
	vroundsd	$10, %xmm5, %xmm5, %xmm3
	vaddsd	%xmm3, %xmm0, %xmm0
	vroundsd	$11, %xmm5, %xmm5, %xmm1
	vmovsd	%xmm5, -88(%rbp)
	vaddsd	%xmm1, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm2, %xmm2
	cmpq	%r12, %rax
	jne	.L21
	vmovq	%xmm2, %rdi
	call	print_num
	movl	$3, %eax
.L9:
	movq	-56(%rbp), %rdx
	subq	%fs:40, %rdx
	jne	.L38
	addq	$64, %rsp
	popq	%rbx
	popq	%r10
	.cfi_remember_state
	.cfi_def_cfa 10, 0
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	leaq	-8(%r10), %rsp
	.cfi_def_cfa 7, 8
	ret
.L24:
	.cfi_restore_state
	movl	$1, %eax
	jmp	.L9
.L38:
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
.LC2:
	.long	1077936128
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC3:
	.long	-1717986918
	.long	1069128089
	.align 8
.LC4:
	.long	0
	.long	1075576832
	.align 8
.LC5:
	.long	0
	.long	1073217536
	.align 8
.LC6:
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
