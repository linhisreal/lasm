	.file	"links.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	""
.LC1:
	.string	"%s: %ld %s\n"
	.text
	.p2align 4
	.type	tell, @function
tell:
.LFB0:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	leaq	.LC0(%rip), %rcx
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rsi, %rbx
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	testq	%rsi, %rsi
	js	.L7
.L2:
	testq	%rbx, %rbx
	movq	$-1, %rax
	movq	%rbp, %rsi
	cmovns	%rbx, %rax
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	leaq	.LC1(%rip), %rdi
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	movq	%rax, %rdx
	xorl	%eax, %eax
	jmp	printf@PLT
	.p2align 4,,10
	.p2align 3
.L7:
	.cfi_restore_state
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	movq	%rax, %rcx
	jmp	.L2
	.cfi_endproc
.LFE0:
	.size	tell, .-tell
	.section	.rodata.str1.1
.LC2:
	.string	"%s: %o, links %d, size %d"
.LC3:
	.string	", leads to %o, same %d\n"
.LC4:
	.string	", leads nowhere"
	.text
	.p2align 4
	.type	kind, @function
kind:
.LFB3:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rdi, %rbx
	subq	$312, %rsp
	.cfi_def_cfa_offset 336
	movq	%fs:40, %rax
	movq	%rax, 296(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %rsi
	call	stat@PLT
	leaq	144(%rsp), %rsi
	movq	%rbx, %rdi
	movl	%eax, %ebp
	call	lstat@PLT
	testl	%eax, %eax
	js	.L17
	movl	168(%rsp), %edx
	andl	$61440, %edx
	cmpl	$16384, %edx
	je	.L15
	movl	192(%rsp), %r8d
	movl	160(%rsp), %ecx
.L11:
	xorl	%eax, %eax
	movq	%rbx, %rsi
	leaq	.LC2(%rip), %rdi
	call	printf@PLT
	testl	%ebp, %ebp
	je	.L18
	leaq	.LC4(%rip), %rdi
	call	puts@PLT
.L8:
	movq	296(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L19
	addq	$312, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L18:
	.cfi_restore_state
	movl	24(%rsp), %esi
	xorl	%edx, %edx
	movq	152(%rsp), %rax
	leaq	.LC3(%rip), %rdi
	cmpq	%rax, 8(%rsp)
	sete	%dl
	andl	$61440, %esi
	xorl	%eax, %eax
	call	printf@PLT
	jmp	.L8
.L15:
	xorl	%r8d, %r8d
	xorl	%ecx, %ecx
	jmp	.L11
.L17:
	orq	$-1, %rsi
	movq	%rbx, %rdi
	call	tell
	jmp	.L8
.L19:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE3:
	.size	kind, .-kind
	.section	.rodata.str1.1
.LC5:
	.string	"%s is %s\n"
	.text
	.p2align 4
	.type	where, @function
where:
.LFB4:
	.cfi_startproc
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	xorl	%esi, %esi
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	call	realpath@PLT
	testq	%rax, %rax
	je	.L25
	leaq	base(%rip), %r13
	movq	%rax, %rbp
	movq	%r13, %rdi
	call	strlen@PLT
	movq	%r13, %rsi
	movq	%rbp, %rdi
	movq	%rax, %rbx
	movq	%rax, %rdx
	call	strncmp@PLT
	addq	%rbp, %rbx
	movq	%r12, %rsi
	leaq	.LC5(%rip), %rdi
	testl	%eax, %eax
	movq	%rbx, %rdx
	cmovne	%rbp, %rdx
	xorl	%eax, %eax
	call	printf@PLT
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	movq	%rbp, %rdi
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	jmp	free@PLT
.L25:
	.cfi_restore_state
	popq	%rax
	.cfi_def_cfa_offset 40
	movq	%r12, %rdi
	popq	%rbx
	.cfi_def_cfa_offset 32
	orq	$-1, %rsi
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	jmp	tell
	.cfi_endproc
.LFE4:
	.size	where, .-where
	.section	.rodata.str1.1
.LC6:
	.string	"w"
	.text
	.p2align 4
	.type	put, @function
put:
.LFB1:
	.cfi_startproc
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	leaq	.LC6(%rip), %rsi
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	fopen@PLT
	testq	%rax, %rax
	je	.L29
	movq	%rax, %rbx
	movq	%r12, %rdi
	movq	%rax, %rsi
	call	fputs@PLT
	movq	%rbx, %rdi
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	jmp	fclose@PLT
.L29:
	.cfi_restore_state
	popq	%rbx
	.cfi_def_cfa_offset 24
	movq	%rbp, %rdi
	orq	$-1, %rsi
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	jmp	tell
	.cfi_endproc
.LFE1:
	.size	put, .-put
	.section	.rodata.str1.1
.LC7:
	.string	"r"
.LC8:
	.string	"%s holds \"%s\"\n"
	.text
	.p2align 4
	.type	get, @function
get:
.LFB2:
	.cfi_startproc
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pxor	%xmm0, %xmm0
	leaq	.LC7(%rip), %rsi
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$80, %rsp
	.cfi_def_cfa_offset 112
	movq	%fs:40, %rax
	movq	%rax, 72(%rsp)
	xorl	%eax, %eax
	movaps	%xmm0, (%rsp)
	movaps	%xmm0, 16(%rsp)
	movaps	%xmm0, 32(%rsp)
	movaps	%xmm0, 48(%rsp)
	call	fopen@PLT
	testq	%rax, %rax
	je	.L35
	movq	%rsp, %r12
	movq	%rax, %rdx
	movl	$64, %esi
	movq	%rax, %rbx
	movq	%r12, %rdi
	call	fgets@PLT
	movq	%rbx, %rdi
	call	fclose@PLT
	movq	%r12, %rdx
	movq	%rbp, %rsi
	xorl	%eax, %eax
	leaq	.LC8(%rip), %rdi
	call	printf@PLT
.L30:
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L36
	addq	$80, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L35:
	.cfi_restore_state
	orq	$-1, %rsi
	movq	%rbp, %rdi
	call	tell
	jmp	.L30
.L36:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2:
	.size	get, .-get
	.section	.rodata.str1.1
.LC9:
	.string	"%s -> %.*s\n"
	.text
	.p2align 4
	.type	target, @function
target:
.LFB5:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movl	$64, %edx
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rdi, %rbx
	subq	$88, %rsp
	.cfi_def_cfa_offset 112
	movq	%fs:40, %rax
	movq	%rax, 72(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %rbp
	movq	%rbp, %rsi
	call	readlink@PLT
	testq	%rax, %rax
	js	.L42
	movl	%eax, %edx
	movq	%rbp, %rcx
	movq	%rbx, %rsi
	xorl	%eax, %eax
	leaq	.LC9(%rip), %rdi
	call	printf@PLT
.L37:
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L43
	addq	$88, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L42:
	.cfi_restore_state
	orq	$-1, %rsi
	movq	%rbx, %rdi
	call	tell
	jmp	.L37
.L43:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE5:
	.size	target, .-target
	.section	.rodata.str1.1
.LC10:
	.string	"first"
.LC11:
	.string	"one"
.LC12:
	.string	"two"
.LC13:
	.string	"link"
.LC14:
	.string	"link again"
.LC15:
	.string	"second"
.LC16:
	.string	"unlink"
.LC17:
	.string	"three"
.LC18:
	.string	"link gone"
.LC19:
	.string	"dir"
.LC20:
	.string	"other"
.LC21:
	.string	"link a folder"
.LC22:
	.string	"dir/inner"
.LC23:
	.string	"link into"
.LC24:
	.string	"rename onto itself"
.LC25:
	.string	"soft"
.LC26:
	.string	"symlink"
.LC27:
	.string	"symlink again"
.LC28:
	.string	"empty"
.LC29:
	.string	"symlink nothing"
.LC30:
	.string	"way"
.LC31:
	.string	"symlink folder"
.LC32:
	.string	"dir/up"
.LC33:
	.string	"../way/./inner"
.LC34:
	.string	"symlink up"
.LC35:
	.string	"round"
.LC36:
	.string	"symlink round"
.LC37:
	.string	"nowhere"
.LC38:
	.string	"made"
.LC39:
	.string	"symlink nowhere"
.LC40:
	.string	"way/"
.LC41:
	.string	"way/inner"
.LC42:
	.string	"way/up"
.LC43:
	.string	"none"
.LC44:
	.string	"readlink short"
.LC45:
	.string	"readlink none"
.LC46:
	.string	"way/../soft"
.LC47:
	.string	"two/"
.LC48:
	.string	"two/."
.LC49:
	.string	"/"
.LC50:
	.string	"//tmp/../"
.LC51:
	.string	"way//"
.LC52:
	.string	"none/.."
.LC53:
	.string	"third"
.LC54:
	.string	"exclusive"
.LC55:
	.string	"through"
.LC56:
	.string	"open link itself"
.LC57:
	.string	"open link as folder"
.LC58:
	.string	"mkdir on a link"
.LC59:
	.string	"rmdir a link"
.LC60:
	.string	"rmdir through"
.LC61:
	.string	"unlink through"
.LC62:
	.string	"way/moved"
.LC63:
	.string	"rename a link"
.LC64:
	.string	"dir/moved"
.LC65:
	.string	"copy"
.LC66:
	.string	"hard link to a link"
.LC67:
	.string	"real"
.LC68:
	.string	"hard link through"
.LC69:
	.string	"chdir"
.LC70:
	.string	"."
.LC71:
	.string	"%s %d\n"
.LC72:
	.string	"moved"
.LC73:
	.string	"readlinkat"
.LC74:
	.string	"more"
.LC75:
	.string	"up"
.LC76:
	.string	"symlinkat"
.LC77:
	.string	"inner"
.LC78:
	.string	"../way"
.LC79:
	.string	"../copy"
.LC80:
	.string	"../nowhere"
.LC81:
	.string	"../made"
.LC82:
	.string	"../real"
.LC83:
	.string	"../round"
.LC84:
	.string	"../two"
.LC85:
	.string	"../dir"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB6:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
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
	movl	$-1, %ebx
	subq	$184, %rsp
	.cfi_def_cfa_offset 240
	movq	%fs:40, %rax
	movq	%rax, 168(%rsp)
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L45:
	movl	%ebx, %edi
	addl	$1, %ebx
	call	strerror@PLT
	movq	%rax, %rdi
	call	puts@PLT
	cmpl	$136, %ebx
	jne	.L45
	movdqa	.LC86(%rip), %xmm0
	leaq	144(%rsp), %rbx
	movb	$0, 160(%rsp)
	movl	$3026478, 140(%rsp)
	movq	%rbx, %rdi
	movaps	%xmm0, 144(%rsp)
	call	mkdtemp@PLT
	testq	%rax, %rax
	je	.L48
	movq	%rbx, %rdi
	call	chdir@PLT
	testl	%eax, %eax
	js	.L48
	movl	$4096, %esi
	leaq	base(%rip), %rdi
	call	getcwd@PLT
	testq	%rax, %rax
	je	.L48
	leaq	.LC11(%rip), %r12
	leaq	.LC12(%rip), %rbp
	movq	%r12, %rdi
	leaq	.LC10(%rip), %rsi
	leaq	.LC19(%rip), %r14
	call	put
	movq	%rbp, %rsi
	movq	%r12, %rdi
	leaq	.LC30(%rip), %r13
	call	link@PLT
	leaq	.LC13(%rip), %rdi
	leaq	.LC32(%rip), %r15
	movslq	%eax, %rsi
	call	tell
	movq	%rbp, %rsi
	movq	%r12, %rdi
	call	link@PLT
	leaq	.LC14(%rip), %rdi
	movslq	%eax, %rsi
	call	tell
	movq	%r12, %rdi
	call	kind
	leaq	.LC15(%rip), %rsi
	movq	%rbp, %rdi
	call	put
	movq	%r12, %rdi
	call	get
	movq	%r12, %rdi
	call	unlink@PLT
	leaq	.LC16(%rip), %rdi
	movslq	%eax, %rsi
	call	tell
	movq	%rbp, %rdi
	call	kind
	movq	%rbp, %rdi
	call	get
	movq	%r12, %rdi
	leaq	.LC17(%rip), %rsi
	leaq	.LC22(%rip), %r12
	call	link@PLT
	leaq	.LC18(%rip), %rdi
	movslq	%eax, %rsi
	call	tell
	movq	%r14, %rdi
	movl	$493, %esi
	call	mkdir@PLT
	movq	%r14, %rdi
	leaq	.LC20(%rip), %rsi
	call	link@PLT
	leaq	.LC21(%rip), %rdi
	movslq	%eax, %rsi
	call	tell
	movl	$-100, %edx
	movq	%r12, %rcx
	xorl	%r8d, %r8d
	movq	%rbp, %rsi
	movl	$-100, %edi
	call	linkat@PLT
	leaq	.LC23(%rip), %rdi
	movslq	%eax, %rsi
	call	tell
	movq	%r12, %rsi
	movq	%rbp, %rdi
	leaq	.LC25(%rip), %r12
	call	rename@PLT
	leaq	.LC24(%rip), %rdi
	movslq	%eax, %rsi
	call	tell
	movq	%rbp, %rdi
	call	kind
	movq	%rbp, %rdi
	movq	%r12, %rsi
	call	symlink@PLT
	leaq	.LC26(%rip), %rdi
	movslq	%eax, %rsi
	call	tell
	movq	%rbp, %rdi
	movq	%r12, %rsi
	call	symlink@PLT
	leaq	.LC27(%rip), %rdi
	movslq	%eax, %rsi
	call	tell
	leaq	.LC0(%rip), %r8
	leaq	.LC28(%rip), %rsi
	movq	%r8, %rdi
	call	symlink@PLT
	leaq	.LC29(%rip), %rdi
	movslq	%eax, %rsi
	call	tell
	movq	%r13, %rsi
	movq	%r14, %rdi
	leaq	.LC37(%rip), %r14
	call	symlink@PLT
	leaq	.LC31(%rip), %rdi
	movslq	%eax, %rsi
	call	tell
	movq	%r15, %rsi
	leaq	.LC33(%rip), %rdi
	call	symlink@PLT
	leaq	.LC34(%rip), %rdi
	movslq	%eax, %rsi
	call	tell
	leaq	.LC35(%rip), %rsi
	movq	%rsi, %rdi
	call	symlink@PLT
	leaq	.LC36(%rip), %rdi
	movslq	%eax, %rsi
	call	tell
	leaq	.LC38(%rip), %rcx
	movq	%r14, %rsi
	movq	%rcx, %rdi
	call	symlink@PLT
	leaq	.LC39(%rip), %rdi
	movslq	%eax, %rsi
	call	tell
	movq	%r12, %rdi
	call	kind
	movq	%r13, %rdi
	call	kind
	leaq	.LC40(%rip), %rdi
	call	kind
	movq	%r15, %rdi
	call	kind
	leaq	.LC35(%rip), %rdi
	call	kind
	movq	%r14, %rdi
	call	kind
	movq	%r12, %rdi
	call	get
	leaq	.LC41(%rip), %rdi
	call	get
	leaq	.LC42(%rip), %r9
	movq	%r9, %rdi
	call	get
	leaq	.LC35(%rip), %rdi
	call	get
	movq	%r14, %rdi
	call	get
	movq	%r12, %rdi
	call	target
	movq	%r13, %rdi
	call	target
	movq	%r15, %rdi
	call	target
	movq	%rbp, %rdi
	call	target
	leaq	.LC40(%rip), %rdi
	call	target
	leaq	.LC43(%rip), %rdi
	call	target
	leaq	140(%rsp), %rax
	movl	$3, %edx
	movq	%r15, %rdi
	movq	%rax, %rsi
	movq	%rax, 8(%rsp)
	call	readlink@PLT
	leaq	.LC44(%rip), %rdi
	movq	%rax, %rsi
	call	tell
	movq	8(%rsp), %rdi
	call	puts@PLT
	movq	8(%rsp), %rsi
	xorl	%edx, %edx
	movq	%r15, %rdi
	call	readlink@PLT
	leaq	.LC45(%rip), %rdi
	movq	%rax, %rsi
	call	tell
	movq	%r12, %rdi
	call	where
	leaq	.LC42(%rip), %r9
	movq	%r9, %rdi
	call	where
	leaq	.LC46(%rip), %rdi
	call	where
	leaq	.LC35(%rip), %rdi
	call	where
	movq	%r14, %rdi
	call	where
	leaq	.LC47(%rip), %rdi
	call	where
	leaq	.LC48(%rip), %rdi
	call	where
	leaq	.LC49(%rip), %rdi
	call	where
	leaq	.LC50(%rip), %rdi
	call	where
	leaq	.LC0(%rip), %r8
	movq	%r8, %rdi
	call	where
	leaq	.LC51(%rip), %rdi
	call	where
	leaq	.LC52(%rip), %rdi
	call	where
	leaq	.LC53(%rip), %rsi
	movq	%r12, %rdi
	call	put
	movq	%rbp, %rdi
	leaq	.LC64(%rip), %rbp
	call	get
	movl	$420, %edx
	movq	%r14, %rdi
	xorl	%eax, %eax
	movl	$193, %esi
	call	open@PLT
	leaq	.LC54(%rip), %rdi
	movslq	%eax, %rsi
	call	tell
	leaq	.LC55(%rip), %rsi
	movq	%r14, %rdi
	call	put
	leaq	.LC38(%rip), %rcx
	movq	%rcx, %rdi
	call	get
	movl	$131072, %esi
	movq	%r12, %rdi
	xorl	%eax, %eax
	call	open@PLT
	leaq	.LC56(%rip), %rdi
	movslq	%eax, %rsi
	call	tell
	movq	%r13, %rdi
	movl	$196608, %esi
	xorl	%eax, %eax
	call	open@PLT
	leaq	.LC57(%rip), %rdi
	movslq	%eax, %rsi
	call	tell
	movq	%r13, %rdi
	movl	$493, %esi
	call	mkdir@PLT
	leaq	.LC58(%rip), %rdi
	movslq	%eax, %rsi
	call	tell
	movq	%r13, %rdi
	call	rmdir@PLT
	leaq	.LC59(%rip), %rdi
	movslq	%eax, %rsi
	call	tell
	leaq	.LC40(%rip), %rdi
	call	rmdir@PLT
	leaq	.LC60(%rip), %rdi
	movslq	%eax, %rsi
	call	tell
	leaq	.LC40(%rip), %rdi
	call	unlink@PLT
	leaq	.LC61(%rip), %rdi
	movslq	%eax, %rsi
	call	tell
	leaq	.LC62(%rip), %rsi
	movq	%r12, %rdi
	call	rename@PLT
	leaq	.LC63(%rip), %rdi
	movslq	%eax, %rsi
	call	tell
	movq	%rbp, %rdi
	call	target
	movq	%rbp, %rdi
	leaq	.LC65(%rip), %rbp
	call	get
	movq	%rbp, %rsi
	movq	%r13, %rdi
	call	link@PLT
	leaq	.LC66(%rip), %rdi
	movslq	%eax, %rsi
	call	tell
	movq	%rbp, %rdi
	call	target
	movq	%rbp, %rdi
	leaq	.LC67(%rip), %rbp
	call	kind
	movq	%rbp, %rcx
	movl	$-100, %edx
	movq	%r14, %rsi
	movl	$1024, %r8d
	movl	$-100, %edi
	call	linkat@PLT
	leaq	.LC68(%rip), %rdi
	movslq	%eax, %rsi
	call	tell
	movq	%rbp, %rdi
	leaq	.LC70(%rip), %rbp
	call	kind
	movq	%r13, %rdi
	call	chdir@PLT
	leaq	.LC69(%rip), %rdi
	movslq	%eax, %rsi
	call	tell
	movq	%rbp, %rdi
	call	where
	movq	%rbp, %rdi
	call	opendir@PLT
	xorl	%edx, %edx
	leaq	24(%rsp), %rsi
	movq	%rbp, %rdi
	movq	alphasort64@GOTPCREL(%rip), %rcx
	movq	%rax, %r13
	call	scandir64@PLT
	testl	%eax, %eax
	jle	.L49
	cltq
	xorl	%r14d, %r14d
	leaq	.LC71(%rip), %r12
	leaq	0(,%rax,8), %rbp
	.p2align 4,,10
	.p2align 3
.L50:
	movq	24(%rsp), %rax
	movq	%r12, %rdi
	movq	(%rax,%r14), %rsi
	xorl	%eax, %eax
	addq	$8, %r14
	movzbl	18(%rsi), %edx
	addq	$19, %rsi
	call	printf@PLT
	cmpq	%r14, %rbp
	jne	.L50
.L49:
	movq	%r13, %rdi
	leaq	.LC72(%rip), %r14
	leaq	.LC74(%rip), %rbp
	call	dirfd@PLT
	movq	8(%rsp), %rdx
	movq	%r14, %rsi
	movl	$3, %ecx
	movl	%eax, %edi
	leaq	.LC75(%rip), %r12
	call	readlinkat@PLT
	leaq	.LC73(%rip), %rdi
	movq	%rax, %rsi
	call	tell
	movq	%r13, %rdi
	call	dirfd@PLT
	movq	%rbp, %rdx
	movq	%r12, %rdi
	movl	%eax, %esi
	call	symlinkat@PLT
	leaq	.LC76(%rip), %rdi
	movslq	%eax, %rsi
	call	tell
	movq	%rbp, %rdi
	call	target
	movq	%r13, %rdi
	leaq	128(%rsp), %r13
	call	closedir@PLT
	movq	%rbp, %xmm0
	movq	%r14, %xmm1
	leaq	.LC77(%rip), %rax
	punpcklqdq	%xmm1, %xmm0
	movq	%rax, %xmm2
	leaq	32(%rsp), %rbp
	movaps	%xmm0, 32(%rsp)
	movq	%r12, %xmm0
	leaq	.LC79(%rip), %rax
	leaq	.LC78(%rip), %rcx
	punpcklqdq	%xmm2, %xmm0
	movq	%rax, %xmm3
	leaq	.LC81(%rip), %rax
	movaps	%xmm0, 48(%rsp)
	movq	%rcx, %xmm0
	movq	%rax, %xmm4
	leaq	.LC80(%rip), %rcx
	punpcklqdq	%xmm3, %xmm0
	leaq	.LC83(%rip), %rax
	movaps	%xmm0, 64(%rsp)
	movq	%rcx, %xmm0
	movq	%rax, %xmm5
	leaq	.LC82(%rip), %rcx
	punpcklqdq	%xmm4, %xmm0
	leaq	.LC85(%rip), %rax
	movaps	%xmm0, 80(%rsp)
	movq	%rcx, %xmm0
	movq	%rax, %xmm6
	leaq	.LC84(%rip), %rcx
	punpcklqdq	%xmm5, %xmm0
	movaps	%xmm0, 96(%rsp)
	movq	%rcx, %xmm0
	punpcklqdq	%xmm6, %xmm0
	movaps	%xmm0, 112(%rsp)
	jmp	.L52
	.p2align 4,,10
	.p2align 3
.L51:
	addq	$8, %rbp
	cmpq	%r13, %rbp
	je	.L61
.L52:
	movq	0(%rbp), %r12
	movq	%r12, %rdi
	call	remove@PLT
	testl	%eax, %eax
	jns	.L51
	movq	$-1, %rsi
	movq	%r12, %rdi
	addq	$8, %rbp
	call	tell
	cmpq	%r13, %rbp
	jne	.L52
.L61:
	movq	%rbx, %rdi
	call	rmdir@PLT
	shrl	$31, %eax
	jmp	.L44
.L48:
	movl	$1, %eax
.L44:
	movq	168(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L62
	addq	$184, %rsp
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
.L62:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE6:
	.size	main, .-main
	.local	base
	.comm	base,4096,32
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC86:
	.quad	7956009167732175919
	.quad	6365935209750754155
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
