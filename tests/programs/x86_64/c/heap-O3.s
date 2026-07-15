	.file	"heap.c"
	.text
	.p2align 4
	.type	sys6.constprop.0, @function
sys6.constprop.0:
.LFB12:
	.cfi_startproc
	movq	%rdx, %r10
	movq	$-1, %r8
	xorl	%r9d, %r9d
	movl	$9, %eax
	movl	$3, %edx
#APP
# 18 "heap.c" 1
	syscall
# 0 "" 2
#NO_APP
	ret
	.cfi_endproc
.LFE12:
	.size	sys6.constprop.0, .-sys6.constprop.0
	.p2align 4
	.type	sys6.constprop.1, @function
sys6.constprop.1:
.LFB13:
	.cfi_startproc
	movq	%rcx, %r10
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$25, %eax
#APP
# 18 "heap.c" 1
	syscall
# 0 "" 2
#NO_APP
	ret
	.cfi_endproc
.LFE13:
	.size	sys6.constprop.1, .-sys6.constprop.1
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB11:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movl	$12288, %esi
	movl	$34, %edx
	xorl	%edi, %edi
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
	subq	$136, %rsp
	.cfi_def_cfa_offset 192
	movq	%fs:40, %rax
	movq	%rax, 120(%rsp)
	xorl	%eax, %eax
	call	sys6.constprop.0
	leaq	96(%rsp), %r9
	movb	$10, 119(%rsp)
	movl	$22, %ecx
	movq	%r9, 8(%rsp)
	movq	%rax, %rsi
	movq	%rax, %rbp
	movabsq	$-3689348814741910323, %r8
	andl	$4095, %esi
.L5:
	movq	%rsi, %rax
	mulq	%r8
	movq	%rsi, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r9,%rcx)
	movq	%rsi, %rax
	movq	%rdx, %rsi
	movq	%rcx, %rdx
	subq	$1, %rcx
	cmpq	$9, %rax
	ja	.L5
	movq	8(%rsp), %rbx
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	movq	%rax, %rdi
	addq	%rbx, %rsi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xorl	%ecx, %ecx
	movq	%rbp, %r9
	leaq	12288(%rbp), %rbx
	movq	%rbp, %rax
.L6:
	movl	%ecx, %edx
	addq	$1, %rax
	sall	$5, %edx
	subl	%ecx, %edx
	movzbl	-1(%rax), %ecx
	addl	%edx, %ecx
	cmpq	%rbx, %rax
	jne	.L6
	movb	$10, 119(%rsp)
	movq	8(%rsp), %r10
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r8
.L7:
	movq	%rcx, %rax
	mulq	%r8
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r10,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L7
	movq	8(%rsp), %rdi
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	addq	%rdi, %rsi
	movslq	%ecx, %rdx
	movq	%rax, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movdqa	.LC0(%rip), %xmm15
	movdqa	.LC1(%rip), %xmm5
	movq	%rbp, %rax
	movdqa	.LC2(%rip), %xmm6
	movdqa	.LC3(%rip), %xmm7
	movdqa	.LC4(%rip), %xmm8
	movdqa	%xmm15, %xmm2
	movdqa	.LC5(%rip), %xmm9
	movdqa	.LC9(%rip), %xmm3
	movdqa	.LC10(%rip), %xmm4
	movdqa	.LC6(%rip), %xmm10
	movdqa	.LC7(%rip), %xmm11
	movdqa	.LC8(%rip), %xmm12
.L8:
	movdqa	%xmm2, %xmm13
	addq	$16, %rax
	paddq	%xmm5, %xmm2
	movdqa	%xmm13, %xmm1
	movdqa	%xmm13, %xmm0
	movdqa	%xmm13, %xmm14
	paddq	%xmm6, %xmm1
	paddq	%xmm8, %xmm14
	shufps	$136, %xmm1, %xmm0
	movdqa	%xmm13, %xmm1
	paddq	%xmm7, %xmm1
	shufps	$136, %xmm14, %xmm1
	movdqa	%xmm0, %xmm14
	punpcklwd	%xmm1, %xmm0
	punpckhwd	%xmm1, %xmm14
	movdqa	%xmm0, %xmm1
	punpckhwd	%xmm14, %xmm1
	punpcklwd	%xmm14, %xmm0
	movdqa	%xmm13, %xmm14
	punpcklwd	%xmm1, %xmm0
	movdqa	%xmm13, %xmm1
	paddq	%xmm10, %xmm14
	paddq	%xmm9, %xmm1
	pand	%xmm3, %xmm0
	shufps	$136, %xmm14, %xmm1
	movdqa	%xmm13, %xmm14
	paddq	%xmm12, %xmm13
	paddq	%xmm11, %xmm14
	shufps	$136, %xmm13, %xmm14
	movdqa	%xmm1, %xmm13
	punpcklwd	%xmm14, %xmm1
	punpckhwd	%xmm14, %xmm13
	movdqa	%xmm1, %xmm14
	punpckhwd	%xmm13, %xmm14
	punpcklwd	%xmm13, %xmm1
	punpcklwd	%xmm14, %xmm1
	pand	%xmm3, %xmm1
	packuswb	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	paddb	%xmm0, %xmm1
	paddb	%xmm1, %xmm1
	paddb	%xmm1, %xmm1
	psubb	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	paddb	%xmm4, %xmm0
	movups	%xmm0, -16(%rax)
	cmpq	%rax, %rbx
	jne	.L8
	leaq	4096(%rbp), %r12
	movl	$11, %eax
	movl	$1, %esi
	xorl	%edx, %edx
	movq	%r12, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movb	$10, 119(%rsp)
	movq	8(%rsp), %r10
	movq	%rax, %rcx
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r8
.L9:
	movq	%rcx, %rax
	mulq	%r8
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r10,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L9
	movq	8(%rsp), %r14
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	movq	%r9, 16(%rsp)
	movq	%rax, %rdi
	addq	%r14, %rsi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movl	$4096, %esi
	movl	$50, %edx
	movq	%r12, %rdi
	call	sys6.constprop.0
	movb	$10, 119(%rsp)
	movq	16(%rsp), %r9
	movq	%r14, %r10
	subq	%rbp, %rax
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r8
	movq	%rax, %rcx
.L10:
	movq	%rcx, %rax
	mulq	%r8
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r10,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L10
	movq	8(%rsp), %rdi
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	addq	%rdi, %rsi
	movslq	%ecx, %rdx
	movq	%rax, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xorl	%ecx, %ecx
	movq	%rbp, %rax
.L11:
	movl	%ecx, %edx
	addq	$1, %rax
	sall	$5, %edx
	subl	%ecx, %edx
	movzbl	-1(%rax), %ecx
	addl	%edx, %ecx
	cmpq	%rax, %rbx
	jne	.L11
	movb	$10, 119(%rsp)
	movq	8(%rsp), %r10
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r8
.L12:
	movq	%rcx, %rax
	mulq	%r8
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r10,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L12
	movq	8(%rsp), %r14
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	movq	%r9, 16(%rsp)
	movq	%rax, %rdi
	addq	%r14, %rsi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movl	$4096, %esi
	movl	$1048610, %edx
	movq	%r12, %rdi
	call	sys6.constprop.0
	movb	$10, 119(%rsp)
	movq	16(%rsp), %r9
	movq	%r14, %r10
	negq	%rax
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r8
	movq	%rax, %rcx
.L13:
	movq	%rcx, %rax
	mulq	%r8
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r10,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L13
	movq	8(%rsp), %r14
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	movq	%r9, 16(%rsp)
	movq	%rax, %rdi
	addq	%r14, %rsi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	1(%rbp), %r12
	movl	$4096, %esi
	movl	$50, %edx
	movq	%r12, %rdi
	call	sys6.constprop.0
	movb	$10, 119(%rsp)
	movq	16(%rsp), %r9
	movq	%r14, %r10
	negq	%rax
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r8
	movq	%rax, %rcx
.L14:
	movq	%rcx, %rax
	mulq	%r8
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r10,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L14
	movq	8(%rsp), %r14
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	movq	%r9, 16(%rsp)
	movq	%rax, %rdi
	addq	%r14, %rsi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xorl	%esi, %esi
	movl	$34, %edx
	xorl	%edi, %edi
	call	sys6.constprop.0
	movb	$10, 119(%rsp)
	movq	16(%rsp), %r9
	movq	%r14, %r10
	negq	%rax
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r8
	movq	%rax, %rcx
.L15:
	movq	%rcx, %rax
	mulq	%r8
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r10,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L15
	movq	8(%rsp), %r14
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	movq	%r9, 16(%rsp)
	movq	%rax, %rdi
	addq	%r14, %rsi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movl	$4096, %esi
	movl	$32, %edx
	xorl	%edi, %edi
	call	sys6.constprop.0
	movb	$10, 119(%rsp)
	movq	16(%rsp), %r9
	movq	%r14, %r10
	negq	%rax
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r8
	movq	%rax, %rcx
.L16:
	movq	%rcx, %rax
	mulq	%r8
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r10,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L16
	movq	8(%rsp), %r14
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	movq	%r9, 16(%rsp)
	movq	%rax, %rdi
	addq	%r14, %rsi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movl	$4096, %esi
	movl	$2, %edx
	xorl	%edi, %edi
	call	sys6.constprop.0
	movb	$10, 119(%rsp)
	movq	16(%rsp), %r9
	movq	%r14, %r10
	negq	%rax
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r8
	movq	%rax, %rcx
.L17:
	movq	%rcx, %rax
	mulq	%r8
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r10,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L17
	movq	8(%rsp), %r10
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	movq	%rax, %rdi
	addq	%r10, %rsi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movl	$11, %eax
	movl	$4096, %esi
	xorl	%edx, %edx
	movq	%r12, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movb	$10, 119(%rsp)
	negq	%rax
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r8
	movq	%rax, %rcx
.L18:
	movq	%rcx, %rax
	mulq	%r8
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r10,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L18
	movq	8(%rsp), %r10
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	movq	%rax, %rdi
	addq	%r10, %rsi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xorl	%edx, %edx
	movl	$11, %eax
	movq	%rbp, %rdi
	movq	%rdx, %rsi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movb	$10, 119(%rsp)
	negq	%rax
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r8
	movq	%rax, %rcx
.L19:
	movq	%rcx, %rax
	mulq	%r8
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r10,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L19
	movq	8(%rsp), %r10
	movl	$24, %eax
	movl	$1, %r8d
	movslq	%edx, %rsi
	subl	%edx, %eax
	movq	%r8, %rdi
	movslq	%eax, %rdx
	addq	%r10, %rsi
	movq	%r8, %rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movl	$10, %eax
	movl	$4096, %esi
	movq	%rbp, %rdi
	movq	%r8, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movb	$10, 119(%rsp)
	movq	%rax, %rcx
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r8
.L20:
	movq	%rcx, %rax
	mulq	%r8
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r10,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L20
	movq	8(%rsp), %r10
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	movq	%rax, %rdi
	addq	%r10, %rsi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movl	$10, %eax
	movl	$4096, %esi
	movl	$3, %edx
	movq	%rbp, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movb	$10, 119(%rsp)
	movq	%rax, %rcx
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r8
.L21:
	movq	%rcx, %rax
	mulq	%r8
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r10,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L21
	movq	8(%rsp), %r14
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	movq	%rax, %rdi
	addq	%r14, %rsi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xorl	%edx, %edx
	movl	$12, %eax
	movq	%rdx, %rdi
	movq	%rdx, %rsi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movb	$10, 119(%rsp)
	movq	%rax, %rsi
	movq	%rax, %r8
	movl	$22, %ecx
	andl	$4095, %esi
	movq	%r14, %r11
	movabsq	$-3689348814741910323, %r10
.L22:
	movq	%rsi, %rax
	mulq	%r10
	movq	%rsi, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r11,%rcx)
	movq	%rsi, %rax
	movq	%rdx, %rsi
	movq	%rcx, %rdx
	subq	$1, %rcx
	cmpq	$9, %rax
	ja	.L22
	movq	8(%rsp), %rbp
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	movq	%rax, %rdi
	addq	%rbp, %rsi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xorl	%edx, %edx
	leaq	10000(%r8), %r10
	movl	$12, %eax
	movq	%r10, %rdi
	movq	%rdx, %rsi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movb	$10, 119(%rsp)
	subq	%r8, %rax
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r11
	movq	%rax, %rcx
.L23:
	movq	%rcx, %rax
	mulq	%r11
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, 0(%rbp,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L23
	movq	8(%rsp), %rdi
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	addq	%rdi, %rsi
	movslq	%ecx, %rdx
	movq	%rax, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xorl	%ecx, %ecx
	movq	%r8, %rax
.L24:
	movl	%ecx, %edx
	addq	$1, %rax
	sall	$5, %edx
	subl	%ecx, %edx
	movzbl	-1(%rax), %ecx
	addl	%edx, %ecx
	cmpq	%rax, %r10
	jne	.L24
	movb	$10, 119(%rsp)
	movq	8(%rsp), %rbp
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r11
.L25:
	movq	%rcx, %rax
	mulq	%r11
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, 0(%rbp,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L25
	movq	8(%rsp), %rdi
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	addq	%rdi, %rsi
	movslq	%ecx, %rdx
	movq	%rax, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movdqa	.LC11(%rip), %xmm4
	movq	%r8, %rax
	movdqa	%xmm15, %xmm2
.L26:
	movdqa	%xmm2, %xmm13
	addq	$16, %rax
	paddq	%xmm5, %xmm2
	movdqa	%xmm13, %xmm1
	movdqa	%xmm13, %xmm0
	movdqa	%xmm13, %xmm14
	paddq	%xmm6, %xmm1
	paddq	%xmm8, %xmm14
	shufps	$136, %xmm1, %xmm0
	movdqa	%xmm13, %xmm1
	paddq	%xmm7, %xmm1
	shufps	$136, %xmm14, %xmm1
	movdqa	%xmm0, %xmm14
	punpcklwd	%xmm1, %xmm0
	punpckhwd	%xmm1, %xmm14
	movdqa	%xmm0, %xmm1
	punpckhwd	%xmm14, %xmm1
	punpcklwd	%xmm14, %xmm0
	movdqa	%xmm13, %xmm14
	punpcklwd	%xmm1, %xmm0
	movdqa	%xmm13, %xmm1
	paddq	%xmm10, %xmm14
	paddq	%xmm9, %xmm1
	pand	%xmm3, %xmm0
	shufps	$136, %xmm14, %xmm1
	movdqa	%xmm13, %xmm14
	paddq	%xmm12, %xmm13
	paddq	%xmm11, %xmm14
	shufps	$136, %xmm13, %xmm14
	movdqa	%xmm1, %xmm13
	punpcklwd	%xmm14, %xmm1
	punpckhwd	%xmm14, %xmm13
	movdqa	%xmm1, %xmm14
	punpckhwd	%xmm13, %xmm14
	punpcklwd	%xmm13, %xmm1
	punpcklwd	%xmm14, %xmm1
	pand	%xmm3, %xmm1
	packuswb	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	paddb	%xmm0, %xmm1
	paddb	%xmm1, %xmm1
	paddb	%xmm1, %xmm1
	psubb	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	paddb	%xmm4, %xmm0
	movups	%xmm0, -16(%rax)
	cmpq	%rax, %r10
	jne	.L26
	movq	%r8, %rax
	xorl	%ecx, %ecx
.L27:
	movl	%ecx, %edx
	addq	$1, %rax
	sall	$5, %edx
	subl	%ecx, %edx
	movzbl	-1(%rax), %ecx
	addl	%edx, %ecx
	cmpq	%rax, %r10
	jne	.L27
	movb	$10, 119(%rsp)
	movq	8(%rsp), %r11
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r10
.L28:
	movq	%rcx, %rax
	mulq	%r10
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r11,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L28
	movq	8(%rsp), %r14
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	movq	%rax, %rdi
	addq	%r14, %rsi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xorl	%edx, %edx
	leaq	5000(%r8), %rbp
	movl	$12, %eax
	movq	%rbp, %rdi
	movq	%rdx, %rsi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movb	$10, 119(%rsp)
	subq	%r8, %rax
	movl	$22, %esi
	movq	%r14, %r11
	movabsq	$-3689348814741910323, %r10
	movq	%rax, %rcx
.L29:
	movq	%rcx, %rax
	mulq	%r10
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r11,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L29
	movq	8(%rsp), %r14
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	movq	%rax, %rdi
	addq	%r14, %rsi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xorl	%edx, %edx
	leaq	20000(%r8), %r10
	movl	$12, %eax
	movq	%r10, %rdi
	movq	%rdx, %rsi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movb	$10, 119(%rsp)
	subq	%r8, %rax
	movl	$22, %esi
	movq	%r14, %r11
	movabsq	$-3689348814741910323, %rdi
	movq	%rax, %rcx
.L30:
	movq	%rcx, %rax
	mulq	%rdi
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %r12
	addq	%r12, %r12
	subq	%r12, %rax
	addl	$48, %eax
	movb	%al, (%r11,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L30
	movq	8(%rsp), %rdi
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	addq	%rdi, %rsi
	movslq	%ecx, %rdx
	movq	%rax, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xorl	%ecx, %ecx
	movq	%r8, %rax
.L31:
	movl	%ecx, %edx
	addq	$1, %rax
	sall	$5, %edx
	subl	%ecx, %edx
	movzbl	-1(%rax), %ecx
	addl	%edx, %ecx
	cmpq	%rax, %rbp
	jne	.L31
	movb	$10, 119(%rsp)
	movq	8(%rsp), %rbp
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r11
.L32:
	movq	%rcx, %rax
	mulq	%r11
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, 0(%rbp,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L32
	movq	8(%rsp), %rdi
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	addq	%rdi, %rsi
	movslq	%ecx, %rdx
	movq	%rax, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xorl	%ecx, %ecx
	leaq	8192(%r8), %rax
.L33:
	movl	%ecx, %edx
	addq	$1, %rax
	sall	$5, %edx
	subl	%ecx, %edx
	movzbl	-1(%rax), %ecx
	addl	%edx, %ecx
	cmpq	%rax, %r10
	jne	.L33
	movb	$10, 119(%rsp)
	movq	8(%rsp), %r11
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r10
.L34:
	movq	%rcx, %rax
	mulq	%r10
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r11,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L34
	movq	8(%rsp), %r14
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	movq	%rax, %rdi
	addq	%r14, %rsi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xorl	%edx, %edx
	movl	$12, %eax
	movl	$4096, %edi
	movq	%rdx, %rsi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movb	$10, 119(%rsp)
	subq	%r8, %rax
	movl	$22, %esi
	movq	%r14, %r11
	movabsq	$-3689348814741910323, %r10
	movq	%rax, %rcx
.L35:
	movq	%rcx, %rax
	mulq	%r10
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r11,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L35
	movq	8(%rsp), %r10
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	movq	%rax, %rdi
	addq	%r10, %rsi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xorl	%edx, %edx
	movl	$12, %eax
	movq	%r8, %rdi
	movq	%rdx, %rsi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movb	$10, 119(%rsp)
	subq	%r8, %rax
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r8
	movq	%rax, %rcx
.L36:
	movq	%rcx, %rax
	mulq	%r8
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r10,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L36
	movq	8(%rsp), %rdi
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	addq	%rdi, %rsi
	movslq	%ecx, %rdx
	movq	%rax, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rbx, 16(%rsp)
	pxor	%xmm0, %xmm0
	xorl	%ebp, %ebp
	xorl	%r12d, %r12d
	movq	%r9, 24(%rsp)
	xorl	%ecx, %ecx
	xorl	%r15d, %r15d
	xorl	%r13d, %r13d
	movaps	%xmm0, 32(%rsp)
	xorl	%edx, %edx
	leaq	unused(%rip), %r14
	movaps	%xmm0, 48(%rsp)
	movaps	%xmm0, 64(%rsp)
	movaps	%xmm0, 80(%rsp)
	.p2align 4,,10
	.p2align 3
.L48:
	movl	%ebp, %eax
	movl	%ebp, %r9d
	movl	%r12d, %ebx
	imulq	$274877907, %rax, %rax
	andl	$7, %ebx
	shrq	$37, %rax
	imull	$500, %eax, %eax
	subl	%eax, %r9d
	movq	unused(%rip), %rax
	addl	$40, %r9d
	movslq	%r9d, %r9
	testq	%rcx, %rcx
	je	.L37
	leaq	-16(%rcx), %r8
	movq	%rax, -16(%rcx)
	leaq	15(%r9), %r10
	movq	%r8, unused(%rip)
	andq	$-16, %r10
.L38:
	movq	%r14, %rax
	jmp	.L42
	.p2align 4,,10
	.p2align 3
.L40:
	movq	%r8, %rax
	movq	(%r8), %r8
	testq	%r8, %r8
	je	.L39
.L42:
	cmpq	%r10, 8(%r8)
	jl	.L40
	movq	(%r8), %rcx
	addq	$16, %r8
	movl	%r13d, %esi
	movq	%rcx, (%rax)
	movq	%r8, %rax
.L41:
	movd	%esi, %xmm4
	movq	%r9, %rcx
	movq	%rax, 32(%rsp,%rbx,8)
	movdqa	%xmm15, %xmm2
	punpcklbw	%xmm4, %xmm4
	andq	$-16, %rcx
	movq	%r8, %rax
	punpcklwd	%xmm4, %xmm4
	leaq	(%rcx,%r8), %rdi
	pshufd	$0, %xmm4, %xmm4
	.p2align 4,,10
	.p2align 3
.L44:
	movdqa	%xmm2, %xmm13
	addq	$16, %rax
	paddq	%xmm5, %xmm2
	movdqa	%xmm13, %xmm1
	movdqa	%xmm13, %xmm0
	movdqa	%xmm13, %xmm14
	paddq	%xmm6, %xmm1
	paddq	%xmm8, %xmm14
	shufps	$136, %xmm1, %xmm0
	movdqa	%xmm13, %xmm1
	paddq	%xmm7, %xmm1
	shufps	$136, %xmm14, %xmm1
	movdqa	%xmm0, %xmm14
	punpcklwd	%xmm1, %xmm0
	punpckhwd	%xmm1, %xmm14
	movdqa	%xmm0, %xmm1
	punpckhwd	%xmm14, %xmm1
	punpcklwd	%xmm14, %xmm0
	movdqa	%xmm13, %xmm14
	punpcklwd	%xmm1, %xmm0
	movdqa	%xmm13, %xmm1
	paddq	%xmm10, %xmm14
	paddq	%xmm9, %xmm1
	pand	%xmm3, %xmm0
	shufps	$136, %xmm14, %xmm1
	movdqa	%xmm13, %xmm14
	paddq	%xmm12, %xmm13
	paddq	%xmm11, %xmm14
	shufps	$136, %xmm13, %xmm14
	movdqa	%xmm1, %xmm13
	punpcklwd	%xmm14, %xmm1
	punpckhwd	%xmm14, %xmm13
	movdqa	%xmm1, %xmm14
	punpckhwd	%xmm13, %xmm14
	punpcklwd	%xmm13, %xmm1
	punpcklwd	%xmm14, %xmm1
	pand	%xmm3, %xmm1
	packuswb	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	paddb	%xmm0, %xmm1
	paddb	%xmm1, %xmm1
	paddb	%xmm1, %xmm1
	psubb	%xmm0, %xmm1
	paddb	%xmm4, %xmm1
	movups	%xmm1, -16(%rax)
	cmpq	%rax, %rdi
	jne	.L44
	cmpq	%r9, %rcx
	je	.L45
	leal	(%rsi,%rcx,8), %eax
	leaq	1(%rcx), %rdi
	subl	%ecx, %eax
	movb	%al, (%r8,%rcx)
	cmpq	%rdi, %r9
	jle	.L45
	leal	(%rsi,%rdi,8), %eax
	subl	%edi, %eax
	movb	%al, 1(%r8,%rcx)
	leaq	2(%rcx), %rax
	cmpq	%rax, %r9
	jle	.L45
	leal	(%rsi,%rax,8), %edi
	subl	%eax, %edi
	leaq	3(%rcx), %rax
	movb	%dil, 2(%r8,%rcx)
	cmpq	%rax, %r9
	jle	.L45
	leal	(%rsi,%rax,8), %edi
	subl	%eax, %edi
	leaq	4(%rcx), %rax
	movb	%dil, 3(%r8,%rcx)
	cmpq	%rax, %r9
	jle	.L45
	leal	(%rsi,%rax,8), %edi
	subl	%eax, %edi
	leaq	5(%rcx), %rax
	movb	%dil, 4(%r8,%rcx)
	cmpq	%rax, %r9
	jle	.L45
	leal	(%rsi,%rax,8), %edi
	subl	%eax, %edi
	leaq	6(%rcx), %rax
	movb	%dil, 5(%r8,%rcx)
	cmpq	%rax, %r9
	jle	.L45
	leal	(%rsi,%rax,8), %edi
	subl	%eax, %edi
	leaq	7(%rcx), %rax
	movb	%dil, 6(%r8,%rcx)
	cmpq	%rax, %r9
	jle	.L45
	leal	(%rsi,%rax,8), %edi
	subl	%eax, %edi
	leaq	8(%rcx), %rax
	movb	%dil, 7(%r8,%rcx)
	cmpq	%rax, %r9
	jle	.L45
	leal	(%rsi,%rax,8), %edi
	subl	%eax, %edi
	leaq	9(%rcx), %rax
	movb	%dil, 8(%r8,%rcx)
	cmpq	%rax, %r9
	jle	.L45
	leal	(%rsi,%rax,8), %edi
	subl	%eax, %edi
	leaq	10(%rcx), %rax
	movb	%dil, 9(%r8,%rcx)
	cmpq	%rax, %r9
	jle	.L45
	leal	(%rsi,%rax,8), %edi
	subl	%eax, %edi
	leaq	11(%rcx), %rax
	movb	%dil, 10(%r8,%rcx)
	cmpq	%rax, %r9
	jle	.L45
	leal	(%rsi,%rax,8), %edi
	subl	%eax, %edi
	leaq	12(%rcx), %rax
	movb	%dil, 11(%r8,%rcx)
	cmpq	%rax, %r9
	jle	.L45
	leal	(%rsi,%rax,8), %edi
	subl	%eax, %edi
	leaq	13(%rcx), %rax
	movb	%dil, 12(%r8,%rcx)
	cmpq	%rax, %r9
	jle	.L45
	leal	(%rsi,%rax,8), %edi
	subl	%eax, %edi
	leaq	14(%rcx), %rax
	movb	%dil, 13(%r8,%rcx)
	cmpq	%rax, %r9
	jle	.L45
	leal	(%rsi,%rax,8), %esi
	subl	%eax, %esi
	movb	%sil, 14(%r8,%rcx)
	.p2align 4,,10
	.p2align 3
.L45:
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L46:
	movl	%eax, %esi
	sall	$5, %esi
	subl	%eax, %esi
	movzbl	(%r8,%rcx), %eax
	addq	$1, %rcx
	addl	%esi, %eax
	cmpq	%rcx, %r9
	jg	.L46
	addl	$1, %r13d
	addl	%eax, %r15d
	addl	$5, %r12d
	addl	$37, %ebp
	cmpl	$400, %r13d
	je	.L47
	movl	%r12d, %eax
	andl	$7, %eax
	movq	32(%rsp,%rax,8), %rcx
	jmp	.L48
	.p2align 4,,10
	.p2align 3
.L39:
	movl	$12, %eax
	movq	%rdx, %rdi
	movq	%rdx, %rsi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %r8
	leaq	16(%r10,%rax), %rdi
	movl	$12, %eax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	cmpq	%rax, %rdi
	jne	.L43
	movq	%r10, 8(%r8)
	addq	$16, %r8
	movl	%r13d, %esi
	movq	%r8, %rax
	jmp	.L41
	.p2align 4,,10
	.p2align 3
.L37:
	leaq	15(%r9), %r10
	andq	$-16, %r10
	testq	%rax, %rax
	je	.L39
	movq	%rax, %r8
	jmp	.L38
	.p2align 4,,10
	.p2align 3
.L43:
	movl	%r13d, %esi
	xorl	%eax, %eax
	xorl	%r8d, %r8d
	jmp	.L41
.L47:
	movb	$10, 119(%rsp)
	movq	16(%rsp), %rbx
	movl	$22, %ecx
	movabsq	$-3689348814741910323, %rdi
	movq	24(%rsp), %r9
	movq	8(%rsp), %r8
.L49:
	movq	%r15, %rax
	mulq	%rdi
	movq	%r15, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rcx)
	movq	%r15, %rax
	movq	%rdx, %r15
	movq	%rcx, %rdx
	subq	$1, %rcx
	cmpq	$9, %rax
	ja	.L49
	movq	8(%rsp), %r10
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	movq	%rax, %rdi
	addq	%r10, %rsi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%r9, 24(%rsp)
	xorl	%r14d, %r14d
	xorl	%ebp, %ebp
	movl	$11, %r13d
	movq	%rbx, 16(%rsp)
	movl	$1, %r12d
	movl	%r14d, %ebx
	movabsq	$-3689348814741910323, %r15
	movq	%r10, %r14
	.p2align 4,,10
	.p2align 3
.L55:
	movl	$33, %edx
	xorl	%edi, %edi
	movl	$100000, %esi
	call	sys6.constprop.0
	movq	%rax, %rdi
	movq	%rax, %rcx
	leaq	100(%rax), %r9
	movq	%rax, %rdx
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L50:
	movl	%eax, %esi
	addq	$1, %rdx
	sall	$5, %esi
	subl	%eax, %esi
	movzbl	-1(%rdx), %eax
	addl	%esi, %eax
	cmpq	%rdx, %r9
	jne	.L50
	leaq	99000(%rdi), %r10
	leaq	100000(%rdi), %r11
	xorl	%edx, %edx
	movq	%r10, %rsi
	.p2align 4,,10
	.p2align 3
.L51:
	movl	%edx, %r8d
	addq	$1, %rsi
	sall	$5, %r8d
	subl	%edx, %r8d
	movzbl	-1(%rsi), %edx
	addl	%r8d, %edx
	cmpq	%rsi, %r11
	jne	.L51
	movd	%ebx, %xmm0
	movdqa	.LC13(%rip), %xmm1
	addl	%ebp, %eax
	punpcklbw	%xmm0, %xmm0
	addl	%edx, %eax
	movzbl	%bl, %edx
	punpcklwd	%xmm0, %xmm0
	movb	%dl, %dh
	pshufd	$0, %xmm0, %xmm0
	movd	%edx, %xmm4
	movzbl	%bl, %edx
	paddb	%xmm0, %xmm1
	pshuflw	$0, %xmm4, %xmm13
	movb	%dl, %dh
	movq	.LC12(%rip), %xmm4
	movups	%xmm1, (%rdi)
	movdqa	.LC14(%rip), %xmm1
	movd	%edx, %xmm2
	leaq	99992(%rdi), %rdx
	paddb	%xmm4, %xmm13
	movdqa	%xmm0, %xmm4
	paddb	%xmm0, %xmm1
	movups	%xmm1, 16(%rdi)
	movdqa	.LC15(%rip), %xmm1
	movq	%xmm13, %rsi
	paddb	%xmm0, %xmm1
	movups	%xmm1, 32(%rdi)
	movdqa	.LC16(%rip), %xmm1
	paddb	%xmm0, %xmm1
	movups	%xmm1, 48(%rdi)
	movdqa	.LC17(%rip), %xmm1
	paddb	%xmm0, %xmm1
	paddb	.LC18(%rip), %xmm0
	movups	%xmm1, 64(%rdi)
	movups	%xmm0, 80(%rdi)
	pshuflw	$0, %xmm2, %xmm0
	movd	.LC19(%rip), %xmm2
	paddb	%xmm2, %xmm0
	movdqa	%xmm15, %xmm2
	movd	%xmm0, 96(%rdi)
	.p2align 4,,10
	.p2align 3
.L52:
	movdqa	%xmm2, %xmm14
	addq	$16, %r10
	paddq	%xmm5, %xmm2
	movdqa	%xmm14, %xmm1
	movdqa	%xmm14, %xmm0
	movdqa	%xmm14, %xmm13
	paddq	%xmm6, %xmm1
	paddq	%xmm8, %xmm13
	shufps	$136, %xmm1, %xmm0
	movdqa	%xmm14, %xmm1
	paddq	%xmm7, %xmm1
	shufps	$136, %xmm13, %xmm1
	movdqa	%xmm0, %xmm13
	punpcklwd	%xmm1, %xmm0
	punpckhwd	%xmm1, %xmm13
	movdqa	%xmm0, %xmm1
	punpckhwd	%xmm13, %xmm1
	punpcklwd	%xmm13, %xmm0
	movdqa	%xmm14, %xmm13
	punpcklwd	%xmm1, %xmm0
	movdqa	%xmm14, %xmm1
	paddq	%xmm10, %xmm13
	paddq	%xmm9, %xmm1
	pand	%xmm3, %xmm0
	shufps	$136, %xmm13, %xmm1
	movdqa	%xmm14, %xmm13
	paddq	%xmm12, %xmm14
	paddq	%xmm11, %xmm13
	shufps	$136, %xmm14, %xmm13
	movdqa	%xmm1, %xmm14
	punpcklwd	%xmm13, %xmm1
	punpckhwd	%xmm13, %xmm14
	movdqa	%xmm1, %xmm13
	punpckhwd	%xmm14, %xmm13
	punpcklwd	%xmm14, %xmm1
	punpcklwd	%xmm13, %xmm1
	pand	%xmm3, %xmm1
	packuswb	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	paddb	%xmm0, %xmm1
	paddb	%xmm1, %xmm1
	paddb	%xmm1, %xmm1
	psubb	%xmm0, %xmm1
	paddb	%xmm4, %xmm1
	movups	%xmm1, -16(%r10)
	cmpq	%r10, %rdx
	jne	.L52
	movq	%rsi, 99992(%rdi)
	xorl	%ebp, %ebp
	.p2align 4,,10
	.p2align 3
.L53:
	movl	%ebp, %edx
	addq	$1, %rcx
	sall	$5, %edx
	subl	%ebp, %edx
	movzbl	-1(%rcx), %ebp
	addl	%edx, %ebp
	cmpq	%rcx, %r11
	jne	.L53
	addl	%eax, %ebp
	movl	$100000, %esi
	xorl	%edx, %edx
	movq	%r13, %rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movb	$10, 119(%rsp)
	movq	%rax, %rcx
	movl	$22, %esi
	.p2align 4,,10
	.p2align 3
.L54:
	movq	%rcx, %rax
	mulq	%r15
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	movq	%rsi, %rdi
	addl	$48, %eax
	movb	%al, (%r14,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L54
	movl	$24, %edx
	movslq	%edi, %rsi
	movq	%r12, %rax
	subl	%edi, %edx
	addq	%r14, %rsi
	movq	%r12, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	addl	$1, %ebx
	cmpl	$40, %ebx
	jne	.L55
	movb	$10, 119(%rsp)
	movq	16(%rsp), %rbx
	movl	%ebp, %ebp
	movl	$22, %ecx
	movq	24(%rsp), %r9
	movq	8(%rsp), %r8
	movabsq	$-3689348814741910323, %rdi
.L56:
	movq	%rbp, %rax
	mulq	%rdi
	movq	%rbp, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rcx)
	movq	%rbp, %rax
	movq	%rdx, %rbp
	movq	%rcx, %rdx
	subq	$1, %rcx
	cmpq	$9, %rax
	ja	.L56
	movq	8(%rsp), %rdi
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	movq	%r9, 16(%rsp)
	addq	%rdi, %rsi
	movslq	%ecx, %rdx
	movq	%rax, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movl	$34, %edx
	xorl	%edi, %edi
	movl	$8192, %esi
	call	sys6.constprop.0
	movdqa	.LC20(%rip), %xmm2
	movq	16(%rsp), %r9
	movq	%rax, %rdi
	leaq	8192(%rax), %rcx
	movq	%rax, %rdx
.L57:
	movdqa	%xmm15, %xmm1
	addq	$16, %rdx
	paddq	%xmm5, %xmm15
	movdqa	%xmm1, %xmm4
	movdqa	%xmm1, %xmm0
	movdqa	%xmm1, %xmm13
	paddq	%xmm6, %xmm4
	paddq	%xmm8, %xmm13
	shufps	$136, %xmm4, %xmm0
	movdqa	%xmm1, %xmm4
	paddq	%xmm7, %xmm4
	shufps	$136, %xmm13, %xmm4
	movdqa	%xmm0, %xmm13
	punpcklwd	%xmm4, %xmm0
	punpckhwd	%xmm4, %xmm13
	movdqa	%xmm0, %xmm4
	punpckhwd	%xmm13, %xmm4
	punpcklwd	%xmm13, %xmm0
	movdqa	%xmm1, %xmm13
	punpcklwd	%xmm4, %xmm0
	movdqa	%xmm1, %xmm4
	paddq	%xmm10, %xmm13
	paddq	%xmm9, %xmm4
	pand	%xmm3, %xmm0
	shufps	$136, %xmm13, %xmm4
	movdqa	%xmm1, %xmm13
	paddq	%xmm12, %xmm1
	movdqa	%xmm4, %xmm14
	paddq	%xmm11, %xmm13
	shufps	$136, %xmm1, %xmm13
	movdqa	%xmm4, %xmm1
	punpckhwd	%xmm13, %xmm14
	punpcklwd	%xmm13, %xmm1
	movdqa	%xmm1, %xmm4
	punpcklwd	%xmm14, %xmm1
	punpckhwd	%xmm14, %xmm4
	punpcklwd	%xmm4, %xmm1
	pand	%xmm3, %xmm1
	packuswb	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	paddb	%xmm0, %xmm1
	paddb	%xmm1, %xmm1
	paddb	%xmm1, %xmm1
	psubb	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	paddb	%xmm2, %xmm0
	movups	%xmm0, -16(%rdx)
	cmpq	%rcx, %rdx
	jne	.L57
	xorl	%r13d, %r13d
.L58:
	movl	%r13d, %edx
	addq	$1, %rax
	sall	$5, %edx
	subl	%r13d, %edx
	movzbl	-1(%rax), %r13d
	addl	%edx, %r13d
	cmpq	%rcx, %rax
	jne	.L58
	movl	$81920, %edx
	movl	$1, %ecx
	movl	$8192, %esi
	movq	%r9, 16(%rsp)
	call	sys6.constprop.1
	movq	16(%rsp), %r9
	movq	%rax, %r12
	movq	%rax, %rbp
	leaq	8192(%rax), %r8
	movq	%rax, %rdx
	xorl	%eax, %eax
.L59:
	movl	%eax, %ecx
	addq	$1, %rdx
	sall	$5, %ecx
	subl	%eax, %ecx
	movzbl	-1(%rdx), %eax
	addl	%ecx, %eax
	cmpq	%rdx, %r8
	jne	.L59
	cmpl	%r13d, %eax
	movb	$10, 119(%rsp)
	leaq	118(%rsp), %rsi
	movl	$2, %edx
	sete	%al
	addl	$48, %eax
	movb	%al, 118(%rsp)
	movl	$1, %eax
	movq	%rax, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xorl	%ecx, %ecx
	leaq	81920(%r12), %rdx
.L60:
	movl	%ecx, %eax
	addq	$1, %r8
	sall	$5, %eax
	subl	%ecx, %eax
	movzbl	-1(%r8), %ecx
	addl	%eax, %ecx
	cmpq	%r8, %rdx
	jne	.L60
	movb	$10, 119(%rsp)
	movq	8(%rsp), %r10
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r8
.L61:
	movq	%rcx, %rax
	mulq	%r8
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r10,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L61
	movq	8(%rsp), %r14
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	movq	%r9, 16(%rsp)
	movq	%rax, %rdi
	addq	%r14, %rsi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xorl	%ecx, %ecx
	movl	$81920, %esi
	movl	$4096, %edx
	movq	%r12, %rdi
	call	sys6.constprop.1
	movb	$10, 119(%rsp)
	movq	16(%rsp), %r9
	movq	%r14, %r10
	subq	%r12, %rax
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r8
	movq	%rax, %rcx
.L62:
	movq	%rcx, %rax
	mulq	%r8
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r10,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L62
	movq	8(%rsp), %rdi
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	addq	%rdi, %rsi
	movslq	%ecx, %rdx
	movq	%rax, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xorl	%ecx, %ecx
	addq	$4096, %r12
.L63:
	movl	%ecx, %eax
	addq	$1, %rbp
	sall	$5, %eax
	subl	%ecx, %eax
	movzbl	-1(%rbp), %ecx
	addl	%eax, %ecx
	cmpq	%rbp, %r12
	jne	.L63
	movb	$10, 119(%rsp)
	movq	8(%rsp), %r10
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r8
.L64:
	movq	%rcx, %rax
	mulq	%r8
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r10,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L64
	movq	8(%rsp), %rdi
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	addq	%rdi, %rsi
	movslq	%ecx, %rdx
	movq	%rax, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xorl	%ecx, %ecx
.L65:
	movl	%ecx, %eax
	addq	$1, %r9
	sall	$5, %eax
	subl	%ecx, %eax
	movzbl	-1(%r9), %ecx
	addl	%eax, %ecx
	cmpq	%r9, %rbx
	jne	.L65
	movb	$10, 119(%rsp)
	movq	8(%rsp), %r9
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r8
.L66:
	movq	%rcx, %rax
	mulq	%r8
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r9,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L66
	movq	8(%rsp), %rsi
	movslq	%edx, %rcx
	movl	$1, %eax
	movq	%rax, %rdi
	addq	%rcx, %rsi
	movl	$24, %ecx
	subl	%edx, %ecx
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	120(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L125
	addq	$136, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	xorl	%eax, %eax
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
.L125:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE11:
	.size	main, .-main
	.local	unused
	.comm	unused,8,8
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.quad	0
	.quad	1
	.align 16
.LC1:
	.quad	16
	.quad	16
	.align 16
.LC2:
	.quad	2
	.quad	2
	.align 16
.LC3:
	.quad	4
	.quad	4
	.align 16
.LC4:
	.quad	6
	.quad	6
	.align 16
.LC5:
	.quad	8
	.quad	8
	.align 16
.LC6:
	.quad	10
	.quad	10
	.align 16
.LC7:
	.quad	12
	.quad	12
	.align 16
.LC8:
	.quad	14
	.quad	14
	.align 16
.LC9:
	.value	255
	.value	255
	.value	255
	.value	255
	.value	255
	.value	255
	.value	255
	.value	255
	.align 16
.LC10:
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.align 16
.LC11:
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC12:
	.byte	32
	.byte	39
	.byte	46
	.byte	53
	.byte	60
	.byte	67
	.byte	74
	.byte	81
	.section	.rodata.cst16
	.align 16
.LC13:
	.byte	0
	.byte	7
	.byte	14
	.byte	21
	.byte	28
	.byte	35
	.byte	42
	.byte	49
	.byte	56
	.byte	63
	.byte	70
	.byte	77
	.byte	84
	.byte	91
	.byte	98
	.byte	105
	.align 16
.LC14:
	.byte	112
	.byte	119
	.byte	126
	.byte	-123
	.byte	-116
	.byte	-109
	.byte	-102
	.byte	-95
	.byte	-88
	.byte	-81
	.byte	-74
	.byte	-67
	.byte	-60
	.byte	-53
	.byte	-46
	.byte	-39
	.align 16
.LC15:
	.byte	-32
	.byte	-25
	.byte	-18
	.byte	-11
	.byte	-4
	.byte	3
	.byte	10
	.byte	17
	.byte	24
	.byte	31
	.byte	38
	.byte	45
	.byte	52
	.byte	59
	.byte	66
	.byte	73
	.align 16
.LC16:
	.byte	80
	.byte	87
	.byte	94
	.byte	101
	.byte	108
	.byte	115
	.byte	122
	.byte	-127
	.byte	-120
	.byte	-113
	.byte	-106
	.byte	-99
	.byte	-92
	.byte	-85
	.byte	-78
	.byte	-71
	.align 16
.LC17:
	.byte	-64
	.byte	-57
	.byte	-50
	.byte	-43
	.byte	-36
	.byte	-29
	.byte	-22
	.byte	-15
	.byte	-8
	.byte	-1
	.byte	6
	.byte	13
	.byte	20
	.byte	27
	.byte	34
	.byte	41
	.align 16
.LC18:
	.byte	48
	.byte	55
	.byte	62
	.byte	69
	.byte	76
	.byte	83
	.byte	90
	.byte	97
	.byte	104
	.byte	111
	.byte	118
	.byte	125
	.byte	-124
	.byte	-117
	.byte	-110
	.byte	-103
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC19:
	.byte	-96
	.byte	-89
	.byte	-82
	.byte	-75
	.section	.rodata.cst16
	.align 16
.LC20:
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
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
