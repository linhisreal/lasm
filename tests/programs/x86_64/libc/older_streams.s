	.file	"older_streams.cpp"
	.text
#APP
	.globl _ZSt21ios_base_library_initv
#NO_APP
	.p2align 4
	.type	_ZL4dropPv, @function
_ZL4dropPv:
.LFB2488:
	.cfi_startproc
	endbr64
	addl	$1, _ZL7dropped(%rip)
	jmp	free@PLT
	.cfi_endproc
.LFE2488:
	.size	_ZL4dropPv, .-_ZL4dropPv
	.p2align 4
	.type	_ZL4makem, @function
_ZL4makem:
.LFB2487:
	.cfi_startproc
	endbr64
	addl	$1, _ZL4made(%rip)
	jmp	malloc@PLT
	.cfi_endproc
.LFE2487:
	.size	_ZL4makem, .-_ZL4makem
	.section	.text._ZN11open_bufferD2Ev,"axG",@progbits,_ZN11open_bufferD5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZN11open_bufferD2Ev
	.type	_ZN11open_bufferD2Ev, @function
_ZN11open_bufferD2Ev:
.LFB2529:
	.cfi_startproc
	endbr64
	leaq	16+_ZTV11open_buffer(%rip), %rax
	movq	%rax, (%rdi)
	jmp	_ZNSt12strstreambufD2Ev@PLT
	.cfi_endproc
.LFE2529:
	.size	_ZN11open_bufferD2Ev, .-_ZN11open_bufferD2Ev
	.weak	_ZN11open_bufferD1Ev
	.set	_ZN11open_bufferD1Ev,_ZN11open_bufferD2Ev
	.section	.text._ZN11open_bufferD0Ev,"axG",@progbits,_ZN11open_bufferD5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZN11open_bufferD0Ev
	.type	_ZN11open_bufferD0Ev, @function
_ZN11open_bufferD0Ev:
.LFB2531:
	.cfi_startproc
	endbr64
	leaq	16+_ZTV11open_buffer(%rip), %rax
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	movq	%rax, (%rdi)
	call	_ZNSt12strstreambufD2Ev@PLT
	movq	%rbx, %rdi
	movl	$88, %esi
	popq	%rbx
	.cfi_def_cfa_offset 8
	jmp	_ZdlPvm@PLT
	.cfi_endproc
.LFE2531:
	.size	_ZN11open_bufferD0Ev, .-_ZN11open_bufferD0Ev
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC1:
	.string	"%s %d %d"
.LC2:
	.string	" %s"
.LC3:
	.string	" %s\n"
	.text
	.p2align 4
	.type	_ZL6numberfPDoFSt15to_chars_resultPcS0_fSt12chars_formatEPDoFSt17from_chars_resultPKcS6_RfS1_E, @function
_ZL6numberfPDoFSt15to_chars_resultPcS0_fSt12chars_formatEPDoFSt17from_chars_resultPKcS6_RfS1_E:
.LFB2489:
	.cfi_startproc
	pushq	%r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	xorl	%edx, %edx
	movq	%rsi, %r14
	pushq	%r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	pushq	%r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	pushq	%rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	subq	$112, %rsp
	.cfi_def_cfa_offset 160
	leaq	32(%rsp), %rbx
	movss	%xmm0, 12(%rsp)
	leaq	96(%rsp), %r13
	movq	%fs:40, %rax
	movq	%rax, 104(%rsp)
	xorl	%eax, %eax
	movq	%r13, %rsi
	movq	%rbx, %rdi
	call	*%rbp
	movl	$3, %ecx
	movq	%rbx, %rdi
	leaq	28(%rsp), %rdx
	movq	%rax, %r12
	movl	$0x00000000, 28(%rsp)
	movq	%r12, %rsi
	call	*%r14
	xorl	%r8d, %r8d
	movb	$0, (%r12)
	movl	$0, %eax
	testl	%edx, %edx
	movss	12(%rsp), %xmm1
	movq	%rbx, %rdx
	movl	$2, %edi
	sete	%r8b
	xorl	%ecx, %ecx
	leaq	.LC1(%rip), %rsi
	ucomiss	28(%rsp), %xmm1
	setnp	%cl
	cmovne	%eax, %ecx
	call	__printf_chk@PLT
	movq	%r13, %rsi
	movq	%rbx, %rdi
	movl	$1, %edx
	movss	12(%rsp), %xmm0
	call	*%rbp
	movq	%rbx, %rdx
	leaq	.LC2(%rip), %rsi
	movl	$2, %edi
	movb	$0, (%rax)
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%r13, %rsi
	movq	%rbx, %rdi
	movl	$4, %edx
	movss	12(%rsp), %xmm0
	call	*%rbp
	movq	%rbx, %rdx
	leaq	.LC3(%rip), %rsi
	movl	$2, %edi
	movb	$0, (%rax)
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	104(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L10
	addq	$112, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 48
	popq	%rbx
	.cfi_def_cfa_offset 40
	popq	%rbp
	.cfi_def_cfa_offset 32
	popq	%r12
	.cfi_def_cfa_offset 24
	popq	%r13
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	ret
.L10:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2489:
	.size	_ZL6numberfPDoFSt15to_chars_resultPcS0_fSt12chars_formatEPDoFSt17from_chars_resultPKcS6_RfS1_E, .-_ZL6numberfPDoFSt15to_chars_resultPcS0_fSt12chars_formatEPDoFSt17from_chars_resultPKcS6_RfS1_E
	.section	.rodata.str1.1
.LC5:
	.string	"%s: %d %d %a\n"
	.text
	.p2align 4
	.type	_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_, @function
_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_:
.LFB2492:
	.cfi_startproc
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movl	%edx, %r12d
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rdi, %rbx
	subq	$16, %rsp
	.cfi_def_cfa_offset 48
	movq	%fs:40, %rax
	movq	%rax, 8(%rsp)
	xorl	%eax, %eax
	movl	$0x42280000, 4(%rsp)
	call	strlen@PLT
	movl	%r12d, %ecx
	movq	%rbx, %rdi
	leaq	4(%rsp), %rdx
	leaq	(%rbx,%rax), %rsi
	call	*%rbp
	pxor	%xmm0, %xmm0
	leaq	.LC5(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %ecx
	movl	%edx, %r8d
	movl	$1, %eax
	movq	%rbx, %rdx
	subl	%ebx, %ecx
	cvtss2sd	4(%rsp), %xmm0
	call	__printf_chk@PLT
	movq	8(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L14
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
.L14:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2492:
	.size	_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_, .-_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_
	.section	.rodata._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2EPKcmRKS3_.str1.8,"aMS",@progbits,1
	.align 8
.LC6:
	.string	"basic_string: construction from null is not valid"
	.section	.rodata._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2EPKcmRKS3_.str1.1,"aMS",@progbits,1
.LC7:
	.string	"basic_string::_M_create"
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2EPKcmRKS3_,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC5EPKcmRKS3_,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2EPKcmRKS3_
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2EPKcmRKS3_, @function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2EPKcmRKS3_:
.LFB2758:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	addq	$16, %rdi
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rdx, %rbx
	movq	%rdi, 0(%rbp)
	testq	%rsi, %rsi
	jne	.L16
	testq	%rdx, %rdx
	jne	.L34
.L16:
	cmpq	$15, %rbx
	ja	.L35
	cmpq	$1, %rbx
	jne	.L21
	movzbl	(%r12), %eax
	movb	%al, 16(%rbp)
.L22:
	movq	%rbx, 8(%rbp)
	movb	$0, (%rdi,%rbx)
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L21:
	.cfi_restore_state
	testq	%rbx, %rbx
	je	.L22
	movq	%rbx, %rdx
	movq	%r12, %rsi
	call	memcpy@PLT
	movq	0(%rbp), %rdi
.L38:
	movq	%rbx, 8(%rbp)
	movb	$0, (%rdi,%rbx)
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L35:
	.cfi_restore_state
	testq	%rbx, %rbx
	js	.L36
	movq	%rbx, %rdi
	addq	$1, %rdi
	js	.L37
	call	_Znwm@PLT
	movq	%rbx, 16(%rbp)
	movq	%rbx, %rdx
	movq	%r12, %rsi
	movq	%rax, 0(%rbp)
	movq	%rax, %rdi
	call	memcpy@PLT
	movq	0(%rbp), %rdi
	jmp	.L38
.L34:
	leaq	.LC6(%rip), %rdi
	call	_ZSt19__throw_logic_errorPKc@PLT
	.p2align 4,,10
	.p2align 3
.L37:
	call	_ZSt17__throw_bad_allocv@PLT
.L36:
	leaq	.LC7(%rip), %rdi
	call	_ZSt20__throw_length_errorPKc@PLT
	.cfi_endproc
.LFE2758:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2EPKcmRKS3_, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2EPKcmRKS3_
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1EPKcmRKS3_
	.set	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1EPKcmRKS3_,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2EPKcmRKS3_
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv, @function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv:
.LFB2918:
	.cfi_startproc
	endbr64
	movq	(%rdi), %rax
	leaq	16(%rdi), %rdx
	cmpq	%rdx, %rax
	je	.L39
	movq	16(%rdi), %rsi
	movq	%rax, %rdi
	addq	$1, %rsi
	jmp	_ZdlPvm@PLT
	.p2align 4,,10
	.p2align 3
.L39:
	ret
	.cfi_endproc
.LFE2918:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	.section	.rodata.str1.1
.LC8:
	.string	"numbers "
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC10:
	.string	" and enough text to grow the buffer twice"
	.section	.rodata.str1.1
.LC11:
	.string	" | "
.LC12:
	.string	"\n"
.LC13:
	.string	"0123456789abcdef"
.LC14:
	.string	"cd"
.LC15:
	.string	"12 0x1f word rest"
.LC16:
	.string	" "
.LC17:
	.string	"abcdef"
.LC18:
	.string	"one two "
.LC19:
	.string	"TWO"
.LC20:
	.string	"read"
.LC28:
	.string	"65519.99"
.LC29:
	.string	"65520"
.LC30:
	.string	"1.00048828125"
	.section	.rodata.str1.8
	.align 8
.LC31:
	.string	"1.000488281250000000000000000000000001"
	.section	.rodata.str1.1
.LC32:
	.string	"1.001p3"
.LC33:
	.string	"1.0020000000000000001p3"
.LC34:
	.string	"1e-9"
.LC35:
	.string	"3.4e38"
.LC36:
	.string	"1.00390625"
	.section	.rodata.str1.8
	.align 8
.LC37:
	.string	"1.0039062500000000000000000000000001"
	.section	.rodata.str1.1
.LC38:
	.string	"-inf"
	.section	.text.unlikely,"ax",@progbits
.LCOLDB39:
	.section	.text.startup,"ax",@progbits
.LHOTB39:
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB2493:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA2493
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
	subq	$2824, %rsp
	.cfi_def_cfa_offset 2880
	movq	%fs:40, %rax
	movq	%rax, 2808(%rsp)
	xorl	%eax, %eax
	leaq	544(%rsp), %rbx
	movq	%rbx, %rdi
	movq	%rbx, 56(%rsp)
	movq	%rbx, %r14
.LEHB0:
	call	_ZNSt10ostrstreamC1Ev@PLT
.LEHE0:
	leaq	.LC8(%rip), %rsi
	movq	%rbx, %rdi
.LEHB1:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movq	%rax, %rdi
	movl	$42, %esi
	call	_ZNSolsEi@PLT
	movq	%rax, %rdi
	movl	$32, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movsd	.LC9(%rip), %xmm0
	movq	%rax, %rdi
	call	_ZNSo9_M_insertIdEERSoT_@PLT
	movq	%rax, %rdi
	leaq	.LC10(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movq	%rax, %rdi
	xorl	%esi, %esi
	call	_ZNSo3putEc@PLT
	movq	%rbx, %rdi
	call	_ZNSt10ostrstream3strEv@PLT
	leaq	_ZSt4cout(%rip), %rdi
	movq	%rax, %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movq	%rax, %rdi
	leaq	.LC11(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movq	%r14, %rdi
	movq	%rax, %rbx
	call	_ZNKSt10ostrstream6pcountEv@PLT
	movq	%rbx, %rdi
	movl	%eax, %esi
	call	_ZNSolsEi@PLT
	movq	%rax, %rdi
	leaq	.LC12(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movq	%r14, %rdi
	xorl	%esi, %esi
	leaq	912(%rsp), %r14
	call	_ZNSt10ostrstream6freezeEb@PLT
	leaq	2772(%rsp), %rbp
	movl	$16, %ecx
	movq	%r14, %rdi
	movl	$12, %edx
	movq	%rbp, %rsi
	movq	%r14, 72(%rsp)
	call	_ZNSt10ostrstreamC1EPciSt13_Ios_Openmode@PLT
.LEHE1:
	leaq	.LC13(%rip), %rsi
	movq	%r14, %rdi
.LEHB2:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movl	1040(%rsp), %eax
	xorl	%esi, %esi
	leaq	_ZSt4cout(%rip), %rdi
	testl	%eax, %eax
	sete	%sil
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movl	1040(%rsp), %esi
	movq	%rax, %rdi
	andl	$1, %esi
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movq	%r14, %rdi
	movq	%rax, %rbx
	call	_ZNKSt10ostrstream6pcountEv@PLT
	movq	%rbx, %rdi
	movl	%eax, %esi
	call	_ZNSolsEi@PLT
	movq	%r14, %rdi
	leaq	112(%rsp), %r13
	movq	%rax, %rbx
	call	_ZNKSt10ostrstream6pcountEv@PLT
	movq	%r13, %rcx
	movq	%rbp, %rsi
	movq	%r13, 24(%rsp)
	leaq	2384(%rsp), %r14
	movslq	%eax, %rdx
	movq	%r14, %rdi
	movq	%r14, 16(%rsp)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1EPKcmRKS3_
.LEHE2:
	movq	2392(%rsp), %rdx
	movq	2384(%rsp), %rsi
	movq	%rbx, %rdi
.LEHB3:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	%rax, %rdi
	leaq	.LC12(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
.LEHE3:
	movq	%r14, %rdi
	leaq	1280(%rsp), %r15
	leaq	2784(%rsp), %rbx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$1, %ecx
	movq	%rbx, %rsi
	movq	%r15, %rdi
	movl	$14, %edx
	movq	%r15, 32(%rsp)
	movq	$25185, 2784(%rsp)
	movq	$0, 2792(%rsp)
.LEHB4:
	call	_ZNSt10ostrstreamC1EPciSt13_Ios_Openmode@PLT
.LEHE4:
	leaq	.LC14(%rip), %rsi
	movq	%r15, %rdi
.LEHB5:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movq	%rax, %rdi
	xorl	%esi, %esi
	call	_ZNSo3putEc@PLT
	movq	%rbx, %rsi
	leaq	_ZSt4cout(%rip), %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movq	%r15, %rdi
	movq	%rax, %rbx
	call	_ZNKSt10ostrstream6pcountEv@PLT
	movq	%rbx, %rdi
	movl	%eax, %esi
	call	_ZNSolsEi@PLT
	movq	%rax, %rdi
	leaq	.LC12(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	leaq	1648(%rsp), %r15
	leaq	.LC15(%rip), %rsi
	movq	%r15, %rdi
	movq	%r15, 40(%rsp)
	call	_ZNSt10istrstreamC1EPKc@PLT
.LEHE5:
	leaq	224(%rsp), %rax
	movq	%r15, %rdi
	leaq	104(%rsp), %r12
	movq	$0, 216(%rsp)
	movq	%rax, 208(%rsp)
	movq	%r12, %rsi
	leaq	208(%rsp), %rax
	movb	$0, 224(%rsp)
	movq	%rax, 8(%rsp)
.LEHB6:
	call	_ZNSirsERi@PLT
	movq	%rax, %rdi
	movq	(%rax), %rax
	leaq	108(%rsp), %rsi
	movq	-24(%rax), %rdx
	addq	%rdi, %rdx
	movl	24(%rdx), %eax
	andl	$-75, %eax
	orl	$8, %eax
	movl	%eax, 24(%rdx)
	leaq	208(%rsp), %rax
	movq	%rax, 8(%rsp)
	call	_ZNSirsERi@PLT
	leaq	208(%rsp), %rbp
	movq	%rax, %rdi
	movq	%rbp, %rsi
	movq	%rbp, 8(%rsp)
	call	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE@PLT
	movl	104(%rsp), %esi
	leaq	_ZSt4cout(%rip), %rdi
	call	_ZNSolsEi@PLT
	movq	%rax, %rdi
	leaq	.LC16(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movl	108(%rsp), %esi
	movq	%rax, %rdi
	call	_ZNSolsEi@PLT
	movq	%rax, %rdi
	leaq	.LC16(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movq	216(%rsp), %rdx
	movq	208(%rsp), %rsi
	movq	%rax, %rdi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	%r15, %rdi
	movq	%rax, %rbx
	call	_ZNSi5tellgEv@PLT
	movq	%rax, %rsi
	movq	%rbx, %rdi
	call	_ZNSo9_M_insertIlEERSoT_@PLT
	movl	$3, %esi
	xorl	%edx, %edx
	movq	%r15, %rdi
	call	_ZNSi5seekgESt4fposI11__mbstate_tE@PLT
	movq	%rbp, %rsi
	movq	%r15, %rdi
	movq	%rbp, %rbx
	call	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE@PLT
	movl	$2, %edx
	movq	$-4, %rsi
	movq	%r15, %rdi
	call	_ZNSi5seekgElSt12_Ios_Seekdir@PLT
.LEHE6:
	leaq	240(%rsp), %rax
	movq	%r15, %rdi
	movq	$0, 248(%rsp)
	movq	%rax, 48(%rsp)
	movq	%rax, %rsi
	leaq	256(%rsp), %rax
	movq	%rax, 240(%rsp)
	movb	$0, 256(%rsp)
.LEHB7:
	call	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE@PLT
	movq	216(%rsp), %rdx
	movq	208(%rsp), %rsi
	leaq	_ZSt4cout(%rip), %rdi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	248(%rsp), %rdx
	movq	240(%rsp), %rsi
	movq	%rax, %rdi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movl	1784(%rsp), %esi
	movq	%rax, %rdi
	shrl	%esi
	andl	$1, %esi
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movq	%rax, %rdi
	leaq	.LC12(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	leaq	2016(%rsp), %rbp
	movl	$3, %edx
	leaq	.LC17(%rip), %rsi
	movq	%rbp, %rdi
	movq	%rbp, 64(%rsp)
	call	_ZNSt10istrstreamC1EPKcl@PLT
.LEHE7:
	movq	%rbx, %rsi
	movq	%rbp, %rdi
	movq	%rbx, %r15
.LEHB8:
	call	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE@PLT
	movq	216(%rsp), %rdx
	movq	208(%rsp), %rsi
	leaq	_ZSt4cout(%rip), %rdi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	%rax, %rdi
	leaq	.LC12(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movq	%r14, %rdi
	call	_ZNSt9strstreamC1Ev@PLT
.LEHE8:
	leaq	2400(%rsp), %rbx
	leaq	.LC18(%rip), %rsi
	movq	%rbx, %rdi
.LEHB9:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movq	%rax, %rdi
	movl	$3, %esi
	call	_ZNSolsEi@PLT
	movq	%r15, %rsi
	movq	%r14, %rdi
	call	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE@PLT
	movq	216(%rsp), %rdx
	movq	208(%rsp), %rsi
	leaq	_ZSt4cout(%rip), %rdi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	%r14, %rdi
	movq	%rax, %rbp
	call	_ZNKSt9strstream6pcountEv@PLT
	movq	%rbp, %rdi
	movl	%eax, %esi
	call	_ZNSolsEi@PLT
	movq	%r15, %rsi
	movq	%r14, %rdi
	call	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE@PLT
	movq	%rax, %rdi
	movq	%r12, %rsi
	call	_ZNSirsERi@PLT
	movq	216(%rsp), %rdx
	movq	208(%rsp), %rsi
	leaq	_ZSt4cout(%rip), %rdi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movl	104(%rsp), %esi
	movq	%rax, %rdi
	call	_ZNSolsEi@PLT
	movl	2528(%rsp), %esi
	movq	%rax, %rdi
	shrl	%esi
	andl	$1, %esi
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	leaq	2496(%rsp), %rdi
	xorl	%esi, %esi
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate@PLT
	movl	$4, %esi
	xorl	%edx, %edx
	movq	%rbx, %rdi
	call	_ZNSo5seekpESt4fposI11__mbstate_tE@PLT
	leaq	.LC19(%rip), %rsi
	movq	%rbx, %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	xorl	%esi, %esi
	xorl	%edx, %edx
	movq	%r14, %rdi
	call	_ZNSi5seekgESt4fposI11__mbstate_tE@PLT
	movq	%r15, %rsi
	movq	%r14, %rdi
	call	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE@PLT
	movq	%rax, %rdi
	movq	%r15, %rsi
	call	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE@PLT
	movq	216(%rsp), %rdx
	movq	208(%rsp), %rsi
	leaq	_ZSt4cout(%rip), %rdi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	%r14, %rdi
	movq	%rax, %rbp
	call	_ZNSi5tellgEv@PLT
	movq	%rax, %rsi
	movq	%rbp, %rdi
	call	_ZNSo9_M_insertIlEERSoT_@PLT
	movq	%rbx, %rdi
	movq	%rax, %rbp
	call	_ZNSo5tellpEv@PLT
	movq	%rax, %rsi
	movq	%rbp, %rdi
	call	_ZNSo9_M_insertIlEERSoT_@PLT
	movq	%rax, %rdi
	leaq	.LC12(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	xorl	%esi, %esi
	movq	%rbx, %rdi
	call	_ZNSo3putEc@PLT
	leaq	_ZL4dropPv(%rip), %rdx
	leaq	_ZL4makem(%rip), %rsi
	movq	%r13, %rdi
	movq	%r13, %rbx
	call	_ZNSt12strstreambufC1EPFPvmEPFvS0_E@PLT
.LEHE9:
	leaq	272(%rsp), %r13
	movq	%rbx, %rsi
	movq	%r13, %rdi
.LEHB10:
	call	_ZNSoC1EPSt15basic_streambufIcSt11char_traitsIcEE@PLT
.LEHE10:
	xorl	%ebx, %ebx
	leaq	16+_ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %r14
	leaq	24+_ZTVSo(%rip), %r15
	.p2align 4,,10
	.p2align 3
.L42:
	movl	%ebx, %esi
	movq	%r13, %rdi
	movq	%r14, %r12
	movq	%r15, %rbp
.LEHB11:
	call	_ZNSolsEi@PLT
	addl	$1, %ebx
	cmpl	$30, %ebx
	jne	.L42
	movq	24(%rsp), %r15
	leaq	16+_ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %r12
	leaq	24+_ZTVSo(%rip), %rbp
	movq	%r15, %rdi
	call	_ZNKSt12strstreambuf6pcountEv@PLT
	leaq	_ZSt4cout(%rip), %rdi
	movl	%eax, %esi
	call	_ZNSolsEi@PLT
	movq	%rax, %rdi
	leaq	.LC16(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movl	_ZL4made(%rip), %esi
	movq	%rax, %rdi
	call	_ZNSolsEi@PLT
	movq	%rbp, %xmm1
	movq	%r12, %xmm2
	movl	_ZL7dropped(%rip), %esi
	movq	%rax, %rdi
	punpcklqdq	%xmm2, %xmm1
	movaps	%xmm1, 80(%rsp)
	call	_ZNSolsEi@PLT
.LEHE11:
	movdqa	80(%rsp), %xmm1
	leaq	280(%rsp), %rdi
	movaps	%xmm1, 272(%rsp)
	call	_ZNSt8ios_baseD2Ev@PLT
	movq	%r15, %rdi
	call	_ZNSt12strstreambufD1Ev@PLT
	leaq	.LC16(%rip), %rsi
	leaq	_ZSt4cout(%rip), %rdi
.LEHB12:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movl	_ZL4made(%rip), %esi
	movq	%rax, %rdi
	call	_ZNSolsEi@PLT
	movl	_ZL7dropped(%rip), %esi
	movq	%rax, %rdi
	call	_ZNSolsEi@PLT
	movq	%rax, %rdi
	leaq	.LC12(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
.LEHE12:
	movq	%r15, %rdi
	xorl	%edx, %edx
	leaq	.LC20(%rip), %rsi
	call	_ZNSt12strstreambufC2EPKcl@PLT
	leaq	16+_ZTV11open_buffer(%rip), %r12
	movq	%r15, %rdi
	movq	%r12, 112(%rsp)
.LEHB13:
	call	_ZNSt15basic_streambufIcSt11char_traitsIcEE6sbumpcEv@PLT
	movsbl	%al, %esi
	leaq	_ZSt4cout(%rip), %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movq	%r15, %rdi
	movq	%rax, %rbx
	call	_ZNSt15basic_streambufIcSt11char_traitsIcEE6sbumpcEv@PLT
	movsbl	%al, %esi
	movq	%rbx, %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movl	$120, %esi
	movq	%r15, %rdi
	movq	%rax, %rbx
	call	_ZNSt15basic_streambufIcSt11char_traitsIcEE9sputbackcEc@PLT
	movl	%eax, %esi
	movq	%rbx, %rdi
	call	_ZNSolsEi@PLT
	movl	$101, %esi
	movq	%r15, %rdi
	movq	%rax, %rbx
	call	_ZNSt15basic_streambufIcSt11char_traitsIcEE9sputbackcEc@PLT
	movsbl	%al, %esi
	movq	%rbx, %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movl	$122, %esi
	movq	%r15, %rdi
	movq	%rax, %rbx
	call	_ZNSt15basic_streambufIcSt11char_traitsIcEE5sputcEc@PLT
	movl	%eax, %esi
	movq	%rbx, %rdi
	call	_ZNSolsEi@PLT
	movq	%r15, %rdi
	movq	%rax, %rbx
	call	_ZNSt15basic_streambufIcSt11char_traitsIcEE8in_availEv@PLT
	movq	%rax, %rsi
	movq	%rbx, %rdi
	call	_ZNSo9_M_insertIlEERSoT_@PLT
	movq	%rax, %rdi
	leaq	.LC12(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movq	_ZSt22__from_chars_float16_tPKcS0_RfSt12chars_format@GOTPCREL(%rip), %rbx
	movq	_ZSt20__to_chars_float16_tPcS_fSt12chars_format@GOTPCREL(%rip), %rbp
	movss	.LC21(%rip), %xmm0
	movq	%rbx, %rsi
	movq	%rbp, %rdi
	call	_ZL6numberfPDoFSt15to_chars_resultPcS0_fSt12chars_formatEPDoFSt17from_chars_resultPKcS6_RfS1_E
	movss	.LC22(%rip), %xmm0
	movq	%rbx, %rsi
	movq	%rbp, %rdi
	call	_ZL6numberfPDoFSt15to_chars_resultPcS0_fSt12chars_formatEPDoFSt17from_chars_resultPKcS6_RfS1_E
	movss	.LC23(%rip), %xmm0
	movq	%rbx, %rsi
	movq	%rbp, %rdi
	call	_ZL6numberfPDoFSt15to_chars_resultPcS0_fSt12chars_formatEPDoFSt17from_chars_resultPKcS6_RfS1_E
	movss	.LC24(%rip), %xmm0
	movq	%rbx, %rsi
	movq	%rbp, %rdi
	call	_ZL6numberfPDoFSt15to_chars_resultPcS0_fSt12chars_formatEPDoFSt17from_chars_resultPKcS6_RfS1_E
	movq	_ZSt23__from_chars_bfloat16_tPKcS0_RfSt12chars_format@GOTPCREL(%rip), %rbp
	movq	_ZSt21__to_chars_bfloat16_tPcS_fSt12chars_format@GOTPCREL(%rip), %r13
	movss	.LC25(%rip), %xmm0
	movq	%rbp, %rsi
	movq	%r13, %rdi
	call	_ZL6numberfPDoFSt15to_chars_resultPcS0_fSt12chars_formatEPDoFSt17from_chars_resultPKcS6_RfS1_E
	movss	.LC26(%rip), %xmm0
	movq	%rbp, %rsi
	movq	%r13, %rdi
	call	_ZL6numberfPDoFSt15to_chars_resultPcS0_fSt12chars_formatEPDoFSt17from_chars_resultPKcS6_RfS1_E
	movss	.LC27(%rip), %xmm0
	movq	%rbp, %rsi
	movq	%r13, %rdi
	call	_ZL6numberfPDoFSt15to_chars_resultPcS0_fSt12chars_formatEPDoFSt17from_chars_resultPKcS6_RfS1_E
	movl	$3, %edx
	movq	%rbx, %rsi
	leaq	.LC28(%rip), %rdi
	call	_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_
	movl	$3, %edx
	movq	%rbx, %rsi
	leaq	.LC29(%rip), %rdi
	call	_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_
	movl	$3, %edx
	movq	%rbx, %rsi
	leaq	.LC30(%rip), %rdi
	call	_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_
	movl	$3, %edx
	movq	%rbx, %rsi
	leaq	.LC31(%rip), %rdi
	call	_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_
	movl	$4, %edx
	movq	%rbx, %rsi
	leaq	.LC32(%rip), %rdi
	call	_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_
	movl	$4, %edx
	movq	%rbx, %rsi
	leaq	.LC33(%rip), %rdi
	call	_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_
	movl	$3, %edx
	movq	%rbx, %rsi
	leaq	.LC34(%rip), %rdi
	call	_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_
	movl	$3, %edx
	movq	%rbp, %rsi
	leaq	.LC35(%rip), %rdi
	call	_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_
	movl	$3, %edx
	movq	%rbp, %rsi
	leaq	.LC36(%rip), %rdi
	call	_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_
	movl	$3, %edx
	movq	%rbp, %rsi
	leaq	.LC37(%rip), %rdi
	call	_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_
	movl	$3, %edx
	movq	%rbp, %rsi
	leaq	.LC38(%rip), %rdi
	call	_ZL5readsPKcPDoFSt17from_chars_resultS0_S0_RfSt12chars_formatES3_
.LEHE13:
	movq	%r15, %rdi
	movq	%r12, 112(%rsp)
	call	_ZNSt12strstreambufD2Ev@PLT
	movq	16(%rsp), %rdi
	call	_ZNSt9strstreamD1Ev@PLT
	movq	64(%rsp), %rdi
	call	_ZNSt10istrstreamD1Ev@PLT
	movq	48(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	8(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	40(%rsp), %rdi
	call	_ZNSt10istrstreamD1Ev@PLT
	movq	32(%rsp), %rdi
	call	_ZNSt10ostrstreamD1Ev@PLT
	movq	72(%rsp), %rdi
	call	_ZNSt10ostrstreamD1Ev@PLT
	movq	56(%rsp), %rdi
	call	_ZNSt10ostrstreamD1Ev@PLT
	movq	2808(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L70
	addq	$2824, %rsp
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
.L70:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
.L66:
	endbr64
	movq	%rax, %rbx
	jmp	.L48
.L65:
	endbr64
	movq	%rax, %rbx
	jmp	.L45
.L64:
	endbr64
	movq	%rax, %rbx
	jmp	.L46
.L63:
	endbr64
	movq	%rax, %rbx
	jmp	.L47
.L62:
	endbr64
	movq	%rax, %rbx
	jmp	.L49
.L61:
	endbr64
	movq	%rax, %rbx
	jmp	.L50
.L60:
	endbr64
	movq	%rax, %rbx
	jmp	.L51
.L59:
	endbr64
	movq	%rax, %rbx
	jmp	.L52
.L58:
	endbr64
	movq	%rax, %rbx
	jmp	.L43
.L57:
	endbr64
	movq	%rax, %rbx
	jmp	.L44
.L56:
	endbr64
	movq	%rax, %rbx
	jmp	.L53
	.globl	__gxx_personality_v0
	.section	.gcc_except_table,"a",@progbits
.LLSDA2493:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE2493-.LLSDACSB2493
.LLSDACSB2493:
	.uleb128 .LEHB0-.LFB2493
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB2493
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L56-.LFB2493
	.uleb128 0
	.uleb128 .LEHB2-.LFB2493
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L57-.LFB2493
	.uleb128 0
	.uleb128 .LEHB3-.LFB2493
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L58-.LFB2493
	.uleb128 0
	.uleb128 .LEHB4-.LFB2493
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L57-.LFB2493
	.uleb128 0
	.uleb128 .LEHB5-.LFB2493
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L59-.LFB2493
	.uleb128 0
	.uleb128 .LEHB6-.LFB2493
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L60-.LFB2493
	.uleb128 0
	.uleb128 .LEHB7-.LFB2493
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L61-.LFB2493
	.uleb128 0
	.uleb128 .LEHB8-.LFB2493
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L62-.LFB2493
	.uleb128 0
	.uleb128 .LEHB9-.LFB2493
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L63-.LFB2493
	.uleb128 0
	.uleb128 .LEHB10-.LFB2493
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L64-.LFB2493
	.uleb128 0
	.uleb128 .LEHB11-.LFB2493
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L65-.LFB2493
	.uleb128 0
	.uleb128 .LEHB12-.LFB2493
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L63-.LFB2493
	.uleb128 0
	.uleb128 .LEHB13-.LFB2493
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L66-.LFB2493
	.uleb128 0
.LLSDACSE2493:
	.section	.text.startup
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC2493
	.type	main.cold, @function
main.cold:
.LFSB2493:
.L48:
	.cfi_def_cfa_offset 2880
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	movq	24(%rsp), %rdi
	movq	%r12, 112(%rsp)
	call	_ZNSt12strstreambufD2Ev@PLT
.L47:
	movq	16(%rsp), %rdi
	call	_ZNSt9strstreamD1Ev@PLT
.L49:
	movq	64(%rsp), %rdi
	call	_ZNSt10istrstreamD1Ev@PLT
.L50:
	movq	48(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L51:
	movq	8(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	40(%rsp), %rdi
	call	_ZNSt10istrstreamD1Ev@PLT
.L52:
	movq	32(%rsp), %rdi
	call	_ZNSt10ostrstreamD1Ev@PLT
.L44:
	movq	72(%rsp), %rdi
	call	_ZNSt10ostrstreamD1Ev@PLT
.L53:
	movq	56(%rsp), %rdi
	call	_ZNSt10ostrstreamD1Ev@PLT
	movq	2808(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L71
	movq	%rbx, %rdi
.LEHB14:
	call	_Unwind_Resume@PLT
.LEHE14:
.L45:
	movq	%rbp, %xmm0
	movq	%r12, %xmm3
	leaq	280(%rsp), %rdi
	punpcklqdq	%xmm3, %xmm0
	movaps	%xmm0, 272(%rsp)
	call	_ZNSt8ios_baseD2Ev@PLT
.L46:
	movq	24(%rsp), %rdi
	call	_ZNSt12strstreambufD1Ev@PLT
	jmp	.L47
.L71:
	call	__stack_chk_fail@PLT
.L43:
	movq	16(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L44
	.cfi_endproc
.LFE2493:
	.section	.gcc_except_table
.LLSDAC2493:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC2493-.LLSDACSBC2493
.LLSDACSBC2493:
	.uleb128 .LEHB14-.LCOLDB39
	.uleb128 .LEHE14-.LEHB14
	.uleb128 0
	.uleb128 0
.LLSDACSEC2493:
	.section	.text.unlikely
	.section	.text.startup
	.size	main, .-main
	.section	.text.unlikely
	.size	main.cold, .-main.cold
.LCOLDE39:
	.section	.text.startup
.LHOTE39:
	.weak	_ZTS11open_buffer
	.section	.rodata._ZTS11open_buffer,"aG",@progbits,_ZTS11open_buffer,comdat
	.align 8
	.type	_ZTS11open_buffer, @object
	.size	_ZTS11open_buffer, 14
_ZTS11open_buffer:
	.string	"11open_buffer"
	.weak	_ZTI11open_buffer
	.section	.data.rel.ro._ZTI11open_buffer,"awG",@progbits,_ZTI11open_buffer,comdat
	.align 8
	.type	_ZTI11open_buffer, @object
	.size	_ZTI11open_buffer, 24
_ZTI11open_buffer:
	.quad	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	_ZTS11open_buffer
	.quad	_ZTISt12strstreambuf
	.weak	_ZTV11open_buffer
	.section	.data.rel.ro._ZTV11open_buffer,"awG",@progbits,_ZTV11open_buffer,comdat
	.align 8
	.type	_ZTV11open_buffer, @object
	.size	_ZTV11open_buffer, 128
_ZTV11open_buffer:
	.quad	0
	.quad	_ZTI11open_buffer
	.quad	_ZN11open_bufferD1Ev
	.quad	_ZN11open_bufferD0Ev
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE5imbueERKSt6locale
	.quad	_ZNSt12strstreambuf6setbufEPcl
	.quad	_ZNSt12strstreambuf7seekoffElSt12_Ios_SeekdirSt13_Ios_Openmode
	.quad	_ZNSt12strstreambuf7seekposESt4fposI11__mbstate_tESt13_Ios_Openmode
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE4syncEv
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE9showmanycEv
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE6xsgetnEPcl
	.quad	_ZNSt12strstreambuf9underflowEv
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE5uflowEv
	.quad	_ZNSt12strstreambuf9pbackfailEi
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE6xsputnEPKcl
	.quad	_ZNSt12strstreambuf8overflowEi
	.local	_ZL7dropped
	.comm	_ZL7dropped,4,4
	.local	_ZL4made
	.comm	_ZL4made,4,4
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC9:
	.long	0
	.long	1074003968
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC21:
	.long	1036828672
	.align 4
.LC22:
	.long	1199562752
	.align 4
.LC23:
	.long	864026624
	.align 4
.LC24:
	.long	-1068957696
	.align 4
.LC25:
	.long	1036845056
	.align 4
.LC26:
	.long	-241762304
	.align 4
.LC27:
	.long	65536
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
