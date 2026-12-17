# exit: 0
	.file	"forks_in_handlers.cpp"
	.text
	.p2align 4
	.type	_ZL5endedi, @function
_ZL5endedi:
.LFB111:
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
	jmp	.L2
	.p2align 4,,10
	.p2align 3
.L4:
	call	__errno_location@PLT
	movl	(%rax), %eax
	cmpl	$4, %eax
	jne	.L11
.L2:
	xorl	%edx, %edx
	movq	%rbp, %rsi
	movl	%ebx, %edi
	call	waitpid@PLT
	testl	%eax, %eax
	js	.L4
	movl	4(%rsp), %edx
	movl	%edx, %ecx
	movzbl	%dh, %edx
	andl	$127, %ecx
	leal	1000(%rcx), %eax
	cmove	%edx, %eax
.L1:
	movq	8(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L12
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
.L11:
	.cfi_restore_state
	negl	%eax
	jmp	.L1
.L12:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE111:
	.size	_ZL5endedi, .-_ZL5endedi
	.p2align 4
	.type	_ZL6splitsi, @function
_ZL6splitsi:
.LFB112:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	call	__errno_location@PLT
	movq	stdout(%rip), %rdi
	movl	(%rax), %ebp
	movq	%rax, %rbx
	movl	_ZL5count(%rip), %eax
	addl	$1, %eax
	movl	%eax, _ZL5count(%rip)
	call	fflush@PLT
	call	fork@PLT
	testl	%eax, %eax
	jne	.L14
	movl	_ZL4copy(%rip), %eax
	movl	%ebp, (%rbx)
	addl	$1, %eax
	movl	%eax, _ZL4copy(%rip)
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L14:
	.cfi_restore_state
	movl	%eax, %edi
	call	_ZL5endedi
	movl	%ebp, (%rbx)
	movl	%eax, _ZL6status(%rip)
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE112:
	.size	_ZL6splitsi, .-_ZL6splitsi
	.p2align 4
	.type	_ZL2oniPFviEi, @function
_ZL2oniPFviEi:
.LFB109:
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
.LFE109:
	.size	_ZL2oniPFviEi, .-_ZL2oniPFviEi
	.p2align 4
	.type	_ZL3napi, @function
_ZL3napi:
.LFB110:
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
.L23:
	movq	%rbx, %rsi
	movq	%rbx, %rdi
	call	nanosleep@PLT
	testl	%eax, %eax
	jne	.L30
.L21:
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L31
	addq	$32, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L30:
	.cfi_restore_state
	call	__errno_location@PLT
	cmpl	$4, (%rax)
	jne	.L21
	jmp	.L23
.L31:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE110:
	.size	_ZL3napi, .-_ZL3napi
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	", in the child"
.LC1:
	.string	", child %d, end %d\n"
	.text
	.p2align 4
	.type	_ZL4donev, @function
_ZL4donev:
.LFB114:
	.cfi_startproc
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movl	_ZL4copy(%rip), %eax
	testl	%eax, %eax
	jne	.L35
	movl	_ZL5poker(%rip), %edi
	call	_ZL5endedi
	movl	_ZL6status(%rip), %edx
	movl	$2, %edi
	leaq	.LC1(%rip), %rsi
	movl	%eax, %ecx
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	xorl	%eax, %eax
	jmp	__printf_chk@PLT
.L35:
	.cfi_restore_state
	leaq	.LC0(%rip), %rdi
	call	puts@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	movl	_ZL4copy(%rip), %edi
	addl	$30, %edi
	call	_exit@PLT
	.cfi_endproc
.LFE114:
	.size	_ZL4donev, .-_ZL4donev
	.p2align 4
	.type	_ZL5inneri, @function
_ZL5inneri:
.LFB120:
	.cfi_startproc
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	call	_ZL6splitsi
	movl	_ZL4copy(%rip), %eax
	testl	%eax, %eax
	jne	.L39
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L39:
	.cfi_restore_state
	movl	$6, %esi
	leaq	_ZL7between(%rip), %rdi
	call	__longjmp_chk@PLT
	.cfi_endproc
.LFE120:
	.size	_ZL5inneri, .-_ZL5inneri
	.p2align 4
	.type	_ZL5leapsi, @function
_ZL5leapsi:
.LFB119:
	.cfi_startproc
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	call	_ZL6splitsi
	movl	_ZL4copy(%rip), %eax
	testl	%eax, %eax
	jne	.L43
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L43:
	.cfi_restore_state
	movl	$5, %esi
	leaq	_ZL7outside(%rip), %rdi
	call	__longjmp_chk@PLT
	.cfi_endproc
.LFE119:
	.size	_ZL5leapsi, .-_ZL5leapsi
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC3:
	.string	"middle %d %d, waited %d, depth %d\n"
	.text
	.p2align 4
	.type	_ZL6withini, @function
_ZL6withini:
.LFB117:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$32, %rsp
	.cfi_def_cfa_offset 64
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movl	_ZL5depth(%rip), %ebp
	movl	_ZL5depth(%rip), %eax
	addl	$1, %eax
	movl	%eax, _ZL5depth(%rip)
	cmpl	$10, %edi
	je	.L67
	movl	$1, _ZL7deepest(%rip)
	call	_ZL6splitsi
.L53:
	movl	_ZL5depth(%rip), %eax
	subl	$1, %eax
	movl	%eax, _ZL5depth(%rip)
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L66
	addq	$32, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L67:
	.cfi_restore_state
	call	fork@PLT
	movl	%eax, %r12d
	testl	%eax, %eax
	je	.L46
	movl	_ZL7deepest(%rip), %eax
	testl	%eax, %eax
	jne	.L48
	movq	%rsp, %rbx
	.p2align 4,,10
	.p2align 3
.L47:
	movdqa	.LC2(%rip), %xmm0
	movaps	%xmm0, (%rsp)
.L51:
	movq	%rbx, %rsi
	movq	%rbx, %rdi
	call	nanosleep@PLT
	testl	%eax, %eax
	je	.L50
	call	__errno_location@PLT
	cmpl	$4, (%rax)
	je	.L51
.L50:
	movl	_ZL7deepest(%rip), %eax
	testl	%eax, %eax
	je	.L47
.L48:
	movl	%r12d, %edi
	call	_ZL5endedi
	movl	_ZL5depth(%rip), %r9d
	movl	_ZL4copy(%rip), %edx
	testl	%edx, %edx
	je	.L52
	cmpl	$-10, %eax
	sete	%al
	movzbl	%al, %eax
	.p2align 4,,10
	.p2align 3
.L52:
	movl	%eax, %r8d
	movl	%ebp, %ecx
	movl	$1, %edx
	movl	$2, %edi
	leaq	.LC3(%rip), %rsi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	jmp	.L53
.L46:
	call	getppid@PLT
	movl	$12, %esi
	movl	%eax, %edi
	call	kill@PLT
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L66
	xorl	%edi, %edi
	call	_exit@PLT
.L66:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE117:
	.size	_ZL6withini, .-_ZL6withini
	.p2align 4
	.type	_ZL4pokeiii.constprop.0, @function
_ZL4pokeiii.constprop.0:
.LFB132:
	.cfi_startproc
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movl	%edi, %r12d
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movl	%esi, %ebp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$32, %rsp
	.cfi_def_cfa_offset 64
	movq	stdout(%rip), %rdi
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movl	$0, _ZL5count(%rip)
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, _ZL5poker(%rip)
	testl	%eax, %eax
	je	.L80
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L79
	addq	$32, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L80:
	.cfi_restore_state
	movdqa	.LC4(%rip), %xmm0
	movq	%rsp, %rbx
	movaps	%xmm0, (%rsp)
.L71:
	movq	%rbx, %rsi
	movq	%rbx, %rdi
	call	nanosleep@PLT
	testl	%eax, %eax
	je	.L70
	call	__errno_location@PLT
	cmpl	$4, (%rax)
	je	.L71
.L70:
	call	getppid@PLT
	movl	%r12d, %esi
	movl	%eax, %edi
	call	kill@PLT
	movl	%ebp, %edi
	call	_ZL3napi
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L79
	xorl	%edi, %edi
	call	_exit@PLT
.L79:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE132:
	.size	_ZL4pokeiii.constprop.0, .-_ZL4pokeiii.constprop.0
	.section	.rodata.str1.1
.LC5:
	.string	"leaped %d, masked %d"
.LC6:
	.string	"out again"
	.text
	.p2align 4
	.type	_ZL6leavesv, @function
_ZL6leavesv:
.LFB122:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	xorl	%edx, %edx
	leaq	_ZL5leapsi(%rip), %rsi
	movl	$10, %edi
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$152, %rsp
	.cfi_def_cfa_offset 176
	movq	%fs:40, %rax
	movq	%rax, 136(%rsp)
	xorl	%eax, %eax
	call	_ZL2oniPFviEi
	movl	$1, %esi
	leaq	_ZL7outside(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	movl	%eax, %ebx
	testl	%eax, %eax
	je	.L88
.L83:
	movq	%rsp, %rbp
	xorl	%esi, %esi
	xorl	%edi, %edi
	movq	%rbp, %rdx
	call	sigprocmask@PLT
	movl	$10, %esi
	movq	%rbp, %rdi
	call	sigismember@PLT
	movl	%ebx, %edx
	movl	$2, %edi
	leaq	.LC5(%rip), %rsi
	movl	%eax, %ecx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	call	_ZL4donev
	xorl	%edx, %edx
	movl	$10, %edi
	leaq	_ZL5outeri(%rip), %rsi
	call	_ZL2oniPFviEi
	xorl	%edx, %edx
	movl	$12, %edi
	leaq	_ZL5inneri(%rip), %rsi
	call	_ZL2oniPFviEi
	xorl	%esi, %esi
	movl	$10, %edi
	call	_ZL4pokeiii.constprop.0
	movl	_ZL5poker(%rip), %ebx
	call	pause@PLT
	leaq	.LC6(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	movl	%ebx, _ZL5poker(%rip)
	call	__printf_chk@PLT
	call	_ZL4donev
	movq	136(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L89
	addq	$152, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L88:
	.cfi_restore_state
	xorl	%esi, %esi
	movl	$10, %edi
	call	_ZL4pokeiii.constprop.0
	.p2align 4,,10
	.p2align 3
.L84:
	movl	_ZL5count(%rip), %edx
	testl	%edx, %edx
	je	.L84
	jmp	.L83
.L89:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE122:
	.size	_ZL6leavesv, .-_ZL6leavesv
	.section	.rodata.str1.1
.LC7:
	.string	"between %d %d\n"
	.text
	.p2align 4
	.type	_ZL5outeri, @function
_ZL5outeri:
.LFB121:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movl	$1, %esi
	leaq	_ZL7between(%rip), %rdi
	subq	$16, %rsp
	.cfi_def_cfa_offset 32
	movl	$77, 12(%rsp)
	call	__sigsetjmp@PLT
	endbr64
	movl	%eax, %ebx
	testl	%eax, %eax
	je	.L99
.L96:
	movl	12(%rsp), %ecx
	movl	%ebx, %edx
	leaq	.LC7(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	addq	$16, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L99:
	.cfi_restore_state
	xorl	%esi, %esi
	movl	$12, %edi
	call	_ZL4pokeiii.constprop.0
	jmp	.L94
	.p2align 4,,10
	.p2align 3
.L95:
	call	pause@PLT
.L94:
	movl	_ZL5count(%rip), %edx
	testl	%edx, %edx
	je	.L95
	movl	_ZL5poker(%rip), %edi
	call	_ZL5endedi
	jmp	.L96
	.cfi_endproc
.LFE121:
	.size	_ZL5outeri, .-_ZL5outeri
	.section	.rodata.str1.1
.LC8:
	.string	"thread %d %d"
	.text
	.p2align 4
	.type	_ZL5worksPv, @function
_ZL5worksPv:
.LFB124:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	xorl	%esi, %esi
	movq	%rdi, %rbx
	movl	$12, %edi
	movl	$8, %fs:_ZL3own@tpoff
	call	_ZL4pokeiii.constprop.0
	movl	_ZL5count(%rip), %eax
	testl	%eax, %eax
	jne	.L103
	xorl	%eax, %eax
	xorl	%edx, %edx
	.p2align 4,,10
	.p2align 3
.L102:
	movl	_ZL5count(%rip), %ecx
	movq	%rax, %rsi
	addq	$1, %rax
	addq	%rax, %rdx
	testl	%ecx, %ecx
	je	.L102
	addq	$2, %rsi
	xorl	%ecx, %ecx
	imulq	%rax, %rsi
	shrq	%rsi
	cmpq	%rdx, %rsi
	sete	%cl
.L101:
	movl	%fs:_ZL3own@tpoff, %edx
	leaq	.LC8(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	call	_ZL4donev
	movq	%rbx, %rax
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L103:
	.cfi_restore_state
	movl	$1, %ecx
	jmp	.L101
	.cfi_endproc
.LFE124:
	.size	_ZL5worksPv, .-_ZL5worksPv
	.section	.rodata.str1.1
.LC14:
	.string	"spin %d %d %d"
.LC15:
	.string	"pause %d %s"
.LC17:
	.string	"sleep %d %s, left %d"
.LC18:
	.string	"read %d %s"
.LC19:
	.string	"write %d"
.LC20:
	.string	"xy"
	.section	.rodata.str1.8
	.align 8
.LC21:
	.string	"restarted read %d %c, count %d"
	.section	.rodata.str1.1
.LC22:
	.string	"restarted wait %d %s"
.LC23:
	.string	"restarted wait %d, child %d\n"
.LC24:
	.string	"nested %d"
.LC25:
	.string	"again %d %s, copies %d"
.LC26:
	.string	", grandchild %d, end %d\n"
.LC27:
	.string	"first"
.LC28:
	.string	"joined %d\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB126:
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
	leaq	_ZL6splitsi(%rip), %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movq	%r12, %rsi
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$232, %rsp
	.cfi_def_cfa_offset 288
	movq	%fs:40, %rax
	movq	%rax, 216(%rsp)
	xorl	%eax, %eax
	call	_ZL2oniPFviEi
	xorl	%esi, %esi
	movl	$10, %edi
	call	_ZL4pokeiii.constprop.0
	movl	_ZL5count(%rip), %eax
	fld1
	testl	%eax, %eax
	jne	.L125
	movsd	.LC10(%rip), %xmm2
	flds	.LC12(%rip)
	xorl	%edi, %edi
	movl	$1, %eax
	movsd	.LC11(%rip), %xmm3
	movapd	%xmm2, %xmm0
	.p2align 4,,10
	.p2align 3
.L110:
	divsd	%xmm3, %xmm0
	movq	%rdi, %rdx
	addq	$1, %rax
	fdivr	%st, %st(1)
	salq	$5, %rdx
	movq	%rax, 8(%rsp)
	subq	%rdi, %rdx
	leaq	(%rax,%rdx), %rdi
	fildq	8(%rsp)
	addsd	%xmm2, %xmm0
	testq	%rax, %rax
	jns	.L109
	fadds	.LC13(%rip)
.L109:
	movl	_ZL5count(%rip), %edx
	faddp	%st, %st(2)
	testl	%edx, %edx
	je	.L110
	fld1
	movapd	%xmm2, %xmm1
	cmpq	$1, %rax
	jbe	.L126
	movl	$2, %edx
	xorl	%esi, %esi
	.p2align 4,,10
	.p2align 3
.L112:
	divsd	%xmm3, %xmm1
	movq	%rsi, %rcx
	movq	%rdx, 8(%rsp)
	fdiv	%st(1), %st
	salq	$5, %rcx
	subq	%rsi, %rcx
	leaq	(%rcx,%rdx), %rsi
	fildq	8(%rsp)
	addsd	%xmm2, %xmm1
	testq	%rdx, %rdx
	jns	.L111
	fadds	.LC13(%rip)
.L111:
	addq	$1, %rdx
	faddp	%st, %st(1)
	cmpq	%rdx, %rax
	jnb	.L112
	fstp	%st(1)
.L108:
	xorl	%r8d, %r8d
	fucomip	%st(1), %st
	fstp	%st(0)
	leaq	43(%rsp), %r15
	movl	$0, %eax
	setnp	%r8b
	cmovne	%eax, %r8d
	xorl	%ecx, %ecx
	ucomisd	%xmm1, %xmm0
	setnp	%cl
	cmovne	%eax, %ecx
	xorl	%edx, %edx
	cmpq	%rsi, %rdi
	movl	$2, %edi
	sete	%dl
	leaq	.LC14(%rip), %rsi
	xorl	%r13d, %r13d
	call	__printf_chk@PLT
	call	_ZL4donev
	xorl	%esi, %esi
	movl	$10, %edi
	call	_ZL4pokeiii.constprop.0
	call	pause@PLT
	movl	%eax, %ebx
	call	__errno_location@PLT
	movl	(%rax), %edi
	movq	%rax, %rbp
	call	strerror@PLT
	movl	%ebx, %edx
	movl	$2, %edi
	leaq	.LC15(%rip), %rsi
	movq	%rax, %rcx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	call	_ZL4donev
	xorl	%esi, %esi
	movl	$10, %edi
	call	_ZL4pokeiii.constprop.0
	leaq	48(%rsp), %rax
	leaq	64(%rsp), %rsi
	movdqa	.LC16(%rip), %xmm0
	movq	%rax, %rdi
	movq	%rsi, 24(%rsp)
	movaps	%xmm0, 48(%rsp)
	pxor	%xmm0, %xmm0
	movaps	%xmm0, 64(%rsp)
	movq	%rax, 16(%rsp)
	call	nanosleep@PLT
	movl	0(%rbp), %edi
	cmpq	$4, 64(%rsp)
	sete	%r13b
	movl	%eax, %ebx
	call	strerror@PLT
	movl	%r13d, %r8d
	movl	%ebx, %edx
	movl	$2, %edi
	movq	%rax, %rcx
	leaq	.LC17(%rip), %rsi
	leaq	80(%rsp), %r13
	xorl	%eax, %eax
	call	__printf_chk@PLT
	call	_ZL4donev
	movq	%r13, %rdi
	movb	$45, 43(%rsp)
	call	pipe@PLT
	xorl	%esi, %esi
	movl	$10, %edi
	call	_ZL4pokeiii.constprop.0
	movl	80(%rsp), %edi
	movl	$1, %edx
	movq	%r15, %rsi
	call	read@PLT
	movl	0(%rbp), %edi
	movq	%rax, %rbx
	call	strerror@PLT
	movl	%ebx, %edx
	movl	$2, %edi
	leaq	.LC18(%rip), %rsi
	movq	%rax, %rcx
	xorl	%eax, %eax
	leaq	_ZZL5waitsvE4many(%rip), %rbx
	call	__printf_chk@PLT
	call	_ZL4donev
	xorl	%esi, %esi
	movl	$10, %edi
	call	_ZL4pokeiii.constprop.0
	movl	84(%rsp), %edi
	movl	$100000, %edx
	movq	%rbx, %rsi
	call	write@PLT
	leaq	.LC19(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	movq	%rax, 8(%rsp)
	movl	%eax, %r14d
	xorl	%eax, %eax
	call	__printf_chk@PLT
	call	_ZL4donev
	movq	8(%rsp), %r8
	testl	%r8d, %r8d
	jle	.L113
	.p2align 4,,10
	.p2align 3
.L114:
	movl	80(%rsp), %edi
	movl	$100000, %edx
	movq	%rbx, %rsi
	call	read@PLT
	subl	%eax, %r14d
	testl	%r14d, %r14d
	jg	.L114
.L113:
	movl	$268435456, %edx
	movq	%r12, %rsi
	movl	$10, %edi
	call	_ZL2oniPFviEi
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	movl	$0, _ZL5count(%rip)
	call	fork@PLT
	movl	%eax, _ZL5poker(%rip)
	testl	%eax, %eax
	jne	.L115
	movl	$20, %edi
	call	_ZL3napi
	call	getppid@PLT
	movl	$10, %esi
	movl	%eax, %edi
	call	kill@PLT
	movl	$60, %edi
	call	_ZL3napi
	movl	84(%rsp), %edi
	movl	$2, %edx
	leaq	.LC20(%rip), %rsi
	call	write@PLT
	movq	216(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L141
	xorl	%edi, %edi
	call	_exit@PLT
.L115:
	movl	80(%rsp), %edi
	movl	$1, %edx
	movq	%r15, %rsi
	call	read@PLT
	movsbl	43(%rsp), %ecx
	movl	$2, %edi
	movl	_ZL5count(%rip), %r8d
	movl	%eax, %edx
	leaq	.LC21(%rip), %rsi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	call	_ZL4donev
	movl	$60, %esi
	movl	$10, %edi
	call	_ZL4pokeiii.constprop.0
	movl	_ZL5poker(%rip), %edi
	leaq	44(%rsp), %rsi
	xorl	%edx, %edx
	call	waitpid@PLT
	movl	%eax, %ebx
	movl	_ZL4copy(%rip), %eax
	testl	%eax, %eax
	jne	.L142
.L117:
	movl	_ZL6status(%rip), %ecx
	xorl	%edx, %edx
	cmpl	%ebx, _ZL5poker(%rip)
	leaq	.LC23(%rip), %rsi
	sete	%dl
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%edx, %edx
	movq	%r12, %rsi
	movl	$10, %edi
	call	_ZL2oniPFviEi
	leaq	_ZL6withini(%rip), %rbx
	xorl	%edx, %edx
	movl	$10, %edi
	movq	%rbx, %rsi
	call	_ZL2oniPFviEi
	movq	%rbx, %rsi
	xorl	%edx, %edx
	movl	$12, %edi
	call	_ZL2oniPFviEi
	xorl	%eax, %eax
	xorl	%esi, %esi
	movl	$10, %edi
	movl	%eax, _ZL7deepest(%rip)
	call	_ZL4pokeiii.constprop.0
	jmp	.L118
	.p2align 4,,10
	.p2align 3
.L119:
	call	pause@PLT
.L118:
	movl	_ZL7deepest(%rip), %eax
	testl	%eax, %eax
	je	.L119
	movl	_ZL5depth(%rip), %eax
	testl	%eax, %eax
	jne	.L119
	movl	_ZL5depth(%rip), %edx
	leaq	.LC24(%rip), %rsi
	movl	$2, %edi
	call	__printf_chk@PLT
	call	_ZL4donev
	call	_ZL6leavesv
	movq	%r12, %rsi
	movl	$10, %edi
	xorl	%edx, %edx
	call	_ZL2oniPFviEi
	xorl	%esi, %esi
	movl	$10, %edi
	call	_ZL4pokeiii.constprop.0
	.p2align 4,,10
	.p2align 3
.L120:
	movl	_ZL5count(%rip), %eax
	testl	%eax, %eax
	je	.L120
	movl	_ZL4copy(%rip), %eax
	testl	%eax, %eax
	jne	.L143
	leaq	.LC27(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	call	_ZL4donev
	xorl	%edx, %edx
	movq	%r12, %rsi
	movl	$12, %edi
	call	_ZL2oniPFviEi
	movq	%r13, %rdi
	call	sigemptyset@PLT
	movl	$12, %esi
	movq	%r13, %rdi
	call	sigaddset@PLT
	movq	16(%rsp), %rdi
	xorl	%ecx, %ecx
	xorl	%esi, %esi
	leaq	_ZL5worksPv(%rip), %rdx
	call	pthread_create@PLT
	xorl	%edx, %edx
	xorl	%edi, %edi
	movq	%r13, %rsi
	call	pthread_sigmask@PLT
	movq	24(%rsp), %rsi
	movq	48(%rsp), %rdi
	call	pthread_join@PLT
	xorl	%edx, %edx
	cmpq	$0, 64(%rsp)
	leaq	.LC28(%rip), %rsi
	sete	%dl
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	216(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L141
	addq	$232, %rsp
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
.L142:
	.cfi_restore_state
	movl	0(%rbp), %edi
	call	strerror@PLT
	movl	%ebx, %edx
	movl	$2, %edi
	leaq	.LC22(%rip), %rsi
	movq	%rax, %rcx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	call	_ZL4donev
	jmp	.L117
.L125:
	movsd	.LC10(%rip), %xmm0
	xorl	%edi, %edi
	fld	%st(0)
	xorl	%esi, %esi
	movapd	%xmm0, %xmm1
	jmp	.L108
.L126:
	fstp	%st(1)
	xorl	%esi, %esi
	jmp	.L108
.L141:
	call	__stack_chk_fail@PLT
.L143:
	xorl	%esi, %esi
	movl	$10, %edi
	call	_ZL4pokeiii.constprop.0
	call	pause@PLT
	movl	0(%rbp), %edi
	movl	_ZL4copy(%rip), %r12d
	movl	%eax, %ebx
	call	strerror@PLT
	movl	%r12d, %r8d
	movl	%ebx, %edx
	movl	$2, %edi
	movq	%rax, %rcx
	leaq	.LC25(%rip), %rsi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	_ZL4copy(%rip), %eax
	cmpl	$2, %eax
	je	.L144
.L122:
	movl	_ZL5poker(%rip), %edi
	call	_ZL5endedi
	movl	_ZL6status(%rip), %edx
	movl	$2, %edi
	leaq	.LC26(%rip), %rsi
	movl	%eax, %ecx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	movq	216(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L141
	movl	$9, %edi
	call	_exit@PLT
.L144:
	call	_ZL4donev
	jmp	.L122
	.cfi_endproc
.LFE126:
	.size	main, .-main
	.section	.tbss,"awT",@nobits
	.align 4
	.type	_ZL3own, @object
	.size	_ZL3own, 4
_ZL3own:
	.zero	4
	.local	_ZL7between
	.comm	_ZL7between,200,32
	.local	_ZL7outside
	.comm	_ZL7outside,200,32
	.local	_ZL7deepest
	.comm	_ZL7deepest,4,4
	.local	_ZL5depth
	.comm	_ZL5depth,4,4
	.local	_ZZL5waitsvE4many
	.comm	_ZZL5waitsvE4many,100000,32
	.local	_ZL5poker
	.comm	_ZL5poker,4,4
	.local	_ZL6status
	.comm	_ZL6status,4,4
	.local	_ZL4copy
	.comm	_ZL4copy,4,4
	.local	_ZL5count
	.comm	_ZL5count,4,4
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC2:
	.quad	0
	.quad	5000000
	.align 16
.LC4:
	.quad	0
	.quad	20000000
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC10:
	.long	0
	.long	1072693248
	.align 8
.LC11:
	.long	0
	.long	1074266112
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC12:
	.long	1088421888
	.align 4
.LC13:
	.long	1602224128
	.section	.rodata.cst16
	.align 16
.LC16:
	.quad	5
	.quad	0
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
