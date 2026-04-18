# exit: 4
	.file	"float.c"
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
	.type	print_num, @function
print_num:
.LFB2:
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
.LFE2:
	.size	print_num, .-print_num
	.data
	.align 32
	.type	dv, @object
	.size	dv, 48
dv:
	.long	0
	.long	1073217536
	.long	0
	.long	-1073610752
	.long	-1717986918
	.long	1069128089
	.long	536870912
	.long	1107468383
	.long	0
	.long	1074266112
	.long	0
	.long	0
	.align 16
	.type	fv, @object
	.size	fv, 16
fv:
	.long	1036831949
	.long	1075838976
	.long	-1057488896
	.long	981668463
	.align 16
	.type	iv, @object
	.size	iv, 24
iv:
	.quad	-7
	.quad	9007199254740993
	.quad	123456789
	.text
	.type	bits, @function
bits:
.LFB3:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movsd	%xmm0, -24(%rbp)
	movsd	-24(%rbp), %xmm0
	movsd	%xmm0, -8(%rbp)
	movq	-8(%rbp), %rax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE3:
	.size	bits, .-bits
	.type	fbits, @function
fbits:
.LFB4:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movss	%xmm0, -20(%rbp)
	movss	-20(%rbp), %xmm0
	movss	%xmm0, -4(%rbp)
	movl	-4(%rbp), %eax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4:
	.size	fbits, .-fbits
	.type	poly, @function
poly:
.LFB5:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movsd	%xmm0, -8(%rbp)
	movsd	-8(%rbp), %xmm0
	addsd	%xmm0, %xmm0
	movsd	.LC0(%rip), %xmm1
	subsd	%xmm1, %xmm0
	movapd	%xmm0, %xmm1
	mulsd	-8(%rbp), %xmm1
	movsd	.LC1(%rip), %xmm0
	addsd	%xmm1, %xmm0
	movsd	.LC2(%rip), %xmm1
	divsd	%xmm1, %xmm0
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE5:
	.size	poly, .-poly
	.local	scaled
	.comm	scaled,64,32
	.globl	main
	.type	main, @function
main:
.LFB6:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$48, %rsp
	pxor	%xmm0, %xmm0
	movsd	%xmm0, -16(%rbp)
	movl	$0, -40(%rbp)
	jmp	.L14
.L15:
	movl	-40(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	dv(%rip), %rax
	movsd	(%rdx,%rax), %xmm1
	movl	-40(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	dv(%rip), %rax
	movsd	(%rdx,%rax), %xmm0
	mulsd	%xmm1, %xmm0
	movsd	-16(%rbp), %xmm1
	addsd	%xmm1, %xmm0
	movsd	%xmm0, -16(%rbp)
	addl	$1, -40(%rbp)
.L14:
	cmpl	$4, -40(%rbp)
	jle	.L15
	movq	-16(%rbp), %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rdi
	call	print_num
	pxor	%xmm0, %xmm0
	movss	%xmm0, -36(%rbp)
	movl	$0, -32(%rbp)
	jmp	.L16
.L17:
	movl	-32(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	fv(%rip), %rax
	movss	(%rdx,%rax), %xmm0
	movss	.LC5(%rip), %xmm1
	divss	%xmm1, %xmm0
	movss	-36(%rbp), %xmm1
	addss	%xmm1, %xmm0
	movss	%xmm0, -36(%rbp)
	addl	$1, -32(%rbp)
.L16:
	cmpl	$3, -32(%rbp)
	jle	.L17
	movl	-36(%rbp), %eax
	movd	%eax, %xmm0
	call	fbits
	movl	%eax, %eax
	movq	%rax, %rdi
	call	print_num
	movq	16+dv(%rip), %rax
	movq	%rax, %xmm0
	call	poly
	movq	%xmm0, %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rdi
	call	print_num
	movq	24+dv(%rip), %rax
	movq	%rax, %xmm0
	call	sqrt@PLT
	movq	%xmm0, %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rdi
	call	print_num
	movl	4+fv(%rip), %eax
	movd	%eax, %xmm0
	call	sqrtf@PLT
	movd	%xmm0, %eax
	movd	%eax, %xmm0
	call	fbits
	movl	%eax, %eax
	movq	%rax, %rdi
	call	print_num
	movsd	8+dv(%rip), %xmm0
	movq	.LC6(%rip), %xmm1
	andpd	%xmm1, %xmm0
	movq	%xmm0, %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rdi
	call	print_num
	movq	8+dv(%rip), %rax
	movsd	dv(%rip), %xmm0
	movapd	%xmm0, %xmm1
	movq	%rax, %xmm0
	call	fmin@PLT
	movq	%xmm0, %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rdi
	call	print_num
	movq	8+dv(%rip), %rax
	movsd	dv(%rip), %xmm0
	movapd	%xmm0, %xmm1
	movq	%rax, %xmm0
	call	fmax@PLT
	movq	%xmm0, %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rdi
	call	print_num
	movsd	24+dv(%rip), %xmm0
	movsd	.LC0(%rip), %xmm1
	divsd	%xmm1, %xmm0
	cvttsd2siq	%xmm0, %rax
	movq	%rax, %rdi
	call	print_num
	movss	8+fv(%rip), %xmm0
	cvttss2siq	%xmm0, %rax
	movq	%rax, %rdi
	call	print_num
	movss	4+fv(%rip), %xmm0
	cvttss2sil	%xmm0, %eax
	movl	%eax, %eax
	movq	%rax, %rdi
	call	print_num
	movq	iv(%rip), %rax
	pxor	%xmm2, %xmm2
	cvtsi2sdq	%rax, %xmm2
	movq	%xmm2, %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rdi
	call	print_num
	movq	8+iv(%rip), %rax
	pxor	%xmm3, %xmm3
	cvtsi2ssq	%rax, %xmm3
	movd	%xmm3, %eax
	movd	%eax, %xmm0
	call	fbits
	movl	%eax, %eax
	movq	%rax, %rdi
	call	print_num
	movq	16+iv(%rip), %rax
	pxor	%xmm4, %xmm4
	cvtsi2sdq	%rax, %xmm4
	movq	%xmm4, %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rdi
	call	print_num
	movss	fv(%rip), %xmm0
	pxor	%xmm5, %xmm5
	cvtss2sd	%xmm0, %xmm5
	movq	%xmm5, %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rdi
	call	print_num
	movsd	16+dv(%rip), %xmm0
	pxor	%xmm6, %xmm6
	cvtsd2ss	%xmm0, %xmm6
	movd	%xmm6, %eax
	movd	%eax, %xmm0
	call	fbits
	movl	%eax, %eax
	movq	%rax, %rdi
	call	print_num
	movl	$0, -28(%rbp)
	jmp	.L18
.L19:
	pxor	%xmm1, %xmm1
	cvtsi2sdl	-28(%rbp), %xmm1
	movsd	dv(%rip), %xmm0
	mulsd	%xmm0, %xmm1
	movsd	32+dv(%rip), %xmm0
	addsd	%xmm1, %xmm0
	movl	-28(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	scaled(%rip), %rax
	movsd	%xmm0, (%rdx,%rax)
	addl	$1, -28(%rbp)
.L18:
	cmpl	$7, -28(%rbp)
	jle	.L19
	movq	56+scaled(%rip), %rax
	movq	%rax, %xmm0
	call	bits
	movq	%rax, %rdi
	call	print_num
	movl	$0, -24(%rbp)
	movl	$0, -20(%rbp)
	jmp	.L20
.L23:
	movl	-20(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	dv(%rip), %rax
	movsd	(%rdx,%rax), %xmm0
	movsd	.LC7(%rip), %xmm1
	comisd	%xmm1, %xmm0
	jbe	.L21
	addl	$1, -24(%rbp)
.L21:
	addl	$1, -20(%rbp)
.L20:
	cmpl	$5, -20(%rbp)
	jle	.L23
	movsd	40+dv(%rip), %xmm0
	movsd	40+dv(%rip), %xmm1
	divsd	%xmm1, %xmm0
	movsd	%xmm0, -8(%rbp)
	movsd	-8(%rbp), %xmm0
	ucomisd	-8(%rbp), %xmm0
	jnp	.L24
	addl	$1, -24(%rbp)
.L24:
	movsd	-8(%rbp), %xmm0
	pxor	%xmm1, %xmm1
	comisd	%xmm1, %xmm0
	ja	.L26
	pxor	%xmm0, %xmm0
	comisd	-8(%rbp), %xmm0
	ja	.L26
	pxor	%xmm0, %xmm0
	ucomisd	-8(%rbp), %xmm0
	jp	.L27
	pxor	%xmm0, %xmm0
	ucomisd	-8(%rbp), %xmm0
	jne	.L27
.L26:
	addl	$10, -24(%rbp)
.L27:
	movl	-24(%rbp), %eax
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6:
	.size	main, .-main
	.section	.rodata
	.align 8
.LC0:
	.long	0
	.long	1074266112
	.align 8
.LC1:
	.long	0
	.long	1071644672
	.align 8
.LC2:
	.long	0
	.long	1075576832
	.align 4
.LC5:
	.long	1077936128
	.align 16
.LC6:
	.long	-1
	.long	2147483647
	.long	0
	.long	0
	.align 8
.LC7:
	.long	0
	.long	1072693248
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
