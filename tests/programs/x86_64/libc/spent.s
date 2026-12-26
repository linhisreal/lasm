# exit: 0
	.file	"spent.cpp"
	.text
	.p2align 4
	.type	_ZL4ringi, @function
_ZL4ringi:
.LFB81:
	.cfi_startproc
	endbr64
	leaq	_ZL4rung(%rip), %rdx
	movslq	%edi, %rdi
	movl	(%rdx,%rdi,4), %eax
	addl	$1, %eax
	movl	%eax, (%rdx,%rdi,4)
	ret
	.cfi_endproc
.LFE81:
	.size	_ZL4ringi, .-_ZL4ringi
	.p2align 4
	.type	_ZL2ati, @function
_ZL2ati:
.LFB82:
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %rsi
	call	clock_gettime@PLT
	pxor	%xmm1, %xmm1
	pxor	%xmm0, %xmm0
	cvtsi2sdq	(%rsp), %xmm1
	cvtsi2sdq	8(%rsp), %xmm0
	divsd	.LC0(%rip), %xmm0
	addsd	%xmm1, %xmm0
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L6
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L6:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE82:
	.size	_ZL2ati, .-_ZL2ati
	.p2align 4
	.type	_ZL4spind, @function
_ZL4spind:
.LFB84:
	.cfi_startproc
	pushq	%r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	movl	$2, %edi
	movq	%xmm0, %r14
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$56, %rsp
	.cfi_def_cfa_offset 80
	movq	%fs:40, %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
	leaq	16(%rsp), %rbx
	movq	%rbx, %rsi
	call	clock_gettime@PLT
	pxor	%xmm1, %xmm1
	pxor	%xmm0, %xmm0
	cvtsi2sdq	16(%rsp), %xmm1
	cvtsi2sdq	24(%rsp), %xmm0
	divsd	.LC0(%rip), %xmm0
	addsd	%xmm1, %xmm0
	movsd	%xmm0, 8(%rsp)
	.p2align 4,,10
	.p2align 3
.L8:
	movq	%rbx, %rsi
	movl	$2, %edi
	call	clock_gettime@PLT
	pxor	%xmm1, %xmm1
	pxor	%xmm0, %xmm0
	movq	%r14, %xmm3
	cvtsi2sdq	16(%rsp), %xmm1
	cvtsi2sdq	24(%rsp), %xmm0
	divsd	.LC0(%rip), %xmm0
	addsd	%xmm1, %xmm0
	subsd	8(%rsp), %xmm0
	comisd	%xmm0, %xmm3
	jbe	.L14
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L9:
	movl	_ZL4work(%rip), %edx
	addl	%eax, %edx
	addl	$1, %eax
	movl	%edx, _ZL4work(%rip)
	cmpl	$500, %eax
	jne	.L9
	jmp	.L8
.L14:
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L15
	addq	$56, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	ret
.L15:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE84:
	.size	_ZL4spind, .-_ZL4spind
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC1:
	.string	"right"
.LC2:
	.string	"wrong"
.LC3:
	.string	"SIGPROF"
.LC4:
	.string	"something else"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC7:
	.string	"asleep: %d, used %d, clock %d\n"
	.section	.rodata.str1.1
.LC11:
	.string	"busy: %s\n"
.LC12:
	.string	"thread: %d\n"
.LC15:
	.string	"set: %d\n"
.LC16:
	.string	"left: %d\n"
.LC17:
	.string	"asleep: %d\n"
.LC19:
	.string	"awake: %d, left %d\n"
.LC22:
	.string	"often: %d, every %d\n"
.LC23:
	.string	"fourth: %d"
.LC24:
	.string	" %d\n"
.LC25:
	.string	"child starts at %d\n"
.LC28:
	.string	"before wait: %d\n"
.LC29:
	.string	"after: %s\n"
.LC31:
	.string	"own: %d\n"
.LC32:
	.string	"times: %d %d %d\n"
.LC33:
	.string	"bad: %d %d\n"
.LC35:
	.string	"while :; do :; done"
.LC36:
	.string	"-c"
.LC37:
	.string	"sh"
.LC38:
	.string	"/bin/sh"
.LC39:
	.string	"ended by %s\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB86:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	xorl	%ecx, %ecx
	xorl	%esi, %esi
	movl	$2, %edx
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
	subq	$296, %rsp
	.cfi_def_cfa_offset 352
	movq	stdout(%rip), %rdi
	movq	%fs:40, %rax
	movq	%rax, 280(%rsp)
	xorl	%eax, %eax
	call	setvbuf@PLT
	movl	$1, %edi
	call	_ZL2ati
	movl	$2, %edi
	movsd	%xmm0, 16(%rsp)
	call	_ZL2ati
	movsd	%xmm0, 8(%rsp)
	call	clock@PLT
	movl	$150000, %edi
	movq	%rax, %r12
	call	usleep@PLT
	call	clock@PLT
	movl	$2, %edi
	movq	%rax, %rbp
	call	_ZL2ati
	movl	$1, %edi
	subq	%r12, %rbp
	movq	%xmm0, %rbx
	call	_ZL2ati
	movq	%rbx, %xmm2
	subsd	8(%rsp), %xmm2
	xorl	%r8d, %r8d
	movapd	%xmm0, %xmm1
	subsd	16(%rsp), %xmm1
	movl	$2, %edi
	cmpq	$99999, %rbp
	setle	%r8b
	xorl	%ecx, %ecx
	leaq	.LC7(%rip), %rsi
	movapd	%xmm2, %xmm0
	movsd	.LC5(%rip), %xmm2
	comisd	%xmm0, %xmm2
	seta	%cl
	xorl	%edx, %edx
	comisd	.LC6(%rip), %xmm1
	setnb	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movsd	.LC8(%rip), %xmm0
	call	_ZL4spind
	movl	$2, %edi
	call	_ZL2ati
	subsd	8(%rsp), %xmm0
	comisd	.LC9(%rip), %xmm0
	leaq	.LC2(%rip), %rdx
	jbe	.L17
	movsd	.LC10(%rip), %xmm1
	leaq	.LC1(%rip), %rdx
	leaq	.LC2(%rip), %rax
	comisd	%xmm0, %xmm1
	cmovbe	%rax, %rdx
.L17:
	leaq	.LC11(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	$3, %edi
	leaq	272(%rsp), %r15
	leaq	64(%rsp), %rbp
	call	_ZL2ati
	xorl	%edx, %edx
	subsd	8(%rsp), %xmm0
	movl	$2, %edi
	comisd	.LC8(%rip), %xmm0
	leaq	.LC12(%rip), %rsi
	movq	%r15, %r14
	leaq	_ZL4rung(%rip), %r12
	leaq	128(%rsp), %r13
	setnb	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	.LC13(%rip), %rax
	movq	%rax, 272(%rsp)
	leaq	280(%rsp), %rax
	movq	%rax, 16(%rsp)
	leaq	32(%rsp), %rax
	movq	%rax, 24(%rsp)
	leaq	96(%rsp), %rax
	movq	%rax, 8(%rsp)
.L20:
	movl	(%r14), %ebx
	xorl	%r15d, %r15d
	leaq	_ZL4ringi(%rip), %rsi
	cmpl	$1, %ebx
	setne	%r15b
	addl	$26, %r15d
	movl	%r15d, %edi
	movslq	%r15d, %r15
	call	signal@PLT
	movq	24(%rsp), %rsi
	pxor	%xmm4, %xmm4
	xorl	%edx, %edx
	movdqa	.LC14(%rip), %xmm5
	movl	%ebx, %edi
	movaps	%xmm4, 32(%rsp)
	movaps	%xmm5, 48(%rsp)
	call	setitimer@PLT
	leaq	.LC15(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%rbp, %rsi
	movl	%ebx, %edi
	call	getitimer@PLT
	movq	88(%rsp), %rax
	xorl	%edx, %edx
	leaq	.LC16(%rip), %rsi
	movl	$2, %edi
	subq	$1, %rax
	cmpq	$39999, %rax
	setbe	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	$60000, %edi
	call	usleep@PLT
	movl	(%r12,%r15,4), %edx
	movl	$2, %edi
	xorl	%eax, %eax
	leaq	.LC17(%rip), %rsi
	call	__printf_chk@PLT
	movsd	.LC18(%rip), %xmm0
	call	_ZL4spind
	movq	%rbp, %rsi
	movl	%ebx, %edi
	call	getitimer@PLT
	movl	88(%rsp), %ecx
	movl	(%r12,%r15,4), %edx
	xorl	%eax, %eax
	leaq	.LC19(%rip), %rsi
	movl	$2, %edi
	call	__printf_chk@PLT
	movq	8(%rsp), %rsi
	pxor	%xmm0, %xmm0
	xorl	%edx, %edx
	movdqa	.LC20(%rip), %xmm6
	movl	%ebx, %edi
	movaps	%xmm0, 128(%rsp)
	movaps	%xmm0, 144(%rsp)
	movaps	%xmm6, 96(%rsp)
	movaps	%xmm6, 112(%rsp)
	call	setitimer@PLT
	movsd	.LC21(%rip), %xmm0
	call	_ZL4spind
	movq	%rbp, %rdx
	movq	%r13, %rsi
	movl	%ebx, %edi
	call	setitimer@PLT
	movl	(%r12,%r15,4), %eax
	xorl	%edx, %edx
	movl	72(%rsp), %ecx
	leaq	.LC22(%rip), %rsi
	movl	$2, %edi
	cmpl	$3, %eax
	setg	%dl
	xorl	%eax, %eax
	addq	$4, %r14
	call	__printf_chk@PLT
	cmpq	%r14, 16(%rsp)
	jne	.L20
	xorl	%edx, %edx
	xorl	%esi, %esi
	movl	$3, %edi
	call	setitimer@PLT
	leaq	.LC23(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	call	__errno_location@PLT
	xorl	%edx, %edx
	movl	$2, %edi
	leaq	.LC24(%rip), %rsi
	cmpl	$22, (%rax)
	movq	%rax, %rbx
	sete	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	call	fork@PLT
	testl	%eax, %eax
	jne	.L21
	movl	$2, %edi
	call	_ZL2ati
	movsd	.LC8(%rip), %xmm5
	xorl	%edx, %edx
	leaq	.LC25(%rip), %rsi
	movl	$2, %edi
	comisd	%xmm0, %xmm5
	seta	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movsd	.LC8(%rip), %xmm0
	call	_ZL4spind
	movq	280(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L40
	xorl	%edi, %edi
	call	_exit@PLT
.L21:
	orl	$-1, %edi
	movq	%r13, %rsi
	call	getrusage@PLT
	pxor	%xmm1, %xmm1
	pxor	%xmm0, %xmm0
	xorl	%eax, %eax
	cvtsi2sdq	128(%rsp), %xmm1
	leaq	.LC28(%rip), %rsi
	movl	$2, %edi
	cvtsi2sdq	136(%rsp), %xmm0
	divsd	.LC26(%rip), %xmm0
	addsd	%xmm1, %xmm0
	mulsd	.LC27(%rip), %xmm0
	cvttsd2sil	%xmm0, %edx
	call	__printf_chk@PLT
	xorl	%edi, %edi
	call	wait@PLT
	orl	$-1, %edi
	movq	%r13, %rsi
	call	getrusage@PLT
	pxor	%xmm1, %xmm1
	pxor	%xmm2, %xmm2
	pxor	%xmm0, %xmm0
	cvtsi2sdq	144(%rsp), %xmm1
	leaq	.LC2(%rip), %rdx
	cvtsi2sdq	128(%rsp), %xmm2
	cvtsi2sdq	152(%rsp), %xmm0
	divsd	.LC26(%rip), %xmm0
	addsd	%xmm1, %xmm0
	pxor	%xmm1, %xmm1
	cvtsi2sdq	136(%rsp), %xmm1
	divsd	.LC26(%rip), %xmm1
	addsd	%xmm2, %xmm1
	addsd	%xmm1, %xmm0
	comisd	.LC9(%rip), %xmm0
	jbe	.L23
	movsd	.LC10(%rip), %xmm1
	leaq	.LC1(%rip), %rdx
	leaq	.LC2(%rip), %rax
	comisd	%xmm0, %xmm1
	cmovbe	%rax, %rdx
.L23:
	leaq	.LC29(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%edi, %edi
	movq	%r13, %rsi
	call	getrusage@PLT
	pxor	%xmm1, %xmm1
	pxor	%xmm2, %xmm2
	xorl	%edx, %edx
	pxor	%xmm0, %xmm0
	leaq	.LC31(%rip), %rsi
	movl	$2, %edi
	cvtsi2sdq	144(%rsp), %xmm1
	cvtsi2sdq	128(%rsp), %xmm2
	cvtsi2sdq	152(%rsp), %xmm0
	divsd	.LC26(%rip), %xmm0
	addsd	%xmm1, %xmm0
	pxor	%xmm1, %xmm1
	cvtsi2sdq	136(%rsp), %xmm1
	divsd	.LC26(%rip), %xmm1
	addsd	%xmm2, %xmm1
	addsd	%xmm1, %xmm0
	comisd	.LC30(%rip), %xmm0
	seta	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%rbp, %rdi
	call	times@PLT
	xorl	%r8d, %r8d
	movl	$2, %edi
	leaq	.LC32(%rip), %rsi
	movq	%rax, %rdx
	movq	88(%rsp), %rax
	addq	80(%rsp), %rax
	cmpq	$3, %rax
	movq	72(%rsp), %rax
	setg	%r8b
	addq	64(%rsp), %rax
	xorl	%ecx, %ecx
	cmpq	$24, %rax
	setg	%cl
	testq	%rdx, %rdx
	setg	%dl
	xorl	%eax, %eax
	movzbl	%dl, %edx
	call	__printf_chk@PLT
	cmpl	$22, (%rbx)
	movq	%r13, %rsi
	movl	$7, %edi
	sete	%bl
	call	getrusage@PLT
	movzbl	%bl, %ebx
	movl	$2, %edi
	leaq	.LC33(%rip), %rsi
	movl	%eax, %edx
	movl	%ebx, %ecx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%esi, %esi
	movl	$27, %edi
	call	signal@PLT
	call	fork@PLT
	testl	%eax, %eax
	je	.L41
.L25:
	movq	8(%rsp), %rdi
	call	wait@PLT
	movl	96(%rsp), %eax
	movl	$2, %edi
	leaq	.LC4(%rip), %rdx
	leaq	.LC39(%rip), %rsi
	andl	$127, %eax
	cmpl	$27, %eax
	leaq	.LC3(%rip), %rax
	cmove	%rax, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	280(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L40
	addq	$296, %rsp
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
.L41:
	.cfi_restore_state
	pxor	%xmm0, %xmm0
	movq	8(%rsp), %rsi
	xorl	%edx, %edx
	movl	$2, %edi
	movaps	%xmm0, 96(%rsp)
	movdqa	.LC34(%rip), %xmm0
	movaps	%xmm0, 112(%rsp)
	call	setitimer@PLT
	xorl	%r8d, %r8d
	xorl	%eax, %eax
	leaq	.LC35(%rip), %rcx
	leaq	.LC36(%rip), %rdx
	leaq	.LC37(%rip), %rsi
	leaq	.LC38(%rip), %rdi
	call	execl@PLT
	jmp	.L25
.L40:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE86:
	.size	main, .-main
	.local	_ZL4work
	.comm	_ZL4work,4,4
	.local	_ZL4rung
	.comm	_ZL4rung,128,32
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	0
	.long	1104006501
	.align 8
.LC5:
	.long	-1717986918
	.long	1069128089
	.align 8
.LC6:
	.long	858993459
	.long	1069757235
	.align 8
.LC8:
	.long	-1717986918
	.long	1068079513
	.align 8
.LC9:
	.long	515396077
	.long	1067576197
	.align 8
.LC10:
	.long	858993460
	.long	1069757235
	.align 8
.LC13:
	.long	1
	.long	2
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC14:
	.quad	0
	.quad	30000
	.section	.rodata.cst8
	.align 8
.LC18:
	.long	-343597384
	.long	1068415057
	.section	.rodata.cst16
	.align 16
.LC20:
	.quad	0
	.quad	10000
	.section	.rodata.cst8
	.align 8
.LC21:
	.long	1202590843
	.long	1068792545
	.align 8
.LC26:
	.long	0
	.long	1093567616
	.align 8
.LC27:
	.long	0
	.long	1079574528
	.align 8
.LC30:
	.long	0
	.long	1070596096
	.section	.rodata.cst16
	.align 16
.LC34:
	.quad	0
	.quad	20000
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
