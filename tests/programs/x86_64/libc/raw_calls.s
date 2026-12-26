# exit: 3
	.file	"raw_calls.c"
	.text
#APP
	.text
back: mov $15,%eax
syscall

	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	" "
#NO_APP
	.text
	.p2align 4
	.type	say, @function
say:
.LFB2:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsi, %rcx
	movq	%rsi, %r11
	movabsq	$-3689348814741910323, %r9
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movl	$23, %ebx
	subq	$88, %rsp
	.cfi_def_cfa_offset 112
	movq	%fs:40, %rax
	movq	%rax, 72(%rsp)
	xorl	%eax, %eax
	negq	%rcx
	movb	$10, 71(%rsp)
	leaq	70(%rsp), %r8
	cmovs	%rsi, %rcx
	.p2align 4,,10
	.p2align 3
.L2:
	movq	%rcx, %rax
	movl	%ebx, %r10d
	subq	$1, %r8
	mulq	%r9
	movq	%rcx, %rax
	subl	$1, %ebx
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, 1(%r8)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L2
	movslq	%ebx, %rbp
	testq	%r11, %r11
	jns	.L3
	leal	-2(%r10), %ebx
	movslq	%ebx, %rbp
	movb	$45, 48(%rsp,%rbp)
.L3:
	cmpb	$0, (%rdi)
	movq	%rdi, (%rsp)
	je	.L6
	addq	$1, %rdi
	call	strlen@PLT
	addq	$1, %rax
.L4:
	movq	%rax, 8(%rsp)
	movq	%rsp, %rsi
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	leaq	.LC0(%rip), %rax
	xorl	%r9d, %r9d
	movl	$1, %edi
	movq	$1, 24(%rsp)
	movq	%rax, 16(%rsp)
	leaq	48(%rsp,%rbp), %rax
	movl	$3, %edx
	movq	%rax, 32(%rsp)
	movl	$24, %eax
	subl	%ebx, %eax
	cltq
	movq	%rax, 40(%rsp)
	movl	$20, %eax
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L11
	addq	$88, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L6:
	.cfi_restore_state
	xorl	%eax, %eax
	jmp	.L4
.L11:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2:
	.size	say, .-say
	.p2align 4
	.type	on, @function
on:
.LFB4:
	.cfi_startproc
	endbr64
	movl	hits(%rip), %eax
	addl	$1, %eax
	movl	%eax, hits(%rip)
	movl	%edi, last(%rip)
	cmpl	%edi, (%rsi)
	je	.L12
	movl	$-1, last(%rip)
.L12:
	ret
	.cfi_endproc
.LFE4:
	.size	on, .-on
	.section	.rodata.str1.1
.LC1:
	.string	"wrong at line"
	.text
	.p2align 4
	.type	must.part.0, @function
must.part.0:
.LFB8:
	.cfi_startproc
	movslq	%edi, %rsi
	leaq	.LC1(%rip), %rdi
	jmp	say
	.cfi_endproc
.LFE8:
	.size	must.part.0, .-must.part.0
	.section	.rodata.str1.1
.LC2:
	.string	"uid is number"
.LC3:
	.string	"uname"
.LC4:
	.string	"pipe"
.LC5:
	.string	"from "
.LC6:
	.string	"child"
.LC7:
	.string	"child writes"
.LC8:
	.string	"wait"
.LC9:
	.string	"status"
.LC10:
	.string	"readv"
.LC11:
	.string	"end"
.LC12:
	.string	"not here"
.LC13:
	.string	"killed by"
.LC14:
	.string	"sigaction"
.LC15:
	.string	"hits"
.LC16:
	.string	"last"
.LC19:
	.string	"mask"
.LC20:
	.string	"old"
.LC21:
	.string	"kept"
.LC22:
	.string	"then"
.LC23:
	.string	"ignore"
.LC24:
	.string	"bad"
.LC25:
	.string	"badsig"
.LC26:
	.string	"none"
.LC27:
	.string	"held"
.LC28:
	.string	"raw.tmp"
.LC29:
	.string	"open"
.LC30:
	.string	"abcdefgh"
.LC31:
	.string	"pwrite"
.LC32:
	.string	"pread"
.LC33:
	.string	"nope"
.LC34:
	.string	"ioctl"
.LC35:
	.string	"lock"
.LC36:
	.string	"robust"
.LC37:
	.string	"sysinfo"
.LC38:
	.string	"usage"
.LC39:
	.string	"res"
.LC40:
	.string	"limit"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB7:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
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
	movq	%rbx, %rdi
	movq	%rbx, %rsi
	movq	%rbx, %rdx
	subq	$280, %rsp
	.cfi_def_cfa_offset 336
	movq	%fs:40, %rax
	movq	%rax, 264(%rsp)
	xorl	%eax, %eax
	movl	$102, %eax
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	notq	%rax
	leaq	.LC2(%rip), %rdi
	leaq	big(%rip), %r15
	shrq	$63, %rax
	movq	%rax, %rsi
	call	say
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$63, %eax
	movq	%r15, %rdi
	movq	%rbx, %rsi
	movq	%rbx, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC3(%rip), %rdi
	movq	%rax, %rsi
	call	say
	xorl	%esi, %esi
	movq	%r15, %rdi
	call	say
	leaq	72(%rsp), %rdi
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$293, %eax
	movq	%rbx, %rsi
	movq	%rbx, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC4(%rip), %rdi
	movq	%rax, %rsi
	call	say
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$57, %eax
	movq	%rbx, %rdi
	movq	%rbx, %rsi
	movq	%rbx, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rbp
	leaq	208(%rsp), %rax
	movq	%rax, 8(%rsp)
	testq	%rbp, %rbp
	je	.L57
.L16:
	leaq	52(%rsp), %rsi
	xorl	%ebx, %ebx
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	movq	%rsi, 24(%rsp)
	xorl	%r9d, %r9d
	movl	$61, %eax
	movq	%rbp, %rdi
	movl	$0, 52(%rsp)
	movq	%rbx, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	xorl	%esi, %esi
	cmpq	%rax, %rbp
	leaq	.LC8(%rip), %rdi
	sete	%sil
	leaq	250(%rsp), %r14
	call	say
	movslq	52(%rsp), %rsi
	leaq	.LC9(%rip), %rdi
	call	say
	xorl	%edx, %edx
	movq	%r14, 80(%rsp)
	xorl	%r10d, %r10d
	leaq	254(%rsp), %rax
	xorl	%r8d, %r8d
	movw	%dx, 262(%rsp)
	movslq	76(%rsp), %rdi
	movq	%rax, 16(%rsp)
	xorl	%r9d, %r9d
	movq	%rbx, %rsi
	movq	%rbx, %rdx
	movq	%rax, 96(%rsp)
	movl	$3, %eax
	movl	$0, 250(%rsp)
	movq	$0, 254(%rsp)
	movq	$3, 88(%rsp)
	movq	$9, 104(%rsp)
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	movl	$19, %ebp
	leaq	80(%rsp), %r12
	movl	$2, %r13d
	movslq	72(%rsp), %rdi
	movq	%rbp, %rax
	movq	%r12, %rsi
	movq	%r13, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC10(%rip), %rdi
	movq	%rax, %rsi
	call	say
	movq	%r14, %rdi
	movl	$1, %esi
	call	say
	movq	16(%rsp), %rdi
	movl	$2, %esi
	call	say
	movslq	72(%rsp), %rdi
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movq	%rbp, %rax
	movq	%r12, %rsi
	movq	%r13, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC11(%rip), %rdi
	movq	%rax, %rsi
	call	say
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$57, %eax
	movq	%rbx, %rdi
	movq	%rbx, %rsi
	movq	%rbx, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rbp
	testq	%rax, %rax
	je	.L58
.L17:
	xorl	%ebx, %ebx
	movq	24(%rsp), %rsi
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$61, %eax
	movq	%rbp, %rdi
	movq	%rbx, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	movslq	52(%rsp), %rsi
	leaq	.LC13(%rip), %rdi
	leaq	back(%rip), %r14
	movl	$10, %r12d
	call	say
	movq	8(%rsp), %rsi
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	leaq	on(%rip), %rax
	movq	%r12, %rdi
	movq	%rbx, %rdx
	movq	$0, 232(%rsp)
	movq	%rax, 208(%rsp)
	movl	$8, %r10d
	movl	$13, %eax
	movq	$67108868, 216(%rsp)
	movq	%r14, 224(%rsp)
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC14(%rip), %rdi
	movq	%rax, %rsi
	call	say
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$39, %eax
	movq	%rbx, %rdi
	movq	%rbx, %rsi
	movq	%rbx, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	movl	$62, %r13d
	movq	%rax, %rbp
	movq	%r12, %rsi
	movq	%r13, %rax
	movq	%rbp, %rdi
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	movslq	hits(%rip), %rsi
	leaq	.LC15(%rip), %rdi
	call	say
	movslq	last(%rip), %rsi
	leaq	.LC16(%rip), %rdi
	call	say
	leaq	56(%rsp), %rcx
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	leaq	64(%rsp), %rdx
	movq	%rcx, 32(%rsp)
	movq	%rbx, %rdi
	movq	%rcx, %rsi
	movq	.LC18(%rip), %rax
	movq	%rdx, 40(%rsp)
	movl	$8, %r10d
	movq	$512, 56(%rsp)
	movq	%rax, 64(%rsp)
	movl	$14, %eax
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC19(%rip), %rdi
	movq	%rax, %rsi
	call	say
	movl	64(%rsp), %esi
	leaq	.LC20(%rip), %rdi
	call	say
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$39, %eax
	movq	%rbx, %rdi
	movq	%rbx, %rsi
	movq	%rbx, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rbp
	movq	%r12, %rsi
	movq	%r13, %rax
	movq	%rbp, %rdi
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	movslq	hits(%rip), %rsi
	leaq	.LC21(%rip), %rdi
	call	say
	movq	32(%rsp), %rsi
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movq	40(%rsp), %rdx
	movl	$8, %r10d
	movl	$14, %eax
	movl	$1, %edi
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	movl	64(%rsp), %esi
	leaq	.LC20(%rip), %rdi
	movl	$12, %r12d
	call	say
	movslq	hits(%rip), %rsi
	leaq	.LC22(%rip), %rdi
	call	say
	movq	8(%rsp), %rsi
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movq	%r14, 224(%rsp)
	movl	$13, %eax
	movq	%r12, %rdi
	movl	$8, %r10d
	movq	$0, 232(%rsp)
	movq	%rbx, %rdx
	movq	$1, 208(%rsp)
	movq	$67108864, 216(%rsp)
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC23(%rip), %rdi
	movq	%rax, %rsi
	call	say
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$39, %eax
	movq	%rbx, %rdi
	movq	%rbx, %rsi
	movq	%rbx, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rbp
	movq	%r12, %rsi
	movq	%r13, %rax
	movq	%rbp, %rdi
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	movl	$8, %r10d
	leaq	on(%rip), %rax
	movq	$0, 232(%rsp)
	movq	8(%rsp), %rsi
	movq	%rax, 208(%rsp)
	movl	$9, %edi
	movl	$13, %eax
	movq	$67108864, 216(%rsp)
	movq	%r14, 224(%rsp)
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC24(%rip), %rdi
	movq	%rax, %rsi
	call	say
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$39, %eax
	movq	%rbx, %rdi
	movq	%rbx, %rsi
	movq	%rbx, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rbp
	movl	$99, %esi
	movq	%r13, %rax
	movq	%rbp, %rdi
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC25(%rip), %rdi
	movq	%rax, %rsi
	call	say
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movq	%r13, %rax
	movl	$99999999, %edi
	movq	%rbx, %rsi
	movq	%rbx, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC26(%rip), %rdi
	movq	%rax, %rsi
	call	say
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$57, %eax
	movq	%rbx, %rdi
	movq	%rbx, %rsi
	movq	%rbx, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rbp
	testq	%rax, %rax
	je	.L59
.L18:
	xorl	%r13d, %r13d
	movq	24(%rsp), %rsi
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$61, %eax
	movq	%rbp, %rdi
	movq	%r13, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	movslq	52(%rsp), %rsi
	leaq	.LC13(%rip), %rdi
	movl	$257, %ebx
	leaq	.LC28(%rip), %r12
	call	say
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$578, %edx
	movl	$384, %r10d
	movq	$-100, %rdi
	movq	%rbx, %rax
	movq	%r12, %rsi
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	xorl	%esi, %esi
	movq	%rax, %rbx
	leaq	.LC29(%rip), %rdi
	cmpl	$2, %eax
	setg	%sil
	movslq	%ebx, %rbx
	call	say
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$18, %eax
	movl	$4, %r10d
	leaq	.LC30(%rip), %rsi
	movl	$8, %edx
	movq	%rbx, %rdi
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC31(%rip), %rdi
	movq	%rax, %rsi
	call	say
	movq	16(%rsp), %rsi
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$6, %r10d
	movl	$17, %eax
	movl	$4, %edx
	movq	%rbx, %rdi
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC32(%rip), %rdi
	movq	%rax, %rsi
	call	say
	movq	16(%rsp), %rdi
	xorl	%esi, %esi
	movb	$0, 258(%rsp)
	movb	$0, 256(%rsp)
	call	say
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$5, %eax
	movq	%rbx, %rdi
	movq	%r15, %rsi
	movq	%r13, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	testq	%rax, %rax
	jne	.L19
	cmpl	$12, 48+big(%rip)
	je	.L20
.L19:
	movl	$337, %edi
	call	must.part.0
.L20:
	cmpl	$33152, 24+big(%rip)
	jne	.L60
.L21:
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$262, %eax
	movq	$-100, %rdi
	movq	%r12, %rsi
	movq	%r15, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	testq	%rax, %rax
	jne	.L22
	cmpl	$12, 48+big(%rip)
	je	.L23
.L22:
	movl	$343, %edi
	call	must.part.0
.L23:
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$262, %eax
	leaq	.LC33(%rip), %rsi
	movq	$-100, %rdi
	movq	%r15, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	cmpq	$-2, %rax
	jne	.L61
.L24:
	xorl	%edx, %edx
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$96, %eax
	movq	%r15, %rdi
	movq	%rdx, %rsi
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	testq	%rax, %rax
	jne	.L25
	cmpq	$1600000000, big(%rip)
	jbe	.L25
.L26:
	movl	$16, %ebp
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movq	%rbp, %rax
	movq	%rbx, %rdi
	movl	$21505, %esi
	movq	%r15, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC34(%rip), %r13
	movq	%rax, %rsi
	movq	%r13, %rdi
	call	say
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movq	%rbp, %rax
	movl	$77, %edi
	movl	$21505, %esi
	movq	%r15, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	xorl	%ebp, %ebp
	movq	%rax, %rsi
	movq	%r13, %rdi
	call	say
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$73, %eax
	movl	$2, %esi
	movq	%rbx, %rdi
	movq	%rbp, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC35(%rip), %rdi
	movq	%rax, %rsi
	call	say
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$273, %eax
	movl	$24, %esi
	movq	%r15, %rdi
	movq	%rbp, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC36(%rip), %rdi
	movq	%rax, %rsi
	call	say
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$263, %eax
	movq	$-100, %rdi
	movq	%r12, %rsi
	movq	%rbp, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	movl	$99, %eax
	movq	%r15, %rdi
	movq	%rbp, %rsi
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC37(%rip), %rdi
	movq	%rax, %rsi
	call	say
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$98, %eax
	movq	%rbp, %rdi
	movq	%r15, %rsi
	movq	%rbp, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC38(%rip), %rdi
	movq	%rax, %rsi
	call	say
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$229, %eax
	movl	$1, %edi
	movq	%r15, %rsi
	movq	%rbp, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC39(%rip), %rdi
	movq	%rax, %rsi
	call	say
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$302, %eax
	leaq	big(%rip), %r10
	movl	$7, %esi
	movq	%rbp, %rdi
	movq	%rbp, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC40(%rip), %rdi
	movq	%rax, %rsi
	call	say
	pxor	%xmm0, %xmm0
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movdqa	.LC41(%rip), %xmm1
	movaps	%xmm0, 112(%rsp)
	leaq	on(%rip), %rax
	movq	8(%rsp), %rsi
	movaps	%xmm0, 144(%rsp)
	movq	%rbp, %rdx
	movdqa	.LC42(%rip), %xmm0
	movl	$8, %r10d
	movq	%rax, 208(%rsp)
	movl	$14, %edi
	movl	$13, %eax
	movq	$0, 232(%rsp)
	movq	$67108868, 216(%rsp)
	movq	%r14, 224(%rsp)
	movaps	%xmm1, 128(%rsp)
	movaps	%xmm0, 160(%rsp)
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	112(%rsp), %rbx
	xorl	%r10d, %r10d
	movl	$38, %eax
	movq	%rbp, %rdi
	movl	$0, hits(%rip)
	movq	%rbx, %rsi
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	testq	%rax, %rax
	jne	.L62
	.p2align 4,,10
	.p2align 3
.L28:
	movl	hits(%rip), %eax
	testl	%eax, %eax
	je	.L28
	movl	last(%rip), %eax
	cmpl	$14, %eax
	jne	.L63
.L29:
	leaq	144(%rsp), %r12
	xorl	%edx, %edx
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$38, %eax
	movq	%rdx, %rdi
	movq	%r12, %rsi
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	176(%rsp), %rbp
	movl	$36, %eax
	movq	%rbp, %rsi
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	192(%rsp), %rax
	subq	$4, %rax
	cmpq	$1, %rax
	ja	.L64
.L30:
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	xorl	%edi, %edi
	movl	$38, %eax
	movq	%r12, %rsi
	movq	%rbp, %rdx
	movq	$0, 160(%rsp)
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	movl	$36, %eax
	movq	%rbp, %rsi
	movq	%rdi, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	192(%rsp), %rax
	orq	200(%rsp), %rax
	je	.L31
	movl	$370, %edi
	call	must.part.0
.L31:
	xorl	%edx, %edx
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$38, %eax
	movq	%rdx, %rdi
	movq	%rbx, %rsi
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	movl	$34, %eax
	movq	%rdx, %rsi
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	cmpq	$-4, %rax
	jne	.L65
.L32:
	xorl	%edx, %edx
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$57, %eax
	movq	%rdx, %rdi
	movq	%rdx, %rsi
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rbp
	testq	%rax, %rax
	jne	.L33
	xorl	%eax, %eax
	movl	$8, %r10d
	movl	$14, %edi
	movq	%rbp, %rdx
	movq	%rax, 232(%rsp)
	movq	8(%rsp), %rsi
	movq	%rax, 208(%rsp)
	movl	$13, %eax
	movq	$67108864, 216(%rsp)
	movq	%r14, 224(%rsp)
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	xorl	%r10d, %r10d
	movl	$38, %eax
	movq	%rbp, %rdi
	movq	%rbx, %rsi
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
.L34:
	jmp	.L34
.L25:
	movl	$345, %edi
	call	must.part.0
	jmp	.L26
.L33:
	movq	24(%rsp), %rsi
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$61, %eax
	movq	%rbp, %rdi
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	cmpl	$14, 52(%rsp)
	jne	.L66
.L35:
	movq	264(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L67
	addq	$280, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movl	$3, %eax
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
.L65:
	.cfi_restore_state
	movl	$373, %edi
	call	must.part.0
	jmp	.L32
.L64:
	movl	$366, %edi
	call	must.part.0
	jmp	.L30
.L63:
	movl	$363, %edi
	call	must.part.0
	jmp	.L29
.L62:
	movl	$360, %edi
	call	must.part.0
	jmp	.L28
.L61:
	movl	$344, %edi
	call	must.part.0
	jmp	.L24
.L60:
	movl	$339, %edi
	call	must.part.0
	jmp	.L21
.L59:
	movq	32(%rsp), %rsi
	movl	$14, %eax
	movq	%rbp, %rdi
	movq	%rbp, %rdx
	movl	$16384, 56(%rsp)
	movl	$8, %r10d
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	xorl	%r10d, %r10d
	movl	$39, %eax
	movq	%rbp, %rsi
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rbx
	movl	$15, %esi
	movq	%r13, %rax
	movq	%rbx, %rdi
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	movl	$1, %esi
	leaq	.LC27(%rip), %rdi
	call	say
	movq	32(%rsp), %rsi
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$8, %r10d
	movl	$14, %eax
	movl	$1, %edi
	movq	%rbp, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	xorl	%esi, %esi
	leaq	.LC12(%rip), %rdi
	call	say
	jmp	.L18
.L58:
	movl	$39, %eax
	movq	%rbp, %rdi
	movq	%rbp, %rsi
	movq	%rbp, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rbx
	movl	$15, %esi
	movl	$62, %eax
	movq	%rbx, %rdi
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	xorl	%esi, %esi
	leaq	.LC12(%rip), %rdi
	call	say
	jmp	.L17
.L57:
	movslq	76(%rsp), %rdi
	movq	8(%rsp), %rsi
	movl	$2, %edx
	leaq	.LC5(%rip), %rax
	movq	%rax, 208(%rsp)
	leaq	.LC6(%rip), %rax
	movq	%rax, 224(%rsp)
	movl	$20, %eax
	movq	$5, 216(%rsp)
	movq	$5, 232(%rsp)
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC7(%rip), %rdi
	movq	%rax, %rsi
	call	say
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$231, %eax
	movl	$7, %edi
	movq	%rbp, %rsi
	movq	%rbp, %rdx
#APP
# 10 "raw_calls.c" 1
	syscall
# 0 "" 2
#NO_APP
	jmp	.L16
.L66:
	movl	$383, %edi
	call	must.part.0
	jmp	.L35
.L67:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE7:
	.size	main, .-main
	.local	big
	.comm	big,512,32
	.local	last
	.comm	last,4,4
	.local	hits
	.comm	hits,4,4
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC18:
	.long	9
	.long	9
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC41:
	.quad	0
	.quad	20000
	.align 16
.LC42:
	.quad	5
	.quad	0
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
