# exit: 0
	.file	"alarms.cpp"
	.text
	.p2align 4
	.type	_ZL2oni, @function
_ZL2oni:
.LFB70:
	.cfi_startproc
	endbr64
	ret
	.cfi_endproc
.LFE70:
	.size	_ZL2oni, .-_ZL2oni
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%s: %d %d "
.LC1:
	.string	"signal %d\n"
.LC2:
	.string	"exit %d\n"
	.text
	.p2align 4
	.type	_ZL4tellPKci, @function
_ZL4tellPKci:
.LFB71:
	.cfi_startproc
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movl	%esi, %ebp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$16, %rsp
	.cfi_def_cfa_offset 48
	movq	%fs:40, %rax
	movq	%rax, 8(%rsp)
	xorl	%eax, %eax
	movl	$-1, 4(%rsp)
	call	__errno_location@PLT
	xorl	%edx, %edx
	leaq	4(%rsp), %rsi
	movl	%ebp, %edi
	movl	$0, (%rax)
	movq	%rax, %rbx
	call	waitpid@PLT
	xorl	%ecx, %ecx
	movl	(%rbx), %r8d
	movq	%r12, %rdx
	cmpl	%eax, %ebp
	leaq	.LC0(%rip), %rsi
	movl	$2, %edi
	sete	%cl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	4(%rsp), %edx
	movl	%edx, %eax
	andl	$127, %eax
	addl	$1, %eax
	cmpb	$1, %al
	jle	.L4
	andl	$127, %edx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
.L5:
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	movq	8(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L8
	addq	$16, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L4:
	.cfi_restore_state
	movzbl	%dh, %edx
	leaq	.LC2(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	jmp	.L5
.L8:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE71:
	.size	_ZL4tellPKci, .-_ZL4tellPKci
	.section	.rodata.str1.1
.LC3:
	.string	"pause"
.LC4:
	.string	"handled"
.LC5:
	.string	"read"
.LC6:
	.string	"sigsuspend"
.LC7:
	.string	"grandchild"
.LC8:
	.string	"20"
.LC9:
	.string	"sleep"
.LC10:
	.string	"/bin/sleep"
.LC11:
	.string	"exec sleep"
.LC12:
	.string	"cat"
.LC13:
	.string	"/bin/cat"
.LC14:
	.string	"exec cat"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC15:
	.string	"trap 'echo trapped; exit 3' ALRM; sleep 0.1; echo late"
	.section	.rodata.str1.1
.LC16:
	.string	"-c"
.LC17:
	.string	"sh"
.LC18:
	.string	"/bin/sh"
.LC19:
	.string	"exec sh"
.LC20:
	.string	"sleep 0.05; echo ignored"
.LC21:
	.string	"ignored"
.LC22:
	.string	"while :; do :; done"
.LC23:
	.string	"exec loop"
.LC24:
	.string	"not inherited"
.LC25:
	.string	"left %d\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB72:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	subq	$160, %rsp
	.cfi_def_cfa_offset 176
	movq	%fs:40, %rax
	movq	%rax, 152(%rsp)
	xorl	%eax, %eax
	leaq	8(%rsp), %rdi
	call	pipe@PLT
	call	fork@PLT
	testl	%eax, %eax
	je	.L35
	movl	%eax, %esi
	leaq	.LC3(%rip), %rdi
	call	_ZL4tellPKci
	call	fork@PLT
	movl	%eax, %esi
	testl	%eax, %eax
	je	.L36
	leaq	.LC4(%rip), %rdi
	call	_ZL4tellPKci
	call	fork@PLT
	movl	%eax, %esi
	testl	%eax, %eax
	je	.L37
	leaq	.LC5(%rip), %rdi
	call	_ZL4tellPKci
	call	fork@PLT
	movl	%eax, %esi
	testl	%eax, %eax
	je	.L38
	leaq	.LC6(%rip), %rdi
	call	_ZL4tellPKci
	call	fork@PLT
	testl	%eax, %eax
	je	.L39
	movl	%eax, %esi
	leaq	.LC7(%rip), %rdi
	call	_ZL4tellPKci
	call	fork@PLT
	movl	%eax, %ebx
	testl	%eax, %eax
	je	.L40
.L21:
	movl	%ebx, %esi
	leaq	.LC11(%rip), %rdi
	call	_ZL4tellPKci
	call	fork@PLT
	movl	%eax, %ebx
	testl	%eax, %eax
	je	.L41
.L22:
	movl	%ebx, %esi
	leaq	.LC14(%rip), %rdi
	call	_ZL4tellPKci
	call	fork@PLT
	movl	%eax, %ebx
	testl	%eax, %eax
	je	.L42
.L23:
	movl	%ebx, %esi
	leaq	.LC19(%rip), %rdi
	call	_ZL4tellPKci
	call	fork@PLT
	movl	%eax, %ebx
	testl	%eax, %eax
	je	.L43
.L24:
	movl	%ebx, %esi
	leaq	.LC21(%rip), %rdi
	call	_ZL4tellPKci
	call	fork@PLT
	movl	%eax, %ebx
	testl	%eax, %eax
	je	.L44
.L25:
	movl	%ebx, %esi
	leaq	.LC23(%rip), %rdi
	call	_ZL4tellPKci
	movl	$100, %edi
	call	alarm@PLT
	call	fork@PLT
	movl	%eax, %esi
	testl	%eax, %eax
	je	.L45
	leaq	.LC24(%rip), %rdi
	call	_ZL4tellPKci
	xorl	%edi, %edi
	call	alarm@PLT
	leaq	.LC25(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	152(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L34
	addq	$160, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
.L39:
	.cfi_restore_state
	call	fork@PLT
	testl	%eax, %eax
	je	.L35
	leaq	4(%rsp), %rdi
	call	wait@PLT
	movq	152(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L34
	movl	4(%rsp), %edi
	andl	$127, %edi
	call	_exit@PLT
.L36:
	leaq	_ZL2oni(%rip), %rsi
	movl	$14, %edi
	call	signal@PLT
.L35:
	xorl	%esi, %esi
	movl	$20000, %edi
	call	ualarm@PLT
	call	pause@PLT
	movq	152(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L34
.L15:
	movl	$7, %edi
	call	_exit@PLT
.L40:
	xorl	%esi, %esi
	movl	$20000, %edi
	call	ualarm@PLT
	xorl	%ecx, %ecx
	leaq	.LC8(%rip), %rdx
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rsi
	leaq	.LC10(%rip), %rdi
	call	execl@PLT
	jmp	.L21
.L44:
	xorl	%esi, %esi
	movl	$20000, %edi
	call	ualarm@PLT
	xorl	%r8d, %r8d
	xorl	%eax, %eax
	leaq	.LC22(%rip), %rcx
	leaq	.LC16(%rip), %rdx
	leaq	.LC17(%rip), %rsi
	leaq	.LC18(%rip), %rdi
	call	execl@PLT
	jmp	.L25
.L43:
	movl	$1, %esi
	movl	$14, %edi
	call	signal@PLT
	xorl	%esi, %esi
	movl	$20000, %edi
	call	ualarm@PLT
	xorl	%r8d, %r8d
	xorl	%eax, %eax
	leaq	.LC20(%rip), %rcx
	leaq	.LC16(%rip), %rdx
	leaq	.LC17(%rip), %rsi
	leaq	.LC18(%rip), %rdi
	call	execl@PLT
	jmp	.L24
.L42:
	xorl	%esi, %esi
	movl	$20000, %edi
	call	ualarm@PLT
	xorl	%r8d, %r8d
	xorl	%eax, %eax
	leaq	.LC15(%rip), %rcx
	leaq	.LC16(%rip), %rdx
	leaq	.LC17(%rip), %rsi
	leaq	.LC18(%rip), %rdi
	call	execl@PLT
	jmp	.L23
.L41:
	movl	8(%rsp), %edi
	xorl	%esi, %esi
	call	dup2@PLT
	xorl	%esi, %esi
	movl	$20000, %edi
	call	ualarm@PLT
	xorl	%edx, %edx
	leaq	.LC12(%rip), %rsi
	xorl	%eax, %eax
	leaq	.LC13(%rip), %rdi
	call	execl@PLT
	jmp	.L22
.L37:
	movl	$20000, %edi
	call	ualarm@PLT
	movl	8(%rsp), %edi
	leaq	4(%rsp), %rsi
	movl	$1, %edx
	call	read@PLT
	movq	152(%rsp), %rax
	subq	%fs:40, %rax
	je	.L15
.L34:
	call	__stack_chk_fail@PLT
.L38:
	leaq	16(%rsp), %rbx
	movq	%rbx, %rdi
	call	sigemptyset@PLT
	leaq	_ZL2oni(%rip), %rsi
	movl	$14, %edi
	call	signal@PLT
	xorl	%esi, %esi
	movl	$20000, %edi
	call	ualarm@PLT
	movq	%rbx, %rdi
	call	sigsuspend@PLT
	call	__errno_location@PLT
	movq	152(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L34
	xorl	%edi, %edi
	cmpl	$4, (%rax)
	sete	%dil
	call	_exit@PLT
.L45:
	xorl	%edi, %edi
	call	alarm@PLT
	movl	%eax, %edi
	movq	152(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L34
	call	_exit@PLT
	.cfi_endproc
.LFE72:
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
