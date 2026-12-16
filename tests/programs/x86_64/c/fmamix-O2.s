# exit: 0
	.file	"fmamix.c"
	.text
	.p2align 4
	.type	print_num, @function
print_num:
.LFB16:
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
.LFE16:
	.size	print_num, .-print_num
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
	leaq	fc(%rip), %r11
	movabsq	$-3689348814741910323, %r10
	movabsq	$-9218868437227405313, %r9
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
	leaq	as(%rip), %r13
	pushq	%r12
	.cfi_offset 12, -48
	leaq	bs(%rip), %r12
	pushq	%rbx
	.cfi_offset 3, -56
	leaq	cs(%rip), %rbx
	andq	$-32, %rsp
	subq	$32, %rsp
	movq	state(%rip), %rdi
	vmovq	.LC0(%rip), %xmm5
	vmovss	.LC1(%rip), %xmm4
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L27:
	vmovq	%r8, %xmm6
	vxorpd	%xmm5, %xmm6, %xmm2
	vmovq	%rdi, %xmm6
	vmulsd	%xmm6, %xmm2, %xmm2
.L11:
	movq	%rsi, %rdx
	movq	%rdi, (%r12,%rcx,8)
	salq	$13, %rdx
	movq	%r8, 0(%r13,%rcx,8)
	xorq	%rsi, %rdx
	movq	%rdx, %rax
	shrq	$7, %rax
	xorq	%rdx, %rax
	movq	%rax, %rdi
	salq	$17, %rdi
	xorq	%rax, %rdi
	movq	%rdi, %rsi
	shrq	$56, %rsi
	movq	%rsi, %rax
	mulq	%r10
	shrq	$5, %rdx
	leaq	(%rdx,%rdx,4), %rax
	movq	%rdi, %rdx
	salq	$3, %rax
	salq	$13, %rdx
	subq	%rax, %rsi
	movq	%rdi, %rax
	xorq	%rdi, %rdx
	addq	$1003, %rsi
	andq	%r9, %rax
	salq	$52, %rsi
	orq	%rax, %rsi
	movq	%rdx, %rax
	shrq	$7, %rax
	vmovq	%rsi, %xmm7
	xorq	%rdx, %rax
	vcvtsd2ss	%xmm7, %xmm7, %xmm1
	movq	%rax, %rdi
	salq	$17, %rdi
	xorq	%rax, %rdi
	movq	%rdi, %r8
	shrq	$56, %r8
	movq	%r8, %rax
	mulq	%r10
	shrq	$5, %rdx
	leaq	(%rdx,%rdx,4), %rax
	salq	$3, %rax
	subq	%rax, %r8
	movq	%rdi, %rax
	addq	$1003, %r8
	andq	%r9, %rax
	salq	$52, %r8
	orq	%rax, %r8
	vmovq	%r8, %xmm7
	vcvtsd2ss	%xmm7, %xmm7, %xmm0
	testb	$1, 28(%rsp)
	jne	.L25
	vxorps	%xmm4, %xmm1, %xmm3
	vmulss	%xmm0, %xmm3, %xmm3
.L14:
	vmovsd	%xmm2, (%rbx,%rcx,8)
	vmovss	%xmm1, (%r14,%rcx,4)
	vmovss	%xmm0, (%r15,%rcx,4)
	vmovss	%xmm3, (%r11,%rcx,4)
	addq	$1, %rcx
	cmpq	$600, %rcx
	je	.L26
.L15:
	movq	%rdi, %rdx
	movl	%ecx, 28(%rsp)
	salq	$13, %rdx
	xorq	%rdi, %rdx
	movq	%rdx, %rax
	shrq	$7, %rax
	xorq	%rdx, %rax
	movq	%rax, %rsi
	salq	$17, %rsi
	xorq	%rax, %rsi
	movq	%rsi, %rdi
	shrq	$56, %rdi
	movq	%rdi, %rax
	mulq	%r10
	shrq	$6, %rdx
	leaq	(%rdx,%rdx,4), %rax
	movq	%rsi, %rdx
	salq	$4, %rax
	salq	$13, %rdx
	subq	%rax, %rdi
	movq	%rsi, %rax
	xorq	%rsi, %rdx
	addq	$983, %rdi
	andq	%r9, %rax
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
	mulq	%r10
	shrq	$6, %rdx
	leaq	(%rdx,%rdx,4), %rax
	movl	$2863311531, %edx
	salq	$4, %rax
	subq	%rax, %rdi
	movq	%rsi, %rax
	addq	$983, %rdi
	andq	%r9, %rax
	salq	$52, %rdi
	orq	%rax, %rdi
	movl	%ecx, %eax
	imulq	%rdx, %rax
	shrq	$33, %rax
	leal	(%rax,%rax,2), %edx
	movl	%ecx, %eax
	subl	%edx, %eax
	je	.L27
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
	andq	%r9, %rax
	orq	%rax, %rdx
	vmovq	%rdx, %xmm2
	jmp	.L11
	.p2align 4,,10
	.p2align 3
.L25:
	movq	%rdi, %rdx
	salq	$13, %rdx
	xorq	%rdi, %rdx
	movq	%rdx, %rax
	shrq	$7, %rax
	xorq	%rdx, %rax
	movq	%rax, %rdi
	salq	$17, %rdi
	xorq	%rax, %rdi
	movabsq	$2951479051793528259, %rax
	movq	%rdi, %rdx
	movq	%rdi, %r8
	shrq	$58, %rdx
	shrq	$56, %r8
	mulq	%rdx
	movq	%rdx, %rax
	andq	$-4, %rdx
	shrq	$2, %rax
	addq	%rax, %rdx
	leaq	(%rdx,%rdx,4), %rax
	salq	$2, %rax
	subq	%rax, %r8
	movq	%rdi, %rax
	addq	$973, %r8
	andq	%r9, %rax
	salq	$52, %r8
	orq	%rax, %r8
	vmovq	%r8, %xmm7
	vcvtsd2ss	%xmm7, %xmm7, %xmm3
	jmp	.L14
.L26:
	movq	%rdi, state(%rip)
	xorl	%edx, %edx
	vxorpd	%xmm3, %xmm3, %xmm3
	movabsq	$-3750763034362895579, %rax
	movabsq	$1099511628211, %rcx
	.p2align 4,,10
	.p2align 3
.L16:
	vmovsd	(%r12,%rdx,2), %xmm0
	vmovsd	0(%r13,%rdx,2), %xmm2
	vmovsd	(%rbx,%rdx,2), %xmm1
	vmovss	(%r11,%rdx), %xmm5
	vmovsd	%xmm0, %xmm0, %xmm6
	vfmadd132sd	%xmm2, %xmm1, %xmm6
	vfnmadd231sd	%xmm2, %xmm0, %xmm1
	vfmadd132sd	%xmm2, %xmm3, %xmm0
	vmovss	(%r15,%rdx), %xmm2
	vfmadd132ss	(%r14,%rdx), %xmm5, %xmm2
	addq	$4, %rdx
	vmovq	%xmm6, %rsi
	xorq	%rsi, %rax
	vmovq	%xmm1, %rsi
	imulq	%rcx, %rax
	xorq	%rsi, %rax
	vmovq	%xmm0, %rsi
	imulq	%rcx, %rax
	xorq	%rsi, %rax
	vmovd	%xmm2, %esi
	imulq	%rcx, %rax
	xorq	%rsi, %rax
	imulq	%rcx, %rax
	cmpq	$2400, %rdx
	jne	.L16
	movq	%rax, %rdi
	call	print_num
	xorl	%eax, %eax
	vbroadcastsd	.LC4(%rip), %ymm1
	.p2align 4,,10
	.p2align 3
.L17:
	vmulpd	(%rbx,%rax), %ymm1, %ymm0
	vmovapd	0(%r13,%rax), %ymm4
	vfmadd231pd	(%r12,%rax), %ymm4, %ymm0
	vmovapd	%ymm0, (%rbx,%rax)
	addq	$32, %rax
	cmpq	$4800, %rax
	jne	.L17
	leaq	cs(%rip), %rax
	xorl	%edi, %edi
	movabsq	$1099511628211, %rdx
	leaq	4800(%rax), %rcx
	.p2align 4,,10
	.p2align 3
.L18:
	xorq	(%rax), %rdi
	addq	$8, %rax
	imulq	%rdx, %rdi
	cmpq	%rcx, %rax
	jne	.L18
	vzeroupper
	call	print_num
	leaq	-40(%rbp), %rsp
	xorl	%eax, %eax
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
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
