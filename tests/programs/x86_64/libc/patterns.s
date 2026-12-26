	.file	"patterns.cpp"
	.text
	.p2align 4
	.type	_ZL5stopsPKcPK4stati, @function
_ZL5stopsPKcPK4stati:
.LFB2130:
	.cfi_startproc
	endbr64
	cmpl	$1, %edx
	sbbl	%eax, %eax
	andl	$42, %eax
	ret
	.cfi_endproc
.LFE2130:
	.size	_ZL5stopsPKcPK4stati, .-_ZL5stopsPKcPK4stati
	.p2align 4
	.type	_ZZ4mainENUlPKcPK4statiP3FTWE_4_FUNES0_S3_iS5_, @function
_ZZ4mainENUlPKcPK4statiP3FTWE_4_FUNES0_S3_iS5_:
.LFB2136:
	.cfi_startproc
	endbr64
	jmp	remove@PLT
	.cfi_endproc
.LFE2136:
	.size	_ZZ4mainENUlPKcPK4statiP3FTWE_4_FUNES0_S3_iS5_, .-_ZZ4mainENUlPKcPK4statiP3FTWE_4_FUNES0_S3_iS5_
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%s %d:"
.LC1:
	.string	" %s"
	.text
	.p2align 4
	.type	_ZL5globsPKci, @function
_ZL5globsPKci:
.LFB2113:
	.cfi_startproc
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pxor	%xmm0, %xmm0
	xorl	%edx, %edx
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$80, %rsp
	.cfi_def_cfa_offset 112
	movq	%fs:40, %rax
	movq	%rax, 72(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %r12
	movaps	%xmm0, (%rsp)
	movq	%r12, %rcx
	movaps	%xmm0, 16(%rsp)
	movq	$0, 64(%rsp)
	movaps	%xmm0, 32(%rsp)
	movaps	%xmm0, 48(%rsp)
	call	glob@PLT
	movq	%rbp, %rdx
	movl	$2, %edi
	leaq	.LC0(%rip), %rsi
	movl	%eax, %ebx
	movl	%eax, %ecx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	testl	%ebx, %ebx
	jne	.L7
	xorl	%ebx, %ebx
	cmpq	$0, (%rsp)
	leaq	.LC1(%rip), %rbp
	je	.L9
	.p2align 4,,10
	.p2align 3
.L8:
	movq	8(%rsp), %rax
	movq	%rbp, %rsi
	movl	$2, %edi
	movq	(%rax,%rbx,8), %rdx
	xorl	%eax, %eax
	addq	$1, %rbx
	call	__printf_chk@PLT
	cmpq	(%rsp), %rbx
	jb	.L8
.L9:
	movl	$10, %edi
	call	putchar@PLT
	movq	%r12, %rdi
	call	globfree@PLT
.L6:
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L16
	addq	$80, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L7:
	.cfi_restore_state
	movl	$10, %edi
	call	putchar@PLT
	jmp	.L6
.L16:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2113:
	.size	_ZL5globsPKci, .-_ZL5globsPKci
	.section	.rodata.str1.1
.LC2:
	.string	" [%s]"
	.text
	.p2align 4
	.type	_ZL5wordsPKci, @function
_ZL5wordsPKci:
.LFB2114:
	.cfi_startproc
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movl	%esi, %edx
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
	movq	%r12, %rsi
	call	wordexp@PLT
	movq	%rbp, %rdx
	movl	$2, %edi
	leaq	.LC0(%rip), %rsi
	movl	%eax, %ebx
	movl	%eax, %ecx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	testl	%ebx, %ebx
	jne	.L18
	xorl	%ebx, %ebx
	cmpq	$0, (%rsp)
	leaq	.LC2(%rip), %rbp
	je	.L20
	.p2align 4,,10
	.p2align 3
.L19:
	movq	8(%rsp), %rax
	movq	%rbp, %rsi
	movl	$2, %edi
	movq	(%rax,%rbx,8), %rdx
	xorl	%eax, %eax
	addq	$1, %rbx
	call	__printf_chk@PLT
	cmpq	(%rsp), %rbx
	jb	.L19
.L20:
	movl	$10, %edi
	call	putchar@PLT
	movq	%r12, %rdi
	call	wordfree@PLT
.L17:
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L27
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
.L18:
	.cfi_restore_state
	movl	$10, %edi
	call	putchar@PLT
	jmp	.L17
.L27:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2114:
	.size	_ZL5wordsPKci, .-_ZL5wordsPKci
	.section	.rodata.str1.1
.LC3:
	.string	"-"
.LC4:
	.string	"%s>%s"
.LC5:
	.string	" %s\n"
.LC6:
	.string	" %d %s left %d:"
.LC7:
	.string	" %02x"
	.text
	.p2align 4
	.type	_ZL7convertPKcS0_S0_mm, @function
_ZL7convertPKcS0_S0_mm:
.LFB2132:
	.cfi_startproc
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movq	%rdx, %r13
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	movq	%rsi, %rbx
	subq	$168, %rsp
	.cfi_def_cfa_offset 208
	movq	%rcx, 24(%rsp)
	movq	%r8, 16(%rsp)
	movq	%fs:40, %rax
	movq	%rax, 152(%rsp)
	xorl	%eax, %eax
	call	iconv_open@PLT
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$2, %edi
	movq	%rax, %r12
	leaq	.LC4(%rip), %rsi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	cmpq	$-1, %r12
	je	.L40
	leaq	48(%rsp), %rbx
	leaq	40(%rsp), %rcx
	movq	%r12, %rdi
	movq	%r13, 32(%rsp)
	leaq	24(%rsp), %rdx
	leaq	32(%rsp), %rsi
	movq	%rbx, 40(%rsp)
	leaq	16(%rsp), %r8
	call	iconv@PLT
	movq	%rax, %rbp
	cmpq	$-1, %rax
	je	.L31
	movl	24(%rsp), %r8d
	leaq	.LC3(%rip), %rcx
.L32:
	xorl	%eax, %eax
	movl	%ebp, %edx
	leaq	.LC6(%rip), %rsi
	movl	$2, %edi
	call	__printf_chk@PLT
	cmpq	40(%rsp), %rbx
	jnb	.L33
	leaq	.LC7(%rip), %rbp
	.p2align 4,,10
	.p2align 3
.L34:
	movzbl	(%rbx), %edx
	movq	%rbp, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	addq	$1, %rbx
	call	__printf_chk@PLT
	cmpq	40(%rsp), %rbx
	jb	.L34
.L33:
	movl	$10, %edi
	call	putchar@PLT
	movq	%r12, %rdi
	call	iconv_close@PLT
.L28:
	movq	152(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L41
	addq	$168, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
.L31:
	.cfi_restore_state
	call	__errno_location@PLT
	movl	24(%rsp), %r8d
	leaq	.LC3(%rip), %rcx
	movl	(%rax), %edi
	testl	%edi, %edi
	je	.L32
	movl	%r8d, 12(%rsp)
	call	strerror@PLT
	movl	12(%rsp), %r8d
	movq	%rax, %rcx
	jmp	.L32
.L41:
	call	__stack_chk_fail@PLT
.L40:
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	leaq	.LC5(%rip), %rsi
	movl	$2, %edi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	jmp	.L28
	.cfi_endproc
.LFE2132:
	.size	_ZL7convertPKcS0_S0_mm, .-_ZL7convertPKcS0_S0_mm
	.align 2
	.p2align 4
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0, @function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0:
.LFB2797:
	.cfi_startproc
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	subq	%rsi, %rdx
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rdx, %rbx
	subq	$16, %rsp
	.cfi_def_cfa_offset 48
	movq	%fs:40, %rax
	movq	%rax, 8(%rsp)
	xorl	%eax, %eax
	movq	%rdx, (%rsp)
	cmpq	$15, %rdx
	ja	.L52
	movq	(%rdi), %rdi
	cmpq	$1, %rdx
	jne	.L45
	movzbl	(%rsi), %eax
	movb	%al, (%rdi)
	movq	(%rsp), %rbx
	movq	0(%rbp), %rdi
.L46:
	movq	%rbx, 8(%rbp)
	movb	$0, (%rdi,%rbx)
	movq	8(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L53
	addq	$16, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L45:
	.cfi_restore_state
	testq	%rdx, %rdx
	je	.L46
	jmp	.L44
	.p2align 4,,10
	.p2align 3
.L52:
	movq	%rsp, %rsi
	xorl	%edx, %edx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@PLT
	movq	%rax, 0(%rbp)
	movq	%rax, %rdi
	movq	(%rsp), %rax
	movq	%rax, 16(%rbp)
.L44:
	movq	%rbx, %rdx
	movq	%r12, %rsi
	call	memcpy@PLT
	movq	(%rsp), %rbx
	movq	0(%rbp), %rdi
	jmp	.L46
.L53:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2797:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0
	.section	.text._ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev,"axG",@progbits,_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	.type	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev, @function
_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev:
.LFB2790:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	8(%rdi), %rbp
	movq	(%rdi), %rbx
	cmpq	%rbx, %rbp
	je	.L55
	.p2align 4,,10
	.p2align 3
.L57:
	movq	(%rbx), %rdi
	leaq	16(%rbx), %rax
	cmpq	%rax, %rdi
	je	.L56
	movq	16(%rbx), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L56:
	addq	$32, %rbx
	cmpq	%rbx, %rbp
	jne	.L57
	movq	(%r12), %rbx
.L55:
	testq	%rbx, %rbx
	je	.L54
	movq	16(%r12), %rsi
	movq	%rbx, %rdi
	subq	%rbx, %rsi
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	jmp	_ZdlPvm@PLT
	.p2align 4,,10
	.p2align 3
.L54:
	.cfi_restore_state
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE2790:
	.size	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev, .-_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	.weak	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED1Ev
	.set	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED1Ev,_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	.text
	.p2align 4
	.type	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_.isra.0, @function
_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_.isra.0:
.LFB2801:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	leaq	16(%rdi), %r14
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
	movq	%rdi, %rbx
	subq	$72, %rsp
	.cfi_def_cfa_offset 128
	movq	(%rdi), %rbp
	movq	8(%rdi), %r12
	movq	%fs:40, %rax
	movq	%rax, 56(%rsp)
	xorl	%eax, %eax
	leaq	32(%rsp), %rax
	movq	%rax, 8(%rsp)
	movq	%rax, 16(%rsp)
	cmpq	%r14, %rbp
	je	.L122
	movq	16(%rdi), %rax
	movq	%rbp, 16(%rsp)
	movq	%rax, 32(%rsp)
.L69:
	movq	%r14, (%rbx)
	subq	$16, %rbx
	movq	$0, 24(%rbx)
	movb	$0, 32(%rbx)
	movq	%r12, 24(%rsp)
	jmp	.L70
	.p2align 4,,10
	.p2align 3
.L71:
	cmpq	%rbx, %rsi
	je	.L72
	movq	(%rbx), %rax
	movq	32(%rbx), %rdx
	movq	%rsi, 16(%rbx)
	movq	%r15, 24(%rbx)
	movq	%rax, 32(%rbx)
	testq	%r14, %r14
	je	.L78
	movq	%r14, -16(%rbx)
	movq	%rdx, (%rbx)
.L75:
	movq	$0, -8(%rbx)
	subq	$32, %rbx
	movb	$0, (%r14)
	movq	16(%rbx), %r14
	movq	16(%rsp), %rbp
	movq	24(%rsp), %r12
.L70:
	movq	-8(%rbx), %r15
	movq	%r12, %rdx
	movq	-16(%rbx), %rsi
	leaq	16(%rbx), %r13
	cmpq	%r12, %r15
	cmovbe	%r15, %rdx
	testq	%rdx, %rdx
	je	.L79
	movq	%rbp, %rdi
	movq	%rsi, (%rsp)
	call	memcmp@PLT
	movq	(%rsp), %rsi
	testl	%eax, %eax
	jne	.L80
.L79:
	movq	%r12, %rax
	movl	$2147483648, %ecx
	subq	%r15, %rax
	cmpq	%rcx, %rax
	jge	.L81
	movabsq	$-2147483649, %rcx
	cmpq	%rcx, %rax
	jle	.L82
.L80:
	testl	%eax, %eax
	jns	.L81
.L82:
	leaq	32(%rbx), %rax
	cmpq	%rax, %r14
	jne	.L71
	cmpq	%rbx, %rsi
	je	.L72
	movq	(%rbx), %rax
	movq	%rsi, 16(%rbx)
	movq	%r15, 24(%rbx)
	movq	%rax, 32(%rbx)
.L78:
	movq	%rbx, -16(%rbx)
	movq	%rbx, %r14
	jmp	.L75
	.p2align 4,,10
	.p2align 3
.L72:
	leaq	-16(%rbx), %rax
	cmpq	%rax, %r13
	je	.L93
	testq	%r15, %r15
	je	.L76
	cmpq	$1, %r15
	je	.L123
	movq	%r15, %rdx
	movq	%r14, %rdi
	call	memcpy@PLT
	movq	-8(%rbx), %r15
	movq	16(%rbx), %r14
.L76:
	movq	%r15, 24(%rbx)
	movb	$0, (%r14,%r15)
	movq	-16(%rbx), %r14
	jmp	.L75
	.p2align 4,,10
	.p2align 3
.L81:
	leaq	16(%r13), %rax
	cmpq	%rax, %r14
	movq	8(%rsp), %rax
	je	.L124
	cmpq	%rax, %rbp
	je	.L84
	movq	%r12, %xmm0
	movq	16(%r13), %rax
	movq	%rbp, 0(%r13)
	movhps	32(%rsp), %xmm0
	movups	%xmm0, 8(%r13)
	testq	%r14, %r14
	je	.L90
	movq	%r14, 16(%rsp)
	movq	%rax, 32(%rsp)
.L89:
	movq	$0, 24(%rsp)
	movq	8(%rsp), %rax
	movb	$0, (%r14)
	movq	16(%rsp), %rdi
	cmpq	%rax, %rdi
	je	.L61
	movq	32(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L61:
	movq	56(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L125
	addq	$72, %rsp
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
.L123:
	.cfi_restore_state
	movzbl	(%rsi), %eax
	movb	%al, (%r14)
	movq	-8(%rbx), %r15
	movq	16(%rbx), %r14
	movq	%r15, 24(%rbx)
	movb	$0, (%r14,%r15)
	movq	-16(%rbx), %r14
	jmp	.L75
	.p2align 4,,10
	.p2align 3
.L124:
	cmpq	%rax, %rbp
	je	.L84
	movq	%r12, %xmm0
	movq	%rbp, 0(%r13)
	movhps	32(%rsp), %xmm0
	movups	%xmm0, 8(%r13)
.L90:
	movq	8(%rsp), %rax
	movq	%rax, 16(%rsp)
	leaq	32(%rsp), %rax
	movq	%rax, 8(%rsp)
	movq	%rax, %r14
	jmp	.L89
	.p2align 4,,10
	.p2align 3
.L122:
	leaq	1(%r12), %rdx
	movq	%rax, %rdi
	movq	%r14, %rax
	cmpl	$8, %edx
	jnb	.L126
.L63:
	xorl	%esi, %esi
	testb	$4, %dl
	je	.L66
	movl	(%rax), %esi
	movl	%esi, (%rdi)
	movl	$4, %esi
.L66:
	testb	$2, %dl
	je	.L67
	movzwl	(%rax,%rsi), %r8d
	movw	%r8w, (%rdi,%rsi)
	addq	$2, %rsi
.L67:
	andl	$1, %edx
	je	.L68
	movzbl	(%rax,%rsi), %eax
	movb	%al, (%rdi,%rsi)
.L68:
	movq	8(%rsp), %rbp
	jmp	.L69
	.p2align 4,,10
	.p2align 3
.L84:
	testq	%r12, %r12
	je	.L87
	cmpq	$1, %r12
	je	.L127
	movq	%r12, %rdx
	movq	%r14, %rdi
	movq	%rbp, %rsi
	call	memcpy@PLT
	movq	24(%rsp), %r12
	movq	0(%r13), %r14
.L87:
	movq	%r12, 8(%r13)
	movb	$0, (%r14,%r12)
	movq	16(%rsp), %r14
	jmp	.L89
	.p2align 4,,10
	.p2align 3
.L93:
	movq	%rsi, %r14
	jmp	.L75
.L126:
	movl	%edx, %r8d
	xorl	%eax, %eax
	andl	$-8, %r8d
.L64:
	movl	%eax, %esi
	movq	8(%rsp), %rcx
	addl	$8, %eax
	movq	(%r14,%rsi), %rdi
	movq	%rdi, (%rcx,%rsi)
	cmpl	%r8d, %eax
	jb	.L64
	movq	%rcx, %rdi
	addq	%rax, %rdi
	addq	%r14, %rax
	jmp	.L63
.L127:
	movzbl	0(%rbp), %eax
	movb	%al, (%r14)
	movq	24(%rsp), %r12
	movq	0(%r13), %r14
	jmp	.L87
.L125:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2801:
	.size	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_.isra.0, .-_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_.isra.0
	.p2align 4
	.type	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_.isra.0, @function
_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_.isra.0:
.LFB2804:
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
	subq	$72, %rsp
	.cfi_def_cfa_offset 128
	movq	%fs:40, %rax
	movq	%rax, 56(%rsp)
	xorl	%eax, %eax
	cmpq	%rsi, %rdi
	je	.L128
	leaq	32(%rdi), %rax
	movq	%rdi, %r14
	cmpq	%rax, %rsi
	je	.L128
	movq	%rax, %r13
	leaq	16(%rdi), %rax
	movq	%rsi, (%rsp)
	leaq	32(%rsp), %rbx
	movq	%rax, 8(%rsp)
	.p2align 4,,10
	.p2align 3
.L163:
	movq	8(%r13), %r15
	movq	8(%r14), %rbp
	movq	0(%r13), %r12
	movq	(%r14), %rsi
	cmpq	%rbp, %r15
	movq	%rbp, %rdx
	cmovbe	%r15, %rdx
	testq	%rdx, %rdx
	je	.L131
	movq	%r12, %rdi
	call	memcmp@PLT
	testl	%eax, %eax
	jne	.L132
.L131:
	movq	%r15, %rax
	movl	$2147483648, %edx
	subq	%rbp, %rax
	cmpq	%rdx, %rax
	jge	.L133
	movabsq	$-2147483649, %rdx
	cmpq	%rdx, %rax
	jle	.L134
.L132:
	testl	%eax, %eax
	jns	.L133
.L134:
	leaq	16(%r13), %rax
	movq	%rbx, 16(%rsp)
	movq	%rbx, %rdx
	cmpq	%rax, %r12
	je	.L135
	movq	16(%r13), %rcx
	movq	%r12, 16(%rsp)
	movq	%rcx, 32(%rsp)
.L136:
	movq	%r13, %rcx
	movq	%r15, 24(%rsp)
	leaq	32(%r13), %r15
	subq	%r14, %rcx
	movq	%rax, 0(%r13)
	movq	$0, 8(%r13)
	movb	$0, 16(%r13)
	testq	%rcx, %rcx
	jle	.L137
	leaq	-16(%r13), %rax
	movq	%rax, %r8
	subq	%rcx, %r8
	jmp	.L152
	.p2align 4,,10
	.p2align 3
.L138:
	cmpq	%rcx, %rax
	je	.L139
	movq	%rcx, 16(%rax)
	movq	-8(%rax), %rcx
	movq	32(%rax), %rdi
	movq	%rcx, 24(%rax)
	movq	(%rax), %rcx
	movq	%rcx, 32(%rax)
	testq	%rsi, %rsi
	je	.L151
	movq	%rsi, -16(%rax)
	movq	%rsi, %rcx
	movq	%rdi, (%rax)
.L142:
	movq	$0, -8(%rax)
	subq	$32, %rax
	movb	$0, (%rcx)
	cmpq	%r8, %rax
	je	.L193
.L152:
	movq	16(%rax), %rsi
	leaq	32(%rax), %rdi
	movq	-16(%rax), %rcx
	cmpq	%rdi, %rsi
	jne	.L138
	cmpq	%rcx, %rax
	je	.L139
	movq	%rcx, 16(%rax)
	movq	-8(%rax), %rcx
	movq	%rcx, 24(%rax)
	movq	(%rax), %rcx
	movq	%rcx, 32(%rax)
.L151:
	movq	%rax, -16(%rax)
	movq	%rax, %rcx
	jmp	.L142
	.p2align 4,,10
	.p2align 3
.L139:
	movq	-8(%rax), %rcx
	testq	%rcx, %rcx
	je	.L143
	cmpq	$1, %rcx
	je	.L194
	cmpl	$8, %ecx
	jnb	.L145
	testb	$4, %cl
	jne	.L195
	testl	%ecx, %ecx
	jne	.L196
	.p2align 4,,10
	.p2align 3
.L143:
	movq	%rcx, 24(%rax)
	movb	$0, (%rsi,%rcx)
	movq	-16(%rax), %rcx
	jmp	.L142
	.p2align 4,,10
	.p2align 3
.L133:
	movq	%r13, %rdi
	leaq	32(%r13), %r15
	call	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_.isra.0
.L162:
	movq	%r15, %r13
	cmpq	%r15, (%rsp)
	jne	.L163
.L128:
	movq	56(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L197
	addq	$72, %rsp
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
.L193:
	.cfi_restore_state
	movq	(%r14), %rax
	movq	8(%rsp), %rdi
	movq	%rax, %r8
	cmpq	%rdi, %rax
	je	.L164
.L153:
	movq	16(%rsp), %rcx
	movq	24(%rsp), %xmm0
	cmpq	%rbx, %rcx
	je	.L154
	movhps	32(%rsp), %xmm0
	movq	16(%r14), %rsi
	movq	%rcx, (%r14)
	movups	%xmm0, 8(%r14)
	testq	%rax, %rax
	je	.L160
	movq	%rax, 16(%rsp)
	movq	%rsi, 32(%rsp)
.L159:
	movq	$0, 24(%rsp)
	movb	$0, (%r8)
	movq	16(%rsp), %rdi
	cmpq	%rdx, %rdi
	je	.L162
	movq	32(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
	jmp	.L162
.L164:
	movq	16(%rsp), %rcx
	movq	24(%rsp), %xmm0
	cmpq	%rbx, %rcx
	je	.L154
	movq	%rcx, (%r14)
	movhps	32(%rsp), %xmm0
	movups	%xmm0, 8(%r14)
.L160:
	leaq	32(%rsp), %rdx
	movq	%rbx, 16(%rsp)
	movq	%rdx, %r8
	jmp	.L159
.L194:
	movzbl	(%rax), %ecx
	movb	%cl, (%rsi)
	movq	16(%rax), %rsi
	movq	-8(%rax), %rcx
	jmp	.L143
.L145:
	movq	(%rax), %rdi
	movq	%rax, %r11
	movq	%rdi, (%rsi)
	movl	%ecx, %edi
	movq	-8(%rax,%rdi), %r9
	movq	%r9, -8(%rsi,%rdi)
	leaq	8(%rsi), %r9
	andq	$-8, %r9
	subq	%r9, %rsi
	subq	%rsi, %r11
	addl	%ecx, %esi
	andl	$-8, %esi
	cmpl	$8, %esi
	jb	.L192
	andl	$-8, %esi
	xorl	%ecx, %ecx
.L149:
	movl	%ecx, %edi
	addl	$8, %ecx
	movq	(%r11,%rdi), %r10
	movq	%r10, (%r9,%rdi)
	cmpl	%esi, %ecx
	jb	.L149
.L192:
	movq	16(%rax), %rsi
	movq	-8(%rax), %rcx
	jmp	.L143
.L196:
	movzbl	(%rax), %edi
	movb	%dil, (%rsi)
	testb	$2, %cl
	je	.L192
	movl	%ecx, %ecx
	movzwl	-2(%rax,%rcx), %edi
	movw	%di, -2(%rsi,%rcx)
	movq	16(%rax), %rsi
	movq	-8(%rax), %rcx
	jmp	.L143
.L154:
	movq	%xmm0, %rdi
	testq	%rdi, %rdi
	je	.L157
	movq	%xmm0, %rax
	subq	$1, %rax
	je	.L198
	movd	%xmm0, %ecx
	movq	%r8, %rdi
	movq	%rbx, %rsi
	rep movsb
	movq	(%r14), %rax
	movq	24(%rsp), %xmm0
.L157:
	movq	%xmm0, %rdi
	movq	%xmm0, 8(%r14)
	movb	$0, (%rax,%rdi)
	movq	16(%rsp), %r8
	jmp	.L159
.L135:
	leal	1(%r15), %ecx
	movq	%rbx, %rdi
	movq	%rax, %rsi
	rep movsb
	jmp	.L136
.L137:
	movq	(%r14), %rax
	leaq	16(%r14), %r8
	cmpq	%r8, %rax
	je	.L164
	movq	%rax, %r8
	jmp	.L153
.L198:
	movzbl	32(%rsp), %eax
	movb	%al, (%r8)
	movq	(%r14), %rax
	movq	24(%rsp), %xmm0
	jmp	.L157
.L195:
	movl	(%rax), %edi
	movl	%ecx, %ecx
	movl	%edi, (%rsi)
	movl	-4(%rax,%rcx), %edi
	movl	%edi, -4(%rsi,%rcx)
	movq	16(%rax), %rsi
	movq	-8(%rax), %rcx
	jmp	.L143
.L197:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2804:
	.size	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_.isra.0, .-_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_.isra.0
	.p2align 4
	.type	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_.isra.0, @function
_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_.isra.0:
.LFB2806:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movq	%rdi, %r8
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movq	%rcx, %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	movq	%rdx, %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	leaq	-1(%r13), %rcx
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$120, %rsp
	.cfi_def_cfa_offset 176
	movq	%rsi, 32(%rsp)
	movq	%fs:40, %rdx
	movq	%rdx, 104(%rsp)
	xorl	%edx, %edx
	movq	%rcx, %rdx
	shrq	$63, %rdx
	addq	%rcx, %rdx
	sarq	%rdx
	cmpq	%rdx, %rsi
	jge	.L200
	movq	%r13, 48(%rsp)
	movq	%rsi, %r12
	movq	%rdi, %r13
	movq	%r14, 56(%rsp)
	movq	%rdx, 40(%rsp)
	jmp	.L212
	.p2align 4,,10
	.p2align 3
.L204:
	cmpq	%r15, %rax
	je	.L205
	movq	%r15, (%r12)
	movq	16(%r12), %r10
	movq	%rcx, 8(%r12)
	movq	16(%rbx), %rdx
	movq	%rdx, 16(%r12)
	testq	%rdi, %rdi
	je	.L268
	movq	%rdi, (%rbx)
	movq	%r10, 16(%rbx)
.L208:
	movq	40(%rsp), %rax
	movq	$0, 8(%rbx)
	movb	$0, (%rdi)
	cmpq	%rax, %r14
	jge	.L319
	movq	%r14, %r12
.L212:
	leaq	1(%r12), %rbp
	leaq	(%rbp,%rbp), %r11
	salq	$6, %rbp
	leaq	-1(%r11), %r14
	addq	%r13, %rbp
	movq	%r14, %rbx
	movq	8(%rbp), %r10
	movq	0(%rbp), %rdi
	salq	$5, %rbx
	addq	%r13, %rbx
	movq	8(%rbx), %rcx
	movq	(%rbx), %r15
	cmpq	%rcx, %r10
	movq	%rcx, %rdx
	cmovbe	%r10, %rdx
	testq	%rdx, %rdx
	je	.L201
	movq	%r15, %rsi
	movq	%rcx, 24(%rsp)
	movq	%r10, 16(%rsp)
	movq	%r11, 8(%rsp)
	movq	%rdi, (%rsp)
	call	memcmp@PLT
	movq	(%rsp), %rdi
	movq	8(%rsp), %r11
	testl	%eax, %eax
	movq	16(%rsp), %r10
	movq	24(%rsp), %rcx
	jne	.L202
.L201:
	movq	%r10, %rax
	movl	$2147483648, %esi
	subq	%rcx, %rax
	cmpq	%rsi, %rax
	jge	.L266
	movabsq	$-2147483649, %rsi
	cmpq	%rsi, %rax
	jle	.L203
.L202:
	testl	%eax, %eax
	cmovns	%rdi, %r15
	cmovns	%r10, %rcx
	cmovns	%rbp, %rbx
	cmovns	%r11, %r14
.L203:
	salq	$5, %r12
	addq	%r13, %r12
	movq	(%r12), %rdi
	leaq	16(%r12), %rax
	cmpq	%rax, %rdi
	leaq	16(%rbx), %rax
	jne	.L204
	cmpq	%r15, %rax
	je	.L205
	movq	%r15, (%r12)
	movq	%rax, %rdi
	movq	%rcx, 8(%r12)
	movq	16(%rbx), %rdx
	movq	%rdx, 16(%r12)
.L211:
	movq	%rdi, (%rbx)
	jmp	.L208
	.p2align 4,,10
	.p2align 3
.L205:
	cmpq	%rbx, %r12
	je	.L267
	testq	%rcx, %rcx
	je	.L209
	cmpq	$1, %rcx
	je	.L320
	movq	%rcx, %rdx
	movq	%r15, %rsi
	call	memcpy@PLT
	movq	8(%rbx), %rcx
	movq	(%r12), %rdi
.L209:
	movq	%rcx, 8(%r12)
	movb	$0, (%rdi,%rcx)
	movq	(%rbx), %rdi
	jmp	.L208
	.p2align 4,,10
	.p2align 3
.L266:
	movq	%rdi, %r15
	movq	%r10, %rcx
	movq	%rbp, %rbx
	movq	%r11, %r14
	jmp	.L203
	.p2align 4,,10
	.p2align 3
.L319:
	movq	%r14, %rbp
	movq	%r13, %r8
	movq	56(%rsp), %r14
	movq	48(%rsp), %r13
.L213:
	testb	$1, %r13b
	jne	.L214
	leaq	-2(%r13), %rax
	movq	%rax, %rdx
	shrq	$63, %rdx
	addq	%rdx, %rax
	sarq	%rax
	cmpq	%rbp, %rax
	je	.L321
.L215:
	movq	(%r14), %r12
	leaq	80(%rsp), %rdx
	leaq	16(%r14), %rax
	movq	8(%r14), %r9
	movq	%rdx, 64(%rsp)
	cmpq	%rax, %r12
	je	.L224
.L264:
	movq	16(%r14), %rcx
	movq	%r12, 64(%rsp)
	movq	%rcx, 80(%rsp)
.L225:
	movq	%rax, (%r14)
	leaq	-1(%rbp), %rax
	movq	%r9, %r13
	movq	%rax, %r15
	movq	%r9, 72(%rsp)
	shrq	$63, %r15
	movq	$0, 8(%r14)
	addq	%rax, %r15
	movb	$0, 16(%r14)
	sarq	%r15
	cmpq	%rbp, 32(%rsp)
	jge	.L232
	movq	%r15, %r13
	movq	%rdx, 16(%rsp)
	movq	%r9, %r14
	movq	%r12, %r15
	jmp	.L247
	.p2align 4,,10
	.p2align 3
.L238:
	cmpq	%rdi, %r14
	je	.L239
	movq	%rdi, 0(%rbp)
	movq	16(%rbp), %rcx
	movq	%r12, 8(%rbp)
	movq	16(%rbx), %rdx
	movq	%rdx, 16(%rbp)
	testq	%rax, %rax
	je	.L273
	movq	%rax, (%rbx)
	movq	%rcx, 16(%rbx)
.L242:
	leaq	-1(%r13), %rdx
	movq	$0, 8(%rbx)
	movb	$0, (%rax)
	movq	%rdx, %rax
	shrq	$63, %rax
	addq	%rdx, %rax
	sarq	%rax
	cmpq	%r13, 32(%rsp)
	jge	.L322
	movq	64(%rsp), %r15
	movq	72(%rsp), %r14
	movq	%r13, %rbp
	movq	%rax, %r13
.L247:
	movq	%r13, %rbx
	movq	%r14, %rdx
	salq	$5, %rbx
	addq	%r8, %rbx
	movq	8(%rbx), %r12
	movq	(%rbx), %rdi
	cmpq	%r14, %r12
	cmovbe	%r12, %rdx
	testq	%rdx, %rdx
	je	.L233
	movq	%r15, %rsi
	movq	%r8, 8(%rsp)
	movq	%rdi, (%rsp)
	call	memcmp@PLT
	movq	(%rsp), %rdi
	movq	8(%rsp), %r8
	testl	%eax, %eax
	jne	.L234
.L233:
	movq	%r12, %rax
	movl	$2147483648, %esi
	subq	%r14, %rax
	cmpq	%rsi, %rax
	jge	.L235
	movabsq	$-2147483649, %rsi
	cmpq	%rsi, %rax
	jle	.L236
.L234:
	testl	%eax, %eax
	jns	.L235
.L236:
	salq	$5, %rbp
	leaq	16(%rbx), %r14
	addq	%r8, %rbp
	movq	0(%rbp), %rax
	leaq	16(%rbp), %rdx
	cmpq	%rdx, %rax
	jne	.L238
	cmpq	%r14, %rdi
	je	.L239
	movq	%rdi, 0(%rbp)
	movq	%r12, 8(%rbp)
	movq	16(%rbx), %rax
	movq	%rax, 16(%rbp)
	movq	%r14, %rax
.L245:
	movq	%r14, (%rbx)
	jmp	.L242
	.p2align 4,,10
	.p2align 3
.L239:
	cmpq	%rbp, %rbx
	je	.L272
	testq	%r12, %r12
	je	.L243
	cmpq	$1, %r12
	je	.L323
	movq	%r12, %rdx
	movq	%rdi, %rsi
	movq	%rax, %rdi
	movq	%r8, (%rsp)
	call	memcpy@PLT
	movq	8(%rbx), %r12
	movq	0(%rbp), %rax
	movq	(%rsp), %r8
.L243:
	movq	%r12, 8(%rbp)
	movb	$0, (%rax,%r12)
	movq	(%rbx), %rax
	jmp	.L242
	.p2align 4,,10
	.p2align 3
.L235:
	movq	%rbp, %rbx
	movq	16(%rsp), %rdx
	movq	%r15, %r12
	movq	%r14, %r13
	salq	$5, %rbx
	addq	%r8, %rbx
	movq	(%rbx), %rax
	leaq	16(%rbx), %r10
	cmpq	%r10, %rax
	je	.L263
.L248:
	cmpq	%rdx, %r12
	je	.L249
	movq	%r13, %xmm0
	movq	16(%rbx), %rcx
	movq	%r12, (%rbx)
	movhps	80(%rsp), %xmm0
	movups	%xmm0, 8(%rbx)
	testq	%rax, %rax
	je	.L261
	movq	%rax, 64(%rsp)
	movq	%rcx, 80(%rsp)
.L260:
	movq	$0, 72(%rsp)
	movb	$0, (%rax)
	movq	64(%rsp), %rdi
	cmpq	%rdx, %rdi
	je	.L199
	movq	80(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L199:
	movq	104(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L324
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
	.p2align 4,,10
	.p2align 3
.L273:
	.cfi_restore_state
	movq	%r14, %rax
	jmp	.L245
	.p2align 4,,10
	.p2align 3
.L268:
	movq	%rax, %rdi
	jmp	.L211
	.p2align 4,,10
	.p2align 3
.L214:
	movq	(%r14), %r12
	leaq	80(%rsp), %rdx
	leaq	16(%r14), %rax
	movq	8(%r14), %r9
	movq	%rdx, 64(%rsp)
	cmpq	%r12, %rax
	jne	.L264
.L224:
	leaq	1(%r9), %rsi
	movq	%rdx, %r10
	movq	%rax, %rcx
	cmpl	$8, %esi
	jnb	.L325
.L226:
	xorl	%edi, %edi
	testb	$4, %sil
	je	.L229
	movl	(%rcx), %edi
	movl	%edi, (%r10)
	movl	$4, %edi
.L229:
	testb	$2, %sil
	je	.L230
	movzwl	(%rcx,%rdi), %r11d
	movw	%r11w, (%r10,%rdi)
	addq	$2, %rdi
.L230:
	andl	$1, %esi
	je	.L231
	movzbl	(%rcx,%rdi), %ecx
	movb	%cl, (%r10,%rdi)
.L231:
	movq	%rdx, %r12
	jmp	.L225
	.p2align 4,,10
	.p2align 3
.L323:
	movzbl	(%rdi), %edx
	movb	%dl, (%rax)
	movq	8(%rbx), %r12
	movq	0(%rbp), %rax
	movq	%r12, 8(%rbp)
	movb	$0, (%rax,%r12)
	movq	(%rbx), %rax
	jmp	.L242
	.p2align 4,,10
	.p2align 3
.L320:
	movzbl	(%r15), %eax
	movb	%al, (%rdi)
	movq	8(%rbx), %rcx
	movq	(%r12), %rdi
	movq	%rcx, 8(%r12)
	movb	$0, (%rdi,%rcx)
	movq	(%rbx), %rdi
	jmp	.L208
	.p2align 4,,10
	.p2align 3
.L322:
	movq	(%rbx), %rax
	movq	%r14, %r10
	movq	16(%rsp), %rdx
	movq	64(%rsp), %r12
	movq	72(%rsp), %r13
	cmpq	%r10, %rax
	jne	.L248
.L263:
	cmpq	%rdx, %r12
	je	.L326
	movq	%r13, %xmm0
	movq	%r12, (%rbx)
	movhps	80(%rsp), %xmm0
	movups	%xmm0, 8(%rbx)
.L261:
	movq	%rdx, 64(%rsp)
	leaq	80(%rsp), %rdx
	movq	%rdx, %rax
	jmp	.L260
	.p2align 4,,10
	.p2align 3
.L321:
	leaq	1(%rbp,%rbp), %rbp
	movq	(%rbx), %rdi
	leaq	16(%rbx), %rax
	movq	%rbp, %r12
	salq	$5, %r12
	addq	%r8, %r12
	cmpq	%rax, %rdi
	movq	8(%r12), %rdx
	movq	(%r12), %rsi
	leaq	16(%r12), %rax
	je	.L327
	cmpq	%rsi, %rax
	je	.L217
	movq	%rsi, (%rbx)
	movq	16(%rbx), %rcx
	movq	%rdx, 8(%rbx)
	movq	16(%r12), %rdx
	movq	%rdx, 16(%rbx)
	testq	%rdi, %rdi
	je	.L271
	movq	%rdi, (%r12)
	movq	%rcx, 16(%r12)
.L220:
	movq	$0, 8(%r12)
	movq	%r12, %rbx
	movb	$0, (%rdi)
	jmp	.L215
.L326:
	movq	%r10, %rax
	.p2align 4,,10
	.p2align 3
.L249:
	testq	%r13, %r13
	je	.L252
	cmpq	$1, %r13
	je	.L328
	movl	%r13d, %ecx
	cmpl	$8, %r13d
	jnb	.L254
	andl	$4, %r13d
	jne	.L329
	testl	%ecx, %ecx
	je	.L255
	movzbl	80(%rsp), %esi
	movb	%sil, (%rax)
	testb	$2, %cl
	jne	.L330
.L255:
	movq	72(%rsp), %r13
.L252:
	movq	(%rbx), %rax
	movq	%r13, 8(%rbx)
	movb	$0, (%rax,%r13)
	movq	64(%rsp), %rax
	jmp	.L260
	.p2align 4,,10
	.p2align 3
.L272:
	movq	%rdi, %rax
	jmp	.L242
	.p2align 4,,10
	.p2align 3
.L267:
	movq	%r15, %rdi
	jmp	.L208
	.p2align 4,,10
	.p2align 3
.L200:
	movq	32(%rsp), %rbp
	movq	%rbp, %rbx
	salq	$5, %rbx
	addq	%rdi, %rbx
	jmp	.L213
.L325:
	movl	%esi, %r11d
	xorl	%ecx, %ecx
	andl	$-8, %r11d
.L227:
	movl	%ecx, %edi
	addl	$8, %ecx
	movq	(%rax,%rdi), %r10
	movq	%r10, (%rdx,%rdi)
	cmpl	%r11d, %ecx
	jb	.L227
	leaq	(%rdx,%rcx), %r10
	addq	%rax, %rcx
	jmp	.L226
.L232:
	movq	(%rbx), %rax
	leaq	16(%rbx), %r10
	cmpq	%r10, %rax
	jne	.L248
	jmp	.L263
.L254:
	movq	80(%rsp), %rcx
	leaq	8(%rax), %rdi
	movq	%rdx, %r10
	andq	$-8, %rdi
	movq	%rcx, (%rax)
	movl	%r13d, %ecx
	movq	-8(%rdx,%rcx), %rsi
	movq	%rsi, -8(%rax,%rcx)
	subq	%rdi, %rax
	movq	%rax, %rcx
	subq	%rax, %r10
	addl	%r13d, %ecx
	andl	$-8, %ecx
	cmpl	$8, %ecx
	jb	.L255
	andl	$-8, %ecx
	xorl	%eax, %eax
.L258:
	movl	%eax, %esi
	addl	$8, %eax
	movq	(%r10,%rsi), %r8
	movq	%r8, (%rdi,%rsi)
	cmpl	%ecx, %eax
	jb	.L258
	jmp	.L255
.L328:
	movzbl	80(%rsp), %ecx
	movb	%cl, (%rax)
	movq	72(%rsp), %r13
	jmp	.L252
.L217:
	cmpq	%rbx, %r12
	je	.L270
	testq	%rdx, %rdx
	je	.L221
	cmpq	$1, %rdx
	je	.L331
	movq	%r8, (%rsp)
	call	memcpy@PLT
	movq	8(%r12), %rdx
	movq	(%rbx), %rdi
	movq	(%rsp), %r8
.L221:
	movq	%rdx, 8(%rbx)
	movb	$0, (%rdi,%rdx)
	movq	(%r12), %rdi
	jmp	.L220
.L327:
	cmpq	%rsi, %rax
	je	.L217
	movq	%rsi, (%rbx)
	movq	%rax, %rdi
	movq	%rdx, 8(%rbx)
	movq	16(%r12), %rdx
	movq	%rdx, 16(%rbx)
.L223:
	movq	%rdi, (%r12)
	jmp	.L220
.L271:
	movq	%rax, %rdi
	jmp	.L223
.L331:
	movzbl	(%rsi), %eax
	movb	%al, (%rdi)
	movq	8(%r12), %rdx
	movq	(%rbx), %rdi
	jmp	.L221
.L329:
	movl	80(%rsp), %esi
	movl	%esi, (%rax)
	movl	-4(%rdx,%rcx), %esi
	movl	%esi, -4(%rax,%rcx)
	jmp	.L255
.L270:
	movq	%rsi, %rdi
	jmp	.L220
.L330:
	movzwl	-2(%rdx,%rcx), %esi
	movw	%si, -2(%rax,%rcx)
	jmp	.L255
.L324:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2806:
	.size	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_.isra.0, .-_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_.isra.0
	.section	.rodata._ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_.str1.1,"aMS",@progbits,1
.LC8:
	.string	"vector::_M_realloc_insert"
	.section	.text._ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,"axG",@progbits,_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
	.type	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_, @function
_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_:
.LFB2610:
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
	movq	%rdx, %r12
	movabsq	$288230376151711743, %rdx
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$24, %rsp
	.cfi_def_cfa_offset 80
	movq	8(%rdi), %rbx
	movq	(%rdi), %r13
	movq	%rbx, %rax
	subq	%r13, %rax
	sarq	$5, %rax
	cmpq	%rdx, %rax
	je	.L393
	movq	%rsi, %rdx
	movq	%rdi, %r15
	movq	%rsi, %r14
	subq	%r13, %rdx
	cmpq	%rbx, %r13
	je	.L394
	leaq	(%rax,%rax), %rcx
	cmpq	%rax, %rcx
	jb	.L369
	testq	%rcx, %rcx
	jne	.L395
	movl	$32, %eax
	xorl	%ebp, %ebp
	xorl	%ecx, %ecx
.L338:
	addq	%rcx, %rdx
	movq	(%r12), %r8
	leaq	16(%r12), %rsi
	movq	8(%r12), %rdi
	leaq	16(%rdx), %r9
	movq	%r9, (%rdx)
	cmpq	%rsi, %r8
	je	.L396
	movq	%r8, (%rdx)
	movq	16(%r12), %r8
	movq	%r8, 16(%rdx)
.L346:
	movq	%rdi, 8(%rdx)
	movq	%rsi, (%r12)
	movq	$0, 8(%r12)
	movb	$0, 16(%r12)
	cmpq	%r13, %r14
	je	.L347
	movq	%r14, %rax
	leaq	16(%r13), %rsi
	movq	%rcx, %rdx
	subq	%r13, %rax
	addq	%rcx, %rax
	jmp	.L356
	.p2align 4,,10
	.p2align 3
.L348:
	movq	%rdi, (%rdx)
	movq	(%rsi), %rdi
	movq	%rdi, 16(%rdx)
.L355:
	movq	%r9, 8(%rdx)
	addq	$32, %rdx
	addq	$32, %rsi
	cmpq	%rdx, %rax
	je	.L397
.L356:
	leaq	16(%rdx), %r8
	movq	-8(%rsi), %r9
	movq	%r8, (%rdx)
	movq	-16(%rsi), %rdi
	cmpq	%rdi, %rsi
	jne	.L348
	leaq	1(%r9), %rdi
	cmpl	$8, %edi
	jnb	.L349
	testb	$4, %dil
	jne	.L398
	testl	%edi, %edi
	je	.L355
	movzbl	(%rsi), %r9d
	movb	%r9b, (%r8)
	testb	$2, %dil
	jne	.L389
.L392:
	movq	-8(%rsi), %r9
	jmp	.L355
	.p2align 4,,10
	.p2align 3
.L369:
	movabsq	$9223372036854775776, %rbp
.L337:
	movq	%rbp, %rdi
	movq	%rdx, (%rsp)
	call	_Znwm@PLT
	movq	(%rsp), %rdx
	movq	%rax, %rcx
	addq	%rax, %rbp
	leaq	32(%rax), %rax
	jmp	.L338
	.p2align 4,,10
	.p2align 3
.L397:
	addq	$32, %rax
.L347:
	cmpq	%rbx, %r14
	je	.L371
	subq	%r14, %rbx
	leaq	16(%r14), %rdx
	addq	%rax, %rbx
	jmp	.L366
	.p2align 4,,10
	.p2align 3
.L358:
	movq	%rsi, (%rax)
	movq	(%rdx), %rsi
	movq	%rsi, 16(%rax)
.L365:
	movq	%r8, 8(%rax)
	addq	$32, %rax
	addq	$32, %rdx
	cmpq	%rbx, %rax
	je	.L357
.L366:
	movq	-16(%rdx), %rsi
	leaq	16(%rax), %rdi
	movq	-8(%rdx), %r8
	movq	%rdi, (%rax)
	cmpq	%rsi, %rdx
	jne	.L358
	leaq	1(%r8), %rsi
	cmpl	$8, %esi
	jnb	.L359
	testb	$4, %sil
	jne	.L399
	testl	%esi, %esi
	je	.L365
	movzbl	(%rdx), %r9d
	movb	%r9b, (%rdi)
	testb	$2, %sil
	je	.L365
	movl	%esi, %esi
	movzwl	-2(%rdx,%rsi), %r9d
	movw	%r9w, -2(%rdi,%rsi)
	jmp	.L365
	.p2align 4,,10
	.p2align 3
.L371:
	movq	%rax, %rbx
	.p2align 4,,10
	.p2align 3
.L357:
	testq	%r13, %r13
	je	.L367
	movq	16(%r15), %rsi
	movq	%r13, %rdi
	movq	%rcx, (%rsp)
	subq	%r13, %rsi
	call	_ZdlPvm@PLT
	movq	(%rsp), %rcx
.L367:
	movq	%rcx, (%r15)
	movq	%rbx, 8(%r15)
	movq	%rbp, 16(%r15)
	addq	$24, %rsp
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
.L359:
	.cfi_restore_state
	movq	(%rdx), %r9
	movq	%r9, (%rdi)
	movl	%esi, %r9d
	movq	-8(%rdx,%r9), %r10
	movq	%r10, -8(%rdi,%r9)
	leaq	24(%rax), %r9
	movq	%rdx, %r10
	andq	$-8, %r9
	subq	%r9, %rdi
	addl	%edi, %esi
	subq	%rdi, %r10
	andl	$-8, %esi
	cmpl	$8, %esi
	jb	.L365
	andl	$-8, %esi
	xorl	%edi, %edi
.L363:
	movl	%edi, %r11d
	addl	$8, %edi
	movq	(%r10,%r11), %r12
	movq	%r12, (%r9,%r11)
	cmpl	%esi, %edi
	jb	.L363
	jmp	.L365
	.p2align 4,,10
	.p2align 3
.L349:
	movq	(%rsi), %r9
	movq	%r9, (%r8)
	movl	%edi, %r9d
	movq	-8(%rsi,%r9), %r10
	movq	%r10, -8(%r8,%r9)
	leaq	24(%rdx), %r9
	movq	%rsi, %r10
	andq	$-8, %r9
	subq	%r9, %r8
	addl	%r8d, %edi
	subq	%r8, %r10
	andl	$-8, %edi
	cmpl	$8, %edi
	jb	.L392
	andl	$-8, %edi
	xorl	%r8d, %r8d
.L353:
	movl	%r8d, %r11d
	addl	$8, %r8d
	movq	(%r10,%r11), %r12
	movq	%r12, (%r9,%r11)
	cmpl	%edi, %r8d
	jb	.L353
	jmp	.L392
	.p2align 4,,10
	.p2align 3
.L394:
	addq	$1, %rax
	jc	.L369
	movabsq	$288230376151711743, %rcx
	cmpq	%rcx, %rax
	cmovbe	%rax, %rcx
	movq	%rcx, %rbp
	salq	$5, %rbp
	jmp	.L337
	.p2align 4,,10
	.p2align 3
.L396:
	leaq	1(%rdi), %r8
	cmpl	$8, %r8d
	jnb	.L340
	testb	$4, %r8b
	jne	.L400
	testl	%r8d, %r8d
	je	.L346
	movzbl	16(%r12), %r10d
	movb	%r10b, 16(%rdx)
	testb	$2, %r8b
	je	.L346
	movl	%r8d, %r8d
	movzwl	-2(%rsi,%r8), %r10d
	movw	%r10w, -2(%r9,%r8)
	jmp	.L346
	.p2align 4,,10
	.p2align 3
.L340:
	movq	16(%r12), %r10
	movq	%r10, 16(%rdx)
	movl	%r8d, %r10d
	movq	-8(%rsi,%r10), %r11
	movq	%r11, -8(%r9,%r10)
	leaq	24(%rdx), %r10
	movq	%rsi, %r11
	andq	$-8, %r10
	subq	%r10, %r9
	addl	%r9d, %r8d
	subq	%r9, %r11
	andl	$-8, %r8d
	cmpl	$8, %r8d
	jb	.L346
	movq	%rax, 8(%rsp)
	andl	$-8, %r8d
	movq	%rdx, %r9
	movl	%r8d, (%rsp)
	xorl	%r8d, %r8d
.L344:
	movl	%r8d, %edx
	addl	$8, %r8d
	movq	(%r11,%rdx), %rax
	movq	%rax, (%r10,%rdx)
	movl	(%rsp), %eax
	cmpl	%eax, %r8d
	jb	.L344
	movq	8(%rsp), %rax
	movq	%r9, %rdx
	jmp	.L346
.L399:
	movl	(%rdx), %r9d
	movl	%esi, %esi
	movl	%r9d, (%rdi)
	movl	-4(%rdx,%rsi), %r9d
	movl	%r9d, -4(%rdi,%rsi)
	jmp	.L365
.L398:
	movl	(%rsi), %r9d
	movl	%edi, %edi
	movl	%r9d, (%r8)
	movl	-4(%rsi,%rdi), %r9d
	movl	%r9d, -4(%r8,%rdi)
	movq	-8(%rsi), %r9
	jmp	.L355
.L389:
	movl	%edi, %edi
	movzwl	-2(%rsi,%rdi), %r9d
	movw	%r9w, -2(%r8,%rdi)
	movq	-8(%rsi), %r9
	jmp	.L355
.L400:
	movl	16(%r12), %r10d
	movl	%r8d, %r8d
	movl	%r10d, 16(%rdx)
	movl	-4(%rsi,%r8), %r10d
	movl	%r10d, -4(%r9,%r8)
	jmp	.L346
.L395:
	movabsq	$288230376151711743, %rax
	cmpq	%rax, %rcx
	cmova	%rax, %rcx
	salq	$5, %rcx
	movq	%rcx, %rbp
	jmp	.L337
.L393:
	leaq	.LC8(%rip), %rdi
	call	_ZSt20__throw_length_errorPKc@PLT
	.cfi_endproc
.LFE2610:
	.size	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_, .-_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC9:
	.string	"basic_string: construction from null is not valid"
	.section	.rodata.str1.1
.LC10:
	.string	"basic_string::append"
.LC11:
	.string	" "
	.section	.text.unlikely,"ax",@progbits
.LCOLDB25:
	.text
.LHOTB25:
	.p2align 4
	.type	_ZL5olderPKcPK4stati, @function
_ZL5olderPKcPK4stati:
.LFB2129:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA2129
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
	movl	%edx, %r12d
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rdi, %rbx
	subq	$504, %rsp
	.cfi_def_cfa_offset 560
	movq	%fs:40, %rax
	movq	%rax, 488(%rsp)
	xorl	%eax, %eax
	testl	%edx, %edx
	jne	.L532
	movq	48(%rsi), %rax
	movl	%eax, %r14d
	testl	%eax, %eax
	jns	.L533
	negl	%r14d
	movl	$1, %r15d
	movl	$1, %esi
.L403:
	cmpl	$9, %r14d
	jbe	.L639
	cmpl	$99, %r14d
	jbe	.L405
	cmpl	$999, %r14d
	jbe	.L534
	cmpl	$9999, %r14d
	jbe	.L640
	movl	%r14d, %ebp
	movl	$5, %eax
	cmpl	$99999, %r14d
	jbe	.L414
	cmpl	$999999, %r14d
	jbe	.L641
	movl	$6, %r12d
	movl	$7, %eax
	cmpl	$9999999, %r14d
	jbe	.L413
	cmpl	$99999999, %r14d
	jbe	.L536
	cmpq	$999999999, %rbp
	jbe	.L537
	movl	$9, %r12d
.L415:
	leaq	208(%rsp), %rdi
	leal	1(%r12,%rsi), %esi
	movl	$45, %edx
	leaq	224(%rsp), %r13
	movq	%rdi, 16(%rsp)
	movq	%r13, 208(%rsp)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@PLT
	addq	208(%rsp), %r15
.L410:
	movdqa	.LC12(%rip), %xmm0
	movq	%rbp, %rdx
	movaps	%xmm0, 272(%rsp)
	movdqa	.LC13(%rip), %xmm0
	movaps	%xmm0, 288(%rsp)
	movdqa	.LC14(%rip), %xmm0
	movaps	%xmm0, 304(%rsp)
	movdqa	.LC15(%rip), %xmm0
	movaps	%xmm0, 320(%rsp)
	movdqa	.LC16(%rip), %xmm0
	movaps	%xmm0, 336(%rsp)
	movdqa	.LC17(%rip), %xmm0
	movaps	%xmm0, 352(%rsp)
	movdqa	.LC18(%rip), %xmm0
	movaps	%xmm0, 368(%rsp)
	movdqa	.LC19(%rip), %xmm0
	movaps	%xmm0, 384(%rsp)
	movdqa	.LC20(%rip), %xmm0
	movaps	%xmm0, 400(%rsp)
	movdqa	.LC21(%rip), %xmm0
	movaps	%xmm0, 416(%rsp)
	movdqa	.LC22(%rip), %xmm0
	movaps	%xmm0, 432(%rsp)
	movdqa	.LC23(%rip), %xmm0
	movaps	%xmm0, 448(%rsp)
	movdqa	.LC24(%rip), %xmm0
	movups	%xmm0, 457(%rsp)
	jmp	.L417
	.p2align 4,,10
	.p2align 3
.L642:
	movl	%r14d, %edx
.L417:
	imulq	$1374389535, %rdx, %rdx
	movl	%r14d, %eax
	shrq	$37, %rdx
	imull	$100, %edx, %ecx
	subl	%ecx, %eax
	movl	%r14d, %ecx
	movl	%edx, %r14d
	movl	%r12d, %edx
	addl	%eax, %eax
	leal	1(%rax), %esi
	movzbl	272(%rsp,%rax), %eax
	movzbl	272(%rsp,%rsi), %esi
	movb	%sil, (%r15,%rdx)
	leal	-1(%r12), %edx
	subl	$2, %r12d
	movb	%al, (%r15,%rdx)
	cmpl	$9999, %ecx
	ja	.L642
	cmpl	$999, %ecx
	jbe	.L418
.L411:
	addl	%r14d, %r14d
	leal	1(%r14), %eax
	movzbl	272(%rsp,%rax), %eax
	movb	%al, 1(%r15)
	movzbl	272(%rsp,%r14), %eax
	movb	%al, (%r15)
.L419:
	xorl	%ebp, %ebp
	xorl	%edx, %edx
	xorl	%r12d, %r12d
.L420:
	leaq	112(%rsp), %rdi
	leal	1(%rdx), %esi
	movl	$45, %edx
	leaq	128(%rsp), %r14
	movq	%rdi, 24(%rsp)
	movq	%r14, 112(%rsp)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@PLT
	addq	112(%rsp), %rbp
	jmp	.L434
	.p2align 4,,10
	.p2align 3
.L532:
	xorl	%r15d, %r15d
	movl	$1, %esi
	xorl	%r14d, %r14d
.L402:
	leaq	208(%rsp), %rax
	movl	$45, %edx
	addl	$48, %r14d
	xorl	%ebp, %ebp
	movq	%rax, %rdi
	leaq	224(%rsp), %r13
	movq	%rax, 16(%rsp)
	movq	%r13, 208(%rsp)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@PLT
	movq	208(%rsp), %rax
	movb	%r14b, (%rax,%r15)
	testl	%r12d, %r12d
	js	.L643
.L530:
	movzbl	%bpl, %edx
	cmpl	$9, %r12d
	jbe	.L420
	cmpl	$99, %r12d
	jbe	.L421
	cmpl	$999, %r12d
	jbe	.L538
	cmpl	$9999, %r12d
	jbe	.L644
	movl	%r12d, %eax
	movl	$5, %esi
	cmpl	$99999, %r12d
	jbe	.L430
	cmpl	$999999, %r12d
	jbe	.L645
	movl	$6, %r15d
	movl	$7, %esi
	cmpl	$9999999, %r12d
	jbe	.L429
	cmpl	$99999999, %r12d
	jbe	.L540
	cmpq	$999999999, %rax
	jbe	.L541
	movl	$9, %r15d
.L431:
	leaq	112(%rsp), %rdi
	leal	1(%r15,%rdx), %esi
	movl	$45, %edx
	movq	%rax, (%rsp)
	leaq	128(%rsp), %r14
	movq	%rdi, 24(%rsp)
	movq	%r14, 112(%rsp)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@PLT
	movq	(%rsp), %rax
	addq	112(%rsp), %rbp
.L426:
	movdqa	.LC12(%rip), %xmm0
	movq	%rax, %rdx
	movaps	%xmm0, 272(%rsp)
	movdqa	.LC13(%rip), %xmm0
	movaps	%xmm0, 288(%rsp)
	movdqa	.LC14(%rip), %xmm0
	movaps	%xmm0, 304(%rsp)
	movdqa	.LC15(%rip), %xmm0
	movaps	%xmm0, 320(%rsp)
	movdqa	.LC16(%rip), %xmm0
	movaps	%xmm0, 336(%rsp)
	movdqa	.LC17(%rip), %xmm0
	movaps	%xmm0, 352(%rsp)
	movdqa	.LC18(%rip), %xmm0
	movaps	%xmm0, 368(%rsp)
	movdqa	.LC19(%rip), %xmm0
	movaps	%xmm0, 384(%rsp)
	movdqa	.LC20(%rip), %xmm0
	movaps	%xmm0, 400(%rsp)
	movdqa	.LC21(%rip), %xmm0
	movaps	%xmm0, 416(%rsp)
	movdqa	.LC22(%rip), %xmm0
	movaps	%xmm0, 432(%rsp)
	movdqa	.LC23(%rip), %xmm0
	movaps	%xmm0, 448(%rsp)
	movdqa	.LC24(%rip), %xmm0
	movups	%xmm0, 457(%rsp)
	jmp	.L433
	.p2align 4,,10
	.p2align 3
.L646:
	movl	%r12d, %edx
.L433:
	imulq	$1374389535, %rdx, %rdx
	movl	%r12d, %eax
	shrq	$37, %rdx
	imull	$100, %edx, %ecx
	subl	%ecx, %eax
	movl	%r12d, %ecx
	movl	%edx, %r12d
	movl	%r15d, %edx
	addl	%eax, %eax
	leal	1(%rax), %esi
	movzbl	272(%rsp,%rax), %eax
	movzbl	272(%rsp,%rsi), %esi
	movb	%sil, 0(%rbp,%rdx)
	leal	-1(%r15), %edx
	subl	$2, %r15d
	movb	%al, 0(%rbp,%rdx)
	cmpl	$9999, %ecx
	ja	.L646
	cmpl	$999, %ecx
	ja	.L427
.L434:
	addl	$48, %r12d
.L435:
	leaq	48(%rsp), %rax
	movb	%r12b, 0(%rbp)
	movq	%rax, (%rsp)
	leaq	64(%rsp), %rax
	movq	%rax, 8(%rsp)
	movq	%rax, 48(%rsp)
	testq	%rbx, %rbx
	je	.L647
	movq	%rbx, %rdi
	call	strlen@PLT
	movq	(%rsp), %rdi
	movq	%rbx, %rsi
	leaq	(%rbx,%rax), %rdx
.LEHB0:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0
.LEHE0:
	movabsq	$4611686018427387903, %rax
	cmpq	%rax, 56(%rsp)
	je	.L648
	leaq	.LC11(%rip), %rbp
	movq	(%rsp), %rdi
	movl	$1, %edx
	movq	%rbp, %rsi
.LEHB1:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
.LEHE1:
	leaq	96(%rsp), %rbx
	leaq	16(%rax), %rcx
	movq	8(%rax), %r8
	movq	%rbx, 80(%rsp)
	movq	(%rax), %rdx
	cmpq	%rcx, %rdx
	je	.L649
	movq	%rdx, 80(%rsp)
	movq	16(%rax), %rdx
	movq	%rdx, 96(%rsp)
.L447:
	movq	%rcx, (%rax)
	movq	80(%rsp), %rdi
	movq	$0, 8(%rax)
	movq	120(%rsp), %rdx
	movq	%r8, 88(%rsp)
	movb	$0, 16(%rax)
	leaq	(%r8,%rdx), %rcx
	cmpq	%rbx, %rdi
	je	.L650
	movq	112(%rsp), %rax
	movq	%rax, %rsi
	cmpq	%rcx, 96(%rsp)
	jnb	.L449
	cmpq	%r14, %rax
	je	.L543
.L450:
	movq	128(%rsp), %rsi
.L451:
	cmpq	%rcx, %rsi
	jnb	.L452
	movq	%rax, %rsi
.L449:
	movabsq	$4611686018427387903, %rax
	subq	%r8, %rax
	cmpq	%rdx, %rax
	jb	.L651
	leaq	80(%rsp), %r12
	movq	%r12, %rdi
.LEHB2:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
.LEHE2:
	leaq	160(%rsp), %r15
	leaq	16(%rax), %rsi
	movq	8(%rax), %rdx
	movq	%r15, 144(%rsp)
	movq	(%rax), %rcx
	cmpq	%rsi, %rcx
	je	.L652
.L464:
	movq	%rcx, 144(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 160(%rsp)
.L471:
	movq	%rdx, 152(%rsp)
	movq	%rsi, (%rax)
	movq	$0, 8(%rax)
	movb	$0, 16(%rax)
	movabsq	$4611686018427387903, %rax
	cmpq	%rax, 152(%rsp)
	je	.L653
	leaq	144(%rsp), %rax
	movl	$1, %edx
	movq	%rbp, %rsi
	movq	%rax, %rdi
	movq	%rax, 32(%rsp)
.LEHB3:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
.LEHE3:
	leaq	192(%rsp), %rbp
	leaq	16(%rax), %rcx
	movq	8(%rax), %r8
	movq	%rbp, 176(%rsp)
	movq	(%rax), %rdx
	cmpq	%rcx, %rdx
	je	.L654
	movq	%rdx, 176(%rsp)
	movq	16(%rax), %rdx
	movq	%rdx, 192(%rsp)
.L481:
	movq	%rcx, (%rax)
	movq	176(%rsp), %rdi
	movq	$0, 8(%rax)
	movq	216(%rsp), %rdx
	movq	%r8, 184(%rsp)
	movb	$0, 16(%rax)
	leaq	(%r8,%rdx), %rcx
	cmpq	%rbp, %rdi
	je	.L655
	movq	208(%rsp), %rax
	movq	%rax, %rsi
	cmpq	%rcx, 192(%rsp)
	jnb	.L483
	cmpq	%r13, %rax
	je	.L545
.L484:
	movq	224(%rsp), %rsi
.L485:
	cmpq	%rcx, %rsi
	jnb	.L486
	movq	%rax, %rsi
.L483:
	movabsq	$4611686018427387903, %rax
	subq	%r8, %rax
	cmpq	%rdx, %rax
	jb	.L656
	leaq	176(%rsp), %r12
	movq	%r12, %rdi
.LEHB4:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
.LEHE4:
	leaq	256(%rsp), %r12
	leaq	16(%rax), %rsi
	movq	8(%rax), %rdx
	movq	%r12, 240(%rsp)
	movq	(%rax), %rcx
	cmpq	%rsi, %rcx
	je	.L657
.L498:
	movq	%rcx, 240(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 256(%rsp)
.L505:
	movq	%rdx, 248(%rsp)
	movb	$0, 16(%rax)
	movq	%rsi, (%rax)
	movq	8+_ZL4seen(%rip), %rsi
	cmpq	16+_ZL4seen(%rip), %rsi
	movq	$0, 8(%rax)
	je	.L506
	leaq	16(%rsi), %rdx
	movq	%rdx, (%rsi)
	movq	240(%rsp), %rax
	cmpq	%r12, %rax
	je	.L658
	movq	%rax, (%rsi)
	movq	256(%rsp), %rax
	movq	%rax, 16(%rsi)
	movq	248(%rsp), %rax
.L514:
	movq	%rax, 8(%rsi)
	addq	$32, %rsi
	movq	%rsi, 8+_ZL4seen(%rip)
.L515:
	movq	176(%rsp), %rdi
	cmpq	%rbp, %rdi
	je	.L516
	movq	192(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L516:
	movq	144(%rsp), %rdi
	cmpq	%r15, %rdi
	je	.L517
	movq	160(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L517:
	movq	80(%rsp), %rdi
	cmpq	%rbx, %rdi
	je	.L518
	movq	96(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L518:
	movq	48(%rsp), %rdi
	movq	8(%rsp), %rax
	cmpq	%rax, %rdi
	je	.L519
	movq	64(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L519:
	movq	112(%rsp), %rdi
	cmpq	%r14, %rdi
	je	.L520
	movq	128(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L520:
	movq	208(%rsp), %rdi
	cmpq	%r13, %rdi
	je	.L521
	movq	224(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L521:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L622
	addq	$504, %rsp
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
.L643:
	.cfi_restore_state
	negl	%r12d
	movl	$1, %ebp
	jmp	.L530
	.p2align 4,,10
	.p2align 3
.L541:
	movl	$9, %esi
.L430:
	leal	-1(%rsi), %r15d
.L429:
	leaq	112(%rsp), %rdi
	addl	%edx, %esi
	leaq	128(%rsp), %r14
	movq	%rax, (%rsp)
	movl	$45, %edx
	movq	%rdi, 24(%rsp)
	movq	%r14, 112(%rsp)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@PLT
	movq	(%rsp), %rax
	addq	112(%rsp), %rbp
	jmp	.L426
	.p2align 4,,10
	.p2align 3
.L537:
	movl	$9, %eax
.L414:
	leal	-1(%rax), %r12d
.L413:
	leaq	208(%rsp), %rdi
	leaq	224(%rsp), %r13
	addl	%eax, %esi
	movl	$45, %edx
	movq	%rdi, 16(%rsp)
	movq	%r13, 208(%rsp)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@PLT
	addq	208(%rsp), %r15
	jmp	.L410
.L421:
	leaq	112(%rsp), %rdi
	leal	2(%rdx), %esi
	movl	$45, %edx
	leaq	128(%rsp), %r14
	movq	%rdi, 24(%rsp)
	movq	%r14, 112(%rsp)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@PLT
	movdqa	.LC12(%rip), %xmm0
	addq	112(%rsp), %rbp
	movaps	%xmm0, 272(%rsp)
	movdqa	.LC13(%rip), %xmm0
	movaps	%xmm0, 288(%rsp)
	movdqa	.LC14(%rip), %xmm0
	movaps	%xmm0, 304(%rsp)
	movdqa	.LC15(%rip), %xmm0
	movaps	%xmm0, 320(%rsp)
	movdqa	.LC16(%rip), %xmm0
	movaps	%xmm0, 336(%rsp)
	movdqa	.LC17(%rip), %xmm0
	movaps	%xmm0, 352(%rsp)
	movdqa	.LC18(%rip), %xmm0
	movaps	%xmm0, 368(%rsp)
	movdqa	.LC19(%rip), %xmm0
	movaps	%xmm0, 384(%rsp)
	movdqa	.LC20(%rip), %xmm0
	movaps	%xmm0, 400(%rsp)
	movdqa	.LC21(%rip), %xmm0
	movaps	%xmm0, 416(%rsp)
	movdqa	.LC22(%rip), %xmm0
	movaps	%xmm0, 432(%rsp)
	movdqa	.LC23(%rip), %xmm0
	movaps	%xmm0, 448(%rsp)
	movdqa	.LC24(%rip), %xmm0
	movups	%xmm0, 457(%rsp)
	.p2align 4,,10
	.p2align 3
.L427:
	addl	%r12d, %r12d
	leal	1(%r12), %eax
	movzbl	272(%rsp,%r12), %r12d
	movzbl	272(%rsp,%rax), %eax
	movb	%al, 1(%rbp)
	jmp	.L435
	.p2align 4,,10
	.p2align 3
.L418:
	addl	$48, %r14d
	movb	%r14b, (%r15)
	jmp	.L419
	.p2align 4,,10
	.p2align 3
.L506:
	leaq	240(%rsp), %rax
	leaq	_ZL4seen(%rip), %rdi
	movq	%rax, %rdx
	movq	%rax, 40(%rsp)
.LEHB5:
	call	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
.LEHE5:
	movq	240(%rsp), %rdi
	cmpq	%r12, %rdi
	je	.L515
	movq	256(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
	jmp	.L515
	.p2align 4,,10
	.p2align 3
.L486:
	movq	%rdi, %rcx
	movq	16(%rsp), %rdi
	xorl	%edx, %edx
	xorl	%esi, %esi
	leaq	176(%rsp), %r12
.LEHB6:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm@PLT
.LEHE6:
	leaq	256(%rsp), %r12
	leaq	16(%rax), %rsi
	movq	8(%rax), %rdx
	movq	%r12, 240(%rsp)
	movq	(%rax), %rcx
	cmpq	%rsi, %rcx
	jne	.L498
	addq	$1, %rdx
	movq	%r12, %r8
	movq	%rsi, %rcx
	cmpl	$8, %edx
	jb	.L499
	movl	%edx, %r9d
	xorl	%ecx, %ecx
	andl	$-8, %r9d
.L489:
	movl	%ecx, %edi
	addl	$8, %ecx
	movq	(%rsi,%rdi), %r8
	movq	%r8, (%r12,%rdi)
	cmpl	%r9d, %ecx
	jb	.L489
.L638:
	leaq	(%r12,%rcx), %r8
	addq	%rsi, %rcx
	jmp	.L499
	.p2align 4,,10
	.p2align 3
.L452:
	movq	%rdi, %rcx
	movq	24(%rsp), %rdi
	xorl	%edx, %edx
	xorl	%esi, %esi
	leaq	80(%rsp), %r12
.LEHB7:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm@PLT
.LEHE7:
	leaq	160(%rsp), %r15
	leaq	16(%rax), %rsi
	movq	8(%rax), %rdx
	movq	%r15, 144(%rsp)
	movq	(%rax), %rcx
	cmpq	%rsi, %rcx
	jne	.L464
	addq	$1, %rdx
	movq	%r15, %r8
	movq	%rsi, %rcx
	cmpl	$8, %edx
	jb	.L465
	movl	%edx, %r9d
	xorl	%ecx, %ecx
	andl	$-8, %r9d
.L455:
	movl	%ecx, %edi
	addl	$8, %ecx
	movq	(%rsi,%rdi), %r8
	movq	%r8, (%r15,%rdi)
	cmpl	%r9d, %ecx
	jb	.L455
.L637:
	leaq	(%r15,%rcx), %r8
	addq	%rsi, %rcx
	jmp	.L465
	.p2align 4,,10
	.p2align 3
.L536:
	movl	$7, %r12d
	movl	$8, %eax
	jmp	.L413
	.p2align 4,,10
	.p2align 3
.L540:
	movl	$7, %r15d
	movl	$8, %esi
	jmp	.L429
	.p2align 4,,10
	.p2align 3
.L533:
	xorl	%r15d, %r15d
	xorl	%esi, %esi
	jmp	.L403
	.p2align 4,,10
	.p2align 3
.L655:
	movq	208(%rsp), %rsi
	movq	%rsi, %rax
	cmpq	$15, %rcx
	jbe	.L483
	cmpq	%r13, %rsi
	jne	.L484
	jmp	.L483
	.p2align 4,,10
	.p2align 3
.L654:
	addq	$1, %r8
	movq	%rbp, %rdi
	movq	%rcx, %rdx
	cmpl	$8, %r8d
	jnb	.L659
.L475:
	xorl	%esi, %esi
	testb	$4, %r8b
	je	.L478
	movl	(%rdx), %esi
	movl	%esi, (%rdi)
	movl	$4, %esi
.L478:
	testb	$2, %r8b
	je	.L479
	movzwl	(%rdx,%rsi), %r9d
	movw	%r9w, (%rdi,%rsi)
	addq	$2, %rsi
.L479:
	andl	$1, %r8d
	je	.L627
	movzbl	(%rdx,%rsi), %edx
	movb	%dl, (%rdi,%rsi)
.L627:
	movq	8(%rax), %r8
	jmp	.L481
	.p2align 4,,10
	.p2align 3
.L650:
	movq	112(%rsp), %rsi
	movq	%rsi, %rax
	cmpq	$15, %rcx
	jbe	.L449
	cmpq	%r14, %rsi
	jne	.L450
	jmp	.L449
	.p2align 4,,10
	.p2align 3
.L649:
	addq	$1, %r8
	movq	%rbx, %rdi
	movq	%rcx, %rdx
	cmpl	$8, %r8d
	jnb	.L660
.L441:
	xorl	%esi, %esi
	testb	$4, %r8b
	je	.L444
	movl	(%rdx), %esi
	movl	%esi, (%rdi)
	movl	$4, %esi
.L444:
	testb	$2, %r8b
	je	.L445
	movzwl	(%rdx,%rsi), %r9d
	movw	%r9w, (%rdi,%rsi)
	addq	$2, %rsi
.L445:
	andl	$1, %r8d
	je	.L624
	movzbl	(%rdx,%rsi), %edx
	movb	%dl, (%rdi,%rsi)
.L624:
	movq	8(%rax), %r8
	jmp	.L447
	.p2align 4,,10
	.p2align 3
.L652:
	addq	$1, %rdx
	movq	%r15, %r8
	movq	%rsi, %rcx
	cmpl	$8, %edx
	jnb	.L661
.L465:
	xorl	%edi, %edi
	testb	$4, %dl
	je	.L468
	movl	(%rcx), %edi
	movl	%edi, (%r8)
	movl	$4, %edi
.L468:
	testb	$2, %dl
	je	.L469
	movzwl	(%rcx,%rdi), %r9d
	movw	%r9w, (%r8,%rdi)
	addq	$2, %rdi
.L469:
	andl	$1, %edx
	je	.L626
	movzbl	(%rcx,%rdi), %edx
	movb	%dl, (%r8,%rdi)
.L626:
	movq	8(%rax), %rdx
	jmp	.L471
	.p2align 4,,10
	.p2align 3
.L657:
	addq	$1, %rdx
	movq	%r12, %r8
	movq	%rsi, %rcx
	cmpl	$8, %edx
	jnb	.L662
.L499:
	xorl	%edi, %edi
	testb	$4, %dl
	je	.L502
	movl	(%rcx), %edi
	movl	%edi, (%r8)
	movl	$4, %edi
.L502:
	testb	$2, %dl
	je	.L503
	movzwl	(%rcx,%rdi), %r9d
	movw	%r9w, (%r8,%rdi)
	addq	$2, %rdi
.L503:
	andl	$1, %edx
	je	.L629
	movzbl	(%rcx,%rdi), %edx
	movb	%dl, (%r8,%rdi)
.L629:
	movq	8(%rax), %rdx
	jmp	.L505
	.p2align 4,,10
	.p2align 3
.L658:
	movq	248(%rsp), %rax
	leaq	1(%rax), %rcx
	cmpl	$8, %ecx
	jnb	.L508
	testb	$4, %cl
	jne	.L663
	testl	%ecx, %ecx
	je	.L514
	movzbl	(%r12), %edi
	movb	%dil, 16(%rsi)
	testb	$2, %cl
	je	.L514
	movl	%ecx, %ecx
	movzwl	-2(%r12,%rcx), %edi
	movw	%di, -2(%rdx,%rcx)
	jmp	.L514
	.p2align 4,,10
	.p2align 3
.L545:
	movl	$15, %esi
	jmp	.L485
	.p2align 4,,10
	.p2align 3
.L543:
	movl	$15, %esi
	jmp	.L451
.L660:
	movl	%r8d, %r9d
	xorl	%edx, %edx
	andl	$-8, %r9d
.L442:
	movl	%edx, %esi
	addl	$8, %edx
	movq	(%rcx,%rsi), %rdi
	movq	%rdi, (%rbx,%rsi)
	cmpl	%r9d, %edx
	jb	.L442
	leaq	(%rbx,%rdx), %rdi
	addq	%rcx, %rdx
	jmp	.L441
.L659:
	movl	%r8d, %r9d
	xorl	%edx, %edx
	andl	$-8, %r9d
.L476:
	movl	%edx, %esi
	addl	$8, %edx
	movq	(%rcx,%rsi), %rdi
	movq	%rdi, 0(%rbp,%rsi)
	cmpl	%r9d, %edx
	jb	.L476
	leaq	0(%rbp,%rdx), %rdi
	addq	%rcx, %rdx
	jmp	.L475
.L508:
	movq	(%r12), %rdi
	movq	%rdi, 16(%rsi)
	movl	%ecx, %edi
	movq	-8(%r12,%rdi), %r8
	movq	%r8, -8(%rdx,%rdi)
	leaq	24(%rsi), %rdi
	andq	$-8, %rdi
	subq	%rdi, %rdx
	addl	%edx, %ecx
	subq	%rdx, %r12
	andl	$-8, %ecx
	cmpl	$8, %ecx
	jb	.L514
	andl	$-8, %ecx
	xorl	%edx, %edx
.L512:
	movl	%edx, %r8d
	addl	$8, %edx
	movq	(%r12,%r8), %r9
	movq	%r9, (%rdi,%r8)
	cmpl	%ecx, %edx
	jb	.L512
	jmp	.L514
.L661:
	movl	%edx, %r9d
	xorl	%ecx, %ecx
	andl	$-8, %r9d
.L466:
	movl	%ecx, %edi
	addl	$8, %ecx
	movq	(%rsi,%rdi), %r8
	movq	%r8, (%r15,%rdi)
	cmpl	%r9d, %ecx
	jb	.L466
	jmp	.L637
.L662:
	movl	%edx, %r9d
	xorl	%ecx, %ecx
	andl	$-8, %r9d
.L500:
	movl	%ecx, %edi
	addl	$8, %ecx
	movq	(%rsi,%rdi), %r8
	movq	%r8, (%r12,%rdi)
	cmpl	%r9d, %ecx
	jb	.L500
	jmp	.L638
.L405:
	leaq	208(%rsp), %rdi
	leaq	224(%rsp), %r13
	addl	$2, %esi
	movl	$45, %edx
	movq	%rdi, 16(%rsp)
	movq	%r13, 208(%rsp)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@PLT
	movdqa	.LC12(%rip), %xmm0
	addq	208(%rsp), %r15
	movaps	%xmm0, 272(%rsp)
	movdqa	.LC13(%rip), %xmm0
	movaps	%xmm0, 288(%rsp)
	movdqa	.LC14(%rip), %xmm0
	movaps	%xmm0, 304(%rsp)
	movdqa	.LC15(%rip), %xmm0
	movaps	%xmm0, 320(%rsp)
	movdqa	.LC16(%rip), %xmm0
	movaps	%xmm0, 336(%rsp)
	movdqa	.LC17(%rip), %xmm0
	movaps	%xmm0, 352(%rsp)
	movdqa	.LC18(%rip), %xmm0
	movaps	%xmm0, 368(%rsp)
	movdqa	.LC19(%rip), %xmm0
	movaps	%xmm0, 384(%rsp)
	movdqa	.LC20(%rip), %xmm0
	movaps	%xmm0, 400(%rsp)
	movdqa	.LC21(%rip), %xmm0
	movaps	%xmm0, 416(%rsp)
	movdqa	.LC22(%rip), %xmm0
	movaps	%xmm0, 432(%rsp)
	movdqa	.LC23(%rip), %xmm0
	movaps	%xmm0, 448(%rsp)
	movdqa	.LC24(%rip), %xmm0
	movups	%xmm0, 457(%rsp)
	jmp	.L411
.L538:
	movl	$2, %r15d
	movl	$3, %esi
	movl	%r12d, %eax
	jmp	.L429
.L644:
	movl	$3, %r15d
	movl	$4, %esi
	movl	%r12d, %eax
	jmp	.L429
.L640:
	movl	$3, %r12d
	movl	$4, %eax
	movl	%r14d, %ebp
	jmp	.L413
.L534:
	movl	$2, %r12d
	movl	$3, %eax
	movl	%r14d, %ebp
	jmp	.L413
.L663:
	movl	(%r12), %edi
	movl	%ecx, %ecx
	movl	%edi, 16(%rsi)
	movl	-4(%r12,%rcx), %edi
	movl	%edi, -4(%rdx,%rcx)
	jmp	.L514
.L641:
	movl	$5, %r12d
	jmp	.L415
.L645:
	movl	$5, %r15d
	jmp	.L431
.L639:
	addl	$1, %esi
	jmp	.L402
.L651:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L622
	leaq	.LC10(%rip), %rdi
	leaq	80(%rsp), %r12
.LEHB8:
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE8:
.L622:
	call	__stack_chk_fail@PLT
.L647:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L622
	leaq	.LC9(%rip), %rdi
.LEHB9:
	call	_ZSt19__throw_logic_errorPKc@PLT
.LEHE9:
.L648:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L622
	leaq	.LC10(%rip), %rdi
.LEHB10:
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE10:
.L656:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L622
	leaq	.LC10(%rip), %rdi
	leaq	176(%rsp), %r12
.LEHB11:
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE11:
.L653:
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L622
	leaq	144(%rsp), %rax
	leaq	.LC10(%rip), %rdi
	movq	%rax, 32(%rsp)
.LEHB12:
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE12:
.L550:
	endbr64
	movq	%rax, %rbx
	jmp	.L523
.L548:
	endbr64
	movq	%rax, %rbx
	jmp	.L525
.L551:
	endbr64
	movq	%rax, %rbx
	jmp	.L522
.L549:
	endbr64
	movq	%rax, %rbx
	jmp	.L524
.L546:
	endbr64
	movq	%rax, %rbx
	jmp	.L527
.L547:
	endbr64
	movq	%rax, %rbx
	jmp	.L526
	.globl	__gxx_personality_v0
	.section	.gcc_except_table,"a",@progbits
.LLSDA2129:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE2129-.LLSDACSB2129
.LLSDACSB2129:
	.uleb128 .LEHB0-.LFB2129
	.uleb128 .LEHE0-.LEHB0
	.uleb128 .L546-.LFB2129
	.uleb128 0
	.uleb128 .LEHB1-.LFB2129
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L547-.LFB2129
	.uleb128 0
	.uleb128 .LEHB2-.LFB2129
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L548-.LFB2129
	.uleb128 0
	.uleb128 .LEHB3-.LFB2129
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L549-.LFB2129
	.uleb128 0
	.uleb128 .LEHB4-.LFB2129
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L550-.LFB2129
	.uleb128 0
	.uleb128 .LEHB5-.LFB2129
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L551-.LFB2129
	.uleb128 0
	.uleb128 .LEHB6-.LFB2129
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L550-.LFB2129
	.uleb128 0
	.uleb128 .LEHB7-.LFB2129
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L548-.LFB2129
	.uleb128 0
	.uleb128 .LEHB8-.LFB2129
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L548-.LFB2129
	.uleb128 0
	.uleb128 .LEHB9-.LFB2129
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L546-.LFB2129
	.uleb128 0
	.uleb128 .LEHB10-.LFB2129
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L547-.LFB2129
	.uleb128 0
	.uleb128 .LEHB11-.LFB2129
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L550-.LFB2129
	.uleb128 0
	.uleb128 .LEHB12-.LFB2129
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L549-.LFB2129
	.uleb128 0
.LLSDACSE2129:
	.text
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC2129
	.type	_ZL5olderPKcPK4stati.cold, @function
_ZL5olderPKcPK4stati.cold:
.LFSB2129:
.L522:
	.cfi_def_cfa_offset 560
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	movq	40(%rsp), %rdi
	leaq	176(%rsp), %r12
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L523:
	movq	%r12, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L524:
	movq	32(%rsp), %rdi
	leaq	80(%rsp), %r12
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L525:
	movq	%r12, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L526:
	movq	(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L527:
	movq	24(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	16(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	488(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L664
	movq	%rbx, %rdi
.LEHB13:
	call	_Unwind_Resume@PLT
.LEHE13:
.L664:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2129:
	.section	.gcc_except_table
.LLSDAC2129:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC2129-.LLSDACSBC2129
.LLSDACSBC2129:
	.uleb128 .LEHB13-.LCOLDB25
	.uleb128 .LEHE13-.LEHB13
	.uleb128 0
	.uleb128 0
.LLSDACSEC2129:
	.section	.text.unlikely
	.text
	.size	_ZL5olderPKcPK4stati, .-_ZL5olderPKcPK4stati
	.section	.text.unlikely
	.size	_ZL5olderPKcPK4stati.cold, .-_ZL5olderPKcPK4stati.cold
.LCOLDE25:
	.text
.LHOTE25:
	.section	.text.unlikely
.LCOLDB26:
	.text
.LHOTB26:
	.p2align 4
	.type	_ZL4skipPKcPK4statiP3FTW, @function
_ZL4skipPKcPK4statiP3FTW:
.LFB2128:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA2128
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$56, %rsp
	.cfi_def_cfa_offset 96
	movq	%fs:40, %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
	leaq	16(%rsp), %r12
	movq	%r12, (%rsp)
	testq	%rdi, %rdi
	je	.L689
	movq	%rdi, %rbx
	movq	%rcx, %rbp
	movq	%rsp, %r13
	call	strlen@PLT
	movq	%rbx, %rsi
	movq	%r13, %rdi
	leaq	(%rbx,%rax), %rdx
.LEHB14:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0
.LEHE14:
	movq	8+_ZL4seen(%rip), %rsi
	cmpq	16+_ZL4seen(%rip), %rsi
	je	.L668
	leaq	16(%rsi), %rdx
	movq	%rdx, (%rsi)
	movq	(%rsp), %rax
	cmpq	%r12, %rax
	je	.L690
	movq	%rax, (%rsi)
	movq	16(%rsp), %rax
	movq	8(%rsp), %rcx
	movq	%rax, 16(%rsi)
.L676:
	movq	%rcx, 8(%rsi)
	addq	$32, %rsi
	movq	%rsi, 8+_ZL4seen(%rip)
.L677:
	movslq	0(%rbp), %rax
	addq	%rax, %rbx
	movzbl	(%rbx), %eax
	subl	$120, %eax
	je	.L691
.L678:
	testl	%eax, %eax
	sete	%al
	movzbl	%al, %eax
	addl	%eax, %eax
	movq	40(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L687
	addq	$56, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L691:
	.cfi_restore_state
	movzbl	1(%rbx), %eax
	jmp	.L678
	.p2align 4,,10
	.p2align 3
.L668:
	movq	%r13, %rdx
	leaq	_ZL4seen(%rip), %rdi
.LEHB15:
	call	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
.LEHE15:
	movq	(%rsp), %rdi
	cmpq	%r12, %rdi
	je	.L677
	movq	16(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
	jmp	.L677
	.p2align 4,,10
	.p2align 3
.L690:
	movq	8(%rsp), %rcx
	leaq	1(%rcx), %rdi
	cmpl	$8, %edi
	jnb	.L670
	testb	$4, %dil
	jne	.L692
	testl	%edi, %edi
	je	.L676
	movzbl	(%rax), %r8d
	movb	%r8b, 16(%rsi)
	testb	$2, %dil
	je	.L676
	movl	%edi, %edi
	movzwl	-2(%rax,%rdi), %eax
	movw	%ax, -2(%rdx,%rdi)
	jmp	.L676
	.p2align 4,,10
	.p2align 3
.L670:
	movq	(%rax), %r8
	movq	%r8, 16(%rsi)
	movl	%edi, %r8d
	movq	-8(%rax,%r8), %r9
	movq	%r9, -8(%rdx,%r8)
	leaq	24(%rsi), %r9
	andq	$-8, %r9
	subq	%r9, %rdx
	addl	%edx, %edi
	subq	%rdx, %rax
	andl	$-8, %edi
	cmpl	$8, %edi
	jb	.L676
	andl	$-8, %edi
	xorl	%edx, %edx
.L674:
	movl	%edx, %r8d
	addl	$8, %edx
	movq	(%rax,%r8), %r10
	movq	%r10, (%r9,%r8)
	cmpl	%edi, %edx
	jb	.L674
	jmp	.L676
.L692:
	movl	(%rax), %r8d
	movl	%edi, %edi
	movl	%r8d, 16(%rsi)
	movl	-4(%rax,%rdi), %eax
	movl	%eax, -4(%rdx,%rdi)
	jmp	.L676
.L689:
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L687
	leaq	.LC9(%rip), %rdi
.LEHB16:
	call	_ZSt19__throw_logic_errorPKc@PLT
.LEHE16:
.L687:
	call	__stack_chk_fail@PLT
.L682:
	endbr64
	movq	%rax, %rbx
	jmp	.L679
	.section	.gcc_except_table
.LLSDA2128:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE2128-.LLSDACSB2128
.LLSDACSB2128:
	.uleb128 .LEHB14-.LFB2128
	.uleb128 .LEHE14-.LEHB14
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB15-.LFB2128
	.uleb128 .LEHE15-.LEHB15
	.uleb128 .L682-.LFB2128
	.uleb128 0
	.uleb128 .LEHB16-.LFB2128
	.uleb128 .LEHE16-.LEHB16
	.uleb128 0
	.uleb128 0
.LLSDACSE2128:
	.text
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC2128
	.type	_ZL4skipPKcPK4statiP3FTW.cold, @function
_ZL4skipPKcPK4statiP3FTW.cold:
.LFSB2128:
.L679:
	.cfi_def_cfa_offset 96
	.cfi_offset 3, -40
	.cfi_offset 6, -32
	.cfi_offset 12, -24
	.cfi_offset 13, -16
	movq	%r13, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L693
	movq	%rbx, %rdi
.LEHB17:
	call	_Unwind_Resume@PLT
.LEHE17:
.L693:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2128:
	.section	.gcc_except_table
.LLSDAC2128:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC2128-.LLSDACSBC2128
.LLSDACSBC2128:
	.uleb128 .LEHB17-.LCOLDB26
	.uleb128 .LEHE17-.LEHB17
	.uleb128 0
	.uleb128 0
.LLSDACSEC2128:
	.section	.text.unlikely
	.text
	.size	_ZL4skipPKcPK4statiP3FTW, .-_ZL4skipPKcPK4statiP3FTW
	.section	.text.unlikely
	.size	_ZL4skipPKcPK4statiP3FTW.cold, .-_ZL4skipPKcPK4statiP3FTW.cold
.LCOLDE26:
	.text
.LHOTE26:
	.section	.rodata.str1.8
	.align 8
.LC27:
	.string	"%s kind %d base %d level %d folder %d in %s"
	.section	.text.unlikely
.LCOLDB28:
	.text
.LHOTB28:
	.p2align 4
	.type	_ZL4tellPKcPK4statiP3FTW, @function
_ZL4tellPKcPK4statiP3FTW:
.LFB2127:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA2127
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movq	%rsi, %r15
	movl	$200, %esi
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movl	%edx, %r14d
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	movq	%rdi, %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movq	%rcx, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$568, %rsp
	.cfi_def_cfa_offset 624
	movq	%fs:40, %rax
	movq	%rax, 552(%rsp)
	xorl	%eax, %eax
	leaq	32(%rsp), %r12
	leaq	240(%rsp), %rbx
	movq	%r12, %rdi
	call	getcwd@PLT
	movl	24(%r15), %eax
	subq	$8, %rsp
	.cfi_def_cfa_offset 632
	movq	%r13, %r9
	addq	8+_ZL3top(%rip), %r12
	leaq	.LC27(%rip), %r8
	movl	$300, %ecx
	movq	%rbx, %rdi
	andl	$61440, %eax
	pushq	%r12
	.cfi_def_cfa_offset 640
	movl	$2, %edx
	movl	$300, %esi
	cmpl	$16384, %eax
	sete	%al
	movzbl	%al, %eax
	pushq	%rax
	.cfi_def_cfa_offset 648
	movl	4(%rbp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 656
	movl	0(%rbp), %eax
	pushq	%rax
	.cfi_def_cfa_offset 664
	xorl	%eax, %eax
	pushq	%r14
	.cfi_def_cfa_offset 672
	call	__snprintf_chk@PLT
	leaq	48(%rsp), %r12
	leaq	64(%rsp), %rbp
	movq	%rbx, %rdi
	movq	%rbp, 48(%rsp)
	movq	%r12, %rsp
	.cfi_def_cfa_offset 624
	call	strlen@PLT
	movq	%rbx, %rsi
	movq	%r12, %rdi
	leaq	(%rbx,%rax), %rdx
.LEHB18:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0
.LEHE18:
	movq	8+_ZL4seen(%rip), %rsi
	cmpq	16+_ZL4seen(%rip), %rsi
	je	.L695
	leaq	16(%rsi), %rdx
	movq	%rdx, (%rsi)
	movq	(%rsp), %rax
	cmpq	%rbp, %rax
	je	.L715
	movq	%rax, (%rsi)
	movq	16(%rsp), %rax
	movq	8(%rsp), %rcx
	movq	%rax, 16(%rsi)
.L703:
	movq	%rcx, 8(%rsi)
	addq	$32, %rsi
	movq	%rsi, 8+_ZL4seen(%rip)
.L704:
	movq	552(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L716
	addq	$568, %rsp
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
.L695:
	.cfi_restore_state
	movq	%r12, %rdx
	leaq	_ZL4seen(%rip), %rdi
.LEHB19:
	call	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
.LEHE19:
	movq	(%rsp), %rdi
	cmpq	%rbp, %rdi
	je	.L704
	movq	16(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
	jmp	.L704
	.p2align 4,,10
	.p2align 3
.L715:
	movq	8(%rsp), %rcx
	leaq	1(%rcx), %rdi
	cmpl	$8, %edi
	jnb	.L697
	testb	$4, %dil
	jne	.L717
	testl	%edi, %edi
	je	.L703
	movzbl	(%rax), %r8d
	movb	%r8b, 16(%rsi)
	testb	$2, %dil
	je	.L703
	movl	%edi, %edi
	movzwl	-2(%rax,%rdi), %eax
	movw	%ax, -2(%rdx,%rdi)
	jmp	.L703
	.p2align 4,,10
	.p2align 3
.L697:
	movq	(%rax), %r8
	movq	%r8, 16(%rsi)
	movl	%edi, %r8d
	movq	-8(%rax,%r8), %r9
	movq	%r9, -8(%rdx,%r8)
	leaq	24(%rsi), %r9
	andq	$-8, %r9
	subq	%r9, %rdx
	addl	%edx, %edi
	subq	%rdx, %rax
	andl	$-8, %edi
	cmpl	$8, %edi
	jb	.L703
	andl	$-8, %edi
	xorl	%edx, %edx
.L701:
	movl	%edx, %r8d
	addl	$8, %edx
	movq	(%rax,%r8), %r10
	movq	%r10, (%r9,%r8)
	cmpl	%edi, %edx
	jb	.L701
	jmp	.L703
.L717:
	movl	(%rax), %r8d
	movl	%edi, %edi
	movl	%r8d, 16(%rsi)
	movl	-4(%rax,%rdi), %eax
	movl	%eax, -4(%rdx,%rdi)
	jmp	.L703
.L716:
	call	__stack_chk_fail@PLT
.L708:
	endbr64
	movq	%rax, %rbx
	jmp	.L705
	.section	.gcc_except_table
.LLSDA2127:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE2127-.LLSDACSB2127
.LLSDACSB2127:
	.uleb128 .LEHB18-.LFB2127
	.uleb128 .LEHE18-.LEHB18
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB19-.LFB2127
	.uleb128 .LEHE19-.LEHB19
	.uleb128 .L708-.LFB2127
	.uleb128 0
.LLSDACSE2127:
	.text
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC2127
	.type	_ZL4tellPKcPK4statiP3FTW.cold, @function
_ZL4tellPKcPK4statiP3FTW.cold:
.LFSB2127:
.L705:
	.cfi_def_cfa_offset 624
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	movq	%r12, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	552(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L718
	movq	%rbx, %rdi
.LEHB20:
	call	_Unwind_Resume@PLT
.LEHE20:
.L718:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2127:
	.section	.gcc_except_table
.LLSDAC2127:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC2127-.LLSDACSBC2127
.LLSDACSBC2127:
	.uleb128 .LEHB20-.LCOLDB28
	.uleb128 .LEHE20-.LEHB20
	.uleb128 0
	.uleb128 0
.LLSDACSEC2127:
	.section	.text.unlikely
	.text
	.size	_ZL4tellPKcPK4statiP3FTW, .-_ZL4tellPKcPK4statiP3FTW
	.section	.text.unlikely
	.size	_ZL4tellPKcPK4statiP3FTW.cold, .-_ZL4tellPKcPK4statiP3FTW.cold
.LCOLDE28:
	.text
.LHOTE28:
	.section	.text._ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_T0_,"axG",@progbits,_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_T0_,comdat
	.p2align 4
	.weak	_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_T0_
	.type	_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_T0_, @function
_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_T0_:
.LFB2719:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movq	%rsi, %r8
	movq	%rsi, %r9
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	subq	%rdi, %r8
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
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
	subq	$136, %rsp
	.cfi_def_cfa_offset 192
	movq	%rdx, 8(%rsp)
	movq	%fs:40, %rax
	movq	%rax, 120(%rsp)
	xorl	%eax, %eax
	cmpq	$32, %r8
	jle	.L720
	movq	%r8, %rax
	movq	%r8, 32(%rsp)
	leaq	64(%rsp), %r14
	xorl	%r12d, %r12d
	sarq	$5, %rax
	movq	%rsi, 40(%rsp)
	leaq	96(%rsp), %r13
	leaq	-2(%rax), %rdx
	movq	%rax, 16(%rsp)
	movq	%rdx, %rax
	shrq	$63, %rax
	addq	%rdx, %rax
	sarq	%rax
	movq	%rax, %rdx
	movq	%rax, %r15
	leaq	80(%rsp), %rax
	salq	$5, %rdx
	movq	%rax, 24(%rsp)
	leaq	16(%rdi,%rdx), %rbx
	jmp	.L741
	.p2align 4,,10
	.p2align 3
.L721:
	movq	(%rbx), %xmm1
	movdqa	%xmm0, %xmm2
	movq	%rbx, -16(%rbx)
	movq	%rdx, 48(%rsp)
	punpcklqdq	%xmm1, %xmm2
	movq	$0, -8(%rbx)
	movb	$0, (%rbx)
	movups	%xmm2, 56(%rsp)
	cmpq	%r14, %rdx
	je	.L839
	movq	%rdx, 80(%rsp)
	movq	%xmm1, 96(%rsp)
.L730:
	movq	24(%rsp), %rcx
	movq	16(%rsp), %rdx
	movq	%rbp, %rdi
	movq	%r15, %rsi
	movq	%r14, 48(%rsp)
	movq	%r12, 56(%rsp)
	movb	$0, 64(%rsp)
	movq	%xmm0, 88(%rsp)
	call	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_.isra.0
	movq	80(%rsp), %rdi
	cmpq	%r13, %rdi
	je	.L737
	movq	96(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L737:
	movq	48(%rsp), %rdi
	testq	%r15, %r15
	je	.L840
	subq	$1, %r15
	cmpq	%r14, %rdi
	je	.L740
	movq	64(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L740:
	subq	$32, %rbx
.L741:
	movq	-16(%rbx), %rdx
	movq	-8(%rbx), %xmm0
	cmpq	%rbx, %rdx
	jne	.L721
	movq	%xmm0, %rax
	movq	%r14, %r8
	movq	%rbx, %rdx
	leaq	1(%rax), %rcx
	movl	%ecx, %edi
	cmpl	$8, %ecx
	jnb	.L841
	xorl	%esi, %esi
	testb	$4, %dil
	jne	.L842
.L725:
	testb	$2, %dil
	jne	.L843
.L726:
	andl	$1, %edi
	jne	.L844
.L727:
	movq	$0, -8(%rbx)
	movl	%ecx, %esi
	movq	%r13, %rdi
	movq	%r14, %rdx
	movb	$0, (%rbx)
	movq	%r13, 80(%rsp)
	cmpl	$8, %ecx
	jnb	.L845
.L731:
	xorl	%ecx, %ecx
	testb	$4, %sil
	jne	.L846
.L734:
	testb	$2, %sil
	jne	.L847
.L735:
	andl	$1, %esi
	je	.L730
.L851:
	movzbl	(%rdx,%rcx), %edx
	movb	%dl, (%rdi,%rcx)
	jmp	.L730
	.p2align 4,,10
	.p2align 3
.L840:
	movq	32(%rsp), %r8
	movq	40(%rsp), %r9
	cmpq	%r14, %rdi
	je	.L720
	movq	64(%rsp), %rax
	movq	%r9, 24(%rsp)
	movq	%r8, 16(%rsp)
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
	movq	16(%rsp), %r8
	movq	24(%rsp), %r9
.L720:
	movq	8(%rsp), %rax
	sarq	$5, %r8
	movq	%r9, %rbx
	leaq	64(%rsp), %r15
	movq	%r8, 24(%rsp)
	leaq	16(%rbp), %r9
	cmpq	%rax, %rbx
	jnb	.L719
	movq	%r9, 16(%rsp)
	movq	%rbp, %r14
	jmp	.L777
	.p2align 4,,10
	.p2align 3
.L745:
	movq	8(%rsp), %rax
	addq	$32, %rbx
	cmpq	%rax, %rbx
	jnb	.L719
.L777:
	movq	8(%rbx), %rbp
	movq	8(%r14), %r12
	movq	(%rbx), %r13
	movq	(%r14), %rsi
	cmpq	%r12, %rbp
	movq	%r12, %rdx
	cmovbe	%rbp, %rdx
	testq	%rdx, %rdx
	je	.L743
	movq	%r13, %rdi
	call	memcmp@PLT
	testl	%eax, %eax
	jne	.L744
.L743:
	movq	%rbp, %rax
	movl	$2147483648, %ecx
	subq	%r12, %rax
	cmpq	%rcx, %rax
	jge	.L745
	movabsq	$-2147483649, %rcx
	cmpq	%rcx, %rax
	jle	.L746
.L744:
	testl	%eax, %eax
	jns	.L745
.L746:
	leaq	16(%rbx), %rax
	movq	%r15, 48(%rsp)
	cmpq	%rax, %r13
	je	.L747
	movq	16(%rbx), %rdx
	movq	%r13, 48(%rsp)
	movq	%rdx, 64(%rsp)
.L748:
	movq	%rax, (%rbx)
	movq	16(%rsp), %rdi
	movb	$0, 16(%rbx)
	movq	(%r14), %rdx
	movq	%rbp, 56(%rsp)
	movq	%rdi, %rcx
	movq	$0, 8(%rbx)
	cmpq	%rdi, %rdx
	je	.L848
	movq	8(%r14), %rax
	movq	%rdx, (%rbx)
	movq	%rax, 8(%rbx)
	movq	16(%r14), %rax
	movq	%rax, 16(%rbx)
	movq	16(%rsp), %rax
	movq	%rax, (%r14)
.L757:
	movq	$0, 8(%r14)
	leaq	96(%rsp), %rbp
	movb	$0, (%rcx)
	movq	48(%rsp), %rax
	movq	%rbp, 80(%rsp)
	cmpq	%r15, %rax
	je	.L849
	movq	%rax, 80(%rsp)
	movq	64(%rsp), %rax
	movq	%rax, 96(%rsp)
	movq	56(%rsp), %rax
.L774:
	movq	24(%rsp), %rdx
	movq	%r14, %rdi
	leaq	80(%rsp), %rcx
	xorl	%esi, %esi
	movq	%rax, 88(%rsp)
	movq	%r15, 48(%rsp)
	movq	$0, 56(%rsp)
	movb	$0, 64(%rsp)
	call	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_.isra.0
	movq	80(%rsp), %rdi
	cmpq	%rbp, %rdi
	je	.L775
	movq	96(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L775:
	movq	48(%rsp), %rdi
	cmpq	%r15, %rdi
	je	.L745
	movq	64(%rsp), %rax
	addq	$32, %rbx
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
	movq	8(%rsp), %rax
	cmpq	%rax, %rbx
	jb	.L777
	.p2align 4,,10
	.p2align 3
.L719:
	movq	120(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L850
	addq	$136, %rsp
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
.L839:
	.cfi_restore_state
	movq	%xmm0, %rax
	movq	%r13, 80(%rsp)
	movq	%r13, %rdi
	movq	%r14, %rdx
	leaq	1(%rax), %rcx
	movl	%ecx, %esi
	cmpl	$8, %ecx
	jb	.L731
.L845:
	andl	$-8, %ecx
	xorl	%edx, %edx
.L732:
	movl	%edx, %eax
	addl	$8, %edx
	movq	(%r14,%rax), %rdi
	movq	%rdi, 0(%r13,%rax)
	cmpl	%ecx, %edx
	jb	.L732
	leaq	0(%r13,%rdx), %rdi
	xorl	%ecx, %ecx
	addq	%r14, %rdx
	testb	$4, %sil
	je	.L734
	jmp	.L846
	.p2align 4,,10
	.p2align 3
.L847:
	movzwl	(%rdx,%rcx), %r8d
	movw	%r8w, (%rdi,%rcx)
	addq	$2, %rcx
	andl	$1, %esi
	je	.L730
	jmp	.L851
	.p2align 4,,10
	.p2align 3
.L846:
	movl	(%rdx), %ecx
	movl	%ecx, (%rdi)
	movl	$4, %ecx
	testb	$2, %sil
	je	.L735
	jmp	.L847
	.p2align 4,,10
	.p2align 3
.L844:
	movzbl	(%rdx,%rsi), %edx
	movb	%dl, (%r8,%rsi)
	jmp	.L727
	.p2align 4,,10
	.p2align 3
.L843:
	movzwl	(%rdx,%rsi), %r9d
	movw	%r9w, (%r8,%rsi)
	addq	$2, %rsi
	andl	$1, %edi
	je	.L727
	jmp	.L844
	.p2align 4,,10
	.p2align 3
.L842:
	movl	(%rdx), %esi
	movl	%esi, (%r8)
	movl	$4, %esi
	testb	$2, %dil
	je	.L726
	jmp	.L843
	.p2align 4,,10
	.p2align 3
.L841:
	movl	%ecx, %r9d
	xorl	%edx, %edx
	andl	$-8, %r9d
.L723:
	movl	%edx, %eax
	addl	$8, %edx
	movq	(%rbx,%rax), %rsi
	movq	%rsi, (%r14,%rax)
	cmpl	%r9d, %edx
	jb	.L723
	leaq	(%r14,%rdx), %r8
	xorl	%esi, %esi
	addq	%rbx, %rdx
	testb	$4, %dil
	je	.L725
	jmp	.L842
	.p2align 4,,10
	.p2align 3
.L849:
	movq	56(%rsp), %rax
	movq	%rbp, %rdi
	movq	%r15, %rdx
	leaq	1(%rax), %rcx
	cmpl	$8, %ecx
	jnb	.L852
.L768:
	xorl	%esi, %esi
	testb	$4, %cl
	jne	.L853
	testb	$2, %cl
	jne	.L854
.L772:
	andl	$1, %ecx
	je	.L774
.L860:
	movzbl	(%rdx,%rsi), %edx
	movb	%dl, (%rdi,%rsi)
	jmp	.L774
	.p2align 4,,10
	.p2align 3
.L848:
	movq	8(%r14), %rdx
	movq	%rdx, %rsi
	cmpq	%rbx, %r14
	je	.L757
	testq	%rdx, %rdx
	je	.L758
	cmpq	$1, %rdx
	je	.L855
	movl	%edx, %edx
	cmpl	$8, %esi
	jnb	.L760
	testb	$4, %sil
	jne	.L856
	testl	%edx, %edx
	je	.L761
	movq	16(%rsp), %rcx
	movzbl	(%rcx), %ecx
	movb	%cl, (%rax)
	testb	$2, %dl
	je	.L838
	movq	16(%rsp), %rcx
	movzwl	-2(%rcx,%rdx), %ecx
	movw	%cx, -2(%rax,%rdx)
	movq	8(%r14), %rsi
	jmp	.L761
	.p2align 4,,10
	.p2align 3
.L760:
	movq	16(%rsp), %r10
	leaq	8(%rax), %rdi
	andq	$-8, %rdi
	movq	(%r10), %rdx
	movq	%rdx, (%rax)
	movl	%esi, %edx
	movq	-8(%r10,%rdx), %rcx
	movq	%rcx, -8(%rax,%rdx)
	subq	%rdi, %rax
	leal	(%rsi,%rax), %edx
	subq	%rax, %r10
	andl	$-8, %edx
	movq	%r10, %r9
	cmpl	$8, %edx
	jb	.L838
	andl	$-8, %edx
	xorl	%eax, %eax
.L764:
	movl	%eax, %ecx
	addl	$8, %eax
	movq	(%r9,%rcx), %rsi
	movq	%rsi, (%rdi,%rcx)
	cmpl	%edx, %eax
	jb	.L764
.L838:
	movq	8(%r14), %rsi
.L761:
	movq	%rsi, %rdx
.L758:
	movq	(%rbx), %rax
	movq	%rdx, 8(%rbx)
	movb	$0, (%rax,%rdx)
	movq	(%r14), %rcx
	jmp	.L757
	.p2align 4,,10
	.p2align 3
.L747:
	leaq	1(%rbp), %rcx
	movq	%r15, %rdi
	movq	%rax, %rdx
	cmpl	$8, %ecx
	jnb	.L857
.L749:
	xorl	%esi, %esi
	testb	$4, %cl
	jne	.L858
	testb	$2, %cl
	jne	.L859
.L753:
	andl	$1, %ecx
	je	.L748
.L861:
	movzbl	(%rdx,%rsi), %edx
	movb	%dl, (%rdi,%rsi)
	jmp	.L748
	.p2align 4,,10
	.p2align 3
.L854:
	movzwl	(%rdx,%rsi), %r9d
	movw	%r9w, (%rdi,%rsi)
	addq	$2, %rsi
	andl	$1, %ecx
	je	.L774
	jmp	.L860
	.p2align 4,,10
	.p2align 3
.L853:
	movl	(%rdx), %esi
	movl	%esi, (%rdi)
	movl	$4, %esi
	testb	$2, %cl
	je	.L772
	jmp	.L854
	.p2align 4,,10
	.p2align 3
.L859:
	movzwl	(%rdx,%rsi), %r9d
	movw	%r9w, (%rdi,%rsi)
	addq	$2, %rsi
	andl	$1, %ecx
	je	.L748
	jmp	.L861
	.p2align 4,,10
	.p2align 3
.L858:
	movl	(%rdx), %esi
	movl	%esi, (%rdi)
	movl	$4, %esi
	testb	$2, %cl
	je	.L753
	jmp	.L859
	.p2align 4,,10
	.p2align 3
.L852:
	movl	%ecx, %r9d
	xorl	%edx, %edx
	andl	$-8, %r9d
.L769:
	movl	%edx, %esi
	addl	$8, %edx
	movq	(%r15,%rsi), %rdi
	movq	%rdi, 0(%rbp,%rsi)
	cmpl	%r9d, %edx
	jb	.L769
	leaq	0(%rbp,%rdx), %rdi
	addq	%r15, %rdx
	jmp	.L768
	.p2align 4,,10
	.p2align 3
.L857:
	movl	%ecx, %r9d
	xorl	%edx, %edx
	andl	$-8, %r9d
.L750:
	movl	%edx, %esi
	addl	$8, %edx
	movq	(%rax,%rsi), %rdi
	movq	%rdi, (%r15,%rsi)
	cmpl	%r9d, %edx
	jb	.L750
	leaq	(%r15,%rdx), %rdi
	addq	%rax, %rdx
	jmp	.L749
.L855:
	movzbl	16(%r14), %eax
	movb	%al, 16(%rbx)
	movq	8(%r14), %rdx
	jmp	.L758
.L856:
	movq	16(%rsp), %rsi
	movl	(%rsi), %ecx
	movl	%ecx, (%rax)
	movl	-4(%rsi,%rdx), %ecx
	movl	%ecx, -4(%rax,%rdx)
	movq	8(%r14), %rsi
	jmp	.L761
.L850:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2719:
	.size	_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_T0_, .-_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_T0_
	.text
	.p2align 4
	.type	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_.isra.0, @function
_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_.isra.0:
.LFB2815:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movq	%rdx, %rcx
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
	subq	$136, %rsp
	.cfi_def_cfa_offset 192
	movq	%rdi, (%rsp)
	movq	%fs:40, %rdx
	movq	%rdx, 120(%rsp)
	movq	%rsi, %rdx
	subq	%rdi, %rdx
	cmpq	$512, %rdx
	jle	.L862
	movq	%rsi, %r12
	testq	%rcx, %rcx
	je	.L933
	movq	(%rsp), %rax
	movq	%rsi, %r14
	movq	%rcx, %r15
	addq	$32, %rax
	movq	%rax, 32(%rsp)
.L865:
	movq	(%rsp), %rax
	sarq	$6, %rdx
	leaq	-32(%r14), %rbx
	subq	$1, %r15
	salq	$5, %rdx
	movq	%rbx, 16(%rsp)
	leaq	(%rax,%rdx), %r13
	movq	40(%rax), %rbx
	movq	32(%rax), %rbp
	movq	8(%r13), %r12
	movq	0(%r13), %rsi
	cmpq	%r12, %rbx
	movq	%r12, %rdx
	movq	%rsi, 8(%rsp)
	cmovbe	%rbx, %rdx
	testq	%rdx, %rdx
	je	.L899
	movq	%rbp, %rdi
	call	memcmp@PLT
	testl	%eax, %eax
	jne	.L900
.L899:
	movq	%rbx, %rax
	movl	$2147483648, %ecx
	subq	%r12, %rax
	cmpq	%rcx, %rax
	jge	.L901
	movabsq	$-2147483649, %rcx
	cmpq	%rcx, %rax
	jle	.L902
.L900:
	testl	%eax, %eax
	jns	.L901
.L902:
	movq	-24(%r14), %r10
	movq	-32(%r14), %rsi
	cmpq	%r10, %r12
	movq	%r10, %rdx
	cmovbe	%r12, %rdx
	testq	%rdx, %rdx
	je	.L903
	movq	8(%rsp), %rdi
	movq	%r10, 40(%rsp)
	movq	%rsi, 24(%rsp)
	call	memcmp@PLT
	movq	24(%rsp), %rsi
	movq	40(%rsp), %r10
	testl	%eax, %eax
	jne	.L904
.L903:
	movq	%r12, %rax
	movl	$2147483648, %ecx
	subq	%r10, %rax
	cmpq	%rcx, %rax
	jge	.L905
	movabsq	$-2147483649, %rcx
	cmpq	%rcx, %rax
	jle	.L918
.L904:
	testl	%eax, %eax
	js	.L918
.L905:
	cmpq	%r10, %rbx
	movq	%r10, %rdx
	cmovbe	%rbx, %rdx
	testq	%rdx, %rdx
	je	.L908
	movq	%rbp, %rdi
	movq	%r10, 8(%rsp)
	call	memcmp@PLT
	movq	8(%rsp), %r10
	testl	%eax, %eax
	je	.L908
.L909:
	testl	%eax, %eax
	js	.L919
.L915:
	movq	32(%rsp), %rsi
	movq	(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_@PLT
.L907:
	movq	%r14, 16(%rsp)
	movq	32(%rsp), %rcx
	movq	%r14, %rbp
	movq	%r15, 24(%rsp)
	.p2align 4,,10
	.p2align 3
.L932:
	movq	(%rsp), %rax
	movq	%rcx, %r14
	movq	(%rax), %rbx
	movq	8(%rax), %r13
	jmp	.L920
	.p2align 4,,10
	.p2align 3
.L995:
	movabsq	$-2147483649, %rax
	cmpq	%rax, %r15
	jle	.L924
	movl	%r15d, %eax
.L922:
	testl	%eax, %eax
	jns	.L923
.L924:
	addq	$32, %r14
.L920:
	movq	8(%r14), %r15
	movq	%r13, %rdx
	movq	%r14, %r12
	cmpq	%r13, %r15
	cmovbe	%r15, %rdx
	testq	%rdx, %rdx
	je	.L921
	movq	(%r14), %rdi
	movq	%rbx, %rsi
	call	memcmp@PLT
	testl	%eax, %eax
	jne	.L922
.L921:
	subq	%r13, %r15
	movl	$2147483648, %eax
	cmpq	%rax, %r15
	jl	.L995
.L923:
	movq	%r12, 8(%rsp)
	leaq	-32(%rbp), %r15
	movq	%r13, %r12
	jmp	.L925
	.p2align 4,,10
	.p2align 3
.L996:
	movabsq	$-2147483649, %rcx
	cmpq	%rcx, %rax
	jle	.L929
.L927:
	testl	%eax, %eax
	jns	.L928
.L929:
	subq	$32, %r15
.L925:
	movq	8(%r15), %r13
	movq	(%r15), %rsi
	movq	%r15, %rbp
	cmpq	%r13, %r12
	movq	%r13, %rdx
	cmovbe	%r12, %rdx
	testq	%rdx, %rdx
	je	.L926
	movq	%rbx, %rdi
	call	memcmp@PLT
	testl	%eax, %eax
	jne	.L927
.L926:
	movq	%r12, %rax
	movl	$2147483648, %ecx
	subq	%r13, %rax
	cmpq	%rcx, %rax
	jl	.L996
.L928:
	cmpq	%r15, %r14
	jnb	.L997
	movq	%r15, %rsi
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_@PLT
	leaq	32(%r14), %rcx
	jmp	.L932
.L908:
	movq	%rbx, %rax
	subq	%r10, %rax
	cmpq	$2147483647, %rax
	jg	.L915
	cmpq	$-2147483648, %rax
	jge	.L909
	jmp	.L919
	.p2align 4,,10
	.p2align 3
.L997:
	movq	%r14, %r13
	movq	24(%rsp), %r15
	movq	16(%rsp), %r14
	movq	%r13, %rdi
	movq	%r15, %rdx
	movq	%r14, %rsi
	call	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_.isra.0
	movq	(%rsp), %rax
	movq	%r13, %rdx
	subq	%rax, %rdx
	cmpq	$512, %rdx
	jle	.L862
	testq	%r15, %r15
	je	.L998
	movq	%r13, %r14
	jmp	.L865
.L901:
	movq	-24(%r14), %r10
	movq	-32(%r14), %rsi
	cmpq	%r10, %rbx
	movq	%r10, %rdx
	cmovbe	%rbx, %rdx
	testq	%rdx, %rdx
	je	.L912
	movq	%rbp, %rdi
	movq	%r10, 40(%rsp)
	movq	%rsi, 24(%rsp)
	call	memcmp@PLT
	movq	24(%rsp), %rsi
	movq	40(%rsp), %r10
	testl	%eax, %eax
	jne	.L913
.L912:
	subq	%r10, %rbx
	movl	$2147483648, %eax
	cmpq	%rax, %rbx
	jge	.L914
	movabsq	$-2147483649, %rax
	cmpq	%rax, %rbx
	jle	.L915
	movl	%ebx, %eax
.L913:
	testl	%eax, %eax
	js	.L915
.L914:
	cmpq	%r10, %r12
	movq	%r10, %rdx
	cmovbe	%r12, %rdx
	testq	%rdx, %rdx
	je	.L916
	movq	8(%rsp), %rdi
	movq	%r10, 24(%rsp)
	call	memcmp@PLT
	movq	24(%rsp), %r10
	testl	%eax, %eax
	jne	.L917
.L916:
	movq	%r12, %r9
	movl	$2147483648, %eax
	subq	%r10, %r9
	cmpq	%rax, %r9
	jge	.L918
	movabsq	$-2147483649, %rax
	cmpq	%rax, %r9
	jle	.L919
	movl	%r9d, %eax
.L917:
	testl	%eax, %eax
	jns	.L918
.L919:
	movq	16(%rsp), %rsi
	movq	(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_@PLT
	jmp	.L907
.L918:
	movq	(%rsp), %rdi
	movq	%r13, %rsi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_@PLT
	jmp	.L907
.L862:
	movq	120(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L999
	addq	$136, %rsp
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
.L998:
	.cfi_restore_state
	movq	8(%rsp), %r12
.L933:
	movq	(%rsp), %rbx
	movq	%r12, %rdx
	movq	%r12, %rsi
	leaq	-32(%r12), %r14
	leaq	64(%rsp), %r12
	leaq	96(%rsp), %r13
	xorl	%r15d, %r15d
	movq	%rbx, %rdi
	movq	%r12, %rbp
	call	_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_T0_
	movq	%rbx, %rax
	leaq	80(%rsp), %rcx
	leaq	16(%rbx), %rbx
	movq	%rcx, 8(%rsp)
	movq	%rax, %r12
	jmp	.L866
.L868:
	movq	%rcx, 48(%rsp)
	movq	16(%r14), %rcx
	movq	%rcx, 64(%rsp)
.L875:
	movq	8(%r14), %rcx
	movq	%rdx, (%r14)
	movq	%rbx, %rsi
	movb	$0, 16(%r14)
	movq	%rcx, 56(%rsp)
	movq	(%r12), %rcx
	movq	$0, 8(%r14)
	cmpq	%rbx, %rcx
	je	.L1000
	movq	8(%r12), %rdx
	movq	%rcx, (%r14)
	movq	%rdx, 8(%r14)
	movq	16(%r12), %rdx
	movq	%rdx, 16(%r14)
	movq	%rbx, (%r12)
.L878:
	movq	$0, 8(%r12)
	movb	$0, (%rsi)
	movq	48(%rsp), %rdx
	movq	%r13, 80(%rsp)
	cmpq	%rbp, %rdx
	je	.L1001
	movq	%rdx, 80(%rsp)
	movq	64(%rsp), %rdx
	movq	%rdx, 96(%rsp)
	movq	56(%rsp), %rdx
.L895:
	movq	%r14, %rax
	movq	%rdx, 88(%rsp)
	movq	8(%rsp), %rcx
	movq	%r12, %rdi
	subq	%r12, %rax
	xorl	%esi, %esi
	movq	%rbp, 48(%rsp)
	movq	%rax, %rdx
	movq	%r15, 56(%rsp)
	sarq	$5, %rdx
	movb	$0, 64(%rsp)
	movq	%rax, (%rsp)
	call	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_.isra.0
	movq	80(%rsp), %rdi
	cmpq	%r13, %rdi
	je	.L896
	movq	96(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L896:
	movq	48(%rsp), %rdi
	cmpq	%rbp, %rdi
	je	.L897
	movq	64(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L897:
	subq	$32, %r14
	cmpq	$32, (%rsp)
	jle	.L862
.L866:
	movq	(%r14), %rcx
	leaq	16(%r14), %rdx
	movq	%rbp, 48(%rsp)
	cmpq	%rdx, %rcx
	jne	.L868
	movq	8(%r14), %rax
	movq	%rbp, %r9
	movq	%rdx, %rcx
	leaq	1(%rax), %rsi
	cmpl	$8, %esi
	jnb	.L1002
.L869:
	xorl	%edi, %edi
	testb	$4, %sil
	je	.L872
	movl	(%rcx), %edi
	movl	%edi, (%r9)
	movl	$4, %edi
.L872:
	testb	$2, %sil
	je	.L873
	movzwl	(%rcx,%rdi), %r10d
	movw	%r10w, (%r9,%rdi)
	addq	$2, %rdi
.L873:
	andl	$1, %esi
	je	.L875
	movzbl	(%rcx,%rdi), %ecx
	movb	%cl, (%r9,%rdi)
	jmp	.L875
.L1001:
	movq	56(%rsp), %rdx
	movq	%r13, %r9
	movq	%rbp, %rcx
	leaq	1(%rdx), %rdi
	cmpl	$8, %edi
	jnb	.L1003
.L889:
	xorl	%esi, %esi
	testb	$4, %dil
	je	.L892
	movl	(%rcx), %esi
	movl	%esi, (%r9)
	movl	$4, %esi
.L892:
	testb	$2, %dil
	je	.L893
	movzwl	(%rcx,%rsi), %r10d
	movw	%r10w, (%r9,%rsi)
	addq	$2, %rsi
.L893:
	andl	$1, %edi
	je	.L895
	movzbl	(%rcx,%rsi), %ecx
	movb	%cl, (%r9,%rsi)
	jmp	.L895
.L1000:
	movq	8(%r12), %rcx
	movq	%rcx, %rdi
	cmpq	%r12, %r14
	je	.L878
	testq	%rcx, %rcx
	je	.L879
	cmpq	$1, %rcx
	je	.L1004
	movl	%ecx, %ecx
	cmpl	$8, %edi
	jb	.L1005
	movq	(%rbx), %rcx
	movq	%rbx, %r9
	movq	%rcx, (%rdx)
	movl	%edi, %ecx
	movq	-8(%rbx,%rcx), %rsi
	movq	%rsi, -8(%rdx,%rcx)
	leaq	8(%rdx), %rsi
	andq	$-8, %rsi
	subq	%rsi, %rdx
	leal	(%rdi,%rdx), %ecx
	subq	%rdx, %r9
	andl	$-8, %ecx
	cmpl	$8, %ecx
	jb	.L994
	andl	$-8, %ecx
	xorl	%edx, %edx
.L885:
	movl	%edx, %edi
	addl	$8, %edx
	movq	(%r9,%rdi), %r10
	movq	%r10, (%rsi,%rdi)
	cmpl	%ecx, %edx
	jb	.L885
.L994:
	movq	8(%r12), %rdi
.L882:
	movq	%rdi, %rcx
.L879:
	movq	(%r14), %rdx
	movq	%rcx, 8(%r14)
	movb	$0, (%rdx,%rcx)
	movq	(%r12), %rsi
	jmp	.L878
.L1003:
	movl	%edi, %r10d
	xorl	%ecx, %ecx
	andl	$-8, %r10d
.L890:
	movl	%ecx, %esi
	addl	$8, %ecx
	movq	0(%rbp,%rsi), %r9
	movq	%r9, 0(%r13,%rsi)
	cmpl	%r10d, %ecx
	jb	.L890
	leaq	0(%r13,%rcx), %r9
	addq	%rbp, %rcx
	jmp	.L889
.L1002:
	movl	%esi, %r10d
	xorl	%ecx, %ecx
	andl	$-8, %r10d
.L870:
	movl	%ecx, %edi
	addl	$8, %ecx
	movq	(%rdx,%rdi), %r9
	movq	%r9, 0(%rbp,%rdi)
	cmpl	%r10d, %ecx
	jb	.L870
	leaq	0(%rbp,%rcx), %r9
	addq	%rdx, %rcx
	jmp	.L869
.L1005:
	testb	$4, %dil
	jne	.L1006
	testl	%ecx, %ecx
	je	.L882
	movzbl	(%rbx), %esi
	movb	%sil, (%rdx)
	testb	$2, %cl
	je	.L994
	movzwl	-2(%rbx,%rcx), %esi
	movw	%si, -2(%rdx,%rcx)
	movq	8(%r12), %rdi
	jmp	.L882
	.p2align 4,,10
	.p2align 3
.L1004:
	movzbl	16(%r12), %edx
	movb	%dl, 16(%r14)
	movq	(%r14), %rdx
	movq	8(%r12), %rcx
	movq	%rcx, 8(%r14)
	movb	$0, (%rdx,%rcx)
	movq	(%r12), %rsi
	jmp	.L878
.L1006:
	movl	(%rbx), %esi
	movl	%esi, (%rdx)
	movl	-4(%rbx,%rcx), %esi
	movl	%esi, -4(%rdx,%rcx)
	movq	8(%r12), %rdi
	jmp	.L882
.L999:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2815:
	.size	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_.isra.0, .-_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_.isra.0
	.section	.rodata.str1.1
.LC29:
	.string	"%s %d\n"
.LC30:
	.string	"  %s\n"
	.text
	.p2align 4
	.type	_ZL4showPKci, @function
_ZL4showPKci:
.LFB2131:
	.cfi_startproc
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rdi, %rdx
	movl	%esi, %ecx
	movl	$2, %edi
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	leaq	.LC29(%rip), %rsi
	xorl	%eax, %eax
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	__printf_chk@PLT
	movq	8+_ZL4seen(%rip), %rbp
	movq	_ZL4seen(%rip), %r12
	cmpq	%rbp, %r12
	je	.L1007
	movq	%rbp, %rbx
	movl	$64, %eax
	subq	%r12, %rbx
	movq	%rbx, %rdx
	sarq	$5, %rdx
	je	.L1009
	bsrq	%rdx, %rax
	xorl	$63, %eax
.L1009:
	movl	$63, %edx
	movq	%rbp, %rsi
	movq	%r12, %rdi
	subl	%eax, %edx
	movslq	%edx, %rdx
	addq	%rdx, %rdx
	call	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_.isra.0
	cmpq	$512, %rbx
	jg	.L1027
	movq	%rbp, %rsi
	movq	%r12, %rdi
	call	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_.isra.0
.L1012:
	movq	_ZL4seen(%rip), %rbx
	movq	8+_ZL4seen(%rip), %rbp
	cmpq	%rbx, %rbp
	je	.L1007
	leaq	.LC30(%rip), %r12
	.p2align 4,,10
	.p2align 3
.L1015:
	movq	(%rbx), %rdx
	movq	%r12, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	addq	$32, %rbx
	call	__printf_chk@PLT
	cmpq	%rbx, %rbp
	jne	.L1015
	movq	_ZL4seen(%rip), %r12
	movq	8+_ZL4seen(%rip), %rbp
	cmpq	%rbp, %r12
	je	.L1007
	movq	%r12, %rbx
	.p2align 4,,10
	.p2align 3
.L1018:
	movq	(%rbx), %rdi
	leaq	16(%rbx), %rax
	cmpq	%rax, %rdi
	je	.L1017
	movq	16(%rbx), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1017:
	addq	$32, %rbx
	cmpq	%rbx, %rbp
	jne	.L1018
	movq	%r12, 8+_ZL4seen(%rip)
.L1007:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L1027:
	.cfi_restore_state
	leaq	512(%r12), %rbx
	movq	%r12, %rdi
	movq	%rbx, %rsi
	call	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_.isra.0
	cmpq	%rbx, %rbp
	je	.L1012
	.p2align 4,,10
	.p2align 3
.L1013:
	movq	%rbx, %rdi
	addq	$32, %rbx
	call	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_.isra.0
	cmpq	%rbx, %rbp
	jne	.L1013
	jmp	.L1012
	.cfi_endproc
.LFE2131:
	.size	_ZL4showPKci, .-_ZL4showPKci
	.section	.rodata.str1.1
.LC31:
	.string	"a/f1"
.LC32:
	.string	"a/f2.c"
.LC33:
	.string	"a/x/f1"
.LC34:
	.string	"a/x/y/z"
.LC35:
	.string	"b/f1"
.LC36:
	.string	".dot"
.LC37:
	.string	"c.c"
.LC38:
	.string	"d.c"
.LC39:
	.string	"q s"
.LC40:
	.string	"[x]"
.LC41:
	.string	"a"
.LC42:
	.string	"a/x"
.LC43:
	.string	"a/x/y"
.LC44:
	.string	"b"
.LC45:
	.string	".hid"
.LC46:
	.string	"la"
.LC47:
	.string	"dang"
.LC48:
	.string	"nowhere"
.LC49:
	.string	"w"
.LC50:
	.string	"int main;\n"
.LC51:
	.string	"*"
.LC52:
	.string	".*"
.LC53:
	.string	"*/f?"
.LC54:
	.string	"*/*/"
.LC55:
	.string	"[a-c]*.c"
.LC56:
	.string	"{d,c}.c"
.LC57:
	.string	"{a,b}/{f1,x/*}"
.LC58:
	.string	"none*"
.LC59:
	.string	"none"
.LC60:
	.string	"\\[x\\]"
.LC61:
	.string	"./a/../b/*"
.LC62:
	.string	"/tmp/home"
.LC63:
	.string	"HOME"
.LC64:
	.string	"~/nothing"
.LC65:
	.string	"*.c"
.LC66:
	.string	"b/*"
.LC67:
	.string	"append %d %d %s %s\n"
.LC68:
	.string	"one two"
.LC69:
	.string	"X"
.LC70:
	.string	"NO"
.LC71:
	.string	"a 'b c' \"$X\" $X"
.LC72:
	.string	"*.c \"*.c\""
	.section	.rodata.str1.8
	.align 8
.LC73:
	.string	"~/bin ${NO:-other} ${X%% *} ${#X} $((2 * (3 + 4)))"
	.align 8
.LC74:
	.string	"$(echo from; echo shell) `echo old`"
	.section	.rodata.str1.1
.LC75:
	.string	"$(echo no)"
.LC76:
	.string	"$NO"
.LC77:
	.string	"a | b"
.LC78:
	.string	"'open"
.LC79:
	.string	""
.LC80:
	.string	"a/x/up"
.LC81:
	.string	"../.."
.LC82:
	.string	"nftw"
.LC83:
	.string	"./a/"
.LC84:
	.string	"depth"
.LC85:
	.string	"moves"
.LC86:
	.string	"follows"
.LC87:
	.string	"skips"
.LC88:
	.string	"ftw"
.LC89:
	.string	"through links"
.LC90:
	.string	"stops"
.LC91:
	.string	"nothing"
.LC92:
	.string	"missing"
.LC93:
	.string	"/"
.LC94:
	.string	"%d\n"
.LC95:
	.string	"removed %d\n"
.LC96:
	.string	"caf\351"
.LC97:
	.string	"ISO-8859-1"
.LC98:
	.string	"UTF-8"
.LC99:
	.string	"caf\303\251"
.LC100:
	.string	"latin1"
.LC101:
	.string	"a\360\237\230\200"
.LC102:
	.string	"UTF-16"
	.section	.rodata
.LC103:
	.string	"\376\377"
	.string	"a\330=\336"
	.string	""
	.section	.rodata.str1.1
.LC104:
	.string	"\342\202\254"
.LC105:
	.string	"UTF-32LE"
.LC106:
	.string	"\320\237\321\200\320\270"
.LC107:
	.string	"CP1251"
.LC108:
	.string	"\360\322\311"
.LC109:
	.string	"KOI8-R"
.LC110:
	.string	"caf\303\251!"
.LC111:
	.string	"ASCII"
.LC112:
	.string	"\342\200\234x\342\200\235 \342\202\254 \344\270\200"
.LC113:
	.string	"ASCII//TRANSLIT"
.LC114:
	.string	"a\344\270\200z"
.LC115:
	.string	"ASCII//IGNORE"
.LC116:
	.string	"a\342\202"
.LC117:
	.string	"UTF-16LE"
.LC118:
	.string	"a\377"
.LC119:
	.string	"abcdef"
.LC120:
	.string	"\200"
.LC121:
	.string	"WINDOWS-1252"
.LC122:
	.string	"WCHAR_T"
.LC123:
	.string	"C.UTF-8"
.LC124:
	.string	"lasm"
.LC125:
	.string	"hello %d"
.LC126:
	.string	"mask %d\n"
.LC127:
	.string	"not this"
.LC128:
	.string	"why: %m"
.LC129:
	.string	"%s"
	.section	.text.unlikely
.LCOLDB133:
	.section	.text.startup,"ax",@progbits
.LHOTB133:
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB2134:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA2134
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	xorl	%ecx, %ecx
	movl	$2, %edx
	xorl	%esi, %esi
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	leaq	.LC37(%rip), %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	movq	%r13, %xmm3
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	leaq	.LC41(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rbp, %xmm1
	subq	$264, %rsp
	.cfi_def_cfa_offset 320
	movq	stdout(%rip), %rdi
	movq	.LC132(%rip), %xmm0
	movq	%fs:40, %rax
	movq	%rax, 248(%rsp)
	xorl	%eax, %eax
	leaq	.LC38(%rip), %rax
	leaq	208(%rsp), %r14
	movq	%rax, %xmm4
	leaq	.LC42(%rip), %rax
	leaq	128(%rsp), %r12
	movq	%rax, %xmm5
	punpcklqdq	%xmm4, %xmm3
	leaq	.LC44(%rip), %rax
	movq	%r12, %r15
	movq	%rax, %xmm6
	punpcklqdq	%xmm5, %xmm1
	movaps	%xmm3, (%rsp)
	leaq	168(%rsp), %rbx
	punpcklqdq	%xmm6, %xmm0
	movaps	%xmm1, 32(%rsp)
	movaps	%xmm0, 16(%rsp)
	call	setvbuf@PLT
	movdqa	.LC130(%rip), %xmm2
	movq	%r14, %rdi
	movaps	%xmm2, 208(%rsp)
	movdqa	.LC131(%rip), %xmm2
	movups	%xmm2, 217(%rsp)
	call	mkdtemp@PLT
	movq	%r14, %rdi
	call	chdir@PLT
	movq	%r14, %rdi
	call	strlen@PLT
	movq	8+_ZL3top(%rip), %rdx
	movq	%r14, %rcx
	xorl	%esi, %esi
	movq	%rax, %r8
	leaq	_ZL3top(%rip), %rdi
.LEHB21:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm@PLT
	leaq	.LC45(%rip), %rax
	movdqa	32(%rsp), %xmm1
	movdqa	16(%rsp), %xmm0
	movq	%rax, 160(%rsp)
	movaps	%xmm1, 128(%rsp)
	movaps	%xmm0, 144(%rsp)
	.p2align 4,,10
	.p2align 3
.L1029:
	movq	(%r15), %rdi
	movl	$493, %esi
	addq	$8, %r15
	call	mkdir@PLT
	cmpq	%r15, %rbx
	jne	.L1029
	leaq	.LC32(%rip), %rax
	leaq	.LC31(%rip), %rcx
	movdqa	(%rsp), %xmm6
	movq	%r12, %rbx
	movq	%rax, %xmm7
	movq	%rcx, %xmm0
	leaq	.LC34(%rip), %rax
	punpcklqdq	%xmm7, %xmm0
	leaq	.LC33(%rip), %rcx
	movq	%rax, %xmm4
	movaps	%xmm6, 176(%rsp)
	movaps	%xmm0, 128(%rsp)
	movq	%rcx, %xmm0
	leaq	.LC36(%rip), %rax
	leaq	.LC35(%rip), %rcx
	punpcklqdq	%xmm4, %xmm0
	movq	%rax, %xmm5
	leaq	.LC40(%rip), %rax
	movaps	%xmm0, 144(%rsp)
	movq	%rcx, %xmm0
	leaq	.LC39(%rip), %rcx
	movq	%rax, %xmm7
	punpcklqdq	%xmm5, %xmm0
	movaps	%xmm0, 160(%rsp)
	movq	%rcx, %xmm0
	punpcklqdq	%xmm7, %xmm0
	movaps	%xmm0, 192(%rsp)
	.p2align 4,,10
	.p2align 3
.L1030:
	movq	(%rbx), %rdi
	movl	$420, %edx
	movl	$65, %esi
	xorl	%eax, %eax
	addq	$8, %rbx
	call	open@PLT
	movl	%eax, %edi
	call	close@PLT
	cmpq	%r14, %rbx
	jne	.L1030
	leaq	.LC46(%rip), %r14
	movq	%rbp, %rdi
	leaq	.LC47(%rip), %r15
	movq	%r14, %rsi
	call	symlink@PLT
	movq	%r15, %rsi
	leaq	.LC48(%rip), %rdi
	call	symlink@PLT
	movq	%r13, %rdi
	leaq	.LC49(%rip), %rsi
	call	fopen@PLT
	movl	$10, %edx
	movl	$1, %esi
	leaq	.LC50(%rip), %rdi
	movq	%rax, %rcx
	movq	%rax, %r13
	call	fwrite@PLT
	movq	%r13, %rdi
	leaq	.LC51(%rip), %r13
	call	fclose@PLT
	xorl	%esi, %esi
	movq	%r13, %rdi
	call	_ZL5globsPKci
	movq	%r13, %rdi
	movl	$2, %esi
	leaq	.LC58(%rip), %r13
	call	_ZL5globsPKci
	xorl	%esi, %esi
	leaq	.LC52(%rip), %rdi
	call	_ZL5globsPKci
	xorl	%esi, %esi
	leaq	.LC53(%rip), %rdi
	call	_ZL5globsPKci
	xorl	%esi, %esi
	leaq	.LC54(%rip), %rdi
	call	_ZL5globsPKci
	xorl	%esi, %esi
	leaq	.LC55(%rip), %rdi
	call	_ZL5globsPKci
	movl	$1024, %esi
	leaq	.LC56(%rip), %rdi
	call	_ZL5globsPKci
	movl	$1024, %esi
	leaq	.LC57(%rip), %rdi
	call	_ZL5globsPKci
	xorl	%esi, %esi
	movq	%r13, %rdi
	call	_ZL5globsPKci
	movq	%r13, %rdi
	movl	$16, %esi
	leaq	48(%rsp), %r13
	call	_ZL5globsPKci
	movl	$2048, %esi
	leaq	.LC59(%rip), %rdi
	call	_ZL5globsPKci
	xorl	%esi, %esi
	leaq	.LC60(%rip), %rdi
	call	_ZL5globsPKci
	xorl	%esi, %esi
	leaq	.LC61(%rip), %rdi
	call	_ZL5globsPKci
	movl	$1, %edx
	leaq	.LC62(%rip), %rsi
	leaq	.LC63(%rip), %rdi
	call	setenv@PLT
	movl	$4112, %esi
	leaq	.LC64(%rip), %rdi
	call	_ZL5globsPKci
	movq	%r13, %rcx
	xorl	%edx, %edx
	movl	$8, %esi
	movq	$2, 64(%rsp)
	leaq	.LC65(%rip), %rdi
	call	glob@PLT
	movq	%r13, %rcx
	xorl	%edx, %edx
	movl	$40, %esi
	leaq	.LC66(%rip), %rdi
	call	glob@PLT
	movq	56(%rsp), %rax
	movl	48(%rsp), %edx
	xorl	%ecx, %ecx
	leaq	.LC67(%rip), %rsi
	movl	$2, %edi
	movq	16(%rax), %r8
	cmpq	$0, (%rax)
	movq	32(%rax), %r9
	sete	%cl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%r13, %rdi
	leaq	_ZL4tellPKcPK4statiP3FTW(%rip), %r13
	call	globfree@PLT
	movl	$1, %edx
	leaq	.LC68(%rip), %rsi
	leaq	.LC69(%rip), %rdi
	call	setenv@PLT
	leaq	.LC70(%rip), %rdi
	call	unsetenv@PLT
	xorl	%esi, %esi
	leaq	.LC71(%rip), %rdi
	call	_ZL5wordsPKci
	xorl	%esi, %esi
	leaq	.LC72(%rip), %rdi
	call	_ZL5wordsPKci
	xorl	%esi, %esi
	leaq	.LC73(%rip), %rdi
	call	_ZL5wordsPKci
	xorl	%esi, %esi
	leaq	.LC74(%rip), %rdi
	call	_ZL5wordsPKci
	movl	$4, %esi
	leaq	.LC75(%rip), %rdi
	call	_ZL5wordsPKci
	movl	$32, %esi
	leaq	.LC76(%rip), %rdi
	call	_ZL5wordsPKci
	xorl	%esi, %esi
	leaq	.LC77(%rip), %rdi
	call	_ZL5wordsPKci
	xorl	%esi, %esi
	leaq	.LC78(%rip), %rdi
	call	_ZL5wordsPKci
	leaq	.LC79(%rip), %r9
	xorl	%esi, %esi
	movq	%r9, %rdi
	call	_ZL5wordsPKci
	leaq	.LC80(%rip), %rsi
	leaq	.LC81(%rip), %rdi
	call	symlink@PLT
	movl	$1, %ecx
	movq	%r13, %rsi
	movq	%rbp, %rdi
	movl	$8, %edx
	call	nftw@PLT
	leaq	.LC82(%rip), %rdi
	movl	%eax, %esi
	call	_ZL4showPKci
	movl	$13, %ecx
	movq	%r13, %rsi
	movl	$8, %edx
	leaq	.LC83(%rip), %rdi
	call	nftw@PLT
	leaq	.LC84(%rip), %rdi
	movl	%eax, %esi
	call	_ZL4showPKci
	movl	$5, %ecx
	movq	%r13, %rsi
	movq	%rbp, %rdi
	movl	$8, %edx
	call	nftw@PLT
	leaq	.LC85(%rip), %rdi
	movl	%eax, %esi
	call	_ZL4showPKci
	xorl	%ecx, %ecx
	movl	$8, %edx
	movq	%r13, %rsi
	movq	%r15, %rdi
	leaq	_ZL5olderPKcPK4stati(%rip), %r13
	leaq	.LC99(%rip), %r15
	call	nftw@PLT
	leaq	.LC86(%rip), %rdi
	movl	%eax, %esi
	call	_ZL4showPKci
	movl	$17, %ecx
	movq	%rbp, %rdi
	movl	$8, %edx
	leaq	_ZL4skipPKcPK4statiP3FTW(%rip), %rsi
	call	nftw@PLT
	leaq	.LC87(%rip), %rdi
	movl	%eax, %esi
	call	_ZL4showPKci
	movl	$8, %edx
	movq	%r13, %rsi
	leaq	.LC43(%rip), %rdi
	call	ftw@PLT
	leaq	.LC88(%rip), %rdi
	movl	%eax, %esi
	call	_ZL4showPKci
	movl	$8, %edx
	movq	%r13, %rsi
	movq	%r14, %rdi
	call	ftw@PLT
	leaq	_ZL5stopsPKcPK4stati(%rip), %r13
	leaq	.LC89(%rip), %rdi
	movl	%eax, %esi
	leaq	.LC113(%rip), %r14
	call	_ZL4showPKci
	movl	$8, %edx
	movq	%r13, %rsi
	movq	%rbp, %rdi
	call	ftw@PLT
	leaq	.LC90(%rip), %rdi
	leaq	.LC102(%rip), %rbp
	movl	%eax, %esi
	call	_ZL4showPKci
	movq	%r13, %rsi
	leaq	.LC91(%rip), %r13
	movl	$8, %edx
	movq	%r13, %rdi
	call	ftw@PLT
	leaq	.LC92(%rip), %rdi
	movl	%eax, %esi
	call	_ZL4showPKci
	leaq	.LC93(%rip), %rdi
	call	chdir@PLT
	movl	$9, %ecx
	movq	%rbx, %rdi
	movl	$8, %edx
	leaq	_ZZ4mainENUlPKcPK4statiP3FTWE_4_FUNES0_S3_iS5_(%rip), %rsi
	call	nftw@PLT
	leaq	.LC94(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%esi, %esi
	movq	%rbx, %rdi
	leaq	.LC98(%rip), %rbx
	call	access@PLT
	leaq	.LC95(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	$100, %r8d
	movq	%rbx, %rdi
	movl	$4, %ecx
	leaq	.LC96(%rip), %rdx
	leaq	.LC97(%rip), %rsi
	call	_ZL7convertPKcS0_S0_mm
	movl	$5, %ecx
	movq	%r15, %rdx
	movq	%rbx, %rsi
	movl	$100, %r8d
	leaq	.LC100(%rip), %rdi
	call	_ZL7convertPKcS0_S0_mm
	movq	%rbp, %rdi
	movl	$5, %ecx
	movq	%rbx, %rsi
	movl	$100, %r8d
	leaq	.LC101(%rip), %rdx
	call	_ZL7convertPKcS0_S0_mm
	movq	%rbp, %rsi
	movl	$8, %ecx
	movq	%rbx, %rdi
	movl	$100, %r8d
	leaq	.LC103(%rip), %rdx
	leaq	.LC117(%rip), %rbp
	call	_ZL7convertPKcS0_S0_mm
	movl	$100, %r8d
	movl	$3, %ecx
	movq	%rbx, %rsi
	leaq	.LC104(%rip), %rdx
	leaq	.LC105(%rip), %rdi
	call	_ZL7convertPKcS0_S0_mm
	movl	$100, %r8d
	movl	$6, %ecx
	movq	%rbx, %rsi
	leaq	.LC106(%rip), %rdx
	leaq	.LC107(%rip), %rdi
	call	_ZL7convertPKcS0_S0_mm
	movl	$100, %r8d
	movq	%rbx, %rdi
	movl	$3, %ecx
	leaq	.LC108(%rip), %rdx
	leaq	.LC109(%rip), %rsi
	call	_ZL7convertPKcS0_S0_mm
	movl	$100, %r8d
	movl	$6, %ecx
	movq	%rbx, %rsi
	leaq	.LC110(%rip), %rdx
	leaq	.LC111(%rip), %rdi
	call	_ZL7convertPKcS0_S0_mm
	movl	$15, %ecx
	movq	%rbx, %rsi
	movq	%r14, %rdi
	movl	$100, %r8d
	leaq	.LC112(%rip), %rdx
	call	_ZL7convertPKcS0_S0_mm
	movl	$100, %r8d
	movl	$5, %ecx
	movq	%rbx, %rsi
	leaq	.LC114(%rip), %rdx
	leaq	.LC115(%rip), %rdi
	call	_ZL7convertPKcS0_S0_mm
	movl	$3, %ecx
	movq	%rbx, %rsi
	movq	%rbp, %rdi
	movl	$100, %r8d
	leaq	.LC116(%rip), %rdx
	call	_ZL7convertPKcS0_S0_mm
	movl	$2, %ecx
	movq	%rbx, %rsi
	movq	%rbp, %rdi
	movl	$100, %r8d
	leaq	.LC118(%rip), %rdx
	call	_ZL7convertPKcS0_S0_mm
	movl	$6, %ecx
	movq	%rbx, %rsi
	movq	%rbp, %rdi
	movl	$5, %r8d
	leaq	.LC119(%rip), %rdx
	call	_ZL7convertPKcS0_S0_mm
	movl	$100, %r8d
	movl	$1, %ecx
	leaq	.LC120(%rip), %rdx
	leaq	.LC121(%rip), %rsi
	leaq	.LC122(%rip), %rdi
	call	_ZL7convertPKcS0_S0_mm
	movl	$100, %r8d
	xorl	%ecx, %ecx
	movq	%rbx, %rsi
	leaq	.LC79(%rip), %r9
	movq	%r13, %rdi
	movq	%r9, %rdx
	call	_ZL7convertPKcS0_S0_mm
	leaq	.LC123(%rip), %rsi
	movl	$6, %edi
	call	setlocale@PLT
	movl	$5, %ecx
	movq	%r15, %rdx
	movq	%rbx, %rsi
	movl	$100, %r8d
	movq	%r14, %rdi
	call	_ZL7convertPKcS0_S0_mm
	movl	$8, %edx
	movl	$32, %esi
	leaq	.LC124(%rip), %rdi
	call	openlog@PLT
	movl	$2, %esi
	movl	$1, %edi
	call	dup2@PLT
	movl	$5, %ecx
	movl	$2, %esi
	xorl	%eax, %eax
	leaq	.LC125(%rip), %rdx
	movl	$6, %edi
	call	__syslog_chk@PLT
	movl	$31, %edi
	call	setlogmask@PLT
	leaq	.LC126(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	leaq	.LC127(%rip), %rdx
	movl	$2, %esi
	xorl	%eax, %eax
	movl	$6, %edi
	call	__syslog_chk@PLT
	call	__errno_location@PLT
	movl	$2, %esi
	movl	$3, %edi
	leaq	.LC128(%rip), %rdx
	movl	$2, (%rax)
	xorl	%eax, %eax
	call	__syslog_chk@PLT
	leaq	144(%rsp), %rax
	movl	$120, %edx
	movq	%r12, %rdi
	movl	$1500, %esi
	movq	%rax, 128(%rsp)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@PLT
.LEHE21:
	movq	128(%rsp), %rcx
	movl	$2, %esi
	xorl	%eax, %eax
	leaq	.LC129(%rip), %rdx
	movl	$3, %edi
	movb	$33, 1499(%rcx)
.LEHB22:
	call	__syslog_chk@PLT
	call	closelog@PLT
.LEHE22:
	movq	%r12, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	248(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1039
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
.L1039:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
.L1034:
	endbr64
	movq	%rax, %rbx
	jmp	.L1031
	.section	.gcc_except_table
.LLSDA2134:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE2134-.LLSDACSB2134
.LLSDACSB2134:
	.uleb128 .LEHB21-.LFB2134
	.uleb128 .LEHE21-.LEHB21
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB22-.LFB2134
	.uleb128 .LEHE22-.LEHB22
	.uleb128 .L1034-.LFB2134
	.uleb128 0
.LLSDACSE2134:
	.section	.text.startup
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC2134
	.type	main.cold, @function
main.cold:
.LFSB2134:
.L1031:
	.cfi_def_cfa_offset 320
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	movq	%r12, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	248(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1040
	movq	%rbx, %rdi
.LEHB23:
	call	_Unwind_Resume@PLT
.LEHE23:
.L1040:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2134:
	.section	.gcc_except_table
.LLSDAC2134:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC2134-.LLSDACSBC2134
.LLSDACSBC2134:
	.uleb128 .LEHB23-.LCOLDB133
	.uleb128 .LEHE23-.LEHB23
	.uleb128 0
	.uleb128 0
.LLSDACSEC2134:
	.section	.text.unlikely
	.section	.text.startup
	.size	main, .-main
	.section	.text.unlikely
	.size	main.cold, .-main.cold
.LCOLDE133:
	.section	.text.startup
.LHOTE133:
	.p2align 4
	.type	_GLOBAL__sub_I_main, @function
_GLOBAL__sub_I_main:
.LFB2792:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	leaq	__dso_handle(%rip), %rbx
	pxor	%xmm0, %xmm0
	leaq	_ZL4seen(%rip), %rsi
	movq	%rbx, %rdx
	leaq	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED1Ev(%rip), %rdi
	movq	$0, 16+_ZL4seen(%rip)
	movaps	%xmm0, _ZL4seen(%rip)
	call	__cxa_atexit@PLT
	leaq	16+_ZL3top(%rip), %rax
	movq	%rbx, %rdx
	popq	%rbx
	.cfi_def_cfa_offset 8
	movq	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED1Ev@GOTPCREL(%rip), %rdi
	leaq	-16(%rax), %rsi
	movq	%rax, _ZL3top(%rip)
	movq	$0, 8+_ZL3top(%rip)
	movb	$0, 16+_ZL3top(%rip)
	jmp	__cxa_atexit@PLT
	.cfi_endproc
.LFE2792:
	.size	_GLOBAL__sub_I_main, .-_GLOBAL__sub_I_main
	.section	.init_array,"aw"
	.align 8
	.quad	_GLOBAL__sub_I_main
	.local	_ZL3top
	.comm	_ZL3top,32,32
	.local	_ZL4seen
	.comm	_ZL4seen,24,16
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC12:
	.quad	3688503277381496880
	.quad	3976738051646829616
	.align 16
.LC13:
	.quad	3544667369688283184
	.quad	3832902143785906737
	.align 16
.LC14:
	.quad	4121136918051239473
	.quad	3689066235924983858
	.align 16
.LC15:
	.quad	3977301010190316594
	.quad	3545230328231770162
	.align 16
.LC16:
	.quad	3833465102329393715
	.quad	4121699876594726451
	.align 16
.LC17:
	.quad	3689629194468470836
	.quad	3977863968733803572
	.align 16
.LC18:
	.quad	3545793286775257140
	.quad	3834028060872880693
	.align 16
.LC19:
	.quad	4122262835138213429
	.quad	3690192153011957814
	.align 16
.LC20:
	.quad	3978426927277290550
	.quad	3546356245318744118
	.align 16
.LC21:
	.quad	3834591019416367671
	.quad	4122825793681700407
	.align 16
.LC22:
	.quad	3690755111555444792
	.quad	3978989885820777528
	.align 16
.LC23:
	.quad	3546919203862231096
	.quad	3835153977959854649
	.align 16
.LC24:
	.quad	4122263930388298034
	.quad	16106987313379638
	.align 16
.LC130:
	.quad	8314045338108130351
	.quad	8243122736171330925
	.align 16
.LC131:
	.quad	7958535042360242221
	.quad	24866934413088883
	.section	.data.rel.ro.local,"aw"
	.align 8
.LC132:
	.quad	.LC43
	.hidden	DW.ref.__gxx_personality_v0
	.weak	DW.ref.__gxx_personality_v0
	.section	.data.rel.local.DW.ref.__gxx_personality_v0,"awG",@progbits,DW.ref.__gxx_personality_v0,comdat
	.align 8
	.type	DW.ref.__gxx_personality_v0, @object
	.size	DW.ref.__gxx_personality_v0, 8
DW.ref.__gxx_personality_v0:
	.quad	__gxx_personality_v0
	.hidden	__dso_handle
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
