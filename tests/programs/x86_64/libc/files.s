	.file	"files.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%d + %d = %lf"
.LC1:
	.string	"%d"
.LC2:
	.string	" %d %d %g\n"
.LC3:
	.string	"%5s"
.LC4:
	.string	" %s"
.LC5:
	.string	" %c"
.LC6:
	.string	" %d"
.LC7:
	.string	" %c\n"
.LC8:
	.string	"%ld %s"
.LC9:
	.string	"%ld %d\n"
.LC10:
	.string	"%d %d\n"
.LC11:
	.string	"lasm-test.txt"
.LC12:
	.string	"r"
.LC13:
	.string	"%d %s\n"
.LC14:
	.string	"w+"
.LC15:
	.string	"first line\nsecond %d %x\nlast"
.LC16:
	.string	"%d\n"
.LC17:
	.string	"%s"
.LC18:
	.string	"second %d %x"
.LC19:
	.string	" %d %d %ld\n"
.LC20:
	.string	" %s %d %d\n"
.LC21:
	.string	"LINE"
.LC22:
	.string	"a"
.LC23:
	.string	"!\n"
.LC24:
	.string	"%ld\n"
.LC25:
	.string	"lasm-test-2.txt"
.LC26:
	.string	"[%s]"
.LC27:
	.string	"x"
.LC28:
	.string	"\n%d"
.LC29:
	.string	" %d\n"
.LC30:
	.string	"%s, %s, %s\n"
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
	leaq	.LC0(%rip), %rdi
	leaq	.LC9(%rip), %r15
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	leaq	.LC1(%rip), %r13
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
	leaq	32(%rsp), %rbp
	leaq	48(%rsp), %rcx
	movl	$0, 24(%rsp)
	leaq	36(%rsp), %rdx
	movq	%rbp, %rsi
	movl	$0, 28(%rsp)
	leaq	64(%rsp), %rbx
	movq	$0, 40(%rsp)
	leaq	56(%rsp), %r14
	leaq	40(%rsp), %r12
	movq	$0, 56(%rsp)
	call	scanf@PLT
	movq	%r13, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movsd	48(%rsp), %xmm0
	movl	36(%rsp), %edx
	leaq	.LC2(%rip), %rdi
	movl	32(%rsp), %esi
	movl	$1, %eax
	call	printf@PLT
	movq	%rbx, %rsi
	leaq	.LC3(%rip), %rdi
	xorl	%eax, %eax
	call	scanf@PLT
	movq	%r13, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbx, %rsi
	leaq	.LC4(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	call	getchar@PLT
	leaq	.LC5(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	stdin(%rip), %rsi
	movl	$33, %edi
	call	ungetc@PLT
	leaq	.LC6(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	call	getchar@PLT
	leaq	.LC7(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	stdin(%rip), %rdx
	movq	%r14, %rsi
	movq	%r12, %rdi
	call	getline@PLT
	movq	40(%rsp), %rdx
	leaq	.LC8(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movq	stdin(%rip), %rdx
	movq	%r14, %rsi
	movq	%r12, %rdi
	call	getline@PLT
	xorl	%edx, %edx
	movq	%r15, %rdi
	movq	%rax, %rsi
	movq	40(%rsp), %rax
	cmpb	$121, -1(%rax,%rsi)
	sete	%dl
	xorl	%eax, %eax
	call	printf@PLT
	jmp	.L2
	.p2align 4,,10
	.p2align 3
.L3:
	call	putchar@PLT
.L2:
	call	getchar@PLT
	movl	%eax, %edi
	cmpl	$-1, %eax
	jne	.L3
	movq	%rbp, %rsi
	movq	%r13, %rdi
	leaq	.LC11(%rip), %r12
	xorl	%eax, %eax
	call	scanf@PLT
	movq	stdin(%rip), %rdi
	leaq	.LC12(%rip), %r14
	movl	%eax, %ebp
	call	feof@PLT
	xorl	%esi, %esi
	movl	%ebp, %edx
	leaq	.LC10(%rip), %rdi
	testl	%eax, %eax
	setne	%sil
	xorl	%eax, %eax
	call	printf@PLT
	movq	40(%rsp), %rdi
	call	free@PLT
	movq	%r12, %rdi
	call	remove@PLT
	movq	%r14, %rsi
	movq	%r12, %rdi
	call	fopen@PLT
	movq	%rax, %rbp
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	xorl	%esi, %esi
	testq	%rbp, %rbp
	leaq	.LC13(%rip), %rdi
	sete	%sil
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r12, %rdi
	leaq	.LC14(%rip), %rsi
	call	fopen@PLT
	movl	$255, %ecx
	movl	$42, %edx
	leaq	.LC15(%rip), %rsi
	movq	%rax, %rbp
	movq	%rax, %rdi
	xorl	%eax, %eax
	call	fprintf@PLT
	leaq	.LC16(%rip), %r8
	movq	%r8, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbp, %rdi
	call	fflush@PLT
	movq	%rbp, %rdi
	call	fgetc@PLT
	movq	%rbp, %rdi
	movl	%eax, 12(%rsp)
	call	ftell@PLT
	movl	12(%rsp), %edx
	movq	%r15, %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbp, %rdi
	call	rewind@PLT
	movq	%rbp, %rdx
	movl	$64, %esi
	movq	%rbx, %rdi
	call	fgets@PLT
	leaq	.LC17(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	leaq	28(%rsp), %rcx
	movq	%rbp, %rdi
	xorl	%eax, %eax
	leaq	24(%rsp), %rdx
	leaq	.LC18(%rip), %rsi
	call	fscanf@PLT
	movq	%r13, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbp, %rdi
	call	ftell@PLT
	movl	28(%rsp), %edx
	movl	24(%rsp), %esi
	leaq	.LC19(%rip), %rdi
	movq	%rax, %rcx
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbp, %rdi
	movl	$2, %edx
	movq	$-4, %rsi
	call	fseek@PLT
	pxor	%xmm0, %xmm0
	movq	%rbp, %rcx
	movq	%rbx, %rdi
	movl	$10, %edx
	movl	$1, %esi
	movaps	%xmm0, 64(%rsp)
	movaps	%xmm0, 80(%rsp)
	movaps	%xmm0, 96(%rsp)
	movaps	%xmm0, 112(%rsp)
	call	fread@PLT
	movq	%r13, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbp, %rdi
	call	ferror@PLT
	movq	%rbp, %rdi
	movl	%eax, %r13d
	call	feof@PLT
	xorl	%ecx, %ecx
	testl	%r13d, %r13d
	movq	%rbx, %rsi
	setne	%cl
	xorl	%edx, %edx
	testl	%eax, %eax
	setne	%dl
	leaq	.LC20(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edx, %edx
	movq	%rbp, %rdi
	movl	$6, %esi
	call	fseek@PLT
	movq	%rbp, %rcx
	movl	$4, %edx
	movl	$1, %esi
	leaq	.LC21(%rip), %rdi
	leaq	.LC26(%rip), %r13
	call	fwrite@PLT
	movq	%rbp, %rdi
	call	fclose@PLT
	movq	%r12, %rdi
	leaq	.LC22(%rip), %rsi
	call	fopen@PLT
	movl	$2, %edx
	movl	$1, %esi
	leaq	.LC23(%rip), %rdi
	movq	%rax, %rcx
	movq	%rax, %rbp
	call	fwrite@PLT
	movq	%rbp, %rdi
	call	fflush@PLT
	movq	%rbp, %rdi
	call	ftell@PLT
	leaq	.LC24(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbp, %rdi
	leaq	.LC25(%rip), %rbp
	call	fclose@PLT
	movq	%r12, %rdi
	movq	%rbp, %rsi
	call	rename@PLT
	movq	%r12, %rdi
	movq	%r14, %rsi
	call	fopen@PLT
	leaq	.LC16(%rip), %r8
	xorl	%esi, %esi
	testq	%rax, %rax
	movq	%r8, %rdi
	sete	%sil
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r14, %rsi
	movq	%rbp, %rdi
	call	fopen@PLT
	movq	%rax, %r12
	jmp	.L4
	.p2align 4,,10
	.p2align 3
.L5:
	movq	%rbx, %rsi
	movq	%r13, %rdi
	xorl	%eax, %eax
	call	printf@PLT
.L4:
	movq	%r12, %rdx
	movl	$8, %esi
	movq	%rbx, %rdi
	call	fgets@PLT
	testq	%rax, %rax
	jne	.L5
	movq	%r12, %rcx
	movl	$1, %edx
	movl	$1, %esi
	leaq	.LC27(%rip), %rdi
	call	fwrite@PLT
	leaq	.LC28(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r12, %rdi
	call	ferror@PLT
	xorl	%esi, %esi
	leaq	.LC6(%rip), %rdi
	testl	%eax, %eax
	setne	%sil
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r12, %rdi
	call	clearerr@PLT
	movq	%r12, %rdi
	call	ferror@PLT
	xorl	%esi, %esi
	leaq	.LC29(%rip), %rdi
	testl	%eax, %eax
	setne	%sil
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r12, %rdi
	call	fclose@PLT
	movq	%rbp, %rdi
	call	remove@PLT
	movq	%rbp, %rdi
	movl	%eax, 24(%rsp)
	call	remove@PLT
	movl	24(%rsp), %esi
	leaq	.LC10(%rip), %rdi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	printf@PLT
	movl	$1234, %edi
	call	strerror@PLT
	xorl	%edi, %edi
	movq	%rax, %rbp
	call	strerror@PLT
	movl	$22, %edi
	movq	%rax, %rbx
	call	strerror@PLT
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	leaq	.LC30(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movq	136(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L9
	addq	$152, %rsp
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
.L9:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE1:
	.size	main, .-main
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
