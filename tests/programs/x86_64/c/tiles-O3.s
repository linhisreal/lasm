	.file	"tiles.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%d %d %d\n"
.LC1:
	.string	"ssd"
.LC2:
	.string	"%s %08x %08x %08x\n"
.LC3:
	.string	"sud"
.LC4:
	.string	"usd"
.LC5:
	.string	"uud"
.LC6:
	.string	"zero"
.LC7:
	.string	"bf16"
.LC8:
	.string	"again"
.LC9:
	.string	"back"
.LC10:
	.string	"%x %x\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB6486:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movl	$18, %edx
	movl	$4131, %esi
	movl	$158, %edi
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
	subq	$200, %rsp
	.cfi_def_cfa_offset 256
	movq	%fs:40, %rax
	movq	%rax, 184(%rsp)
	xorl	%eax, %eax
	call	syscall@PLT
	movq	%rax, %rdx
	movl	$1, %eax
	testq	%rdx, %rdx
	jne	.L1
	leaq	sizes.1(%rip), %rax
	leaq	c(%rip), %r10
	movq	%rax, 8(%rsp)
	leaq	48(%rsp), %rax
	leaq	a(%rip), %r13
	movq	%r10, %rbp
	movq	%rax, 32(%rsp)
	leaq	112(%rsp), %rax
	leaq	b(%rip), %r12
	movq	%rax, 24(%rsp)
.L38:
	movq	8(%rsp), %rax
	pxor	%xmm0, %xmm0
	movq	32(%rsp), %rdi
	movq	%r10, (%rsp)
	movups	%xmm0, 81(%rsp)
	movzbl	(%rax), %ebx
	movzbl	1(%rax), %edx
	movups	%xmm0, 96(%rsp)
	movzbl	2(%rax), %ecx
	movups	%xmm0, 65(%rsp)
	movzbl	%bl, %eax
	movups	%xmm0, 49(%rsp)
	movl	%edx, %r14d
	movb	%bl, %ah
	movb	$1, 48(%rsp)
	movw	%ax, 96(%rsp)
	movzbl	%cl, %eax
	sall	$2, %eax
	movw	%dx, 64(%rsp)
	movw	%ax, 66(%rsp)
	movb	%cl, 98(%rsp)
	movw	%dx, 68(%rsp)
	ldtilecfg	(%rdi)
	movq	24(%rsp), %rax
	sttilecfg	(%rax)
	movl	$64, %edx
	movq	%rax, %rsi
	call	memcmp@PLT
	movzbl	%bl, %edx
	movzbl	%r14b, %ecx
	leaq	.LC0(%rip), %rsi
	movl	%eax, %r8d
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	seed(%rip), %eax
	movq	(%rsp), %r10
	xorl	%edx, %edx
	.p2align 4,,10
	.p2align 3
.L3:
	imull	$1664525, %eax, %eax
	addl	$1013904223, %eax
	movl	%eax, %ecx
	imull	$1664525, %eax, %eax
	shrl	$8, %ecx
	imull	$77773, %ecx, %ecx
	addl	$1013904223, %eax
	movl	%ecx, 0(%r13,%rdx)
	movl	%eax, %ecx
	imull	$1664525, %eax, %eax
	shrl	$8, %ecx
	imull	$77773, %ecx, %ecx
	addl	$1013904223, %eax
	movl	%ecx, (%r12,%rdx)
	movl	%eax, %ecx
	shrl	$8, %ecx
	movl	%ecx, (%r10,%rdx)
	addq	$4, %rdx
	cmpq	$1024, %rdx
	jne	.L3
	movl	%eax, seed(%rip)
	movl	$64, %edx
#APP
# 74 "tiles.c" 1
	tileloadd	(%r13,%rdx,1), %tmm1
# 0 "" 2
# 75 "tiles.c" 1
	tileloaddt1	(%r12,%rdx,1), %tmm2
# 0 "" 2
# 76 "tiles.c" 1
	tileloadd	(%r10,%rdx,1), %tmm0
# 0 "" 2
# 77 "tiles.c" 1
	tdpbssd	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	movabsq	$6148914691236517205, %rax
	movq	%r10, %rdi
	movl	$128, %ecx
	rep stosq
	movq	%rdi, %rbx
#APP
# 50 "tiles.c" 1
	tilestored	%tmm0, (%r10,%rdx,1)
# 0 "" 2
#NO_APP
	leaq	c(%rip), %rax
	movl	$-2128831035, %r9d
	movq	%rax, 40(%rsp)
	.p2align 4,,10
	.p2align 3
.L4:
	xorl	(%rax), %r9d
	addq	$4, %rax
	imull	$16777619, %r9d, %r9d
	cmpq	%rbx, %rax
	jne	.L4
	movl	0(%rbp), %ecx
	movl	68+c(%rip), %r8d
	xorl	%eax, %eax
	leaq	.LC1(%rip), %rdx
	leaq	.LC2(%rip), %rsi
	movl	$2, %edi
	call	__printf_chk@PLT
#APP
# 79 "tiles.c" 1
	tdpbsud	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	movabsq	$6148914691236517205, %rax
	movq	%rbp, %rdi
	movl	$128, %ecx
	rep stosq
	movl	$64, %eax
#APP
# 50 "tiles.c" 1
	tilestored	%tmm0, (%rbp,%rax,1)
# 0 "" 2
#NO_APP
	leaq	c(%rip), %rax
	movl	$-2128831035, %r9d
	.p2align 4,,10
	.p2align 3
.L5:
	xorl	(%rax), %r9d
	addq	$4, %rax
	imull	$16777619, %r9d, %r9d
	cmpq	%rbx, %rax
	jne	.L5
	movl	0(%rbp), %ecx
	movl	68+c(%rip), %r8d
	xorl	%eax, %eax
	leaq	.LC3(%rip), %rdx
	leaq	.LC2(%rip), %rsi
	movl	$2, %edi
	call	__printf_chk@PLT
#APP
# 81 "tiles.c" 1
	tdpbusd	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	movabsq	$6148914691236517205, %rax
	movq	%rbp, %rdi
	movl	$128, %ecx
	rep stosq
	movl	$64, %eax
#APP
# 50 "tiles.c" 1
	tilestored	%tmm0, (%rbp,%rax,1)
# 0 "" 2
#NO_APP
	leaq	c(%rip), %rax
	movl	$-2128831035, %r9d
	.p2align 4,,10
	.p2align 3
.L6:
	xorl	(%rax), %r9d
	addq	$4, %rax
	imull	$16777619, %r9d, %r9d
	cmpq	%rbx, %rax
	jne	.L6
	movl	0(%rbp), %ecx
	movl	68+c(%rip), %r8d
	xorl	%eax, %eax
	leaq	.LC4(%rip), %rdx
	leaq	.LC2(%rip), %rsi
	movl	$2, %edi
	call	__printf_chk@PLT
#APP
# 83 "tiles.c" 1
	tdpbuud	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	movabsq	$6148914691236517205, %rax
	movq	%rbp, %rdi
	movl	$128, %ecx
	rep stosq
	movl	$64, %eax
#APP
# 50 "tiles.c" 1
	tilestored	%tmm0, (%rbp,%rax,1)
# 0 "" 2
#NO_APP
	leaq	c(%rip), %rax
	movl	$-2128831035, %r9d
	.p2align 4,,10
	.p2align 3
.L7:
	xorl	(%rax), %r9d
	addq	$4, %rax
	imull	$16777619, %r9d, %r9d
	cmpq	%rbx, %rax
	jne	.L7
	movl	0(%rbp), %ecx
	movl	68+c(%rip), %r8d
	xorl	%eax, %eax
	leaq	.LC5(%rip), %rdx
	leaq	.LC2(%rip), %rsi
	movl	$2, %edi
	call	__printf_chk@PLT
#APP
# 85 "tiles.c" 1
	tilezero	%tmm0
# 0 "" 2
# 86 "tiles.c" 1
	tdpbuud	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	movabsq	$6148914691236517205, %rax
	movq	%rbp, %rdi
	movl	$128, %ecx
	rep stosq
	movl	$64, %eax
#APP
# 50 "tiles.c" 1
	tilestored	%tmm0, (%rbp,%rax,1)
# 0 "" 2
#NO_APP
	leaq	c(%rip), %rax
	movq	%rbp, %r10
	movl	$-2128831035, %r9d
	.p2align 4,,10
	.p2align 3
.L8:
	xorl	(%rax), %r9d
	addq	$4, %rax
	imull	$16777619, %r9d, %r9d
	cmpq	%rbx, %rax
	jne	.L8
	movl	0(%rbp), %ecx
	movl	68+c(%rip), %r8d
	xorl	%eax, %eax
	movq	%r10, (%rsp)
	leaq	.LC6(%rip), %rdx
	leaq	.LC2(%rip), %rsi
	movl	$2, %edi
	call	__printf_chk@PLT
	movl	seed(%rip), %eax
	movq	(%rsp), %r10
	xorl	%ecx, %ecx
	.p2align 4,,10
	.p2align 3
.L9:
	imull	$1664525, %eax, %eax
	leal	1013904223(%rax), %edx
	imull	$1664525, %edx, %eax
	sall	$8, %edx
	andl	$-2130771968, %edx
	addl	$1013904223, %eax
	movl	%eax, %esi
	imull	$1664525, %eax, %eax
	shrl	$8, %esi
	andl	$33023, %esi
	orl	%esi, %edx
	addl	$1013904223, %eax
	orl	$1056980736, %edx
	movl	%edx, 0(%r13,%rcx)
	imull	$1664525, %eax, %edx
	sall	$8, %eax
	andl	$-2130771968, %eax
	addl	$1013904223, %edx
	movl	%edx, %esi
	imull	$1664525, %edx, %edx
	shrl	$8, %esi
	andl	$33023, %esi
	orl	%esi, %eax
	addl	$1013904223, %edx
	orl	$1056980736, %eax
	movl	%eax, (%r12,%rcx)
	imull	$1664525, %edx, %eax
	sall	$8, %edx
	andl	$-2130771968, %edx
	orl	$1056964608, %edx
	addl	$1013904223, %eax
	movl	%eax, %esi
	shrl	$8, %esi
	movzwl	%si, %esi
	orl	%esi, %edx
	movl	%edx, 0(%rbp,%rcx)
	addq	$4, %rcx
	cmpq	$1024, %rcx
	jne	.L9
	movl	$0, (%rsp)
	movl	$64, %r15d
	leaq	special.0(%rip), %r14
	movq	%r10, 16(%rsp)
.L10:
	movl	%eax, seed(%rip)
#APP
# 96 "tiles.c" 1
	tileloadd	(%r13,%r15,1), %tmm1
# 0 "" 2
# 97 "tiles.c" 1
	tileloadd	(%r12,%r15,1), %tmm2
# 0 "" 2
# 98 "tiles.c" 1
	tileloadd	(%rbp,%r15,1), %tmm0
# 0 "" 2
# 99 "tiles.c" 1
	tdpbf16ps	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	movabsq	$6148914691236517205, %rax
	movq	%rbp, %rdi
	movl	$128, %ecx
	rep stosq
#APP
# 50 "tiles.c" 1
	tilestored	%tmm0, (%rbp,%r15,1)
# 0 "" 2
#NO_APP
	movl	$-2128831035, %r9d
	movq	%rbp, %rax
	.p2align 4,,10
	.p2align 3
.L11:
	xorl	(%rax), %r9d
	addq	$4, %rax
	imull	$16777619, %r9d, %r9d
	cmpq	%rax, %rbx
	jne	.L11
	movl	0(%rbp), %ecx
	movl	68+c(%rip), %r8d
	xorl	%eax, %eax
	leaq	.LC7(%rip), %rdx
	leaq	.LC2(%rip), %rsi
	movl	$2, %edi
	call	__printf_chk@PLT
#APP
# 101 "tiles.c" 1
	tdpbf16ps	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	movabsq	$6148914691236517205, %rax
	movq	%rbp, %rdi
	movl	$128, %ecx
	rep stosq
#APP
# 50 "tiles.c" 1
	tilestored	%tmm0, (%rbp,%r15,1)
# 0 "" 2
#NO_APP
	movl	$-2128831035, %r9d
	movq	%rbp, %rax
	.p2align 4,,10
	.p2align 3
.L12:
	xorl	(%rax), %r9d
	addq	$4, %rax
	imull	$16777619, %r9d, %r9d
	cmpq	%rax, %rbx
	jne	.L12
	movl	0(%rbp), %ecx
	movl	68+c(%rip), %r8d
	xorl	%eax, %eax
	movl	$2, %edi
	leaq	.LC8(%rip), %rdx
	leaq	.LC2(%rip), %rsi
	call	__printf_chk@PLT
	addl	$1, (%rsp)
	movl	(%rsp), %edi
	cmpl	$4, %edi
	je	.L13
	movl	seed(%rip), %eax
	cmpl	$1, %edi
	je	.L42
	xorl	%ecx, %ecx
	cmpl	$2, %edi
	je	.L15
	movl	$2987803337, %edi
	movl	$2863311531, %esi
	jmp	.L31
	.p2align 4,,10
	.p2align 3
.L16:
	sall	$16, %edx
	andl	$-2130771968, %edx
	orl	$1056964608, %edx
.L30:
	imull	$1664525, %eax, %eax
	addl	$1013904223, %eax
	movl	%eax, %r8d
	shrl	$8, %r8d
	imull	$-373475417, %r8d, %r9d
	cmpl	$186737708, %r9d
	jbe	.L74
	andl	$33023, %r8d
	orl	%edx, %r8d
	orl	$16128, %r8d
.L29:
	imull	$1664525, %eax, %eax
	movl	%r8d, 0(%r13,%rcx)
	addl	$1013904223, %eax
	movl	%eax, %edx
	shrl	$8, %edx
	imull	$-373475417, %edx, %r8d
	cmpl	$186737708, %r8d
	jbe	.L75
	sall	$16, %edx
	andl	$-2130771968, %edx
	orl	$1056964608, %edx
.L28:
	imull	$1664525, %eax, %eax
	addl	$1013904223, %eax
	movl	%eax, %r8d
	shrl	$8, %r8d
	imull	$-373475417, %r8d, %r9d
	cmpl	$186737708, %r9d
	jbe	.L76
	andl	$33023, %r8d
	orl	%edx, %r8d
	orl	$16128, %r8d
.L27:
	imull	$1664525, %eax, %eax
	movl	%r8d, (%r12,%rcx)
	addl	$1013904223, %eax
	movl	%eax, %edx
	imull	$1664525, %eax, %eax
	shrl	$8, %edx
	imull	$-373475417, %edx, %r8d
	addl	$1013904223, %eax
	cmpl	$186737708, %r8d
	ja	.L24
	imulq	%rdi, %rdx
	shrq	$36, %rdx
	movl	%edx, %r8d
	imulq	%rsi, %r8
	shrq	$35, %r8
	leal	(%r8,%r8,2), %r8d
	sall	$2, %r8d
	subl	%r8d, %edx
	movzwl	(%r14,%rdx,2), %edx
	sall	$16, %edx
.L72:
	movl	%eax, %r8d
	shrl	$8, %r8d
	movzwl	%r8w, %r8d
	orl	%r8d, %edx
	movl	%edx, 0(%rbp,%rcx)
	addq	$4, %rcx
	cmpq	$1024, %rcx
	je	.L10
.L31:
	imull	$1664525, %eax, %eax
	addl	$1013904223, %eax
	movl	%eax, %edx
	shrl	$8, %edx
	imull	$-373475417, %edx, %r8d
	cmpl	$186737708, %r8d
	ja	.L16
	imulq	%rdi, %rdx
	shrq	$36, %rdx
	movl	%edx, %r8d
	imulq	%rsi, %r8
	shrq	$35, %r8
	leal	(%r8,%r8,2), %r8d
	sall	$2, %r8d
	subl	%r8d, %edx
	movzwl	(%r14,%rdx,2), %edx
	sall	$16, %edx
	jmp	.L30
	.p2align 4,,10
	.p2align 3
.L77:
	movl	%eax, %esi
	sall	$16, %edx
	shrl	$8, %esi
	orl	$8388608, %edx
	movzwl	%si, %esi
	.p2align 4,,10
	.p2align 3
.L70:
	orl	%esi, %edx
	movl	%edx, 0(%rbp,%rcx)
	addq	$4, %rcx
	cmpq	$1024, %rcx
	je	.L10
.L15:
	imull	$1664525, %eax, %eax
	addl	$1013904223, %eax
	movl	%eax, %edx
	shrl	$8, %edx
	movl	%edx, %esi
	andl	$65536, %esi
	cmpl	$1, %esi
	sbbl	%esi, %esi
	imull	$1664525, %eax, %eax
	andl	$33023, %edx
	andl	$16000, %esi
	subl	$-128, %esi
	addl	$1013904223, %eax
	orl	%esi, %edx
	movl	%eax, %r8d
	movl	%edx, %edi
	shrl	$8, %r8d
	sall	$16, %edi
	movl	%r8d, %edx
	andl	$65536, %r8d
	andl	$33023, %edx
	cmpl	$1, %r8d
	sbbl	%esi, %esi
	imull	$1664525, %eax, %eax
	orl	%edi, %edx
	andl	$16000, %esi
	subl	$-128, %esi
	addl	$1013904223, %eax
	orl	%esi, %edx
	movl	%eax, %r8d
	movl	%edx, 0(%r13,%rcx)
	shrl	$8, %r8d
	movl	%r8d, %edi
	andl	$65536, %r8d
	andl	$33023, %edi
	cmpl	$1, %r8d
	sbbl	%edx, %edx
	imull	$1664525, %eax, %eax
	andl	$16000, %edx
	subl	$-128, %edx
	addl	$1013904223, %eax
	orl	%edx, %edi
	movl	%eax, %esi
	sall	$16, %edi
	shrl	$8, %esi
	movl	%esi, %edx
	andl	$65536, %esi
	andl	$33023, %edx
	cmpl	$1, %esi
	sbbl	%esi, %esi
	imull	$1664525, %eax, %eax
	orl	%edi, %edx
	andl	$16000, %esi
	subl	$-128, %esi
	addl	$1013904223, %eax
	orl	%esi, %edx
	movl	%eax, %r8d
	imull	$1664525, %eax, %eax
	movl	%edx, (%r12,%rcx)
	shrl	$8, %r8d
	movl	%r8d, %edx
	andl	$33023, %edx
	addl	$1013904223, %eax
	andl	$65536, %r8d
	jne	.L77
	movl	%eax, %esi
	sall	$16, %edx
	shrl	$8, %esi
	orl	$1056964608, %edx
	movzwl	%si, %esi
	jmp	.L70
	.p2align 4,,10
	.p2align 3
.L24:
	sall	$16, %edx
	andl	$-2130771968, %edx
	orl	$1056964608, %edx
	jmp	.L72
	.p2align 4,,10
	.p2align 3
.L76:
	imulq	%rdi, %r8
	shrq	$36, %r8
	movl	%r8d, %r9d
	imulq	%rsi, %r9
	shrq	$35, %r9
	leal	(%r9,%r9,2), %r9d
	sall	$2, %r9d
	subl	%r9d, %r8d
	movzwl	(%r14,%r8,2), %r8d
	orl	%edx, %r8d
	jmp	.L27
	.p2align 4,,10
	.p2align 3
.L75:
	imulq	%rdi, %rdx
	shrq	$36, %rdx
	movl	%edx, %r8d
	imulq	%rsi, %r8
	shrq	$35, %r8
	leal	(%r8,%r8,2), %r8d
	sall	$2, %r8d
	subl	%r8d, %edx
	movzwl	(%r14,%rdx,2), %edx
	sall	$16, %edx
	jmp	.L28
	.p2align 4,,10
	.p2align 3
.L74:
	imulq	%rdi, %r8
	shrq	$36, %r8
	movl	%r8d, %r9d
	imulq	%rsi, %r9
	shrq	$35, %r9
	leal	(%r9,%r9,2), %r9d
	sall	$2, %r9d
	subl	%r9d, %r8d
	movzwl	(%r14,%r8,2), %r8d
	orl	%edx, %r8d
	jmp	.L29
.L13:
	addq	$3, 8(%rsp)
	movq	8(%rsp), %rax
	leaq	15+sizes.1(%rip), %rdi
	movq	16(%rsp), %r10
	cmpq	%rdi, %rax
	jne	.L38
	movq	40(%rsp), %rsi
	leaq	512+a(%rip), %rax
	movq	$-32, %rdx
#APP
# 106 "tiles.c" 1
	tileloadd	(%rax,%rdx,1), %tmm0
# 0 "" 2
#NO_APP
	movabsq	$6148914691236517205, %rax
	movq	%rbp, %rdi
	movl	$128, %ecx
	rep stosq
	movl	$64, %eax
#APP
# 50 "tiles.c" 1
	tilestored	%tmm0, (%rbp,%rax,1)
# 0 "" 2
#NO_APP
	movl	$-2128831035, %r9d
	.p2align 4,,10
	.p2align 3
.L39:
	xorl	(%rsi), %r9d
	addq	$4, %rsi
	imull	$16777619, %r9d, %r9d
	cmpq	%rsi, %rbx
	jne	.L39
	movl	68+c(%rip), %r8d
	movl	c(%rip), %ecx
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rdx
	leaq	.LC2(%rip), %rsi
	movl	$2, %edi
	call	__printf_chk@PLT
#APP
# 56 "/usr/lib/gcc/x86_64-linux-gnu/13/include/amxtileintrin.h" 1
	tilerelease
# 0 "" 2
#NO_APP
	movabsq	$72340172838076673, %rax
	movq	%rbp, %rdi
	movl	$128, %ecx
	rep stosq
	sttilecfg	c(%rip)
	movl	60+c(%rip), %ecx
	movl	c(%rip), %edx
	xorl	%eax, %eax
	leaq	.LC10(%rip), %rsi
	movl	$2, %edi
	call	__printf_chk@PLT
	xorl	%eax, %eax
.L1:
	movq	184(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L78
	addq	$200, %rsp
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
.L42:
	.cfi_restore_state
	xorl	%edi, %edi
	.p2align 4,,10
	.p2align 3
.L14:
	imull	$1664525, %eax, %eax
	leal	1013904223(%rax), %esi
	imull	$1664525, %esi, %eax
	shrl	$8, %esi
	sall	$16, %esi
	addl	$1013904223, %eax
	imull	$1664525, %eax, %ecx
	shrl	$8, %eax
	movzwl	%ax, %eax
	orl	%esi, %eax
	addl	$1013904223, %ecx
	movl	%eax, 0(%r13,%rdi)
	imull	$1664525, %ecx, %r8d
	shrl	$8, %ecx
	sall	$16, %ecx
	addl	$1013904223, %r8d
	imull	$1664525, %r8d, %edx
	movl	%r8d, %eax
	shrl	$8, %eax
	movzwl	%ax, %eax
	orl	%ecx, %eax
	addl	$1013904223, %edx
	movl	%eax, (%r12,%rdi)
	imull	$1664525, %edx, %eax
	shrl	$8, %edx
	sall	$16, %edx
	addl	$1013904223, %eax
	movl	%eax, %ecx
	shrl	$8, %ecx
	movzwl	%cx, %ecx
	orl	%ecx, %edx
	movl	%edx, 0(%rbp,%rdi)
	addq	$4, %rdi
	cmpq	$1024, %rdi
	jne	.L14
	jmp	.L10
.L78:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE6486:
	.size	main, .-main
	.section	.rodata
	.align 16
	.type	special.0, @object
	.size	special.0, 24
special.0:
	.value	0
	.value	-32768
	.value	1
	.value	-32641
	.value	128
	.value	32639
	.value	-129
	.value	32640
	.value	-128
	.value	32705
	.value	-94
	.value	32643
	.align 8
	.type	sizes.1, @object
	.size	sizes.1, 15
sizes.1:
	.ascii	"\020@\020"
	.ascii	"\001\004\001"
	.ascii	"\005\f\007"
	.ascii	"\020\b\003"
	.ascii	"\003<\020"
	.local	c
	.comm	c,1024,32
	.local	b
	.comm	b,1024,32
	.local	a
	.comm	a,1024,32
	.data
	.align 4
	.type	seed, @object
	.size	seed, 4
seed:
	.long	12345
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
