	.file	"tiny.c"
	.text
	.p2align 4
	.type	wide, @function
wide:
.LFB38:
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
	leaq	powers.1(%rip), %rdx
	movq	%rax, %rcx
	movq	%rax, seed(%rip)
	shrq	$60, %rcx
	movswq	(%rdx,%rcx,2), %rdx
	movq	%rax, %rcx
	salq	$63, %rcx
	salq	$52, %rdx
	orq	%rcx, %rdx
	testb	$2, %al
	je	.L2
	movq	%rax, %rcx
	salq	$13, %rcx
	xorq	%rcx, %rax
	movq	%rax, %rcx
	shrq	$7, %rcx
	xorq	%rax, %rcx
	movq	%rcx, %rax
	salq	$17, %rax
	xorq	%rcx, %rax
	movq	%rax, seed(%rip)
	shrq	$12, %rax
	orq	%rax, %rdx
.L3:
	vmovq	%rdx, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L2:
	testb	$4, %al
	je	.L3
	shrq	$5, %rax
	andl	$7, %eax
	orq	%rax, %rdx
	vmovq	%rdx, %xmm0
	ret
	.cfi_endproc
.LFE38:
	.size	wide, .-wide
	.p2align 4
	.type	narrow, @function
narrow:
.LFB39:
	.cfi_startproc
	movq	seed(%rip), %rdx
	leaq	powers.0(%rip), %rcx
	movq	%rdx, %rax
	salq	$13, %rax
	xorq	%rdx, %rax
	movq	%rax, %rdx
	shrq	$7, %rdx
	xorq	%rax, %rdx
	movq	%rdx, %rax
	salq	$17, %rax
	xorq	%rdx, %rax
	movq	%rax, %rdx
	movq	%rax, seed(%rip)
	shrq	$60, %rdx
	movzbl	(%rcx,%rdx), %edx
	movl	%eax, %ecx
	sall	$31, %ecx
	sall	$23, %edx
	orl	%ecx, %edx
	testb	$2, %al
	je	.L9
	movq	%rax, %rcx
	salq	$13, %rcx
	xorq	%rcx, %rax
	movq	%rax, %rcx
	shrq	$7, %rcx
	xorq	%rax, %rcx
	movq	%rcx, %rax
	salq	$17, %rax
	xorq	%rcx, %rax
	movq	%rax, seed(%rip)
	shrq	$41, %rax
	orl	%eax, %edx
.L10:
	vmovd	%edx, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L9:
	testb	$4, %al
	je	.L10
	shrq	$5, %rax
	andl	$7, %eax
	orl	%eax, %edx
	vmovd	%edx, %xmm0
	ret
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
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB42:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	vxorpd	%xmm6, %xmm6, %xmm6
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movl	$3000, %r12d
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	leaq	sums(%rip), %rbx
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	movq	16+sums(%rip), %rbp
	movq	8+sums(%rip), %r11
	movq	sums(%rip), %r10
	movq	56+sums(%rip), %r9
	movq	48+sums(%rip), %rdi
	movq	32+sums(%rip), %r8
	movq	72+sums(%rip), %r13
	movq	40+sums(%rip), %rsi
	.p2align 4,,10
	.p2align 3
.L21:
	call	wide
	vmovsd	%xmm0, %xmm0, %xmm2
	call	wide
	vmovsd	%xmm0, %xmm0, %xmm3
	call	wide
	vaddsd	%xmm3, %xmm2, %xmm7
	movq	%r10, %rax
	salq	$5, %rax
	subq	%r10, %rax
	vmovq	%xmm7, %rdx
	vsubsd	%xmm3, %xmm2, %xmm7
	leaq	(%rax,%rdx), %r10
	movq	%r11, %rax
	salq	$5, %rax
	movq	%r10, (%rbx)
	vmovq	%xmm7, %rdx
	subq	%r11, %rax
	vmulsd	%xmm3, %xmm2, %xmm7
	leaq	(%rax,%rdx), %r11
	movq	%rbp, %rax
	salq	$5, %rax
	movq	%r11, 8+sums(%rip)
	subq	%rbp, %rax
	vucomisd	%xmm6, %xmm3
	vmovq	%xmm7, %rdx
	leaq	(%rax,%rdx), %rbp
	movq	%rbp, 16+sums(%rip)
	jp	.L23
	je	.L15
.L23:
	vdivsd	%xmm3, %xmm2, %xmm4
	movq	24+sums(%rip), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	vmovq	%xmm4, %rdx
	addq	%rdx, %rax
	movq	%rax, 24+sums(%rip)
.L15:
	vfmadd231sd	%xmm3, %xmm2, %xmm0
	movq	%r8, %rax
	salq	$5, %rax
	subq	%r8, %rax
	vmovq	%xmm0, %r8
	vcvtsd2ss	%xmm2, %xmm2, %xmm0
	addq	%rax, %r8
	movq	%rsi, %rax
	salq	$5, %rax
	movq	%r8, 32+sums(%rip)
	subq	%rsi, %rax
	vmovd	%xmm0, %esi
	addq	%rax, %rsi
	movq	%rsi, 40+sums(%rip)
	call	narrow
	vmovaps	%xmm0, %xmm1
	call	narrow
	vmovaps	%xmm0, %xmm4
	call	narrow
	vaddss	%xmm4, %xmm1, %xmm5
	movq	%rdi, %rax
	movq	%r9, %rdx
	salq	$5, %rax
	salq	$5, %rdx
	subq	%rdi, %rax
	subq	%r9, %rdx
	vmovd	%xmm5, %edi
	vmulss	%xmm4, %xmm1, %xmm5
	addq	%rax, %rdi
	movq	%rdi, 48+sums(%rip)
	vsubss	%xmm0, %xmm5, %xmm5
	vmovd	%xmm5, %eax
	vxorps	%xmm5, %xmm5, %xmm5
	vucomiss	%xmm5, %xmm4
	leaq	(%rax,%rdx), %r9
	movq	%r9, 56+sums(%rip)
	jp	.L24
	je	.L17
.L24:
	vdivss	%xmm4, %xmm1, %xmm5
	movq	64+sums(%rip), %rdx
	movq	%rdx, %rax
	salq	$5, %rax
	subq	%rdx, %rax
	vmovd	%xmm5, %edx
	addq	%rdx, %rax
	movq	%rax, 64+sums(%rip)
.L17:
	vfnmadd132ss	%xmm4, %xmm0, %xmm1
	movq	%r13, %rdx
	salq	$5, %rdx
	subq	%r13, %rdx
	vcomisd	%xmm2, %xmm3
	vmovd	%xmm1, %eax
	leaq	(%rdx,%rax), %r13
	movq	%r13, 72+sums(%rip)
	jbe	.L19
	addq	$7, %rsi
	movq	%rsi, 40+sums(%rip)
.L19:
	subl	$1, %r12d
	jne	.L21
	xorl	%ebp, %ebp
	leaq	.LC2(%rip), %r12
	.p2align 4,,10
	.p2align 3
.L22:
	movq	(%rbx,%rbp,8), %rcx
	movl	%ebp, %edx
	movq	%r12, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	addq	$1, %rbp
	call	__printf_chk@PLT
	cmpq	$10, %rbp
	jne	.L22
	vmovsd	.LC3(%rip), %xmm2
	vmovsd	.LC4(%rip), %xmm1
	leaq	.LC6(%rip), %rsi
	movl	$2, %edi
	vmovsd	.LC5(%rip), %xmm0
	movl	$3, %eax
	call	__printf_chk@PLT
	movl	$2, %edi
	movl	$2, %eax
	vmovsd	.LC7(%rip), %xmm1
	vmovsd	.LC8(%rip), %xmm0
	leaq	.LC9(%rip), %rsi
	call	__printf_chk@PLT
	addq	$8, %rsp
	.cfi_def_cfa_offset 40
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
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
