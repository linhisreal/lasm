# exit: 0
	.file	"raw_more.cpp"
	.text
	.p2align 4
	.type	_ZL4notei, @function
_ZL4notei:
.LFB86:
	.cfi_startproc
	endbr64
	movl	%edi, _ZL4came(%rip)
	ret
	.cfi_endproc
.LFE86:
	.size	_ZL4notei, .-_ZL4notei
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%s: error %d\n"
.LC1:
	.string	"%s: %ld\n"
	.text
	.p2align 4
	.type	_ZL3sayPKcl, @function
_ZL3sayPKcl:
.LFB85:
	.cfi_startproc
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	testq	%rsi, %rsi
	js	.L6
	movq	%rsi, %rcx
	movq	%rdi, %rdx
	leaq	.LC1(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	jmp	__printf_chk@PLT
.L6:
	.cfi_restore_state
	call	__errno_location@PLT
	movq	%rbx, %rdx
	movl	$2, %edi
	popq	%rbx
	.cfi_def_cfa_offset 8
	movl	(%rax), %ecx
	leaq	.LC0(%rip), %rsi
	xorl	%eax, %eax
	jmp	__printf_chk@PLT
	.cfi_endproc
.LFE85:
	.size	_ZL3sayPKcl, .-_ZL3sayPKcl
	.section	.rodata.str1.1
.LC2:
	.string	"/tmp/lasm_more"
.LC3:
	.string	"plain"
.LC4:
	.string	"mknodat"
.LC5:
	.string	"device"
.LC6:
	.string	"fchownat"
.LC7:
	.string	"gone"
.LC8:
	.string	"0123456789"
.LC9:
	.string	"readahead"
.LC10:
	.string	"fallocate"
.LC11:
	.string	"size %ld\n"
.LC12:
	.string	"preadv"
.LC13:
	.string	"%d %d %.3s %.5s\n"
.LC14:
	.string	"preadv2"
.LC15:
	.string	"%.3s at %ld\n"
.LC16:
	.string	"pwritev2"
.LC17:
	.string	"at %ld\n"
.LC18:
	.string	"user.a"
.LC19:
	.string	"getxattr"
.LC20:
	.string	"flistxattr"
.LC21:
	.string	"openat2 %d\n"
.LC22:
	.string	"openat2"
.LC23:
	.string	"close_range"
.LC24:
	.string	"fcntl"
.LC25:
	.string	"fchmodat2"
.LC26:
	.string	"mode %o\n"
.LC29:
	.string	"utimes"
.LC30:
	.string	"times %ld %ld %ld\n"
.LC31:
	.string	"futimesat"
.LC32:
	.string	"now %d\n"
.LC33:
	.string	"."
.LC34:
	.string	"getdents %d %d\n"
	.text
	.p2align 4
	.type	_ZL5filesv, @function
_ZL5filesv:
.LFB91:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movl	$448, %esi
	leaq	.LC2(%rip), %rdi
	leaq	.LC7(%rip), %r15
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	leaq	.LC3(%rip), %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	leaq	.LC9(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	leaq	.LC4(%rip), %rbx
	subq	$840, %rsp
	.cfi_def_cfa_offset 896
	movq	%fs:40, %rax
	movq	%rax, 824(%rsp)
	xorl	%eax, %eax
	leaq	128(%rsp), %r13
	leaq	284(%rsp), %r14
	call	mkdir@PLT
	leaq	.LC2(%rip), %rdi
	call	chdir@PLT
	xorl	%r8d, %r8d
	movl	$33152, %ecx
	movq	%r12, %rdx
	movl	$-100, %esi
	movl	$259, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	movq	%rbx, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%r8d, %r8d
	movl	$33152, %ecx
	movq	%r12, %rdx
	movl	$-100, %esi
	movl	$259, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	movq	%rbx, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	$259, %r8d
	movl	$8576, %ecx
	xorl	%eax, %eax
	leaq	.LC5(%rip), %rdx
	movl	$-100, %esi
	movl	$259, %edi
	call	syscall@PLT
	movq	%rbx, %rdi
	leaq	.LC6(%rip), %rbx
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	call	getuid@PLT
	xorl	%r9d, %r9d
	movq	%r12, %rdx
	movl	$-100, %esi
	movl	%eax, %ecx
	movl	$-1, %r8d
	movl	$260, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	movq	%rbx, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	xorl	%ecx, %ecx
	movq	%r12, %rdx
	movl	$-100, %esi
	movl	$260, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	movq	%rbx, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%r9d, %r9d
	movl	$-1, %r8d
	xorl	%eax, %eax
	movl	$-1, %ecx
	movq	%r15, %rdx
	movl	$-100, %esi
	movl	$260, %edi
	call	syscall@PLT
	movq	%rbx, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	$2, %esi
	movq	%r12, %rdi
	xorl	%eax, %eax
	call	open@PLT
	movl	$10, %edx
	leaq	.LC8(%rip), %rsi
	movl	%eax, %ebx
	movl	%eax, %edi
	call	write@PLT
	xorl	%edx, %edx
	movl	$4, %ecx
	movl	%ebx, %esi
	movl	$187, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%edx, %edx
	movl	$4, %ecx
	xorl	%eax, %eax
	movl	$99, %esi
	movl	$187, %edi
	call	syscall@PLT
	movq	%rbp, %rdi
	leaq	.LC10(%rip), %rbp
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%ecx, %ecx
	movl	$20, %r8d
	xorl	%edx, %edx
	movl	%ebx, %esi
	movl	$285, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	%ebx, %edi
	movq	%r13, %rsi
	call	fstat@PLT
	movq	176(%rsp), %rdx
	leaq	.LC11(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	movl	$3, %r8d
	movl	%ebx, %esi
	xorl	%eax, %eax
	movl	$2, %ecx
	movl	$3, %edx
	movl	$285, %edi
	call	syscall@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%ecx, %ecx
	movl	$50, %r8d
	movl	%ebx, %esi
	movl	$1, %edx
	movl	$285, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%ecx, %ecx
	movl	$5, %r8d
	movl	%ebx, %esi
	movl	$2, %edx
	movl	$285, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%r8d, %r8d
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	movl	%ebx, %esi
	movl	$285, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	movq	%rbp, %rdi
	leaq	64(%rsp), %rbp
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%r9d, %r9d
	movq	%rbp, %rdx
	movl	$2, %ecx
	leaq	288(%rsp), %rax
	movl	$1, %r8d
	movl	%ebx, %esi
	movl	$295, %edi
	movq	%rax, 80(%rsp)
	xorl	%eax, %eax
	movl	$0, 284(%rsp)
	movq	$0, 288(%rsp)
	movq	$3, 72(%rsp)
	movq	$5, 88(%rsp)
	movq	%r14, 64(%rsp)
	call	syscall@PLT
	leaq	.LC12(%rip), %r11
	movq	%r11, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movsbl	285(%rsp), %ecx
	xorl	%eax, %eax
	movsbl	284(%rsp), %edx
	leaq	289(%rsp), %r9
	leaq	286(%rsp), %r8
	movl	$2, %edi
	leaq	.LC13(%rip), %rsi
	call	__printf_chk@PLT
	movq	$-1, %r9
	movl	%ebx, %esi
	xorl	%eax, %eax
	movq	$-1, %r8
	movl	$2, %ecx
	movq	%rbp, %rdx
	movl	$295, %edi
	call	syscall@PLT
	leaq	.LC12(%rip), %r11
	movq	%r11, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%edx, %edx
	movl	%ebx, %edi
	movl	$6, %esi
	call	lseek@PLT
	subq	$8, %rsp
	.cfi_def_cfa_offset 904
	movl	$1, %ecx
	movl	%ebx, %esi
	pushq	$0
	.cfi_def_cfa_offset 912
	movq	$-1, %r9
	movq	%rbp, %rdx
	xorl	%eax, %eax
	movq	$-1, %r8
	movl	$327, %edi
	call	syscall@PLT
	leaq	.LC14(%rip), %rdi
	movq	%rax, %rsi
	popq	%rax
	.cfi_def_cfa_offset 904
	popq	%rdx
	.cfi_def_cfa_offset 896
	call	_ZL3sayPKcl
	xorl	%esi, %esi
	movl	%ebx, %edi
	movl	$1, %edx
	call	lseek@PLT
	movq	%r14, %rdx
	movl	$2, %edi
	leaq	.LC15(%rip), %rsi
	movq	%rax, %rcx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	subq	$8, %rsp
	.cfi_def_cfa_offset 904
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	movb	$120, 292(%rsp)
	movq	%rbp, %rdx
	movl	%ebx, %esi
	xorl	%eax, %eax
	pushq	$0
	.cfi_def_cfa_offset 912
	movl	$1, %ecx
	movl	$328, %edi
	call	syscall@PLT
	popq	%rcx
	.cfi_def_cfa_offset 904
	popq	%rdi
	.cfi_def_cfa_offset 896
	leaq	.LC16(%rip), %rdi
	movq	%rax, %rsi
	leaq	296(%rsp), %rbp
	call	_ZL3sayPKcl
	xorl	%esi, %esi
	movl	%ebx, %edi
	movl	$1, %edx
	call	lseek@PLT
	leaq	.LC17(%rip), %rsi
	movl	$2, %edi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	$8, %r8d
	movq	%rbp, %rcx
	xorl	%eax, %eax
	leaq	.LC18(%rip), %rdx
	movq	%r15, %rsi
	movl	$191, %edi
	call	syscall@PLT
	leaq	.LC19(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%ecx, %ecx
	movq	%rbp, %rdx
	movl	%ebx, %esi
	movl	$196, %edi
	xorl	%eax, %eax
	leaq	32(%rsp), %rbp
	call	syscall@PLT
	leaq	.LC20(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	pxor	%xmm0, %xmm0
	movq	%rbp, %rcx
	movq	%r12, %rdx
	movl	$24, %r8d
	movl	$-100, %esi
	movl	$437, %edi
	xorl	%eax, %eax
	movaps	%xmm0, 32(%rsp)
	movq	$0, 48(%rsp)
	call	syscall@PLT
	movslq	%ebx, %rdx
	movl	$2, %edi
	leaq	.LC21(%rip), %rsi
	cmpq	%rax, %rdx
	setl	%dl
	xorl	%eax, %eax
	movzbl	%dl, %edx
	call	__printf_chk@PLT
	movl	$8, %r8d
	movq	%rbp, %rcx
	xorl	%eax, %eax
	movq	%r12, %rdx
	movl	$-100, %esi
	movl	$437, %edi
	call	syscall@PLT
	leaq	.LC22(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	%ebx, %edi
	call	dup@PLT
	movl	%ebx, %edi
	leaq	.LC23(%rip), %rbx
	movl	%eax, %ebp
	call	dup@PLT
	xorl	%ecx, %ecx
	movl	%ebp, %esi
	movl	$436, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	syscall@PLT
	movq	%rbx, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	$1, %esi
	movl	%ebp, %edi
	xorl	%eax, %eax
	call	fcntl@PLT
	leaq	.LC24(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	xorl	%ecx, %ecx
	movl	$8, %edx
	xorl	%eax, %eax
	movl	$9, %esi
	movl	$436, %edi
	call	syscall@PLT
	movq	%rbx, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	$256, %r8d
	movq	%r12, %rdx
	xorl	%eax, %eax
	movl	$416, %ecx
	movl	$-100, %esi
	movl	$452, %edi
	call	syscall@PLT
	leaq	.LC25(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movq	%r13, %rsi
	movq	%r12, %rdi
	call	stat@PLT
	movl	152(%rsp), %edx
	leaq	.LC26(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	leaq	96(%rsp), %rdx
	movq	%r12, %rsi
	xorl	%eax, %eax
	movdqa	.LC27(%rip), %xmm0
	movl	$235, %edi
	movaps	%xmm0, 96(%rsp)
	movdqa	.LC28(%rip), %xmm0
	movaps	%xmm0, 112(%rsp)
	call	syscall@PLT
	leaq	.LC29(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movq	%r13, %rsi
	movq	%r12, %rdi
	call	stat@PLT
	movq	224(%rsp), %r8
	xorl	%eax, %eax
	movq	216(%rsp), %rcx
	movq	200(%rsp), %rdx
	leaq	.LC30(%rip), %rsi
	movl	$2, %edi
	call	__printf_chk@PLT
	xorl	%ecx, %ecx
	movq	%r12, %rdx
	movl	$-100, %esi
	movl	$261, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	leaq	.LC31(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movq	%r13, %rsi
	movq	%r12, %rdi
	call	stat@PLT
	xorl	%edx, %edx
	movl	$2, %edi
	cmpq	$1000000, 216(%rsp)
	setg	%dl
	leaq	.LC32(%rip), %rsi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	$65536, %esi
	leaq	.LC33(%rip), %rdi
	xorl	%eax, %eax
	call	open@PLT
	movl	$512, %ecx
	movl	$78, %edi
	leaq	304(%rsp), %r8
	movl	%eax, 28(%rsp)
	movl	%eax, %esi
	movq	%r8, %rdx
	xorl	%eax, %eax
	movq	%r8, 8(%rsp)
	call	syscall@PLT
	testq	%rax, %rax
	jle	.L15
	movq	8(%rsp), %r8
	movq	%rax, %r9
	xorl	%ebx, %ebx
	xorl	%r14d, %r14d
	xorl	%r13d, %r13d
	jmp	.L13
	.p2align 4,,10
	.p2align 3
.L25:
	cmpb	$0, 1(%rbp)
	movl	$1, %eax
	jne	.L19
.L10:
	addl	%eax, %r13d
	addq	%r15, %rbx
	xorl	%eax, %eax
	cmpb	$46, 0(%rbp)
	setne	%al
	movsbl	303(%rsp,%rbx), %esi
	leal	4(,%rax,4), %eax
	cmpl	%eax, %esi
	sete	%al
	movzbl	%al, %eax
	addl	%eax, %r14d
	cmpq	%r9, %rbx
	jge	.L8
.L13:
	movzwl	320(%rsp,%rbx), %r15d
	leaq	18(%r8,%rbx), %rbp
	cmpb	$46, 0(%rbp)
	je	.L25
.L19:
	cmpb	$46, 0(%rbp)
	jne	.L20
	cmpb	$46, 1(%rbp)
	jne	.L20
	cmpb	$0, 2(%rbp)
	movl	$1, %eax
	je	.L10
	.p2align 4,,10
	.p2align 3
.L20:
	movq	%r12, %rsi
	movq	%rbp, %rdi
	movq	%r8, 16(%rsp)
	movq	%r9, 8(%rsp)
	call	strcmp@PLT
	movq	16(%rsp), %r8
	movq	8(%rsp), %r9
	testl	%eax, %eax
	sete	%al
	movzbl	%al, %eax
	jmp	.L10
.L15:
	xorl	%r14d, %r14d
	xorl	%r13d, %r13d
	.p2align 4,,10
	.p2align 3
.L8:
	movl	%r14d, %ecx
	movl	%r13d, %edx
	leaq	.LC34(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	movl	28(%rsp), %edi
	call	close@PLT
	movq	%r12, %rdi
	call	unlink@PLT
	leaq	.LC2(%rip), %rdi
	call	rmdir@PLT
	movq	824(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L26
	addq	$840, %rsp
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
.L26:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE91:
	.size	_ZL5filesv, .-_ZL5filesv
	.section	.rodata.str1.1
.LC37:
	.string	"sendmmsg"
.LC38:
	.string	"sent %u %u\n"
.LC39:
	.string	"recvmmsg"
.LC40:
	.string	"got %u %s %u %s\n"
	.text
	.p2align 4
	.type	_ZL7lettersv, @function
_ZL7lettersv:
.LFB92:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movl	$1, %edi
	xorl	%edx, %edx
	movl	$2, %esi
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
	xorl	%ebx, %ebx
	subq	$600, %rsp
	.cfi_def_cfa_offset 656
	movq	%fs:40, %rax
	movq	%rax, 584(%rsp)
	xorl	%eax, %eax
	leaq	24(%rsp), %rcx
	leaq	192(%rsp), %r15
	call	socketpair@PLT
	xorl	%eax, %eax
	movl	$24, %ecx
	movq	%r15, %rdi
	rep stosq
	movl	$24, %ecx
	leaq	384(%rsp), %r13
	movdqa	.LC36(%rip), %xmm0
	movq	%r13, %rdi
	leaq	96(%rsp), %r12
	movq	$0, 48(%rsp)
	leaq	144(%rsp), %rbp
	rep stosq
	leaq	32(%rsp), %rax
	movaps	%xmm0, 32(%rsp)
	pxor	%xmm0, %xmm0
	movq	%rax, 8(%rsp)
	leaq	64(%rsp), %rax
	movq	$0, 80(%rsp)
	movq	%rax, (%rsp)
	movaps	%xmm0, 64(%rsp)
.L28:
	movq	8(%rsp), %rax
	leaq	(%rax,%rbx), %r14
	movq	%r14, %rdi
	call	strlen@PLT
	movq	%r12, 16(%r15,%rbx,8)
	addq	$16, %r12
	movq	%rax, -8(%r12)
	movq	(%rsp), %rax
	movq	%rbp, 16(%r13,%rbx,8)
	addq	$16, %rbp
	addq	%rbx, %rax
	movq	%r14, -16(%r12)
	movq	$1, 24(%r13,%rbx,8)
	movq	$1, 24(%r15,%rbx,8)
	addq	$8, %rbx
	movq	%rax, -16(%rbp)
	movq	$7, -8(%rbp)
	cmpq	$24, %rbx
	jne	.L28
	movl	24(%rsp), %esi
	xorl	%r8d, %r8d
	movl	$2, %ecx
	movq	%r15, %rdx
	movl	$307, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	leaq	.LC37(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	312(%rsp), %ecx
	movl	$2, %edi
	xorl	%eax, %eax
	movl	248(%rsp), %edx
	leaq	.LC38(%rip), %rsi
	call	__printf_chk@PLT
	movl	28(%rsp), %esi
	xorl	%r9d, %r9d
	movq	%r13, %rdx
	movl	$65536, %r8d
	movl	$3, %ecx
	movl	$299, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	leaq	.LC39(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movq	(%rsp), %rcx
	xorl	%eax, %eax
	leaq	72(%rsp), %r9
	movl	504(%rsp), %r8d
	movl	440(%rsp), %edx
	movl	$2, %edi
	leaq	.LC40(%rip), %rsi
	call	__printf_chk@PLT
	movq	584(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L32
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
.L32:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE92:
	.size	_ZL7lettersv, .-_ZL7lettersv
	.section	.rodata.str1.1
.LC42:
	.string	"getresuid"
.LC43:
	.string	"ids %d %d %d\n"
.LC44:
	.string	"setreuid"
.LC45:
	.string	"setresgid"
.LC46:
	.string	"setresuid"
.LC47:
	.string	"setfsuid"
.LC48:
	.string	"getgroups"
.LC49:
	.string	"setgroups"
.LC53:
	.string	"capget"
.LC54:
	.string	"caps %x %x\n"
.LC55:
	.string	"version %x\n"
.LC56:
	.string	"getpriority"
.LC57:
	.string	"setpriority"
.LC58:
	.string	"sched_getscheduler"
.LC59:
	.string	"sched_getparam"
.LC60:
	.string	"priority %d\n"
.LC61:
	.string	"sched_get_priority_max"
.LC62:
	.string	"sched_get_priority_min"
.LC63:
	.string	"sched_setscheduler"
.LC64:
	.string	"affinity %d %d\n"
.LC65:
	.string	"sched_setaffinity"
.LC66:
	.string	"sched_getaffinity"
.LC67:
	.string	"getcpu"
.LC68:
	.string	"cpu %d\n"
.LC69:
	.string	"a name that is far too long"
.LC70:
	.string	"prctl"
.LC71:
	.string	"name %s\n"
.LC72:
	.string	"parent's signal %d\n"
.LC73:
	.string	"personality"
.LC74:
	.string	"mincore"
.LC75:
	.string	"pages %d %d\n"
.LC76:
	.string	"mlock2"
.LC77:
	.string	"munlockall"
.LC78:
	.string	"rt_sigpending"
.LC79:
	.string	"waiting %llx\n"
.LC80:
	.string	"waiting %llx, came %d\n"
.LC81:
	.string	"rt_sigsuspend"
.LC82:
	.string	"came %d\n"
.LC83:
	.string	"rt_sigtimedwait"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC84:
	.string	"signal %d from us %d, came %d\n"
	.section	.rodata.str1.1
.LC85:
	.string	"sigaltstack"
.LC86:
	.string	"flags %d\n"
.LC87:
	.string	"same %d %zu\n"
.LC88:
	.string	"waitid"
.LC89:
	.string	"child %d %d %d %d\n"
.LC90:
	.string	"x"
.LC91:
	.string	"sethostname"
.LC92:
	.string	"/"
.LC93:
	.string	"chroot"
.LC94:
	.string	"mount"
.LC95:
	.string	"reboot"
.LC96:
	.string	"acct"
.LC97:
	.string	"/x"
.LC98:
	.string	"swapoff"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB94:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movl	$118, %edi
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
	xorl	%ebp, %ebp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$312, %rsp
	.cfi_def_cfa_offset 368
	movq	%fs:40, %rax
	movq	%rax, 296(%rsp)
	xorl	%eax, %eax
	leaq	48(%rsp), %r12
	leaq	80(%rsp), %r13
	movl	$1, 40(%rsp)
	leaq	40(%rsp), %r15
	movq	%r12, %rdx
	leaq	112(%rsp), %r14
	movq	%r13, %rcx
	movq	%r15, %rsi
	movl	$2, 48(%rsp)
	movl	$3, 80(%rsp)
	call	syscall@PLT
	leaq	.LC42(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	40(%rsp), %eax
	cmpl	%eax, 80(%rsp)
	sete	%bpl
	xorl	%ebx, %ebx
	cmpl	%eax, 48(%rsp)
	sete	%bl
	call	getuid@PLT
	xorl	%edx, %edx
	cmpl	%eax, 40(%rsp)
	movl	%ebp, %r8d
	sete	%dl
	movl	%ebx, %ecx
	leaq	.LC43(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	leaq	128(%rsp), %rbx
	leaq	.LC53(%rip), %rbp
	call	__printf_chk@PLT
	call	getuid@PLT
	movl	$-1, %esi
	movl	$113, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	syscall@PLT
	leaq	.LC44(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	call	getgid@PLT
	movl	$-1, %edx
	movl	$-1, %esi
	movl	$119, %edi
	movl	%eax, %ecx
	xorl	%eax, %eax
	call	syscall@PLT
	leaq	.LC45(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	xorl	%esi, %esi
	movl	$117, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	leaq	.LC46(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	$-1, %esi
	movl	$122, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	leaq	.LC47(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%edx, %edx
	xorl	%esi, %esi
	movl	$115, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	leaq	.LC48(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%edx, %edx
	xorl	%esi, %esi
	movl	$116, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	leaq	.LC49(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movq	%rbx, %rdx
	movq	%r14, %rsi
	movl	$125, %edi
	movq	.LC52(%rip), %rax
	movdqa	.LC51(%rip), %xmm0
	movq	$537396514, 112(%rsp)
	movq	%rax, 144(%rsp)
	xorl	%eax, %eax
	movaps	%xmm0, 128(%rsp)
	call	syscall@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	132(%rsp), %ecx
	xorl	%eax, %eax
	movl	128(%rsp), %edx
	leaq	.LC54(%rip), %rsi
	movl	$2, %edi
	call	__printf_chk@PLT
	movq	%rbx, %rdx
	movq	%r14, %rsi
	movl	$125, %edi
	xorl	%eax, %eax
	movl	$5, 112(%rsp)
	call	syscall@PLT
	movq	%rbp, %rdi
	leaq	.LC57(%rip), %rbp
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	112(%rsp), %edx
	movl	$2, %edi
	xorl	%eax, %eax
	leaq	.LC55(%rip), %rsi
	call	__printf_chk@PLT
	xorl	%edx, %edx
	xorl	%esi, %esi
	movl	$140, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	leaq	.LC56(%rip), %r8
	movq	%r8, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	$3, %ecx
	xorl	%edx, %edx
	xorl	%esi, %esi
	movl	$141, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%edx, %edx
	xorl	%esi, %esi
	movl	$140, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	leaq	.LC56(%rip), %r8
	movq	%r8, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%edx, %edx
	movl	$-5, %ecx
	xorl	%esi, %esi
	movl	$141, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	movl	$7, %esi
	movl	$141, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	movq	%rbp, %rdi
	leaq	.LC61(%rip), %rbp
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%esi, %esi
	xorl	%eax, %eax
	movl	$145, %edi
	movl	$9, 48(%rsp)
	call	syscall@PLT
	leaq	.LC58(%rip), %r8
	movq	%r8, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movq	%r12, %rdx
	xorl	%esi, %esi
	movl	$143, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	leaq	.LC59(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	48(%rsp), %edx
	movl	$2, %edi
	xorl	%eax, %eax
	leaq	.LC60(%rip), %rsi
	call	__printf_chk@PLT
	movl	$1, %esi
	movl	$146, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	$2, %esi
	movl	$147, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	leaq	.LC62(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%esi, %esi
	movl	$146, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	$77, %esi
	movl	$146, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	movq	%rbp, %rdi
	leaq	.LC63(%rip), %rbp
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movq	%r12, %rcx
	xorl	%edx, %edx
	xorl	%esi, %esi
	movl	$144, %edi
	xorl	%eax, %eax
	movl	$5, 48(%rsp)
	call	syscall@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movq	%r12, %rcx
	movl	$1, %edx
	xorl	%esi, %esi
	movl	$144, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%esi, %esi
	movq	%r12, %rcx
	movl	$3, %edx
	movl	$144, %edi
	xorl	%eax, %eax
	movl	$0, 48(%rsp)
	call	syscall@PLT
	movq	%rbp, %rdi
	leaq	.LC65(%rip), %rbp
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%esi, %esi
	movl	$145, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	leaq	.LC58(%rip), %r8
	movq	%r8, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%eax, %eax
	movl	$16, %ecx
	movq	%rbx, %rdi
	rep stosq
	xorl	%esi, %esi
	movq	%rbx, %rcx
	movl	$128, %edx
	movl	$204, %edi
	call	syscall@PLT
	xorl	%ecx, %ecx
	movl	$2, %edi
	cmpq	$0, 128(%rsp)
	setne	%cl
	xorl	%edx, %edx
	leaq	.LC64(%rip), %rsi
	testq	%rax, %rax
	setg	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%rbx, %rcx
	movl	$128, %edx
	xorl	%esi, %esi
	movl	$203, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%eax, %eax
	movl	$16, %ecx
	movq	%rbx, %rdi
	rep stosq
	movl	$128, %edx
	movq	%rbx, %rcx
	xorl	%esi, %esi
	movl	$203, %edi
	call	syscall@PLT
	movq	%rbp, %rdi
	leaq	.LC70(%rip), %rbp
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movq	%rbx, %rcx
	movl	$3, %edx
	xorl	%esi, %esi
	movl	$204, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	leaq	.LC66(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	movq	%r13, %rsi
	movl	$309, %edi
	xorl	%eax, %eax
	movl	$65535, 80(%rsp)
	call	syscall@PLT
	leaq	.LC67(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%edx, %edx
	movl	$2, %edi
	cmpl	$65534, 80(%rsp)
	setbe	%dl
	leaq	.LC68(%rip), %rsi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	pxor	%xmm0, %xmm0
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	xorl	%ecx, %ecx
	leaq	.LC69(%rip), %rdx
	movl	$15, %esi
	xorl	%eax, %eax
	movl	$157, %edi
	movaps	%xmm0, 272(%rsp)
	movb	$0, 288(%rsp)
	call	syscall@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	xorl	%ecx, %ecx
	leaq	272(%rsp), %rdx
	movl	$16, %esi
	movl	$157, %edi
	xorl	%eax, %eax
	movq	%rdx, (%rsp)
	call	syscall@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movq	(%rsp), %rdx
	movl	$2, %edi
	xorl	%eax, %eax
	leaq	.LC71(%rip), %rsi
	call	__printf_chk@PLT
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	xorl	%ecx, %ecx
	movl	$10, %edx
	movl	$1, %esi
	movl	$157, %edi
	xorl	%eax, %eax
	movl	$5, 80(%rsp)
	call	syscall@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	xorl	%ecx, %ecx
	movq	%r13, %rdx
	movl	$2, %esi
	movl	$157, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	80(%rsp), %edx
	movl	$2, %edi
	xorl	%eax, %eax
	leaq	.LC72(%rip), %rsi
	call	__printf_chk@PLT
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	movl	$1, %edx
	xorl	%ecx, %ecx
	movl	$38, %esi
	movl	$157, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	movl	$39, %esi
	movl	$157, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	movl	$30, %esi
	movl	$157, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	movl	$9999, %esi
	movl	$157, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	$-1, %esi
	movl	$135, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	leaq	.LC73(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%r9d, %r9d
	movl	$-1, %r8d
	xorl	%edi, %edi
	movl	$34, %ecx
	movl	$3, %edx
	movl	$8192, %esi
	call	mmap@PLT
	leaq	270(%rsp), %r9
	xorl	%edx, %edx
	movl	$27, %edi
	movb	$1, (%rax)
	movq	%r9, %rcx
	movq	%rax, %rbp
	movq	%rax, %rsi
	movb	$1, 4096(%rax)
	xorl	%eax, %eax
	movw	%dx, 270(%rsp)
	movl	$8192, %edx
	movq	%r9, (%rsp)
	call	syscall@PLT
	leaq	.LC74(%rip), %r8
	movq	%r8, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movzbl	271(%rsp), %ecx
	movl	$2, %edi
	xorl	%eax, %eax
	movzbl	270(%rsp), %edx
	leaq	.LC75(%rip), %rsi
	andl	$1, %ecx
	andl	$1, %edx
	call	__printf_chk@PLT
	movq	(%rsp), %rcx
	leaq	1(%rbp), %rsi
	xorl	%eax, %eax
	movl	$4096, %edx
	movl	$27, %edi
	call	syscall@PLT
	leaq	.LC74(%rip), %r8
	movq	%r8, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%ecx, %ecx
	movl	$4096, %edx
	movq	%rbp, %rsi
	movl	$325, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	leaq	.LC76(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	$152, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	leaq	.LC77(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movq	%rbp, %rdi
	movl	$8192, %esi
	leaq	24(%rsp), %rbp
	call	munmap@PLT
	leaq	_ZL4notei(%rip), %rsi
	movl	$10, %edi
	call	signal@PLT
	movl	$8, %r8d
	xorl	%ecx, %ecx
	movq	%rbp, %rdx
	xorl	%esi, %esi
	movl	$14, %edi
	xorl	%eax, %eax
	movq	$512, 24(%rsp)
	movq	$0, 32(%rsp)
	movq	$9, 40(%rsp)
	call	syscall@PLT
	movl	$8, %edx
	movq	%r15, %rsi
	xorl	%eax, %eax
	movl	$127, %edi
	call	syscall@PLT
	leaq	.LC78(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movq	40(%rsp), %rdx
	leaq	.LC79(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	call	getpid@PLT
	movl	$10, %edx
	movl	$62, %edi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	syscall@PLT
	movq	%r15, %rsi
	movl	$8, %edx
	xorl	%eax, %eax
	movl	$127, %edi
	leaq	.LC83(%rip), %r15
	call	syscall@PLT
	movl	_ZL4came(%rip), %ecx
	movq	40(%rsp), %rdx
	xorl	%eax, %eax
	leaq	.LC80(%rip), %rsi
	movl	$2, %edi
	call	__printf_chk@PLT
	movl	$8, %edx
	leaq	32(%rsp), %rsi
	xorl	%eax, %eax
	movl	$130, %edi
	call	syscall@PLT
	leaq	.LC81(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	_ZL4came(%rip), %edx
	leaq	.LC82(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	movl	$0, _ZL4came(%rip)
	call	getpid@PLT
	movl	$10, %edx
	movl	$62, %edi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	syscall@PLT
	xorl	%eax, %eax
	movl	$16, %ecx
	movq	%rbx, %rdi
	rep stosq
	pxor	%xmm0, %xmm0
	movq	%r14, %rcx
	movq	%rbx, %rdx
	movl	$8, %r8d
	movq	%rbp, %rsi
	movl	$128, %edi
	movaps	%xmm0, 112(%rsp)
	call	syscall@PLT
	movq	%r15, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	_ZL4came(%rip), %r8d
	movl	144(%rsp), %eax
	movl	%r8d, 12(%rsp)
	movl	%eax, (%rsp)
	call	getpid@PLT
	movl	12(%rsp), %r8d
	xorl	%ecx, %ecx
	movl	128(%rsp), %edx
	cmpl	%eax, (%rsp)
	leaq	.LC84(%rip), %rsi
	movl	$2, %edi
	sete	%cl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	$8, %r8d
	movq	%r14, %rcx
	xorl	%eax, %eax
	movq	%rbx, %rdx
	movq	%rbp, %rsi
	movl	$128, %edi
	call	syscall@PLT
	movq	%r15, %rdi
	leaq	_ZZL8arrivalsvE4room(%rip), %rbp
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	pxor	%xmm0, %xmm0
	movq	%r13, %rdx
	movq	%r12, %rsi
	movl	$131, %edi
	xorl	%eax, %eax
	movaps	%xmm0, 80(%rsp)
	leaq	.LC85(%rip), %r12
	movq	$0, 56(%rsp)
	movq	$0, 96(%rsp)
	movq	%rbp, 48(%rsp)
	movq	$65536, 64(%rsp)
	call	syscall@PLT
	movq	%r12, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	88(%rsp), %edx
	movl	$2, %edi
	xorl	%eax, %eax
	leaq	.LC86(%rip), %rsi
	call	__printf_chk@PLT
	movq	%r13, %rdx
	xorl	%esi, %esi
	movl	$131, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	movq	%r12, %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%edx, %edx
	movq	96(%rsp), %rcx
	cmpq	%rbp, 80(%rsp)
	sete	%dl
	leaq	.LC87(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	call	fork@PLT
	testl	%eax, %eax
	je	.L39
	xorl	%r9d, %r9d
	movq	%rbx, %rcx
	movl	%eax, %edx
	movl	$4, %r8d
	movl	%eax, %ebp
	movl	$1, %esi
	xorl	%eax, %eax
	movl	$247, %edi
	call	syscall@PLT
	leaq	.LC88(%rip), %r12
	movq	%rax, %rsi
	movq	%r12, %rdi
	call	_ZL3sayPKcl
	cmpl	%ebp, 144(%rsp)
	movl	152(%rsp), %r9d
	leaq	.LC89(%rip), %rsi
	sete	%r8b
	movl	136(%rsp), %ecx
	movl	128(%rsp), %edx
	xorl	%eax, %eax
	movzbl	%r8b, %r8d
	movl	$2, %edi
	call	__printf_chk@PLT
	xorl	%r9d, %r9d
	movq	%rbx, %rcx
	xorl	%edx, %edx
	movl	$4, %r8d
	xorl	%esi, %esi
	movl	$247, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	movq	%r12, %rdi
	leaq	.LC92(%rip), %rbx
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	call	_ZL5filesv
	call	_ZL7lettersv
	movl	$1, %edx
	leaq	.LC90(%rip), %rsi
	xorl	%eax, %eax
	movl	$170, %edi
	call	syscall@PLT
	leaq	.LC91(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movq	%rbx, %rsi
	movl	$161, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	leaq	.LC93(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	xorl	%ecx, %ecx
	movq	%rbx, %rdx
	xorl	%esi, %esi
	movl	$165, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	leaq	.LC94(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%r8d, %r8d
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	xorl	%esi, %esi
	movl	$169, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	leaq	.LC95(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%esi, %esi
	movl	$163, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	leaq	.LC96(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	leaq	.LC97(%rip), %rsi
	movl	$168, %edi
	xorl	%eax, %eax
	call	syscall@PLT
	leaq	.LC98(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movq	296(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L38
	addq	$312, %rsp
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
.L39:
	.cfi_restore_state
	movq	296(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L38
	movl	$7, %edi
	call	_exit@PLT
.L38:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE94:
	.size	main, .-main
	.local	_ZZL8arrivalsvE4room
	.comm	_ZZL8arrivalsvE4room,65536,32
	.local	_ZL4came
	.comm	_ZL4came,4,4
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC27:
	.quad	100
	.quad	5
	.align 16
.LC28:
	.quad	200
	.quad	7
	.align 16
.LC36:
	.quad	6647407
	.quad	435493693556
	.align 16
.LC51:
	.long	9
	.long	9
	.long	9
	.long	9
	.set	.LC52,.LC51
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
