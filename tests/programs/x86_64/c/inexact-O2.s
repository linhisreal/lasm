# exit: 0
	.file	"inexact.c"
	.text
	.p2align 4
	.type	print_num, @function
print_num:
.LFB539:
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
	jne	.L7
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L7:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE539:
	.size	print_num, .-print_num
	.p2align 4
	.type	report, @function
report:
.LFB540:
	.cfi_startproc
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movl	$61, %edi
	call	fetestexcept@PLT
	movslq	%eax, %rdi
	call	print_num
	movl	$61, %edi
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	jmp	feclearexcept@PLT
	.cfi_endproc
.LFE540:
	.size	report, .-report
	.p2align 4
	.type	run, @function
run:
.LFB541:
	.cfi_startproc
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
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
.L11:
	pxor	%xmm1, %xmm1
	cvtsi2sdl	%eax, %xmm1
	addl	$1, %eax
	mulsd	%xmm2, %xmm1
	addsd	%xmm1, %xmm0
	cmpl	$51, %eax
	jne	.L11
	comisd	.LC2(%rip), %xmm0
	jnb	.L12
	cvttsd2siq	%xmm0, %rdi
.L13:
	movsd	%xmm0, 8(%rsp)
	call	print_num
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
	cvttsd2siq	%xmm0, %rdi
.L16:
	call	print_num
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	jmp	report
.L12:
	.cfi_restore_state
	movapd	%xmm0, %xmm1
	subsd	.LC2(%rip), %xmm1
	cvttsd2siq	%xmm1, %rdi
	btcq	$63, %rdi
	jmp	.L13
.L15:
	subsd	.LC2(%rip), %xmm0
	cvttsd2siq	%xmm0, %rdi
	btcq	$63, %rdi
	jmp	.L16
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
