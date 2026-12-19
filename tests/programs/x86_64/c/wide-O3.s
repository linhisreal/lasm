# exit: 0
	.file	"wide.c"
	.text
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB4:
	.cfi_startproc
	endbr64
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movl	$22, %esi
	movabsq	$1099511628211, %rdx
	movabsq	$-3689348814741910323, %r10
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movb	$10, 23(%rsp)
	movq	%rsp, %r8
	movq	sa(%rip), %rcx
	movq	sb(%rip), %rax
	imulq	%rax, %rcx
	movq	h(%rip), %rax
	xorq	%rcx, %rax
	imulq	%rdx, %rax
	movq	%rax, h(%rip)
	.p2align 4,,10
	.p2align 3
.L2:
	movq	%rcx, %rax
	movq	%rsi, %r9
	mulq	%r10
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L2
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	sa(%rip), %rax
	movb	$10, 23(%rsp)
	movabsq	$-3689348814741910323, %r10
	movq	sb(%rip), %rsi
	cqto
	idivq	%rsi
	movabsq	$1099511628211, %rdx
	movl	$22, %esi
	movq	%rax, %rcx
	xorq	h(%rip), %rax
	imulq	%rdx, %rax
	movq	%rax, h(%rip)
	.p2align 4,,10
	.p2align 3
.L3:
	movq	%rcx, %rax
	movq	%rsi, %r9
	mulq	%r10
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L3
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	sa(%rip), %rax
	movb	$10, 23(%rsp)
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r10
	movq	sb(%rip), %rdi
	cqto
	idivq	%rdi
	movq	h(%rip), %rax
	movq	%rdx, %rcx
	xorq	%rdx, %rax
	movabsq	$1099511628211, %rdx
	imulq	%rdx, %rax
	movq	%rax, h(%rip)
	.p2align 4,,10
	.p2align 3
.L4:
	movq	%rcx, %rax
	movq	%rsi, %r9
	mulq	%r10
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L4
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	ua(%rip), %rax
	xorl	%edx, %edx
	movq	ub(%rip), %rsi
	movb	$10, 23(%rsp)
	movabsq	$-3689348814741910323, %r10
	divq	%rsi
	movabsq	$1099511628211, %rdx
	movl	$22, %esi
	movq	%rax, %rcx
	xorq	h(%rip), %rax
	imulq	%rdx, %rax
	movq	%rax, h(%rip)
	.p2align 4,,10
	.p2align 3
.L5:
	movq	%rcx, %rax
	movq	%rsi, %r9
	mulq	%r10
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L5
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	ua(%rip), %rax
	movq	ub(%rip), %rdi
	xorl	%edx, %edx
	movb	$10, 23(%rsp)
	movabsq	$-3689348814741910323, %r10
	movl	$22, %esi
	divq	%rdi
	movq	h(%rip), %rax
	movq	%rdx, %rcx
	xorq	%rdx, %rax
	movabsq	$1099511628211, %rdx
	imulq	%rdx, %rax
	movq	%rax, h(%rip)
	.p2align 4,,10
	.p2align 3
.L6:
	movq	%rcx, %rax
	movq	%rsi, %r9
	mulq	%r10
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L6
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	ua(%rip), %rcx
	movb	$10, 23(%rsp)
	movl	$22, %esi
	movabsq	$1099511628211, %rdx
	movq	ub(%rip), %rax
	movabsq	$-3689348814741910323, %r10
	imulq	%rax, %rcx
	movq	h(%rip), %rax
	xorq	%rcx, %rax
	imulq	%rdx, %rax
	movq	%rax, h(%rip)
	.p2align 4,,10
	.p2align 3
.L7:
	movq	%rcx, %rax
	movq	%rsi, %r9
	mulq	%r10
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L7
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	ua(%rip), %rax
	movl	si(%rip), %ecx
	movb	$10, 23(%rsp)
	movabsq	$1099511628211, %rdx
	movabsq	$-3689348814741910323, %r10
	movl	$22, %esi
	shrq	%cl, %rax
	movq	%rax, %rcx
	xorq	h(%rip), %rax
	imulq	%rdx, %rax
	movq	%rax, h(%rip)
	.p2align 4,,10
	.p2align 3
.L8:
	movq	%rcx, %rax
	movq	%rsi, %r9
	mulq	%r10
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L8
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	sa(%rip), %rcx
	movb	$10, 23(%rsp)
	movl	$22, %esi
	movabsq	$1099511628211, %rdx
	movq	h(%rip), %rax
	movabsq	$-3689348814741910323, %r10
	sarq	$7, %rcx
	xorq	%rcx, %rax
	imulq	%rdx, %rax
	movq	%rax, h(%rip)
	.p2align 4,,10
	.p2align 3
.L9:
	movq	%rcx, %rax
	movq	%rsi, %r9
	mulq	%r10
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L9
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	ua(%rip), %rcx
	movb	$10, 23(%rsp)
	movl	$22, %esi
	movabsq	$1099511628211, %rdx
	movq	h(%rip), %rax
	movabsq	$-3689348814741910323, %r10
	salq	$13, %rcx
	xorq	%rcx, %rax
	imulq	%rdx, %rax
	movq	%rax, h(%rip)
	.p2align 4,,10
	.p2align 3
.L10:
	movq	%rcx, %rax
	movq	%rsi, %r9
	mulq	%r10
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L10
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	sa(%rip), %rax
	movl	ui(%rip), %ecx
	movb	$10, 23(%rsp)
	movabsq	$1099511628211, %rdx
	movabsq	$-3689348814741910323, %r10
	movl	$22, %esi
	andl	$31, %ecx
	sarq	%cl, %rax
	movq	%rax, %rcx
	xorq	h(%rip), %rax
	imulq	%rdx, %rax
	movq	%rax, h(%rip)
	.p2align 4,,10
	.p2align 3
.L11:
	movq	%rcx, %rax
	movq	%rsi, %r9
	mulq	%r10
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L11
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movl	ui(%rip), %ecx
	movb	$10, 23(%rsp)
	movl	$22, %esi
	movabsq	$1099511628211, %rdx
	movq	h(%rip), %rax
	movabsq	$-3689348814741910323, %r10
	shrl	$3, %ecx
	bsrl	%ecx, %ecx
	xorl	$31, %ecx
	xorq	%rcx, %rax
	imulq	%rdx, %rax
	movq	%rax, h(%rip)
	.p2align 4,,10
	.p2align 3
.L12:
	movq	%rcx, %rax
	movq	%rsi, %r9
	mulq	%r10
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L12
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movl	ui(%rip), %r10d
	movb	$10, 23(%rsp)
	movl	$22, %ecx
	movabsq	$1099511628211, %rdx
	movq	h(%rip), %rax
	movabsq	$-3689348814741910323, %rdi
	sall	$4, %r10d
	rep bsfl	%r10d, %r10d
	xorq	%r10, %rax
	imulq	%rdx, %rax
	movq	%rax, h(%rip)
	.p2align 4,,10
	.p2align 3
.L13:
	movq	%r10, %rax
	movq	%rcx, %r9
	mulq	%rdi
	movq	%r10, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rcx)
	movq	%r10, %rax
	subq	$1, %rcx
	movq	%rdx, %r10
	cmpq	$9, %rax
	ja	.L13
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movl	ui(%rip), %r10d
	movb	$10, 23(%rsp)
	movl	$22, %ecx
	movabsq	$1099511628211, %rdx
	movq	h(%rip), %rax
	movabsq	$-3689348814741910323, %rdi
	xorl	$305419896, %r10d
	popcntl	%r10d, %r10d
	xorq	%r10, %rax
	imulq	%rdx, %rax
	movq	%rax, h(%rip)
	.p2align 4,,10
	.p2align 3
.L14:
	movq	%r10, %rax
	movq	%rcx, %r9
	mulq	%rdi
	movq	%r10, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rcx)
	movq	%r10, %rax
	subq	$1, %rcx
	movq	%rdx, %r10
	cmpq	$9, %rax
	ja	.L14
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	h(%rip), %rax
	movb	$10, 23(%rsp)
	movl	$22, %ecx
	movabsq	$1099511628211, %rdx
	movq	ua(%rip), %r10
	movabsq	$-3689348814741910323, %rdi
	popcntq	%r10, %r10
	xorq	%r10, %rax
	imulq	%rdx, %rax
	movq	%rax, h(%rip)
	.p2align 4,,10
	.p2align 3
.L15:
	movq	%r10, %rax
	movq	%rcx, %r9
	mulq	%rdi
	movq	%r10, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rcx)
	movq	%r10, %rax
	subq	$1, %rcx
	movq	%rdx, %r10
	cmpq	$9, %rax
	ja	.L15
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	ub(%rip), %r11
	movb	$10, 23(%rsp)
	movl	$22, %ecx
	movabsq	$1099511628211, %rdx
	movq	h(%rip), %rax
	movabsq	$-3689348814741910323, %r10
	bsrq	%r11, %r11
	xorl	$63, %r11d
	xorq	%r11, %rax
	imulq	%rdx, %rax
	movq	%rax, h(%rip)
	.p2align 4,,10
	.p2align 3
.L16:
	movq	%r11, %rax
	movq	%r11, %rsi
	movq	%rcx, %r9
	mulq	%r10
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rsi
	addl	$48, %esi
	movb	%sil, (%r8,%rcx)
	movq	%r11, %rsi
	subq	$1, %rcx
	movq	%rdx, %r11
	cmpq	$9, %rsi
	ja	.L16
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movl	ui(%rip), %r10d
	movb	$10, 23(%rsp)
	movl	$22, %ecx
	movabsq	$1099511628211, %rdx
	movq	h(%rip), %rax
	movabsq	$-3689348814741910323, %rdi
	bswap	%r10d
	movl	%r10d, %r10d
	xorq	%r10, %rax
	imulq	%rdx, %rax
	movq	%rax, h(%rip)
	.p2align 4,,10
	.p2align 3
.L17:
	movq	%r10, %rax
	movq	%rcx, %r9
	mulq	%rdi
	movq	%r10, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rcx)
	movq	%r10, %rax
	subq	$1, %rcx
	movq	%rdx, %r10
	cmpq	$9, %rax
	ja	.L17
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	h(%rip), %rax
	movb	$10, 23(%rsp)
	movl	$22, %ecx
	movabsq	$1099511628211, %rdx
	movq	ua(%rip), %r11
	movabsq	$-3689348814741910323, %r10
	bswap	%r11
	xorq	%r11, %rax
	imulq	%rdx, %rax
	movq	%rax, h(%rip)
	.p2align 4,,10
	.p2align 3
.L18:
	movq	%r11, %rax
	movq	%r11, %rsi
	movq	%rcx, %r9
	mulq	%r10
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rsi
	addl	$48, %esi
	movb	%sil, (%r8,%rcx)
	movq	%r11, %rsi
	subq	$1, %rcx
	movq	%rdx, %r11
	cmpq	$9, %rsi
	ja	.L18
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movsd	d(%rip), %xmm0
	movb	$10, 23(%rsp)
	movl	$22, %ecx
	movabsq	$1099511628211, %rdx
	movq	h(%rip), %rax
	movabsq	$-3689348814741910323, %rdi
	cvttsd2siq	%xmm0, %r10
	xorq	%r10, %rax
	imulq	%rdx, %rax
	movq	%rax, h(%rip)
	.p2align 4,,10
	.p2align 3
.L19:
	movq	%r10, %rax
	movq	%rcx, %r9
	mulq	%rdi
	movq	%r10, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rcx)
	movq	%r10, %rax
	subq	$1, %rcx
	movq	%rdx, %r10
	cmpq	$9, %rax
	ja	.L19
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movsd	big(%rip), %xmm0
	movsd	.LC0(%rip), %xmm1
	comisd	%xmm1, %xmm0
	jnb	.L20
	cvttsd2siq	%xmm0, %r10
.L21:
	movq	h(%rip), %rax
	movb	$10, 23(%rsp)
	movl	$22, %ecx
	movabsq	$1099511628211, %rdx
	movabsq	$-3689348814741910323, %rdi
	xorq	%r10, %rax
	imulq	%rdx, %rax
	movq	%rax, h(%rip)
	.p2align 4,,10
	.p2align 3
.L22:
	movq	%r10, %rax
	movq	%rcx, %r9
	mulq	%rdi
	movq	%r10, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rcx)
	movq	%r10, %rax
	subq	$1, %rcx
	movq	%rdx, %r10
	cmpq	$9, %rax
	ja	.L22
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movsd	d(%rip), %xmm0
	movb	$10, 23(%rsp)
	movl	$22, %ecx
	movabsq	$1099511628211, %rdx
	xorpd	.LC1(%rip), %xmm0
	movq	h(%rip), %rax
	movabsq	$-3689348814741910323, %rdi
	cvttsd2siq	%xmm0, %r10
	movl	%r10d, %r10d
	xorq	%r10, %rax
	imulq	%rdx, %rax
	movq	%rax, h(%rip)
	.p2align 4,,10
	.p2align 3
.L23:
	movq	%r10, %rax
	movq	%rcx, %r9
	mulq	%rdi
	movq	%r10, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rcx)
	movq	%r10, %rax
	subq	$1, %rcx
	movq	%rdx, %r10
	cmpq	$9, %rax
	ja	.L23
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movss	f(%rip), %xmm0
	movb	$10, 23(%rsp)
	movl	$22, %ecx
	movabsq	$1099511628211, %rdx
	movq	h(%rip), %rax
	movabsq	$-3689348814741910323, %rdi
	cvttss2siq	%xmm0, %r10
	xorq	%r10, %rax
	imulq	%rdx, %rax
	movq	%rax, h(%rip)
	.p2align 4,,10
	.p2align 3
.L24:
	movq	%r10, %rax
	movq	%rcx, %r9
	mulq	%rdi
	movq	%r10, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rcx)
	movq	%r10, %rax
	subq	$1, %rcx
	movq	%rdx, %r10
	cmpq	$9, %rax
	ja	.L24
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movss	f(%rip), %xmm0
	movb	$10, 23(%rsp)
	movl	$22, %ecx
	movabsq	$1099511628211, %rdx
	movq	h(%rip), %rax
	movabsq	$-3689348814741910323, %rdi
	cvttss2sil	%xmm0, %r10d
	movslq	%r10d, %r10
	xorq	%r10, %rax
	imulq	%rdx, %rax
	movq	%rax, h(%rip)
	.p2align 4,,10
	.p2align 3
.L25:
	movq	%r10, %rax
	movq	%rcx, %r9
	mulq	%rdi
	movq	%r10, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rcx)
	movq	%r10, %rax
	subq	$1, %rcx
	movq	%rdx, %r10
	cmpq	$9, %rax
	ja	.L25
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	sa(%rip), %rdx
	movq	ua(%rip), %rax
	pxor	%xmm0, %xmm0
	cvtsi2sdq	%rdx, %xmm0
	testq	%rax, %rax
	js	.L26
	pxor	%xmm1, %xmm1
	cvtsi2sdq	%rax, %xmm1
.L27:
	addsd	%xmm1, %xmm0
	movb	$10, 23(%rsp)
	movl	$22, %ecx
	divsd	.LC2(%rip), %xmm0
	cvttsd2siq	%xmm0, %r10
	movq	h(%rip), %rax
	movabsq	$1099511628211, %rdx
	movabsq	$-3689348814741910323, %rdi
	xorq	%r10, %rax
	imulq	%rdx, %rax
	movq	%rax, h(%rip)
	.p2align 4,,10
	.p2align 3
.L28:
	movq	%r10, %rax
	movq	%rcx, %r9
	mulq	%rdi
	movq	%r10, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rcx)
	movq	%r10, %rax
	subq	$1, %rcx
	movq	%rdx, %r10
	cmpq	$9, %rax
	ja	.L28
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movl	ui(%rip), %eax
	movl	si(%rip), %edx
	pxor	%xmm0, %xmm0
	pxor	%xmm1, %xmm1
	movb	$10, 23(%rsp)
	movl	$22, %ecx
	movabsq	$-3689348814741910323, %rdi
	cvtsi2ssq	%rax, %xmm0
	movq	h(%rip), %rax
	cvtsi2ssl	%edx, %xmm1
	movabsq	$1099511628211, %rdx
	addss	%xmm1, %xmm0
	cvttss2siq	%xmm0, %r10
	movl	%r10d, %r10d
	xorq	%r10, %rax
	imulq	%rdx, %rax
	movq	%rax, h(%rip)
	.p2align 4,,10
	.p2align 3
.L31:
	movq	%r10, %rax
	movq	%rcx, %r9
	mulq	%rdi
	movq	%r10, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rcx)
	movq	%r10, %rax
	subq	$1, %rcx
	movq	%rdx, %r10
	cmpq	$9, %rax
	ja	.L31
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	ua(%rip), %rax
	testq	%rax, %rax
	js	.L32
	pxor	%xmm0, %xmm0
	cvtsi2ssq	%rax, %xmm0
.L33:
	cvttss2siq	%xmm0, %r10
	movb	$10, 23(%rsp)
	movl	$22, %ecx
	movq	h(%rip), %rax
	movabsq	$1099511628211, %rdx
	movabsq	$-3689348814741910323, %rdi
	movl	%r10d, %r10d
	xorq	%r10, %rax
	imulq	%rdx, %rax
	movq	%rax, h(%rip)
	.p2align 4,,10
	.p2align 3
.L34:
	movq	%r10, %rax
	movq	%rcx, %r9
	mulq	%rdi
	movq	%r10, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rcx)
	movq	%r10, %rax
	subq	$1, %rcx
	movq	%rdx, %r10
	cmpq	$9, %rax
	ja	.L34
	movl	$24, %edx
	movl	$1, %edi
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rdi, %rax
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movsd	d(%rip), %xmm0
	movb	$10, 23(%rsp)
	leaq	22(%rsp), %rsi
	movabsq	$1099511628211, %r9
	movsd	big(%rip), %xmm1
	comisd	%xmm0, %xmm1
	seta	%al
	seta	%dl
	movzbl	%al, %eax
	xorq	h(%rip), %rax
	imulq	%r9, %rax
	movq	%rax, h(%rip)
	leal	48(%rdx), %eax
	movl	$2, %edx
	movb	%al, 22(%rsp)
	movq	%rdi, %rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movss	f(%rip), %xmm0
	movsd	d(%rip), %xmm1
	movb	$10, 23(%rsp)
	cvtss2sd	%xmm0, %xmm0
	comisd	%xmm1, %xmm0
	seta	%al
	seta	%cl
	movzbl	%al, %eax
	xorq	h(%rip), %rax
	imulq	%r9, %rax
	movq	%rax, h(%rip)
	leal	48(%rcx), %eax
	movb	%al, 22(%rsp)
	movq	%rdi, %rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movslq	si(%rip), %rax
	movq	sa(%rip), %rcx
	movb	$10, 23(%rsp)
	cmpq	%rcx, %rax
	setg	%al
	setg	%cl
	movzbl	%al, %eax
	xorq	h(%rip), %rax
	imulq	%r9, %rax
	movq	%rax, h(%rip)
	leal	48(%rcx), %eax
	movb	%al, 22(%rsp)
	movq	%rdi, %rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	ua(%rip), %rax
	movq	sa(%rip), %rcx
	movb	$10, 23(%rsp)
	cmpq	%rax, %rcx
	setb	%al
	setb	%cl
	movzbl	%al, %eax
	xorq	h(%rip), %rax
	imulq	%r9, %rax
	movq	%rax, h(%rip)
	leal	48(%rcx), %eax
	movb	%al, 22(%rsp)
	movq	%rdi, %rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movb	$10, 23(%rsp)
	movl	$22, %ecx
	movq	h(%rip), %rsi
	movabsq	$-3689348814741910323, %r10
	.p2align 4,,10
	.p2align 3
.L35:
	movq	%rsi, %rax
	movq	%rcx, %r9
	mulq	%r10
	movq	%rsi, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rcx)
	movq	%rsi, %rax
	subq	$1, %rcx
	movq	%rdx, %rsi
	cmpq	$9, %rax
	ja	.L35
	movslq	%r9d, %rdx
	movl	$1, %eax
	leaq	(%r8,%rdx), %rsi
	movl	$24, %edx
	movq	%rax, %rdi
	subl	%r9d, %edx
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L65
	xorl	%eax, %eax
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L20:
	.cfi_restore_state
	subsd	%xmm1, %xmm0
	cvttsd2siq	%xmm0, %r10
	btcq	$63, %r10
	jmp	.L21
.L26:
	movq	%rax, %rdx
	andl	$1, %eax
	pxor	%xmm1, %xmm1
	shrq	%rdx
	orq	%rax, %rdx
	cvtsi2sdq	%rdx, %xmm1
	addsd	%xmm1, %xmm1
	jmp	.L27
.L32:
	movq	%rax, %rdx
	andl	$1, %eax
	pxor	%xmm0, %xmm0
	shrq	%rdx
	orq	%rax, %rdx
	cvtsi2ssq	%rdx, %xmm0
	addss	%xmm0, %xmm0
	jmp	.L33
.L65:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.data
	.align 8
	.type	h, @object
	.size	h, 8
h:
	.quad	1469598103934665603
	.align 4
	.type	f, @object
	.size	f, 4
f:
	.long	1206984805
	.align 8
	.type	big, @object
	.size	big, 8
big:
	.long	1620131072
	.long	1138841828
	.align 8
	.type	d, @object
	.size	d, 8
d:
	.long	771751936
	.long	-1037994407
	.align 4
	.type	ui, @object
	.size	ui, 4
ui:
	.long	-2147483647
	.align 4
	.type	si, @object
	.size	si, 4
si:
	.long	-77
	.align 8
	.type	ub, @object
	.size	ub, 8
ub:
	.quad	74565
	.align 8
	.type	ua, @object
	.size	ua, 8
ua:
	.quad	-81985529216486896
	.align 8
	.type	sb, @object
	.size	sb, 8
sb:
	.quad	98765
	.align 8
	.type	sa, @object
	.size	sa, 8
sa:
	.quad	-1234567890123
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	0
	.long	1138753536
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC1:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.section	.rodata.cst8
	.align 8
.LC2:
	.long	0
	.long	1093567616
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
