	.file	"tiles.c"
	.text
	.type	next, @function
next:
.LFB6482:
	.cfi_startproc
	imull	$1664525, seed(%rip), %eax
	addl	$1013904223, %eax
	movl	%eax, seed(%rip)
	shrl	$8, %eax
	ret
	.cfi_endproc
.LFE6482:
	.size	next, .-next
	.type	brain, @function
brain:
.LFB6484:
	.cfi_startproc
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movl	%edi, %ebx
	call	next
	testl	%ebx, %ebx
	je	.L11
	cmpl	$1, %ebx
	je	.L12
	cmpl	$2, %ebx
	je	.L13
	movl	%eax, %edx
	movl	$2987803337, %ecx
	imulq	%rcx, %rdx
	shrq	$36, %rdx
	imull	$23, %edx, %edx
	cmpl	%edx, %eax
	je	.L8
	andl	$33023, %eax
	orb	$63, %ah
	jmp	.L2
.L11:
	andl	$33023, %eax
	orb	$63, %ah
.L2:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L12:
	.cfi_restore_state
	movzwl	%ax, %eax
	jmp	.L2
.L13:
	movl	%eax, %edx
	andl	$33023, %edx
	andl	$65536, %eax
	cmpl	$1, %eax
	sbbl	%eax, %eax
	andl	$16000, %eax
	subl	$-128, %eax
	orl	%edx, %eax
	jmp	.L2
.L8:
	movl	%eax, %eax
	movl	$2987803337, %edx
	imulq	%rdx, %rax
	shrq	$36, %rax
	movl	%eax, %edx
	movl	$2863311531, %ecx
	imulq	%rcx, %rdx
	shrq	$35, %rdx
	leal	(%rdx,%rdx,2), %edx
	sall	$2, %edx
	subl	%edx, %eax
	leaq	special.0(%rip), %rdx
	movzwl	(%rdx,%rax,2), %eax
	jmp	.L2
	.cfi_endproc
.LFE6484:
	.size	brain, .-brain
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%s %08x %08x %08x\n"
	.text
	.type	show, @function
show:
.LFB6485:
	.cfi_startproc
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movq	%rdi, %rsi
	leaq	c(%rip), %rdx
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
	movq	%rdx, %rax
	movl	$-2128831035, %r9d
.L15:
	xorl	(%rax), %r9d
	imull	$16777619, %r9d, %r9d
	addq	$4, %rax
	cmpq	%rdi, %rax
	jne	.L15
	movl	68+c(%rip), %r8d
	movl	c(%rip), %ecx
	movq	%rsi, %rdx
	leaq	.LC0(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	ret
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
	.text
	.globl	main
	.type	main, @function
main:
.LFB6486:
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
	subq	$168, %rsp
	.cfi_def_cfa_offset 224
	movq	%fs:40, %rax
	movq	%rax, 152(%rsp)
	xorl	%eax, %eax
	movl	$18, %edx
	movl	$4131, %esi
	movl	$158, %edi
	call	syscall@PLT
	movq	%rax, %rdx
	movl	$1, %eax
	testq	%rdx, %rdx
	jne	.L18
	leaq	sizes.1(%rip), %rax
	movq	%rax, 8(%rsp)
	jmp	.L24
.L23:
	addq	$3, 8(%rsp)
	movq	8(%rsp), %rax
	leaq	15+sizes.1(%rip), %rcx
	cmpq	%rax, %rcx
	je	.L31
.L24:
	movq	8(%rsp), %rax
	movzbl	(%rax), %ebx
	movzbl	1(%rax), %ebp
	movzbl	2(%rax), %ecx
	pxor	%xmm0, %xmm0
	movups	%xmm0, 17(%rsp)
	movups	%xmm0, 33(%rsp)
	movups	%xmm0, 49(%rsp)
	movups	%xmm0, 64(%rsp)
	movb	$1, 16(%rsp)
	movb	%bl, 64(%rsp)
	movzbl	%bpl, %edx
	movw	%dx, 32(%rsp)
	movb	%bl, 65(%rsp)
	movzbl	%cl, %eax
	sall	$2, %eax
	movw	%ax, 34(%rsp)
	movb	%cl, 66(%rsp)
	movw	%dx, 36(%rsp)
	leaq	16(%rsp), %rdi
	ldtilecfg	(%rdi)
	leaq	80(%rsp), %rsi
	sttilecfg	80(%rsp)
	movl	$64, %edx
	call	memcmp@PLT
	movl	%eax, %r8d
	movzbl	%bpl, %ecx
	movzbl	%bl, %edx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$0, %ebx
.L20:
	call	next
	imull	$77773, %eax, %eax
	leaq	a(%rip), %rsi
	movl	%eax, (%rsi,%rbx)
	call	next
	imull	$77773, %eax, %eax
	leaq	b(%rip), %rcx
	movl	%eax, (%rcx,%rbx)
	call	next
	leaq	c(%rip), %rdx
	movl	%eax, (%rdx,%rbx)
	addq	$4, %rbx
	cmpq	$1024, %rbx
	jne	.L20
	movl	$64, %eax
	leaq	a(%rip), %rsi
#APP
# 74 "tiles.c" 1
	tileloadd	(%rsi,%rax,1), %tmm1
# 0 "" 2
#NO_APP
	leaq	b(%rip), %rcx
#APP
# 75 "tiles.c" 1
	tileloaddt1	(%rcx,%rax,1), %tmm2
# 0 "" 2
# 76 "tiles.c" 1
	tileloadd	(%rdx,%rax,1), %tmm0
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
	call	show
	movl	$0, %r12d
	leaq	1024+a(%rip), %r15
.L21:
	leaq	a(%rip), %rbp
	leaq	b(%rip), %r13
	leaq	c(%rip), %r14
.L22:
	movl	%r12d, %edi
	call	brain
	sall	$16, %eax
	movl	%eax, 0(%rbp)
	movl	%r12d, %edi
	call	brain
	orl	%eax, 0(%rbp)
	movl	%r12d, %edi
	call	brain
	sall	$16, %eax
	movl	%eax, 0(%r13)
	movl	%r12d, %edi
	call	brain
	orl	%eax, 0(%r13)
	movl	%r12d, %edi
	call	brain
	movl	%eax, %ebx
	call	next
	sall	$16, %ebx
	movzwl	%ax, %eax
	orl	%eax, %ebx
	movl	%ebx, (%r14)
	addq	$4, %rbp
	addq	$4, %r13
	addq	$4, %r14
	cmpq	%r15, %rbp
	jne	.L22
	movl	$64, %eax
	leaq	a(%rip), %rsi
#APP
# 96 "tiles.c" 1
	tileloadd	(%rsi,%rax,1), %tmm1
# 0 "" 2
#NO_APP
	leaq	b(%rip), %rcx
#APP
# 97 "tiles.c" 1
	tileloadd	(%rcx,%rax,1), %tmm2
# 0 "" 2
#NO_APP
	leaq	c(%rip), %rdx
#APP
# 98 "tiles.c" 1
	tileloadd	(%rdx,%rax,1), %tmm0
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
	call	show
	addl	$1, %r12d
	cmpl	$4, %r12d
	jne	.L21
	jmp	.L23
.L31:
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
	leaq	c(%rip), %rdx
	movl	$128, %ecx
	movabsq	$72340172838076673, %rax
	movq	%rdx, %rdi
	rep stosq
	sttilecfg	c(%rip)
	movl	60+c(%rip), %ecx
	movl	c(%rip), %edx
	leaq	.LC10(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$0, %eax
.L18:
	movq	152(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L32
	addq	$168, %rsp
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
.L32:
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
