	.file	"tiny.c"
	.text
	.type	next, @function
next:
.LFB27:
	.cfi_startproc
	vmovq	seed(%rip), %xmm1
	vpsllq	$13, %xmm1, %xmm0
	vpxor	%xmm1, %xmm0, %xmm0
	vpsrlq	$7, %xmm0, %xmm1
	vpxor	%xmm0, %xmm1, %xmm1
	vpsllq	$17, %xmm1, %xmm0
	vpxor	%xmm1, %xmm0, %xmm0
	vmovq	%xmm0, %rax
	vmovq	%xmm0, seed(%rip)
	ret
	.cfi_endproc
.LFE27:
	.size	next, .-next
	.type	wide, @function
wide:
.LFB28:
	.cfi_startproc
	pushq	%rdx
	.cfi_def_cfa_offset 16
	leaq	powers.1(%rip), %rdx
	call	next
	movq	%rax, %rcx
	shrq	$60, %rcx
	movswq	(%rdx,%rcx,2), %rdx
	movq	%rax, %rcx
	salq	$63, %rcx
	salq	$52, %rdx
	orq	%rcx, %rdx
	testb	$2, %al
	je	.L3
	call	next
	shrq	$12, %rax
	jmp	.L9
.L3:
	testb	$4, %al
	je	.L4
	shrq	$5, %rax
	andl	$7, %eax
.L9:
	orq	%rax, %rdx
.L4:
	vmovq	%rdx, %xmm0
	popq	%rax
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE28:
	.size	wide, .-wide
	.type	narrow, @function
narrow:
.LFB29:
	.cfi_startproc
	pushq	%rdx
	.cfi_def_cfa_offset 16
	leaq	powers.0(%rip), %rcx
	call	next
	movq	%rax, %rdx
	shrq	$60, %rdx
	movzbl	(%rcx,%rdx), %edx
	movl	%eax, %ecx
	sall	$31, %ecx
	sall	$23, %edx
	orl	%ecx, %edx
	testb	$2, %al
	je	.L12
	call	next
	shrq	$41, %rax
	jmp	.L18
.L12:
	testb	$4, %al
	je	.L13
	shrq	$5, %rax
	andl	$7, %eax
.L18:
	orl	%eax, %edx
.L13:
	vmovd	%edx, %xmm0
	popq	%rax
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE29:
	.size	narrow, .-narrow
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC2:
	.string	"%d %016llx\n"
.LC6:
	.string	"%g %g %g\n"
.LC9:
	.string	"%g %g\n"
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB32:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movl	$3000, %edi
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	leaq	sums(%rip), %rbx
.L26:
	call	wide
	vmovsd	%xmm0, %xmm0, %xmm3
	call	wide
	vmovsd	%xmm0, %xmm0, %xmm4
	call	wide
	vaddsd	%xmm4, %xmm3, %xmm6
	vsubsd	%xmm4, %xmm3, %xmm7
	vxorpd	%xmm1, %xmm1, %xmm1
	imulq	$31, (%rbx), %rax
	vmovq	%xmm6, %rdx
	vmulsd	%xmm4, %xmm3, %xmm6
	addq	%rdx, %rax
	vmovq	%xmm7, %rdx
	movq	%rax, (%rbx)
	imulq	$31, 8+sums(%rip), %rax
	addq	%rdx, %rax
	movq	%rax, 8+sums(%rip)
	imulq	$31, 16+sums(%rip), %rax
	vmovq	%xmm6, %rdx
	addq	%rdx, %rax
	vucomisd	%xmm1, %xmm4
	movq	%rax, 16+sums(%rip)
	jp	.L28
	je	.L20
.L28:
	vdivsd	%xmm4, %xmm3, %xmm7
	imulq	$31, 24+sums(%rip), %rax
	vmovq	%xmm7, %rdx
	addq	%rdx, %rax
	movq	%rax, 24+sums(%rip)
.L20:
	vfmadd231sd	%xmm4, %xmm3, %xmm0
	imulq	$31, 32+sums(%rip), %rax
	imulq	$31, 40+sums(%rip), %rsi
	vmovq	%xmm0, %rcx
	vcvtsd2ss	%xmm3, %xmm3, %xmm0
	addq	%rcx, %rax
	movq	%rax, 32+sums(%rip)
	vmovd	%xmm0, %eax
	addq	%rax, %rsi
	movq	%rsi, 40+sums(%rip)
	call	narrow
	vmovaps	%xmm0, %xmm2
	call	narrow
	vmovaps	%xmm0, %xmm5
	call	narrow
	vaddss	%xmm5, %xmm2, %xmm1
	imulq	$31, 48+sums(%rip), %rax
	vmovd	%xmm1, %edx
	vmulss	%xmm5, %xmm2, %xmm1
	addq	%rdx, %rax
	imulq	$31, 56+sums(%rip), %rdx
	movq	%rax, 48+sums(%rip)
	vsubss	%xmm0, %xmm1, %xmm1
	vmovd	%xmm1, %eax
	vxorps	%xmm1, %xmm1, %xmm1
	addq	%rdx, %rax
	vucomiss	%xmm1, %xmm5
	movq	%rax, 56+sums(%rip)
	jp	.L29
	je	.L22
.L29:
	vdivss	%xmm5, %xmm2, %xmm1
	imulq	$31, 64+sums(%rip), %rax
	vmovd	%xmm1, %edx
	addq	%rdx, %rax
	movq	%rax, 64+sums(%rip)
.L22:
	vfnmadd132ss	%xmm5, %xmm0, %xmm2
	imulq	$31, 72+sums(%rip), %rdx
	vmovd	%xmm2, %eax
	addq	%rdx, %rax
	vcomisd	%xmm3, %xmm4
	movq	%rax, 72+sums(%rip)
	jbe	.L24
	addq	$7, %rsi
	movq	%rsi, 40+sums(%rip)
.L24:
	decl	%edi
	jne	.L26
	xorl	%ebp, %ebp
	leaq	.LC2(%rip), %r12
.L27:
	movq	(%rbx,%rbp,8), %rcx
	movl	%ebp, %edx
	movq	%r12, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	incq	%rbp
	call	__printf_chk@PLT
	cmpq	$10, %rbp
	jne	.L27
	vmovsd	.LC3(%rip), %xmm2
	leaq	.LC6(%rip), %rsi
	movb	$3, %al
	vmovsd	.LC4(%rip), %xmm1
	vmovsd	.LC5(%rip), %xmm0
	movl	$2, %edi
	call	__printf_chk@PLT
	vmovsd	.LC7(%rip), %xmm1
	movl	$2, %edi
	movb	$2, %al
	vmovsd	.LC8(%rip), %xmm0
	leaq	.LC9(%rip), %rsi
	call	__printf_chk@PLT
	popq	%rbx
	.cfi_def_cfa_offset 24
	xorl	%eax, %eax
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE32:
	.size	main, .-main
	.section	.rodata
	.align 16
	.type	powers.0, @object
	.size	powers.0, 16
powers.0:
	.string	""
	.string	""
	.ascii	"\001\002\f\030\031?@Fg~\177\200\227\276"
	.align 32
	.type	powers.1, @object
	.size	powers.1, 32
powers.1:
	.value	0
	.value	0
	.value	1
	.value	2
	.value	30
	.value	53
	.value	54
	.value	511
	.value	512
	.value	520
	.value	969
	.value	1022
	.value	1023
	.value	1024
	.value	1076
	.value	1534
	.local	sums
	.comm	sums,80,32
	.data
	.align 8
	.type	seed, @object
	.size	seed, 8
seed:
	.quad	88172645463325252
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC3:
	.long	0
	.long	-2146959360
	.align 8
.LC4:
	.long	3
	.long	0
	.align 8
.LC5:
	.long	0
	.long	262144
	.align 8
.LC7:
	.long	0
	.long	933325856
	.align 8
.LC8:
	.long	0
	.long	939524096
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
