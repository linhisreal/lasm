# exit: 138
	.file	"arrivals.cpp"
	.text
	.p2align 4
	.type	_ZL4notei, @function
_ZL4notei:
.LFB113:
	.cfi_startproc
	endbr64
	movl	%edi, _ZL4last(%rip)
	movl	_ZL5count(%rip), %eax
	addl	$1, %eax
	movl	%eax, _ZL5count(%rip)
	ret
	.cfi_endproc
.LFE113:
	.size	_ZL4notei, .-_ZL4notei
	.p2align 4
	.type	_ZL4telliP9siginfo_tPv, @function
_ZL4telliP9siginfo_tPv:
.LFB114:
	.cfi_startproc
	endbr64
	movl	%edi, _ZL4last(%rip)
	movl	_ZL5count(%rip), %eax
	movl	16(%rsi), %edx
	addl	$1, %eax
	movl	%eax, _ZL5count(%rip)
	xorl	%eax, %eax
	testl	%edx, %edx
	setg	%al
	movl	%eax, _ZL12sender_known(%rip)
	movl	8(%rsi), %eax
	movl	%eax, _ZL4code(%rip)
	movl	24(%rsi), %eax
	movl	%eax, _ZL6status(%rip)
	ret
	.cfi_endproc
.LFE114:
	.size	_ZL4telliP9siginfo_tPv, .-_ZL4telliP9siginfo_tPv
	.p2align 4
	.type	_ZL3napi, @function
_ZL3napi:
.LFB116:
	.cfi_startproc
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	imull	$1000000, %edi, %edi
	subq	$32, %rsp
	.cfi_def_cfa_offset 48
	movslq	%edi, %rdi
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movq	$0, (%rsp)
	movq	%rsp, %rbx
	movq	%rdi, 8(%rsp)
.L6:
	movq	%rbx, %rsi
	movq	%rbx, %rdi
	call	nanosleep@PLT
	testl	%eax, %eax
	jne	.L13
.L4:
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L14
	addq	$32, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L13:
	.cfi_restore_state
	call	__errno_location@PLT
	cmpl	$4, (%rax)
	jne	.L4
	jmp	.L6
.L14:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE116:
	.size	_ZL3napi, .-_ZL3napi
	.p2align 4
	.type	_ZL4slowv, @function
_ZL4slowv:
.LFB122:
	.cfi_startproc
	endbr64
	pushq	%rax
	.cfi_def_cfa_offset 16
	popq	%rax
	.cfi_def_cfa_offset 8
	movl	$60, %edi
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	call	_ZL3napi
	movl	$4, %edi
	call	_exit@PLT
	.cfi_endproc
.LFE122:
	.size	_ZL4slowv, .-_ZL4slowv
	.p2align 4
	.type	_ZL2oniPFviEi, @function
_ZL2oniPFviEi:
.LFB115:
	.cfi_startproc
	subq	$168, %rsp
	.cfi_def_cfa_offset 176
	movl	%edi, %r8d
	movl	$18, %ecx
	movq	%fs:40, %rax
	movq	%rax, 152(%rsp)
	xorl	%eax, %eax
	leaq	8(%rsp), %rdi
	movq	%rsi, (%rsp)
	movq	%rsp, %rsi
	rep stosq
	movl	%edx, 136(%rsp)
	movl	%r8d, %edi
	xorl	%edx, %edx
	call	sigaction@PLT
	movq	152(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L20
	addq	$168, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L20:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE115:
	.size	_ZL2oniPFviEi, .-_ZL2oniPFviEi
	.p2align 4
	.type	_ZL4stayv, @function
_ZL4stayv:
.LFB129:
	.cfi_startproc
	endbr64
	pushq	%rax
	.cfi_def_cfa_offset 16
	popq	%rax
	.cfi_def_cfa_offset 8
	xorl	%edx, %edx
	leaq	_ZL4notei(%rip), %rsi
	movl	$15, %edi
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	call	_ZL2oniPFviEi
	call	getppid@PLT
	movl	$12, %esi
	movl	%eax, %edi
	call	kill@PLT
	movl	_ZL5count(%rip), %eax
	testl	%eax, %eax
	jne	.L22
	.p2align 4,,10
	.p2align 3
.L23:
	call	pause@PLT
	movl	_ZL5count(%rip), %eax
	testl	%eax, %eax
	je	.L23
.L22:
	movl	_ZL5count(%rip), %edi
	addl	$40, %edi
	call	_exit@PLT
	.cfi_endproc
.LFE129:
	.size	_ZL4stayv, .-_ZL4stayv
	.p2align 4
	.type	_ZL5guardPv, @function
_ZL5guardPv:
.LFB133:
	.cfi_startproc
	endbr64
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	movq	%fs:40, %rax
	movq	%rax, 8(%rsp)
	xorl	%eax, %eax
	leaq	4(%rsp), %rsi
	call	sigwait@PLT
	movslq	4(%rsp), %rax
	movq	8(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L30
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L30:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE133:
	.size	_ZL5guardPv, .-_ZL5guardPv
	.p2align 4
	.type	_ZL4leapi, @function
_ZL4leapi:
.LFB125:
	.cfi_startproc
	endbr64
	pushq	%rax
	.cfi_def_cfa_offset 16
	popq	%rax
	.cfi_def_cfa_offset 8
	movl	%edi, %esi
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	leaq	_ZL4back(%rip), %rdi
	call	__longjmp_chk@PLT
	.cfi_endproc
.LFE125:
	.size	_ZL4leapi, .-_ZL4leapi
	.p2align 4
	.type	_ZL4posti, @function
_ZL4posti:
.LFB131:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movl	%edi, %ebx
	call	pthread_self@PLT
	leaq	_ZL5ready(%rip), %rdi
	movq	%rax, _ZL4took(%rip)
	movl	%ebx, _ZL4last(%rip)
	movl	_ZL5count(%rip), %eax
	popq	%rbx
	.cfi_def_cfa_offset 8
	addl	$1, %eax
	movl	%eax, _ZL5count(%rip)
	jmp	sem_post@PLT
	.cfi_endproc
.LFE131:
	.size	_ZL4posti, .-_ZL4posti
	.p2align 4
	.type	_ZL5endedi, @function
_ZL5endedi:
.LFB118:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movl	%edi, %ebx
	subq	$24, %rsp
	.cfi_def_cfa_offset 48
	movq	%fs:40, %rax
	movq	%rax, 8(%rsp)
	xorl	%eax, %eax
	leaq	4(%rsp), %rbp
	jmp	.L36
	.p2align 4,,10
	.p2align 3
.L38:
	call	__errno_location@PLT
	movl	(%rax), %eax
	cmpl	$4, %eax
	jne	.L44
.L36:
	xorl	%edx, %edx
	movq	%rbp, %rsi
	movl	%ebx, %edi
	call	waitpid@PLT
	testl	%eax, %eax
	js	.L38
	movl	4(%rsp), %edx
	movl	%edx, %ecx
	movzbl	%dh, %edx
	andl	$127, %ecx
	leal	1000(%rcx), %eax
	cmove	%edx, %eax
.L35:
	movq	8(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L45
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L44:
	.cfi_restore_state
	negl	%eax
	jmp	.L35
.L45:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE118:
	.size	_ZL5endedi, .-_ZL5endedi
	.p2align 4
	.type	_ZL5startPFvvE, @function
_ZL5startPFvvE:
.LFB117:
	.cfi_startproc
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	call	fork@PLT
	testl	%eax, %eax
	jne	.L46
	call	*%rbx
	xorl	%edi, %edi
	call	_exit@PLT
.L46:
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE117:
	.size	_ZL5startPFvvE, .-_ZL5startPFvvE
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"jumps %d"
.LC1:
	.string	", children %d\n"
	.text
	.p2align 4
	.type	_ZL6leavesv, @function
_ZL6leavesv:
.LFB126:
	.cfi_startproc
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	leaq	_ZL4leapi(%rip), %rsi
	movl	$10, %edi
	xorl	%edx, %edx
	subq	$16, %rsp
	.cfi_def_cfa_offset 32
	call	_ZL2oniPFviEi
	movl	$1, %esi
	leaq	_ZL4back(%rip), %rdi
	movl	$0, 12(%rsp)
	call	__sigsetjmp@PLT
	endbr64
	cmpl	$99, %eax
	jg	.L51
	movl	12(%rsp), %eax
	cmpl	$59, %eax
	jle	.L60
.L51:
	movl	12(%rsp), %edx
	leaq	.LC0(%rip), %rsi
	xorl	%eax, %eax
	xorl	%ebx, %ebx
	movl	$2, %edi
	call	__printf_chk@PLT
	jmp	.L53
	.p2align 4,,10
	.p2align 3
.L56:
	addl	$1, %ebx
.L53:
	xorl	%edi, %edi
	call	wait@PLT
	testl	%eax, %eax
	jg	.L56
	movl	%ebx, %edx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%edx, %edx
	movl	$10, %edi
	leaq	_ZL4notei(%rip), %rsi
	call	_ZL2oniPFviEi
	addq	$16, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
.L60:
	.cfi_restore_state
	movl	12(%rsp), %eax
	leaq	_ZL4pokev(%rip), %rdi
	addl	$1, %eax
	movl	%eax, 12(%rsp)
	call	_ZL5startPFvvE
	movl	12(%rsp), %eax
	cmpl	$2, %eax
	jle	.L55
.L54:
	jmp	.L54
.L55:
	call	pause@PLT
	jmp	.L55
	.cfi_endproc
.LFE126:
	.size	_ZL6leavesv, .-_ZL6leavesv
	.section	.rodata.str1.1
.LC2:
	.string	"end %d, count %d"
.LC3:
	.string	", pending %d"
.LC4:
	.string	", suspended %d %s, count %d\n"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC6:
	.string	"waited %d %d, user %d, count %d, end %d\n"
	.section	.rodata.str1.1
.LC8:
	.string	"nothing %d %s\n"
.LC9:
	.string	"sigwait %d %d, end %d\n"
	.text
	.p2align 4
	.type	_ZL6maskedv, @function
_ZL6maskedv:
.LFB124:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	leaq	_ZL4pokev(%rip), %r14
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
	subq	$568, %rsp
	.cfi_def_cfa_offset 624
	movq	%fs:40, %rax
	movq	%rax, 552(%rsp)
	xorl	%eax, %eax
	leaq	32(%rsp), %rbx
	leaq	160(%rsp), %r13
	movq	%rbx, %rdi
	call	sigemptyset@PLT
	movq	%rbx, %rdi
	movl	$10, %esi
	call	sigaddset@PLT
	movq	%rbx, %rsi
	movq	%r13, %rdx
	xorl	%edi, %edi
	call	sigprocmask@PLT
	movq	%r14, %rdi
	movl	$0, _ZL5count(%rip)
	call	_ZL5startPFvvE
	movl	_ZL5count(%rip), %ebp
	movl	%eax, %edi
	call	_ZL5endedi
	movl	%ebp, %ecx
	movl	$2, %edi
	leaq	.LC2(%rip), %rsi
	movl	%eax, %edx
	xorl	%eax, %eax
	leaq	288(%rsp), %rbp
	call	__printf_chk@PLT
	movl	$5, %edi
	call	_ZL3napi
	movq	%rbp, %rdi
	call	sigpending@PLT
	movq	%rbp, %rdi
	movl	$10, %esi
	call	sigismember@PLT
	leaq	.LC3(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%r13, %rdi
	call	sigsuspend@PLT
	movl	_ZL5count(%rip), %r15d
	movl	%eax, %r12d
	call	__errno_location@PLT
	movl	(%rax), %edi
	movq	%rax, %rbp
	call	strerror@PLT
	movl	%r15d, %r8d
	movl	%r12d, %edx
	movl	$2, %edi
	movq	%rax, %rcx
	leaq	.LC4(%rip), %rsi
	leaq	16(%rsp), %r15
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%r14, %rdi
	call	_ZL5startPFvvE
	movdqa	.LC5(%rip), %xmm0
	movq	%r15, %rdx
	movq	%rbx, %rdi
	movl	%eax, %r12d
	leaq	416(%rsp), %rsi
	movaps	%xmm0, 16(%rsp)
	call	sigtimedwait@PLT
	movl	%r12d, %edi
	movl	%eax, 12(%rsp)
	call	_ZL5endedi
	movl	424(%rsp), %edx
	xorl	%r8d, %r8d
	movl	_ZL5count(%rip), %r9d
	leaq	.LC6(%rip), %rsi
	movl	$2, %edi
	testl	%edx, %edx
	sete	%r8b
	xorl	%ecx, %ecx
	cmpl	%r12d, 432(%rsp)
	sete	%cl
	xorl	%edx, %edx
	cmpl	$10, 12(%rsp)
	sete	%dl
	subq	$8, %rsp
	.cfi_def_cfa_offset 632
	pushq	%rax
	.cfi_def_cfa_offset 640
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movdqa	.LC7(%rip), %xmm0
	movq	%r15, %rdx
	movq	%rbx, %rdi
	movaps	%xmm0, 32(%rsp)
	popq	%rcx
	.cfi_def_cfa_offset 632
	popq	%rsi
	.cfi_def_cfa_offset 624
	xorl	%esi, %esi
	call	sigtimedwait@PLT
	movl	0(%rbp), %edi
	movl	%eax, %r12d
	call	strerror@PLT
	movl	%r12d, %edx
	movl	$2, %edi
	leaq	.LC8(%rip), %rsi
	movq	%rax, %rcx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%r14, %rdi
	call	_ZL5startPFvvE
	leaq	_ZL6target(%rip), %rsi
	movq	%rbx, %rdi
	movl	%eax, %ebp
	call	sigwait@PLT
	movl	%ebp, %edi
	movl	%eax, %ebx
	call	_ZL5endedi
	xorl	%ecx, %ecx
	cmpl	$10, _ZL6target(%rip)
	movl	%ebx, %edx
	sete	%cl
	movl	%eax, %r8d
	movl	$2, %edi
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rsi
	call	__printf_chk@PLT
	xorl	%edx, %edx
	movq	%r13, %rsi
	movl	$2, %edi
	call	sigprocmask@PLT
	movq	552(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L64
	addq	$568, %rsp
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
.L64:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE124:
	.size	_ZL6maskedv, .-_ZL6maskedv
	.p2align 4
	.type	_ZL5outeri, @function
_ZL5outeri:
.LFB127:
	.cfi_startproc
	endbr64
	movl	%edi, _ZL4last(%rip)
	movl	_ZL5count(%rip), %eax
	addl	$1, %eax
	movl	%eax, _ZL5count(%rip)
	cmpl	$10, %edi
	je	.L72
	ret
	.p2align 4,,10
	.p2align 3
.L72:
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	call	getpid@PLT
	movl	$12, %esi
	movl	%eax, %edi
	call	kill@PLT
	call	fork@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	je	.L73
	call	_ZL5endedi
	movl	%eax, _ZL6status(%rip)
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L73:
	.cfi_restore_state
	movl	$6, %edi
	call	_exit@PLT
	.cfi_endproc
.LFE127:
	.size	_ZL5outeri, .-_ZL5outeri
	.p2align 4
	.type	_ZL6workerPv, @function
_ZL6workerPv:
.LFB132:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rdi, %rbp
	movl	$10, %esi
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$40, %rsp
	.cfi_def_cfa_offset 64
	movq	_ZL11main_thread(%rip), %rdi
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	call	pthread_kill@PLT
	movl	_ZL5count(%rip), %eax
	cmpl	$1, %eax
	jg	.L75
	movq	%rsp, %rbx
	.p2align 4,,10
	.p2align 3
.L78:
	movdqa	.LC7(%rip), %xmm0
	movaps	%xmm0, (%rsp)
.L77:
	movq	%rbx, %rsi
	movq	%rbx, %rdi
	call	nanosleep@PLT
	testl	%eax, %eax
	je	.L76
	call	__errno_location@PLT
	cmpl	$4, (%rax)
	je	.L77
.L76:
	movl	_ZL5count(%rip), %eax
	cmpl	$1, %eax
	jle	.L78
.L75:
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L86
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movq	%rbp, %rax
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L86:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE132:
	.size	_ZL6workerPv, .-_ZL6workerPv
	.p2align 4
	.type	_ZL4pokev, @function
_ZL4pokev:
.LFB119:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	subq	$32, %rsp
	.cfi_def_cfa_offset 48
	movdqa	.LC10(%rip), %xmm0
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %rbx
	movaps	%xmm0, (%rsp)
.L89:
	movq	%rbx, %rsi
	movq	%rbx, %rdi
	call	nanosleep@PLT
	testl	%eax, %eax
	je	.L88
	call	__errno_location@PLT
	cmpl	$4, (%rax)
	je	.L89
.L88:
	call	getppid@PLT
	movl	%eax, %edi
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L97
	addq	$32, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	movl	$10, %esi
	popq	%rbx
	.cfi_def_cfa_offset 8
	jmp	kill@PLT
.L97:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE119:
	.size	_ZL4pokev, .-_ZL4pokev
	.section	.rodata.str1.1
.LC13:
	.string	"spin %d %d %d, end %d\n"
	.section	.rodata.str1.8
	.align 8
.LC14:
	.string	"pause %d %s, count %d, end %d\n"
	.section	.rodata.str1.1
.LC15:
	.string	"sleep %d %s, left %d, end %d\n"
.LC16:
	.string	"rest %d, end %d\n"
.LC17:
	.string	"read %d %s, end %d\n"
.LC18:
	.string	"x"
	.section	.rodata.str1.8
	.align 8
.LC19:
	.string	"restarted read %d %c, count %d, end %d\n"
	.align 8
.LC20:
	.string	"child %d %d, known %d, exited %d, status %d"
	.section	.rodata.str1.1
.LC21:
	.string	", end %d\n"
	.section	.rodata.str1.8
	.align 8
.LC22:
	.string	"child killed %d, status %d, end %d\n"
	.align 8
.LC23:
	.string	"nested %d, last %d, status %d, end %d\n"
	.section	.rodata.str1.1
.LC24:
	.string	"child caught it %d\n"
.LC25:
	.string	"nobody catches %d\n"
.LC26:
	.string	"in main %d"
.LC27:
	.string	", in the other %d"
.LC28:
	.string	", guard %d, count %d, end %d\n"
.LC29:
	.string	"exit 7"
.LC30:
	.string	"system %d\n"
.LC31:
	.string	"ignored end %d\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB135:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	xorl	%edx, %edx
	movl	$10, %edi
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	leaq	_ZL4notei(%rip), %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movq	%r12, %rsi
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	leaq	_ZL4pokev(%rip), %rbx
	subq	$248, %rsp
	.cfi_def_cfa_offset 304
	movq	%fs:40, %rax
	movq	%rax, 232(%rsp)
	xorl	%eax, %eax
	call	_ZL2oniPFviEi
	movq	%rbx, %rdi
	call	_ZL5startPFvvE
	movl	%eax, %edi
	movl	_ZL5count(%rip), %eax
	testl	%eax, %eax
	jne	.L117
	movsd	.LC11(%rip), %xmm2
	movsd	.LC12(%rip), %xmm3
	xorl	%r13d, %r13d
	movl	$1, %eax
	movapd	%xmm2, %xmm0
	.p2align 4,,10
	.p2align 3
.L100:
	divsd	%xmm3, %xmm0
	movq	%r13, %rdx
	addq	$1, %rax
	salq	$5, %rdx
	subq	%r13, %rdx
	leaq	(%rax,%rdx), %r13
	movl	_ZL5count(%rip), %edx
	addsd	%xmm2, %xmm0
	testl	%edx, %edx
	je	.L100
	movapd	%xmm2, %xmm1
	cmpq	$1, %rax
	jbe	.L118
	movl	$2, %edx
	xorl	%ebp, %ebp
	.p2align 4,,10
	.p2align 3
.L101:
	divsd	%xmm3, %xmm1
	movq	%rbp, %rcx
	salq	$5, %rcx
	subq	%rbp, %rcx
	leaq	(%rcx,%rdx), %rbp
	addq	$1, %rdx
	addsd	%xmm2, %xmm1
	cmpq	%rdx, %rax
	jnb	.L101
.L99:
	movsd	%xmm1, 16(%rsp)
	movsd	%xmm0, 8(%rsp)
	call	_ZL5endedi
	movsd	16(%rsp), %xmm1
	movsd	8(%rsp), %xmm0
	xorl	%r8d, %r8d
	movl	%eax, %r9d
	movl	$0, %edx
	movl	_ZL4last(%rip), %eax
	leaq	.LC13(%rip), %rsi
	ucomisd	%xmm1, %xmm0
	movl	$2, %edi
	setnp	%r8b
	cmovne	%edx, %r8d
	xorl	%ecx, %ecx
	cmpq	%rbp, %r13
	sete	%cl
	xorl	%edx, %edx
	cmpl	$10, %eax
	sete	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%rbx, %rdi
	movl	$0, _ZL5count(%rip)
	call	_ZL5startPFvvE
	movl	%eax, %r13d
	call	pause@PLT
	movl	%r13d, %edi
	movl	%eax, %ebp
	call	_ZL5endedi
	movl	_ZL5count(%rip), %r14d
	movl	%eax, %r13d
	call	__errno_location@PLT
	movl	(%rax), %edi
	movq	%rax, 8(%rsp)
	call	strerror@PLT
	movl	%r13d, %r9d
	movl	%r14d, %r8d
	movl	%ebp, %edx
	movq	%rax, %rcx
	leaq	.LC14(%rip), %rsi
	xorl	%eax, %eax
	xorl	%r13d, %r13d
	movl	$2, %edi
	leaq	48(%rsp), %r14
	call	__printf_chk@PLT
	movq	%rbx, %rdi
	call	_ZL5startPFvvE
	movdqa	.LC5(%rip), %xmm0
	movq	%r14, %rdi
	movl	%eax, %ebp
	leaq	64(%rsp), %rax
	movq	%rax, %rsi
	movaps	%xmm0, 48(%rsp)
	pxor	%xmm0, %xmm0
	movaps	%xmm0, 64(%rsp)
	movq	%rax, 16(%rsp)
	call	nanosleep@PLT
	movl	%ebp, %edi
	movl	%eax, %r15d
	call	_ZL5endedi
	movq	8(%rsp), %r10
	cmpq	$4, 64(%rsp)
	sete	%r13b
	movl	%eax, %ebp
	movl	(%r10), %edi
	movq	%r10, 24(%rsp)
	call	strerror@PLT
	movl	%ebp, %r9d
	movl	%r13d, %r8d
	movl	%r15d, %edx
	movq	%rax, %rcx
	leaq	.LC15(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%rbx, %rdi
	call	_ZL5startPFvvE
	movl	$5, %edi
	movl	%eax, %r13d
	call	sleep@PLT
	movl	%r13d, %edi
	leaq	47(%rsp), %r13
	movl	%eax, %ebp
	call	_ZL5endedi
	subl	$4, %ebp
	xorl	%edx, %edx
	movl	$2, %edi
	cmpl	$1, %ebp
	movl	%eax, %ecx
	leaq	.LC16(%rip), %rsi
	setbe	%dl
	leaq	80(%rsp), %rbp
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%rbp, %rdi
	movb	$45, 47(%rsp)
	call	pipe@PLT
	movq	%rbx, %rdi
	call	_ZL5startPFvvE
	movl	80(%rsp), %edi
	movl	$1, %edx
	movq	%r13, %rsi
	movl	%eax, %r15d
	call	read@PLT
	movl	%r15d, %edi
	movq	%rax, 8(%rsp)
	call	_ZL5endedi
	movq	24(%rsp), %r10
	movl	%eax, %r15d
	movl	(%r10), %edi
	call	strerror@PLT
	movl	8(%rsp), %edx
	movl	%r15d, %r8d
	leaq	.LC17(%rip), %rsi
	movq	%rax, %rcx
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	$268435456, %edx
	movq	%r12, %rsi
	movl	$10, %edi
	call	_ZL2oniPFviEi
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, %r15d
	testl	%eax, %eax
	je	.L133
	movl	80(%rsp), %edi
	movq	%r13, %rsi
	movl	$1, %edx
	movl	$0, _ZL5count(%rip)
	call	read@PLT
	movl	%r15d, %edi
	leaq	_ZL4slowv(%rip), %r15
	movq	%rax, %r13
	call	_ZL5endedi
	movsbl	47(%rsp), %ecx
	movl	%r13d, %edx
	movl	_ZL5count(%rip), %r8d
	movl	%eax, %r9d
	leaq	.LC19(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%edx, %edx
	movq	%r12, %rsi
	movl	$10, %edi
	call	_ZL2oniPFviEi
	xorl	%eax, %eax
	leaq	88(%rsp), %rdi
	xorl	%edx, %edx
	movl	$18, %ecx
	movq	%rbp, %rsi
	rep stosq
	leaq	_ZL4telliP9siginfo_tPv(%rip), %rax
	movl	$17, %edi
	movl	$4, 216(%rsp)
	movq	%rax, 80(%rsp)
	call	sigaction@PLT
	movq	%r15, %rdi
	movl	$0, _ZL5count(%rip)
	call	_ZL5startPFvvE
	movl	%eax, %r13d
	call	pause@PLT
	movl	_ZL6status(%rip), %eax
	movl	_ZL4code(%rip), %esi
	xorl	%r9d, %r9d
	movl	_ZL12sender_known(%rip), %r8d
	movl	_ZL5count(%rip), %ecx
	movl	$2, %edi
	movl	_ZL4last(%rip), %edx
	cmpl	$1, %esi
	leaq	.LC20(%rip), %rsi
	sete	%r9b
	cmpl	$17, %edx
	sete	%dl
	subq	$8, %rsp
	.cfi_def_cfa_offset 312
	pushq	%rax
	.cfi_def_cfa_offset 320
	movzbl	%dl, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	popq	%rax
	.cfi_def_cfa_offset 312
	movl	%r13d, %edi
	popq	%rdx
	.cfi_def_cfa_offset 304
	call	_ZL5endedi
	leaq	.LC21(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%r15, %rdi
	call	_ZL5startPFvvE
	movl	$15, %esi
	movl	%eax, %edi
	movl	%eax, %r13d
	call	kill@PLT
	movl	_ZL5count(%rip), %eax
	cmpl	$1, %eax
	jg	.L104
	.p2align 4,,10
	.p2align 3
.L105:
	call	pause@PLT
	movl	_ZL5count(%rip), %eax
	cmpl	$1, %eax
	jle	.L105
.L104:
	movl	%r13d, %edi
	leaq	_ZL5outeri(%rip), %r13
	call	_ZL5endedi
	movl	_ZL6status(%rip), %ecx
	xorl	%edx, %edx
	leaq	.LC22(%rip), %rsi
	movl	%eax, %r8d
	movl	_ZL4code(%rip), %eax
	movl	$2, %edi
	cmpl	$2, %eax
	sete	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%esi, %esi
	movl	$17, %edi
	call	signal@PLT
	call	_ZL6maskedv
	call	_ZL6leavesv
	movq	%r13, %rsi
	xorl	%edx, %edx
	movl	$10, %edi
	call	_ZL2oniPFviEi
	movq	%r13, %rsi
	xorl	%edx, %edx
	movl	$12, %edi
	call	_ZL2oniPFviEi
	movq	%rbx, %rdi
	movl	$0, _ZL5count(%rip)
	call	_ZL5startPFvvE
	movl	%eax, %r13d
	movl	_ZL5count(%rip), %eax
	cmpl	$1, %eax
	jg	.L106
	.p2align 4,,10
	.p2align 3
.L107:
	call	pause@PLT
	movl	_ZL5count(%rip), %eax
	cmpl	$1, %eax
	jle	.L107
.L106:
	movl	$1, %edi
	leaq	_ZL4stayv(%rip), %r15
	call	_ZL3napi
	movl	%r13d, %edi
	call	_ZL5endedi
	movl	_ZL6status(%rip), %r8d
	xorl	%ecx, %ecx
	leaq	.LC23(%rip), %rsi
	movl	%eax, %r9d
	movl	_ZL4last(%rip), %eax
	movl	_ZL5count(%rip), %edx
	movl	$2, %edi
	cmpl	$12, %eax
	sete	%cl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%edx, %edx
	movq	%r12, %rsi
	movl	$12, %edi
	call	_ZL2oniPFviEi
	movq	%r15, %rdi
	movl	$0, _ZL5count(%rip)
	call	_ZL5startPFvvE
	movl	%eax, %r13d
	movl	_ZL5count(%rip), %eax
	testl	%eax, %eax
	jne	.L108
	.p2align 4,,10
	.p2align 3
.L109:
	call	pause@PLT
	movl	_ZL5count(%rip), %eax
	testl	%eax, %eax
	je	.L109
.L108:
	movl	$15, %esi
	movl	%r13d, %edi
	call	kill@PLT
	movl	%r13d, %edi
	call	_ZL5endedi
	leaq	.LC24(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%r15, %rdi
	movl	$0, _ZL5count(%rip)
	call	_ZL5startPFvvE
	movl	%eax, %r13d
	movl	_ZL5count(%rip), %eax
	testl	%eax, %eax
	jne	.L110
	.p2align 4,,10
	.p2align 3
.L111:
	call	pause@PLT
	movl	_ZL5count(%rip), %eax
	testl	%eax, %eax
	je	.L111
.L110:
	movl	$9, %esi
	movl	%r13d, %edi
	call	kill@PLT
	movl	%r13d, %edi
	leaq	_ZL5ready(%rip), %r13
	call	_ZL5endedi
	leaq	.LC25(%rip), %rsi
	movl	$2, %edi
	leal	-1000(%rax), %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%edx, %edx
	xorl	%esi, %esi
	movq	%r13, %rdi
	call	sem_init@PLT
	call	pthread_self@PLT
	movl	$268435456, %edx
	movl	$10, %edi
	leaq	_ZL4posti(%rip), %rsi
	movq	%rax, _ZL11main_thread(%rip)
	call	_ZL2oniPFviEi
	xorl	%ecx, %ecx
	leaq	_ZL6workerPv(%rip), %rdx
	xorl	%esi, %esi
	movl	$0, _ZL5count(%rip)
	movq	%r14, %rdi
	call	pthread_create@PLT
	.p2align 4,,10
	.p2align 3
.L112:
	movq	%r13, %rdi
	call	sem_wait@PLT
	testl	%eax, %eax
	jne	.L112
	movq	_ZL4took(%rip), %rax
	xorl	%edx, %edx
	movl	$2, %edi
	cmpq	%rax, _ZL11main_thread(%rip)
	sete	%dl
	leaq	.LC26(%rip), %rsi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	48(%rsp), %rdi
	movl	$10, %esi
	call	pthread_kill@PLT
	.p2align 4,,10
	.p2align 3
.L113:
	movq	%r13, %rdi
	call	sem_wait@PLT
	testl	%eax, %eax
	jne	.L113
	movq	_ZL4took(%rip), %rax
	xorl	%edx, %edx
	cmpq	%rax, 48(%rsp)
	leaq	.LC27(%rip), %rsi
	sete	%dl
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	48(%rsp), %rdi
	xorl	%esi, %esi
	call	pthread_join@PLT
	movq	%rbp, %rdi
	call	sigemptyset@PLT
	movl	$10, %esi
	movq	%rbp, %rdi
	call	sigaddset@PLT
	xorl	%edx, %edx
	xorl	%edi, %edi
	movq	%rbp, %rsi
	call	pthread_sigmask@PLT
	movq	%rbp, %rcx
	xorl	%esi, %esi
	movq	%r14, %rdi
	leaq	_ZL5guardPv(%rip), %rdx
	call	pthread_create@PLT
	movq	%rbx, %rdi
	call	_ZL5startPFvvE
	movq	16(%rsp), %rsi
	movq	48(%rsp), %rdi
	movl	%eax, %r13d
	call	pthread_join@PLT
	movl	%r13d, %edi
	call	_ZL5endedi
	movl	_ZL5count(%rip), %ecx
	xorl	%edx, %edx
	cmpq	$10, 64(%rsp)
	sete	%dl
	movl	%eax, %r8d
	movl	$2, %edi
	xorl	%eax, %eax
	leaq	.LC28(%rip), %rsi
	call	__printf_chk@PLT
	xorl	%edx, %edx
	movq	%rbp, %rsi
	movl	$1, %edi
	call	pthread_sigmask@PLT
	xorl	%edx, %edx
	movq	%r12, %rsi
	movl	$17, %edi
	call	_ZL2oniPFviEi
	leaq	.LC29(%rip), %rdi
	movl	$0, _ZL5count(%rip)
	call	system@PLT
	leaq	.LC30(%rip), %rsi
	movl	$2, %edi
	sarl	$8, %eax
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%esi, %esi
	movl	$17, %edi
	call	signal@PLT
	movl	$1, %esi
	movl	$10, %edi
	call	signal@PLT
	movq	%rbx, %rdi
	call	_ZL5startPFvvE
	movl	%eax, %edi
	call	_ZL5endedi
	leaq	.LC31(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%esi, %esi
	movl	$10, %edi
	call	signal@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	call	fork@PLT
	testl	%eax, %eax
	je	.L134
.L114:
	jmp	.L114
.L134:
	call	getppid@PLT
	movl	$10, %esi
	movl	%eax, %edi
	call	kill@PLT
	movq	232(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L132
	xorl	%edi, %edi
	call	_exit@PLT
.L117:
	movsd	.LC11(%rip), %xmm0
	xorl	%r13d, %r13d
	xorl	%ebp, %ebp
	movapd	%xmm0, %xmm1
	jmp	.L99
.L118:
	xorl	%ebp, %ebp
	jmp	.L99
.L133:
	movl	$20, %edi
	call	_ZL3napi
	call	getppid@PLT
	movl	$10, %esi
	movl	%eax, %edi
	call	kill@PLT
	movl	$20, %edi
	call	_ZL3napi
	movl	84(%rsp), %edi
	movl	$1, %edx
	leaq	.LC18(%rip), %rsi
	call	write@PLT
	movq	232(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L132
	movl	$3, %edi
	call	_exit@PLT
.L132:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE135:
	.size	main, .-main
	.local	_ZL4took
	.comm	_ZL4took,8,8
	.local	_ZL11main_thread
	.comm	_ZL11main_thread,8,8
	.local	_ZL5ready
	.comm	_ZL5ready,32,32
	.local	_ZL4back
	.comm	_ZL4back,200,32
	.local	_ZL6target
	.comm	_ZL6target,4,4
	.local	_ZL6status
	.comm	_ZL6status,4,4
	.local	_ZL4code
	.comm	_ZL4code,4,4
	.local	_ZL12sender_known
	.comm	_ZL12sender_known,4,4
	.local	_ZL5count
	.comm	_ZL5count,4,4
	.local	_ZL4last
	.comm	_ZL4last,4,4
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC5:
	.quad	5
	.quad	0
	.align 16
.LC7:
	.quad	0
	.quad	1000000
	.align 16
.LC10:
	.quad	0
	.quad	20000000
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC11:
	.long	0
	.long	1072693248
	.align 8
.LC12:
	.long	0
	.long	1074266112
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
