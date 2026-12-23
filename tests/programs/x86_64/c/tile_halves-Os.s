	.file	"tile_halves.c"
	.text
	.type	next, @function
next:
.LFB6441:
	.cfi_startproc
	imull	$1664525, seed(%rip), %eax
	addl	$1013904223, %eax
	movl	%eax, seed(%rip)
	shrl	$8, %eax
	ret
	.cfi_endproc
.LFE6441:
	.size	next, .-next
	.type	half, @function
half:
.LFB6442:
	.cfi_startproc
	call	next
	movl	%eax, %ecx
	testl	%edi, %edi
	je	.L7
	decl	%edi
	jne	.L5
	movzwl	%ax, %ecx
	jmp	.L2
.L5:
	movl	$19, %esi
	xorl	%edx, %edx
	divl	%esi
	testl	%edx, %edx
	je	.L6
.L7:
	andl	$33791, %ecx
	orb	$60, %ch
	jmp	.L2
.L6:
	movl	$12, %ecx
	xorl	%edx, %edx
	divl	%ecx
	leaq	special.0(%rip), %rax
	movl	%edx, %edx
	movzwl	(%rax,%rdx,2), %ecx
.L2:
	movl	%ecx, %eax
	ret
	.cfi_endproc
.LFE6442:
	.size	half, .-half
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%d %08x %08x\n"
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB6444:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movl	$12, %ecx
	xorl	%edx, %edx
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
	leaq	40(%rsp), %rdi
	movq	%rdx, 32(%rsp)
	movq	$1, 24(%rsp)
	rep stosl
	movb	$64, 40(%rsp)
	movb	$64, 42(%rsp)
	movb	$64, 44(%rsp)
	movw	$4112, 72(%rsp)
	movb	$16, 74(%rsp)
	ldtilecfg	24(%rsp)
	xorl	%ebx, %ebx
	movl	$3, %ebp
.L10:
	movl	%ebx, %eax
	leaq	a(%rip), %r8
	leaq	c(%rip), %r9
	cltd
	leaq	b(%rip), %r10
	movq	%r9, %r12
	movq	%r8, %r14
	idivl	%ebp
	leaq	1024(%r8), %r15
	movq	%r10, %r13
	movq	%r9, %r11
	cltd
	idivl	%ebp
	movl	%edx, 12(%rsp)
.L13:
	movl	12(%rsp), %edi
	call	half
	movl	12(%rsp), %edi
	sall	$16, %eax
	movl	%eax, (%r8)
	call	half
	orl	%eax, (%r8)
	movl	12(%rsp), %edi
	call	half
	movl	12(%rsp), %edi
	sall	$16, %eax
	movl	%eax, (%r10)
	call	half
	orl	%eax, (%r10)
	cmpl	$20, %ebx
	jle	.L11
	call	next
	imull	$77773, %eax, %eax
	jmp	.L12
.L11:
	call	next
	andl	$4095, %eax
	addl	$1065353216, %eax
.L12:
	addq	$4, %r8
	movl	%eax, (%r12)
	addq	$4, %r10
	addq	$4, %r12
	cmpq	%r15, %r8
	jne	.L13
	movl	%ebx, %eax
	cltd
	idivl	%ebp
	movl	$64, %eax
#APP
# 54 "tile_halves.c" 1
	tileloadd	(%r14,%rax,1), %tmm1
# 0 "" 2
# 55 "tile_halves.c" 1
	tileloadd	(%r13,%rax,1), %tmm2
# 0 "" 2
# 56 "tile_halves.c" 1
	tileloadd	(%r11,%rax,1), %tmm0
# 0 "" 2
#NO_APP
	testl	%edx, %edx
	jne	.L14
#APP
# 58 "tile_halves.c" 1
	tdpfp16ps	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	jmp	.L15
.L14:
	cmpl	$1, %edx
	jne	.L16
#APP
# 60 "tile_halves.c" 1
	tcmmimfp16ps	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	jmp	.L15
.L16:
#APP
# 62 "tile_halves.c" 1
	tcmmrlfp16ps	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
.L15:
	movl	$64, %eax
#APP
# 63 "tile_halves.c" 1
	tilestored	%tmm0, (%r11,%rax,1)
# 0 "" 2
#NO_APP
	leaq	1024+c(%rip), %rax
	movl	$-2128831035, %r8d
.L17:
	xorl	(%r9), %r8d
	addq	$4, %r9
	imull	$16777619, %r8d, %r8d
	cmpq	%rax, %r9
	jne	.L17
	movl	(%r11), %ecx
	leaq	.LC0(%rip), %rsi
	xorl	%eax, %eax
	incl	%ebx
	movl	$2, %edi
	call	__printf_chk@PLT
	cmpl	$24, %ebx
	jne	.L10
	movq	88(%rsp), %rax
	subq	%fs:40, %rax
	je	.L19
	call	__stack_chk_fail@PLT
.L19:
	addq	$104, %rsp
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
	.cfi_endproc
.LFE6444:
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
