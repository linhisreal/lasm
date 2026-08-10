	.file	"tile_halves.c"
	.text
	.type	next, @function
next:
.LFB6456:
	.cfi_startproc
	imull	$1664525, seed(%rip), %eax
	addl	$1013904223, %eax
	movl	%eax, seed(%rip)
	shrl	$8, %eax
	ret
	.cfi_endproc
.LFE6456:
	.size	next, .-next
	.type	half, @function
half:
.LFB6457:
	.cfi_startproc
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movl	%edi, %ebx
	call	next
	testl	%ebx, %ebx
	je	.L8
	cmpl	$1, %ebx
	je	.L9
	movl	%eax, %ecx
	movl	$2938661835, %edx
	imulq	%rdx, %rcx
	shrq	$32, %rcx
	movl	%eax, %edx
	subl	%ecx, %edx
	shrl	%edx
	addl	%ecx, %edx
	shrl	$4, %edx
	leal	(%rdx,%rdx,8), %ecx
	leal	(%rdx,%rcx,2), %edx
	cmpl	%edx, %eax
	je	.L6
	andl	$33791, %eax
	orb	$60, %ah
	jmp	.L2
.L8:
	andl	$33791, %eax
	orb	$60, %ah
.L2:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L9:
	.cfi_restore_state
	movzwl	%ax, %eax
	jmp	.L2
.L6:
	movl	%eax, %edx
	movl	$2938661835, %ecx
	imulq	%rcx, %rdx
	shrq	$32, %rdx
	subl	%edx, %eax
	shrl	%eax
	addl	%edx, %eax
	shrl	$4, %eax
	movl	%eax, %edx
	leaq	-75350304(%rcx), %rcx
	imulq	%rcx, %rdx
	shrq	$35, %rdx
	leal	(%rdx,%rdx,2), %edx
	sall	$2, %edx
	subl	%edx, %eax
	leaq	special.0(%rip), %rdx
	movzwl	(%rdx,%rax,2), %eax
	jmp	.L2
	.cfi_endproc
.LFE6457:
	.size	half, .-half
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%d %08x %08x\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB6459:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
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
	subq	$104, %rsp
	.cfi_def_cfa_offset 160
	movq	%fs:40, %rax
	movq	%rax, 88(%rsp)
	xorl	%eax, %eax
	movq	$1, 16(%rsp)
	movq	$0, 24(%rsp)
	movq	$0, 32(%rsp)
	movq	$0, 40(%rsp)
	movq	$0, 48(%rsp)
	movq	$0, 56(%rsp)
	movq	$0, 64(%rsp)
	movq	$0, 72(%rsp)
	movb	$64, 32(%rsp)
	movb	$16, 64(%rsp)
	movb	$64, 34(%rsp)
	movb	$16, 65(%rsp)
	movb	$64, 36(%rsp)
	movb	$16, 66(%rsp)
	ldtilecfg	16(%rsp)
	movl	$0, 12(%rsp)
	leaq	1024+a(%rip), %r15
	jmp	.L11
.L25:
	call	next
	imull	$77773, %eax, %eax
.L13:
	movl	%eax, (%r14)
	addq	$4, %rbx
	addq	$4, %rbp
	addq	$4, %r14
	cmpq	%r15, %rbx
	je	.L24
.L14:
	movl	%r12d, %edi
	call	half
	sall	$16, %eax
	movl	%eax, (%rbx)
	movl	%r12d, %edi
	call	half
	orl	%eax, (%rbx)
	movl	%r12d, %edi
	call	half
	sall	$16, %eax
	movl	%eax, 0(%rbp)
	movl	%r12d, %edi
	call	half
	orl	%eax, 0(%rbp)
	cmpl	$20, 12(%rsp)
	jg	.L25
	call	next
	andl	$4095, %eax
	addl	$1065353216, %eax
	jmp	.L13
.L24:
	movl	12(%rsp), %ecx
	movslq	%ecx, %rdx
	imulq	$1431655766, %rdx, %rdx
	shrq	$32, %rdx
	movl	%ecx, %eax
	sarl	$31, %eax
	subl	%eax, %edx
	leal	(%rdx,%rdx,2), %eax
	subl	%eax, %ecx
	movl	%ecx, %edx
	leaq	a(%rip), %rax
	movl	$64, %esi
#APP
# 54 "tile_halves.c" 1
	tileloadd	(%rax,%rsi,1), %tmm1
# 0 "" 2
#NO_APP
	leaq	b(%rip), %rax
#APP
# 55 "tile_halves.c" 1
	tileloadd	(%rax,%rsi,1), %tmm2
# 0 "" 2
#NO_APP
	leaq	c(%rip), %rax
#APP
# 56 "tile_halves.c" 1
	tileloadd	(%rax,%rsi,1), %tmm0
# 0 "" 2
#NO_APP
	testl	%ecx, %ecx
	jne	.L15
#APP
# 58 "tile_halves.c" 1
	tdpfp16ps	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
.L16:
	leaq	c(%rip), %rax
	movl	$64, %esi
#APP
# 63 "tile_halves.c" 1
	tilestored	%tmm0, (%rax,%rsi,1)
# 0 "" 2
#NO_APP
	leaq	1024(%rax), %rax
	movl	$-2128831035, %r8d
.L18:
	xorl	0(%r13), %r8d
	imull	$16777619, %r8d, %r8d
	addq	$4, %r13
	cmpq	%rax, %r13
	jne	.L18
	leaq	c(%rip), %rax
	movl	(%rax), %ecx
	leaq	.LC0(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	addl	$1, 12(%rsp)
	movl	12(%rsp), %eax
	cmpl	$24, %eax
	je	.L19
.L11:
	movl	12(%rsp), %ecx
	movslq	%ecx, %rax
	imulq	$1431655766, %rax, %rax
	shrq	$32, %rax
	movl	%ecx, %edx
	sarl	$31, %edx
	subl	%edx, %eax
	movslq	%eax, %r12
	imulq	$1431655766, %r12, %r12
	shrq	$32, %r12
	cltd
	subl	%edx, %r12d
	leal	(%r12,%r12,2), %edx
	subl	%edx, %eax
	movl	%eax, %r12d
	leaq	a(%rip), %rbx
	leaq	b(%rip), %rbp
	leaq	c(%rip), %r13
	movq	%r13, %r14
	jmp	.L14
.L15:
	cmpl	$1, %ecx
	je	.L26
#APP
# 62 "tile_halves.c" 1
	tcmmrlfp16ps	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	jmp	.L16
.L26:
#APP
# 60 "tile_halves.c" 1
	tcmmimfp16ps	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	jmp	.L16
.L19:
	movq	88(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L27
	movl	$0, %eax
	addq	$104, %rsp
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
.L27:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE6459:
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
	.local	c
	.comm	c,1024,32
	.local	b
	.comm	b,1024,32
	.local	a
	.comm	a,1024,32
	.data
	.align 4
	.type	seed, @object
	.size	seed, 4
seed:
	.long	99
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
