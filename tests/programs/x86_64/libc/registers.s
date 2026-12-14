	.file	"registers.cpp"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%x "
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC1:
	.string	"signal %d at %d float %g address %d stack %d mask %d more %d\n"
	.text
	.p2align 4
	.type	_ZL4lookiP9siginfo_tPv, @function
_ZL4lookiP9siginfo_tPv:
.LFB72:
	.cfi_startproc
	endbr64
	movabsq	$1311768467463790320, %rcx
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movq	%rsi, %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	xorl	%r12d, %r12d
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$72, %rsp
	.cfi_def_cfa_offset 128
	movdqu	104(%rdx), %xmm1
	movdqu	136(%rdx), %xmm0
	movl	%edi, 28(%rsp)
	movdqu	152(%rdx), %xmm2
	shufpd	$1, %xmm1, %xmm1
	movq	160(%rdx), %r15
	shufpd	$1, %xmm2, %xmm0
	shufps	$136, %xmm1, %xmm0
	movq	%fs:40, %rax
	movq	%rax, 56(%rsp)
	xorl	%eax, %eax
	leaq	296(%rdx), %rax
	movaps	%xmm0, 32(%rsp)
	movq	%rax, 8(%rsp)
	movq	168(%rdx), %rax
	movq	%rax, (%rsp)
	movq	48(%rdx), %rax
	movl	%eax, 48(%rsp)
	movq	224(%rdx), %rax
	movq	208(%rax), %rbx
	movq	%rbx, 16(%rsp)
	cmpq	%rcx, 40(%rdx)
	je	.L14
.L2:
	movzbl	%r12b, %r12d
	leaq	32(%rsp), %r13
	leaq	52(%rsp), %rbp
	leaq	.LC0(%rip), %rbx
	.p2align 4,,10
	.p2align 3
.L3:
	movl	0(%r13), %edx
	movq	%rbx, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	addq	$4, %r13
	call	__printf_chk@PLT
	cmpq	%rbp, %r13
	jne	.L3
	movq	8(%rsp), %rdi
	movl	$10, %esi
	call	sigismember@PLT
	movq	_ZL5frame(%rip), %rdx
	xorl	%r9d, %r9d
	movq	%rdx, %rcx
	subq	%r15, %rcx
	cmpq	$4095, %rcx
	jg	.L4
	subq	%rdx, %r15
	xorl	%r9d, %r9d
	cmpq	$4096, %r15
	setl	%r9b
.L4:
	movl	(%rsp), %ecx
	leaq	fault_at(%rip), %rdx
	pushq	%r12
	.cfi_remember_state
	.cfi_def_cfa_offset 136
	leaq	.LC1(%rip), %rsi
	pushq	%rax
	.cfi_def_cfa_offset 144
	movl	16(%r14), %r8d
	movl	$2, %edi
	movl	$1, %eax
	subl	%edx, %ecx
	movsd	32(%rsp), %xmm0
	movl	44(%rsp), %edx
	call	__printf_chk@PLT
	movl	$1, %esi
	leaq	_ZL4back(%rip), %rdi
	call	__longjmp_chk@PLT
.L14:
	.cfi_restore_state
	cmpq	$14, 200(%rdx)
	jne	.L2
	cmpq	$16, 216(%rdx)
	jne	.L2
	movl	24(%rax), %eax
	andl	$65472, %eax
	cmpl	$8064, %eax
	sete	%r12b
	jmp	.L2
	.cfi_endproc
.LFE72:
	.size	_ZL4lookiP9siginfo_tPv, .-_ZL4lookiP9siginfo_tPv
	.p2align 4
	.type	_ZL4halfPdiPi.constprop.0, @function
_ZL4halfPdiPi.constprop.0:
.LFB75:
	.cfi_startproc
	movsd	.LC3(%rip), %xmm2
	movupd	(%rdi), %xmm0
	pxor	%xmm3, %xmm3
	unpcklpd	%xmm2, %xmm2
	mulpd	%xmm2, %xmm0
	movapd	%xmm0, %xmm1
	unpckhpd	%xmm0, %xmm0
	addsd	%xmm3, %xmm1
	addsd	%xmm0, %xmm1
	movupd	16(%rdi), %xmm0
	addl	$6, (%rsi)
	mulpd	%xmm2, %xmm0
	addsd	%xmm0, %xmm1
	unpckhpd	%xmm0, %xmm0
	addsd	%xmm1, %xmm0
	ret
	.cfi_endproc
.LFE75:
	.size	_ZL4halfPdiPi.constprop.0, .-_ZL4halfPdiPi.constprop.0
	.section	.rodata.str1.1
.LC8:
	.string	"%g %d\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB74:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movl	$18, %ecx
	xorl	%edx, %edx
	subq	$336, %rsp
	.cfi_def_cfa_offset 352
	movq	%fs:40, %rax
	movq	%rax, 328(%rsp)
	xorl	%eax, %eax
	leaq	184(%rsp), %rdi
	leaq	48(%rsp), %rbx
	leaq	176(%rsp), %rsi
	rep stosq
	leaq	_ZL4lookiP9siginfo_tPv(%rip), %rax
	movl	$11, %edi
	movl	$4, 312(%rsp)
	movq	%rax, 176(%rsp)
	call	sigaction@PLT
	movq	%rbx, %rdi
	call	sigemptyset@PLT
	movl	$10, %esi
	movq	%rbx, %rdi
	call	sigaddset@PLT
	movq	%rbx, %rsi
	xorl	%edi, %edi
	xorl	%edx, %edx
	call	sigprocmask@PLT
	movq	.LC5(%rip), %rax
	movl	$1, %esi
	leaq	_ZL4back(%rip), %rdi
	movq	%rax, 8(%rsp)
	leaq	8(%rsp), %rax
	movq	%rax, _ZL5frame(%rip)
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L18
	xorl	%r10d, %r10d
#APP
# 133 "registers.cpp" 1
	movl $0x11, %eax
 movl $0x22, %ecx
 movl $0x33, %edx
 movl $-4, %esi
movabsq $0x123456789abcdef0, %r8
 movl $6, %r9d
 movsd 8(%rsp), %xmm3
addsd %xmm3, %xmm3
 addl $1, %eax
 movl $16, %edi
.globl fault_at
fault_at:
movl (%rdi), %eax
movl $0, %eax
 movl $0, %ecx
 movl $0, %edx
 movl $0, %esi
 movl $0, %r8d
xorps %xmm3, %xmm3
 movl $0, %r9d
 movl $0, %edi

# 0 "" 2
#NO_APP
.L18:
	leaq	4(%rsp), %rsi
	movapd	.LC6(%rip), %xmm0
	leaq	16(%rsp), %rdi
	movl	$0, 4(%rsp)
	movl	$1, %eax
	movaps	%xmm0, 16(%rsp)
	movapd	.LC7(%rip), %xmm0
	movaps	%xmm0, 32(%rsp)
	call	_ZL4halfPdiPi.constprop.0
	movl	4(%rsp), %edx
	movl	$2, %edi
	leaq	.LC8(%rip), %rsi
	call	__printf_chk@PLT
	movq	328(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L21
	addq	$336, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
.L21:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE74:
	.size	main, .-main
	.local	_ZL5frame
	.comm	_ZL5frame,8,8
	.local	_ZL4back
	.comm	_ZL4back,200,32
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC3:
	.long	0
	.long	1071644672
	.align 8
.LC5:
	.long	0
	.long	1072955392
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC6:
	.long	0
	.long	1072693248
	.long	0
	.long	1073741824
	.align 16
.LC7:
	.long	0
	.long	1074266112
	.long	0
	.long	1074790400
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
