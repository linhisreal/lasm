# exit: 0
	.file	"inexact.c"
	.text
	.p2align 4
	.type	report, @function
report:
.LFB540:
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movl	$61, %edi
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	call	fetestexcept@PLT
	movb	$10, 23(%rsp)
	movl	$22, %edi
	movq	%rsp, %rsi
	movabsq	$-3689348814741910323, %r9
	movslq	%eax, %rcx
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
	movl	$61, %edi
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	jmp	feclearexcept@PLT
.L8:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE540:
	.size	report, .-report
	.p2align 4
	.type	run, @function
run:
.LFB541:
	.cfi_startproc
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	subq	$48, %rsp
	.cfi_def_cfa_offset 64
	movq	%fs:40, %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
	movsd	a(%rip), %xmm0
	movsd	b(%rip), %xmm1
	mulsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movsd	c(%rip), %xmm0
	movsd	b(%rip), %xmm1
	divsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movsd	a(%rip), %xmm0
	movsd	neg(%rip), %xmm1
	addsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movsd	a(%rip), %xmm0
	movsd	b(%rip), %xmm1
	subsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movsd	two25(%rip), %xmm0
	sqrtsd	%xmm0, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movsd	one(%rip), %xmm0
	movsd	c(%rip), %xmm1
	divsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movsd	d(%rip), %xmm0
	movsd	e(%rip), %xmm1
	addsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movsd	big(%rip), %xmm0
	movsd	one(%rip), %xmm1
	addsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movsd	d(%rip), %xmm0
	movsd	e(%rip), %xmm1
	mulsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movsd	two(%rip), %xmm0
	sqrtsd	%xmm0, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movsd	big(%rip), %xmm0
	movsd	one(%rip), %xmm1
	subsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movsd	tiny(%rip), %xmm0
	movsd	tiny(%rip), %xmm1
	mulsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movsd	tiny(%rip), %xmm0
	movsd	big(%rip), %xmm1
	divsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movsd	a(%rip), %xmm0
	movsd	tiny(%rip), %xmm1
	mulsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movl	$1, %eax
	pxor	%xmm0, %xmm0
	movsd	.LC1(%rip), %xmm2
	.p2align 4,,10
	.p2align 3
.L10:
	pxor	%xmm1, %xmm1
	cvtsi2sdl	%eax, %xmm1
	addl	$1, %eax
	mulsd	%xmm2, %xmm1
	addsd	%xmm1, %xmm0
	cmpl	$51, %eax
	jne	.L10
	comisd	.LC2(%rip), %xmm0
	jnb	.L11
	cvttsd2siq	%xmm0, %rcx
.L12:
	movb	$10, 39(%rsp)
	movl	$22, %esi
	leaq	16(%rsp), %rbx
	movabsq	$-3689348814741910323, %r9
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
	movsd	%xmm0, 8(%rsp)
	subl	%r8d, %edx
	addq	%rbx, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	call	report
	movsd	8(%rsp), %xmm0
	movl	$1, %eax
	.p2align 4,,10
	.p2align 3
.L14:
	pxor	%xmm2, %xmm2
	movsd	one(%rip), %xmm1
	cvtsi2sdl	%eax, %xmm2
	addl	$1, %eax
	divsd	%xmm2, %xmm1
	addsd	%xmm1, %xmm0
	cmpl	$51, %eax
	jne	.L14
	comisd	.LC2(%rip), %xmm0
	jnb	.L15
	cvttsd2siq	%xmm0, %rcx
.L16:
	movb	$10, 39(%rsp)
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r9
	.p2align 4,,10
	.p2align 3
.L17:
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
	ja	.L17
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
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L25
	addq	$48, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	popq	%rbx
	.cfi_def_cfa_offset 8
	jmp	report
.L15:
	.cfi_restore_state
	subsd	.LC2(%rip), %xmm0
	cvttsd2siq	%xmm0, %rcx
	btcq	$63, %rcx
	jmp	.L16
.L11:
	movapd	%xmm0, %xmm1
	subsd	.LC2(%rip), %xmm1
	cvttsd2siq	%xmm1, %rcx
	btcq	$63, %rcx
	jmp	.L12
.L25:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE541:
	.size	run, .-run
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB542:
	.cfi_startproc
	endbr64
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	movl	$61, %edi
	call	feclearexcept@PLT
	call	run
	stmxcsr	12(%rsp)
	orl	$32832, 12(%rsp)
	ldmxcsr	12(%rsp)
	call	run
	stmxcsr	12(%rsp)
	andl	$-32833, 12(%rsp)
	ldmxcsr	12(%rsp)
	movl	$2048, %edi
	call	fesetround@PLT
	call	run
	xorl	%edi, %edi
	call	fesetround@PLT
	xorl	%eax, %eax
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE542:
	.size	main, .-main
	.local	sink
	.comm	sink,8,8
	.data
	.align 8
	.type	neg, @object
	.size	neg, 8
neg:
	.long	0
	.long	-1075838976
	.align 8
	.type	tiny, @object
	.size	tiny, 8
tiny:
	.long	-1023872167
	.long	27618847
	.align 8
	.type	two, @object
	.size	two, 8
two:
	.long	0
	.long	1073741824
	.align 8
	.type	two25, @object
	.size	two25, 8
two25:
	.long	0
	.long	1073872896
	.align 8
	.type	one, @object
	.size	one, 8
one:
	.long	0
	.long	1072693248
	.align 8
	.type	big, @object
	.size	big, 8
big:
	.long	937459712
	.long	1128383353
	.align 8
	.type	e, @object
	.size	e, 8
e:
	.long	-1717986918
	.long	1070176665
	.align 8
	.type	d, @object
	.size	d, 8
d:
	.long	-1717986918
	.long	1069128089
	.align 8
	.type	c, @object
	.size	c, 8
c:
	.long	0
	.long	1074266112
	.align 8
	.type	b, @object
	.size	b, 8
b:
	.long	0
	.long	1073741824
	.align 8
	.type	a, @object
	.size	a, 8
a:
	.long	0
	.long	1073217536
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC1:
	.long	0
	.long	1071644672
	.align 8
.LC2:
	.long	0
	.long	1138753536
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
