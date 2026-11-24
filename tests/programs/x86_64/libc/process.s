	.file	"process.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"w"
.LC1:
	.string	"a script\n"
.LC2:
	.string	"pclose %d\n"
	.text
	.p2align 4
	.type	write_file, @function
write_file:
.LFB0:
	.cfi_startproc
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movl	%esi, %r12d
	leaq	.LC0(%rip), %rsi
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rdi, %rbx
	call	fopen@PLT
	movl	$9, %edx
	movl	$1, %esi
	leaq	.LC1(%rip), %rdi
	movq	%rax, %rbp
	movq	%rax, %rcx
	call	fwrite@PLT
	movq	%rbp, %rdi
	call	pclose@PLT
	leaq	.LC2(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movl	%r12d, %esi
	movq	%rbx, %rdi
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	jmp	chmod@PLT
	.cfi_endproc
.LFE0:
	.size	write_file, .-write_file
	.section	.rodata.str1.1
.LC3:
	.string	"x"
.LC4:
	.string	"r"
.LC5:
	.string	"ls"
.LC6:
	.string	"popen(\"ls\", \"r\") != 0"
.LC7:
	.string	"%s = %d, errno %d\n"
.LC8:
	.string	"popen(\"ls\", \"w\") != 0"
.LC9:
	.string	"re"
.LC10:
	.string	"popen(\"ls\", \"re\") != 0"
.LC11:
	.string	"rw"
.LC12:
	.string	"popen(\"ls\", \"rw\") != 0"
.LC13:
	.string	""
.LC14:
	.string	"popen(\"ls\", \"\") != 0"
.LC15:
	.string	"popen(\"ls\", \"x\") != 0"
.LC16:
	.string	"system(\"ls\")"
.LC17:
	.string	"system(0)"
.LC18:
	.string	"wait(&status)"
.LC19:
	.string	"waitpid(-1, &status, 1)"
.LC20:
	.string	"waitpid(1, 0, 0)"
.LC21:
	.string	"bin"
.LC22:
	.string	"bin/script"
.LC23:
	.string	"bin/text"
.LC24:
	.string	"/bin/x"
.LC25:
	.string	"execv(\"/bin/x\", words)"
.LC26:
	.string	"/bin/text"
.LC27:
	.string	"execv(\"/bin/text\", words)"
.LC28:
	.string	"/bin/script"
.LC29:
	.string	"execv(\"/bin/script\", words)"
.LC30:
	.string	"/bin"
.LC31:
	.string	"execv(\"/bin\", words)"
.LC32:
	.string	"/bin/text/x"
.LC33:
	.string	"execv(\"/bin/text/x\", words)"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC34:
	.string	"execl(\"/bin/x\", \"x\", (char *)0)"
	.align 8
.LC35:
	.string	"execle(\"/bin/script\", \"x\", (char *)0, environ)"
	.section	.rodata.str1.1
.LC36:
	.string	"execvp(\"x\", words)"
.LC37:
	.string	"text"
.LC38:
	.string	"execvp(\"text\", words)"
.LC39:
	.string	"execvp(\"\", words)"
.LC40:
	.string	"execvp(\"bin/text\", words)"
.LC41:
	.string	"execvp(\"bin/script\", words)"
.LC42:
	.string	"script"
.LC43:
	.string	"execvp(\"script\", words)"
.LC44:
	.string	"./x"
.LC45:
	.string	"execlp(\"./x\", \"x\", (char *)0)"
	.section	.rodata.str1.8
	.align 8
.LC46:
	.string	"posix_spawn(&id, \"/bin/x\", 0, 0, words, environ)"
	.align 8
.LC47:
	.string	"posix_spawn(&id, \"/bin/script\", 0, 0, words, environ)"
	.align 8
.LC48:
	.string	"posix_spawnp(&id, \"x\", 0, 0, words, environ)"
	.align 8
.LC49:
	.string	"posix_spawnp(&id, \"script\", 0, 0, words, environ)"
	.section	.rodata.str1.1
.LC50:
	.string	"/none::bin/"
.LC51:
	.string	"PATH"
.LC52:
	.string	"%d %d\n"
.LC53:
	.string	"fork()"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	leaq	.LC24(%rip), %r15
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	leaq	.LC28(%rip), %r14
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
	leaq	.LC5(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$56, %rsp
	.cfi_def_cfa_offset 112
	movq	%fs:40, %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
	movq	%r12, 16(%rsp)
	movq	$0, 24(%rsp)
	movl	$5, 8(%rsp)
	movl	$7, 12(%rsp)
	call	__errno_location@PLT
	movq	%rbp, %rdi
	leaq	.LC4(%rip), %rsi
	movl	$0, (%rax)
	call	popen@PLT
	movq	%rax, %rbx
	call	__errno_location@PLT
	xorl	%edx, %edx
	testq	%rbx, %rbx
	leaq	.LC7(%rip), %rbx
	movl	(%rax), %ecx
	setne	%dl
	leaq	.LC6(%rip), %rsi
	movq	%rbx, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	call	__errno_location@PLT
	movq	%rbp, %rdi
	leaq	.LC0(%rip), %rsi
	movl	$0, (%rax)
	call	popen@PLT
	movq	%rax, %r13
	call	__errno_location@PLT
	xorl	%edx, %edx
	testq	%r13, %r13
	movq	%rbx, %rdi
	movl	(%rax), %ecx
	setne	%dl
	leaq	.LC8(%rip), %rsi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	call	__errno_location@PLT
	movq	%rbp, %rdi
	leaq	.LC9(%rip), %rsi
	movl	$0, (%rax)
	call	popen@PLT
	movq	%rax, %r13
	call	__errno_location@PLT
	xorl	%edx, %edx
	testq	%r13, %r13
	movq	%rbx, %rdi
	movl	(%rax), %ecx
	setne	%dl
	leaq	.LC10(%rip), %rsi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	call	__errno_location@PLT
	movq	%rbp, %rdi
	leaq	.LC11(%rip), %rsi
	movl	$0, (%rax)
	call	popen@PLT
	movq	%rax, %r13
	call	__errno_location@PLT
	xorl	%edx, %edx
	testq	%r13, %r13
	movq	%rbx, %rdi
	movl	(%rax), %ecx
	setne	%dl
	leaq	.LC12(%rip), %rsi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	call	__errno_location@PLT
	movq	%rbp, %rdi
	leaq	.LC13(%rip), %rsi
	movl	$0, (%rax)
	call	popen@PLT
	movq	%rax, %r13
	call	__errno_location@PLT
	xorl	%edx, %edx
	testq	%r13, %r13
	movq	%rbx, %rdi
	movl	(%rax), %ecx
	setne	%dl
	leaq	.LC14(%rip), %rsi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	call	__errno_location@PLT
	movq	%r12, %rsi
	movq	%rbp, %rdi
	movl	$0, (%rax)
	call	popen@PLT
	movq	%rax, %r13
	call	__errno_location@PLT
	xorl	%edx, %edx
	testq	%r13, %r13
	movq	%rbx, %rdi
	movl	(%rax), %ecx
	setne	%dl
	xorl	%eax, %eax
	leaq	.LC15(%rip), %rsi
	leaq	8(%rsp), %r13
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	call	__errno_location@PLT
	movq	%rbp, %rdi
	movl	$0, (%rax)
	call	system@PLT
	movl	%eax, %ebp
	call	__errno_location@PLT
	movl	%ebp, %edx
	leaq	.LC16(%rip), %rsi
	movq	%rbx, %rdi
	movl	(%rax), %ecx
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	call	__errno_location@PLT
	xorl	%edi, %edi
	movl	$0, (%rax)
	call	system@PLT
	movl	%eax, %ebp
	call	__errno_location@PLT
	movl	%ebp, %edx
	leaq	.LC17(%rip), %rsi
	movq	%rbx, %rdi
	movl	(%rax), %ecx
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	call	__errno_location@PLT
	movq	%r13, %rdi
	movl	$0, (%rax)
	call	wait@PLT
	movl	%eax, %ebp
	call	__errno_location@PLT
	movl	%ebp, %edx
	leaq	.LC18(%rip), %rsi
	movq	%rbx, %rdi
	movl	(%rax), %ecx
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	call	__errno_location@PLT
	movq	%r13, %rsi
	movl	$1, %edx
	movl	$-1, %edi
	movl	$0, (%rax)
	call	waitpid@PLT
	movl	%eax, %ebp
	call	__errno_location@PLT
	movl	%ebp, %edx
	leaq	.LC19(%rip), %rsi
	movq	%rbx, %rdi
	movl	(%rax), %ecx
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	call	__errno_location@PLT
	xorl	%edx, %edx
	xorl	%esi, %esi
	movl	$1, %edi
	movl	$0, (%rax)
	call	waitpid@PLT
	movl	%eax, %ebp
	call	__errno_location@PLT
	movl	%ebp, %edx
	movq	%rbx, %rdi
	leaq	16(%rsp), %rbp
	movl	(%rax), %ecx
	leaq	.LC20(%rip), %rsi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	movl	$493, %esi
	leaq	.LC21(%rip), %rdi
	call	mkdir@PLT
	leaq	.LC22(%rip), %r8
	movl	$493, %esi
	movq	%r8, %rdi
	call	write_file
	leaq	.LC23(%rip), %r9
	movl	$420, %esi
	movq	%r9, %rdi
	call	write_file
	call	__errno_location@PLT
	movq	%rbp, %rsi
	movq	%r15, %rdi
	movl	$0, (%rax)
	call	execv@PLT
	movl	%eax, %r13d
	call	__errno_location@PLT
	movl	%r13d, %edx
	leaq	.LC25(%rip), %rsi
	movq	%rbx, %rdi
	movl	(%rax), %ecx
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	call	__errno_location@PLT
	movq	%rbp, %rsi
	leaq	.LC26(%rip), %rdi
	movl	$0, (%rax)
	call	execv@PLT
	movl	%eax, %r13d
	call	__errno_location@PLT
	movl	%r13d, %edx
	leaq	.LC27(%rip), %rsi
	movq	%rbx, %rdi
	movl	(%rax), %ecx
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	call	__errno_location@PLT
	movq	%rbp, %rsi
	movq	%r14, %rdi
	movl	$0, (%rax)
	call	execv@PLT
	movl	%eax, %r13d
	call	__errno_location@PLT
	movl	%r13d, %edx
	leaq	.LC29(%rip), %rsi
	movq	%rbx, %rdi
	movl	(%rax), %ecx
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	call	__errno_location@PLT
	movq	%rbp, %rsi
	leaq	.LC30(%rip), %rdi
	movl	$0, (%rax)
	call	execv@PLT
	movl	%eax, %r13d
	call	__errno_location@PLT
	movl	%r13d, %edx
	leaq	.LC31(%rip), %rsi
	movq	%rbx, %rdi
	movl	(%rax), %ecx
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	call	__errno_location@PLT
	movq	%rbp, %rsi
	leaq	.LC32(%rip), %rdi
	movl	$0, (%rax)
	call	execv@PLT
	movl	%eax, %r13d
	call	__errno_location@PLT
	movl	%r13d, %edx
	leaq	.LC33(%rip), %rsi
	movq	%rbx, %rdi
	movl	(%rax), %ecx
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	call	__errno_location@PLT
	xorl	%edx, %edx
	movq	%r12, %rsi
	movq	%r15, %rdi
	movl	$0, (%rax)
	xorl	%eax, %eax
	call	execl@PLT
	movl	%eax, %r13d
	call	__errno_location@PLT
	movl	%r13d, %edx
	leaq	.LC34(%rip), %rsi
	movq	%rbx, %rdi
	movl	(%rax), %ecx
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	call	__errno_location@PLT
	xorl	%edx, %edx
	movq	%r12, %rsi
	movq	%r14, %rdi
	movl	$0, (%rax)
	movq	environ(%rip), %rcx
	xorl	%eax, %eax
	call	execle@PLT
	movl	%eax, %r13d
	call	__errno_location@PLT
	movl	%r13d, %edx
	leaq	.LC35(%rip), %rsi
	movq	%rbx, %rdi
	movl	(%rax), %ecx
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	call	__errno_location@PLT
	movq	%rbp, %rsi
	movq	%r12, %rdi
	movl	$0, (%rax)
	call	execvp@PLT
	movl	%eax, %r13d
	call	__errno_location@PLT
	movl	%r13d, %edx
	leaq	.LC36(%rip), %rsi
	movq	%rbx, %rdi
	movl	(%rax), %ecx
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	call	__errno_location@PLT
	movq	%rbp, %rsi
	leaq	.LC37(%rip), %rdi
	movl	$0, (%rax)
	call	execvp@PLT
	movl	%eax, %r13d
	call	__errno_location@PLT
	movl	%r13d, %edx
	leaq	.LC38(%rip), %rsi
	movq	%rbx, %rdi
	movl	(%rax), %ecx
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	call	__errno_location@PLT
	movq	%rbp, %rsi
	leaq	.LC13(%rip), %rdi
	movl	$0, (%rax)
	call	execvp@PLT
	movl	%eax, %r13d
	call	__errno_location@PLT
	movl	%r13d, %edx
	leaq	.LC39(%rip), %rsi
	movq	%rbx, %rdi
	movl	(%rax), %ecx
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	call	__errno_location@PLT
	leaq	.LC23(%rip), %r9
	movq	%rbp, %rsi
	movl	$0, (%rax)
	movq	%r9, %rdi
	call	execvp@PLT
	movl	%eax, %r13d
	call	__errno_location@PLT
	movl	%r13d, %edx
	leaq	.LC40(%rip), %rsi
	movq	%rbx, %rdi
	movl	(%rax), %ecx
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	call	__errno_location@PLT
	leaq	.LC22(%rip), %r8
	movq	%rbp, %rsi
	movl	$0, (%rax)
	movq	%r8, %rdi
	call	execvp@PLT
	movl	%eax, %r13d
	call	__errno_location@PLT
	movl	%r13d, %edx
	leaq	.LC41(%rip), %rsi
	movq	%rbx, %rdi
	movl	(%rax), %ecx
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	call	__errno_location@PLT
	movq	%rbp, %rsi
	leaq	.LC42(%rip), %rdi
	movl	$0, (%rax)
	call	execvp@PLT
	movl	%eax, %r13d
	call	__errno_location@PLT
	leaq	.LC43(%rip), %r10
	movl	%r13d, %edx
	movq	%rbx, %rdi
	movl	(%rax), %ecx
	movq	%r10, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	call	__errno_location@PLT
	xorl	%edx, %edx
	movq	%r12, %rsi
	leaq	.LC44(%rip), %rdi
	movl	$0, (%rax)
	xorl	%eax, %eax
	call	execlp@PLT
	movl	%eax, %r13d
	call	__errno_location@PLT
	movl	%r13d, %edx
	movq	%rbx, %rdi
	leaq	12(%rsp), %r13
	movl	(%rax), %ecx
	leaq	.LC45(%rip), %rsi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	call	__errno_location@PLT
	movq	environ(%rip), %r9
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	movl	$0, (%rax)
	movq	%rbp, %r8
	movq	%r15, %rsi
	movq	%r13, %rdi
	call	posix_spawn@PLT
	movl	%eax, %r15d
	call	__errno_location@PLT
	movl	%r15d, %edx
	leaq	.LC46(%rip), %rsi
	movq	%rbx, %rdi
	movl	(%rax), %ecx
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	call	__errno_location@PLT
	movq	%rbp, %r8
	xorl	%ecx, %ecx
	movq	%r14, %rsi
	movl	$0, (%rax)
	movq	environ(%rip), %r9
	xorl	%edx, %edx
	movq	%r13, %rdi
	call	posix_spawn@PLT
	movl	%eax, %r14d
	call	__errno_location@PLT
	movl	%r14d, %edx
	leaq	.LC47(%rip), %rsi
	movq	%rbx, %rdi
	movl	(%rax), %ecx
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	call	__errno_location@PLT
	movq	environ(%rip), %r9
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	movl	$0, (%rax)
	movq	%rbp, %r8
	movq	%r12, %rsi
	movq	%r13, %rdi
	call	posix_spawnp@PLT
	movl	%eax, %r12d
	call	__errno_location@PLT
	movl	%r12d, %edx
	leaq	.LC48(%rip), %rsi
	movq	%rbx, %rdi
	movl	(%rax), %ecx
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	call	__errno_location@PLT
	movq	environ(%rip), %r9
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	movl	$0, (%rax)
	movq	%rbp, %r8
	movq	%r13, %rdi
	leaq	.LC42(%rip), %rsi
	leaq	.LC51(%rip), %r13
	call	posix_spawnp@PLT
	movl	%eax, %r12d
	call	__errno_location@PLT
	movl	%r12d, %edx
	leaq	.LC49(%rip), %rsi
	movq	%rbx, %rdi
	movl	(%rax), %ecx
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	movl	$1, %edx
	leaq	.LC50(%rip), %rsi
	movq	%r13, %rdi
	call	setenv@PLT
	call	__errno_location@PLT
	movq	%rbp, %rsi
	leaq	.LC37(%rip), %rdi
	movl	$0, (%rax)
	call	execvp@PLT
	movl	%eax, %r12d
	call	__errno_location@PLT
	movl	%r12d, %edx
	leaq	.LC38(%rip), %rsi
	movq	%rbx, %rdi
	movl	(%rax), %ecx
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	call	__errno_location@PLT
	movq	%rbp, %rsi
	leaq	.LC42(%rip), %rdi
	movl	$0, (%rax)
	call	execvp@PLT
	movl	%eax, %r12d
	call	__errno_location@PLT
	leaq	.LC43(%rip), %r10
	movl	%r12d, %edx
	movq	%rbx, %rdi
	movl	(%rax), %ecx
	movq	%r10, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	movl	$1, %edx
	leaq	.LC13(%rip), %rsi
	movq	%r13, %rdi
	call	setenv@PLT
	call	__errno_location@PLT
	movq	%rbp, %rsi
	leaq	.LC37(%rip), %rdi
	movl	$0, (%rax)
	call	execvp@PLT
	movl	%eax, %ebp
	call	__errno_location@PLT
	movl	%ebp, %edx
	leaq	.LC38(%rip), %rsi
	movq	%rbx, %rdi
	movl	(%rax), %ecx
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	movl	12(%rsp), %edx
	movl	8(%rsp), %esi
	xorl	%eax, %eax
	leaq	.LC52(%rip), %rdi
	call	printf@PLT
	call	__errno_location@PLT
	movl	$0, (%rax)
	call	fork@PLT
	movl	%eax, %ebp
	call	__errno_location@PLT
	movq	%rbx, %rdi
	movl	%ebp, %edx
	leaq	.LC53(%rip), %rsi
	movl	(%rax), %ecx
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L7
	addq	$56, %rsp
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
.L7:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE1:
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
