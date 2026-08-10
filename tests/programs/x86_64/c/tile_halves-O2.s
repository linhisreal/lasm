	.file	"tile_halves.c"
	.text
	.p2align 4
	.type	half, @function
half:
.LFB6457:
	.cfi_startproc
	imull	$1664525, seed(%rip), %eax
	addl	$1013904223, %eax
	movl	%eax, seed(%rip)
	shrl	$8, %eax
	testl	%edi, %edi
	je	.L6
	cmpl	$1, %edi
	je	.L8
	imull	$678152731, %eax, %edx
	cmpl	$226050910, %edx
	jbe	.L5
.L6:
	andl	$33791, %eax
	orb	$60, %ah
	ret
	.p2align 4,,10
	.p2align 3
.L5:
	cltq
	movl	$2863311531, %ecx
	imulq	$1808407283, %rax, %rax
	shrq	$35, %rax
	movl	%eax, %edx
	imulq	%rcx, %rdx
	shrq	$35, %rdx
	leal	(%rdx,%rdx,2), %edx
	sall	$2, %edx
	subl	%edx, %eax
	leaq	special.0(%rip), %rdx
	movzwl	(%rdx,%rax,2), %eax
	ret
	.p2align 4,,10
	.p2align 3
.L8:
	movzwl	%ax, %eax
	ret
	.cfi_endproc
.LFE6457:
	.size	half, .-half
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC1:
	.string	"%d %08x %08x\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB6459:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pxor	%xmm0, %xmm0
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
	subq	$88, %rsp
	.cfi_def_cfa_offset 144
	movq	%fs:40, %rax
	movq	%rax, 72(%rsp)
	xorl	%eax, %eax
	movl	$4112, %eax
	movaps	%xmm0, 16(%rsp)
	movaps	%xmm0, 48(%rsp)
	movq	$1, (%rsp)
	movq	$0, 8(%rsp)
	movb	$64, 16(%rsp)
	movb	$64, 18(%rsp)
	movw	%ax, 48(%rsp)
	movb	$64, 20(%rsp)
	movb	$16, 50(%rsp)
	movaps	%xmm0, 32(%rsp)
	ldtilecfg	(%rsp)
	xorl	%r15d, %r15d
	leaq	1024+c(%rip), %rbp
	leaq	1024+a(%rip), %rbx
	movl	$2863311531, %r13d
	movl	$64, %r12d
	.p2align 4,,10
	.p2align 3
.L10:
	movl	%r15d, %r14d
	leaq	c(%rip), %r11
	leaq	a(%rip), %rsi
	movq	%r14, %rax
	leaq	b(%rip), %r8
	movq	%r11, %r9
	movq	%r11, %r10
	imulq	%r13, %rax
	shrq	$33, %rax
	movl	%eax, %edi
	imulq	%r13, %rdi
	shrq	$33, %rdi
	leal	(%rdi,%rdi,2), %edx
	subl	%edx, %eax
	movl	%eax, %edi
	jmp	.L13
	.p2align 4,,10
	.p2align 3
.L11:
	andl	$4095, %eax
	addl	$1065353216, %eax
.L12:
	addq	$4, %rsi
	movl	%eax, (%r10)
	addq	$4, %r8
	addq	$4, %r10
	movl	%edx, seed(%rip)
	cmpq	%rbx, %rsi
	je	.L23
.L13:
	call	half
	sall	$16, %eax
	movl	%eax, (%rsi)
	call	half
	orl	%eax, (%rsi)
	call	half
	sall	$16, %eax
	movl	%eax, (%r8)
	call	half
	orl	%eax, (%r8)
	imull	$1664525, seed(%rip), %edx
	addl	$1013904223, %edx
	movl	%edx, %eax
	shrl	$8, %eax
	cmpl	$20, %r15d
	jle	.L11
	imull	$77773, %eax, %eax
	jmp	.L12
.L23:
	movq	%r14, %rdx
	imulq	%r13, %rdx
	shrq	$33, %rdx
	leal	(%rdx,%rdx,2), %eax
	movl	%r15d, %edx
	subl	%eax, %edx
	leaq	a(%rip), %rax
#APP
# 54 "tile_halves.c" 1
	tileloadd	(%rax,%r12,1), %tmm1
# 0 "" 2
#NO_APP
	leaq	b(%rip), %rax
#APP
# 55 "tile_halves.c" 1
	tileloadd	(%rax,%r12,1), %tmm2
# 0 "" 2
# 56 "tile_halves.c" 1
	tileloadd	(%r9,%r12,1), %tmm0
# 0 "" 2
#NO_APP
	testl	%edx, %edx
	jne	.L14
#APP
# 58 "tile_halves.c" 1
	tdpfp16ps	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
.L15:
#APP
# 63 "tile_halves.c" 1
	tilestored	%tmm0, (%r9,%r12,1)
# 0 "" 2
#NO_APP
	movl	$-2128831035, %r8d
	.p2align 4,,10
	.p2align 3
.L17:
	xorl	(%r11), %r8d
	addq	$4, %r11
	imull	$16777619, %r8d, %r8d
	cmpq	%r11, %rbp
	jne	.L17
	movl	(%r9), %ecx
	leaq	.LC1(%rip), %rsi
	xorl	%eax, %eax
	addl	$1, %r15d
	movl	$2, %edi
	call	__printf_chk@PLT
	cmpl	$24, %r15d
	jne	.L10
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L24
	addq	$88, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	xorl	%eax, %eax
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
.L14:
	.cfi_restore_state
	cmpl	$1, %edx
	je	.L25
#APP
# 62 "tile_halves.c" 1
	tcmmrlfp16ps	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	jmp	.L15
.L25:
#APP
# 60 "tile_halves.c" 1
	tcmmimfp16ps	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	jmp	.L15
.L24:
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
