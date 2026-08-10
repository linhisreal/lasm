	.file	"tile_halves.c"
	.text
	.data
	.align 4
	.type	seed, @object
	.size	seed, 4
seed:
	.long	99
	.local	a
	.comm	a,1024,32
	.local	b
	.comm	b,1024,32
	.local	c
	.comm	c,1024,32
	.text
	.type	next, @function
next:
.LFB4863:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movl	seed(%rip), %eax
	imull	$1664525, %eax, %eax
	addl	$1013904223, %eax
	movl	%eax, seed(%rip)
	movl	seed(%rip), %eax
	shrl	$8, %eax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4863:
	.size	next, .-next
	.type	half, @function
half:
.LFB4864:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$24, %rsp
	movl	%edi, -20(%rbp)
	call	next
	movl	%eax, -4(%rbp)
	cmpl	$0, -20(%rbp)
	jne	.L4
	movl	-4(%rbp), %eax
	andl	$33791, %eax
	orb	$60, %ah
	jmp	.L5
.L4:
	cmpl	$1, -20(%rbp)
	jne	.L6
	movl	-4(%rbp), %eax
	movzwl	%ax, %eax
	jmp	.L5
.L6:
	movl	-4(%rbp), %ecx
	movl	%ecx, %edx
	movl	$2938661835, %eax
	imulq	%rdx, %rax
	shrq	$32, %rax
	movl	%ecx, %edx
	subl	%eax, %edx
	shrl	%edx
	addl	%edx, %eax
	shrl	$4, %eax
	movl	%eax, %edx
	movl	%edx, %eax
	sall	$3, %eax
	addl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	subl	%eax, %ecx
	movl	%ecx, %edx
	testl	%edx, %edx
	je	.L7
	movl	-4(%rbp), %eax
	andl	$33791, %eax
	orb	$60, %ah
	jmp	.L5
.L7:
	movl	-4(%rbp), %edx
	movl	%edx, %ecx
	movl	$2938661835, %eax
	imulq	%rcx, %rax
	shrq	$32, %rax
	subl	%eax, %edx
	shrl	%edx
	addl	%edx, %eax
	shrl	$4, %eax
	movl	%eax, %ecx
	movl	%ecx, %edx
	movl	$2863311531, %eax
	imulq	%rdx, %rax
	shrq	$32, %rax
	movl	%eax, %edx
	shrl	$3, %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	sall	$2, %eax
	subl	%eax, %ecx
	movl	%ecx, %edx
	movl	%edx, %eax
	leaq	(%rax,%rax), %rdx
	leaq	special.0(%rip), %rax
	movzwl	(%rdx,%rax), %eax
	movzwl	%ax, %eax
.L5:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4864:
	.size	half, .-half
	.type	multiply, @function
multiply:
.LFB4865:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movl	%edi, -4(%rbp)
	leaq	a(%rip), %rax
	movl	$64, %edx
#APP
# 54 "tile_halves.c" 1
	tileloadd	(%rax,%rdx,1), %tmm1
# 0 "" 2
#NO_APP
	leaq	b(%rip), %rax
	movl	$64, %edx
#APP
# 55 "tile_halves.c" 1
	tileloadd	(%rax,%rdx,1), %tmm2
# 0 "" 2
#NO_APP
	leaq	c(%rip), %rax
	movl	$64, %edx
#APP
# 56 "tile_halves.c" 1
	tileloadd	(%rax,%rdx,1), %tmm0
# 0 "" 2
#NO_APP
	cmpl	$0, -4(%rbp)
	jne	.L10
#APP
# 58 "tile_halves.c" 1
	tdpfp16ps	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	jmp	.L11
.L10:
	cmpl	$1, -4(%rbp)
	jne	.L12
#APP
# 60 "tile_halves.c" 1
	tcmmimfp16ps	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	jmp	.L11
.L12:
#APP
# 62 "tile_halves.c" 1
	tcmmrlfp16ps	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
.L11:
	leaq	c(%rip), %rax
	movl	$64, %edx
#APP
# 63 "tile_halves.c" 1
	tilestored	%tmm0, (%rax,%rdx,1)
# 0 "" 2
#NO_APP
	nop
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4865:
	.size	multiply, .-multiply
	.section	.rodata
.LC0:
	.string	"%d %08x %08x\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB4866:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$112, %rsp
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	movq	$1, -80(%rbp)
	movq	$0, -72(%rbp)
	movq	$0, -64(%rbp)
	movq	$0, -56(%rbp)
	movq	$0, -48(%rbp)
	movq	$0, -40(%rbp)
	movq	$0, -32(%rbp)
	movq	$0, -24(%rbp)
	movl	$0, -108(%rbp)
	jmp	.L14
.L15:
	movl	-108(%rbp), %eax
	addl	$8, %eax
	addl	%eax, %eax
	cltq
	movb	$64, -80(%rbp,%rax)
	movl	-108(%rbp), %eax
	addl	$48, %eax
	cltq
	movb	$16, -80(%rbp,%rax)
	addl	$1, -108(%rbp)
.L14:
	cmpl	$2, -108(%rbp)
	jle	.L15
	leaq	-80(%rbp), %rax
	movq	%rax, -88(%rbp)
	movq	-88(%rbp), %rax
	ldtilecfg	(%rax)
	nop
	movl	$0, -104(%rbp)
	jmp	.L16
.L23:
	movl	$0, -100(%rbp)
	jmp	.L17
.L20:
	movl	-104(%rbp), %eax
	movslq	%eax, %rdx
	imulq	$1431655766, %rdx, %rdx
	shrq	$32, %rdx
	sarl	$31, %eax
	movl	%edx, %ecx
	subl	%eax, %ecx
	movslq	%ecx, %rax
	imulq	$1431655766, %rax, %rax
	shrq	$32, %rax
	movq	%rax, %rdx
	movl	%ecx, %eax
	sarl	$31, %eax
	subl	%eax, %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	subl	%eax, %ecx
	movl	%ecx, %edx
	movl	%edx, %edi
	call	half
	sall	$16, %eax
	movl	%eax, %ecx
	movl	-100(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	a(%rip), %rax
	movl	%ecx, (%rdx,%rax)
	movl	-104(%rbp), %eax
	movslq	%eax, %rdx
	imulq	$1431655766, %rdx, %rdx
	shrq	$32, %rdx
	sarl	$31, %eax
	movl	%edx, %ecx
	subl	%eax, %ecx
	movslq	%ecx, %rax
	imulq	$1431655766, %rax, %rax
	shrq	$32, %rax
	movq	%rax, %rdx
	movl	%ecx, %eax
	sarl	$31, %eax
	subl	%eax, %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	subl	%eax, %ecx
	movl	%ecx, %edx
	movl	%edx, %edi
	call	half
	movl	-100(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,4), %rcx
	leaq	a(%rip), %rdx
	movl	(%rcx,%rdx), %edx
	orl	%edx, %eax
	movl	%eax, %ecx
	movl	-100(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	a(%rip), %rax
	movl	%ecx, (%rdx,%rax)
	movl	-104(%rbp), %eax
	movslq	%eax, %rdx
	imulq	$1431655766, %rdx, %rdx
	shrq	$32, %rdx
	sarl	$31, %eax
	movl	%edx, %ecx
	subl	%eax, %ecx
	movslq	%ecx, %rax
	imulq	$1431655766, %rax, %rax
	shrq	$32, %rax
	movq	%rax, %rdx
	movl	%ecx, %eax
	sarl	$31, %eax
	subl	%eax, %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	subl	%eax, %ecx
	movl	%ecx, %edx
	movl	%edx, %edi
	call	half
	sall	$16, %eax
	movl	%eax, %ecx
	movl	-100(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	b(%rip), %rax
	movl	%ecx, (%rdx,%rax)
	movl	-104(%rbp), %eax
	movslq	%eax, %rdx
	imulq	$1431655766, %rdx, %rdx
	shrq	$32, %rdx
	sarl	$31, %eax
	movl	%edx, %ecx
	subl	%eax, %ecx
	movslq	%ecx, %rax
	imulq	$1431655766, %rax, %rax
	shrq	$32, %rax
	movq	%rax, %rdx
	movl	%ecx, %eax
	sarl	$31, %eax
	subl	%eax, %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	subl	%eax, %ecx
	movl	%ecx, %edx
	movl	%edx, %edi
	call	half
	movl	-100(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,4), %rcx
	leaq	b(%rip), %rdx
	movl	(%rcx,%rdx), %edx
	orl	%edx, %eax
	movl	%eax, %ecx
	movl	-100(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	b(%rip), %rax
	movl	%ecx, (%rdx,%rax)
	cmpl	$20, -104(%rbp)
	jle	.L18
	call	next
	imull	$77773, %eax, %eax
	jmp	.L19
.L18:
	call	next
	andl	$4095, %eax
	addl	$1065353216, %eax
.L19:
	movl	-100(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,4), %rcx
	leaq	c(%rip), %rdx
	movl	%eax, (%rcx,%rdx)
	addl	$1, -100(%rbp)
.L17:
	cmpl	$255, -100(%rbp)
	jle	.L20
	movl	-104(%rbp), %ecx
	movslq	%ecx, %rax
	imulq	$1431655766, %rax, %rax
	shrq	$32, %rax
	movq	%rax, %rdx
	movl	%ecx, %eax
	sarl	$31, %eax
	subl	%eax, %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	subl	%eax, %ecx
	movl	%ecx, %edx
	movl	%edx, %edi
	call	multiply
	movl	$-2128831035, -96(%rbp)
	movl	$0, -92(%rbp)
	jmp	.L21
.L22:
	movl	-92(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	c(%rip), %rax
	movl	(%rdx,%rax), %eax
	xorl	-96(%rbp), %eax
	imull	$16777619, %eax, %eax
	movl	%eax, -96(%rbp)
	addl	$1, -92(%rbp)
.L21:
	cmpl	$255, -92(%rbp)
	jle	.L22
	movl	c(%rip), %edi
	movl	-104(%rbp), %edx
	movslq	%edx, %rax
	imulq	$1431655766, %rax, %rax
	shrq	$32, %rax
	movq	%rax, %rcx
	movl	%edx, %eax
	sarl	$31, %eax
	movl	%ecx, %esi
	subl	%eax, %esi
	movl	%esi, %eax
	addl	%eax, %eax
	addl	%esi, %eax
	movl	%edx, %esi
	subl	%eax, %esi
	movl	-96(%rbp), %eax
	movl	%eax, %ecx
	movl	%edi, %edx
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	addl	$1, -104(%rbp)
.L16:
	cmpl	$23, -104(%rbp)
	jle	.L23
	movl	$0, %eax
	movq	-8(%rbp), %rdx
	subq	%fs:40, %rdx
	je	.L25
	call	__stack_chk_fail@PLT
.L25:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4866:
	.size	main, .-main
	.section	.rodata
	.align 16
	.type	special.0, @object
	.size	special.0, 24
special.0:
	.value	0
	.value	-32768
	.value	1
	.value	-31745
	.value	1024
	.value	31743
	.value	-1025
	.value	31744
	.value	-1024
	.value	32257
	.value	-766
	.value	32003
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
