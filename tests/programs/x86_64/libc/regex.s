	.file	"regex.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC50:
	.string	"/%s/ %d"
.LC51:
	.string	" error %d %d %s\n"
.LC52:
	.string	" (%d) '%s' %d"
.LC53:
	.string	" %d:%d-%d"
.LC39:
	.string	""
	.text
	.p2align 4
	.globl	try
	.type	try, @function
try:
.LFB0:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movl	%ecx, %r14d
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	movq	%rdx, %r13
	movl	%esi, %edx
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movl	%esi, %ebx
	movq	%rdi, %rsi
	subq	$152, %rsp
	.cfi_def_cfa_offset 208
	movq	%fs:40, %rax
	movq	%rax, 136(%rsp)
	xorl	%eax, %eax
	leaq	48(%rsp), %r12
	movq	%r12, %rdi
	call	regcomp@PLT
	movl	%ebx, %edx
	movq	%rbp, %rsi
	leaq	.LC50(%rip), %rdi
	movl	%eax, %r15d
	xorl	%eax, %eax
	call	printf@PLT
	testl	%r15d, %r15d
	jne	.L17
	testb	$4, %r14b
	je	.L4
	movq	%r13, %rdi
	movl	$2, (%rsp)
	call	strlen@PLT
	subl	$1, %eax
	movl	%eax, 4(%rsp)
.L4:
	andl	$8, %ebx
	jne	.L5
	movq	%rsp, %rbp
	movl	$5, %edx
	movq	%r13, %rsi
	movq	%r12, %rdi
	movq	%rbp, %rcx
	movl	%r14d, %r8d
	call	regexec@PLT
	movl	96(%rsp), %esi
	movq	%r13, %rdx
	leaq	.LC52(%rip), %rdi
	movl	%eax, %ebx
	movl	%eax, %ecx
	xorl	%eax, %eax
	call	printf@PLT
	testl	%ebx, %ebx
	jne	.L9
	leaq	.LC53(%rip), %r13
.L8:
	movl	0(%rbp), %edx
	testl	%edx, %edx
	js	.L7
	movl	4(%rbp), %ecx
	movl	%ebx, %esi
	movq	%r13, %rdi
	xorl	%eax, %eax
	call	printf@PLT
.L7:
	addl	$1, %ebx
	addq	$8, %rbp
	cmpl	$5, %ebx
	jne	.L8
.L9:
	leaq	.LC39(%rip), %rdi
	call	puts@PLT
	movq	%r12, %rdi
	call	regfree@PLT
.L1:
	movq	136(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L18
	addq	$152, %rsp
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
	.p2align 4,,10
	.p2align 3
.L17:
	.cfi_restore_state
	leaq	112(%rsp), %rbx
	movq	%r12, %rsi
	movl	%r15d, %edi
	movl	$24, %ecx
	movq	%rbx, %rdx
	call	regerror@PLT
	movq	%rbx, %rcx
	movl	%r15d, %esi
	leaq	.LC51(%rip), %rdi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	printf@PLT
	jmp	.L1
	.p2align 4,,10
	.p2align 3
.L5:
	movq	%rsp, %rcx
	xorl	%edx, %edx
	movq	%r13, %rsi
	movq	%r12, %rdi
	movl	%r14d, %r8d
	call	regexec@PLT
	movl	96(%rsp), %esi
	movq	%r13, %rdx
	leaq	.LC52(%rip), %rdi
	movl	%eax, %ecx
	xorl	%eax, %eax
	call	printf@PLT
	jmp	.L9
.L18:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE0:
	.size	try, .-try
	.section	.rodata.str1.1
.LC55:
	.string	"xaab"
.LC56:
	.string	"\\(a\\+\\)b\\|c"
.LC57:
	.string	"x*aaa"
.LC58:
	.string	"*a\\{1,2\\}"
.LC59:
	.string	"aa+(b)"
.LC60:
	.string	"a+(b)"
.LC61:
	.string	"xb"
.LC62:
	.string	"x\\(^a\\|b$\\)"
.LC63:
	.string	"\\(x"
.LC64:
	.string	"say HEllO WYz"
.LC65:
	.string	"HeLLo [w-z]+"
.LC66:
	.string	"abc\nbcd\nb"
.LC67:
	.string	"^b.*$"
.LC68:
	.string	"b\nc bxc"
.LC69:
	.string	"b.c"
.LC0:
	.string	"abc"
.LC70:
	.string	"(b)"
.LC71:
	.string	"^a"
.LC72:
	.string	"c$"
.LC73:
	.string	"abbbbb"
.LC74:
	.string	"b*"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC75:
	.string	"xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"
	.section	.rodata.str1.1
.LC76:
	.string	"(x+x+)+y"
.LC77:
	.string	"\303\251\303\251"
.LC78:
	.string	"^.\303\251"
.LC79:
	.string	"C.UTF-8"
.LC80:
	.string	"\303\251ab\303\274"
.LC81:
	.string	"[^\303\251]+"
.LC82:
	.string	"a\303\251\303\274"
.LC83:
	.string	"\303\211\\w"
.LC1:
	.string	"xxabcabc"
.LC2:
	.string	"a*b"
.LC3:
	.string	"caaab"
.LC4:
	.string	"(a|ab)(c|bcd)(d*)"
.LC5:
	.string	"abcd"
.LC6:
	.string	"(a*)*"
.LC7:
	.string	"aab"
.LC8:
	.string	"(a*)+"
.LC9:
	.string	"b"
.LC10:
	.string	"x{2,3}"
.LC11:
	.string	"axxxxb"
.LC12:
	.string	"(foo|foobar|bar)+"
.LC13:
	.string	"a foobarfoo"
.LC14:
	.string	"^[^@]+@[^@]+\\.com$"
.LC15:
	.string	"me@there.com"
.LC16:
	.string	"([0-9]+)-([0-9]+)"
.LC17:
	.string	"tel 555-1234"
.LC18:
	.string	"[[:space:]]+$"
.LC19:
	.string	"ends  "
.LC20:
	.string	"(a)|(b)"
.LC21:
	.string	"\\bword\\b"
.LC22:
	.string	"a word."
.LC23:
	.string	"([a-c]+)\\1"
.LC24:
	.string	"xabcabc"
.LC25:
	.string	"()"
.LC26:
	.string	"z"
.LC27:
	.string	"a{0}b"
.LC28:
	.string	"ab"
.LC29:
	.string	"[]a-]+"
.LC30:
	.string	"x]-a"
.LC31:
	.string	"(((a)b)?c)*"
.LC32:
	.string	"abcc"
.LC33:
	.string	".*"
.LC34:
	.string	"all\nof it"
.LC35:
	.string	"(a?){3}b"
.LC36:
	.string	"((a|b)*c)*d"
.LC37:
	.string	"abcacd"
.LC38:
	.string	"("
.LC40:
	.string	"a)"
.LC41:
	.string	"[a"
.LC42:
	.string	"a{2"
.LC43:
	.string	"*a"
.LC44:
	.string	"[[:none:]]"
.LC45:
	.string	"\\"
.LC46:
	.string	"[b-a]"
.LC47:
	.string	"a{3,2}"
.LC48:
	.string	"(a)\\2"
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
	.quad	.LC9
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
	.quad	.LC7
	.quad	.LC36
	.quad	.LC37
	.quad	.LC38
	.quad	.LC39
	.quad	.LC40
	.quad	.LC40
	.quad	.LC41
	.quad	.LC39
	.quad	.LC42
	.quad	.LC39
	.quad	.LC43
	.quad	.LC39
	.quad	.LC44
	.quad	.LC39
	.quad	.LC45
	.quad	.LC39
	.quad	.LC46
	.quad	.LC39
	.quad	.LC47
	.quad	.LC39
	.quad	.LC48
	.quad	.LC39
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	leaq	.LC54(%rip), %rsi
	movl	$60, %ecx
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$504, %rsp
	.cfi_def_cfa_offset 528
	movq	%fs:40, %rax
	movq	%rax, 488(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %rdi
	movq	%rsp, %rbx
	leaq	480(%rsp), %rbp
	rep movsq
	.p2align 4,,10
	.p2align 3
.L20:
	movq	8(%rbx), %rdx
	movq	(%rbx), %rdi
	xorl	%ecx, %ecx
	movl	$1, %esi
	addq	$16, %rbx
	call	try
	cmpq	%rbp, %rbx
	jne	.L20
	xorl	%ecx, %ecx
	xorl	%esi, %esi
	leaq	.LC55(%rip), %rdx
	leaq	.LC56(%rip), %rdi
	leaq	.LC0(%rip), %rbx
	call	try
	xorl	%ecx, %ecx
	xorl	%esi, %esi
	leaq	.LC57(%rip), %rdx
	leaq	.LC58(%rip), %rdi
	leaq	.LC77(%rip), %rbp
	call	try
	xorl	%ecx, %ecx
	xorl	%esi, %esi
	leaq	.LC59(%rip), %rdx
	leaq	.LC60(%rip), %rdi
	call	try
	xorl	%ecx, %ecx
	xorl	%esi, %esi
	leaq	.LC61(%rip), %rdx
	leaq	.LC62(%rip), %rdi
	call	try
	xorl	%ecx, %ecx
	xorl	%esi, %esi
	leaq	.LC39(%rip), %rdx
	leaq	.LC63(%rip), %rdi
	call	try
	xorl	%ecx, %ecx
	leaq	.LC64(%rip), %rdx
	movl	$3, %esi
	leaq	.LC65(%rip), %rdi
	call	try
	xorl	%ecx, %ecx
	leaq	.LC66(%rip), %rdx
	movl	$5, %esi
	leaq	.LC67(%rip), %rdi
	call	try
	xorl	%ecx, %ecx
	leaq	.LC68(%rip), %rdx
	movl	$5, %esi
	leaq	.LC69(%rip), %rdi
	call	try
	xorl	%ecx, %ecx
	movq	%rbx, %rdx
	movl	$9, %esi
	leaq	.LC70(%rip), %rdi
	call	try
	movq	%rbx, %rdx
	movl	$1, %ecx
	movl	$1, %esi
	leaq	.LC71(%rip), %rdi
	call	try
	movq	%rbx, %rdx
	movl	$2, %ecx
	movl	$1, %esi
	leaq	.LC72(%rip), %rdi
	leaq	.LC78(%rip), %rbx
	call	try
	movl	$4, %ecx
	leaq	.LC73(%rip), %rdx
	movl	$1, %esi
	leaq	.LC74(%rip), %rdi
	call	try
	xorl	%ecx, %ecx
	leaq	.LC75(%rip), %rdx
	movl	$1, %esi
	leaq	.LC76(%rip), %rdi
	call	try
	xorl	%ecx, %ecx
	movq	%rbp, %rdx
	movl	$1, %esi
	movq	%rbx, %rdi
	call	try
	leaq	.LC79(%rip), %rsi
	movl	$6, %edi
	call	setlocale@PLT
	xorl	%ecx, %ecx
	movq	%rbp, %rdx
	movl	$1, %esi
	movq	%rbx, %rdi
	call	try
	xorl	%ecx, %ecx
	leaq	.LC80(%rip), %rdx
	movl	$1, %esi
	leaq	.LC81(%rip), %rdi
	call	try
	xorl	%ecx, %ecx
	leaq	.LC82(%rip), %rdx
	movl	$3, %esi
	leaq	.LC83(%rip), %rdi
	call	try
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L24
	addq	$504, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L24:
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
