	.file	"options.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	""
.LC1:
	.string	"-- %s\n"
.LC2:
	.string	"%d %d '%s' %d %d %d\n"
.LC3:
	.string	"[%s]"
	.text
	.p2align 4
	.globl	walk
	.type	walk, @function
walk:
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
	movq	%rsi, %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	movl	%edi, %r12d
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rdx, %rbx
	subq	$40, %rsp
	.cfi_def_cfa_offset 96
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	cmpq	$0, (%rdx)
	je	.L17
	movl	$1, %eax
	.p2align 4,,10
	.p2align 3
.L3:
	movq	%rax, %rbp
	addq	$1, %rax
	cmpq	$0, -8(%rbx,%rax,8)
	jne	.L3
.L2:
	movq	%r13, %rsi
	leaq	.LC1(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	leaq	20(%rsp), %rax
	movl	$0, optind(%rip)
	leaq	.LC2(%rip), %r14
	movl	$0, loud(%rip)
	movq	%rax, 8(%rsp)
	.p2align 4,,10
	.p2align 3
.L12:
	xorl	%edi, %edi
	movl	$-1, 20(%rsp)
	call	fflush@PLT
	testl	%r12d, %r12d
	je	.L24
	movq	8(%rsp), %r8
	movq	%r13, %rdx
	movq	%rbx, %rsi
	movl	%ebp, %edi
	leaq	names(%rip), %rcx
	cmpl	$1, %r12d
	je	.L25
	call	getopt_long_only@PLT
	movl	%eax, %r15d
.L5:
	movl	loud(%rip), %eax
	movl	20(%rsp), %r9d
	cmpl	$63, %r15d
	je	.L26
	movq	optarg(%rip), %rcx
	xorl	%r8d, %r8d
	testq	%rcx, %rcx
	je	.L9
.L10:
	subq	$8, %rsp
	.cfi_def_cfa_offset 104
	movl	optind(%rip), %edx
	movl	%r15d, %esi
	movq	%r14, %rdi
	pushq	%rax
	.cfi_def_cfa_offset 112
	xorl	%eax, %eax
	call	printf@PLT
	popq	%rcx
	.cfi_def_cfa_offset 104
	popq	%rsi
	.cfi_def_cfa_offset 96
	cmpl	$-1, %r15d
	jne	.L12
	cmpl	$1, %ebp
	jle	.L13
	leal	-2(%rbp), %eax
	leaq	8(%rbx), %r12
	leaq	16(%rbx,%rax,8), %rbp
	leaq	.LC3(%rip), %rbx
	.p2align 4,,10
	.p2align 3
.L14:
	movq	(%r12), %rsi
	movq	%rbx, %rdi
	xorl	%eax, %eax
	addq	$8, %r12
	call	printf@PLT
	cmpq	%rbp, %r12
	jne	.L14
.L13:
	leaq	.LC0(%rip), %rdi
	call	puts@PLT
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L27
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
	.p2align 4,,10
	.p2align 3
.L26:
	.cfi_restore_state
	movq	optarg(%rip), %rcx
	movl	optopt(%rip), %r8d
	testq	%rcx, %rcx
	je	.L9
	subq	$8, %rsp
	.cfi_def_cfa_offset 104
	movl	optind(%rip), %edx
	movl	$63, %esi
	movq	%r14, %rdi
	pushq	%rax
	.cfi_def_cfa_offset 112
	xorl	%eax, %eax
	call	printf@PLT
	popq	%rax
	.cfi_def_cfa_offset 104
	popq	%rdx
	.cfi_def_cfa_offset 96
	jmp	.L12
	.p2align 4,,10
	.p2align 3
.L24:
	movq	%r13, %rdx
	movq	%rbx, %rsi
	movl	%ebp, %edi
	call	getopt@PLT
	movl	%eax, %r15d
	jmp	.L5
	.p2align 4,,10
	.p2align 3
.L9:
	leaq	.LC0(%rip), %rcx
	jmp	.L10
	.p2align 4,,10
	.p2align 3
.L25:
	call	getopt_long@PLT
	movl	%eax, %r15d
	jmp	.L5
	.p2align 4,,10
	.p2align 3
.L17:
	xorl	%ebp, %ebp
	jmp	.L2
.L27:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE0:
	.size	walk, .-walk
	.section	.rodata.str1.1
.LC4:
	.string	"prog"
.LC5:
	.string	"-all"
.LC6:
	.string	"x"
.LC7:
	.string	"-file"
.LC8:
	.string	"-a"
.LC9:
	.string	"-lo"
.LC10:
	.string	"-zz"
.LC11:
	.string	"end"
.LC12:
	.string	"--al"
.LC13:
	.string	"--fi=1"
.LC14:
	.string	"--none"
.LC15:
	.string	"--file"
.LC16:
	.string	"--all=1"
.LC17:
	.string	"rest"
.LC18:
	.string	"--all"
.LC19:
	.string	"--file=y"
.LC20:
	.string	"--level"
.LC21:
	.string	"--level=3"
.LC22:
	.string	"--loud"
.LC23:
	.string	"-f"
.LC24:
	.string	"z"
.LC25:
	.string	"-l9"
.LC26:
	.string	"-x"
.LC27:
	.string	"one"
.LC28:
	.string	"two"
.LC29:
	.string	"-bval"
.LC30:
	.string	"-b"
.LC31:
	.string	"val"
.LC32:
	.string	"-c"
.LC33:
	.string	"-cx"
.LC34:
	.string	"--"
.LC35:
	.string	"ab:c::"
.LC36:
	.string	"+ab:"
.LC37:
	.string	"-ab:"
.LC38:
	.string	"ab:"
.LC39:
	.string	":ab:"
.LC40:
	.string	"af:l::"
.LC41:
	.string	"a"
.LC42:
	.string	"af:"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	leaq	.LC30(%rip), %rbx
	xorl	%edi, %edi
	subq	$768, %rsp
	.cfi_def_cfa_offset 784
	movq	%fs:40, %rax
	movq	%rax, 760(%rsp)
	leaq	.LC4(%rip), %rax
	movq	%rax, %xmm0
	leaq	.LC5(%rip), %rax
	movq	%rax, %xmm2
	leaq	.LC6(%rip), %rax
	movdqa	%xmm0, %xmm5
	movq	%rax, %xmm8
	leaq	.LC7(%rip), %rax
	punpcklqdq	%xmm2, %xmm5
	movq	%rax, %xmm2
	leaq	.LC8(%rip), %rax
	movdqa	%xmm0, %xmm7
	movaps	%xmm5, 240(%rsp)
	movq	%rax, %xmm1
	leaq	.LC9(%rip), %rax
	punpcklqdq	%xmm8, %xmm2
	movq	%rax, %xmm3
	leaq	.LC12(%rip), %rax
	movaps	%xmm2, 224(%rsp)
	movdqa	%xmm1, %xmm4
	movq	%rax, %xmm2
	leaq	.LC15(%rip), %rax
	punpcklqdq	%xmm3, %xmm4
	movq	%rax, %xmm6
	leaq	.LC16(%rip), %rax
	punpcklqdq	%xmm2, %xmm7
	movaps	%xmm4, 208(%rsp)
	movq	%rax, %xmm3
	leaq	.LC17(%rip), %rax
	movdqa	%xmm0, %xmm5
	movaps	%xmm7, 192(%rsp)
	punpcklqdq	%xmm6, %xmm3
	punpcklqdq	%xmm1, %xmm5
	movdqa	%xmm0, %xmm12
	movdqa	%xmm1, %xmm11
	movaps	%xmm3, 176(%rsp)
	movq	%rax, %xmm3
	leaq	.LC18(%rip), %rax
	movq	%rax, %xmm9
	leaq	.LC19(%rip), %rax
	movdqa	%xmm0, %xmm10
	movaps	%xmm5, 16(%rsp)
	movq	%rax, %xmm7
	leaq	.LC26(%rip), %rax
	punpcklqdq	%xmm6, %xmm9
	movq	%rax, %xmm2
	leaq	.LC27(%rip), %rax
	punpcklqdq	%xmm3, %xmm10
	movaps	%xmm9, 144(%rsp)
	movq	%rax, %xmm6
	leaq	.LC28(%rip), %rax
	movdqa	%xmm0, %xmm4
	movaps	%xmm10, 160(%rsp)
	movq	%rax, %xmm14
	movdqa	%xmm6, %xmm13
	punpcklqdq	%xmm6, %xmm12
	leaq	.LC29(%rip), %rax
	punpcklqdq	%xmm1, %xmm13
	movq	%rbx, %xmm0
	movaps	%xmm12, 112(%rsp)
	movq	%rax, %xmm1
	leaq	.LC31(%rip), %rax
	punpcklqdq	%xmm7, %xmm8
	movaps	%xmm13, 80(%rsp)
	punpcklqdq	%xmm1, %xmm6
	movq	%rax, %xmm1
	leaq	.LC34(%rip), %rax
	movaps	%xmm8, 128(%rsp)
	movq	%rax, %xmm3
	punpcklqdq	%xmm2, %xmm4
	punpcklqdq	%xmm1, %xmm0
	movaps	%xmm6, 64(%rsp)
	punpcklqdq	%xmm14, %xmm11
	punpcklqdq	%xmm3, %xmm14
	movaps	%xmm4, (%rsp)
	movaps	%xmm11, 96(%rsp)
	movaps	%xmm0, 48(%rsp)
	movaps	%xmm14, 32(%rsp)
	call	fflush@PLT
	movl	$2, %esi
	movl	$1, %edi
	call	dup2@PLT
	movdqa	64(%rsp), %xmm6
	xorl	%edi, %edi
	movdqa	48(%rsp), %xmm0
	leaq	.LC32(%rip), %rcx
	leaq	.LC33(%rip), %rax
	movdqa	32(%rsp), %xmm14
	movdqa	16(%rsp), %xmm5
	movaps	%xmm6, 576(%rsp)
	movq	%rax, %xmm6
	leaq	560(%rsp), %rdx
	leaq	.LC8(%rip), %rax
	movaps	%xmm0, 592(%rsp)
	movq	%rcx, %xmm0
	leaq	.LC35(%rip), %rsi
	punpcklqdq	%xmm6, %xmm0
	movq	%rax, 640(%rsp)
	movaps	%xmm14, 624(%rsp)
	movaps	%xmm0, 608(%rsp)
	movaps	%xmm5, 560(%rsp)
	movq	$0, 648(%rsp)
	call	walk
	movdqa	16(%rsp), %xmm5
	xorl	%edi, %edi
	movdqa	80(%rsp), %xmm13
	leaq	320(%rsp), %rdx
	leaq	.LC36(%rip), %rsi
	movq	$0, 352(%rsp)
	movaps	%xmm5, 320(%rsp)
	movaps	%xmm13, 336(%rsp)
	call	walk
	movdqa	112(%rsp), %xmm12
	xorl	%edi, %edi
	movdqa	96(%rsp), %xmm11
	leaq	368(%rsp), %rdx
	leaq	.LC37(%rip), %rsi
	movq	$0, 400(%rsp)
	movaps	%xmm12, 368(%rsp)
	movaps	%xmm11, 384(%rsp)
	call	walk
	movdqa	(%rsp), %xmm4
	xorl	%edi, %edi
	leaq	256(%rsp), %rdx
	leaq	.LC38(%rip), %rsi
	movq	%rbx, 272(%rsp)
	movaps	%xmm4, 256(%rsp)
	movq	$0, 280(%rsp)
	call	walk
	movdqa	(%rsp), %xmm4
	xorl	%edi, %edi
	leaq	288(%rsp), %rdx
	leaq	.LC39(%rip), %rsi
	movq	%rbx, 304(%rsp)
	leaq	.LC24(%rip), %rbx
	movaps	%xmm4, 288(%rsp)
	movq	$0, 312(%rsp)
	call	walk
	leaq	.LC21(%rip), %rax
	leaq	.LC20(%rip), %rcx
	movdqa	160(%rsp), %xmm10
	movq	%rax, %xmm7
	movq	%rcx, %xmm0
	leaq	.LC23(%rip), %rax
	movdqa	144(%rsp), %xmm9
	punpcklqdq	%xmm7, %xmm0
	movq	%rax, %xmm1
	leaq	.LC22(%rip), %rcx
	movdqa	128(%rsp), %xmm8
	movaps	%xmm0, 704(%rsp)
	movq	%rcx, %xmm0
	leaq	.LC25(%rip), %rax
	leaq	656(%rsp), %rdx
	punpcklqdq	%xmm1, %xmm0
	movq	%rax, %xmm2
	movl	$1, %edi
	movaps	%xmm10, 656(%rsp)
	movaps	%xmm0, 720(%rsp)
	movq	%rbx, %xmm0
	leaq	.LC40(%rip), %rsi
	leaq	.LC10(%rip), %rbx
	movaps	%xmm9, 672(%rsp)
	punpcklqdq	%xmm2, %xmm0
	movaps	%xmm8, 688(%rsp)
	movaps	%xmm0, 736(%rsp)
	movq	$0, 752(%rsp)
	call	walk
	leaq	.LC14(%rip), %rax
	leaq	.LC13(%rip), %rcx
	movdqa	192(%rsp), %xmm7
	movq	%rax, %xmm3
	movq	%rcx, %xmm0
	leaq	416(%rsp), %rdx
	movl	$1, %edi
	punpcklqdq	%xmm3, %xmm0
	leaq	.LC41(%rip), %rsi
	movdqa	176(%rsp), %xmm3
	movq	$0, 464(%rsp)
	movaps	%xmm0, 432(%rsp)
	movaps	%xmm7, 416(%rsp)
	movaps	%xmm3, 448(%rsp)
	call	walk
	movq	%rbx, %xmm0
	leaq	.LC11(%rip), %rax
	movdqa	240(%rsp), %xmm5
	movq	%rax, %xmm6
	leaq	480(%rsp), %rdx
	movdqa	224(%rsp), %xmm2
	movdqa	208(%rsp), %xmm4
	punpcklqdq	%xmm6, %xmm0
	leaq	.LC42(%rip), %rsi
	movl	$2, %edi
	movq	$0, 544(%rsp)
	movaps	%xmm5, 480(%rsp)
	movaps	%xmm2, 496(%rsp)
	movaps	%xmm4, 512(%rsp)
	movaps	%xmm0, 528(%rsp)
	call	walk
	movq	760(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L31
	addq	$768, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
.L31:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.globl	names
	.section	.rodata.str1.1
.LC43:
	.string	"all"
.LC44:
	.string	"also"
.LC45:
	.string	"file"
.LC46:
	.string	"level"
.LC47:
	.string	"loud"
	.section	.data.rel.ro.local,"aw"
	.align 32
	.type	names, @object
	.size	names, 192
names:
	.quad	.LC43
	.long	0
	.zero	4
	.quad	0
	.long	97
	.zero	4
	.quad	.LC44
	.long	1
	.zero	4
	.quad	0
	.long	65
	.zero	4
	.quad	.LC45
	.long	1
	.zero	4
	.quad	0
	.long	102
	.zero	4
	.quad	.LC46
	.long	2
	.zero	4
	.quad	0
	.long	108
	.zero	4
	.quad	.LC47
	.long	0
	.zero	4
	.quad	loud
	.long	7
	.zero	4
	.quad	0
	.zero	24
	.globl	loud
	.bss
	.align 4
	.type	loud, @object
	.size	loud, 4
loud:
	.zero	4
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
