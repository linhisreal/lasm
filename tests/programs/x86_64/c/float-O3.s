# exit: 4
	.file	"float.c"
	.text
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB6:
	.cfi_startproc
	endbr64
	movabsq	$-3689348814741910323, %r9
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movl	$22, %esi
	subq	$32, %rsp
	.cfi_def_cfa_offset 48
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movb	$10, 23(%rsp)
	movq	%rsp, %rbx
	movsd	dv(%rip), %xmm1
	movsd	dv(%rip), %xmm0
	movsd	8+dv(%rip), %xmm2
	mulsd	%xmm1, %xmm0
	pxor	%xmm1, %xmm1
	addsd	%xmm1, %xmm0
	movsd	8+dv(%rip), %xmm1
	mulsd	%xmm2, %xmm1
	movsd	16+dv(%rip), %xmm2
	addsd	%xmm0, %xmm1
	movsd	16+dv(%rip), %xmm0
	mulsd	%xmm2, %xmm0
	movsd	24+dv(%rip), %xmm2
	addsd	%xmm1, %xmm0
	movsd	24+dv(%rip), %xmm1
	mulsd	%xmm2, %xmm1
	addsd	%xmm0, %xmm1
	movsd	32+dv(%rip), %xmm0
	movsd	32+dv(%rip), %xmm2
	mulsd	%xmm2, %xmm0
	addsd	%xmm1, %xmm0
	movq	%xmm0, %rcx
	.p2align 4,,10
	.p2align 3
.L2:
	movq	%rcx, %rax
	movq	%rsi, %r8
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L2
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r8d, %rsi
	subl	%r8d, %edx
	addq	%rbx, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	pxor	%xmm0, %xmm0
	movb	$10, 23(%rsp)
	movl	$22, %esi
	movss	fv(%rip), %xmm1
	movss	.LC1(%rip), %xmm2
	movabsq	$-3689348814741910323, %r9
	divss	%xmm2, %xmm1
	addss	%xmm0, %xmm1
	movss	4+fv(%rip), %xmm0
	divss	%xmm2, %xmm0
	addss	%xmm1, %xmm0
	movss	8+fv(%rip), %xmm1
	divss	%xmm2, %xmm1
	addss	%xmm0, %xmm1
	movss	12+fv(%rip), %xmm0
	divss	%xmm2, %xmm0
	addss	%xmm1, %xmm0
	movd	%xmm0, %ecx
	.p2align 4,,10
	.p2align 3
.L3:
	movq	%rcx, %rax
	movq	%rsi, %r8
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L3
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r8d, %rsi
	subl	%r8d, %edx
	addq	%rbx, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movsd	16+dv(%rip), %xmm1
	movb	$10, 23(%rsp)
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r9
	movapd	%xmm1, %xmm0
	addsd	%xmm1, %xmm0
	subsd	.LC3(%rip), %xmm0
	mulsd	%xmm1, %xmm0
	addsd	.LC4(%rip), %xmm0
	divsd	.LC5(%rip), %xmm0
	movq	%xmm0, %rcx
	.p2align 4,,10
	.p2align 3
.L4:
	movq	%rcx, %rax
	movq	%rsi, %r8
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L4
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r8d, %rsi
	subl	%r8d, %edx
	addq	%rbx, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movsd	24+dv(%rip), %xmm0
	pxor	%xmm1, %xmm1
	ucomisd	%xmm0, %xmm1
	ja	.L64
	sqrtsd	%xmm0, %xmm0
.L7:
	movb	$10, 23(%rsp)
	movq	%xmm0, %rcx
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r9
	.p2align 4,,10
	.p2align 3
.L8:
	movq	%rcx, %rax
	movq	%rsi, %r8
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L8
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r8d, %rsi
	subl	%r8d, %edx
	addq	%rbx, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movss	4+fv(%rip), %xmm0
	pxor	%xmm1, %xmm1
	ucomiss	%xmm0, %xmm1
	ja	.L65
	sqrtss	%xmm0, %xmm0
.L11:
	movb	$10, 23(%rsp)
	movd	%xmm0, %ecx
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r9
	.p2align 4,,10
	.p2align 3
.L12:
	movq	%rcx, %rax
	movq	%rsi, %r8
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L12
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r8d, %rsi
	subl	%r8d, %edx
	addq	%rbx, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movsd	8+dv(%rip), %xmm0
	movb	$10, 23(%rsp)
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r9
	andpd	.LC6(%rip), %xmm0
	movq	%xmm0, %rcx
	.p2align 4,,10
	.p2align 3
.L13:
	movq	%rcx, %rax
	movq	%rsi, %r8
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L13
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r8d, %rsi
	subl	%r8d, %edx
	addq	%rbx, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movsd	8+dv(%rip), %xmm0
	movsd	dv(%rip), %xmm1
	call	fmin@PLT
	movb	$10, 23(%rsp)
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r9
	movq	%xmm0, %rcx
	.p2align 4,,10
	.p2align 3
.L14:
	movq	%rcx, %rax
	movq	%rsi, %r8
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L14
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r8d, %rsi
	subl	%r8d, %edx
	addq	%rbx, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movsd	8+dv(%rip), %xmm0
	movsd	dv(%rip), %xmm1
	call	fmax@PLT
	movb	$10, 23(%rsp)
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r9
	movq	%xmm0, %rcx
	.p2align 4,,10
	.p2align 3
.L15:
	movq	%rcx, %rax
	movq	%rsi, %r8
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L15
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r8d, %rsi
	subl	%r8d, %edx
	addq	%rbx, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movsd	24+dv(%rip), %xmm0
	movb	$10, 23(%rsp)
	divsd	.LC3(%rip), %xmm0
	cvttsd2siq	%xmm0, %rsi
	movabsq	$-3689348814741910323, %r9
	movl	$22, %ecx
	.p2align 4,,10
	.p2align 3
.L16:
	movq	%rsi, %rax
	movq	%rcx, %r8
	mulq	%r9
	movq	%rsi, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rcx)
	movq	%rsi, %rax
	subq	$1, %rcx
	movq	%rdx, %rsi
	cmpq	$9, %rax
	ja	.L16
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r8d, %rsi
	subl	%r8d, %edx
	addq	%rbx, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movss	8+fv(%rip), %xmm0
	movb	$10, 23(%rsp)
	movl	$22, %ecx
	movabsq	$-3689348814741910323, %r9
	cvttss2siq	%xmm0, %rsi
	.p2align 4,,10
	.p2align 3
.L17:
	movq	%rsi, %rax
	movq	%rcx, %r8
	mulq	%r9
	movq	%rsi, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rcx)
	movq	%rsi, %rax
	subq	$1, %rcx
	movq	%rdx, %rsi
	cmpq	$9, %rax
	ja	.L17
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r8d, %rsi
	subl	%r8d, %edx
	addq	%rbx, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movss	4+fv(%rip), %xmm0
	movb	$10, 23(%rsp)
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r9
	cvttss2sil	%xmm0, %ecx
	movl	%ecx, %ecx
	.p2align 4,,10
	.p2align 3
.L18:
	movq	%rcx, %rax
	movq	%rsi, %r8
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L18
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r8d, %rsi
	subl	%r8d, %edx
	addq	%rbx, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	iv(%rip), %rax
	pxor	%xmm3, %xmm3
	movb	$10, 23(%rsp)
	movl	$22, %ecx
	movabsq	$-3689348814741910323, %r9
	cvtsi2sdq	%rax, %xmm3
	movq	%xmm3, %rsi
	.p2align 4,,10
	.p2align 3
.L19:
	movq	%rsi, %rax
	movq	%rcx, %r8
	mulq	%r9
	movq	%rsi, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rcx)
	movq	%rsi, %rax
	subq	$1, %rcx
	movq	%rdx, %rsi
	cmpq	$9, %rax
	ja	.L19
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r8d, %rsi
	subl	%r8d, %edx
	addq	%rbx, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	8+iv(%rip), %rax
	pxor	%xmm0, %xmm0
	movb	$10, 23(%rsp)
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r9
	cvtsi2ssq	%rax, %xmm0
	movd	%xmm0, %ecx
	.p2align 4,,10
	.p2align 3
.L20:
	movq	%rcx, %rax
	movq	%rsi, %r8
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L20
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r8d, %rsi
	subl	%r8d, %edx
	addq	%rbx, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	16+iv(%rip), %rax
	pxor	%xmm4, %xmm4
	movb	$10, 23(%rsp)
	movl	$22, %ecx
	movabsq	$-3689348814741910323, %r9
	cvtsi2sdq	%rax, %xmm4
	movq	%xmm4, %rsi
	.p2align 4,,10
	.p2align 3
.L21:
	movq	%rsi, %rax
	movq	%rcx, %r8
	mulq	%r9
	movq	%rsi, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rcx)
	movq	%rsi, %rax
	subq	$1, %rcx
	movq	%rdx, %rsi
	cmpq	$9, %rax
	ja	.L21
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r8d, %rsi
	subl	%r8d, %edx
	addq	%rbx, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movb	$10, 23(%rsp)
	pxor	%xmm5, %xmm5
	movl	$22, %esi
	movss	fv(%rip), %xmm0
	movabsq	$-3689348814741910323, %r9
	cvtss2sd	%xmm0, %xmm5
	movq	%xmm5, %rcx
	.p2align 4,,10
	.p2align 3
.L22:
	movq	%rcx, %rax
	movq	%rsi, %r8
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L22
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r8d, %rsi
	subl	%r8d, %edx
	addq	%rbx, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movsd	16+dv(%rip), %xmm0
	movb	$10, 23(%rsp)
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r9
	cvtsd2ss	%xmm0, %xmm0
	movd	%xmm0, %ecx
	.p2align 4,,10
	.p2align 3
.L23:
	movq	%rcx, %rax
	movq	%rsi, %r8
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L23
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r8d, %rsi
	subl	%r8d, %edx
	addq	%rbx, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	pxor	%xmm2, %xmm2
	movb	$10, 23(%rsp)
	movl	$22, %esi
	movsd	dv(%rip), %xmm0
	movsd	32+dv(%rip), %xmm1
	movabsq	$-3689348814741910323, %r9
	mulsd	%xmm2, %xmm0
	addsd	%xmm1, %xmm0
	movsd	dv(%rip), %xmm1
	movsd	%xmm0, scaled(%rip)
	movsd	32+dv(%rip), %xmm0
	addsd	%xmm1, %xmm0
	movsd	%xmm0, 8+scaled(%rip)
	movsd	dv(%rip), %xmm0
	movsd	32+dv(%rip), %xmm1
	addsd	%xmm0, %xmm0
	addsd	%xmm1, %xmm0
	movsd	%xmm0, 16+scaled(%rip)
	movsd	dv(%rip), %xmm0
	mulsd	.LC3(%rip), %xmm0
	movsd	32+dv(%rip), %xmm1
	addsd	%xmm1, %xmm0
	movsd	%xmm0, 24+scaled(%rip)
	movsd	dv(%rip), %xmm0
	mulsd	.LC7(%rip), %xmm0
	movsd	32+dv(%rip), %xmm1
	addsd	%xmm1, %xmm0
	movsd	%xmm0, 32+scaled(%rip)
	movsd	dv(%rip), %xmm0
	mulsd	.LC8(%rip), %xmm0
	movsd	32+dv(%rip), %xmm1
	addsd	%xmm1, %xmm0
	movsd	%xmm0, 40+scaled(%rip)
	movsd	dv(%rip), %xmm0
	mulsd	.LC9(%rip), %xmm0
	movsd	32+dv(%rip), %xmm1
	addsd	%xmm1, %xmm0
	movsd	%xmm0, 48+scaled(%rip)
	movsd	dv(%rip), %xmm0
	mulsd	.LC5(%rip), %xmm0
	movsd	32+dv(%rip), %xmm1
	addsd	%xmm1, %xmm0
	movsd	%xmm0, 56+scaled(%rip)
	movq	%xmm0, %rcx
	.p2align 4,,10
	.p2align 3
.L24:
	movq	%rcx, %rax
	movq	%rsi, %r8
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L24
	movslq	%r8d, %rdx
	movl	$1, %eax
	leaq	(%rbx,%rdx), %rsi
	movl	$24, %edx
	movq	%rax, %rdi
	subl	%r8d, %edx
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movsd	dv(%rip), %xmm1
	movsd	.LC10(%rip), %xmm0
	xorl	%eax, %eax
	comisd	%xmm0, %xmm1
	movsd	8+dv(%rip), %xmm1
	seta	%al
	xorl	%edx, %edx
	comisd	%xmm0, %xmm1
	movsd	16+dv(%rip), %xmm1
	seta	%dl
	addl	%edx, %eax
	xorl	%edx, %edx
	comisd	%xmm0, %xmm1
	movsd	24+dv(%rip), %xmm1
	seta	%dl
	addl	%edx, %eax
	xorl	%edx, %edx
	comisd	%xmm0, %xmm1
	movsd	32+dv(%rip), %xmm1
	seta	%dl
	addl	%edx, %eax
	xorl	%edx, %edx
	comisd	%xmm0, %xmm1
	movsd	40+dv(%rip), %xmm1
	seta	%dl
	addl	%edx, %eax
	xorl	%edx, %edx
	comisd	%xmm0, %xmm1
	movsd	40+dv(%rip), %xmm0
	movsd	40+dv(%rip), %xmm1
	divsd	%xmm1, %xmm0
	seta	%dl
	addl	%edx, %eax
	ucomisd	%xmm0, %xmm0
	jnp	.L66
	addl	$1, %eax
.L1:
	movq	24(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L69
	addq	$32, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L66:
	.cfi_restore_state
	addl	$10, %eax
	jmp	.L1
.L64:
	call	sqrt@PLT
	jmp	.L7
.L65:
	call	sqrtf@PLT
	jmp	.L11
.L69:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE6:
	.size	main, .-main
	.local	scaled
	.comm	scaled,64,32
	.data
	.align 16
	.type	iv, @object
	.size	iv, 24
iv:
	.quad	-7
	.quad	9007199254740993
	.quad	123456789
	.align 16
	.type	fv, @object
	.size	fv, 16
fv:
	.long	1036831949
	.long	1075838976
	.long	-1057488896
	.long	981668463
	.align 32
	.type	dv, @object
	.size	dv, 48
dv:
	.long	0
	.long	1073217536
	.long	0
	.long	-1073610752
	.long	-1717986918
	.long	1069128089
	.long	536870912
	.long	1107468383
	.long	0
	.long	1074266112
	.long	0
	.long	0
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC1:
	.long	1077936128
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC3:
	.long	0
	.long	1074266112
	.align 8
.LC4:
	.long	0
	.long	1071644672
	.align 8
.LC5:
	.long	0
	.long	1075576832
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC6:
	.long	-1
	.long	2147483647
	.long	0
	.long	0
	.section	.rodata.cst8
	.align 8
.LC7:
	.long	0
	.long	1074790400
	.align 8
.LC8:
	.long	0
	.long	1075052544
	.align 8
.LC9:
	.long	0
	.long	1075314688
	.align 8
.LC10:
	.long	0
	.long	1072693248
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
