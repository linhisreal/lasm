	.file	"system.c"
	.text
	.p2align 4
	.globl	through
	.type	through, @function
through:
.LFB0:
	.cfi_startproc
	endbr64
	subq	$216, %rsp
	.cfi_def_cfa_offset 224
	movl	%edi, %r10d
	movq	%rsi, %rdi
	movq	%rdx, %rsi
	movq	%rcx, 56(%rsp)
	movq	%r8, 64(%rsp)
	movq	%r9, 72(%rsp)
	testb	%al, %al
	je	.L2
	movaps	%xmm0, 80(%rsp)
	movaps	%xmm1, 96(%rsp)
	movaps	%xmm2, 112(%rsp)
	movaps	%xmm3, 128(%rsp)
	movaps	%xmm4, 144(%rsp)
	movaps	%xmm5, 160(%rsp)
	movaps	%xmm6, 176(%rsp)
	movaps	%xmm7, 192(%rsp)
.L2:
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	leaq	224(%rsp), %rax
	movq	%rsp, %rdx
	movl	$24, (%rsp)
	movq	%rax, 8(%rsp)
	leaq	32(%rsp), %rax
	movl	$48, 4(%rsp)
	movq	%rax, 16(%rsp)
	testq	%rdi, %rdi
	je	.L3
	call	vasprintf@PLT
.L1:
	movq	24(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L8
	addq	$216, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L3:
	.cfi_restore_state
	movl	%r10d, %edi
	call	vdprintf@PLT
	jmp	.L1
.L8:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE0:
	.size	through, .-through
	.p2align 4
	.globl	since
	.type	since, @function
since:
.LFB1:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rdi, %rbx
	movl	$1, %edi
	subq	$40, %rsp
	.cfi_def_cfa_offset 64
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %rsi
	call	clock_gettime@PLT
	movq	8(%rsp), %rax
	pxor	%xmm0, %xmm0
	pxor	%xmm1, %xmm1
	subq	%rbp, %rax
	cvtsi2sdq	%rax, %xmm0
	movq	(%rsp), %rax
	divsd	.LC0(%rip), %xmm0
	subq	%rbx, %rax
	cvtsi2sdq	%rax, %xmm1
	addsd	%xmm1, %xmm0
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L12
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L12:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE1:
	.size	since, .-since
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC2:
	.string	"direct"
.LC3:
	.string	"%s %5.2f\n"
.LC4:
	.string	"%d\n"
.LC5:
	.string	"answer"
.LC6:
	.string	"%d-%s-%x"
.LC7:
	.string	"%d %s\n"
.LC8:
	.string	"%0300d"
.LC9:
	.string	"%d %c\n"
.LC10:
	.string	"[%d]\n"
.LC11:
	.string	""
.LC12:
	.string	"<%s>"
.LC13:
	.string	"%.17g"
.LC14:
	.string	" %ld"
.LC15:
	.string	" %ld\n"
.LC19:
	.string	" %d\n"
.LC20:
	.string	"%d %d %d\n"
.LC21:
	.string	"%d "
.LC22:
	.string	"%u\n"
.LC23:
	.string	"%d %d %d %d\n"
.LC24:
	.string	"%d %d\n"
.LC25:
	.string	"%d"
.LC26:
	.string	" %d"
.LC29:
	.string	"%d %d"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB2:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	xorl	%edi, %edi
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movl	$2, %r14d
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	leaq	.LC15(%rip), %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	leaq	.LC4(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$88, %rsp
	.cfi_def_cfa_offset 144
	movq	%fs:40, %rax
	movq	%rax, 72(%rsp)
	xorl	%eax, %eax
	leaq	8(%rsp), %rbx
	call	fflush@PLT
	movl	$1, %edi
	movl	$1, %eax
	movsd	.LC1(%rip), %xmm0
	leaq	.LC2(%rip), %rdx
	leaq	.LC3(%rip), %rsi
	call	dprintf@PLT
	movq	%rbp, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movl	$255, %r8d
	movq	%rbx, %rdi
	xorl	%eax, %eax
	leaq	.LC5(%rip), %rcx
	movl	$42, %edx
	leaq	.LC6(%rip), %rsi
	call	asprintf@PLT
	movq	8(%rsp), %rdx
	leaq	.LC7(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	8(%rsp), %rdi
	call	free@PLT
	movl	$7, %edx
	movq	%rbx, %rdi
	xorl	%eax, %eax
	leaq	.LC8(%rip), %rsi
	call	asprintf@PLT
	movq	%rbp, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	8(%rsp), %r12
	movq	%r12, %rdi
	call	strlen@PLT
	leaq	.LC9(%rip), %rdi
	movsbl	299(%r12), %edx
	leaq	.LC14(%rip), %r12
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	8(%rsp), %rdi
	call	free@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	movl	$5, %ecx
	xorl	%esi, %esi
	xorl	%eax, %eax
	leaq	.LC10(%rip), %rdx
	movl	$1, %edi
	call	through
	movq	%rbp, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	leaq	.LC11(%rip), %rcx
	xorl	%edi, %edi
	xorl	%eax, %eax
	leaq	.LC12(%rip), %rdx
	movq	%rbx, %rsi
	leaq	.LC13(%rip), %rbx
	call	through
	movq	%rbp, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	8(%rsp), %rdi
	call	puts@PLT
.L14:
	call	drand48@PLT
	movq	%rbx, %rdi
	movl	$1, %eax
	call	printf@PLT
	call	lrand48@PLT
	movq	%r12, %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	call	mrand48@PLT
	movq	%r13, %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movq	$-12345, %rdi
	call	srand48@PLT
	cmpl	$1, %r14d
	je	.L22
	movl	$1, %r14d
	jmp	.L14
	.p2align 4,,10
	.p2align 3
.L22:
	movl	$3, %eax
	leaq	48(%rsp), %r14
	movl	$11, %edx
	movl	$131073, 48(%rsp)
	movw	%ax, 52(%rsp)
	movq	.LC17(%rip), %rax
	movq	%r14, %rdi
	movw	%dx, 68(%rsp)
	movq	%rax, 56(%rsp)
	movl	$65536, 64(%rsp)
	call	erand48@PLT
	movq	%rbx, %rdi
	movl	$1, %eax
	call	printf@PLT
	movq	%r14, %rdi
	call	nrand48@PLT
	movq	%r12, %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r14, %rdi
	call	jrand48@PLT
	movq	%r12, %rdi
	leaq	.LC19(%rip), %r12
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movzwl	50(%rsp), %esi
	movq	%r12, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r14, %rdi
	leaq	4(%rsp), %r14
	call	seed48@PLT
	leaq	.LC20(%rip), %rdi
	movzwl	4(%rax), %ecx
	movzwl	2(%rax), %edx
	movzwl	(%rax), %esi
	xorl	%eax, %eax
	call	printf@PLT
	leaq	56(%rsp), %rdi
	call	lcong48@PLT
	call	drand48@PLT
	movq	%rbx, %rdi
	movl	$1, %eax
	movl	$4, %ebx
	call	printf@PLT
	call	mrand48@PLT
	movq	%r13, %rdi
	leaq	.LC21(%rip), %r13
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movl	$2024, 4(%rsp)
.L15:
	movq	%r14, %rdi
	call	rand_r@PLT
	movq	%r13, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	subl	$1, %ebx
	jne	.L15
	movl	4(%rsp), %esi
	leaq	.LC22(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movl	$60, %edi
	call	sysconf@PLT
	movl	$2, %edi
	movq	%rax, %r14
	call	sysconf@PLT
	movq	%rax, %rbx
	call	getpagesize@PLT
	movl	$30, %edi
	movl	%eax, %r13d
	call	sysconf@PLT
	movl	%r14d, %r8d
	movl	%ebx, %ecx
	movl	%r13d, %edx
	movl	%eax, %esi
	leaq	.LC23(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movl	$85, %edi
	leaq	.LC26(%rip), %r14
	call	sysconf@PLT
	movl	$84, %edi
	movq	%rax, %rbx
	call	sysconf@PLT
	xorl	%edx, %edx
	cmpq	$16, %rbx
	leaq	.LC24(%rip), %rbx
	setg	%dl
	xorl	%esi, %esi
	testq	%rax, %rax
	movq	%rbx, %rdi
	setg	%sil
	xorl	%eax, %eax
	call	printf@PLT
	call	__errno_location@PLT
	movl	$-1, %edi
	movl	$0, (%rax)
	call	sysconf@PLT
	movq	%rax, %r13
	call	__errno_location@PLT
	movl	%r13d, %esi
	movq	%rbx, %rdi
	movl	(%rax), %edx
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%r9d, %r9d
	movl	$-1, %r8d
	xorl	%edi, %edi
	movl	$34, %ecx
	movl	$3, %edx
	movl	$8192, %esi
	call	mmap64@PLT
	movq	%rbx, %rdi
	movl	8188(%rax), %edx
	movl	%eax, %esi
	movq	%rax, %r13
	xorl	%eax, %eax
	andl	$4095, %esi
	call	printf@PLT
	movl	$1, %ecx
	movq	%r13, %rdi
	xorl	%eax, %eax
	movl	$77, 0(%r13)
	movl	$65536, %edx
	movl	$8192, %esi
	leaq	.LC25(%rip), %r13
	call	mremap@PLT
	movq	%rbx, %rdi
	movl	65532(%rax), %edx
	movl	(%rax), %esi
	movq	%rax, %r15
	xorl	%eax, %eax
	call	printf@PLT
	movl	$1, %edx
	movl	$4096, %esi
	movq	%r15, %rdi
	call	mprotect@PLT
	movq	%r13, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movl	(%r15), %esi
	movq	%r14, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movl	$3, %edx
	movl	$4096, %esi
	movq	%r15, %rdi
	call	mprotect@PLT
	movq	%r14, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movl	(%r15), %eax
	movq	%r14, %rdi
	leal	1(%rax), %esi
	xorl	%eax, %eax
	movl	%esi, (%r15)
	call	printf@PLT
	movl	$65536, %esi
	movq	%r15, %rdi
	call	munmap@PLT
	movq	%r12, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movl	$5, %r9d
	movl	$-1, %r8d
	movl	$34, %ecx
	movl	$3, %edx
	movl	$4096, %esi
	xorl	%edi, %edi
	call	mmap64@PLT
	movq	%rax, %r14
	call	__errno_location@PLT
	xorl	%esi, %esi
	cmpq	$-1, %r14
	movq	%rbx, %rdi
	movl	(%rax), %edx
	sete	%sil
	xorl	%eax, %eax
	leaq	32(%rsp), %rbx
	call	printf@PLT
	leaq	16(%rsp), %rsi
	movl	$1, %edi
	movdqa	.LC27(%rip), %xmm0
	movaps	%xmm0, 32(%rsp)
	call	clock_gettime@PLT
	xorl	%esi, %esi
	movq	%rbx, %rdi
	call	nanosleep@PLT
	movq	%r13, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	16(%rsp), %rdi
	movq	24(%rsp), %rsi
	call	since
	xorl	%esi, %esi
	comisd	.LC28(%rip), %xmm0
	movq	%r12, %rdi
	setnb	%sil
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	sleep@PLT
	movl	$10000, %edi
	movl	%eax, %r14d
	call	usleep@PLT
	movl	%r14d, %edx
	leaq	.LC29(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	16(%rsp), %rdi
	movq	24(%rsp), %rsi
	call	since
	xorl	%esi, %esi
	comisd	.LC30(%rip), %xmm0
	movq	%r12, %rdi
	setnb	%sil
	xorl	%eax, %eax
	call	printf@PLT
	movdqa	16(%rsp), %xmm1
	movaps	%xmm1, 32(%rsp)
	movq	40(%rsp), %rax
	leaq	50000000(%rax), %rdx
	cmpq	$999999999, %rdx
	jg	.L16
	movq	%rdx, 40(%rsp)
.L17:
	xorl	%ecx, %ecx
	movq	%rbx, %rdx
	movl	$1, %esi
	movl	$1, %edi
	call	clock_nanosleep@PLT
	movq	%r13, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	16(%rsp), %rdi
	movq	24(%rsp), %rsi
	call	since
	xorl	%esi, %esi
	comisd	.LC32(%rip), %xmm0
	movq	%r12, %rdi
	setnb	%sil
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbx, %rsi
	xorl	%edi, %edi
	call	clock_gettime@PLT
	xorl	%ecx, %ecx
	movq	%rbx, %rdx
	xorl	%edi, %edi
	movl	$1, %esi
	call	clock_nanosleep@PLT
	movq	%rbp, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%esi, %esi
	movq	%rbx, %rdi
	movq	$1000000000, 40(%rsp)
	call	nanosleep@PLT
	xorl	%ecx, %ecx
	movq	%rbx, %rdx
	xorl	%esi, %esi
	movl	$3, %edi
	movl	%eax, %ebp
	call	clock_nanosleep@PLT
	movl	%eax, %ebx
	call	__errno_location@PLT
	movl	%ebx, %ecx
	movl	%ebp, %esi
	leaq	.LC20(%rip), %rdi
	movl	(%rax), %edx
	xorl	%eax, %eax
	call	printf@PLT
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L23
	addq	$88, %rsp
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
.L16:
	.cfi_restore_state
	movq	32(%rsp), %xmm0
	movq	%rax, %xmm2
	punpcklqdq	%xmm2, %xmm0
	paddq	.LC31(%rip), %xmm0
	movaps	%xmm0, 32(%rsp)
	jmp	.L17
.L23:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2:
	.size	main, .-main
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	0
	.long	1104006501
	.align 8
.LC1:
	.long	-266631570
	.long	1074340345
	.align 8
.LC17:
	.value	9
	.value	8
	.value	7
	.value	5
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC27:
	.quad	0
	.quad	20000000
	.section	.rodata.cst8
	.align 8
.LC28:
	.long	1202590843
	.long	1066695393
	.align 8
.LC30:
	.long	-343597384
	.long	1067366481
	.section	.rodata.cst16
	.align 16
.LC31:
	.quad	1
	.quad	-950000000
	.section	.rodata.cst8
	.align 8
.LC32:
	.long	-1717986918
	.long	1068079513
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
