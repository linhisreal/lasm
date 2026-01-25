# exit: 0
	.file	"fmamix.c"
	.text
	.type	print_num, @function
print_num:
.LFB16:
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
.LFE16:
	.size	print_num, .-print_num
	.type	pick, @function
pick:
.LFB18:
	.cfi_startproc
	movq	state(%rip), %rax
	movq	%rax, %rdx
	salq	$13, %rdx
	xorq	%rax, %rdx
	movq	%rdx, %rax
	shrq	$7, %rax
	xorq	%rdx, %rax
	movq	%rax, %rcx
	salq	$17, %rcx
	xorq	%rax, %rcx
	movq	%rcx, state(%rip)
	movq	%rcx, %rax
	shrq	$56, %rax
	leal	(%rdi,%rdi), %esi
	movslq	%esi, %rsi
	movl	$0, %edx
	divq	%rsi
	movslq	%edi, %rdi
	subq	%rdi, %rdx
	leaq	1023(%rdx), %rax
	salq	$52, %rax
	movabsq	$-9218868437227405313, %rdx
	andq	%rdx, %rcx
	orq	%rcx, %rax
	vmovq	%rax, %xmm0
	ret
	.cfi_endproc
.LFE18:
	.size	pick, .-pick
	.globl	main
	.type	main, @function
main:
.LFB21:
	.cfi_startproc
	endbr64
	pushq	%r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	pushq	%r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	pushq	%r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	pushq	%rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	pushq	%rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	movl	$0, %ebx
	leaq	as(%rip), %r14
	leaq	bs(%rip), %r13
	jmp	.L14
.L9:
	cmpl	$1, %eax
	movl	$90, %edi
	movl	$4, %eax
	cmove	%eax, %edi
	call	pick
.L10:
	leaq	cs(%rip), %rax
	vmovsd	%xmm0, (%rax,%rbx,8)
	movl	$20, %edi
	call	pick
	vcvtsd2ss	%xmm0, %xmm0, %xmm5
	vmovd	%xmm5, %ebp
	leaq	fa(%rip), %rax
	vmovss	%xmm5, (%rax,%rbx,4)
	movl	$20, %edi
	call	pick
	vcvtsd2ss	%xmm0, %xmm0, %xmm0
	leaq	fb(%rip), %rax
	vmovss	%xmm0, (%rax,%rbx,4)
	testb	$1, %r12b
	jne	.L24
	vmovd	%ebp, %xmm3
	vxorps	.LC1(%rip), %xmm3, %xmm1
	vmulss	%xmm0, %xmm1, %xmm0
.L13:
	leaq	fc(%rip), %rax
	vmovss	%xmm0, (%rax,%rbx,4)
	addq	$1, %rbx
	cmpq	$600, %rbx
	je	.L25
.L14:
	movl	%ebx, %r12d
	movl	$40, %edi
	call	pick
	vmovq	%xmm0, %rbp
	vmovsd	%xmm0, (%r14,%rbx,8)
	movl	$40, %edi
	call	pick
	vmovsd	%xmm0, 0(%r13,%rbx,8)
	movslq	%ebx, %rax
	imulq	$1431655766, %rax, %rax
	shrq	$32, %rax
	movl	%ebx, %edx
	sarl	$31, %edx
	subl	%edx, %eax
	leal	(%rax,%rax,2), %edx
	movl	%ebx, %eax
	subl	%edx, %eax
	jne	.L9
	vmovq	%rbp, %xmm5
	vxorpd	.LC0(%rip), %xmm5, %xmm1
	vmulsd	%xmm0, %xmm1, %xmm0
	jmp	.L10
.L24:
	movl	$50, %edi
	call	pick
	vcvtsd2ss	%xmm0, %xmm0, %xmm0
	jmp	.L13
.L25:
	movl	$0, %eax
	movabsq	$-3750763034362895579, %rdi
	leaq	cs(%rip), %r11
	leaq	bs(%rip), %r10
	leaq	as(%rip), %r9
	vxorpd	%xmm3, %xmm3, %xmm3
	leaq	fb(%rip), %r8
	leaq	fa(%rip), %rsi
	leaq	fc(%rip), %rcx
	movabsq	$1099511628211, %rdx
.L15:
	vmovsd	(%r11,%rax,2), %xmm1
	vmovsd	(%r10,%rax,2), %xmm0
	vmovsd	(%r9,%rax,2), %xmm2
	vmovsd	%xmm0, %xmm0, %xmm4
	vfmadd132sd	%xmm2, %xmm1, %xmm4
	vmovq	%xmm4, %rbx
	vfnmadd231sd	%xmm2, %xmm0, %xmm1
	vfmadd132sd	%xmm2, %xmm3, %xmm0
	vmovss	(%r8,%rax), %xmm2
	vmovss	(%rcx,%rax), %xmm6
	vfmadd132ss	(%rsi,%rax), %xmm6, %xmm2
	xorq	%rbx, %rdi
	imulq	%rdx, %rdi
	vmovq	%xmm1, %rbx
	xorq	%rbx, %rdi
	imulq	%rdx, %rdi
	vmovq	%xmm0, %rbx
	xorq	%rbx, %rdi
	imulq	%rdx, %rdi
	vmovd	%xmm2, %ebx
	xorq	%rbx, %rdi
	imulq	%rdx, %rdi
	addq	$4, %rax
	cmpq	$2400, %rax
	jne	.L15
	call	print_num
	leaq	cs(%rip), %rdx
	leaq	bs(%rip), %rsi
	leaq	as(%rip), %rcx
	leaq	4800(%rdx), %r8
	movq	%rdx, %rax
	vmovsd	.LC3(%rip), %xmm1
.L16:
	vmulsd	(%rax), %xmm1, %xmm0
	vmovsd	(%rsi), %xmm7
	vfmadd231sd	(%rcx), %xmm7, %xmm0
	vmovsd	%xmm0, (%rax)
	addq	$8, %rax
	addq	$8, %rsi
	addq	$8, %rcx
	cmpq	%r8, %rax
	jne	.L16
	movl	$0, %edi
	movabsq	$1099511628211, %rax
.L17:
	xorq	(%rdx), %rdi
	imulq	%rax, %rdi
	addq	$8, %rdx
	cmpq	%r8, %rdx
	jne	.L17
	call	print_num
	movl	$0, %eax
	popq	%rbx
	.cfi_def_cfa_offset 40
	popq	%rbp
	.cfi_def_cfa_offset 32
	popq	%r12
	.cfi_def_cfa_offset 24
	popq	%r13
	.cfi_def_cfa_offset 16
	popq	%r14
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
