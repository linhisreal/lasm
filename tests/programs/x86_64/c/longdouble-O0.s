	.file	"longdouble.c"
	.text
	.type	sys3, @function
sys3:
.LFB0:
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
.LFE0:
	.size	sys3, .-sys3
	.type	print, @function
print:
.LFB1:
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
.LFE1:
	.size	print, .-print
	.section	.rodata
.LC0:
	.string	"0123456789abcdef"
	.text
	.type	hex, @function
hex:
.LFB3:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$64, %rsp
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	fldt	16(%rbp)
	fstpt	-48(%rbp)
	movl	$0, -52(%rbp)
	jmp	.L5
.L6:
	movl	$9, %eax
	subl	-52(%rbp), %eax
	cltq
	movzbl	-48(%rbp,%rax), %eax
	shrb	$4, %al
	movzbl	%al, %eax
	movl	-52(%rbp), %edx
	leal	(%rdx,%rdx), %ecx
	cltq
	leaq	.LC0(%rip), %rdx
	movzbl	(%rax,%rdx), %edx
	movslq	%ecx, %rax
	movb	%dl, -32(%rbp,%rax)
	movl	$9, %eax
	subl	-52(%rbp), %eax
	cltq
	movzbl	-48(%rbp,%rax), %eax
	movzbl	%al, %eax
	andl	$15, %eax
	movl	%eax, %edx
	movl	-52(%rbp), %eax
	addl	%eax, %eax
	leal	1(%rax), %ecx
	movslq	%edx, %rax
	leaq	.LC0(%rip), %rdx
	movzbl	(%rax,%rdx), %edx
	movslq	%ecx, %rax
	movb	%dl, -32(%rbp,%rax)
	addl	$1, -52(%rbp)
.L5:
	cmpl	$9, -52(%rbp)
	jle	.L6
	movb	$10, -12(%rbp)
	leaq	-32(%rbp), %rax
	movl	$21, %esi
	movq	%rax, %rdi
	call	print
	nop
	movq	-8(%rbp), %rax
	subq	%fs:40, %rax
	je	.L7
	call	__stack_chk_fail@PLT
.L7:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE3:
	.size	hex, .-hex
	.type	poly, @function
poly:
.LFB4:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, -40(%rbp)
	movl	%esi, -44(%rbp)
	fldz
	fstpt	-16(%rbp)
	movl	-44(%rbp), %eax
	subl	$1, %eax
	movl	%eax, -20(%rbp)
	jmp	.L9
.L10:
	fldt	-16(%rbp)
	fldt	16(%rbp)
	fmulp	%st, %st(1)
	movl	-20(%rbp), %eax
	cltq
	salq	$4, %rax
	movq	%rax, %rdx
	movq	-40(%rbp), %rax
	addq	%rdx, %rax
	fldt	(%rax)
	faddp	%st, %st(1)
	fstpt	-16(%rbp)
	subl	$1, -20(%rbp)
.L9:
	cmpl	$0, -20(%rbp)
	jns	.L10
	fldt	-16(%rbp)
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4:
	.size	poly, .-poly
	.type	root, @function
root:
.LFB5:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	fldt	16(%rbp)
	fstpt	-16(%rbp)
	movl	$0, -20(%rbp)
	jmp	.L13
.L14:
	fldt	16(%rbp)
	fldt	-16(%rbp)
	fdivrp	%st, %st(1)
	fldt	-16(%rbp)
	faddp	%st, %st(1)
	fldt	.LC3(%rip)
	fdivrp	%st, %st(1)
	fstpt	-16(%rbp)
	addl	$1, -20(%rbp)
.L13:
	cmpl	$39, -20(%rbp)
	jle	.L14
	fldt	-16(%rbp)
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE5:
	.size	root, .-root
	.type	sum, @function
sum:
.LFB6:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$240, %rsp
	movl	%edi, -228(%rbp)
	movq	%rsi, -168(%rbp)
	movq	%rdx, -160(%rbp)
	movq	%rcx, -152(%rbp)
	movq	%r8, -144(%rbp)
	movq	%r9, -136(%rbp)
	testb	%al, %al
	je	.L17
	movaps	%xmm0, -128(%rbp)
	movaps	%xmm1, -112(%rbp)
	movaps	%xmm2, -96(%rbp)
	movaps	%xmm3, -80(%rbp)
	movaps	%xmm4, -64(%rbp)
	movaps	%xmm5, -48(%rbp)
	movaps	%xmm6, -32(%rbp)
	movaps	%xmm7, -16(%rbp)
.L17:
	movq	%fs:40, %rax
	movq	%rax, -184(%rbp)
	xorl	%eax, %eax
	fldz
	fstpt	-224(%rbp)
	movl	$8, -208(%rbp)
	movl	$48, -204(%rbp)
	leaq	16(%rbp), %rax
	movq	%rax, -200(%rbp)
	leaq	-176(%rbp), %rax
	movq	%rax, -192(%rbp)
	jmp	.L18
.L19:
	movq	-200(%rbp), %rax
	addq	$15, %rax
	andq	$-16, %rax
	leaq	16(%rax), %rdx
	movq	%rdx, -200(%rbp)
	fldt	(%rax)
	fldt	-224(%rbp)
	faddp	%st, %st(1)
	fstpt	-224(%rbp)
.L18:
	movl	-228(%rbp), %eax
	leal	-1(%rax), %edx
	movl	%edx, -228(%rbp)
	testl	%eax, %eax
	jne	.L19
	fldt	-224(%rbp)
	movq	-184(%rbp), %rax
	subq	%fs:40, %rax
	je	.L21
	fstp	%st(0)
	call	__stack_chk_fail@PLT
.L21:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6:
	.size	sum, .-sum
	.type	pick, @function
pick:
.LFB7:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	fldt	16(%rbp)
	fldt	32(%rbp)
	fcomip	%st(1), %st
	fstp	%st(0)
	jbe	.L28
	fldt	16(%rbp)
	jmp	.L26
.L28:
	fldt	32(%rbp)
.L26:
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE7:
	.size	pick, .-pick
	.type	order, @function
order:
.LFB8:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	fldt	16(%rbp)
	fldt	32(%rbp)
	fcomip	%st(1), %st
	fstp	%st(0)
	jbe	.L43
	movl	$-1, %eax
	jmp	.L39
.L43:
	fldt	32(%rbp)
	fldt	16(%rbp)
	fcomip	%st(1), %st
	fstp	%st(0)
	jbe	.L44
	movl	$1, %eax
	jmp	.L39
.L44:
	fldt	16(%rbp)
	fldt	32(%rbp)
	fucomip	%st(1), %st
	fstp	%st(0)
	jp	.L36
	fldt	16(%rbp)
	fldt	32(%rbp)
	fucomip	%st(1), %st
	fstp	%st(0)
	jne	.L36
	movl	$0, %eax
	jmp	.L39
.L36:
	movl	$2, %eax
.L39:
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE8:
	.size	order, .-order
	.type	whole, @function
whole:
.LFB9:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	fldt	16(%rbp)
	fnstcw	-2(%rbp)
	movzwl	-2(%rbp), %eax
	orb	$12, %ah
	movw	%ax, -4(%rbp)
	fldcw	-4(%rbp)
	fistpq	-16(%rbp)
	fldcw	-2(%rbp)
	movq	-16(%rbp), %rax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE9:
	.size	whole, .-whole
	.type	uwhole, @function
uwhole:
.LFB10:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	fldt	.LC4(%rip)
	fldt	16(%rbp)
	fcomip	%st(1), %st
	fstp	%st(0)
	jnb	.L48
	fldt	16(%rbp)
	fnstcw	-2(%rbp)
	movzwl	-2(%rbp), %eax
	orb	$12, %ah
	movw	%ax, -4(%rbp)
	fldcw	-4(%rbp)
	fistpq	-16(%rbp)
	fldcw	-2(%rbp)
	movq	-16(%rbp), %rdx
	jmp	.L49
.L48:
	fldt	16(%rbp)
	fldt	.LC4(%rip)
	fsubrp	%st, %st(1)
	fnstcw	-2(%rbp)
	movzwl	-2(%rbp), %eax
	orb	$12, %ah
	movw	%ax, -4(%rbp)
	fldcw	-4(%rbp)
	fistpq	-16(%rbp)
	fldcw	-2(%rbp)
	movq	-16(%rbp), %rdx
	movabsq	$-9223372036854775808, %rax
	xorq	%rax, %rdx
.L49:
	movq	%rdx, %rax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE10:
	.size	uwhole, .-uwhole
	.type	fromu, @function
fromu:
.LFB11:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, -8(%rbp)
	fildq	-8(%rbp)
	cmpq	$0, -8(%rbp)
	jns	.L53
	fldt	.LC5(%rip)
	faddp	%st, %st(1)
.L53:
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE11:
	.size	fromu, .-fromu
	.type	narrow, @function
narrow:
.LFB12:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	fldt	16(%rbp)
	fstpl	-8(%rbp)
	movsd	-8(%rbp), %xmm0
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE12:
	.size	narrow, .-narrow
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
	subq	$56, %rsp
	.cfi_offset 3, -24
	fld1
	fstpt	-32(%rbp)
	fldt	.LC7(%rip)
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	movl	$5, %esi
	leaq	c.0(%rip), %rax
	movq	%rax, %rdi
	call	poly
	addq	$16, %rsp
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	call	hex
	addq	$16, %rsp
	fldt	.LC3(%rip)
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	call	root
	addq	$16, %rsp
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	call	hex
	addq	$16, %rsp
	fldt	.LC8(%rip)
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	fldt	.LC9(%rip)
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	fldt	.LC10(%rip)
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	fldt	.LC11(%rip)
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	movl	$4, %edi
	movl	$0, %eax
	call	sum
	addq	$64, %rsp
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	call	hex
	addq	$16, %rsp
	fldt	.LC12(%rip)
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	fldt	.LC13(%rip)
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	call	pick
	addq	$32, %rsp
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	call	hex
	addq	$16, %rsp
	fldt	.LC3(%rip)
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	fld1
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	call	order
	addq	$32, %rsp
	imull	$100, %eax, %ebx
	fld1
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	fldt	.LC3(%rip)
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	call	order
	addq	$32, %rsp
	movl	%eax, %edx
	movl	%edx, %eax
	sall	$2, %eax
	addl	%edx, %eax
	addl	%eax, %eax
	addl	%eax, %ebx
	fldt	.LC14(%rip)
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	fldt	.LC14(%rip)
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	call	order
	addq	$32, %rsp
	addl	%ebx, %eax
	movl	%eax, -64(%rbp)
	fildl	-64(%rbp)
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	call	hex
	addq	$16, %rsp
	fld1
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	fldt	.LC15(%rip)
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	call	order
	addq	$32, %rsp
	movl	%eax, -64(%rbp)
	fildl	-64(%rbp)
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	call	hex
	addq	$16, %rsp
	fldt	.LC16(%rip)
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	call	whole
	addq	$16, %rsp
	movq	%rax, -64(%rbp)
	fildq	-64(%rbp)
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	call	hex
	addq	$16, %rsp
	fldt	.LC17(%rip)
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	call	uwhole
	addq	$16, %rsp
	movq	%rax, -64(%rbp)
	fildq	-64(%rbp)
	testq	%rax, %rax
	jns	.L57
	fldt	.LC5(%rip)
	faddp	%st, %st(1)
.L57:
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	call	hex
	addq	$16, %rsp
	movq	$-11, %rdi
	call	fromu
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	call	hex
	addq	$16, %rsp
	fldt	.LC18(%rip)
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	call	narrow
	addq	$16, %rsp
	movsd	%xmm0, -64(%rbp)
	fldl	-64(%rbp)
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	call	hex
	addq	$16, %rsp
	fldt	.LC14(%rip)
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	call	root
	addq	$16, %rsp
	leaq	-16(%rsp), %rsp
	fstpt	(%rsp)
	call	root
	addq	$16, %rsp
	fldt	.LC19(%rip)
	fsubrp	%st, %st(1)
	fabs
	fstpt	-64(%rbp)
	movq	-64(%rbp), %rax
	movl	-56(%rbp), %edx
	pushq	%rdx
	pushq	%rax
	call	hex
	addq	$16, %rsp
	movl	$1, -36(%rbp)
	jmp	.L58
.L59:
	fildl	-36(%rbp)
	fldt	-32(%rbp)
	fmulp	%st, %st(1)
	fstpt	-32(%rbp)
	addl	$1, -36(%rbp)
.L58:
	cmpl	$199, -36(%rbp)
	jle	.L59
	pushq	-24(%rbp)
	pushq	-32(%rbp)
	call	hex
	addq	$16, %rsp
	movl	$0, %eax
	movq	-8(%rbp), %rbx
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
	.align 16
.LC3:
	.long	0
	.long	-2147483648
	.long	16384
	.long	0
	.align 16
.LC4:
	.long	0
	.long	-2147483648
	.long	16446
	.long	0
	.align 16
.LC5:
	.long	0
	.long	-2147483648
	.long	16447
	.long	0
	.align 16
.LC7:
	.long	858993459
	.long	-1288490189
	.long	16382
	.long	0
	.align 16
.LC8:
	.long	-27947935
	.long	-776305885
	.long	29670
	.long	0
	.align 16
.LC9:
	.long	858993459
	.long	-751619277
	.long	49152
	.long	0
	.align 16
.LC10:
	.long	-858993459
	.long	-1932735284
	.long	16384
	.long	0
	.align 16
.LC11:
	.long	-858993459
	.long	-1932735284
	.long	16383
	.long	0
	.align 16
.LC12:
	.long	0
	.long	-1610612736
	.long	49152
	.long	0
	.align 16
.LC13:
	.long	0
	.long	-1073741824
	.long	16383
	.long	0
	.align 16
.LC14:
	.long	0
	.long	-1073741824
	.long	16384
	.long	0
	.align 16
.LC15:
	.long	0
	.long	-1073741824
	.long	32767
	.long	0
	.align 16
.LC16:
	.long	1879048192
	.long	-1208547571
	.long	49184
	.long	0
	.align 16
.LC17:
	.long	-824442880
	.long	-802507642
	.long	16446
	.long	0
	.align 16
.LC18:
	.long	-1431655765
	.long	-1431655766
	.long	16381
	.long	0
	.align 16
.LC19:
	.long	0
	.long	-402653184
	.long	16385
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
