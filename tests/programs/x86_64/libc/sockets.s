	.file	"sockets.cpp"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC6:
	.string	"much %ld wrong %ld\n"
	.text
	.p2align 4
	.type	_ZL4muchv, @function
_ZL4muchv:
.LFB114:
	.cfi_startproc
	pushq	%r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	pushq	%r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	pushq	%r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	pushq	%rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	pushq	%rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	subq	$4096, %rsp
	.cfi_def_cfa_offset 4144
	orq	$0, (%rsp)
	subq	$928, %rsp
	.cfi_def_cfa_offset 5072
	xorl	%edx, %edx
	movl	$1, %esi
	movl	$1, %edi
	movq	%fs:40, %rax
	movq	%rax, 5016(%rsp)
	xorl	%eax, %eax
	leaq	8(%rsp), %rcx
	call	socketpair@PLT
	call	fork@PLT
	testl	%eax, %eax
	jne	.L2
	movl	8(%rsp), %edi
	leaq	16(%rsp), %rbx
	call	close@PLT
	movq	%rbx, %rax
	leaq	5016(%rsp), %rdx
	movq	.LC0(%rip), %xmm3
	movq	.LC1(%rip), %xmm9
	movq	.LC2(%rip), %xmm8
	movq	.LC3(%rip), %xmm7
	movq	.LC4(%rip), %xmm6
	movq	.LC5(%rip), %xmm4
	.p2align 4,,10
	.p2align 3
.L3:
	movdqa	%xmm3, %xmm2
	addq	$8, %rax
	paddd	%xmm9, %xmm3
	movdqa	%xmm2, %xmm0
	movdqa	%xmm2, %xmm5
	movdqa	%xmm2, %xmm1
	paddd	%xmm8, %xmm0
	punpcklwd	%xmm0, %xmm5
	punpcklwd	%xmm0, %xmm1
	movdqa	%xmm2, %xmm0
	paddd	%xmm7, %xmm0
	paddd	%xmm6, %xmm2
	pshufd	$78, %xmm5, %xmm5
	punpcklwd	%xmm5, %xmm1
	pand	%xmm4, %xmm1
	movdqa	%xmm0, %xmm5
	punpcklwd	%xmm2, %xmm0
	punpcklwd	%xmm2, %xmm5
	pshufd	$78, %xmm5, %xmm5
	punpcklwd	%xmm5, %xmm0
	pand	%xmm4, %xmm0
	packuswb	%xmm0, %xmm1
	pshufd	$8, %xmm1, %xmm1
	movdqa	%xmm1, %xmm0
	paddb	%xmm1, %xmm0
	paddb	%xmm0, %xmm0
	paddb	%xmm0, %xmm0
	psubb	%xmm1, %xmm0
	movq	%xmm0, -8(%rax)
	cmpq	%rdx, %rax
	jne	.L3
	movl	$100, %ebp
	.p2align 4,,10
	.p2align 3
.L6:
	movl	12(%rsp), %edi
	movl	$5000, %edx
	movq	%rbx, %rsi
	call	write@PLT
	cmpq	$5000, %rax
	jne	.L19
	subl	$1, %ebp
	jne	.L6
	movq	5016(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L17
	xorl	%edi, %edi
	call	_exit@PLT
.L2:
	movl	12(%rsp), %edi
	movl	%eax, %ebp
	xorl	%r13d, %r13d
	xorl	%r12d, %r12d
	movabsq	$3777893186295716171, %r14
	leaq	16(%rsp), %rbx
	call	close@PLT
	.p2align 4,,10
	.p2align 3
.L8:
	movl	8(%rsp), %edi
	movl	$4096, %edx
	movq	%rbx, %rsi
	call	read@PLT
	testq	%rax, %rax
	jle	.L10
	movq	%rbx, %rsi
	leaq	(%rax,%r12), %rcx
	subq	%r12, %rsi
	.p2align 4,,10
	.p2align 3
.L9:
	movq	%r12, %rax
	movq	%r12, %rdi
	imulq	%r14
	movq	%r12, %rax
	sarq	$63, %rax
	sarq	$10, %rdx
	subq	%rax, %rdx
	imulq	$5000, %rdx, %rdx
	subq	%rdx, %rdi
	leal	0(,%rdi,8), %eax
	subl	%edi, %eax
	cmpb	%al, (%rsi,%r12)
	setne	%al
	addq	$1, %r12
	movzbl	%al, %eax
	addq	%rax, %r13
	cmpq	%r12, %rcx
	jne	.L9
	jmp	.L8
.L10:
	movq	%r12, %rdx
	leaq	.LC6(%rip), %rsi
	xorl	%eax, %eax
	movq	%r13, %rcx
	movl	$2, %edi
	call	__printf_chk@PLT
	xorl	%edx, %edx
	xorl	%esi, %esi
	movl	%ebp, %edi
	call	waitpid@PLT
	movq	5016(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L17
	addq	$5024, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 48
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
.L19:
	.cfi_restore_state
	movq	5016(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L17
	movl	$1, %edi
	call	_exit@PLT
.L17:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE114:
	.size	_ZL4muchv, .-_ZL4muchv
	.section	.rodata.str1.1
.LC7:
	.string	"%s: %s\n"
.LC8:
	.string	"%s: %ld\n"
	.text
	.p2align 4
	.type	_ZL3sayPKcl, @function
_ZL3sayPKcl:
.LFB108:
	.cfi_startproc
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	testq	%rsi, %rsi
	js	.L23
	movq	%rsi, %rcx
	movq	%rdi, %rdx
	leaq	.LC8(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	jmp	__printf_chk@PLT
.L23:
	.cfi_restore_state
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	movq	%rbx, %rdx
	movl	$2, %edi
	popq	%rbx
	.cfi_def_cfa_offset 8
	movq	%rax, %rcx
	leaq	.LC7(%rip), %rsi
	xorl	%eax, %eax
	jmp	__printf_chk@PLT
	.cfi_endproc
.LFE108:
	.size	_ZL3sayPKcl, .-_ZL3sayPKcl
	.section	.rodata.str1.1
.LC9:
	.string	"::"
.LC10:
	.string	"::1"
.LC11:
	.string	"1::"
.LC12:
	.string	"2001:db8::ff00:42:8329"
.LC13:
	.string	"::ffff:1.2.3.4"
.LC14:
	.string	"1:2:3:4:5:6:7:8"
.LC15:
	.string	"1:0:0:2:0:0:0:3"
.LC16:
	.string	"1:2:3:4:5:6:7"
.LC17:
	.string	"1::2::3"
.LC18:
	.string	":1"
.LC19:
	.string	"1:"
.LC20:
	.string	"12345::"
.LC21:
	.string	"::1.2.3.4"
.LC22:
	.string	"1:2:3:4:5:6:7::"
.LC23:
	.string	"1.2.3.4"
.LC24:
	.string	"1.2.3"
.LC25:
	.string	"01.2.3.4"
.LC26:
	.string	"256.1.1.1"
.LC27:
	.string	"1.2.3.4x"
.LC28:
	.string	"0.0.0.0"
.LC29:
	.string	"%s %d %08x %d %08x\n"
.LC30:
	.string	"fe80::1%lo"
.LC31:
	.string	"%s %d %s\n"
.LC32:
	.string	"room"
.LC34:
	.string	"80"
.LC35:
	.string	"localhost"
.LC36:
	.string	"info %d\n"
.LC37:
	.string	"%d %d %d %s %s %d\n"
.LC39:
	.string	"example"
.LC40:
	.string	"1234"
.LC41:
	.string	"10.1.2.3"
.LC42:
	.string	"%d\n"
.LC43:
	.string	"%d %d %d %d\n"
.LC44:
	.string	"8080"
.LC45:
	.string	"%d %d\n"
.LC46:
	.string	"127.0.0.1"
.LC47:
	.string	"%s %d %d\n"
	.text
	.p2align 4
	.type	_ZL5namesv, @function
_ZL5namesv:
.LFB115:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	leaq	.LC23(%rip), %rsi
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movq	%rsi, %xmm0
	leaq	.LC25(%rip), %rsi
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	leaq	.LC29(%rip), %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$408, %rsp
	.cfi_def_cfa_offset 464
	movq	%fs:40, %rax
	movq	%rax, 392(%rsp)
	leaq	.LC24(%rip), %rax
	leaq	112(%rsp), %rbp
	leaq	160(%rsp), %rbx
	movq	%rax, %xmm1
	leaq	.LC26(%rip), %rax
	punpcklqdq	%xmm1, %xmm0
	movq	%rax, %xmm2
	leaq	.LC28(%rip), %rax
	movq	%rax, %xmm3
	movaps	%xmm0, 112(%rsp)
	leaq	40(%rsp), %rax
	movq	%rsi, %xmm0
	punpcklqdq	%xmm2, %xmm0
	movq	%rax, 8(%rsp)
	leaq	.LC27(%rip), %rsi
	leaq	48(%rsp), %rax
	movaps	%xmm0, 128(%rsp)
	movq	%rsi, %xmm0
	movq	%rax, 16(%rsp)
	punpcklqdq	%xmm3, %xmm0
	movaps	%xmm0, 144(%rsp)
	.p2align 4,,10
	.p2align 3
.L25:
	movq	0(%rbp), %r12
	movq	8(%rsp), %rdx
	movl	$2, %edi
	movl	$0, 40(%rsp)
	movl	$0, 48(%rsp)
	addq	$8, %rbp
	movq	%r12, %rsi
	call	inet_pton@PLT
	movq	16(%rsp), %rsi
	movq	%r12, %rdi
	movl	%eax, %r14d
	call	inet_aton@PLT
	movl	48(%rsp), %edx
	subq	$8, %rsp
	.cfi_def_cfa_offset 472
	movl	%r14d, %ecx
	movl	%eax, %r9d
	movq	%r13, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	bswap	%edx
	pushq	%rdx
	.cfi_def_cfa_offset 480
	movl	56(%rsp), %r8d
	movq	%r12, %rdx
	bswap	%r8d
	call	__printf_chk@PLT
	popq	%r8
	.cfi_def_cfa_offset 472
	popq	%r9
	.cfi_def_cfa_offset 464
	cmpq	%rbp, %rbx
	jne	.L25
	leaq	.LC10(%rip), %rax
	leaq	.LC9(%rip), %rsi
	movq	%rsi, %xmm0
	movq	%rax, %xmm4
	leaq	96(%rsp), %r13
	punpcklqdq	%xmm4, %xmm0
	leaq	.LC12(%rip), %rax
	leaq	.LC11(%rip), %rsi
	movq	%rax, %xmm5
	movaps	%xmm0, 160(%rsp)
	movq	%rsi, %xmm0
	leaq	.LC14(%rip), %rax
	punpcklqdq	%xmm5, %xmm0
	leaq	.LC13(%rip), %rsi
	movq	%rax, %xmm6
	movaps	%xmm0, 176(%rsp)
	movq	%rsi, %xmm0
	leaq	.LC16(%rip), %rax
	leaq	.LC15(%rip), %rsi
	punpcklqdq	%xmm6, %xmm0
	movq	%rax, %xmm7
	leaq	.LC18(%rip), %rax
	movaps	%xmm0, 192(%rsp)
	movq	%rsi, %xmm0
	leaq	.LC17(%rip), %rsi
	movq	%rax, %xmm1
	punpcklqdq	%xmm7, %xmm0
	leaq	.LC20(%rip), %rax
	leaq	280(%rsp), %r15
	movaps	%xmm0, 208(%rsp)
	movq	%rsi, %xmm0
	leaq	.LC19(%rip), %rsi
	movq	%rax, %xmm2
	punpcklqdq	%xmm1, %xmm0
	leaq	.LC22(%rip), %rax
	leaq	320(%rsp), %r12
	movaps	%xmm0, 224(%rsp)
	movq	%rsi, %xmm0
	leaq	.LC21(%rip), %rsi
	movq	%rax, %xmm3
	punpcklqdq	%xmm2, %xmm0
	leaq	.LC30(%rip), %rax
	leaq	.LC31(%rip), %r14
	movaps	%xmm0, 240(%rsp)
	movq	%rsi, %xmm0
	punpcklqdq	%xmm3, %xmm0
	movq	%rax, 272(%rsp)
	movaps	%xmm0, 256(%rsp)
	jmp	.L27
	.p2align 4,,10
	.p2align 3
.L26:
	movq	%r12, %r8
	movl	%r9d, %ecx
	movq	%rbp, %rdx
	movq	%r14, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	addq	$8, %rbx
	call	__printf_chk@PLT
	cmpq	%r15, %rbx
	je	.L50
.L27:
	movq	(%rbx), %rbp
	pxor	%xmm0, %xmm0
	movq	%r13, %rdx
	movl	$10, %edi
	movaps	%xmm0, 336(%rsp)
	movq	%rbp, %rsi
	movups	%xmm0, 350(%rsp)
	movq	$45, 320(%rsp)
	movq	$0, 328(%rsp)
	call	inet_pton@PLT
	movl	%eax, %r9d
	cmpl	$1, %eax
	jne	.L26
	movl	$46, %ecx
	movq	%r12, %rdx
	movq	%r13, %rsi
	movl	$10, %edi
	movl	%eax, 28(%rsp)
	call	inet_ntop@PLT
	movl	28(%rsp), %r9d
	jmp	.L26
	.p2align 4,,10
	.p2align 3
.L50:
	movl	$4, %ecx
	leaq	36(%rsp), %rsi
	leaq	284(%rsp), %rdx
	movl	$2, %edi
	movl	$16777343, 36(%rsp)
	leaq	.LC34(%rip), %r13
	call	inet_ntop@PLT
	leaq	.LC32(%rip), %rdi
	cmpq	$1, %rax
	sbbq	%rsi, %rsi
	call	_ZL3sayPKcl
	movq	.LC33(%rip), %rax
	pxor	%xmm0, %xmm0
	movq	%r13, %rsi
	movq	8(%rsp), %rcx
	movq	16(%rsp), %rdx
	movaps	%xmm0, 48(%rsp)
	leaq	.LC35(%rip), %rdi
	movaps	%xmm0, 64(%rsp)
	movaps	%xmm0, 80(%rsp)
	movq	$0, 40(%rsp)
	movq	%rax, 52(%rsp)
	call	getaddrinfo@PLT
	movl	$2, %edi
	leaq	.LC36(%rip), %rsi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	40(%rsp), %r14
	movq	%r14, %rdi
	testq	%r14, %r14
	je	.L28
	leaq	288(%rsp), %rbx
	leaq	.LC37(%rip), %rbp
	.p2align 4,,10
	.p2align 3
.L29:
	subq	$8, %rsp
	.cfi_def_cfa_offset 472
	movl	16(%r14), %esi
	movq	24(%r14), %rdi
	movq	%rbx, %r8
	pushq	$3
	.cfi_def_cfa_offset 480
	movl	$32, %r9d
	movl	$64, %ecx
	movq	%r12, %rdx
	call	getnameinfo@PLT
	popq	%rdx
	.cfi_def_cfa_offset 472
	movl	12(%r14), %r8d
	movq	%rbp, %rsi
	popq	%rcx
	.cfi_def_cfa_offset 464
	movl	4(%r14), %edx
	movl	$2, %edi
	movq	%r12, %r9
	movl	8(%r14), %ecx
	pushq	%rax
	.cfi_def_cfa_offset 472
	xorl	%eax, %eax
	pushq	%rbx
	.cfi_def_cfa_offset 480
	call	__printf_chk@PLT
	movq	40(%r14), %r14
	popq	%rsi
	.cfi_def_cfa_offset 472
	popq	%rdi
	.cfi_def_cfa_offset 464
	testq	%r14, %r14
	jne	.L29
	movq	40(%rsp), %rdi
.L28:
	call	freeaddrinfo@PLT
	movq	16(%rsp), %rbx
	movq	%r13, %rsi
	movq	8(%rsp), %r15
	leaq	.LC39(%rip), %rdi
	movl	$0, 56(%rsp)
	movq	$4, 48(%rsp)
	movq	%rbx, %rdx
	movq	%r15, %rcx
	call	getaddrinfo@PLT
	movl	%eax, %edi
	call	gai_strerror@PLT
	movq	%rax, %rdi
	call	puts@PLT
	movq	%rbx, %rdx
	movq	%r15, %rcx
	leaq	.LC40(%rip), %rsi
	leaq	.LC41(%rip), %rdi
	call	getaddrinfo@PLT
	movl	$2, %edi
	leaq	.LC42(%rip), %rsi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	40(%rsp), %rbx
	movq	%rbx, %rdi
	testq	%rbx, %rbx
	je	.L30
	leaq	.LC43(%rip), %rbp
	.p2align 4,,10
	.p2align 3
.L31:
	movl	8(%rbx), %ecx
	movl	4(%rbx), %edx
	movq	%rbp, %rsi
	movl	$2, %edi
	movl	16(%rbx), %r9d
	movl	12(%rbx), %r8d
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	40(%rbx), %rbx
	testq	%rbx, %rbx
	jne	.L31
	movq	40(%rsp), %rdi
.L30:
	call	freeaddrinfo@PLT
	movq	8(%rsp), %rcx
	xorl	%edi, %edi
	movq	16(%rsp), %rdx
	leaq	.LC44(%rip), %rsi
	movl	$1, 48(%rsp)
	movl	$1, 56(%rsp)
	call	getaddrinfo@PLT
	movq	40(%rsp), %rbp
	movq	%rbp, %rdi
	testq	%rbp, %rbp
	je	.L32
	leaq	.LC45(%rip), %rbx
	.p2align 4,,10
	.p2align 3
.L33:
	movq	24(%rbp), %rax
	movl	4(%rbp), %edx
	movq	%rbx, %rsi
	movl	$2, %edi
	movzwl	2(%rax), %ecx
	xorl	%eax, %eax
	rolw	$8, %cx
	movzwl	%cx, %ecx
	call	__printf_chk@PLT
	movq	40(%rbp), %rbp
	testq	%rbp, %rbp
	jne	.L33
	movq	40(%rsp), %rdi
.L32:
	call	freeaddrinfo@PLT
	movq	8(%rsp), %rcx
	xorl	%esi, %esi
	xorl	%edi, %edi
	movq	16(%rsp), %rdx
	call	getaddrinfo@PLT
	movl	%eax, %edi
	call	gai_strerror@PLT
	movq	%rax, %rdi
	call	puts@PLT
	leaq	.LC46(%rip), %rdi
	call	gethostbyname@PLT
	leaq	.LC47(%rip), %rsi
	movl	$2, %edi
	movl	16(%rax), %ecx
	movq	(%rax), %rdx
	movl	20(%rax), %r8d
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	392(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L51
	addq	$408, %rsp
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
.L51:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE115:
	.size	_ZL5namesv, .-_ZL5namesv
	.section	.rodata.str1.1
.LC50:
	.string	"pair"
.LC52:
	.string	"sendmsg"
.LC53:
	.string	"recvmsg"
.LC54:
	.string	"rights %d %c\n"
.LC55:
	.string	"through"
.LC56:
	.string	"pipe"
.LC57:
	.string	"closed"
.LC58:
	.string	"peer %d\n"
.LC59:
	.string	"socket %d\n"
.LC60:
	.string	"seek"
.LC61:
	.string	"end"
.LC62:
	.string	"/tmp/lasm-socket-%d"
.LC63:
	.string	"bind"
.LC64:
	.string	"file %d\n"
.LC65:
	.string	"too early"
.LC66:
	.string	"connect"
.LC67:
	.string	"over a file"
.LC68:
	.string	"select"
.LC69:
	.string	"read"
.LC70:
	.string	"in use"
.LC71:
	.string	"unlinked"
.LC72:
	.string	"packets"
.LC73:
	.string	"first"
.LC74:
	.string	"second"
.LC75:
	.string	"one"
.LC76:
	.string	"two"
	.text
	.p2align 4
	.type	_ZL6unixesv, @function
_ZL6unixesv:
.LFB113:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	xorl	%edx, %edx
	movl	$1, %esi
	movl	$1, %edi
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
	subq	$600, %rsp
	.cfi_def_cfa_offset 656
	movq	%fs:40, %rax
	movq	%rax, 584(%rsp)
	xorl	%eax, %eax
	leaq	112(%rsp), %r15
	leaq	48(%rsp), %rbx
	movq	%r15, %rcx
	call	socketpair@PLT
	leaq	.LC50(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	leaq	120(%rsp), %rdi
	call	pipe@PLT
	leaq	15(%rsp), %rax
	pxor	%xmm0, %xmm0
	xorl	%edx, %edx
	movq	%rax, 32(%rsp)
	leaq	32(%rsp), %rax
	movl	112(%rsp), %edi
	movq	%rbx, %rsi
	movq	%rax, 64(%rsp)
	leaq	512(%rsp), %rax
	movq	%rax, 80(%rsp)
	movq	.LC51(%rip), %rax
	movaps	%xmm0, 544(%rsp)
	movq	%rax, 520(%rsp)
	movl	124(%rsp), %eax
	movaps	%xmm0, 560(%rsp)
	pxor	%xmm0, %xmm0
	movaps	%xmm0, 48(%rsp)
	movq	$0, 528(%rsp)
	movb	$70, 15(%rsp)
	movq	$1, 40(%rsp)
	movq	$0, 96(%rsp)
	movq	$1, 72(%rsp)
	movq	$24, 88(%rsp)
	movq	$20, 512(%rsp)
	movl	%eax, 528(%rsp)
	call	sendmsg@PLT
	leaq	.LC52(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	124(%rsp), %edi
	call	close@PLT
	movl	116(%rsp), %edi
	pxor	%xmm0, %xmm0
	xorl	%edx, %edx
	movq	%rbx, %rsi
	movaps	%xmm0, 512(%rsp)
	movq	$0, 528(%rsp)
	movq	$24, 88(%rsp)
	call	recvmsg@PLT
	leaq	.LC53(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	cmpq	$15, 88(%rsp)
	ja	.L53
	movsbl	15(%rsp), %ecx
	orl	$-1, %ebx
	xorl	%edx, %edx
.L54:
	movzbl	%dl, %edx
	leaq	.LC54(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	$7, %edx
	leaq	.LC55(%rip), %rsi
	movl	%ebx, %edi
	call	write@PLT
	movl	%ebx, %edi
	leaq	544(%rsp), %rbx
	leaq	368(%rsp), %r13
	call	close@PLT
	movl	120(%rsp), %edi
	movl	$32, %edx
	movq	%rbx, %rsi
	leaq	130(%rsp), %r14
	leaq	128(%rsp), %r12
	call	read@PLT
	leaq	.LC56(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	120(%rsp), %edi
	movl	$32, %edx
	movq	%rbx, %rsi
	call	read@PLT
	leaq	.LC57(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	112(%rsp), %edi
	leaq	16(%rsp), %r8
	leaq	20(%rsp), %rcx
	movl	$17, %edx
	movl	$1, %esi
	movl	$12, 16(%rsp)
	call	getsockopt@PLT
	movl	20(%rsp), %ebp
	call	getpid@PLT
	xorl	%edx, %edx
	movl	$2, %edi
	leaq	.LC58(%rip), %rsi
	cmpl	%eax, %ebp
	sete	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	112(%rsp), %edi
	movq	%r13, %rsi
	call	fstat@PLT
	movl	392(%rsp), %eax
	xorl	%edx, %edx
	leaq	.LC59(%rip), %rsi
	movl	$2, %edi
	andl	$61440, %eax
	cmpl	$49152, %eax
	sete	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	112(%rsp), %edi
	xorl	%edx, %edx
	xorl	%esi, %esi
	call	lseek@PLT
	leaq	.LC60(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	112(%rsp), %edi
	call	close@PLT
	movl	116(%rsp), %edi
	movl	$1, %edx
	movq	%rbx, %rsi
	call	read@PLT
	leaq	.LC61(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	116(%rsp), %edi
	call	close@PLT
	xorl	%r10d, %r10d
	movl	$12, %ecx
	leaq	136(%rsp), %rdi
	movq	$0, 130(%rsp)
	movq	%r10, %rax
	movq	$0, 230(%rsp)
	rep stosq
	movl	$1, %eax
	movw	%ax, 128(%rsp)
	call	getpid@PLT
	leaq	.LC62(%rip), %r8
	movl	$108, %ecx
	movq	%r14, %rdi
	movl	%eax, %r9d
	movl	$2, %edx
	movl	$108, %esi
	xorl	%eax, %eax
	call	__snprintf_chk@PLT
	xorl	%edx, %edx
	movl	$1, %esi
	movl	$1, %edi
	call	socket@PLT
	movl	$110, %edx
	movq	%r12, %rsi
	movl	%eax, %edi
	movl	%eax, %ebp
	call	bind@PLT
	leaq	.LC63(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movq	%r13, %rsi
	movq	%r14, %rdi
	call	stat@PLT
	movl	392(%rsp), %eax
	xorl	%edx, %edx
	leaq	.LC64(%rip), %rsi
	movl	$2, %edi
	andl	$61440, %eax
	cmpl	$49152, %eax
	sete	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%edx, %edx
	movl	$1, %esi
	movl	$1, %edi
	call	socket@PLT
	movl	$110, %edx
	movq	%r12, %rsi
	movl	%eax, %edi
	movl	%eax, %r13d
	call	connect@PLT
	leaq	.LC65(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movl	%ebp, %edi
	movl	$5, %esi
	call	listen@PLT
	movl	$110, %edx
	movl	%r13d, %edi
	movq	%r12, %rsi
	call	connect@PLT
	leaq	.LC66(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	xorl	%edx, %edx
	xorl	%esi, %esi
	movl	%ebp, %edi
	call	accept@PLT
	movl	$11, %edx
	leaq	.LC67(%rip), %rsi
	movl	%r13d, %edi
	leaq	240(%rsp), %r13
	movl	%eax, %ebp
	call	write@PLT
	xorl	%eax, %eax
	movl	$16, %ecx
	movq	%r13, %rdi
	rep stosq
	movslq	%ebp, %rdi
	call	__fdelt_chk@PLT
	movl	%ebp, %ecx
	xorl	%r8d, %r8d
	leal	1(%rbp), %edi
	movq	%rax, %rdx
	movl	$1, %eax
	movq	%r13, %rsi
	salq	%cl, %rax
	xorl	%ecx, %ecx
	orq	%rax, 240(%rsp,%rdx,8)
	xorl	%edx, %edx
	call	select@PLT
	leaq	.LC68(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movl	$32, %edx
	movl	%ebp, %edi
	movq	%rbx, %rsi
	call	read@PLT
	leaq	.LC69(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%edx, %edx
	movl	$1, %esi
	movl	$1, %edi
	call	socket@PLT
	movl	$110, %edx
	movq	%r12, %rsi
	movl	%eax, %edi
	movl	%eax, %ebp
	call	bind@PLT
	leaq	.LC70(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movq	%r14, %rdi
	call	unlink@PLT
	movl	$110, %edx
	movq	%r12, %rsi
	movl	%ebp, %edi
	call	connect@PLT
	leaq	.LC71(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movq	%r15, %rcx
	xorl	%edx, %edx
	movl	$5, %esi
	movl	$1, %edi
	call	socketpair@PLT
	leaq	.LC72(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movl	112(%rsp), %edi
	xorl	%ecx, %ecx
	movl	$5, %edx
	leaq	.LC73(%rip), %rsi
	call	send@PLT
	movl	112(%rsp), %edi
	xorl	%ecx, %ecx
	movl	$6, %edx
	leaq	.LC74(%rip), %rsi
	call	send@PLT
	movl	116(%rsp), %edi
	xorl	%ecx, %ecx
	movl	$32, %edx
	movq	%rbx, %rsi
	call	recv@PLT
	leaq	.LC75(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	116(%rsp), %edi
	xorl	%ecx, %ecx
	movq	%rbx, %rsi
	movl	$32, %edx
	call	recv@PLT
	leaq	.LC76(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movq	584(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L58
	addq	$600, %rsp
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
.L53:
	.cfi_restore_state
	movq	80(%rsp), %rax
	movsbl	15(%rsp), %ecx
	testq	%rax, %rax
	je	.L56
	cmpl	$1, 12(%rax)
	movl	16(%rax), %ebx
	sete	%dl
	jmp	.L54
.L56:
	orl	$-1, %ebx
	xorl	%edx, %edx
	jmp	.L54
.L58:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE113:
	.size	_ZL6unixesv, .-_ZL6unixesv
	.section	.rodata.str1.1
.LC77:
	.string	"listen"
.LC78:
	.string	"named %d %s %d\n"
.LC79:
	.string	"r+"
.LC80:
	.string	"hello"
.LC81:
	.string	"GET /%s\n"
.LC82:
	.string	"child: %s"
.LC83:
	.string	"from %s %d\n"
.LC84:
	.string	"server: %ld %s"
.LC85:
	.string	"one\ntwo\n"
.LC86:
	.string	"shutdown %d left %d\n"
.LC87:
	.string	"refused"
.LC88:
	.string	"nobody"
.LC89:
	.string	"taken"
.LC90:
	.string	"under way"
.LC91:
	.string	"poll %d %x %x\n"
.LC92:
	.string	"error %d\n"
.LC93:
	.string	"nothing yet"
.LC94:
	.string	"cloexec %d\n"
.LC96:
	.string	"too late"
.LC97:
	.string	"abcdef"
.LC98:
	.string	"peek"
.LC99:
	.string	"whole"
.LC100:
	.string	"%.6s\n"
.LC102:
	.string	"poll %d"
.LC103:
	.string	" %x\n"
.LC104:
	.string	"x"
.LC105:
	.string	"broken"
.LC106:
	.string	"kind %d listens %d\n"
.LC107:
	.string	"no delay %d\n"
.LC108:
	.string	"ping!"
.LC109:
	.string	"sendto"
.LC110:
	.string	""
.LC111:
	.string	"empty"
.LC112:
	.string	"cut"
.LC113:
	.string	"%s from %s\n"
.LC114:
	.string	"none"
.LC115:
	.string	"pong"
.LC116:
	.string	"reply"
.LC117:
	.string	"got"
.LC118:
	.string	"unconnected"
.LC119:
	.string	"xyz"
.LC120:
	.string	"send"
.LC121:
	.string	"gone"
.LC122:
	.string	"/dev/null"
.LC123:
	.string	"no socket"
.LC124:
	.string	"family"
.LC125:
	.string	"protocol"
.LC126:
	.string	"bad number"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB116:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	xorl	%ecx, %ecx
	xorl	%esi, %esi
	movl	$1, %edx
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
	subq	$200, %rsp
	.cfi_def_cfa_offset 256
	movq	stdout(%rip), %rdi
	movq	%fs:40, %rax
	movq	%rax, 184(%rsp)
	xorl	%eax, %eax
	leaq	80(%rsp), %rbx
	call	setvbuf@PLT
	xorl	%edx, %edx
	movl	$1, %esi
	movl	$2, %edi
	call	socket@PLT
	movl	$4, %r8d
	movl	$2, %edx
	movl	$1, %esi
	movl	%eax, %ebp
	leaq	56(%rsp), %rax
	movl	$1, 56(%rsp)
	movq	%rax, %rcx
	movl	%ebp, %edi
	movq	%rax, 8(%rsp)
	call	setsockopt@PLT
	movl	$16, %edx
	movq	%rbx, %rsi
	movl	%ebp, %edi
	movabsq	$72058139498774530, %rax
	movq	$0, 88(%rsp)
	movq	%rax, 80(%rsp)
	call	bind@PLT
	leaq	.LC63(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movl	$4, %esi
	movl	%ebp, %edi
	call	listen@PLT
	leaq	.LC77(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	leaq	60(%rsp), %rax
	movq	%rbx, %rsi
	movl	%ebp, %edi
	movq	%rax, %rdx
	movl	$16, 60(%rsp)
	movq	%rax, 24(%rsp)
	call	getsockname@PLT
	movl	84(%rsp), %edi
	movl	60(%rsp), %r12d
	call	inet_ntoa@PLT
	xorl	%edx, %edx
	cmpw	$0, 82(%rsp)
	movl	%r12d, %r8d
	setne	%dl
	movq	%rax, %rcx
	movl	$2, %edi
	xorl	%eax, %eax
	leaq	.LC78(%rip), %rsi
	call	__printf_chk@PLT
	call	fork@PLT
	testl	%eax, %eax
	jne	.L60
	xorl	%edx, %edx
	movl	$1, %esi
	movl	$2, %edi
	call	socket@PLT
	movl	$16, %edx
	movq	%rbx, %rsi
	movl	%eax, %edi
	movl	%eax, %ebp
	call	connect@PLT
	testl	%eax, %eax
	jne	.L70
	movl	%ebp, %edi
	leaq	.LC79(%rip), %rsi
	leaq	112(%rsp), %rbx
	call	fdopen@PLT
	leaq	.LC80(%rip), %rcx
	leaq	.LC81(%rip), %rdx
	movl	$2, %esi
	movq	%rax, %rdi
	movq	%rax, %rbp
	leaq	.LC82(%rip), %r12
	xorl	%eax, %eax
	call	__fprintf_chk@PLT
	movq	%rbp, %rdi
	call	fflush@PLT
	jmp	.L63
	.p2align 4,,10
	.p2align 3
.L64:
	movq	%rbx, %rdx
	movq	%r12, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
.L63:
	movq	%rbp, %rdx
	movl	$64, %esi
	movq	%rbx, %rdi
	call	fgets@PLT
	testq	%rax, %rax
	jne	.L64
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	movq	184(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L69
	movl	$7, %edi
	call	_exit@PLT
.L60:
	movq	24(%rsp), %rdx
	movl	%eax, %r15d
	leaq	96(%rsp), %rax
	movl	%ebp, %edi
	movq	%rax, %rsi
	movl	$16, 60(%rsp)
	xorl	%r12d, %r12d
	movq	%rax, 16(%rsp)
	call	accept@PLT
	movl	100(%rsp), %edi
	cmpw	$0, 98(%rsp)
	setne	%r12b
	movl	%eax, %r13d
	call	inet_ntoa@PLT
	movl	%r12d, %ecx
	movl	$2, %edi
	leaq	.LC83(%rip), %rsi
	movq	%rax, %rdx
	xorl	%eax, %eax
	leaq	112(%rsp), %r12
	call	__printf_chk@PLT
	xorl	%eax, %eax
	leaq	112(%rsp), %rdi
	movq	%r12, %rsi
	movl	$16, %ecx
	movl	$63, %edx
	rep stosl
	movl	%r13d, %edi
	call	read@PLT
	movq	%r12, %rcx
	movl	$2, %edi
	leaq	.LC84(%rip), %rsi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	$8, %edx
	movl	%r13d, %edi
	leaq	.LC85(%rip), %rsi
	call	write@PLT
	movl	%r13d, %edi
	movl	$1, %esi
	call	shutdown@PLT
	leaq	64(%rsp), %rdi
	xorl	%edx, %edx
	movq	%rdi, %rsi
	movq	%rdi, 32(%rsp)
	movl	%r15d, %edi
	movl	%eax, %r14d
	call	waitpid@PLT
	movl	64(%rsp), %ecx
	movl	%r14d, %edx
	xorl	%eax, %eax
	leaq	.LC86(%rip), %rsi
	movl	$2, %edi
	leaq	48(%rsp), %r15
	movzbl	%ch, %ecx
	call	__printf_chk@PLT
	movl	$64, %edx
	movl	%r13d, %edi
	movq	%r12, %rsi
	call	read@PLT
	leaq	.LC61(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	%r13d, %edi
	call	close@PLT
	movl	%ebp, %edi
	call	close@PLT
	xorl	%edx, %edx
	movl	$1, %esi
	movl	$2, %edi
	call	socket@PLT
	movl	$16, %edx
	movq	%rbx, %rsi
	movl	%eax, %edi
	movl	%eax, %ebp
	call	connect@PLT
	leaq	.LC87(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movl	%ebp, %edi
	call	close@PLT
	xorl	%edx, %edx
	movl	$2049, %esi
	movl	$2, %edi
	call	socket@PLT
	movl	$16, %edx
	movq	%rbx, %rsi
	movabsq	$72058139498774530, %r11
	movl	%eax, %ebp
	xorl	%eax, %eax
	movq	%r11, 80(%rsp)
	movl	%ebp, %edi
	movq	%rax, 88(%rsp)
	call	bind@PLT
	movl	%ebp, %edi
	movl	$1, %esi
	call	listen@PLT
	movq	%r15, %rdx
	movq	%rbx, %rsi
	movl	%ebp, %edi
	movl	$16, 48(%rsp)
	call	getsockname@PLT
	xorl	%edx, %edx
	xorl	%esi, %esi
	movl	%ebp, %edi
	call	accept@PLT
	leaq	.LC88(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	xorl	%edx, %edx
	movl	$1, %esi
	movl	$2, %edi
	call	socket@PLT
	movl	$16, %edx
	movq	%rbx, %rsi
	movl	%eax, %edi
	movl	%eax, %r13d
	call	bind@PLT
	leaq	.LC89(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movl	%r13d, %edi
	call	close@PLT
	xorl	%edx, %edx
	movl	$2049, %esi
	movl	$2, %edi
	call	socket@PLT
	movl	$16, %edx
	movq	%rbx, %rsi
	movl	%eax, %edi
	movl	%eax, %r14d
	call	connect@PLT
	leaq	.LC90(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movq	16(%rsp), %rdi
	movl	$1000, %edx
	movabsq	$21474836480, %r9
	movl	$2, %esi
	movq	%r9, 104(%rsp)
	movl	%ebp, 96(%rsp)
	movl	%r14d, 104(%rsp)
	movl	$1, 100(%rsp)
	call	poll@PLT
	movswl	102(%rsp), %ecx
	movswl	110(%rsp), %r8d
	leaq	.LC91(%rip), %rsi
	movl	%eax, %edx
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	leaq	52(%rsp), %r10
	movq	%r15, %r8
	movl	%r14d, %edi
	movq	%r10, %rcx
	movl	$4, %edx
	movl	$1, %esi
	movq	%r10, 40(%rsp)
	movl	$-1, 52(%rsp)
	movl	$4, 48(%rsp)
	call	getsockopt@PLT
	movl	52(%rsp), %edx
	movl	$2, %edi
	xorl	%eax, %eax
	leaq	.LC92(%rip), %rsi
	call	__printf_chk@PLT
	xorl	%edx, %edx
	xorl	%esi, %esi
	movl	%ebp, %edi
	movl	$524288, %ecx
	call	accept4@PLT
	movq	40(%rsp), %rsi
	xorl	%ecx, %ecx
	movl	%r14d, %edi
	movl	$4, %edx
	movl	%eax, %r13d
	call	recv@PLT
	leaq	.LC93(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	%r13d, %edi
	movl	$1, %esi
	xorl	%eax, %eax
	call	fcntl@PLT
	leaq	.LC94(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movdqa	.LC95(%rip), %xmm0
	movq	32(%rsp), %rcx
	movl	%r13d, %edi
	movl	$16, %r8d
	movl	$20, %edx
	movl	$1, %esi
	movaps	%xmm0, 64(%rsp)
	call	setsockopt@PLT
	movq	40(%rsp), %rsi
	xorl	%ecx, %ecx
	movl	%r13d, %edi
	movl	$4, %edx
	call	recv@PLT
	leaq	.LC96(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%ecx, %ecx
	movl	%r14d, %edi
	movl	$6, %edx
	leaq	.LC97(%rip), %rsi
	call	send@PLT
	movl	$2, %ecx
	movl	%r13d, %edi
	movq	%r12, %rsi
	movl	$3, %edx
	call	recv@PLT
	leaq	.LC98(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	$256, %ecx
	movl	%r13d, %edi
	movq	%r12, %rsi
	movl	$6, %edx
	call	recv@PLT
	leaq	.LC99(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movq	%r12, %rdx
	movl	$2, %edi
	xorl	%eax, %eax
	leaq	.LC100(%rip), %rsi
	call	__printf_chk@PLT
	movl	%r14d, %edi
	leaq	.LC104(%rip), %r14
	call	close@PLT
	movq	16(%rsp), %rdi
	xorl	%edx, %edx
	movl	$1, %esi
	movl	%r13d, 96(%rsp)
	movl	$8193, 100(%rsp)
	call	poll@PLT
	leaq	.LC102(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movswl	102(%rsp), %edx
	leaq	.LC103(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	movl	$1, %esi
	movl	$13, %edi
	call	signal@PLT
	xorl	%ecx, %ecx
	movl	$1, %edx
	movq	%r14, %rsi
	movl	%r13d, %edi
	call	send@PLT
	movl	$10000, %edi
	call	usleep@PLT
	movl	$16384, %ecx
	movl	%r13d, %edi
	movq	%r14, %rsi
	movl	$1, %edx
	call	send@PLT
	leaq	.LC105(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movq	8(%rsp), %rcx
	movq	%r15, %r8
	movl	%ebp, %edi
	movl	$3, %edx
	movl	$1, %esi
	movl	$4, 48(%rsp)
	call	getsockopt@PLT
	movq	24(%rsp), %rcx
	movq	%r15, %r8
	movl	%ebp, %edi
	movl	$30, %edx
	movl	$1, %esi
	call	getsockopt@PLT
	movl	60(%rsp), %ecx
	movl	56(%rsp), %edx
	xorl	%eax, %eax
	leaq	.LC106(%rip), %rsi
	movl	$2, %edi
	call	__printf_chk@PLT
	movq	8(%rsp), %rcx
	movl	%ebp, %edi
	movl	$4, %r8d
	movl	$1, %edx
	movl	$6, %esi
	call	setsockopt@PLT
	movq	8(%rsp), %rcx
	movq	%r15, %r8
	movl	%ebp, %edi
	movl	$1, %edx
	movl	$6, %esi
	leaq	.LC111(%rip), %r15
	call	getsockopt@PLT
	xorl	%edx, %edx
	cmpl	$0, 56(%rsp)
	leaq	.LC107(%rip), %rsi
	setne	%dl
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	%r13d, %edi
	call	close@PLT
	movl	%ebp, %edi
	call	close@PLT
	xorl	%edx, %edx
	movl	$2, %esi
	movl	$2, %edi
	call	socket@PLT
	xorl	%edx, %edx
	movl	$2, %esi
	movl	$2, %edi
	movl	%eax, %r13d
	call	socket@PLT
	xorl	%edx, %edx
	movq	%rbx, %rsi
	movl	%r13d, %edi
	movabsq	$72058139498774530, %r11
	movq	%rdx, 88(%rsp)
	movl	$16, %edx
	movl	%eax, %ebp
	movq	%r11, 80(%rsp)
	call	bind@PLT
	movq	32(%rsp), %rdx
	movq	%rbx, %rsi
	movl	%r13d, %edi
	movl	$16, 64(%rsp)
	call	getsockname@PLT
	movq	%rbx, %r8
	xorl	%ecx, %ecx
	movl	$16, %r9d
	movl	$5, %edx
	leaq	.LC108(%rip), %rsi
	movl	%ebp, %edi
	call	sendto@PLT
	leaq	.LC109(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movq	%rbx, %r8
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	movl	$16, %r9d
	leaq	.LC110(%rip), %rsi
	movl	%ebp, %edi
	call	sendto@PLT
	movq	%r15, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movq	32(%rsp), %r9
	movq	16(%rsp), %r8
	pxor	%xmm0, %xmm0
	movl	$32, %ecx
	movl	$3, %edx
	movq	%r12, %rsi
	movl	%r13d, %edi
	movaps	%xmm0, 112(%rsp)
	movl	$16, 64(%rsp)
	call	recvfrom@PLT
	leaq	.LC112(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	100(%rsp), %edi
	call	inet_ntoa@PLT
	movq	%r12, %rdx
	movl	$2, %edi
	leaq	.LC113(%rip), %rsi
	movq	%rax, %rcx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%ecx, %ecx
	movl	$16, %edx
	movq	%r12, %rsi
	movl	%r13d, %edi
	call	recv@PLT
	movq	%r15, %rdi
	leaq	.LC117(%rip), %r15
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	$64, %ecx
	movq	%r12, %rsi
	movl	%r13d, %edi
	movl	$16, %edx
	call	recv@PLT
	leaq	.LC114(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	64(%rsp), %r9d
	xorl	%ecx, %ecx
	movl	%r13d, %edi
	movq	16(%rsp), %r8
	movl	$4, %edx
	leaq	.LC115(%rip), %rsi
	call	sendto@PLT
	leaq	.LC116(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	$16, %edx
	movq	%r12, %rsi
	movl	%ebp, %edi
	call	read@PLT
	movq	%r15, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%ecx, %ecx
	movl	$1, %edx
	movq	%r14, %rsi
	movl	%ebp, %edi
	call	send@PLT
	leaq	.LC118(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	$16, %edx
	movq	%rbx, %rsi
	movl	%ebp, %edi
	call	connect@PLT
	leaq	.LC66(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	xorl	%ecx, %ecx
	movl	$3, %edx
	movl	%ebp, %edi
	leaq	.LC119(%rip), %rsi
	call	send@PLT
	leaq	.LC120(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%ecx, %ecx
	movl	$16, %edx
	movq	%r12, %rsi
	movl	%r13d, %edi
	call	recv@PLT
	movq	%r15, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	%r13d, %edi
	call	close@PLT
	xorl	%ecx, %ecx
	movl	$1, %edx
	movq	%r14, %rsi
	movl	%ebp, %edi
	call	send@PLT
	xorl	%ecx, %ecx
	movl	$1, %edx
	movq	%r14, %rsi
	movl	%ebp, %edi
	call	send@PLT
	leaq	.LC121(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	%ebp, %edi
	call	close@PLT
	call	_ZL6unixesv
	call	_ZL4muchv
	call	_ZL5namesv
	movl	$2, %esi
	leaq	.LC122(%rip), %rdi
	xorl	%eax, %eax
	call	open@PLT
	movl	$1, %esi
	movl	%eax, %edi
	call	listen@PLT
	leaq	.LC123(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	xorl	%edx, %edx
	movl	$1, %esi
	movl	$77, %edi
	call	socket@PLT
	leaq	.LC124(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movl	$17, %edx
	movl	$1, %esi
	movl	$2, %edi
	call	socket@PLT
	leaq	.LC125(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	xorl	%edx, %edx
	movl	$1, %esi
	movl	$2, %edi
	call	socket@PLT
	xorl	%edx, %edx
	xorl	%esi, %esi
	movl	$99, %edi
	movl	%eax, %ebx
	call	connect@PLT
	leaq	.LC126(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movl	%ebx, %edi
	call	close@PLT
	movq	184(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L69
	addq	$200, %rsp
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
.L70:
	.cfi_restore_state
	movq	184(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L69
	movl	$1, %edi
	call	_exit@PLT
.L69:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE116:
	.size	main, .-main
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	0
	.long	1
	.align 8
.LC1:
	.long	8
	.long	8
	.align 8
.LC2:
	.long	2
	.long	2
	.align 8
.LC3:
	.long	4
	.long	4
	.align 8
.LC4:
	.long	6
	.long	6
	.align 8
.LC5:
	.value	255
	.value	255
	.value	255
	.value	255
	.align 8
.LC33:
	.long	2
	.long	1
	.align 8
.LC51:
	.long	1
	.long	1
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC95:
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
