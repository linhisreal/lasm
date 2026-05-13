# exit: 0
	.file	"inexact.c"
	.text
	.type	print_num, @function
print_num:
.LFB539:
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
.LFE539:
	.size	print_num, .-print_num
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
	call	feclearexcept@PLT
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE540:
	.size	report, .-report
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
	movq	$0x000000000, 8(%rsp)
	movsd	.LC1(%rip), %xmm1
.L10:
	pxor	%xmm0, %xmm0
	cvtsi2sdl	%eax, %xmm0
	mulsd	%xmm1, %xmm0
	addsd	8(%rsp), %xmm0
	movsd	%xmm0, 8(%rsp)
	addl	$1, %eax
	cmpl	$51, %eax
	jne	.L10
	comisd	.LC2(%rip), %xmm0
	jnb	.L11
	cvttsd2siq	%xmm0, %rdi
.L12:
	call	print_num
	call	report
	movl	$1, %eax
.L13:
	movsd	one(%rip), %xmm0
	pxor	%xmm1, %xmm1
	cvtsi2sdl	%eax, %xmm1
	divsd	%xmm1, %xmm0
	addsd	8(%rsp), %xmm0
	movsd	%xmm0, 8(%rsp)
	addl	$1, %eax
	cmpl	$51, %eax
	jne	.L13
	comisd	.LC2(%rip), %xmm0
	jnb	.L14
	cvttsd2siq	%xmm0, %rdi
.L15:
	call	print_num
	call	report
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L11:
	.cfi_restore_state
	movsd	8(%rsp), %xmm0
	subsd	.LC2(%rip), %xmm0
	cvttsd2siq	%xmm0, %rdi
	btcq	$63, %rdi
	jmp	.L12
.L14:
	movsd	8(%rsp), %xmm0
	subsd	.LC2(%rip), %xmm0
	cvttsd2siq	%xmm0, %rdi
	btcq	$63, %rdi
	jmp	.L15
	.cfi_endproc
.LFE541:
	.size	run, .-run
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
	movl	$0, %edi
	call	fesetround@PLT
	movl	$0, %eax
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
