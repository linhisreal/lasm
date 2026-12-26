	.file	"outside.c"
	.text
	.p2align 4
	.type	show, @function
show:
.LFB72:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movl	%edi, %ebp
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$120, %rsp
	.cfi_def_cfa_offset 144
	movq	%fs:40, %rax
	movq	%rax, 104(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %rbx
	jmp	.L2
	.p2align 4,,10
	.p2align 3
.L3:
	movq	stdout(%rip), %rcx
	movl	$1, %esi
	movq	%rbx, %rdi
	call	fwrite@PLT
.L2:
	movl	$100, %edx
	movq	%rbx, %rsi
	movl	%ebp, %edi
	call	read@PLT
	movq	%rax, %rdx
	testq	%rax, %rax
	jg	.L3
	movl	%ebp, %edi
	call	close@PLT
	movq	104(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L7
	addq	$120, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L7:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE72:
	.size	show, .-show
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%s: %s\n"
	.text
	.p2align 4
	.type	reach, @function
reach:
.LFB71:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pxor	%xmm0, %xmm0
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$88, %rsp
	.cfi_def_cfa_offset 112
	movq	%fs:40, %rax
	movq	%rax, 72(%rsp)
	xorl	%eax, %eax
	leaq	8(%rsp), %rcx
	leaq	16(%rsp), %rdx
	movaps	%xmm0, 16(%rsp)
	movaps	%xmm0, 32(%rsp)
	movl	$1, 24(%rsp)
	movaps	%xmm0, 48(%rsp)
	call	getaddrinfo@PLT
	testl	%eax, %eax
	jne	.L17
	movq	8(%rsp), %rax
	movl	12(%rax), %edx
	movl	8(%rax), %esi
	movl	4(%rax), %edi
	call	socket@PLT
	movl	%eax, %ebx
	movq	8(%rsp), %rax
	movl	%ebx, %edi
	movl	16(%rax), %edx
	movq	24(%rax), %rsi
	call	connect@PLT
	testl	%eax, %eax
	jne	.L18
.L11:
	movq	8(%rsp), %rdi
	call	freeaddrinfo@PLT
.L8:
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L19
	addq	$88, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movl	%ebx, %eax
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L18:
	.cfi_restore_state
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	movq	%rbp, %rdx
	movl	$2, %edi
	leaq	.LC0(%rip), %rsi
	movq	%rax, %rcx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	%ebx, %edi
	orl	$-1, %ebx
	call	close@PLT
	jmp	.L11
.L17:
	movl	%eax, %edi
	orl	$-1, %ebx
	call	gai_strerror@PLT
	movq	%rbp, %rdx
	movl	$2, %edi
	leaq	.LC0(%rip), %rsi
	movq	%rax, %rcx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	jmp	.L8
.L19:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE71:
	.size	reach, .-reach
	.section	.rodata.str1.1
.LC1:
	.string	"7"
.LC2:
	.string	"echo.test"
.LC3:
	.string	"hello"
.LC4:
	.string	"%.*s\n"
.LC5:
	.string	"%s %s %s\n"
.LC6:
	.string	"again %d\n"
.LC7:
	.string	"poll %d %x\n"
.LC8:
	.string	"one"
.LC9:
	.string	"from a child"
.LC10:
	.string	"epoll %d\n"
.LC11:
	.string	"bye"
.LC12:
	.string	""
.LC13:
	.string	"80"
.LC14:
	.string	"web.test"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC15:
	.string	"GET /a?b HTTP/1.1\r\nHost: web.test\r\nX-One: 1\r\nUser-Agent: me\r\n\r\nPOST /c HTTP/1.1\r\nHost: web.test\r\nContent-Length: 5\r\n\r\nab"
	.align 8
.LC16:
	.string	"cdePUT /d HTTP/1.1\r\nHost: web.test\r\nTransfer-Encoding: chunked\r\n\r\n3\r\nxyz\r\n2\r\n12\r\n0\r\n\r\n"
	.align 8
.LC17:
	.string	"HEAD /broken HTTP/1.1\r\nHost: web.test\r\nConnection: close\r\n\r\n"
	.section	.rodata.str1.1
.LC18:
	.string	"443"
.LC19:
	.string	"10.1.2.3"
.LC20:
	.string	"GET / HTTP/1.0\n\n"
.LC21:
	.string	"8080"
.LC22:
	.string	"\026\003\001"
.LC23:
	.string	"closed.test"
.LC24:
	.string	"WEB.test"
.LC25:
	.string	"%s %s\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB73:
	.cfi_startproc
	endbr64
	pushq	%r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	xorl	%ecx, %ecx
	movl	$2, %edx
	xorl	%esi, %esi
	pushq	%r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	leaq	.LC4(%rip), %r13
	pushq	%r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	pushq	%rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	pushq	%rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	subq	$272, %rsp
	.cfi_def_cfa_offset 320
	movq	stdout(%rip), %rdi
	movq	%fs:40, %rax
	movq	%rax, 264(%rsp)
	xorl	%eax, %eax
	leaq	48(%rsp), %rbp
	leaq	32(%rsp), %r14
	call	setvbuf@PLT
	leaq	.LC1(%rip), %rsi
	leaq	.LC2(%rip), %rdi
	call	reach
	xorl	%ecx, %ecx
	movl	$5, %edx
	leaq	.LC3(%rip), %rsi
	movl	%eax, %ebx
	movl	%eax, %edi
	leaq	160(%rsp), %r12
	call	send@PLT
	xorl	%ecx, %ecx
	movl	$100, %edx
	movq	%rbp, %rsi
	movl	%ebx, %edi
	call	recv@PLT
	movq	%rbp, %rcx
	movq	%r13, %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	leaq	8(%rsp), %rdx
	movq	%r14, %rsi
	movl	%ebx, %edi
	movl	$16, 8(%rsp)
	call	getpeername@PLT
	subq	$8, %rsp
	.cfi_def_cfa_offset 328
	movq	%rbp, %r8
	movq	%r12, %rdx
	pushq	$2
	.cfi_def_cfa_offset 336
	movl	24(%rsp), %esi
	movl	$100, %r9d
	movq	%r14, %rdi
	movl	$100, %ecx
	call	getnameinfo@PLT
	movl	52(%rsp), %edi
	call	inet_ntoa@PLT
	movq	%rbp, %rcx
	movq	%r12, %rdx
	movl	$2, %edi
	movq	%rax, %r8
	leaq	.LC5(%rip), %rsi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	$64, %ecx
	movq	%rbp, %rsi
	movl	%ebx, %edi
	movl	$100, %edx
	call	recv@PLT
	popq	%rdx
	.cfi_def_cfa_offset 328
	xorl	%edx, %edx
	popq	%rcx
	.cfi_def_cfa_offset 320
	testq	%rax, %rax
	jns	.L21
	call	__errno_location@PLT
	xorl	%edx, %edx
	cmpl	$11, (%rax)
	sete	%dl
.L21:
	leaq	12(%rsp), %r14
	leaq	.LC6(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%edx, %edx
	movq	%r14, %rdi
	movl	$1, %esi
	leaq	.LC7(%rip), %r12
	movl	%ebx, 12(%rsp)
	movl	$5, 16(%rsp)
	call	poll@PLT
	movswl	18(%rsp), %ecx
	movq	%r12, %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%ecx, %ecx
	movl	$3, %edx
	movl	%ebx, %edi
	leaq	.LC8(%rip), %rsi
	call	send@PLT
	movq	%r14, %rdi
	movl	$1, %eax
	movl	$2000, %edx
	movl	$1, %esi
	movw	%ax, 16(%rsp)
	leaq	20(%rsp), %r14
	call	poll@PLT
	movswl	18(%rsp), %ecx
	movq	%r12, %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%ecx, %ecx
	movl	$100, %edx
	movq	%rbp, %rsi
	movl	%ebx, %edi
	call	recv@PLT
	movq	%rbp, %rcx
	movq	%r13, %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%edi, %edi
	call	epoll_create1@PLT
	movq	%r14, %rcx
	movl	%ebx, %edx
	movl	$1, %esi
	movl	%eax, %edi
	movl	$0, 28(%rsp)
	movl	%eax, %r12d
	movl	$-2147483647, 20(%rsp)
	movl	%ebx, 24(%rsp)
	call	epoll_ctl@PLT
	call	fork@PLT
	testl	%eax, %eax
	jne	.L22
	movl	%ebx, %edi
	xorl	%ecx, %ecx
	leaq	.LC9(%rip), %rsi
	movl	$12, %edx
	call	send@PLT
	xorl	%edi, %edi
	call	_exit@PLT
.L22:
	xorl	%edi, %edi
	call	wait@PLT
	movl	$2000, %ecx
	movl	%r12d, %edi
	movq	%r14, %rsi
	movl	$1, %edx
	leaq	.LC14(%rip), %r12
	call	epoll_wait@PLT
	leaq	.LC10(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%ecx, %ecx
	movq	%rbp, %rsi
	movl	%ebx, %edi
	movl	$100, %edx
	call	recv@PLT
	movq	%rbp, %rcx
	movq	%r13, %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	leaq	.LC13(%rip), %rbp
	call	__printf_chk@PLT
	xorl	%ecx, %ecx
	movl	$3, %edx
	movl	%ebx, %edi
	leaq	.LC11(%rip), %rsi
	call	send@PLT
	movl	%ebx, %edi
	call	show
	leaq	.LC12(%rip), %rdi
	call	puts@PLT
	movq	%rbp, %rsi
	movq	%r12, %rdi
	call	reach
	leaq	.LC15(%rip), %rdx
	movl	$2, %esi
	movl	%eax, %ebx
	movl	%eax, %edi
	xorl	%eax, %eax
	call	__dprintf_chk@PLT
	movl	%ebx, %edi
	leaq	.LC16(%rip), %rdx
	xorl	%eax, %eax
	movl	$2, %esi
	call	__dprintf_chk@PLT
	leaq	.LC17(%rip), %rdx
	movl	%ebx, %edi
	xorl	%eax, %eax
	movl	$2, %esi
	call	__dprintf_chk@PLT
	movl	%ebx, %edi
	call	show
	leaq	.LC18(%rip), %rsi
	leaq	.LC19(%rip), %rdi
	call	reach
	leaq	.LC20(%rip), %rdx
	movl	$2, %esi
	movl	%eax, %ebx
	movl	%eax, %edi
	xorl	%eax, %eax
	call	__dprintf_chk@PLT
	movl	%ebx, %edi
	call	show
	leaq	.LC21(%rip), %rsi
	movq	%r12, %rdi
	call	reach
	leaq	.LC22(%rip), %rdx
	movl	$2, %esi
	movl	%eax, %ebx
	movl	%eax, %edi
	xorl	%eax, %eax
	call	__dprintf_chk@PLT
	movl	%ebx, %edi
	call	show
	movq	%rbp, %rsi
	leaq	.LC23(%rip), %rdi
	call	reach
	leaq	.LC24(%rip), %rdi
	call	gethostbyname@PLT
	movq	%rax, %rbx
	movq	24(%rax), %rax
	movq	(%rax), %rax
	movl	(%rax), %edi
	call	inet_ntoa@PLT
	movq	(%rbx), %rdx
	movl	$2, %edi
	leaq	.LC25(%rip), %rsi
	movq	%rax, %rcx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	264(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L27
	addq	$272, %rsp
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
.L27:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE73:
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
