	.file	"tiles.c"
	.text
	.p2align 4
	.type	brain, @function
brain:
.LFB6484:
	.cfi_startproc
	imull	$1664525, seed(%rip), %eax
	addl	$1013904223, %eax
	movl	%eax, seed(%rip)
	shrl	$8, %eax
	testl	%edi, %edi
	je	.L9
	cmpl	$1, %edi
	je	.L11
	cmpl	$2, %edi
	je	.L12
	imull	$-373475417, %eax, %edx
	cmpl	$186737708, %edx
	ja	.L9
	movl	$2987803337, %edx
	movl	$2863311531, %ecx
	imulq	%rdx, %rax
	shrq	$36, %rax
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
.L9:
	andl	$33023, %eax
	orb	$63, %ah
	ret
	.p2align 4,,10
	.p2align 3
.L12:
	movl	%eax, %edx
	andl	$65536, %eax
	andl	$33023, %edx
	cmpl	$1, %eax
	sbbl	%eax, %eax
	andl	$16000, %eax
	subl	$-128, %eax
	orl	%edx, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L11:
	movzwl	%ax, %eax
	ret
	.cfi_endproc
.LFE6484:
	.size	brain, .-brain
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%s %08x %08x %08x\n"
	.text
	.p2align 4
	.type	show, @function
show:
.LFB6485:
	.cfi_startproc
	leaq	c(%rip), %rdx
	movq	%rdi, %rsi
	movl	$128, %ecx
	movabsq	$6148914691236517205, %rax
	movq	%rdx, %rdi
	rep stosq
	movl	$64, %eax
#APP
# 50 "tiles.c" 1
	tilestored	%tmm0, (%rdx,%rax,1)
# 0 "" 2
#NO_APP
	movl	$-2128831035, %r9d
	movq	%rdx, %rax
	.p2align 4,,10
	.p2align 3
.L14:
	xorl	(%rax), %r9d
	addq	$4, %rax
	imull	$16777619, %r9d, %r9d
	cmpq	%rax, %rdi
	jne	.L14
	movl	c(%rip), %ecx
	movq	%rsi, %rdx
	movl	$2, %edi
	xorl	%eax, %eax
	movl	68+c(%rip), %r8d
	leaq	.LC0(%rip), %rsi
	jmp	__printf_chk@PLT
	.cfi_endproc
.LFE6485:
	.size	show, .-show
	.section	.rodata.str1.1
.LC1:
	.string	"%d %d %d\n"
.LC2:
	.string	"ssd"
.LC3:
	.string	"sud"
.LC4:
	.string	"usd"
.LC5:
	.string	"uud"
.LC6:
	.string	"zero"
.LC7:
	.string	"bf16"
.LC8:
	.string	"again"
.LC9:
	.string	"back"
.LC10:
	.string	"%x %x\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB6486:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movl	$18, %edx
	movl	$4131, %esi
	movl	$158, %edi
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
	subq	$184, %rsp
	.cfi_def_cfa_offset 240
	movq	%fs:40, %rax
	movq	%rax, 168(%rsp)
	xorl	%eax, %eax
	call	syscall@PLT
	movq	%rax, %rdx
	movl	$1, %eax
	testq	%rdx, %rdx
	jne	.L16
	leaq	32(%rsp), %rax
	leaq	a(%rip), %r13
	movq	%rax, 16(%rsp)
	leaq	96(%rsp), %rax
	leaq	sizes.1(%rip), %r9
	movq	%rax, 24(%rsp)
	leaq	b(%rip), %r12
	leaq	c(%rip), %rbp
	leaq	1024(%r13), %rbx
.L22:
	movzbl	(%r9), %r14d
	movzbl	2(%r9), %esi
	pxor	%xmm0, %xmm0
	movq	%r9, 8(%rsp)
	movzbl	1(%r9), %edx
	movups	%xmm0, 65(%rsp)
	movq	16(%rsp), %rdi
	movzbl	%r14b, %eax
	movl	%r14d, %ecx
	movups	%xmm0, 80(%rsp)
	movb	%cl, %ah
	movups	%xmm0, 49(%rsp)
	movl	%edx, %r15d
	movw	%ax, 80(%rsp)
	movzbl	%sil, %eax
	sall	$2, %eax
	movups	%xmm0, 33(%rsp)
	movb	$1, 32(%rsp)
	movw	%dx, 48(%rsp)
	movw	%ax, 50(%rsp)
	movb	%sil, 82(%rsp)
	movw	%dx, 52(%rsp)
	ldtilecfg	(%rdi)
	movq	24(%rsp), %rax
	sttilecfg	(%rax)
	movl	$64, %edx
	movq	%rax, %rsi
	call	memcmp@PLT
	movzbl	%r14b, %edx
	movzbl	%r15b, %ecx
	leaq	.LC1(%rip), %rsi
	movl	%eax, %r8d
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	seed(%rip), %eax
	movq	8(%rsp), %r9
	xorl	%edx, %edx
	.p2align 4,,10
	.p2align 3
.L18:
	imull	$1664525, %eax, %eax
	addl	$1013904223, %eax
	movl	%eax, %ecx
	imull	$1664525, %eax, %eax
	shrl	$8, %ecx
	imull	$77773, %ecx, %ecx
	addl	$1013904223, %eax
	movl	%ecx, 0(%r13,%rdx)
	movl	%eax, %ecx
	imull	$1664525, %eax, %eax
	shrl	$8, %ecx
	imull	$77773, %ecx, %ecx
	addl	$1013904223, %eax
	movl	%ecx, (%r12,%rdx)
	movl	%eax, %ecx
	shrl	$8, %ecx
	movl	%ecx, 0(%rbp,%rdx)
	addq	$4, %rdx
	cmpq	$1024, %rdx
	jne	.L18
	movl	%eax, seed(%rip)
	movl	$64, %eax
	movq	%r9, 8(%rsp)
#APP
# 74 "tiles.c" 1
	tileloadd	(%r13,%rax,1), %tmm1
# 0 "" 2
# 75 "tiles.c" 1
	tileloaddt1	(%r12,%rax,1), %tmm2
# 0 "" 2
# 76 "tiles.c" 1
	tileloadd	(%rbp,%rax,1), %tmm0
# 0 "" 2
# 77 "tiles.c" 1
	tdpbssd	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	leaq	.LC2(%rip), %rdi
	call	show
#APP
# 79 "tiles.c" 1
	tdpbsud	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	leaq	.LC3(%rip), %rdi
	call	show
#APP
# 81 "tiles.c" 1
	tdpbusd	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	leaq	.LC4(%rip), %rdi
	call	show
#APP
# 83 "tiles.c" 1
	tdpbuud	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	leaq	.LC5(%rip), %rdi
	call	show
#APP
# 85 "tiles.c" 1
	tilezero	%tmm0
# 0 "" 2
# 86 "tiles.c" 1
	tdpbuud	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	leaq	.LC6(%rip), %rdi
	xorl	%r15d, %r15d
	movl	$64, %r14d
	call	show
.L19:
	leaq	a(%rip), %rsi
	leaq	b(%rip), %r9
	leaq	c(%rip), %r10
	.p2align 4,,10
	.p2align 3
.L20:
	movl	%r15d, %edi
	addq	$4, %r10
	call	brain
	sall	$16, %eax
	movl	%eax, (%rsi)
	call	brain
	orl	%eax, (%rsi)
	addq	$4, %rsi
	call	brain
	sall	$16, %eax
	movl	%eax, (%r9)
	call	brain
	orl	%eax, (%r9)
	addq	$4, %r9
	call	brain
	imull	$1664525, seed(%rip), %edx
	sall	$16, %eax
	addl	$1013904223, %edx
	movl	%edx, seed(%rip)
	shrl	$8, %edx
	movzwl	%dx, %edx
	orl	%eax, %edx
	movl	%edx, -4(%r10)
	cmpq	%rsi, %rbx
	jne	.L20
#APP
# 96 "tiles.c" 1
	tileloadd	(%r13,%r14,1), %tmm1
# 0 "" 2
# 97 "tiles.c" 1
	tileloadd	(%r12,%r14,1), %tmm2
# 0 "" 2
# 98 "tiles.c" 1
	tileloadd	(%rbp,%r14,1), %tmm0
# 0 "" 2
# 99 "tiles.c" 1
	tdpbf16ps	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	leaq	.LC7(%rip), %rdi
	call	show
#APP
# 101 "tiles.c" 1
	tdpbf16ps	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	leaq	.LC8(%rip), %rdi
	addl	$1, %r15d
	call	show
	cmpl	$4, %r15d
	jne	.L19
	movq	8(%rsp), %r9
	leaq	15+sizes.1(%rip), %rax
	addq	$3, %r9
	cmpq	%rax, %r9
	jne	.L22
	leaq	512+a(%rip), %rax
	movq	$-32, %rdx
#APP
# 106 "tiles.c" 1
	tileloadd	(%rax,%rdx,1), %tmm0
# 0 "" 2
#NO_APP
	leaq	.LC9(%rip), %rdi
	call	show
#APP
# 56 "/usr/lib/gcc/x86_64-linux-gnu/13/include/amxtileintrin.h" 1
	tilerelease
# 0 "" 2
#NO_APP
	movabsq	$72340172838076673, %rax
	movq	%rbp, %rdi
	movl	$128, %ecx
	rep stosq
	sttilecfg	c(%rip)
	movl	60+c(%rip), %ecx
	movl	c(%rip), %edx
	xorl	%eax, %eax
	leaq	.LC10(%rip), %rsi
	movl	$2, %edi
	call	__printf_chk@PLT
	xorl	%eax, %eax
.L16:
	movq	168(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L30
	addq	$184, %rsp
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
.L30:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE6486:
	.size	main, .-main
	.section	.rodata
	.align 16
	.type	special.0, @object
	.size	special.0, 24
special.0:
	.value	0
	.value	-32768
	.value	1
	.value	-32641
	.value	128
	.value	32639
	.value	-129
	.value	32640
	.value	-128
	.value	32705
	.value	-94
	.value	32643
	.align 8
	.type	sizes.1, @object
	.size	sizes.1, 15
sizes.1:
	.ascii	"\020@\020"
	.ascii	"\001\004\001"
	.ascii	"\005\f\007"
	.ascii	"\020\b\003"
	.ascii	"\003<\020"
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
	.long	12345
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
