# exit: 0
	.file	"fmamix.c"
	.text
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB21:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	xorl	%ecx, %ecx
	leaq	as(%rip), %r10
	leaq	cs(%rip), %r9
	movabsq	$-9218868437227405313, %r11
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r15
	.cfi_offset 15, -24
	leaq	fb(%rip), %r15
	pushq	%r14
	.cfi_offset 14, -32
	leaq	fa(%rip), %r14
	pushq	%r13
	.cfi_offset 13, -40
	leaq	fc(%rip), %r13
	pushq	%r12
	.cfi_offset 12, -48
	movabsq	$-3689348814741910323, %r12
	pushq	%rbx
	.cfi_offset 3, -56
	leaq	bs(%rip), %rbx
	andq	$-32, %rsp
	subq	$64, %rsp
	movq	state(%rip), %rsi
	vmovq	.LC0(%rip), %xmm4
	movq	%fs:40, %rax
	movq	%rax, 56(%rsp)
	xorl	%eax, %eax
	vmovss	.LC1(%rip), %xmm3
	.p2align 4,,10
	.p2align 3
.L8:
	movq	%rsi, %rdx
	movl	%ecx, 28(%rsp)
	salq	$13, %rdx
	xorq	%rsi, %rdx
	movq	%rdx, %rax
	shrq	$7, %rax
	xorq	%rdx, %rax
	movq	%rax, %rsi
	salq	$17, %rsi
	xorq	%rax, %rsi
	movq	%rsi, %rdi
	shrq	$56, %rdi
	movq	%rdi, %rax
	mulq	%r12
	shrq	$6, %rdx
	leaq	(%rdx,%rdx,4), %rax
	movq	%rsi, %rdx
	salq	$4, %rax
	salq	$13, %rdx
	subq	%rax, %rdi
	movq	%rsi, %rax
	xorq	%rsi, %rdx
	addq	$983, %rdi
	andq	%r11, %rax
	salq	$52, %rdi
	orq	%rax, %rdi
	movq	%rdx, %rax
	shrq	$7, %rax
	movq	%rdi, %r8
	xorq	%rdx, %rax
	movq	%rax, %rsi
	salq	$17, %rsi
	xorq	%rax, %rsi
	movq	%rsi, %rdi
	shrq	$56, %rdi
	movq	%rdi, %rax
	mulq	%r12
	shrq	$6, %rdx
	leaq	(%rdx,%rdx,4), %rax
	movl	$2863311531, %edx
	salq	$4, %rax
	subq	%rax, %rdi
	movq	%rsi, %rax
	addq	$983, %rdi
	andq	%r11, %rax
	salq	$52, %rdi
	orq	%rax, %rdi
	movl	%ecx, %eax
	imulq	%rdx, %rax
	shrq	$33, %rax
	leal	(%rax,%rax,2), %edx
	movl	%ecx, %eax
	subl	%edx, %eax
	jne	.L2
	vmovq	%r8, %xmm6
	vmovq	%rdi, %xmm7
	vxorpd	%xmm4, %xmm6, %xmm2
	vmulsd	%xmm7, %xmm2, %xmm2
.L3:
	movq	%rsi, %rdx
	movq	%rdi, (%rbx,%rcx,8)
	salq	$13, %rdx
	movq	%r8, (%r10,%rcx,8)
	xorq	%rsi, %rdx
	movq	%rdx, %rax
	shrq	$7, %rax
	xorq	%rdx, %rax
	movq	%rax, %rsi
	salq	$17, %rsi
	xorq	%rax, %rsi
	movq	%rsi, %rdi
	shrq	$56, %rdi
	movq	%rdi, %rax
	mulq	%r12
	shrq	$5, %rdx
	leaq	(%rdx,%rdx,4), %rax
	movq	%rsi, %rdx
	salq	$3, %rax
	salq	$13, %rdx
	subq	%rax, %rdi
	movq	%rsi, %rax
	xorq	%rsi, %rdx
	addq	$1003, %rdi
	andq	%r11, %rax
	salq	$52, %rdi
	orq	%rax, %rdi
	movq	%rdx, %rax
	shrq	$7, %rax
	vmovq	%rdi, %xmm6
	xorq	%rdx, %rax
	vcvtsd2ss	%xmm6, %xmm6, %xmm0
	movq	%rax, %rsi
	salq	$17, %rsi
	xorq	%rax, %rsi
	movq	%rsi, %r8
	shrq	$56, %r8
	movq	%r8, %rax
	mulq	%r12
	shrq	$5, %rdx
	leaq	(%rdx,%rdx,4), %rax
	salq	$3, %rax
	subq	%rax, %r8
	movq	%rsi, %rax
	addq	$1003, %r8
	andq	%r11, %rax
	salq	$52, %r8
	orq	%rax, %r8
	vmovq	%r8, %xmm7
	vcvtsd2ss	%xmm7, %xmm7, %xmm1
	testb	$1, 28(%rsp)
	je	.L5
	movq	%rsi, %rdx
	vmovss	%xmm0, (%r14,%rcx,4)
	salq	$13, %rdx
	vmovsd	%xmm2, (%r9,%rcx,8)
	xorq	%rsi, %rdx
	vmovss	%xmm1, (%r15,%rcx,4)
	movq	%rdx, %rax
	shrq	$7, %rax
	xorq	%rdx, %rax
	movq	%rax, %rsi
	salq	$17, %rsi
	xorq	%rax, %rsi
	movabsq	$2951479051793528259, %rax
	movq	%rsi, %rdx
	movq	%rsi, %rdi
	shrq	$58, %rdx
	shrq	$56, %rdi
	mulq	%rdx
	movq	%rdx, %rax
	andq	$-4, %rdx
	shrq	$2, %rax
	addq	%rax, %rdx
	leaq	(%rdx,%rdx,4), %rax
	salq	$2, %rax
	subq	%rax, %rdi
	movq	%rsi, %rax
	addq	$973, %rdi
	andq	%r11, %rax
	salq	$52, %rdi
	orq	%rax, %rdi
	vmovq	%rdi, %xmm5
	vcvtsd2ss	%xmm5, %xmm5, %xmm0
	vmovss	%xmm0, 0(%r13,%rcx,4)
	addq	$1, %rcx
	cmpq	$600, %rcx
	jne	.L8
.L7:
	movq	%rsi, state(%rip)
	xorl	%eax, %eax
	vxorpd	%xmm3, %xmm3, %xmm3
	movabsq	$-3750763034362895579, %rcx
	movabsq	$1099511628211, %rdx
	.p2align 4,,10
	.p2align 3
.L9:
	vmovsd	(%rbx,%rax,2), %xmm0
	vmovsd	(%r10,%rax,2), %xmm2
	vmovsd	(%r9,%rax,2), %xmm1
	vmovss	0(%r13,%rax), %xmm4
	vmovsd	%xmm0, %xmm0, %xmm5
	vfmadd132sd	%xmm2, %xmm1, %xmm5
	vfnmadd231sd	%xmm2, %xmm0, %xmm1
	vfmadd132sd	%xmm2, %xmm3, %xmm0
	vmovss	(%r15,%rax), %xmm2
	vfmadd132ss	(%r14,%rax), %xmm4, %xmm2
	addq	$4, %rax
	vmovq	%xmm5, %rsi
	vmovq	%xmm1, %rdi
	xorq	%rsi, %rcx
	vmovd	%xmm2, %esi
	imulq	%rdx, %rcx
	xorq	%rdi, %rcx
	vmovq	%xmm0, %rdi
	imulq	%rdx, %rcx
	xorq	%rdi, %rcx
	imulq	%rdx, %rcx
	xorq	%rsi, %rcx
	imulq	%rdx, %rcx
	cmpq	$2400, %rax
	jne	.L9
	movb	$10, 55(%rsp)
	movl	$22, %esi
	leaq	32(%rsp), %r8
	movabsq	$-3689348814741910323, %r11
	.p2align 4,,10
	.p2align 3
.L10:
	movq	%rcx, %rax
	mulq	%r11
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L10
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	vbroadcastsd	.LC4(%rip), %ymm1
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L11:
	vmulpd	(%r9,%rax), %ymm1, %ymm0
	vmovapd	(%r10,%rax), %ymm3
	vfmadd231pd	(%rbx,%rax), %ymm3, %ymm0
	vmovapd	%ymm0, (%r9,%rax)
	addq	$32, %rax
	cmpq	$4800, %rax
	jne	.L11
	leaq	cs(%rip), %rax
	xorl	%ecx, %ecx
	movabsq	$1099511628211, %rdx
	leaq	4800(%rax), %rsi
	.p2align 4,,10
	.p2align 3
.L12:
	xorq	(%rax), %rcx
	addq	$8, %rax
	imulq	%rdx, %rcx
	cmpq	%rsi, %rax
	jne	.L12
	movb	$10, 55(%rsp)
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r9
	.p2align 4,,10
	.p2align 3
.L13:
	movq	%rcx, %rax
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L13
	movslq	%edx, %rcx
	movl	$1, %eax
	leaq	(%r8,%rcx), %rsi
	movl	$24, %ecx
	movq	%rax, %rdi
	subl	%edx, %ecx
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	56(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L26
	xorl	%eax, %eax
	vzeroupper
	leaq	-40(%rbp), %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
	.p2align 4,,10
	.p2align 3
.L5:
	.cfi_restore_state
	vmovss	%xmm0, (%r14,%rcx,4)
	vxorps	%xmm3, %xmm0, %xmm0
	vmulss	%xmm1, %xmm0, %xmm0
	vmovsd	%xmm2, (%r9,%rcx,8)
	vmovss	%xmm1, (%r15,%rcx,4)
	vmovss	%xmm0, 0(%r13,%rcx,4)
	addq	$1, %rcx
	cmpq	$600, %rcx
	jne	.L8
	jmp	.L7
	.p2align 4,,10
	.p2align 3
.L2:
	cmpl	$1, %eax
	movl	$180, %edx
	movl	$8, %eax
	cmovne	%rdx, %rax
	movl	$1019, %edx
	movq	%rax, 8(%rsp)
	movl	$933, %eax
	cmovne	%rax, %rdx
	movq	%rsi, %rax
	salq	$13, %rax
	xorq	%rsi, %rax
	movq	%rdx, 16(%rsp)
	xorl	%edx, %edx
	movq	%rax, %rsi
	shrq	$7, %rsi
	xorq	%rsi, %rax
	movq	%rax, %rsi
	salq	$17, %rsi
	xorq	%rax, %rsi
	movq	%rsi, %rax
	shrq	$56, %rax
	divq	8(%rsp)
	movq	16(%rsp), %rax
	addq	%rax, %rdx
	movq	%rsi, %rax
	salq	$52, %rdx
	andq	%r11, %rax
	orq	%rax, %rdx
	vmovq	%rdx, %xmm2
	jmp	.L3
.L26:
	vzeroupper
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE21:
	.size	main, .-main
	.local	fc
	.comm	fc,2400,32
	.local	fb
	.comm	fb,2400,32
	.local	fa
	.comm	fa,2400,32
	.local	cs
	.comm	cs,4800,32
	.local	bs
	.comm	bs,4800,32
	.local	as
	.comm	as,4800,32
	.data
	.align 8
	.type	state, @object
	.size	state, 8
state:
	.quad	-7046029254386353131
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.align 16
.LC1:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC4:
	.long	0
	.long	1071644672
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
