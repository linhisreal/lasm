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
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	leaq	.LC0(%rip), %rdx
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
	subq	$72, %rsp
	.cfi_def_cfa_offset 128
	movq	128(%rsp), %rcx
	movq	136(%rsp), %rsi
	movq	%fs:40, %rax
	movq	%rax, 56(%rsp)
	xorl	%eax, %eax
	movq	%rcx, %r10
	movq	%rsi, %rax
	movq	%rcx, %rdi
	movq	%rcx, %r13
	shrq	$40, %r10
	movzbl	%ah, %eax
	shrq	$32, %rdi
	movq	%rcx, %r8
	movl	%r10d, %r11d
	movq	%rax, %r9
	movq	%rcx, %rax
	andl	$15, %r10d
	shrb	$4, %r11b
	shrq	$48, %rax
	movq	%r10, 16(%rsp)
	movl	%r9d, %ebp
	movq	%r11, %rbx
	movl	%edi, %r11d
	movl	%eax, %r15d
	andl	$15, %eax
	shrb	$4, %r11b
	shrb	$4, %r15b
	movzbl	(%rdx,%rax), %eax
	andl	$15, %ebx
	movl	%r11d, %r10d
	andl	$15, %r15d
	shrq	$16, %r8
	movq	%rbx, (%rsp)
	movq	%r10, %r11
	movzbl	(%rdx,%r15), %r15d
	shrq	$56, %r13
	movl	%esi, %r12d
	andl	$15, %r11d
	andl	$15, %r13d
	movl	%r8d, %ebx
	salq	$8, %rax
	movq	%r11, 24(%rsp)
	movq	%rcx, %r11
	movzbl	(%rdx,%r13), %r13d
	movq	%rcx, %r14
	shrb	$4, %bpl
	shrb	$4, %r12b
	movl	%ecx, %r10d
	orq	%r15, %rax
	shrq	$24, %r11
	shrb	$4, %bl
	andl	$15, %ebp
	andl	$15, %r9d
	andl	$15, %r12d
	andl	$15, %esi
	shrq	$60, %r14
	andl	$15, %r11d
	shrl	$28, %r10d
	andl	$15, %ebx
	andl	$15, %r8d
	andl	$15, %edi
	salq	$8, %rax
	orq	%r13, %rax
	movzbl	(%rdx,%r14), %r13d
	salq	$8, %rax
	orq	%r13, %rax
	movzbl	(%rdx,%rsi), %r13d
	salq	$8, %rax
	movq	%rax, %rsi
	movzbl	(%rdx,%r12), %eax
	orq	%r13, %rsi
	salq	$8, %rsi
	orq	%rax, %rsi
	movzbl	(%rdx,%r9), %eax
	movzbl	(%rdx,%rbp), %r9d
	salq	$8, %rsi
	orq	%rax, %rsi
	movzbl	(%rdx,%r8), %eax
	movzbl	(%rdx,%rbx), %r8d
	salq	$8, %rsi
	salq	$8, %rax
	orq	%r9, %rsi
	orq	%r8, %rax
	movzbl	(%rdx,%r11), %r8d
	salq	$8, %rax
	orq	%r8, %rax
	movzbl	(%rdx,%r10), %r8d
	movzbl	(%rdx,%rdi), %edi
	movb	$10, 52(%rsp)
	salq	$8, %rax
	movq	24(%rsp), %r11
	movq	16(%rsp), %r10
	orq	%r8, %rax
	movq	(%rsp), %rbx
	movl	%ecx, %r8d
	movq	%rsi, (%rsp)
	salq	$8, %rax
	shrb	$4, %r8b
	orq	%rdi, %rax
	movzbl	(%rdx,%r11), %edi
	andl	$15, %r8d
	salq	$8, %rax
	orq	%rdi, %rax
	movzbl	(%rdx,%r10), %edi
	salq	$8, %rax
	orq	%rdi, %rax
	movzbl	(%rdx,%rbx), %edi
	salq	$8, %rax
	orq	%rdi, %rax
	movq	%rax, 8(%rsp)
	movzbl	%ch, %eax
	andl	$15, %ecx
	movdqa	(%rsp), %xmm0
	movl	%eax, %edi
	movq	%rax, %rsi
	movzbl	(%rdx,%rcx), %eax
	movzbl	(%rdx,%r8), %ecx
	shrb	$4, %dil
	andl	$15, %esi
	movaps	%xmm0, 32(%rsp)
	andl	$15, %edi
	sall	$8, %eax
	orl	%ecx, %eax
	movzbl	(%rdx,%rsi), %ecx
	movzbl	(%rdx,%rdi), %edx
	leaq	32(%rsp), %rsi
	sall	$8, %eax
	orl	%ecx, %eax
	sall	$8, %eax
	orl	%edx, %eax
	movl	$21, %edx
	movl	%eax, 48(%rsp)
	movl	$1, %eax
	movq	%rax, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	56(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L5
	addq	$72, %rsp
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
.L5:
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
	flds	.LC1(%rip)
	.p2align 4,,10
	.p2align 3
.L7:
	fld	%st(2)
	fdiv	%st(2), %st
	faddp	%st, %st(2)
	fmul	%st, %st(1)
	subl	$1, %eax
	jne	.L7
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
	ja	.L11
	fxch	%st(1)
	fcomi	%st(1), %st
	movl	$1, %eax
	jbe	.L13
	fstp	%st(0)
	fstp	%st(0)
	ret
.L13:
	xorl	%edx, %edx
	fucomip	%st(1), %st
	fstp	%st(0)
	setp	%dl
	cmove	%edx, %eax
	addl	%eax, %eax
	ret
.L11:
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
	jne	.L22
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L22:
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
	fldt	.LC8(%rip)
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
	flds	.LC2(%rip)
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
	jns	.L25
	fadds	.LC16(%rip)
.L25:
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
.L26:
	movl	%eax, -16(%rbp)
	fildl	-16(%rbp)
	addl	$1, %eax
	fmulp	%st, %st(1)
	cmpl	$200, %eax
	jne	.L26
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
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC1:
	.long	1056964608
	.align 4
.LC2:
	.long	2143289344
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
	.long	1439902102
	.long	-963776345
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
