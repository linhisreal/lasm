	.file	"tiles.c"
	.text
	.type	next, @function
next:
.LFB6467:
	.cfi_startproc
	imull	$1664525, seed(%rip), %eax
	addl	$1013904223, %eax
	movl	%eax, seed(%rip)
	shrl	$8, %eax
	ret
	.cfi_endproc
.LFE6467:
	.size	next, .-next
	.type	brain, @function
brain:
.LFB6469:
	.cfi_startproc
	call	next
	movl	%eax, %ecx
	testl	%edi, %edi
	je	.L10
	cmpl	$1, %edi
	jne	.L5
	movzwl	%ax, %ecx
	jmp	.L2
.L5:
	cmpl	$2, %edi
	jne	.L6
	andl	$65536, %ecx
	andl	$33023, %eax
	cmpl	$1, %ecx
	sbbl	%ecx, %ecx
	andl	$16000, %ecx
	subl	$-128, %ecx
	orl	%eax, %ecx
	jmp	.L2
.L6:
	movl	$23, %esi
	xorl	%edx, %edx
	divl	%esi
	testl	%edx, %edx
	je	.L8
.L10:
	andl	$33023, %ecx
	orb	$63, %ch
	jmp	.L2
.L8:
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
.LFE6469:
	.size	brain, .-brain
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%s %08x %08x %08x\n"
	.text
	.type	show, @function
show:
.LFB6470:
	.cfi_startproc
	leaq	c(%rip), %rsi
	movq	%rdi, %rdx
	movb	$85, %al
	movl	$1024, %ecx
	movq	%rsi, %rdi
	rep stosb
	movl	$64, %eax
#APP
# 50 "tiles.c" 1
	tilestored	%tmm0, (%rsi,%rax,1)
# 0 "" 2
#NO_APP
	movl	$-2128831035, %r9d
.L13:
	xorl	(%rsi), %r9d
	addq	$4, %rsi
	imull	$16777619, %r9d, %r9d
	cmpq	%rdi, %rsi
	jne	.L13
	movl	68+c(%rip), %r8d
	movl	c(%rip), %ecx
	leaq	.LC0(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	jmp	__printf_chk@PLT
	.cfi_endproc
.LFE6470:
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
	.globl	main
	.type	main, @function
main:
.LFB6471:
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
	subq	$152, %rsp
	.cfi_def_cfa_offset 208
	movq	%fs:40, %rax
	movq	%rax, 136(%rsp)
	xorl	%eax, %eax
	call	syscall@PLT
	movq	%rax, %rdx
	movl	$1, %eax
	testq	%rdx, %rdx
	jne	.L15
	leaq	sizes.1(%rip), %r12
.L21:
	xorl	%eax, %eax
	leaq	9(%rsp), %rdi
	movl	$63, %ecx
	movb	(%r12), %bl
	rep stosb
	movb	2(%r12), %sil
	movzbl	1(%r12), %edx
	leaq	8(%rsp), %rdi
	movb	$1, 8(%rsp)
	movzbl	%sil, %eax
	movb	%bl, 56(%rsp)
	movl	%edx, %ebp
	sall	$2, %eax
	movw	%dx, 24(%rsp)
	movb	%bl, 57(%rsp)
	movw	%ax, 26(%rsp)
	movb	%sil, 58(%rsp)
	movw	%dx, 28(%rsp)
	ldtilecfg	(%rdi)
	leaq	72(%rsp), %rsi
	sttilecfg	72(%rsp)
	movl	$64, %edx
	leaq	a(%rip), %r14
	call	memcmp@PLT
	movzbl	%bl, %edx
	movzbl	%bpl, %ecx
	leaq	.LC1(%rip), %rsi
	movl	%eax, %r8d
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%edx, %edx
.L17:
	call	next
	leaq	b(%rip), %r13
	leaq	c(%rip), %rbp
	imull	$77773, %eax, %eax
	movl	%eax, (%r14,%rdx)
	call	next
	imull	$77773, %eax, %eax
	movl	%eax, 0(%r13,%rdx)
	call	next
	movl	%eax, 0(%rbp,%rdx)
	addq	$4, %rdx
	cmpq	$1024, %rdx
	jne	.L17
	movl	$64, %eax
#APP
# 74 "tiles.c" 1
	tileloadd	(%r14,%rax,1), %tmm1
# 0 "" 2
# 75 "tiles.c" 1
	tileloaddt1	(%r13,%rax,1), %tmm2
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
	xorl	%ebx, %ebx
	leaq	1024+a(%rip), %r15
	call	show
.L18:
	leaq	a(%rip), %r8
	leaq	b(%rip), %r9
	leaq	c(%rip), %r10
.L19:
	movl	%ebx, %edi
	addq	$4, %r10
	call	brain
	sall	$16, %eax
	movl	%eax, (%r8)
	call	brain
	orl	%eax, (%r8)
	addq	$4, %r8
	call	brain
	sall	$16, %eax
	movl	%eax, (%r9)
	call	brain
	orl	%eax, (%r9)
	addq	$4, %r9
	call	brain
	movl	%eax, %edx
	call	next
	sall	$16, %edx
	movzwl	%ax, %eax
	orl	%eax, %edx
	movl	%edx, -4(%r10)
	cmpq	%r15, %r8
	jne	.L19
	movl	$64, %eax
#APP
# 96 "tiles.c" 1
	tileloadd	(%r14,%rax,1), %tmm1
# 0 "" 2
# 97 "tiles.c" 1
	tileloadd	(%r13,%rax,1), %tmm2
# 0 "" 2
# 98 "tiles.c" 1
	tileloadd	(%rbp,%rax,1), %tmm0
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
	incl	%ebx
	call	show
	cmpl	$4, %ebx
	jne	.L18
	addq	$3, %r12
	leaq	15+sizes.1(%rip), %rax
	cmpq	%rax, %r12
	jne	.L21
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
	movb	$1, %al
	movq	%rbp, %rdi
	movl	$1024, %ecx
	rep stosb
	sttilecfg	c(%rip)
	movl	60+c(%rip), %ecx
	movl	c(%rip), %edx
	xorl	%eax, %eax
	leaq	.LC10(%rip), %rsi
	movl	$2, %edi
	call	__printf_chk@PLT
	xorl	%eax, %eax
.L15:
	movq	136(%rsp), %rdx
	subq	%fs:40, %rdx
	je	.L22
	call	__stack_chk_fail@PLT
.L22:
	addq	$152, %rsp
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
	.cfi_endproc
.LFE6471:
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
