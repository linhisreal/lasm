	.file	"tile_halves.c"
	.text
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
	subq	$104, %rsp
	.cfi_def_cfa_offset 160
	movq	%fs:40, %rax
	movq	%rax, 88(%rsp)
	xorl	%eax, %eax
	movl	$4112, %eax
	movaps	%xmm0, 32(%rsp)
	movaps	%xmm0, 64(%rsp)
	movq	$1, 16(%rsp)
	movq	$0, 24(%rsp)
	movb	$64, 32(%rsp)
	movb	$64, 34(%rsp)
	movw	%ax, 64(%rsp)
	movb	$64, 36(%rsp)
	movb	$16, 66(%rsp)
	movaps	%xmm0, 48(%rsp)
	ldtilecfg	16(%rsp)
	leaq	c(%rip), %r13
	xorl	%r9d, %r9d
	leaq	a(%rip), %r15
	leaq	b(%rip), %r14
	leaq	1024(%r13), %rbx
	movl	$2863311531, %ebp
	leaq	special.0(%rip), %r12
	.p2align 4,,10
	.p2align 3
.L2:
	movl	%r9d, %ecx
	movq	%rcx, %rax
	imulq	%rbp, %rax
	shrq	$33, %rax
	movl	%eax, %edx
	imulq	%rbp, %rdx
	shrq	$33, %rdx
	leal	(%rdx,%rdx,2), %esi
	subl	%esi, %eax
	movl	%eax, %edx
	movl	seed(%rip), %eax
	cmpl	$20, %r9d
	jg	.L50
	testl	%edx, %edx
	je	.L33
	cmpl	$1, %edx
	je	.L34
	leaq	a(%rip), %rdi
	movl	%eax, %edx
	leaq	1024(%rdi), %r8
	jmp	.L16
	.p2align 4,,10
	.p2align 3
.L14:
	sall	$16, %esi
	andl	$-2080440320, %esi
	orl	$1006632960, %esi
.L21:
	imull	$1664525, %edx, %edx
	addl	$1013904223, %edx
	imull	$389569705, %edx, %r10d
	shrl	$8, %edx
	imull	$678152731, %edx, %r11d
	addl	$1196435762, %r10d
	cmpl	$226050910, %r11d
	ja	.L19
	imulq	$1808407283, %rdx, %rdx
	shrq	$35, %rdx
	movl	%edx, %r11d
	imulq	%rbp, %r11
	shrq	$35, %r11
	leal	(%r11,%r11,2), %r11d
	sall	$2, %r11d
	subl	%r11d, %edx
	movzwl	(%r12,%rdx,2), %edx
	orl	%esi, %edx
.L47:
	movl	%edx, (%rdi)
	imull	$1664525, %r10d, %edx
	addq	$4, %rdi
	addl	$1013904223, %edx
	cmpq	%rdi, %r8
	je	.L51
.L16:
	imull	$1664525, %edx, %edx
	addl	$1013904223, %edx
	movl	%edx, %esi
	shrl	$8, %esi
	imull	$678152731, %esi, %r10d
	cmpl	$226050910, %r10d
	ja	.L14
	imulq	$1808407283, %rsi, %rsi
	shrq	$35, %rsi
	movl	%esi, %r10d
	imulq	%rbp, %r10
	shrq	$35, %r10
	leal	(%r10,%r10,2), %r10d
	sall	$2, %r10d
	subl	%r10d, %esi
	movzwl	(%r12,%rsi,2), %esi
	sall	$16, %esi
	jmp	.L21
	.p2align 4,,10
	.p2align 3
.L19:
	andl	$33791, %edx
	orl	%esi, %edx
	orb	$60, %dh
	jmp	.L47
.L51:
	leaq	b(%rip), %rdi
	movl	%eax, %edx
	leaq	1024(%rdi), %r8
	jmp	.L24
	.p2align 4,,10
	.p2align 3
.L22:
	sall	$16, %r10d
	andl	$-2080440320, %r10d
	orl	$1006632960, %r10d
.L29:
	imull	$1664525, %edx, %edx
	addl	$1013904223, %edx
	movl	%edx, %esi
	shrl	$8, %esi
	imull	$678152731, %esi, %r11d
	cmpl	$226050910, %r11d
	ja	.L27
	imulq	$1808407283, %rsi, %rsi
	shrq	$35, %rsi
	movl	%esi, %r11d
	imulq	%rbp, %r11
	shrq	$35, %r11
	leal	(%r11,%r11,2), %r11d
	sall	$2, %r11d
	subl	%r11d, %esi
	movzwl	(%r12,%rsi,2), %esi
.L48:
	imull	$1664525, %edx, %edx
	orl	%r10d, %esi
	addq	$4, %rdi
	movl	%esi, -4(%rdi)
	addl	$1013904223, %edx
	cmpq	%rdi, %r8
	je	.L52
.L24:
	imull	$-1354167659, %edx, %edx
	subl	$775096599, %edx
	movl	%edx, %r10d
	shrl	$8, %r10d
	imull	$678152731, %r10d, %esi
	cmpl	$226050910, %esi
	ja	.L22
	imulq	$1808407283, %r10, %r10
	shrq	$35, %r10
	movl	%r10d, %esi
	imulq	%rbp, %rsi
	shrq	$35, %rsi
	leal	(%rsi,%rsi,2), %esi
	sall	$2, %esi
	subl	%esi, %r10d
	movzwl	(%r12,%r10,2), %r10d
	sall	$16, %r10d
	jmp	.L29
	.p2align 4,,10
	.p2align 3
.L27:
	andl	$33791, %esi
	orl	$15360, %esi
	jmp	.L48
.L52:
	leaq	c(%rip), %rsi
	.p2align 4,,10
	.p2align 3
.L30:
	imull	$-1432516515, %eax, %eax
	addq	$4, %rsi
	addl	$1649599747, %eax
	movl	%eax, %edx
	shrl	$8, %edx
	andl	$4095, %edx
	addl	$1065353216, %edx
	movl	%edx, -4(%rsi)
	cmpq	%rsi, %rbx
	jne	.L30
.L31:
	imulq	%rbp, %rcx
	movl	%eax, seed(%rip)
	movq	%rcx, %rdx
	shrq	$33, %rdx
	leal	(%rdx,%rdx,2), %eax
	movl	%r9d, %edx
	subl	%eax, %edx
	movl	$64, %eax
#APP
# 54 "tile_halves.c" 1
	tileloadd	(%r15,%rax,1), %tmm1
# 0 "" 2
# 55 "tile_halves.c" 1
	tileloadd	(%r14,%rax,1), %tmm2
# 0 "" 2
# 56 "tile_halves.c" 1
	tileloadd	(%r13,%rax,1), %tmm0
# 0 "" 2
#NO_APP
	testl	%edx, %edx
	jne	.L4
#APP
# 58 "tile_halves.c" 1
	tdpfp16ps	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
.L5:
	movl	$64, %eax
#APP
# 63 "tile_halves.c" 1
	tilestored	%tmm0, (%r13,%rax,1)
# 0 "" 2
#NO_APP
	leaq	c(%rip), %r13
	movl	$-2128831035, %r8d
	movq	%r13, %rax
	.p2align 4,,10
	.p2align 3
.L7:
	xorl	(%rax), %r8d
	addq	$4, %rax
	imull	$16777619, %r8d, %r8d
	cmpq	%rax, %rbx
	jne	.L7
	movl	c(%rip), %ecx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	movl	%r9d, 12(%rsp)
	call	__printf_chk@PLT
	movl	12(%rsp), %r9d
	addl	$1, %r9d
	cmpl	$24, %r9d
	jne	.L2
	movq	88(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L53
	addq	$104, %rsp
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
.L4:
	.cfi_restore_state
	cmpl	$1, %edx
	je	.L54
#APP
# 62 "tile_halves.c" 1
	tcmmrlfp16ps	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	jmp	.L5
.L33:
	xorl	%esi, %esi
	.p2align 4,,10
	.p2align 3
.L12:
	imull	$1664525, %eax, %eax
	addl	$1013904223, %eax
	imull	$1664525, %eax, %edx
	sall	$8, %eax
	andl	$-2080440320, %eax
	addl	$1013904223, %edx
	movl	%edx, %edi
	imull	$1664525, %edx, %edx
	shrl	$8, %edi
	andl	$33791, %edi
	orl	%edi, %eax
	addl	$1013904223, %edx
	orl	$1006648320, %eax
	movl	%eax, (%r15,%rsi)
	imull	$1664525, %edx, %eax
	sall	$8, %edx
	andl	$-2080440320, %edx
	addl	$1013904223, %eax
	movl	%eax, %edi
	imull	$1664525, %eax, %eax
	shrl	$8, %edi
	andl	$33791, %edi
	orl	%edi, %edx
	addl	$1013904223, %eax
	orl	$1006648320, %edx
	movl	%edx, (%r14,%rsi)
	movl	%eax, %edx
	shrl	$8, %edx
	andl	$4095, %edx
	addl	$1065353216, %edx
	movl	%edx, 0(%r13,%rsi)
	addq	$4, %rsi
	cmpq	$1024, %rsi
	jne	.L12
	jmp	.L31
.L50:
	leaq	a(%rip), %rsi
	movl	%eax, %edx
	leaq	1024(%rsi), %rdi
	.p2align 4,,10
	.p2align 3
.L10:
	imull	$1664525, %edx, %edx
	addq	$4, %rsi
	addl	$1013904223, %edx
	imull	$1664525, %edx, %r8d
	shrl	$8, %edx
	sall	$16, %edx
	addl	$1013904223, %r8d
	movl	%r8d, %r10d
	imull	$-1354167659, %r8d, %r8d
	shrl	$8, %r10d
	movzwl	%r10w, %r10d
	orl	%r10d, %edx
	movl	%edx, -4(%rsi)
	leal	-775096599(%r8), %edx
	cmpq	%rsi, %rdi
	jne	.L10
	leaq	c(%rip), %rsi
	movl	%eax, %edx
	.p2align 4,,10
	.p2align 3
.L11:
	imull	$-1432516515, %edx, %edx
	addq	$4, %rsi
	addl	$1649599747, %edx
	movl	%edx, %edi
	shrl	$8, %edi
	imull	$77773, %edi, %edi
	movl	%edi, -4(%rsi)
	cmpq	%rbx, %rsi
	jne	.L11
	leaq	b(%rip), %rdx
	leaq	1024(%rdx), %rsi
	.p2align 4,,10
	.p2align 3
.L3:
	imull	$-1354167659, %eax, %eax
	addq	$4, %rdx
	subl	$775096599, %eax
	imull	$1664525, %eax, %edi
	shrl	$8, %eax
	sall	$16, %eax
	addl	$1013904223, %edi
	movl	%edi, %r8d
	imull	$1664525, %edi, %edi
	shrl	$8, %r8d
	movzwl	%r8w, %r8d
	orl	%r8d, %eax
	movl	%eax, -4(%rdx)
	leal	1013904223(%rdi), %eax
	cmpq	%rdx, %rsi
	jne	.L3
	jmp	.L31
.L54:
#APP
# 60 "tile_halves.c" 1
	tcmmimfp16ps	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	jmp	.L5
.L34:
	xorl	%esi, %esi
	.p2align 4,,10
	.p2align 3
.L13:
	imull	$1664525, %eax, %eax
	leal	1013904223(%rax), %edi
	imull	$1664525, %edi, %r8d
	shrl	$8, %edi
	sall	$16, %edi
	addl	$1013904223, %r8d
	imull	$1664525, %r8d, %eax
	shrl	$8, %r8d
	movzwl	%r8w, %r8d
	orl	%r8d, %edi
	addl	$1013904223, %eax
	movl	%edi, (%r15,%rsi)
	imull	$1664525, %eax, %edx
	shrl	$8, %eax
	sall	$16, %eax
	addl	$1013904223, %edx
	movl	%edx, %edi
	shrl	$8, %edi
	movzwl	%di, %edi
	orl	%edi, %eax
	movl	%eax, (%r14,%rsi)
	imull	$1664525, %edx, %eax
	addl	$1013904223, %eax
	movl	%eax, %edx
	shrl	$8, %edx
	andl	$4095, %edx
	addl	$1065353216, %edx
	movl	%edx, 0(%r13,%rsi)
	addq	$4, %rsi
	cmpq	$1024, %rsi
	jne	.L13
	jmp	.L31
.L53:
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
