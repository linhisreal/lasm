	.file	"longdouble.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"0123456789abcdef"
	.text
	.type	hex, @function
hex:
.LFB3:
	.cfi_startproc
	subq	$56, %rsp
	.cfi_def_cfa_offset 64
	leaq	.LC0(%rip), %rdi
	movq	%fs:40, %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
	fldt	64(%rsp)
	leaq	9(%rsp), %r8
	fstpt	(%rsp)
.L2:
	movq	%r8, %rdx
	leaq	19(%rsp), %rsi
	subq	%rax, %rdx
	movb	(%rdx), %dl
	movl	%edx, %ecx
	andl	$15, %edx
	shrb	$4, %cl
	movb	(%rdi,%rdx), %dl
	andl	$15, %ecx
	movb	(%rdi,%rcx), %cl
	movb	%cl, (%rsi,%rax,2)
	movb	%dl, 20(%rsp,%rax,2)
	incq	%rax
	cmpq	$10, %rax
	jne	.L2
	movl	$1, %eax
	movb	$10, 39(%rsp)
	movl	$21, %edx
	movq	%rax, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	je	.L3
	call	__stack_chk_fail@PLT
.L3:
	addq	$56, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE3:
	.size	hex, .-hex
	.type	root, @function
root:
.LFB5:
	.cfi_startproc
	fldt	8(%rsp)
	movl	$40, %eax
.L8:
	fldt	8(%rsp)
	fdiv	%st(1), %st
	faddp	%st, %st(1)
	fmuls	.LC2(%rip)
	decl	%eax
	jne	.L8
	ret
	.cfi_endproc
.LFE5:
	.size	root, .-root
	.type	order, @function
order:
.LFB8:
	.cfi_startproc
	fldt	8(%rsp)
	orl	$-1, %eax
	fldt	24(%rsp)
	fcomi	%st(1), %st
	ja	.L14
	fxch	%st(1)
	fcomi	%st(1), %st
	movl	$1, %eax
	ja	.L15
	xorl	%edx, %edx
	fucomip	%st(1), %st
	fstp	%st(0)
	setp	%dl
	cmove	%edx, %eax
	addl	%eax, %eax
	jmp	.L10
.L14:
	fstp	%st(0)
	fstp	%st(0)
	jmp	.L10
.L15:
	fstp	%st(0)
	fstp	%st(0)
.L10:
	ret
	.cfi_endproc
.LFE8:
	.size	order, .-order
	.type	narrow.constprop.0, @function
narrow.constprop.0:
.LFB14:
	.cfi_startproc
	movsd	.LC3(%rip), %xmm0
	ret
	.cfi_endproc
.LFE14:
	.size	narrow.constprop.0, .-narrow.constprop.0
	.type	fromu.constprop.0, @function
fromu.constprop.0:
.LFB15:
	.cfi_startproc
	fldt	.LC4(%rip)
	ret
	.cfi_endproc
.LFE15:
	.size	fromu.constprop.0, .-fromu.constprop.0
	.type	uwhole.constprop.0, @function
uwhole.constprop.0:
.LFB16:
	.cfi_startproc
	movabsq	$-3446744073709551616, %rax
	ret
	.cfi_endproc
.LFE16:
	.size	uwhole.constprop.0, .-uwhole.constprop.0
	.type	whole.constprop.0, @function
whole.constprop.0:
.LFB17:
	.cfi_startproc
	movabsq	$-12345678901, %rax
	ret
	.cfi_endproc
.LFE17:
	.size	whole.constprop.0, .-whole.constprop.0
	.type	pick.constprop.0, @function
pick.constprop.0:
.LFB18:
	.cfi_startproc
	flds	.LC5(%rip)
	ret
	.cfi_endproc
.LFE18:
	.size	pick.constprop.0, .-pick.constprop.0
	.type	sum.constprop.0, @function
sum.constprop.0:
.LFB19:
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	fldz
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	leaq	48(%rsp), %rax
	movq	%rax, 8(%rsp)
	leaq	63(%rsp), %rax
	andq	$-16, %rax
	fldt	(%rax)
	faddp	%st, %st(1)
	fldt	16(%rax)
	faddp	%st, %st(1)
	fldt	32(%rax)
	faddp	%st, %st(1)
	fldt	48(%rax)
	faddp	%st, %st(1)
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	je	.L22
	fstp	%st(0)
	call	__stack_chk_fail@PLT
.L22:
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE19:
	.size	sum.constprop.0, .-sum.constprop.0
	.type	poly.constprop.0, @function
poly.constprop.0:
.LFB20:
	.cfi_startproc
	leaq	c.0(%rip), %rax
	fldz
	leaq	-80(%rax), %rdx
.L25:
	fldt	.LC7(%rip)
	subq	$16, %rax
	fmulp	%st, %st(1)
	fldt	80(%rax)
	faddp	%st, %st(1)
	cmpq	%rdx, %rax
	jne	.L25
	ret
	.cfi_endproc
.LFE20:
	.size	poly.constprop.0, .-poly.constprop.0
	.section	.text.startup,"ax",@progbits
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
	pushq	%rax
	pushq	%rax
	fstpt	(%rsp)
	call	hex
	flds	.LC9(%rip)
	pushq	%rax
	pushq	%rax
	fstpt	(%rsp)
	call	root
	fstpt	(%rsp)
	call	hex
	addq	$32, %rsp
	movl	$4, %edi
	movabsq	$-3228180212899171533, %rdx
	movabsq	$-8301034833169298227, %rsi
	pushq	$29670
	movabsq	$-8301034833169298227, %rcx
	movabsq	$-3334208383500317599, %rax
	pushq	%rax
	xorl	%eax, %eax
	pushq	$49152
	pushq	%rdx
	pushq	$16384
	pushq	%rcx
	pushq	$16383
	pushq	%rsi
	call	sum.constprop.0
	addq	$48, %rsp
	fstpt	(%rsp)
	call	hex
	call	pick.constprop.0
	pushq	%rdi
	pushq	%rdi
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
	flds	.LC14(%rip)
	imull	$10, %eax, %eax
	fld	%st(0)
	fstpt	16(%rsp)
	addl	%eax, %ecx
	fstpt	(%rsp)
	call	order
	popq	%r8
	popq	%r9
	addl	%eax, %ecx
	movl	%ecx, -16(%rbp)
	fildl	-16(%rbp)
	fstpt	(%rsp)
	call	hex
	pushq	%r10
	pushq	%r10
	fld1
	fstpt	(%rsp)
	flds	.LC1(%rip)
	fstpt	-16(%rbp)
	pushq	-8(%rbp)
	pushq	-16(%rbp)
	call	order
	popq	%r11
	popq	%rdx
	movl	%eax, -16(%rbp)
	fildl	-16(%rbp)
	fstpt	(%rsp)
	call	hex
	addq	$32, %rsp
	call	whole.constprop.0
	pushq	%rcx
	movq	%rax, -16(%rbp)
	fildq	-16(%rbp)
	pushq	%rcx
	fstpt	(%rsp)
	call	hex
	call	uwhole.constprop.0
	movq	%rax, -16(%rbp)
	fildq	-16(%rbp)
	testq	%rax, %rax
	jns	.L28
	fadds	.LC15(%rip)
.L28:
	pushq	%rsi
	pushq	%rsi
	fstpt	(%rsp)
	call	hex
	addq	$32, %rsp
	call	fromu.constprop.0
	pushq	%rdi
	pushq	%rdi
	fstpt	(%rsp)
	call	hex
	call	narrow.constprop.0
	pushq	%r8
	movsd	%xmm0, -16(%rbp)
	fldl	-16(%rbp)
	pushq	%r8
	fstpt	(%rsp)
	call	hex
	fldt	.LC17(%rip)
	popq	%r9
	popq	%r10
	fstpt	(%rsp)
	call	root
	fstpt	(%rsp)
	call	root
	fsubs	.LC16(%rip)
	fabs
	fstpt	(%rsp)
	call	hex
	popq	%r11
	popq	%rax
	movl	$1, %eax
	fld1
.L29:
	movl	%eax, -16(%rbp)
	incl	%eax
	fimull	-16(%rbp)
	cmpl	$200, %eax
	jne	.L29
	pushq	%rax
	pushq	%rax
	fstpt	(%rsp)
	call	hex
	popq	%rdx
	xorl	%eax, %eax
	popq	%rcx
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
.LC7:
	.long	858993459
	.long	-1288490189
	.long	16382
	.long	0
	.section	.rodata.cst4
	.align 4
.LC9:
	.long	1073741824
	.align 4
.LC14:
	.long	1077936128
	.align 4
.LC15:
	.long	1602224128
	.align 4
.LC16:
	.long	1088946176
	.section	.rodata.cst16
	.align 16
.LC17:
	.long	0
	.long	-1073741824
	.long	16384
	.long	0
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
