# exit: 0
	.file	"charsets.cpp"
	.text
	.align 2
	.p2align 4
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0, @function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0:
.LFB2010:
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
	ja	.L12
	movq	(%rdi), %rdi
	cmpq	$1, %rdx
	jne	.L4
	movzbl	(%rsi), %eax
	movb	%al, (%rdi)
	movq	(%rsp), %rbx
	movq	0(%rbp), %rdi
.L5:
	movq	%rbx, 8(%rbp)
	movb	$0, (%rdi,%rbx)
	movq	8(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L13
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
.L4:
	.cfi_restore_state
	testq	%rdx, %rdx
	je	.L5
	jmp	.L3
	.p2align 4,,10
	.p2align 3
.L12:
	movq	%rsp, %rsi
	xorl	%edx, %edx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@PLT
	movq	%rax, 0(%rbp)
	movq	%rax, %rdi
	movq	(%rsp), %rax
	movq	%rax, 16(%rbp)
.L3:
	movq	%rbx, %rdx
	movq	%r12, %rsi
	call	memcpy@PLT
	movq	(%rsp), %rbx
	movq	0(%rbp), %rdi
	jmp	.L5
.L13:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2010:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0
	.section	.rodata._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.str1.8,"aMS",@progbits,1
	.align 8
.LC0:
	.string	"basic_string: construction from null is not valid"
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC5IS3_EEPKcRKS3_,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_, @function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_:
.LFB1733:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	leaq	16(%rdi), %r13
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$24, %rsp
	.cfi_def_cfa_offset 64
	movq	%fs:40, %rax
	movq	%rax, 8(%rsp)
	xorl	%eax, %eax
	movq	%r13, (%rdi)
	testq	%rsi, %rsi
	je	.L27
	movq	%rdi, %rbx
	movq	%rsi, %rdi
	movq	%rsi, %r12
	call	strlen@PLT
	movq	%rax, (%rsp)
	movq	%rax, %rbp
	cmpq	$15, %rax
	ja	.L28
	cmpq	$1, %rax
	jne	.L19
	movzbl	(%r12), %edx
	movb	%dl, 16(%rbx)
.L20:
	movq	%rax, 8(%rbx)
	movb	$0, 0(%r13,%rax)
	movq	8(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L26
	addq	$24, %rsp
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
.L19:
	.cfi_restore_state
	testq	%rax, %rax
	je	.L20
	jmp	.L18
	.p2align 4,,10
	.p2align 3
.L28:
	movq	%rsp, %rsi
	xorl	%edx, %edx
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@PLT
	movq	%rax, (%rbx)
	movq	%rax, %r13
	movq	(%rsp), %rax
	movq	%rax, 16(%rbx)
.L18:
	movq	%r13, %rdi
	movq	%rbp, %rdx
	movq	%r12, %rsi
	call	memcpy@PLT
	movq	(%rsp), %rax
	movq	(%rbx), %r13
	jmp	.L20
.L26:
	call	__stack_chk_fail@PLT
.L27:
	movq	8(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L26
	leaq	.LC0(%rip), %rdi
	call	_ZSt19__throw_logic_errorPKc@PLT
	.cfi_endproc
.LFE1733:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
	.set	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC1:
	.string	"%s from %s: error %d\n"
.LC2:
	.string	""
.LC3:
	.string	"basic_string::append"
.LC4:
	.string	"%s from %s: "
.LC5:
	.string	" (%d, left %zu, error %d)\n"
.LC6:
	.string	"%02x"
	.section	.text.unlikely,"ax",@progbits
.LCOLDB7:
	.text
.LHOTB7:
	.p2align 4
	.type	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm, @function
_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm:
.LFB1474:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA1474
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
	movq	%rcx, %rbx
	subq	$424, %rsp
	.cfi_def_cfa_offset 480
	movq	%rdi, 48(%rsp)
	movq	%rsi, %rdi
	movq	%rsi, 64(%rsp)
	movq	%rdx, %rsi
	movq	%rdx, 72(%rsp)
	movq	%r8, 24(%rsp)
	movq	%fs:40, %rax
	movq	%rax, 408(%rsp)
	xorl	%eax, %eax
.LEHB0:
	call	iconv_open@PLT
.LEHE0:
	movq	%rax, (%rsp)
	cmpq	$-1, %rax
	je	.L71
	leaq	128(%rsp), %rax
	movb	$0, 128(%rsp)
	xorl	%r13d, %r13d
	leaq	144(%rsp), %rbp
	movq	%rax, 56(%rsp)
	movq	%rax, 112(%rsp)
	movq	(%rbx), %rax
	movq	$0, 120(%rsp)
	movq	%rax, 80(%rsp)
	movq	8(%rbx), %rax
	movq	%rax, 88(%rsp)
	call	__errno_location@PLT
	movq	%rax, %r15
	leaq	104(%rsp), %rax
	movq	%rax, 16(%rsp)
	leaq	96(%rsp), %rax
	movq	%rax, 8(%rsp)
	leaq	88(%rsp), %rax
	movq	%rax, 40(%rsp)
	leaq	80(%rsp), %rax
	movq	%rax, 32(%rsp)
	.p2align 4,,10
	.p2align 3
.L35:
	movq	24(%rsp), %rax
	movq	16(%rsp), %r8
	movq	%rbp, 96(%rsp)
	leaq	112(%rsp), %r12
	movq	8(%rsp), %rcx
	movq	(%rsp), %rdi
	movl	$0, (%r15)
	movq	40(%rsp), %rdx
	movq	32(%rsp), %rsi
	movq	%rax, 104(%rsp)
.LEHB1:
	call	iconv@PLT
	movq	%rax, %rbx
	xorl	%r14d, %r14d
	cmpq	$-1, %rax
	jne	.L32
	movl	(%r15), %r14d
.L32:
	movabsq	$4611686018427387903, %rax
	movq	96(%rsp), %rdx
	subq	120(%rsp), %rax
	subq	%rbp, %rdx
	cmpq	%rdx, %rax
	jb	.L72
	leaq	112(%rsp), %r12
	movq	%rbp, %rsi
	movq	%r12, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
	addl	$1, %r13d
	cmpl	$7, %r14d
	jne	.L56
	cmpl	$49, %r13d
	jle	.L35
.L56:
	movq	16(%rsp), %r8
	movq	8(%rsp), %rcx
	xorl	%edx, %edx
	xorl	%esi, %esi
	movq	(%rsp), %rdi
	movq	%rbp, 96(%rsp)
	movq	$256, 104(%rsp)
	call	iconv@PLT
	movabsq	$4611686018427387903, %rax
	movq	96(%rsp), %rdx
	subq	120(%rsp), %rax
	subq	%rbp, %rdx
	cmpq	%rdx, %rax
	jb	.L73
	movq	%rbp, %rsi
	movq	%r12, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
	movq	(%rsp), %rdi
	call	iconv_close@PLT
	movq	72(%rsp), %rcx
	movq	64(%rsp), %rdx
	leaq	.LC4(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	movq	112(%rsp), %rbp
	movq	120(%rsp), %r13
	leaq	.LC6(%rip), %r15
	addq	%rbp, %r13
	cmpq	%r13, %rbp
	je	.L42
	.p2align 4,,10
	.p2align 3
.L41:
	movzbl	0(%rbp), %edx
	movq	%r15, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	addq	$1, %rbp
	cmpq	%rbp, %r13
	jne	.L41
.L42:
	movq	88(%rsp), %rcx
	movl	%r14d, %r8d
	movl	%ebx, %edx
	movl	$2, %edi
	leaq	.LC5(%rip), %rsi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	48(%rsp), %rax
	movq	56(%rsp), %rbx
	movq	120(%rsp), %rcx
	leaq	16(%rax), %rdx
	movq	%rdx, (%rax)
	movq	112(%rsp), %rax
	cmpq	%rbx, %rax
	je	.L74
	movq	48(%rsp), %rbx
	movq	%rax, (%rbx)
	movq	128(%rsp), %rax
	movq	%rax, 16(%rbx)
.L50:
	movq	48(%rsp), %rax
	movq	%rcx, 8(%rax)
.L29:
	movq	408(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L70
	movq	48(%rsp), %rax
	addq	$424, %rsp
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
.L74:
	.cfi_restore_state
	leaq	1(%rcx), %rsi
	cmpl	$8, %esi
	jnb	.L44
	testb	$4, %sil
	jne	.L75
	testl	%esi, %esi
	je	.L50
	movq	56(%rsp), %rax
	movq	48(%rsp), %rbx
	movzbl	(%rax), %eax
	movb	%al, 16(%rbx)
	testb	$2, %sil
	je	.L50
	movq	56(%rsp), %rax
	movl	%esi, %esi
	movzwl	-2(%rax,%rsi), %eax
	movw	%ax, -2(%rdx,%rsi)
	jmp	.L50
	.p2align 4,,10
	.p2align 3
.L44:
	movq	56(%rsp), %rbx
	movq	48(%rsp), %r10
	movq	(%rbx), %rax
	leaq	24(%r10), %r8
	andq	$-8, %r8
	movq	%rax, 16(%r10)
	movl	%esi, %eax
	movq	-8(%rbx,%rax), %rdi
	movq	%rdi, -8(%rdx,%rax)
	subq	%r8, %rdx
	movq	%rbx, %rax
	addl	%edx, %esi
	subq	%rdx, %rax
	andl	$-8, %esi
	cmpl	$8, %esi
	jb	.L50
	andl	$-8, %esi
	xorl	%edx, %edx
.L48:
	movl	%edx, %edi
	addl	$8, %edx
	movq	(%rax,%rdi), %r9
	movq	%r9, (%r8,%rdi)
	cmpl	%esi, %edx
	jb	.L48
	jmp	.L50
.L75:
	movl	(%rbx), %eax
	movq	48(%rsp), %rdi
	movl	%esi, %esi
	movl	%eax, 16(%rdi)
	movl	-4(%rbx,%rsi), %eax
	movl	%eax, -4(%rdx,%rsi)
	jmp	.L50
.L72:
	movq	408(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L70
	leaq	.LC3(%rip), %rdi
	leaq	112(%rsp), %r12
	call	_ZSt20__throw_length_errorPKc@PLT
.L73:
	movq	408(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L70
	leaq	.LC3(%rip), %rdi
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE1:
.L71:
	call	__errno_location@PLT
	movq	64(%rsp), %rdx
	movq	72(%rsp), %rcx
	leaq	.LC1(%rip), %rsi
	movl	(%rax), %r8d
	movl	$2, %edi
	xorl	%eax, %eax
.LEHB2:
	call	__printf_chk@PLT
	movq	48(%rsp), %rdi
	leaq	104(%rsp), %rdx
	leaq	.LC2(%rip), %rsi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
.LEHE2:
	jmp	.L29
.L70:
	call	__stack_chk_fail@PLT
.L55:
	endbr64
	movq	%rax, %rbx
	jmp	.L51
	.globl	__gxx_personality_v0
	.section	.gcc_except_table,"a",@progbits
.LLSDA1474:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE1474-.LLSDACSB1474
.LLSDACSB1474:
	.uleb128 .LEHB0-.LFB1474
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB1474
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L55-.LFB1474
	.uleb128 0
	.uleb128 .LEHB2-.LFB1474
	.uleb128 .LEHE2-.LEHB2
	.uleb128 0
	.uleb128 0
.LLSDACSE1474:
	.text
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC1474
	.type	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm.cold, @function
_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm.cold:
.LFSB1474:
.L51:
	.cfi_def_cfa_offset 480
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	movq	%r12, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	408(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L76
	movq	%rbx, %rdi
.LEHB3:
	call	_Unwind_Resume@PLT
.LEHE3:
.L76:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE1474:
	.section	.gcc_except_table
.LLSDAC1474:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC1474-.LLSDACSBC1474
.LLSDACSBC1474:
	.uleb128 .LEHB3-.LCOLDB7
	.uleb128 .LEHE3-.LEHB3
	.uleb128 0
	.uleb128 0
.LLSDACSEC1474:
	.section	.text.unlikely
	.text
	.size	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm, .-_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm
	.section	.text.unlikely
	.size	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm.cold, .-_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm.cold
.LCOLDE7:
	.text
.LHOTE7:
	.section	.rodata.str1.1
.LC8:
	.string	"//TRANSLIT"
.LC9:
	.string	"SJIS"
.LC10:
	.string	"CP932"
.LC11:
	.string	"EUC-JP"
.LC12:
	.string	"EUC-JP-MS"
.LC13:
	.string	"ISO-2022-JP"
.LC14:
	.string	"ISO-2022-JP-2"
.LC15:
	.string	"ISO-2022-JP-3"
.LC16:
	.string	"EUC-JISX0213"
.LC17:
	.string	"SHIFT_JISX0213"
.LC18:
	.string	"EUC-KR"
.LC19:
	.string	"UHC"
.LC20:
	.string	"CP949"
.LC21:
	.string	"JOHAB"
.LC22:
	.string	"ISO-2022-KR"
.LC23:
	.string	"GB2312"
.LC24:
	.string	"GBK"
.LC25:
	.string	"GB18030"
.LC26:
	.string	"BIG5"
.LC27:
	.string	"BIG5-HKSCS"
.LC28:
	.string	"EUC-TW"
.LC29:
	.string	"ISO-2022-CN-EXT"
.LC30:
	.string	"UTF-7"
.LC31:
	.string	"UTF-7-IMAP"
.LC32:
	.string	"CP1255"
.LC33:
	.string	"CP1258"
.LC34:
	.string	"TCVN"
.LC35:
	.string	"IBM037"
.LC36:
	.string	"IBM1390"
.LC37:
	.string	"ISO_6937"
.LC38:
	.string	"MACINTOSH"
.LC39:
	.string	"KOI8-R"
.LC40:
	.string	"A\303\251~1\\"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC41:
	.string	"\346\227\245\346\234\254\350\252\236\343\203\206\343\202\255\343\202\271\343\203\210\343\200\201\357\276\203\357\275\275\357\276\204"
	.section	.rodata.str1.1
.LC42:
	.string	"\355\225\234\352\265\255\354\226\264 \352\260\200\352\260\201\355\236\243"
.LC43:
	.string	"\347\256\200\344\275\223\344\270\255\346\226\207"
.LC44:
	.string	"\347\271\201\351\253\224\344\270\255\346\226\207\357\274\214\350\207\272\347\201\243"
.LC45:
	.string	"Ti\341\272\277ng Vi\341\273\207t"
.LC46:
	.string	"\327\251\326\270\327\201\327\234\327\225\326\271\327\235"
.LC47:
	.string	"\320\237\321\200\320\270\320\262\320\265\321\202"
.LC48:
	.string	"UTF-8"
.LC49:
	.string	"IBM13"
.LC50:
	.string	"ISO-2022-CN"
.LC51:
	.string	"\202"
.LC52:
	.string	"a\377b"
.LC53:
	.string	"a\244 b\244\242"
.LC54:
	.string	"UTF-8//IGNORE"
.LC55:
	.string	"\2010\2010\2249\3323"
.LC56:
	.string	"\346\227\245"
.LC57:
	.string	"ASCII"
.LC58:
	.string	"EUC-XX"
.LC59:
	.string	"C"
.LC60:
	.string	"de_DE.UTF-8"
.LC61:
	.string	"da_DK.UTF-8"
.LC62:
	.string	"ja_JP.UTF-8"
.LC63:
	.string	"ko_KR.UTF-8"
.LC64:
	.string	"tr_TR.UTF-8"
.LC65:
	.string	"%s %d\n"
	.section	.rodata.str1.8
	.align 8
.LC66:
	.string	"\303\204pfel, \303\226l f\303\274r 5 \342\202\254 \342\200\223 \342\200\236Stra\303\237e\342\200\234 \303\205 \303\246 \302\275 \342\200\246"
	.section	.rodata.str1.1
.LC67:
	.string	"ASCII//TRANSLIT"
.LC68:
	.string	"\353\267\201 \342\221\240 \343\216\217"
.LC69:
	.string	"EUC-KR//TRANSLIT"
.LC70:
	.string	"\345\211\245\345\244\264 \342\200\230x\342\200\231"
.LC71:
	.string	"SJIS//TRANSLIT"
	.section	.text.unlikely
.LCOLDB77:
	.section	.text.startup,"ax",@progbits
.LHOTB77:
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1477:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA1477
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
	leaq	.LC13(%rip), %rbx
	subq	$568, %rsp
	.cfi_def_cfa_offset 624
	movq	.LC72(%rip), %xmm0
	movq	%fs:40, %rax
	movq	%rax, 552(%rsp)
	leaq	.LC10(%rip), %rax
	movq	%rax, %xmm1
	leaq	.LC12(%rip), %rax
	punpcklqdq	%xmm1, %xmm0
	movq	%rax, %xmm2
	leaq	.LC14(%rip), %rax
	movaps	%xmm0, 304(%rsp)
	movq	%rax, %xmm3
	movq	.LC73(%rip), %xmm0
	leaq	.LC16(%rip), %rax
	movq	%rax, %xmm4
	leaq	.LC18(%rip), %rax
	punpcklqdq	%xmm2, %xmm0
	movq	%rax, %xmm5
	leaq	.LC20(%rip), %rax
	movaps	%xmm0, 320(%rsp)
	movq	%rbx, %xmm0
	leaq	.LC15(%rip), %rbx
	movq	%rax, %xmm6
	punpcklqdq	%xmm3, %xmm0
	leaq	.LC21(%rip), %rax
	movaps	%xmm0, 336(%rsp)
	movq	%rbx, %xmm0
	leaq	.LC17(%rip), %rbx
	punpcklqdq	%xmm4, %xmm0
	movaps	%xmm0, 352(%rsp)
	movq	%rbx, %xmm0
	leaq	.LC19(%rip), %rbx
	punpcklqdq	%xmm5, %xmm0
	movaps	%xmm0, 368(%rsp)
	movq	%rbx, %xmm0
	leaq	.LC23(%rip), %rbx
	punpcklqdq	%xmm6, %xmm0
	movaps	%xmm0, 384(%rsp)
	movq	%rax, %xmm0
	leaq	.LC24(%rip), %rax
	movhps	.LC74(%rip), %xmm0
	movq	%rax, %xmm7
	leaq	.LC26(%rip), %rax
	movaps	%xmm0, 400(%rsp)
	movq	%rbx, %xmm0
	movq	%rax, %xmm1
	leaq	.LC27(%rip), %rbx
	punpcklqdq	%xmm7, %xmm0
	leaq	.LC28(%rip), %rax
	movaps	%xmm0, 416(%rsp)
	movq	%rax, %xmm2
	movq	.LC75(%rip), %xmm0
	leaq	.LC30(%rip), %rax
	movq	%rax, %xmm3
	leaq	.LC32(%rip), %rax
	punpcklqdq	%xmm1, %xmm0
	movq	%rax, %xmm4
	leaq	.LC34(%rip), %rax
	movaps	%xmm0, 432(%rsp)
	movq	%rbx, %xmm0
	leaq	.LC29(%rip), %rbx
	movq	%rax, %xmm5
	punpcklqdq	%xmm2, %xmm0
	leaq	.LC35(%rip), %rax
	movaps	%xmm0, 448(%rsp)
	movq	%rbx, %xmm0
	leaq	.LC31(%rip), %rbx
	punpcklqdq	%xmm3, %xmm0
	movaps	%xmm0, 464(%rsp)
	movq	%rbx, %xmm0
	leaq	.LC33(%rip), %rbx
	punpcklqdq	%xmm4, %xmm0
	movaps	%xmm0, 480(%rsp)
	movq	%rbx, %xmm0
	leaq	.LC37(%rip), %rbx
	punpcklqdq	%xmm5, %xmm0
	movaps	%xmm0, 496(%rsp)
	movq	%rax, %xmm0
	leaq	.LC38(%rip), %rax
	movhps	.LC76(%rip), %xmm0
	movq	%rax, %xmm6
	leaq	.LC39(%rip), %rax
	movaps	%xmm0, 512(%rsp)
	movq	%rbx, %xmm0
	leaq	.LC40(%rip), %rbx
	punpcklqdq	%xmm6, %xmm0
	movq	%rax, 544(%rsp)
	leaq	.LC41(%rip), %rax
	movq	%rax, %xmm7
	movaps	%xmm0, 528(%rsp)
	movq	%rbx, %xmm0
	leaq	.LC43(%rip), %rax
	punpcklqdq	%xmm7, %xmm0
	leaq	.LC42(%rip), %rbx
	movq	%rax, %xmm1
	movaps	%xmm0, 240(%rsp)
	movq	%rbx, %xmm0
	leaq	.LC45(%rip), %rax
	leaq	.LC44(%rip), %rbx
	punpcklqdq	%xmm1, %xmm0
	movq	%rax, %xmm2
	leaq	.LC47(%rip), %rax
	movaps	%xmm0, 256(%rsp)
	movq	%rbx, %xmm0
	leaq	.LC46(%rip), %rbx
	movq	%rax, %xmm3
	punpcklqdq	%xmm2, %xmm0
	leaq	304(%rsp), %rax
	movaps	%xmm0, 272(%rsp)
	movq	%rbx, %xmm0
	leaq	240(%rsp), %rbx
	movq	%rbx, 64(%rsp)
	leaq	192(%rsp), %rbx
	punpcklqdq	%xmm3, %xmm0
	movq	%rbx, 8(%rsp)
	leaq	208(%rsp), %rbx
	movq	%rbx, 16(%rsp)
	movq	%rax, 32(%rsp)
	movq	%rax, 48(%rsp)
	leaq	552(%rsp), %rax
	movq	%rax, 72(%rsp)
	movl	$1, %eax
	movaps	%xmm0, 288(%rsp)
	.p2align 4,,10
	.p2align 3
.L102:
	movq	48(%rsp), %rbx
	movq	64(%rsp), %rbp
	movq	(%rbx), %rbx
	jmp	.L100
	.p2align 4,,10
	.p2align 3
.L81:
	movq	%rdx, 160(%rsp)
	movq	16(%rax), %rdx
	movq	%rdx, 176(%rsp)
.L88:
	movq	8(%rax), %rdx
	movl	$200, %r8d
	movq	%rdx, 168(%rsp)
	leaq	.LC48(%rip), %rdx
	movq	%rcx, (%rax)
	movq	8(%rsp), %rcx
	movb	$0, 16(%rax)
	movq	160(%rsp), %rsi
	movq	$0, 8(%rax)
	leaq	96(%rsp), %rax
	movq	%rax, %rdi
	movq	%rax, 40(%rsp)
.LEHB4:
	call	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm
.LEHE4:
	movq	160(%rsp), %rdi
	cmpq	%r12, %rdi
	je	.L89
	movq	176(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L89:
	movq	128(%rsp), %rdi
	cmpq	%r14, %rdi
	je	.L90
	movq	144(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L90:
	movq	192(%rsp), %rdi
	movq	16(%rsp), %rax
	cmpq	%rax, %rdi
	je	.L91
	movq	208(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L91:
	movq	96(%rsp), %rax
	movq	104(%rsp), %r13
	movq	%rax, 24(%rsp)
	testq	%r13, %r13
	je	.L92
	movl	$5, %edx
	leaq	.LC49(%rip), %rsi
	movq	%rbx, %rdi
	call	strncmp@PLT
	testl	%eax, %eax
	je	.L92
	movl	$11, %edx
	leaq	.LC50(%rip), %rsi
	movq	%rbx, %rdi
	call	strncmp@PLT
	testl	%eax, %eax
	jne	.L185
.L92:
	movq	96(%rsp), %rdi
	leaq	112(%rsp), %rax
	cmpq	%rax, %rdi
	je	.L98
	movq	112(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L98:
	addq	$8, %rbp
	cmpq	%rbp, 32(%rsp)
	je	.L99
	leaq	.LC22(%rip), %rsi
	movq	%rbx, %rdi
	call	strcmp@PLT
.L100:
	movq	0(%rbp), %r13
	leaq	.LC2(%rip), %r12
	testl	%eax, %eax
	je	.L78
	leaq	.LC36(%rip), %rsi
	movq	%rbx, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	leaq	.LC8(%rip), %rax
	cmovne	%rax, %r12
.L78:
	movq	16(%rsp), %rax
	movq	%rax, 192(%rsp)
	testq	%r13, %r13
	je	.L186
	movq	%r13, %rdi
	leaq	144(%rsp), %r14
	leaq	128(%rsp), %r15
	call	strlen@PLT
	movq	8(%rsp), %rdi
	movq	%r13, %rsi
	leaq	0(%r13,%rax), %rdx
.LEHB5:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0
.LEHE5:
	movq	%r12, %rdi
	movq	%r14, 128(%rsp)
	call	strlen@PLT
	movq	%r12, %rsi
	movq	%r15, %rdi
	leaq	(%r12,%rax), %rdx
.LEHB6:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0
.LEHE6:
	movq	%rbx, %rdi
	call	strlen@PLT
	movq	%rbx, %rcx
	xorl	%edx, %edx
	xorl	%esi, %esi
	movq	%rax, %r8
	movq	%r15, %rdi
.LEHB7:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm@PLT
.LEHE7:
	leaq	176(%rsp), %r12
	leaq	16(%rax), %rcx
	movq	8(%rax), %rsi
	movq	%r12, 160(%rsp)
	movq	(%rax), %rdx
	cmpq	%rcx, %rdx
	jne	.L81
	addq	$1, %rsi
	movq	%r12, %r8
	movq	%rcx, %rdx
	cmpl	$8, %esi
	jnb	.L187
.L82:
	xorl	%edi, %edi
	testb	$4, %sil
	je	.L85
	movl	(%rdx), %edi
	movl	%edi, (%r8)
	movl	$4, %edi
.L85:
	testb	$2, %sil
	je	.L86
	movzwl	(%rdx,%rdi), %r9d
	movw	%r9w, (%r8,%rdi)
	addq	$2, %rdi
.L86:
	andl	$1, %esi
	je	.L88
	movzbl	(%rdx,%rdi), %edx
	movb	%dl, (%r8,%rdi)
	jmp	.L88
	.p2align 4,,10
	.p2align 3
.L99:
	addq	$8, 48(%rsp)
	movq	48(%rsp), %rax
	cmpq	%rax, 72(%rsp)
	je	.L101
	movq	(%rax), %rdi
	leaq	.LC22(%rip), %rsi
	call	strcmp@PLT
	jmp	.L102
	.p2align 4,,10
	.p2align 3
.L185:
	leaq	160(%rsp), %rax
	movq	%r12, 160(%rsp)
	movq	%rax, 56(%rsp)
	movq	%r13, 88(%rsp)
	cmpq	$15, %r13
	ja	.L188
	cmpq	$1, %r13
	jne	.L138
	movq	24(%rsp), %rax
	movzbl	(%rax), %eax
	movb	%al, 176(%rsp)
	movq	%r12, %rax
.L95:
	movq	%r13, 168(%rsp)
	movq	56(%rsp), %rcx
	movl	$7, %r8d
	movq	%rbx, %rdx
	movb	$0, (%rax,%r13)
	movq	8(%rsp), %rdi
	leaq	.LC48(%rip), %rsi
.LEHB8:
	call	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm
.LEHE8:
	movq	192(%rsp), %rdi
	movq	16(%rsp), %rax
	cmpq	%rax, %rdi
	je	.L96
	movq	208(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L96:
	movq	160(%rsp), %rdi
	cmpq	%r12, %rdi
	je	.L92
	movq	176(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
	jmp	.L92
	.p2align 4,,10
	.p2align 3
.L187:
	movl	%esi, %r9d
	xorl	%edx, %edx
	andl	$-8, %r9d
.L83:
	movl	%edx, %edi
	addl	$8, %edx
	movq	(%rcx,%rdi), %r8
	movq	%r8, (%r12,%rdi)
	cmpl	%r9d, %edx
	jb	.L83
	leaq	(%r12,%rdx), %r8
	addq	%rcx, %rdx
	jmp	.L82
	.p2align 4,,10
	.p2align 3
.L188:
	leaq	88(%rsp), %rsi
	xorl	%edx, %edx
	movq	%rax, %rdi
.LEHB9:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@PLT
.LEHE9:
	movq	%rax, 160(%rsp)
	movq	%rax, %rdi
	movq	88(%rsp), %rax
	movq	%rax, 176(%rsp)
.L94:
	movq	24(%rsp), %rsi
	movq	%r13, %rdx
	call	memcpy@PLT
	movq	88(%rsp), %r13
	movq	160(%rsp), %rax
	jmp	.L95
	.p2align 4,,10
	.p2align 3
.L138:
	movq	%r12, %rdi
	jmp	.L94
.L101:
	leaq	160(%rsp), %rbp
	leaq	88(%rsp), %rbx
	movq	%rbx, %rdx
	leaq	.LC51(%rip), %rsi
	movq	%rbp, %rdi
	movq	%rbp, 56(%rsp)
.LEHB10:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
.LEHE10:
	movq	8(%rsp), %r13
	movq	%rbp, %rcx
	movl	$200, %r8d
	leaq	.LC9(%rip), %rdx
	leaq	.LC48(%rip), %rsi
	movq	%r13, %rdi
.LEHB11:
	call	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm
.LEHE11:
	movq	%r13, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	%rbp, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	%rbx, %rdx
	leaq	.LC52(%rip), %rsi
	movq	%rbp, %rdi
.LEHB12:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
.LEHE12:
	movl	$200, %r8d
	movq	%rbp, %rcx
	leaq	.LC9(%rip), %rdx
	leaq	.LC48(%rip), %rsi
	movq	%r13, %rdi
.LEHB13:
	call	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm
.LEHE13:
	movq	%r13, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	%rbp, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	%rbx, %rdx
	leaq	.LC53(%rip), %rsi
	movq	%rbp, %rdi
.LEHB14:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
.LEHE14:
	movl	$200, %r8d
	movq	%rbp, %rcx
	leaq	.LC11(%rip), %rdx
	leaq	.LC54(%rip), %rsi
	movq	%r13, %rdi
.LEHB15:
	call	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm
.LEHE15:
	movq	%r13, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	%rbp, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	%rbx, %rdx
	leaq	.LC55(%rip), %rsi
	movq	%rbp, %rdi
.LEHB16:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
.LEHE16:
	movl	$200, %r8d
	movq	%rbp, %rcx
	leaq	.LC25(%rip), %rdx
	leaq	.LC48(%rip), %rsi
	movq	%r13, %rdi
.LEHB17:
	call	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm
.LEHE17:
	movq	%r13, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	%rbp, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	%rbx, %rdx
	leaq	.LC56(%rip), %rsi
	movq	%rbp, %rdi
.LEHB18:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
.LEHE18:
	movl	$200, %r8d
	movq	%rbp, %rcx
	leaq	.LC48(%rip), %rdx
	leaq	.LC57(%rip), %rsi
	movq	%r13, %rdi
.LEHB19:
	call	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm
.LEHE19:
	movq	%r13, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	%rbp, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	%rbx, %rdx
	leaq	.LC2(%rip), %rsi
	movq	%rbp, %rdi
.LEHB20:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
.LEHE20:
	movl	$200, %r8d
	movq	%rbp, %rcx
	leaq	.LC48(%rip), %rdx
	leaq	.LC58(%rip), %rsi
	movq	%r13, %rdi
.LEHB21:
	call	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm
.LEHE21:
	movq	%r13, %rdi
	movq	%r13, %rbx
	leaq	53+.LC66(%rip), %r13
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	%rbp, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	leaq	.LC60(%rip), %rax
	leaq	.LC59(%rip), %rcx
	movq	%rcx, %xmm0
	movq	%rax, %xmm4
	leaq	.LC61(%rip), %rcx
	punpcklqdq	%xmm4, %xmm0
	leaq	.LC62(%rip), %rax
	movq	%rax, %xmm5
	movaps	%xmm0, 192(%rsp)
	movq	%rcx, %xmm0
	leaq	.LC64(%rip), %rax
	punpcklqdq	%xmm5, %xmm0
	leaq	.LC63(%rip), %rcx
	movq	%rax, %xmm6
	movaps	%xmm0, 208(%rsp)
	movq	%rcx, %xmm0
	punpcklqdq	%xmm6, %xmm0
	movaps	%xmm0, 224(%rsp)
	.p2align 4,,10
	.p2align 3
.L109:
	movq	(%rbx), %rbp
	movl	$6, %edi
	movq	%rbp, %rsi
	call	setlocale@PLT
	xorl	%ecx, %ecx
	movq	%rbp, %rdx
	movl	$2, %edi
	testq	%rax, %rax
	leaq	.LC65(%rip), %rsi
	setne	%cl
	xorl	%eax, %eax
.LEHB22:
	call	__printf_chk@PLT
	movq	%r13, %rdx
	leaq	-53(%r13), %rsi
	movq	%r15, %rdi
	movq	%r14, 128(%rsp)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0
.LEHE22:
	movq	56(%rsp), %rdi
	movq	%r15, %rcx
	movl	$200, %r8d
	leaq	.LC48(%rip), %rdx
	leaq	.LC67(%rip), %rsi
.LEHB23:
	call	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm
.LEHE23:
	movq	160(%rsp), %rdi
	cmpq	%r12, %rdi
	je	.L103
	movq	176(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L103:
	movq	128(%rsp), %rdi
	cmpq	%r14, %rdi
	je	.L104
	movq	144(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L104:
	leaq	11+.LC68(%rip), %rdx
	movq	%r15, %rdi
	movq	%r14, 128(%rsp)
	leaq	-11(%rdx), %rsi
.LEHB24:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0
.LEHE24:
	movq	56(%rsp), %rdi
	movq	%r15, %rcx
	movl	$200, %r8d
	leaq	.LC48(%rip), %rdx
	leaq	.LC69(%rip), %rsi
.LEHB25:
	call	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm
.LEHE25:
	movq	160(%rsp), %rdi
	cmpq	%r12, %rdi
	je	.L105
	movq	176(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L105:
	movq	128(%rsp), %rdi
	cmpq	%r14, %rdi
	je	.L106
	movq	144(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L106:
	leaq	14+.LC70(%rip), %rdx
	movq	%r15, %rdi
	movq	%r14, 128(%rsp)
	leaq	-14(%rdx), %rsi
.LEHB26:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag.isra.0
.LEHE26:
	movq	56(%rsp), %rdi
	movq	%r15, %rcx
	movl	$200, %r8d
	leaq	.LC48(%rip), %rdx
	leaq	.LC71(%rip), %rsi
.LEHB27:
	call	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm
.LEHE27:
	movq	160(%rsp), %rdi
	cmpq	%r12, %rdi
	je	.L107
	movq	176(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L107:
	movq	128(%rsp), %rdi
	cmpq	%r14, %rdi
	je	.L108
	movq	144(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L108:
	addq	$8, %rbx
	cmpq	%rbx, 64(%rsp)
	jne	.L109
	movq	552(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L174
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
.L186:
	.cfi_restore_state
	movq	552(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L174
	leaq	.LC0(%rip), %rdi
.LEHB28:
	call	_ZSt19__throw_logic_errorPKc@PLT
.LEHE28:
.L174:
	call	__stack_chk_fail@PLT
.L149:
	endbr64
	movq	%rax, %rbx
	jmp	.L127
.L148:
	endbr64
	movq	%rax, %rbx
	jmp	.L127
.L147:
	endbr64
	movq	%rax, %rbx
	jmp	.L127
.L146:
	endbr64
	movq	%rax, %rbx
	jmp	.L127
.L151:
	endbr64
	movq	%rax, %rbx
	jmp	.L133
.L150:
	endbr64
	movq	%rax, %rbx
	jmp	.L133
.L152:
	endbr64
	movq	%rax, %rbx
	jmp	.L133
.L139:
	endbr64
	movq	%rax, %rbx
	jmp	.L112
.L145:
	endbr64
	movq	%rax, %rbx
	jmp	.L127
.L144:
	endbr64
	movq	%rax, %rbx
	jmp	.L127
.L142:
	endbr64
	movq	%rax, %rbx
	jmp	.L115
.L143:
	endbr64
	movq	%rax, %rbx
	jmp	.L114
.L141:
	endbr64
	movq	%rax, %rbx
	jmp	.L110
.L140:
	endbr64
	movq	%rax, %rbx
	jmp	.L111
	.section	.gcc_except_table
.LLSDA1477:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE1477-.LLSDACSB1477
.LLSDACSB1477:
	.uleb128 .LEHB4-.LFB1477
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L141-.LFB1477
	.uleb128 0
	.uleb128 .LEHB5-.LFB1477
	.uleb128 .LEHE5-.LEHB5
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB6-.LFB1477
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L139-.LFB1477
	.uleb128 0
	.uleb128 .LEHB7-.LFB1477
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L140-.LFB1477
	.uleb128 0
	.uleb128 .LEHB8-.LFB1477
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L143-.LFB1477
	.uleb128 0
	.uleb128 .LEHB9-.LFB1477
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L142-.LFB1477
	.uleb128 0
	.uleb128 .LEHB10-.LFB1477
	.uleb128 .LEHE10-.LEHB10
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB11-.LFB1477
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L144-.LFB1477
	.uleb128 0
	.uleb128 .LEHB12-.LFB1477
	.uleb128 .LEHE12-.LEHB12
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB13-.LFB1477
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L145-.LFB1477
	.uleb128 0
	.uleb128 .LEHB14-.LFB1477
	.uleb128 .LEHE14-.LEHB14
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB15-.LFB1477
	.uleb128 .LEHE15-.LEHB15
	.uleb128 .L146-.LFB1477
	.uleb128 0
	.uleb128 .LEHB16-.LFB1477
	.uleb128 .LEHE16-.LEHB16
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB17-.LFB1477
	.uleb128 .LEHE17-.LEHB17
	.uleb128 .L147-.LFB1477
	.uleb128 0
	.uleb128 .LEHB18-.LFB1477
	.uleb128 .LEHE18-.LEHB18
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB19-.LFB1477
	.uleb128 .LEHE19-.LEHB19
	.uleb128 .L148-.LFB1477
	.uleb128 0
	.uleb128 .LEHB20-.LFB1477
	.uleb128 .LEHE20-.LEHB20
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB21-.LFB1477
	.uleb128 .LEHE21-.LEHB21
	.uleb128 .L149-.LFB1477
	.uleb128 0
	.uleb128 .LEHB22-.LFB1477
	.uleb128 .LEHE22-.LEHB22
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB23-.LFB1477
	.uleb128 .LEHE23-.LEHB23
	.uleb128 .L150-.LFB1477
	.uleb128 0
	.uleb128 .LEHB24-.LFB1477
	.uleb128 .LEHE24-.LEHB24
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB25-.LFB1477
	.uleb128 .LEHE25-.LEHB25
	.uleb128 .L151-.LFB1477
	.uleb128 0
	.uleb128 .LEHB26-.LFB1477
	.uleb128 .LEHE26-.LEHB26
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB27-.LFB1477
	.uleb128 .LEHE27-.LEHB27
	.uleb128 .L152-.LFB1477
	.uleb128 0
	.uleb128 .LEHB28-.LFB1477
	.uleb128 .LEHE28-.LEHB28
	.uleb128 0
	.uleb128 0
.LLSDACSE1477:
	.section	.text.startup
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC1477
	.type	main.cold, @function
main.cold:
.LFSB1477:
.L127:
	.cfi_def_cfa_offset 624
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	movq	56(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	552(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L177
.L134:
	movq	%rbx, %rdi
.LEHB29:
	call	_Unwind_Resume@PLT
.LEHE29:
.L133:
	movq	%r15, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	552(%rsp), %rax
	subq	%fs:40, %rax
	je	.L134
.L177:
	call	__stack_chk_fail@PLT
.L110:
	leaq	160(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L111:
	movq	%r15, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L112:
	movq	8(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	552(%rsp), %rax
	subq	%fs:40, %rax
	je	.L134
	jmp	.L177
.L114:
	movq	56(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L115:
	movq	40(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	552(%rsp), %rax
	subq	%fs:40, %rax
	je	.L134
	jmp	.L177
	.cfi_endproc
.LFE1477:
	.section	.gcc_except_table
.LLSDAC1477:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC1477-.LLSDACSBC1477
.LLSDACSBC1477:
	.uleb128 .LEHB29-.LCOLDB77
	.uleb128 .LEHE29-.LEHB29
	.uleb128 0
	.uleb128 0
.LLSDACSEC1477:
	.section	.text.unlikely
	.section	.text.startup
	.size	main, .-main
	.section	.text.unlikely
	.size	main.cold, .-main.cold
.LCOLDE77:
	.section	.text.startup
.LHOTE77:
	.section	.data.rel.ro.local,"aw"
	.align 8
.LC72:
	.quad	.LC9
	.align 8
.LC73:
	.quad	.LC11
	.align 8
.LC74:
	.quad	.LC22
	.align 8
.LC75:
	.quad	.LC25
	.align 8
.LC76:
	.quad	.LC36
	.hidden	DW.ref.__gxx_personality_v0
	.weak	DW.ref.__gxx_personality_v0
	.section	.data.rel.local.DW.ref.__gxx_personality_v0,"awG",@progbits,DW.ref.__gxx_personality_v0,comdat
	.align 8
	.type	DW.ref.__gxx_personality_v0, @object
	.size	DW.ref.__gxx_personality_v0, 8
DW.ref.__gxx_personality_v0:
	.quad	__gxx_personality_v0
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
