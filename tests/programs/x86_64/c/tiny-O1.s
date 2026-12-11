	.file	"tiny.c"
	.text
	.type	next, @function
next:
.LFB37:
	.cfi_startproc
	movq	seed(%rip), %rdx
	movq	%rdx, %rax
	salq	$13, %rax
	xorq	%rdx, %rax
	movq	%rax, %rdx
	shrq	$7, %rdx
	xorq	%rax, %rdx
	movq	%rdx, %rax
	salq	$17, %rax
	xorq	%rdx, %rax
	movq	%rax, seed(%rip)
	ret
	.cfi_endproc
.LFE37:
	.size	next, .-next
	.type	wide, @function
wide:
.LFB38:
	.cfi_startproc
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	call	next
	movq	%rax, %rcx
	shrq	$60, %rcx
	leaq	powers.1(%rip), %rdx
	movswq	(%rdx,%rcx,2), %rbx
	salq	$52, %rbx
	movq	%rax, %rdx
	salq	$63, %rdx
	orq	%rdx, %rbx
	testb	$2, %al
	jne	.L6
	testb	$4, %al
	je	.L4
	shrq	$5, %rax
	andl	$7, %eax
	orq	%rax, %rbx
.L4:
	vmovq	%rbx, %xmm0
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L6:
	.cfi_restore_state
	call	next
	shrq	$12, %rax
	orq	%rax, %rbx
	jmp	.L4
	.cfi_endproc
.LFE38:
	.size	wide, .-wide
	.type	narrow, @function
narrow:
.LFB39:
	.cfi_startproc
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	call	next
	movq	%rax, %rdx
	shrq	$60, %rdx
	leaq	powers.0(%rip), %rcx
	movzbl	(%rcx,%rdx), %ebx
	sall	$23, %ebx
	movl	%eax, %edx
	sall	$31, %edx
	orl	%edx, %ebx
	testb	$2, %al
	jne	.L11
	testb	$4, %al
	je	.L9
	shrq	$5, %rax
	andl	$7, %eax
	orl	%eax, %ebx
.L9:
	vmovd	%ebx, %xmm0
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L11:
	.cfi_restore_state
	call	next
	shrq	$41, %rax
	orl	%eax, %ebx
	jmp	.L9
	.cfi_endproc
.LFE39:
	.size	narrow, .-narrow
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC2:
	.string	"%d %016llx\n"
.LC6:
	.string	"%g %g %g\n"
.LC9:
	.string	"%g %g\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB42:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$32, %rsp
	.cfi_def_cfa_offset 64
	movl	$3000, %ebp
	jmp	.L19
.L21:
	movq	24+sums(%rip), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	vmovsd	8(%rsp), %xmm6
	vdivsd	16(%rsp), %xmm6, %xmm1
	vmovq	%xmm1, %rdx
	addq	%rdx, %rax
	movq	%rax, 24+sums(%rip)
	jmp	.L13
.L22:
	movq	64+sums(%rip), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	vmovss	24(%rsp), %xmm2
	vdivss	28(%rsp), %xmm2, %xmm1
	vmovd	%xmm1, %edx
	addq	%rdx, %rax
	movq	%rax, 64+sums(%rip)
	jmp	.L15
.L17:
	subl	$1, %ebp
	je	.L27
.L19:
	call	wide
	vmovsd	%xmm0, 8(%rsp)
	call	wide
	vmovsd	%xmm0, 16(%rsp)
	call	wide
	movq	sums(%rip), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	vmovsd	8(%rsp), %xmm5
	vmovsd	16(%rsp), %xmm3
	vaddsd	%xmm3, %xmm5, %xmm2
	vmovq	%xmm2, %rdx
	addq	%rdx, %rax
	movq	%rax, sums(%rip)
	movq	8+sums(%rip), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	vsubsd	%xmm3, %xmm5, %xmm7
	vmovq	%xmm7, %rdx
	addq	%rdx, %rax
	movq	%rax, 8+sums(%rip)
	movq	16+sums(%rip), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	vmulsd	%xmm5, %xmm3, %xmm2
	vmovq	%xmm2, %rdx
	addq	%rdx, %rax
	movq	%rax, 16+sums(%rip)
	vxorpd	%xmm6, %xmm6, %xmm6
	vucomisd	%xmm6, %xmm3
	jp	.L21
	jne	.L21
.L13:
	vmovsd	8(%rsp), %xmm7
	vfmadd231sd	16(%rsp), %xmm7, %xmm0
	movq	32+sums(%rip), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	vmovq	%xmm0, %rdi
	addq	%rdi, %rax
	movq	%rax, 32+sums(%rip)
	movq	40+sums(%rip), %rax
	movq	%rax, %rbx
	salq	$5, %rbx
	subq	%rax, %rbx
	vcvtsd2ss	%xmm7, %xmm7, %xmm0
	vmovd	%xmm0, %eax
	addq	%rax, %rbx
	movq	%rbx, 40+sums(%rip)
	call	narrow
	vmovss	%xmm0, 24(%rsp)
	call	narrow
	vmovss	%xmm0, 28(%rsp)
	call	narrow
	movq	48+sums(%rip), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	vmovss	24(%rsp), %xmm6
	vmovss	28(%rsp), %xmm4
	vaddss	%xmm4, %xmm6, %xmm1
	vmovd	%xmm1, %edx
	addq	%rdx, %rax
	movq	%rax, 48+sums(%rip)
	movq	56+sums(%rip), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	vmulss	%xmm6, %xmm4, %xmm1
	vsubss	%xmm0, %xmm1, %xmm1
	vmovd	%xmm1, %edx
	addq	%rdx, %rax
	movq	%rax, 56+sums(%rip)
	vxorps	%xmm1, %xmm1, %xmm1
	vucomiss	%xmm1, %xmm4
	jp	.L22
	jne	.L22
.L15:
	vmovss	24(%rsp), %xmm2
	vfnmadd132ss	28(%rsp), %xmm0, %xmm2
	movq	72+sums(%rip), %rcx
	movq	%rcx, %rax
	salq	$5, %rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	vmovd	%xmm2, %eax
	addq	%rdx, %rax
	movq	%rax, 72+sums(%rip)
	vmovsd	16(%rsp), %xmm6
	vcomisd	8(%rsp), %xmm6
	jbe	.L17
	addq	$7, %rbx
	movq	%rbx, 40+sums(%rip)
	jmp	.L17
.L27:
	movl	$0, %ebx
	leaq	sums(%rip), %r12
	leaq	.LC2(%rip), %rbp
.L20:
	movq	(%r12,%rbx,8), %rcx
	movl	%ebx, %edx
	movq	%rbp, %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	addq	$1, %rbx
	cmpq	$10, %rbx
	jne	.L20
	vmovsd	.LC3(%rip), %xmm2
	vmovsd	.LC4(%rip), %xmm1
	vmovsd	.LC5(%rip), %xmm0
	leaq	.LC6(%rip), %rsi
	movl	$2, %edi
	movl	$3, %eax
	call	__printf_chk@PLT
	vmovsd	.LC7(%rip), %xmm1
	vmovsd	.LC8(%rip), %xmm0
	leaq	.LC9(%rip), %rsi
	movl	$2, %edi
	movl	$2, %eax
	call	__printf_chk@PLT
	movl	$0, %eax
	addq	$32, %rsp
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE42:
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
