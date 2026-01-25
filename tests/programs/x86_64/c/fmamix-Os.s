# exit: 0
	.file	"fmamix.c"
	.text
	.type	print_num, @function
print_num:
.LFB16:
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
.LFE16:
	.size	print_num, .-print_num
	.type	pick, @function
pick:
.LFB18:
	.cfi_startproc
	movq	state(%rip), %rax
	leal	(%rdi,%rdi), %esi
	movslq	%edi, %rdi
	movslq	%esi, %rsi
	movq	%rax, %rdx
	salq	$13, %rdx
	xorq	%rax, %rdx
	movq	%rdx, %rax
	shrq	$7, %rax
	xorq	%rdx, %rax
	xorl	%edx, %edx
	movq	%rax, %rcx
	salq	$17, %rcx
	xorq	%rax, %rcx
	movq	%rcx, %rax
	movq	%rcx, state(%rip)
	shrq	$56, %rax
	divq	%rsi
	subq	%rdi, %rdx
	leaq	1023(%rdx), %rax
	movabsq	$-9218868437227405313, %rdx
	salq	$52, %rax
	andq	%rdx, %rcx
	orq	%rcx, %rax
	vmovq	%rax, %xmm0
	ret
	.cfi_endproc
.LFE18:
	.size	pick, .-pick
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB21:
	.cfi_startproc
	endbr64
	vmovq	.LC0(%rip), %xmm3
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	xorl	%r10d, %r10d
	vmovss	.LC1(%rip), %xmm4
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	leaq	bs(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	leaq	as(%rip), %rbx
.L14:
	movl	$40, %edi
	movl	%r10d, %r11d
	call	pick
	movl	$40, %edi
	vmovsd	%xmm0, %xmm0, %xmm1
	vmovsd	%xmm0, (%rbx,%r10,8)
	call	pick
	movl	%r10d, %eax
	movl	$3, %ecx
	cltd
	vmovsd	%xmm0, 0(%rbp,%r10,8)
	idivl	%ecx
	testl	%edx, %edx
	jne	.L9
	vxorpd	%xmm3, %xmm1, %xmm1
	vmulsd	%xmm0, %xmm1, %xmm0
	jmp	.L10
.L9:
	decl	%edx
	movl	$90, %edi
	movl	$4, %eax
	cmove	%eax, %edi
	call	pick
.L10:
	movl	$20, %edi
	leaq	cs(%rip), %r12
	leaq	fa(%rip), %r8
	vmovsd	%xmm0, (%r12,%r10,8)
	leaq	fb(%rip), %r9
	call	pick
	movl	$20, %edi
	vcvtsd2ss	%xmm0, %xmm0, %xmm1
	vmovss	%xmm1, (%r8,%r10,4)
	call	pick
	andl	$1, %r11d
	vcvtsd2ss	%xmm0, %xmm0, %xmm2
	vmovss	%xmm2, (%r9,%r10,4)
	je	.L12
	movl	$50, %edi
	call	pick
	vcvtsd2ss	%xmm0, %xmm0, %xmm0
	jmp	.L13
.L12:
	vxorps	%xmm4, %xmm1, %xmm0
	vmulss	%xmm2, %xmm0, %xmm0
.L13:
	leaq	fc(%rip), %rcx
	vmovss	%xmm0, (%rcx,%r10,4)
	incq	%r10
	cmpq	$600, %r10
	jne	.L14
	movabsq	$-3750763034362895579, %rdi
	xorl	%eax, %eax
	vxorpd	%xmm3, %xmm3, %xmm3
	movabsq	$1099511628211, %rdx
.L15:
	vmovsd	0(%rbp,%rax,2), %xmm0
	vmovsd	(%rbx,%rax,2), %xmm2
	vmovsd	(%r12,%rax,2), %xmm1
	vmovss	(%rcx,%rax), %xmm6
	vmovsd	%xmm0, %xmm0, %xmm5
	vfmadd132sd	%xmm2, %xmm1, %xmm5
	vfnmadd231sd	%xmm2, %xmm0, %xmm1
	vfmadd132sd	%xmm2, %xmm3, %xmm0
	vmovss	(%r9,%rax), %xmm2
	vfmadd132ss	(%r8,%rax), %xmm6, %xmm2
	addq	$4, %rax
	vmovq	%xmm5, %rsi
	xorq	%rsi, %rdi
	vmovq	%xmm1, %rsi
	imulq	%rdx, %rdi
	xorq	%rsi, %rdi
	vmovq	%xmm0, %rsi
	imulq	%rdx, %rdi
	xorq	%rsi, %rdi
	vmovd	%xmm2, %esi
	imulq	%rdx, %rdi
	xorq	%rsi, %rdi
	imulq	%rdx, %rdi
	cmpq	$2400, %rax
	jne	.L15
	call	print_num
	vmovsd	.LC3(%rip), %xmm1
	xorl	%eax, %eax
.L16:
	vmulsd	(%r12,%rax), %xmm1, %xmm0
	vmovsd	0(%rbp,%rax), %xmm7
	vfmadd231sd	(%rbx,%rax), %xmm7, %xmm0
	vmovsd	%xmm0, (%r12,%rax)
	addq	$8, %rax
	cmpq	$4800, %rax
	jne	.L16
	leaq	cs(%rip), %rax
	xorl	%edi, %edi
	movabsq	$1099511628211, %rcx
	leaq	4800(%rax), %rdx
.L17:
	xorq	(%rax), %rdi
	addq	$8, %rax
	imulq	%rcx, %rdi
	cmpq	%rax, %rdx
	jne	.L17
	call	print_num
	popq	%rbx
	.cfi_def_cfa_offset 24
	xorl	%eax, %eax
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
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
.LC3:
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
