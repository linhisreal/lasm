	.file	"tiles.c"
	.text
	.data
	.align 4
	.type	seed, @object
	.size	seed, 4
seed:
	.long	12345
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
	.local	a
	.comm	a,1024,32
	.local	b
	.comm	b,1024,32
	.local	c
	.comm	c,1024,32
	.type	hash, @function
hash:
.LFB4864:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, -24(%rbp)
	movl	$-2128831035, -8(%rbp)
	movl	$0, -4(%rbp)
	jmp	.L4
.L5:
	movl	-4(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movl	(%rax), %eax
	xorl	-8(%rbp), %eax
	imull	$16777619, %eax, %eax
	movl	%eax, -8(%rbp)
	addl	$1, -4(%rbp)
.L4:
	cmpl	$255, -4(%rbp)
	jle	.L5
	movl	-8(%rbp), %eax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4864:
	.size	hash, .-hash
	.type	brain, @function
brain:
.LFB4865:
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
	jne	.L8
	movl	-4(%rbp), %eax
	andl	$33023, %eax
	orb	$63, %ah
	jmp	.L9
.L8:
	cmpl	$1, -20(%rbp)
	jne	.L10
	movl	-4(%rbp), %eax
	movzwl	%ax, %eax
	jmp	.L9
.L10:
	cmpl	$2, -20(%rbp)
	jne	.L11
	movl	-4(%rbp), %eax
	andl	$33023, %eax
	movl	%eax, %edx
	movl	-4(%rbp), %eax
	andl	$65536, %eax
	testl	%eax, %eax
	je	.L12
	movl	$128, %eax
	jmp	.L13
.L12:
	movl	$16128, %eax
.L13:
	orl	%edx, %eax
	jmp	.L9
.L11:
	movl	-4(%rbp), %ecx
	movl	%ecx, %edx
	movl	$2987803337, %eax
	imulq	%rdx, %rax
	shrq	$32, %rax
	shrl	$4, %eax
	imull	$23, %eax, %edx
	movl	%ecx, %eax
	subl	%edx, %eax
	testl	%eax, %eax
	je	.L14
	movl	-4(%rbp), %eax
	andl	$33023, %eax
	orb	$63, %ah
	jmp	.L9
.L14:
	movl	-4(%rbp), %eax
	movl	%eax, %edx
	movl	$2987803337, %eax
	imulq	%rdx, %rax
	shrq	$32, %rax
	movl	%eax, %ecx
	shrl	$4, %ecx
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
	leaq	special.1(%rip), %rax
	movzwl	(%rdx,%rax), %eax
	movzwl	%ax, %eax
.L9:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4865:
	.size	brain, .-brain
	.section	.rodata
.LC0:
	.string	"%s %08x %08x %08x\n"
	.text
	.type	show, @function
show:
.LFB4866:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movq	%rdi, -8(%rbp)
	movl	$1024, %edx
	movl	$85, %esi
	leaq	c(%rip), %rax
	movq	%rax, %rdi
	call	memset@PLT
	leaq	c(%rip), %rax
	movl	$64, %edx
#APP
# 50 "tiles.c" 1
	tilestored	%tmm0, (%rax,%rdx,1)
# 0 "" 2
#NO_APP
	leaq	c(%rip), %rax
	movq	%rax, %rdi
	call	hash
	movl	%eax, %esi
	movl	68+c(%rip), %ecx
	movl	c(%rip), %edx
	movq	-8(%rbp), %rax
	movl	%esi, %r8d
	movq	%rax, %rsi
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4866:
	.size	show, .-show
	.section	.rodata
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
.LFB4867:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%rbx
	subq	$216, %rsp
	.cfi_offset 3, -24
	movq	%fs:40, %rax
	movq	%rax, -24(%rbp)
	xorl	%eax, %eax
	movl	$18, %edx
	movl	$4131, %esi
	movl	$158, %edi
	movl	$0, %eax
	call	syscall@PLT
	testq	%rax, %rax
	je	.L18
	movl	$1, %eax
	jmp	.L19
.L18:
	movl	$0, -216(%rbp)
	jmp	.L20
.L33:
	movl	-216(%rbp), %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rax, %rdx
	leaq	sizes.0(%rip), %rax
	movzbl	(%rdx,%rax), %eax
	movzbl	%al, %eax
	movl	%eax, -196(%rbp)
	movl	-216(%rbp), %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rax, %rdx
	leaq	1+sizes.0(%rip), %rax
	movzbl	(%rdx,%rax), %eax
	movzbl	%al, %eax
	movl	%eax, -192(%rbp)
	movl	-216(%rbp), %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rax, %rdx
	leaq	2+sizes.0(%rip), %rax
	movzbl	(%rdx,%rax), %eax
	movzbl	%al, %eax
	movl	%eax, -188(%rbp)
	pxor	%xmm0, %xmm0
	movaps	%xmm0, -160(%rbp)
	movaps	%xmm0, -144(%rbp)
	movaps	%xmm0, -128(%rbp)
	movaps	%xmm0, -112(%rbp)
	movb	$1, -160(%rbp)
	movl	$0, -212(%rbp)
	jmp	.L21
.L26:
	cmpl	$2, -212(%rbp)
	jne	.L22
	movl	-188(%rbp), %eax
	movl	%eax, %edx
	jmp	.L23
.L22:
	movl	-196(%rbp), %eax
	movl	%eax, %edx
.L23:
	movl	-212(%rbp), %eax
	cltq
	movb	%dl, -112(%rbp,%rax)
	cmpl	$1, -212(%rbp)
	jne	.L24
	movl	-188(%rbp), %eax
	sall	$2, %eax
	jmp	.L25
.L24:
	movl	-192(%rbp), %eax
.L25:
	movl	-212(%rbp), %edx
	movslq	%edx, %rdx
	addq	$8, %rdx
	movw	%ax, -160(%rbp,%rdx,2)
	addl	$1, -212(%rbp)
.L21:
	cmpl	$2, -212(%rbp)
	jle	.L26
	leaq	-160(%rbp), %rax
	movq	%rax, -176(%rbp)
	movq	-176(%rbp), %rax
	ldtilecfg	(%rax)
	nop
	leaq	-96(%rbp), %rax
	movq	%rax, -184(%rbp)
	movq	-184(%rbp), %rax
	sttilecfg	(%rax)
	nop
	leaq	-96(%rbp), %rcx
	leaq	-160(%rbp), %rax
	movl	$64, %edx
	movq	%rcx, %rsi
	movq	%rax, %rdi
	call	memcmp@PLT
	movl	%eax, %ecx
	movl	-192(%rbp), %edx
	movl	-196(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC1(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, -208(%rbp)
	jmp	.L27
.L28:
	call	next
	imull	$77773, %eax, %eax
	movl	-208(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,4), %rcx
	leaq	a(%rip), %rdx
	movl	%eax, (%rcx,%rdx)
	call	next
	imull	$77773, %eax, %eax
	movl	-208(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,4), %rcx
	leaq	b(%rip), %rdx
	movl	%eax, (%rcx,%rdx)
	call	next
	movl	-208(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,4), %rcx
	leaq	c(%rip), %rdx
	movl	%eax, (%rcx,%rdx)
	addl	$1, -208(%rbp)
.L27:
	cmpl	$255, -208(%rbp)
	jle	.L28
	leaq	a(%rip), %rax
	movl	$64, %edx
#APP
# 74 "tiles.c" 1
	tileloadd	(%rax,%rdx,1), %tmm1
# 0 "" 2
#NO_APP
	leaq	b(%rip), %rax
	movl	$64, %edx
#APP
# 75 "tiles.c" 1
	tileloaddt1	(%rax,%rdx,1), %tmm2
# 0 "" 2
#NO_APP
	leaq	c(%rip), %rax
	movl	$64, %edx
#APP
# 76 "tiles.c" 1
	tileloadd	(%rax,%rdx,1), %tmm0
# 0 "" 2
# 77 "tiles.c" 1
	tdpbssd	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	leaq	.LC2(%rip), %rax
	movq	%rax, %rdi
	call	show
#APP
# 79 "tiles.c" 1
	tdpbsud	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	leaq	.LC3(%rip), %rax
	movq	%rax, %rdi
	call	show
#APP
# 81 "tiles.c" 1
	tdpbusd	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	leaq	.LC4(%rip), %rax
	movq	%rax, %rdi
	call	show
#APP
# 83 "tiles.c" 1
	tdpbuud	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	leaq	.LC5(%rip), %rax
	movq	%rax, %rdi
	call	show
#APP
# 85 "tiles.c" 1
	tilezero	%tmm0
# 0 "" 2
# 86 "tiles.c" 1
	tdpbuud	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	leaq	.LC6(%rip), %rax
	movq	%rax, %rdi
	call	show
	movl	$0, -204(%rbp)
	jmp	.L29
.L32:
	movl	$0, -200(%rbp)
	jmp	.L30
.L31:
	movl	-204(%rbp), %eax
	movl	%eax, %edi
	call	brain
	sall	$16, %eax
	movl	%eax, %ecx
	movl	-200(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	a(%rip), %rax
	movl	%ecx, (%rdx,%rax)
	movl	-204(%rbp), %eax
	movl	%eax, %edi
	call	brain
	movl	-200(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,4), %rcx
	leaq	a(%rip), %rdx
	movl	(%rcx,%rdx), %edx
	orl	%edx, %eax
	movl	%eax, %ecx
	movl	-200(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	a(%rip), %rax
	movl	%ecx, (%rdx,%rax)
	movl	-204(%rbp), %eax
	movl	%eax, %edi
	call	brain
	sall	$16, %eax
	movl	%eax, %ecx
	movl	-200(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	b(%rip), %rax
	movl	%ecx, (%rdx,%rax)
	movl	-204(%rbp), %eax
	movl	%eax, %edi
	call	brain
	movl	-200(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,4), %rcx
	leaq	b(%rip), %rdx
	movl	(%rcx,%rdx), %edx
	orl	%edx, %eax
	movl	%eax, %ecx
	movl	-200(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	b(%rip), %rax
	movl	%ecx, (%rdx,%rax)
	movl	-204(%rbp), %eax
	movl	%eax, %edi
	call	brain
	sall	$16, %eax
	movl	%eax, %ebx
	call	next
	movzwl	%ax, %eax
	orl	%eax, %ebx
	movl	%ebx, %ecx
	movl	-200(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	c(%rip), %rax
	movl	%ecx, (%rdx,%rax)
	addl	$1, -200(%rbp)
.L30:
	cmpl	$255, -200(%rbp)
	jle	.L31
	leaq	a(%rip), %rax
	movl	$64, %edx
#APP
# 96 "tiles.c" 1
	tileloadd	(%rax,%rdx,1), %tmm1
# 0 "" 2
#NO_APP
	leaq	b(%rip), %rax
	movl	$64, %edx
#APP
# 97 "tiles.c" 1
	tileloadd	(%rax,%rdx,1), %tmm2
# 0 "" 2
#NO_APP
	leaq	c(%rip), %rax
	movl	$64, %edx
#APP
# 98 "tiles.c" 1
	tileloadd	(%rax,%rdx,1), %tmm0
# 0 "" 2
# 99 "tiles.c" 1
	tdpbf16ps	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	leaq	.LC7(%rip), %rax
	movq	%rax, %rdi
	call	show
#APP
# 101 "tiles.c" 1
	tdpbf16ps	%tmm2, %tmm1, %tmm0
# 0 "" 2
#NO_APP
	leaq	.LC8(%rip), %rax
	movq	%rax, %rdi
	call	show
	addl	$1, -204(%rbp)
.L29:
	cmpl	$3, -204(%rbp)
	jle	.L32
	addl	$1, -216(%rbp)
.L20:
	cmpl	$4, -216(%rbp)
	jle	.L33
	leaq	512+a(%rip), %rax
	movq	$-32, %rdx
#APP
# 106 "tiles.c" 1
	tileloadd	(%rax,%rdx,1), %tmm0
# 0 "" 2
#NO_APP
	leaq	.LC9(%rip), %rax
	movq	%rax, %rdi
	call	show
#APP
# 56 "/usr/lib/gcc/x86_64-linux-gnu/13/include/amxtileintrin.h" 1
	tilerelease
# 0 "" 2
#NO_APP
	nop
	movl	$1024, %edx
	movl	$1, %esi
	leaq	c(%rip), %rax
	movq	%rax, %rdi
	call	memset@PLT
	leaq	c(%rip), %rax
	movq	%rax, -168(%rbp)
	movq	-168(%rbp), %rax
	sttilecfg	(%rax)
	nop
	movl	60+c(%rip), %edx
	movl	c(%rip), %eax
	movl	%eax, %esi
	leaq	.LC10(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, %eax
.L19:
	movq	-24(%rbp), %rdx
	subq	%fs:40, %rdx
	je	.L34
	call	__stack_chk_fail@PLT
.L34:
	movq	-8(%rbp), %rbx
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4867:
	.size	main, .-main
	.section	.rodata
	.align 16
	.type	special.1, @object
	.size	special.1, 24
special.1:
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
	.type	sizes.0, @object
	.size	sizes.0, 15
sizes.0:
	.ascii	"\020@\020"
	.ascii	"\001\004\001"
	.ascii	"\005\f\007"
	.ascii	"\020\b\003"
	.ascii	"\003<\020"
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
