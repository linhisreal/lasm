	.file	"longdouble.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"0123456789abcdef"
	.text
	.p2align 4
	.type	hex, @function
hex:
.LFB3:
	.cfi_startproc
	subq	$56, %rsp
	.cfi_def_cfa_offset 64
	leaq	.LC0(%rip), %r8
	movq	%fs:40, %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
	fldt	64(%rsp)
	leaq	16(%rsp), %rsi
	movq	%rsp, %r9
	leaq	9(%rsp), %rcx
	movq	%rsi, %rdx
	fstpt	(%rsp)
	.p2align 4,,10
	.p2align 3
.L2:
	movzbl	(%rcx), %eax
	addq	$2, %rdx
	movl	%eax, %edi
	andl	$15, %eax
	shrb	$4, %dil
	movzbl	(%r8,%rax), %eax
	andl	$15, %edi
	movzbl	(%r8,%rdi), %edi
	movb	%al, -1(%rdx)
	movq	%rcx, %rax
	subq	$1, %rcx
	movb	%dil, -2(%rdx)
	cmpq	%rax, %r9
	jne	.L2
	movl	$1, %eax
	movb	$10, 36(%rsp)
	movl	$21, %edx
	movq	%rax, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L7
	addq	$56, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L7:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE3:
	.size	hex, .-hex
	.p2align 4
	.type	root, @function
root:
.LFB5:
	.cfi_startproc
	fldt	8(%rsp)
	movl	$40, %eax
	fld	%st(0)
	flds	.LC2(%rip)
	.p2align 4,,10
	.p2align 3
.L9:
	fld	%st(2)
	fdiv	%st(2), %st
	faddp	%st, %st(2)
	fmul	%st, %st(1)
	subl	$1, %eax
	jne	.L9
	fstp	%st(0)
	fstp	%st(1)
	ret
	.cfi_endproc
.LFE5:
	.size	root, .-root
	.p2align 4
	.type	order, @function
order:
.LFB8:
	.cfi_startproc
	fldt	8(%rsp)
	fldt	24(%rsp)
	fcomi	%st(1), %st
	ja	.L13
	fxch	%st(1)
	fcomi	%st(1), %st
	movl	$1, %eax
	jbe	.L15
	fstp	%st(0)
	fstp	%st(0)
	ret
.L15:
	xorl	%edx, %edx
	fucomip	%st(1), %st
	fstp	%st(0)
	setp	%dl
	cmove	%edx, %eax
	addl	%eax, %eax
	ret
.L13:
	fstp	%st(0)
	fstp	%st(0)
	orl	$-1, %eax
	ret
	.cfi_endproc
.LFE8:
	.size	order, .-order
	.p2align 4
	.type	narrow.constprop.0, @function
narrow.constprop.0:
.LFB14:
	.cfi_startproc
	movsd	.LC3(%rip), %xmm0
	ret
	.cfi_endproc
.LFE14:
	.size	narrow.constprop.0, .-narrow.constprop.0
	.p2align 4
	.type	fromu.constprop.0, @function
fromu.constprop.0:
.LFB15:
	.cfi_startproc
	fldt	.LC4(%rip)
	ret
	.cfi_endproc
.LFE15:
	.size	fromu.constprop.0, .-fromu.constprop.0
	.p2align 4
	.type	uwhole.constprop.0, @function
uwhole.constprop.0:
.LFB16:
	.cfi_startproc
	movabsq	$-3446744073709551616, %rax
	ret
	.cfi_endproc
.LFE16:
	.size	uwhole.constprop.0, .-uwhole.constprop.0
	.p2align 4
	.type	whole.constprop.0, @function
whole.constprop.0:
.LFB17:
	.cfi_startproc
	movabsq	$-12345678901, %rax
	ret
	.cfi_endproc
.LFE17:
	.size	whole.constprop.0, .-whole.constprop.0
	.p2align 4
	.type	pick.constprop.0, @function
pick.constprop.0:
.LFB18:
	.cfi_startproc
	flds	.LC5(%rip)
	ret
	.cfi_endproc
.LFE18:
	.size	pick.constprop.0, .-pick.constprop.0
	.p2align 4
	.type	sum.constprop.0, @function
sum.constprop.0:
.LFB19:
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	leaq	48(%rsp), %rax
	movq	%rax, 8(%rsp)
	leaq	63(%rsp), %rax
	andq	$-16, %rax
	fldt	(%rax)
	fldz
	faddp	%st, %st(1)
	fldt	16(%rax)
	faddp	%st, %st(1)
	fldt	32(%rax)
	faddp	%st, %st(1)
	fldt	48(%rax)
	faddp	%st, %st(1)
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L24
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L24:
	.cfi_restore_state
	fstp	%st(0)
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE19:
	.size	sum.constprop.0, .-sum.constprop.0
	.p2align 4
	.type	poly.constprop.0, @function
poly.constprop.0:
.LFB20:
	.cfi_startproc
	fldz
	leaq	c.0(%rip), %rax
	leaq	-80(%rax), %rdx
	fldt	.LC8(%rip)
	.p2align 4,,10
	.p2align 3
.L26:
	fmul	%st, %st(1)
	subq	$16, %rax
	fldt	80(%rax)
	faddp	%st, %st(2)
	cmpq	%rdx, %rax
	jne	.L26
	fstp	%st(0)
	ret
	.cfi_endproc
.LFE20:
	.size	poly.constprop.0, .-poly.constprop.0
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB13:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	call	poly.constprop.0
	subq	$16, %rsp
	fstpt	(%rsp)
	call	hex
	flds	.LC10(%rip)
	subq	$16, %rsp
	fstpt	(%rsp)
	call	root
	fstpt	(%rsp)
	call	hex
	addq	$32, %rsp
	xorl	%eax, %eax
	movabsq	$-3228180212899171533, %r8
	movabsq	$-8301034833169298227, %r9
	pushq	$29670
	movabsq	$-8301034833169298227, %r10
	movabsq	$-3334208383500317599, %rdi
	pushq	%rdi
	movl	$4, %edi
	pushq	$49152
	pushq	%r8
	pushq	$16384
	pushq	%r9
	pushq	$16383
	pushq	%r10
	call	sum.constprop.0
	addq	$48, %rsp
	fstpt	(%rsp)
	call	hex
	call	pick.constprop.0
	subq	$16, %rsp
	fstpt	(%rsp)
	call	hex
	fldt	.LC18(%rip)
	fstpt	16(%rsp)
	fld1
	fstpt	(%rsp)
	call	order
	movl	%eax, %ecx
	fld1
	imull	$100, %ecx, %ecx
	fstpt	16(%rsp)
	fldt	.LC18(%rip)
	fstpt	(%rsp)
	call	order
	flds	.LC15(%rip)
	leal	(%rax,%rax,4), %eax
	leal	(%rcx,%rax,2), %ecx
	fld	%st(0)
	fstpt	16(%rsp)
	fstpt	(%rsp)
	call	order
	popq	%r11
	popq	%rdx
	addl	%eax, %ecx
	movl	%ecx, -16(%rbp)
	fildl	-16(%rbp)
	fstpt	(%rsp)
	call	hex
	subq	$16, %rsp
	fld1
	fstpt	(%rsp)
	flds	.LC1(%rip)
	fstpt	-16(%rbp)
	pushq	-8(%rbp)
	pushq	-16(%rbp)
	call	order
	popq	%rcx
	popq	%rsi
	movl	%eax, -16(%rbp)
	fildl	-16(%rbp)
	fstpt	(%rsp)
	call	hex
	addq	$32, %rsp
	call	whole.constprop.0
	subq	$16, %rsp
	movq	%rax, -16(%rbp)
	fildq	-16(%rbp)
	fstpt	(%rsp)
	call	hex
	call	uwhole.constprop.0
	movq	%rax, -16(%rbp)
	fildq	-16(%rbp)
	testq	%rax, %rax
	jns	.L29
	fadds	.LC16(%rip)
.L29:
	subq	$16, %rsp
	fstpt	(%rsp)
	call	hex
	addq	$32, %rsp
	call	fromu.constprop.0
	subq	$16, %rsp
	fstpt	(%rsp)
	call	hex
	call	narrow.constprop.0
	subq	$16, %rsp
	movsd	%xmm0, -16(%rbp)
	fldl	-16(%rbp)
	fstpt	(%rsp)
	call	hex
	flds	.LC15(%rip)
	addq	$32, %rsp
	fstpt	-16(%rbp)
	pushq	-8(%rbp)
	pushq	-16(%rbp)
	call	root
	fstpt	(%rsp)
	call	root
	fsubs	.LC17(%rip)
	fabs
	fstpt	(%rsp)
	call	hex
	popq	%rcx
	movl	$1, %eax
	popq	%rsi
	fld1
	.p2align 4,,10
	.p2align 3
.L30:
	movl	%eax, -16(%rbp)
	fildl	-16(%rbp)
	addl	$1, %eax
	fmulp	%st, %st(1)
	cmpl	$200, %eax
	jne	.L30
	subq	$16, %rsp
	fstpt	(%rsp)
	call	hex
	popq	%rax
	xorl	%eax, %eax
	popq	%rdx
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE13:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	c.0, @object
	.size	c.0, 80
c.0:
	.long	0
	.long	-2147483648
	.long	16383
	.long	0
	.long	0
	.long	-2147483648
	.long	49150
	.long	0
	.long	-1431655767
	.long	-1431655766
	.long	16381
	.long	0
	.long	0
	.long	-2147483648
	.long	49149
	.long	0
	.long	-858993459
	.long	-858993460
	.long	16380
	.long	0
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC1:
	.long	2143289344
	.align 4
.LC2:
	.long	1056964608
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC3:
	.long	1431655765
	.long	1070945621
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC4:
	.long	-11
	.long	-1
	.long	16446
	.long	0
	.section	.rodata.cst4
	.align 4
.LC5:
	.long	-1071644672
	.section	.rodata.cst16
	.align 16
.LC8:
	.long	858993459
	.long	-1288490189
	.long	16382
	.long	0
	.section	.rodata.cst4
	.align 4
.LC10:
	.long	1073741824
	.align 4
.LC15:
	.long	1077936128
	.align 4
.LC16:
	.long	1602224128
	.align 4
.LC17:
	.long	1088946176
	.section	.rodata.cst16
	.align 16
.LC18:
	.long	0
	.long	-2147483648
	.long	16384
	.long	0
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
