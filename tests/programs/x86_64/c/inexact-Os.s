# exit: 0
	.file	"inexact.c"
	.text
	.type	print_num, @function
print_num:
.LFB534:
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
.LFE534:
	.size	print_num, .-print_num
	.type	report, @function
report:
.LFB535:
	.cfi_startproc
	pushq	%rax
	.cfi_def_cfa_offset 16
	movl	$61, %edi
	call	fetestexcept@PLT
	movslq	%eax, %rdi
	call	print_num
	movl	$61, %edi
	popq	%rdx
	.cfi_def_cfa_offset 8
	jmp	feclearexcept@PLT
	.cfi_endproc
.LFE535:
	.size	report, .-report
	.type	run, @function
run:
.LFB536:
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
	movsd	.LC1(%rip), %xmm2
	movl	$1, %eax
	xorps	%xmm0, %xmm0
.L10:
	cvtsi2sdl	%eax, %xmm1
	incl	%eax
	mulsd	%xmm2, %xmm1
	addsd	%xmm1, %xmm0
	cmpl	$51, %eax
	jne	.L10
	movsd	.LC2(%rip), %xmm1
	comisd	%xmm1, %xmm0
	jnb	.L11
	cvttsd2siq	%xmm0, %rdi
	jmp	.L12
.L11:
	movaps	%xmm0, %xmm2
	subsd	%xmm1, %xmm2
	cvttsd2siq	%xmm2, %rdi
	btcq	$63, %rdi
.L12:
	movsd	%xmm0, 8(%rsp)
	call	print_num
	call	report
	movsd	8(%rsp), %xmm0
	movl	$1, %eax
	movsd	.LC2(%rip), %xmm1
.L13:
	cvtsi2sdl	%eax, %xmm3
	movsd	one(%rip), %xmm2
	incl	%eax
	divsd	%xmm3, %xmm2
	addsd	%xmm2, %xmm0
	cmpl	$51, %eax
	jne	.L13
	comisd	%xmm1, %xmm0
	jnb	.L14
	cvttsd2siq	%xmm0, %rdi
	jmp	.L15
.L14:
	subsd	%xmm1, %xmm0
	cvttsd2siq	%xmm0, %rdi
	btcq	$63, %rdi
.L15:
	call	print_num
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	jmp	report
	.cfi_endproc
.LFE536:
	.size	run, .-run
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB537:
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
.LFE537:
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
