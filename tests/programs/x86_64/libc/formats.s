	.file	"formats.c"
	.text
	.p2align 4
	.globl	shown
	.type	shown, @function
shown:
.LFB0:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rdi, %rbx
	subq	$248, %rsp
	.cfi_def_cfa_offset 272
	movq	%rsi, 72(%rsp)
	movq	%rdx, 80(%rsp)
	movq	%rcx, 88(%rsp)
	movq	%r8, 96(%rsp)
	movq	%r9, 104(%rsp)
	testb	%al, %al
	je	.L2
	movaps	%xmm0, 112(%rsp)
	movaps	%xmm1, 128(%rsp)
	movaps	%xmm2, 144(%rsp)
	movaps	%xmm3, 160(%rsp)
	movaps	%xmm4, 176(%rsp)
	movaps	%xmm5, 192(%rsp)
	movaps	%xmm6, 208(%rsp)
	movaps	%xmm7, 224(%rsp)
.L2:
	movq	%fs:40, %rax
	movq	%rax, 56(%rsp)
	xorl	%eax, %eax
	leaq	8(%rsp), %rsi
	movq	%rbx, %rdi
	leaq	32(%rsp), %rbp
	leaq	272(%rsp), %rax
	movl	$8, 8(%rsp)
	movq	%rax, 16(%rsp)
	leaq	64(%rsp), %rax
	movl	$48, 12(%rsp)
	movdqu	8(%rsp), %xmm0
	movq	%rax, 24(%rsp)
	movq	%rax, 48(%rsp)
	movups	%xmm0, 32(%rsp)
	call	vprintf@PLT
	movq	%rbp, %rsi
	movq	%rbx, %rdi
	call	vprintf@PLT
	movq	56(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L6
	addq	$248, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L6:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE0:
	.size	shown, .-shown
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"hello"
.LC1:
	.string	"world"
.LC2:
	.string	"%2$s, %1$s!\n"
.LC3:
	.string	"%3$d %1$d %2$d %1$d\n"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC4:
	.string	"[%1$*2$d] [%1$-*2$d] [%1$0*2$d]\n"
	.section	.rodata.str1.1
.LC6:
	.string	"[%2$.*1$f] [%3$*1$.*4$Lf]\n"
.LC9:
	.string	"text"
.LC10:
	.string	"%4$lld %3$g %2$s %1$c %5$p\n"
	.section	.rodata.str1.8
	.align 8
.LC11:
	.string	"%10$d%9$d%8$d%7$d%6$d%5$d%4$d%3$d%2$d%1$d\n"
	.align 8
.LC14:
	.string	"%1$5.2f|%2$e|%3$x|%3$#o|%3$'d\n"
	.section	.rodata.str1.1
.LC16:
	.string	"seven"
.LC17:
	.string	"%2$s=%1$ld;%3$.1f\n"
.LC18:
	.string	"abc%1$n%2$d\n"
.LC19:
	.string	"front"
.LC20:
	.string	"tail"
.LC21:
	.string	"%2$s%1$s"
.LC22:
	.string	"%d %d\n"
.LC23:
	.string	"a"
.LC24:
	.string	"b"
.LC25:
	.string	"%2$s-%1$s"
	.section	.rodata.str4.4,"aMS",@progbits,4
	.align 4
.LC26:
	.string	"w"
	.string	""
	.string	""
	.string	"i"
	.string	""
	.string	""
	.string	"d"
	.string	""
	.string	""
	.string	"e"
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.section	.rodata.str4.8,"aMS",@progbits,4
	.align 8
.LC27:
	.string	"%"
	.string	""
	.string	""
	.string	"2"
	.string	""
	.string	""
	.string	"$"
	.string	""
	.string	""
	.string	"l"
	.string	""
	.string	""
	.string	"s"
	.string	""
	.string	""
	.string	"|"
	.string	""
	.string	""
	.string	"%"
	.string	""
	.string	""
	.string	"1"
	.string	""
	.string	""
	.string	"$"
	.string	""
	.string	""
	.string	"d"
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.section	.rodata.str1.1
.LC28:
	.string	"%d\n"
.LC29:
	.string	"%ls\n"
.LC30:
	.string	"%m\n"
.LC31:
	.string	"[%25m] [%-20m] [%.4m] %d\n"
.LC32:
	.string	"%s: %m: %s\n"
.LC33:
	.string	"%ms %m[^:]:%ms %d"
.LC34:
	.string	"  first second:third 42"
.LC35:
	.string	"%d "
.LC36:
	.string	"%s|%s|%s|%d\n"
.LC37:
	.string	"%3mc%ms"
.LC38:
	.string	"abcdef"
.LC39:
	.string	"%c%c%c|%s\n"
.LC40:
	.string	"%mls%*[ ]%m[a-s]"
.LC41:
	.string	"wide text"
.LC42:
	.string	"%ms"
.LC43:
	.string	"%2$d %1$d"
.LC44:
	.string	"10 20"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	leaq	.LC0(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	leaq	.LC2(%rip), %rdi
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	leaq	.LC28(%rip), %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	leaq	.LC24(%rip), %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$424, %rsp
	.cfi_def_cfa_offset 480
	movq	%fs:40, %rax
	movq	%rax, 408(%rsp)
	xorl	%eax, %eax
	movq	$0, 40(%rsp)
	call	printf@PLT
	movl	$3, %ecx
	xorl	%eax, %eax
	movl	$2, %edx
	movl	$1, %esi
	leaq	.LC3(%rip), %rdi
	call	printf@PLT
	movl	$8, %edx
	movl	$42, %esi
	xorl	%eax, %eax
	leaq	.LC4(%rip), %rdi
	call	printf@PLT
	flds	.LC7(%rip)
	movl	$3, %edx
	movsd	.LC5(%rip), %xmm0
	movl	$6, %esi
	leaq	.LC6(%rip), %rdi
	movl	$1, %eax
	fstpt	(%rsp)
	pushq	8(%rsp)
	.cfi_def_cfa_offset 488
	pushq	8(%rsp)
	.cfi_def_cfa_offset 496
	call	printf@PLT
	movl	$16, %r8d
	movl	$99, %esi
	movsd	.LC8(%rip), %xmm0
	movabsq	$1099511627776, %rcx
	leaq	.LC9(%rip), %rdx
	movl	$1, %eax
	leaq	.LC10(%rip), %rdi
	call	printf@PLT
	movl	$9, (%rsp)
	xorl	%esi, %esi
	xorl	%eax, %eax
	pushq	$8
	.cfi_def_cfa_offset 504
	movl	$4, %r9d
	movl	$3, %r8d
	movl	$2, %ecx
	pushq	$7
	.cfi_def_cfa_offset 512
	movl	$1, %edx
	leaq	.LC11(%rip), %rdi
	pushq	$6
	.cfi_def_cfa_offset 520
	pushq	$5
	.cfi_def_cfa_offset 528
	call	printf@PLT
	addq	$48, %rsp
	.cfi_def_cfa_offset 480
	movl	$255, %esi
	movsd	.LC12(%rip), %xmm1
	movl	$2, %eax
	movsd	.LC13(%rip), %xmm0
	leaq	.LC14(%rip), %rdi
	leaq	208(%rsp), %rbx
	leaq	80(%rsp), %r14
	leaq	56(%rsp), %r15
	call	printf@PLT
	movl	$7, %esi
	movsd	.LC15(%rip), %xmm0
	leaq	.LC16(%rip), %rdx
	leaq	.LC17(%rip), %rdi
	movl	$1, %eax
	call	shown
	leaq	24(%rsp), %rsi
	movl	$5, %edx
	xorl	%eax, %eax
	leaq	.LC18(%rip), %rdi
	movl	$0, 24(%rsp)
	call	printf@PLT
	movl	24(%rsp), %ebp
	movq	%rbx, %rdi
	xorl	%eax, %eax
	leaq	.LC19(%rip), %r8
	leaq	.LC20(%rip), %rcx
	movl	$8, %esi
	leaq	.LC21(%rip), %rdx
	call	snprintf@PLT
	movl	%ebp, %edx
	leaq	.LC22(%rip), %rbp
	xorl	%eax, %eax
	movl	$9, %esi
	movq	%rbp, %rdi
	call	printf@PLT
	movq	%rbx, %rdi
	leaq	.LC23(%rip), %rbx
	call	puts@PLT
	movq	%rbx, %rcx
	movq	%r12, %rdx
	leaq	40(%rsp), %rdi
	leaq	.LC25(%rip), %rsi
	xorl	%eax, %eax
	call	asprintf@PLT
	movq	40(%rsp), %rdi
	call	puts@PLT
	movl	$12, %ecx
	movq	%r14, %rdi
	xorl	%eax, %eax
	leaq	.LC26(%rip), %r8
	leaq	.LC27(%rip), %rdx
	movl	$30, %esi
	call	swprintf@PLT
	movq	%r13, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r14, %rsi
	leaq	.LC29(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	leaq	64(%rsp), %r14
	call	__errno_location@PLT
	leaq	.LC30(%rip), %rdi
	movl	$2, (%rax)
	xorl	%eax, %eax
	call	printf@PLT
	call	__errno_location@PLT
	movl	$9, %esi
	leaq	.LC31(%rip), %rdi
	movl	$13, (%rax)
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r12, %rdx
	movq	%rbx, %rsi
	xorl	%eax, %eax
	leaq	.LC32(%rip), %rdi
	leaq	48(%rsp), %r12
	call	printf@PLT
	leaq	28(%rsp), %r9
	movq	%r14, %r8
	movq	%r15, %rcx
	movq	%r12, %rdx
	leaq	.LC33(%rip), %rsi
	leaq	.LC34(%rip), %rdi
	xorl	%eax, %eax
	leaq	.LC35(%rip), %rbx
	movq	$1, 48(%rsp)
	movq	$1, 56(%rsp)
	movq	$1, 64(%rsp)
	movq	$0, 72(%rsp)
	movl	$0, 28(%rsp)
	call	sscanf@PLT
	movq	%rbx, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movl	28(%rsp), %r8d
	movq	64(%rsp), %rcx
	xorl	%eax, %eax
	movq	56(%rsp), %rdx
	movq	48(%rsp), %rsi
	leaq	.LC36(%rip), %rdi
	call	printf@PLT
	movq	48(%rsp), %rdi
	call	free@PLT
	movq	56(%rsp), %rdi
	call	free@PLT
	movq	64(%rsp), %rdi
	call	free@PLT
	movq	%r15, %rcx
	movq	%r12, %rdx
	xorl	%eax, %eax
	leaq	.LC37(%rip), %rsi
	leaq	.LC38(%rip), %rdi
	call	sscanf@PLT
	movq	%rbx, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	48(%rsp), %rax
	movq	56(%rsp), %r8
	leaq	.LC39(%rip), %rdi
	movsbl	2(%rax), %ecx
	movsbl	1(%rax), %edx
	movsbl	(%rax), %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r14, %rcx
	leaq	72(%rsp), %rdx
	xorl	%eax, %eax
	leaq	.LC40(%rip), %rsi
	leaq	.LC41(%rip), %rdi
	xorl	%r14d, %r14d
	call	sscanf@PLT
	movq	%rbx, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	72(%rsp), %rdi
	cmpq	$0, 64(%rsp)
	sete	%r14b
	call	wcslen@PLT
	movl	%r14d, %edx
	movq	%rbp, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movl	$1001, %edi
	call	malloc@PLT
	xorl	%edx, %edx
	movq	%rax, %r14
	.p2align 4,,10
	.p2align 3
.L8:
	movl	%edx, %eax
	movl	%edx, %ecx
	imulq	$1321528399, %rax, %rax
	shrq	$35, %rax
	imull	$26, %eax, %eax
	subl	%eax, %ecx
	leal	97(%rcx), %eax
	movb	%al, (%r14,%rdx)
	addq	$1, %rdx
	cmpq	$1000, %rdx
	jne	.L8
	movb	$0, 1000(%r14)
	movq	%r12, %rdx
	movq	%r14, %rdi
	xorl	%eax, %eax
	leaq	.LC42(%rip), %rsi
	call	sscanf@PLT
	movq	%rbx, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	48(%rsp), %rcx
	xorl	%eax, %eax
	movl	$1, %esi
	.p2align 4,,10
	.p2align 3
.L9:
	movzbl	(%r14,%rax), %edi
	xorl	%edx, %edx
	cmpb	%dil, (%rcx,%rax)
	sete	%dl
	addq	$1, %rax
	andl	%edx, %esi
	cmpq	$1001, %rax
	jne	.L9
	movq	%r13, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	leaq	32(%rsp), %rdx
	xorl	%eax, %eax
	leaq	36(%rsp), %rcx
	leaq	.LC43(%rip), %rsi
	leaq	.LC44(%rip), %rdi
	movl	$0, 32(%rsp)
	movl	$0, 36(%rsp)
	call	sscanf@PLT
	movq	%rbx, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movl	36(%rsp), %edx
	movl	32(%rsp), %esi
	xorl	%eax, %eax
	movq	%rbp, %rdi
	call	printf@PLT
	movq	408(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L14
	addq	$424, %rsp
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
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC5:
	.long	1413754129
	.long	1074340347
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC7:
	.long	1075838976
	.section	.rodata.cst8
	.align 8
.LC8:
	.long	0
	.long	1073217536
	.align 8
.LC12:
	.long	-1698910392
	.long	1048238066
	.align 8
.LC13:
	.long	0
	.long	1076084736
	.align 8
.LC15:
	.long	0
	.long	1071644672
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
