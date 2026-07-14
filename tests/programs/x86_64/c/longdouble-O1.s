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
	movq	%fs:40, %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
	fldt	64(%rsp)
	fstpt	(%rsp)
	movq	%rsp, %r8
	leaq	9(%rsp), %rcx
	leaq	16(%rsp), %rdx
	leaq	.LC0(%rip), %rdi
.L2:
	movzbl	(%rcx), %eax
	movl	%eax, %esi
	shrb	$4, %sil
	andl	$15, %esi
	movzbl	(%rdi,%rsi), %esi
	movb	%sil, (%rdx)
	andl	$15, %eax
	movzbl	(%rdi,%rax), %eax
	movb	%al, 1(%rdx)
	movq	%rcx, %rax
	subq	$1, %rcx
	addq	$2, %rdx
	cmpq	%r8, %rax
	jne	.L2
	movb	$10, 36(%rsp)
	movl	$1, %eax
	leaq	16(%rsp), %rsi
	movl	$21, %edx
	movq	%rax, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L6
	addq	$56, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L6:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE3:
	.size	hex, .-hex
	.type	poly, @function
poly:
.LFB4:
	.cfi_startproc
	fldt	8(%rsp)
	movl	%esi, %edx
	subl	$1, %edx
	js	.L10
	movslq	%edx, %rdx
	salq	$4, %rdx
	leaq	(%rdi,%rdx), %rax
	leaq	-16(%rdi,%rdx), %rdx
	leal	-1(%rsi), %ecx
	salq	$4, %rcx
	subq	%rcx, %rdx
	fldz
.L9:
	fmul	%st(1), %st
	fldt	(%rax)
	faddp	%st, %st(1)
	subq	$16, %rax
	cmpq	%rdx, %rax
	jne	.L9
	fstp	%st(1)
	ret
.L10:
	fstp	%st(0)
	fldz
	ret
	.cfi_endproc
.LFE4:
	.size	poly, .-poly
	.type	root, @function
root:
.LFB5:
	.cfi_startproc
	fldt	8(%rsp)
	fld	%st(0)
	movl	$40, %eax
	flds	.LC4(%rip)
.L13:
	fld	%st(2)
	fdiv	%st(2), %st
	faddp	%st, %st(2)
	fmul	%st, %st(1)
	subl	$1, %eax
	jne	.L13
	fstp	%st(0)
	fstp	%st(1)
	ret
	.cfi_endproc
.LFE5:
	.size	root, .-root
	.type	pick, @function
pick:
.LFB7:
	.cfi_startproc
	fldt	8(%rsp)
	fldt	24(%rsp)
	fcomi	%st(1), %st
	fcmovnbe	%st(1), %st
	fstp	%st(1)
	ret
	.cfi_endproc
.LFE7:
	.size	pick, .-pick
	.type	order, @function
order:
.LFB8:
	.cfi_startproc
	fldt	8(%rsp)
	fldt	24(%rsp)
	fcomi	%st(1), %st
	ja	.L22
	fxch	%st(1)
	movl	$1, %eax
	fcomi	%st(1), %st
	ja	.L24
	fucomip	%st(1), %st
	fstp	%st(0)
	setp	%al
	movzbl	%al, %eax
	movl	$1, %edx
	cmovne	%edx, %eax
	addl	%eax, %eax
	ret
.L22:
	fstp	%st(0)
	fstp	%st(0)
	movl	$-1, %eax
	jmp	.L20
.L24:
	fstp	%st(0)
	fstp	%st(0)
.L20:
	ret
	.cfi_endproc
.LFE8:
	.size	order, .-order
	.type	whole, @function
whole:
.LFB9:
	.cfi_startproc
	fnstcw	-10(%rsp)
	movzwl	-10(%rsp), %eax
	orb	$12, %ah
	movw	%ax, -12(%rsp)
	fldt	8(%rsp)
	fldcw	-12(%rsp)
	fistpq	-24(%rsp)
	fldcw	-10(%rsp)
	movq	-24(%rsp), %rax
	ret
	.cfi_endproc
.LFE9:
	.size	whole, .-whole
	.type	uwhole, @function
uwhole:
.LFB10:
	.cfi_startproc
	flds	.LC5(%rip)
	fldt	8(%rsp)
	fcomi	%st(1), %st
	fstp	%st(1)
	jnb	.L27
	fnstcw	-10(%rsp)
	movzwl	-10(%rsp), %eax
	orb	$12, %ah
	movw	%ax, -12(%rsp)
	fldcw	-12(%rsp)
	fistpq	-24(%rsp)
	fldcw	-10(%rsp)
	movq	-24(%rsp), %rax
	ret
.L27:
	fsubs	.LC5(%rip)
	fnstcw	-10(%rsp)
	movzwl	-10(%rsp), %eax
	orb	$12, %ah
	movw	%ax, -12(%rsp)
	fldcw	-12(%rsp)
	fistpq	-24(%rsp)
	fldcw	-10(%rsp)
	movq	-24(%rsp), %rax
	btcq	$63, %rax
	ret
	.cfi_endproc
.LFE10:
	.size	uwhole, .-uwhole
	.type	fromu, @function
fromu:
.LFB11:
	.cfi_startproc
	movq	%rdi, -16(%rsp)
	fildq	-16(%rsp)
	testq	%rdi, %rdi
	js	.L32
.L31:
	ret
.L32:
	fadds	.LC6(%rip)
	ret
	.cfi_endproc
.LFE11:
	.size	fromu, .-fromu
	.type	narrow, @function
narrow:
.LFB12:
	.cfi_startproc
	fldt	8(%rsp)
	fstpl	-16(%rsp)
	movsd	-16(%rsp), %xmm0
	ret
	.cfi_endproc
.LFE12:
	.size	narrow, .-narrow
	.type	sum, @function
sum:
.LFB6:
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	leaq	48(%rsp), %rax
	movq	%rax, 8(%rsp)
	testl	%edi, %edi
	je	.L38
	leal	-1(%rdi), %edx
	fldz
.L36:
	movq	8(%rsp), %rax
	addq	$15, %rax
	andq	$-16, %rax
	leaq	16(%rax), %rcx
	movq	%rcx, 8(%rsp)
	fldt	(%rax)
	faddp	%st, %st(1)
	subl	$1, %edx
	cmpl	$-1, %edx
	jne	.L36
.L34:
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L41
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L38:
	.cfi_restore_state
	fldz
	jmp	.L34
.L41:
	fstp	%st(0)
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE6:
	.size	sum, .-sum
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
	pushq	%rbx
	subq	$24, %rsp
	.cfi_offset 3, -24
	pushq	$16382
	pushq	$858993459
	movl	$-1288490189, 4(%rsp)
	movl	$5, %esi
	leaq	c.0(%rip), %rdi
	call	poly
	fstpt	(%rsp)
	call	hex
	flds	.LC9(%rip)
	fstpt	-32(%rbp)
	pushq	-24(%rbp)
	pushq	-32(%rbp)
	call	root
	fstpt	(%rsp)
	call	hex
	addq	$32, %rsp
	pushq	$29670
	pushq	$-27947935
	movl	$-776305885, 4(%rsp)
	pushq	$49152
	pushq	$858993459
	movl	$-751619277, 4(%rsp)
	pushq	$16384
	pushq	$-858993459
	movl	$-1932735284, 4(%rsp)
	pushq	$16383
	pushq	$-858993459
	movl	$-1932735284, 4(%rsp)
	movl	$4, %edi
	movl	$0, %eax
	call	sum
	addq	$48, %rsp
	fstpt	(%rsp)
	call	hex
	flds	.LC14(%rip)
	fstpt	-32(%rbp)
	pushq	-24(%rbp)
	pushq	-32(%rbp)
	flds	.LC15(%rip)
	fstpt	-32(%rbp)
	pushq	-24(%rbp)
	pushq	-32(%rbp)
	call	pick
	addq	$16, %rsp
	fstpt	(%rsp)
	call	hex
	addq	$32, %rsp
	flds	.LC9(%rip)
	fstpt	-32(%rbp)
	pushq	-24(%rbp)
	pushq	-32(%rbp)
	fld1
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	call	order
	addq	$16, %rsp
	movl	%eax, %ebx
	fld1
	fstpt	(%rsp)
	pushq	-24(%rbp)
	pushq	-32(%rbp)
	call	order
	imull	$100, %ebx, %ebx
	leal	(%rax,%rax,4), %eax
	leal	(%rbx,%rax,2), %ebx
	flds	.LC16(%rip)
	fld	%st(0)
	fstpt	16(%rsp)
	fstpt	(%rsp)
	call	order
	addq	$16, %rsp
	addl	%eax, %ebx
	movl	%ebx, -32(%rbp)
	fildl	-32(%rbp)
	fstpt	(%rsp)
	call	hex
	fld1
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	flds	.LC1(%rip)
	fstpt	-32(%rbp)
	pushq	-24(%rbp)
	pushq	-32(%rbp)
	call	order
	addq	$16, %rsp
	movl	%eax, -32(%rbp)
	fildl	-32(%rbp)
	fstpt	(%rsp)
	call	hex
	addq	$32, %rsp
	fldl	.LC17(%rip)
	fstpt	-32(%rbp)
	pushq	-24(%rbp)
	pushq	-32(%rbp)
	call	whole
	movq	%rax, -32(%rbp)
	fildq	-32(%rbp)
	fstpt	(%rsp)
	call	hex
	fldl	.LC18(%rip)
	fstpt	-32(%rbp)
	pushq	-24(%rbp)
	pushq	-32(%rbp)
	call	uwhole
	addq	$16, %rsp
	movq	%rax, -32(%rbp)
	fildq	-32(%rbp)
	testq	%rax, %rax
	js	.L47
.L43:
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	call	hex
	addq	$32, %rsp
	movq	$-11, %rdi
	call	fromu
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	call	hex
	pushq	$16381
	pushq	$-1431655765
	movl	$-1431655766, 4(%rsp)
	call	narrow
	movsd	%xmm0, -32(%rbp)
	fldl	-32(%rbp)
	fstpt	(%rsp)
	call	hex
	addq	$32, %rsp
	flds	.LC16(%rip)
	fstpt	-32(%rbp)
	pushq	-24(%rbp)
	pushq	-32(%rbp)
	call	root
	fstpt	(%rsp)
	call	root
	fsubs	.LC20(%rip)
	fabs
	fstpt	(%rsp)
	call	hex
	addq	$16, %rsp
	movl	$1, %eax
	fld1
.L44:
	movl	%eax, -32(%rbp)
	fildl	-32(%rbp)
	fmulp	%st, %st(1)
	addl	$1, %eax
	cmpl	$200, %eax
	jne	.L44
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	call	hex
	addq	$16, %rsp
	movl	$0, %eax
	movq	-8(%rbp), %rbx
	leave
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
.L47:
	.cfi_restore_state
	fadds	.LC6(%rip)
	jmp	.L43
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
.LC4:
	.long	1056964608
	.align 4
.LC5:
	.long	1593835520
	.align 4
.LC6:
	.long	1602224128
	.align 4
.LC9:
	.long	1073741824
	.align 4
.LC14:
	.long	-1071644672
	.align 4
.LC15:
	.long	1069547520
	.align 4
.LC16:
	.long	1077936128
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC17:
	.long	-508690432
	.long	-1039728928
	.align 8
.LC18:
	.long	-1864770688
	.long	1139410262
	.section	.rodata.cst4
	.align 4
.LC20:
	.long	1088946176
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
