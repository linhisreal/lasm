	.file	"time.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%d %d\n"
.LC1:
	.string	"%d"
.LC2:
	.string	" %d %d\n"
.LC3:
	.string	"%d %g\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB0:
	.cfi_startproc
	endbr64
	pushq	%r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	leaq	.LC0(%rip), %r14
	pushq	%r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	pushq	%r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	pushq	%rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	pushq	%rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	leaq	.LC1(%rip), %rbx
	subq	$96, %rsp
	.cfi_def_cfa_offset 144
	movq	%fs:40, %rax
	movq	%rax, 88(%rsp)
	xorl	%eax, %eax
	leaq	24(%rsp), %rdi
	leaq	32(%rsp), %r13
	movq	$0, 24(%rsp)
	call	time@PLT
	xorl	%edx, %edx
	movq	%r14, %rdi
	movq	%rax, %rcx
	movq	24(%rsp), %rax
	cmpq	$1700000000, %rax
	setg	%dl
	xorl	%esi, %esi
	cmpq	%rcx, %rax
	sete	%sil
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	movq	%r13, %rsi
	call	clock_gettime@PLT
	movq	%rbx, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	32(%rsp), %rdx
	movq	24(%rsp), %rax
	xorl	%ecx, %ecx
	cmpq	$999999999, 40(%rsp)
	setbe	%cl
	xorl	%esi, %esi
	cmpq	%rax, %rdx
	jl	.L2
	addq	$5, %rax
	xorl	%esi, %esi
	cmpq	%rax, %rdx
	setle	%sil
.L2:
	leaq	.LC2(%rip), %rbp
	movl	%ecx, %edx
	xorl	%eax, %eax
	movq	%rbp, %rdi
	call	printf@PLT
	xorl	%esi, %esi
	leaq	64(%rsp), %rdi
	call	gettimeofday@PLT
	movq	%rbx, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	64(%rsp), %rdx
	movq	32(%rsp), %rax
	xorl	%ecx, %ecx
	cmpl	$999999, 72(%rsp)
	setbe	%cl
	xorl	%esi, %esi
	cmpq	%rax, %rdx
	jl	.L3
	addq	$5, %rax
	xorl	%esi, %esi
	cmpq	%rax, %rdx
	setle	%sil
.L3:
	movq	%rbp, %rdi
	movl	%ecx, %edx
	xorl	%eax, %eax
	movl	$200, %ebx
	call	printf@PLT
	movq	%r13, %rsi
	movl	$1, %edi
	xorl	%ebp, %ebp
	call	clock_gettime@PLT
	leaq	48(%rsp), %r12
	jmp	.L6
	.p2align 4,,10
	.p2align 3
.L15:
	addl	$1, %ebp
.L5:
	movdqa	48(%rsp), %xmm1
	movaps	%xmm1, 32(%rsp)
	subl	$1, %ebx
	je	.L14
.L6:
	movq	%r12, %rsi
	movl	$1, %edi
	call	clock_gettime@PLT
	movq	32(%rsp), %rax
	cmpq	%rax, 48(%rsp)
	jl	.L15
	jne	.L5
	movq	40(%rsp), %rax
	cmpq	%rax, 56(%rsp)
	setl	%al
	movdqa	48(%rsp), %xmm1
	movzbl	%al, %eax
	addl	%eax, %ebp
	movaps	%xmm1, 32(%rsp)
	subl	$1, %ebx
	jne	.L6
.L14:
	movq	%r13, %rsi
	movl	$99, %edi
	call	clock_gettime@PLT
	movl	%ebp, %esi
	movq	%r14, %rdi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	printf@PLT
	call	clock@PLT
	movq	%rax, %rbx
	call	clock@PLT
	xorl	%edx, %edx
	movq	%r14, %rdi
	subq	%rbx, %rax
	notq	%rbx
	cmpq	$999999, %rax
	setle	%dl
	shrq	$63, %rbx
	xorl	%eax, %eax
	movq	%rbx, %rsi
	call	printf@PLT
	movq	24(%rsp), %rsi
	leaq	90(%rsi), %rdi
	call	difftime@PLT
	movl	$1, %esi
	movq	%r13, %rdi
	movsd	%xmm0, 8(%rsp)
	call	timespec_get@PLT
	movsd	8(%rsp), %xmm0
	leaq	.LC3(%rip), %rdi
	movl	%eax, %esi
	movl	$1, %eax
	call	printf@PLT
	movq	88(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L16
	addq	$96, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 48
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 40
	popq	%rbp
	.cfi_def_cfa_offset 32
	popq	%r12
	.cfi_def_cfa_offset 24
	popq	%r13
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	ret
.L16:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE0:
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
