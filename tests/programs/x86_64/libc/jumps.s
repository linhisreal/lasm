	.file	"jumps.c"
	.text
	.p2align 4
	.globl	leave
	.type	leave, @function
leave:
.LFB3:
	.cfi_startproc
	endbr64
	pushq	%rax
	.cfi_def_cfa_offset 16
	popq	%rax
	.cfi_def_cfa_offset 8
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movl	seen(%rip), %eax
	movl	%edi, %esi
	leaq	around(%rip), %rdi
	addl	$1, %eax
	movl	%eax, seen(%rip)
	call	siglongjmp@PLT
	.cfi_endproc
.LFE3:
	.size	leave, .-leave
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%d"
	.text
	.p2align 4
	.globl	climb
	.type	climb, @function
climb:
.LFB0:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	leaq	.LC0(%rip), %rdx
	movq	%rsi, %rbp
	movl	$64, %esi
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movl	%edi, %ebx
	movl	%ebx, %ecx
	subq	$88, %rsp
	.cfi_def_cfa_offset 112
	movq	%fs:40, %rax
	movq	%rax, 72(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %rdi
	call	snprintf@PLT
	movsbl	(%rsp), %eax
	pxor	%xmm0, %xmm0
	movsd	0(%rbp), %xmm1
	subl	$48, %eax
	cvtsi2sdl	%eax, %xmm0
	addsd	%xmm1, %xmm0
	movsd	%xmm0, 0(%rbp)
	testl	%ebx, %ebx
	je	.L8
	leal	-1(%rbx), %edi
	movq	%rbp, %rsi
	call	climb
	movl	%eax, %edx
	movsbl	(%rsp), %eax
	addl	%edx, %eax
	movq	72(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L9
	addq	$88, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L8:
	.cfi_restore_state
	movl	$42, %esi
	leaq	outer(%rip), %rdi
	call	longjmp@PLT
.L9:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE0:
	.size	climb, .-climb
	.p2align 4
	.globl	keep
	.type	keep, @function
keep:
.LFB1:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	subq	$80, %rsp
	.cfi_def_cfa_offset 96
	movq	%rdi, 32(%rsp)
	leaq	outer(%rip), %rdi
	movq	%rsi, 40(%rsp)
	movq	%rdx, 48(%rsp)
	movq	%rcx, 56(%rsp)
	movsd	%xmm0, (%rsp)
	movsd	%xmm1, 8(%rsp)
	movsd	%xmm2, 16(%rsp)
	movsd	%xmm3, 24(%rsp)
	movq	%fs:40, %rax
	movq	%rax, 72(%rsp)
	xorl	%eax, %eax
	movq	$0x000000000, 64(%rsp)
	call	_setjmp@PLT
	endbr64
	movl	%eax, %ebx
	testl	%eax, %eax
	je	.L12
.L13:
	movsd	8(%rsp), %xmm0
	movsd	16(%rsp), %xmm2
	mulsd	.LC2(%rip), %xmm2
	movq	32(%rsp), %rax
	addsd	%xmm0, %xmm0
	addsd	(%rsp), %xmm0
	movq	48(%rsp), %rdx
	leaq	(%rax,%rax,4), %rax
	movsd	64(%rsp), %xmm1
	addsd	%xmm2, %xmm0
	movsd	24(%rsp), %xmm2
	mulsd	.LC3(%rip), %xmm2
	addsd	%xmm2, %xmm0
	pxor	%xmm2, %xmm2
	cvtsi2sdq	%rax, %xmm2
	movq	40(%rsp), %rax
	leaq	(%rax,%rax,2), %rax
	addq	%rax, %rax
	addsd	%xmm2, %xmm0
	pxor	%xmm2, %xmm2
	cvtsi2sdq	%rax, %xmm2
	leaq	0(,%rdx,8), %rax
	subq	%rdx, %rax
	addsd	%xmm2, %xmm0
	pxor	%xmm2, %xmm2
	cvtsi2sdq	%rax, %xmm2
	movq	56(%rsp), %rax
	salq	$3, %rax
	addsd	%xmm2, %xmm0
	pxor	%xmm2, %xmm2
	cvtsi2sdq	%rax, %xmm2
	addsd	%xmm2, %xmm0
	pxor	%xmm2, %xmm2
	cvtsi2sdl	%ebx, %xmm2
	addsd	%xmm2, %xmm0
	addsd	%xmm1, %xmm0
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L17
	addq	$80, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L12:
	.cfi_restore_state
	leaq	64(%rsp), %rsi
	movl	$9, %edi
	call	climb
	jmp	.L13
.L17:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE1:
	.size	keep, .-keep
	.p2align 4
	.globl	fail
	.type	fail, @function
fail:
.LFB2:
	.cfi_startproc
	endbr64
	pushq	%rax
	.cfi_def_cfa_offset 16
	popq	%rax
	.cfi_def_cfa_offset 8
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movl	%edi, %esi
	addl	$1, depth(%rip)
	cmpl	$2, %edi
	jg	.L19
	leaq	inner(%rip), %rdi
	call	_longjmp@PLT
.L19:
	leaq	outer(%rip), %rdi
	call	longjmp@PLT
	.cfi_endproc
.LFE2:
	.size	fail, .-fail
	.section	.rodata.str1.1
.LC8:
	.string	"%g\n"
.LC9:
	.string	"outer %d\n"
.LC10:
	.string	"  inner %d turn %d\n"
.LC11:
	.string	"%d %d %d\n"
.LC12:
	.string	"signal %d seen %d\n"
.LC13:
	.string	"done"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB4:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movl	$8, %ecx
	movl	$7, %edx
	movl	$6, %esi
	movl	$5, %edi
	subq	$16, %rsp
	.cfi_def_cfa_offset 32
	movsd	.LC4(%rip), %xmm3
	movsd	.LC5(%rip), %xmm2
	movsd	.LC6(%rip), %xmm1
	movsd	.LC7(%rip), %xmm0
	call	keep
	leaq	.LC8(%rip), %rdi
	movl	$1, %eax
	call	printf@PLT
	leaq	outer(%rip), %rdi
	movl	$0, 8(%rsp)
	call	setjmp@PLT
	endbr64
	leaq	.LC9(%rip), %rdi
	movl	%eax, %ebx
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	cmpl	$4, %ebx
	jle	.L30
	leaq	outer(%rip), %rdi
	movl	$0, 12(%rsp)
	call	setjmp@PLT
	endbr64
	movl	%eax, %esi
	movl	12(%rsp), %eax
	leal	1(%rax), %edx
	movl	%edx, 12(%rsp)
	testl	%eax, %eax
	je	.L31
	movl	12(%rsp), %edx
	movl	depth(%rip), %ecx
	leaq	.LC11(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	leaq	leave(%rip), %rsi
	movl	$10, %edi
	call	signal@PLT
	movl	$1, %esi
	leaq	around(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	movl	seen(%rip), %edx
	leaq	.LC12(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movl	seen(%rip), %eax
	cmpl	$2, %eax
	jle	.L32
.L26:
	xorl	%esi, %esi
	leaq	around(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	je	.L33
	leaq	.LC13(%rip), %rdi
	call	puts@PLT
	addq	$16, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
.L32:
	.cfi_restore_state
	movl	$10, %edi
	call	raise@PLT
	jmp	.L26
.L31:
	xorl	%esi, %esi
	leaq	outer(%rip), %rdi
	call	longjmp@PLT
.L30:
	leaq	inner(%rip), %rdi
	call	_setjmp@PLT
	endbr64
	leaq	.LC10(%rip), %rdi
	movl	%eax, %esi
	movl	8(%rsp), %eax
	addl	$1, %eax
	movl	%eax, 8(%rsp)
	movl	8(%rsp), %edx
	xorl	%eax, %eax
	call	printf@PLT
	movl	8(%rsp), %edi
	call	fail
.L33:
	movl	$7, %esi
	leaq	around(%rip), %rdi
	call	__longjmp_chk@PLT
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.globl	seen
	.bss
	.align 4
	.type	seen, @object
	.size	seen, 4
seen:
	.zero	4
	.globl	around
	.align 32
	.type	around, @object
	.size	around, 512
around:
	.zero	512
	.globl	depth
	.align 4
	.type	depth, @object
	.size	depth, 4
depth:
	.zero	4
	.globl	inner
	.align 32
	.type	inner, @object
	.size	inner, 512
inner:
	.zero	512
	.globl	outer
	.align 32
	.type	outer, @object
	.size	outer, 512
outer:
	.zero	512
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC2:
	.long	0
	.long	1074266112
	.align 8
.LC3:
	.long	0
	.long	1074790400
	.align 8
.LC4:
	.long	0
	.long	1074921472
	.align 8
.LC5:
	.long	0
	.long	1074528256
	.align 8
.LC6:
	.long	0
	.long	1074003968
	.align 8
.LC7:
	.long	0
	.long	1073217536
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
