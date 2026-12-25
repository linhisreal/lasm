	.file	"folders.c"
	.text
	.p2align 4
	.type	plain, @function
plain:
.LFB3:
	.cfi_startproc
	endbr64
	xorl	%eax, %eax
	cmpb	$46, 19(%rdi)
	setne	%al
	ret
	.cfi_endproc
.LFE3:
	.size	plain, .-plain
	.p2align 4
	.type	late, @function
late:
.LFB5:
	.cfi_startproc
	endbr64
	xorl	%eax, %eax
	cmpb	$97, 19(%rdi)
	setg	%al
	ret
	.cfi_endproc
.LFE5:
	.size	late, .-late
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"w"
	.text
	.p2align 4
	.type	put, @function
put:
.LFB1:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsi, %rbp
	leaq	.LC0(%rip), %rsi
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	call	fopen@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	movq	%rax, %rbx
	call	fputs@PLT
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	movq	%rbx, %rdi
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	jmp	fclose@PLT
	.cfi_endproc
.LFE1:
	.size	put, .-put
	.section	.rodata.str1.1
.LC1:
	.string	"/"
.LC2:
	.string	""
.LC3:
	.string	"%s has %d:"
.LC4:
	.string	" %s%s"
	.text
	.p2align 4
	.type	list, @function
list:
.LFB4:
	.cfi_startproc
	pushq	%r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	leaq	plain(%rip), %rdx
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
	movq	%rdi, %rbx
	subq	$16, %rsp
	.cfi_def_cfa_offset 64
	movq	alphasort64@GOTPCREL(%rip), %rcx
	movq	%fs:40, %rax
	movq	%rax, 8(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %rsi
	call	scandir64@PLT
	movq	%rbx, %rsi
	leaq	.LC3(%rip), %rdi
	movslq	%eax, %rbp
	xorl	%eax, %eax
	movl	%ebp, %edx
	call	printf@PLT
	testl	%ebp, %ebp
	jle	.L7
	salq	$3, %rbp
	xorl	%ebx, %ebx
	leaq	.LC4(%rip), %r14
	leaq	.LC2(%rip), %r13
	leaq	.LC1(%rip), %r12
	.p2align 4,,10
	.p2align 3
.L9:
	movq	(%rsp), %rax
	movq	%r12, %rdx
	movq	%r14, %rdi
	movq	(%rax,%rbx), %rsi
	cmpb	$4, 18(%rsi)
	cmovne	%r13, %rdx
	addq	$19, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movq	(%rsp), %rax
	movq	(%rax,%rbx), %rdi
	addq	$8, %rbx
	call	free@PLT
	cmpq	%rbx, %rbp
	jne	.L9
.L7:
	movl	$10, %edi
	call	putchar@PLT
	movq	(%rsp), %rdi
	call	free@PLT
	movq	8(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L14
	addq	$16, %rsp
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
.L14:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE4:
	.size	list, .-list
	.section	.rodata.str1.1
.LC5:
	.string	" "
.LC6:
	.string	"%s %ld"
.LC7:
	.string	"%s%s\n"
	.text
	.p2align 4
	.type	said, @function
said:
.LFB0:
	.cfi_startproc
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rsi, %rdx
	movq	%rsi, %rbx
	xorl	%eax, %eax
	movq	%rdi, %rsi
	leaq	.LC6(%rip), %rdi
	call	printf@PLT
	leaq	.LC2(%rip), %rdx
	movq	%rdx, %rsi
	testq	%rbx, %rbx
	js	.L20
.L16:
	leaq	.LC7(%rip), %rdi
	xorl	%eax, %eax
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	jmp	printf@PLT
.L20:
	.cfi_restore_state
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	leaq	.LC5(%rip), %rsi
	movq	%rax, %rdx
	jmp	.L16
	.cfi_endproc
.LFE0:
	.size	said, .-said
	.section	.rodata.str1.1
.LC8:
	.string	"%s %o %d %ld\n"
	.text
	.p2align 4
	.type	show, @function
show:
.LFB2:
	.cfi_startproc
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	subq	$160, %rsp
	.cfi_def_cfa_offset 176
	movq	%fs:40, %rax
	movq	%rax, 152(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %rsi
	call	stat@PLT
	testl	%eax, %eax
	js	.L29
	movl	24(%rsp), %edx
	xorl	%r8d, %r8d
	testb	$-128, %dh
	jne	.L30
.L24:
	movl	16(%rsp), %ecx
	movq	%rbx, %rsi
	leaq	.LC8(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
.L21:
	movq	152(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L31
	addq	$160, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
.L30:
	.cfi_restore_state
	movq	48(%rsp), %r8
	jmp	.L24
.L29:
	movslq	%eax, %rsi
	movq	%rbx, %rdi
	call	said
	jmp	.L21
.L31:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2:
	.size	show, .-show
	.section	.rodata.str1.1
.LC9:
	.string	"a"
.LC10:
	.string	"mkdir"
.LC11:
	.string	"again"
.LC12:
	.string	"x/y"
.LC13:
	.string	"no parent"
.LC14:
	.string	"a/b"
.LC15:
	.string	"inside"
.LC16:
	.string	"1"
.LC17:
	.string	"a/one"
.LC18:
	.string	"22"
.LC19:
	.string	"a/two"
.LC20:
	.string	"a/one/c"
.LC21:
	.string	"in a file"
.LC22:
	.string	"%s has %d late:"
.LC23:
	.string	"a/./b/../one"
.LC24:
	.string	"a/three"
.LC25:
	.string	"a/one/"
.LC26:
	.string	"not empty"
.LC27:
	.string	"a file"
.LC28:
	.string	"a folder"
.LC29:
	.string	"a/."
.LC30:
	.string	"dot"
.LC31:
	.string	"read a folder"
.LC32:
	.string	"write to one"
.LC33:
	.string	"one"
.LC34:
	.string	"openat"
.LC35:
	.string	"c"
.LC36:
	.string	"mkdirat"
.LC37:
	.string	"unlinkat"
.LC38:
	.string	"at a file"
.LC39:
	.string	"no such"
.LC40:
	.string	"entries"
.LC41:
	.string	"closedir"
.LC42:
	.string	"opendir"
.LC43:
	.string	"chdir"
.LC44:
	.string	"/a/b"
.LC45:
	.string	"short"
.LC46:
	.string	"333"
.LC47:
	.string	"three"
.LC48:
	.string	"../b/three"
.LC49:
	.string	"../.."
.LC50:
	.string	"up"
.LC51:
	.string	"nowhere"
.LC52:
	.string	"a/b/a"
.LC53:
	.string	"into itself"
.LC54:
	.string	"file to folder"
.LC55:
	.string	"folder to file"
.LC56:
	.string	"moved"
.LC57:
	.string	"move"
.LC58:
	.string	"moved/three"
.LC59:
	.string	"remove"
	.text
	.p2align 4
	.type	folders, @function
folders:
.LFB7:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movl	$511, %esi
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	leaq	.LC14(%rip), %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	leaq	.LC9(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rbp, %rdi
	subq	$312, %rsp
	.cfi_def_cfa_offset 368
	movq	%fs:40, %rax
	movq	%rax, 296(%rsp)
	xorl	%eax, %eax
	call	mkdir@PLT
	leaq	.LC10(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movl	$511, %esi
	movq	%rbp, %rdi
	call	mkdir@PLT
	leaq	.LC11(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movl	$511, %esi
	leaq	.LC12(%rip), %rdi
	call	mkdir@PLT
	leaq	.LC13(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movl	$488, %esi
	movq	%r12, %rdi
	call	mkdir@PLT
	leaq	.LC15(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	leaq	.LC16(%rip), %rsi
	leaq	.LC17(%rip), %rdi
	call	put
	leaq	.LC18(%rip), %rsi
	leaq	.LC19(%rip), %rdi
	call	put
	movl	$511, %esi
	leaq	.LC20(%rip), %rdi
	call	mkdir@PLT
	leaq	.LC21(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movq	%rbp, %rdi
	call	list
	leaq	24(%rsp), %rax
	movq	alphasort@GOTPCREL(%rip), %rcx
	movq	%rbp, %rdi
	leaq	late(%rip), %rdx
	movq	%rax, %rsi
	movq	%rax, 8(%rsp)
	call	scandir@PLT
	movq	%rbp, %rsi
	leaq	.LC22(%rip), %rdi
	movslq	%eax, %rbx
	xorl	%eax, %eax
	movl	%ebx, %edx
	call	printf@PLT
	testl	%ebx, %ebx
	jle	.L33
	salq	$3, %rbx
	xorl	%r15d, %r15d
	leaq	.LC2(%rip), %r14
	leaq	.LC1(%rip), %r13
	.p2align 4,,10
	.p2align 3
.L35:
	movq	24(%rsp), %rax
	movq	%r13, %rdx
	leaq	.LC4(%rip), %rdi
	movq	(%rax,%r15), %rsi
	cmpb	$4, 18(%rsi)
	cmovne	%r14, %rdx
	addq	$19, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movq	24(%rsp), %rax
	movq	(%rax,%r15), %rdi
	addq	$8, %r15
	call	free@PLT
	cmpq	%rbx, %r15
	jne	.L35
.L33:
	movl	$10, %edi
	leaq	.LC33(%rip), %r13
	call	putchar@PLT
	movq	24(%rsp), %rdi
	call	free@PLT
	movq	%rbp, %rdi
	call	show
	movq	%r12, %rdi
	call	show
	leaq	.LC19(%rip), %rdi
	call	show
	leaq	.LC23(%rip), %rdi
	call	show
	leaq	.LC24(%rip), %rdi
	call	show
	leaq	.LC25(%rip), %rdi
	call	show
	movq	%rbp, %rdi
	call	rmdir@PLT
	leaq	.LC26(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	leaq	.LC17(%rip), %rdi
	call	rmdir@PLT
	leaq	.LC27(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movq	%r12, %rdi
	call	unlink@PLT
	leaq	.LC28(%rip), %rdi
	movslq	%eax, %rsi
	shrq	$63, %rsi
	call	said
	leaq	.LC29(%rip), %rdi
	call	rmdir@PLT
	leaq	.LC30(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	xorl	%esi, %esi
	movq	%rbp, %rdi
	xorl	%eax, %eax
	call	open@PLT
	movq	8(%rsp), %r15
	movl	$1, %edx
	movl	%eax, %edi
	movl	%eax, %ebx
	movq	%r15, %rsi
	call	read@PLT
	leaq	.LC31(%rip), %rdi
	movq	%rax, %rsi
	call	said
	movl	$1, %esi
	movq	%rbp, %rdi
	xorl	%eax, %eax
	call	open@PLT
	leaq	.LC32(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	xorl	%edx, %edx
	movq	%r13, %rsi
	movl	%ebx, %edi
	xorl	%eax, %eax
	call	openat@PLT
	movl	$1, %edx
	movq	%r15, %rsi
	leaq	.LC35(%rip), %r15
	movl	%eax, %edi
	movl	%eax, %r14d
	call	read@PLT
	leaq	.LC34(%rip), %rdi
	movq	%rax, %rsi
	call	said
	movl	$511, %edx
	movl	%ebx, %edi
	movq	%r15, %rsi
	call	mkdirat@PLT
	leaq	.LC36(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movl	$512, %edx
	movl	%ebx, %edi
	movq	%r15, %rsi
	call	unlinkat@PLT
	leaq	.LC37(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	xorl	%edx, %edx
	movq	%r13, %rsi
	movl	%r14d, %edi
	xorl	%eax, %eax
	call	openat@PLT
	leaq	.LC38(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	xorl	%edx, %edx
	movq	%r13, %rsi
	movl	$99, %edi
	xorl	%eax, %eax
	call	openat@PLT
	leaq	.LC39(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movl	%r14d, %edi
	call	close@PLT
	movl	%ebx, %edi
	xorl	%ebx, %ebx
	call	close@PLT
	movq	%rbp, %rdi
	call	opendir@PLT
	movq	%rax, %r13
	jmp	.L36
	.p2align 4,,10
	.p2align 3
.L37:
	addl	$1, %ebx
.L36:
	movq	%r13, %rdi
	call	readdir64@PLT
	testq	%rax, %rax
	jne	.L37
	movq	%r13, %rdi
	call	rewinddir@PLT
	jmp	.L38
	.p2align 4,,10
	.p2align 3
.L39:
	addl	$1, %ebx
.L38:
	movq	%r13, %rdi
	call	readdir64@PLT
	testq	%rax, %rax
	jne	.L39
	movslq	%ebx, %rsi
	leaq	.LC40(%rip), %rdi
	call	said
	movq	%r13, %rdi
	leaq	32(%rsp), %r13
	call	closedir@PLT
	leaq	.LC41(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	leaq	.LC17(%rip), %rdi
	call	opendir@PLT
	leaq	.LC42(%rip), %rdi
	cmpq	$1, %rax
	sbbq	%rsi, %rsi
	call	said
	xorl	%esi, %esi
	xorl	%edi, %edi
	call	getcwd@PLT
	movq	%r12, %rdi
	movq	%rax, %rbx
	call	chdir@PLT
	leaq	.LC43(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movq	%r13, %rdi
	movl	$256, %esi
	call	getcwd@PLT
	leaq	.LC44(%rip), %rsi
	movq	%r13, %rdi
	call	strstr@PLT
	movq	%rax, %rdi
	call	puts@PLT
	movq	%r13, %rdi
	movl	$3, %esi
	leaq	.LC51(%rip), %r13
	call	getcwd@PLT
	leaq	.LC45(%rip), %rdi
	cmpq	$1, %rax
	sbbq	%rsi, %rsi
	call	said
	leaq	.LC46(%rip), %rsi
	leaq	.LC47(%rip), %rdi
	call	put
	leaq	.LC48(%rip), %rdi
	call	show
	leaq	.LC49(%rip), %rdi
	call	chdir@PLT
	leaq	.LC50(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movq	%r13, %rdi
	call	chdir@PLT
	movq	%r13, %rdi
	leaq	.LC56(%rip), %r13
	movslq	%eax, %rsi
	call	said
	movq	%r12, %rdi
	call	list
	movq	%rbp, %rdi
	leaq	.LC52(%rip), %rsi
	call	rename@PLT
	leaq	.LC53(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movq	%r12, %rsi
	leaq	.LC17(%rip), %rdi
	call	rename@PLT
	leaq	.LC54(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	leaq	.LC17(%rip), %rsi
	movq	%r12, %rdi
	call	rename@PLT
	leaq	.LC55(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movq	%r13, %rsi
	movq	%r12, %rdi
	call	rename@PLT
	leaq	.LC57(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movq	%rbp, %rdi
	leaq	.LC59(%rip), %rbp
	call	list
	movq	%r13, %rdi
	call	list
	leaq	.LC58(%rip), %rdi
	call	remove@PLT
	movq	%rbp, %rdi
	movslq	%eax, %rsi
	call	said
	movq	%r13, %rdi
	call	remove@PLT
	movq	%rbp, %rdi
	movslq	%eax, %rsi
	call	said
	movq	%rbx, %rdi
	call	free@PLT
	movq	296(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L44
	addq	$312, %rsp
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
.L44:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE7:
	.size	folders, .-folders
	.section	.rodata.str1.1
.LC60:
	.string	"cba"
.LC61:
	.string	"missing"
.LC62:
	.string	"text"
.LC63:
	.string	"locked"
.LC64:
	.string	"chmod"
.LC65:
	.string	"write"
.LC66:
	.string	"read"
.LC67:
	.string	"access"
.LC68:
	.string	"shut"
.LC69:
	.string	"a/new"
.LC70:
	.string	"create"
.LC71:
	.string	"unlink"
.LC72:
	.string	"%o"
.LC73:
	.string	"mine"
.LC74:
	.string	" %o\n"
.LC75:
	.string	"rmdir"
.LC76:
	.string	"scratch"
.LC77:
	.string	"%s %ld\n"
.LC78:
	.string	"%ld"
.LC79:
	.string	" %c"
.LC80:
	.string	" %d\n"
.LC81:
	.string	"tXXXXXX"
.LC82:
	.string	"%o %d\n"
.LC83:
	.string	"0123456789"
.LC84:
	.string	"shorter"
.LC85:
	.string	"longer"
.LC86:
	.string	"z"
.LC87:
	.string	"%d"
.LC88:
	.string	"still open"
.LC89:
	.string	"closed"
.LC90:
	.string	"by name"
.LC91:
	.string	"folder"
.LC92:
	.string	"bad name"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB10:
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
	leaq	.LC73(%rip), %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	leaq	.LC19(%rip), %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	leaq	.LC67(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	leaq	.LC63(%rip), %rbx
	subq	$216, %rsp
	.cfi_def_cfa_offset 272
	movq	%fs:40, %rax
	movq	%rax, 200(%rsp)
	xorl	%eax, %eax
	call	folders
	movq	%rbx, %rdi
	leaq	.LC62(%rip), %rsi
	call	put
	movq	%rbx, %rdi
	movl	$292, %esi
	call	chmod@PLT
	leaq	.LC64(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movq	%rbx, %rdi
	movl	$1, %esi
	xorl	%eax, %eax
	call	open@PLT
	leaq	.LC65(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	xorl	%esi, %esi
	movq	%rbx, %rdi
	xorl	%eax, %eax
	call	open@PLT
	leaq	.LC66(%rip), %rdi
	movslq	%eax, %rsi
	shrq	$63, %rsi
	call	said
	movq	%rbx, %rdi
	movl	$4, %esi
	call	access@PLT
	movq	%rbp, %rdi
	movslq	%eax, %rsi
	call	said
	movq	%rbx, %rdi
	movl	$2, %esi
	call	access@PLT
	movq	%rbp, %rdi
	movslq	%eax, %rsi
	call	said
	xorl	%esi, %esi
	leaq	.LC61(%rip), %rdi
	call	access@PLT
	movq	%rbp, %rdi
	leaq	.LC9(%rip), %rbp
	movslq	%eax, %rsi
	call	said
	movq	%rbp, %rdi
	movl	$320, %esi
	call	chmod@PLT
	leaq	.LC68(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movl	$384, %edx
	movl	$65, %esi
	xorl	%eax, %eax
	leaq	.LC69(%rip), %rdi
	call	open@PLT
	leaq	.LC70(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movq	%r12, %rdi
	call	unlink@PLT
	leaq	.LC71(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movq	%rbp, %rdi
	movl	$384, %esi
	call	chmod@PLT
	xorl	%esi, %esi
	movq	%r12, %rdi
	xorl	%eax, %eax
	call	open@PLT
	leaq	.LC15(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movl	$448, %esi
	movq	%rbp, %rdi
	call	chmod@PLT
	movl	$63, %edi
	call	umask@PLT
	leaq	.LC72(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movl	$438, %edx
	movq	%r13, %rdi
	xorl	%eax, %eax
	movl	$65, %esi
	call	open@PLT
	movl	%eax, %edi
	call	close@PLT
	movl	$18, %edi
	call	umask@PLT
	leaq	.LC74(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r13, %rdi
	call	show
	movq	%r13, %rdi
	call	unlink@PLT
	movq	%rbx, %rdi
	leaq	176(%rsp), %rbx
	call	unlink@PLT
	leaq	.LC17(%rip), %rdi
	call	unlink@PLT
	movq	%r12, %rdi
	leaq	.LC75(%rip), %r12
	call	unlink@PLT
	movq	%rbp, %rdi
	call	rmdir@PLT
	movq	%r12, %rdi
	movslq	%eax, %rsi
	call	said
	pxor	%xmm0, %xmm0
	movabsq	$24866934413088884, %rax
	movl	$1482184820, 153(%rsp)
	movq	%rax, 160(%rsp)
	subq	$16, %rax
	movaps	%xmm0, 176(%rsp)
	movq	%rax, 168(%rsp)
	movl	$5789784, 156(%rsp)
	call	tmpfile@PLT
	movl	$7, %edx
	movl	$1, %esi
	leaq	.LC76(%rip), %rdi
	movq	%rax, %rcx
	movq	%rax, %rbp
	call	fwrite@PLT
	movq	%rbp, %rdi
	call	rewind@PLT
	movq	%rbp, %rdx
	movl	$16, %esi
	movq	%rbx, %rdi
	call	fgets@PLT
	movq	%rbp, %rdi
	call	ftell@PLT
	movq	%rbx, %rsi
	leaq	.LC77(%rip), %rdi
	leaq	.LC60(%rip), %rbx
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	printf@PLT
	movl	$99, %edi
	.p2align 4,,10
	.p2align 3
.L46:
	movq	%rbp, %rsi
	addq	$1, %rbx
	call	ungetc@PLT
	movsbl	(%rbx), %edi
	testb	%dil, %dil
	jne	.L46
	movq	%rbp, %rdi
	leaq	.LC80(%rip), %r14
	movq	%rsp, %r15
	call	ftell@PLT
	leaq	.LC78(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbp, %rdi
	call	fgetc@PLT
	leaq	.LC79(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbp, %rdi
	call	fgetc@PLT
	movl	%eax, %edi
	call	putchar@PLT
	movq	%rbp, %rdi
	call	fgetc@PLT
	movl	%eax, %edi
	call	putchar@PLT
	movq	%rbp, %rdi
	call	fgetc@PLT
	movq	%r14, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbp, %rdi
	leaq	160(%rsp), %rbp
	call	fclose@PLT
	movq	%rbp, %rdi
	call	mkstemp@PLT
	leaq	.LC81(%rip), %rsi
	movq	%rbp, %rdi
	movl	%eax, %ebx
	call	strcmp@PLT
	leaq	.LC61(%rip), %rdi
	testl	%eax, %eax
	cmove	%rbp, %rdi
	call	show
	movl	%ebx, %edi
	movq	%r15, %rsi
	call	fstat@PLT
	movl	48(%rsp), %edx
	movl	24(%rsp), %esi
	xorl	%eax, %eax
	leaq	.LC82(%rip), %rdi
	call	printf@PLT
	movl	$10, %edx
	movl	%ebx, %edi
	leaq	.LC83(%rip), %rsi
	call	write@PLT
	movl	%ebx, %edi
	movl	$4, %esi
	call	ftruncate@PLT
	leaq	.LC84(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movl	%ebx, %edi
	movl	$6, %esi
	call	ftruncate@PLT
	leaq	.LC85(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movl	%ebx, %edi
	call	dup@PLT
	movl	$1, %edx
	leaq	.LC86(%rip), %rsi
	movl	%eax, %edi
	movl	%eax, %r13d
	call	write@PLT
	movl	%ebx, %edi
	movq	%r15, %rsi
	call	fstat@PLT
	movl	48(%rsp), %esi
	leaq	.LC87(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movl	%ebx, %edi
	movl	$20, %esi
	call	dup2@PLT
	movq	%r14, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movl	%ebx, %edi
	leaq	168(%rsp), %rbx
	call	close@PLT
	movl	%r13d, %edi
	call	close@PLT
	movl	$2, %esi
	movl	$20, %edi
	call	ftruncate@PLT
	leaq	.LC88(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movl	$20, %edi
	call	close@PLT
	movl	$2, %esi
	movl	$20, %edi
	call	ftruncate@PLT
	leaq	.LC89(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movl	$1, %esi
	movq	%rbp, %rdi
	call	truncate@PLT
	leaq	.LC90(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movq	%rbp, %rdi
	call	unlink@PLT
	movq	%rbx, %rdi
	call	mkdtemp@PLT
	leaq	.LC91(%rip), %rdi
	cmpq	$1, %rax
	sbbq	%rsi, %rsi
	call	said
	movq	%rbx, %rdi
	call	rmdir@PLT
	movq	%r12, %rdi
	movslq	%eax, %rsi
	call	said
	leaq	153(%rsp), %rdi
	call	mkstemp@PLT
	leaq	.LC92(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movq	200(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L52
	addq	$216, %rsp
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
.L52:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE10:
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
