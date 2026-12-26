# exit: 0
	.file	"late.cpp"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"ok"
.LC1:
	.string	"no"
.LC2:
	.string	"event %d\n"
.LC3:
	.string	"UTF-8"
.LC4:
	.string	"SHIFT_JIS"
.LC5:
	.string	"iconv %02x%02x\n"
.LC6:
	.string	"de_DE.UTF-8"
.LC7:
	.string	"locale %s\n"
.LC8:
	.string	"B"
.LC9:
	.string	"a"
.LC11:
	.string	"%.2f %d\n"
.LC12:
	.string	"Asia/Tokyo"
.LC13:
	.string	"TZ"
.LC14:
	.string	"hour %d\n"
.LC15:
	.string	"r"
.LC16:
	.string	"echo hi | sed s/h/H/"
.LC17:
	.string	"pipe %s"
	.text
	.p2align 4
	.type	_ZL3onePv, @function
_ZL3onePv:
.LFB109:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pxor	%xmm0, %xmm0
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$184, %rsp
	.cfi_def_cfa_offset 208
	movq	%fs:40, %rax
	movq	%rax, 168(%rsp)
	xorl	%eax, %eax
	leaq	96(%rsp), %rbx
	movaps	%xmm0, 96(%rsp)
	movq	%rbx, 8(%rsp)
	movq	$63, 16(%rsp)
	movaps	%xmm0, 112(%rsp)
	movaps	%xmm0, 128(%rsp)
	movaps	%xmm0, 144(%rsp)
	cmpq	$4, %rdi
	ja	.L2
	leaq	.L4(%rip), %rdx
	movslq	(%rdx,%rdi,4), %rax
	addq	%rdx, %rax
	notrack jmp	*%rax
	.section	.rodata
	.align 4
	.align 4
.L4:
	.long	.L8-.L4
	.long	.L7-.L4
	.long	.L6-.L4
	.long	.L5-.L4
	.long	.L3-.L4
	.text
	.p2align 4,,10
	.p2align 3
.L8:
	movq	$0, 32(%rsp)
	xorl	%esi, %esi
	movl	$3, %edi
	call	eventfd@PLT
	leaq	32(%rsp), %rsi
	movl	%eax, %edi
	call	eventfd_read@PLT
	movl	32(%rsp), %edx
	movl	$2, %edi
	xorl	%eax, %eax
	leaq	.LC2(%rip), %rsi
	call	__printf_chk@PLT
.L2:
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	movq	168(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L21
	addq	$184, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L5:
	.cfi_restore_state
	movl	$1, %edx
	leaq	.LC12(%rip), %rsi
	leaq	.LC13(%rip), %rdi
	call	setenv@PLT
	call	tzset@PLT
	leaq	32(%rsp), %rsi
	leaq	24(%rsp), %rdi
	movq	$0, 24(%rsp)
	call	localtime_r@PLT
	movl	40(%rsp), %edx
	movl	$2, %edi
	xorl	%eax, %eax
	leaq	.LC14(%rip), %rsi
	call	__printf_chk@PLT
	jmp	.L2
	.p2align 4,,10
	.p2align 3
.L3:
	leaq	.LC15(%rip), %rsi
	leaq	.LC16(%rip), %rdi
	call	popen@PLT
	movq	%rax, %rbp
	testq	%rax, %rax
	je	.L2
	movq	%rax, %rdx
	movl	$60, %esi
	movq	%rbx, %rdi
	call	fgets@PLT
	testq	%rax, %rax
	je	.L10
	movq	%rbx, %rdx
	leaq	.LC17(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
.L10:
	movq	%rbp, %rdi
	call	pclose@PLT
	jmp	.L2
	.p2align 4,,10
	.p2align 3
.L7:
	leaq	92(%rsp), %rax
	leaq	.LC3(%rip), %rsi
	movl	$8552931, 92(%rsp)
	leaq	.LC4(%rip), %rdi
	movq	%rax, 24(%rsp)
	movq	$3, 32(%rsp)
	call	iconv_open@PLT
	leaq	8(%rsp), %rcx
	leaq	32(%rsp), %rdx
	leaq	24(%rsp), %rsi
	movq	%rax, %rdi
	leaq	16(%rsp), %r8
	call	iconv@PLT
	movzbl	97(%rsp), %ecx
	movzbl	96(%rsp), %edx
	xorl	%eax, %eax
	leaq	.LC5(%rip), %rsi
	movl	$2, %edi
	call	__printf_chk@PLT
	jmp	.L2
	.p2align 4,,10
	.p2align 3
.L6:
	leaq	.LC6(%rip), %rsi
	movl	$6, %edi
	call	setlocale@PLT
	leaq	.LC1(%rip), %rdx
	movl	$2, %edi
	leaq	.LC7(%rip), %rsi
	testq	%rax, %rax
	leaq	.LC0(%rip), %rax
	cmovne	%rax, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	leaq	.LC8(%rip), %rsi
	leaq	.LC9(%rip), %rdi
	call	strcoll@PLT
	movsd	.LC10(%rip), %xmm0
	movl	$2, %edi
	leaq	.LC11(%rip), %rsi
	shrl	$31, %eax
	movl	%eax, %edx
	movl	$1, %eax
	call	__printf_chk@PLT
	jmp	.L2
.L21:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE109:
	.size	_ZL3onePv, .-_ZL3onePv
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB110:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	leaq	_ZL3onePv(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	xorl	%ebx, %ebx
	subq	$16, %rsp
	.cfi_def_cfa_offset 48
	movq	%fs:40, %rax
	movq	%rax, 8(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %r12
	.p2align 4,,10
	.p2align 3
.L23:
	movq	%rbx, %rcx
	movq	%rbp, %rdx
	xorl	%esi, %esi
	movq	%r12, %rdi
	call	pthread_create@PLT
	movq	(%rsp), %rdi
	xorl	%esi, %esi
	addq	$1, %rbx
	call	pthread_join@PLT
	cmpq	$5, %rbx
	jne	.L23
	xorl	%ebx, %ebx
.L26:
	call	fork@PLT
	testl	%eax, %eax
	je	.L32
	xorl	%edi, %edi
	addq	$1, %rbx
	call	wait@PLT
	cmpq	$5, %rbx
	jne	.L26
	movq	8(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L31
	addq	$16, %rsp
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
.L32:
	.cfi_restore_state
	movq	%rbx, %rdi
	call	_ZL3onePv
	movq	8(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L31
	xorl	%edi, %edi
	call	_exit@PLT
.L31:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE110:
	.size	main, .-main
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC10:
	.long	0
	.long	1073217536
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
