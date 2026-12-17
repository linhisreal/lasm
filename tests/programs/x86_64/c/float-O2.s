# exit: 4
	.file	"float.c"
	.text
	.p2align 4
	.type	print_num, @function
print_num:
.LFB2:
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
.LFE2:
	.size	print_num, .-print_num
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB6:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	xorl	%eax, %eax
	pxor	%xmm1, %xmm1
	leaq	dv(%rip), %rbx
	.p2align 4,,10
	.p2align 3
.L9:
	movslq	%eax, %rdx
	addl	$1, %eax
	movsd	(%rbx,%rdx,8), %xmm0
	movsd	(%rbx,%rdx,8), %xmm2
	mulsd	%xmm2, %xmm0
	addsd	%xmm0, %xmm1
	cmpl	$5, %eax
	jne	.L9
	movq	%xmm1, %rdi
	call	print_num
	movss	.LC2(%rip), %xmm2
	xorl	%eax, %eax
	pxor	%xmm1, %xmm1
	leaq	fv(%rip), %rcx
.L10:
	movslq	%eax, %rdx
	addl	$1, %eax
	movss	(%rcx,%rdx,4), %xmm0
	divss	%xmm2, %xmm0
	addss	%xmm0, %xmm1
	cmpl	$4, %eax
	jne	.L10
	movd	%xmm1, %edi
	call	print_num
	movsd	16+dv(%rip), %xmm1
	movapd	%xmm1, %xmm0
	addsd	%xmm1, %xmm0
	subsd	.LC3(%rip), %xmm0
	mulsd	%xmm1, %xmm0
	addsd	.LC4(%rip), %xmm0
	divsd	.LC5(%rip), %xmm0
	movq	%xmm0, %rdi
	call	print_num
	movsd	24+dv(%rip), %xmm0
	pxor	%xmm1, %xmm1
	ucomisd	%xmm0, %xmm1
	ja	.L32
	sqrtsd	%xmm0, %xmm0
.L13:
	movq	%xmm0, %rdi
	call	print_num
	movss	4+fv(%rip), %xmm0
	pxor	%xmm1, %xmm1
	ucomiss	%xmm0, %xmm1
	ja	.L33
	sqrtss	%xmm0, %xmm0
.L16:
	movd	%xmm0, %edi
	call	print_num
	movsd	8+dv(%rip), %xmm0
	andpd	.LC6(%rip), %xmm0
	movq	%xmm0, %rdi
	call	print_num
	movsd	8+dv(%rip), %xmm0
	movsd	dv(%rip), %xmm1
	call	fmin@PLT
	movq	%xmm0, %rdi
	call	print_num
	movsd	8+dv(%rip), %xmm0
	movsd	dv(%rip), %xmm1
	call	fmax@PLT
	movq	%xmm0, %rdi
	call	print_num
	movsd	24+dv(%rip), %xmm0
	divsd	.LC3(%rip), %xmm0
	cvttsd2siq	%xmm0, %rdi
	call	print_num
	movss	8+fv(%rip), %xmm0
	cvttss2siq	%xmm0, %rdi
	call	print_num
	movss	4+fv(%rip), %xmm0
	cvttss2sil	%xmm0, %edi
	movl	%edi, %edi
	call	print_num
	movq	iv(%rip), %rax
	pxor	%xmm3, %xmm3
	cvtsi2sdq	%rax, %xmm3
	movq	%xmm3, %rdi
	call	print_num
	movq	8+iv(%rip), %rax
	pxor	%xmm0, %xmm0
	cvtsi2ssq	%rax, %xmm0
	movd	%xmm0, %edi
	call	print_num
	movq	16+iv(%rip), %rax
	pxor	%xmm4, %xmm4
	cvtsi2sdq	%rax, %xmm4
	movq	%xmm4, %rdi
	call	print_num
	movss	fv(%rip), %xmm0
	pxor	%xmm5, %xmm5
	cvtss2sd	%xmm0, %xmm5
	movq	%xmm5, %rdi
	call	print_num
	movsd	16+dv(%rip), %xmm0
	cvtsd2ss	%xmm0, %xmm0
	movd	%xmm0, %edi
	call	print_num
	xorl	%eax, %eax
	leaq	scaled(%rip), %rdx
	.p2align 4,,10
	.p2align 3
.L17:
	pxor	%xmm0, %xmm0
	movsd	(%rbx), %xmm2
	movsd	32+dv(%rip), %xmm1
	cvtsi2sdl	%eax, %xmm0
	mulsd	%xmm2, %xmm0
	addsd	%xmm1, %xmm0
	movsd	%xmm0, (%rdx,%rax,8)
	addq	$1, %rax
	cmpq	$8, %rax
	jne	.L17
	movq	56+scaled(%rip), %rdi
	call	print_num
	movsd	.LC7(%rip), %xmm1
	xorl	%edx, %edx
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L20:
	movslq	%edx, %rcx
	movsd	(%rbx,%rcx,8), %xmm0
	xorl	%ecx, %ecx
	comisd	%xmm1, %xmm0
	seta	%cl
	addl	$1, %edx
	addl	%ecx, %eax
	cmpl	$6, %edx
	jne	.L20
	movsd	40+dv(%rip), %xmm0
	movsd	40+dv(%rip), %xmm1
	divsd	%xmm1, %xmm0
	ucomisd	%xmm0, %xmm0
	jnp	.L34
	addl	$1, %eax
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L34:
	.cfi_restore_state
	addl	$10, %eax
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L32:
	.cfi_restore_state
	call	sqrt@PLT
	jmp	.L13
.L33:
	call	sqrtf@PLT
	jmp	.L16
	.cfi_endproc
.LFE6:
	.size	main, .-main
	.local	scaled
	.comm	scaled,64,32
	.data
	.align 16
	.type	iv, @object
	.size	iv, 24
iv:
	.quad	-7
	.quad	9007199254740993
	.quad	123456789
	.align 16
	.type	fv, @object
	.size	fv, 16
fv:
	.long	1036831949
	.long	1075838976
	.long	-1057488896
	.long	981668463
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
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC2:
	.long	1077936128
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC3:
	.long	0
	.long	1074266112
	.align 8
.LC4:
	.long	0
	.long	1071644672
	.align 8
.LC5:
	.long	0
	.long	1075576832
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC6:
	.long	-1
	.long	2147483647
	.long	0
	.long	0
	.section	.rodata.cst8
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
