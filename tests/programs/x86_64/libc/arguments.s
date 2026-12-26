# exit: 0
	.file	"arguments.cpp"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC51:
	.string	"%s %d:"
.LC52:
	.string	" [%s]"
	.text
	.p2align 4
	.type	_ZL5wordsPKc, @function
_ZL5wordsPKc:
.LFB99:
	.cfi_startproc
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	xorl	%edx, %edx
	pxor	%xmm0, %xmm0
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$32, %rsp
	.cfi_def_cfa_offset 64
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %r12
	movaps	%xmm0, (%rsp)
	movq	$0, 16(%rsp)
	movq	%r12, %rsi
	call	wordexp@PLT
	movq	%rbp, %rdx
	movl	$2, %edi
	leaq	.LC51(%rip), %rsi
	movl	%eax, %ebx
	movl	%eax, %ecx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	testl	%ebx, %ebx
	jne	.L2
	xorl	%ebx, %ebx
	cmpq	$0, (%rsp)
	leaq	.LC52(%rip), %rbp
	je	.L4
	.p2align 4,,10
	.p2align 3
.L3:
	movq	8(%rsp), %rax
	movq	%rbp, %rsi
	movl	$2, %edi
	movq	(%rax,%rbx,8), %rdx
	xorl	%eax, %eax
	addq	$1, %rbx
	call	__printf_chk@PLT
	cmpq	(%rsp), %rbx
	jb	.L3
.L4:
	movl	$10, %edi
	call	putchar@PLT
	movq	%r12, %rdi
	call	wordfree@PLT
.L1:
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L12
	addq	$32, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L2:
	.cfi_restore_state
	movl	$10, %edi
	call	putchar@PLT
	jmp	.L1
.L12:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE99:
	.size	_ZL5wordsPKc, .-_ZL5wordsPKc
	.section	.rodata.str1.1
.LC53:
	.string	"unset"
.LC55:
	.string	"w"
.LC56:
	.string	"/dev/null"
.LC57:
	.string	"\"$*\""
.LC58:
	.string	"9"
.LC59:
	.string	"t*st"
.LC60:
	.string	""
.LC61:
	.string	"two  words"
.LC62:
	.string	"one"
.LC63:
	.string	"again"
.LC64:
	.string	"/proc/self/exe"
.LC0:
	.string	"$1"
.LC1:
	.string	"$2"
.LC2:
	.string	"$9"
.LC3:
	.string	"$#"
.LC4:
	.string	"$@"
.LC5:
	.string	"$*"
.LC6:
	.string	"\"$@\""
.LC7:
	.string	"\"a$@b\""
.LC8:
	.string	"${1}"
.LC9:
	.string	"${#1}"
.LC10:
	.string	"${#@}"
.LC11:
	.string	"${#*}"
.LC12:
	.string	"${##}"
.LC13:
	.string	"${2:-x}"
.LC14:
	.string	"${9:-x}"
.LC15:
	.string	"${1#o}"
.LC16:
	.string	"${@:-q}"
.LC17:
	.string	"${10}"
.LC18:
	.string	"\"${@}\""
.LC19:
	.string	"a$@b"
.LC20:
	.string	"${1:=z}"
.LC21:
	.string	"${9:=z}"
.LC22:
	.string	"${#}"
.LC23:
	.string	"${*}"
.LC24:
	.string	"${1+y}"
.LC25:
	.string	"${#9}"
.LC26:
	.string	"\"\"$9"
.LC27:
	.string	"\"$9\""
.LC28:
	.string	"${3%t*}"
.LC29:
	.string	"${@:=z}"
.LC30:
	.string	"${*=z}"
.LC31:
	.string	"${#:-x}"
.LC32:
	.string	"${#%4}"
.LC33:
	.string	"${@#o}"
.LC34:
	.string	"\"${@#o}\""
.LC35:
	.string	"\"${@:-x}\""
.LC36:
	.string	"${@%t}"
.LC37:
	.string	"${##4}"
.LC38:
	.string	"${1:?m}"
.LC39:
	.string	"${9:?m}"
.LC40:
	.string	"${@+k}"
.LC41:
	.string	"${9=q}"
.LC42:
	.string	"${09}"
.LC43:
	.string	"${01}"
.LC44:
	.string	"\"${1}\""
.LC45:
	.string	"${#1:-x}"
.LC46:
	.string	"${@:?m}"
.LC47:
	.string	"${1"
.LC48:
	.string	"${#*%x}"
.LC49:
	.string	"$1$2"
	.data
	.align 32
.LC54:
	.quad	.LC0
	.quad	.LC1
	.quad	.LC2
	.quad	.LC3
	.quad	.LC4
	.quad	.LC5
	.quad	.LC6
	.quad	.LC7
	.quad	.LC8
	.quad	.LC9
	.quad	.LC10
	.quad	.LC11
	.quad	.LC12
	.quad	.LC13
	.quad	.LC14
	.quad	.LC15
	.quad	.LC16
	.quad	.LC17
	.quad	.LC18
	.quad	.LC19
	.quad	.LC20
	.quad	.LC21
	.quad	.LC22
	.quad	.LC23
	.quad	.LC24
	.quad	.LC25
	.quad	.LC26
	.quad	.LC27
	.quad	.LC28
	.quad	.LC29
	.quad	.LC30
	.quad	.LC31
	.quad	.LC32
	.quad	.LC33
	.quad	.LC34
	.quad	.LC35
	.quad	.LC36
	.quad	.LC37
	.quad	.LC38
	.quad	.LC39
	.quad	.LC40
	.quad	.LC41
	.quad	.LC42
	.quad	.LC43
	.quad	.LC44
	.quad	.LC45
	.quad	.LC46
	.quad	.LC47
	.quad	.LC48
	.quad	.LC49
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB100:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	leaq	.LC54(%rip), %rsi
	movl	%edi, %r12d
	movl	$50, %ecx
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$416, %rsp
	.cfi_def_cfa_offset 448
	movq	stderr(%rip), %rdx
	movq	%fs:40, %rax
	movq	%rax, 408(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %rdi
	movq	%rsp, %rbx
	leaq	400(%rsp), %rbp
	rep movsq
	leaq	.LC55(%rip), %rsi
	leaq	.LC56(%rip), %rdi
	call	freopen@PLT
	.p2align 4,,10
	.p2align 3
.L14:
	movq	(%rbx), %rdi
	addq	$8, %rbx
	call	_ZL5wordsPKc
	cmpq	%rbp, %rbx
	jne	.L14
	cmpl	$1, %r12d
	jg	.L23
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	leaq	.LC58(%rip), %rdi
	call	unsetenv@PLT
	leaq	.LC61(%rip), %rcx
	leaq	.LC62(%rip), %rdx
	pushq	%rax
	.cfi_def_cfa_offset 456
	leaq	.LC59(%rip), %r9
	xorl	%eax, %eax
	leaq	.LC60(%rip), %r8
	pushq	$0
	.cfi_def_cfa_offset 464
	leaq	.LC63(%rip), %rsi
	leaq	.LC64(%rip), %rdi
	call	execl@PLT
	popq	%rdx
	.cfi_def_cfa_offset 456
	popq	%rcx
	.cfi_def_cfa_offset 448
.L17:
	movq	408(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L24
	addq	$416, %rsp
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
.L23:
	.cfi_restore_state
	leaq	.LC57(%rip), %rdi
	leaq	.LC58(%rip), %rbx
	call	_ZL5wordsPKc
	movq	%rbx, %rdi
	call	getenv@PLT
	leaq	.LC53(%rip), %rdi
	testq	%rax, %rax
	je	.L16
	movq	%rbx, %rdi
	call	getenv@PLT
	movq	%rax, %rdi
.L16:
	call	puts@PLT
	jmp	.L17
.L24:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE100:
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
