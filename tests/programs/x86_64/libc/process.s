# exit: 21
	.file	"process.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%s: exit %d\n"
.LC1:
	.string	"%s: signal %d\n"
	.text
	.p2align 4
	.type	how, @function
how:
.LFB0:
	.cfi_startproc
	movl	%esi, %eax
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	andl	$127, %eax
	jne	.L2
	movl	%esi, %eax
	movq	%rdi, %rsi
	leaq	.LC0(%rip), %rdi
	movzbl	%ah, %edx
	xorl	%eax, %eax
	call	printf@PLT
.L3:
	movq	stdout(%rip), %rdi
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	jmp	fflush@PLT
.L2:
	.cfi_restore_state
	movl	%eax, %edx
	movq	%rdi, %rsi
	leaq	.LC1(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	jmp	.L3
	.cfi_endproc
.LFE0:
	.size	how, .-how
	.section	.rodata.str1.1
.LC2:
	.string	"w"
	.text
	.p2align 4
	.type	put, @function
put:
.LFB1:
	.cfi_startproc
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movq	%rsi, %r13
	leaq	.LC2(%rip), %rsi
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movl	%edx, %r12d
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	movq	%rdi, %rbx
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	call	fopen@PLT
	movq	%r13, %rdi
	movq	%rax, %rbp
	movq	%rax, %rsi
	call	fputs@PLT
	movq	%rbp, %rdi
	call	fclose@PLT
	addq	$8, %rsp
	.cfi_def_cfa_offset 40
	movl	%r12d, %esi
	movq	%rbx, %rdi
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	jmp	chmod@PLT
	.cfi_endproc
.LFE1:
	.size	put, .-put
	.section	.rodata.str1.1
.LC3:
	.string	"blocked"
.LC4:
	.string	"open"
.LC5:
	.string	"none"
.LC6:
	.string	"shut"
.LC7:
	.string	"ok"
.LC8:
	.string	"bad"
.LC9:
	.string	"ignored"
.LC10:
	.string	"usual"
.LC11:
	.string	"me"
.LC12:
	.string	"again"
.LC13:
	.string	"cat"
.LC14:
	.string	"script"
.LC15:
	.string	"sh"
.LC16:
	.string	"-c"
.LC17:
	.string	"PATH=/bin:/usr/bin"
.LC18:
	.string	"X=1"
.LC19:
	.string	"again: %d args"
.LC20:
	.string	" [%s]"
.LC21:
	.string	"X"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC22:
	.string	", X=%s, %d variables, 10 %s, 12 %s"
	.section	.rodata.str1.1
.LC23:
	.string	", usr1 %s, pid %s, fd 9 %s\n"
.LC24:
	.string	"crash"
.LC25:
	.string	"pipe"
.LC26:
	.string	"more\n"
.LC27:
	.string	"seven"
.LC28:
	.string	"/bin:/usr/bin"
.LC29:
	.string	"PATH"
.LC30:
	.string	"echo script $0 $1 $#\n"
.LC31:
	.string	"w/script"
	.section	.rodata.str1.8
	.align 8
.LC32:
	.string	"#!/bin/sh -e\necho named $0 $1; false; echo no\n"
	.section	.rodata.str1.1
.LC33:
	.string	"w/named"
.LC34:
	.string	"x\n"
.LC35:
	.string	"w/plain"
.LC36:
	.string	"#!/none/sh\n"
.LC37:
	.string	"w/bad"
.LC38:
	.string	"#!/bin/echo one two\n"
.LC39:
	.string	"w/args"
.LC40:
	.string	"/proc/self/exe"
.LC41:
	.string	"execv(self, words)"
.LC42:
	.string	"%s failed: %s\n"
.LC43:
	.string	"execve(self, words, some)"
.LC44:
	.string	"execve(self, words, 0)"
.LC45:
	.string	"c"
.LC46:
	.string	""
.LC47:
	.string	"a b"
	.section	.rodata.str1.8
	.align 8
.LC48:
	.string	"execl(self, \"me\", \"again\", \"a b\", \"\", \"c\", (char *)0)"
	.align 8
.LC49:
	.string	"execle(self, \"me\", \"again\", \"crash\", (char *)0, some)"
	.section	.rodata.str1.1
.LC50:
	.string	"there"
.LC51:
	.string	"hello"
.LC52:
	.string	"echo"
.LC53:
	.string	"/bin/echo"
	.section	.rodata.str1.8
	.align 8
.LC54:
	.string	"execl(\"/bin/echo\", \"echo\", \"hello\", \"there\", (char *)0)"
	.section	.rodata.str1.1
.LC55:
	.string	"path"
.LC56:
	.string	"by"
	.section	.rodata.str1.8
	.align 8
.LC57:
	.string	"execlp(\"echo\", \"echo\", \"by\", \"path\", (char *)0)"
	.section	.rodata.str1.1
.LC58:
	.string	"nothing"
	.section	.rodata.str1.8
	.align 8
.LC59:
	.string	"execlp(\"nothing\", \"nothing\", (char *)0)"
	.section	.rodata.str1.1
.LC60:
	.string	"p"
.LC61:
	.string	"s"
	.section	.rodata.str1.8
	.align 8
.LC62:
	.string	"execl(\"w/script\", \"s\", \"p\", (char *)0)"
	.align 8
.LC63:
	.string	"execlp(\"w/script\", \"s\", \"p\", (char *)0)"
	.align 8
.LC64:
	.string	"execl(\"w/named\", \"s\", \"p\", (char *)0)"
	.section	.rodata.str1.1
.LC65:
	.string	"q"
	.section	.rodata.str1.8
	.align 8
.LC66:
	.string	"execl(\"w/args\", \"s\", \"p\", \"q\", (char *)0)"
	.align 8
.LC67:
	.string	"execl(\"w/bad\", \"s\", (char *)0)"
	.align 8
.LC68:
	.string	"execl(\"w/plain\", \"s\", (char *)0)"
	.section	.rodata.str1.1
.LC69:
	.string	"execl(\"w\", \"s\", (char *)0)"
.LC70:
	.string	"w/script/x"
	.section	.rodata.str1.8
	.align 8
.LC71:
	.string	"execl(\"w/script/x\", \"s\", (char *)0)"
	.section	.rodata.str1.1
.LC72:
	.string	"execvp(\"\", words)"
.LC73:
	.string	"/none:w:/bin"
	.section	.rodata.str1.8
	.align 8
.LC74:
	.string	"execlp(\"script\", \"s\", \"p\", (char *)0)"
	.section	.rodata.str1.1
.LC75:
	.string	"plain"
	.section	.rodata.str1.8
	.align 8
.LC76:
	.string	"execlp(\"plain\", \"s\", \"p\", (char *)0)"
	.section	.rodata.str1.1
.LC77:
	.string	"echo from the shell; exit 4"
.LC78:
	.string	"system"
.LC79:
	.string	"kill -9 $$"
.LC80:
	.string	"nothing 2>/dev/null"
.LC81:
	.string	"system(0) = %d\n"
	.section	.rodata.str1.8
	.align 8
.LC82:
	.string	"X=5 /proc/self/exe again >/dev/null 2>&1; echo a > w/a; cat w/a; rm w/a; ls w"
	.section	.rodata.str1.1
.LC83:
	.string	"r"
.LC84:
	.string	"echo one; echo two; exit 3"
.LC85:
	.string	"read %s"
.LC86:
	.string	"pclose"
.LC87:
	.string	"sort; exit 2"
.LC88:
	.string	"c\na\nb\n"
.LC89:
	.string	"we"
.LC90:
	.string	"first\n"
.LC91:
	.string	"pclose f"
.LC92:
	.string	"second\n"
.LC93:
	.string	"pclose g"
.LC94:
	.string	"rw"
.LC95:
	.string	"x"
.LC96:
	.string	"popen rw: %d %d\n"
.LC97:
	.string	"popen q: %d %d\n"
.LC98:
	.string	"while :; do echo y; done"
.LC99:
	.string	"got %s"
.LC100:
	.string	"w/out"
	.section	.rodata.str1.8
	.align 8
.LC101:
	.string	"echo to a file; echo and err >&2; exit 6"
	.section	.rodata.str1.1
.LC102:
	.string	"/bin/sh"
.LC103:
	.string	"spawn %d\n"
.LC104:
	.string	"spawned"
.LC105:
	.string	"cat w/out"
.LC106:
	.string	"spawnp %d\n"
.LC107:
	.string	"missing"
.LC108:
	.string	"spawnp %d"
.LC109:
	.string	" id %d\n"
.LC110:
	.string	"/none"
.LC111:
	.string	"missing %d, plain %d\n"
.LC112:
	.string	"script %d\n"
.LC113:
	.string	"mask"
.LC114:
	.string	"default"
.LC115:
	.string	"cloexec %d\n"
.LC116:
	.string	"broken pipe"
.LC117:
	.string	"last"
.LC118:
	.string	"y"
	.section	.rodata.str1.8
	.align 8
.LC119:
	.string	"rm -rf w; echo replaced $1; exit 21"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB3:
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
	subq	$1416, %rsp
	.cfi_def_cfa_offset 1472
	movq	.LC120(%rip), %xmm1
	movq	.LC122(%rip), %xmm2
	movq	.LC124(%rip), %xmm3
	movq	%fs:40, %rax
	movq	%rax, 1400(%rsp)
	xorl	%eax, %eax
	movhps	.LC121(%rip), %xmm1
	movhps	.LC123(%rip), %xmm2
	movhps	.LC125(%rip), %xmm3
	movaps	%xmm1, 16(%rsp)
	movaps	%xmm2, 32(%rsp)
	movaps	%xmm3, (%rsp)
	cmpl	$1, %edi
	jle	.L9
	movl	%edi, %ebx
	movq	8(%rsi), %rdi
	movq	%rsi, %rbp
	leaq	.LC12(%rip), %rsi
	call	strcmp@PLT
	movl	%eax, %r12d
	testl	%eax, %eax
	je	.L69
.L9:
	leaq	.LC27(%rip), %rax
	leaq	.LC17(%rip), %rcx
	movdqa	16(%rsp), %xmm4
	movl	$1, %edx
	movq	%rax, 160(%rsp)
	leaq	.LC18(%rip), %rax
	movq	%rcx, %xmm0
	leaq	.LC28(%rip), %r12
	movq	%rax, %xmm5
	movq	%r12, %rsi
	leaq	.LC29(%rip), %rbp
	movaps	%xmm4, 144(%rsp)
	punpcklqdq	%xmm5, %xmm0
	movq	%rbp, %rdi
	leaq	64(%rsp), %rax
	movq	$0, 168(%rsp)
	movaps	%xmm0, 80(%rsp)
	leaq	.LC33(%rip), %r13
	leaq	.LC37(%rip), %r15
	movq	$0, 64(%rsp)
	leaq	.LC39(%rip), %r14
	movq	$0, 96(%rsp)
	movq	%rax, environ(%rip)
	call	setenv@PLT
	movl	$493, %esi
	leaq	.LC2(%rip), %rdi
	call	mkdir@PLT
	movl	$493, %edx
	leaq	.LC30(%rip), %rsi
	leaq	.LC31(%rip), %rdi
	call	put
	movl	$493, %edx
	leaq	.LC32(%rip), %rsi
	movq	%r13, %rdi
	call	put
	movl	$420, %edx
	leaq	.LC34(%rip), %rsi
	leaq	.LC35(%rip), %rdi
	call	put
	movl	$493, %edx
	leaq	.LC36(%rip), %rsi
	movq	%r15, %rdi
	call	put
	movl	$493, %edx
	leaq	.LC38(%rip), %rsi
	movq	%r14, %rdi
	call	put
	xorl	%edi, %edi
	movl	$0, 60(%rsp)
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	je	.L70
	leaq	60(%rsp), %rbx
	xorl	%edx, %edx
	movq	%rbx, %rsi
	call	waitpid@PLT
	movl	60(%rsp), %esi
	leaq	.LC41(%rip), %rdi
	call	how
	xorl	%edi, %edi
	movl	$0, 60(%rsp)
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	je	.L71
	xorl	%edx, %edx
	movq	%rbx, %rsi
	call	waitpid@PLT
	movl	60(%rsp), %esi
	leaq	.LC43(%rip), %rdi
	call	how
	xorl	%edi, %edi
	movl	$0, 60(%rsp)
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	je	.L72
	xorl	%edx, %edx
	movq	%rbx, %rsi
	call	waitpid@PLT
	movl	60(%rsp), %esi
	leaq	.LC44(%rip), %rdi
	call	how
	xorl	%edi, %edi
	movl	$0, 60(%rsp)
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	je	.L73
	xorl	%edx, %edx
	movq	%rbx, %rsi
	call	waitpid@PLT
	movl	60(%rsp), %esi
	leaq	.LC48(%rip), %rdi
	call	how
	xorl	%edi, %edi
	movl	$0, 60(%rsp)
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	je	.L74
	xorl	%edx, %edx
	movq	%rbx, %rsi
	call	waitpid@PLT
	movl	60(%rsp), %esi
	leaq	.LC49(%rip), %rdi
	call	how
	xorl	%edi, %edi
	movl	$0, 60(%rsp)
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	je	.L75
	xorl	%edx, %edx
	movq	%rbx, %rsi
	call	waitpid@PLT
	movl	60(%rsp), %esi
	leaq	.LC54(%rip), %rdi
	call	how
	xorl	%edi, %edi
	movl	$0, 60(%rsp)
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	je	.L76
	xorl	%edx, %edx
	movq	%rbx, %rsi
	call	waitpid@PLT
	movl	60(%rsp), %esi
	leaq	.LC57(%rip), %rdi
	call	how
	xorl	%edi, %edi
	movl	$0, 60(%rsp)
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	je	.L77
	xorl	%edx, %edx
	movq	%rbx, %rsi
	call	waitpid@PLT
	movl	60(%rsp), %esi
	leaq	.LC59(%rip), %rdi
	call	how
	xorl	%edi, %edi
	movl	$0, 60(%rsp)
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	je	.L78
	xorl	%edx, %edx
	movq	%rbx, %rsi
	call	waitpid@PLT
	movl	60(%rsp), %esi
	leaq	.LC62(%rip), %rdi
	call	how
	xorl	%edi, %edi
	movl	$0, 60(%rsp)
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	je	.L79
	xorl	%edx, %edx
	movq	%rbx, %rsi
	call	waitpid@PLT
	movl	60(%rsp), %esi
	leaq	.LC63(%rip), %rdi
	call	how
	xorl	%edi, %edi
	movl	$0, 60(%rsp)
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	je	.L80
	xorl	%edx, %edx
	movq	%rbx, %rsi
	call	waitpid@PLT
	movl	60(%rsp), %esi
	leaq	.LC64(%rip), %rdi
	call	how
	xorl	%edi, %edi
	movl	$0, 60(%rsp)
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	je	.L81
	xorl	%edx, %edx
	movq	%rbx, %rsi
	call	waitpid@PLT
	movl	60(%rsp), %esi
	leaq	.LC66(%rip), %rdi
	call	how
	xorl	%edi, %edi
	movl	$0, 60(%rsp)
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	je	.L82
	xorl	%edx, %edx
	movq	%rbx, %rsi
	call	waitpid@PLT
	movl	60(%rsp), %esi
	leaq	.LC67(%rip), %rdi
	call	how
	xorl	%edi, %edi
	movl	$0, 60(%rsp)
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	je	.L83
	xorl	%edx, %edx
	movq	%rbx, %rsi
	call	waitpid@PLT
	movl	60(%rsp), %esi
	leaq	.LC68(%rip), %rdi
	call	how
	xorl	%edi, %edi
	movl	$0, 60(%rsp)
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	je	.L84
	xorl	%edx, %edx
	movq	%rbx, %rsi
	call	waitpid@PLT
	movl	60(%rsp), %esi
	leaq	.LC69(%rip), %rdi
	call	how
	xorl	%edi, %edi
	movl	$0, 60(%rsp)
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	je	.L85
	xorl	%edx, %edx
	movq	%rbx, %rsi
	call	waitpid@PLT
	movl	60(%rsp), %esi
	leaq	.LC71(%rip), %rdi
	call	how
	xorl	%edi, %edi
	movl	$0, 60(%rsp)
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	je	.L86
	xorl	%edx, %edx
	movq	%rbx, %rsi
	call	waitpid@PLT
	movl	60(%rsp), %esi
	leaq	.LC72(%rip), %rdi
	call	how
	movl	$1, %edx
	leaq	.LC73(%rip), %rsi
	movq	%rbp, %rdi
	call	setenv@PLT
	xorl	%edi, %edi
	movl	$0, 60(%rsp)
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	je	.L87
	xorl	%edx, %edx
	movq	%rbx, %rsi
	call	waitpid@PLT
	movl	60(%rsp), %esi
	leaq	.LC74(%rip), %rdi
	call	how
	xorl	%edi, %edi
	movl	$0, 60(%rsp)
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	je	.L88
	xorl	%edx, %edx
	movq	%rbx, %rsi
	leaq	.LC83(%rip), %r14
	call	waitpid@PLT
	movl	60(%rsp), %esi
	leaq	.LC76(%rip), %rdi
	call	how
	movl	$1, %edx
	movq	%r12, %rsi
	movq	%rbp, %rdi
	call	setenv@PLT
	leaq	.LC77(%rip), %rdi
	leaq	.LC78(%rip), %rbp
	call	system@PLT
	movq	%rbp, %rdi
	leaq	.LC85(%rip), %r12
	movl	%eax, %esi
	call	how
	leaq	.LC79(%rip), %rdi
	call	system@PLT
	movq	%rbp, %rdi
	movl	%eax, %esi
	call	how
	leaq	.LC80(%rip), %rdi
	call	system@PLT
	movq	%rbp, %rdi
	movl	%eax, %esi
	call	how
	xorl	%edi, %edi
	call	system@PLT
	xorl	%esi, %esi
	leaq	.LC81(%rip), %rdi
	testl	%eax, %eax
	setne	%sil
	xorl	%eax, %eax
	call	printf@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	leaq	.LC82(%rip), %rdi
	call	system@PLT
	movq	%rbp, %rdi
	leaq	1136(%rsp), %rbp
	movl	%eax, %esi
	call	how
	movq	%r14, %rsi
	leaq	.LC84(%rip), %rdi
	call	popen@PLT
	movq	%rax, %r13
	jmp	.L44
	.p2align 4,,10
	.p2align 3
.L45:
	movq	%rbp, %rsi
	movq	%r12, %rdi
	xorl	%eax, %eax
	call	printf@PLT
.L44:
	movq	%r13, %rdx
	movl	$256, %esi
	movq	%rbp, %rdi
	call	fgets@PLT
	testq	%rax, %rax
	jne	.L45
	movq	%r13, %rdi
	leaq	.LC86(%rip), %r13
	call	pclose@PLT
	movq	%r13, %rdi
	movl	%eax, %esi
	call	how
	leaq	.LC2(%rip), %rsi
	leaq	.LC87(%rip), %rdi
	call	popen@PLT
	movl	$6, %edx
	movl	$1, %esi
	leaq	.LC88(%rip), %rdi
	movq	%rax, %rcx
	movq	%rax, %r12
	call	fwrite@PLT
	movq	%r12, %rdi
	call	fflush@PLT
	movq	%r12, %rdi
	call	pclose@PLT
	movq	%r13, %rdi
	movl	%eax, %esi
	call	how
	leaq	.LC89(%rip), %rsi
	leaq	.LC13(%rip), %rdi
	call	popen@PLT
	leaq	.LC2(%rip), %rsi
	leaq	.LC13(%rip), %rdi
	movq	%rax, %r15
	call	popen@PLT
	movq	%r15, %rcx
	movl	$6, %edx
	movl	$1, %esi
	leaq	.LC90(%rip), %rdi
	movq	%rax, %r12
	call	fwrite@PLT
	movq	%r15, %rdi
	leaq	52(%rsp), %r15
	call	pclose@PLT
	leaq	.LC91(%rip), %rdi
	movl	%eax, %esi
	call	how
	movq	%r12, %rcx
	movl	$7, %edx
	movl	$1, %esi
	leaq	.LC92(%rip), %rdi
	call	fwrite@PLT
	movq	%r12, %rdi
	call	pclose@PLT
	leaq	.LC93(%rip), %rdi
	movl	%eax, %esi
	call	how
	call	__errno_location@PLT
	leaq	.LC94(%rip), %rsi
	leaq	.LC95(%rip), %rdi
	movl	$0, (%rax)
	call	popen@PLT
	movq	%rax, %r12
	call	__errno_location@PLT
	xorl	%esi, %esi
	testq	%r12, %r12
	leaq	.LC96(%rip), %rdi
	movl	(%rax), %edx
	setne	%sil
	xorl	%eax, %eax
	call	printf@PLT
	call	__errno_location@PLT
	leaq	.LC65(%rip), %rsi
	leaq	.LC95(%rip), %rdi
	movl	$0, (%rax)
	call	popen@PLT
	movq	%rax, %r12
	call	__errno_location@PLT
	xorl	%esi, %esi
	testq	%r12, %r12
	leaq	.LC97(%rip), %rdi
	movl	(%rax), %edx
	setne	%sil
	xorl	%eax, %eax
	call	printf@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	movq	%r14, %rsi
	leaq	.LC98(%rip), %rdi
	leaq	112(%rsp), %r14
	call	popen@PLT
	movl	$9, %esi
	movq	%rbp, %rdi
	movq	%rax, %rdx
	movq	%rax, %r12
	call	fgets@PLT
	movq	%rbp, %rsi
	leaq	.LC99(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r12, %rdi
	leaq	368(%rsp), %r12
	call	pclose@PLT
	movq	%r13, %rdi
	movl	%eax, %esi
	call	how
	movq	%r12, %rdi
	movl	$5, 52(%rsp)
	call	posix_spawn_file_actions_init@PLT
	movl	$420, %r8d
	movq	%r12, %rdi
	movl	$577, %ecx
	leaq	.LC100(%rip), %rdx
	movl	$1, %esi
	call	posix_spawn_file_actions_addopen@PLT
	movq	%r12, %rdi
	movl	$2, %edx
	movl	$1, %esi
	call	posix_spawn_file_actions_adddup2@PLT
	movdqa	(%rsp), %xmm6
	xorl	%ecx, %ecx
	movq	%r12, %rdx
	movq	environ(%rip), %r9
	leaq	176(%rsp), %r8
	movq	%r15, %rdi
	leaq	.LC101(%rip), %rax
	leaq	.LC102(%rip), %rsi
	movaps	%xmm6, 176(%rsp)
	movq	%rax, 192(%rsp)
	movq	$0, 200(%rsp)
	call	posix_spawn@PLT
	movl	52(%rsp), %edi
	xorl	%edx, %edx
	movl	%eax, %r13d
	leaq	56(%rsp), %rax
	movq	%rax, %rsi
	movq	%rax, (%rsp)
	call	waitpid@PLT
	movl	%r13d, %esi
	leaq	.LC103(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	leaq	.LC104(%rip), %r13
	movl	56(%rsp), %esi
	movq	%r13, %rdi
	call	how
	leaq	.LC105(%rip), %rdi
	call	system@PLT
	movq	%r12, %rdi
	call	posix_spawn_file_actions_destroy@PLT
	movq	%r12, %rdi
	call	posix_spawn_file_actions_init@PLT
	movq	%r12, %rdi
	leaq	.LC2(%rip), %rsi
	call	posix_spawn_file_actions_addchdir_np@PLT
	movdqa	32(%rsp), %xmm7
	movq	%r14, %r8
	xorl	%ecx, %ecx
	movq	environ(%rip), %r9
	movq	%r12, %rdx
	leaq	.LC13(%rip), %rsi
	movq	%r15, %rdi
	movaps	%xmm7, 112(%rsp)
	movq	$0, 128(%rsp)
	call	posix_spawnp@PLT
	movq	(%rsp), %rsi
	movl	52(%rsp), %edi
	xorl	%edx, %edx
	movl	%eax, 32(%rsp)
	call	waitpid@PLT
	movl	32(%rsp), %esi
	leaq	.LC106(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movl	56(%rsp), %esi
	movq	%r13, %rdi
	leaq	624(%rsp), %r13
	call	how
	xorl	%r8d, %r8d
	xorl	%ecx, %ecx
	movq	%r12, %rdi
	xorl	%esi, %esi
	leaq	.LC107(%rip), %rdx
	call	posix_spawn_file_actions_addopen@PLT
	movq	%r14, %r8
	xorl	%ecx, %ecx
	movq	%r12, %rdx
	movq	environ(%rip), %r9
	leaq	.LC13(%rip), %rsi
	movq	%r15, %rdi
	movl	$5, 52(%rsp)
	leaq	144(%rsp), %r14
	call	posix_spawnp@PLT
	leaq	.LC108(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movl	52(%rsp), %esi
	leaq	.LC109(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r12, %rdi
	call	posix_spawn_file_actions_destroy@PLT
	xorl	%r9d, %r9d
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	movq	%r14, %r8
	leaq	.LC35(%rip), %rsi
	movq	%r15, %rdi
	call	posix_spawnp@PLT
	xorl	%r9d, %r9d
	xorl	%ecx, %ecx
	movq	%r14, %r8
	xorl	%edx, %edx
	leaq	.LC110(%rip), %rsi
	movq	%r15, %rdi
	movl	%eax, %r12d
	call	posix_spawn@PLT
	movl	%r12d, %edx
	leaq	.LC111(%rip), %rdi
	leaq	240(%rsp), %r12
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%r9d, %r9d
	xorl	%ecx, %ecx
	movq	%r14, %r8
	xorl	%edx, %edx
	leaq	.LC31(%rip), %rsi
	movq	%r15, %rdi
	call	posix_spawnp@PLT
	leaq	.LC112(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	movq	%r13, %rdi
	call	posix_spawnattr_init@PLT
	movq	%r12, %rdi
	call	sigemptyset@PLT
	movl	$10, %esi
	movq	%r12, %rdi
	call	sigaddset@PLT
	movq	%r12, %rsi
	movq	%r13, %rdi
	call	posix_spawnattr_setsigmask@PLT
	movl	$8, %esi
	movq	%r13, %rdi
	call	posix_spawnattr_setflags@PLT
	movl	$1, %esi
	movl	$10, %edi
	call	signal@PLT
	xorl	%edx, %edx
	leaq	80(%rsp), %r9
	movq	%r14, %r8
	movq	%r13, %rcx
	leaq	.LC40(%rip), %rsi
	movq	%r15, %rdi
	movq	%r9, 32(%rsp)
	call	posix_spawn@PLT
	movq	(%rsp), %rsi
	movl	52(%rsp), %edi
	xorl	%edx, %edx
	call	waitpid@PLT
	movl	56(%rsp), %esi
	leaq	.LC113(%rip), %rdi
	call	how
	movq	%r12, %rsi
	movq	%r13, %rdi
	call	posix_spawnattr_setsigdefault@PLT
	movl	$12, %esi
	movq	%r13, %rdi
	call	posix_spawnattr_setflags@PLT
	movq	32(%rsp), %r9
	movq	%r14, %r8
	movq	%r13, %rcx
	xorl	%edx, %edx
	leaq	.LC40(%rip), %rsi
	movq	%r15, %rdi
	call	posix_spawn@PLT
	movq	(%rsp), %rsi
	movl	52(%rsp), %edi
	xorl	%edx, %edx
	call	waitpid@PLT
	movl	56(%rsp), %esi
	leaq	.LC114(%rip), %rdi
	call	how
	movq	%r12, %rdi
	call	sigemptyset@PLT
	movl	$12, %esi
	movq	%r12, %rdi
	call	sigaddset@PLT
	xorl	%edx, %edx
	movq	%r12, %rsi
	xorl	%edi, %edi
	call	sigprocmask@PLT
	xorl	%edi, %edi
	movl	$0, 60(%rsp)
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	je	.L68
	xorl	%edx, %edx
	movq	%rbx, %rsi
	call	waitpid@PLT
	movl	60(%rsp), %esi
	leaq	.LC41(%rip), %rdi
	call	how
	xorl	%edx, %edx
	movq	%r12, %rsi
	movl	$1, %edi
	call	sigprocmask@PLT
	xorl	%esi, %esi
	movl	$10, %edi
	call	signal@PLT
	xorl	%esi, %esi
	leaq	.LC35(%rip), %rdi
	xorl	%eax, %eax
	call	open@PLT
	movl	$9, %esi
	movl	%eax, %edi
	call	dup2@PLT
	xorl	%edi, %edi
	movl	$0, 60(%rsp)
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	je	.L68
	xorl	%edx, %edx
	movq	%rbx, %rsi
	call	waitpid@PLT
	movl	60(%rsp), %esi
	leaq	.LC41(%rip), %rdi
	call	how
	movl	$1, %edx
	movl	$2, %esi
	xorl	%eax, %eax
	movl	$9, %edi
	call	fcntl@PLT
	movl	$1, %esi
	movl	$9, %edi
	xorl	%eax, %eax
	call	fcntl@PLT
	leaq	.LC115(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	movl	$0, 60(%rsp)
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	je	.L68
	xorl	%edx, %edx
	movq	%rbx, %rsi
	call	waitpid@PLT
	movl	60(%rsp), %esi
	leaq	.LC41(%rip), %rdi
	call	how
	movdqa	16(%rsp), %xmm4
	leaq	72(%rsp), %rdi
	leaq	.LC25(%rip), %rax
	movq	%rax, 224(%rsp)
	movaps	%xmm4, 208(%rsp)
	movq	$0, 232(%rsp)
	call	pipe@PLT
	call	fork@PLT
	movl	%eax, 52(%rsp)
	testl	%eax, %eax
	je	.L89
	movl	76(%rsp), %edi
	xorl	%r12d, %r12d
	call	close@PLT
	movl	72(%rsp), %edi
	movl	$5, %edx
	movq	%rbp, %rsi
	call	read@PLT
	movl	72(%rsp), %edi
	call	close@PLT
	movq	(%rsp), %rsi
	movl	52(%rsp), %edi
	xorl	%edx, %edx
	call	waitpid@PLT
	movl	56(%rsp), %esi
	leaq	.LC116(%rip), %rdi
	call	how
	leaq	.LC117(%rip), %rdi
	call	puts@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	subq	$8, %rsp
	.cfi_def_cfa_offset 1480
	xorl	%eax, %eax
	leaq	.LC16(%rip), %rdx
	pushq	$0
	.cfi_def_cfa_offset 1488
	leaq	.LC118(%rip), %r9
	leaq	.LC95(%rip), %r8
	leaq	.LC119(%rip), %rcx
	leaq	.LC15(%rip), %rsi
	leaq	.LC102(%rip), %rdi
	call	execl@PLT
	popq	%rax
	.cfi_def_cfa_offset 1480
	popq	%rdx
	.cfi_def_cfa_offset 1472
.L8:
	movq	1400(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L90
	addq	$1416, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movl	%r12d, %eax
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
.L69:
	.cfi_restore_state
	leaq	624(%rsp), %rdi
	movl	$32, %ecx
	leaq	8(%rbp), %r15
	xorl	%esi, %esi
	rep stosl
	leaq	624(%rsp), %rax
	xorl	%edi, %edi
	leaq	.LC20(%rip), %r13
	movq	%rax, %rdx
	movq	%rax, (%rsp)
	call	sigprocmask@PLT
	movl	%ebx, %esi
	leaq	.LC19(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	leal	-2(%rbx), %eax
	leaq	16(%rbp,%rax,8), %r14
	.p2align 4,,10
	.p2align 3
.L10:
	movq	(%r15), %rsi
	movq	%r13, %rdi
	xorl	%eax, %eax
	addq	$8, %r15
	call	printf@PLT
	cmpq	%r15, %r14
	jne	.L10
	leaq	.LC21(%rip), %rdi
	call	getenv@PLT
	movq	environ(%rip), %rdx
	movq	%rax, %r14
	cmpq	$0, (%rdx)
	je	.L51
	movl	$1, %eax
	.p2align 4,,10
	.p2align 3
.L12:
	movq	%rax, %rcx
	addq	$1, %rax
	cmpq	$0, -8(%rdx,%rax,8)
	jne	.L12
	movl	%ecx, %r15d
.L11:
	movq	(%rsp), %rdi
	movl	$12, %esi
	leaq	.LC3(%rip), %r13
	call	sigismember@PLT
	leaq	.LC4(%rip), %rcx
	movq	%r13, %r8
	movq	(%rsp), %rdi
	testl	%eax, %eax
	movl	$10, %esi
	cmove	%rcx, %r8
	movq	%r8, 16(%rsp)
	call	sigismember@PLT
	leaq	.LC4(%rip), %rcx
	movq	16(%rsp), %r8
	testl	%eax, %eax
	cmovne	%r13, %rcx
	testq	%r14, %r14
	je	.L91
.L15:
	movl	%r15d, %edx
	movq	%r14, %rsi
	leaq	.LC22(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movl	$1, %esi
	xorl	%eax, %eax
	movl	$9, %edi
	call	fcntl@PLT
	leaq	.LC4(%rip), %r14
	leaq	.LC8(%rip), %r13
	testl	%eax, %eax
	leaq	.LC6(%rip), %rax
	cmovs	%rax, %r14
	call	getpid@PLT
	movl	$10, %edi
	subl	$1, %eax
	leaq	.LC7(%rip), %rax
	cmovg	%rax, %r13
	xorl	%esi, %esi
	call	signal@PLT
	leaq	.LC10(%rip), %rsi
	leaq	.LC23(%rip), %rdi
	movq	%r14, %rcx
	subq	$1, %rax
	leaq	.LC9(%rip), %rax
	movq	%r13, %rdx
	cmove	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	cmpl	$2, %ebx
	je	.L8
	movq	16(%rbp), %rbx
	leaq	.LC24(%rip), %rsi
	movq	%rbx, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L92
.L20:
	leaq	.LC25(%rip), %rsi
	movq	%rbx, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L93
	leaq	.LC27(%rip), %rsi
	movq	%rbx, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	movl	$7, %eax
	cmove	%eax, %r12d
	jmp	.L8
.L91:
	leaq	.LC5(%rip), %r14
	jmp	.L15
.L92:
	movl	$11, %edi
	call	raise@PLT
	movq	16(%rbp), %rbx
	jmp	.L20
.L51:
	xorl	%r15d, %r15d
	jmp	.L11
.L93:
	leaq	.LC26(%rip), %rbx
.L23:
	movl	$5, %edx
	movq	%rbx, %rsi
	movl	$1, %edi
	call	write@PLT
	testq	%rax, %rax
	jns	.L23
	movl	$77, %r12d
	jmp	.L8
.L90:
	call	__stack_chk_fail@PLT
.L68:
	movq	%r14, %rsi
.L67:
	leaq	.LC40(%rip), %rdi
	call	execv@PLT
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	leaq	.LC41(%rip), %rsi
	movq	%rax, %rdx
.L66:
	leaq	.LC42(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	movl	$9, %edi
	call	_exit@PLT
.L75:
	leaq	.LC51(%rip), %rdx
	leaq	.LC52(%rip), %rsi
	xorl	%eax, %eax
	xorl	%r8d, %r8d
	leaq	.LC50(%rip), %rcx
	leaq	.LC53(%rip), %rdi
	call	execl@PLT
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	leaq	.LC54(%rip), %rsi
	movq	%rax, %rdx
	jmp	.L66
.L74:
	leaq	.LC12(%rip), %rdx
	leaq	.LC11(%rip), %rsi
	xorl	%r8d, %r8d
	xorl	%eax, %eax
	leaq	80(%rsp), %r9
	leaq	.LC24(%rip), %rcx
	leaq	.LC40(%rip), %rdi
	call	execle@PLT
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	leaq	.LC49(%rip), %rsi
	movq	%rax, %rdx
	jmp	.L66
.L73:
	pushq	%rcx
	.cfi_remember_state
	.cfi_def_cfa_offset 1480
	leaq	.LC45(%rip), %r9
	xorl	%eax, %eax
	leaq	.LC46(%rip), %r8
	pushq	$0
	.cfi_def_cfa_offset 1488
	leaq	.LC47(%rip), %rcx
	leaq	.LC12(%rip), %rdx
	leaq	.LC11(%rip), %rsi
	leaq	.LC40(%rip), %rdi
	call	execl@PLT
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	leaq	.LC48(%rip), %rsi
	leaq	.LC42(%rip), %rdi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	movl	$9, %edi
	call	_exit@PLT
.L72:
	.cfi_restore_state
	leaq	144(%rsp), %rsi
	xorl	%edx, %edx
	leaq	.LC40(%rip), %rdi
	call	execve@PLT
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	leaq	.LC44(%rip), %rsi
	movq	%rax, %rdx
	jmp	.L66
.L83:
	xorl	%edx, %edx
	leaq	.LC61(%rip), %rsi
	leaq	.LC35(%rip), %rdi
	xorl	%eax, %eax
	call	execl@PLT
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	leaq	.LC68(%rip), %rsi
	movq	%rax, %rdx
	jmp	.L66
.L82:
	xorl	%edx, %edx
	leaq	.LC61(%rip), %rsi
	movq	%r15, %rdi
	xorl	%eax, %eax
	call	execl@PLT
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	leaq	.LC67(%rip), %rsi
	movq	%rax, %rdx
	jmp	.L66
.L81:
	leaq	.LC60(%rip), %rdx
	xorl	%r8d, %r8d
	movq	%r14, %rdi
	xorl	%eax, %eax
	leaq	.LC61(%rip), %rsi
	leaq	.LC65(%rip), %rcx
	call	execl@PLT
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	leaq	.LC66(%rip), %rsi
	movq	%rax, %rdx
	jmp	.L66
.L80:
	leaq	.LC60(%rip), %rdx
	xorl	%ecx, %ecx
	movq	%r13, %rdi
	xorl	%eax, %eax
	leaq	.LC61(%rip), %rsi
	call	execl@PLT
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	leaq	.LC64(%rip), %rsi
	movq	%rax, %rdx
	jmp	.L66
.L79:
	leaq	.LC60(%rip), %rdx
	leaq	.LC61(%rip), %rsi
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	leaq	.LC31(%rip), %rdi
	call	execlp@PLT
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	leaq	.LC63(%rip), %rsi
	movq	%rax, %rdx
	jmp	.L66
.L78:
	leaq	.LC60(%rip), %rdx
	leaq	.LC61(%rip), %rsi
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	leaq	.LC31(%rip), %rdi
	call	execl@PLT
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	leaq	.LC62(%rip), %rsi
	movq	%rax, %rdx
	jmp	.L66
.L77:
	leaq	.LC58(%rip), %rdi
	xorl	%edx, %edx
	xorl	%eax, %eax
	movq	%rdi, %rsi
	call	execlp@PLT
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	leaq	.LC59(%rip), %rsi
	movq	%rax, %rdx
	jmp	.L66
.L76:
	leaq	.LC52(%rip), %rdi
	leaq	.LC56(%rip), %rdx
	xorl	%r8d, %r8d
	xorl	%eax, %eax
	movq	%rdi, %rsi
	leaq	.LC55(%rip), %rcx
	call	execlp@PLT
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	leaq	.LC57(%rip), %rsi
	movq	%rax, %rdx
	jmp	.L66
.L87:
	leaq	.LC60(%rip), %rdx
	leaq	.LC61(%rip), %rsi
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	leaq	.LC14(%rip), %rdi
	call	execlp@PLT
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	leaq	.LC74(%rip), %rsi
	movq	%rax, %rdx
	jmp	.L66
.L86:
	leaq	144(%rsp), %rsi
	leaq	.LC46(%rip), %rdi
	call	execvp@PLT
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	leaq	.LC72(%rip), %rsi
	movq	%rax, %rdx
	jmp	.L66
.L85:
	xorl	%edx, %edx
	leaq	.LC61(%rip), %rsi
	leaq	.LC70(%rip), %rdi
	xorl	%eax, %eax
	call	execl@PLT
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	leaq	.LC71(%rip), %rsi
	movq	%rax, %rdx
	jmp	.L66
.L84:
	xorl	%edx, %edx
	leaq	.LC61(%rip), %rsi
	leaq	.LC2(%rip), %rdi
	xorl	%eax, %eax
	call	execl@PLT
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	leaq	.LC69(%rip), %rsi
	movq	%rax, %rdx
	jmp	.L66
.L89:
	movl	76(%rsp), %edi
	movl	$1, %esi
	call	dup2@PLT
	movl	72(%rsp), %edi
	call	close@PLT
	movl	76(%rsp), %edi
	call	close@PLT
	leaq	.LC40(%rip), %rdi
	leaq	208(%rsp), %rsi
	call	execv@PLT
	movl	$1, %edi
	call	_exit@PLT
.L88:
	leaq	.LC60(%rip), %rdx
	leaq	.LC61(%rip), %rsi
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	leaq	.LC75(%rip), %rdi
	call	execlp@PLT
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	leaq	.LC76(%rip), %rsi
	movq	%rax, %rdx
	jmp	.L66
.L71:
	leaq	80(%rsp), %rdx
	leaq	144(%rsp), %rsi
	leaq	.LC40(%rip), %rdi
	call	execve@PLT
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	leaq	.LC43(%rip), %rsi
	movq	%rax, %rdx
	jmp	.L66
.L70:
	leaq	144(%rsp), %rsi
	jmp	.L67
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.section	.data.rel.ro.local,"aw"
	.align 8
.LC120:
	.quad	.LC11
	.align 8
.LC121:
	.quad	.LC12
	.align 8
.LC122:
	.quad	.LC13
	.align 8
.LC123:
	.quad	.LC14
	.align 8
.LC124:
	.quad	.LC15
	.align 8
.LC125:
	.quad	.LC16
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
