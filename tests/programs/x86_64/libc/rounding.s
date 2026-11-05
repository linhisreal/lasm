	.file	"rounding.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	" inexact"
.LC1:
	.string	""
.LC2:
	.string	" underflow"
.LC3:
	.string	" overflow"
.LC4:
	.string	" by zero"
.LC5:
	.string	" invalid"
.LC6:
	.string	"%s:%s%s%s%s%s\n"
	.text
	.p2align 4
	.type	flags, @function
flags:
.LFB0:
	.cfi_startproc
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	movl	$61, %edi
	call	fetestexcept@PLT
	leaq	.LC1(%rip), %rdx
	leaq	.LC0(%rip), %rsi
	testb	$32, %al
	leaq	.LC2(%rip), %r9
	leaq	.LC3(%rip), %r8
	cmove	%rdx, %rsi
	testb	$16, %al
	leaq	.LC4(%rip), %rcx
	cmove	%rdx, %r9
	leaq	.LC6(%rip), %rdi
	testb	$8, %al
	cmove	%rdx, %r8
	testb	$4, %al
	cmove	%rdx, %rcx
	testb	$1, %al
	leaq	.LC5(%rip), %rax
	cmovne	%rax, %rdx
	subq	$8, %rsp
	.cfi_def_cfa_offset 24
	xorl	%eax, %eax
	pushq	%rsi
	.cfi_def_cfa_offset 32
	movq	%rbx, %rsi
	call	printf@PLT
	popq	%rax
	.cfi_def_cfa_offset 24
	movl	$61, %edi
	popq	%rdx
	.cfi_def_cfa_offset 16
	popq	%rbx
	.cfi_def_cfa_offset 8
	jmp	feclearexcept@PLT
	.cfi_endproc
.LFE0:
	.size	flags, .-flags
	.section	.rodata.str1.1
.LC7:
	.string	"%s %d"
.LC8:
	.string	" %d\n"
.LC9:
	.string	"%s %016llx %08x\n"
.LC10:
	.string	"%.2f %.0f %.1e %.3g %.0a\n"
.LC11:
	.string	"0.5"
.LC12:
	.string	"0.1"
.LC13:
	.string	"1e999"
.LC14:
	.string	"1e-999"
.LC15:
	.string	"%d\n"
.LC16:
	.string	"%016llx %016llx %08x\n"
.LC17:
	.string	"raised"
.LC18:
	.string	"set"
.LC19:
	.string	"held"
.LC20:
	.string	"updated"
.LC21:
	.string	"done"
.LC25:
	.string	"%d"
.LC26:
	.string	" %d %d %d\n"
.LC27:
	.string	"a third"
.LC28:
	.string	"over 0"
.LC29:
	.string	"0 / 0"
.LC30:
	.string	"exact"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB4:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	leaq	names(%rip), %r15
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	leaq	64+out.0(%rip), %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	leaq	120+in.1(%rip), %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	leaq	.LC9(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$248, %rsp
	.cfi_def_cfa_offset 304
	movq	%fs:40, %rax
	movq	%rax, 232(%rsp)
	leaq	modes(%rip), %rax
	movq	%r15, (%rsp)
	movq	%rax, %r13
.L17:
	movl	0(%r13), %ebx
	leaq	in.1(%rip), %r15
	movl	%ebx, %edi
	call	fesetround@PLT
	leaq	.LC7(%rip), %rdi
	movl	%eax, %edx
	movq	(%rsp), %rax
	movq	(%rax), %rsi
	xorl	%eax, %eax
	call	printf@PLT
	call	fegetround@PLT
	xorl	%esi, %esi
	leaq	.LC8(%rip), %rdi
	cmpl	%eax, %ebx
	sete	%sil
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r13, 8(%rsp)
	movq	%r15, %r13
	.p2align 4,,10
	.p2align 3
.L15:
	movq	0(%r13), %rbx
	xorl	%esi, %esi
	addq	$8, %r13
	movq	%rbx, %rdi
	call	strtod@PLT
	xorl	%esi, %esi
	movq	%rbx, %rdi
	movq	%xmm0, %r15
	call	strtof@PLT
	movq	%r15, %rdx
	movq	%rbx, %rsi
	movq	%rbp, %rdi
	movd	%xmm0, %ecx
	xorl	%eax, %eax
	call	printf@PLT
	cmpq	%r12, %r13
	jne	.L15
	movq	8(%rsp), %r13
	leaq	out.0(%rip), %rbx
	.p2align 4,,10
	.p2align 3
.L16:
	movsd	(%rbx), %xmm0
	leaq	.LC10(%rip), %rdi
	movl	$5, %eax
	addq	$8, %rbx
	movapd	%xmm0, %xmm4
	movapd	%xmm0, %xmm3
	movapd	%xmm0, %xmm2
	movapd	%xmm0, %xmm1
	call	printf@PLT
	cmpq	%r14, %rbx
	jne	.L16
	movl	$61, %edi
	addq	$4, %r13
	call	feclearexcept@PLT
	xorl	%esi, %esi
	leaq	.LC11(%rip), %rdi
	call	strtod@PLT
	leaq	.LC11(%rip), %rdi
	call	flags
	xorl	%esi, %esi
	leaq	.LC12(%rip), %rdi
	call	strtod@PLT
	leaq	.LC12(%rip), %rdi
	call	flags
	xorl	%esi, %esi
	leaq	.LC13(%rip), %rdi
	call	strtod@PLT
	leaq	.LC13(%rip), %rdi
	call	flags
	xorl	%esi, %esi
	leaq	.LC14(%rip), %rdi
	call	strtod@PLT
	leaq	.LC14(%rip), %rdi
	call	flags
	leaq	16+modes(%rip), %rax
	addq	$8, (%rsp)
	cmpq	%rax, %r13
	jne	.L17
	xorl	%edi, %edi
	leaq	.LC15(%rip), %rbx
	leaq	80(%rsp), %rbp
	call	fesetround@PLT
	movl	$5, %edi
	call	fesetround@PLT
	xorl	%esi, %esi
	movq	%rbx, %rdi
	testl	%eax, %eax
	setne	%sil
	xorl	%eax, %eax
	call	printf@PLT
	movl	$2143289353, %ecx
	leaq	.LC16(%rip), %rdi
	xorl	%eax, %eax
	movabsq	$9221120237041090645, %rdx
	movabsq	$9221120237041090560, %rsi
	call	printf@PLT
	movl	$5, %edi
	call	feraiseexcept@PLT
	movl	$4, %esi
	movq	%rbp, %rdi
	call	fegetexceptflag@PLT
	leaq	.LC17(%rip), %rdi
	call	flags
	movl	$5, %esi
	movq	%rbp, %rdi
	leaq	96(%rsp), %rbp
	call	fesetexceptflag@PLT
	leaq	.LC18(%rip), %rdi
	call	flags
	movl	$40, %edi
	call	feraiseexcept@PLT
	movl	$2048, %edi
	call	fesetround@PLT
	movq	%rbp, %rdi
	call	feholdexcept@PLT
	leaq	.LC19(%rip), %rdi
	call	flags
	movl	$4, %edi
	call	feraiseexcept@PLT
	movl	$1024, %edi
	call	fesetround@PLT
	movq	%rbp, %rdi
	call	feupdateenv@PLT
	call	fegetround@PLT
	xorl	%esi, %esi
	movq	%rbx, %rdi
	cmpl	$2048, %eax
	sete	%sil
	xorl	%eax, %eax
	call	printf@PLT
	leaq	.LC20(%rip), %rdi
	call	flags
	movq	%rbp, %rdi
	call	fegetenv@PLT
	movq	$-1, %rdi
	call	fesetenv@PLT
	call	fegetround@PLT
	xorl	%esi, %esi
	movq	%rbx, %rdi
	testl	%eax, %eax
	sete	%sil
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbp, %rdi
	leaq	.LC25(%rip), %rbp
	call	fesetenv@PLT
	call	fegetround@PLT
	xorl	%esi, %esi
	movq	%rbx, %rdi
	cmpl	$2048, %eax
	sete	%sil
	xorl	%eax, %eax
	xorl	%ebx, %ebx
	call	printf@PLT
	leaq	.LC21(%rip), %rdi
	call	flags
	fld1
	fstpt	16(%rsp)
	flds	.LC23(%rip)
	fstpt	32(%rsp)
	fldz
	fstpt	48(%rsp)
.L18:
	leaq	modes(%rip), %rax
	movl	(%rax,%rbx,4), %edi
	call	fesetround@PLT
	fldt	16(%rsp)
	movslq	%ebx, %rax
	xorl	%esi, %esi
	salq	$4, %rax
	movq	%rbp, %rdi
	fldt	32(%rsp)
	fdivrp	%st, %st(1)
	fstpt	160(%rsp,%rax)
	fldt	16(%rsp)
	fldt	16(%rsp)
	fsubrp	%st, %st(1)
	fstpt	64(%rsp)
	fldt	64(%rsp)
	fxam
	fnstsw	%ax
	fstp	%st(0)
	testb	$2, %ah
	setne	%sil
	xorl	%eax, %eax
	addq	$1, %rbx
	call	printf@PLT
	cmpq	$4, %rbx
	jne	.L18
	xorl	%edi, %edi
	call	fesetround@PLT
	fldt	160(%rsp)
	fldt	176(%rsp)
	fxch	%st(1)
	fucomip	%st(1), %st
	fstp	%st(0)
	jp	.L23
	movl	$1, %ecx
	jne	.L23
.L19:
	fldt	208(%rsp)
	xorl	%edx, %edx
	movl	$0, %eax
	leaq	.LC26(%rip), %rdi
	fldt	176(%rsp)
	fldt	176(%rsp)
	fldt	192(%rsp)
	fxch	%st(3)
	fucomip	%st(2), %st
	fstp	%st(1)
	fxch	%st(1)
	setnp	%dl
	cmovne	%eax, %edx
	xorl	%esi, %esi
	fcomip	%st(1), %st
	fstp	%st(0)
	seta	%sil
	call	printf@PLT
	leaq	.LC27(%rip), %rdi
	call	flags
	fldt	16(%rsp)
	leaq	.LC28(%rip), %rdi
	fldt	48(%rsp)
	fdivrp	%st, %st(1)
	fstpt	64(%rsp)
	call	flags
	fldt	48(%rsp)
	leaq	.LC29(%rip), %rdi
	fldt	48(%rsp)
	fdivrp	%st, %st(1)
	fstpt	64(%rsp)
	call	flags
	fldt	16(%rsp)
	leaq	.LC30(%rip), %rdi
	fldt	32(%rsp)
	faddp	%st, %st(1)
	fstpt	64(%rsp)
	call	flags
	movq	232(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L29
	addq	$248, %rsp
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
.L23:
	.cfi_restore_state
	fldt	160(%rsp)
	xorl	%ecx, %ecx
	movl	$0, %eax
	fldt	192(%rsp)
	fucomip	%st(1), %st
	fstp	%st(0)
	setnp	%cl
	cmovne	%eax, %ecx
	jmp	.L19
.L29:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	out.0, @object
	.size	out.0, 64
out.0:
	.long	0
	.long	1069547520
	.long	0
	.long	-1077936128
	.long	0
	.long	1074003968
	.long	0
	.long	-1073479680
	.long	-400107883
	.long	1041313291
	.long	-400107883
	.long	-1106170357
	.long	343597384
	.long	1083129774
	.long	0
	.long	1076363264
	.section	.rodata.str1.1
.LC34:
	.string	"-0.1"
.LC35:
	.string	"1e400"
.LC36:
	.string	"-1e400"
.LC37:
	.string	"1e-400"
.LC38:
	.string	"-1e-400"
.LC39:
	.string	"1e-310"
.LC40:
	.string	"3.5e38"
.LC41:
	.string	"16777217"
.LC42:
	.string	"9007199254740993"
.LC43:
	.string	"nan(123)"
.LC44:
	.string	"-nan(0x7ffff)"
.LC45:
	.string	"nan(077)"
.LC46:
	.string	"nan(12z)"
	.section	.data.rel.ro.local,"aw"
	.align 32
	.type	in.1, @object
	.size	in.1, 120
in.1:
	.quad	.LC12
	.quad	.LC34
	.quad	.LC11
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
	.section	.rodata.str1.1
.LC47:
	.string	"nearest"
.LC48:
	.string	"down"
.LC49:
	.string	"up"
.LC50:
	.string	"zero"
	.section	.data.rel.ro.local
	.align 32
	.type	names, @object
	.size	names, 32
names:
	.quad	.LC47
	.quad	.LC48
	.quad	.LC49
	.quad	.LC50
	.section	.rodata
	.align 16
	.type	modes, @object
	.size	modes, 16
modes:
	.long	0
	.long	1024
	.long	2048
	.long	3072
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC23:
	.long	1077936128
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
