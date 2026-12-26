# exit: 7
	.file	"faults.cpp"
	.text
	.section	.text.unlikely,"ax",@progbits
	.type	_ZZ4mainENUliE0_4_FUNEi, @function
_ZZ4mainENUliE0_4_FUNEi:
.LFB112:
	.cfi_startproc
	endbr64
	pushq	%rax
	.cfi_def_cfa_offset 16
	popq	%rax
	.cfi_def_cfa_offset 8
	pushq	%rax
	.cfi_def_cfa_offset 16
	call	abort@PLT
	.cfi_endproc
.LFE112:
	.size	_ZZ4mainENUliE0_4_FUNEi, .-_ZZ4mainENUliE0_4_FUNEi
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"bye"
	.text
	.p2align 4
	.type	_ZL4lasti, @function
_ZL4lasti:
.LFB101:
	.cfi_startproc
	endbr64
	pushq	%rax
	.cfi_def_cfa_offset 16
	popq	%rax
	.cfi_def_cfa_offset 8
	leaq	.LC0(%rip), %rdi
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	call	puts@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	movl	$7, %edi
	call	_Exit@PLT
	.cfi_endproc
.LFE101:
	.size	_ZL4lasti, .-_ZL4lasti
	.section	.rodata.str1.1
.LC1:
	.string	"other"
.LC2:
	.string	"-"
.LC3:
	.string	"16"
.LC4:
	.string	"signal %d code %d %s\n"
	.text
	.p2align 4
	.type	_ZL4telliP9siginfo_tPv, @function
_ZL4telliP9siginfo_tPv:
.LFB99:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	leaq	.LC2(%rip), %r8
	movl	%edi, %ebx
	cmpl	$11, %edi
	jne	.L7
	cmpq	$16, 16(%rsi)
	leaq	.LC1(%rip), %r8
	leaq	.LC3(%rip), %rax
	cmove	%rax, %r8
.L7:
	movl	8(%rsi), %ecx
	movl	$2, %edi
	movl	%ebx, %edx
	xorl	%eax, %eax
	leaq	.LC4(%rip), %rsi
	call	__printf_chk@PLT
	movl	_ZL5count(%rip), %eax
	movl	%ebx, %esi
	leaq	_ZL4back(%rip), %rdi
	addl	$1, %eax
	movl	%eax, _ZL5count(%rip)
	call	__longjmp_chk@PLT
	.cfi_endproc
.LFE99:
	.size	_ZL4telliP9siginfo_tPv, .-_ZL4telliP9siginfo_tPv
	.section	.rodata.str1.1
.LC5:
	.string	"own %d\n"
	.text
	.p2align 4
	.type	_ZZ4mainENUliP9siginfo_tPvE_4_FUNEiS0_S1_, @function
_ZZ4mainENUliP9siginfo_tPvE_4_FUNEiS0_S1_:
.LFB109:
	.cfi_startproc
	endbr64
	pushq	%rax
	.cfi_def_cfa_offset 16
	popq	%rax
	.cfi_def_cfa_offset 8
	leaq	.LC5(%rip), %rsi
	xorl	%eax, %eax
	movl	%edi, %edx
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movl	$2, %edi
	call	__printf_chk@PLT
	movl	$2, %esi
	leaq	_ZL4back(%rip), %rdi
	call	__longjmp_chk@PLT
	.cfi_endproc
.LFE109:
	.size	_ZZ4mainENUliP9siginfo_tPvE_4_FUNEiS0_S1_, .-_ZZ4mainENUliP9siginfo_tPvE_4_FUNEiS0_S1_
	.p2align 4
	.type	_ZZ4mainENUliE_4_FUNEi, @function
_ZZ4mainENUliE_4_FUNEi:
.LFB106:
	.cfi_startproc
	endbr64
	pushq	%rax
	.cfi_def_cfa_offset 16
	popq	%rax
	.cfi_def_cfa_offset 8
	movl	$1, %esi
	leaq	_ZL4back(%rip), %rdi
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movl	_ZL5count(%rip), %eax
	addl	$1, %eax
	movl	%eax, _ZL5count(%rip)
	call	__longjmp_chk@PLT
	.cfi_endproc
.LFE106:
	.size	_ZZ4mainENUliE_4_FUNEi, .-_ZZ4mainENUliE_4_FUNEi
	.p2align 4
	.globl	_Z4loadPV1N
	.type	_Z4loadPV1N, @function
_Z4loadPV1N:
.LFB102:
	.cfi_startproc
	endbr64
	movl	16(%rdi), %eax
	ret
	.cfi_endproc
.LFE102:
	.size	_Z4loadPV1N, .-_Z4loadPV1N
	.p2align 4
	.globl	_Z4deepP1Ni
	.type	_Z4deepP1Ni, @function
_Z4deepP1Ni:
.LFB103:
	.cfi_startproc
	endbr64
	subq	$328, %rsp
	.cfi_def_cfa_offset 336
	movq	%rdi, %r9
	xorl	%edx, %edx
	movabsq	$72340172838076673, %r10
	movq	%fs:40, %rax
	movq	%rax, 312(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %r8
.L21:
	movzbl	%sil, %eax
	movl	$37, %ecx
	movq	%r8, %rdi
	imulq	%r10, %rax
	rep stosq
	xorl	%eax, %eax
.L18:
	movl	%eax, %ecx
	addl	$1, %eax
	movb	%sil, (%rdi,%rcx)
	cmpl	$4, %eax
	jb	.L18
	testl	%esi, %esi
	je	.L20
	movsbl	%sil, %eax
	subl	$1, %esi
	addl	%eax, %edx
	jmp	.L21
	.p2align 4,,10
	.p2align 3
.L20:
	movq	%r9, %rdi
	call	_Z4loadPV1N
	addl	%edx, %eax
	movq	312(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L25
	addq	$328, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L25:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE103:
	.size	_Z4deepP1Ni, .-_Z4deepP1Ni
	.section	.rodata.str1.1
.LC6:
	.string	"%d\n"
.LC7:
	.string	"back %d\n"
.LC8:
	.string	"deep"
.LC9:
	.string	"jump"
.LC10:
	.string	"no"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB104:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movl	$18, %ecx
	xorl	%edx, %edx
	subq	$208, %rsp
	.cfi_def_cfa_offset 224
	movq	%fs:40, %rax
	movq	%rax, 200(%rsp)
	xorl	%eax, %eax
	leaq	48(%rsp), %rbx
	leaq	56(%rsp), %rdi
	movq	%rbx, %rsi
	rep stosq
	leaq	_ZL4telliP9siginfo_tPv(%rip), %rax
	movl	$11, %edi
	movl	$4, 184(%rsp)
	movq	%rax, 48(%rsp)
	call	sigaction@PLT
	xorl	%edx, %edx
	movq	%rbx, %rsi
	movl	$4, %edi
	call	sigaction@PLT
	xorl	%edx, %edx
	movq	%rbx, %rsi
	movl	$5, %edi
	call	sigaction@PLT
	movq	%rbx, %rsi
	movl	$8, %edi
	xorl	%edx, %edx
	call	sigaction@PLT
	movl	$1, %esi
	leaq	_ZL4back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L28
	xorl	%edi, %edi
	leaq	.LC6(%rip), %rsi
	call	_Z4loadPV1N
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
.L29:
	movl	$1, %esi
	leaq	_ZL4back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	je	.L44
	leaq	.LC8(%rip), %rdi
	call	puts@PLT
.L31:
	movl	$1, %esi
	leaq	_ZL4back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L32
	movl	$16, %eax
	call	*%rax
.L33:
	movl	$0, 12(%rsp)
	jmp	.L35
	.p2align 4,,10
	.p2align 3
.L37:
	movl	$1, %esi
	leaq	_ZL4back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	je	.L34
.L36:
	addl	$1, 12(%rsp)
.L35:
	cmpl	$299, 12(%rsp)
	jle	.L37
	movl	_ZL5count(%rip), %edx
	leaq	.LC6(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	$65536, %edi
	call	malloc@PLT
	xorl	%edx, %edx
	leaq	16(%rsp), %rdi
	xorl	%esi, %esi
	movq	%rdx, 24(%rsp)
	movq	%rax, 16(%rsp)
	movq	$65536, 32(%rsp)
	call	sigaltstack@PLT
	leaq	_ZZ4mainENUliP9siginfo_tPvE_4_FUNEiS0_S1_(%rip), %rax
	leaq	48(%rsp), %rsi
	xorl	%edx, %edx
	movl	$11, %edi
	movq	%rax, 48(%rsp)
	movl	$134217732, 184(%rsp)
	call	sigaction@PLT
	movl	$1, %esi
	leaq	_ZL4back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L40
	xorl	%edi, %edi
	call	_Z4loadPV1N
.L40:
	leaq	_ZL4lasti(%rip), %rsi
	movl	$6, %edi
	call	signal@PLT
	movl	$11, %edi
	leaq	_ZZ4mainENUliE0_4_FUNEi(%rip), %rsi
	call	signal@PLT
	xorl	%edi, %edi
	call	_Z4loadPV1N
	leaq	.LC10(%rip), %rdi
	call	puts@PLT
	movq	200(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L45
	addq	$208, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
.L44:
	.cfi_restore_state
	xorl	%edi, %edi
	movl	$9, %esi
	call	_Z4deepP1Ni
	leaq	.LC6(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	jmp	.L31
.L28:
	movl	$5, %edx
	leaq	.LC7(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	jmp	.L29
.L32:
	leaq	.LC9(%rip), %rdi
	call	puts@PLT
	jmp	.L33
.L34:
	leaq	_ZZ4mainENUliE_4_FUNEi(%rip), %rsi
	movl	$11, %edi
	call	signal@PLT
	xorl	%edi, %edi
	call	_Z4loadPV1N
	jmp	.L36
.L45:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE104:
	.size	main, .-main
	.local	_ZL5count
	.comm	_ZL5count,4,4
	.local	_ZL4back
	.comm	_ZL4back,200,32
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
