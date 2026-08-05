	.file	"scan.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%s: %d %d"
.LC1:
	.string	" nan"
.LC2:
	.string	" %.17g %a %.9g"
.LC3:
	.string	""
.LC4:
	.string	" %.15Lg\n"
.LC5:
	.string	"-12.75abc"
.LC6:
	.string	"%g\n"
.LC7:
	.string	"%d, %d %i"
.LC8:
	.string	"12, -34 0x1f"
.LC9:
	.string	"%d"
.LC10:
	.string	" %d %d %d\n"
.LC11:
	.string	"%[a-z]-%2d: %f%% %n%15s"
.LC12:
	.string	"part-07: 98.5% done"
.LC13:
	.string	" %s %d %g %d %s\n"
.LC14:
	.string	"%o %x %hd %hhd %ld"
.LC15:
	.string	"077 ff 70000 300 -5"
.LC16:
	.string	" %d %d %d %d %ld\n"
.LC17:
	.string	"%lld%lf%Lf%*d"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC18:
	.string	"-9223372036854775808 1e-3 2.5e10 7"
	.section	.rodata.str1.1
.LC19:
	.string	" %lld %g %Lg\n"
.LC20:
	.string	"%lf"
.LC21:
	.string	"1e+"
.LC22:
	.string	"%d %d"
.LC23:
	.string	"5 x"
.LC24:
	.string	"x"
.LC25:
	.string	"%d %d %d %d\n"
.LC26:
	.string	"%3c"
.LC27:
	.string	"a b"
.LC28:
	.string	" %s\n"
.LC29:
	.string	"%[^=]=%[][v]%s"
.LC30:
	.string	"key=[v]alue"
.LC31:
	.string	" %s %s %s\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB0:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	leaq	.LC0(%rip), %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	leaq	numbers(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	leaq	232(%rbp), %r15
	subq	$136, %rsp
	.cfi_def_cfa_offset 192
	movq	%fs:40, %rax
	movq	%rax, 120(%rsp)
	xorl	%eax, %eax
	leaq	64(%rsp), %r13
	jmp	.L7
	.p2align 4,,10
	.p2align 3
.L16:
	leaq	.LC3(%rip), %rdi
	call	puts@PLT
.L4:
	addq	$8, %rbp
	cmpq	%r15, %rbp
	je	.L14
.L7:
	movq	0(%rbp), %rbx
	call	__errno_location@PLT
	movq	%r13, %rsi
	movl	$0, (%rax)
	movq	%rbx, %rdi
	call	strtod@PLT
	movsd	%xmm0, 8(%rsp)
	call	__errno_location@PLT
	movl	64(%rsp), %edx
	movq	%rbx, %rsi
	movq	%r14, %rdi
	movl	(%rax), %r12d
	xorl	%eax, %eax
	subl	%ebx, %edx
	movl	%r12d, %ecx
	call	printf@PLT
	movsd	8(%rsp), %xmm1
	ucomisd	%xmm1, %xmm1
	jp	.L15
	xorl	%esi, %esi
	movq	%rbx, %rdi
	movsd	%xmm1, 8(%rsp)
	call	strtof@PLT
	movsd	8(%rsp), %xmm1
	pxor	%xmm2, %xmm2
	leaq	.LC2(%rip), %rdi
	cvtss2sd	%xmm0, %xmm2
	movl	$3, %eax
	movapd	%xmm1, %xmm0
	call	printf@PLT
	testl	%r12d, %r12d
	jne	.L16
	xorl	%esi, %esi
	movq	%rbx, %rdi
	addq	$8, %rbp
	call	strtold@PLT
	subq	$16, %rsp
	.cfi_def_cfa_offset 208
	leaq	.LC4(%rip), %rdi
	xorl	%eax, %eax
	fstpt	(%rsp)
	call	printf@PLT
	popq	%rdx
	.cfi_def_cfa_offset 200
	popq	%rcx
	.cfi_def_cfa_offset 192
	cmpq	%r15, %rbp
	jne	.L7
.L14:
	leaq	.LC5(%rip), %rdi
	leaq	20(%rsp), %r12
	call	atof@PLT
	leaq	24(%rsp), %r15
	leaq	.LC6(%rip), %rdi
	movl	$1, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	leaq	28(%rsp), %r8
	xorl	%eax, %eax
	movq	%r15, %rcx
	movq	%r12, %rdx
	movaps	%xmm0, 80(%rsp)
	leaq	80(%rsp), %rbp
	leaq	.LC7(%rip), %rsi
	leaq	.LC8(%rip), %rdi
	movaps	%xmm0, 96(%rsp)
	movl	$0, 20(%rsp)
	leaq	.LC9(%rip), %rbx
	movl	$0, 24(%rsp)
	movl	$0, 28(%rsp)
	call	sscanf@PLT
	movq	%rbx, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movl	28(%rsp), %ecx
	movl	24(%rsp), %edx
	xorl	%eax, %eax
	movl	20(%rsp), %esi
	leaq	.LC10(%rip), %rdi
	call	printf@PLT
	subq	$8, %rsp
	.cfi_def_cfa_offset 200
	movq	%r12, %rcx
	movq	%rbp, %rdx
	leaq	104(%rsp), %r14
	leaq	.LC11(%rip), %rsi
	xorl	%eax, %eax
	pushq	%r14
	.cfi_def_cfa_offset 208
	leaq	.LC12(%rip), %rdi
	leaq	48(%rsp), %r9
	leaq	52(%rsp), %r8
	call	sscanf@PLT
	movq	%rbx, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movl	48(%rsp), %ecx
	movl	36(%rsp), %edx
	movq	%r14, %r8
	movq	%rbp, %rsi
	leaq	.LC13(%rip), %rdi
	pxor	%xmm0, %xmm0
	movl	$1, %eax
	cvtss2sd	52(%rsp), %xmm0
	call	printf@PLT
	popq	%rax
	.cfi_def_cfa_offset 200
	movq	%r15, %rcx
	leaq	48(%rsp), %rax
	movq	%r12, %rdx
	leaq	.LC14(%rip), %rsi
	pushq	%rax
	.cfi_def_cfa_offset 208
	leaq	.LC15(%rip), %rdi
	xorl	%eax, %eax
	leaq	33(%rsp), %r9
	leaq	34(%rsp), %r8
	call	sscanf@PLT
	movq	%rbx, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	56(%rsp), %r9
	movl	40(%rsp), %edx
	xorl	%eax, %eax
	movswl	34(%rsp), %ecx
	movsbl	33(%rsp), %r8d
	leaq	.LC16(%rip), %rdi
	movl	36(%rsp), %esi
	call	printf@PLT
	leaq	72(%rsp), %rcx
	movq	%r13, %r8
	xorl	%eax, %eax
	leaq	64(%rsp), %rdx
	leaq	.LC17(%rip), %rsi
	movq	%rcx, 24(%rsp)
	leaq	.LC18(%rip), %rdi
	call	sscanf@PLT
	movq	%rbx, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	pushq	88(%rsp)
	.cfi_def_cfa_offset 216
	movl	$1, %eax
	leaq	.LC19(%rip), %rdi
	pushq	88(%rsp)
	.cfi_def_cfa_offset 224
	movsd	88(%rsp), %xmm0
	movq	80(%rsp), %rsi
	call	printf@PLT
	movq	40(%rsp), %rdx
	addq	$32, %rsp
	.cfi_def_cfa_offset 192
	xorl	%eax, %eax
	leaq	.LC20(%rip), %rsi
	leaq	.LC21(%rip), %rdi
	call	sscanf@PLT
	movq	%r15, %rcx
	movq	%r12, %rdx
	leaq	.LC22(%rip), %rsi
	movl	%eax, 8(%rsp)
	leaq	.LC23(%rip), %rdi
	xorl	%eax, %eax
	call	sscanf@PLT
	movq	%r12, %rdx
	movq	%rbx, %rsi
	leaq	.LC24(%rip), %rdi
	movl	%eax, %r15d
	xorl	%eax, %eax
	call	sscanf@PLT
	movq	%r12, %rdx
	movq	%rbx, %rsi
	leaq	.LC3(%rip), %rdi
	movl	%eax, %r13d
	xorl	%eax, %eax
	leaq	104(%rsp), %r12
	call	sscanf@PLT
	movl	8(%rsp), %r8d
	movl	%r15d, %ecx
	movl	%r13d, %edx
	movl	%eax, %esi
	leaq	.LC25(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbp, %rdx
	xorl	%eax, %eax
	movb	$0, 83(%rsp)
	leaq	.LC26(%rip), %rsi
	leaq	.LC27(%rip), %rdi
	call	sscanf@PLT
	movq	%rbx, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbp, %rsi
	leaq	.LC28(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r14, %rcx
	movq	%rbp, %rdx
	movq	%r12, %r8
	leaq	.LC29(%rip), %rsi
	leaq	.LC30(%rip), %rdi
	xorl	%eax, %eax
	call	sscanf@PLT
	movq	%rbx, %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%eax, %eax
	movq	%r12, %rcx
	movq	%r14, %rdx
	movq	%rbp, %rsi
	leaq	.LC31(%rip), %rdi
	call	printf@PLT
	movq	120(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L17
	addq	$136, %rsp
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
	.p2align 4,,10
	.p2align 3
.L15:
	.cfi_restore_state
	leaq	.LC1(%rip), %rdi
	call	puts@PLT
	jmp	.L4
.L17:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.section	.rodata.str1.1
.LC33:
	.string	"0"
.LC34:
	.string	"-0"
.LC35:
	.string	" 1.5x"
.LC36:
	.string	"0x1.8p3"
.LC37:
	.string	"0x.p1"
.LC38:
	.string	"infinity"
.LC39:
	.string	"-inF"
.LC40:
	.string	"nan"
.LC41:
	.string	"."
.LC42:
	.string	"-.5e2"
.LC43:
	.string	"1e400"
.LC44:
	.string	"1e-400"
.LC45:
	.string	"2.4703282292062327e-324"
.LC46:
	.string	"2.4703282292062328e-324"
.LC47:
	.string	"2.2250738585072011e-308"
.LC48:
	.string	"1.7976931348623157e308"
.LC49:
	.string	"9007199254740993"
	.section	.rodata.str1.8
	.align 8
.LC50:
	.string	"9007199254740993.00000000000000000000000000000001"
	.align 8
.LC51:
	.string	"3.1415926535897932384626433832795"
	.section	.rodata.str1.1
.LC52:
	.string	"16777217"
.LC53:
	.string	"16777217.0000000000001"
.LC54:
	.string	"3.4028235677973366e38"
.LC55:
	.string	"1.4e-45"
.LC56:
	.string	"0x1.fffffefp0"
	.section	.rodata.str1.8
	.align 8
.LC57:
	.string	"123456789012345678901234567890"
	.section	.rodata.str1.1
.LC58:
	.string	"0.1"
.LC59:
	.string	"1e23"
.LC60:
	.string	"8.5e-5"
	.section	.data.rel.ro.local,"aw"
	.align 32
	.type	numbers, @object
	.size	numbers, 232
numbers:
	.quad	.LC33
	.quad	.LC34
	.quad	.LC35
	.quad	.LC21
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
	.quad	.LC50
	.quad	.LC51
	.quad	.LC52
	.quad	.LC53
	.quad	.LC54
	.quad	.LC55
	.quad	.LC56
	.quad	.LC57
	.quad	.LC58
	.quad	.LC59
	.quad	.LC60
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
