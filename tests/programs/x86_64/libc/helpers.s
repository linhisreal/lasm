	.file	"helpers.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%s "
.LC1:
	.string	"%02x"
.LC2:
	.string	""
	.text
	.p2align 4
	.type	words, @function
words:
.LFB0:
	.cfi_startproc
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	xorl	%eax, %eax
	movq	%rsi, %r12
	movq	%rdi, %rsi
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	leaq	.LC0(%rip), %rdi
	movslq	%edx, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	printf@PLT
	leal	-1(%rbp), %eax
	leaq	-2(%r12,%rbp), %rbp
	movslq	%eax, %rbx
	movl	%eax, %eax
	addq	%r12, %rbx
	subq	%rax, %rbp
	leaq	.LC1(%rip), %r12
	.p2align 4,,10
	.p2align 3
.L2:
	movzbl	(%rbx), %esi
	movq	%r12, %rdi
	xorl	%eax, %eax
	subq	$1, %rbx
	call	printf@PLT
	cmpq	%rbp, %rbx
	jne	.L2
	popq	%rbx
	.cfi_def_cfa_offset 24
	leaq	.LC2(%rip), %rdi
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	jmp	puts@PLT
	.cfi_endproc
.LFE0:
	.size	words, .-words
	.globl	__divtf3
	.section	.rodata.str1.1
.LC6:
	.string	"third"
	.globl	__addtf3
.LC7:
	.string	"third + n"
	.globl	__multf3
.LC8:
	.string	"third * n"
	.globl	__subtf3
.LC9:
	.string	"n - third"
.LC10:
	.string	"n / third"
	.globl	__trunctfdf2
.LC11:
	.string	"(double)third"
	.globl	__trunctfsf2
.LC12:
	.string	"(float)(third * n)"
	.globl	__fixtfsi
.LC13:
	.string	"(int)n"
	.globl	__fixunstfsi
.LC15:
	.string	"(unsigned)HIDE(-n)"
	.globl	__fixtfdi
.LC16:
	.string	"(i64)(n * n)"
	.globl	__fixunstfdi
.LC17:
	.string	"(u64)(n * n)"
	.globl	__extenddftf2
.LC19:
	.string	"(quad)HIDE(0.1)"
	.globl	__extendsftf2
.LC21:
	.string	"(quad)HIDE(-0.1f)"
	.globl	__floatsitf
.LC22:
	.string	"(quad)HIDE(-5)"
	.globl	__floatunsitf
.LC23:
	.string	"(quad)HIDE(4000000000U)"
	.globl	__floatditf
.LC24:
	.string	"(quad)HIDE(-5000000000LL)"
	.globl	__floatunditf
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC25:
	.string	"(quad)HIDE(18446744073709551615ULL)"
	.globl	__eqtf2
	.globl	__letf2
	.globl	__getf2
	.globl	__lttf2
	.globl	__gttf2
	.section	.rodata.str1.1
.LC26:
	.string	"%d%d%d%d%d%d\n"
	.globl	__netf2
.LC28:
	.string	"tiny"
	.text
	.p2align 4
	.type	quads, @function
quads:
.LFB4:
	.cfi_startproc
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
	subq	$120, %rsp
	.cfi_def_cfa_offset 176
	movdqa	.LC3(%rip), %xmm6
	movq	%fs:40, %rax
	movq	%rax, 104(%rsp)
	xorl	%eax, %eax
	leaq	80(%rsp), %rbp
	movaps	%xmm6, 80(%rsp)
	movdqa	.LC4(%rip), %xmm7
	movdqa	80(%rsp), %xmm5
	movaps	%xmm7, 80(%rsp)
	movdqa	80(%rsp), %xmm3
	movdqa	%xmm5, %xmm0
	movaps	%xmm5, 32(%rsp)
	movdqa	%xmm3, %xmm1
	movaps	%xmm3, 64(%rsp)
	call	__divtf3@PLT
	movdqa	.LC5(%rip), %xmm2
	movaps	%xmm2, 80(%rsp)
	movdqa	80(%rsp), %xmm5
	movq	%rbp, %rsi
	movl	$16, %edx
	movaps	%xmm0, 16(%rsp)
	leaq	.LC6(%rip), %rdi
	movaps	%xmm0, 80(%rsp)
	movaps	%xmm5, (%rsp)
	call	words
	movdqa	(%rsp), %xmm1
	movdqa	16(%rsp), %xmm0
	call	__addtf3@PLT
	movq	%rbp, %rsi
	movl	$16, %edx
	leaq	.LC7(%rip), %rdi
	movaps	%xmm0, 80(%rsp)
	call	words
	movdqa	(%rsp), %xmm1
	movdqa	16(%rsp), %xmm0
	call	__multf3@PLT
	movq	%rbp, %rsi
	movl	$16, %edx
	leaq	.LC8(%rip), %rdi
	movaps	%xmm0, 80(%rsp)
	movaps	%xmm0, 48(%rsp)
	call	words
	movdqa	16(%rsp), %xmm1
	movdqa	(%rsp), %xmm0
	call	__subtf3@PLT
	movq	%rbp, %rsi
	movl	$16, %edx
	leaq	.LC9(%rip), %rdi
	movaps	%xmm0, 80(%rsp)
	call	words
	movdqa	16(%rsp), %xmm1
	movdqa	(%rsp), %xmm0
	call	__divtf3@PLT
	movq	%rbp, %rsi
	movl	$16, %edx
	leaq	.LC10(%rip), %rdi
	movaps	%xmm0, 80(%rsp)
	call	words
	movdqa	16(%rsp), %xmm0
	call	__trunctfdf2@PLT
	movq	%rbp, %rsi
	movl	$8, %edx
	leaq	.LC11(%rip), %rdi
	movsd	%xmm0, 80(%rsp)
	call	words
	movdqa	48(%rsp), %xmm2
	movdqa	%xmm2, %xmm0
	call	__trunctfsf2@PLT
	movq	%rbp, %rsi
	movl	$4, %edx
	leaq	.LC12(%rip), %rdi
	movss	%xmm0, 80(%rsp)
	call	words
	movdqa	(%rsp), %xmm0
	call	__fixtfsi@PLT
	movl	$4, %edx
	movq	%rbp, %rsi
	leaq	.LC13(%rip), %rdi
	movl	%eax, 80(%rsp)
	call	words
	movdqa	(%rsp), %xmm6
	pxor	.LC14(%rip), %xmm6
	movaps	%xmm6, 80(%rsp)
	movdqa	80(%rsp), %xmm0
	call	__fixunstfsi@PLT
	movq	%rbp, %rsi
	movl	$4, %edx
	leaq	.LC15(%rip), %rdi
	movl	%eax, 80(%rsp)
	call	words
	movdqa	(%rsp), %xmm1
	movdqa	%xmm1, %xmm0
	call	__multf3@PLT
	movaps	%xmm0, 48(%rsp)
	call	__fixtfdi@PLT
	movq	%rbp, %rsi
	movl	$8, %edx
	leaq	.LC16(%rip), %rdi
	movq	%rax, 80(%rsp)
	call	words
	movdqa	48(%rsp), %xmm0
	call	__fixunstfdi@PLT
	movl	$8, %edx
	movq	%rbp, %rsi
	leaq	.LC17(%rip), %rdi
	movq	%rax, 80(%rsp)
	call	words
	movq	.LC18(%rip), %rax
	movq	%rax, 80(%rsp)
	movsd	80(%rsp), %xmm0
	call	__extenddftf2@PLT
	movl	$16, %edx
	movq	%rbp, %rsi
	leaq	.LC19(%rip), %rdi
	movaps	%xmm0, 80(%rsp)
	call	words
	movl	$0xbdcccccd, 80(%rsp)
	movss	80(%rsp), %xmm0
	call	__extendsftf2@PLT
	movl	$16, %edx
	movq	%rbp, %rsi
	leaq	.LC21(%rip), %rdi
	movaps	%xmm0, 80(%rsp)
	call	words
	movl	$-5, 80(%rsp)
	movl	80(%rsp), %edi
	call	__floatsitf@PLT
	movl	$16, %edx
	movq	%rbp, %rsi
	leaq	.LC22(%rip), %rdi
	movaps	%xmm0, 80(%rsp)
	call	words
	movl	$-294967296, 80(%rsp)
	movl	80(%rsp), %edi
	call	__floatunsitf@PLT
	movl	$16, %edx
	movq	%rbp, %rsi
	leaq	.LC23(%rip), %rdi
	movaps	%xmm0, 80(%rsp)
	call	words
	movabsq	$-5000000000, %rax
	movq	%rax, 80(%rsp)
	movq	80(%rsp), %rdi
	call	__floatditf@PLT
	movl	$16, %edx
	movq	%rbp, %rsi
	leaq	.LC24(%rip), %rdi
	movaps	%xmm0, 80(%rsp)
	call	words
	movq	$-1, 80(%rsp)
	movq	80(%rsp), %rdi
	xorl	%r14d, %r14d
	call	__floatunditf@PLT
	movq	%rbp, %rsi
	movl	$16, %edx
	leaq	.LC25(%rip), %rdi
	movaps	%xmm0, 80(%rsp)
	call	words
	movdqa	16(%rsp), %xmm1
	movdqa	32(%rsp), %xmm0
	call	__eqtf2@PLT
	movdqa	(%rsp), %xmm1
	movdqa	32(%rsp), %xmm0
	testq	%rax, %rax
	sete	%r14b
	xorl	%r13d, %r13d
	call	__letf2@PLT
	movdqa	64(%rsp), %xmm3
	movdqa	16(%rsp), %xmm1
	testq	%rax, %rax
	movdqa	%xmm3, %xmm0
	setle	%r13b
	xorl	%r15d, %r15d
	call	__getf2@PLT
	movdqa	16(%rsp), %xmm1
	movdqa	32(%rsp), %xmm0
	notq	%rax
	movq	%rax, %rbx
	call	__lttf2@PLT
	movdqa	32(%rsp), %xmm0
	movdqa	16(%rsp), %xmm1
	shrq	$63, %rbx
	shrq	$63, %rax
	movq	%rax, %r12
	call	__gttf2@PLT
	testq	%rax, %rax
	setg	%r15b
	subq	$16, %rsp
	.cfi_def_cfa_offset 192
	movdqa	16(%rsp), %xmm1
	movdqa	%xmm1, %xmm0
	call	__netf2@PLT
	movl	%r14d, %r9d
	movl	%r13d, %r8d
	movl	%ebx, %ecx
	testq	%rax, %rax
	movl	%r12d, %edx
	leaq	.LC26(%rip), %rdi
	movl	%r15d, %esi
	setne	%al
	movzbl	%al, %eax
	movl	%eax, (%rsp)
	xorl	%eax, %eax
	call	printf@PLT
	movdqa	.LC27(%rip), %xmm3
	movaps	%xmm3, 96(%rsp)
	movdqa	.LC27(%rip), %xmm6
	movdqa	96(%rsp), %xmm0
	movaps	%xmm6, 96(%rsp)
	movdqa	96(%rsp), %xmm1
	movl	$15, %ebx
	call	__multf3@PLT
	popq	%rax
	.cfi_def_cfa_offset 184
	popq	%rdx
	.cfi_def_cfa_offset 176
	.p2align 4,,10
	.p2align 3
.L13:
	movdqa	.LC27(%rip), %xmm4
	movaps	%xmm4, 80(%rsp)
	movdqa	80(%rsp), %xmm1
	call	__multf3@PLT
	subl	$1, %ebx
	jne	.L13
	movl	$16, %edx
	movq	%rbp, %rsi
	movaps	%xmm0, 80(%rsp)
	leaq	.LC28(%rip), %rdi
	call	words
	movq	104(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L19
	addq	$120, %rsp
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
.L19:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE4:
	.size	quads, .-quads
	.globl	__popcountdi2
	.section	.rodata.str1.1
.LC29:
	.string	"%d %d %d %d %d %llx\n"
.LC30:
	.string	"%llx %llx %llx "
.LC31:
	.string	"%llu %llu %lld %lld\n"
	.globl	__powidf2
.LC33:
	.string	"%.15g\n"
	.globl	__udivmodti4
.LC34:
	.string	"a / d"
.LC35:
	.string	"a % d"
	.globl	__divmodti4
.LC36:
	.string	"(__int128)a / -(__int128)d"
.LC37:
	.string	"(__int128)a % -(__int128)d"
	.globl	__floatuntidf
.LC38:
	.string	"(double)a"
	.globl	__floattisf
.LC39:
	.string	"(float)(__int128)a"
	.globl	__fixdfti
.LC41:
	.string	"(__int128)HIDE(-1.5e30)"
	.globl	__fixunssfti
	.section	.rodata.str1.8
	.align 8
.LC43:
	.string	"(unsigned __int128)HIDE(3e38f)"
	.section	.rodata.str1.1
.LC48:
	.string	"%.14g %.14g %.14g %.14g\n"
.LC49:
	.string	"%.6g %.6g %.6g %.6g\n"
.LC52:
	.string	"%.14g %.14g\n"
	.globl	__truncsfhf2
	.globl	__truncdfhf2
.LC56:
	.string	"h"
.LC57:
	.string	"g"
.LC58:
	.string	"k"
	.globl	__extendhfsf2
.LC59:
	.string	"(float)HIDE(h)"
	.globl	__extendhfdf2
.LC60:
	.string	"(double)HIDE(k)"
.LC65:
	.string	"%.20Lg %.20Lg %.20Lg\n"
.LC68:
	.string	"%.18Lg %.18Lg\n"
.LC69:
	.string	"%llu "
.LC70:
	.string	"%d "
.LC71:
	.string	"%llu %llu "
.LC72:
	.string	"%u %u %u\n"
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
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	leaq	values.0(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	leaq	.LC30(%rip), %rbx
	subq	$264, %rsp
	.cfi_def_cfa_offset 320
	movq	%fs:40, %rax
	movq	%rax, 248(%rsp)
	xorl	%eax, %eax
	leaq	128(%rsp), %r15
	.p2align 4,,10
	.p2align 3
.L22:
	movq	0(%rbp), %rax
	movq	%rax, 128(%rsp)
	movq	128(%rsp), %r12
	xorl	%r13d, %r13d
	movq	%r12, %rax
	movq	%r12, %rdi
	movq	%r12, %r14
	shrq	$32, %rax
	bswap	%r14
	xorl	%r12d, %eax
	movl	%eax, %edx
	shrl	$16, %edx
	xorl	%edx, %eax
	xorb	%ah, %al
	setnp	%r13b
	call	__popcountdi2@PLT
	bsfq	%r12, %rdx
	movl	%r13d, %r9d
	leaq	.LC29(%rip), %rdi
	movl	%eax, %r8d
	movq	$-1, %rax
	cmove	%rax, %rdx
	leal	1(%rdx), %ecx
	xorl	%edx, %edx
	rep bsfq	%r12, %rdx
	bsrq	%r12, %rsi
	subq	$8, %rsp
	.cfi_def_cfa_offset 328
	xorl	%eax, %eax
	pushq	%r14
	.cfi_def_cfa_offset 336
	xorl	$63, %esi
	xorl	%r13d, %r13d
	call	printf@PLT
	popq	%rsi
	.cfi_def_cfa_offset 328
	popq	%rdi
	.cfi_def_cfa_offset 320
.L21:
	movl	%r13d, 128(%rsp)
	movl	128(%rsp), %ecx
	movl	%r13d, 128(%rsp)
	movl	128(%rsp), %edx
	movl	%r13d, 128(%rsp)
	movq	%r12, %rax
	movq	%r12, %rdi
	movq	%r12, %rsi
	addl	$21, %r13d
	sarq	%cl, %rax
	movl	%edx, %ecx
	shrq	%cl, %rdi
	movl	128(%rsp), %ecx
	movq	%rdi, %rdx
	movq	%rbx, %rdi
	salq	%cl, %rsi
	movq	%rax, %rcx
	xorl	%eax, %eax
	call	printf@PLT
	cmpl	$84, %r13d
	jne	.L21
	movq	$-77, 128(%rsp)
	movq	128(%rsp), %rdi
	movq	$-77, 128(%rsp)
	movq	128(%rsp), %rcx
	movq	$1000007, 128(%rsp)
	movq	128(%rsp), %rsi
	movq	$1000007, 128(%rsp)
	movq	%r12, %rax
	addq	$8, %rbp
	cqto
	idivq	%rdi
	movq	%r12, %rax
	movq	%rdx, %r8
	cqto
	idivq	%rcx
	xorl	%edx, %edx
	movq	%rax, %rcx
	movq	%r12, %rax
	divq	%rsi
	movq	%r12, %rax
	movq	%rdx, %rdi
	xorl	%edx, %edx
	divq	128(%rsp)
	movq	%rdi, %rdx
	leaq	.LC31(%rip), %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	call	printf@PLT
	leaq	40+values.0(%rip), %rax
	cmpq	%rax, %rbp
	jne	.L22
	movl	$-7, 128(%rsp)
	movq	.LC32(%rip), %rax
	movl	128(%rsp), %edi
	movq	%rax, 128(%rsp)
	movsd	128(%rsp), %xmm0
	call	__powidf2@PLT
	leaq	.LC33(%rip), %rdi
	movl	$1, %eax
	call	printf@PLT
	movabsq	$-81985529216486896, %rax
	movq	%rax, 128(%rsp)
	movdqa	.LC73(%rip), %xmm0
	movq	128(%rsp), %rdx
	movabsq	$1089357896855742840, %rax
	leaq	240(%rsp), %rbx
	movq	%rbx, 96(%rsp)
	leaq	112(%rsp), %rbx
	leaq	160(%rsp), %r14
	movaps	%xmm0, 176(%rsp)
	movdqa	.LC74(%rip), %xmm0
	movq	%rax, 80(%rsp)
	movaps	%xmm0, 192(%rsp)
	movdqa	.LC75(%rip), %xmm0
	movq	%rdx, 88(%rsp)
	movaps	%xmm0, 208(%rsp)
	movdqa	.LC76(%rip), %xmm0
	movq	$7, 160(%rsp)
	movq	$0, 168(%rsp)
	movq	%rax, 16(%rsp)
	movq	%rdx, 32(%rsp)
	movq	%rbx, 56(%rsp)
	leaq	143(%rsp), %rbx
	movq	%rbx, (%rsp)
	leaq	.LC1(%rip), %rbx
	movaps	%xmm0, 224(%rsp)
	.p2align 4,,10
	.p2align 3
.L27:
	movdqa	(%r14), %xmm7
	movaps	%xmm7, 128(%rsp)
	movq	128(%rsp), %r12
	movq	136(%rsp), %r13
	movq	56(%rsp), %r8
	movq	16(%rsp), %rdi
	movq	32(%rsp), %rsi
	movq	%r13, %rcx
	movq	%r12, %rdx
	call	__udivmodti4@PLT
	movdqa	112(%rsp), %xmm6
	leaq	.LC34(%rip), %rsi
	leaq	.LC0(%rip), %rdi
	movq	%rax, 128(%rsp)
	xorl	%eax, %eax
	movq	%rdx, 136(%rsp)
	movaps	%xmm6, 64(%rsp)
	call	printf@PLT
	movq	(%rsp), %rbp
	.p2align 4,,10
	.p2align 3
.L23:
	movzbl	0(%rbp), %esi
	movq	%rbx, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbp, %rax
	subq	$1, %rbp
	cmpq	%rax, %r15
	jne	.L23
	leaq	.LC2(%rip), %rdi
	call	puts@PLT
	movdqa	64(%rsp), %xmm7
	leaq	.LC35(%rip), %rsi
	xorl	%eax, %eax
	leaq	.LC0(%rip), %rdi
	movaps	%xmm7, 128(%rsp)
	call	printf@PLT
	movq	(%rsp), %rbp
	.p2align 4,,10
	.p2align 3
.L24:
	movzbl	0(%rbp), %esi
	movq	%rbx, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbp, %rax
	subq	$1, %rbp
	cmpq	%r15, %rax
	jne	.L24
	leaq	.LC2(%rip), %rdi
	call	puts@PLT
	negq	%r12
	movq	56(%rsp), %r8
	movq	16(%rsp), %rdi
	adcq	$0, %r13
	movq	32(%rsp), %rsi
	movq	%r12, %rdx
	negq	%r13
	movq	%r13, %rcx
	call	__divmodti4@PLT
	movdqa	112(%rsp), %xmm2
	leaq	.LC36(%rip), %rsi
	leaq	.LC0(%rip), %rdi
	movq	%rax, 128(%rsp)
	xorl	%eax, %eax
	movq	%rdx, 136(%rsp)
	movaps	%xmm2, 64(%rsp)
	call	printf@PLT
	movq	(%rsp), %r12
	.p2align 4,,10
	.p2align 3
.L25:
	movzbl	(%r12), %esi
	movq	%rbx, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r12, %rax
	subq	$1, %r12
	cmpq	%rax, %r15
	jne	.L25
	leaq	.LC2(%rip), %rdi
	call	puts@PLT
	movdqa	64(%rsp), %xmm3
	leaq	.LC37(%rip), %rsi
	xorl	%eax, %eax
	leaq	.LC0(%rip), %rdi
	movaps	%xmm3, 128(%rsp)
	call	printf@PLT
	movq	(%rsp), %r12
	.p2align 4,,10
	.p2align 3
.L26:
	movzbl	(%r12), %esi
	movq	%rbx, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%r12, %rax
	subq	$1, %r12
	cmpq	%rax, %r15
	jne	.L26
	leaq	.LC2(%rip), %rdi
	addq	$16, %r14
	call	puts@PLT
	movq	96(%rsp), %rax
	cmpq	%rax, %r14
	jne	.L27
	movq	80(%rsp), %rax
	movq	88(%rsp), %rdx
	movq	%rax, %rdi
	movq	%rdx, %rsi
	movq	%rax, %rbp
	movq	%rdx, %rbx
	call	__floatuntidf@PLT
	movl	$8, %edx
	movq	%r15, %rsi
	leaq	.LC38(%rip), %rdi
	movsd	%xmm0, 128(%rsp)
	call	words
	movq	%rbp, %rdi
	movq	%rbx, %rsi
	call	__floattisf@PLT
	movl	$4, %edx
	movq	%r15, %rsi
	leaq	.LC39(%rip), %rdi
	movss	%xmm0, 128(%rsp)
	call	words
	movq	.LC40(%rip), %rax
	movq	%rax, 128(%rsp)
	movsd	128(%rsp), %xmm0
	call	__fixdfti@PLT
	movq	%r15, %rsi
	leaq	.LC41(%rip), %rdi
	movq	%rdx, 136(%rsp)
	movl	$16, %edx
	movq	%rax, 128(%rsp)
	call	words
	movl	$0x7f61b1e6, 128(%rsp)
	movss	128(%rsp), %xmm0
	call	__fixunssfti@PLT
	movq	%r15, %rsi
	leaq	.LC43(%rip), %rdi
	movq	%rdx, 136(%rsp)
	movl	$16, %edx
	movq	%rax, 128(%rsp)
	call	words
	movapd	.LC44(%rip), %xmm0
	movaps	%xmm0, 128(%rsp)
	movapd	.LC45(%rip), %xmm4
	movsd	128(%rsp), %xmm0
	movsd	136(%rsp), %xmm1
	movaps	%xmm4, 128(%rsp)
	movsd	128(%rsp), %xmm2
	movapd	%xmm0, %xmm6
	movapd	%xmm1, %xmm5
	movsd	136(%rsp), %xmm3
	mulsd	%xmm2, %xmm6
	mulsd	%xmm3, %xmm5
	subsd	%xmm5, %xmm6
	movapd	%xmm1, %xmm5
	mulsd	%xmm2, %xmm5
	movapd	%xmm6, %xmm7
	movsd	%xmm6, (%rsp)
	movapd	%xmm3, %xmm6
	mulsd	%xmm0, %xmm6
	addsd	%xmm5, %xmm6
	ucomisd	%xmm7, %xmm6
	movq	%xmm6, %rbx
	jp	.L55
.L28:
	movsd	(%rsp), %xmm2
	movq	%rbx, 136(%rsp)
	movsd	%xmm2, 128(%rsp)
	movsd	128(%rsp), %xmm0
	movsd	136(%rsp), %xmm1
	movaps	%xmm4, 128(%rsp)
	movsd	128(%rsp), %xmm2
	movsd	136(%rsp), %xmm3
	call	__divdc3@PLT
	movq	.LC46(%rip), %rax
	movq	%xmm0, %rbp
	movq	%xmm1, %r12
	movq	%rax, 128(%rsp)
	movss	128(%rsp), %xmm6
	movq	.LC47(%rip), %r13
	movss	132(%rsp), %xmm1
	movq	%r13, 128(%rsp)
	movss	128(%rsp), %xmm2
	movss	132(%rsp), %xmm3
	movaps	%xmm2, %xmm4
	movaps	%xmm3, %xmm5
	movaps	%xmm2, %xmm0
	mulss	%xmm1, %xmm5
	mulss	%xmm6, %xmm4
	mulss	%xmm1, %xmm0
	subss	%xmm5, %xmm4
	movaps	%xmm3, %xmm5
	mulss	%xmm6, %xmm5
	addss	%xmm0, %xmm5
	ucomiss	%xmm5, %xmm4
	jp	.L56
.L29:
	movss	%xmm4, 128(%rsp)
	movss	%xmm4, 32(%rsp)
	movss	%xmm5, 132(%rsp)
	movss	%xmm5, 16(%rsp)
	movss	128(%rsp), %xmm0
	movss	132(%rsp), %xmm1
	movq	%r13, 128(%rsp)
	movss	132(%rsp), %xmm3
	movss	128(%rsp), %xmm2
	call	__divsc3@PLT
	movq	%r12, %xmm3
	movq	%rbp, %xmm2
	movq	%rbx, %xmm1
	movq	%xmm0, %rax
	movsd	(%rsp), %xmm0
	leaq	.LC48(%rip), %rdi
	movl	%eax, %r13d
	shrq	$32, %rax
	movl	%eax, %r14d
	movl	$4, %eax
	call	printf@PLT
	movss	32(%rsp), %xmm4
	pxor	%xmm0, %xmm0
	movss	16(%rsp), %xmm5
	pxor	%xmm3, %xmm3
	leaq	.LC49(%rip), %rdi
	pxor	%xmm2, %xmm2
	movl	$4, %eax
	cvtss2sd	%xmm4, %xmm0
	movd	%r14d, %xmm4
	pxor	%xmm1, %xmm1
	cvtss2sd	%xmm4, %xmm3
	movd	%r13d, %xmm4
	cvtss2sd	%xmm5, %xmm1
	cvtss2sd	%xmm4, %xmm2
	call	printf@PLT
	movsd	.LC51(%rip), %xmm0
	unpcklpd	%xmm0, %xmm0
	movaps	%xmm0, 128(%rsp)
	movsd	128(%rsp), %xmm4
	movsd	136(%rsp), %xmm1
	movaps	%xmm0, 128(%rsp)
	movsd	136(%rsp), %xmm3
	movapd	%xmm4, %xmm0
	movsd	128(%rsp), %xmm2
	call	__divdc3@PLT
	leaq	.LC52(%rip), %rdi
	movl	$2, %eax
	call	printf@PLT
	call	quads
	movl	$0x3dcccccd, 128(%rsp)
	movss	128(%rsp), %xmm0
	call	__truncsfhf2@PLT
	movq	.LC54(%rip), %rax
	movd	%xmm0, %ebp
	movq	%rax, 128(%rsp)
	movsd	128(%rsp), %xmm0
	call	__truncdfhf2@PLT
	movq	.LC55(%rip), %rax
	movd	%xmm0, %r12d
	movq	%rax, 128(%rsp)
	movsd	128(%rsp), %xmm0
	call	__truncdfhf2@PLT
	movq	%r15, %rsi
	movl	$2, %edx
	leaq	.LC56(%rip), %rdi
	movd	%xmm0, %ebx
	movw	%bp, 128(%rsp)
	call	words
	movq	%r15, %rsi
	movl	$2, %edx
	leaq	.LC57(%rip), %rdi
	movw	%r12w, 128(%rsp)
	call	words
	movl	$2, %edx
	movq	%r15, %rsi
	leaq	.LC58(%rip), %rdi
	movw	%bx, 128(%rsp)
	call	words
	movw	%bp, 128(%rsp)
	pinsrw	$0, 128(%rsp), %xmm0
	call	__extendhfsf2@PLT
	movl	$4, %edx
	movq	%r15, %rsi
	movss	%xmm0, 128(%rsp)
	leaq	.LC59(%rip), %rdi
	call	words
	movw	%bx, 128(%rsp)
	pinsrw	$0, 128(%rsp), %xmm0
	call	__extendhfdf2@PLT
	movl	$8, %edx
	movq	%r15, %rsi
	movsd	%xmm0, 128(%rsp)
	leaq	.LC60(%rip), %rdi
	call	words
	flds	.LC61(%rip)
	fstpt	128(%rsp)
	fldt	128(%rsp)
	fldz
	fucomip	%st(1), %st
	ja	.L52
	fld	%st(0)
	fsqrt
.L32:
	fldl	.LC63(%rip)
	fstpt	128(%rsp)
	fldt	128(%rsp)
	fld	%st(1)
	fld	%st(1)
.L33:
	fprem
	fnstsw	%ax
	testb	$4, %ah
	jne	.L33
	fstp	%st(1)
	fucomi	%st(0), %st
	jp	.L57
	fstp	%st(1)
	fxch	%st(2)
.L34:
	fnstcw	110(%rsp)
	fstpt	(%rsp)
	leaq	.LC65(%rip), %rdi
	movzwl	110(%rsp), %eax
	fld	%st(0)
	fmuls	.LC64(%rip)
	andb	$-13, %ah
	orb	$4, %ah
	movw	%ax, 108(%rsp)
	xorl	%eax, %eax
	fldcw	108(%rsp)
	frndint
	fldcw	110(%rsp)
	fxch	%st(2)
	subq	$48, %rsp
	.cfi_def_cfa_offset 368
	fstpt	32(%rsp)
	fxch	%st(1)
	fstpt	16(%rsp)
	fstpt	(%rsp)
	call	printf@PLT
	flds	.LC66(%rip)
	fstpt	176(%rsp)
	flds	.LC61(%rip)
	fstpt	192(%rsp)
	fldt	176(%rsp)
	fldt	192(%rsp)
	flds	.LC66(%rip)
	fstpt	176(%rsp)
	flds	.LC61(%rip)
	fstpt	192(%rsp)
	fldt	176(%rsp)
	fldt	192(%rsp)
	addq	$48, %rsp
	.cfi_def_cfa_offset 320
	fld	%st(3)
	fmul	%st(2), %st
	fld	%st(3)
	fmul	%st(2), %st
	fsubrp	%st, %st(1)
	fld	%st(4)
	fmul	%st(2), %st
	fld	%st(4)
	fmul	%st(4), %st
	faddp	%st, %st(1)
	fucomi	%st(1), %st
	fldt	(%rsp)
	jp	.L58
	fstp	%st(4)
	fstp	%st(4)
	fstp	%st(4)
	fstp	%st(0)
.L35:
	fldz
	faddp	%st, %st(1)
	fstpt	128(%rsp)
	fld1
	fstpt	144(%rsp)
	pushq	152(%rsp)
	.cfi_def_cfa_offset 328
	pushq	152(%rsp)
	.cfi_def_cfa_offset 336
	pushq	152(%rsp)
	.cfi_def_cfa_offset 344
	pushq	152(%rsp)
	.cfi_def_cfa_offset 352
	subq	$32, %rsp
	.cfi_def_cfa_offset 384
	fstpt	16(%rsp)
	fstpt	(%rsp)
	call	__divxc3@PLT
	fxch	%st(1)
	addq	$32, %rsp
	.cfi_def_cfa_offset 352
	leaq	.LC68(%rip), %rdi
	xorl	%eax, %eax
	fstpt	16(%rsp)
	fstpt	(%rsp)
	call	printf@PLT
	movabsq	$8589934592, %rsi
	lock xaddq	%rsi, shared(%rip)
	leaq	.LC69(%rip), %rbp
	xorl	%eax, %eax
	movl	$6, %ebx
	movq	%rbp, %rdi
	addq	$32, %rsp
	.cfi_def_cfa_offset 320
	call	printf@PLT
	movq	%rbx, %rsi
	xchgq	shared(%rip), %rsi
	xorl	%eax, %eax
	movq	%rbp, %rdi
	call	printf@PLT
	movl	$9, %edx
	movq	%rbx, %rax
	lock cmpxchgq	%rdx, shared(%rip)
	leaq	.LC70(%rip), %rbp
	movq	%rbp, %rdi
	sete	%sil
	movq	%rax, %rbx
	xorl	%eax, %eax
	movzbl	%sil, %esi
	call	printf@PLT
	movl	$10, %edx
	movq	%rbx, %rax
	lock cmpxchgq	%rdx, shared(%rip)
	sete	%sil
	movq	%rax, %rbx
	movq	%rbp, %rdi
	xorl	%eax, %eax
	movzbl	%sil, %esi
	call	printf@PLT
	movq	shared(%rip), %rdx
	movq	%rbx, %rsi
	xorl	%eax, %eax
	leaq	.LC71(%rip), %rdi
	call	printf@PLT
	movl	small(%rip), %eax
.L36:
	movl	%eax, %edx
	movl	%eax, %esi
	orl	$24, %edx
	lock cmpxchgl	%edx, small(%rip)
	jne	.L36
	movl	small(%rip), %eax
.L37:
	movl	%eax, %ecx
	movl	%eax, %edx
	andl	$28, %ecx
	lock cmpxchgl	%ecx, small(%rip)
	jne	.L37
	movl	small(%rip), %ecx
	xorl	%eax, %eax
	leaq	.LC72(%rip), %rdi
	call	printf@PLT
	movq	248(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L59
	addq	$264, %rsp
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
.L55:
	.cfi_restore_state
	call	__muldc3@PLT
	movapd	.LC45(%rip), %xmm4
	movsd	%xmm0, (%rsp)
	movq	%xmm1, %rbx
	jmp	.L28
.L59:
	call	__stack_chk_fail@PLT
.L58:
	fstp	%st(0)
	fstp	%st(0)
	fstp	%st(0)
	subq	$64, %rsp
	.cfi_def_cfa_offset 384
	fstpt	48(%rsp)
	fstpt	32(%rsp)
	fstpt	16(%rsp)
	fstpt	(%rsp)
	call	__mulxc3@PLT
	addq	$64, %rsp
	.cfi_def_cfa_offset 320
	fldt	(%rsp)
	fxch	%st(1)
	fxch	%st(2)
	fxch	%st(1)
	jmp	.L35
.L57:
	fstpt	32(%rsp)
	fxch	%st(2)
	subq	$32, %rsp
	.cfi_def_cfa_offset 352
	fstpt	48(%rsp)
	fld	%st(0)
	fstpt	16(%rsp)
	fstpt	32(%rsp)
	fstpt	(%rsp)
	call	fmodl@PLT
	fstp	%st(0)
	fldt	64(%rsp)
	addq	$32, %rsp
	.cfi_def_cfa_offset 320
	fldt	(%rsp)
	fldt	16(%rsp)
	jmp	.L34
.L52:
	pushq	%rax
	.cfi_def_cfa_offset 328
	pushq	%rax
	.cfi_def_cfa_offset 336
	fld	%st(0)
	fstpt	(%rsp)
	fstpt	16(%rsp)
	call	sqrtl@PLT
	popq	%rdx
	.cfi_def_cfa_offset 328
	popq	%rcx
	.cfi_def_cfa_offset 320
	fldt	(%rsp)
	fxch	%st(1)
	jmp	.L32
.L56:
	movaps	%xmm6, %xmm0
	call	__mulsc3@PLT
	movdqa	%xmm0, %xmm3
	movdqa	%xmm0, %xmm4
	shufps	$85, %xmm3, %xmm3
	movdqa	%xmm3, %xmm5
	jmp	.L29
	.cfi_endproc
.LFE8:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	values.0, @object
	.size	values.0, 40
values.0:
	.quad	1
	.quad	128
	.quad	-1085102596613472256
	.quad	-9223372036854775807
	.quad	81985529216486895
	.data
	.align 4
	.type	small, @object
	.size	small, 4
small:
	.long	7
	.align 8
	.type	shared, @object
	.size	shared, 8
shared:
	.quad	5
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC3:
	.long	0
	.long	0
	.long	0
	.long	1073676288
	.align 16
.LC4:
	.long	0
	.long	0
	.long	0
	.long	1073774592
	.align 16
.LC5:
	.long	0
	.long	0
	.long	1161822208
	.long	-1072048397
	.align 16
.LC14:
	.long	0
	.long	0
	.long	0
	.long	-2147483648
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC18:
	.long	-1717986918
	.long	1069128089
	.section	.rodata.cst16
	.align 16
.LC27:
	.long	0
	.long	0
	.long	0
	.long	1008140288
	.section	.rodata.cst8
	.align 8
.LC32:
	.long	-1717986918
	.long	1072798105
	.align 8
.LC40:
	.long	-348624465
	.long	-969740606
	.section	.rodata.cst16
	.align 16
.LC44:
	.long	0
	.long	1073217536
	.long	0
	.long	1073741824
	.align 16
.LC45:
	.long	0
	.long	1070596096
	.long	0
	.long	-1073217536
	.section	.rodata.cst8
	.align 8
.LC46:
	.long	1069547520
	.long	1073741824
	.align 8
.LC47:
	.long	1048576000
	.long	-1069547520
	.align 8
.LC51:
	.long	-2013235812
	.long	2117592124
	.align 8
.LC54:
	.long	0
	.long	1089469952
	.align 8
.LC55:
	.long	1896932436
	.long	1053370995
	.set	.LC61,.LC44+12
	.align 8
.LC63:
	.long	1733216256
	.long	1135329645
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC64:
	.long	1120403456
	.set	.LC66,.LC46
	.section	.rodata.cst16
	.align 16
.LC73:
	.quad	-1
	.quad	0
	.align 16
.LC74:
	.quad	0
	.quad	1
	.align 16
.LC75:
	.quad	5
	.quad	4886718345
	.align 16
.LC76:
	.quad	0
	.quad	-1152921504606846976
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
