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
	jle	.L6
	salq	$3, %rbp
	xorl	%ebx, %ebx
	leaq	.LC4(%rip), %r14
	leaq	.LC2(%rip), %r13
	leaq	.LC1(%rip), %r12
	.p2align 4,,10
	.p2align 3
.L8:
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
	jne	.L8
.L6:
	movl	$10, %edi
	call	putchar@PLT
	movq	(%rsp), %rdi
	call	free@PLT
	movq	8(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L13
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
.L13:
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
	js	.L19
.L15:
	leaq	.LC7(%rip), %rdi
	xorl	%eax, %eax
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	jmp	printf@PLT
.L19:
	.cfi_restore_state
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	leaq	.LC5(%rip), %rsi
	movq	%rax, %rdx
	jmp	.L15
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
	js	.L28
	movl	24(%rsp), %edx
	xorl	%r8d, %r8d
	testb	$-128, %dh
	jne	.L29
.L23:
	movl	16(%rsp), %ecx
	movq	%rbx, %rsi
	leaq	.LC8(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
.L20:
	movq	152(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L30
	addq	$160, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
.L29:
	.cfi_restore_state
	movq	48(%rsp), %r8
	jmp	.L23
.L28:
	movslq	%eax, %rsi
	movq	%rbx, %rdi
	call	said
	jmp	.L20
.L30:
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
	.string	"a/./b/../one"
.LC23:
	.string	"a/three"
.LC24:
	.string	"a/one/"
.LC25:
	.string	"not empty"
.LC26:
	.string	"a file"
.LC27:
	.string	"a folder"
.LC28:
	.string	"a/."
.LC29:
	.string	"dot"
.LC30:
	.string	"read a folder"
.LC31:
	.string	"write to one"
.LC32:
	.string	"one"
.LC33:
	.string	"openat"
.LC34:
	.string	"c"
.LC35:
	.string	"mkdirat"
.LC36:
	.string	"unlinkat"
.LC37:
	.string	"at a file"
.LC38:
	.string	"no such"
.LC39:
	.string	"entries"
.LC40:
	.string	"closedir"
.LC41:
	.string	"opendir"
.LC42:
	.string	"chdir"
.LC43:
	.string	"/a/b"
.LC44:
	.string	"short"
.LC45:
	.string	"333"
.LC46:
	.string	"three"
.LC47:
	.string	"../b/three"
.LC48:
	.string	"../.."
.LC49:
	.string	"up"
.LC50:
	.string	"nowhere"
.LC51:
	.string	"a/b/a"
.LC52:
	.string	"into itself"
.LC53:
	.string	"file to folder"
.LC54:
	.string	"folder to file"
.LC55:
	.string	"moved"
.LC56:
	.string	"move"
.LC57:
	.string	"moved/three"
.LC58:
	.string	"remove"
	.text
	.p2align 4
	.type	folders, @function
folders:
.LFB5:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movl	$511, %esi
	leaq	.LC32(%rip), %r15
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	leaq	.LC17(%rip), %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	leaq	.LC14(%rip), %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	leaq	.LC9(%rip), %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movq	%r12, %rdi
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	leaq	.LC19(%rip), %rbx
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
	movq	%r12, %rdi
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
	movq	%r13, %rdi
	call	mkdir@PLT
	leaq	.LC15(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	leaq	.LC16(%rip), %rsi
	movq	%r14, %rdi
	call	put
	movq	%rbx, %rdi
	leaq	.LC18(%rip), %rsi
	call	put
	movl	$511, %esi
	leaq	.LC20(%rip), %rdi
	call	mkdir@PLT
	leaq	.LC21(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movq	%r12, %rdi
	call	list
	movq	%r12, %rdi
	call	show
	movq	%r13, %rdi
	call	show
	movq	%rbx, %rdi
	call	show
	leaq	.LC22(%rip), %rdi
	call	show
	leaq	.LC23(%rip), %rdi
	call	show
	leaq	.LC24(%rip), %rdi
	call	show
	movq	%r12, %rdi
	call	rmdir@PLT
	leaq	.LC25(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movq	%r14, %rdi
	call	rmdir@PLT
	leaq	.LC26(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movq	%r13, %rdi
	call	unlink@PLT
	leaq	.LC27(%rip), %rdi
	movslq	%eax, %rsi
	shrq	$63, %rsi
	call	said
	leaq	.LC28(%rip), %rdi
	call	rmdir@PLT
	leaq	.LC29(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	xorl	%esi, %esi
	movq	%r12, %rdi
	xorl	%eax, %eax
	call	open@PLT
	leaq	31(%rsp), %rcx
	movl	$1, %edx
	movq	%rcx, %rsi
	movl	%eax, %edi
	movq	%rcx, 8(%rsp)
	movl	%eax, %ebx
	call	read@PLT
	leaq	.LC30(%rip), %rdi
	movq	%rax, %rsi
	call	said
	movl	$1, %esi
	movq	%r12, %rdi
	xorl	%eax, %eax
	call	open@PLT
	leaq	.LC31(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movl	%ebx, %edi
	xorl	%edx, %edx
	movq	%r15, %rsi
	xorl	%eax, %eax
	call	openat@PLT
	movq	8(%rsp), %rsi
	movl	$1, %edx
	movl	%eax, %edi
	movl	%eax, %ebp
	call	read@PLT
	leaq	.LC33(%rip), %rdi
	movq	%rax, %rsi
	call	said
	leaq	.LC34(%rip), %rcx
	movl	$511, %edx
	movl	%ebx, %edi
	movq	%rcx, %rsi
	call	mkdirat@PLT
	leaq	.LC35(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	leaq	.LC34(%rip), %rcx
	movl	$512, %edx
	movl	%ebx, %edi
	movq	%rcx, %rsi
	call	unlinkat@PLT
	leaq	.LC36(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	xorl	%edx, %edx
	movl	%ebp, %edi
	movq	%r15, %rsi
	xorl	%eax, %eax
	call	openat@PLT
	leaq	.LC37(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	xorl	%edx, %edx
	movq	%r15, %rsi
	movl	$99, %edi
	xorl	%eax, %eax
	call	openat@PLT
	leaq	.LC38(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movl	%ebp, %edi
	call	close@PLT
	movl	%ebx, %edi
	xorl	%ebx, %ebx
	call	close@PLT
	movq	%r12, %rdi
	call	opendir@PLT
	movq	%rax, %rbp
	jmp	.L32
	.p2align 4,,10
	.p2align 3
.L33:
	addl	$1, %ebx
.L32:
	movq	%rbp, %rdi
	call	readdir64@PLT
	testq	%rax, %rax
	jne	.L33
	movq	%rbp, %rdi
	call	rewinddir@PLT
	jmp	.L34
	.p2align 4,,10
	.p2align 3
.L35:
	addl	$1, %ebx
.L34:
	movq	%rbp, %rdi
	call	readdir64@PLT
	testq	%rax, %rax
	jne	.L35
	movslq	%ebx, %rsi
	leaq	.LC39(%rip), %rdi
	call	said
	movq	%rbp, %rdi
	leaq	32(%rsp), %rbp
	call	closedir@PLT
	leaq	.LC40(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movq	%r14, %rdi
	call	opendir@PLT
	leaq	.LC41(%rip), %rdi
	cmpq	$1, %rax
	sbbq	%rsi, %rsi
	call	said
	xorl	%esi, %esi
	xorl	%edi, %edi
	call	getcwd@PLT
	movq	%r13, %rdi
	movq	%rax, %rbx
	call	chdir@PLT
	leaq	.LC42(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movq	%rbp, %rdi
	movl	$256, %esi
	call	getcwd@PLT
	leaq	.LC43(%rip), %rsi
	movq	%rbp, %rdi
	call	strstr@PLT
	movq	%rax, %rdi
	call	puts@PLT
	movq	%rbp, %rdi
	movl	$3, %esi
	leaq	.LC50(%rip), %rbp
	call	getcwd@PLT
	leaq	.LC44(%rip), %rdi
	cmpq	$1, %rax
	sbbq	%rsi, %rsi
	call	said
	leaq	.LC45(%rip), %rsi
	leaq	.LC46(%rip), %rdi
	call	put
	leaq	.LC47(%rip), %rdi
	call	show
	leaq	.LC48(%rip), %rdi
	call	chdir@PLT
	leaq	.LC49(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movq	%rbp, %rdi
	call	chdir@PLT
	movq	%rbp, %rdi
	leaq	.LC55(%rip), %rbp
	movslq	%eax, %rsi
	call	said
	movq	%r13, %rdi
	call	list
	movq	%r12, %rdi
	leaq	.LC51(%rip), %rsi
	call	rename@PLT
	leaq	.LC52(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movq	%r13, %rsi
	movq	%r14, %rdi
	call	rename@PLT
	leaq	.LC53(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movq	%r14, %rsi
	movq	%r13, %rdi
	call	rename@PLT
	leaq	.LC54(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movq	%rbp, %rsi
	movq	%r13, %rdi
	call	rename@PLT
	leaq	.LC56(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movq	%r12, %rdi
	leaq	.LC58(%rip), %r12
	call	list
	movq	%rbp, %rdi
	call	list
	leaq	.LC57(%rip), %rdi
	call	remove@PLT
	movq	%r12, %rdi
	movslq	%eax, %rsi
	call	said
	movq	%rbp, %rdi
	call	remove@PLT
	movq	%r12, %rdi
	movslq	%eax, %rsi
	call	said
	movq	%rbx, %rdi
	call	free@PLT
	movq	296(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L38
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
.L38:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE5:
	.size	folders, .-folders
	.section	.rodata.str1.1
.LC59:
	.string	"cba"
.LC60:
	.string	"missing"
.LC61:
	.string	"text"
.LC62:
	.string	"locked"
.LC63:
	.string	"chmod"
.LC64:
	.string	"write"
.LC65:
	.string	"read"
.LC66:
	.string	"access"
.LC67:
	.string	"shut"
.LC68:
	.string	"a/new"
.LC69:
	.string	"create"
.LC70:
	.string	"unlink"
.LC71:
	.string	"%o"
.LC72:
	.string	"mine"
.LC73:
	.string	" %o\n"
.LC74:
	.string	"rmdir"
.LC75:
	.string	"scratch"
.LC76:
	.string	"%s %ld\n"
.LC77:
	.string	"%ld"
.LC78:
	.string	" %c"
.LC79:
	.string	" %d\n"
.LC80:
	.string	"tXXXXXX"
.LC81:
	.string	"%o %d\n"
.LC82:
	.string	"0123456789"
.LC83:
	.string	"shorter"
.LC84:
	.string	"longer"
.LC85:
	.string	"z"
.LC86:
	.string	"%d"
.LC87:
	.string	"still open"
.LC88:
	.string	"closed"
.LC89:
	.string	"by name"
.LC90:
	.string	"folder"
.LC91:
	.string	"bad name"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB8:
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
	leaq	.LC72(%rip), %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	leaq	.LC19(%rip), %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	leaq	.LC66(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	leaq	.LC62(%rip), %rbx
	subq	$216, %rsp
	.cfi_def_cfa_offset 272
	movq	%fs:40, %rax
	movq	%rax, 200(%rsp)
	xorl	%eax, %eax
	call	folders
	movq	%rbx, %rdi
	leaq	.LC61(%rip), %rsi
	call	put
	movq	%rbx, %rdi
	movl	$292, %esi
	call	chmod@PLT
	leaq	.LC63(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movq	%rbx, %rdi
	movl	$1, %esi
	xorl	%eax, %eax
	call	open@PLT
	leaq	.LC64(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	xorl	%esi, %esi
	movq	%rbx, %rdi
	xorl	%eax, %eax
	call	open@PLT
	leaq	.LC65(%rip), %rdi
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
	leaq	.LC60(%rip), %rdi
	call	access@PLT
	movq	%rbp, %rdi
	leaq	.LC9(%rip), %rbp
	movslq	%eax, %rsi
	call	said
	movq	%rbp, %rdi
	movl	$320, %esi
	call	chmod@PLT
	leaq	.LC67(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movl	$384, %edx
	movl	$65, %esi
	xorl	%eax, %eax
	leaq	.LC68(%rip), %rdi
	call	open@PLT
	leaq	.LC69(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movq	%r12, %rdi
	call	unlink@PLT
	leaq	.LC70(%rip), %rdi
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
	leaq	.LC71(%rip), %rdi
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
	leaq	.LC73(%rip), %rdi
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
	leaq	.LC74(%rip), %r12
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
	leaq	.LC75(%rip), %rdi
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
	leaq	.LC76(%rip), %rdi
	leaq	.LC59(%rip), %rbx
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	printf@PLT
	movl	$99, %edi
	.p2align 4,,10
	.p2align 3
.L40:
	movq	%rbp, %rsi
	addq	$1, %rbx
	call	ungetc@PLT
	movsbl	(%rbx), %edi
	testb	%dil, %dil
	jne	.L40
	movq	%rbp, %rdi
	leaq	.LC79(%rip), %r14
	movq	%rsp, %r15
	call	ftell@PLT
	leaq	.LC77(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbp, %rdi
	call	fgetc@PLT
	leaq	.LC78(%rip), %rdi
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
	leaq	.LC80(%rip), %rsi
	movq	%rbp, %rdi
	movl	%eax, %ebx
	call	strcmp@PLT
	leaq	.LC60(%rip), %rdi
	testl	%eax, %eax
	cmove	%rbp, %rdi
	call	show
	movl	%ebx, %edi
	movq	%r15, %rsi
	call	fstat@PLT
	movl	48(%rsp), %edx
	movl	24(%rsp), %esi
	xorl	%eax, %eax
	leaq	.LC81(%rip), %rdi
	call	printf@PLT
	movl	$10, %edx
	movl	%ebx, %edi
	leaq	.LC82(%rip), %rsi
	call	write@PLT
	movl	%ebx, %edi
	movl	$4, %esi
	call	ftruncate@PLT
	leaq	.LC83(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movl	%ebx, %edi
	movl	$6, %esi
	call	ftruncate@PLT
	leaq	.LC84(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movl	%ebx, %edi
	call	dup@PLT
	movl	$1, %edx
	leaq	.LC85(%rip), %rsi
	movl	%eax, %edi
	movl	%eax, %r13d
	call	write@PLT
	movl	%ebx, %edi
	movq	%r15, %rsi
	call	fstat@PLT
	movl	48(%rsp), %esi
	leaq	.LC86(%rip), %rdi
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
	leaq	.LC87(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movl	$20, %edi
	call	close@PLT
	movl	$2, %esi
	movl	$20, %edi
	call	ftruncate@PLT
	leaq	.LC88(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movl	$1, %esi
	movq	%rbp, %rdi
	call	truncate@PLT
	leaq	.LC89(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movq	%rbp, %rdi
	call	unlink@PLT
	movq	%rbx, %rdi
	call	mkdtemp@PLT
	leaq	.LC90(%rip), %rdi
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
	leaq	.LC91(%rip), %rdi
	movslq	%eax, %rsi
	call	said
	movq	200(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L46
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
.L46:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE8:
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
