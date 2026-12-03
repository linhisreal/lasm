	.file	"constants.cpp"
	.text
	.p2align 4
	.type	_ZL6caughti, @function
_ZL6caughti:
.LFB74:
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
	call	__longjmp_chk@PLT
	.cfi_endproc
.LFE74:
	.size	_ZL6caughti, .-_ZL6caughti
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"table"
.LC1:
	.string	"%s: written\n"
.LC2:
	.string	"%s: fault\n"
	.text
	.p2align 4
	.type	_Z7attemptIZ4mainEUlvE_EvPKcT_.constprop.0, @function
_Z7attemptIZ4mainEUlvE_EvPKcT_.constprop.0:
.LFB91:
	.cfi_startproc
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	movl	$1, %esi
	movq	%rdi, 8(%rsp)
	leaq	_ZL4back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L6
	movq	8(%rsp), %rax
	leaq	.LC0(%rip), %rdx
	movl	$2, %edi
	leaq	.LC1(%rip), %rsi
	movq	(%rax), %rax
	movl	$9, 8(%rax)
	xorl	%eax, %eax
	call	__printf_chk@PLT
.L4:
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L6:
	.cfi_restore_state
	leaq	.LC0(%rip), %rdx
	leaq	.LC2(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	jmp	.L4
	.cfi_endproc
.LFE91:
	.size	_Z7attemptIZ4mainEUlvE_EvPKcT_.constprop.0, .-_Z7attemptIZ4mainEUlvE_EvPKcT_.constprop.0
	.section	.rodata.str1.1
.LC3:
	.string	"text"
	.text
	.p2align 4
	.type	_Z7attemptIZ4mainEUlvE0_EvPKcT_.constprop.0, @function
_Z7attemptIZ4mainEUlvE0_EvPKcT_.constprop.0:
.LFB92:
	.cfi_startproc
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	movl	$1, %esi
	movq	%rdi, 8(%rsp)
	leaq	_ZL4back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L11
	movq	8(%rsp), %rax
	leaq	.LC3(%rip), %rdx
	movl	$2, %edi
	leaq	.LC1(%rip), %rsi
	movq	(%rax), %rax
	movb	$87, (%rax)
	xorl	%eax, %eax
	call	__printf_chk@PLT
.L9:
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L11:
	.cfi_restore_state
	leaq	.LC3(%rip), %rdx
	leaq	.LC2(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	jmp	.L9
	.cfi_endproc
.LFE92:
	.size	_Z7attemptIZ4mainEUlvE0_EvPKcT_.constprop.0, .-_Z7attemptIZ4mainEUlvE0_EvPKcT_.constprop.0
	.section	.rodata.str1.1
.LC4:
	.string	"data"
	.text
	.p2align 4
	.type	_Z7attemptIZ4mainEUlvE2_EvPKcT_.constprop.0, @function
_Z7attemptIZ4mainEUlvE2_EvPKcT_.constprop.0:
.LFB93:
	.cfi_startproc
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	movq	%rdi, (%rsp)
	leaq	_ZL4back(%rip), %rdi
	movq	%rsi, 8(%rsp)
	movl	$1, %esi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L16
	movq	8(%rsp), %rax
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movq	(%rax), %rdx
	movq	(%rsp), %rax
	movq	(%rax), %rax
	movl	8(%rdx), %edx
	addl	%edx, 8(%rax)
	leaq	.LC4(%rip), %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
.L14:
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L16:
	.cfi_restore_state
	leaq	.LC4(%rip), %rdx
	leaq	.LC2(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	jmp	.L14
	.cfi_endproc
.LFE93:
	.size	_Z7attemptIZ4mainEUlvE2_EvPKcT_.constprop.0, .-_Z7attemptIZ4mainEUlvE2_EvPKcT_.constprop.0
	.p2align 4
	.type	_Z7attemptIZ4mainEUlvE3_EvPKcT_.constprop.0, @function
_Z7attemptIZ4mainEUlvE3_EvPKcT_.constprop.0:
.LFB94:
	.cfi_startproc
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	movl	$1, %esi
	movq	%rdi, 8(%rsp)
	leaq	_ZL4back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L21
	movq	8(%rsp), %rax
	leaq	.LC0(%rip), %rdx
	movl	$2, %edi
	leaq	.LC1(%rip), %rsi
	movq	(%rax), %rax
	movl	$9, 8(%rax)
	xorl	%eax, %eax
	call	__printf_chk@PLT
.L19:
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L21:
	.cfi_restore_state
	leaq	.LC0(%rip), %rdx
	leaq	.LC2(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	jmp	.L19
	.cfi_endproc
.LFE94:
	.size	_Z7attemptIZ4mainEUlvE3_EvPKcT_.constprop.0, .-_Z7attemptIZ4mainEUlvE3_EvPKcT_.constprop.0
	.section	.rodata.str1.1
.LC5:
	.string	"other"
	.text
	.p2align 4
	.type	_Z7attemptIZ4mainEUlvE4_EvPKcT_.constprop.0, @function
_Z7attemptIZ4mainEUlvE4_EvPKcT_.constprop.0:
.LFB95:
	.cfi_startproc
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	movl	$1, %esi
	movq	%rdi, 8(%rsp)
	leaq	_ZL4back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L26
	movq	8(%rsp), %rax
	leaq	.LC5(%rip), %rdx
	movl	$2, %edi
	leaq	.LC1(%rip), %rsi
	movq	(%rax), %rax
	movl	$9, 4(%rax)
	xorl	%eax, %eax
	call	__printf_chk@PLT
.L24:
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L26:
	.cfi_restore_state
	leaq	.LC5(%rip), %rdx
	leaq	.LC2(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	jmp	.L24
	.cfi_endproc
.LFE95:
	.size	_Z7attemptIZ4mainEUlvE4_EvPKcT_.constprop.0, .-_Z7attemptIZ4mainEUlvE4_EvPKcT_.constprop.0
	.p2align 4
	.type	_Z7attemptIZ4mainEUlvE5_EvPKcT_.constprop.0, @function
_Z7attemptIZ4mainEUlvE5_EvPKcT_.constprop.0:
.LFB96:
	.cfi_startproc
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	movl	$1, %esi
	movq	%rdi, 8(%rsp)
	leaq	_ZL4back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L31
	movq	8(%rsp), %rax
	leaq	.LC0(%rip), %rdx
	movl	$2, %edi
	leaq	.LC1(%rip), %rsi
	movq	(%rax), %rax
	movl	$10, 8(%rax)
	xorl	%eax, %eax
	call	__printf_chk@PLT
.L29:
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L31:
	.cfi_restore_state
	leaq	.LC0(%rip), %rdx
	leaq	.LC2(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	jmp	.L29
	.cfi_endproc
.LFE96:
	.size	_Z7attemptIZ4mainEUlvE5_EvPKcT_.constprop.0, .-_Z7attemptIZ4mainEUlvE5_EvPKcT_.constprop.0
	.section	.rodata.str1.1
.LC6:
	.string	"memcpy"
	.text
	.p2align 4
	.type	_Z7attemptIZ4mainEUlvE1_EvPKcT_.constprop.0, @function
_Z7attemptIZ4mainEUlvE1_EvPKcT_.constprop.0:
.LFB97:
	.cfi_startproc
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	movq	%rdi, (%rsp)
	leaq	_ZL4back(%rip), %rdi
	movq	%rsi, 8(%rsp)
	movl	$1, %esi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L36
	movq	8(%rsp), %rax
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movq	(%rax), %rdx
	movq	(%rsp), %rax
	movdqu	(%rdx), %xmm0
	movq	(%rax), %rax
	leaq	.LC6(%rip), %rdx
	movups	%xmm0, (%rax)
	xorl	%eax, %eax
	call	__printf_chk@PLT
.L34:
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L36:
	.cfi_restore_state
	leaq	.LC6(%rip), %rdx
	leaq	.LC2(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	jmp	.L34
	.cfi_endproc
.LFE97:
	.size	_Z7attemptIZ4mainEUlvE1_EvPKcT_.constprop.0, .-_Z7attemptIZ4mainEUlvE1_EvPKcT_.constprop.0
	.section	.rodata.str1.1
.LC7:
	.string	"words"
.LC8:
	.string	"%d %s %d\n"
.LC9:
	.string	"%d\n"
.LC10:
	.string	"%d %d\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB76:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	leaq	_ZL6caughti(%rip), %rsi
	movl	$11, %edi
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$56, %rsp
	.cfi_def_cfa_offset 80
	movq	%fs:40, %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
	leaq	8(%rsp), %rbx
	leaq	16(%rsp), %rbp
	call	signal@PLT
	leaq	_ZL5table(%rip), %rax
	movq	%rbx, %rdi
	movq	%rax, 8(%rsp)
	leaq	_ZL4kept(%rip), %rax
	movq	%rax, 16(%rsp)
	leaq	.LC7(%rip), %rax
	movq	%rax, 24(%rsp)
	call	_Z7attemptIZ4mainEUlvE_EvPKcT_.constprop.0
	leaq	24(%rsp), %rdi
	call	_Z7attemptIZ4mainEUlvE0_EvPKcT_.constprop.0
	movq	%rbp, %rsi
	movq	%rbx, %rdi
	call	_Z7attemptIZ4mainEUlvE1_EvPKcT_.constprop.0
	movq	%rbp, %rdi
	movq	%rbx, %rsi
	leaq	.LC9(%rip), %rbp
	call	_Z7attemptIZ4mainEUlvE2_EvPKcT_.constprop.0
	movq	16(%rsp), %rax
	movq	24(%rsp), %rcx
	leaq	.LC8(%rip), %rsi
	movq	8(%rsp), %rdx
	movl	$2, %edi
	movl	8(%rax), %r8d
	xorl	%eax, %eax
	movl	8(%rdx), %edx
	call	__printf_chk@PLT
	movq	8(%rsp), %rdi
	movl	$3, %edx
	movl	$4096, %esi
	call	mprotect@PLT
	movq	%rbp, %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	leaq	_ZL5other(%rip), %rax
	movq	%rbx, %rdi
	movq	%rax, 32(%rsp)
	call	_Z7attemptIZ4mainEUlvE3_EvPKcT_.constprop.0
	leaq	32(%rsp), %rdi
	call	_Z7attemptIZ4mainEUlvE4_EvPKcT_.constprop.0
	movq	32(%rsp), %rdx
	movq	8(%rsp), %rax
	leaq	.LC10(%rip), %rsi
	movl	$2, %edi
	movl	4(%rdx), %ecx
	movl	8(%rax), %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	8(%rsp), %rdi
	movl	$1, %edx
	movl	$4096, %esi
	call	mprotect@PLT
	movl	$2, %edi
	movq	%rbp, %rsi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%rbx, %rdi
	call	_Z7attemptIZ4mainEUlvE5_EvPKcT_.constprop.0
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L42
	addq	$56, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L42:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE76:
	.size	main, .-main
	.local	_ZL4back
	.comm	_ZL4back,200,32
	.data
	.align 16
	.type	_ZL4kept, @object
	.size	_ZL4kept, 16
_ZL4kept:
	.long	5
	.long	6
	.long	7
	.long	8
	.section	.rodata
	.align 4096
	.type	_ZL5other, @object
	.size	_ZL5other, 4096
_ZL5other:
	.long	10
	.long	20
	.zero	4088
	.align 4096
	.type	_ZL5table, @object
	.size	_ZL5table, 4096
_ZL5table:
	.long	1
	.long	2
	.long	3
	.long	4
	.zero	4080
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
