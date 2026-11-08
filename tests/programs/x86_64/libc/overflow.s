# exit: 134
	.file	"overflow.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%d %d %d "
.LC1:
	.string	"%d %d "
.LC2:
	.string	"%d %d\n"
	.text
	.p2align 4
	.globl	si
	.type	si, @function
si:
.LFB0:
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
	movslq	%esi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movl	%r12d, %r13d
	movl	%r12d, %esi
	movq	%r12, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sarl	$31, %r13d
	movl	%edi, %ebx
	addl	$65535, %edi
	movl	%ebx, %r14d
	subq	$40, %rsp
	.cfi_def_cfa_offset 96
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	imulq	$274877907, %r12, %rax
	movl	$5, 20(%rsp)
	sarq	$38, %rax
	subl	%r13d, %eax
	imull	$1000, %eax, %eax
	subl	%eax, %esi
	testl	%ebx, %ebx
	cmovns	%ebx, %edi
	shrl	$31, %r14d
	addl	%ebx, %r14d
	sarl	$16, %edi
	sarl	%r14d
	call	__mulvsi3@PLT
	movl	%r12d, %esi
	movl	%r14d, %edi
	shrl	$31, %esi
	movl	%eax, %r15d
	addl	%r12d, %esi
	sarl	%esi
	movl	%esi, 12(%rsp)
	call	__subvsi3@PLT
	movl	12(%rsp), %esi
	movl	%r14d, %edi
	movl	%eax, 8(%rsp)
	call	__addvsi3@PLT
	movl	8(%rsp), %edx
	movl	%r15d, %ecx
	leaq	.LC0(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	imulq	$1431655766, %r12, %rdi
	shrq	$32, %rdi
	subl	%r13d, %edi
	call	__absvsi2@PLT
	movslq	%ebx, %rdi
	imulq	$1431655766, %rdi, %rdi
	movl	%eax, %r12d
	movl	%ebx, %eax
	sarl	$31, %eax
	shrq	$32, %rdi
	subl	%eax, %edi
	call	__negvsi2@PLT
	movl	%r12d, %edx
	leaq	.LC1(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	leaq	20(%rsp), %rdx
	movl	%ebp, %esi
	movl	%ebx, %edi
	call	__mulosi4@PLT
	movl	20(%rsp), %edx
	leaq	.LC2(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L5
	addq	$40, %rsp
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
.L5:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE0:
	.size	si, .-si
	.section	.rodata.str1.1
.LC3:
	.string	"%lld %lld %lld "
.LC4:
	.string	"%lld %lld "
.LC5:
	.string	"%lld %d\n"
	.text
	.p2align 4
	.globl	di
	.type	di, @function
di:
.LFB1:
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
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	sarq	$63, %r12
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rdi, %rbx
	movl	$4294967295, %edi
	movq	%rbp, %r15
	addq	%rbx, %rdi
	movq	%rbx, %r13
	subq	$40, %rsp
	.cfi_def_cfa_offset 96
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movl	$5, 20(%rsp)
	movabsq	$2361183241434822607, %rax
	imulq	%rsi
	sarq	$7, %rdx
	subq	%r12, %rdx
	imulq	$1000, %rdx, %rdx
	subq	%rdx, %rsi
	testq	%rbx, %rbx
	cmovns	%rbx, %rdi
	shrq	$63, %r15
	shrq	$63, %r13
	addq	%rbp, %r15
	sarq	$32, %rdi
	addq	%rbx, %r13
	sarq	%r15
	call	__mulvdi3@PLT
	sarq	%r13
	movq	%r15, %rsi
	movq	%r13, %rdi
	movq	%rax, %r14
	call	__subvdi3@PLT
	movq	%r13, %rdi
	movq	%r15, %rsi
	movabsq	$6148914691236517206, %r13
	movq	%rax, 8(%rsp)
	call	__addvdi3@PLT
	movq	8(%rsp), %rdx
	movq	%r14, %rcx
	leaq	.LC3(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbp, %rax
	imulq	%r13
	subq	%r12, %rdx
	movq	%rdx, %rdi
	call	__absvdi2@PLT
	movq	%rax, %r12
	movq	%rbx, %rax
	imulq	%r13
	movq	%rbx, %rax
	sarq	$63, %rax
	subq	%rax, %rdx
	movq	%rdx, %rdi
	call	__negvdi2@PLT
	movq	%r12, %rdx
	leaq	.LC4(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	leaq	20(%rsp), %rdx
	movq	%rbp, %rsi
	movq	%rbx, %rdi
	call	__mulodi4@PLT
	movl	20(%rsp), %edx
	leaq	.LC5(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L9
	addq	$40, %rsp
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
.L9:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE1:
	.size	di, .-di
	.section	.rodata.str1.1
.LC6:
	.string	"%llx:%llx "
.LC7:
	.string	"%d %d %d %d %d %d"
.LC8:
	.string	" %d %d %d"
	.text
	.p2align 4
	.globl	ti
	.type	ti, @function
ti:
.LFB3:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movq	%rdi, %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	movq	%rcx, %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	movq	%rdx, %r12
	movl	%r8d, %edx
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rsi, %rbx
	subq	$72, %rsp
	.cfi_def_cfa_offset 128
	movq	%fs:40, %rax
	movq	%rax, 56(%rsp)
	xorl	%eax, %eax
	movl	%r8d, 8(%rsp)
	movl	$5, 52(%rsp)
	call	__ashlti3@PLT
	leaq	.LC6(%rip), %rdi
	movq	%rdx, %rsi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	printf@PLT
	movl	8(%rsp), %edx
	movq	%r14, %rdi
	movq	%rbx, %rsi
	call	__ashrti3@PLT
	leaq	.LC6(%rip), %rdi
	movq	%rdx, %rsi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	printf@PLT
	movl	8(%rsp), %edx
	movq	%r14, %rdi
	movq	%rbx, %rsi
	call	__lshrti3@PLT
	leaq	.LC6(%rip), %rdi
	movq	%rdx, %rsi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r14, %rdi
	movq	%rbx, %rsi
	call	__negti2@PLT
	leaq	.LC6(%rip), %rdi
	movq	%rdx, %rsi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r13, %r8
	xorl	%r9d, %r9d
	movq	%rbx, %rax
	shrq	$63, %r8
	addq	%r12, %r8
	adcq	%r13, %r9
	shrq	$63, %rax
	xorl	%edx, %edx
	shrdq	$1, %r9, %r8
	sarq	%r9
	addq	%r14, %rax
	adcq	%rbx, %rdx
	movq	%r9, %rcx
	movq	%r8, 16(%rsp)
	shrdq	$1, %rdx, %rax
	sarq	%rdx
	movq	%r9, 24(%rsp)
	movq	%rdx, %r11
	movq	%rax, %rdi
	movq	%r8, %rdx
	movq	%rax, 32(%rsp)
	movq	%r11, %rsi
	movq	%r11, 8(%rsp)
	call	__addvti3@PLT
	leaq	.LC6(%rip), %rdi
	movq	%rdx, %rsi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	printf@PLT
	movq	16(%rsp), %r8
	movq	24(%rsp), %r9
	movq	32(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	%r8, %rdx
	movq	%r9, %rcx
	call	__subvti3@PLT
	leaq	.LC6(%rip), %rdi
	movq	%rdx, %rsi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r13, %r9
	movq	%rbx, %r10
	movq	%r13, %rdx
	sarq	$63, %r9
	sarq	$63, %r10
	movq	%rbx, %rdi
	movq	%r9, %rcx
	movq	%r10, %rsi
	sarq	$36, %rdx
	movq	%r9, 32(%rsp)
	movq	%r10, 8(%rsp)
	call	__mulvti3@PLT
	leaq	.LC6(%rip), %rdi
	movq	%rdx, %rsi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r14, %rax
	movq	%r14, %rsi
	movq	8(%rsp), %r10
	movabsq	$4611686018427387903, %r8
	shrdq	$62, %rbx, %rax
	andq	%r8, %rax
	andq	%r8, %rsi
	movq	%r10, %rcx
	andq	$-2, %r10
	addq	%rax, %rsi
	movq	%rbx, %rax
	andl	$1, %ecx
	shrq	$60, %rax
	addq	%rax, %rsi
	addq	%rcx, %rsi
	movabsq	$-6148914691236517205, %rcx
	movq	%rsi, %rax
	mulq	%rcx
	movq	%rdx, %rax
	andq	$-2, %rdx
	shrq	%rax
	addq	%rax, %rdx
	movq	%r14, %rax
	subq	%rdx, %rsi
	movq	%rbx, %rdx
	addq	%r10, %rsi
	movabsq	$-6148914691236517206, %r10
	movq	%rsi, %rdi
	sarq	$63, %rdi
	subq	%rsi, %rax
	sbbq	%rdi, %rdx
	movq	%rdx, %rsi
	movq	%rax, %rdx
	imulq	%r10, %rdx
	imulq	%rcx, %rsi
	addq	%rdx, %rsi
	mulq	%rcx
	addq	%rdx, %rsi
	movq	%rax, %rdi
	call	__negvti2@PLT
	leaq	.LC6(%rip), %rdi
	movq	%rdx, %rsi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r12, %rax
	movq	%r12, %rsi
	movq	32(%rsp), %r9
	movabsq	$4611686018427387903, %r8
	shrdq	$62, %r13, %rax
	movabsq	$-6148914691236517205, %rcx
	movabsq	$-6148914691236517206, %r10
	andq	%r8, %rax
	andq	%r8, %rsi
	movq	%r9, %rdi
	andq	$-2, %r9
	addq	%rax, %rsi
	movq	%r13, %rax
	andl	$1, %edi
	shrq	$60, %rax
	addq	%rax, %rsi
	addq	%rdi, %rsi
	movq	%rsi, %rax
	mulq	%rcx
	movq	%rdx, %rax
	andq	$-2, %rdx
	shrq	%rax
	addq	%rax, %rdx
	movq	%r12, %rax
	subq	%rdx, %rsi
	movq	%r13, %rdx
	addq	%r9, %rsi
	movq	%rsi, %rdi
	sarq	$63, %rdi
	subq	%rsi, %rax
	sbbq	%rdi, %rdx
	imulq	%rax, %r10
	movq	%rdx, %rsi
	mulq	%rcx
	imulq	%rcx, %rsi
	movq	%rax, %rdi
	addq	%r10, %rsi
	addq	%rdx, %rsi
	call	__absvti2@PLT
	leaq	.LC6(%rip), %rdi
	movq	%rdx, %rsi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	printf@PLT
	leaq	52(%rsp), %r8
	movq	%r13, %rcx
	movq	%r12, %rdx
	movq	%r14, %rdi
	movq	%rbx, %rsi
	call	__muloti4@PLT
	leaq	.LC6(%rip), %rdi
	movq	%rdx, %rsi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r14, %rdi
	movq	%rbx, %rsi
	call	__clrsbti2@PLT
	movq	%r14, %rdi
	movq	%rbx, %rsi
	movl	%eax, 44(%rsp)
	call	__parityti2@PLT
	movq	%r14, %rdi
	movq	%rbx, %rsi
	movl	%eax, 16(%rsp)
	call	__popcountti2@PLT
	movq	%r12, %rdx
	movq	%r13, %rcx
	movq	%r14, %rdi
	movq	%rbx, %rsi
	movl	%eax, 32(%rsp)
	call	__ucmpti2@PLT
	movq	%r12, %rdx
	movq	%r13, %rcx
	movq	%r14, %rdi
	movq	%rbx, %rsi
	movl	%eax, 8(%rsp)
	call	__cmpti2@PLT
	subq	$8, %rsp
	.cfi_def_cfa_offset 136
	leaq	.LC7(%rip), %rdi
	movl	52(%rsp), %r10d
	movl	%eax, %edx
	xorl	%eax, %eax
	pushq	%r10
	.cfi_def_cfa_offset 144
	movl	32(%rsp), %r9d
	movl	48(%rsp), %r8d
	movl	24(%rsp), %ecx
	movl	68(%rsp), %esi
	call	printf@PLT
	movq	%r14, %rax
	popq	%r11
	.cfi_def_cfa_offset 136
	popq	%r12
	.cfi_def_cfa_offset 128
	orq	%rbx, %rax
	jne	.L17
.L11:
	movl	$10, %edi
	call	putchar@PLT
	movq	56(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L18
	addq	$72, %rsp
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
	.p2align 4,,10
	.p2align 3
.L17:
	.cfi_restore_state
	movq	%r14, %rdi
	movq	%rbx, %rsi
	call	__ffsti2@PLT
	movq	%r14, %rdi
	movq	%rbx, %rsi
	movl	%eax, %r13d
	call	__ctzti2@PLT
	movq	%r14, %rdi
	movq	%rbx, %rsi
	movl	%eax, %r12d
	call	__clzti2@PLT
	movl	%r13d, %ecx
	movl	%r12d, %edx
	leaq	.LC8(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	jmp	.L11
.L18:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE3:
	.size	ti, .-ti
	.section	.rodata.str1.1
.LC9:
	.string	"%d %d %lld\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB4:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	leaq	8+v.0(%rip), %rax
	xorl	%r8d, %r8d
	xorl	%edx, %edx
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movq	%rax, %r15
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movq	%r8, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	leaq	-8(%rax), %rbx
	subq	$56, %rsp
	.cfi_def_cfa_offset 112
	movl	$0, 16(%rsp)
	movq	%rbx, 40(%rsp)
	.p2align 4,,10
	.p2align 3
.L20:
	movq	%rbp, %r13
	movq	%rbp, %rcx
	movl	%ebp, 20(%rsp)
	movq	40(%rsp), %r14
	sarq	$63, %r13
	salq	$60, %rcx
	movq	%r15, 24(%rsp)
	movq	%rbp, %r12
	movq	%r13, %rbx
	movq	%rcx, (%rsp)
	movl	%edx, 36(%rsp)
	shldq	$60, %rbp, %rbx
	movq	%rbx, 8(%rsp)
	movl	%edx, %ebx
	.p2align 4,,10
	.p2align 3
.L21:
	movq	(%r14), %r15
	movl	20(%rsp), %edi
	movl	%r15d, %esi
	call	si
	movq	%r15, %rsi
	movq	%rbp, %rdi
	call	di
	movq	%r15, %rax
	movzbl	16(%rsp), %ecx
	movq	%r15, %rsi
	cqto
	xorl	%r8d, %r8d
	movq	%rdx, %rdi
	salq	%cl, %rsi
	shldq	%r15, %rdi
	testb	$64, %cl
	cmovne	%rsi, %rdi
	cmovne	%r8, %rsi
	xorq	(%rsp), %rax
	movl	%ebx, %r8d
	xorq	8(%rsp), %rdx
	movq	%rax, %r10
	xorq	%r12, %rsi
	movq	%rdx, %rax
	xorq	%r13, %rdi
	andl	$127, %r8d
	movq	%rsi, %rdx
	movq	%rdi, %rcx
	movq	%rax, %rsi
	movq	%r10, %rdi
	call	ti
	addq	$16, %r14
	leaq	96+v.0(%rip), %rax
	addl	$62, %ebx
	cmpq	%rax, %r14
	jne	.L21
	movl	36(%rsp), %edx
	movq	24(%rsp), %r15
	subq	$8, %rax
	addl	$6, 16(%rsp)
	addl	$13, %edx
	cmpq	%rax, %r15
	je	.L28
	movq	(%r15), %rbp
	addq	$8, %r15
	jmp	.L20
	.p2align 4,,10
	.p2align 3
.L28:
	movq	40(%rsp), %rbx
	leaq	.LC9(%rip), %r12
	.p2align 4,,10
	.p2align 3
.L22:
	movq	(%rbx), %rbp
	addq	$8, %rbx
	movq	%rbp, %rdi
	shrq	$63, %rdi
	addq	%rbp, %rdi
	sarq	%rdi
	call	__negdi2@PLT
	movq	%rbp, %rdi
	movq	%rax, %r14
	call	__clrsbdi2@PLT
	movl	%ebp, %edi
	movl	%eax, %r13d
	call	__clrsbsi2@PLT
	movq	%r14, %rcx
	movl	%r13d, %edx
	movq	%r12, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	leaq	88+v.0(%rip), %rax
	cmpq	%rax, %rbx
	jne	.L22
	xorl	%edi, %edi
	call	fflush@PLT
	addq	$56, %rsp
	.cfi_def_cfa_offset 56
	movl	$2, %esi
	movl	$1073741824, %edi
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
	jmp	__mulvsi3@PLT
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	v.0, @object
	.size	v.0, 88
v.0:
	.quad	0
	.quad	1
	.quad	-1
	.quad	7
	.quad	2147483647
	.quad	-2147483648
	.quad	81985529216486895
	.quad	9223372036854775807
	.quad	-9223372036854775808
	.quad	46341
	.quad	-65536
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
