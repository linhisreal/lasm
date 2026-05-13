# exit: 0
	.file	"inexact.c"
	.text
	.type	sys3, @function
sys3:
.LFB509:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movq	%rdx, -40(%rbp)
	movq	%rcx, -48(%rbp)
	movq	-24(%rbp), %rax
	movq	-32(%rbp), %rdi
	movq	-40(%rbp), %rsi
	movq	-48(%rbp), %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE509:
	.size	sys3, .-sys3
	.type	print, @function
print:
.LFB510:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movq	%rdi, -8(%rbp)
	movq	%rsi, -16(%rbp)
	movq	-8(%rbp), %rax
	movq	-16(%rbp), %rdx
	movq	%rdx, %rcx
	movq	%rax, %rdx
	movl	$1, %esi
	movl	$1, %edi
	call	sys3
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE510:
	.size	print, .-print
	.type	print_num, @function
print_num:
.LFB511:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$64, %rsp
	movq	%rdi, -56(%rbp)
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	movl	$23, -36(%rbp)
	movl	-36(%rbp), %eax
	cltq
	movb	$10, -32(%rbp,%rax)
.L5:
	movq	-56(%rbp), %rcx
	movabsq	$-3689348814741910323, %rdx
	movq	%rcx, %rax
	mulq	%rdx
	shrq	$3, %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	addq	%rax, %rax
	subq	%rax, %rcx
	movq	%rcx, %rdx
	movl	%edx, %eax
	addl	$48, %eax
	subl	$1, -36(%rbp)
	movl	%eax, %edx
	movl	-36(%rbp), %eax
	cltq
	movb	%dl, -32(%rbp,%rax)
	movq	-56(%rbp), %rax
	movabsq	$-3689348814741910323, %rdx
	mulq	%rdx
	movq	%rdx, %rax
	shrq	$3, %rax
	movq	%rax, -56(%rbp)
	cmpq	$0, -56(%rbp)
	jne	.L5
	movl	$24, %eax
	subl	-36(%rbp), %eax
	cltq
	movl	-36(%rbp), %edx
	movslq	%edx, %rdx
	leaq	-32(%rbp), %rcx
	addq	%rcx, %rdx
	movq	%rax, %rsi
	movq	%rdx, %rdi
	call	print
	nop
	movq	-8(%rbp), %rax
	subq	%fs:40, %rax
	je	.L6
	call	__stack_chk_fail@PLT
.L6:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE511:
	.size	print_num, .-print_num
	.data
	.align 8
	.type	a, @object
	.size	a, 8
a:
	.long	0
	.long	1073217536
	.align 8
	.type	b, @object
	.size	b, 8
b:
	.long	0
	.long	1073741824
	.align 8
	.type	c, @object
	.size	c, 8
c:
	.long	0
	.long	1074266112
	.align 8
	.type	d, @object
	.size	d, 8
d:
	.long	-1717986918
	.long	1069128089
	.align 8
	.type	e, @object
	.size	e, 8
e:
	.long	-1717986918
	.long	1070176665
	.align 8
	.type	big, @object
	.size	big, 8
big:
	.long	937459712
	.long	1128383353
	.align 8
	.type	one, @object
	.size	one, 8
one:
	.long	0
	.long	1072693248
	.align 8
	.type	two25, @object
	.size	two25, 8
two25:
	.long	0
	.long	1073872896
	.align 8
	.type	two, @object
	.size	two, 8
two:
	.long	0
	.long	1073741824
	.align 8
	.type	tiny, @object
	.size	tiny, 8
tiny:
	.long	-1023872167
	.long	27618847
	.align 8
	.type	neg, @object
	.size	neg, 8
neg:
	.long	0
	.long	-1075838976
	.local	sink
	.comm	sink,8,8
	.text
	.type	report, @function
report:
.LFB512:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movl	$61, %edi
	call	fetestexcept@PLT
	cltq
	movq	%rax, %rdi
	call	print_num
	movl	$61, %edi
	call	feclearexcept@PLT
	nop
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE512:
	.size	report, .-report
	.type	run, @function
run:
.LFB513:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movsd	a(%rip), %xmm1
	movsd	b(%rip), %xmm0
	mulsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movsd	c(%rip), %xmm0
	movsd	b(%rip), %xmm1
	divsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movsd	a(%rip), %xmm1
	movsd	neg(%rip), %xmm0
	addsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movsd	a(%rip), %xmm0
	movsd	b(%rip), %xmm1
	subsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movq	two25(%rip), %rax
	movq	%rax, %xmm0
	call	sqrt@PLT
	movq	%xmm0, %rax
	movq	%rax, sink(%rip)
	call	report
	movsd	one(%rip), %xmm0
	movsd	c(%rip), %xmm1
	divsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movsd	d(%rip), %xmm1
	movsd	e(%rip), %xmm0
	addsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movsd	big(%rip), %xmm1
	movsd	one(%rip), %xmm0
	addsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movsd	d(%rip), %xmm1
	movsd	e(%rip), %xmm0
	mulsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movq	two(%rip), %rax
	movq	%rax, %xmm0
	call	sqrt@PLT
	movq	%xmm0, %rax
	movq	%rax, sink(%rip)
	call	report
	movsd	big(%rip), %xmm0
	movsd	one(%rip), %xmm1
	subsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movsd	tiny(%rip), %xmm1
	movsd	tiny(%rip), %xmm0
	mulsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movsd	tiny(%rip), %xmm0
	movsd	big(%rip), %xmm1
	divsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movsd	a(%rip), %xmm1
	movsd	tiny(%rip), %xmm0
	mulsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	pxor	%xmm0, %xmm0
	movsd	%xmm0, -8(%rbp)
	movl	$1, -16(%rbp)
	jmp	.L9
.L10:
	pxor	%xmm1, %xmm1
	cvtsi2sdl	-16(%rbp), %xmm1
	movsd	.LC1(%rip), %xmm0
	mulsd	%xmm1, %xmm0
	movsd	-8(%rbp), %xmm1
	addsd	%xmm1, %xmm0
	movsd	%xmm0, -8(%rbp)
	addl	$1, -16(%rbp)
.L9:
	cmpl	$50, -16(%rbp)
	jle	.L10
	movsd	-8(%rbp), %xmm0
	comisd	.LC2(%rip), %xmm0
	jnb	.L11
	movsd	-8(%rbp), %xmm0
	cvttsd2siq	%xmm0, %rax
	jmp	.L12
.L11:
	movsd	-8(%rbp), %xmm0
	movsd	.LC2(%rip), %xmm1
	subsd	%xmm1, %xmm0
	cvttsd2siq	%xmm0, %rax
	movabsq	$-9223372036854775808, %rdx
	xorq	%rdx, %rax
.L12:
	movq	%rax, %rdi
	call	print_num
	call	report
	movl	$1, -12(%rbp)
	jmp	.L13
.L14:
	movsd	one(%rip), %xmm0
	pxor	%xmm1, %xmm1
	cvtsi2sdl	-12(%rbp), %xmm1
	divsd	%xmm1, %xmm0
	movsd	-8(%rbp), %xmm1
	addsd	%xmm1, %xmm0
	movsd	%xmm0, -8(%rbp)
	addl	$1, -12(%rbp)
.L13:
	cmpl	$50, -12(%rbp)
	jle	.L14
	movsd	-8(%rbp), %xmm0
	comisd	.LC2(%rip), %xmm0
	jnb	.L15
	movsd	-8(%rbp), %xmm0
	cvttsd2siq	%xmm0, %rax
	jmp	.L16
.L15:
	movsd	-8(%rbp), %xmm0
	movsd	.LC2(%rip), %xmm1
	subsd	%xmm1, %xmm0
	cvttsd2siq	%xmm0, %rax
	movabsq	$-9223372036854775808, %rdx
	xorq	%rdx, %rax
.L16:
	movq	%rax, %rdi
	call	print_num
	call	report
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE513:
	.size	run, .-run
	.globl	main
	.type	main, @function
main:
.LFB514:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$32, %rsp
	movl	$61, %edi
	call	feclearexcept@PLT
	call	run
	stmxcsr	-20(%rbp)
	movl	-20(%rbp), %eax
	orl	$32832, %eax
	movl	%eax, -4(%rbp)
	movl	-4(%rbp), %eax
	movl	%eax, -20(%rbp)
	ldmxcsr	-20(%rbp)
	nop
	call	run
	stmxcsr	-20(%rbp)
	movl	-20(%rbp), %eax
	andl	$-32833, %eax
	movl	%eax, -8(%rbp)
	movl	-8(%rbp), %eax
	movl	%eax, -20(%rbp)
	ldmxcsr	-20(%rbp)
	nop
	movl	$2048, %edi
	call	fesetround@PLT
	call	run
	movl	$0, %edi
	call	fesetround@PLT
	movl	$0, %eax
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE514:
	.size	main, .-main
	.section	.rodata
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
