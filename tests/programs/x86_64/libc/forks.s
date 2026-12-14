	.file	"forks.cpp"
	.text
	.p2align 4
	.type	_ZL6parentv, @function
_ZL6parentv:
.LFB81:
	.cfi_startproc
	endbr64
	addl	$1, _ZL7parents(%rip)
	ret
	.cfi_endproc
.LFE81:
	.size	_ZL6parentv, .-_ZL6parentv
	.p2align 4
	.type	_ZL10grandchildPv, @function
_ZL10grandchildPv:
.LFB85:
	.cfi_startproc
	endbr64
	movl	%fs:_ZL3own@tpoff, %eax
	addl	$5, %eax
	movl	%eax, %fs:_ZL3own@tpoff
	cltq
	ret
	.cfi_endproc
.LFE85:
	.size	_ZL10grandchildPv, .-_ZL10grandchildPv
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"outer"
	.text
	.p2align 4
	.type	_ZL5outerv, @function
_ZL5outerv:
.LFB83:
	.cfi_startproc
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	leaq	.LC0(%rip), %rdi
	call	puts@PLT
	movq	stdout(%rip), %rdi
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	jmp	fflush@PLT
	.cfi_endproc
.LFE83:
	.size	_ZL5outerv, .-_ZL5outerv
	.section	.rodata.str1.1
.LC1:
	.string	"inside"
	.text
	.p2align 4
	.type	_ZL6insidev, @function
_ZL6insidev:
.LFB82:
	.cfi_startproc
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	leaq	.LC1(%rip), %rdi
	call	puts@PLT
	movq	stdout(%rip), %rdi
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	jmp	fflush@PLT
	.cfi_endproc
.LFE82:
	.size	_ZL6insidev, .-_ZL6insidev
	.section	.rodata.str1.1
.LC2:
	.string	"before"
	.text
	.p2align 4
	.type	_ZL6beforev, @function
_ZL6beforev:
.LFB80:
	.cfi_startproc
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	leaq	.LC2(%rip), %rdi
	call	puts@PLT
	movq	stdout(%rip), %rdi
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	jmp	fflush@PLT
	.cfi_endproc
.LFE80:
	.size	_ZL6beforev, .-_ZL6beforev
	.p2align 4
	.type	_ZL4tickPv, @function
_ZL4tickPv:
.LFB87:
	.cfi_startproc
	endbr64
	movl	_ZL5beats(%rip), %eax
	testl	%eax, %eax
	js	.L16
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	.p2align 4,,10
	.p2align 3
.L13:
	movl	_ZL5beats(%rip), %eax
	cmpl	$999999, %eax
	jg	.L12
	movl	_ZL5beats(%rip), %eax
	addl	$1, %eax
	movl	%eax, _ZL5beats(%rip)
.L12:
	call	sched_yield@PLT
	movl	_ZL5beats(%rip), %eax
	testl	%eax, %eax
	jns	.L13
	xorl	%eax, %eax
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L16:
	xorl	%eax, %eax
	ret
	.cfi_endproc
.LFE87:
	.size	_ZL4tickPv, .-_ZL4tickPv
	.section	.rodata.str1.1
.LC3:
	.string	"status %d %d\n"
	.text
	.p2align 4
	.type	_ZL6finishi, @function
_ZL6finishi:
.LFB84:
	.cfi_startproc
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	xorl	%edx, %edx
	movq	%fs:40, %rax
	movq	%rax, 8(%rsp)
	xorl	%eax, %eax
	leaq	4(%rsp), %rsi
	movl	$0, 4(%rsp)
	call	waitpid@PLT
	movl	4(%rsp), %eax
	xorl	%edx, %edx
	movl	$2, %edi
	leaq	.LC3(%rip), %rsi
	testb	$127, %al
	movzbl	%ah, %ecx
	sete	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	movq	8(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L21
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L21:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE84:
	.size	_ZL6finishi, .-_ZL6finishi
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC6:
	.string	"own %d round %d %d self %d busy %d\n"
	.section	.rodata.str1.1
.LC7:
	.string	"still %d\n"
.LC8:
	.string	"grandchild %ld own %d\n"
.LC9:
	.string	"heap %d\n"
.LC10:
	.string	"inner own %d\n"
.LC11:
	.string	"parent own %d\n"
	.text
	.p2align 4
	.type	_ZL6workerPv, @function
_ZL6workerPv:
.LFB86:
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
	movq	%rdi, %rbx
	movl	$2048, %edi
	subq	$80, %rsp
	.cfi_def_cfa_offset 112
	movq	%fs:40, %rax
	movq	%rax, 72(%rsp)
	xorl	%eax, %eax
	movl	$40, %fs:_ZL3own@tpoff
	call	fesetround@PLT
	call	fork@PLT
	testl	%eax, %eax
	jne	.L23
	movsd	.LC5(%rip), %xmm0
	movq	.LC4(%rip), %rax
	leaq	_ZL4lock(%rip), %rdi
	movq	%rax, 40(%rsp)
	movsd	%xmm0, 48(%rsp)
	call	pthread_mutex_trylock@PLT
	movl	%eax, %ebp
	call	pthread_self@PLT
	movsd	40(%rsp), %xmm0
	movsd	48(%rsp), %xmm1
	movsd	48(%rsp), %xmm2
	movq	%rax, %r12
	movsd	%xmm0, 24(%rsp)
	movsd	%xmm1, 8(%rsp)
	movsd	%xmm2, 16(%rsp)
	call	fegetround@PLT
	movsd	24(%rsp), %xmm0
	xorl	%r9d, %r9d
	divsd	8(%rsp), %xmm0
	cmpq	%r12, (%rbx)
	movl	%fs:_ZL3own@tpoff, %edx
	leaq	.LC6(%rip), %rsi
	movl	$2, %edi
	mulsd	16(%rsp), %xmm0
	sete	%r9b
	xorl	%r8d, %r8d
	movl	$1000, %ebx
	comisd	.LC4(%rip), %xmm0
	seta	%r8b
	xorl	%ecx, %ecx
	cmpl	$2048, %eax
	sete	%cl
	subq	$8, %rsp
	.cfi_def_cfa_offset 120
	xorl	%eax, %eax
	cmpl	$16, %ebp
	sete	%al
	pushq	%rax
	.cfi_def_cfa_offset 128
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	_ZL5beats(%rip), %ebp
	popq	%rax
	.cfi_def_cfa_offset 120
	popq	%rdx
	.cfi_def_cfa_offset 112
	.p2align 4,,10
	.p2align 3
.L24:
	call	sched_yield@PLT
	call	sched_yield@PLT
	subl	$2, %ebx
	jne	.L24
	movl	_ZL5beats(%rip), %eax
	xorl	%edx, %edx
	movl	$2, %edi
	leaq	.LC7(%rip), %rsi
	cmpl	%eax, %ebp
	sete	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%ecx, %ecx
	leaq	_ZL10grandchildPv(%rip), %rdx
	xorl	%esi, %esi
	leaq	64(%rsp), %rdi
	call	pthread_create@PLT
	movq	64(%rsp), %rdi
	leaq	56(%rsp), %rsi
	call	pthread_join@PLT
	movl	%fs:_ZL3own@tpoff, %ecx
	movq	56(%rsp), %rdx
	xorl	%eax, %eax
	leaq	.LC8(%rip), %rsi
	movl	$2, %edi
	call	__printf_chk@PLT
	movl	$200000, %edi
	call	malloc@PLT
	xorl	%edx, %edx
	movl	$2, %edi
	leaq	.LC9(%rip), %rsi
	testq	%rax, %rax
	setne	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	call	fork@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	je	.L31
	call	_ZL6finishi
	jmp	.L26
.L23:
	movl	%eax, %edi
	call	_ZL6finishi
	movl	%fs:_ZL3own@tpoff, %edx
	leaq	.LC11(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
.L26:
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L32
	addq	$80, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L31:
	.cfi_restore_state
	movl	%fs:_ZL3own@tpoff, %edx
	movl	$2, %edi
	leaq	.LC10(%rip), %rsi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	$9, %edi
	call	exit@PLT
.L32:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE86:
	.size	_ZL6workerPv, .-_ZL6workerPv
	.section	.rodata.str1.1
.LC12:
	.string	"round %d\n"
.LC13:
	.string	"from the first"
.LC14:
	.string	"%d parents\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB88:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movl	$1024, %edi
	subq	$32, %rsp
	.cfi_def_cfa_offset 48
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	call	fesetround@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	call	fork@PLT
	testl	%eax, %eax
	je	.L40
	movl	%eax, %edi
	leaq	_ZL4lock(%rip), %rbx
	call	_ZL6finishi
	leaq	_ZL6insidev(%rip), %rdx
	leaq	_ZL6parentv(%rip), %rsi
	leaq	_ZL6beforev(%rip), %rdi
	call	pthread_atfork@PLT
	leaq	_ZL5outerv(%rip), %rdx
	xorl	%esi, %esi
	xorl	%edi, %edi
	call	pthread_atfork@PLT
	xorl	%ecx, %ecx
	leaq	_ZL4tickPv(%rip), %rdx
	xorl	%esi, %esi
	leaq	8(%rsp), %rdi
	call	pthread_create@PLT
	movq	%rbx, %rdi
	call	pthread_mutex_lock@PLT
	leaq	16(%rsp), %rdi
	leaq	_ZL6workerPv(%rip), %rdx
	xorl	%esi, %esi
	movq	%rdi, %rcx
	call	pthread_create@PLT
	movq	16(%rsp), %rdi
	xorl	%esi, %esi
	call	pthread_join@PLT
	movq	%rbx, %rdi
	call	pthread_mutex_unlock@PLT
	call	fork@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	je	.L41
	call	_ZL6finishi
	movq	8(%rsp), %rdi
	xorl	%esi, %esi
	movl	$-1, _ZL5beats(%rip)
	call	pthread_join@PLT
	movl	_ZL7parents(%rip), %edx
	xorl	%eax, %eax
	leaq	.LC14(%rip), %rsi
	movl	$2, %edi
	call	__printf_chk@PLT
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L39
	addq	$32, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
.L40:
	.cfi_restore_state
	call	fegetround@PLT
	xorl	%edx, %edx
	movl	$2, %edi
	leaq	.LC12(%rip), %rsi
	cmpl	$1024, %eax
	sete	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	$4, %edi
	call	exit@PLT
.L39:
	call	__stack_chk_fail@PLT
.L41:
	leaq	.LC13(%rip), %rdi
	call	puts@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L39
	xorl	%edi, %edi
	call	pthread_exit@PLT
	.cfi_endproc
.LFE88:
	.size	main, .-main
	.local	_ZL7parents
	.comm	_ZL7parents,4,4
	.local	_ZL5beats
	.comm	_ZL5beats,4,4
	.local	_ZL4lock
	.comm	_ZL4lock,40,32
	.section	.tdata,"awT",@progbits
	.align 4
	.type	_ZL3own, @object
	.size	_ZL3own, 4
_ZL3own:
	.long	1
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC4:
	.long	0
	.long	1072693248
	.align 8
.LC5:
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
